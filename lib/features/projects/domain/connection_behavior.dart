/// Connection behavior preference for a Project.
///
/// Persisted exclusively by explicit stable string [value] — never `.index`.
/// Actual session orchestration and reconnection are implemented in Stage 6.
enum ConnectionBehavior {
  manual('manual'),
  autoConnect('auto_connect');

  const ConnectionBehavior(this.value);

  final String value;

  static ConnectionBehavior fromValue(String value) {
    return ConnectionBehavior.values.firstWhere(
      (behavior) => behavior.value == value,
      orElse: () => throw FormatException('Unknown ConnectionBehavior: $value'),
    );
  }
}
