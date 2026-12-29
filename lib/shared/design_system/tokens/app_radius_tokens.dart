import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Shared corner radius tokens (ADR-0005).
class AppRadiusTokens extends ThemeExtension<AppRadiusTokens> {
  const AppRadiusTokens({
    this.control = 8,
    this.card = 12,
    this.dialog = 16,
    this.sheet = 16,
    this.terminalSurface = 10,
    this.pill = 999,
  });

  static const AppRadiusTokens standard = AppRadiusTokens();

  final double control;
  final double card;
  final double dialog;
  final double sheet;
  final double terminalSurface;
  final double pill;

  @override
  AppRadiusTokens copyWith({
    double? control,
    double? card,
    double? dialog,
    double? sheet,
    double? terminalSurface,
    double? pill,
  }) {
    return AppRadiusTokens(
      control: control ?? this.control,
      card: card ?? this.card,
      dialog: dialog ?? this.dialog,
      sheet: sheet ?? this.sheet,
      terminalSurface: terminalSurface ?? this.terminalSurface,
      pill: pill ?? this.pill,
    );
  }

  @override
  AppRadiusTokens lerp(AppRadiusTokens? other, double t) {
    if (other is! AppRadiusTokens) {
      return this;
    }
    return AppRadiusTokens(
      control: lerpDouble(control, other.control, t) ?? control,
      card: lerpDouble(card, other.card, t) ?? card,
      dialog: lerpDouble(dialog, other.dialog, t) ?? dialog,
      sheet: lerpDouble(sheet, other.sheet, t) ?? sheet,
      terminalSurface:
          lerpDouble(terminalSurface, other.terminalSurface, t) ??
          terminalSurface,
      pill: lerpDouble(pill, other.pill, t) ?? pill,
    );
  }
}
