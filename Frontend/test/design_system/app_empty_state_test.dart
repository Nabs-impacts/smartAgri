import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/design_system/app_icons.dart';
import 'package:smartagri/design_system/components/app_empty_state.dart';
import 'package:smartagri/design_system/components/app_text_button.dart';
import 'package:smartagri/design_system/theme.dart';

const List<String> illustrationAssets = <String>[
  'assets/illustrations/empty_farm.svg',
  'assets/illustrations/empty_crop.svg',
  'assets/illustrations/empty_tips.svg',
  'assets/illustrations/offline.svg',
  'assets/illustrations/empty_scan.svg',
];

Widget wrap(Widget child) {
  return MaterialApp(
    theme: AppTheme.light,
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  testWidgets(
    'full variant shows the illustration, title, message and action',
    (WidgetTester tester) async {
      bool tapped = false;
      await tester.pumpWidget(
        wrap(
          AppEmptyState.full(
            illustration: illustrationAssets.first,
            title: 'Aucune exploitation',
            message: 'Ajoutez votre première exploitation.',
            action: AppTextButton(
              label: 'Créer',
              onPressed: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Aucune exploitation'), findsOneWidget);
      expect(find.text('Ajoutez votre première exploitation.'), findsOneWidget);
      expect(find.text('Créer'), findsOneWidget);
      final SvgPicture picture = tester.widget<SvgPicture>(
        find.byType(SvgPicture),
      );
      expect(picture.excludeFromSemantics, isTrue);

      await tester.tap(find.text('Créer'));
      expect(tapped, isTrue);
    },
  );

  testWidgets('compact variant shows an icon, one sentence and a text button', (
    WidgetTester tester,
  ) async {
    bool tapped = false;
    await tester.pumpWidget(
      wrap(
        AppEmptyState.compact(
          icon: AppIcons.offline,
          message: 'Disponible avec une connexion Internet.',
          actionLabel: 'Réessayer',
          onAction: () => tapped = true,
        ),
      ),
    );

    expect(find.byIcon(AppIcons.offline), findsOneWidget);
    expect(
      find.text('Disponible avec une connexion Internet.'),
      findsOneWidget,
    );
    expect(find.byType(AppTextButton), findsOneWidget);

    await tester.tap(find.text('Réessayer'));
    expect(tapped, isTrue);
  });

  test('declares the illustration folder in pubspec.yaml', () {
    final String pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, contains('- assets/illustrations/'));
  });

  testWidgets('all five illustrations load from the bundle', (
    WidgetTester tester,
  ) async {
    for (final String asset in illustrationAssets) {
      final ByteData data = await rootBundle.load(asset);
      expect(data.lengthInBytes, greaterThan(0), reason: asset);
    }
  });

  for (final ThemeData theme in <ThemeData>[AppTheme.light, AppTheme.dark]) {
    testWidgets('renders both variants in ${theme.brightness.name}', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            body: Column(
              children: <Widget>[
                AppEmptyState.full(
                  illustration: illustrationAssets.first,
                  title: 'Aucune exploitation',
                  message: 'Ajoutez votre première exploitation.',
                ),
                AppEmptyState.compact(
                  icon: AppIcons.offline,
                  message: 'Disponible avec une connexion Internet.',
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Aucune exploitation'), findsOneWidget);
      expect(
        find.text('Disponible avec une connexion Internet.'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
