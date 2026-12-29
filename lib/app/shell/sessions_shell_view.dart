import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../shared/design_system/components/app_empty_state.dart';
import '../../shared/design_system/tokens/design_system_context.dart';

/// Minimal Stage 1 Sessions shell view (no fake active sessions).
class SessionsShellView extends StatelessWidget {
  const SessionsShellView({super.key});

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
      child: AppEmptyState(
        icon: Icons.terminal_outlined,
        title: l10n.sessionsEmptyTitle,
        description: l10n.sessionsEmptyDescription,
        action: Text(
          l10n.activeSessionCount(0),
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: colors.mutedForeground),
        ),
      ),
    );
  }
}
