import 'terminal_tab.dart';

/// Persistence contract for non-secret Terminal Tab metadata.
abstract interface class TerminalTabRepository {
  Future<List<TerminalTab>> listTabsForProject(String projectId);

  Future<void> saveTabsForProject(String projectId, List<TerminalTab> tabs);

  Future<void> upsertTab(TerminalTab tab);

  Future<void> deleteTab(String tabId);
}
