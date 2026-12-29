/// Truthful connection state for an SSH server or session.
///
/// Persisted or serialized exclusively by explicit stable string [value] —
/// never `.index`.
enum ConnectionStatus {
  disconnected('disconnected'),
  connecting('connecting'),
  connected('connected'),
  reconnecting('reconnecting'),
  failed('failed');

  const ConnectionStatus(this.value);

  final String value;

  static ConnectionStatus fromValue(String value) {
    return ConnectionStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => throw FormatException('Unknown ConnectionStatus: $value'),
    );
  }
}
