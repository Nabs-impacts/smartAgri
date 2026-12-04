import asyncio
import uuid
from datetime import UTC, datetime
from typing import Any

import redis
from sqlalchemy import delete, or_, select
from sqlalchemy.orm import Session

from app.core.config import settings
from app.core.logging import get_logger
from app.db.models.identity import User
from app.db.models.media_ai import (
    DiagnosisLabel,
    Diagnostic,
    DiagnosticMedia,
    DiagnosticPrediction,
    LabelCrop,
    MediaFile,
)
from app.ml.gemini_client import GeminiError, GeminiVisionClient
from app.ml.inference import predict_stub
from app.services.recommendation_service import create_recommendation
from app.services.storage_service import storage_service

logger = get_logger("diagnostic_service")

_INFERENCE_UNAVAILABLE = "Mode d'inférence non disponible."
_NO_LABEL_ERROR = "Aucun label disponible pour cette culture."
_DAILY_COUNTER_TTL_SECONDS = 172800
_GEMINI_ERROR_MESSAGES = {
    "INFERENCE_UNAVAILABLE": (
        "Le service d'inférence est temporairement indisponible. "
        "Réessayez plus tard."
    ),
    "INFERENCE_RATE_LIMITED": (
        "Le service d'inférence est momentanément saturé. Réessayez plus tard."
    ),
    "INFERENCE_INVALID_RESPONSE": (
        "La réponse du service d'inférence est invalide. Réessayez plus tard."
    ),
    "INFERENCE_NOT_A_PLANT": (
        "L'image n'est pas exploitable pour un diagnostic. "
        "Reprenez une photo nette de la plante."
    ),
    "INFERENCE_DAILY_LIMIT": (
        "Le plafond quotidien d'inférence est atteint. Réessayez demain."
    ),
}


def compute_severity(confidence: float, label_kind: str) -> str | None:
    if label_kind == "healthy":
        return None
    if confidence >= settings.DIAGNOSTIC_SEVERITY_HIGH_MIN:
        return "high"
    if confidence >= settings.DIAGNOSTIC_SEVERITY_MEDIUM_MIN:
        return "medium"
    return "low"


def _load_labels(session: Session, crop_id: int | None) -> list[DiagnosisLabel]:
    statement = select(DiagnosisLabel)
    if crop_id is not None:
        statement = statement.join(
            LabelCrop,
            LabelCrop.label_id == DiagnosisLabel.id,
        ).where(LabelCrop.crop_id == crop_id)
    statement = statement.order_by(DiagnosisLabel.id)
    return list(session.execute(statement).scalars().all())


def _load_sha256(session: Session, diagnostic_id: uuid.UUID) -> list[str]:
    statement = (
        select(MediaFile.sha256)
        .join(DiagnosticMedia, DiagnosticMedia.media_id == MediaFile.id)
        .where(DiagnosticMedia.diagnostic_id == diagnostic_id)
    )
    return list(session.execute(statement).scalars().all())


def _load_image_keys(session: Session, diagnostic_id: uuid.UUID) -> list[str]:
    statement = (
        select(MediaFile.storage_key)
        .join(DiagnosticMedia, DiagnosticMedia.media_id == MediaFile.id)
        .where(
            DiagnosticMedia.diagnostic_id == diagnostic_id,
            MediaFile.kind == "image",
            MediaFile.upload_status == "uploaded",
            MediaFile.deleted_at.is_(None),
        )
        .order_by(MediaFile.created_at)
    )
    return list(session.execute(statement).scalars().all())


async def _read_storage(keys: list[str]) -> list[bytes]:
    return [await storage_service.read_bytes(key) for key in keys]


def _read_images(keys: list[str]) -> list[bytes]:
    return asyncio.run(_read_storage(keys))


def _classify_images(
    images: list[bytes],
    labels: list[dict[str, Any]],
) -> list[dict[str, Any]]:
    with GeminiVisionClient() as client:
        return client.classify(images, labels)


def _reserve_daily_inference() -> bool:
    key = f"inference:daily:{datetime.now(UTC).date().isoformat()}"
    client = redis.Redis.from_url(settings.REDIS_URL, decode_responses=True)
    try:
        pipeline = client.pipeline()
        pipeline.incr(key)
        pipeline.expire(key, _DAILY_COUNTER_TTL_SECONDS)
        count = pipeline.execute()[0]
        return int(count) <= settings.INFERENCE_DAILY_LIMIT
    finally:
        client.close()


def _mark_failed(
    diagnostic: Diagnostic,
    code: str | None,
    message: str,
) -> None:
    diagnostic.status = "failed"
    diagnostic.error_code = code
    diagnostic.error = message
    diagnostic.completed_at = datetime.now(UTC)


def _apply_predictions(
    session: Session,
    diagnostic: Diagnostic,
    labels: list[DiagnosisLabel],
    predictions: list[dict[str, Any]],
) -> None:
    session.execute(
        delete(DiagnosticPrediction).where(
            DiagnosticPrediction.diagnostic_id == diagnostic.id,
            or_(
                DiagnosticPrediction.bbox.is_(None),
                DiagnosticPrediction.bbox["source"].astext.is_distinct_from(
                    "on_device"
                ),
            ),
        )
    )
    labels_by_id = {label.id: label for label in labels}
    for prediction in predictions:
        session.add(
            DiagnosticPrediction(
                diagnostic_id=diagnostic.id,
                label_id=prediction["label_id"],
                confidence=prediction["confidence"],
                rank=prediction["rank"],
            )
        )

    top_prediction = predictions[0]
    top_label = labels_by_id[top_prediction["label_id"]]
    confidence = top_prediction["confidence"]
    diagnostic.top_label_id = top_label.id
    diagnostic.confidence = confidence
    diagnostic.severity = compute_severity(confidence, top_label.kind)
    diagnostic.status = (
        "done"
        if confidence >= settings.DIAGNOSTIC_CONFIDENCE_THRESHOLD
        else "needs_review"
    )
    diagnostic.error = None
    diagnostic.error_code = None
    diagnostic.model_id = None

    user = session.get(User, diagnostic.user_id)
    language = user.language if user is not None else "fr"
    create_recommendation(
        session=session,
        diagnostic=diagnostic,
        label=top_label,
        language=language,
        status="published" if diagnostic.status == "done" else "draft",
    )

    diagnostic.completed_at = datetime.now(UTC)
    session.commit()


def _run_stub(session: Session, diagnostic: Diagnostic) -> None:
    labels = _load_labels(session, diagnostic.crop_id)
    if not labels:
        _mark_failed(diagnostic, None, _NO_LABEL_ERROR)
        session.commit()
        return

    sha256s = _load_sha256(session, diagnostic.id)
    predictions = predict_stub(
        sha256s,
        diagnostic.crop_id,
        [(label.id, label.code) for label in labels],
    )
    if not predictions:
        _mark_failed(diagnostic, None, _NO_LABEL_ERROR)
        session.commit()
        return

    _apply_predictions(session, diagnostic, labels, predictions)


def _run_gemini(session: Session, diagnostic: Diagnostic) -> None:
    labels = _load_labels(session, diagnostic.crop_id)
    if not labels:
        _mark_failed(diagnostic, None, _NO_LABEL_ERROR)
        session.commit()
        return

    keys = _load_image_keys(session, diagnostic.id)
    try:
        images = [data for data in _read_images(keys) if data]
    except Exception:
        logger.exception(
            "gemini_media_read_failed",
            diagnostic_id=str(diagnostic.id),
        )
        _mark_failed(
            diagnostic,
            "INFERENCE_UNAVAILABLE",
            _GEMINI_ERROR_MESSAGES["INFERENCE_UNAVAILABLE"],
        )
        session.commit()
        return

    if not images:
        _mark_failed(
            diagnostic,
            "INFERENCE_NOT_A_PLANT",
            _GEMINI_ERROR_MESSAGES["INFERENCE_NOT_A_PLANT"],
        )
        session.commit()
        return

    try:
        allowed = _reserve_daily_inference()
    except Exception:
        logger.exception(
            "gemini_daily_counter_failed",
            diagnostic_id=str(diagnostic.id),
        )
        _mark_failed(
            diagnostic,
            "INFERENCE_UNAVAILABLE",
            _GEMINI_ERROR_MESSAGES["INFERENCE_UNAVAILABLE"],
        )
        session.commit()
        return

    if not allowed:
        _mark_failed(
            diagnostic,
            "INFERENCE_DAILY_LIMIT",
            _GEMINI_ERROR_MESSAGES["INFERENCE_DAILY_LIMIT"],
        )
        session.commit()
        return

    try:
        raw_predictions = _classify_images(
            images,
            [
                {
                    "code": label.code,
                    "kind": label.kind,
                    "name": label.name_fr,
                }
                for label in labels
            ],
        )
    except GeminiError as exc:
        _mark_failed(
            diagnostic,
            exc.code,
            _GEMINI_ERROR_MESSAGES.get(
                exc.code,
                _GEMINI_ERROR_MESSAGES["INFERENCE_UNAVAILABLE"],
            ),
        )
        session.commit()
        return
    except Exception:
        logger.exception(
            "gemini_inference_failed",
            diagnostic_id=str(diagnostic.id),
        )
        _mark_failed(
            diagnostic,
            "INFERENCE_UNAVAILABLE",
            _GEMINI_ERROR_MESSAGES["INFERENCE_UNAVAILABLE"],
        )
        session.commit()
        return

    labels_by_code = {label.code: label for label in labels}
    mapped: list[dict[str, Any]] = []
    for item in raw_predictions:
        label = labels_by_code.get(item["label_code"])
        if label is None:
            continue
        mapped.append(
            {
                "label_id": label.id,
                "confidence": item["confidence"],
            }
        )

    mapped.sort(key=lambda item: (-item["confidence"], item["label_id"]))
    mapped = mapped[:3]
    if not mapped:
        _mark_failed(
            diagnostic,
            "INFERENCE_INVALID_RESPONSE",
            _GEMINI_ERROR_MESSAGES["INFERENCE_INVALID_RESPONSE"],
        )
        session.commit()
        return

    for rank, prediction in enumerate(mapped, start=1):
        prediction["rank"] = rank
    _apply_predictions(session, diagnostic, labels, mapped)


def run_pipeline(session: Session, diagnostic_id: uuid.UUID) -> None:
    diagnostic = (
        session.execute(
            select(Diagnostic)
            .where(
                Diagnostic.id == diagnostic_id,
                Diagnostic.deleted_at.is_(None),
            )
            .with_for_update(skip_locked=True)
        )
    ).scalar_one_or_none()
    if diagnostic is None or diagnostic.status != "pending":
        return

    diagnostic.status = "processing"
    session.flush()

    if settings.INFERENCE_MODE == "stub":
        diagnostic.inference_source = "stub"
        _run_stub(session, diagnostic)
        return

    if settings.INFERENCE_MODE == "gemini":
        diagnostic.inference_source = f"gemini:{settings.GEMINI_MODEL}"
        _run_gemini(session, diagnostic)
        return

    _mark_failed(diagnostic, None, _INFERENCE_UNAVAILABLE)
    session.commit()
