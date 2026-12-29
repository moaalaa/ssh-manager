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
import '../../ssh/domain/connection_status.dart';
import '../domain/server_group.dart';
import '../domain/server_summary.dart';
import '../domain/server_tag.dart';
import 'servers_providers.dart';

/// Main Servers tab screen (`docs/design/screens/servers.md §1`).
class ServersListScreen extends ConsumerStatefulWidget {
  const ServersListScreen({super.key});

  @override
  ConsumerState<ServersListScreen> createState() => _ServersListScreenState();
}

class _ServersListScreenState extends ConsumerState<ServersListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final asyncState = ref.watch(serversControllerProvider);
    final controller = ref.read(serversControllerProvider.notifier);

    return Scaffold(
      body: asyncState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => AppEmptyState(
          icon: Icons.error_outline,
          title: l10n.serverTestFailedUnknown,
          description: error.toString(),
          action: AppButton(
            label: l10n.actionRetry,
            variant: AppButtonVariant.outlined,
            onPressed: controller.refresh,
          ),
        ),
        data: (state) {
          final service = ref.read(serverManagementServiceProvider);
          final filtered = service.filterSummaries(
            state.summaries,
            query: state.searchQuery,
            groupId: state.selectedGroupId,
            tagId: state.selectedTagId,
          );
          final hasFilters =
              state.searchQuery.trim().isNotEmpty ||
              state.selectedGroupId != null ||
              state.selectedTagId != null;

          return ListView(
            padding: EdgeInsetsDirectional.fromSTEB(
              spacing.screenHorizontal,
              spacing.md,
              spacing.screenHorizontal,
              spacing.xl + 56,
            ),
            children: <Widget>[
              AppSurfaceCard(
                child: Row(
                  children: <Widget>[
                    Icon(Icons.route_outlined, color: colors.accent),
                    SizedBox(width: spacing.sm),
                    Expanded(
                      child: Text(
                        l10n.serversFlowCaption,
                        style: Theme.of(context).textTheme.labelLarge
                            ?.copyWith(color: colors.foreground),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: spacing.md),
              TextField(
                key: const Key('servers_search_field'),
                controller: _searchController,
                onChanged: controller.setSearchQuery,
                decoration: InputDecoration(
                  hintText: l10n.serversSearchHint,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: state.searchQuery.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close),
                          tooltip: l10n.actionClearFilters,
                          onPressed: () {
                            _searchController.clear();
                            controller.setSearchQuery('');
                          },
                        ),
                ),
              ),
              SizedBox(height: spacing.sm),
              Wrap(
                spacing: spacing.xs,
                runSpacing: spacing.xs,
                children: <Widget>[
                  AppButton(
                    key: const Key('servers_import_config_button'),
                    label: l10n.serversImportConfigAction,
                    variant: AppButtonVariant.outlined,
                    leadingIcon: Icons.file_open_outlined,
                    onPressed: () => context.push(AppRoutes.serverImportConfig),
                  ),
                  AppButton(
                    key: const Key('servers_key_library_button'),
                    label: l10n.settingsKeysAction,
                    variant: AppButtonVariant.outlined,
                    leadingIcon: Icons.vpn_key_outlined,
                    onPressed: () => context.push(AppRoutes.sshKeys),
                  ),
                  AppButton(
                    key: const Key('servers_manage_groups_tags_button'),
                    label: l10n.serversManageGroupsTagsAction,
                    variant: AppButtonVariant.secondary,
                    leadingIcon: Icons.label_outline,
                    onPressed: () => _showGroupsTagsSheet(context),
                  ),
                ],
              ),
              if (state.groups.isNotEmpty || state.tags.isNotEmpty) ...<Widget>[
                SizedBox(height: spacing.sm),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: <Widget>[
                      for (final group in state.groups) ...<Widget>[
                        FilterChip(
                          key: Key('group_filter_${group.id}'),
                          label: Text(group.name),
                          selected: state.selectedGroupId == group.id,
                          onSelected: (_) =>
                              controller.toggleGroupFilter(group.id),
                        ),
                        SizedBox(width: spacing.xs),
                      ],
                      for (final tag in state.tags) ...<Widget>[
                        FilterChip(
                          key: Key('tag_filter_${tag.id}'),
                          label: Text('#${tag.name}'),
                          selected: state.selectedTagId == tag.id,
                          onSelected: (_) => controller.toggleTagFilter(tag.id),
                        ),
                        SizedBox(width: spacing.xs),
                      ],
                    ],
                  ),
                ),
              ],
              SizedBox(height: spacing.lg),
              if (state.summaries.isEmpty)
                AppEmptyState(
                  icon: Icons.dns_outlined,
                  title: l10n.serversEmptyTitleV2,
                  description: l10n.serversEmptyDescriptionV2,
                  action: AppButton(
                    key: const Key('servers_empty_add_button'),
                    label: l10n.serversAddAction,
                    leadingIcon: Icons.add,
                    onPressed: () => context.push(AppRoutes.serverNew),
                  ),
                )
              else if (filtered.isEmpty && hasFilters)
                AppEmptyState(
                  icon: Icons.filter_alt_off_outlined,
                  title: l10n.serversFilteredEmptyTitle,
                  description: l10n.serversFilteredEmptyDescription,
                  action: AppButton(
                    label: l10n.actionClearFilters,
                    variant: AppButtonVariant.outlined,
                    onPressed: () {
                      _searchController.clear();
                      controller.clearFilters();
                    },
                  ),
                )
              else
                for (final summary in filtered) ...<Widget>[
                  _ServerCard(
                    summary: summary,
                    onTap: () => context.push(
                      AppRoutes.serverProjectsPath(summary.server.id),
                    ),
                    onDetailsTap: () => context.push(
                      AppRoutes.serverDetailsPath(summary.server.id),
                    ),
                  ),
                  SizedBox(height: spacing.sm),
                ],
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('servers_add_fab'),
        onPressed: () => context.push(AppRoutes.serverNew),
        icon: const Icon(Icons.add),
        label: Text(l10n.serversAddAction),
      ),
    );
  }

  Future<void> _showGroupsTagsSheet(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _GroupsAndTagsSheet(),
    );
  }
}

class _ServerCard extends StatelessWidget {
  const _ServerCard({
    required this.summary,
    required this.onTap,
    required this.onDetailsTap,
  });

  final ServerSummary summary;
  final VoidCallback onTap;
  final VoidCallback onDetailsTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final textTheme = Theme.of(context).textTheme;

    final (
      String statusLabel,
      AppStatusTone statusTone,
    ) = switch (summary.connectionStatus) {
      ConnectionStatus.disconnected => (
        l10n.serverStatusDisconnected,
        AppStatusTone.neutral,
      ),
      ConnectionStatus.connecting => (
        l10n.serverStatusConnecting,
        AppStatusTone.info,
      ),
      ConnectionStatus.connected => (
        l10n.serverStatusConnected,
        AppStatusTone.success,
      ),
      ConnectionStatus.reconnecting => (
        l10n.serverStatusReconnecting,
        AppStatusTone.warning,
      ),
      ConnectionStatus.failed => (
        l10n.serverStatusFailed,
        AppStatusTone.destructive,
      ),
    };

    return AppSurfaceCard(
      key: Key('server_card_${summary.server.id}'),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  summary.server.name,
                  style: textTheme.titleMedium?.copyWith(
                    color: colors.foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: spacing.xs),
              AppStatusBadge(label: statusLabel, tone: statusTone),
              IconButton(
                key: Key('server_details_icon_${summary.server.id}'),
                tooltip: l10n.serverDetailsActionTooltip,
                icon: const Icon(Icons.settings_outlined),
                onPressed: onDetailsTap,
              ),
            ],
          ),
          SizedBox(height: spacing.xxs),
          LtrBoundary(
            child: Text(
              summary.server.endpointLabel,
              style: textTheme.bodySmall?.copyWith(
                fontFamily: 'monospace',
                color: colors.mutedForeground,
              ),
            ),
          ),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.xs,
            runSpacing: spacing.xxs,
            children: <Widget>[
              AppStatusBadge(
                label: l10n.projectCount(summary.projectCount),
                tone: AppStatusTone.info,
                icon: Icons.folder_outlined,
              ),
              if (summary.group != null)
                AppStatusBadge(
                  label: summary.group!.name,
                  tone: AppStatusTone.neutral,
                  icon: Icons.workspaces_outlined,
                ),
              for (final tag in summary.tags)
                AppStatusBadge(
                  label: '#${tag.name}',
                  tone: AppStatusTone.neutral,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GroupsAndTagsSheet extends ConsumerStatefulWidget {
  const _GroupsAndTagsSheet();

  @override
  ConsumerState<_GroupsAndTagsSheet> createState() =>
      _GroupsAndTagsSheetState();
}

class _GroupsAndTagsSheetState extends ConsumerState<_GroupsAndTagsSheet> {
  final TextEditingController _groupController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();

  @override
  void dispose() {
    _groupController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final state = ref.watch(serversControllerProvider).value;
    final controller = ref.read(serversControllerProvider.notifier);
    final groups = state?.groups ?? const <ServerGroup>[];
    final tags = state?.tags ?? const <ServerTag>[];

    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          spacing.screenHorizontal,
          spacing.lg,
          spacing.screenHorizontal,
          MediaQuery.viewInsetsOf(context).bottom + spacing.lg,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.groupsTagsSheetTitle,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: colors.foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: spacing.md),
              Text(
                l10n.groupsSectionTitle,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(color: colors.foreground),
              ),
              SizedBox(height: spacing.xxs),
              Text(
                l10n.groupDeleteConfirmNote,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: colors.mutedForeground),
              ),
              SizedBox(height: spacing.xs),
              Row(
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      key: const Key('new_group_name_field'),
                      controller: _groupController,
                      decoration: InputDecoration(hintText: l10n.groupNameHint),
                    ),
                  ),
                  SizedBox(width: spacing.xs),
                  AppButton(
                    key: const Key('add_group_button'),
                    label: l10n.actionAdd,
                    onPressed: () async {
                      final text = _groupController.text.trim();
                      if (text.isEmpty) {
                        return;
                      }
                      await controller.saveGroup(name: text);
                      _groupController.clear();
                    },
                  ),
                ],
              ),
              SizedBox(height: spacing.xs),
              Wrap(
                spacing: spacing.xs,
                runSpacing: spacing.xs,
                children: <Widget>[
                  for (final group in groups)
                    InputChip(
                      label: Text(group.name),
                      onDeleted: () => controller.deleteGroup(group.id),
                    ),
                ],
              ),
              SizedBox(height: spacing.lg),
              Text(
                l10n.tagsSectionTitle,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(color: colors.foreground),
              ),
              SizedBox(height: spacing.xs),
              Row(
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      key: const Key('new_tag_name_field'),
                      controller: _tagController,
                      decoration: InputDecoration(hintText: l10n.tagNameHint),
                    ),
                  ),
                  SizedBox(width: spacing.xs),
                  AppButton(
                    key: const Key('add_tag_button'),
                    label: l10n.actionAdd,
                    onPressed: () async {
                      final text = _tagController.text.trim();
                      if (text.isEmpty) {
                        return;
                      }
                      await controller.saveTag(name: text);
                      _tagController.clear();
                    },
                  ),
                ],
              ),
              SizedBox(height: spacing.xs),
              Wrap(
                spacing: spacing.xs,
                runSpacing: spacing.xs,
                children: <Widget>[
                  for (final tag in tags)
                    InputChip(
                      label: Text('#${tag.name}'),
                      onDeleted: () => controller.deleteTag(tag.id),
                    ),
                ],
              ),
              SizedBox(height: spacing.md),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: AppButton(
                  label: l10n.actionClose,
                  variant: AppButtonVariant.ghost,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
