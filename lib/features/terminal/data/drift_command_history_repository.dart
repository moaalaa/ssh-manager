import 'package:drift/drift.dart';

import '../../../core/storage/app_database.dart';
import '../domain/command_history.dart';
import '../domain/command_history_repository.dart';

/// Drift-backed Project-level Command History repository (schema v5, `SSHM-11`).
///
/// Enforces consecutive duplicate suppression and a FIFO cap of
/// [CommandHistoryPolicy.maxEntriesPerProject] entries per Project.
class DriftCommandHistoryRepository implements CommandHistoryRepository {
  DriftCommandHistoryRepository(this._database);

  final AppDatabase _database;

  @override
  Future<List<CommandHistoryEntry>> listForProject(String projectId) async {
    final rows =
        await (_database.select(_database.projectCommandHistoryEntries)
              ..where((tbl) => tbl.projectId.equals(projectId))
              ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAtEpochMs)]))
            .get();
    return rows
        .map(
          (row) => CommandHistoryEntry(
            id: row.id,
            projectId: row.projectId,
            command: row.command,
            createdAt: DateTime.fromMillisecondsSinceEpoch(
              row.createdAtEpochMs,
              isUtc: true,
            ),
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<void> record({
    required String id,
    required String projectId,
    required String command,
    required DateTime createdAt,
  }) async {
    final trimmed = command.trim();
    if (trimmed.isEmpty) {
      return;
    }
    await _database.transaction(() async {
      final latest =
          await (_database.select(_database.projectCommandHistoryEntries)
                ..where((tbl) => tbl.projectId.equals(projectId))
                ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAtEpochMs)])
                ..limit(1))
              .getSingleOrNull();
      if (latest != null && latest.command == trimmed) {
        return;
      }

      await _database
          .into(_database.projectCommandHistoryEntries)
          .insert(
            ProjectCommandHistoryEntriesCompanion.insert(
              id: id,
              projectId: projectId,
              command: trimmed,
              createdAtEpochMs: createdAt.toUtc().millisecondsSinceEpoch,
            ),
          );

      final allRows =
          await (_database.select(_database.projectCommandHistoryEntries)
                ..where((tbl) => tbl.projectId.equals(projectId))
                ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAtEpochMs)]))
              .get();
      if (allRows.length > CommandHistoryPolicy.maxEntriesPerProject) {
        final overflowIds = allRows
            .skip(CommandHistoryPolicy.maxEntriesPerProject)
            .map((row) => row.id)
            .toList(growable: false);
        await (_database.delete(
          _database.projectCommandHistoryEntries,
        )..where((tbl) => tbl.id.isIn(overflowIds))).go();
      }
    });
  }

  @override
  Future<void> clearForProject(String projectId) async {
    await (_database.delete(
      _database.projectCommandHistoryEntries,
    )..where((tbl) => tbl.projectId.equals(projectId))).go();
  }
}
