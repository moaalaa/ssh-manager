import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/storage/models/ssh_key_metadata.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../../ssh_keys/presentation/ssh_keys_providers.dart';
import '../domain/connection_behavior.dart';
import '../domain/project_management_service.dart';
import '../domain/project_shortcut.dart';
import '../domain/project_template.dart';
import '../domain/project_type.dart';
import '../domain/project_validator.dart';
import 'projects_providers.dart';
import 'shortcut_groups_editor.dart';

/// Add / Edit Project screen (`docs/design/screens/projects.md §2`).
class ProjectFormScreen extends ConsumerStatefulWidget {
  const ProjectFormScreen({super.key, required this.serverId, this.projectId});

  final String serverId;
  final String? projectId;

  @override
  ConsumerState<ProjectFormScreen> createState() => _ProjectFormScreenState();
}

class _ProjectFormScreenState extends ConsumerState<ProjectFormScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _remotePathController = TextEditingController();

  ProjectType _projectType = ProjectType.laravel;
  String? _sshKeyId;
  ConnectionBehavior _connectionBehavior = ConnectionBehavior.manual;
  bool _notifyOnCommandComplete = true;
  List<ShortcutGroupDraft> _shortcutGroups = <ShortcutGroupDraft>[];
  String? _selectedTemplateId;

  bool _isLoading = false;
  bool _isSaving = false;
  Set<ProjectValidationErrorCode> _errors =
      const <ProjectValidationErrorCode>{};

  bool get _isEditing => widget.projectId != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _loadProject();
    }
  }

  Future<void> _loadProject() async {
    setState(() => _isLoading = true);
    final details = await ref
        .read(projectManagementServiceProvider)
        .getProjectDetails(widget.projectId!);
    if (!mounted) {
      return;
    }
    if (details != null) {
      _nameController.text = details.project.name;
      _remotePathController.text = details.project.remotePath;
      _projectType = details.project.projectType;
      _sshKeyId = details.project.sshKeyId;
      _connectionBehavior = details.project.connectionBehavior;
      _notifyOnCommandComplete = details.project.notifyOnCommandComplete;
      _shortcutGroups = details.shortcutGroups
          .map(
            (group) => ShortcutGroupDraft(
              id: group.id,
              name: group.name,
              items: group.shortcuts
                  .map(
                    (item) => ShortcutItemDraft(
                      id: item.id,
                      name: item.name,
                      command: item.command,
                      isFavorite: item.isFavorite,
                    ),
                  )
                  .toList(),
            ),
          )
          .toList();
    }
    setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _remotePathController.dispose();
    super.dispose();
  }

  void _applyTemplate(ProjectTemplate template) {
    setState(() {
      _selectedTemplateId = template.id;
      _projectType = template.projectType;
      _shortcutGroups = template.toDraftGroups();
    });
  }

  Future<void> _onSave() async {
    final draft = ProjectDraft(
      existingProjectId: widget.projectId,
      serverId: widget.serverId,
      name: _nameController.text,
      remotePath: _remotePathController.text,
      projectType: _projectType,
      sshKeyId: _sshKeyId,
      connectionBehavior: _connectionBehavior,
      notifyOnCommandComplete: _notifyOnCommandComplete,
      shortcutGroups: _shortcutGroups,
    );
    final validation = const ProjectValidator().validateProject(draft);
    if (!validation.isValid) {
      setState(() => _errors = validation.errors);
      return;
    }

    setState(() {
      _errors = const <ProjectValidationErrorCode>{};
      _isSaving = true;
    });

    try {
      final saved = await ref
          .read(projectManagementServiceProvider)
          .saveProject(draft);
      await refreshAfterProjectChange(
        ref,
        serverId: widget.serverId,
        projectId: saved.id,
      );
      if (!mounted) {
        return;
      }
      context.pop();
    } on ProjectValidationException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errors = error.errors;
        _isSaving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final templates =
        ref.watch(templatesControllerProvider).value ??
        BuiltInProjectTemplates.all;
    final keys =
        ref.watch(sshKeysControllerProvider).value ?? const <SshKeyMetadata>[];

    final hasShortcutErrors =
        _errors.contains(
          ProjectValidationErrorCode.shortcutGroupNameRequired,
        ) ||
        _errors.contains(ProjectValidationErrorCode.shortcutNameRequired) ||
        _errors.contains(ProjectValidationErrorCode.shortcutCommandRequired) ||
        _errors.contains(ProjectValidationErrorCode.shortcutCommandMultiline);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? l10n.projectFormEditTitle : l10n.projectFormAddTitle,
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: spacing.screenHorizontal,
                vertical: spacing.md,
              ),
              children: <Widget>[
                if (!_isEditing) ...<Widget>[
                  AppSurfaceCard(
                    child: DropdownButtonFormField<String>(
                      key: const Key('project_template_dropdown'),
                      initialValue:
                          templates.any((t) => t.id == _selectedTemplateId)
                          ? _selectedTemplateId
                          : null,
                      decoration: InputDecoration(
                        labelText: l10n.projectFieldTemplateLabel,
                      ),
                      hint: Text(l10n.projectFieldTemplateNone),
                      items: <DropdownMenuItem<String>>[
                        for (final template in templates)
                          DropdownMenuItem<String>(
                            value: template.id,
                            child: Text(template.name),
                          ),
                      ],
                      onChanged: (id) {
                        if (id == null) {
                          return;
                        }
                        final match = templates
                            .where((t) => t.id == id)
                            .firstOrNull;
                        if (match != null) {
                          _applyTemplate(match);
                        }
                      },
                    ),
                  ),
                  SizedBox(height: spacing.md),
                ],
                AppSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      TextField(
                        key: const Key('project_name_field'),
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: l10n.projectFieldNameLabel,
                          errorText: _nameError(l10n),
                        ),
                      ),
                      SizedBox(height: spacing.md),
                      LtrBoundary(
                        child: TextField(
                          key: const Key('project_remote_path_field'),
                          controller: _remotePathController,
                          decoration: InputDecoration(
                            labelText: l10n.projectFieldRemotePathLabel,
                            errorText: _pathError(l10n),
                          ),
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontFamily: 'monospace'),
                        ),
                      ),
                      SizedBox(height: spacing.md),
                      Text(
                        l10n.projectFieldTypeLabel,
                        style: Theme.of(context).textTheme.labelLarge
                            ?.copyWith(color: colors.foreground),
                      ),
                      SizedBox(height: spacing.xs),
                      Wrap(
                        spacing: spacing.xs,
                        runSpacing: spacing.xs,
                        children: <Widget>[
                          for (final type in ProjectType.values)
                            ChoiceChip(
                              key: Key('project_type_${type.value}'),
                              label: Text(_typeLabel(l10n, type)),
                              selected: _projectType == type,
                              onSelected: (_) =>
                                  setState(() => _projectType = type),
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
                      DropdownButtonFormField<String?>(
                        key: const Key('project_ssh_key_dropdown'),
                        initialValue: keys.any((k) => k.id == _sshKeyId)
                            ? _sshKeyId
                            : null,
                        decoration: InputDecoration(
                          labelText: l10n.projectFieldKeyLabel,
                        ),
                        items: <DropdownMenuItem<String?>>[
                          DropdownMenuItem<String?>(
                            value: null,
                            child: Text(l10n.projectFieldKeyNone),
                          ),
                          for (final key in keys)
                            DropdownMenuItem<String?>(
                              value: key.id,
                              child: Text(key.name),
                            ),
                        ],
                        onChanged: (value) => setState(() => _sshKeyId = value),
                      ),
                      SizedBox(height: spacing.md),
                      Text(
                        l10n.projectFieldConnectionBehaviorLabel,
                        style: Theme.of(context).textTheme.labelLarge
                            ?.copyWith(color: colors.foreground),
                      ),
                      SizedBox(height: spacing.xs),
                      Wrap(
                        spacing: spacing.xs,
                        children: <Widget>[
                          for (final behavior in ConnectionBehavior.values)
                            ChoiceChip(
                              key: Key('connection_behavior_${behavior.value}'),
                              label: Text(
                                behavior == ConnectionBehavior.autoConnect
                                    ? l10n.connectionBehaviorAutoConnect
                                    : l10n.connectionBehaviorManual,
                              ),
                              selected: _connectionBehavior == behavior,
                              onSelected: (_) => setState(
                                () => _connectionBehavior = behavior,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: spacing.sm),
                      SwitchListTile(
                        key: const Key('project_notify_switch'),
                        contentPadding: EdgeInsets.zero,
                        title: Text(l10n.projectFieldNotifyLabel),
                        subtitle: Text(l10n.projectFieldNotifySubtitle),
                        value: _notifyOnCommandComplete,
                        onChanged: (value) =>
                            setState(() => _notifyOnCommandComplete = value),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing.md),
                if (hasShortcutErrors) ...<Widget>[
                  Text(
                    l10n.projectErrorShortcutsInvalid,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: colors.destructive),
                  ),
                  SizedBox(height: spacing.xs),
                ],
                ShortcutGroupsEditor(
                  groups: _shortcutGroups,
                  onChanged: (next) => setState(() => _shortcutGroups = next),
                ),
                SizedBox(height: spacing.lg),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: AppButton(
                    key: const Key('project_save_button'),
                    label: l10n.actionSave,
                    leadingIcon: Icons.save_outlined,
                    isLoading: _isSaving,
                    onPressed: _isSaving ? null : _onSave,
                  ),
                ),
              ],
            ),
    );
  }

  String _typeLabel(AppLocalizations l10n, ProjectType type) {
    return switch (type) {
      ProjectType.laravel => l10n.projectTypeLaravel,
      ProjectType.node => l10n.projectTypeNode,
      ProjectType.flutter => l10n.projectTypeFlutter,
      ProjectType.custom => l10n.projectTypeCustom,
    };
  }

  String? _nameError(AppLocalizations l10n) {
    if (_errors.contains(ProjectValidationErrorCode.nameRequired)) {
      return l10n.projectErrorNameRequired;
    }
    if (_errors.contains(ProjectValidationErrorCode.nameTooLong)) {
      return l10n.projectErrorNameTooLong;
    }
    return null;
  }

  String? _pathError(AppLocalizations l10n) {
    if (_errors.contains(ProjectValidationErrorCode.remotePathRequired)) {
      return l10n.projectErrorRemotePathRequired;
    }
    if (_errors.contains(ProjectValidationErrorCode.remotePathInvalid)) {
      return l10n.projectErrorRemotePathInvalid;
    }
    return null;
  }
}
