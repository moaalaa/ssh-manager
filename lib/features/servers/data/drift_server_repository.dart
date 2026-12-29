import 'package:drift/drift.dart';

import '../../../core/storage/app_database.dart';
import '../../ssh/domain/auth_method.dart';
import '../../ssh_keys/domain/ssh_key_usage.dart';
import '../domain/server.dart';
import '../domain/server_group.dart';
import '../domain/server_repository.dart';
import '../domain/server_tag.dart';

/// Drift-backed implementation of [ServerRepository] and [SshKeyUsageLookup].
///
/// Updates to servers and their many-to-many tag links run inside an atomic
/// transaction. Zero secrets are read or written here.
class DriftServerRepository implements ServerRepository, SshKeyUsageLookup {
  DriftServerRepository(this._database);

  final AppDatabase _database;

  @override
  Future<List<Server>> listServers() async {
    final rows = await (_database.select(
      _database.servers,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.name)])).get();
    final links = await _database.select(_database.serverTagLinks).get();
    final tagsByServer = <String, List<String>>{};
    for (final link in links) {
      tagsByServer.putIfAbsent(link.serverId, () => <String>[]).add(link.tagId);
    }
    return rows
        .map((row) => _mapServer(row, tagsByServer[row.id] ?? const <String>[]))
        .toList(growable: false);
  }

  @override
  Future<Server?> getServerById(String id) async {
    final row = await (_database.select(
      _database.servers,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    if (row == null) {
      return null;
    }
    final links = await (_database.select(
      _database.serverTagLinks,
    )..where((tbl) => tbl.serverId.equals(id))).get();
    return _mapServer(row, links.map((l) => l.tagId).toList(growable: false));
  }

  @override
  Future<void> upsertServer(Server server) async {
    await _database.transaction(() async {
      await _database
          .into(_database.servers)
          .insertOnConflictUpdate(
            ServersCompanion.insert(
              id: server.id,
              name: server.name,
              host: server.host,
              port: server.port,
              username: server.username,
              authMethodValue: server.authMethod.value,
              sshKeyId: Value<String?>(server.sshKeyId),
              groupId: Value<String?>(server.groupId),
              createdAtEpochMs: server.createdAt.toUtc().millisecondsSinceEpoch,
              updatedAtEpochMs: server.updatedAt.toUtc().millisecondsSinceEpoch,
            ),
          );

      await (_database.delete(
        _database.serverTagLinks,
      )..where((tbl) => tbl.serverId.equals(server.id))).go();

      final uniqueTagIds = server.tagIds.toSet();
      if (uniqueTagIds.isNotEmpty) {
        await _database.batch((batch) {
          for (final tagId in uniqueTagIds) {
            batch.insert(
              _database.serverTagLinks,
              ServerTagLinksCompanion.insert(serverId: server.id, tagId: tagId),
            );
          }
        });
      }
    });
  }

  @override
  Future<void> deleteServer(String id) async {
    await (_database.delete(
      _database.servers,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  @override
  Future<List<Server>> findServersUsingKey(String sshKeyId) async {
    final rows = await (_database.select(
      _database.servers,
    )..where((tbl) => tbl.sshKeyId.equals(sshKeyId))).get();
    return rows
        .map((row) => _mapServer(row, const <String>[]))
        .toList(growable: false);
  }

  @override
  Future<List<SshKeyUsageReference>> findUsages(String keyId) async {
    final servers = await findServersUsingKey(keyId);
    return servers
        .map(
          (server) => SshKeyUsageReference(
            kind: SshKeyUsageKind.server,
            id: server.id,
            name: server.name,
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<List<ServerGroup>> listGroups() async {
    final rows = await (_database.select(
      _database.serverGroups,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.name)])).get();
    return rows.map(_mapGroup).toList(growable: false);
  }

  @override
  Future<void> upsertGroup(ServerGroup group) async {
    await _database
        .into(_database.serverGroups)
        .insertOnConflictUpdate(
          ServerGroupsCompanion.insert(
            id: group.id,
            name: group.name,
            createdAtEpochMs: group.createdAt.toUtc().millisecondsSinceEpoch,
            updatedAtEpochMs: group.updatedAt.toUtc().millisecondsSinceEpoch,
          ),
        );
  }

  @override
  Future<void> deleteGroup(String id) async {
    await (_database.delete(
      _database.serverGroups,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  @override
  Future<List<ServerTag>> listTags() async {
    final rows = await (_database.select(
      _database.serverTags,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.name)])).get();
    return rows.map(_mapTag).toList(growable: false);
  }

  @override
  Future<void> upsertTag(ServerTag tag) async {
    await _database
        .into(_database.serverTags)
        .insertOnConflictUpdate(
          ServerTagsCompanion.insert(
            id: tag.id,
            name: tag.name,
            createdAtEpochMs: tag.createdAt.toUtc().millisecondsSinceEpoch,
          ),
        );
  }

  @override
  Future<void> deleteTag(String id) async {
    await (_database.delete(
      _database.serverTags,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  Server _mapServer(ServerRow row, List<String> tagIds) {
    return Server(
      id: row.id,
      name: row.name,
      host: row.host,
      port: row.port,
      username: row.username,
      authMethod: AuthMethod.fromValue(row.authMethodValue),
      sshKeyId: row.sshKeyId,
      groupId: row.groupId,
      tagIds: List<String>.unmodifiable(tagIds),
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

  ServerGroup _mapGroup(ServerGroupRow row) {
    return ServerGroup(
      id: row.id,
      name: row.name,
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

  ServerTag _mapTag(ServerTagRow row) {
    return ServerTag(
      id: row.id,
      name: row.name,
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        row.createdAtEpochMs,
        isUtc: true,
      ),
    );
  }
}
