import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/design_system/components/app_card.dart';
import 'package:smartagri/features/farms/domain/farm.dart';

import 'farms_test_app.dart';
import 'farms_test_data.dart';

void main() {
  testWidgets('builds only visible farm cards and scrolls to the last', (
    WidgetTester tester,
  ) async {
    final List<Farm> farms = <Farm>[
      for (int index = 0; index < 500; index++)
        sampleFarm(id: 'farm-$index', name: 'Ferme $index'),
    ];

    await pumpFarmsApp(tester, farms: farms);

    expect(find.byType(AppCard).evaluate().length, lessThan(30));
    expect(find.byKey(const Key('farm_card_farm-0')), findsOneWidget);
    expect(find.byKey(const Key('farm_card_farm-499')), findsNothing);

    await tester.scrollUntilVisible(
      find.byKey(const Key('farm_card_farm-499')),
      2000,
      maxScrolls: 100,
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('farm_card_farm-499')), findsOneWidget);
    expect(find.byType(RefreshIndicator), findsOneWidget);
  });
}
