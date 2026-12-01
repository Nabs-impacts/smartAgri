import 'plot_geometry.dart';

enum SoilType {
  sandy('sandy'),
  loam('loam'),
  clay('clay'),
  laterite('laterite'),
  other('other');

  const SoilType(this.apiValue);

  final String apiValue;

  static SoilType? fromApi(Object? value) {
    for (final SoilType type in SoilType.values) {
      if (type.apiValue == value) {
        return type;
      }
    }
    return null;
  }
}

enum IrrigationType {
  rainfed('rainfed'),
  drip('drip'),
  gravity('gravity'),
  well('well'),
  other('other');

  const IrrigationType(this.apiValue);

  final String apiValue;

  static IrrigationType? fromApi(Object? value) {
    for (final IrrigationType type in IrrigationType.values) {
      if (type.apiValue == value) {
        return type;
      }
    }
    return null;
  }
}

class Plot {
  const Plot({
    required this.id,
    required this.farmId,
    required this.name,
    this.areaHa,
    this.soilType,
    this.irrigation,
    this.geometry,
    this.updatedAt,
  });

  final String id;
  final String farmId;
  final String name;
  final double? areaHa;
  final SoilType? soilType;
  final IrrigationType? irrigation;
  final PlotGeometry? geometry;
  final DateTime? updatedAt;

  factory Plot.fromJson(Map<String, dynamic> json) {
    return Plot(
      id: json['id'] as String? ?? '',
      farmId: json['farm_id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      areaHa: _area(json['area_ha']),
      soilType: SoilType.fromApi(json['soil_type']),
      irrigation: IrrigationType.fromApi(json['irrigation']),
      geometry: _geometry(json['geom']),
      updatedAt: _date(json['updated_at']),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is Plot &&
        other.id == id &&
        other.farmId == farmId &&
        other.name == name &&
        other.areaHa == areaHa &&
        other.soilType == soilType &&
        other.irrigation == irrigation &&
        other.geometry == geometry &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode => Object.hash(
    id,
    farmId,
    name,
    areaHa,
    soilType,
    irrigation,
    geometry,
    updatedAt,
  );
}

PlotGeometry? _geometry(Object? value) {
  if (value is Map) {
    try {
      return PlotGeometry.fromGeoJson(Map<String, dynamic>.from(value));
    } catch (_) {
      return null;
    }
  }
  return null;
}

double? _area(Object? value) {
  if (value is num) {
    return value.toDouble();
  }
  if (value is String) {
    return double.tryParse(value.replaceAll(',', '.'));
  }
  return null;
}

DateTime? _date(Object? value) {
  if (value is String) {
    return DateTime.tryParse(value);
  }
  return null;
}
