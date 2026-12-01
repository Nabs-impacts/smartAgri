import 'cycle_status.dart';

class Cycle {
  const Cycle({
    required this.id,
    required this.plotId,
    required this.cropId,
    required this.status,
    this.variety,
    this.season,
    this.sowingDate,
    this.expectedHarvestDate,
    this.harvestDate,
    this.notes,
  });

  final String id;
  final String plotId;
  final int cropId;
  final String? variety;
  final String? season;
  final DateTime? sowingDate;
  final DateTime? expectedHarvestDate;
  final DateTime? harvestDate;
  final CycleStatus status;
  final String? notes;

  @override
  bool operator ==(Object other) {
    return other is Cycle &&
        other.id == id &&
        other.plotId == plotId &&
        other.cropId == cropId &&
        other.variety == variety &&
        other.season == season &&
        other.sowingDate == sowingDate &&
        other.expectedHarvestDate == expectedHarvestDate &&
        other.harvestDate == harvestDate &&
        other.status == status &&
        other.notes == notes;
  }

  @override
  int get hashCode => Object.hash(
    id,
    plotId,
    cropId,
    variety,
    season,
    sowingDate,
    expectedHarvestDate,
    harvestDate,
    status,
    notes,
  );
}
