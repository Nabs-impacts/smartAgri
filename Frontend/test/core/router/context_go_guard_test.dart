import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

class AllowedGo {
  const AllowedGo(this.path, this.pattern, this.reason);

  final String path;
  final String pattern;
  final String reason;
}

const List<AllowedGo> allowedContextGo = <AllowedGo>[
  AllowedGo(
    'lib/features/diagnostics/presentation/diagnostic_result_page.dart',
    "'/home'",
    'action Accueil apres suppression',
  ),
  AllowedGo(
    'lib/features/cycles/presentation/cycle_detail_page.dart',
    "'/plots/",
    'retour a la liste parente apres suppression',
  ),
  AllowedGo(
    'lib/features/cycles/presentation/cycle_detail_page.dart',
    "'/home'",
    'action Accueil de repli',
  ),
  AllowedGo(
    'lib/features/cycles/presentation/harvest_form_page.dart',
    "'/home'",
    'action Accueil de repli',
  ),
  AllowedGo(
    'lib/features/cycles/presentation/activity_form_page.dart',
    "'/home'",
    'action Accueil de repli',
  ),
  AllowedGo(
    'lib/features/privacy/presentation/delete_account_page.dart',
    "'/login'",
    'suppression de compte',
  ),
  AllowedGo(
    'lib/features/home/presentation/home_shortcuts.dart',
    "'/farms'",
    "changement d'onglet",
  ),
  AllowedGo(
    'lib/features/home/presentation/home_active_cycles_section.dart',
    "'/farms'",
    "changement d'onglet",
  ),
  AllowedGo(
    'lib/features/auth/presentation/register_page.dart',
    "'/otp'",
    'connexion vers OTP',
  ),
  AllowedGo(
    'lib/features/auth/presentation/register_page.dart',
    "'/login'",
    'connexion',
  ),
  AllowedGo(
    'lib/features/auth/presentation/forgot_password_page.dart',
    "'/login",
    'connexion',
  ),
  AllowedGo(
    'lib/features/auth/presentation/login_page.dart',
    "'/otp'",
    'connexion vers OTP',
  ),
  AllowedGo(
    'lib/features/auth/presentation/login_page.dart',
    "'/forgot-password'",
    'connexion mot de passe oublie',
  ),
  AllowedGo(
    'lib/features/auth/presentation/login_page.dart',
    "'/register'",
    'connexion inscription',
  ),
  AllowedGo(
    'lib/features/auth/presentation/otp_page.dart',
    "'/register'",
    'connexion inscription',
  ),
];

List<File> dartFiles(String root) {
  final Directory directory = Directory(root);
  return directory
      .listSync(recursive: true)
      .whereType<File>()
      .where((File file) => file.path.endsWith('.dart'))
      .toList();
}

String normalize(String value) {
  return value.replaceAll(RegExp(r'\s+'), ' ');
}

List<String> goWindows(String content) {
  final List<String> windows = <String>[];
  int index = content.indexOf('context.go(');
  while (index != -1) {
    final int end = (index + 160).clamp(0, content.length);
    windows.add(normalize(content.substring(index, end)));
    index = content.indexOf('context.go(', index + 'context.go('.length);
  }
  return windows;
}

void main() {
  test('every context.go call is explicitly whitelisted', () {
    final List<String> violations = <String>[];
    for (final String root in <String>['lib/features', 'lib/core']) {
      for (final File file in dartFiles(root)) {
        final String path = file.path.replaceAll('\\', '/');
        final String content = file.readAsStringSync();
        for (final String window in goWindows(content)) {
          final bool allowed = allowedContextGo.any(
            (AllowedGo entry) =>
                entry.path == path && window.contains(entry.pattern),
          );
          if (!allowed) {
            violations.add('$path: $window');
          }
        }
      }
    }
    expect(
      violations,
      isEmpty,
      reason:
          'context.go non autorise. Utilisez context.push ou context.pop.\n'
          '${violations.join('\n')}',
    );
  });

  test('the whitelist only references existing files', () {
    for (final AllowedGo entry in allowedContextGo) {
      expect(
        File(entry.path).existsSync(),
        isTrue,
        reason: 'Fichier absent de la liste blanche : ${entry.path}',
      );
    }
  });
}
