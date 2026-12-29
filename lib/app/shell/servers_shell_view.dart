import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../shared/design_system/components/app_empty_state.dart';
import '../../shared/design_system/components/app_surface_card.dart';
import '../../shared/design_system/tokens/design_system_context.dart';

/// Minimal Stage 1 Servers shell view (no fake server rows or CRUD).
class ServersShellView extends StatelessWidget {
  const ServersShellView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final spacing = context.spacing;
    final colors = context.colors;

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: spacing.screenHorizontal,
        vertical: spacing.md,
      ),
      child: Column(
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
          Expanded(
            child: AppEmptyState(
              icon: Icons.dns_outlined,
              title: l10n.serversEmptyTitle,
              description: l10n.serversEmptyDescription,
            ),
          ),
        ],
      ),
    );
  }
}
