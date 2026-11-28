class CycleDomainException implements Exception {
  const CycleDomainException(this.code);

  final String code;

  @override
  String toString() => code;
}
