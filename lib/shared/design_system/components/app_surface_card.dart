import 'package:material_ui/material_ui.dart';

import '../tokens/design_system_context.dart';

/// Restrained surface-shift container separating groups without heavy borders
/// (ADR-0005). Borders appear only to express [selected] or focus state.
class AppSurfaceCard extends StatelessWidget {
  const AppSurfaceCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.selected = false,
    this.elevated = false,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final bool selected;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final radii = context.radii;

    final backgroundColor = elevated ? colors.elevatedSurface : colors.surface;
    final shape = ContinuousRectangleBorder(
      borderRadius: BorderRadius.circular(radii.card * 2),
      side: selected
          ? BorderSide(color: colors.focusRing, width: 1.5)
          : BorderSide.none,
    );

    final content = Padding(
      padding: padding ?? EdgeInsetsDirectional.all(spacing.md),
      child: child,
    );

    return Material(
      color: backgroundColor,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: onTap == null ? content : InkWell(onTap: onTap, child: content),
    );
  }
}
