/// Application-level route path constants owned by `go_router` (ADR-0002).
///
/// Terminal tabs are NOT application routes; tab creation, switching, and SSH
/// session lifecycle remain managed inside the Terminal/Sessions features.
final class AppRoutes {
  const AppRoutes._();

  // Stage 1 active shell branches (StatefulShellRoute.indexedStack)
  static const String servers = '/servers';
  static const String sessions = '/sessions';
  static const String settings = '/settings';

  // Reserved paths for subsequent stages (not registered in Stage 1):
  // Stage 2 — Mandatory App Lock gate
  static const String lock = '/lock';
  // Stage 3 — Server Management & SSH Key Library
  static const String serverNew = '/servers/new';
  static const String serverImportConfig = '/servers/import-config';
  static const String serverDetails = '/servers/:serverId';
  static const String serverEdit = '/servers/:serverId/edit';
  static const String sshKeys = '/keys';

  static String serverDetailsPath(String serverId) => '/servers/$serverId';
  static String serverEditPath(String serverId) => '/servers/$serverId/edit';

  // Stage 4 — Projects & Templates
  static const String templates = '/templates';
  static const String templateNew = '/templates/new';
  static const String templateEdit = '/templates/:templateId/edit';
  static const String serverProjects = '/servers/:serverId/projects';
  static const String projectNew = '/servers/:serverId/projects/new';
  static const String projectEdit =
      '/servers/:serverId/projects/:projectId/edit';
  static const String projectDetails = '/servers/:serverId/projects/:projectId';

  static String templateEditPath(String templateId) =>
      '/templates/$templateId/edit';
  static String serverProjectsPath(String serverId) =>
      '/servers/$serverId/projects';
  static String projectNewPath(String serverId) =>
      '/servers/$serverId/projects/new';
  static String projectDetailsPath(String serverId, String projectId) =>
      '/servers/$serverId/projects/$projectId';
  static String projectEditPath(String serverId, String projectId) =>
      '/servers/$serverId/projects/$projectId/edit';

  // Stage 5+ — Full-screen interactive Project Terminal (?tabId=<id>)
  static const String projectTerminal =
      '/servers/:serverId/projects/:projectId/terminal';

  static String projectTerminalPath(
    String serverId,
    String projectId, {
    String? tabId,
  }) {
    final base = '/servers/$serverId/projects/$projectId/terminal';
    if (tabId == null || tabId.isEmpty) {
      return base;
    }
    return '$base?tabId=${Uri.encodeQueryComponent(tabId)}';
  }

  // Stage 7 — Global Shortcuts Manager
  static const String shortcuts = '/shortcuts';

  // Stage 8 — Skippable first-launch Onboarding
  static const String onboarding = '/onboarding';
}
