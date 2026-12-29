/// User-selected application appearance mode.
///
/// Persisted exclusively by its stable string [value] — never by `.index`.
enum AppThemePreference {
  system('system'),
  light('light'),
  dark('dark');

  const AppThemePreference(this.value);

  final String value;

  static AppThemePreference fromValue(String value) {
    return AppThemePreference.values.firstWhere(
      (theme) => theme.value == value,
      orElse: () => throw FormatException('Unknown AppThemePreference: $value'),
    );
  }
}
