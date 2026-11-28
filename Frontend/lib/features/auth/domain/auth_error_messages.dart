import '../../../core/i18n/app_localizations.dart';
import '../../../core/network/api_exception.dart';

bool isPhoneNotVerifiedError(ApiException exception) {
  return exception.code == 'PHONE_NOT_VERIFIED' ||
      exception.code == 'UNAUTHORIZED' ||
      exception.code == 'FORBIDDEN';
}

bool isInvalidCodeError(ApiException exception) {
  return exception.code == 'OTP_INVALID' ||
      exception.code == 'INVALID_CODE' ||
      exception.code == 'UNAUTHORIZED';
}

String loginErrorMessage(ApiException exception, AppLocalizations strings) {
  if (exception.code == 'RATE_LIMITED' || exception.statusCode == 429) {
    return strings.authErrorRateLimited;
  }
  if (exception.code == 'UNAUTHORIZED' || exception.statusCode == 401) {
    return strings.authErrorInvalidCredentials;
  }
  return authErrorMessage(exception, strings);
}

String authErrorMessage(ApiException exception, AppLocalizations strings) {
  final String code = exception.code;
  if (code == 'INVALID_PHONE') {
    return strings.authErrorInvalidPhone;
  }
  if (code == ApiException.networkErrorCode) {
    return strings.authErrorNetwork;
  }
  if (code == ApiException.timeoutCode) {
    return strings.authErrorTimeout;
  }
  if (code == 'RATE_LIMITED' || exception.statusCode == 429) {
    return strings.authErrorRateLimited;
  }
  if (code == 'CONFLICT' || exception.statusCode == 409) {
    return strings.authErrorPhoneAlreadyUsed;
  }
  if (code == 'PHONE_NOT_VERIFIED') {
    return strings.authErrorPhoneNotVerified;
  }
  if (code == 'OTP_INVALID' || code == 'INVALID_CODE') {
    return strings.authErrorOtpInvalid;
  }
  if (code == 'UNAUTHORIZED') {
    return strings.authErrorOtpInvalid;
  }
  if (code == 'FORBIDDEN' || code == 'ACCOUNT_DISABLED') {
    return strings.authErrorAccountDisabled;
  }
  return strings.authErrorGeneric;
}
