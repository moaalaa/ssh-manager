import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/bootstrap/app_preferences_providers.dart';
import '../../../app/navigation/app_routes.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_empty_state.dart';
import '../../../shared/design_system/components/app_status_badge.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../../ssh/domain/connection_status.dart';
import '../domain/active_session_entry.dart';
import 'sessions_providers.dart';

/// Global Active Sessions screen (`docs/design/screens/sessions.md §1`).
class ActiveSessionsScreen extends ConsumerWidget {
  const ActiveSessionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final maxSessions =
        ref.watch(appPreferencesControllerProvider).value?.maxActiveSessions ??
        AppPreferences.defaultMaxActiveSessions;
    final sessions =
        ref.watch(activeSessionsStreamProvider).value ??
        ref.read(sessionRegistryProvider).activeSessions;

    return ListView(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: spacing.screenHorizontal,
        vertical: spacing.md,
      ),
      children: <Widget>[
        AppSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      l10n.activeSessionCount(sessions.length),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colors.foreground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  AppStatusBadge(
                    key: const Key('active_sessions_limit_badge'),
                    label: '${sessions.length} / $maxSessions',
                    tone: sessions.length >= maxSessions
                        ? AppStatusTone.warning
                        : AppStatusTone.info,
                  ),
                ],
              ),
              SizedBox(height: spacing.xxs),
              Text(
                l10n.backgroundLimitationNote,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: colors.mutedForeground),
              ),
            ],
          ),
        ),
        SizedBox(height: spacing.lg),
        if (sessions.isEmpty)
          AppEmptyState(
            icon: Icons.terminal_outlined,
            title: l10n.sessionsEmptyTitle,
            description: l10n.sessionsEmptyDescription,
          )
        else
          for (final entry in sessions) ...<Widget>[
            _ActiveSessionCard(
              entry: entry,
              onOpen: () => context.push(
                AppRoutes.projectTerminalPath(
                  entry.serverId,
                  entry.projectId,
                  tabId: entry.tabId,
                ),
              ),
              onDisconnect: () => ref
                  .read(sessionRegistryProvider)
                  .disconnectSession(entry.tabId),
            ),
            SizedBox(height: spacing.sm),
          ],
      ],
    );
  }
}

class _ActiveSessionCard extends StatelessWidget {
  const _ActiveSessionCard({
    required this.entry,
    required this.onOpen,
    required this.onDisconnect,
  });

  final ActiveSessionEntry entry;
  final VoidCallback onOpen;
  final VoidCallback onDisconnect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final textTheme = Theme.of(context).textTheme;

    final (
      String statusLabel,
      AppStatusTone statusTone,
    ) = entry.isRunningCommand
        ? (l10n.terminalStatusRunning, AppStatusTone.info)
        : switch (entry.connectionStatus) {
            ConnectionStatus.connected => (
              l10n.serverStatusConnected,
              AppStatusTone.success,
            ),
            ConnectionStatus.connecting => (
              l10n.serverStatusConnecting,
              AppStatusTone.info,
            ),
            ConnectionStatus.reconnecting => (
              l10n.serverStatusReconnecting,
              AppStatusTone.warning,
            ),
            ConnectionStatus.failed => (
              l10n.serverStatusFailed,
              AppStatusTone.destructive,
            ),
            ConnectionStatus.disconnected => (
              l10n.serverStatusDisconnected,
              AppStatusTone.neutral,
            ),
          };

    return AppSurfaceCard(
      key: Key('active_session_card_${entry.tabId}'),
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${entry.projectName} · ${entry.tabName}',
                  style: textTheme.titleMedium?.copyWith(
                    color: colors.foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              AppStatusBadge(label: statusLabel, tone: statusTone),
            ],
          ),
          SizedBox(height: spacing.xxs),
          Text(
            entry.serverName,
            style: textTheme.bodySmall?.copyWith(color: colors.mutedForeground),
          ),
          SizedBox(height: spacing.xxs),
          LtrBoundary(
            child: Text(
              entry.currentPath,
              style: textTheme.bodySmall?.copyWith(
                fontFamily: 'monospace',
                color: colors.mutedForeground,
              ),
            ),
          ),
          SizedBox(height: spacing.sm),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: AppButton(
              key: Key('active_session_disconnect_${entry.tabId}'),
              label: l10n.terminalDisconnectAction,
              variant: AppButtonVariant.outlined,
              leadingIcon: Icons.link_off,
              onPressed: onDisconnect,
            ),
          ),
        ],
      ),
    );
  }
}
