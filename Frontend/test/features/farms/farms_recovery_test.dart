import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:smartagri/core/database/app_database.dart';
import 'package:smartagri/core/sync/outbox.dart';
import 'package:smartagri/design_system/components/app_button.dart';
import 'package:smartagri/features/farms/data/farms_repository.dart';
import 'package:smartagri/features/farms/domain/farm.dart';
import 'package:smartagri/features/farms/domain/plot.dart';
import 'package:smartagri/features/farms/presentation/farm_detail_page.dart';
import 'package:smartagri/features/farms/presentation/plot_detail_page.dart';

import '../app_test_utils.dart';
import 'farms_test_app.dart';
import 'farms_test_data.dart';

class ThrowingFarmsRepository extends LocalFarmsRepository {
  ThrowingFarmsRepository({
    required super.database,
    required super.outbox,
  });

  int createFarmCalls = 0;
  int createPlotCalls = 0;
  int deleteFarmCalls = 0;
  int deletePlotCalls = 0;

  @override
  Future<Farm> createFarm(
    String id,
    String name, {
    String? village,
    int? adminAreaId,
    Object? location = unchanged,
  }) async {
    createFarmCalls++;
    throw StateError('creation ferme');
  }

  @override
  Future<Farm> updateFarm(
    String id, {
    String? name,
    String? village,
    Object? adminAreaId = unchanged,
    Object? location = unchanged,
  }) async {
    throw StateError('mise a jour ferme');
  }

  @override
  Future<Plot> createPlot(
    String id,
    String farmId,
    String name, {
    double? areaHectares,
    String? soilType,
    String? irrigation,
    Object? geometry = unchanged,
  }) async {
    createPlotCalls++;
    throw StateError('creation parcelle');
  }

  @override
  Future<Plot> updatePlot(
    String id, {
    String? name,
    Object? areaHectares = unchanged,
    Object? soilType = unchanged,
    Object? irrigation = unchanged,
    Object? geometry = unchanged,
  }) async {
    throw StateError('mise a jour parcelle');
  }

  @override
  Future<void> deleteFarm(String id) async {
    deleteFarmCalls++;
    throw StateError('suppression ferme');
  }

  @override
  Future<void> deletePlot(String id) async {
    deletePlotCalls++;
    throw StateError('suppression parcelle');
  }
}

class FarmsRecoveryHarness {
  FarmsRecoveryHarness(this.container, this.router, this.repository);

  final ProviderContainer container;
  final GoRouter router;
  final ThrowingFarmsRepository repository;
}

Future<FarmsRecoveryHarness> pumpRecovery(
  WidgetTester tester, {
  required String location,
  List<Farm> farms = const <Farm>[],
  Map<String, List<Plot>> plots = const <String, List<Plot>>{},
}) async {
  await tester.binding.setSurfaceSize(const Size(900, 1600));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final AppDatabase database = inMemoryAppDatabase();
  addTearDown(database.close);
  for (final Farm farm in farms) {
    await seedFarm(database, farm);
  }
  for (final List<Plot> items in plots.values) {
    for (final Plot plot in items) {
      await seedPlot(database, plot);
    }
  }
  final ThrowingFarmsRepository repository = ThrowingFarmsRepository(
    database: database,
    outbox: Outbox(database),
  );
  final ProviderContainer container = await buildTestContainer(
    meRepository: FakeMeRepository(sampleMeData()),
    database: database,
    farmsRepository: repository,
  );
  final GoRouter router = buildFarmsRouter();
  await tester.pumpWidget(testRouterApp(container, router));
  await tester.pumpAndSettle();
  router.push(location);
  await tester.pumpAndSettle();
  return FarmsRecoveryHarness(container, router, repository);
}

Future<void> tapVisible(WidgetTester tester, Key key) async {
  await tester.scrollUntilVisible(
    find.byKey(key),
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.tap(find.byKey(key));
}

void main() {
  testWidgets('a farm creation error is generic and re-enables the form', (
    WidgetTester tester,
  ) async {
    final FarmsRecoveryHarness harness = await pumpRecovery(
      tester,
      location: '/farms/new',
    );

    await tester.enterText(
      find.byKey(const Key('farm_name_field')),
      'Ferme test',
    );
    await tapVisible(tester, const Key('farm_save'));
    await tapVisible(tester, const Key('farm_save'));
    await tester.pumpAndSettle();

    expect(harness.repository.createFarmCalls, 1);
    expect(find.byKey(const Key('farm_form_error')), findsOneWidget);
    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );
    expect(
      tester.widget<AppButton>(find.byKey(const Key('farm_save'))).onPressed,
      isNotNull,
    );
  });

  testWidgets('a plot creation error is generic and re-enables the form', (
    WidgetTester tester,
  ) async {
    final FarmsRecoveryHarness harness = await pumpRecovery(
      tester,
      location: '/farms/farm-1/plots/new',
      farms: <Farm>[sampleFarm()],
    );

    await tester.enterText(
      find.byKey(const Key('plot_name_field')),
      'Parcelle test',
    );
    await tapVisible(tester, const Key('plot_save'));
    await tester.pumpAndSettle();

    expect(harness.repository.createPlotCalls, 1);
    expect(find.byKey(const Key('plot_form_error')), findsOneWidget);
    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );
  });

  testWidgets('a farm deletion error keeps the page and shows a message', (
    WidgetTester tester,
  ) async {
    final FarmsRecoveryHarness harness = await pumpRecovery(
      tester,
      location: '/farms/farm-1',
      farms: <Farm>[sampleFarm()],
    );

    await tester.tap(find.byKey(const Key('farm_actions')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('farm_delete_confirm')));
    await tester.pumpAndSettle();

    expect(harness.repository.deleteFarmCalls, 1);
    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );
    expect(find.byType(FarmDetailPage), findsOneWidget);
  });

  testWidgets('a plot deletion error keeps the page and shows a message', (
    WidgetTester tester,
  ) async {
    final FarmsRecoveryHarness harness = await pumpRecovery(
      tester,
      location: '/plots/plot-1',
      farms: <Farm>[sampleFarm()],
      plots: <String, List<Plot>>{
        'farm-1': <Plot>[samplePlot()],
      },
    );

    await tester.tap(find.byKey(const Key('plot_actions')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('plot_delete_confirm')));
    await tester.pumpAndSettle();

    expect(harness.repository.deletePlotCalls, 1);
    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );
    expect(find.byType(PlotDetailPage), findsOneWidget);
  });
}
