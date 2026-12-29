import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:dartssh2/dartssh2.dart';

import '../../../core/storage/models/ssh_key_metadata.dart';
import '../domain/auth_method.dart';
import '../domain/ssh_transport.dart';

/// Production [SshTransport] adapter backed by `dartssh2` (`ADR-0010`).
///
/// - Always supplies `onVerifyHostKeyBlob` (never silently accepts host keys).
/// - Offloads PEM/bcrypt private-key parsing to a background isolate via
///   [Isolate.run] so heavy KDF decryption never blocks UI frames.
/// - Closes sockets and clients cleanly in `finally` during connection tests.
class DartSshTransport implements SshTransport {
  const DartSshTransport();

  @override
  Future<SshTestResult> testConnection(
    SshConnectionRequest request, {
    required HostKeyVerifyCallback onVerifyHostKey,
  }) async {
    List<SSHKeyPair>? identities;
    if (request.authMethod == AuthMethod.privateKey) {
      final keyBytes = request.privateKeyBytes;
      if (keyBytes == null || keyBytes.isEmpty) {
        return const SshTestResult.failure(
          failureKind: SshTestFailureKind.invalidPrivateKey,
          sanitizedDetail: 'No private key material provided.',
        );
      }
      final String pemText;
      try {
        pemText = utf8.decode(keyBytes, allowMalformed: false);
      } on FormatException {
        return const SshTestResult.failure(
          failureKind: SshTestFailureKind.invalidPrivateKey,
          sanitizedDetail: 'Private key file is not valid UTF-8 PEM text.',
        );
      }
      final parsed = await _parseKeyPairsInIsolate(
        pemText: pemText,
        passphrase: request.passphrase,
      );
      if (parsed.failureKind != null) {
        return SshTestResult.failure(
          failureKind: parsed.failureKind!,
          sanitizedDetail: parsed.errorDetail,
        );
      }
      identities = parsed.keyPairs;
    }

    SSHSocket? socket;
    SSHClient? client;
    var hostKeyRejected = false;
    String? banner;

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
        onUserauthBanner: (value) {
          if (value.trim().isNotEmpty) {
            banner = value.trim();
          }
        },
        onVerifyHostKeyBlob:
            (negotiatedType, fingerprintBytes, hostKeyBlob) async {
              final canonicalType = _resolveHostKeyType(
                negotiatedType,
                hostKeyBlob,
              );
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
      return SshTestResult.success(serverBanner: banner);
    } on TimeoutException {
      return const SshTestResult.failure(
        failureKind: SshTestFailureKind.timeout,
        sanitizedDetail: 'Connection timed out while contacting SSH server.',
      );
    } on SocketException catch (error) {
      final msg = error.osError?.message ?? error.message;
      final lower = msg.toLowerCase();
      final kind = lower.contains('refused')
          ? SshTestFailureKind.connectionRefused
          : SshTestFailureKind.hostUnreachable;
      return SshTestResult.failure(
        failureKind: kind,
        sanitizedDetail: 'Network error: $msg',
      );
    } on SSHAuthFailError {
      return const SshTestResult.failure(
        failureKind: SshTestFailureKind.authenticationFailed,
        sanitizedDetail: 'SSH authentication was rejected by the server.',
      );
    } on SSHAuthAbortError {
      return const SshTestResult.failure(
        failureKind: SshTestFailureKind.authenticationFailed,
        sanitizedDetail: 'SSH authentication aborted.',
      );
    } on SSHHostkeyError {
      return const SshTestResult.failure(
        failureKind: SshTestFailureKind.hostUntrusted,
        sanitizedDetail: 'SSH host key verification did not succeed.',
      );
    } on SSHError catch (error) {
      if (hostKeyRejected) {
        return const SshTestResult.failure(
          failureKind: SshTestFailureKind.hostUntrusted,
          sanitizedDetail: 'SSH host key was not trusted.',
        );
      }
      return SshTestResult.failure(
        failureKind: SshTestFailureKind.protocolError,
        sanitizedDetail: 'SSH protocol error: $error',
      );
    } on FormatException catch (error) {
      return SshTestResult.failure(
        failureKind: SshTestFailureKind.invalidPrivateKey,
        sanitizedDetail: 'Invalid key format: ${error.message}',
      );
    } catch (error) {
      if (hostKeyRejected) {
        return const SshTestResult.failure(
          failureKind: SshTestFailureKind.hostUntrusted,
          sanitizedDetail: 'SSH host key was not trusted.',
        );
      }
      return SshTestResult.failure(
        failureKind: SshTestFailureKind.unknown,
        sanitizedDetail: error.toString(),
      );
    } finally {
      client?.close();
      await socket?.close();
    }
  }

  @override
  Future<SshKeyInspection> inspectPrivateKey(
    List<int> keyBytes, {
    String? passphrase,
  }) async {
    if (keyBytes.isEmpty) {
      return const SshKeyInspection(
        isValid: false,
        keyType: SshKeyType.unknown,
        isEncrypted: false,
        passphraseRequired: false,
        errorDetail: 'Key file is empty.',
      );
    }

    final String pemText;
    try {
      pemText = utf8.decode(keyBytes, allowMalformed: false);
    } on FormatException {
      return const SshKeyInspection(
        isValid: false,
        keyType: SshKeyType.unknown,
        isEncrypted: false,
        passphraseRequired: false,
        errorDetail: 'Key file is not valid UTF-8 PEM text.',
      );
    }

    final parsed = await _inspectKeyInIsolate(
      pemText: pemText,
      passphrase: passphrase,
    );
    if (!parsed.isValid || parsed.publicKeyBlob == null) {
      return SshKeyInspection(
        isValid: false,
        keyType: parsed.keyType,
        isEncrypted: parsed.isEncrypted,
        passphraseRequired: parsed.passphraseRequired,
        errorDetail: parsed.errorDetail,
      );
    }

    final digest = await Sha256().hash(parsed.publicKeyBlob!);
    final encoded = base64Encode(digest.bytes).replaceAll('=', '');
    return SshKeyInspection(
      isValid: true,
      keyType: parsed.keyType,
      isEncrypted: parsed.isEncrypted,
      passphraseRequired: false,
      fingerprint: 'SHA256:$encoded',
    );
  }

  String _resolveHostKeyType(String negotiatedType, List<int> hostKeyBlob) {
    try {
      final type = SSHHostKey.getType(
        hostKeyBlob is Uint8List
            ? hostKeyBlob
            : Uint8List.fromList(hostKeyBlob),
      );
      if (type.isNotEmpty) {
        return type;
      }
    } catch (_) {
      // Fall back to negotiated algorithm name when wire blob is non-standard.
    }
    return negotiatedType;
  }
}

class _KeyParseResult {
  const _KeyParseResult({this.keyPairs, this.failureKind, this.errorDetail});

  final List<SSHKeyPair>? keyPairs;
  final SshTestFailureKind? failureKind;
  final String? errorDetail;
}

class _RawKeyInspection {
  const _RawKeyInspection({
    required this.isValid,
    required this.keyType,
    required this.isEncrypted,
    required this.passphraseRequired,
    this.publicKeyBlob,
    this.errorDetail,
  });

  final bool isValid;
  final SshKeyType keyType;
  final bool isEncrypted;
  final bool passphraseRequired;
  final List<int>? publicKeyBlob;
  final String? errorDetail;
}

SshKeyType _mapKeyType(String keyName) {
  final lower = keyName.toLowerCase();
  if (lower.contains('ed25519')) {
    return SshKeyType.ed25519;
  }
  if (lower.contains('rsa')) {
    return SshKeyType.rsa;
  }
  if (lower.contains('ecdsa')) {
    return SshKeyType.ecdsa;
  }
  return SshKeyType.unknown;
}

Future<_KeyParseResult> _parseKeyPairsInIsolate({
  required String pemText,
  String? passphrase,
}) {
  return Isolate.run(() {
    try {
      final encrypted = SSHKeyPair.isEncryptedPem(pemText);
      if (encrypted && (passphrase == null || passphrase.isEmpty)) {
        return const _KeyParseResult(
          failureKind: SshTestFailureKind.passphraseRequired,
          errorDetail: 'A passphrase is required to unlock this private key.',
        );
      }
      final pairs = SSHKeyPair.fromPem(pemText, passphrase);
      if (pairs.isEmpty) {
        return const _KeyParseResult(
          failureKind: SshTestFailureKind.invalidPrivateKey,
          errorDetail: 'No SSH private key pairs found in file.',
        );
      }
      return _KeyParseResult(keyPairs: pairs);
    } on SSHKeyDecryptError {
      return const _KeyParseResult(
        failureKind: SshTestFailureKind.passphraseRequired,
        errorDetail: 'Incorrect passphrase for encrypted private key.',
      );
    } on SSHKeyDecodeError {
      return const _KeyParseResult(
        failureKind: SshTestFailureKind.invalidPrivateKey,
        errorDetail: 'Private key could not be decoded.',
      );
    } on UnsupportedError catch (error) {
      return _KeyParseResult(
        failureKind: SshTestFailureKind.invalidPrivateKey,
        errorDetail: error.message ?? 'Unsupported SSH private key format.',
      );
    }
  });
}

Future<_RawKeyInspection> _inspectKeyInIsolate({
  required String pemText,
  String? passphrase,
}) {
  return Isolate.run(() {
    try {
      final encrypted = SSHKeyPair.isEncryptedPem(pemText);
      if (encrypted && (passphrase == null || passphrase.isEmpty)) {
        return const _RawKeyInspection(
          isValid: false,
          keyType: SshKeyType.unknown,
          isEncrypted: true,
          passphraseRequired: true,
          errorDetail: 'Passphrase required to unlock encrypted private key.',
        );
      }
      final pairs = SSHKeyPair.fromPem(pemText, passphrase);
      if (pairs.isEmpty) {
        return _RawKeyInspection(
          isValid: false,
          keyType: SshKeyType.unknown,
          isEncrypted: encrypted,
          passphraseRequired: false,
          errorDetail: 'No SSH private key pairs found in file.',
        );
      }
      final primary = pairs.first;
      return _RawKeyInspection(
        isValid: true,
        keyType: _mapKeyType(primary.name),
        isEncrypted: encrypted,
        passphraseRequired: false,
        publicKeyBlob: primary.toPublicKey().encode(),
      );
    } on SSHKeyDecryptError {
      return const _RawKeyInspection(
        isValid: false,
        keyType: SshKeyType.unknown,
        isEncrypted: true,
        passphraseRequired: true,
        errorDetail: 'Incorrect passphrase for encrypted private key.',
      );
    } on SSHKeyDecodeError {
      return const _RawKeyInspection(
        isValid: false,
        keyType: SshKeyType.unknown,
        isEncrypted: false,
        passphraseRequired: false,
        errorDetail: 'Unsupported or malformed private key file.',
      );
    } on UnsupportedError catch (error) {
      return _RawKeyInspection(
        isValid: false,
        keyType: SshKeyType.unknown,
        isEncrypted: false,
        passphraseRequired: false,
        errorDetail: error.message ?? 'Unsupported SSH key format.',
      );
    }
  });
}
