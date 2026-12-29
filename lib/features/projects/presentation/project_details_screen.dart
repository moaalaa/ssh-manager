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
import '../../servers/domain/server_summary.dart';
import '../../servers/presentation/servers_providers.dart';
import '../domain/connection_behavior.dart';
import '../domain/project.dart';
import '../domain/project_type.dart';
import 'projects_providers.dart';

/// Project Details, plain-text Notes, Shortcuts preview, Duplicate, and
/// Save-as-Template screen (`docs/design/screens/projects.md §3`).
class ProjectDetailsScreen extends ConsumerStatefulWidget {
  const ProjectDetailsScreen({
    super.key,
    required this.serverId,
    required this.projectId,
  });

  final String serverId;
  final String projectId;

  @override
  ConsumerState<ProjectDetailsScreen> createState() =>
      _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends ConsumerState<ProjectDetailsScreen> {
  final TextEditingController _notesController = TextEditingController();
  bool _notesInitialized = false;
  bool _isSavingNotes = false;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final textTheme = Theme.of(context).textTheme;
    final asyncDetails = ref.watch(projectDetailsProvider(widget.projectId));

    return asyncDetails.when(
      loading: () => Scaffold(
        appBar: AppBar(title: Text(l10n.projectDetailsTitle)),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(title: Text(l10n.projectDetailsTitle)),
        body: AppEmptyState(
          icon: Icons.error_outline,
          title: l10n.projectDetailsNotFound,
          description: error.toString(),
        ),
      ),
      data: (details) {
        if (details == null) {
          return Scaffold(
            appBar: AppBar(title: Text(l10n.projectDetailsTitle)),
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

        final project = details.project;
        if (!_notesInitialized) {
          _notesController.text = details.noteContent;
          _notesInitialized = true;
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(project.name),
            actions: <Widget>[
              IconButton(
                key: const Key('project_details_edit_button'),
                tooltip: l10n.actionEdit,
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => context.push(
                  AppRoutes.projectEditPath(widget.serverId, project.id),
                ),
              ),
              IconButton(
                key: const Key('project_details_delete_button'),
                tooltip: l10n.actionDelete,
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _confirmDelete(context, project),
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
                    LtrBoundary(
                      child: SelectableText(
                        project.remotePath,
                        style: textTheme.titleMedium?.copyWith(
                          fontFamily: 'monospace',
                          color: colors.foreground,
                        ),
                      ),
                    ),
                    SizedBox(height: spacing.sm),
                    Wrap(
                      spacing: spacing.xs,
                      runSpacing: spacing.xs,
                      children: <Widget>[
                        AppStatusBadge(
                          label: _typeLabel(l10n, project.projectType),
                          tone: AppStatusTone.info,
                        ),
                        AppStatusBadge(
                          label:
                              project.connectionBehavior ==
                                  ConnectionBehavior.autoConnect
                              ? l10n.connectionBehaviorAutoConnect
                              : l10n.connectionBehaviorManual,
                          tone: AppStatusTone.neutral,
                        ),
                        if (details.sshKeyName != null)
                          AppStatusBadge(
                            label: details.sshKeyName!,
                            tone: AppStatusTone.success,
                            icon: Icons.vpn_key_outlined,
                          ),
                      ],
                    ),
                    SizedBox(height: spacing.md),
                    Wrap(
                      spacing: spacing.xs,
                      runSpacing: spacing.xs,
                      children: <Widget>[
                        AppButton(
                          key: const Key('project_duplicate_button'),
                          label: l10n.projectDetailsDuplicateAction,
                          variant: AppButtonVariant.outlined,
                          leadingIcon: Icons.copy_outlined,
                          onPressed: () =>
                              _showDuplicateDialog(context, project),
                        ),
                        AppButton(
                          key: const Key('project_save_template_button'),
                          label: l10n.projectDetailsSaveTemplateAction,
                          variant: AppButtonVariant.secondary,
                          leadingIcon: Icons.layers_outlined,
                          onPressed: () =>
                              _showSaveAsTemplateDialog(context, project),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: spacing.md),
              AppSurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.projectDetailsTerminalTitle,
                      style: textTheme.titleSmall?.copyWith(
                        color: colors.foreground,
                      ),
                    ),
                    SizedBox(height: spacing.sm),
                    AppButton(
                      key: const Key('project_open_terminal_button'),
                      label: l10n.terminalOpenAction,
                      variant: AppButtonVariant.primary,
                      leadingIcon: Icons.terminal,
                      onPressed: () => context.push(
                        AppRoutes.projectTerminalPath(
                          widget.serverId,
                          project.id,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: spacing.md),
              AppSurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.projectDetailsNotesTitle,
                      style: textTheme.titleSmall?.copyWith(
                        color: colors.foreground,
                      ),
                    ),
                    SizedBox(height: spacing.xs),
                    TextField(
                      key: const Key('project_notes_field'),
                      controller: _notesController,
                      minLines: 4,
                      maxLines: 8,
                      decoration: InputDecoration(
                        hintText: l10n.projectDetailsNotesHint,
                      ),
                    ),
                    SizedBox(height: spacing.sm),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: AppButton(
                        key: const Key('project_save_notes_button'),
                        label: l10n.projectDetailsSaveNotesAction,
                        variant: AppButtonVariant.outlined,
                        isLoading: _isSavingNotes,
                        onPressed: _isSavingNotes
                            ? null
                            : () => _saveNotes(project.id),
                      ),
                    ),
                  ],
                ),
              ),
              if (details.shortcutGroups.isNotEmpty) ...<Widget>[
                SizedBox(height: spacing.md),
                for (final group in details.shortcutGroups) ...<Widget>[
                  AppSurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          group.name,
                          style: textTheme.titleSmall?.copyWith(
                            color: colors.foreground,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: spacing.xs),
                        for (final item in group.shortcuts)
                          Padding(
                            padding: EdgeInsets.only(bottom: spacing.xs),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  item.name,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colors.foreground,
                                  ),
                                ),
                                LtrBoundary(
                                  child: Text(
                                    item.command,
                                    style: textTheme.bodySmall?.copyWith(
                                      fontFamily: 'monospace',
                                      color: colors.mutedForeground,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: spacing.sm),
                ],
              ],
            ],
          ),
        );
      },
    );
  }

  Future<void> _saveNotes(String projectId) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isSavingNotes = true);
    await ref
        .read(projectManagementServiceProvider)
        .saveNote(projectId: projectId, content: _notesController.text);
    ref.invalidate(projectDetailsProvider(projectId));
    if (!mounted) {
      return;
    }
    setState(() => _isSavingNotes = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.projectDetailsNotesSaved)));
  }

  Future<void> _showDuplicateDialog(
    BuildContext context,
    Project source,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final servers =
        ref.read(serversControllerProvider).value?.summaries ??
        const <ServerSummary>[];
    if (servers.isEmpty) {
      return;
    }

    final result =
        await showDialog<({String serverId, String name, String path})>(
          context: context,
          builder: (_) =>
              _DuplicateProjectDialog(source: source, servers: servers),
        );
    if (result == null) {
      return;
    }
    await ref
        .read(projectManagementServiceProvider)
        .duplicateProject(
          sourceProjectId: source.id,
          destinationServerId: result.serverId,
          newName: result.name,
          newRemotePath: result.path,
        );
    await refreshAfterProjectChange(
      ref,
      serverId: widget.serverId,
      anotherServerId: result.serverId,
    );
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(this.context)
        .showSnackBar(SnackBar(content: Text(l10n.projectDuplicateSuccess)));
  }

  Future<void> _showSaveAsTemplateDialog(
    BuildContext context,
    Project project,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final nameController = TextEditingController(
      text: '${project.name} Template',
    );
    final savedName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.projectDetailsSaveTemplateAction),
        content: TextField(
          key: const Key('save_template_name_field'),
          controller: nameController,
          decoration: InputDecoration(labelText: l10n.templateFieldNameLabel),
        ),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          AppButton(
            key: const Key('save_template_confirm_button'),
            label: l10n.actionSave,
            onPressed: () {
              final text = nameController.text.trim();
              if (text.isNotEmpty) {
                Navigator.of(dialogContext).pop(text);
              }
            },
          ),
        ],
      ),
    );
    nameController.dispose();
    if (savedName == null) {
      return;
    }
    await ref
        .read(templatesControllerProvider.notifier)
        .saveFromProject(projectId: project.id, name: savedName);
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(this.context)
        .showSnackBar(SnackBar(content: Text(l10n.templateSavedMessage)));
  }

  Future<void> _confirmDelete(BuildContext context, Project project) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.projectDeleteConfirmTitle),
        content: Text(l10n.projectDeleteConfirmBody(project.name)),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            key: const Key('project_delete_confirm_button'),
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
    await ref.read(projectManagementServiceProvider).deleteProject(project.id);
    await refreshAfterProjectChange(ref, serverId: widget.serverId);
    if (!mounted) {
      return;
    }
    this.context.pop();
  }

  String _typeLabel(AppLocalizations l10n, ProjectType type) {
    return switch (type) {
      ProjectType.laravel => l10n.projectTypeLaravel,
      ProjectType.node => l10n.projectTypeNode,
      ProjectType.flutter => l10n.projectTypeFlutter,
      ProjectType.custom => l10n.projectTypeCustom,
    };
  }
}

class _DuplicateProjectDialog extends StatefulWidget {
  const _DuplicateProjectDialog({required this.source, required this.servers});

  final Project source;
  final List<ServerSummary> servers;

  @override
  State<_DuplicateProjectDialog> createState() =>
      _DuplicateProjectDialogState();
}

class _DuplicateProjectDialogState extends State<_DuplicateProjectDialog> {
  late String _destinationServerId;
  late final TextEditingController _nameController;
  late final TextEditingController _pathController;

  @override
  void initState() {
    super.initState();
    _destinationServerId = widget.source.serverId;
    _nameController = TextEditingController(text: '${widget.source.name} Copy');
    _pathController = TextEditingController(text: widget.source.remotePath);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _pathController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final spacing = context.spacing;

    return AlertDialog(
      title: Text(l10n.projectDuplicateDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              l10n.projectDuplicateDialogNote,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: context.colors.mutedForeground),
            ),
            SizedBox(height: spacing.md),
            DropdownButtonFormField<String>(
              key: const Key('duplicate_server_dropdown'),
              initialValue:
                  widget.servers.any((s) => s.server.id == _destinationServerId)
                  ? _destinationServerId
                  : widget.servers.first.server.id,
              decoration: InputDecoration(
                labelText: l10n.projectDuplicateDestinationServerLabel,
              ),
              items: <DropdownMenuItem<String>>[
                for (final s in widget.servers)
                  DropdownMenuItem<String>(
                    value: s.server.id,
                    child: Text(s.server.name),
                  ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _destinationServerId = value);
                }
              },
            ),
            SizedBox(height: spacing.sm),
            TextField(
              key: const Key('duplicate_name_field'),
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.projectFieldNameLabel,
              ),
            ),
            SizedBox(height: spacing.sm),
            LtrBoundary(
              child: TextField(
                key: const Key('duplicate_path_field'),
                controller: _pathController,
                decoration: InputDecoration(
                  labelText: l10n.projectFieldRemotePathLabel,
                ),
              ),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        AppButton(
          label: l10n.actionCancel,
          variant: AppButtonVariant.ghost,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          key: const Key('duplicate_confirm_button'),
          label: l10n.projectDuplicateAction,
          onPressed: () {
            final name = _nameController.text.trim();
            final path = _pathController.text.trim();
            if (name.isEmpty || path.isEmpty) {
              return;
            }
            Navigator.of(context)
                .pop((serverId: _destinationServerId, name: name, path: path));
          },
        ),
      ],
    );
  }
}
