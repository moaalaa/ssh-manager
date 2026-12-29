import 'package:drift/drift.dart';

import '../security/key_material_store.dart';
import 'app_database.dart';
import 'models/ssh_key_metadata.dart';

abstract interface class SshKeyMetadataRepository {
  Future<List<SshKeyMetadata>> listAll();

  Future<SshKeyMetadata?> getById(String id);

  Future<void> upsert(SshKeyMetadata metadata);

  Future<void> delete(String id);
}

class DriftSshKeyMetadataRepository implements SshKeyMetadataRepository {
  DriftSshKeyMetadataRepository(this._database);

  final AppDatabase _database;

  @override
  Future<List<SshKeyMetadata>> listAll() async {
    final rows = await (_database.select(
      _database.sshKeyMetadataEntries,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.name)])).get();
    return rows.map(_mapRow).toList(growable: false);
  }

  @override
  Future<SshKeyMetadata?> getById(String id) async {
    final row = await (_database.select(
      _database.sshKeyMetadataEntries,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }

  @override
  Future<void> upsert(SshKeyMetadata metadata) async {
    await _database
        .into(_database.sshKeyMetadataEntries)
        .insertOnConflictUpdate(
          SshKeyMetadataEntriesCompanion.insert(
            id: metadata.id,
            name: metadata.name,
            fingerprint: metadata.fingerprint,
            keyTypeValue: metadata.keyType.value,
            hasPassphrase: Value<bool>(metadata.hasPassphrase),
            passphraseSaved: Value<bool>(metadata.passphraseSaved),
            storageModeValue: metadata.storageMode.value,
            createdAtEpochMs: metadata.createdAt.toUtc().millisecondsSinceEpoch,
            updatedAtEpochMs: metadata.updatedAt.toUtc().millisecondsSinceEpoch,
          ),
        );
  }

  @override
  Future<void> delete(String id) async {
    await (_database.delete(
      _database.sshKeyMetadataEntries,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  SshKeyMetadata _mapRow(SshKeyMetadataEntry row) {
    return SshKeyMetadata(
      id: row.id,
      name: row.name,
      fingerprint: row.fingerprint,
      keyType: SshKeyType.fromValue(row.keyTypeValue),
      hasPassphrase: row.hasPassphrase,
      passphraseSaved: row.passphraseSaved,
      storageMode: KeyStorageMode.fromValue(row.storageModeValue),
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        row.createdAtEpochMs,
        isUtc: true,
      ),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(
        row.updatedAtEpochMs,
        isUtc: true,
      ),
    );
  }
}
