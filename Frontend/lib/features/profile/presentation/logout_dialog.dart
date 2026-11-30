import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/network/error_messages.dart';
import '../../../design_system/components/app_text_button.dart';
import '../../auth/data/auth_repository.dart';

class LogoutInProgressController extends Notifier<bool> {
  @override
  bool build() => false;

  void set(bool value) {
    state = value;
  }
}

final NotifierProvider<LogoutInProgressController, bool>
logoutInProgressProvider = NotifierProvider<LogoutInProgressController, bool>(
  LogoutInProgressController.new,
);

Future<void> confirmLogout(
  BuildContext context,
  WidgetRef ref,
  AppLocalizations strings,
) async {
  if (ref.read(logoutInProgressProvider)) {
    return;
  }
  final bool? confirmed = await showDialog<bool>(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        title: Text(strings.profileLogout),
        content: Text(strings.profileLogoutMessage),
        actions: <Widget>[
          AppTextButton(
            key: const Key('profile_logout_cancel'),
            label: strings.profileLogoutCancel,
            variant: AppTextButtonVariant.muted,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppTextButton(
            key: const Key('profile_logout_confirm'),
            label: strings.profileLogout,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      );
    },
  );
  if (confirmed != true ||
      !context.mounted ||
      ref.read(logoutInProgressProvider)) {
    return;
  }
  final LogoutInProgressController busy = ref.read(
    logoutInProgressProvider.notifier,
  );
  busy.set(true);
  try {
    await ref
        .read(authRepositoryProvider)
        .logout()
        .timeout(networkActionTimeout);
  } catch (error) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(localizedErrorMessage(error, strings))),
      );
    }
  } finally {
    try {
      busy.set(false);
    } catch (_) {}
  }
}
