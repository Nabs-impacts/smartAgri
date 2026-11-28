import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('lib does not contain hardcoded accented French text', () {
    final RegExp accented = RegExp(r'[éèêëàâäôöûüùçîïœÉÈÊÀÂÔÛÙÇÎÏ]');
    final List<String> allowed = <String>[
      'lib/core/config/app_config.dart',
      'lib/features/dev_gallery/design_gallery_page.dart',
    ];
    final List<String> offenders = <String>[];
    for (final FileSystemEntity entity in Directory(
      'lib',
    ).listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) {
        continue;
      }
      final String normalized = entity.path.replaceAll('\\', '/');
      if (normalized.contains('/app_localizations') ||
          allowed.contains(normalized)) {
        continue;
      }
      final String content = entity.readAsStringSync();
      if (accented.hasMatch(content)) {
        offenders.add(normalized);
      }
    }

    expect(offenders, isEmpty, reason: offenders.join(', '));
  });
}
