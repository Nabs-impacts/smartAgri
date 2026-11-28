import '../../../core/i18n/app_localizations.dart';
import '../../catalog/domain/admin_area.dart';
import '../domain/farm.dart';
import '../domain/farms_exception.dart';
import '../domain/plot.dart';
import '../domain/plot_geometry.dart';

String? farmRegionName(Farm farm, List<AdminArea> areas) {
  final int? id = farm.adminAreaId;
  if (id == null) {
    return null;
  }
  for (final AdminArea area in areas) {
    if (area.id == id) {
      return area.name;
    }
  }
  return null;
}

String formatAreaHa(double area) {
  final String number = area == area.roundToDouble()
      ? area.toInt().toString()
      : area
            .toStringAsFixed(2)
            .replaceFirst(RegExp(r'0+$'), '')
            .replaceFirst(RegExp(r'\.$'), '');
  return '${number.replaceAll('.', ',')} ha';
}

String? farmLocationLine(Farm farm, List<AdminArea> areas) {
  final String? region = farmRegionName(farm, areas);
  final String? village = farm.village;
  final List<String> parts = <String>[
    if (village != null && village.isNotEmpty) village,
    if (region != null && region.isNotEmpty) region,
  ];
  if (parts.isEmpty) {
    return null;
  }
  return parts.join(' · ');
}

String soilTypeLabel(AppLocalizations strings, SoilType type) {
  return switch (type) {
    SoilType.sandy => strings.soilSandy,
    SoilType.loam => strings.soilLoam,
    SoilType.clay => strings.soilClay,
    SoilType.laterite => strings.soilLaterite,
    SoilType.other => strings.soilOther,
  };
}

String irrigationTypeLabel(AppLocalizations strings, IrrigationType type) {
  return switch (type) {
    IrrigationType.rainfed => strings.irrigationRainfed,
    IrrigationType.drip => strings.irrigationDrip,
    IrrigationType.gravity => strings.irrigationGravity,
    IrrigationType.well => strings.irrigationWell,
    IrrigationType.other => strings.irrigationOther,
  };
}

String farmsDomainErrorMessage(
  AppLocalizations strings,
  FarmsDomainException error,
) {
  final PlotGeometryError? geometryError = error.geometryError;
  if (geometryError != null) {
    return switch (geometryError) {
      PlotGeometryError.tooFewVertices => strings.plotBoundaryTooFew,
      PlotGeometryError.selfIntersection =>
        strings.plotBoundarySelfIntersection,
      PlotGeometryError.tooManyVertices => strings.plotBoundaryTooMany,
      PlotGeometryError.zeroArea => strings.plotBoundaryZeroArea,
      PlotGeometryError.areaTooLarge => strings.plotBoundaryAreaTooLarge,
      PlotGeometryError.coordinatesOutOfBounds =>
        strings.plotBoundaryOutOfBounds,
    };
  }
  return switch (error.code) {
    'invalid_location' => strings.farmPositionInvalid,
    'invalid_geometry' => strings.plotGeometryInvalid,
    _ => strings.errorGeneric,
  };
}
