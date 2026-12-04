import asyncio
import hashlib
import re
import uuid
from datetime import UTC, datetime

import pytest
from httpx import AsyncClient
from sqlalchemy import func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.config import settings
from app.db.models.billing import UsageRecord
from app.db.models.farming import Crop
from app.db.models.identity import User
from app.db.models.media_ai import (
    Diagnostic,
    DiagnosticMedia,
    DiagnosticPrediction,
    MediaFile,
    Recommendation,
)
from app.db.session import SyncSessionLocal
from app.ml.gemini_client import (
    GeminiInvalidResponseError,
    GeminiRateLimitedError,
    GeminiUnavailableError,
    GeminiUnusableImageError,
)
from app.providers.sms.fake import FakeSmsProvider
from app.services import diagnostic_api_service, diagnostic_service
from app.services.diagnostic_service import run_pipeline

OTP_PATTERN = re.compile(r"(\d{6})")
PHONE = "+22796000001"


def _run_pipeline_sync(diagnostic_id: uuid.UUID) -> None:
    with SyncSessionLocal() as session:
        run_pipeline(session, diagnostic_id)


async def _run(diagnostic_id: uuid.UUID) -> None:
    await asyncio.to_thread(_run_pipeline_sync, diagnostic_id)


async def _create_user(session: AsyncSession) -> User:
    user = User(
        phone=PHONE,
        full_name="Test Gemini",
        language="fr",
        phone_verified_at=datetime.now(UTC),
    )
    session.add(user)
    await session.flush()
    return user


async def _create_diagnostic(
    session: AsyncSession,
    user: User,
    crop: Crop,
    status: str = "pending",
) -> Diagnostic:
    media = MediaFile(
        owner_id=user.id,
        kind="image",
        storage_key=f"users/{user.id}/{uuid.uuid4()}.jpg",
        mime_type="image/jpeg",
        size_bytes=128,
        sha256=hashlib.sha256(uuid.uuid4().bytes).hexdigest(),
        upload_status="uploaded",
    )
    session.add(media)
    await session.flush()
    diagnostic = Diagnostic(
        user_id=user.id,
        crop_id=crop.id,
        status=status,
    )
    session.add(diagnostic)
    await session.flush()
    session.add(
        DiagnosticMedia(
            diagnostic_id=diagnostic.id,
            media_id=media.id,
        )
    )
    await session.commit()
    return diagnostic


async def _crop(session: AsyncSession) -> Crop:
    return (
        await session.execute(select(Crop).where(Crop.code == "millet"))
    ).scalar_one()


async def _diagnostic(
    session: AsyncSession,
    diagnostic_id: uuid.UUID,
) -> Diagnostic:
    return (
        await session.execute(
            select(Diagnostic)
            .where(Diagnostic.id == diagnostic_id)
            .execution_options(populate_existing=True)
        )
    ).scalar_one()


async def _predictions(
    session: AsyncSession,
    diagnostic_id: uuid.UUID,
) -> list[DiagnosticPrediction]:
    return list(
        (
            await session.execute(
                select(DiagnosticPrediction)
                .where(DiagnosticPrediction.diagnostic_id == diagnostic_id)
                .order_by(DiagnosticPrediction.rank)
                .execution_options(populate_existing=True)
            )
        )
        .scalars()
        .all()
    )


async def _usage_count(session: AsyncSession) -> int:
    return int(
        (
            await session.execute(
                select(func.count(UsageRecord.id))
            )
        ).scalar_one()
    )


def _gemini_mode(monkeypatch: pytest.MonkeyPatch) -> None:
    monkeypatch.setattr(settings, "INFERENCE_MODE", "gemini")
    monkeypatch.setattr(settings, "GEMINI_MODEL", "gemini-test")


async def test_gemini_success_records_source_severity_and_recommendation(
    db_session: AsyncSession,
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    user = await _create_user(db_session)
    crop = await _crop(db_session)
    diagnostic = await _create_diagnostic(db_session, user, crop)
    _gemini_mode(monkeypatch)
    monkeypatch.setattr(settings, "DIAGNOSTIC_CONFIDENCE_THRESHOLD", 0.7)
    monkeypatch.setattr(
        diagnostic_service,
        "_read_images",
        lambda keys: [b"image"],
    )
    monkeypatch.setattr(
        diagnostic_service,
        "_classify_images",
        lambda images, labels: [
            {"label_code": "fall_armyworm", "confidence": 0.9}
        ],
    )

    await _run(diagnostic.id)

    refreshed = await _diagnostic(db_session, diagnostic.id)
    assert refreshed.status == "done"
    assert float(refreshed.confidence) == 0.9
    assert refreshed.severity == "high"
    assert refreshed.error is None
    assert refreshed.error_code is None
    assert refreshed.inference_source == "gemini:gemini-test"
    predictions = await _predictions(db_session, diagnostic.id)
    assert len(predictions) == 1
    assert predictions[0].rank == 1
    recommendation = (
        await db_session.execute(
            select(Recommendation).where(
                Recommendation.diagnostic_id == diagnostic.id
            )
        )
    ).scalar_one()
    assert recommendation.status == "published"


async def test_gemini_low_confidence_needs_review(
    db_session: AsyncSession,
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    user = await _create_user(db_session)
    crop = await _crop(db_session)
    diagnostic = await _create_diagnostic(db_session, user, crop)
    _gemini_mode(monkeypatch)
    monkeypatch.setattr(settings, "DIAGNOSTIC_CONFIDENCE_THRESHOLD", 0.95)
    monkeypatch.setattr(
        diagnostic_service,
        "_read_images",
        lambda keys: [b"image"],
    )
    monkeypatch.setattr(
        diagnostic_service,
        "_classify_images",
        lambda images, labels: [
            {"label_code": "striga", "confidence": 0.6}
        ],
    )

    await _run(diagnostic.id)

    refreshed = await _diagnostic(db_session, diagnostic.id)
    assert refreshed.status == "needs_review"
    assert refreshed.severity == "low"
    recommendation = (
        await db_session.execute(
            select(Recommendation).where(
                Recommendation.diagnostic_id == diagnostic.id
            )
        )
    ).scalar_one()
    assert recommendation.status == "draft"


@pytest.mark.parametrize(
    ("exception_type", "code"),
    [
        (GeminiUnavailableError, "INFERENCE_UNAVAILABLE"),
        (GeminiRateLimitedError, "INFERENCE_RATE_LIMITED"),
        (GeminiInvalidResponseError, "INFERENCE_INVALID_RESPONSE"),
        (GeminiUnusableImageError, "INFERENCE_NOT_A_PLANT"),
    ],
)
async def test_gemini_errors_mark_failed_with_code(
    db_session: AsyncSession,
    monkeypatch: pytest.MonkeyPatch,
    exception_type: type[Exception],
    code: str,
) -> None:
    user = await _create_user(db_session)
    crop = await _crop(db_session)
    diagnostic = await _create_diagnostic(db_session, user, crop)
    _gemini_mode(monkeypatch)
    monkeypatch.setattr(
        diagnostic_service,
        "_read_images",
        lambda keys: [b"image"],
    )

    def _raise(images, labels):
        raise exception_type("échec simulé")

    monkeypatch.setattr(diagnostic_service, "_classify_images", _raise)

    await _run(diagnostic.id)

    refreshed = await _diagnostic(db_session, diagnostic.id)
    assert refreshed.status == "failed"
    assert refreshed.error_code == code
    assert refreshed.error
    assert refreshed.inference_source == "gemini:gemini-test"
    assert await _predictions(db_session, diagnostic.id) == []
    assert await _usage_count(db_session) == 0


async def test_gemini_missing_image_marks_not_a_plant(
    db_session: AsyncSession,
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    user = await _create_user(db_session)
    crop = await _crop(db_session)
    diagnostic = await _create_diagnostic(db_session, user, crop)
    _gemini_mode(monkeypatch)
    monkeypatch.setattr(diagnostic_service, "_read_images", lambda keys: [])

    await _run(diagnostic.id)

    refreshed = await _diagnostic(db_session, diagnostic.id)
    assert refreshed.status == "failed"
    assert refreshed.error_code == "INFERENCE_NOT_A_PLANT"


async def test_gemini_failed_diagnostic_can_be_retried_for_free(
    db_session: AsyncSession,
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    user = await _create_user(db_session)
    crop = await _crop(db_session)
    diagnostic = await _create_diagnostic(db_session, user, crop)
    _gemini_mode(monkeypatch)
    monkeypatch.setattr(
        diagnostic_service,
        "_read_images",
        lambda keys: [b"image"],
    )

    def _raise(images, labels):
        raise GeminiRateLimitedError("limite")

    monkeypatch.setattr(diagnostic_service, "_classify_images", _raise)
    await _run(diagnostic.id)
    await db_session.refresh(diagnostic)
    assert diagnostic.status == "failed"
    assert diagnostic.error_code == "INFERENCE_RATE_LIMITED"
    usage_before = await _usage_count(db_session)

    monkeypatch.setattr(
        diagnostic_api_service.run_diagnostic,
        "delay",
        lambda *args, **kwargs: None,
    )
    retried = await diagnostic_api_service.diagnostic_api_service.retry_diagnostic(
        db_session,
        user.id,
        diagnostic.id,
    )

    assert retried.status == "pending"
    assert retried.error is None
    assert retried.error_code is None
    assert retried.inference_source is None
    assert await _usage_count(db_session) == usage_before


async def test_gemini_daily_limit_blocks_after_limit(
    db_session: AsyncSession,
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    user = await _create_user(db_session)
    crop = await _crop(db_session)
    first = await _create_diagnostic(db_session, user, crop)
    second = await _create_diagnostic(db_session, user, crop)
    _gemini_mode(monkeypatch)
    monkeypatch.setattr(settings, "INFERENCE_DAILY_LIMIT", 1)
    monkeypatch.setattr(
        diagnostic_service,
        "_read_images",
        lambda keys: [b"image"],
    )
    calls: list[int] = []

    def _classify(images, labels):
        calls.append(1)
        return [{"label_code": "healthy", "confidence": 0.9}]

    monkeypatch.setattr(diagnostic_service, "_classify_images", _classify)

    await _run(first.id)
    await _run(second.id)

    first_refreshed = await _diagnostic(db_session, first.id)
    second_refreshed = await _diagnostic(db_session, second.id)
    assert first_refreshed.status == "done"
    assert second_refreshed.status == "failed"
    assert second_refreshed.error_code == "INFERENCE_DAILY_LIMIT"
    assert len(calls) == 1


async def test_api_exposes_inference_source_and_null_for_legacy(
    client: AsyncClient,
    db_session: AsyncSession,
) -> None:
    registered = await client.post(
        "/api/v1/auth/register",
        json={"phone": PHONE, "full_name": "Test Gemini", "language": "fr"},
    )
    assert registered.status_code == 201
    match = OTP_PATTERN.search(FakeSmsProvider.sent_messages[-1]["message"])
    assert match is not None
    verified = await client.post(
        "/api/v1/auth/otp/verify",
        json={
            "phone": PHONE,
            "code": match.group(1),
            "purpose": "verify_phone",
        },
    )
    assert verified.status_code == 200
    headers = {
        "Authorization": f"Bearer {verified.json()['access_token']}"
    }
    user_id = uuid.UUID(verified.json()["user"]["id"])
    user = await db_session.get(User, user_id)
    assert user is not None
    crop = await _crop(db_session)
    legacy = await _create_diagnostic(db_session, user, crop, status="done")

    legacy_response = await client.get(
        f"/api/v1/diagnostics/{legacy.id}",
        headers=headers,
    )
    assert legacy_response.status_code == 200
    assert legacy_response.json()["inference_source"] is None

    legacy.inference_source = "gemini:gemini-test"
    legacy.error_code = "INFERENCE_RATE_LIMITED"
    await db_session.commit()

    refreshed = await client.get(
        f"/api/v1/diagnostics/{legacy.id}",
        headers=headers,
    )
    assert refreshed.status_code == 200
    assert refreshed.json()["inference_source"] == "gemini:gemini-test"
    assert refreshed.json()["error_code"] == "INFERENCE_RATE_LIMITED"
