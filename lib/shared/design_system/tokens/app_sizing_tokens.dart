import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Shared component sizing and touch-target tokens (ADR-0005).
class AppSizingTokens extends ThemeExtension<AppSizingTokens> {
  const AppSizingTokens({
    this.minTouchTarget = 48,
    this.buttonHeight = 48,
    this.compactVisualButtonHeight = 32,
    this.inputHeight = 48,
    this.iconSm = 16,
    this.iconMd = 20,
    this.iconLg = 24,
  });

  static const AppSizingTokens standard = AppSizingTokens();

  final double minTouchTarget;
  final double buttonHeight;
  final double compactVisualButtonHeight;
  final double inputHeight;
  final double iconSm;
  final double iconMd;
  final double iconLg;

  @override
  AppSizingTokens copyWith({
    double? minTouchTarget,
    double? buttonHeight,
    double? compactVisualButtonHeight,
    double? inputHeight,
    double? iconSm,
    double? iconMd,
    double? iconLg,
  }) {
    return AppSizingTokens(
      minTouchTarget: minTouchTarget ?? this.minTouchTarget,
      buttonHeight: buttonHeight ?? this.buttonHeight,
      compactVisualButtonHeight:
          compactVisualButtonHeight ?? this.compactVisualButtonHeight,
      inputHeight: inputHeight ?? this.inputHeight,
      iconSm: iconSm ?? this.iconSm,
      iconMd: iconMd ?? this.iconMd,
      iconLg: iconLg ?? this.iconLg,
    );
  }

  @override
  AppSizingTokens lerp(AppSizingTokens? other, double t) {
    if (other is! AppSizingTokens) {
      return this;
    }
    return AppSizingTokens(
      minTouchTarget:
          lerpDouble(minTouchTarget, other.minTouchTarget, t) ?? minTouchTarget,
      buttonHeight:
          lerpDouble(buttonHeight, other.buttonHeight, t) ?? buttonHeight,
      compactVisualButtonHeight:
          lerpDouble(
            compactVisualButtonHeight,
            other.compactVisualButtonHeight,
            t,
          ) ??
          compactVisualButtonHeight,
      inputHeight: lerpDouble(inputHeight, other.inputHeight, t) ?? inputHeight,
      iconSm: lerpDouble(iconSm, other.iconSm, t) ?? iconSm,
      iconMd: lerpDouble(iconMd, other.iconMd, t) ?? iconMd,
      iconLg: lerpDouble(iconLg, other.iconLg, t) ?? iconLg,
    );
  }
}
