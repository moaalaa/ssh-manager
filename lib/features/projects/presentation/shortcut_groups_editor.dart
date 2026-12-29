import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/components/ltr_boundary.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../domain/project_shortcut.dart';

/// Shared editable & reorderable Shortcut Groups / Commands editor used by
/// both Project Form and Custom Template Form.
class ShortcutGroupsEditor extends StatelessWidget {
  const ShortcutGroupsEditor({
    super.key,
    required this.groups,
    required this.onChanged,
    this.showFavoriteToggle = true,
  });

  final List<ShortcutGroupDraft> groups;
  final ValueChanged<List<ShortcutGroupDraft>> onChanged;
  final bool showFavoriteToggle;

  void _emit(List<ShortcutGroupDraft> next) => onChanged(next);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.shortcutsEditorTitle,
          style: Theme.of(context).textTheme.titleSmall
              ?.copyWith(color: colors.foreground, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: spacing.xxs),
        Text(
          l10n.shortcutsEditorHint,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: colors.mutedForeground),
        ),
        SizedBox(height: spacing.sm),
        for (var gIndex = 0; gIndex < groups.length; gIndex++) ...<Widget>[
          _GroupCard(
            key: ValueKey<String>(
              'shortcut_group_${groups[gIndex].id ?? gIndex}',
            ),
            groupIndex: gIndex,
            groupCount: groups.length,
            group: groups[gIndex],
            showFavoriteToggle: showFavoriteToggle,
            onGroupChanged: (updated) {
              final next = List<ShortcutGroupDraft>.of(groups);
              next[gIndex] = updated;
              _emit(next);
            },
            onMoveGroupUp: gIndex == 0
                ? null
                : () {
                    final next = List<ShortcutGroupDraft>.of(groups);
                    final moved = next.removeAt(gIndex);
                    next.insert(gIndex - 1, moved);
                    _emit(next);
                  },
            onMoveGroupDown: gIndex == groups.length - 1
                ? null
                : () {
                    final next = List<ShortcutGroupDraft>.of(groups);
                    final moved = next.removeAt(gIndex);
                    next.insert(gIndex + 1, moved);
                    _emit(next);
                  },
            onRemoveGroup: () {
              final next = List<ShortcutGroupDraft>.of(groups);
              next.removeAt(gIndex);
              _emit(next);
            },
          ),
          SizedBox(height: spacing.sm),
        ],
        AppButton(
          key: const Key('shortcut_add_group_button'),
          label: l10n.shortcutAddGroupAction,
          variant: AppButtonVariant.outlined,
          leadingIcon: Icons.create_new_folder_outlined,
          onPressed: () {
            final next = List<ShortcutGroupDraft>.of(groups)
              ..add(const ShortcutGroupDraft(name: ''));
            _emit(next);
          },
        ),
      ],
    );
  }
}

class _GroupCard extends StatelessWidget {
  const _GroupCard({
    super.key,
    required this.groupIndex,
    required this.groupCount,
    required this.group,
    required this.showFavoriteToggle,
    required this.onGroupChanged,
    this.onMoveGroupUp,
    this.onMoveGroupDown,
    required this.onRemoveGroup,
  });

  final int groupIndex;
  final int groupCount;
  final ShortcutGroupDraft group;
  final bool showFavoriteToggle;
  final ValueChanged<ShortcutGroupDraft> onGroupChanged;
  final VoidCallback? onMoveGroupUp;
  final VoidCallback? onMoveGroupDown;
  final VoidCallback onRemoveGroup;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final spacing = context.spacing;

    return AppSurfaceCard(
      elevated: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: TextFormField(
                  key: Key('shortcut_group_name_$groupIndex'),
                  initialValue: group.name,
                  decoration: InputDecoration(
                    labelText: l10n.shortcutGroupNameLabel,
                  ),
                  onChanged: (value) =>
                      onGroupChanged(group.copyWith(name: value)),
                ),
              ),
              IconButton(
                tooltip: l10n.shortcutMoveUpTooltip,
                icon: const Icon(Icons.arrow_upward),
                onPressed: onMoveGroupUp,
              ),
              IconButton(
                tooltip: l10n.shortcutMoveDownTooltip,
                icon: const Icon(Icons.arrow_downward),
                onPressed: onMoveGroupDown,
              ),
              IconButton(
                tooltip: l10n.actionDelete,
                icon: const Icon(Icons.delete_outline),
                onPressed: onRemoveGroup,
              ),
            ],
          ),
          SizedBox(height: spacing.sm),
          for (
            var iIndex = 0;
            iIndex < group.items.length;
            iIndex++
          ) ...<Widget>[
            _ShortcutItemRow(
              key: ValueKey<String>(
                'shortcut_item_${groupIndex}_${group.items[iIndex].id ?? iIndex}',
              ),
              groupIndex: groupIndex,
              itemIndex: iIndex,
              item: group.items[iIndex],
              showFavoriteToggle: showFavoriteToggle,
              onChanged: (updated) {
                final nextItems = List<ShortcutItemDraft>.of(group.items);
                nextItems[iIndex] = updated;
                onGroupChanged(group.copyWith(items: nextItems));
              },
              onMoveUp: iIndex == 0
                  ? null
                  : () {
                      final nextItems = List<ShortcutItemDraft>.of(group.items);
                      final moved = nextItems.removeAt(iIndex);
                      nextItems.insert(iIndex - 1, moved);
                      onGroupChanged(group.copyWith(items: nextItems));
                    },
              onMoveDown: iIndex == group.items.length - 1
                  ? null
                  : () {
                      final nextItems = List<ShortcutItemDraft>.of(group.items);
                      final moved = nextItems.removeAt(iIndex);
                      nextItems.insert(iIndex + 1, moved);
                      onGroupChanged(group.copyWith(items: nextItems));
                    },
              onRemove: () {
                final nextItems = List<ShortcutItemDraft>.of(group.items);
                nextItems.removeAt(iIndex);
                onGroupChanged(group.copyWith(items: nextItems));
              },
            ),
            SizedBox(height: spacing.sm),
          ],
          AppButton(
            key: Key('shortcut_add_item_$groupIndex'),
            label: l10n.shortcutAddItemAction,
            variant: AppButtonVariant.ghost,
            leadingIcon: Icons.add,
            onPressed: () {
              final nextItems = List<ShortcutItemDraft>.of(group.items)
                ..add(const ShortcutItemDraft(name: '', command: ''));
              onGroupChanged(group.copyWith(items: nextItems));
            },
          ),
        ],
      ),
    );
  }
}

class _ShortcutItemRow extends StatelessWidget {
  const _ShortcutItemRow({
    super.key,
    required this.groupIndex,
    required this.itemIndex,
    required this.item,
    required this.showFavoriteToggle,
    required this.onChanged,
    this.onMoveUp,
    this.onMoveDown,
    required this.onRemove,
  });

  final int groupIndex;
  final int itemIndex;
  final ShortcutItemDraft item;
  final bool showFavoriteToggle;
  final ValueChanged<ShortcutItemDraft> onChanged;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final spacing = context.spacing;
    final colors = context.colors;

    return Container(
      padding: EdgeInsets.all(spacing.sm),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(context.radii.control),
      ),
      child: Column(
        children: <Widget>[
          TextFormField(
            key: Key('shortcut_name_${groupIndex}_$itemIndex'),
            initialValue: item.name,
            decoration: InputDecoration(labelText: l10n.shortcutNameLabel),
            onChanged: (value) => onChanged(item.copyWith(name: value)),
          ),
          SizedBox(height: spacing.xs),
          LtrBoundary(
            child: TextFormField(
              key: Key('shortcut_command_${groupIndex}_$itemIndex'),
              initialValue: item.command,
              decoration: InputDecoration(labelText: l10n.shortcutCommandLabel),
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontFamily: 'monospace'),
              onChanged: (value) => onChanged(item.copyWith(command: value)),
            ),
          ),
          SizedBox(height: spacing.xxs),
          Wrap(
            alignment: WrapAlignment.end,
            children: <Widget>[
              if (showFavoriteToggle)
                IconButton(
                  tooltip: l10n.shortcutFavoriteTooltip,
                  icon: Icon(
                    item.isFavorite ? Icons.star : Icons.star_border,
                    color: item.isFavorite ? colors.warning : null,
                  ),
                  onPressed: () =>
                      onChanged(item.copyWith(isFavorite: !item.isFavorite)),
                ),
              IconButton(
                tooltip: l10n.shortcutMoveUpTooltip,
                icon: const Icon(Icons.arrow_upward),
                onPressed: onMoveUp,
              ),
              IconButton(
                tooltip: l10n.shortcutMoveDownTooltip,
                icon: const Icon(Icons.arrow_downward),
                onPressed: onMoveDown,
              ),
              IconButton(
                tooltip: l10n.actionDelete,
                icon: const Icon(Icons.close),
                onPressed: onRemove,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
