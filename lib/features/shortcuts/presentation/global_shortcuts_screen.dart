import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_lock/presentation/app_lock_providers.dart';
import '../../ssh_keys/presentation/ssh_keys_providers.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_empty_state.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../domain/global_shortcut.dart';
import '../domain/shortcut_variable_resolver.dart';
import 'shortcuts_providers.dart';

/// Global Shortcuts Manager screen (`/shortcuts`, `docs/design/screens/shortcuts.md §2`).
class GlobalShortcutsScreen extends ConsumerWidget {
  const GlobalShortcutsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final spacing = context.spacing;
    final asyncGroups = ref.watch(globalShortcutGroupsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.globalShortcutsTitle),
        actions: <Widget>[
          IconButton(
            key: const Key('global_shortcuts_add_group_button'),
            tooltip: l10n.shortcutsAddGroupAction,
            icon: const Icon(Icons.create_new_folder_outlined),
            onPressed: () => _showGroupDialog(context, ref),
          ),
        ],
      ),
      body: asyncGroups.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => AppEmptyState(
          icon: Icons.error_outline,
          title: l10n.globalShortcutsTitle,
          description: error.toString(),
        ),
        data: (groups) {
          if (groups.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.screenHorizontal),
                child: AppEmptyState(
                  icon: Icons.bolt_outlined,
                  title: l10n.shortcutsEmptyTitle,
                  description: l10n.shortcutsEmptyDescription,
                  action: AppButton(
                    key: const Key('global_shortcuts_empty_add_group_button'),
                    label: l10n.shortcutsAddGroupAction,
                    leadingIcon: Icons.add,
                    onPressed: () => _showGroupDialog(context, ref),
                  ),
                ),
              ),
            );
          }

          return ListView(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: spacing.screenHorizontal,
              vertical: spacing.md,
            ),
            children: <Widget>[
              for (final group in groups) ...<Widget>[
                _GlobalGroupCard(
                  group: group,
                  onAddShortcut: () =>
                      _showShortcutDialog(context, ref, group: group),
                  onEditShortcut: (shortcut) => _showShortcutDialog(
                    context,
                    ref,
                    group: group,
                    existing: shortcut,
                  ),
                  onDeleteGroup: () => _confirmDeleteGroup(context, ref, group),
                  onDeleteShortcut: (shortcut) =>
                      _confirmDeleteShortcut(context, ref, shortcut),
                  onToggleFavorite: (shortcut) async {
                    await ref
                        .read(globalShortcutRepositoryProvider)
                        .setFavorite(
                          shortcut.id,
                          isFavorite: !shortcut.isFavorite,
                        );
                    ref.invalidate(globalShortcutGroupsProvider);
                  },
                ),
                SizedBox(height: spacing.md),
              ],
            ],
          );
        },
      ),
    );
  }

  Future<void> _showGroupDialog(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final nameController = TextEditingController();
    String? errorText;

    final createdName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text(l10n.shortcutsAddGroupAction),
          content: TextField(
            key: const Key('global_shortcut_group_name_field'),
            controller: nameController,
            decoration: InputDecoration(
              labelText: l10n.shortcutsGroupNameLabel,
              errorText: errorText,
            ),
          ),
          actions: <Widget>[
            AppButton(
              label: l10n.actionCancel,
              variant: AppButtonVariant.ghost,
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            AppButton(
              key: const Key('global_shortcut_group_save_button'),
              label: l10n.actionSave,
              onPressed: () {
                final name = nameController.text.trim();
                if (name.isEmpty) {
                  setDialogState(
                    () => errorText = l10n.shortcutsErrorGroupRequired,
                  );
                  return;
                }
                Navigator.of(dialogContext).pop(name);
              },
            ),
          ],
        ),
      ),
    );
    nameController.dispose();
    if (createdName == null) {
      return;
    }

    final existing =
        ref.read(globalShortcutGroupsProvider).value ??
        const <GlobalShortcutGroup>[];
    final now = ref.read(clockProvider).now().toUtc();
    await ref
        .read(globalShortcutRepositoryProvider)
        .upsertGroup(
          GlobalShortcutGroup(
            id: ref.read(idGeneratorProvider).nextId(),
            name: createdName,
            sortOrder: existing.length,
            createdAt: now,
            updatedAt: now,
          ),
        );
    ref.invalidate(globalShortcutGroupsProvider);
  }

  Future<void> _showShortcutDialog(
    BuildContext context,
    WidgetRef ref, {
    required GlobalShortcutGroup group,
    GlobalShortcut? existing,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final nameController = TextEditingController(text: existing?.name ?? '');
    final commandController = TextEditingController(
      text: existing?.command ?? '',
    );
    var isFavorite = existing?.isFavorite ?? false;
    String? nameError;
    String? commandError;

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text(
            existing == null
                ? l10n.shortcutsAddShortcutAction
                : l10n.actionEdit,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextField(
                  key: const Key('global_shortcut_name_field'),
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: l10n.shortcutsNameLabel,
                    errorText: nameError,
                  ),
                ),
                SizedBox(height: dialogContext.spacing.sm),
                LtrBoundary(
                  child: TextField(
                    key: const Key('global_shortcut_command_field'),
                    controller: commandController,
                    maxLines: 3,
                    minLines: 1,
                    style: const TextStyle(fontFamily: 'monospace'),
                    decoration: InputDecoration(
                      labelText: l10n.shortcutsCommandLabel,
                      hintText: l10n.shortcutsCommandHint('{project_path}'),
                      errorText: commandError,
                    ),
                  ),
                ),
                SizedBox(height: dialogContext.spacing.xs),
                CheckboxListTile(
                  key: const Key('global_shortcut_favorite_checkbox'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.shortcutsFavoritesSection),
                  value: isFavorite,
                  onChanged: (value) =>
                      setDialogState(() => isFavorite = value ?? false),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            AppButton(
              label: l10n.actionCancel,
              variant: AppButtonVariant.ghost,
              onPressed: () => Navigator.of(dialogContext).pop(false),
            ),
            AppButton(
              key: const Key('global_shortcut_save_button'),
              label: l10n.actionSave,
              onPressed: () {
                final name = nameController.text.trim();
                final cmdValidation =
                    ShortcutVariableResolver.validateSingleCommand(
                      commandController.text,
                    );
                setDialogState(() {
                  nameError = name.isEmpty
                      ? l10n.shortcutsErrorNameRequired
                      : null;
                  commandError = switch (cmdValidation) {
                    'empty' => l10n.shortcutsErrorCommandEmpty,
                    'multiline' => l10n.shortcutsErrorCommandMultiline,
                    _ => null,
                  };
                });
                if (nameError != null || commandError != null) {
                  return;
                }
                Navigator.of(dialogContext).pop(true);
              },
            ),
          ],
        ),
      ),
    );

    final name = nameController.text.trim();
    final command = commandController.text.trim();
    nameController.dispose();
    commandController.dispose();
    if (saved != true) {
      return;
    }

    final now = ref.read(clockProvider).now().toUtc();
    await ref
        .read(globalShortcutRepositoryProvider)
        .upsertShortcut(
          GlobalShortcut(
            id: existing?.id ?? ref.read(idGeneratorProvider).nextId(),
            groupId: group.id,
            name: name,
            command: command,
            isFavorite: isFavorite,
            sortOrder: existing?.sortOrder ?? group.shortcuts.length,
            createdAt: existing?.createdAt ?? now,
            updatedAt: now,
          ),
        );
    ref.invalidate(globalShortcutGroupsProvider);
  }

  Future<void> _confirmDeleteGroup(
    BuildContext context,
    WidgetRef ref,
    GlobalShortcutGroup group,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shortcutsDeleteGroupTitle),
        content: Text(l10n.shortcutsDeleteGroupBody(group.name)),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.actionDelete,
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(globalShortcutRepositoryProvider).deleteGroup(group.id);
      ref.invalidate(globalShortcutGroupsProvider);
    }
  }

  Future<void> _confirmDeleteShortcut(
    BuildContext context,
    WidgetRef ref,
    GlobalShortcut shortcut,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shortcutsDeleteShortcutTitle),
        content: Text(l10n.shortcutsDeleteShortcutBody(shortcut.name)),
        actions: <Widget>[
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.actionDelete,
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref
          .read(globalShortcutRepositoryProvider)
          .deleteShortcut(shortcut.id);
      ref.invalidate(globalShortcutGroupsProvider);
    }
  }
}

class _GlobalGroupCard extends StatelessWidget {
  const _GlobalGroupCard({
    required this.group,
    required this.onAddShortcut,
    required this.onEditShortcut,
    required this.onDeleteGroup,
    required this.onDeleteShortcut,
    required this.onToggleFavorite,
  });

  final GlobalShortcutGroup group;
  final VoidCallback onAddShortcut;
  final ValueChanged<GlobalShortcut> onEditShortcut;
  final VoidCallback onDeleteGroup;
  final ValueChanged<GlobalShortcut> onDeleteShortcut;
  final ValueChanged<GlobalShortcut> onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final textTheme = Theme.of(context).textTheme;

    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  group.name,
                  style: textTheme.titleMedium?.copyWith(
                    color: colors.foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                key: Key('global_group_add_shortcut_${group.id}'),
                tooltip: l10n.shortcutsAddShortcutAction,
                icon: const Icon(Icons.add),
                onPressed: onAddShortcut,
              ),
              IconButton(
                key: Key('global_group_delete_${group.id}'),
                tooltip: l10n.actionDelete,
                icon: Icon(Icons.delete_outline, color: colors.destructive),
                onPressed: onDeleteGroup,
              ),
            ],
          ),
          if (group.shortcuts.isNotEmpty) ...<Widget>[
            SizedBox(height: spacing.xs),
            for (final shortcut in group.shortcuts) ...<Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: InkWell(
                      onTap: () => onEditShortcut(shortcut),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: spacing.xs),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              shortcut.name,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colors.foreground,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            LtrBoundary(
                              child: Text(
                                shortcut.command,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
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
                  IconButton(
                    key: Key('global_shortcut_fav_${shortcut.id}'),
                    icon: Icon(
                      shortcut.isFavorite ? Icons.star : Icons.star_border,
                      color: shortcut.isFavorite
                          ? colors.warning
                          : colors.mutedForeground,
                    ),
                    onPressed: () => onToggleFavorite(shortcut),
                  ),
                  IconButton(
                    key: Key('global_shortcut_delete_${shortcut.id}'),
                    icon: const Icon(Icons.close),
                    onPressed: () => onDeleteShortcut(shortcut),
                  ),
                ],
              ),
            ],
          ],
        ],
      ),
    );
  }
}
