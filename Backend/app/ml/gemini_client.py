import base64
import io
import json
import math
import time
from collections.abc import Callable, Mapping, Sequence
from typing import Any, Literal

import httpx
from PIL import Image, ImageOps, UnidentifiedImageError
from pydantic import BaseModel, Field, ValidationError

from app.core.config import settings
from app.core.logging import get_logger

logger = get_logger("gemini_client")

GEMINI_ENDPOINT = (
    "https://generativelanguage.googleapis.com/v1beta/models/"
    "{model}:generateContent"
)
_MAX_PREDICTIONS = 3
_MAX_IMAGE_SIDE = 1024
_JPEG_QUALITY = 80
_RETRY_DELAY_SECONDS = 1.0


class GeminiError(Exception):
    code = "INFERENCE_UNAVAILABLE"


class GeminiUnavailableError(GeminiError):
    code = "INFERENCE_UNAVAILABLE"


class GeminiRateLimitedError(GeminiError):
    code = "INFERENCE_RATE_LIMITED"


class GeminiInvalidResponseError(GeminiError):
    code = "INFERENCE_INVALID_RESPONSE"


class GeminiUnusableImageError(GeminiError):
    code = "INFERENCE_NOT_A_PLANT"


class GeminiPrediction(BaseModel):
    label_code: str
    confidence: float


class GeminiResponse(BaseModel):
    plant_visible: bool
    image_quality: Literal["ok", "blurry", "not_a_plant"]
    predictions: list[GeminiPrediction] = Field(default_factory=list)


def prepare_image(data: bytes) -> bytes:
    with Image.open(io.BytesIO(data)) as source:
        image = ImageOps.exif_transpose(source)
        image = image.convert("RGB")
        image.thumbnail(
            (_MAX_IMAGE_SIDE, _MAX_IMAGE_SIDE),
            Image.Resampling.LANCZOS,
        )
        image.info.clear()
        output = io.BytesIO()
        image.save(
            output,
            format="JPEG",
            quality=_JPEG_QUALITY,
            optimize=True,
            exif=b"",
        )
    return output.getvalue()


def _label_values(label: Any) -> tuple[str, str, str]:
    if isinstance(label, Mapping):
        code = str(label.get("code") or label.get("label_code") or "")
        kind = str(label.get("kind") or label.get("type") or "")
        name = str(label.get("name") or label.get("name_fr") or "")
        return code, kind, name
    if isinstance(label, Sequence) and not isinstance(label, (str, bytes)):
        values = list(label)
        if len(values) >= 3:
            if isinstance(values[0], int) and isinstance(values[1], str):
                return str(values[1]), str(values[2]), ""
            return str(values[0]), str(values[1]), str(values[2])
        if len(values) == 2:
            if isinstance(values[0], int):
                return str(values[1]), "", ""
            return str(values[0]), str(values[1]), ""
        if values:
            return str(values[0]), "", ""
        return "", "", ""
    code = str(getattr(label, "code", label))
    kind = str(getattr(label, "kind", ""))
    name = str(getattr(label, "name_fr", getattr(label, "name", "")))
    return code, kind, name


def _normalize_labels(
    labels: Sequence[Any],
) -> tuple[set[str], list[tuple[str, str, str]]]:
    allowed: set[str] = set()
    entries: list[tuple[str, str, str]] = []
    for label in labels:
        code, kind, name = _label_values(label)
        if not code:
            continue
        allowed.add(code)
        entries.append((code, kind, name))
    return allowed, entries


def _build_prompt(entries: Sequence[tuple[str, str, str]]) -> str:
    catalog = "\n".join(
        f"- label_code={code}, type={kind}, name={name}"
        for code, kind, name in entries
    )
    return (
        "You help classify the health state of a plant from photos for "
        "farmers in Niger. Choose the label_code ONLY from the provided "
        "list. If the plant is healthy, return \"healthy\". If the image is "
        "not a plant, is blurry or cannot be used, report it. Return at most "
        "3 predictions sorted by decreasing confidence, with a confidence "
        "between 0 and 1. Do not return any other text. Return JSON matching "
        "this shape: {\"plant_visible\": bool, \"image_quality\": "
        "\"ok\"|\"blurry\"|\"not_a_plant\", \"predictions\": "
        "[{\"label_code\": str, \"confidence\": float}]}.\n"
        f"Allowed labels:\n{catalog}"
    )


def _response_schema() -> dict[str, Any]:
    return {
        "type": "OBJECT",
        "properties": {
            "plant_visible": {"type": "BOOLEAN"},
            "image_quality": {
                "type": "STRING",
                "enum": ["ok", "blurry", "not_a_plant"],
            },
            "predictions": {
                "type": "ARRAY",
                "items": {
                    "type": "OBJECT",
                    "properties": {
                        "label_code": {"type": "STRING"},
                        "confidence": {"type": "NUMBER"},
                    },
                    "required": ["label_code", "confidence"],
                },
            },
        },
        "required": ["plant_visible", "image_quality", "predictions"],
    }


def _extract_text(payload: dict[str, Any]) -> str:
    try:
        candidates = payload["candidates"]
        parts = candidates[0]["content"]["parts"]
        text = parts[0]["text"]
    except (KeyError, IndexError, TypeError) as exc:
        raise GeminiInvalidResponseError(
            "Réponse du service d'inférence invalide."
        ) from exc
    if not isinstance(text, str) or not text.strip():
        raise GeminiInvalidResponseError(
            "Réponse du service d'inférence invalide."
        )
    content = text.strip()
    if content.startswith("```"):
        content = content.strip("`")
        if content.startswith("json"):
            content = content[4:]
        content = content.strip()
    return content


def _parse_response(
    payload: dict[str, Any],
    allowed: set[str],
    max_confidence: float,
) -> list[dict[str, Any]]:
    content = _extract_text(payload)
    try:
        raw = json.loads(content)
    except json.JSONDecodeError as exc:
        raise GeminiInvalidResponseError(
            "Réponse du service d'inférence invalide."
        ) from exc
    try:
        response = GeminiResponse.model_validate(raw)
    except ValidationError as exc:
        raise GeminiInvalidResponseError(
            "Réponse du service d'inférence invalide."
        ) from exc

    if not response.plant_visible or response.image_quality != "ok":
        raise GeminiUnusableImageError(
            "L'image n'est pas exploitable pour un diagnostic."
        )

    predictions: list[dict[str, Any]] = []
    for prediction in response.predictions:
        if prediction.label_code not in allowed:
            continue
        confidence = prediction.confidence
        if not math.isfinite(confidence):
            continue
        bounded = min(max(confidence, 0.0), max_confidence)
        predictions.append(
            {"label_code": prediction.label_code, "confidence": bounded}
        )

    predictions.sort(key=lambda item: item["confidence"], reverse=True)
    predictions = predictions[:_MAX_PREDICTIONS]
    if not predictions:
        raise GeminiUnusableImageError(
            "Aucune prédiction exploitable pour cette image."
        )
    return predictions


class GeminiVisionClient:
    def __init__(
        self,
        api_key: str | None = None,
        model: str | None = None,
        timeout: float | None = None,
        max_images: int | None = None,
        max_confidence: float | None = None,
        transport: httpx.BaseTransport | None = None,
        sleep: Callable[[float], None] = time.sleep,
    ) -> None:
        if api_key is None:
            secret = settings.GEMINI_API_KEY
            api_key = secret.get_secret_value() if secret is not None else ""
        self._api_key = api_key
        self._model = model or settings.GEMINI_MODEL
        self._max_images = max_images or settings.GEMINI_MAX_IMAGES
        self._max_confidence = (
            max_confidence
            if max_confidence is not None
            else settings.GEMINI_MAX_CONFIDENCE
        )
        self._sleep = sleep
        self._client = httpx.Client(
            timeout=timeout or settings.GEMINI_TIMEOUT_SECONDS,
            transport=transport,
        )

    def close(self) -> None:
        self._client.close()

    def __enter__(self) -> "GeminiVisionClient":
        return self

    def __exit__(self, *args: object) -> None:
        self.close()

    def _build_body(
        self,
        images: Sequence[bytes],
        entries: Sequence[tuple[str, str, str]],
    ) -> dict[str, Any]:
        parts: list[dict[str, Any]] = [{"text": _build_prompt(entries)}]
        for image in list(images)[: self._max_images]:
            try:
                prepared = prepare_image(image)
            except (UnidentifiedImageError, OSError, ValueError) as exc:
                raise GeminiUnusableImageError(
                    "L'image n'est pas exploitable pour un diagnostic."
                ) from exc
            parts.append(
                {
                    "inline_data": {
                        "mime_type": "image/jpeg",
                        "data": base64.b64encode(prepared).decode("ascii"),
                    }
                }
            )
        return {
            "contents": [{"parts": parts}],
            "generationConfig": {
                "temperature": 0.1,
                "responseMimeType": "application/json",
                "responseSchema": _response_schema(),
                "maxOutputTokens": 512,
            },
        }

    def _post(self, body: dict[str, Any]) -> httpx.Response:
        url = GEMINI_ENDPOINT.format(model=self._model)
        headers = {
            "x-goog-api-key": self._api_key,
            "Content-Type": "application/json",
        }
        return self._client.post(url, headers=headers, json=body)

    def _request(self, body: dict[str, Any]) -> dict[str, Any]:
        attempt = 0
        while True:
            try:
                response = self._post(body)
            except httpx.TimeoutException as exc:
                if attempt >= 1:
                    raise GeminiUnavailableError(
                        "Le service d'inférence est indisponible."
                    ) from exc
                attempt += 1
                self._sleep(_RETRY_DELAY_SECONDS)
                continue

            status = response.status_code
            if status == 429:
                raise GeminiRateLimitedError(
                    "Le service d'inférence a atteint sa limite."
                )
            if 500 <= status < 600:
                if attempt >= 1:
                    raise GeminiUnavailableError(
                        "Le service d'inférence est indisponible."
                    )
                attempt += 1
                self._sleep(_RETRY_DELAY_SECONDS)
                continue
            if status >= 400:
                raise GeminiInvalidResponseError(
                    "Réponse du service d'inférence invalide."
                )
            try:
                payload = response.json()
            except ValueError as exc:
                raise GeminiInvalidResponseError(
                    "Réponse du service d'inférence invalide."
                ) from exc
            if not isinstance(payload, dict):
                raise GeminiInvalidResponseError(
                    "Réponse du service d'inférence invalide."
                )
            return payload

    def classify(
        self,
        images: Sequence[bytes],
        labels: Sequence[Any],
    ) -> list[dict[str, Any]]:
        started = time.monotonic()
        try:
            allowed, entries = _normalize_labels(labels)
            if not images or not allowed:
                raise GeminiInvalidResponseError(
                    "Aucune image ou aucun label disponible pour l'inférence."
                )
            body = self._build_body(images, entries)
            payload = self._request(body)
            predictions = _parse_response(
                payload,
                allowed,
                self._max_confidence,
            )
        except GeminiError as exc:
            logger.warning(
                "gemini_classify_failed",
                mode="gemini",
                model=self._model,
                duration_ms=round((time.monotonic() - started) * 1000, 2),
                error_code=exc.code,
            )
            raise
        logger.info(
            "gemini_classify_succeeded",
            mode="gemini",
            model=self._model,
            duration_ms=round((time.monotonic() - started) * 1000, 2),
            predicted_codes=[item["label_code"] for item in predictions],
        )
        return predictions
