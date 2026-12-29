import 'package:material_ui/material_ui.dart';

/// Semantic color tokens for SSH Manager (ADR-0005).
///
/// Swapping the application's visual palette or adding new theme presets only
/// requires changing or adding presets in this file — screens and shared
/// components must never hard-code `Color(0x...)` or `Colors.*`.
class AppColorTokens extends ThemeExtension<AppColorTokens> {
  const AppColorTokens({
    required this.background,
    required this.surface,
    required this.elevatedSurface,
    required this.foreground,
    required this.mutedForeground,
    required this.border,
    required this.inputBorder,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.accent,
    required this.onAccent,
    required this.destructive,
    required this.onDestructive,
    required this.success,
    required this.warning,
    required this.info,
    required this.focusRing,
  });

  /// Neutral Zinc/Slate Light theme with Blue accent (WCAG AA checked).
  static const AppColorTokens light = AppColorTokens(
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFF4F4F5),
    elevatedSurface: Color(0xFFFFFFFF),
    foreground: Color(0xFF09090B),
    // zinc-600 ensures >= 4.5:1 contrast on both #FFFFFF and #F4F4F5 surfaces.
    mutedForeground: Color(0xFF52525B),
    border: Color(0xFFE4E4E7),
    inputBorder: Color(0xFF71717A),
    primary: Color(0xFF18181B),
    onPrimary: Color(0xFFFAFAFA),
    secondary: Color(0xFFF4F4F5),
    onSecondary: Color(0xFF18181B),
    accent: Color(0xFF2563EB),
    onAccent: Color(0xFFFAFAFA),
    destructive: Color(0xFFDC2626),
    onDestructive: Color(0xFFFAFAFA),
    success: Color(0xFF16A34A),
    warning: Color(0xFFD97706),
    info: Color(0xFF0284C7),
    focusRing: Color(0xFF2563EB),
  );

  /// Neutral Zinc/Slate Dark theme with Blue accent (WCAG AA checked).
  static const AppColorTokens dark = AppColorTokens(
    background: Color(0xFF09090B),
    surface: Color(0xFF18181B),
    elevatedSurface: Color(0xFF27272A),
    foreground: Color(0xFFFAFAFA),
    mutedForeground: Color(0xFFA1A1AA),
    border: Color(0xFF27272A),
    inputBorder: Color(0xFF71717A),
    primary: Color(0xFFFAFAFA),
    onPrimary: Color(0xFF18181B),
    secondary: Color(0xFF27272A),
    onSecondary: Color(0xFFFAFAFA),
    accent: Color(0xFF3B82F6),
    // Dark text on blue-500 ensures >= 4.5:1 WCAG AA contrast.
    onAccent: Color(0xFF09090B),
    // red-600 ensures >= 4.5:1 contrast with #FAFAFA button text.
    destructive: Color(0xFFDC2626),
    onDestructive: Color(0xFFFAFAFA),
    success: Color(0xFF22C55E),
    warning: Color(0xFFF59E0B),
    info: Color(0xFF38BDF8),
    focusRing: Color(0xFF60A5FA),
  );

  final Color background;
  final Color surface;
  final Color elevatedSurface;
  final Color foreground;
  final Color mutedForeground;
  final Color border;
  final Color inputBorder;
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color accent;
  final Color onAccent;
  final Color destructive;
  final Color onDestructive;
  final Color success;
  final Color warning;
  final Color info;
  final Color focusRing;

  @override
  AppColorTokens copyWith({
    Color? background,
    Color? surface,
    Color? elevatedSurface,
    Color? foreground,
    Color? mutedForeground,
    Color? border,
    Color? inputBorder,
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? accent,
    Color? onAccent,
    Color? destructive,
    Color? onDestructive,
    Color? success,
    Color? warning,
    Color? info,
    Color? focusRing,
  }) {
    return AppColorTokens(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      elevatedSurface: elevatedSurface ?? this.elevatedSurface,
      foreground: foreground ?? this.foreground,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      border: border ?? this.border,
      inputBorder: inputBorder ?? this.inputBorder,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      destructive: destructive ?? this.destructive,
      onDestructive: onDestructive ?? this.onDestructive,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      focusRing: focusRing ?? this.focusRing,
    );
  }

  @override
  AppColorTokens lerp(AppColorTokens? other, double t) {
    if (other is! AppColorTokens) {
      return this;
    }
    return AppColorTokens(
      background: Color.lerp(background, other.background, t) ?? background,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      elevatedSurface:
          Color.lerp(elevatedSurface, other.elevatedSurface, t) ??
          elevatedSurface,
      foreground: Color.lerp(foreground, other.foreground, t) ?? foreground,
      mutedForeground:
          Color.lerp(mutedForeground, other.mutedForeground, t) ??
          mutedForeground,
      border: Color.lerp(border, other.border, t) ?? border,
      inputBorder: Color.lerp(inputBorder, other.inputBorder, t) ?? inputBorder,
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t) ?? onPrimary,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t) ?? onSecondary,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      onAccent: Color.lerp(onAccent, other.onAccent, t) ?? onAccent,
      destructive: Color.lerp(destructive, other.destructive, t) ?? destructive,
      onDestructive:
          Color.lerp(onDestructive, other.onDestructive, t) ?? onDestructive,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      info: Color.lerp(info, other.info, t) ?? info,
      focusRing: Color.lerp(focusRing, other.focusRing, t) ?? focusRing,
    );
  }
}
