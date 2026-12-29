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
import '../../servers/presentation/servers_providers.dart';
import '../domain/connection_behavior.dart';
import '../domain/project.dart';
import '../domain/project_type.dart';
import 'projects_providers.dart';

/// Projects list for a specific Server (`docs/design/screens/projects.md §1`).
class ProjectsListScreen extends ConsumerStatefulWidget {
  const ProjectsListScreen({super.key, required this.serverId});

  final String serverId;

  @override
  ConsumerState<ProjectsListScreen> createState() => _ProjectsListScreenState();
}

class _ProjectsListScreenState extends ConsumerState<ProjectsListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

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
    final serverSummary = ref
        .watch(serversControllerProvider)
        .value
        ?.summaries
        .where((s) => s.server.id == widget.serverId)
        .firstOrNull;
    final asyncProjects = ref.watch(projectsForServerProvider(widget.serverId));

    return Scaffold(
      appBar: AppBar(
        title: Text(serverSummary?.server.name ?? l10n.navServers),
        actions: <Widget>[
          IconButton(
            key: const Key('projects_templates_button'),
            tooltip: l10n.templatesTitle,
            icon: const Icon(Icons.layers_outlined),
            onPressed: () => context.push(AppRoutes.templates),
          ),
          IconButton(
            key: const Key('projects_server_details_button'),
            tooltip: l10n.serverDetailsActionTooltip,
            icon: const Icon(Icons.settings_outlined),
            onPressed: () =>
                context.push(AppRoutes.serverDetailsPath(widget.serverId)),
          ),
        ],
      ),
      body: asyncProjects.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => AppEmptyState(
          icon: Icons.error_outline,
          title: l10n.projectDetailsNotFound,
          description: error.toString(),
          action: AppButton(
            label: l10n.actionRetry,
            variant: AppButtonVariant.outlined,
            onPressed: () =>
                ref.invalidate(projectsForServerProvider(widget.serverId)),
          ),
        ),
        data: (projects) {
          final filtered = ref
              .read(projectManagementServiceProvider)
              .filterProjects(projects, _searchQuery);
          return ListView(
            padding: EdgeInsetsDirectional.fromSTEB(
              spacing.screenHorizontal,
              spacing.md,
              spacing.screenHorizontal,
              spacing.xl + 56,
            ),
            children: <Widget>[
              if (serverSummary != null) ...<Widget>[
                AppSurfaceCard(
                  child: Row(
                    children: <Widget>[
                      Icon(Icons.dns_outlined, color: colors.accent),
                      SizedBox(width: spacing.sm),
                      Expanded(
                        child: LtrBoundary(
                          child: Text(
                            serverSummary.server.endpointLabel,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  fontFamily: 'monospace',
                                  color: colors.foreground,
                                ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing.md),
              ],
              TextField(
                key: const Key('projects_search_field'),
                controller: _searchController,
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: l10n.projectsSearchHint,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchQuery.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close),
                          tooltip: l10n.actionClearFilters,
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        ),
                ),
              ),
              SizedBox(height: spacing.lg),
              if (projects.isEmpty)
                AppEmptyState(
                  icon: Icons.folder_outlined,
                  title: l10n.projectsEmptyTitle,
                  description: l10n.projectsEmptyDescription,
                  action: AppButton(
                    key: const Key('projects_empty_add_button'),
                    label: l10n.projectsAddAction,
                    leadingIcon: Icons.add,
                    onPressed: () =>
                        context.push(AppRoutes.projectNewPath(widget.serverId)),
                  ),
                )
              else if (filtered.isEmpty)
                AppEmptyState(
                  icon: Icons.filter_alt_off_outlined,
                  title: l10n.projectsFilteredEmptyTitle,
                  description: l10n.projectsFilteredEmptyDescription,
                  action: AppButton(
                    label: l10n.actionClearFilters,
                    variant: AppButtonVariant.outlined,
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _searchQuery = '');
                    },
                  ),
                )
              else
                for (final project in filtered) ...<Widget>[
                  _ProjectCard(
                    project: project,
                    onTap: () => context.push(
                      AppRoutes.projectTerminalPath(
                        widget.serverId,
                        project.id,
                      ),
                    ),
                    onDetailsTap: () => context.push(
                      AppRoutes.projectDetailsPath(widget.serverId, project.id),
                    ),
                  ),
                  SizedBox(height: spacing.sm),
                ],
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('projects_add_fab'),
        onPressed: () =>
            context.push(AppRoutes.projectNewPath(widget.serverId)),
        icon: const Icon(Icons.add),
        label: Text(l10n.projectsAddAction),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.project,
    required this.onTap,
    required this.onDetailsTap,
  });

  final Project project;
  final VoidCallback onTap;
  final VoidCallback onDetailsTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final textTheme = Theme.of(context).textTheme;

    final typeLabel = switch (project.projectType) {
      ProjectType.laravel => l10n.projectTypeLaravel,
      ProjectType.node => l10n.projectTypeNode,
      ProjectType.flutter => l10n.projectTypeFlutter,
      ProjectType.custom => l10n.projectTypeCustom,
    };
    final behaviorLabel =
        project.connectionBehavior == ConnectionBehavior.autoConnect
        ? l10n.connectionBehaviorAutoConnect
        : l10n.connectionBehaviorManual;

    return AppSurfaceCard(
      key: Key('project_card_${project.id}'),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  project.name,
                  style: textTheme.titleMedium?.copyWith(
                    color: colors.foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              AppStatusBadge(
                label: l10n.serverStatusDisconnected,
                tone: AppStatusTone.neutral,
              ),
              IconButton(
                key: Key('project_details_icon_${project.id}'),
                tooltip: l10n.projectDetailsTitle,
                icon: const Icon(Icons.settings_outlined),
                onPressed: onDetailsTap,
              ),
            ],
          ),
          SizedBox(height: spacing.xxs),
          LtrBoundary(
            child: Text(
              project.remotePath,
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
                label: typeLabel,
                tone: AppStatusTone.info,
                icon: Icons.code_outlined,
              ),
              AppStatusBadge(
                label: behaviorLabel,
                tone: AppStatusTone.neutral,
                icon: Icons.bolt_outlined,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
