import 'package:drift/drift.dart';

import '../../../core/storage/app_database.dart';
import '../domain/terminal_tab.dart';
import '../domain/terminal_tab_repository.dart';

/// Drift-backed implementation of [TerminalTabRepository] (schema v4).
///
/// Persists strictly non-secret tab metadata — never output or shell state.
class DriftTerminalTabRepository implements TerminalTabRepository {
  DriftTerminalTabRepository(this._database);

  final AppDatabase _database;

  @override
  Future<List<TerminalTab>> listTabsForProject(String projectId) async {
    final rows =
        await (_database.select(_database.terminalTabs)
              ..where((tbl) => tbl.projectId.equals(projectId))
              ..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)]))
            .get();
    return rows.map(_mapRow).toList(growable: false);
  }

  @override
  Future<void> saveTabsForProject(
    String projectId,
    List<TerminalTab> tabs,
  ) async {
    await _database.transaction(() async {
      await (_database.delete(
        _database.terminalTabs,
      )..where((tbl) => tbl.projectId.equals(projectId))).go();
      if (tabs.isNotEmpty) {
        await _database.batch((batch) {
          for (final tab in tabs) {
            batch.insert(_database.terminalTabs, _toCompanion(tab));
          }
        });
      }
    });
  }

  @override
  Future<void> upsertTab(TerminalTab tab) async {
    await _database
        .into(_database.terminalTabs)
        .insertOnConflictUpdate(_toCompanion(tab));
  }

  @override
  Future<void> deleteTab(String tabId) async {
    await (_database.delete(
      _database.terminalTabs,
    )..where((tbl) => tbl.id.equals(tabId))).go();
  }

  TerminalTabsCompanion _toCompanion(TerminalTab tab) {
    return TerminalTabsCompanion.insert(
      id: tab.id,
      projectId: tab.projectId,
      name: tab.name,
      sortOrder: tab.sortOrder,
      currentPath: tab.currentPath,
      fontSize: Value<double?>(tab.fontSize),
      maxScrollbackLines: Value<int?>(tab.maxScrollbackLines),
      isActive: Value<bool>(tab.isActive),
      createdAtEpochMs: tab.createdAt.toUtc().millisecondsSinceEpoch,
      updatedAtEpochMs: tab.updatedAt.toUtc().millisecondsSinceEpoch,
    );
  }

  TerminalTab _mapRow(TerminalTabRow row) {
    return TerminalTab(
      id: row.id,
      projectId: row.projectId,
      name: row.name,
      sortOrder: row.sortOrder,
      currentPath: row.currentPath,
      fontSize: row.fontSize,
      maxScrollbackLines: row.maxScrollbackLines,
      isActive: row.isActive,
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
