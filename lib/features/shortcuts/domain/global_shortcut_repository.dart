import 'global_shortcut.dart';

/// Persistence contract for Global Shortcuts and Groups (Drift schema v5).
abstract class GlobalShortcutRepository {
  Future<List<GlobalShortcutGroup>> listGroupsWithShortcuts();
  Future<void> upsertGroup(GlobalShortcutGroup group);
  Future<void> deleteGroup(String groupId);
  Future<void> upsertShortcut(GlobalShortcut shortcut);
  Future<void> deleteShortcut(String shortcutId);
  Future<void> setFavorite(String shortcutId, {required bool isFavorite});
}
