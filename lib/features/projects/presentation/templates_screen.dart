import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/navigation/app_routes.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_status_badge.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../domain/project_template.dart';
import 'projects_providers.dart';

/// Built-in and Custom secret-free Project Templates browser
/// (`docs/design/screens/projects.md §5`).
class TemplatesScreen extends ConsumerWidget {
  const TemplatesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final asyncTemplates = ref.watch(templatesControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.templatesTitle)),
      body: asyncTemplates.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text(error.toString())),
        data: (templates) {
          final builtIn = templates.where((t) => t.isBuiltIn).toList();
          final custom = templates.where((t) => !t.isBuiltIn).toList();

          return ListView(
            padding: EdgeInsetsDirectional.fromSTEB(
              spacing.screenHorizontal,
              spacing.md,
              spacing.screenHorizontal,
              spacing.xl + 56,
            ),
            children: <Widget>[
              Text(
                l10n.templatesBuiltInSection,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: colors.foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: spacing.xs),
              for (final template in builtIn) ...<Widget>[
                _TemplateCard(template: template),
                SizedBox(height: spacing.sm),
              ],
              SizedBox(height: spacing.md),
              Text(
                l10n.templatesCustomSection,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: colors.foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: spacing.xs),
              if (custom.isEmpty)
                AppSurfaceCard(
                  child: Text(
                    l10n.templatesCustomEmpty,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: colors.mutedForeground),
                  ),
                )
              else
                for (final template in custom) ...<Widget>[
                  _TemplateCard(
                    template: template,
                    onEdit: () =>
                        context.push(AppRoutes.templateEditPath(template.id)),
                    onDelete: () => _confirmDelete(context, ref, template),
                  ),
                  SizedBox(height: spacing.sm),
                ],
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('templates_add_fab'),
        onPressed: () => context.push(AppRoutes.templateNew),
        icon: const Icon(Icons.add),
        label: Text(l10n.templatesAddAction),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    ProjectTemplate template,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.templateDeleteConfirmTitle),
        content: Text(l10n.templateDeleteConfirmBody(template.name)),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            key: const Key('template_delete_confirm_button'),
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
    await ref
        .read(templatesControllerProvider.notifier)
        .deleteCustomTemplate(template.id);
  }
}

class _TemplateCard extends StatelessWidget {
  const _TemplateCard({required this.template, this.onEdit, this.onDelete});

  final ProjectTemplate template;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final textTheme = Theme.of(context).textTheme;

    final commandCount = template.groups.fold<int>(
      0,
      (sum, group) => sum + group.items.length,
    );

    return AppSurfaceCard(
      key: Key('template_card_${template.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  template.name,
                  style: textTheme.titleMedium?.copyWith(
                    color: colors.foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              AppStatusBadge(
                label: template.isBuiltIn
                    ? l10n.templatesBuiltInBadge
                    : l10n.templatesCustomBadge,
                tone: template.isBuiltIn
                    ? AppStatusTone.info
                    : AppStatusTone.neutral,
              ),
            ],
          ),
          if (template.description.isNotEmpty) ...<Widget>[
            SizedBox(height: spacing.xxs),
            Text(
              template.description,
              style: textTheme.bodySmall?.copyWith(
                color: colors.mutedForeground,
              ),
            ),
          ],
          SizedBox(height: spacing.xs),
          Wrap(
            spacing: spacing.xs,
            runSpacing: spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              AppStatusBadge(
                label: '${template.groups.length} / $commandCount',
                tone: AppStatusTone.neutral,
                icon: Icons.terminal_outlined,
              ),
              if (onEdit != null)
                AppButton(
                  key: Key('template_edit_${template.id}'),
                  label: l10n.actionEdit,
                  variant: AppButtonVariant.outlined,
                  onPressed: onEdit,
                ),
              if (onDelete != null)
                AppButton(
                  key: Key('template_delete_${template.id}'),
                  label: l10n.actionDelete,
                  variant: AppButtonVariant.ghost,
                  onPressed: onDelete,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
