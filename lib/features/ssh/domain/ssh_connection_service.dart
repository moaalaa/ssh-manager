import '../../../core/logging/redacting_logger.dart';
import 'host_fingerprint.dart';
import 'host_trust_verifier.dart';
import 'ssh_transport.dart';

/// Coordinates host fingerprint verification, truthful connection testing, and
/// secret-scrubbed diagnostics without coupling domain logic to `dartssh2`.
class SshConnectionService {
  const SshConnectionService({
    required this._transport,
    required this._trustVerifier,
    required this._diagnostics,
    required this._redactor,
  });

  final SshTransport _transport;
  final HostTrustVerifier _trustVerifier;
  final DiagnosticRepository _diagnostics;
  final SecretRedactor _redactor;

  /// Tests SSH reachability and authentication without persisting host trust
  /// or any draft credentials.
  ///
  /// When the remote host key is unknown or changed, the handshake is aborted
  /// inside `onVerifyHostKey` and the returned [SshTestResult] carries the
  /// [HostTrustDecision] for explicit user review.
  Future<SshTestResult> testConnection(SshConnectionRequest request) async {
    HostTrustDecision? pendingDecision;
    final requestRedactor = _buildRequestRedactor(request);

    final result = await _transport.testConnection(
      request,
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

    if (pendingDecision != null) {
      final decision = pendingDecision!;
      final failureKind = decision.isChanged
          ? SshTestFailureKind.hostFingerprintChanged
          : SshTestFailureKind.hostUntrusted;
      final sanitizedMessage = requestRedactor.redact(
        decision.isChanged
            ? 'SSH host fingerprint changed for ${decision.host}:${decision.port}'
            : 'SSH host key requires first-connection trust for '
                  '${decision.host}:${decision.port}',
      );
      await _diagnostics.record(
        level: decision.isChanged ? LogLevel.warning : LogLevel.info,
        category: 'ssh_host_trust',
        message: sanitizedMessage,
      );
      return SshTestResult.failure(
        failureKind: failureKind,
        hostTrustDecision: decision,
        sanitizedDetail: sanitizedMessage,
      );
    }

    if (result.isSuccess) {
      return result;
    }

    final rawDetail = result.sanitizedDetail;
    final redactedDetail = rawDetail == null
        ? null
        : requestRedactor.redact(rawDetail);
    await _diagnostics.record(
      level: LogLevel.error,
      category: 'ssh_test_connection',
      message: requestRedactor.redact(
        'Connection test failed (${result.failureKind?.value ?? 'unknown'}) '
        'for ${request.username}@${request.host}:${request.port}'
        '${redactedDetail == null ? '' : ': $redactedDetail'}',
      ),
    );
    return SshTestResult.failure(
      failureKind: result.failureKind ?? SshTestFailureKind.unknown,
      hostTrustDecision: result.hostTrustDecision,
      sanitizedDetail: redactedDetail,
    );
  }

  /// Explicitly persists user-confirmed host trust and immediately re-tests
  /// the same connection request.
  Future<SshTestResult> trustAndRetest(
    SshConnectionRequest request,
    HostTrustDecision decision,
  ) async {
    await _trustVerifier.trustHost(decision);
    return testConnection(request);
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
}

class _CompositeRedactor extends SecretRedactor {
  _CompositeRedactor({required this._primary, required this._request});

  final SecretRedactor _primary;
  final SecretRedactor _request;

  @override
  String redact(String input) {
    return _primary.redact(_request.redact(input));
  }
}
