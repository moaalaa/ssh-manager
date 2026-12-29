import 'package:drift/drift.dart';

import '../../../core/storage/app_database.dart';
import '../domain/host_fingerprint.dart';
import '../domain/trusted_host_repository.dart';

/// Drift-backed implementation of [TrustedHostRepository] using
/// [TrustedHostFingerprints].
class DriftTrustedHostRepository implements TrustedHostRepository {
  DriftTrustedHostRepository(this._database);

  final AppDatabase _database;

  @override
  Future<HostFingerprint?> findByHostPort(String host, int port) async {
    final key = normalizeHostKey(host, port);
    final row = await (_database.select(
      _database.trustedHostFingerprints,
    )..where((tbl) => tbl.hostKey.equals(key))).getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }

  @override
  Future<List<HostFingerprint>> listAll() async {
    final rows = await (_database.select(
      _database.trustedHostFingerprints,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.hostKey)])).get();
    return rows.map(_mapRow).toList(growable: false);
  }

  @override
  Future<void> saveTrusted(HostFingerprint fingerprint) async {
    await _database
        .into(_database.trustedHostFingerprints)
        .insertOnConflictUpdate(
          TrustedHostFingerprintsCompanion.insert(
            hostKey: fingerprint.hostKey,
            host: fingerprint.host.trim(),
            port: fingerprint.port,
            keyType: fingerprint.keyType,
            fingerprint: fingerprint.fingerprint,
            trustedAtEpochMs: fingerprint.trustedAt
                .toUtc()
                .millisecondsSinceEpoch,
            updatedAtEpochMs: fingerprint.updatedAt
                .toUtc()
                .millisecondsSinceEpoch,
          ),
        );
  }

  @override
  Future<void> remove(String host, int port) async {
    final key = normalizeHostKey(host, port);
    await (_database.delete(
      _database.trustedHostFingerprints,
    )..where((tbl) => tbl.hostKey.equals(key))).go();
  }

  HostFingerprint _mapRow(TrustedHostFingerprintRow row) {
    return HostFingerprint(
      host: row.host,
      port: row.port,
      keyType: row.keyType,
      fingerprint: row.fingerprint,
      trustedAt: DateTime.fromMillisecondsSinceEpoch(
        row.trustedAtEpochMs,
        isUtc: true,
      ),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(
        row.updatedAtEpochMs,
        isUtc: true,
      ),
    );
  }
}
