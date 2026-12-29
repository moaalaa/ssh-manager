import '../../ssh/domain/host_fingerprint.dart';
import '../../ssh/domain/ssh_transport.dart';

/// Pure-Dart handle representing a live interactive SSH PTY shell session.
abstract interface class TerminalPtySession {
  Stream<String> get outputStream;

  Future<void> get done;

  int? get exitCode;

  void write(String data);

  void resize(int cols, int rows);

  Future<void> close();
}

/// Outcome of opening an interactive PTY Login Shell.
class TerminalPtyOpenResult {
  const TerminalPtyOpenResult._({
    this.session,
    this.failureKind,
    this.hostTrustDecision,
    this.sanitizedDetail,
  });

  const TerminalPtyOpenResult.opened(TerminalPtySession session)
    : this._(session: session);

  const TerminalPtyOpenResult.failed({
    required SshTestFailureKind failureKind,
    HostTrustDecision? hostTrustDecision,
    String? sanitizedDetail,
  }) : this._(
         failureKind: failureKind,
         hostTrustDecision: hostTrustDecision,
         sanitizedDetail: sanitizedDetail,
       );

  final TerminalPtySession? session;
  final SshTestFailureKind? failureKind;
  final HostTrustDecision? hostTrustDecision;
  final String? sanitizedDetail;

  bool get isOpened => session != null;
}

/// Pure-Dart PTY transport abstraction decoupled from `dartssh2` and Flutter.
abstract interface class TerminalPtyTransport {
  Future<TerminalPtyOpenResult> openShell(
    SshConnectionRequest request, {
    required int cols,
    required int rows,
    required HostKeyVerifyCallback onVerifyHostKey,
  });
}
