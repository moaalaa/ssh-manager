import '../../../core/storage/models/ssh_key_metadata.dart';
import 'auth_method.dart';
import 'host_fingerprint.dart';

/// Callback invoked during SSH handshake to verify the remote host key.
///
/// Must return `true` only when the host key is explicitly trusted; returning
/// `false` aborts the handshake before authenticating.
typedef HostKeyVerifyCallback = Future<bool> Function(
  String hostKeyType,
  String fingerprint,
);

/// Transient, non-persisted request passed to [SshTransport.testConnection].
///
/// Secrets are redacted from [toString] so credentials can never leak into
/// exception messages, logs, or debug output.
class SshConnectionRequest {
  const SshConnectionRequest({
    required this.host,
    required this.port,
    required this.username,
    required this.authMethod,
    this.password,
    this.privateKeyBytes,
    this.passphrase,
    this.timeout = defaultTimeout,
  });

  static const Duration defaultTimeout = Duration(seconds: 15);

  final String host;
  final int port;
  final String username;
  final AuthMethod authMethod;
  final String? password;
  final List<int>? privateKeyBytes;
  final String? passphrase;
  final Duration timeout;

  @override
  String toString() {
    return 'SshConnectionRequest('
        'host: $host, port: $port, username: $username, '
        'authMethod: ${authMethod.value}, '
        'hasPassword: ${password != null && password!.isNotEmpty}, '
        'hasPrivateKey: ${privateKeyBytes != null && privateKeyBytes!.isNotEmpty}, '
        'hasPassphrase: ${passphrase != null && passphrase!.isNotEmpty}, '
        'timeoutMs: ${timeout.inMilliseconds})';
  }
}

/// Typed failure reasons for an SSH connection test.
///
/// Serialized exclusively by explicit stable string [value] — never `.index`.
enum SshTestFailureKind {
  hostUntrusted('host_untrusted'),
  hostFingerprintChanged('host_fingerprint_changed'),
  authenticationFailed('authentication_failed'),
  passphraseRequired('passphrase_required'),
  invalidPrivateKey('invalid_private_key'),
  connectionRefused('connection_refused'),
  hostUnreachable('host_unreachable'),
  timeout('timeout'),
  protocolError('protocol_error'),
  unknown('unknown');

  const SshTestFailureKind(this.value);

  final String value;

  static SshTestFailureKind fromValue(String value) {
    return SshTestFailureKind.values.firstWhere(
      (kind) => kind.value == value,
      orElse: () => throw FormatException('Unknown SshTestFailureKind: $value'),
    );
  }
}

/// Truthful result of testing direct SSH reachability and authentication.
class SshTestResult {
  const SshTestResult._({
    required this.isSuccess,
    this.failureKind,
    this.hostTrustDecision,
    this.sanitizedDetail,
    this.serverBanner,
  });

  const SshTestResult.success({String? serverBanner})
    : this._(isSuccess: true, serverBanner: serverBanner);

  const SshTestResult.failure({
    required SshTestFailureKind failureKind,
    HostTrustDecision? hostTrustDecision,
    String? sanitizedDetail,
  }) : this._(
         isSuccess: false,
         failureKind: failureKind,
         hostTrustDecision: hostTrustDecision,
         sanitizedDetail: sanitizedDetail,
       );

  final bool isSuccess;
  final SshTestFailureKind? failureKind;
  final HostTrustDecision? hostTrustDecision;
  final String? sanitizedDetail;
  final String? serverBanner;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SshTestResult &&
            other.isSuccess == isSuccess &&
            other.failureKind == failureKind &&
            other.hostTrustDecision == hostTrustDecision &&
            other.sanitizedDetail == sanitizedDetail &&
            other.serverBanner == serverBanner);
  }

  @override
  int get hashCode => Object.hash(
    isSuccess,
    failureKind,
    hostTrustDecision,
    sanitizedDetail,
    serverBanner,
  );
}

/// Non-secret inspection metadata derived from candidate private key bytes.
class SshKeyInspection {
  const SshKeyInspection({
    required this.isValid,
    required this.keyType,
    required this.isEncrypted,
    required this.passphraseRequired,
    this.fingerprint,
    this.errorDetail,
  });

  final bool isValid;
  final SshKeyType keyType;
  final bool isEncrypted;
  final bool passphraseRequired;
  final String? fingerprint;
  final String? errorDetail;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SshKeyInspection &&
            other.isValid == isValid &&
            other.keyType == keyType &&
            other.isEncrypted == isEncrypted &&
            other.passphraseRequired == passphraseRequired &&
            other.fingerprint == fingerprint &&
            other.errorDetail == errorDetail);
  }

  @override
  int get hashCode => Object.hash(
    isValid,
    keyType,
    isEncrypted,
    passphraseRequired,
    fingerprint,
    errorDetail,
  );
}

/// Pure-Dart boundary around the concrete SSH transport engine (`dartssh2`).
abstract interface class SshTransport {
  Future<SshTestResult> testConnection(
    SshConnectionRequest request, {
    required HostKeyVerifyCallback onVerifyHostKey,
  });

  Future<SshKeyInspection> inspectPrivateKey(
    List<int> keyBytes, {
    String? passphrase,
  });
}
