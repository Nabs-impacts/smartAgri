import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/features/cycles/domain/activity.dart';
import 'package:smartagri/features/cycles/domain/activity_type.dart';
import 'package:smartagri/features/cycles/domain/cycle.dart';
import 'package:smartagri/features/cycles/domain/cycle_status.dart';
import 'package:smartagri/features/cycles/domain/harvest.dart';
import 'package:smartagri/features/home/domain/home_overview.dart';

import '../farms/farms_test_data.dart';

void main() {
  test('domain models compare their values', () {
    expect(sampleFarm(), sampleFarm());
    expect(sampleFarm(name: 'Autre'), isNot(sampleFarm()));
    expect(samplePlot(), samplePlot());
    expect(samplePlot(name: 'Autre'), isNot(samplePlot()));
  });

  test('cycle models compare their values', () {
    const Cycle cycle = Cycle(
      id: 'cycle-1',
      plotId: 'plot-1',
      cropId: 3,
      status: CycleStatus.growing,
    );
    const Cycle same = Cycle(
      id: 'cycle-1',
      plotId: 'plot-1',
      cropId: 3,
      status: CycleStatus.growing,
    );
    const Cycle changed = Cycle(
      id: 'cycle-1',
      plotId: 'plot-1',
      cropId: 4,
      status: CycleStatus.growing,
    );
    expect(cycle, same);
    expect(changed, isNot(cycle));

    final Activity activity = Activity(
      id: 'activity-1',
      cycleId: 'cycle-1',
      type: ActivityType.other,
      performedOn: DateTime.utc(2026, 1, 1),
    );
    expect(
      activity,
      Activity(
        id: 'activity-1',
        cycleId: 'cycle-1',
        type: ActivityType.other,
        performedOn: DateTime.utc(2026, 1, 1),
      ),
    );

    final Harvest harvest = Harvest(
      id: 'harvest-1',
      cycleId: 'cycle-1',
      harvestedOn: DateTime.utc(2026, 2, 1),
      quantityKg: 10,
    );
    expect(
      harvest,
      Harvest(
        id: 'harvest-1',
        cycleId: 'cycle-1',
        harvestedOn: DateTime.utc(2026, 2, 1),
        quantityKg: 10,
      ),
    );
  });

  test('home overviews compare their values', () {
    const ActiveCycleOverview overview = ActiveCycleOverview(
      cycleId: 'cycle-1',
      cropId: 3,
      cropName: 'Mil',
      plotName: 'Parcelle',
      farmName: 'Ferme',
      status: CycleStatus.growing,
    );
    expect(
      overview,
      const ActiveCycleOverview(
        cycleId: 'cycle-1',
        cropId: 3,
        cropName: 'Mil',
        plotName: 'Parcelle',
        farmName: 'Ferme',
        status: CycleStatus.growing,
      ),
    );
    expect(
      overview,
      isNot(
        const ActiveCycleOverview(
          cycleId: 'cycle-1',
          cropId: 3,
          cropName: 'Sorgho',
          plotName: 'Parcelle',
          farmName: 'Ferme',
          status: CycleStatus.growing,
        ),
      ),
    );

    final RecentActivityOverview recent = RecentActivityOverview(
      activityId: 'activity-1',
      cycleId: 'cycle-1',
      type: ActivityType.other,
      performedOn: DateTime.utc(2026, 1, 1),
      cropName: 'Mil',
      plotName: 'Parcelle',
    );
    expect(
      recent,
      RecentActivityOverview(
        activityId: 'activity-1',
        cycleId: 'cycle-1',
        type: ActivityType.other,
        performedOn: DateTime.utc(2026, 1, 1),
        cropName: 'Mil',
        plotName: 'Parcelle',
      ),
    );
  });
}
