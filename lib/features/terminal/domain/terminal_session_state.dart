import '../../ssh/domain/host_fingerprint.dart';

/// Truthful lifecycle phases for an interactive SSH PTY terminal session.
///
/// Serialized exclusively by explicit stable string [value] — never `.index`.
enum TerminalSessionPhase {
  disconnected('disconnected'),
  connecting('connecting'),
  connected('connected'),
  runningCommand('running_command'),
  commandSucceeded('command_succeeded'),
  commandFailed('command_failed'),
  timedOut('timed_out'),
  connectionLost('connection_lost'),
  failed('failed');

  const TerminalSessionPhase(this.value);

  final String value;

  static TerminalSessionPhase fromValue(String value) {
    return TerminalSessionPhase.values.firstWhere(
      (phase) => phase.value == value,
      orElse: () =>
          throw FormatException('Unknown TerminalSessionPhase: $value'),
    );
  }
}

/// Reason a terminal session ended or failed to connect.
///
/// Serialized exclusively by explicit stable string [value] — never `.index`.
enum TerminalDisconnectReason {
  none('none'),
  userClosed('user_closed'),
  hostKeyUntrusted('host_key_untrusted'),
  hostFingerprintChanged('host_fingerprint_changed'),
  authenticationFailed('authentication_failed'),
  passphraseRequired('passphrase_required'),
  timeout('timeout'),
  networkDropped('network_dropped'),
  remoteShellExited('remote_shell_exited'),
  protocolError('protocol_error');

  const TerminalDisconnectReason(this.value);

  final String value;

  static TerminalDisconnectReason fromValue(String value) {
    return TerminalDisconnectReason.values.firstWhere(
      (reason) => reason.value == value,
      orElse: () =>
          throw FormatException('Unknown TerminalDisconnectReason: $value'),
    );
  }
}

/// Immutable state snapshot emitted by `TerminalSessionController`.
class TerminalSessionState {
  const TerminalSessionState({
    this.phase = TerminalSessionPhase.disconnected,
    this.disconnectReason = TerminalDisconnectReason.none,
    this.statusDetail,
    this.hostTrustDecision,
    this.sessionGeneration = 0,
    this.interruptedRunningCommand = false,
    this.ctrlArmed = false,
    this.altArmed = false,
    this.maxScrollbackLines = defaultMaxScrollbackLines,
    this.cols = defaultCols,
    this.rows = defaultRows,
  });

  static const int defaultMaxScrollbackLines = 5000;
  static const int minScrollbackLines = 1000;
  static const int maxScrollbackLinesLimit = 25000;
  static const int defaultCols = 80;
  static const int defaultRows = 24;

  final TerminalSessionPhase phase;
  final TerminalDisconnectReason disconnectReason;
  final String? statusDetail;
  final HostTrustDecision? hostTrustDecision;
  final int sessionGeneration;
  final bool interruptedRunningCommand;
  final bool ctrlArmed;
  final bool altArmed;
  final int maxScrollbackLines;
  final int cols;
  final int rows;

  bool get isActive =>
      phase == TerminalSessionPhase.connected ||
      phase == TerminalSessionPhase.runningCommand ||
      phase == TerminalSessionPhase.commandSucceeded ||
      phase == TerminalSessionPhase.commandFailed;

  bool get isConnecting => phase == TerminalSessionPhase.connecting;

  TerminalSessionState copyWith({
    TerminalSessionPhase? phase,
    TerminalDisconnectReason? disconnectReason,
    String? statusDetail,
    bool clearStatusDetail = false,
    HostTrustDecision? hostTrustDecision,
    bool clearHostTrustDecision = false,
    int? sessionGeneration,
    bool? interruptedRunningCommand,
    bool? ctrlArmed,
    bool? altArmed,
    int? maxScrollbackLines,
    int? cols,
    int? rows,
  }) {
    return TerminalSessionState(
      phase: phase ?? this.phase,
      disconnectReason: disconnectReason ?? this.disconnectReason,
      statusDetail: clearStatusDetail
          ? null
          : (statusDetail ?? this.statusDetail),
      hostTrustDecision: clearHostTrustDecision
          ? null
          : (hostTrustDecision ?? this.hostTrustDecision),
      sessionGeneration: sessionGeneration ?? this.sessionGeneration,
      interruptedRunningCommand:
          interruptedRunningCommand ?? this.interruptedRunningCommand,
      ctrlArmed: ctrlArmed ?? this.ctrlArmed,
      altArmed: altArmed ?? this.altArmed,
      maxScrollbackLines: maxScrollbackLines ?? this.maxScrollbackLines,
      cols: cols ?? this.cols,
      rows: rows ?? this.rows,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TerminalSessionState &&
            other.phase == phase &&
            other.disconnectReason == disconnectReason &&
            other.statusDetail == statusDetail &&
            other.hostTrustDecision == hostTrustDecision &&
            other.sessionGeneration == sessionGeneration &&
            other.interruptedRunningCommand == interruptedRunningCommand &&
            other.ctrlArmed == ctrlArmed &&
            other.altArmed == altArmed &&
            other.maxScrollbackLines == maxScrollbackLines &&
            other.cols == cols &&
            other.rows == rows);
  }

  @override
  int get hashCode => Object.hash(
    phase,
    disconnectReason,
    statusDetail,
    hostTrustDecision,
    sessionGeneration,
    interruptedRunningCommand,
    ctrlArmed,
    altArmed,
    maxScrollbackLines,
    cols,
    rows,
  );
}
