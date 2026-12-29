import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:xterm3/xterm.dart' as xterm;

import '../../../app/navigation/app_routes.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_empty_state.dart';
import '../../../shared/design_system/components/app_status_badge.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../../projects/domain/project.dart';
import '../../servers/domain/server.dart';
import '../../servers/presentation/servers_providers.dart';
import '../../sessions/domain/session_limit_exception.dart';
import '../../sessions/domain/session_registry.dart';
import '../../sessions/presentation/sessions_providers.dart';
import '../../ssh/presentation/host_trust_dialog.dart';
import '../domain/terminal_input_encoder.dart';
import '../domain/terminal_session_controller.dart';
import '../domain/terminal_session_state.dart';
import '../domain/terminal_tab.dart';
import 'terminal_providers.dart';
import 'terminal_theme_mapper.dart';

/// Multi-tab interactive SSH PTY Project Terminal screen (Stages 5–6).
///
/// - Tabs and live PTY sessions are owned by the global [SessionRegistry], so
///   navigating between Projects never disconnects active sessions.
/// - Each tab owns an independent SSH shell, cached `xterm3` buffer, and
///   Command Input draft text.
/// - Entire terminal workspace stays strictly LTR under Arabic RTL locale.
class ProjectTerminalScreen extends ConsumerStatefulWidget {
  const ProjectTerminalScreen({
    super.key,
    required this.serverId,
    required this.projectId,
    this.initialTabId,
  });

  final String serverId;
  final String projectId;
  final String? initialTabId;

  @override
  ConsumerState<ProjectTerminalScreen> createState() =>
      _ProjectTerminalScreenState();
}

class _ProjectTerminalScreenState extends ConsumerState<ProjectTerminalScreen> {
  final TextEditingController _commandController = TextEditingController();
  late final FocusNode _commandFocusNode;

  List<TerminalTab> _tabs = const <TerminalTab>[];
  String? _activeTabId;
  TerminalSessionController? _activeController;
  StreamSubscription<TerminalSessionState>? _activeStateSub;
  StreamSubscription<String>? _tabsChangedSub;
  bool _tabsLoaded = false;
  bool _dialogInFlight = false;
  bool _autoConnectAttempted = false;
  double _fontSize = 13;

  SessionRegistry get _registry => ref.read(sessionRegistryProvider);

  @override
  void initState() {
    super.initState();
    _commandFocusNode = FocusNode(onKeyEvent: _handleCommandKeyEvent);
    _commandController.addListener(_syncDraftToController);
    _tabsChangedSub = _registry.tabsChangedStream.listen((projectId) {
      if (projectId == widget.projectId && mounted) {
        final nextTabs = _registry.tabsForProject(widget.projectId);
        final activeRemoved =
            _activeTabId != null && !nextTabs.any((t) => t.id == _activeTabId);
        setState(() {
          _tabs = nextTabs;
          if (activeRemoved) {
            _activeStateSub?.cancel();
            _activeStateSub = null;
            _activeTabId = null;
            _activeController = null;
          }
        });
        if (activeRemoved && nextTabs.isNotEmpty) {
          final fallback =
              nextTabs.where((t) => t.isActive).firstOrNull ?? nextTabs.first;
          _bindActiveTab(fallback, persistActive: false);
        }
      }
    });
  }

  @override
  void dispose() {
    _tabsChangedSub?.cancel();
    _activeStateSub?.cancel();
    _commandController.removeListener(_syncDraftToController);
    _commandFocusNode.dispose();
    _commandController.dispose();
    // Never disconnect active sessions on screen pop (Stage 6 lifecycle rule).
    super.dispose();
  }

  void _syncDraftToController() {
    _activeController?.draftCommandInput = _commandController.text;
  }

  Future<void> _initializeTabs(Project project, Server server) async {
    if (_tabsLoaded) {
      return;
    }
    _tabsLoaded = true;
    final loaded = await _registry.ensureProjectTabsLoaded(
      project: project,
      server: server,
    );
    if (!mounted) {
      return;
    }
    final requestedId = widget.initialTabId;
    final selectedTab =
        (requestedId != null && loaded.any((t) => t.id == requestedId))
        ? loaded.firstWhere((t) => t.id == requestedId)
        : (loaded.where((t) => t.isActive).firstOrNull ?? loaded.first);

    setState(() => _tabs = loaded);
    _bindActiveTab(selectedTab, persistActive: requestedId != null);

    if (!_autoConnectAttempted &&
        _registry.shouldAutoConnect(project, selectedTab.id)) {
      _autoConnectAttempted = true;
      unawaited(_connect(project, server, selectedTab.id));
    }
  }

  void _bindActiveTab(TerminalTab tab, {bool persistActive = true}) {
    if (_activeTabId == tab.id && _activeController != null) {
      return;
    }
    _activeStateSub?.cancel();
    _activeTabId = tab.id;
    _fontSize = tab.fontSize ?? 13;

    final controller = _registry.controllerForTab(tab.id);
    _activeController = controller;

    // Restore this tab's independent unsent command input draft.
    final draft = controller?.draftCommandInput ?? '';
    _commandController.removeListener(_syncDraftToController);
    _commandController.value = TextEditingValue(
      text: draft,
      selection: TextSelection.collapsed(offset: draft.length),
    );
    _commandController.addListener(_syncDraftToController);

    _activeStateSub = controller?.states.listen((_) {
      if (mounted) {
        setState(() {});
      }
    });

    if (persistActive) {
      unawaited(_registry.setActiveTab(widget.projectId, tab.id));
    }
    if (mounted) {
      setState(() {});
    }
  }

  KeyEventResult _handleCommandKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    final isEnter =
        event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter;
    if (!isEnter || HardwareKeyboard.instance.isShiftPressed) {
      return KeyEventResult.ignored;
    }
    _submitCommand();
    return KeyEventResult.handled;
  }

  void _submitCommand() {
    final controller = _activeController;
    if (controller == null) {
      return;
    }
    controller.sendCommand(_commandController.text);
    _commandController.clear();
  }

  Future<void> _connect(Project project, Server server, String tabId) async {
    if (_dialogInFlight) {
      return;
    }
    var request = await buildTerminalConnectionRequest(
      ref,
      server,
      sshKeyIdOverride: project.sshKeyId,
    );
    if (request == null || !mounted) {
      return;
    }

    try {
      await _registry.connectTab(tabId: tabId, request: request);
    } on SessionLimitReachedException catch (limitError) {
      if (mounted) {
        await _showSessionLimitDialog(context, limitError);
      }
      return;
    }
    await ref.read(serversControllerProvider.notifier).refresh();

    final controller = _registry.controllerForTab(tabId);
    if (!mounted || controller == null) {
      return;
    }

    if (controller.state.disconnectReason ==
        TerminalDisconnectReason.passphraseRequired) {
      _dialogInFlight = true;
      final passphrase = await _promptPassphrase(context);
      _dialogInFlight = false;
      if (passphrase != null && passphrase.isNotEmpty && mounted) {
        request = await buildTerminalConnectionRequest(
          ref,
          server,
          sshKeyIdOverride: project.sshKeyId,
          ephemeralPassphrase: passphrase,
        );
        if (request != null && mounted) {
          try {
            await _registry.connectTab(tabId: tabId, request: request);
          } on SessionLimitReachedException catch (limitError) {
            if (mounted) {
              await _showSessionLimitDialog(context, limitError);
            }
            return;
          }
        }
      }
    }

    if (mounted && controller.state.hostTrustDecision != null) {
      final decision = controller.state.hostTrustDecision!;
      _dialogInFlight = true;
      final trusted = await showHostTrustDialog(
        context: context,
        decision: decision,
      );
      _dialogInFlight = false;
      if (trusted && mounted) {
        try {
          await _registry.trustHostAndConnectTab(
            tabId: tabId,
            request: request!,
            decision: decision,
          );
          await ref.read(serversControllerProvider.notifier).refresh();
        } on SessionLimitReachedException catch (limitError) {
          if (mounted) {
            await _showSessionLimitDialog(context, limitError);
          }
        }
      }
    }
  }

  Future<void> _onCreateTab(Project project, Server server) async {
    final l10n = AppLocalizations.of(context)!;
    final pathSource = await showDialog<NewTabPathSource>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.terminalNewTabDialogTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            AppButton(
              key: const Key('new_tab_last_used_path_button'),
              label: l10n.terminalNewTabPathLastUsed,
              variant: AppButtonVariant.primary,
              onPressed: () =>
                  Navigator.of(dialogContext)
                      .pop(NewTabPathSource.lastUsedPath),
            ),
            SizedBox(height: dialogContext.spacing.sm),
            AppButton(
              key: const Key('new_tab_project_path_button'),
              label: l10n.terminalNewTabPathProject,
              variant: AppButtonVariant.outlined,
              onPressed: () =>
                  Navigator.of(dialogContext).pop(NewTabPathSource.projectPath),
            ),
          ],
        ),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
        ],
      ),
    );
    if (pathSource == null || !mounted) {
      return;
    }

    final created = await _registry.createTab(
      project: project,
      server: server,
      sourceTabId: _activeTabId,
      pathSource: pathSource,
    );
    if (!mounted) {
      return;
    }
    setState(() => _tabs = _registry.tabsForProject(widget.projectId));
    _bindActiveTab(created, persistActive: false);
  }

  Future<void> _onRenameTab(TerminalTab tab) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: tab.name);
    final newName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.terminalTabRenameTitle),
        content: TextField(
          key: const Key('rename_tab_name_field'),
          controller: controller,
          decoration: InputDecoration(labelText: l10n.terminalTabNameLabel),
        ),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          AppButton(
            key: const Key('rename_tab_confirm_button'),
            label: l10n.actionSave,
            onPressed: () {
              final text = controller.text.trim();
              if (text.isNotEmpty) {
                Navigator.of(dialogContext).pop(text);
              }
            },
          ),
        ],
      ),
    );
    controller.dispose();
    if (newName == null) {
      return;
    }
    await _registry.renameTab(widget.projectId, tab.id, newName);
  }

  Future<void> _onCloseTab(
    Project project,
    Server server,
    TerminalTab tab,
  ) async {
    if (_registry.isTabRunningCommand(tab.id)) {
      final l10n = AppLocalizations.of(context)!;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.terminalCloseRunningTitle),
          content: Text(l10n.terminalCloseRunningBody(tab.name)),
          actions: <Widget>[
            AppButton(
              label: l10n.actionCancel,
              variant: AppButtonVariant.ghost,
              onPressed: () => Navigator.of(dialogContext).pop(false),
            ),
            AppButton(
              key: const Key('close_running_tab_confirm_button'),
              label: l10n.terminalTabCloseAction,
              variant: AppButtonVariant.destructive,
              onPressed: () => Navigator.of(dialogContext).pop(true),
            ),
          ],
        ),
      );
      if (confirmed != true) {
        return;
      }
    }

    if (tab.id == _activeTabId) {
      _activeStateSub?.cancel();
      _activeStateSub = null;
      setState(() {
        _activeTabId = null;
        _activeController = null;
      });
    }

    await _registry.closeTab(widget.projectId, tab.id);
    if (!mounted) {
      return;
    }
    var remaining = _registry.tabsForProject(widget.projectId);
    if (remaining.isEmpty) {
      remaining = await _registry.ensureProjectTabsLoaded(
        project: project,
        server: server,
      );
    }
    if (!mounted) {
      return;
    }
    final nextActive =
        remaining.where((t) => t.isActive).firstOrNull ?? remaining.first;
    setState(() => _tabs = remaining);
    _activeTabId = null;
    _bindActiveTab(nextActive, persistActive: false);
    await ref.read(serversControllerProvider.notifier).refresh();
  }

  Future<void> _showSessionLimitDialog(
    BuildContext context,
    SessionLimitReachedException error,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final openSessions = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.sessionLimitReachedTitle),
        content: Text(
          l10n.sessionLimitReachedBody(error.activeCount, error.maxAllowed),
        ),
        actions: <Widget>[
          AppButton(
            label: l10n.actionClose,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            key: const Key('session_limit_open_sessions_button'),
            label: l10n.sessionLimitOpenSessionsAction,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (openSessions == true && mounted) {
      this.context.go(AppRoutes.sessions);
    }
  }

  Future<String?> _promptPassphrase(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.sshKeysPassphrasePromptTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(l10n.sshKeysPassphrasePromptDescription),
            SizedBox(height: dialogContext.spacing.sm),
            TextField(
              key: const Key('terminal_passphrase_field'),
              controller: controller,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.sshKeysPassphraseLabel,
              ),
            ),
          ],
        ),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          AppButton(
            label: l10n.terminalConnectAction,
            onPressed: () => Navigator.of(dialogContext).pop(controller.text),
          ),
        ],
      ),
    );
    controller.dispose();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final terminalTokens = context.terminalTheme;
    final asyncTarget = ref.watch(
      projectTerminalTargetProvider((
        serverId: widget.serverId,
        projectId: widget.projectId,
      )),
    );

    return asyncTarget.when(
      loading: () => Scaffold(
        appBar: AppBar(title: Text(l10n.terminalTitle)),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(title: Text(l10n.terminalTitle)),
        body: AppEmptyState(
          icon: Icons.error_outline,
          title: l10n.projectDetailsNotFound,
          description: error.toString(),
        ),
      ),
      data: (target) {
        if (target == null) {
          return Scaffold(
            appBar: AppBar(title: Text(l10n.terminalTitle)),
            body: AppEmptyState(
              icon: Icons.folder_off_outlined,
              title: l10n.projectDetailsNotFound,
              description: '',
              action: AppButton(
                label: l10n.backToServers,
                variant: AppButtonVariant.outlined,
                onPressed: () => context.go(AppRoutes.servers),
              ),
            ),
          );
        }

        if (!_tabsLoaded) {
          _initializeTabs(target.project, target.server);
          return Scaffold(
            appBar: AppBar(title: Text(target.project.name)),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final activeController = _activeController;
        final activeTabId = _activeTabId;
        final state = activeController?.state ?? const TerminalSessionState();
        final (String statusLabel, AppStatusTone statusTone) =
            _statusBadgeProps(l10n, state.phase);
        final showBanner =
            state.phase == TerminalSessionPhase.connectionLost ||
            state.phase == TerminalSessionPhase.failed ||
            state.phase == TerminalSessionPhase.timedOut;

        final emulatorEntry = activeTabId == null || activeController == null
            ? null
            : ref
                  .read(terminalEmulatorCacheProvider)
                  .getOrCreate(
                    tabId: activeTabId,
                    maxScrollbackLines: state.maxScrollbackLines,
                    onOutput: activeController.sendRawInput,
                    onResize: activeController.resize,
                  );

        return Scaffold(
          resizeToAvoidBottomInset: true,
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(target.project.name, overflow: TextOverflow.ellipsis),
                AppStatusBadge(
                  key: const Key('terminal_status_badge'),
                  label: statusLabel,
                  tone: statusTone,
                ),
              ],
            ),
            actions: <Widget>[
              IconButton(
                key: const Key('terminal_font_decrease_button'),
                tooltip: l10n.terminalFontDecreaseTooltip,
                icon: const Icon(Icons.text_decrease),
                onPressed: () {
                  final next = (_fontSize - 1).clamp(
                    terminalTokens.minFontSize,
                    terminalTokens.maxFontSize,
                  );
                  setState(() => _fontSize = next);
                  if (activeTabId != null) {
                    unawaited(
                      _registry.updateTabSettings(
                        projectId: widget.projectId,
                        tabId: activeTabId,
                        fontSize: next,
                      ),
                    );
                  }
                },
              ),
              IconButton(
                key: const Key('terminal_font_increase_button'),
                tooltip: l10n.terminalFontIncreaseTooltip,
                icon: const Icon(Icons.text_increase),
                onPressed: () {
                  final next = (_fontSize + 1).clamp(
                    terminalTokens.minFontSize,
                    terminalTokens.maxFontSize,
                  );
                  setState(() => _fontSize = next);
                  if (activeTabId != null) {
                    unawaited(
                      _registry.updateTabSettings(
                        projectId: widget.projectId,
                        tabId: activeTabId,
                        fontSize: next,
                      ),
                    );
                  }
                },
              ),
              if (state.isActive && activeController != null)
                IconButton(
                  key: const Key('terminal_disconnect_button'),
                  tooltip: l10n.terminalDisconnectAction,
                  icon: const Icon(Icons.link_off),
                  onPressed: () async {
                    await activeController.disconnect();
                    await ref
                        .read(serversControllerProvider.notifier)
                        .refresh();
                  },
                )
              else if (activeTabId != null)
                IconButton(
                  key: const Key('terminal_connect_button'),
                  tooltip: state.sessionGeneration > 0
                      ? l10n.terminalReconnectAction
                      : l10n.terminalConnectAction,
                  icon: const Icon(Icons.play_arrow),
                  onPressed: state.isConnecting
                      ? null
                      : () => _connect(
                          target.project,
                          target.server,
                          activeTabId,
                        ),
                ),
              IconButton(
                key: const Key('terminal_project_settings_button'),
                tooltip: l10n.projectDetailsTitle,
                icon: const Icon(Icons.settings_outlined),
                onPressed: () => context.push(
                  AppRoutes.projectDetailsPath(
                    widget.serverId,
                    widget.projectId,
                  ),
                ),
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: Column(
              children: <Widget>[
                Expanded(
                  child: LtrBoundary(
                    key: const Key('terminal_workspace_ltr_boundary'),
                    child: Column(
                      children: <Widget>[
                        _TerminalTabStrip(
                          tabs: _tabs,
                          activeTabId: activeTabId,
                          registry: _registry,
                          onSelectTab: _bindActiveTab,
                          onCreateTab: () =>
                              _onCreateTab(target.project, target.server),
                          onRenameTab: _onRenameTab,
                          onMoveTab: (index, delta) => _registry.reorderTabs(
                            widget.projectId,
                            index,
                            index + delta,
                          ),
                          onCloseTab: (tab) =>
                              _onCloseTab(target.project, target.server, tab),
                        ),
                        if (showBanner)
                          Container(
                            key: const Key('terminal_status_banner'),
                            width: double.infinity,
                            padding: EdgeInsetsDirectional.symmetric(
                              horizontal: spacing.md,
                              vertical: spacing.sm,
                            ),
                            color: colors.surface,
                            child: Row(
                              children: <Widget>[
                                Icon(
                                  Icons.warning_amber_outlined,
                                  color:
                                      state.interruptedRunningCommand ||
                                          state.phase ==
                                              TerminalSessionPhase
                                                  .connectionLost
                                      ? colors.destructive
                                      : colors.warning,
                                ),
                                SizedBox(width: spacing.xs),
                                Expanded(
                                  child: Text(
                                    _bannerMessage(l10n, state),
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(color: colors.foreground),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        Expanded(
                          child: Container(
                            color: terminalTokens.background,
                            child: emulatorEntry == null
                                ? const SizedBox.shrink()
                                : xterm.TerminalView(
                                    emulatorEntry.terminal,
                                    key: ValueKey<String>(activeTabId!),
                                    controller: emulatorEntry.controller,
                                    theme: mapTerminalThemeTokens(
                                      terminalTokens,
                                    ),
                                    textStyle: xterm.TerminalStyle(
                                      fontFamily: 'monospace',
                                      fontSize: _fontSize,
                                    ),
                                    deleteDetection: true,
                                    hardwareKeyboardOnly: true,
                                  ),
                          ),
                        ),
                        _TerminalToolbar(
                          ctrlArmed: state.ctrlArmed,
                          altArmed: state.altArmed,
                          onToggleCtrl: () => activeController?.toggleCtrl(),
                          onToggleAlt: () => activeController?.toggleAlt(),
                          onToolbarKey: (key) =>
                              activeController?.sendToolbarKey(key),
                        ),
                        _CommandInputBar(
                          controller: _commandController,
                          focusNode: _commandFocusNode,
                          hintText: l10n.terminalCommandInputHint,
                          sendTooltip: l10n.terminalSendCommandTooltip,
                          enabled: state.isActive,
                          onSend: _submitCommand,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  (String, AppStatusTone) _statusBadgeProps(
    AppLocalizations l10n,
    TerminalSessionPhase phase,
  ) {
    return switch (phase) {
      TerminalSessionPhase.disconnected => (
        l10n.serverStatusDisconnected,
        AppStatusTone.neutral,
      ),
      TerminalSessionPhase.connecting => (
        l10n.serverStatusConnecting,
        AppStatusTone.info,
      ),
      TerminalSessionPhase.connected => (
        l10n.serverStatusConnected,
        AppStatusTone.success,
      ),
      TerminalSessionPhase.runningCommand => (
        l10n.terminalStatusRunning,
        AppStatusTone.info,
      ),
      TerminalSessionPhase.commandSucceeded => (
        l10n.terminalStatusSucceeded,
        AppStatusTone.success,
      ),
      TerminalSessionPhase.commandFailed => (
        l10n.serverStatusFailed,
        AppStatusTone.warning,
      ),
      TerminalSessionPhase.timedOut => (
        l10n.terminalStatusTimedOut,
        AppStatusTone.warning,
      ),
      TerminalSessionPhase.connectionLost => (
        l10n.terminalStatusConnectionLost,
        AppStatusTone.destructive,
      ),
      TerminalSessionPhase.failed => (
        l10n.serverStatusFailed,
        AppStatusTone.destructive,
      ),
    };
  }

  String _bannerMessage(AppLocalizations l10n, TerminalSessionState state) {
    if (state.interruptedRunningCommand) {
      return l10n.terminalInterruptedRunningCommand;
    }
    if (state.phase == TerminalSessionPhase.connectionLost) {
      return l10n.terminalConnectionLostMessage;
    }
    if (state.phase == TerminalSessionPhase.timedOut) {
      return l10n.serverTestFailedTimeout;
    }
    return state.statusDetail ?? l10n.serverTestFailedUnknown;
  }
}

class _TerminalTabStrip extends StatelessWidget {
  const _TerminalTabStrip({
    required this.tabs,
    required this.activeTabId,
    required this.registry,
    required this.onSelectTab,
    required this.onCreateTab,
    required this.onRenameTab,
    required this.onMoveTab,
    required this.onCloseTab,
  });

  final List<TerminalTab> tabs;
  final String? activeTabId;
  final SessionRegistry registry;
  final ValueChanged<TerminalTab> onSelectTab;
  final VoidCallback onCreateTab;
  final ValueChanged<TerminalTab> onRenameTab;
  final void Function(int index, int delta) onMoveTab;
  final ValueChanged<TerminalTab> onCloseTab;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final radii = context.radii;

    return Container(
      width: double.infinity,
      color: colors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: spacing.xs,
        vertical: spacing.xxs,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: <Widget>[
            for (var i = 0; i < tabs.length; i++) ...<Widget>[
              Builder(
                builder: (context) {
                  final tab = tabs[i];
                  final isSelected = tab.id == activeTabId;
                  final tabPhase =
                      registry.controllerForTab(tab.id)?.state.phase ??
                      TerminalSessionPhase.disconnected;
                  final dotColor = switch (tabPhase) {
                    TerminalSessionPhase.connected ||
                    TerminalSessionPhase.commandSucceeded => colors.success,
                    TerminalSessionPhase.runningCommand ||
                    TerminalSessionPhase.connecting => colors.info,
                    TerminalSessionPhase.connectionLost ||
                    TerminalSessionPhase.failed => colors.destructive,
                    _ => colors.mutedForeground,
                  };

                  return Padding(
                    padding: EdgeInsets.only(right: spacing.xxs),
                    child: Material(
                      key: Key('terminal_tab_${tab.id}'),
                      color: isSelected
                          ? colors.elevatedSurface
                          : colors.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(radii.control),
                        side: isSelected
                            ? BorderSide(color: colors.focusRing)
                            : BorderSide.none,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          InkWell(
                            onTap: () => onSelectTab(tab),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 10,
                                right: 4,
                                top: 10,
                                bottom: 10,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: dotColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    tab.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(
                                          color: isSelected
                                              ? colors.foreground
                                              : colors.mutedForeground,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          PopupMenuButton<String>(
                            key: Key('terminal_tab_menu_${tab.id}'),
                            iconSize: 16,
                            padding: EdgeInsets.zero,
                            onSelected: (action) {
                              switch (action) {
                                case 'rename':
                                  onRenameTab(tab);
                                case 'left':
                                  onMoveTab(i, -1);
                                case 'right':
                                  onMoveTab(i, 1);
                              }
                            },
                            itemBuilder: (_) => <PopupMenuEntry<String>>[
                              PopupMenuItem<String>(
                                value: 'rename',
                                child: Text(l10n.terminalTabRenameAction),
                              ),
                              if (i > 0)
                                PopupMenuItem<String>(
                                  value: 'left',
                                  child: Text(l10n.terminalTabMoveLeftAction),
                                ),
                              if (i < tabs.length - 1)
                                PopupMenuItem<String>(
                                  value: 'right',
                                  child: Text(l10n.terminalTabMoveRightAction),
                                ),
                            ],
                          ),
                          IconButton(
                            key: Key('terminal_tab_close_${tab.id}'),
                            tooltip: l10n.terminalTabCloseAction,
                            iconSize: 16,
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.close),
                            onPressed: () => onCloseTab(tab),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
            IconButton(
              key: const Key('terminal_new_tab_button'),
              tooltip: l10n.terminalNewTabAction,
              icon: const Icon(Icons.add),
              onPressed: onCreateTab,
            ),
          ],
        ),
      ),
    );
  }
}

class _TerminalToolbar extends StatelessWidget {
  const _TerminalToolbar({
    required this.ctrlArmed,
    required this.altArmed,
    required this.onToggleCtrl,
    required this.onToggleAlt,
    required this.onToolbarKey,
  });

  final bool ctrlArmed;
  final bool altArmed;
  final VoidCallback onToggleCtrl;
  final VoidCallback onToggleAlt;
  final ValueChanged<TerminalToolbarKey> onToolbarKey;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;

    return Container(
      width: double.infinity,
      color: colors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: spacing.xs,
        vertical: spacing.xxs,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: <Widget>[
            _ToolbarKeyChip(
              key: const Key('terminal_key_ctrl'),
              label: 'Ctrl',
              armed: ctrlArmed,
              onPressed: onToggleCtrl,
            ),
            SizedBox(width: spacing.xxs),
            _ToolbarKeyChip(
              key: const Key('terminal_key_alt'),
              label: 'Alt',
              armed: altArmed,
              onPressed: onToggleAlt,
            ),
            SizedBox(width: spacing.xxs),
            _ToolbarKeyChip(
              key: const Key('terminal_key_esc'),
              label: 'Esc',
              onPressed: () => onToolbarKey(TerminalToolbarKey.esc),
            ),
            SizedBox(width: spacing.xxs),
            _ToolbarKeyChip(
              key: const Key('terminal_key_tab'),
              label: 'Tab',
              onPressed: () => onToolbarKey(TerminalToolbarKey.tab),
            ),
            SizedBox(width: spacing.xxs),
            _ToolbarKeyChip(
              key: const Key('terminal_key_left'),
              label: '←',
              onPressed: () => onToolbarKey(TerminalToolbarKey.arrowLeft),
            ),
            SizedBox(width: spacing.xxs),
            _ToolbarKeyChip(
              key: const Key('terminal_key_up'),
              label: '↑',
              onPressed: () => onToolbarKey(TerminalToolbarKey.arrowUp),
            ),
            SizedBox(width: spacing.xxs),
            _ToolbarKeyChip(
              key: const Key('terminal_key_down'),
              label: '↓',
              onPressed: () => onToolbarKey(TerminalToolbarKey.arrowDown),
            ),
            SizedBox(width: spacing.xxs),
            _ToolbarKeyChip(
              key: const Key('terminal_key_right'),
              label: '→',
              onPressed: () => onToolbarKey(TerminalToolbarKey.arrowRight),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToolbarKeyChip extends StatelessWidget {
  const _ToolbarKeyChip({
    super.key,
    required this.label,
    this.armed = false,
    required this.onPressed,
  });

  final String label;
  final bool armed;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final radii = context.radii;

    return Material(
      color: armed ? colors.accent : colors.elevatedSurface,
      borderRadius: BorderRadius.circular(radii.control),
      child: InkWell(
        borderRadius: BorderRadius.circular(radii.control),
        onTap: onPressed,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 40, minWidth: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Center(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: armed ? colors.onAccent : colors.foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CommandInputBar extends StatelessWidget {
  const _CommandInputBar({
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.sendTooltip,
    required this.enabled,
    required this.onSend,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;
  final String sendTooltip;
  final bool enabled;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;

    return Container(
      color: colors.surface,
      padding: EdgeInsets.fromLTRB(
        spacing.sm,
        spacing.xs,
        spacing.sm,
        spacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          Expanded(
            child: TextField(
              key: const Key('terminal_command_input'),
              controller: controller,
              focusNode: focusNode,
              enabled: enabled,
              minLines: 1,
              maxLines: 5,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontFamily: 'monospace', color: colors.foreground),
              decoration: InputDecoration(hintText: hintText, isDense: true),
            ),
          ),
          SizedBox(width: spacing.xs),
          SizedBox(
            width: 48,
            height: 48,
            child: IconButton.filled(
              key: const Key('terminal_send_button'),
              tooltip: sendTooltip,
              icon: const Icon(Icons.send),
              onPressed: enabled ? onSend : null,
            ),
          ),
        ],
      ),
    );
  }
}
