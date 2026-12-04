import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/core/i18n/app_localizations.dart';
import 'package:smartagri/core/network/api_error_messages.dart';
import 'package:smartagri/core/network/api_exception.dart';

void main() {
  final AppLocalizations strings = lookupAppLocalizations(const Locale('fr'));

  test('maps network, timeout, not found and conflict errors', () {
    expect(
      apiErrorMessage(ApiException.network(), strings),
      strings.errorNetwork,
    );
    expect(
      apiErrorMessage(
        const ApiException(code: 'TIMEOUT', message: ''),
        strings,
      ),
      strings.errorTimeout,
    );
    expect(
      apiErrorMessage(
        const ApiException(statusCode: 404, code: 'NOT_FOUND', message: ''),
        strings,
      ),
      strings.errorNotFound,
    );
    expect(
      apiErrorMessage(
        const ApiException(statusCode: 409, code: 'CONFLICT', message: ''),
        strings,
      ),
      strings.errorConflict,
    );
  });

  test('shows the plan limit for a quota error', () {
    final String message = apiErrorMessage(
      const ApiException(
        statusCode: 403,
        code: 'QUOTA_EXCEEDED',
        message: 'Quota dépassé',
        details: <String, dynamic>{'metric': 'plots', 'limit': 5, 'used': 5},
      ),
      strings,
    );

    expect(
      message,
      'Vous avez atteint la limite de votre formule (5 parcelles).',
    );
  });

  test('explains that a plot is not synchronized yet', () {
    expect(
      apiErrorMessage(
        const ApiException(code: 'PLOT_NOT_SYNCED', message: ''),
        strings,
      ),
      strings.diagnosticPlotNotSynced,
    );
  });

  test('falls back to the generic message', () {
    expect(
      apiErrorMessage(
        const ApiException(code: 'UNKNOWN_ERROR', message: ''),
        strings,
      ),
      strings.errorGeneric,
    );
  });

  test('maps 502, 503 and 504 to the service unavailable message', () {
    for (final int status in <int>[502, 503, 504]) {
      expect(
        apiErrorMessage(
          ApiException(
            statusCode: status,
            code: ApiException.serviceUnavailableCode,
            message: '',
          ),
          strings,
        ),
        strings.errorServiceUnavailable,
      );
    }
    expect(
      apiErrorMessage(
        const ApiException(
          statusCode: 500,
          code: ApiException.unknownErrorCode,
          message: '',
        ),
        strings,
      ),
      strings.errorInternal,
    );
  });

  test('maps the inference error codes', () {
    expect(
      apiErrorMessage(
        const ApiException(code: 'INFERENCE_UNAVAILABLE', message: ''),
        strings,
      ),
      strings.errorInferenceUnavailable,
    );
    expect(
      apiErrorMessage(
        const ApiException(code: 'INFERENCE_RATE_LIMITED', message: ''),
        strings,
      ),
      strings.errorInferenceRateLimited,
    );
    expect(
      apiErrorMessage(
        const ApiException(code: 'INFERENCE_INVALID_RESPONSE', message: ''),
        strings,
      ),
      strings.errorInferenceInvalidResponse,
    );
    expect(
      apiErrorMessage(
        const ApiException(code: 'INFERENCE_NOT_A_PLANT', message: ''),
        strings,
      ),
      strings.errorInferenceNotAPlant,
    );
    expect(
      apiErrorMessage(
        const ApiException(code: 'INFERENCE_DAILY_LIMIT', message: ''),
        strings,
      ),
      strings.errorInferenceDailyLimit,
    );
    expect(
      apiErrorMessage(
        const ApiException(code: 'INFERENCE_NOT_A_PLANT', message: ''),
        strings,
      ),
      'Photo non exploitable : prenez une photo nette d\'une feuille.',
    );
  });

  test('localizes the inference error codes in English', () {
    final AppLocalizations english = lookupAppLocalizations(const Locale('en'));
    expect(
      apiErrorMessage(
        const ApiException(code: 'INFERENCE_DAILY_LIMIT', message: ''),
        english,
      ),
      english.errorInferenceDailyLimit,
    );
    expect(english.errorInferenceDailyLimit, contains('tomorrow'));
  });

  test('localizes the service unavailable message in English', () {
    final AppLocalizations english = lookupAppLocalizations(const Locale('en'));
    expect(
      apiErrorMessage(
        const ApiException(
          statusCode: 503,
          code: ApiException.serviceUnavailableCode,
          message: '',
        ),
        english,
      ),
      english.errorServiceUnavailable,
    );
    expect(english.errorServiceUnavailable, contains('temporarily'));
  });
}
