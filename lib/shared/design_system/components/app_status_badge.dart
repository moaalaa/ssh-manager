import 'package:material_ui/material_ui.dart';

import '../tokens/design_system_context.dart';

/// Semantic tones for [AppStatusBadge].
enum AppStatusTone { neutral, success, warning, destructive, info }

/// Reusable compact status pill consuming design tokens exclusively (ADR-0005).
class AppStatusBadge extends StatelessWidget {
  const AppStatusBadge({
    super.key,
    required this.label,
    this.tone = AppStatusTone.neutral,
    this.icon,
  });

  final String label;
  final AppStatusTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final radii = context.radii;
    final sizing = context.sizing;

    final Color foreground = switch (tone) {
      AppStatusTone.neutral => colors.mutedForeground,
      AppStatusTone.success => colors.success,
      AppStatusTone.warning => colors.warning,
      AppStatusTone.destructive => colors.destructive,
      AppStatusTone.info => colors.info,
    };

    final Color background = switch (tone) {
      AppStatusTone.neutral => colors.elevatedSurface,
      AppStatusTone.success => colors.success.withValues(alpha: 0.14),
      AppStatusTone.warning => colors.warning.withValues(alpha: 0.14),
      AppStatusTone.destructive => colors.destructive.withValues(alpha: 0.14),
      AppStatusTone.info => colors.info.withValues(alpha: 0.14),
    };

    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radii.control),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: sizing.iconSm, color: foreground),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: foreground, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
