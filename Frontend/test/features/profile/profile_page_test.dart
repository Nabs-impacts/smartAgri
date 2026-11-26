import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smartagri/core/i18n/app_language.dart';
import 'package:smartagri/core/i18n/language_controller.dart';
import 'package:smartagri/core/i18n/strings_provider.dart';
import 'package:smartagri/core/network/api_exception.dart';
import 'package:smartagri/design_system/components/app_progress_bar.dart';
import 'package:smartagri/design_system/tokens.dart';
import 'package:smartagri/features/cycles/presentation/cycle_format.dart';
import 'package:smartagri/features/privacy/data/data_exporter.dart';
import 'package:smartagri/features/privacy/data/privacy_repository.dart';
import 'package:smartagri/features/profile/data/me_repository.dart';
import 'package:smartagri/features/profile/profile_page.dart';

import '../app_test_utils.dart';
import '../privacy/fake_privacy_repository.dart';

List<Quota> quotaFixtures() {
  return const <Quota>[
    Quota(metric: 'plots', limit: 100, used: 69, remaining: 31),
    Quota(metric: 'diagnostics_per_month', limit: 100, used: 70, remaining: 30),
    Quota(metric: 'storage_mb', limit: 100, used: 99, remaining: 1),
    Quota(
      metric: 'llm_messages_per_month',
      limit: 100,
      used: 100,
      remaining: 0,
    ),
    Quota(metric: 'video_analyses_per_month', limit: -1, used: 0, remaining: 0),
  ];
}

Color? quotaColor(WidgetTester tester, String metric) {
  final Finder bar = find.descendant(
    of: find.byKey(Key('profile_quota_$metric')),
    matching: find.byType(AppProgressBar),
  );
  if (bar.evaluate().isEmpty) {
    return null;
  }
  return tester.widget<AppProgressBar>(bar).color;
}

Future<ProviderContainer> pumpProfile(
  WidgetTester tester,
  FakeMeRepository repository, {
  RecordingAuthRepository? authRepository,
  FakePrivacyRepository? privacyRepository,
  DataExporter? dataExporter,
  bool stale = false,
}) async {
  final ProviderContainer container = await buildTestContainer(
    meRepository: repository,
    authRepository: authRepository ?? RecordingAuthRepository(),
    privacyRepository: privacyRepository,
    dataExporter: dataExporter,
    stale: stale,
  );
  await tester.pumpWidget(testApp(container, const ProfilePage()));
  await tester.pumpAndSettle();
  return container;
}

void main() {
  testWidgets('shows the name, the formatted phone and the quotas', (
    WidgetTester tester,
  ) async {
    await pumpProfile(
      tester,
      FakeMeRepository(sampleMeData(quotas: quotaFixtures())),
    );

    expect(find.text('Amina Diallo'), findsOneWidget);
    expect(find.text('+227 90 20 30 40'), findsOneWidget);
    expect(find.text('Langue'), findsOneWidget);
    expect(find.text('Mon utilisation'), findsOneWidget);
    expect(find.text('parcelles'), findsOneWidget);
    expect(find.text('diagnostics ce mois-ci'), findsOneWidget);
    expect(find.text('stockage en Mo'), findsOneWidget);
    expect(find.text("messages de l'assistant"), findsOneWidget);
    expect(find.text('analyses vidéo'), findsOneWidget);
    expect(find.text('69 / 100'), findsOneWidget);
    expect(find.text('70 / 100'), findsOneWidget);
    expect(find.text('99 / 100'), findsOneWidget);
    expect(find.text('100 / 100'), findsOneWidget);
    expect(find.text('Illimité'), findsOneWidget);
  });

  testWidgets('changes the language to English and the dates follow', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await pumpProfile(
      tester,
      FakeMeRepository(sampleMeData()),
    );

    expect(find.text('Langue'), findsOneWidget);
    await tester.tap(find.byKey(const Key('language_en')));
    await tester.pumpAndSettle();

    expect(container.read(languageControllerProvider), AppLanguage.en);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Langue'), findsNothing);
    expect(
      formatLongDate(container.read(stringsProvider), DateTime(2026, 3, 3)),
      '3 March 2026',
    );
  });

  testWidgets('uses the quota colour thresholds', (WidgetTester tester) async {
    await pumpProfile(
      tester,
      FakeMeRepository(sampleMeData(quotas: quotaFixtures())),
    );

    expect(quotaColor(tester, 'plots'), AppColors.tertiary);
    expect(quotaColor(tester, 'diagnostics_per_month'), AppColors.secondary);
    expect(quotaColor(tester, 'storage_mb'), AppColors.secondary);
    expect(quotaColor(tester, 'llm_messages_per_month'), AppColors.danger);
    expect(quotaColor(tester, 'video_analyses_per_month'), isNull);
  });

  testWidgets('logout asks for confirmation and calls the repository', (
    WidgetTester tester,
  ) async {
    final RecordingAuthRepository auth = RecordingAuthRepository();
    await pumpProfile(
      tester,
      FakeMeRepository(sampleMeData()),
      authRepository: auth,
    );

    await tester.scrollUntilVisible(
      find.byKey(const Key('profile_logout')),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('profile_logout')));
    await tester.pumpAndSettle();

    expect(
      find.text('Voulez-vous vraiment vous déconnecter ?'),
      findsOneWidget,
    );
    expect(auth.logoutCalls, 0);

    await tester.tap(find.byKey(const Key('profile_logout_confirm')));
    await tester.pumpAndSettle();

    expect(auth.logoutCalls, 1);
  });

  testWidgets('cancelling the logout does nothing', (
    WidgetTester tester,
  ) async {
    final RecordingAuthRepository auth = RecordingAuthRepository();
    await pumpProfile(
      tester,
      FakeMeRepository(sampleMeData()),
      authRepository: auth,
    );

    await tester.scrollUntilVisible(
      find.byKey(const Key('profile_logout')),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('profile_logout')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('profile_logout_cancel')));
    await tester.pumpAndSettle();

    expect(auth.logoutCalls, 0);
  });

  testWidgets('the diagnostics row opens the history page', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await buildTestContainer(
      meRepository: FakeMeRepository(sampleMeData()),
    );
    final GoRouter router = GoRouter(
      initialLocation: '/profile',
      routes: <RouteBase>[
        GoRoute(path: '/profile', builder: (_, _) => const ProfilePage()),
        GoRoute(
          path: '/diagnostics',
          builder: (_, _) => const Scaffold(body: Text('route diagnostics')),
        ),
      ],
    );
    await tester.pumpWidget(testRouterApp(container, router));
    await tester.pumpAndSettle();

    expect(find.text('Mes diagnostics'), findsOneWidget);
    await tester.tap(find.byKey(const Key('profile_diagnostics')));
    await tester.pumpAndSettle();

    expect(find.text('route diagnostics'), findsOneWidget);
  });

  testWidgets('shows the error state and retries', (WidgetTester tester) async {
    final FakeMeRepository repository = FakeMeRepository(sampleMeData())
      ..error = ApiException.network();
    await pumpProfile(tester, repository);

    expect(find.text('Réessayer'), findsOneWidget);

    repository.error = null;
    await tester.tap(find.byKey(const Key('profile_retry')));
    await tester.pumpAndSettle();

    expect(find.text('Amina Diallo'), findsOneWidget);
    expect(find.text('+227 90 20 30 40'), findsOneWidget);
  });

  testWidgets('marks the data as cached after a failed refresh', (
    WidgetTester tester,
  ) async {
    await pumpProfile(tester, FakeMeRepository(sampleMeData()), stale: true);

    expect(find.text('Amina Diallo'), findsOneWidget);
    expect(find.text('Données en cache'), findsOneWidget);
  });

  testWidgets('shows the privacy section for a farmer', (
    WidgetTester tester,
  ) async {
    await pumpProfile(tester, FakeMeRepository(sampleMeData()));

    expect(find.text('Confidentialité et données'), findsOneWidget);
    expect(find.text('Mes consentements'), findsOneWidget);
    expect(find.text('Exporter mes données'), findsOneWidget);
    expect(find.text('Supprimer mon compte'), findsOneWidget);
    expect(find.byKey(const Key('profile_privacy_consents')), findsOneWidget);
    expect(find.byKey(const Key('profile_privacy_export')), findsOneWidget);
    expect(find.byKey(const Key('profile_privacy_delete')), findsOneWidget);
  });

  testWidgets('exports the data and confirms the success', (
    WidgetTester tester,
  ) async {
    final FakePrivacyRepository privacy = FakePrivacyRepository();
    final Completer<DataExport> completer = Completer<DataExport>();
    when(privacy.exportData).thenAnswer((_) => completer.future);
    final RecordingDataExporter exporter = RecordingDataExporter();
    await pumpProfile(
      tester,
      FakeMeRepository(sampleMeData()),
      privacyRepository: privacy,
      dataExporter: exporter,
    );

    await tester.tap(find.byKey(const Key('profile_privacy_export')));
    await tester.pump();

    expect(
      find.descendant(
        of: find.byKey(const Key('profile_privacy_export')),
        matching: find.byType(CircularProgressIndicator),
      ),
      findsOneWidget,
    );

    completer.complete(
      DataExport(
        bytes: Uint8List.fromList(<int>[123, 125]),
        fileName: 'gonata-donnees-2026-11-04.json',
      ),
    );
    await tester.pumpAndSettle();

    expect(exporter.fileNames, <String>['gonata-donnees-2026-11-04.json']);
    expect(exporter.bytes.single, <int>[123, 125]);
    expect(find.text('Vos données ont été exportées.'), findsOneWidget);
  });

  testWidgets('shows a readable export error', (WidgetTester tester) async {
    final FakePrivacyRepository privacy = FakePrivacyRepository();
    when(privacy.exportData).thenThrow(ApiException.network());
    final RecordingDataExporter exporter = RecordingDataExporter();
    await pumpProfile(
      tester,
      FakeMeRepository(sampleMeData()),
      privacyRepository: privacy,
      dataExporter: exporter,
    );

    await tester.tap(find.byKey(const Key('profile_privacy_export')));
    await tester.pumpAndSettle();

    expect(exporter.fileNames, isEmpty);
    expect(
      find.text(
        'Impossible de joindre le serveur. Vérifiez votre connexion internet.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('shows a back arrow when the profile is pushed', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await buildTestContainer(
      meRepository: FakeMeRepository(sampleMeData()),
    );
    final GoRouter router = GoRouter(
      initialLocation: '/start',
      routes: <RouteBase>[
        GoRoute(
          path: '/start',
          builder: (BuildContext context, _) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => context.push('/profile'),
                child: const Text('ouvrir profil'),
              ),
            ),
          ),
        ),
        GoRoute(path: '/profile', builder: (_, _) => const ProfilePage()),
      ],
    );
    await tester.pumpWidget(testRouterApp(container, router));
    await tester.pumpAndSettle();

    await tester.tap(find.text('ouvrir profil'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('profile_back')), findsOneWidget);

    await tester.tap(find.byKey(const Key('profile_back')));
    await tester.pumpAndSettle();
    expect(find.text('ouvrir profil'), findsOneWidget);
  });
}
