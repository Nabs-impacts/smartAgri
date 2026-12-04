import base64
import io
import json
import logging

import httpx
import pytest
import structlog
from PIL import Image

from app.ml import gemini_client
from app.ml.gemini_client import (
    GeminiInvalidResponseError,
    GeminiRateLimitedError,
    GeminiUnavailableError,
    GeminiUnusableImageError,
    GeminiVisionClient,
    prepare_image,
)

LABELS = [
    {"code": "healthy", "kind": "healthy", "name": "Sain"},
    {"code": "fall_armyworm", "kind": "pest", "name": "Chenille"},
    {"code": "striga", "kind": "weed", "name": "Striga"},
    {"code": "nitrogen_deficiency", "kind": "deficiency", "name": "Azote"},
]


def _jpeg(size: tuple[int, int] = (32, 32)) -> bytes:
    buffer = io.BytesIO()
    Image.new("RGB", size, (20, 120, 20)).save(buffer, format="JPEG")
    return buffer.getvalue()


def _valid_response(payload: dict) -> httpx.Response:
    return httpx.Response(
        200,
        json={
            "candidates": [
                {
                    "content": {
                        "parts": [{"text": json.dumps(payload)}]
                    }
                }
            ]
        },
    )


def _client(
    handler,
    *,
    sleeps: list[float] | None = None,
    max_confidence: float = 0.9,
    api_key: str = "test-secret-key",
) -> GeminiVisionClient:
    recorded = sleeps if sleeps is not None else []
    return GeminiVisionClient(
        api_key=api_key,
        model="gemini-test",
        max_confidence=max_confidence,
        transport=httpx.MockTransport(handler),
        sleep=recorded.append,
    )


def test_prepare_image_resizes_strips_exif_and_gps() -> None:
    exif = Image.Exif()
    exif[0x0112] = 6
    exif[0x010F] = "TestMaker"
    exif[0x8825] = {1: "N", 2: (13.5,), 3: "E", 4: (2.1,)}
    source = io.BytesIO()
    Image.new("RGB", (2000, 1000), (10, 120, 10)).save(
        source,
        format="JPEG",
        exif=exif,
    )

    prepared = prepare_image(source.getvalue())

    assert prepared.startswith(b"\xff\xd8\xff")
    with Image.open(io.BytesIO(prepared)) as image:
        assert image.format == "JPEG"
        assert image.size == (512, 1024)
        assert max(image.size) == 1024
        metadata = image.getexif()
        assert 0x0112 not in metadata
        assert 0x8825 not in metadata
        assert dict(metadata.get_ifd(0x8825)) == {}


def test_request_is_well_formed_and_key_stays_in_header() -> None:
    captured: list[httpx.Request] = []

    def handler(request: httpx.Request) -> httpx.Response:
        captured.append(request)
        return _valid_response(
            {
                "plant_visible": True,
                "image_quality": "ok",
                "predictions": [
                    {"label_code": "healthy", "confidence": 0.8}
                ],
            }
        )

    client = _client(handler, api_key="secret-key-value")
    result = client.classify([_jpeg(), _jpeg(), _jpeg(), _jpeg()], LABELS)

    assert result == [{"label_code": "healthy", "confidence": 0.8}]
    request = captured[0]
    assert request.method == "POST"
    assert request.headers["x-goog-api-key"] == "secret-key-value"
    assert "secret-key-value" not in str(request.url)
    assert "key=" not in str(request.url)
    body = json.loads(request.content)
    parts = body["contents"][0]["parts"]
    assert len(parts) == 4
    assert "label_code=healthy" in parts[0]["text"]
    assert all(
        part["inline_data"]["mime_type"] == "image/jpeg"
        for part in parts[1:]
    )
    assert body["generationConfig"] == {
        "temperature": 0.1,
        "responseMimeType": "application/json",
        "responseSchema": body["generationConfig"]["responseSchema"],
        "maxOutputTokens": 512,
    }
    assert body["generationConfig"]["responseSchema"]["type"] == "OBJECT"


def test_unknown_labels_are_ignored_confidence_bounded_and_truncated() -> None:
    payload = {
        "plant_visible": True,
        "image_quality": "ok",
        "predictions": [
            {"label_code": "unknown_label", "confidence": 0.99},
            {"label_code": "healthy", "confidence": 2.0},
            {"label_code": "fall_armyworm", "confidence": 0.95},
            {"label_code": "striga", "confidence": 0.5},
            {"label_code": "nitrogen_deficiency", "confidence": -0.2},
        ],
    }
    client = _client(lambda request: _valid_response(payload))

    result = client.classify([_jpeg()], LABELS)

    assert [item["label_code"] for item in result] == [
        "healthy",
        "fall_armyworm",
        "striga",
    ]
    assert all(0 <= item["confidence"] <= 0.9 for item in result)


def test_invalid_json_raises_typed_error() -> None:
    response = httpx.Response(
        200,
        json={
            "candidates": [
                {"content": {"parts": [{"text": "pas du json"}]}}
            ]
        },
    )
    client = _client(lambda request: response)

    with pytest.raises(GeminiInvalidResponseError):
        client.classify([_jpeg()], LABELS)


@pytest.mark.parametrize(
    "payload",
    [
        {
            "plant_visible": False,
            "image_quality": "not_a_plant",
            "predictions": [
                {"label_code": "healthy", "confidence": 0.8}
            ],
        },
        {
            "plant_visible": True,
            "image_quality": "blurry",
            "predictions": [
                {"label_code": "healthy", "confidence": 0.8}
            ],
        },
        {
            "plant_visible": True,
            "image_quality": "ok",
            "predictions": [],
        },
    ],
)
def test_unusable_image_raises_typed_error(payload: dict) -> None:
    client = _client(lambda request: _valid_response(payload))

    with pytest.raises(GeminiUnusableImageError):
        client.classify([_jpeg()], LABELS)


def test_rate_limit_is_not_retried() -> None:
    calls: list[int] = []

    def handler(request: httpx.Request) -> httpx.Response:
        calls.append(1)
        return httpx.Response(429, json={"error": {"code": 429}})

    sleeps: list[float] = []
    client = _client(handler, sleeps=sleeps)

    with pytest.raises(GeminiRateLimitedError):
        client.classify([_jpeg()], LABELS)
    assert len(calls) == 1
    assert sleeps == []


def test_server_error_is_retried_once_then_succeeds() -> None:
    calls: list[int] = []

    def handler(request: httpx.Request) -> httpx.Response:
        calls.append(1)
        if len(calls) == 1:
            return httpx.Response(503, json={"error": {"code": 503}})
        return _valid_response(
            {
                "plant_visible": True,
                "image_quality": "ok",
                "predictions": [
                    {"label_code": "healthy", "confidence": 0.7}
                ],
            }
        )

    sleeps: list[float] = []
    client = _client(handler, sleeps=sleeps)

    result = client.classify([_jpeg()], LABELS)
    assert result[0]["label_code"] == "healthy"
    assert len(calls) == 2
    assert sleeps == [1.0]


def test_server_error_is_retried_once_then_fails() -> None:
    calls: list[int] = []

    def handler(request: httpx.Request) -> httpx.Response:
        calls.append(1)
        return httpx.Response(500, json={"error": {"code": 500}})

    sleeps: list[float] = []
    client = _client(handler, sleeps=sleeps)

    with pytest.raises(GeminiUnavailableError):
        client.classify([_jpeg()], LABELS)
    assert len(calls) == 2
    assert sleeps == [1.0]


def test_timeout_is_retried_once_then_fails() -> None:
    calls: list[int] = []

    def handler(request: httpx.Request) -> httpx.Response:
        calls.append(1)
        raise httpx.ReadTimeout("timeout", request=request)

    sleeps: list[float] = []
    client = _client(handler, sleeps=sleeps)

    with pytest.raises(GeminiUnavailableError):
        client.classify([_jpeg()], LABELS)
    assert len(calls) == 2
    assert sleeps == [1.0]


def test_logs_never_contain_key_or_image(
    caplog: pytest.LogCaptureFixture,
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    structlog.configure(
        processors=[
            structlog.stdlib.add_log_level,
            structlog.stdlib.ProcessorFormatter.wrap_for_formatter,
        ],
        logger_factory=structlog.stdlib.LoggerFactory(),
        wrapper_class=structlog.stdlib.BoundLogger,
        cache_logger_on_first_use=False,
    )
    fresh_logger = structlog.get_logger("gemini_client_test")
    monkeypatch.setattr(gemini_client, "logger", fresh_logger)
    logging.getLogger().addHandler(caplog.handler)
    caplog.set_level(logging.INFO)

    secret = "cle-tres-secrete-a-ne-jamais-journaliser"
    image = _jpeg()
    encoded = base64.b64encode(prepare_image(image)).decode("ascii")
    payload = {
        "plant_visible": True,
        "image_quality": "ok",
        "predictions": [
            {"label_code": "healthy", "confidence": 0.8}
        ],
    }
    client = _client(lambda request: _valid_response(payload), api_key=secret)

    client.classify([image], LABELS)

    assert any(
        "gemini_classify_succeeded" in record.getMessage()
        for record in caplog.records
    )
    assert secret not in caplog.text
    assert encoded not in caplog.text
    assert encoded[:40] not in caplog.text
