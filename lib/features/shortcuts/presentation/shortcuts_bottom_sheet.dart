import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_empty_state.dart';
import '../../../shared/design_system/components/app_status_badge.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../../projects/domain/project_shortcut.dart';
import '../../projects/domain/shortcut_insertion_contract.dart';
import '../domain/global_shortcut.dart';
import '../domain/shortcut_variable_resolver.dart';
import 'shortcuts_providers.dart';

/// Closed-by-default modal bottom sheet showing Favorite, Project, and Global
/// single-command shortcuts inside `ProjectTerminalScreen` (§4.2).
///
/// Always resolves variables into an insert-only [ShortcutInsertionRequest]
/// (`autoExecute: false`) and NEVER executes commands automatically.
Future<ShortcutInsertionRequest?> showShortcutsBottomSheet({
  required BuildContext context,
  required String projectId,
  required ShortcutVariableContext variableContext,
  required VoidCallback onManageGlobal,
}) {
  return showModalBottomSheet<ShortcutInsertionRequest>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) => _ShortcutsBottomSheetContent(
      projectId: projectId,
      variableContext: variableContext,
      onManageGlobal: () {
        Navigator.of(sheetContext).pop();
        onManageGlobal();
      },
    ),
  );
}

class _ShortcutDisplayItem {
  const _ShortcutDisplayItem({
    required this.id,
    required this.name,
    required this.command,
    required this.isFavorite,
    required this.isGlobal,
  });

  final String id;
  final String name;
  final String command;
  final bool isFavorite;
  final bool isGlobal;
}

class _ShortcutsBottomSheetContent extends ConsumerWidget {
  const _ShortcutsBottomSheetContent({
    required this.projectId,
    required this.variableContext,
    required this.onManageGlobal,
  });

  final String projectId;
  final ShortcutVariableContext variableContext;
  final VoidCallback onManageGlobal;

  Future<void> _selectShortcut(
    BuildContext context,
    _ShortcutDisplayItem item,
  ) async {
    final customVars = ShortcutVariableResolver.extractCustomVariables(
      item.command,
    );
    var customValues = const <String, String>{};
    if (customVars.isNotEmpty) {
      final entered = await _promptCustomVariables(context, customVars);
      if (entered == null || !context.mounted) {
        return;
      }
      customValues = entered;
    }

    final request = ShortcutVariableResolver.resolve(
      command: item.command,
      context: variableContext,
      customValues: customValues,
    );
    if (context.mounted) {
      Navigator.of(context).pop(request);
    }
  }

  Future<Map<String, String>?> _promptCustomVariables(
    BuildContext context,
    List<String> variables,
  ) {
    return showDialog<Map<String, String>>(
      context: context,
      builder: (_) => _CustomVariablesDialog(variables: variables),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final spacing = context.spacing;
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    final asyncProjectGroups = ref.watch(
      projectShortcutGroupsProvider(projectId),
    );
    final asyncGlobalGroups = ref.watch(globalShortcutGroupsProvider);

    final projectGroups =
        asyncProjectGroups.value ?? const <ProjectShortcutGroup>[];
    final globalGroups =
        asyncGlobalGroups.value ?? const <GlobalShortcutGroup>[];
    final isLoading =
        asyncProjectGroups.isLoading || asyncGlobalGroups.isLoading;

    final favorites = <_ShortcutDisplayItem>[
      for (final g in projectGroups)
        for (final s in g.shortcuts)
          if (s.isFavorite)
            _ShortcutDisplayItem(
              id: s.id,
              name: s.name,
              command: s.command,
              isFavorite: true,
              isGlobal: false,
            ),
      for (final g in globalGroups)
        for (final s in g.shortcuts)
          if (s.isFavorite)
            _ShortcutDisplayItem(
              id: s.id,
              name: s.name,
              command: s.command,
              isFavorite: true,
              isGlobal: true,
            ),
    ];

    final hasAny =
        projectGroups.any((g) => g.shortcuts.isNotEmpty) ||
        globalGroups.any((g) => g.shortcuts.isNotEmpty);

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.72,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: spacing.screenHorizontal,
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      l10n.shortcutsTitle,
                      style: textTheme.titleLarge?.copyWith(
                        color: colors.foreground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  AppButton(
                    key: const Key('shortcuts_sheet_manage_global_button'),
                    label: l10n.shortcutsManageGlobalAction,
                    variant: AppButtonVariant.ghost,
                    onPressed: onManageGlobal,
                  ),
                ],
              ),
            ),
            SizedBox(height: spacing.xs),
            if (isLoading && !hasAny)
              const Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              )
            else if (!hasAny)
              Padding(
                padding: EdgeInsets.all(spacing.screenHorizontal),
                child: AppEmptyState(
                  icon: Icons.bolt_outlined,
                  title: l10n.shortcutsEmptyTitle,
                  description: l10n.shortcutsEmptyDescription,
                ),
              )
            else
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: EdgeInsetsDirectional.fromSTEB(
                    spacing.screenHorizontal,
                    spacing.xs,
                    spacing.screenHorizontal,
                    spacing.lg,
                  ),
                  children: <Widget>[
                    if (favorites.isNotEmpty) ...<Widget>[
                      _SectionHeading(label: l10n.shortcutsFavoritesSection),
                      for (final item in favorites)
                        _ShortcutRow(
                          key: Key('shortcut_fav_item_${item.id}'),
                          item: item,
                          onTap: () => _selectShortcut(context, item),
                        ),
                      SizedBox(height: spacing.md),
                    ],
                    if (projectGroups.any((g) => g.shortcuts.isNotEmpty)) ...[
                      _SectionHeading(label: l10n.shortcutsProjectSection),
                      for (final group in projectGroups)
                        if (group.shortcuts.isNotEmpty) ...<Widget>[
                          Padding(
                            padding: EdgeInsets.only(top: spacing.xs),
                            child: Text(
                              group.name,
                              style: textTheme.labelMedium?.copyWith(
                                color: colors.mutedForeground,
                              ),
                            ),
                          ),
                          for (final s in group.shortcuts)
                            _ShortcutRow(
                              key: Key('shortcut_item_${s.id}'),
                              item: _ShortcutDisplayItem(
                                id: s.id,
                                name: s.name,
                                command: s.command,
                                isFavorite: s.isFavorite,
                                isGlobal: false,
                              ),
                              onTap: () => _selectShortcut(
                                context,
                                _ShortcutDisplayItem(
                                  id: s.id,
                                  name: s.name,
                                  command: s.command,
                                  isFavorite: s.isFavorite,
                                  isGlobal: false,
                                ),
                              ),
                            ),
                        ],
                      SizedBox(height: spacing.md),
                    ],
                    if (globalGroups.any((g) => g.shortcuts.isNotEmpty)) ...[
                      _SectionHeading(label: l10n.shortcutsGlobalSection),
                      for (final group in globalGroups)
                        if (group.shortcuts.isNotEmpty) ...<Widget>[
                          Padding(
                            padding: EdgeInsets.only(top: spacing.xs),
                            child: Text(
                              group.name,
                              style: textTheme.labelMedium?.copyWith(
                                color: colors.mutedForeground,
                              ),
                            ),
                          ),
                          for (final s in group.shortcuts)
                            _ShortcutRow(
                              key: Key('shortcut_global_item_${s.id}'),
                              item: _ShortcutDisplayItem(
                                id: s.id,
                                name: s.name,
                                command: s.command,
                                isFavorite: s.isFavorite,
                                isGlobal: true,
                              ),
                              onTap: () => _selectShortcut(
                                context,
                                _ShortcutDisplayItem(
                                  id: s.id,
                                  name: s.name,
                                  command: s.command,
                                  isFavorite: s.isFavorite,
                                  isGlobal: true,
                                ),
                              ),
                            ),
                        ],
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CustomVariablesDialog extends StatefulWidget {
  const _CustomVariablesDialog({required this.variables});

  final List<String> variables;

  @override
  State<_CustomVariablesDialog> createState() => _CustomVariablesDialogState();
}

class _CustomVariablesDialogState extends State<_CustomVariablesDialog> {
  late final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{
        for (final name in widget.variables) name: TextEditingController(),
      };
  final Map<String, String?> _errors = <String, String?>{};

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.shortcutsCustomVarsTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              l10n.shortcutsCustomVarsDescription,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: context.colors.mutedForeground),
            ),
            SizedBox(height: context.spacing.sm),
            for (final name in widget.variables) ...<Widget>[
              LtrBoundary(
                child: TextField(
                  key: Key('shortcut_var_field_$name'),
                  controller: _controllers[name],
                  decoration: InputDecoration(
                    labelText: '{$name}',
                    errorText: _errors[name],
                  ),
                ),
              ),
              SizedBox(height: context.spacing.xs),
            ],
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
          key: const Key('shortcut_vars_insert_button'),
          label: l10n.shortcutsInsertAction,
          onPressed: () {
            var valid = true;
            final nextValues = <String, String>{};
            setState(() {
              for (final name in widget.variables) {
                final raw = _controllers[name]!.text;
                final issue = ShortcutVariableResolver.validateCustomValue(
                  name,
                  raw,
                );
                if (issue != null) {
                  valid = false;
                  _errors[name] = l10n.shortcutsCustomVarRequired;
                } else {
                  _errors[name] = null;
                  nextValues[name] = raw;
                }
              }
            });
            if (valid) {
              Navigator.of(context).pop(nextValues);
            }
          },
        ),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.xxs),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: context.colors.foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _ShortcutRow extends StatelessWidget {
  const _ShortcutRow({super.key, required this.item, required this.onTap});

  final _ShortcutDisplayItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final radii = context.radii;

    return Padding(
      padding: EdgeInsets.only(top: spacing.xxs),
      child: Material(
        color: colors.elevatedSurface,
        borderRadius: BorderRadius.circular(radii.control),
        child: InkWell(
          borderRadius: BorderRadius.circular(radii.control),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: spacing.sm,
              vertical: spacing.xs,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    if (item.isFavorite) ...<Widget>[
                      Icon(Icons.star, size: 14, color: colors.warning),
                      const SizedBox(width: 4),
                    ],
                    Expanded(
                      child: Text(
                        item.name,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.foreground,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    if (item.isGlobal)
                      AppStatusBadge(
                        label: l10n.terminalGlobalBadge,
                        tone: AppStatusTone.info,
                      ),
                  ],
                ),
                SizedBox(height: spacing.xxs),
                LtrBoundary(
                  child: Text(
                    item.command,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: colors.mutedForeground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
