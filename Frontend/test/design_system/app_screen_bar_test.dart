import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smartagri/core/i18n/app_localizations.dart';
import 'package:smartagri/core/i18n/language_controller.dart';
import 'package:smartagri/design_system/app_icons.dart';
import 'package:smartagri/design_system/components/app_screen_bar.dart';
import 'package:smartagri/design_system/theme.dart';

Future<GoRouter> pumpScreenBar(
  WidgetTester tester, {
  String initialLocation = '/home',
}) async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final SharedPreferences preferences = await SharedPreferences.getInstance();
  final GoRouter router = GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      GoRoute(
        path: '/home',
        builder: (_, _) => const Scaffold(body: Text('accueil')),
      ),
      GoRoute(
        path: '/detail',
        builder: (_, _) => Scaffold(
          appBar: const AppScreenBar(title: 'Détail'),
          body: const SizedBox.shrink(),
        ),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
      child: MaterialApp.router(
        theme: AppTheme.light,
        locale: const Locale('fr'),
        supportedLocales: const <Locale>[Locale('fr'), Locale('en')],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

void main() {
  testWidgets('shows the title and a back action', (WidgetTester tester) async {
    await pumpScreenBar(tester, initialLocation: '/detail');

    expect(find.text('Détail'), findsOneWidget);
    expect(find.byIcon(AppIcons.chevronLeft), findsOneWidget);
    expect(find.byTooltip('Retour'), findsOneWidget);
  });

  testWidgets('falls back to home when there is no stack', (
    WidgetTester tester,
  ) async {
    await pumpScreenBar(tester, initialLocation: '/detail');

    await tester.tap(find.byKey(const Key('screen_bar_back')));
    await tester.pumpAndSettle();

    expect(find.text('accueil'), findsOneWidget);
  });

  testWidgets('pops back to the previous route', (WidgetTester tester) async {
    final GoRouter router = await pumpScreenBar(tester);
    router.push('/detail');
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('screen_bar_back')));
    await tester.pumpAndSettle();

    expect(find.text('accueil'), findsOneWidget);
  });

  testWidgets('places the title immediately after the back arrow', (
    WidgetTester tester,
  ) async {
    await pumpScreenBar(tester, initialLocation: '/detail');

    final Rect arrow = tester.getRect(find.byIcon(AppIcons.chevronLeft));
    final Rect title = tester.getRect(find.text('Détail'));
    expect(title.left, greaterThanOrEqualTo(arrow.right));
    expect(title.left - arrow.right, lessThanOrEqualTo(16));
  });
}
