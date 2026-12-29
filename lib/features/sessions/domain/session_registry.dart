import 'dart:async';

import '../../../core/id/id_generator.dart';
import '../../../core/logging/redacting_logger.dart';
import '../../../core/time/clock.dart';
import '../../projects/domain/connection_behavior.dart';
import '../../projects/domain/project.dart';
import '../../servers/domain/server.dart';
import '../../servers/domain/server_contracts.dart';
import '../../ssh/domain/connection_status.dart';
import '../../ssh/domain/host_fingerprint.dart';
import '../../ssh/domain/host_trust_verifier.dart';
import '../../ssh/domain/ssh_transport.dart';
import '../../terminal/domain/terminal_pty_channel.dart';
import '../../terminal/domain/terminal_session_controller.dart';
import '../../terminal/domain/terminal_session_state.dart';
import '../../terminal/domain/terminal_tab.dart';
import '../../terminal/domain/terminal_tab_repository.dart';
import 'active_session_entry.dart';
import 'background_session_bridge.dart';
import 'session_limit_exception.dart';

class _TabRegistration {
  _TabRegistration({
    required this.tab,
    required this.project,
    required this.server,
    required this.controller,
    required this.stateSubscription,
  });

  TerminalTab tab;
  Project project;
  Server server;
  final TerminalSessionController controller;
  final StreamSubscription<TerminalSessionState> stateSubscription;
}

/// App-wide pure-Dart registry owning persisted Terminal Tabs and live
/// independent SSH PTY sessions across all Servers and Projects.
///
/// Key guarantees:
/// - Navigating between Projects never disconnects active sessions.
/// - Reopening after app restart loads saved tabs as **disconnected** fresh
///   controllers — never claims to restore prior remote shell processes.
/// - Enforces configurable active-session maximum without auto-eviction.
/// - Dispatches command-completion notifications **only when backgrounded**
///   and enabled on the owning Project.
/// - Drives Android Foreground Service start/update/stop based on active count.
class SessionRegistry implements ServerConnectionStatusProvider {
  SessionRegistry({
    required this._tabRepository,
    required this._ptyTransport,
    required this._trustVerifier,
    required this._diagnostics,
    required this._redactor,
    required this._backgroundBridge,
    required this._idGenerator,
    required this._clock,
    required this._getMaxActiveSessions,
    this.onTabClosed,
    this.onTabOutputChunk,
  });

  final TerminalTabRepository _tabRepository;
  final TerminalPtyTransport _ptyTransport;
  final HostTrustVerifier _trustVerifier;
  final DiagnosticRepository _diagnostics;
  final SecretRedactor _redactor;
  final BackgroundSessionBridge _backgroundBridge;
  final IdGenerator _idGenerator;
  final Clock _clock;
  final int Function() _getMaxActiveSessions;

  /// Optional UI hook (e.g., disposing cached `xterm3` emulator instances).
  final void Function(String tabId)? onTabClosed;

  /// Optional sink receiving live PTY output chunks tagged by `tabId`.
  final void Function(String tabId, String chunk)? onTabOutputChunk;

  final Map<String, _TabRegistration> _registrations =
      <String, _TabRegistration>{};
  final Map<String, List<TerminalTab>> _tabsByProject =
      <String, List<TerminalTab>>{};
  final StreamController<List<ActiveSessionEntry>> _activeSessionsController =
      StreamController<List<ActiveSessionEntry>>.broadcast();
  final StreamController<String> _tabsChangedController =
      StreamController<String>.broadcast();

  bool _isAppInBackground = false;
  bool _foregroundServiceActive = false;
  int _nextNotificationId = 5001;
  bool _disposed = false;

  bool get isAppInBackground => _isAppInBackground;

  Stream<List<ActiveSessionEntry>> get activeSessionsStream =>
      _activeSessionsController.stream;

  /// Emits `projectId` whenever a project's tab list/metadata changes.
  Stream<String> get tabsChangedStream => _tabsChangedController.stream;

  List<ActiveSessionEntry> get activeSessions {
    final entries = <ActiveSessionEntry>[];
    for (final reg in _registrations.values) {
      final state = reg.controller.state;
      if (state.isActive || state.isConnecting) {
        entries.add(
          ActiveSessionEntry(
            tabId: reg.tab.id,
            serverId: reg.server.id,
            serverName: reg.server.name,
            projectId: reg.project.id,
            projectName: reg.project.name,
            tabName: reg.tab.name,
            phase: state.phase,
            connectionStatus: _mapConnectionStatus(state.phase),
            isRunningCommand:
                state.phase == TerminalSessionPhase.runningCommand,
            sessionGeneration: state.sessionGeneration,
            currentPath: reg.controller.lastKnownPath ?? reg.tab.currentPath,
            notifyOnCommandComplete: reg.project.notifyOnCommandComplete,
          ),
        );
      }
    }
    return List<ActiveSessionEntry>.unmodifiable(entries);
  }

  int get activeSessionCount => activeSessions.length;

  bool get hasActiveSessions => activeSessionCount > 0;

  @override
  ConnectionStatus statusForServer(String serverId) {
    var hasConnecting = false;
    for (final reg in _registrations.values) {
      if (reg.server.id != serverId) {
        continue;
      }
      final state = reg.controller.state;
      if (state.isActive) {
        return ConnectionStatus.connected;
      }
      if (state.isConnecting) {
        hasConnecting = true;
      }
    }
    return hasConnecting
        ? ConnectionStatus.connecting
        : ConnectionStatus.disconnected;
  }

  void handleAppBackgrounded() {
    _isAppInBackground = true;
  }

  void handleAppResumed() {
    _isAppInBackground = false;
  }

  bool isTabRunningCommand(String tabId) {
    final reg = _registrations[tabId];
    return reg?.controller.state.phase == TerminalSessionPhase.runningCommand;
  }

  TerminalSessionController? controllerForTab(String tabId) {
    return _registrations[tabId]?.controller;
  }

  List<TerminalTab> tabsForProject(String projectId) {
    return List<TerminalTab>.unmodifiable(
      _tabsByProject[projectId] ?? const <TerminalTab>[],
    );
  }

  /// Ensures saved tabs for [project] exist in memory and creates a default
  /// `Terminal 1` tab if the project has none yet.
  ///
  /// Saved tabs reopened after process restart always start **disconnected**;
  /// prior remote shell processes are never claimed to be restored.
  Future<List<TerminalTab>> ensureProjectTabsLoaded({
    required Project project,
    required Server server,
  }) async {
    var tabs = _tabsByProject[project.id];
    if (tabs == null) {
      final loaded = await _tabRepository.listTabsForProject(project.id);
      if (loaded.isEmpty) {
        final now = _clock.now().toUtc();
        final defaultTab = TerminalTab(
          id: _idGenerator.nextId(),
          projectId: project.id,
          name: 'Terminal 1',
          sortOrder: 0,
          currentPath: project.remotePath,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        );
        tabs = <TerminalTab>[defaultTab];
        await _tabRepository.saveTabsForProject(project.id, tabs);
      } else {
        tabs = loaded.toList();
      }
      _tabsByProject[project.id] = tabs;
    }

    for (final tab in tabs) {
      final existing = _registrations[tab.id];
      if (existing == null) {
        _registerController(tab: tab, project: project, server: server);
      } else {
        existing.project = project;
        existing.server = server;
      }
    }
    return List<TerminalTab>.unmodifiable(tabs);
  }

  /// Creates a new independent tab in [project].
  ///
  /// Defaults to the creating tab's last-used path when [pathSource] is
  /// [NewTabPathSource.lastUsedPath], otherwise uses [project.remotePath].
  Future<TerminalTab> createTab({
    required Project project,
    required Server server,
    String? sourceTabId,
    NewTabPathSource pathSource = NewTabPathSource.lastUsedPath,
    String? name,
  }) async {
    final currentTabs = (await ensureProjectTabsLoaded(
      project: project,
      server: server,
    )).toList();

    final sourceReg = sourceTabId == null ? null : _registrations[sourceTabId];
    final initialPath = switch (pathSource) {
      NewTabPathSource.projectPath => project.remotePath,
      NewTabPathSource.lastUsedPath =>
        sourceReg?.controller.lastKnownPath ??
            sourceReg?.tab.currentPath ??
            project.remotePath,
    };

    final now = _clock.now().toUtc();
    final tabName = (name != null && name.trim().isNotEmpty)
        ? name.trim()
        : _nextDefaultTabName(currentTabs);

    final updatedExisting = currentTabs
        .map((t) => t.isActive ? t.copyWith(isActive: false) : t)
        .toList();
    final newTab = TerminalTab(
      id: _idGenerator.nextId(),
      projectId: project.id,
      name: tabName,
      sortOrder: updatedExisting.length,
      currentPath: initialPath,
      isActive: true,
      createdAt: now,
      updatedAt: now,
    );
    final nextTabs = <TerminalTab>[...updatedExisting, newTab];

    _tabsByProject[project.id] = nextTabs;
    _syncRegisteredTabs(project.id, nextTabs);
    _registerController(tab: newTab, project: project, server: server);
    await _tabRepository.saveTabsForProject(project.id, nextTabs);
    _notifyTabsChanged(project.id);
    return newTab;
  }

  Future<void> setActiveTab(String projectId, String tabId) async {
    final currentTabs = _tabsByProject[projectId];
    if (currentTabs == null) {
      return;
    }
    final nextTabs = currentTabs
        .map((t) => t.copyWith(isActive: t.id == tabId))
        .toList();
    _tabsByProject[projectId] = nextTabs;
    _syncRegisteredTabs(projectId, nextTabs);
    await _tabRepository.saveTabsForProject(projectId, nextTabs);
    _notifyTabsChanged(projectId);
  }

  Future<void> renameTab(String projectId, String tabId, String newName) async {
    final trimmed = newName.trim();
    if (trimmed.isEmpty) {
      return;
    }
    final currentTabs = _tabsByProject[projectId];
    if (currentTabs == null) {
      return;
    }
    final now = _clock.now().toUtc();
    final nextTabs = currentTabs
        .map(
          (t) => t.id == tabId ? t.copyWith(name: trimmed, updatedAt: now) : t,
        )
        .toList();
    _tabsByProject[projectId] = nextTabs;
    _syncRegisteredTabs(projectId, nextTabs);
    await _tabRepository.saveTabsForProject(projectId, nextTabs);
    _notifyTabsChanged(projectId);
    _emitActiveSessionsAndSyncService();
  }

  Future<void> reorderTabs(String projectId, int oldIndex, int newIndex) async {
    final currentTabs = _tabsByProject[projectId];
    if (currentTabs == null ||
        oldIndex < 0 ||
        oldIndex >= currentTabs.length ||
        newIndex < 0 ||
        newIndex >= currentTabs.length ||
        oldIndex == newIndex) {
      return;
    }
    final list = currentTabs.toList();
    final moved = list.removeAt(oldIndex);
    list.insert(newIndex, moved);
    final reindexed = <TerminalTab>[
      for (var i = 0; i < list.length; i++) list[i].copyWith(sortOrder: i),
    ];
    _tabsByProject[projectId] = reindexed;
    _syncRegisteredTabs(projectId, reindexed);
    await _tabRepository.saveTabsForProject(projectId, reindexed);
    _notifyTabsChanged(projectId);
  }

  Future<void> updateTabSettings({
    required String projectId,
    required String tabId,
    double? fontSize,
    int? maxScrollbackLines,
  }) async {
    final currentTabs = _tabsByProject[projectId];
    if (currentTabs == null) {
      return;
    }
    final now = _clock.now().toUtc();
    final nextTabs = currentTabs
        .map(
          (t) => t.id == tabId
              ? t.copyWith(
                  fontSize: fontSize,
                  maxScrollbackLines: maxScrollbackLines,
                  updatedAt: now,
                )
              : t,
        )
        .toList();
    _tabsByProject[projectId] = nextTabs;
    _syncRegisteredTabs(projectId, nextTabs);
    await _tabRepository.saveTabsForProject(projectId, nextTabs);
    _notifyTabsChanged(projectId);
  }

  /// Closes [tabId], updates tab state immediately, disposes its controller,
  /// and persists the updated metadata.
  ///
  /// UI callers are responsible for confirming first when
  /// [isTabRunningCommand] returns `true`.
  Future<void> closeTab(String projectId, String tabId) async {
    final currentTabs = _tabsByProject[projectId];
    if (currentTabs == null) {
      return;
    }
    final reg = _registrations.remove(tabId);
    final remaining = currentTabs.where((t) => t.id != tabId).toList();
    final hasActive = remaining.any((t) => t.isActive);
    final reindexed = <TerminalTab>[
      for (var i = 0; i < remaining.length; i++)
        remaining[i].copyWith(
          sortOrder: i,
          isActive: hasActive ? remaining[i].isActive : i == 0,
        ),
    ];
    _tabsByProject[projectId] = reindexed;
    _syncRegisteredTabs(projectId, reindexed);
    onTabClosed?.call(tabId);
    _notifyTabsChanged(projectId);
    _emitActiveSessionsAndSyncService();

    if (reg != null) {
      unawaited(
        reg.stateSubscription.cancel().then((_) => reg.controller.dispose()),
      );
    }
    await _tabRepository.saveTabsForProject(projectId, reindexed);
  }

  /// Connects [tabId] subject to the configured active-session limit.
  ///
  /// Throws [SessionLimitReachedException] instead of auto-disconnecting any
  /// existing session.
  Future<void> connectTab({
    required String tabId,
    required SshConnectionRequest request,
  }) async {
    final reg = _registrations[tabId];
    if (reg == null) {
      return;
    }
    final currentIsCounted =
        reg.controller.state.isActive || reg.controller.state.isConnecting;
    final activeOtherCount = currentIsCounted
        ? activeSessionCount - 1
        : activeSessionCount;
    final maxAllowed = _getMaxActiveSessions();
    if (activeOtherCount >= maxAllowed) {
      throw SessionLimitReachedException(
        activeCount: activeSessionCount,
        maxAllowed: maxAllowed,
      );
    }

    await reg.controller.connect(
      request,
      initialWorkingDirectory: reg.tab.currentPath,
    );
  }

  Future<void> trustHostAndConnectTab({
    required String tabId,
    required SshConnectionRequest request,
    required HostTrustDecision decision,
  }) async {
    await _trustVerifier.trustHost(decision);
    await connectTab(tabId: tabId, request: request);
  }

  Future<void> disconnectSession(String tabId) async {
    final reg = _registrations[tabId];
    if (reg == null) {
      return;
    }
    await reg.controller.disconnect();
  }

  /// Returns `true` when [project] is configured for Auto Connect and [tabId]
  /// has not yet been connected in this app run.
  bool shouldAutoConnect(Project project, String tabId) {
    if (project.connectionBehavior != ConnectionBehavior.autoConnect) {
      return false;
    }
    final reg = _registrations[tabId];
    return reg != null && reg.controller.state.sessionGeneration == 0;
  }

  /// Returns `true` when [project] permits automatic reconnect after drop.
  bool shouldAutoReconnectOnDrop(Project project) {
    return project.connectionBehavior == ConnectionBehavior.autoConnect;
  }

  Future<void> dispose() async {
    if (_disposed) {
      return;
    }
    _disposed = true;
    for (final reg in _registrations.values) {
      await reg.stateSubscription.cancel();
      await reg.controller.dispose();
    }
    _registrations.clear();
    if (_foregroundServiceActive) {
      _foregroundServiceActive = false;
      await _backgroundBridge.stopForegroundService();
    }
    await _activeSessionsController.close();
    await _tabsChangedController.close();
  }

  void _registerController({
    required TerminalTab tab,
    required Project project,
    required Server server,
  }) {
    late final TerminalSessionController controller;
    controller = TerminalSessionController(
      ptyTransport: _ptyTransport,
      trustVerifier: _trustVerifier,
      diagnostics: _diagnostics,
      redactor: _redactor,
      maxScrollbackLines:
          tab.maxScrollbackLines ??
          TerminalSessionState.defaultMaxScrollbackLines,
      onOutputChunk: (chunk) => onTabOutputChunk?.call(tab.id, chunk),
      onCurrentPathChanged: (newPath) {
        final reg = _registrations[tab.id];
        if (reg == null) {
          return;
        }
        final updated = reg.tab.copyWith(
          currentPath: newPath,
          updatedAt: _clock.now().toUtc(),
        );
        reg.tab = updated;
        final list = _tabsByProject[reg.project.id];
        if (list != null) {
          final index = list.indexWhere((t) => t.id == tab.id);
          if (index >= 0) {
            list[index] = updated;
          }
        }
        unawaited(_tabRepository.upsertTab(updated));
        _notifyTabsChanged(reg.project.id);
        _emitActiveSessionsAndSyncService();
      },
      onCommandCompleted: ({required succeeded, exitCode}) {
        final reg = _registrations[tab.id];
        if (reg == null) {
          return;
        }
        // Strictly suppress notifications while app is foregrounded (§5.8).
        if (!_isAppInBackground || !reg.project.notifyOnCommandComplete) {
          return;
        }
        final statusText = succeeded
            ? 'Command finished'
            : 'Command failed${exitCode == null ? '' : ' (exit $exitCode)'}';
        unawaited(
          _backgroundBridge.showCommandCompleteNotification(
            notificationId: _nextNotificationId++,
            title: '${reg.project.name} · ${reg.tab.name}',
            body: statusText,
          ),
        );
      },
    )..lastKnownPath = tab.currentPath;

    final sub = controller.states.listen((_) {
      _emitActiveSessionsAndSyncService();
    });

    _registrations[tab.id] = _TabRegistration(
      tab: tab,
      project: project,
      server: server,
      controller: controller,
      stateSubscription: sub,
    );
  }

  void _syncRegisteredTabs(String projectId, List<TerminalTab> nextTabs) {
    final map = <String, TerminalTab>{for (final t in nextTabs) t.id: t};
    for (final reg in _registrations.values) {
      if (reg.project.id == projectId && map.containsKey(reg.tab.id)) {
        reg.tab = map[reg.tab.id]!;
      }
    }
  }

  String _nextDefaultTabName(List<TerminalTab> existing) {
    final used = existing.map((t) => t.name).toSet();
    var num = existing.length + 1;
    while (used.contains('Terminal $num')) {
      num++;
    }
    return 'Terminal $num';
  }

  ConnectionStatus _mapConnectionStatus(TerminalSessionPhase phase) {
    return switch (phase) {
      TerminalSessionPhase.connecting => ConnectionStatus.connecting,
      TerminalSessionPhase.connected ||
      TerminalSessionPhase.runningCommand ||
      TerminalSessionPhase.commandSucceeded ||
      TerminalSessionPhase.commandFailed => ConnectionStatus.connected,
      TerminalSessionPhase.timedOut ||
      TerminalSessionPhase.failed ||
      TerminalSessionPhase.connectionLost => ConnectionStatus.failed,
      TerminalSessionPhase.disconnected => ConnectionStatus.disconnected,
    };
  }

  void _notifyTabsChanged(String projectId) {
    if (!_disposed) {
      _tabsChangedController.add(projectId);
    }
  }

  void _emitActiveSessionsAndSyncService() {
    if (_disposed) {
      return;
    }
    final list = activeSessions;
    _activeSessionsController.add(list);

    if (list.isNotEmpty) {
      _foregroundServiceActive = true;
      unawaited(
        _backgroundBridge.startOrUpdateForegroundService(
          title: list.length == 1
              ? '1 active SSH session'
              : '${list.length} active SSH sessions',
          body: 'Tap to return. Android may still terminate background apps.',
        ),
      );
    } else if (_foregroundServiceActive) {
      _foregroundServiceActive = false;
      unawaited(_backgroundBridge.stopForegroundService());
    }
  }
}
