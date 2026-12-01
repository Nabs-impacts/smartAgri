import 'dart:convert';
import 'dart:isolate';

const int isolateGeometryVertexThreshold = 200;

int geometryVertexCount(Object? value) {
  if (value is Map) {
    return geometryVertexCount(value['coordinates']);
  }
  if (value is List) {
    if (value.length >= 2 && value[0] is num && value[1] is num) {
      return 1;
    }
    int total = 0;
    for (final Object? item in value) {
      total += geometryVertexCount(item);
    }
    return total;
  }
  return 0;
}

Future<String> encodeGeometryJson(Object? value) async {
  if (geometryVertexCount(value) < isolateGeometryVertexThreshold) {
    return jsonEncode(value);
  }
  return Isolate.run<String>(() => jsonEncode(value));
}
