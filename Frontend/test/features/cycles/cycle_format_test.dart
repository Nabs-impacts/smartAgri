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

class _FakeStrings implements AppLocalizations {
  _FakeStrings(this._months);

  final List<String> _months;

  @override
  String get month01 => _months[0];

  @override
  String get month02 => _months[1];

  @override
  String get month03 => _months[2];

  @override
  String get month04 => _months[3];

  @override
  String get month05 => _months[4];

  @override
  String get month06 => _months[5];

  @override
  String get month07 => _months[6];

  @override
  String get month08 => _months[7];

  @override
  String get month09 => _months[8];

  @override
  String get month10 => _months[9];

  @override
  String get month11 => _months[10];

  @override
  String get month12 => _months[11];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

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

  test('every month resolves from the current localizations', () {
    final AppLocalizations fr = lookupAppLocalizations(const Locale('fr'));
    for (int month = 1; month <= 12; month++) {
      expect(monthName(fr, month), _frenchMonths[month - 1]);
    }
  });

  test('month names follow the current language', () {
    final AppLocalizations fr = lookupAppLocalizations(const Locale('fr'));
    final AppLocalizations ha = _FakeStrings(<String>[
      'wata01',
      'wata02',
      'wata03',
      'wata04',
      'wata05',
      'wata06',
      'wata07',
      'wata08',
      'wata09',
      'wata10',
      'wata11',
      'wata12',
    ]);
    final AppLocalizations dje = _FakeStrings(<String>[
      'handu01',
      'handu02',
      'handu03',
      'handu04',
      'handu05',
      'handu06',
      'handu07',
      'handu08',
      'handu09',
      'handu10',
      'handu11',
      'handu12',
    ]);
    final DateTime date = DateTime(2026, 3, 3);

    expect(formatLongDate(fr, date), '3 mars 2026');
    expect(formatMonthYear(fr, date), 'mars 2026');
    expect(formatLongDate(ha, date), '3 wata03 2026');
    expect(formatMonthYear(ha, date), 'wata03 2026');
    expect(formatLongDate(dje, date), '3 handu03 2026');
    expect(formatMonthYear(dje, date), 'handu03 2026');
    expect(monthName(ha, 12), 'wata12');
    expect(monthName(dje, 1), 'handu01');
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
