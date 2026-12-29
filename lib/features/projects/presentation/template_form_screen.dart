import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../domain/project_management_service.dart';
import '../domain/project_shortcut.dart';
import '../domain/project_type.dart';
import '../domain/project_validator.dart';
import 'projects_providers.dart';
import 'shortcut_groups_editor.dart';

/// Create / Edit custom secret-free Project Template screen.
class TemplateFormScreen extends ConsumerStatefulWidget {
  const TemplateFormScreen({super.key, this.templateId});

  final String? templateId;

  @override
  ConsumerState<TemplateFormScreen> createState() => _TemplateFormScreenState();
}

class _TemplateFormScreenState extends ConsumerState<TemplateFormScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  ProjectType _projectType = ProjectType.custom;
  List<ShortcutGroupDraft> _groups = <ShortcutGroupDraft>[];

  bool _isLoading = false;
  bool _isSaving = false;
  Set<ProjectValidationErrorCode> _errors =
      const <ProjectValidationErrorCode>{};

  bool get _isEditing => widget.templateId != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _loadTemplate();
    }
  }

  Future<void> _loadTemplate() async {
    setState(() => _isLoading = true);
    final template = await ref
        .read(projectManagementServiceProvider)
        .getTemplateById(widget.templateId!);
    if (!mounted) {
      return;
    }
    if (template != null) {
      _nameController.text = template.name;
      _descriptionController.text = template.description;
      _projectType = template.projectType;
      _groups = template.toDraftGroups();
    }
    setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    final draft = TemplateDraft(
      existingTemplateId: widget.templateId,
      name: _nameController.text,
      projectType: _projectType,
      description: _descriptionController.text,
      groups: _groups,
    );
    final validation = const ProjectValidator().validateTemplate(draft);
    if (!validation.isValid) {
      setState(() => _errors = validation.errors);
      return;
    }

    setState(() {
      _errors = const <ProjectValidationErrorCode>{};
      _isSaving = true;
    });
    try {
      await ref
          .read(templatesControllerProvider.notifier)
          .saveCustomTemplate(draft);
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
    final spacing = context.spacing;
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? l10n.templateFormEditTitle : l10n.templateFormAddTitle,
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
                AppSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text(
                        l10n.templateNoSecretsNote,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: colors.mutedForeground),
                      ),
                      SizedBox(height: spacing.md),
                      TextField(
                        key: const Key('template_name_field'),
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: l10n.templateFieldNameLabel,
                          errorText:
                              _errors.contains(
                                ProjectValidationErrorCode.nameRequired,
                              )
                              ? l10n.projectErrorNameRequired
                              : null,
                        ),
                      ),
                      SizedBox(height: spacing.md),
                      TextField(
                        key: const Key('template_description_field'),
                        controller: _descriptionController,
                        decoration: InputDecoration(
                          labelText: l10n.templateFieldDescriptionLabel,
                        ),
                      ),
                      SizedBox(height: spacing.md),
                      Wrap(
                        spacing: spacing.xs,
                        runSpacing: spacing.xs,
                        children: <Widget>[
                          for (final type in ProjectType.values)
                            ChoiceChip(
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
                ShortcutGroupsEditor(
                  groups: _groups,
                  showFavoriteToggle: false,
                  onChanged: (next) => setState(() => _groups = next),
                ),
                SizedBox(height: spacing.lg),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: AppButton(
                    key: const Key('template_save_button'),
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
}
