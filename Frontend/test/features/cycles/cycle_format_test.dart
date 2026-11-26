import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/core/i18n/app_localizations.dart';
import 'package:smartagri/features/cycles/presentation/cycle_format.dart';

const List<String> _frenchMonths = <String>[
  'janvier',
  'février',
  'mars',
  'avril',
  'mai',
  'juin',
  'juillet',
  'août',
  'septembre',
  'octobre',
  'novembre',
  'décembre',
];

const List<String> _englishMonths = <String>[
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

void main() {
  test('formats amounts in FCFA with narrow no-break spaces', () {
    expect(formatXof(12500), '12\u202F500 FCFA');
    expect(formatXof(0), '0 FCFA');
    expect(formatXof(1234567), '1\u202F234\u202F567 FCFA');
    expect(formatXof(-2500), '-2\u202F500 FCFA');
  });

  test('formats kilograms with at most one decimal', () {
    expect(formatKg(100), '100 kg');
    expect(formatKg(100.5), '100,5 kg');
    expect(formatKg(100.04), '100 kg');
    expect(formatKg(0), '0 kg');
    expect(formatKgPerHa(50), '50 kg/ha');
    expect(formatKgPerHa(12.34), '12,3 kg/ha');
  });

  test('formats long and short dates and month names', () {
    final AppLocalizations fr = lookupAppLocalizations(const Locale('fr'));
    final DateTime date = DateTime(2026, 11, 3);
    expect(formatLongDate(fr, date), '3 novembre 2026');
    expect(formatShortDate(date), '03/11/2026');
    expect(formatMonthYear(fr, date), 'novembre 2026');
    expect(monthName(fr, 1), 'janvier');
    expect(monthName(fr, 8), 'août');
    expect(monthName(fr, 0), '');
    expect(monthName(fr, 13), '');
  });

  test('formats a long date in English with the real texts', () {
    final AppLocalizations en = lookupAppLocalizations(const Locale('en'));
    final DateTime date = DateTime(2026, 3, 3);
    expect(formatLongDate(en, date), '3 March 2026');
    expect(formatMonthYear(en, date), 'March 2026');
    expect(monthName(en, 8), 'August');
    expect(monthName(en, 12), 'December');
  });

  test('every month resolves from the current localizations', () {
    final AppLocalizations fr = lookupAppLocalizations(const Locale('fr'));
    final AppLocalizations en = lookupAppLocalizations(const Locale('en'));
    for (int month = 1; month <= 12; month++) {
      expect(monthName(fr, month), _frenchMonths[month - 1]);
      expect(monthName(en, month), _englishMonths[month - 1]);
    }
  });

  test('no hard-coded month list remains in lib', () {
    final List<String> offenders = <String>[];
    for (final FileSystemEntity entity in Directory(
      'lib',
    ).listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) {
        continue;
      }
      final String path = entity.path.replaceAll('\\', '/');
      if (path.contains('/core/i18n/')) {
        continue;
      }
      final String content = entity.readAsStringSync();
      for (final String month in _frenchMonths) {
        if (content.contains("'$month'")) {
          offenders.add('$path: $month');
        }
      }
      for (final String month in _englishMonths) {
        if (content.contains("'$month'")) {
          offenders.add('$path: $month');
        }
      }
    }
    expect(offenders, isEmpty);
  });

  test('formats quantities with an optional unit', () {
    expect(formatQuantity(2.5, 'kg'), '2,5 kg');
    expect(formatQuantity(2, null), '2');
    expect(formatDecimalInput(3.0), '3');
    expect(formatDecimalInput(3.25), '3,3');
  });
}
