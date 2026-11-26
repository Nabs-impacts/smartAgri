import '../../../core/i18n/app_language.dart';

class Crop {
  const Crop({
    required this.id,
    required this.code,
    required this.nameFr,
    required this.category,
    this.nameEn,
    this.cycleDays,
  });

  final int id;
  final String code;
  final String nameFr;
  final String? nameEn;
  final String category;
  final int? cycleDays;

  String localizedName(AppLanguage language) {
    final String? candidate = switch (language) {
      AppLanguage.fr => nameFr,
      AppLanguage.en => nameEn,
    };
    if (candidate == null || candidate.trim().isEmpty) {
      return nameFr;
    }
    return candidate;
  }

  factory Crop.fromJson(Map<String, dynamic> json) {
    return Crop(
      id: (json['id'] as num?)?.toInt() ?? 0,
      code: json['code'] as String? ?? '',
      nameFr: json['name_fr'] as String? ?? '',
      nameEn: json['name_en'] as String?,
      category: json['category'] as String? ?? '',
      cycleDays: (json['cycle_days'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'code': code,
      'name_fr': nameFr,
      'name_en': nameEn,
      'category': category,
      'cycle_days': cycleDays,
    };
  }
}
