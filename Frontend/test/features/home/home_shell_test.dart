import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:smartagri/core/router/app_router.dart';
import 'package:smartagri/core/sync/sync_status.dart';
import 'package:smartagri/design_system/theme.dart';
import 'package:smartagri/design_system/tokens.dart';
import 'package:smartagri/design_system/components/app_bottom_nav.dart';
import 'package:smartagri/features/diagnostics/presentation/diagnostic_new_page.dart';
import 'package:smartagri/features/farms/presentation/farms_page.dart';
import 'package:smartagri/features/home/home_page.dart';
import 'package:smartagri/features/more/presentation/more_page.dart';
import 'package:smartagri/features/tips/presentation/tips_page.dart';

import '../app_test_utils.dart';

Future<ProviderContainer> pumpShell(
  WidgetTester tester, {
  SyncSnapshot? syncStatus,
  ThemeData? theme,
  Size size = const Size(800, 2400),
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final ProviderContainer container = await buildTestContainer(
    meRepository: FakeMeRepository(sampleMeData()),
    syncStatus: syncStatus,
  );
  final GoRouter router = container.read(routerProvider);
  await tester.pumpWidget(
    testRouterApp(container, router, theme: theme, textScale: textScale),
  );
  await tester.pumpAndSettle();
  return container;
}

void main() {
  testWidgets('renders the four tabs and switches between them', (
    WidgetTester tester,
  ) async {
    await pumpShell(tester);

    final AppBottomNav nav = tester.widget<AppBottomNav>(
      find.byType(AppBottomNav),
    );
    expect(nav.items.map((AppNavItem item) => item.label), <String>[
      'Accueil',
      'Champs',
      'Conseils',
      'Plus',
    ]);
    expect(find.byType(HomePage), findsOneWidget);

    await tester.tap(find.byKey(const Key('app_bottom_nav_1')));
    await tester.pumpAndSettle();
    expect(find.byType(FarmsPage), findsOneWidget);

    await tester.tap(find.byKey(const Key('app_bottom_nav_2')));
    await tester.pumpAndSettle();
    expect(find.byType(TipsPage), findsOneWidget);
    expect(find.text('Vos recommandations'), findsOneWidget);

    await tester.tap(find.byKey(const Key('app_bottom_nav_3')));
    await tester.pumpAndSettle();
    expect(find.byType(MorePage), findsOneWidget);
    expect(find.text('Amina Diallo'), findsOneWidget);

    await tester.tap(find.byKey(const Key('app_bottom_nav_0')));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text('AMINA'), findsOneWidget);
  });

  testWidgets('the central scanner opens the diagnostic route', (
    WidgetTester tester,
  ) async {
    await pumpShell(tester);

    await tester.tap(find.byKey(const Key('app_bottom_nav_scan')));
    await tester.pumpAndSettle();

    expect(find.byType(DiagnosticNewPage), findsOneWidget);
  });

  testWidgets('the android back gesture returns to the home tab', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await pumpShell(tester);
    final GoRouter router = container.read(routerProvider);

    await tester.tap(find.byKey(const Key('app_bottom_nav_1')));
    await tester.pumpAndSettle();
    expect(router.state.uri.path, '/farms');

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(router.state.uri.path, '/home');
    expect(find.byType(HomePage), findsOneWidget);
  });

  testWidgets('keeps the state of each branch', (WidgetTester tester) async {
    await pumpShell(tester);
    final Element homeBefore = tester.element(
      find.byType(HomePage, skipOffstage: false),
    );

    await tester.tap(find.byKey(const Key('app_bottom_nav_1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('app_bottom_nav_2')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('app_bottom_nav_3')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('app_bottom_nav_0')));
    await tester.pumpAndSettle();

    final Element homeAfter = tester.element(
      find.byType(HomePage, skipOffstage: false),
    );
    expect(identical(homeBefore, homeAfter), isTrue);
  });

  testWidgets('extends the body behind the bottom bar with bottom padding', (
    WidgetTester tester,
  ) async {
    await pumpShell(tester);

    final Scaffold scaffold = tester.widget<Scaffold>(
      find.byType(Scaffold).first,
    );
    expect(scaffold.extendBody, isTrue);
    final ListView home = tester.widget<ListView>(
      find.byKey(const Key('home_scroll')),
    );
    expect(
      home.padding!.resolve(TextDirection.ltr).bottom,
      greaterThanOrEqualTo(AppSizes.navHeight + AppSizes.navOverhang),
    );

    await tester.tap(find.byKey(const Key('app_bottom_nav_1')));
    await tester.pumpAndSettle();
    final CustomScrollView farms = tester.widget<CustomScrollView>(
      find.byType(CustomScrollView).first,
    );
    expect(farms.slivers, isNotEmpty);
  });

  testWidgets('hides the home pill when the banner covers the sync state', (
    WidgetTester tester,
  ) async {
    await pumpShell(
      tester,
      syncStatus: const SyncSnapshot(
        status: SyncStatus.offline,
        pendingCount: 0,
        failedCount: 0,
      ),
    );
    expect(find.byKey(const Key('sync_banner_offline')), findsOneWidget);
    expect(find.byKey(const Key('home_sync_pill')), findsNothing);

    await pumpShell(tester);
    expect(find.byKey(const Key('sync_banner_offline')), findsNothing);
    expect(find.byKey(const Key('home_sync_pill')), findsOneWidget);
  });

  for (final ThemeData theme in <ThemeData>[AppTheme.light, AppTheme.dark]) {
    testWidgets(
      'tabs do not overflow at 320 with 1.3 in ${theme.brightness.name}',
      (WidgetTester tester) async {
        await pumpShell(
          tester,
          theme: theme,
          size: const Size(320, 2400),
          textScale: 1.3,
        );
        expect(tester.takeException(), isNull);

        for (final int index in <int>[1, 2, 3, 0]) {
          await tester.tap(find.byKey(Key('app_bottom_nav_$index')));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      },
    );
  }
}
