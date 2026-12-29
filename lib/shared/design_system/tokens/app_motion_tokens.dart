import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Hybrid tactile mobile motion tokens with Reduce Motion support (ADR-0005).
///
/// Retains `0ms` touch-down press-scale (`~0.97`) and interruptible spring-like
/// settle curves at snappy mobile durations (`150–250ms`) instead of `800ms`.
class AppMotionTokens extends ThemeExtension<AppMotionTokens> {
  const AppMotionTokens({
    this.fast = const Duration(milliseconds: 150),
    this.normal = const Duration(milliseconds: 200),
    this.emphasized = const Duration(milliseconds: 250),
    this.pressScale = 0.97,
    this.standardCurve = Curves.easeOutCubic,
    this.springCurve = const Cubic(0.22, 1.08, 0.36, 1.0),
  });

  static const AppMotionTokens standard = AppMotionTokens();

  final Duration fast;
  final Duration normal;
  final Duration emphasized;
  final double pressScale;
  final Curve standardCurve;
  final Curve springCurve;

  /// Returns `Duration.zero` when the user enables Reduce Motion on Android.
  Duration resolveDuration(BuildContext context, Duration base) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return Duration.zero;
    }
    return base;
  }

  /// Resolves the tactile press scale, returning `1.0` under Reduce Motion.
  double resolvePressScale(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return 1.0;
    }
    return pressScale;
  }

  @override
  AppMotionTokens copyWith({
    Duration? fast,
    Duration? normal,
    Duration? emphasized,
    double? pressScale,
    Curve? standardCurve,
    Curve? springCurve,
  }) {
    return AppMotionTokens(
      fast: fast ?? this.fast,
      normal: normal ?? this.normal,
      emphasized: emphasized ?? this.emphasized,
      pressScale: pressScale ?? this.pressScale,
      standardCurve: standardCurve ?? this.standardCurve,
      springCurve: springCurve ?? this.springCurve,
    );
  }

  @override
  AppMotionTokens lerp(AppMotionTokens? other, double t) {
    if (other is! AppMotionTokens) {
      return this;
    }
    return AppMotionTokens(
      fast: t < 0.5 ? fast : other.fast,
      normal: t < 0.5 ? normal : other.normal,
      emphasized: t < 0.5 ? emphasized : other.emphasized,
      pressScale: lerpDouble(pressScale, other.pressScale, t) ?? pressScale,
      standardCurve: t < 0.5 ? standardCurve : other.standardCurve,
      springCurve: t < 0.5 ? springCurve : other.springCurve,
    );
  }
}
