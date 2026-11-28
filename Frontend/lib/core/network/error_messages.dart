import '../i18n/app_localizations.dart';
import 'api_exception.dart';

const Set<String> knownApiErrorCodes = <String>{
  'VALIDATION_ERROR',
  'UNAUTHORIZED',
  'FORBIDDEN',
  'NOT_FOUND',
  'CONFLICT',
  'RATE_LIMITED',
  'QUOTA_EXCEEDED',
  'UPLOAD_INVALID',
  'PAYMENT_FAILED',
  'INVALID_SIGNATURE',
  'INTERNAL_ERROR',
  'NETWORK_ERROR',
  'TIMEOUT',
  'INVALID_PHONE',
  'PLOT_NOT_SYNCED',
  'IMAGE_PROCESSING',
  'PHOTO_UPLOAD_FAILED',
  'ACCOUNT_OWNER_CONFLICT',
};

String apiErrorMessage(ApiException exception, AppLocalizations strings) {
  final String? localized = apiErrorMessageForCode(
    exception.code,
    strings,
    details: exception.details,
  );
  if (localized != null) {
    return localized;
  }
  final String? statusMessage = apiErrorMessageForStatus(
    exception.statusCode,
    strings,
  );
  if (statusMessage != null) {
    return statusMessage;
  }
  final String serverMessage = exception.message.trim();
  if (serverMessage.isNotEmpty) {
    return serverMessage;
  }
  return strings.errorGeneric;
}

String? apiErrorMessageForCode(
  String? code,
  AppLocalizations strings, {
  Object? details,
}) {
  switch (code) {
    case 'VALIDATION_ERROR':
      return strings.errorValidation;
    case 'UNAUTHORIZED':
      return strings.errorUnauthorized;
    case 'FORBIDDEN':
      return strings.errorForbidden;
    case 'NOT_FOUND':
      return strings.errorNotFound;
    case 'CONFLICT':
      return strings.errorConflict;
    case 'RATE_LIMITED':
      return strings.errorRateLimited;
    case 'QUOTA_EXCEEDED':
      final int? limit = _detailLimit(details);
      if (limit != null) {
        return strings.errorQuotaExceeded('$limit');
      }
      return strings.errorQuotaExceededNoLimit;
    case 'UPLOAD_INVALID':
      return strings.errorUploadInvalid;
    case 'PAYMENT_FAILED':
      return strings.errorPaymentFailed;
    case 'INVALID_SIGNATURE':
      return strings.errorInvalidSignature;
    case 'INTERNAL_ERROR':
      return strings.errorInternal;
    case 'NETWORK_ERROR':
      return strings.errorNetwork;
    case 'TIMEOUT':
      return strings.errorTimeout;
    case 'INVALID_PHONE':
      return strings.authErrorInvalidPhone;
    case 'PLOT_NOT_SYNCED':
      return strings.diagnosticPlotNotSynced;
    case 'IMAGE_PROCESSING':
      return strings.diagnosticPhotoProcessingFailed;
    case 'PHOTO_UPLOAD_FAILED':
      return strings.diagnosticPhotoUploadFailed;
    case 'ACCOUNT_OWNER_CONFLICT':
      return strings.privacyOwnerConflict;
    default:
      return null;
  }
}

String? apiErrorMessageForStatus(int? statusCode, AppLocalizations strings) {
  switch (statusCode) {
    case 401:
      return strings.errorUnauthorized;
    case 403:
      return strings.errorForbidden;
    case 404:
      return strings.errorNotFound;
    case 409:
      return strings.errorConflict;
    case 429:
      return strings.errorRateLimited;
    default:
      if (statusCode != null && statusCode >= 500) {
        return strings.errorInternal;
      }
      return null;
  }
}

int? _detailLimit(Object? details) {
  if (details is Map) {
    final Object? limit = details['limit'];
    if (limit is num) {
      return limit.toInt();
    }
    if (limit is String) {
      return int.tryParse(limit);
    }
  }
  return null;
}
