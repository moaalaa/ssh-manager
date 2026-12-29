import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Shared 4dp-based spacing tokens (ADR-0005).
class AppSpacingTokens extends ThemeExtension<AppSpacingTokens> {
  const AppSpacingTokens({
    this.xxs = 4,
    this.xs = 8,
    this.sm = 12,
    this.md = 16,
    this.lg = 24,
    this.xl = 32,
    this.screenHorizontal = 16,
    this.sectionGap = 24,
  });

  static const AppSpacingTokens standard = AppSpacingTokens();

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double screenHorizontal;
  final double sectionGap;

  @override
  AppSpacingTokens copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? screenHorizontal,
    double? sectionGap,
  }) {
    return AppSpacingTokens(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      screenHorizontal: screenHorizontal ?? this.screenHorizontal,
      sectionGap: sectionGap ?? this.sectionGap,
    );
  }

  @override
  AppSpacingTokens lerp(AppSpacingTokens? other, double t) {
    if (other is! AppSpacingTokens) {
      return this;
    }
    return AppSpacingTokens(
      xxs: lerpDouble(xxs, other.xxs, t) ?? xxs,
      xs: lerpDouble(xs, other.xs, t) ?? xs,
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      xl: lerpDouble(xl, other.xl, t) ?? xl,
      screenHorizontal:
          lerpDouble(screenHorizontal, other.screenHorizontal, t) ??
          screenHorizontal,
      sectionGap: lerpDouble(sectionGap, other.sectionGap, t) ?? sectionGap,
    );
  }
}
