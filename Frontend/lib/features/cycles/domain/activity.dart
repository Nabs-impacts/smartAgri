import 'activity_type.dart';

class Activity {
  const Activity({
    required this.id,
    required this.cycleId,
    required this.type,
    required this.performedOn,
    this.productName,
    this.quantity,
    this.unit,
    this.costXof,
    this.notes,
  });

  final String id;
  final String cycleId;
  final ActivityType type;
  final DateTime performedOn;
  final String? productName;
  final double? quantity;
  final String? unit;
  final int? costXof;
  final String? notes;

  @override
  bool operator ==(Object other) {
    return other is Activity &&
        other.id == id &&
        other.cycleId == cycleId &&
        other.type == type &&
        other.performedOn == performedOn &&
        other.productName == productName &&
        other.quantity == quantity &&
        other.unit == unit &&
        other.costXof == costXof &&
        other.notes == notes;
  }

  @override
  int get hashCode => Object.hash(
    id,
    cycleId,
    type,
    performedOn,
    productName,
    quantity,
    unit,
    costXof,
    notes,
  );
}
