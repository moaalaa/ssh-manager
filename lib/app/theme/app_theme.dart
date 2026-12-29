import 'package:material_ui/material_ui.dart';

import '../../core/preferences/terminal_theme_id.dart';
import '../../shared/design_system/tokens/app_color_tokens.dart';
import '../../shared/design_system/tokens/app_motion_tokens.dart';
import '../../shared/design_system/tokens/app_radius_tokens.dart';
import '../../shared/design_system/tokens/app_sizing_tokens.dart';
import '../../shared/design_system/tokens/app_spacing_tokens.dart';
import '../../shared/design_system/tokens/terminal_theme_tokens.dart';

/// Single-source-of-truth factory turning semantic design tokens into a
/// decoupled `material_ui` [ThemeData] (ADR-0005).
///
/// Replacing the entire app palette or adding a new preset only requires
/// passing a different [AppColorTokens] instance.
final class AppTheme {
  const AppTheme._();

  static ThemeData light({
    TerminalThemeId terminalTheme = TerminalThemeId.dark,
  }) {
    return fromTokens(
      colors: AppColorTokens.light,
      brightness: Brightness.light,
      terminalTheme: TerminalThemeTokens.fromId(terminalTheme),
    );
  }

  static ThemeData dark({
    TerminalThemeId terminalTheme = TerminalThemeId.dark,
  }) {
    return fromTokens(
      colors: AppColorTokens.dark,
      brightness: Brightness.dark,
      terminalTheme: TerminalThemeTokens.fromId(terminalTheme),
    );
  }

  static ThemeData fromTokens({
    required AppColorTokens colors,
    required Brightness brightness,
    required TerminalThemeTokens terminalTheme,
    AppSpacingTokens spacing = AppSpacingTokens.standard,
    AppRadiusTokens radii = AppRadiusTokens.standard,
    AppSizingTokens sizing = AppSizingTokens.standard,
    AppMotionTokens motion = AppMotionTokens.standard,
  }) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      error: colors.destructive,
      onError: colors.onDestructive,
      surface: colors.background,
      onSurface: colors.foreground,
      surfaceContainerLow: colors.surface,
      surfaceContainer: colors.surface,
      surfaceContainerHigh: colors.elevatedSurface,
      surfaceContainerHighest: colors.elevatedSurface,
      onSurfaceVariant: colors.mutedForeground,
      outline: colors.inputBorder,
      outlineVariant: colors.border,
      tertiary: colors.accent,
      onTertiary: colors.onAccent,
    );

    final dividerColor = colors.foreground.withValues(alpha: 0.08);
    final controlShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radii.control),
    );
    final cardShape = ContinuousRectangleBorder(
      borderRadius: BorderRadius.circular(radii.card * 2),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.background,
      dividerColor: dividerColor,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        foregroundColor: colors.foreground,
        surfaceTintColor: colors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: cardShape,
      ),
      dividerTheme: DividerThemeData(
        color: dividerColor,
        thickness: 1,
        space: 1,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.elevatedSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radii.dialog),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.elevatedSurface,
        modalBackgroundColor: colors.elevatedSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radii.sheet),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        indicatorColor: colors.accent.withValues(
          alpha: brightness == Brightness.dark ? 0.22 : 0.14,
        ),
        elevation: 0,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? colors.accent : colors.mutedForeground,
            size: sizing.iconLg,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? colors.foreground : colors.mutedForeground,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        contentPadding: EdgeInsetsDirectional.symmetric(
          horizontal: spacing.md,
          vertical: spacing.sm,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radii.control),
          borderSide: BorderSide(color: colors.inputBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radii.control),
          borderSide: BorderSide(color: colors.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radii.control),
          borderSide: BorderSide(color: colors.focusRing, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radii.control),
          borderSide: BorderSide(color: colors.destructive),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.elevatedSurface,
        contentTextStyle: TextStyle(color: colors.foreground),
        shape: controlShape,
        behavior: SnackBarBehavior.floating,
      ),
      extensions: <ThemeExtension<dynamic>>[
        colors,
        spacing,
        radii,
        sizing,
        motion,
        terminalTheme,
      ],
    );
  }
}
