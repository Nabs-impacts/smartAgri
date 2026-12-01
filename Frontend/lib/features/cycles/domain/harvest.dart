import 'harvest_quality.dart';

class Harvest {
  const Harvest({
    required this.id,
    required this.cycleId,
    required this.harvestedOn,
    required this.quantityKg,
    this.quality,
    this.soldKg = 0,
    this.avgPriceXofPerKg,
  });

  final String id;
  final String cycleId;
  final DateTime harvestedOn;
  final double quantityKg;
  final HarvestQuality? quality;
  final double soldKg;
  final double? avgPriceXofPerKg;

  @override
  bool operator ==(Object other) {
    return other is Harvest &&
        other.id == id &&
        other.cycleId == cycleId &&
        other.harvestedOn == harvestedOn &&
        other.quantityKg == quantityKg &&
        other.quality == quality &&
        other.soldKg == soldKg &&
        other.avgPriceXofPerKg == avgPriceXofPerKg;
  }

  @override
  int get hashCode => Object.hash(
    id,
    cycleId,
    harvestedOn,
    quantityKg,
    quality,
    soldKg,
    avgPriceXofPerKg,
  );
}
