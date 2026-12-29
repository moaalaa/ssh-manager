import 'dart:async';

import 'package:ssh_manager/features/ssh/domain/ssh_transport.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_pty_channel.dart';

/// Deterministic in-memory fake [TerminalPtySession] for automated tests.
class FakeTerminalPtySession implements TerminalPtySession {
  final StreamController<String> _outputController =
      StreamController<String>.broadcast();
  final Completer<void> _doneCompleter = Completer<void>();

  final List<String> writes = <String>[];
  final List<({int cols, int rows})> resizes = <({int cols, int rows})>[];
  int? _exitCode;
  bool closed = false;

  @override
  Stream<String> get outputStream => _outputController.stream;

  @override
  Future<void> get done => _doneCompleter.future;

  @override
  int? get exitCode => _exitCode;

  void emitOutput(String chunk) {
    if (!closed) {
      _outputController.add(chunk);
    }
  }

  /// Simulates an unexpected network disconnect (no exit code).
  void simulateUnexpectedDrop() {
    if (!_doneCompleter.isCompleted) {
      _doneCompleter.complete();
    }
  }

  /// Simulates clean remote shell exit with [code].
  void simulateRemoteExit(int code) {
    _exitCode = code;
    if (!_doneCompleter.isCompleted) {
      _doneCompleter.complete();
    }
  }

  @override
  void write(String data) {
    writes.add(data);
  }

  @override
  void resize(int cols, int rows) {
    resizes.add((cols: cols, rows: rows));
  }

  @override
  Future<void> close() async {
    if (closed) {
      return;
    }
    closed = true;
    if (!_doneCompleter.isCompleted) {
      _doneCompleter.complete();
    }
    await _outputController.close();
  }
}

/// Configurable fake [TerminalPtyTransport] (never opens network sockets).
class FakeTerminalPtyTransport implements TerminalPtyTransport {
  FakeTerminalPtyTransport({
    this.presentedHostKeyType = 'ssh-ed25519',
    this.presentedFingerprint = 'SHA256:FAKE_TERMINAL_FP',
    this.invokeHostKeyCallback = true,
  });

  String presentedHostKeyType;
  String presentedFingerprint;
  bool invokeHostKeyCallback;
  TerminalPtyOpenResult? forcedFailure;

  final List<FakeTerminalPtySession> createdSessions =
      <FakeTerminalPtySession>[];
  final List<SshConnectionRequest> requests = <SshConnectionRequest>[];

  FakeTerminalPtySession? get latestSession =>
      createdSessions.isEmpty ? null : createdSessions.last;

  @override
  Future<TerminalPtyOpenResult> openShell(
    SshConnectionRequest request, {
    required int cols,
    required int rows,
    required HostKeyVerifyCallback onVerifyHostKey,
  }) async {
    requests.add(request);
    if (invokeHostKeyCallback) {
      final trusted = await onVerifyHostKey(
        presentedHostKeyType,
        presentedFingerprint,
      );
      if (!trusted) {
        return const TerminalPtyOpenResult.failed(
          failureKind: SshTestFailureKind.hostUntrusted,
          sanitizedDetail: 'Host key rejected by callback.',
        );
      }
    }
    if (forcedFailure != null) {
      return forcedFailure!;
    }
    final session = FakeTerminalPtySession();
    createdSessions.add(session);
    return TerminalPtyOpenResult.opened(session);
  }
}
