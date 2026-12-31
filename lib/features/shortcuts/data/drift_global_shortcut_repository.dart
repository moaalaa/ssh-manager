import 'package:drift/drift.dart';

import '../../../core/storage/app_database.dart';
import '../domain/global_shortcut.dart';
import '../domain/global_shortcut_repository.dart';

/// Drift-backed implementation of [GlobalShortcutRepository] (schema v5).
class DriftGlobalShortcutRepository implements GlobalShortcutRepository {
  DriftGlobalShortcutRepository(this._database);

  final AppDatabase _database;

  @override
  Future<List<GlobalShortcutGroup>> listGroupsWithShortcuts() async {
    final groupRows = await (_database.select(
      _database.globalShortcutGroups,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)])).get();
    final shortcutRows = await (_database.select(
      _database.globalShortcuts,
    )..orderBy([(tbl) => OrderingTerm.asc(tbl.sortOrder)])).get();

    final byGroup = <String, List<GlobalShortcut>>{};
    for (final row in shortcutRows) {
      byGroup
          .putIfAbsent(row.groupId, () => <GlobalShortcut>[])
          .add(
            GlobalShortcut(
              id: row.id,
              groupId: row.groupId,
              name: row.name,
              command: row.command,
              isFavorite: row.isFavorite,
              sortOrder: row.sortOrder,
              createdAt: DateTime.fromMillisecondsSinceEpoch(
                row.createdAtEpochMs,
                isUtc: true,
              ),
              updatedAt: DateTime.fromMillisecondsSinceEpoch(
                row.updatedAtEpochMs,
                isUtc: true,
              ),
            ),
          );
    }

    return groupRows
        .map(
          (row) => GlobalShortcutGroup(
            id: row.id,
            name: row.name,
            sortOrder: row.sortOrder,
            shortcuts: List<GlobalShortcut>.unmodifiable(
              byGroup[row.id] ?? const <GlobalShortcut>[],
            ),
            createdAt: DateTime.fromMillisecondsSinceEpoch(
              row.createdAtEpochMs,
              isUtc: true,
            ),
            updatedAt: DateTime.fromMillisecondsSinceEpoch(
              row.updatedAtEpochMs,
              isUtc: true,
            ),
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<void> upsertGroup(GlobalShortcutGroup group) async {
    await _database
        .into(_database.globalShortcutGroups)
        .insertOnConflictUpdate(
          GlobalShortcutGroupsCompanion.insert(
            id: group.id,
            name: group.name,
            sortOrder: group.sortOrder,
            createdAtEpochMs: group.createdAt.toUtc().millisecondsSinceEpoch,
            updatedAtEpochMs: group.updatedAt.toUtc().millisecondsSinceEpoch,
          ),
        );
  }

  @override
  Future<void> deleteGroup(String groupId) async {
    await (_database.delete(
      _database.globalShortcutGroups,
    )..where((tbl) => tbl.id.equals(groupId))).go();
  }

  @override
  Future<void> upsertShortcut(GlobalShortcut shortcut) async {
    await _database
        .into(_database.globalShortcuts)
        .insertOnConflictUpdate(
          GlobalShortcutsCompanion.insert(
            id: shortcut.id,
            groupId: shortcut.groupId,
            name: shortcut.name,
            command: shortcut.command,
            isFavorite: Value<bool>(shortcut.isFavorite),
            sortOrder: shortcut.sortOrder,
            createdAtEpochMs: shortcut.createdAt.toUtc().millisecondsSinceEpoch,
            updatedAtEpochMs: shortcut.updatedAt.toUtc().millisecondsSinceEpoch,
          ),
        );
  }

  @override
  Future<void> deleteShortcut(String shortcutId) async {
    await (_database.delete(
      _database.globalShortcuts,
    )..where((tbl) => tbl.id.equals(shortcutId))).go();
  }

  @override
  Future<void> setFavorite(
    String shortcutId, {
    required bool isFavorite,
  }) async {
    await (_database.update(
      _database.globalShortcuts,
    )..where((tbl) => tbl.id.equals(shortcutId))).write(
      GlobalShortcutsCompanion(
        isFavorite: Value<bool>(isFavorite),
        updatedAtEpochMs: Value<int>(
          DateTime.now().toUtc().millisecondsSinceEpoch,
        ),
      ),
    );
  }
}
