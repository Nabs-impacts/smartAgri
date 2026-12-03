import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smartagri/core/database/app_database.dart';
import 'package:smartagri/core/i18n/app_language.dart';
import 'package:smartagri/core/i18n/app_localizations.dart';
import 'package:smartagri/core/i18n/language_controller.dart';
import 'package:smartagri/core/location/location_service.dart';
import 'package:smartagri/core/map/map_config.dart';
import 'package:smartagri/core/network/api_exception.dart';
import 'package:smartagri/core/session/session_controller.dart';
import 'package:smartagri/core/session/session_state.dart';
import 'package:smartagri/core/storage/token_store.dart';
import 'package:smartagri/core/sync/sync_providers.dart';
import 'package:smartagri/core/sync/sync_service.dart';
import 'package:smartagri/core/sync/sync_status.dart';
import 'package:smartagri/design_system/theme.dart';
import 'package:smartagri/features/auth/data/auth_repository.dart';
import 'package:smartagri/features/admin/data/stats_repository.dart';
import 'package:smartagri/features/auth/domain/user_profile.dart';
import 'package:smartagri/features/catalog/data/catalog_repository.dart';
import 'package:smartagri/features/catalog/domain/admin_area.dart';
import 'package:smartagri/features/catalog/domain/crop.dart';
import 'package:smartagri/features/cycles/data/cycles_repository.dart';
import 'package:smartagri/features/diagnostics/data/diagnostics_repository.dart';
import 'package:smartagri/features/farms/data/farms_repository.dart';
import 'package:smartagri/features/privacy/data/data_exporter.dart';
import 'package:smartagri/features/privacy/data/privacy_repository.dart';
import 'package:smartagri/features/profile/data/me_repository.dart';
import 'package:smartagri/features/tips/data/recommendations_repository.dart';

import 'diagnostics/fake_diagnostics_repository.dart';
import 'tips/fake_recommendations_repository.dart';

class FixedSessionController extends SessionController {
  FixedSessionController(this.fixedState);

  final SessionState fixedState;

  @override
  SessionState build() => fixedState;
}

class FixedSyncStatusController extends SyncStatusController {
  FixedSyncStatusController(this.initial);

  final SyncStatus initial;

  @override
  SyncStatus build() => initial;
}

class FixedStaleController extends MeStaleController {
  FixedStaleController(this.initial);

  final bool initial;

  @override
  bool build() => initial;
}

class FixedAdminAreasController extends AdminAreasController {
  FixedAdminAreasController(this.areas);

  final List<AdminArea> areas;

  @override
  Future<List<AdminArea>> build() async => areas;
}

const List<AdminArea> sampleAdminAreas = <AdminArea>[
  AdminArea(id: 1, level: 'region', name: 'Niamey', code: 'NER-NIAMEY'),
  AdminArea(id: 2, level: 'region', name: 'Dosso', code: 'NER-DOSSO'),
];

class FixedCropsController extends CropsController {
  FixedCropsController(this.crops);

  final List<Crop> crops;

  @override
  Future<List<Crop>> build() async => crops;
}

const List<Crop> sampleCrops = <Crop>[
  Crop(id: 1, code: 'MIL', nameFr: 'Mil', nameEn: 'Millet', category: 'cereal'),
  Crop(
    id: 2,
    code: 'SOR',
    nameFr: 'Sorgho',
    nameEn: 'Sorghum',
    category: 'cereal',
  ),
];

class FakeMeRepository extends MeRepository {
  FakeMeRepository(this.data) : super(dio: Dio());

  MeData data;
  ApiException? error;
  Completer<MeData>? completer;
  int getMeCalls = 0;
  int updateLanguageCalls = 0;
  final List<AppLanguage> languages = <AppLanguage>[];

  @override
  Future<MeData> getMe() async {
    getMeCalls++;
    if (completer != null) {
      return completer!.future;
    }
    if (error != null) {
      throw error!;
    }
    return data;
  }

  @override
  Future<void> updateLanguage(AppLanguage language) async {
    updateLanguageCalls++;
    languages.add(language);
    if (error != null) {
      throw error!;
    }
  }
}

class RecordingAuthRepository extends AuthRepository {
  RecordingAuthRepository()
    : super(
        dio: Dio(),
        tokenStore: TokenStore(storage: _MemoryTokenStorage()),
        onSignedOut: () async {},
      );

  int logoutCalls = 0;

  @override
  Future<void> logout() async {
    logoutCalls++;
  }
}

class _MemoryTokenStorage implements TokenStorage {
  final Map<String, String> values = <String, String>{};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    values.remove(key);
  }
}

MeData sampleMeData({
  String fullName = 'Amina Diallo',
  String phone = '+22790203040',
  String role = 'farmer',
  List<Quota>? quotas,
}) {
  return MeData(
    user: UserProfile(
      id: 'user-id',
      phone: phone,
      fullName: fullName,
      role: role,
      language: 'fr',
    ),
    quotas:
        quotas ??
        const <Quota>[
          Quota(
            metric: 'diagnostics_per_month',
            limit: 10,
            used: 3,
            remaining: 7,
          ),
        ],
    plan: const MePlan(
      code: 'free',
      name: 'Gratuit',
      audience: 'farmer',
      billingModel: 'freemium',
    ),
  );
}

Future<ProviderContainer> buildTestContainer({
  required MeRepository meRepository,
  SessionState session = SessionState.authenticated,
  AuthRepository? authRepository,
  bool stale = false,
  Map<String, Object> initialPreferences = const <String, Object>{},
  List<AdminArea> adminAreas = sampleAdminAreas,
  List<Crop>? crops,
  StatsRepository? statsRepository,
  FarmsRepository? farmsRepository,
  AppDatabase? database,
  SyncRunner? syncRunner,
  SyncSnapshot? syncStatus,
  DiagnosticsRepository? diagnosticsRepository,
  RecommendationsRepository? recommendationsRepository,
  CyclesRepository? cyclesRepository,
  PrivacyRepository? privacyRepository,
  DataExporter? dataExporter,
  SessionController? sessionController,
  LocationService? locationService,
  Widget Function({required VoidCallback onTileError})? mapTileLayerBuilder,
}) async {
  await initializeDateFormatting('fr');
  await initializeDateFormatting('en');
  SharedPreferences.setMockInitialValues(initialPreferences);
  final SharedPreferences preferences = await SharedPreferences.getInstance();
  final AppDatabase appDatabase = database ?? inMemoryAppDatabase();
  if (database == null) {
    addTearDown(appDatabase.close);
  }
  final ProviderContainer container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(preferences),
      appDatabaseProvider.overrideWithValue(appDatabase),
      sessionControllerProvider.overrideWith(
        () => sessionController ?? FixedSessionController(session),
      ),
      meRepositoryProvider.overrideWithValue(meRepository),
      authRepositoryProvider.overrideWithValue(
        authRepository ?? RecordingAuthRepository(),
      ),
      if (farmsRepository != null)
        farmsRepositoryProvider.overrideWithValue(farmsRepository),
      if (cyclesRepository != null)
        cyclesRepositoryProvider.overrideWithValue(cyclesRepository),
      syncRunnerProvider.overrideWithValue(
        syncRunner ?? () async => SyncResult.none,
      ),
      if (syncStatus != null) ...[
        syncStatusProvider.overrideWithValue(syncStatus),
        pendingCountProvider.overrideWithValue(
          AsyncData<int>(syncStatus.pendingCount),
        ),
        failedCountProvider.overrideWithValue(
          AsyncData<int>(syncStatus.failedCount),
        ),
        lastSyncAtProvider.overrideWithValue(
          AsyncData<DateTime?>(syncStatus.lastSyncAt),
        ),
        syncStatusControllerProvider.overrideWith(
          () => FixedSyncStatusController(syncStatus.status),
        ),
      ],
      diagnosticsRepositoryProvider.overrideWithValue(
        diagnosticsRepository ?? FakeDiagnosticsRepository(),
      ),
      recommendationsRepositoryProvider.overrideWithValue(
        recommendationsRepository ?? FakeRecommendationsRepository(),
      ),
      adminAreasProvider.overrideWith(
        () => FixedAdminAreasController(adminAreas),
      ),
      if (crops != null)
        cropsProvider.overrideWith(() => FixedCropsController(crops)),
      if (statsRepository != null)
        statsRepositoryProvider.overrideWithValue(statsRepository),
      if (privacyRepository != null)
        privacyRepositoryProvider.overrideWithValue(privacyRepository),
      if (dataExporter != null)
        dataExporterProvider.overrideWithValue(dataExporter),
      if (stale) meStaleProvider.overrideWith(() => FixedStaleController(true)),
      mapTileLayerBuilderProvider.overrideWithValue(
        mapTileLayerBuilder ??
            ({required VoidCallback onTileError}) => const SizedBox.shrink(),
      ),
      if (locationService != null)
        locationServiceProvider.overrideWithValue(locationService),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

Widget testApp(ProviderContainer container, Widget home, {ThemeData? theme}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      theme: theme ?? AppTheme.light,
      locale: const Locale('fr'),
      supportedLocales: const <Locale>[Locale('fr'), Locale('en')],
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: home,
    ),
  );
}

Widget testRouterApp(
  ProviderContainer container,
  GoRouter router, {
  ThemeData? theme,
  double textScale = 1,
}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp.router(
      theme: theme ?? AppTheme.light,
      locale: const Locale('fr'),
      supportedLocales: const <Locale>[Locale('fr'), Locale('en')],
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: child ?? const SizedBox.shrink(),
        );
      },
    ),
  );
}
