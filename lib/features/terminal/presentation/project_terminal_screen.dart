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
import '../../app_lock/presentation/app_lock_providers.dart';
import '../../projects/domain/project.dart';
import '../../servers/domain/server.dart';
import '../../ssh/presentation/host_trust_dialog.dart';
import '../../ssh_keys/presentation/ssh_keys_providers.dart';
import '../domain/terminal_input_encoder.dart';
import '../domain/terminal_session_controller.dart';
import '../domain/terminal_session_state.dart';
import 'terminal_providers.dart';
import 'terminal_theme_mapper.dart';

/// Stage 5 interactive SSH PTY Project Terminal screen
/// (`docs/design/screens/terminal.md`).
///
/// The entire terminal workspace is wrapped in [LtrBoundary] so output,
/// toolbar, and command input remain strictly LTR under Arabic locale.
class ProjectTerminalScreen extends ConsumerStatefulWidget {
  const ProjectTerminalScreen({
    super.key,
    required this.serverId,
    required this.projectId,
  });

  final String serverId;
  final String projectId;

  @override
  ConsumerState<ProjectTerminalScreen> createState() =>
      _ProjectTerminalScreenState();
}

class _ProjectTerminalScreenState extends ConsumerState<ProjectTerminalScreen> {
  late final xterm.Terminal _terminal;
  late final xterm.TerminalController _terminalController;
  late final TerminalSessionController _sessionController;
  StreamSubscription<TerminalSessionState>? _stateSub;

  final TextEditingController _commandController = TextEditingController();
  late final FocusNode _commandFocusNode;
  double _fontSize = 13;
  bool _dialogInFlight = false;

  TerminalSessionState get _sessionState => _sessionController.state;

  @override
  void initState() {
    super.initState();
    _terminal = xterm.Terminal(
      maxLines: TerminalSessionState.defaultMaxScrollbackLines,
      allowRemoteResize: false,
      onOutput: (data) => _sessionController.sendRawInput(data),
      onResize: (width, height, pixelWidth, pixelHeight) {
        _sessionController.resize(width, height);
      },
    );
    _terminalController = xterm.TerminalController();
    _sessionController = TerminalSessionController(
      ptyTransport: ref.read(terminalPtyTransportProvider),
      trustVerifier: ref.read(hostTrustVerifierProvider),
      diagnostics: ref.read(diagnosticRepositoryProvider),
      redactor: ref.read(secretRedactorProvider),
      onOutputChunk: _terminal.write,
      maxScrollbackLines: TerminalSessionState.defaultMaxScrollbackLines,
    );
    _stateSub = _sessionController.states.listen((_) {
      if (mounted) {
        setState(() {});
      }
    });
    _commandFocusNode = FocusNode(onKeyEvent: _handleCommandKeyEvent);
  }

  @override
  void dispose() {
    _stateSub?.cancel();
    _commandFocusNode.dispose();
    _commandController.dispose();
    _terminalController.dispose();
    unawaited(_sessionController.dispose());
    super.dispose();
  }

  KeyEventResult _handleCommandKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    final isEnter =
        event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter;
    if (!isEnter) {
      return KeyEventResult.ignored;
    }
    final isShiftPressed = HardwareKeyboard.instance.isShiftPressed;
    if (isShiftPressed) {
      // Allow multiline TextField to insert a newline naturally.
      return KeyEventResult.ignored;
    }
    _submitCommand();
    return KeyEventResult.handled;
  }

  void _submitCommand() {
    final text = _commandController.text;
    _sessionController.sendCommand(text);
    _commandController.clear();
  }

  Future<void> _connect(Project project, Server server) async {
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

    await _sessionController.connect(
      request,
      initialWorkingDirectory: project.remotePath,
    );

    if (mounted &&
        _sessionState.disconnectReason ==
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
          await _sessionController.connect(
            request,
            initialWorkingDirectory: project.remotePath,
          );
        }
      }
    }

    if (mounted && _sessionState.hostTrustDecision != null) {
      final decision = _sessionState.hostTrustDecision!;
      _dialogInFlight = true;
      final trusted = await showHostTrustDialog(
        context: context,
        decision: decision,
      );
      _dialogInFlight = false;
      if (trusted && mounted) {
        await _sessionController.trustHostAndReconnect(
          request!,
          decision,
          initialWorkingDirectory: project.remotePath,
        );
      }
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

        final state = _sessionState;
        final (String statusLabel, AppStatusTone statusTone) =
            _statusBadgeProps(l10n, state.phase);
        final showBanner =
            state.phase == TerminalSessionPhase.connectionLost ||
            state.phase == TerminalSessionPhase.failed ||
            state.phase == TerminalSessionPhase.timedOut;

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
                onPressed: () => setState(() {
                  _fontSize = (_fontSize - 1).clamp(
                    terminalTokens.minFontSize,
                    terminalTokens.maxFontSize,
                  );
                }),
              ),
              IconButton(
                key: const Key('terminal_font_increase_button'),
                tooltip: l10n.terminalFontIncreaseTooltip,
                icon: const Icon(Icons.text_increase),
                onPressed: () => setState(() {
                  _fontSize = (_fontSize + 1).clamp(
                    terminalTokens.minFontSize,
                    terminalTokens.maxFontSize,
                  );
                }),
              ),
              if (state.isActive)
                IconButton(
                  key: const Key('terminal_disconnect_button'),
                  tooltip: l10n.terminalDisconnectAction,
                  icon: const Icon(Icons.link_off),
                  onPressed: _sessionController.disconnect,
                )
              else
                IconButton(
                  key: const Key('terminal_connect_button'),
                  tooltip: state.sessionGeneration > 0
                      ? l10n.terminalReconnectAction
                      : l10n.terminalConnectAction,
                  icon: const Icon(Icons.play_arrow),
                  onPressed: state.isConnecting
                      ? null
                      : () => _connect(target.project, target.server),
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
                                      TerminalSessionPhase.connectionLost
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
                  child: LtrBoundary(
                    key: const Key('terminal_workspace_ltr_boundary'),
                    child: Column(
                      children: <Widget>[
                        Expanded(
                          child: Container(
                            color: terminalTokens.background,
                            child: xterm.TerminalView(
                              _terminal,
                              controller: _terminalController,
                              theme: mapTerminalThemeTokens(terminalTokens),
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
                          onToggleCtrl: _sessionController.toggleCtrl,
                          onToggleAlt: _sessionController.toggleAlt,
                          onToolbarKey: _sessionController.sendToolbarKey,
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
