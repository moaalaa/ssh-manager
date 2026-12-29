import 'package:material_ui/material_ui.dart';

import 'app_color_tokens.dart';
import 'app_motion_tokens.dart';
import 'app_radius_tokens.dart';
import 'app_sizing_tokens.dart';
import 'app_spacing_tokens.dart';
import 'terminal_theme_tokens.dart';

/// Concise semantic token accessors on [BuildContext] (ADR-0005).
extension DesignSystemContext on BuildContext {
  AppColorTokens get colors =>
      Theme.of(this).extension<AppColorTokens>() ?? AppColorTokens.dark;

  AppSpacingTokens get spacing =>
      Theme.of(this).extension<AppSpacingTokens>() ?? AppSpacingTokens.standard;

  AppRadiusTokens get radii =>
      Theme.of(this).extension<AppRadiusTokens>() ?? AppRadiusTokens.standard;

  AppSizingTokens get sizing =>
      Theme.of(this).extension<AppSizingTokens>() ?? AppSizingTokens.standard;

  AppMotionTokens get motion =>
      Theme.of(this).extension<AppMotionTokens>() ?? AppMotionTokens.standard;

  TerminalThemeTokens get terminalTheme =>
      Theme.of(this).extension<TerminalThemeTokens>() ??
      TerminalThemeTokens.dark;
}
