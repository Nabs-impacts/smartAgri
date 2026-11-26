import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/core/i18n/app_language.dart';
import 'package:smartagri/design_system/components/language_switcher.dart';
import 'package:smartagri/design_system/tokens.dart';

import 'test_app.dart';

void main() {
  testWidgets('renders French and English and changes selection', (
    WidgetTester tester,
  ) async {
    AppLanguage value = AppLanguage.fr;
    await pumpComponent(
      tester,
      StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return LanguageSwitcher(
            value: value,
            onChanged: (AppLanguage language) =>
                setState(() => value = language),
          );
        },
      ),
    );

    expect(find.text('FR'), findsOneWidget);
    expect(find.text('EN'), findsOneWidget);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    expect(value, AppLanguage.en);
    expect(tester.widget<Text>(find.text('EN')).style!.color, AppColors.white);
    expect(
      tester.widget<Text>(find.text('FR')).style!.color,
      AppColors.primary,
    );
  });
}
