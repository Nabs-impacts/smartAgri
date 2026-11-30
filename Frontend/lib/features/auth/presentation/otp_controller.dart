import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/session/session_controller.dart';
import '../data/auth_repository.dart';
import '../data/consent_sync_service.dart';
import '../domain/auth_purpose.dart';
import '../domain/auth_session.dart';

class OtpState {
  const OtpState({this.loading = false, this.error});

  final bool loading;
  final ApiException? error;
}

class OtpController extends Notifier<OtpState> {
  @override
  OtpState build() => const OtpState();

  Future<bool> verify({
    required String phone,
    required String code,
    required AuthPurpose purpose,
  }) async {
    if (state.loading) {
      return false;
    }
    state = const OtpState(loading: true);
    try {
      final AuthSession session = await ref
          .read(authRepositoryProvider)
          .verifyOtp(phone: phone, code: code, purpose: purpose)
          .timeout(networkActionTimeout);
      await ref
          .read(sessionControllerProvider.notifier)
          .signedIn(session.tokens, true);
      unawaited(
        ref.read(consentSyncServiceProvider).retryPending(session.user.phone),
      );
      if (ref.mounted) {
        state = const OtpState();
      }
      return true;
    } on TimeoutException {
      if (ref.mounted) {
        state = OtpState(error: ApiException.timeout());
      }
      return false;
    } on ApiException catch (error) {
      if (ref.mounted) {
        state = OtpState(error: error);
      }
      return false;
    } catch (_) {
      if (ref.mounted) {
        state = const OtpState(
          error: ApiException(
            code: ApiException.unknownErrorCode,
            message: ApiException.genericMessage,
          ),
        );
      }
      return false;
    } finally {
      if (ref.mounted && state.loading) {
        state = OtpState(error: state.error);
      }
    }
  }

  Future<bool> resend({
    required String phone,
    required AuthPurpose purpose,
  }) async {
    if (state.loading) {
      return false;
    }
    state = const OtpState(loading: true);
    try {
      await ref
          .read(authRepositoryProvider)
          .requestOtp(phone: phone, purpose: purpose)
          .timeout(networkActionTimeout);
      if (ref.mounted) {
        state = const OtpState();
      }
      return true;
    } on TimeoutException {
      if (ref.mounted) {
        state = OtpState(error: ApiException.timeout());
      }
      return false;
    } on ApiException catch (error) {
      if (ref.mounted) {
        state = OtpState(error: error);
      }
      return false;
    } catch (_) {
      if (ref.mounted) {
        state = const OtpState(
          error: ApiException(
            code: ApiException.unknownErrorCode,
            message: ApiException.genericMessage,
          ),
        );
      }
      return false;
    } finally {
      if (ref.mounted && state.loading) {
        state = OtpState(error: state.error);
      }
    }
  }
}

final NotifierProvider<OtpController, OtpState> otpControllerProvider =
    NotifierProvider.autoDispose<OtpController, OtpState>(OtpController.new);
