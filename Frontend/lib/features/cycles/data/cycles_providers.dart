import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/stream_async_notifier.dart';
import '../domain/activity.dart';
import '../domain/activity_type.dart';
import '../domain/cycle.dart';
import '../domain/cycle_exception.dart';
import '../domain/cycle_status.dart';
import '../domain/harvest.dart';
import '../domain/harvest_quality.dart';
import '../domain/timeline_entry.dart';
import 'cycles_repository.dart';

class CyclesController extends AsyncNotifier<List<Cycle>> {
  CyclesController(this.plotId);

  final String plotId;

  @override
  Future<List<Cycle>> build() {
    final AppDatabase database = ref.watch(appDatabaseProvider);
    return watchStreamForAsyncNotifier<List<CropCycleRow>, List<Cycle>>(
      ref: ref,
      stream: database.watchCycles(plotId),
      map: (List<CropCycleRow> rows) => rows.map(cycleFromRow).toList(),
      equals: listEquals,
      setState: (AsyncValue<List<Cycle>> next) => state = next,
      onEmptyClose: () => const <Cycle>[],
    );
  }

  Future<Cycle> createCycle(
    String id,
    int cropId, {
    String? variety,
    String? season,
    DateTime? sowingDate,
    DateTime? expectedHarvestDate,
    DateTime? harvestDate,
    CycleStatus status = CycleStatus.planned,
    String? notes,
  }) {
    return ref
        .read(cyclesRepositoryProvider)
        .createCycle(
          id,
          plotId,
          cropId,
          variety: variety,
          season: season,
          sowingDate: sowingDate,
          expectedHarvestDate: expectedHarvestDate,
          harvestDate: harvestDate,
          status: status,
          notes: notes,
        );
  }

  Future<Cycle> updateCycle(
    String id, {
    Object? variety = cycleUnchanged,
    Object? season = cycleUnchanged,
    Object? sowingDate = cycleUnchanged,
    Object? expectedHarvestDate = cycleUnchanged,
    Object? harvestDate = cycleUnchanged,
    Object? status = cycleUnchanged,
    Object? notes = cycleUnchanged,
  }) async {
    final Cycle cycle = await ref
        .read(cyclesRepositoryProvider)
        .updateCycle(
          id,
          variety: variety,
          season: season,
          sowingDate: sowingDate,
          expectedHarvestDate: expectedHarvestDate,
          harvestDate: harvestDate,
          status: status,
          notes: notes,
        );
    ref.invalidate(cycleProvider(id));
    return cycle;
  }

  Future<void> deleteCycle(String id) async {
    await ref.read(cyclesRepositoryProvider).deleteCycle(id);
    ref.invalidate(cycleProvider(id));
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard<List<Cycle>>(
      () => ref.read(cyclesRepositoryProvider).listCycles(plotId),
    );
  }
}

class CycleController extends AsyncNotifier<Cycle> {
  CycleController(this.cycleId);

  final String cycleId;

  @override
  Future<Cycle> build() {
    final AppDatabase database = ref.watch(appDatabaseProvider);
    return watchStreamForAsyncNotifier<CropCycleRow?, Cycle>(
      ref: ref,
      stream: database.watchCycle(cycleId),
      map: (CropCycleRow? row) {
        if (row == null) {
          throw const CycleDomainException('cycle_not_found');
        }
        return cycleFromRow(row);
      },
      equals: (Cycle previous, Cycle next) => previous == next,
      setState: (AsyncValue<Cycle> next) => state = next,
      onEmptyClose: () => throw const CycleDomainException('cycle_not_found'),
    );
  }

  Future<Cycle> updateCycle({
    Object? variety = cycleUnchanged,
    Object? season = cycleUnchanged,
    Object? sowingDate = cycleUnchanged,
    Object? expectedHarvestDate = cycleUnchanged,
    Object? harvestDate = cycleUnchanged,
    Object? status = cycleUnchanged,
    Object? notes = cycleUnchanged,
  }) {
    return ref
        .read(cyclesRepositoryProvider)
        .updateCycle(
          cycleId,
          variety: variety,
          season: season,
          sowingDate: sowingDate,
          expectedHarvestDate: expectedHarvestDate,
          harvestDate: harvestDate,
          status: status,
          notes: notes,
        );
  }

  Future<void> deleteCycle() {
    return ref.read(cyclesRepositoryProvider).deleteCycle(cycleId);
  }
}

class ActivitiesController extends AsyncNotifier<List<Activity>> {
  ActivitiesController(this.cycleId);

  final String cycleId;

  @override
  Future<List<Activity>> build() {
    final AppDatabase database = ref.watch(appDatabaseProvider);
    return watchStreamForAsyncNotifier<List<FarmActivityRow>, List<Activity>>(
      ref: ref,
      stream: database.watchActivities(cycleId),
      map: (List<FarmActivityRow> rows) => rows.map(activityFromRow).toList(),
      equals: listEquals,
      setState: (AsyncValue<List<Activity>> next) => state = next,
      onEmptyClose: () => const <Activity>[],
    );
  }

  Future<Activity> createActivity(
    String id,
    ActivityType type,
    DateTime performedOn, {
    String? productName,
    double? quantity,
    String? unit,
    int? costXof,
    String? notes,
  }) {
    return ref
        .read(cyclesRepositoryProvider)
        .createActivity(
          id,
          cycleId,
          type,
          performedOn,
          productName: productName,
          quantity: quantity,
          unit: unit,
          costXof: costXof,
          notes: notes,
        );
  }

  Future<Activity> updateActivity(
    String id, {
    Object? type = cycleUnchanged,
    Object? performedOn = cycleUnchanged,
    Object? productName = cycleUnchanged,
    Object? quantity = cycleUnchanged,
    Object? unit = cycleUnchanged,
    Object? costXof = cycleUnchanged,
    Object? notes = cycleUnchanged,
  }) {
    return ref
        .read(cyclesRepositoryProvider)
        .updateActivity(
          id,
          type: type,
          performedOn: performedOn,
          productName: productName,
          quantity: quantity,
          unit: unit,
          costXof: costXof,
          notes: notes,
        );
  }

  Future<void> deleteActivity(String id) {
    return ref.read(cyclesRepositoryProvider).deleteActivity(id);
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard<List<Activity>>(
      () => ref.read(cyclesRepositoryProvider).listActivities(cycleId),
    );
  }
}

class HarvestsController extends AsyncNotifier<List<Harvest>> {
  HarvestsController(this.cycleId);

  final String cycleId;

  @override
  Future<List<Harvest>> build() {
    final AppDatabase database = ref.watch(appDatabaseProvider);
    return watchStreamForAsyncNotifier<List<HarvestRow>, List<Harvest>>(
      ref: ref,
      stream: database.watchHarvests(cycleId),
      map: (List<HarvestRow> rows) => rows.map(harvestFromRow).toList(),
      equals: listEquals,
      setState: (AsyncValue<List<Harvest>> next) => state = next,
      onEmptyClose: () => const <Harvest>[],
    );
  }

  Future<Harvest> createHarvest(
    String id,
    DateTime harvestedOn,
    double quantityKg, {
    HarvestQuality? quality,
    double soldKg = 0,
    double? avgPriceXofPerKg,
    bool closeCycle = false,
  }) async {
    final Harvest harvest = await ref
        .read(cyclesRepositoryProvider)
        .createHarvest(
          id,
          cycleId,
          harvestedOn,
          quantityKg,
          quality: quality,
          soldKg: soldKg,
          avgPriceXofPerKg: avgPriceXofPerKg,
          closeCycle: closeCycle,
        );
    if (closeCycle) {
      ref.invalidate(cycleProvider(cycleId));
    }
    return harvest;
  }

  Future<Harvest> updateHarvest(
    String id, {
    Object? harvestedOn = cycleUnchanged,
    Object? quantityKg = cycleUnchanged,
    Object? quality = cycleUnchanged,
    Object? soldKg = cycleUnchanged,
    Object? avgPriceXofPerKg = cycleUnchanged,
  }) {
    return ref
        .read(cyclesRepositoryProvider)
        .updateHarvest(
          id,
          harvestedOn: harvestedOn,
          quantityKg: quantityKg,
          quality: quality,
          soldKg: soldKg,
          avgPriceXofPerKg: avgPriceXofPerKg,
        );
  }

  Future<void> deleteHarvest(String id) {
    return ref.read(cyclesRepositoryProvider).deleteHarvest(id);
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard<List<Harvest>>(
      () => ref.read(cyclesRepositoryProvider).listHarvests(cycleId),
    );
  }
}

class PlotTimelineController extends AsyncNotifier<List<TimelineEntry>> {
  PlotTimelineController(this.plotId);

  final String plotId;

  @override
  Future<List<TimelineEntry>> build() {
    final Stream<List<TimelineEntry>> stream = ref
        .watch(cyclesRepositoryProvider)
        .watchPlotTimeline(plotId);
    return watchStreamForAsyncNotifier<
      List<TimelineEntry>,
      List<TimelineEntry>
    >(
      ref: ref,
      stream: stream,
      map: (List<TimelineEntry> entries) => entries,
      equals: listEquals,
      setState: (AsyncValue<List<TimelineEntry>> next) => state = next,
      onEmptyClose: () => const <TimelineEntry>[],
    );
  }
}

final cyclesProvider =
    AsyncNotifierProvider.family<CyclesController, List<Cycle>, String>(
      CyclesController.new,
      retry: (int retryCount, Object error) => null,
    );

final cycleProvider =
    AsyncNotifierProvider.family<CycleController, Cycle, String>(
      CycleController.new,
      retry: (int retryCount, Object error) => null,
    );

final activitiesProvider =
    AsyncNotifierProvider.family<ActivitiesController, List<Activity>, String>(
      ActivitiesController.new,
      retry: (int retryCount, Object error) => null,
    );

final harvestsProvider =
    AsyncNotifierProvider.family<HarvestsController, List<Harvest>, String>(
      HarvestsController.new,
      retry: (int retryCount, Object error) => null,
    );

final plotTimelineProvider =
    AsyncNotifierProvider.family<
      PlotTimelineController,
      List<TimelineEntry>,
      String
    >(
      PlotTimelineController.new,
      retry: (int retryCount, Object error) => null,
    );
