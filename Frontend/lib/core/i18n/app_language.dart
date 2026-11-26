enum AppLanguage {
  fr('fr', 'FR'),
  en('en', 'EN');

  const AppLanguage(this.apiCode, this.label);

  final String apiCode;
  final String label;

  static AppLanguage fromApiCode(String? code) {
    return code == 'en' ? AppLanguage.en : AppLanguage.fr;
  }
}
