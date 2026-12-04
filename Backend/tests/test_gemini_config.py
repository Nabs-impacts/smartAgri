import pytest
from pydantic import ValidationError

from app.core.config import Settings

pytestmark = pytest.mark.usefixtures("block_gemini_network")


def _settings(**overrides):
    values = {
        "APP_ENV": "local",
        "INFERENCE_MODE": "gemini",
        "ALLOW_REAL_INFERENCE_OUTSIDE_PROD": False,
        "GEMINI_API_KEY": None,
    }
    values.update(overrides)
    return Settings(_env_file=None, **values)


def test_gemini_local_without_allow_refuses_to_start() -> None:
    with pytest.raises(ValidationError):
        _settings(GEMINI_API_KEY="secret")


def test_gemini_staging_without_key_refuses_to_start() -> None:
    with pytest.raises(ValidationError):
        _settings(APP_ENV="staging")


def test_gemini_production_without_key_refuses_to_start() -> None:
    with pytest.raises(ValidationError):
        _settings(APP_ENV="production")


def test_gemini_production_with_key_starts() -> None:
    loaded = _settings(APP_ENV="production", GEMINI_API_KEY="secret")
    assert loaded.INFERENCE_MODE == "gemini"
    assert loaded.GEMINI_MODEL == "gemini-2.5-flash"
    assert loaded.GEMINI_MAX_CONFIDENCE == 0.9
    assert loaded.GEMINI_MAX_IMAGES == 3
    assert loaded.GEMINI_TIMEOUT_SECONDS == 25
    assert loaded.INFERENCE_DAILY_LIMIT == 150


def test_gemini_local_with_allow_and_key_starts() -> None:
    loaded = _settings(
        ALLOW_REAL_INFERENCE_OUTSIDE_PROD=True,
        GEMINI_API_KEY="secret",
    )
    assert loaded.INFERENCE_MODE == "gemini"


def test_stub_requires_nothing() -> None:
    loaded = Settings(
        _env_file=None,
        APP_ENV="local",
        INFERENCE_MODE="stub",
        GEMINI_API_KEY=None,
    )
    assert loaded.INFERENCE_MODE == "stub"
