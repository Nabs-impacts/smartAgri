import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> loadArb(String name) {
  final String content = File('lib/core/i18n/$name').readAsStringSync();
  return jsonDecode(content) as Map<String, dynamic>;
}

Set<String> messageKeys(Map<String, dynamic> arb) {
  return arb.keys.where((String key) => !key.startsWith('@')).toSet();
}

Set<String> variables(String message) {
  return RegExp(r'\{([a-zA-Z_][a-zA-Z0-9_]*)[,}]')
      .allMatches(message)
      .map((RegExpMatch match) => match.group(1)!)
      .toSet();
}

void main() {
  test('the English ARB has the same keys as the French one', () {
    final Map<String, dynamic> fr = loadArb('app_fr.arb');
    final Map<String, dynamic> en = loadArb('app_en.arb');

    expect(fr['@@locale'], 'fr');
    expect(en['@@locale'], 'en');
    expect(messageKeys(en), messageKeys(fr));
    expect(
      en.keys.where((String key) => key.startsWith('@') && key != '@@locale'),
      unorderedEquals(
        fr.keys.where((String key) => key.startsWith('@') && key != '@@locale'),
      ),
    );
  });

  test('every English message keeps the same variables as French', () {
    final Map<String, dynamic> fr = loadArb('app_fr.arb');
    final Map<String, dynamic> en = loadArb('app_en.arb');

    for (final String key in messageKeys(fr)) {
      expect(
        variables(en[key] as String),
        variables(fr[key] as String),
        reason: key,
      );
    }
  });

  test('month keys are translated in English', () {
    final Map<String, dynamic> en = loadArb('app_en.arb');

    expect(en['month01'], 'January');
    expect(en['month03'], 'March');
    expect(en['month12'], 'December');
  });
}
