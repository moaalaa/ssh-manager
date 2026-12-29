import 'host_fingerprint.dart';

/// Persistence contract for locally pinned SSH host fingerprints.
abstract interface class TrustedHostRepository {
  Future<HostFingerprint?> findByHostPort(String host, int port);

  Future<List<HostFingerprint>> listAll();

  Future<void> saveTrusted(HostFingerprint fingerprint);

  Future<void> remove(String host, int port);
}
