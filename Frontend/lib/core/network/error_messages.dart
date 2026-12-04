import 'dart:async';

import '../i18n/app_localizations.dart';
import 'api_exception.dart';

const Duration networkActionTimeout = Duration(seconds: 45);
const Duration localWriteTimeout = Duration(seconds: 15);
const Duration refreshGestureTimeout = Duration(seconds: 20);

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
  'SERVICE_UNAVAILABLE',
  'INVALID_PHONE',
  'PLOT_NOT_SYNCED',
  'IMAGE_PROCESSING',
  'IMAGE_COMPRESSION_TIMEOUT',
  'PHOTO_UPLOAD_FAILED',
  'ACCOUNT_OWNER_CONFLICT',
  'INFERENCE_UNAVAILABLE',
  'INFERENCE_RATE_LIMITED',
  'INFERENCE_INVALID_RESPONSE',
  'INFERENCE_NOT_A_PLANT',
  'INFERENCE_DAILY_LIMIT',
};

String localizedErrorMessage(
  Object error,
  AppLocalizations strings, {
  String? Function(Object error)? domainMessage,
}) {
  if (error is ApiException) {
    return apiErrorMessage(error, strings);
  }
  if (error is TimeoutException) {
    return strings.errorTimeout;
  }
  final String? domain = domainMessage?.call(error);
  if (domain != null) {
    return domain;
  }
  return strings.errorGeneric;
}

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
    case 'SERVICE_UNAVAILABLE':
      return strings.errorServiceUnavailable;
    case 'INVALID_PHONE':
      return strings.authErrorInvalidPhone;
    case 'PLOT_NOT_SYNCED':
      return strings.diagnosticPlotNotSynced;
    case 'IMAGE_PROCESSING':
      return strings.diagnosticPhotoProcessingFailed;
    case 'IMAGE_COMPRESSION_TIMEOUT':
      return strings.diagnosticPhotoCompressionTimeout;
    case 'PHOTO_UPLOAD_FAILED':
      return strings.diagnosticPhotoUploadFailed;
    case 'ACCOUNT_OWNER_CONFLICT':
      return strings.privacyOwnerConflict;
    case 'INFERENCE_UNAVAILABLE':
      return strings.errorInferenceUnavailable;
    case 'INFERENCE_RATE_LIMITED':
      return strings.errorInferenceRateLimited;
    case 'INFERENCE_INVALID_RESPONSE':
      return strings.errorInferenceInvalidResponse;
    case 'INFERENCE_NOT_A_PLANT':
      return strings.errorInferenceNotAPlant;
    case 'INFERENCE_DAILY_LIMIT':
      return strings.errorInferenceDailyLimit;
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
    case 502:
    case 503:
    case 504:
      return strings.errorServiceUnavailable;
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
