import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:smartagri/core/database/app_database.dart';
import 'package:smartagri/core/sync/outbox.dart';
import 'package:smartagri/features/catalog/data/catalog_repository.dart';
import 'package:smartagri/features/cycles/domain/activity.dart';
import 'package:smartagri/features/cycles/domain/activity_type.dart';
import 'package:smartagri/features/cycles/domain/cycle.dart';
import 'package:smartagri/features/cycles/domain/cycle_status.dart';
import 'package:smartagri/features/cycles/domain/harvest.dart';
import 'package:smartagri/features/cycles/domain/harvest_quality.dart';

import '../app_test_utils.dart';
import 'cycles_test_app.dart';

class ThrowingCyclesRepository extends FakeCyclesRepository {
  ThrowingCyclesRepository({required super.database, required super.outbox});

  int createCycleCalls = 0;
  int createActivityCalls = 0;
  int createHarvestCalls = 0;

  @override
  Future<Cycle> createCycle(
    String id,
    String plotId,
    int cropId, {
    String? variety,
    String? season,
    DateTime? sowingDate,
    DateTime? expectedHarvestDate,
    DateTime? harvestDate,
    CycleStatus status = CycleStatus.planned,
    String? notes,
  }) async {
    createCycleCalls++;
    throw StateError('creation cycle');
  }

  @override
  Future<Activity> createActivity(
    String id,
    String cycleId,
    ActivityType type,
    DateTime performedOn, {
    String? productName,
    double? quantity,
    String? unit,
    int? costXof,
    String? notes,
  }) async {
    createActivityCalls++;
    throw StateError('creation activite');
  }

  @override
  Future<Harvest> createHarvest(
    String id,
    String cycleId,
    DateTime harvestedOn,
    double quantityKg, {
    HarvestQuality? quality,
    double soldKg = 0,
    double? avgPriceXofPerKg,
    bool closeCycle = false,
  }) async {
    createHarvestCalls++;
    throw StateError('creation recolte');
  }
}

class CyclesRecoveryHarness {
  CyclesRecoveryHarness(this.repository);

  final ThrowingCyclesRepository repository;
}

Future<CyclesRecoveryHarness> pumpRecovery(
  WidgetTester tester, {
  required String location,
  Future<void> Function(AppDatabase database)? seed,
}) async {
  final AppDatabase database = inMemoryAppDatabase();
  addTearDown(database.close);
  if (seed != null) {
    await seed(database);
  }
  final Outbox outbox = Outbox(database);
  addTearDown(outbox.dispose);
  final ThrowingCyclesRepository repository = ThrowingCyclesRepository(
    database: database,
    outbox: outbox,
  );
  final ProviderContainer container = await buildTestContainer(
    meRepository: FakeMeRepository(sampleMeData()),
    database: database,
    cyclesRepository: repository,
    crops: sampleCrops,
    initialPreferences: <String, Object>{
      CatalogRepository.cropsKey: cropsCache(sampleCrops),
    },
  );
  final GoRouter router = buildCyclesRouter();
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(testRouterApp(container, router));
  await tester.pumpAndSettle();
  router.push(location);
  await tester.pumpAndSettle();
  return CyclesRecoveryHarness(repository);
}

void main() {
  testWidgets('a cycle creation error is generic and re-enables the form', (
    WidgetTester tester,
  ) async {
    final CyclesRecoveryHarness harness = await pumpRecovery(
      tester,
      location: '/plots/plot-1/cycles/new',
      seed: seedFarmAndPlot,
    );

    await tester.tap(find.byKey(const Key('cycle_crop_field')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mil'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('cycle_save')));
    await tester.pumpAndSettle();

    expect(harness.repository.createCycleCalls, 1);
    expect(find.byKey(const Key('cycle_form_error')), findsOneWidget);
    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );
  });

  testWidgets('an activity creation error is generic', (
    WidgetTester tester,
  ) async {
    final CyclesRecoveryHarness harness = await pumpRecovery(
      tester,
      location: '/cycles/c1/activities/new',
      seed: (AppDatabase database) async {
        await seedFarmAndPlot(database);
        await seedCycle(database);
      },
    );

    await tester.tap(find.byKey(const Key('activity_save')));
    await tester.pumpAndSettle();

    expect(harness.repository.createActivityCalls, 1);
    expect(find.byKey(const Key('activity_form_error')), findsOneWidget);
    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );
  });

  testWidgets('a harvest creation error is generic', (
    WidgetTester tester,
  ) async {
    final CyclesRecoveryHarness harness = await pumpRecovery(
      tester,
      location: '/cycles/c1/harvests/new',
      seed: (AppDatabase database) async {
        await seedFarmAndPlot(database);
        await seedCycle(database, status: 'growing');
      },
    );

    await tester.enterText(
      find.byKey(const Key('harvest_quantity_field')),
      '10',
    );
    await tester.tap(find.byKey(const Key('harvest_save')));
    await tester.pumpAndSettle();

    expect(harness.repository.createHarvestCalls, 1);
    expect(find.byKey(const Key('harvest_form_error')), findsOneWidget);
    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );
  });
}
