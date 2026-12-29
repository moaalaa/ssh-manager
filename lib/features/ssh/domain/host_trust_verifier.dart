import '../../../core/time/clock.dart';
import 'host_fingerprint.dart';
import 'trusted_host_repository.dart';

/// Evaluates remote SSH host keys against locally persisted trust records.
///
/// Never silently trusts an unknown or changed fingerprint; callers must
/// present the returned [HostTrustDecision] to the user and invoke [trustHost]
/// only after explicit confirmation.
class HostTrustVerifier {
  const HostTrustVerifier({required this._repository, required this._clock});

  final TrustedHostRepository _repository;
  final Clock _clock;

  Future<HostTrustDecision> evaluate({
    required String host,
    required int port,
    required String keyType,
    required String fingerprint,
  }) async {
    final normalizedHost = host.trim();
    final existing = await _repository.findByHostPort(normalizedHost, port);
    if (existing == null) {
      return HostTrustDecision(
        status: HostTrustStatus.unknownFirstConnection,
        host: normalizedHost,
        port: port,
        presentedKeyType: keyType,
        presentedFingerprint: fingerprint,
      );
    }

    if (existing.fingerprint == fingerprint && existing.keyType == keyType) {
      return HostTrustDecision(
        status: HostTrustStatus.trusted,
        host: normalizedHost,
        port: port,
        presentedKeyType: keyType,
        presentedFingerprint: fingerprint,
        existingTrusted: existing,
      );
    }

    return HostTrustDecision(
      status: HostTrustStatus.mismatchChanged,
      host: normalizedHost,
      port: port,
      presentedKeyType: keyType,
      presentedFingerprint: fingerprint,
      existingTrusted: existing,
    );
  }

  /// Explicitly persists trust for a host key after user review/confirmation.
  Future<HostFingerprint> trustHost(HostTrustDecision decision) async {
    final now = _clock.now().toUtc();
    final record = HostFingerprint(
      host: decision.host.trim(),
      port: decision.port,
      keyType: decision.presentedKeyType,
      fingerprint: decision.presentedFingerprint,
      trustedAt: decision.existingTrusted?.trustedAt ?? now,
      updatedAt: now,
    );
    await _repository.saveTrusted(record);
    return record;
  }

  Future<void> revokeTrust(String host, int port) {
    return _repository.remove(host.trim(), port);
  }

  Future<HostFingerprint?> getTrusted(String host, int port) {
    return _repository.findByHostPort(host.trim(), port);
  }
}
