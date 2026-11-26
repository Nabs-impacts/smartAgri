import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/design_system/app_palette.dart';
import 'package:smartagri/design_system/theme.dart';
import 'package:smartagri/design_system/tokens.dart';

const String _hausaSample = 'Ɓɗƙƴ ɲŋ ãẽõ';

List<MapEntry<String, TextStyle>> _appStyles() {
  return <MapEntry<String, TextStyle>>[
    MapEntry<String, TextStyle>('displayAccent', AppTextStyles.displayAccent),
    MapEntry<String, TextStyle>('display', AppTextStyles.display),
    MapEntry<String, TextStyle>('headline', AppTextStyles.headline),
    MapEntry<String, TextStyle>('title', AppTextStyles.title),
    MapEntry<String, TextStyle>('subtitle', AppTextStyles.subtitle),
    MapEntry<String, TextStyle>('body', AppTextStyles.body),
    MapEntry<String, TextStyle>('label', AppTextStyles.label),
    MapEntry<String, TextStyle>('caption', AppTextStyles.caption),
  ];
}

List<MapEntry<String, TextStyle>> _themeStyles(TextTheme theme) {
  return <MapEntry<String, TextStyle>>[
    MapEntry<String, TextStyle>('displayLarge', theme.displayLarge!),
    MapEntry<String, TextStyle>('displayMedium', theme.displayMedium!),
    MapEntry<String, TextStyle>('displaySmall', theme.displaySmall!),
    MapEntry<String, TextStyle>('headlineLarge', theme.headlineLarge!),
    MapEntry<String, TextStyle>('headlineMedium', theme.headlineMedium!),
    MapEntry<String, TextStyle>('headlineSmall', theme.headlineSmall!),
    MapEntry<String, TextStyle>('titleLarge', theme.titleLarge!),
    MapEntry<String, TextStyle>('titleMedium', theme.titleMedium!),
    MapEntry<String, TextStyle>('titleSmall', theme.titleSmall!),
    MapEntry<String, TextStyle>('bodyLarge', theme.bodyLarge!),
    MapEntry<String, TextStyle>('bodyMedium', theme.bodyMedium!),
    MapEntry<String, TextStyle>('bodySmall', theme.bodySmall!),
    MapEntry<String, TextStyle>('labelLarge', theme.labelLarge!),
    MapEntry<String, TextStyle>('labelMedium', theme.labelMedium!),
    MapEntry<String, TextStyle>('labelSmall', theme.labelSmall!),
  ];
}

void main() {
  test('displayAccent uses Anton with Plus Jakarta Sans and Noto Sans', () {
    expect(AppTextStyles.displayAccent.fontFamily, 'Anton');
    expect(AppTextStyles.displayAccent.fontFamilyFallback, <String>[
      'PlusJakartaSans',
      'NotoSans',
    ]);
    expect(AppTextStyles.displayAccent.fontWeight, FontWeight.w800);
  });

  test('every AppTextStyles style falls back to Noto Sans', () {
    for (final MapEntry<String, TextStyle> entry in _appStyles()) {
      expect(
        entry.value.fontFamilyFallback,
        contains(AppTypography.fallbackFamily),
        reason: entry.key,
      );
    }
  });

  test('every light and dark textTheme style falls back to Noto Sans', () {
    for (final AppPalette palette in <AppPalette>[
      AppPalette.light,
      AppPalette.dark,
    ]) {
      final ThemeData theme = palette.isDark ? AppTheme.dark : AppTheme.light;
      for (final MapEntry<String, TextStyle> entry in _themeStyles(
        theme.textTheme,
      )) {
        expect(
          entry.value.fontFamilyFallback,
          contains(AppTypography.fallbackFamily),
          reason: '${palette.brightness.name}.${entry.key}',
        );
      }
    }
  });

  test('themed system components inherit the Noto Sans fallback', () {
    for (final AppPalette palette in <AppPalette>[
      AppPalette.light,
      AppPalette.dark,
    ]) {
      final ThemeData theme = palette.isDark ? AppTheme.dark : AppTheme.light;
      final Map<String, TextStyle?> styles = <String, TextStyle?>{
        'appBar': theme.appBarTheme.titleTextStyle,
        'dialogTitle': theme.dialogTheme.titleTextStyle,
        'dialogContent': theme.dialogTheme.contentTextStyle,
        'snackBar': theme.snackBarTheme.contentTextStyle,
        'inputHint': theme.inputDecorationTheme.hintStyle,
        'inputLabel': theme.inputDecorationTheme.labelStyle,
        'inputFloatingLabel': theme.inputDecorationTheme.floatingLabelStyle,
        'inputError': theme.inputDecorationTheme.errorStyle,
        'chip': theme.chipTheme.labelStyle,
        'tooltip': theme.tooltipTheme.textStyle,
        'popupMenu': theme.popupMenuTheme.textStyle,
        'timePickerHelp': theme.timePickerTheme.helpTextStyle,
        'textButton': theme.textButtonTheme.style?.textStyle?.resolve(
          const <WidgetState>{},
        ),
        'filledButton': theme.filledButtonTheme.style?.textStyle?.resolve(
          const <WidgetState>{},
        ),
        'outlinedButton': theme.outlinedButtonTheme.style?.textStyle?.resolve(
          const <WidgetState>{},
        ),
        'navigationLabel': theme.navigationBarTheme.labelTextStyle?.resolve(
          const <WidgetState>{},
        ),
      };
      for (final MapEntry<String, TextStyle?> entry in styles.entries) {
        expect(
          entry.value?.fontFamilyFallback,
          contains(AppTypography.fallbackFamily),
          reason: '${palette.brightness.name}.${entry.key}',
        );
      }
    }
  });

  test('the type scale stays within the agreed sizes', () {
    expect(AppTextStyles.displayAccent.fontSize, inInclusiveRange(32, 40));
    expect(AppTextStyles.display.fontSize, inInclusiveRange(32, 40));
    expect(AppTextStyles.headline.fontSize, 24);
    expect(AppTextStyles.title.fontSize, inInclusiveRange(18, 20));
    expect(AppTextStyles.subtitle.fontSize, inInclusiveRange(18, 20));
    expect(AppTextStyles.body.fontSize, 16);
    expect(AppTextStyles.label.fontSize, 14);
    expect(AppTextStyles.caption.fontSize, 12);
  });

  test('pubspec declares Noto Sans with five weights', () {
    final String pubspec = File('pubspec.yaml').readAsStringSync();
    final int start = pubspec.indexOf('family: NotoSans');
    expect(start, greaterThanOrEqualTo(0));
    final int end = pubspec.indexOf('- family:', start + 1);
    final String block = end < 0
        ? pubspec.substring(start)
        : pubspec.substring(start, end);

    expect(block, contains('assets/fonts/NotoSans-Regular.ttf'));
    expect(block, contains('assets/fonts/NotoSans-Medium.ttf'));
    expect(block, contains('assets/fonts/NotoSans-SemiBold.ttf'));
    expect(block, contains('assets/fonts/NotoSans-Bold.ttf'));
    expect(block, contains('assets/fonts/NotoSans-ExtraBold.ttf'));
    for (final String weight in <String>['400', '500', '600', '700', '800']) {
      expect(block, contains('weight: $weight'));
    }
    expect('- asset: assets/fonts/NotoSans-'.allMatches(block), hasLength(5));
  });

  test('pubspec declares Anton and Plus Jakarta Sans', () {
    final String pubspec = File('pubspec.yaml').readAsStringSync();

    expect(pubspec, contains('family: Anton'));
    expect(pubspec, contains('assets/fonts/Anton-Regular.ttf'));
    expect(pubspec, contains('family: PlusJakartaSans'));
    expect(pubspec, contains('assets/fonts/PlusJakartaSans-ExtraBold.ttf'));
  });

  testWidgets('the theme reads text colors from the current palette', (
    WidgetTester tester,
  ) async {
    for (final AppPalette palette in <AppPalette>[
      AppPalette.light,
      AppPalette.dark,
    ]) {
      final ThemeData theme = palette.isDark ? AppTheme.dark : AppTheme.light;
      expect(theme.textTheme.bodyLarge?.color, palette.ink);
      expect(theme.textTheme.headlineLarge?.color, palette.ink);
      expect(theme.textTheme.labelLarge?.color, palette.ink);
      expect(theme.textTheme.bodyLarge?.fontFamily, AppTypography.fontFamily);
    }
  });

  testWidgets('every text style renders the Hausa letters', (
    WidgetTester tester,
  ) async {
    final List<TextStyle> styles = <TextStyle>[
      for (final MapEntry<String, TextStyle> entry in _appStyles()) entry.value,
      for (final MapEntry<String, TextStyle> entry in _themeStyles(
        AppTheme.light.textTheme,
      ))
        entry.value,
      for (final MapEntry<String, TextStyle> entry in _themeStyles(
        AppTheme.dark.textTheme,
      ))
        entry.value,
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (int index = 0; index < styles.length; index++)
                  Text(
                    _hausaSample,
                    key: Key('hausa_$index'),
                    style: styles[index],
                  ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.text(_hausaSample), findsNWidgets(styles.length));
    expect(tester.takeException(), isNull);
  });
}
