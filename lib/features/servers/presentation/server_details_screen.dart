import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/navigation/app_routes.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_empty_state.dart';
import '../../../shared/design_system/components/app_status_badge.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../../ssh/domain/auth_method.dart';
import '../../ssh/domain/host_fingerprint.dart';
import '../../ssh_keys/presentation/ssh_keys_providers.dart';
import 'servers_providers.dart';

/// Server Details screen (`docs/design/screens/servers.md §3`).
class ServerDetailsScreen extends ConsumerStatefulWidget {
  const ServerDetailsScreen({super.key, required this.serverId});

  final String serverId;

  @override
  ConsumerState<ServerDetailsScreen> createState() =>
      _ServerDetailsScreenState();
}

class _ServerDetailsScreenState extends ConsumerState<ServerDetailsScreen> {
  HostFingerprint? _trustedHost;
  bool _loadedTrust = false;

  Future<void> _loadTrust(String host, int port) async {
    final record = await ref
        .read(hostTrustVerifierProvider)
        .getTrusted(host, port);
    if (!mounted) {
      return;
    }
    setState(() {
      _trustedHost = record;
      _loadedTrust = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final textTheme = Theme.of(context).textTheme;
    final state = ref.watch(serversControllerProvider).value;
    final summary = state?.summaries
        .where((s) => s.server.id == widget.serverId)
        .firstOrNull;

    if (summary == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.serverDetailsTitle)),
        body: AppEmptyState(
          icon: Icons.dns_outlined,
          title: l10n.serverDetailsNotFound,
          description: '',
          action: AppButton(
            label: l10n.backToServers,
            variant: AppButtonVariant.outlined,
            onPressed: () => context.go(AppRoutes.servers),
          ),
        ),
      );
    }

    final server = summary.server;
    if (!_loadedTrust) {
      _loadTrust(server.host, server.port);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(server.name),
        actions: <Widget>[
          IconButton(
            key: const Key('server_details_edit_button'),
            tooltip: l10n.actionEdit,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push(AppRoutes.serverEditPath(server.id)),
          ),
          IconButton(
            key: const Key('server_details_delete_button'),
            tooltip: l10n.actionDelete,
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _confirmDelete(context, server.id, server.name),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: spacing.screenHorizontal,
          vertical: spacing.md,
        ),
        children: <Widget>[
          AppSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.serverDetailsEndpointLabel,
                  style: textTheme.labelSmall?.copyWith(
                    color: colors.mutedForeground,
                  ),
                ),
                SizedBox(height: spacing.xxs),
                LtrBoundary(
                  child: SelectableText(
                    server.endpointLabel,
                    style: textTheme.titleMedium?.copyWith(
                      fontFamily: 'monospace',
                      color: colors.foreground,
                    ),
                  ),
                ),
                SizedBox(height: spacing.md),
                Text(
                  l10n.serverDetailsAuthLabel,
                  style: textTheme.labelSmall?.copyWith(
                    color: colors.mutedForeground,
                  ),
                ),
                SizedBox(height: spacing.xxs),
                Text(
                  server.authMethod == AuthMethod.password
                      ? l10n.authMethodPassword
                      : '${l10n.authMethodPrivateKey}'
                            '${summary.sshKeyName == null ? '' : ' (${summary.sshKeyName})'}',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.foreground,
                  ),
                ),
                if (summary.group != null) ...<Widget>[
                  SizedBox(height: spacing.md),
                  Text(
                    l10n.serverDetailsGroupLabel,
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.mutedForeground,
                    ),
                  ),
                  SizedBox(height: spacing.xxs),
                  Text(
                    summary.group!.name,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.foreground,
                    ),
                  ),
                ],
                if (summary.tags.isNotEmpty) ...<Widget>[
                  SizedBox(height: spacing.md),
                  Text(
                    l10n.serverDetailsTagsLabel,
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.mutedForeground,
                    ),
                  ),
                  SizedBox(height: spacing.xs),
                  Wrap(
                    spacing: spacing.xs,
                    runSpacing: spacing.xs,
                    children: <Widget>[
                      for (final tag in summary.tags)
                        AppStatusBadge(label: '#${tag.name}'),
                    ],
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: spacing.md),
          AppSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.serverDetailsTrustedHostTitle,
                  style: textTheme.titleSmall?.copyWith(
                    color: colors.foreground,
                  ),
                ),
                SizedBox(height: spacing.xs),
                if (_trustedHost == null)
                  Text(
                    l10n.serverDetailsNoTrustedHost,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.mutedForeground,
                    ),
                  )
                else ...<Widget>[
                  LtrBoundary(
                    child: SelectableText(
                      '${_trustedHost!.keyType}\n${_trustedHost!.fingerprint}',
                      style: textTheme.bodySmall?.copyWith(
                        fontFamily: 'monospace',
                        color: colors.foreground,
                      ),
                    ),
                  ),
                  SizedBox(height: spacing.sm),
                  AppButton(
                    key: const Key('server_revoke_trust_button'),
                    label: l10n.serverDetailsRevokeTrustAction,
                    variant: AppButtonVariant.outlined,
                    leadingIcon: Icons.gpp_maybe_outlined,
                    onPressed: () =>
                        _confirmRevokeTrust(context, server.host, server.port),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: spacing.md),
          AppSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.serverDetailsProjectsTitle,
                        style: textTheme.titleSmall?.copyWith(
                          color: colors.foreground,
                        ),
                      ),
                    ),
                    AppStatusBadge(
                      label: l10n.projectCount(summary.projectCount),
                      tone: AppStatusTone.info,
                    ),
                  ],
                ),
                SizedBox(height: spacing.sm),
                AppButton(
                  key: const Key('server_open_projects_button'),
                  label: l10n.serverOpenProjectsAction,
                  variant: AppButtonVariant.outlined,
                  leadingIcon: Icons.folder_outlined,
                  onPressed: () =>
                      context.push(AppRoutes.serverProjectsPath(server.id)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmRevokeTrust(
    BuildContext context,
    String host,
    int port,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.serverDetailsRevokeTrustConfirmTitle),
        content: Text(l10n.serverDetailsRevokeTrustConfirmBody),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.serverDetailsRevokeTrustAction,
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    await ref.read(hostTrustVerifierProvider).revokeTrust(host, port);
    if (!mounted) {
      return;
    }
    setState(() => _trustedHost = null);
  }

  Future<void> _confirmDelete(
    BuildContext context,
    String serverId,
    String serverName,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.serverDeleteConfirmTitle),
        content: Text(l10n.serverDeleteConfirmBody(serverName)),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            key: const Key('server_delete_confirm_button'),
            label: l10n.actionDelete,
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    await ref.read(serversControllerProvider.notifier).deleteServer(serverId);
    if (!mounted) {
      return;
    }
    this.context.pop();
  }
}
