import 'package:material_ui/material_ui.dart';

import '../tokens/design_system_context.dart';

/// Visual variants for [AppButton].
enum AppButtonVariant { primary, secondary, outlined, ghost, destructive }

/// Shared accessible button enforcing ADR-0005 / ui-design.md rules:
/// - Intrinsic (`auto`) width; never locks width to fill needlessly.
/// - Minimum `48dp` height across filled and bordered variants (border width
///   is subtracted from padding so heights stay identical).
/// - Asymmetric padding (`12dp` vertical, `24dp` horizontal, `16dp` icon side).
/// - Tactile `0ms` touch-down press-scale (`~0.97`) with snappy spring-like
///   settle, bypassed when Android Reduce Motion is enabled.
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.leadingIcon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? leadingIcon;
  final bool isLoading;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isPressed = false;
  bool _isFocused = false;

  bool get _isEnabled => widget.onPressed != null && !widget.isLoading;

  void _setPressed(bool value) {
    if (!_isEnabled && value) {
      return;
    }
    if (_isPressed != value) {
      setState(() => _isPressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final radii = context.radii;
    final sizing = context.sizing;
    final motion = context.motion;

    const double borderWidth = 1.0;
    final isOutlined = widget.variant == AppButtonVariant.outlined;

    final (Color bg, Color fg, Color? borderColor) = switch (widget.variant) {
      AppButtonVariant.primary => (colors.primary, colors.onPrimary, null),
      AppButtonVariant.secondary => (
        colors.secondary,
        colors.onSecondary,
        null,
      ),
      AppButtonVariant.outlined => (
        colors.background,
        colors.foreground,
        colors.inputBorder,
      ),
      AppButtonVariant.ghost => (
        colors.background.withValues(alpha: 0),
        colors.foreground,
        null,
      ),
      AppButtonVariant.destructive => (
        colors.destructive,
        colors.onDestructive,
        null,
      ),
    };

    final effectiveBg = _isEnabled ? bg : bg.withValues(alpha: 0.45);
    final effectiveFg = _isEnabled ? fg : fg.withValues(alpha: 0.6);
    final effectiveBorderColor = _isFocused
        ? colors.focusRing
        : borderColor == null
        ? null
        : (_isEnabled ? borderColor : borderColor.withValues(alpha: 0.45));
    final effectiveBorderWidth = _isFocused
        ? 2.0
        : (isOutlined ? borderWidth : 0.0);

    // Subtract border width from padding so bordered and non-bordered buttons
    // share the exact same 48dp default height.
    final startBase = widget.leadingIcon != null || widget.isLoading
        ? 16.0
        : 24.0;
    final endBase = 24.0;
    final verticalBase = 12.0;

    final padding = EdgeInsetsDirectional.fromSTEB(
      startBase - effectiveBorderWidth,
      verticalBase - effectiveBorderWidth,
      endBase - effectiveBorderWidth,
      verticalBase - effectiveBorderWidth,
    );

    final targetScale = _isPressed ? motion.resolvePressScale(context) : 1.0;
    final duration = _isPressed
        ? Duration.zero
        : motion.resolveDuration(context, motion.fast);

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radii.control),
      side: effectiveBorderColor == null
          ? BorderSide.none
          : BorderSide(
              color: effectiveBorderColor,
              width: effectiveBorderWidth,
            ),
    );

    return Semantics(
      button: true,
      enabled: _isEnabled,
      label: widget.label,
      child: AnimatedScale(
        scale: targetScale,
        duration: duration,
        curve: motion.springCurve,
        child: Material(
          color: effectiveBg,
          shape: shape,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: _isEnabled ? widget.onPressed : null,
            onTapDown: _isEnabled ? (_) => _setPressed(true) : null,
            onTapUp: (_) => _setPressed(false),
            onTapCancel: () => _setPressed(false),
            onFocusChange: (focused) => setState(() => _isFocused = focused),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: sizing.buttonHeight),
              child: Padding(
                padding: padding,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    if (widget.isLoading) ...<Widget>[
                      SizedBox(
                        width: sizing.iconSm,
                        height: sizing.iconSm,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: effectiveFg,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ] else if (widget.leadingIcon != null) ...<Widget>[
                      Icon(
                        widget.leadingIcon,
                        size: sizing.iconMd,
                        color: effectiveFg,
                      ),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: Text(
                        widget.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: effectiveFg,
                          fontWeight: FontWeight.w600,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
