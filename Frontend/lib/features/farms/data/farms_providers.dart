import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/stream_async_notifier.dart';
import '../../../core/network/api_exception.dart';
import '../domain/farm.dart';
import '../domain/plot.dart';
import 'farms_repository.dart';

class FarmsController extends AsyncNotifier<List<Farm>> {
  @override
  Future<List<Farm>> build() {
    final AppDatabase database = ref.watch(appDatabaseProvider);
    return watchStreamForAsyncNotifier<List<FarmRow>, List<Farm>>(
      ref: ref,
      stream: database.watchFarms(),
      map: (List<FarmRow> rows) => rows.map(farmFromRow).toList(),
      equals: listEquals,
      setState: (AsyncValue<List<Farm>> next) => state = next,
      onEmptyClose: () => const <Farm>[],
    );
  }

  Future<Farm> createFarm(
    String id,
    String name, {
    String? village,
    int? adminAreaId,
    Object? location = unchanged,
  }) async {
    return ref
        .read(farmsRepositoryProvider)
        .createFarm(
          id,
          name,
          village: village,
          adminAreaId: adminAreaId,
          location: location,
        );
  }

  Future<Farm> updateFarm(
    String id, {
    Object? name = unchanged,
    Object? village = unchanged,
    Object? adminAreaId = unchanged,
    Object? location = unchanged,
  }) async {
    return ref
        .read(farmsRepositoryProvider)
        .updateFarm(
          id,
          name: name,
          village: village,
          adminAreaId: adminAreaId,
          location: location,
        );
  }

  Future<void> deleteFarm(String id) async {
    await ref.read(farmsRepositoryProvider).deleteFarm(id);
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard<List<Farm>>(
      ref.read(farmsRepositoryProvider).listFarms,
    );
  }
}

class FarmPlotsController extends AsyncNotifier<List<Plot>> {
  FarmPlotsController(this.farmId);

  final String farmId;

  @override
  Future<List<Plot>> build() {
    final AppDatabase database = ref.watch(appDatabaseProvider);
    return watchStreamForAsyncNotifier<List<PlotRow>, List<Plot>>(
      ref: ref,
      stream: database.watchPlots(farmId),
      map: (List<PlotRow> rows) => rows.map(plotFromRow).toList(),
      equals: listEquals,
      setState: (AsyncValue<List<Plot>> next) => state = next,
      onEmptyClose: () => const <Plot>[],
    );
  }

  Future<Plot> createPlot(
    String id,
    String name, {
    double? areaHa,
    SoilType? soilType,
    IrrigationType? irrigation,
    Object? geometry = unchanged,
  }) async {
    return ref
        .read(farmsRepositoryProvider)
        .createPlot(
          farmId,
          id,
          name,
          areaHa: areaHa,
          soilType: soilType,
          irrigation: irrigation,
          geometry: geometry,
        );
  }

  Future<Plot> updatePlot(
    String id, {
    Object? name = unchanged,
    Object? areaHa = unchanged,
    Object? soilType = unchanged,
    Object? irrigation = unchanged,
    Object? geometry = unchanged,
  }) async {
    final Plot plot = await ref
        .read(farmsRepositoryProvider)
        .updatePlot(
          id,
          name: name,
          areaHa: areaHa,
          soilType: soilType,
          irrigation: irrigation,
          geometry: geometry,
        );
    ref.invalidate(plotProvider(id));
    return plot;
  }

  Future<void> deletePlot(String id) async {
    await ref.read(farmsRepositoryProvider).deletePlot(id);
    ref.invalidate(plotProvider(id));
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard<List<Plot>>(
      () => ref.read(farmsRepositoryProvider).listPlots(farmId),
    );
  }
}

class PlotController extends AsyncNotifier<Plot> {
  PlotController(this.plotId);

  final String plotId;

  @override
  Future<Plot> build() {
    final AppDatabase database = ref.watch(appDatabaseProvider);
    return watchStreamForAsyncNotifier<PlotRow?, Plot>(
      ref: ref,
      stream: database.watchPlot(plotId),
      map: (PlotRow? row) {
        if (row == null || row.deletedAt != null) {
          throw const ApiException(code: 'NOT_FOUND', message: '');
        }
        return plotFromRow(row);
      },
      equals: (Plot previous, Plot next) => previous == next,
      setState: (AsyncValue<Plot> next) => state = next,
      onEmptyClose: () =>
          throw const ApiException(code: 'NOT_FOUND', message: ''),
    );
  }
}

final AsyncNotifierProvider<FarmsController, List<Farm>> farmsProvider =
    AsyncNotifierProvider<FarmsController, List<Farm>>(
      FarmsController.new,
      retry: (int retryCount, Object error) => null,
    );

final farmPlotsProvider =
    AsyncNotifierProvider.family<FarmPlotsController, List<Plot>, String>(
      FarmPlotsController.new,
      retry: (int retryCount, Object error) => null,
    );

final plotProvider = AsyncNotifierProvider.family<PlotController, Plot, String>(
  PlotController.new,
  retry: (int retryCount, Object error) => null,
);
