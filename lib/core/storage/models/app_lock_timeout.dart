/// Predefined inactivity auto-lock periods (product requirements §7.2).
///
/// Persisted exclusively by explicit stable string [value] — never `.index`.
enum AppLockTimeout {
  immediately('immediately', Duration.zero),
  thirtySeconds('30_seconds', Duration(seconds: 30)),
  oneMinute('1_minute', Duration(minutes: 1)),
  fiveMinutes('5_minutes', Duration(minutes: 5)),
  fifteenMinutes('15_minutes', Duration(minutes: 15));

  const AppLockTimeout(this.value, this.duration);

  final String value;
  final Duration duration;

  static AppLockTimeout fromValue(String value) {
    return AppLockTimeout.values.firstWhere(
      (timeout) => timeout.value == value,
      orElse: () => throw FormatException('Unknown AppLockTimeout: $value'),
    );
  }
}
