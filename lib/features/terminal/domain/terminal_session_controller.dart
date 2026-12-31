import 'dart:async';

import '../../../core/logging/redacting_logger.dart';
import '../../ssh/domain/host_fingerprint.dart';
import '../../ssh/domain/host_trust_verifier.dart';
import '../../ssh/domain/ssh_transport.dart';
import 'terminal_input_encoder.dart';
import 'terminal_output_buffer.dart';
import 'terminal_pty_channel.dart';
import 'terminal_session_state.dart';

/// Pure-Dart state machine coordinating a single interactive SSH PTY session.
///
/// Decoupled from Flutter widgets, `xterm3`, and `dartssh2`:
/// - Enforces [HostTrustVerifier] before authenticating.
/// - Tracks truthful connection, running-command, exit, timeout, and
///   connection-loss states.
/// - Parses OSC 133 `D` command-completion markers and OSC 7 working-directory
///   updates when emitted by the server shell (never fakes completion timers).
/// - On disconnect during a running command, sets `connectionLost` and
///   `interruptedRunningCommand = true` (never claims success or resumption).
/// - Every reconnect starts a fresh shell with incremented `sessionGeneration`.
class TerminalSessionController {
  TerminalSessionController({
    required this._ptyTransport,
    required this._trustVerifier,
    required this._diagnostics,
    required this._redactor,
    this.encoder = const TerminalInputEncoder(),
    this.onOutputChunk,
    this.onCommandCompleted,
    this.onCurrentPathChanged,
    int maxScrollbackLines = TerminalSessionState.defaultMaxScrollbackLines,
  }) : _outputBuffer = TerminalOutputBuffer(maxLines: maxScrollbackLines),
       _state = TerminalSessionState(
         maxScrollbackLines: maxScrollbackLines.clamp(
           TerminalSessionState.minScrollbackLines,
           TerminalSessionState.maxScrollbackLinesLimit,
         ),
       );

  static final RegExp _osc133DonePattern = RegExp(
    r'\x1b\]133;D(?:;(\d+))?(?:\x07|\x1b\\)',
  );
  static final RegExp _osc7PathPattern = RegExp(
    r'\x1b\]7;file://[^/]*(/[^\x07\x1b]*)(?:\x07|\x1b\\)',
  );
  static final RegExp _cdCommandPattern = RegExp(
    r'''^\s*cd\s+(?:'([^']*)'|"([^"]*)"|([^\s;&|]+))\s*$''',
  );
  static final RegExp _secretPromptPattern = RegExp(
    r'(password|passphrase|enter pin|verification code)\s*(\([^)]*\))?:\s*$',
    caseSensitive: false,
  );

  final TerminalPtyTransport _ptyTransport;
  final HostTrustVerifier _trustVerifier;
  final DiagnosticRepository _diagnostics;
  final SecretRedactor _redactor;
  final TerminalInputEncoder encoder;
  final void Function(String chunk)? onOutputChunk;
  final void Function({required bool succeeded, int? exitCode})?
  onCommandCompleted;
  final void Function(String path)? onCurrentPathChanged;
  final TerminalOutputBuffer _outputBuffer;

  final StreamController<TerminalSessionState> _stateController =
      StreamController<TerminalSessionState>.broadcast();

  TerminalSessionState _state;
  TerminalPtySession? _activeSession;
  StreamSubscription<String>? _outputSubscription;
  bool _userClosing = false;
  bool _disposed = false;

  /// Independent unsent Command Input draft owned by this tab's controller.
  String draftCommandInput = '';

  /// Most recently observed remote working directory (OSC 7 / `cd`).
  String? lastKnownPath;

  /// Best-effort indicator that the remote shell appears to be awaiting
  /// no-echo secret input (password/passphrase prompt) so Command History
  /// skips recording the next submission (`ADR-0011` / `SSHM-11`).
  bool isAwaitingSecretInput = false;

  TerminalSessionState get state => _state;

  Stream<TerminalSessionState> get states => _stateController.stream;

  TerminalOutputBuffer get outputBuffer => _outputBuffer;

  Future<void> connect(
    SshConnectionRequest request, {
    String? initialWorkingDirectory,
  }) async {
    if (_disposed) {
      return;
    }
    await _closeActiveSession(isUserClosing: true);

    HostTrustDecision? pendingDecision;
    final requestRedactor = _buildRequestRedactor(request);

    _emit(
      _state.copyWith(
        phase: TerminalSessionPhase.connecting,
        disconnectReason: TerminalDisconnectReason.none,
        interruptedRunningCommand: false,
        clearStatusDetail: true,
        clearHostTrustDecision: true,
      ),
    );

    final openResult = await _ptyTransport.openShell(
      request,
      cols: _state.cols,
      rows: _state.rows,
      onVerifyHostKey: (hostKeyType, fingerprint) async {
        final decision = await _trustVerifier.evaluate(
          host: request.host,
          port: request.port,
          keyType: hostKeyType,
          fingerprint: fingerprint,
        );
        if (decision.isTrusted) {
          return true;
        }
        pendingDecision = decision;
        return false;
      },
    );

    if (_disposed) {
      await openResult.session?.close();
      return;
    }

    if (pendingDecision != null) {
      final decision = pendingDecision!;
      final reason = decision.isChanged
          ? TerminalDisconnectReason.hostFingerprintChanged
          : TerminalDisconnectReason.hostKeyUntrusted;
      final message = requestRedactor.redact(
        decision.isChanged
            ? 'Host fingerprint changed for ${decision.host}:${decision.port}.'
            : 'Host key requires verification for ${decision.host}:${decision.port}.',
      );
      await _diagnostics.record(
        level: decision.isChanged ? LogLevel.warning : LogLevel.info,
        category: 'terminal_host_trust',
        message: message,
      );
      _emit(
        _state.copyWith(
          phase: TerminalSessionPhase.failed,
          disconnectReason: reason,
          statusDetail: message,
          hostTrustDecision: decision,
        ),
      );
      return;
    }

    if (!openResult.isOpened) {
      final kind = openResult.failureKind ?? SshTestFailureKind.unknown;
      final reason = _mapDisconnectReason(kind);
      final phase = kind == SshTestFailureKind.timeout
          ? TerminalSessionPhase.timedOut
          : TerminalSessionPhase.failed;
      final detail = requestRedactor.redact(
        openResult.sanitizedDetail ?? 'Unable to open interactive SSH shell.',
      );
      await _diagnostics.record(
        level: LogLevel.error,
        category: 'terminal_connect',
        message: detail,
      );
      _emit(
        _state.copyWith(
          phase: phase,
          disconnectReason: reason,
          statusDetail: detail,
          clearHostTrustDecision: true,
        ),
      );
      return;
    }

    final session = openResult.session!;
    final generation = _state.sessionGeneration + 1;
    _activeSession = session;
    _userClosing = false;

    _outputSubscription = session.outputStream.listen((chunk) {
      _outputBuffer.append(chunk);
      _inspectOutputMarkers(chunk);
      onOutputChunk?.call(chunk);
    });

    if (initialWorkingDirectory != null &&
        initialWorkingDirectory.trim().isNotEmpty) {
      lastKnownPath = initialWorkingDirectory.trim();
    }

    _emit(
      _state.copyWith(
        phase: TerminalSessionPhase.connected,
        disconnectReason: TerminalDisconnectReason.none,
        sessionGeneration: generation,
        interruptedRunningCommand: false,
        clearStatusDetail: true,
        clearHostTrustDecision: true,
      ),
    );

    if (initialWorkingDirectory != null &&
        initialWorkingDirectory.trim().isNotEmpty) {
      session.write(encoder.encodeCdCommand(initialWorkingDirectory));
    }

    unawaited(_monitorSessionTermination(session, generation));
  }

  Future<void> trustHostAndReconnect(
    SshConnectionRequest request,
    HostTrustDecision decision, {
    String? initialWorkingDirectory,
  }) async {
    await _trustVerifier.trustHost(decision);
    await connect(request, initialWorkingDirectory: initialWorkingDirectory);
  }

  void toggleCtrl() {
    _emit(_state.copyWith(ctrlArmed: !_state.ctrlArmed));
  }

  void toggleAlt() {
    _emit(_state.copyWith(altArmed: !_state.altArmed));
  }

  void sendRawInput(String input) {
    final session = _activeSession;
    if (session == null || input.isEmpty) {
      return;
    }
    final encoded = encoder.encodeWithModifiers(
      input,
      ctrlArmed: _state.ctrlArmed,
      altArmed: _state.altArmed,
    );
    session.write(encoded.payload);
    if (encoded.resetCtrl || encoded.resetAlt) {
      _emit(
        _state.copyWith(
          ctrlArmed: encoded.resetCtrl ? false : _state.ctrlArmed,
          altArmed: encoded.resetAlt ? false : _state.altArmed,
        ),
      );
    }
  }

  void sendToolbarKey(TerminalToolbarKey key) {
    final session = _activeSession;
    if (session == null) {
      return;
    }
    session.write(encoder.encodeToolbarKey(key));
  }

  void sendCommand(String command) {
    final session = _activeSession;
    if (session == null) {
      return;
    }
    isAwaitingSecretInput = false;
    draftCommandInput = '';
    final payload = encoder.encodeCommandSubmission(command);
    if (command.trim().isNotEmpty) {
      _trackCdCommand(command);
      _emit(
        _state.copyWith(
          phase: TerminalSessionPhase.runningCommand,
          interruptedRunningCommand: false,
          clearStatusDetail: true,
        ),
      );
    }
    session.write(payload);
  }

  /// Truthfully records shell-reported command completion (e.g. from OSC 133).
  void notifyCommandCompleted({int? exitCode}) {
    final succeeded = exitCode == null || exitCode == 0;
    _emit(
      _state.copyWith(
        phase: succeeded
            ? TerminalSessionPhase.commandSucceeded
            : TerminalSessionPhase.commandFailed,
        interruptedRunningCommand: false,
        clearStatusDetail: true,
      ),
    );
    onCommandCompleted?.call(succeeded: succeeded, exitCode: exitCode);
  }

  void resize(int cols, int rows) {
    final safeCols = cols.clamp(1, 500);
    final safeRows = rows.clamp(1, 200);
    if (safeCols == _state.cols && safeRows == _state.rows) {
      return;
    }
    _emit(_state.copyWith(cols: safeCols, rows: safeRows));
    _activeSession?.resize(safeCols, safeRows);
  }

  Future<void> disconnect() async {
    await _closeActiveSession(isUserClosing: true);
    _emit(
      _state.copyWith(
        phase: TerminalSessionPhase.disconnected,
        disconnectReason: TerminalDisconnectReason.userClosed,
        interruptedRunningCommand: false,
        ctrlArmed: false,
        altArmed: false,
        clearStatusDetail: true,
      ),
    );
  }

  Future<void> dispose() async {
    if (_disposed) {
      return;
    }
    _disposed = true;
    await _closeActiveSession(isUserClosing: true);
    await _stateController.close();
  }

  void _inspectOutputMarkers(String chunk) {
    for (final match in _osc7PathPattern.allMatches(chunk)) {
      final rawPath = match.group(1);
      if (rawPath != null && rawPath.isNotEmpty) {
        final decoded = Uri.decodeFull(rawPath);
        if (decoded != lastKnownPath) {
          lastKnownPath = decoded;
          onCurrentPathChanged?.call(decoded);
        }
      }
    }

    for (final match in _osc133DonePattern.allMatches(chunk)) {
      final codeStr = match.group(1);
      final exitCode = codeStr == null ? null : int.tryParse(codeStr);
      notifyCommandCompleted(exitCode: exitCode);
    }

    final stripped = chunk.replaceAll(
      RegExp(r'\x1b\[[0-9;]*[A-Za-z]|\x1b\][^\x07\x1b]*(?:\x07|\x1b\\)'),
      '',
    );
    if (stripped.trim().isNotEmpty) {
      isAwaitingSecretInput = _secretPromptPattern.hasMatch(stripped);
    }
  }

  void _trackCdCommand(String command) {
    final match = _cdCommandPattern.firstMatch(command);
    if (match == null) {
      return;
    }
    final target = (match.group(1) ?? match.group(2) ?? match.group(3) ?? '')
        .trim();
    if (target.isEmpty || target == '-') {
      return;
    }
    final String resolved;
    if (target.startsWith('/') || target.startsWith('~')) {
      resolved = target;
    } else if (lastKnownPath != null && lastKnownPath!.isNotEmpty) {
      final base = lastKnownPath!.endsWith('/')
          ? lastKnownPath!.substring(0, lastKnownPath!.length - 1)
          : lastKnownPath!;
      resolved = '$base/$target';
    } else {
      return;
    }
    if (resolved != lastKnownPath) {
      lastKnownPath = resolved;
      onCurrentPathChanged?.call(resolved);
    }
  }

  Future<void> _monitorSessionTermination(
    TerminalPtySession session,
    int generation,
  ) async {
    try {
      await session.done;
    } catch (_) {
      // Treated as connection drop below.
    }
    if (_disposed || _state.sessionGeneration != generation) {
      return;
    }
    if (_userClosing) {
      return;
    }

    final wasRunning = _state.phase == TerminalSessionPhase.runningCommand;
    final exitCode = session.exitCode;
    _activeSession = null;
    final sub = _outputSubscription;
    _outputSubscription = null;
    unawaited(sub?.cancel());
    unawaited(session.close());

    if (wasRunning) {
      _emit(
        _state.copyWith(
          phase: TerminalSessionPhase.connectionLost,
          disconnectReason: TerminalDisconnectReason.networkDropped,
          interruptedRunningCommand: true,
          ctrlArmed: false,
          altArmed: false,
          statusDetail:
              'Connection lost while a command was running. '
              'The previous shell session ended and was not restored.',
        ),
      );
      return;
    }

    if (exitCode != null) {
      _emit(
        _state.copyWith(
          phase: TerminalSessionPhase.disconnected,
          disconnectReason: TerminalDisconnectReason.remoteShellExited,
          interruptedRunningCommand: false,
          ctrlArmed: false,
          altArmed: false,
          statusDetail: 'Remote shell exited (code $exitCode).',
        ),
      );
      return;
    }

    _emit(
      _state.copyWith(
        phase: TerminalSessionPhase.connectionLost,
        disconnectReason: TerminalDisconnectReason.networkDropped,
        interruptedRunningCommand: false,
        ctrlArmed: false,
        altArmed: false,
        statusDetail: 'SSH connection dropped. Reconnect to start a new shell.',
      ),
    );
  }

  Future<void> _closeActiveSession({required bool isUserClosing}) async {
    _userClosing = isUserClosing;
    await _outputSubscription?.cancel();
    _outputSubscription = null;
    final session = _activeSession;
    _activeSession = null;
    if (session != null) {
      await session.close();
    }
  }

  TerminalDisconnectReason _mapDisconnectReason(SshTestFailureKind kind) {
    return switch (kind) {
      SshTestFailureKind.hostUntrusted =>
        TerminalDisconnectReason.hostKeyUntrusted,
      SshTestFailureKind.hostFingerprintChanged =>
        TerminalDisconnectReason.hostFingerprintChanged,
      SshTestFailureKind.authenticationFailed =>
        TerminalDisconnectReason.authenticationFailed,
      SshTestFailureKind.passphraseRequired =>
        TerminalDisconnectReason.passphraseRequired,
      SshTestFailureKind.timeout => TerminalDisconnectReason.timeout,
      SshTestFailureKind.connectionRefused ||
      SshTestFailureKind.hostUnreachable =>
        TerminalDisconnectReason.networkDropped,
      _ => TerminalDisconnectReason.protocolError,
    };
  }

  SecretRedactor _buildRequestRedactor(SshConnectionRequest request) {
    final redactor = SecretRedactor();
    if (request.password != null && request.password!.isNotEmpty) {
      redactor.registerSecret(request.password!);
    }
    if (request.passphrase != null && request.passphrase!.isNotEmpty) {
      redactor.registerSecret(request.passphrase!);
    }
    return _CompositeRedactor(primary: _redactor, request: redactor);
  }

  void _emit(TerminalSessionState next) {
    if (_disposed || _state == next) {
      return;
    }
    _state = next;
    _stateController.add(next);
  }
}

class _CompositeRedactor extends SecretRedactor {
  _CompositeRedactor({required this._primary, required this._request});

  final SecretRedactor _primary;
  final SecretRedactor _request;

  @override
  String redact(String input) => _primary.redact(_request.redact(input));
}
