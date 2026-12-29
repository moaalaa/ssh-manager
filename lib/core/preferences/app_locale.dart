/// User-selected application language preference.
///
/// Persisted exclusively by its stable string [value] — never by `.index`.
enum AppLocale {
  system('system'),
  english('en'),
  arabic('ar');

  const AppLocale(this.value);

  final String value;

  static AppLocale fromValue(String value) {
    return AppLocale.values.firstWhere(
      (locale) => locale.value == value,
      orElse: () => throw FormatException('Unknown AppLocale: $value'),
    );
  }
}

/// Resolves the effective supported language code (`'en'` or `'ar'`) from
/// the user's [preference] and the host device's [deviceLanguageCode].
String resolveLanguageCode(AppLocale preference, String deviceLanguageCode) {
  return switch (preference) {
    AppLocale.english => 'en',
    AppLocale.arabic => 'ar',
    AppLocale.system =>
      deviceLanguageCode.toLowerCase().startsWith('ar') ? 'ar' : 'en',
  };
}
