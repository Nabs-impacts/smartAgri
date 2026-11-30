import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/session/session_controller.dart';
import '../data/auth_repository.dart';
import '../data/consent_sync_service.dart';
import '../domain/auth_purpose.dart';
import '../domain/auth_session.dart';

class LoginState {
  const LoginState({this.loading = false, this.error});

  final bool loading;
  final ApiException? error;
}

class LoginController extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginState();

  Future<bool> submit({
    required String phone,
    required String password,
    required bool rememberMe,
  }) async {
    if (state.loading) {
      return false;
    }
    state = const LoginState(loading: true);
    try {
      final AuthSession session = await ref
          .read(authRepositoryProvider)
          .login(phone: phone, password: password)
          .timeout(networkActionTimeout);
      await ref
          .read(sessionControllerProvider.notifier)
          .signedIn(session.tokens, rememberMe);
      unawaited(
        ref.read(consentSyncServiceProvider).retryPending(session.user.phone),
      );
      if (ref.mounted) {
        state = const LoginState();
      }
      return true;
    } on TimeoutException {
      if (ref.mounted) {
        state = LoginState(error: ApiException.timeout());
      }
      return false;
    } on ApiException catch (error) {
      if (ref.mounted) {
        state = LoginState(error: error);
      }
      return false;
    } catch (_) {
      if (ref.mounted) {
        state = const LoginState(
          error: ApiException(
            code: ApiException.unknownErrorCode,
            message: ApiException.genericMessage,
          ),
        );
      }
      return false;
    } finally {
      if (ref.mounted && state.loading) {
        state = LoginState(error: state.error);
      }
    }
  }

  Future<bool> requestCode({
    required String phone,
    required AuthPurpose purpose,
  }) async {
    if (state.loading) {
      return false;
    }
    state = const LoginState(loading: true);
    try {
      await ref
          .read(authRepositoryProvider)
          .requestOtp(phone: phone, purpose: purpose)
          .timeout(networkActionTimeout);
      if (ref.mounted) {
        state = const LoginState();
      }
      return true;
    } on TimeoutException {
      if (ref.mounted) {
        state = LoginState(error: ApiException.timeout());
      }
      return false;
    } on ApiException catch (error) {
      if (ref.mounted) {
        state = LoginState(error: error);
      }
      return false;
    } catch (_) {
      if (ref.mounted) {
        state = const LoginState(
          error: ApiException(
            code: ApiException.unknownErrorCode,
            message: ApiException.genericMessage,
          ),
        );
      }
      return false;
    } finally {
      if (ref.mounted && state.loading) {
        state = LoginState(error: state.error);
      }
    }
  }
}

final NotifierProvider<LoginController, LoginState> loginControllerProvider =
    NotifierProvider.autoDispose<LoginController, LoginState>(
      LoginController.new,
    );
