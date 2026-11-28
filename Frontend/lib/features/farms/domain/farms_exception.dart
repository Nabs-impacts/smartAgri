import 'plot_geometry.dart';

class FarmsDomainException implements Exception {
  const FarmsDomainException(this.code, {this.geometryError});

  final String code;
  final PlotGeometryError? geometryError;

  @override
  String toString() => code;
}
