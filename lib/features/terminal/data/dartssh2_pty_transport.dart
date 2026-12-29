import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:dartssh2/dartssh2.dart';

import '../../ssh/domain/auth_method.dart';
import '../../ssh/domain/ssh_transport.dart';
import '../domain/terminal_pty_channel.dart';

/// Production [TerminalPtyTransport] backed by `dartssh2` (`ADR-0010`).
///
/// Opens the server's default Login Shell over an `xterm-256color` PTY without
/// introducing custom shell profiles.
class DartSshPtyTransport implements TerminalPtyTransport {
  const DartSshPtyTransport();

  @override
  Future<TerminalPtyOpenResult> openShell(
    SshConnectionRequest request, {
    required int cols,
    required int rows,
    required HostKeyVerifyCallback onVerifyHostKey,
  }) async {
    List<SSHKeyPair>? identities;
    if (request.authMethod == AuthMethod.privateKey) {
      final keyBytes = request.privateKeyBytes;
      if (keyBytes == null || keyBytes.isEmpty) {
        return const TerminalPtyOpenResult.failed(
          failureKind: SshTestFailureKind.invalidPrivateKey,
          sanitizedDetail: 'No private key material provided.',
        );
      }
      final String pemText;
      try {
        pemText = utf8.decode(keyBytes, allowMalformed: false);
      } on FormatException {
        return const TerminalPtyOpenResult.failed(
          failureKind: SshTestFailureKind.invalidPrivateKey,
          sanitizedDetail: 'Private key file is not valid UTF-8 PEM text.',
        );
      }
      final parsed = await _parseKeyPairs(pemText, request.passphrase);
      if (parsed.failureKind != null) {
        return TerminalPtyOpenResult.failed(
          failureKind: parsed.failureKind!,
          sanitizedDetail: parsed.detail,
        );
      }
      identities = parsed.pairs;
    }

    SSHSocket? socket;
    SSHClient? client;
    var hostKeyRejected = false;

    try {
      socket = await SSHSocket.connect(
        request.host.trim(),
        request.port,
        timeout: request.timeout,
      );
      client = SSHClient(
        socket,
        username: request.username.trim(),
        identities: identities,
        onPasswordRequest: request.authMethod == AuthMethod.password
            ? () => request.password
            : null,
        handshakeTimeout: request.timeout,
        authTimeout: request.timeout,
        onVerifyHostKeyBlob:
            (negotiatedType, fingerprintBytes, hostKeyBlob) async {
              String canonicalType = negotiatedType;
              try {
                final type = SSHHostKey.getType(hostKeyBlob);
                if (type.isNotEmpty) {
                  canonicalType = type;
                }
              } catch (_) {
                // Keep negotiated type fallback.
              }
              final fingerprint = utf8.decode(fingerprintBytes);
              final accepted = await onVerifyHostKey(
                canonicalType,
                fingerprint,
              );
              if (!accepted) {
                hostKeyRejected = true;
              }
              return accepted;
            },
      );

      await client.authenticated.timeout(request.timeout);
      final shell = await client.shell(
        pty: SSHPtyConfig(type: 'xterm-256color', width: cols, height: rows),
      );
      return TerminalPtyOpenResult.opened(
        _DartSshPtySession(socket: socket, client: client, shell: shell),
      );
    } on TimeoutException {
      client?.close();
      await socket?.close();
      return const TerminalPtyOpenResult.failed(
        failureKind: SshTestFailureKind.timeout,
        sanitizedDetail: 'Connection timed out while opening SSH shell.',
      );
    } on SocketException catch (error) {
      client?.close();
      await socket?.close();
      final msg = error.osError?.message ?? error.message;
      final kind = msg.toLowerCase().contains('refused')
          ? SshTestFailureKind.connectionRefused
          : SshTestFailureKind.hostUnreachable;
      return TerminalPtyOpenResult.failed(
        failureKind: kind,
        sanitizedDetail: 'Network error: $msg',
      );
    } on SSHAuthFailError {
      client?.close();
      await socket?.close();
      return const TerminalPtyOpenResult.failed(
        failureKind: SshTestFailureKind.authenticationFailed,
        sanitizedDetail: 'SSH authentication was rejected by the server.',
      );
    } on SSHAuthAbortError {
      client?.close();
      await socket?.close();
      return const TerminalPtyOpenResult.failed(
        failureKind: SshTestFailureKind.authenticationFailed,
        sanitizedDetail: 'SSH authentication aborted.',
      );
    } on SSHHostkeyError {
      client?.close();
      await socket?.close();
      return const TerminalPtyOpenResult.failed(
        failureKind: SshTestFailureKind.hostUntrusted,
        sanitizedDetail: 'SSH host key verification failed.',
      );
    } catch (error) {
      client?.close();
      await socket?.close();
      return TerminalPtyOpenResult.failed(
        failureKind: hostKeyRejected
            ? SshTestFailureKind.hostUntrusted
            : SshTestFailureKind.protocolError,
        sanitizedDetail: hostKeyRejected
            ? 'SSH host key was not trusted.'
            : 'SSH shell error: $error',
      );
    }
  }
}

class _DartSshPtySession implements TerminalPtySession {
  _DartSshPtySession({
    required this._socket,
    required this._client,
    required this._shell,
  }) {
    _stdoutSub = _shell.stdout
        .cast<List<int>>()
        .transform(const Utf8Decoder(allowMalformed: true))
        .listen(_outputController.add);
    _stderrSub = _shell.stderr
        .cast<List<int>>()
        .transform(const Utf8Decoder(allowMalformed: true))
        .listen(_outputController.add);
    _shell.done.whenComplete(() {
      if (!_doneCompleter.isCompleted) {
        _doneCompleter.complete();
      }
    });
  }

  final SSHSocket _socket;
  final SSHClient _client;
  final SSHSession _shell;
  final StreamController<String> _outputController =
      StreamController<String>.broadcast();
  final Completer<void> _doneCompleter = Completer<void>();
  StreamSubscription<String>? _stdoutSub;
  StreamSubscription<String>? _stderrSub;
  bool _closed = false;

  @override
  Stream<String> get outputStream => _outputController.stream;

  @override
  Future<void> get done => _doneCompleter.future;

  @override
  int? get exitCode => _shell.exitCode;

  @override
  void write(String data) {
    if (_closed) {
      return;
    }
    _shell.write(Uint8List.fromList(utf8.encode(data)));
  }

  @override
  void resize(int cols, int rows) {
    if (_closed) {
      return;
    }
    _shell.resizeTerminal(cols, rows);
  }

  @override
  Future<void> close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    await _stdoutSub?.cancel();
    await _stderrSub?.cancel();
    _shell.close();
    _client.close();
    await _socket.close();
    if (!_doneCompleter.isCompleted) {
      _doneCompleter.complete();
    }
    await _outputController.close();
  }
}

Future<
  ({List<SSHKeyPair>? pairs, SshTestFailureKind? failureKind, String? detail})
>
_parseKeyPairs(String pemText, String? passphrase) {
  return Isolate.run(() {
    try {
      final encrypted = SSHKeyPair.isEncryptedPem(pemText);
      if (encrypted && (passphrase == null || passphrase.isEmpty)) {
        return (
          pairs: null,
          failureKind: SshTestFailureKind.passphraseRequired,
          detail: 'A passphrase is required to unlock this private key.',
        );
      }
      final pairs = SSHKeyPair.fromPem(pemText, passphrase);
      if (pairs.isEmpty) {
        return (
          pairs: null,
          failureKind: SshTestFailureKind.invalidPrivateKey,
          detail: 'No SSH private key pairs found in file.',
        );
      }
      return (pairs: pairs, failureKind: null, detail: null);
    } on SSHKeyDecryptError {
      return (
        pairs: null,
        failureKind: SshTestFailureKind.passphraseRequired,
        detail: 'Incorrect passphrase for encrypted private key.',
      );
    } on SSHKeyDecodeError {
      return (
        pairs: null,
        failureKind: SshTestFailureKind.invalidPrivateKey,
        detail: 'Private key could not be decoded.',
      );
    } on UnsupportedError catch (error) {
      return (
        pairs: null,
        failureKind: SshTestFailureKind.invalidPrivateKey,
        detail: error.message ?? 'Unsupported SSH private key format.',
      );
    }
  });
}
