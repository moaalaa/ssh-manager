/// Raised when attempting to open a new SSH session while at the user's
/// configured maximum active sessions limit (`ADR-0011` / `SSHM-09`).
///
/// Existing sessions are NEVER disconnected automatically to make room.
class SessionLimitReachedException implements Exception {
  const SessionLimitReachedException({
    required this.activeCount,
    required this.maxAllowed,
  });

  final int activeCount;
  final int maxAllowed;

  @override
  String toString() =>
      'SessionLimitReachedException(active: $activeCount, max: $maxAllowed)';
}
