import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import '../../../core/preferences/terminal_theme_id.dart';

/// Independent terminal color palette and typography tokens (ADR-0005).
///
/// Decoupled from application Light/Dark theme. Each built-in preset includes
/// 16 ANSI colors (8 standard + 8 bright).
class TerminalThemeTokens extends ThemeExtension<TerminalThemeTokens> {
  const TerminalThemeTokens({
    required this.id,
    required this.background,
    required this.surface,
    required this.foreground,
    required this.mutedForeground,
    required this.cursor,
    required this.selection,
    required this.ansiColors,
    this.defaultFontSize = 13,
    this.minFontSize = 10,
    this.maxFontSize = 24,
  });

  final TerminalThemeId id;
  final Color background;
  final Color surface;
  final Color foreground;
  final Color mutedForeground;
  final Color cursor;
  final Color selection;
  final List<Color> ansiColors;
  final double defaultFontSize;
  final double minFontSize;
  final double maxFontSize;

  static TerminalThemeTokens fromId(TerminalThemeId id) {
    return switch (id) {
      TerminalThemeId.dark => dark,
      TerminalThemeId.light => light,
      TerminalThemeId.dracula => dracula,
      TerminalThemeId.nord => nord,
      TerminalThemeId.oneDark => oneDark,
    };
  }

  static const TerminalThemeTokens dark = TerminalThemeTokens(
    id: TerminalThemeId.dark,
    background: Color(0xFF09090B),
    surface: Color(0xFF18181B),
    foreground: Color(0xFFFAFAFA),
    mutedForeground: Color(0xFFA1A1AA),
    cursor: Color(0xFF3B82F6),
    selection: Color(0x553B82F6),
    ansiColors: <Color>[
      Color(0xFF18181B),
      Color(0xFFEF4444),
      Color(0xFF22C55E),
      Color(0xFFEAB308),
      Color(0xFF3B82F6),
      Color(0xFFA855F7),
      Color(0xFF06B6D4),
      Color(0xFFD4D4D8),
      Color(0xFF52525B),
      Color(0xFFF87171),
      Color(0xFF4ADE80),
      Color(0xFFFACC15),
      Color(0xFF60A5FA),
      Color(0xFFC084FC),
      Color(0xFF22D3EE),
      Color(0xFFFAFAFA),
    ],
  );

  static const TerminalThemeTokens light = TerminalThemeTokens(
    id: TerminalThemeId.light,
    background: Color(0xFFFAFAFA),
    surface: Color(0xFFF4F4F5),
    foreground: Color(0xFF09090B),
    mutedForeground: Color(0xFF52525B),
    cursor: Color(0xFF2563EB),
    selection: Color(0x442563EB),
    ansiColors: <Color>[
      Color(0xFF18181B),
      Color(0xFFB91C1C),
      Color(0xFF15803D),
      Color(0xFFA16207),
      Color(0xFF1D4ED8),
      Color(0xFF7E22CE),
      Color(0xFF0E7490),
      Color(0xFFD4D4D8),
      Color(0xFF52525B),
      Color(0xFFDC2626),
      Color(0xFF16A34A),
      Color(0xFFCA8A04),
      Color(0xFF2563EB),
      Color(0xFF9333EA),
      Color(0xFF0891B2),
      Color(0xFF71717A),
    ],
  );

  static const TerminalThemeTokens dracula = TerminalThemeTokens(
    id: TerminalThemeId.dracula,
    background: Color(0xFF282A36),
    surface: Color(0xFF21222C),
    foreground: Color(0xFFF8F8F2),
    mutedForeground: Color(0xFF9CA3C7),
    cursor: Color(0xFFFF79C6),
    selection: Color(0x5544475A),
    ansiColors: <Color>[
      Color(0xFF21222C),
      Color(0xFFFF5555),
      Color(0xFF50FA7B),
      Color(0xFFF1FA8C),
      Color(0xFFBD93F9),
      Color(0xFFFF79C6),
      Color(0xFF8BE9FD),
      Color(0xFFF8F8F2),
      Color(0xFF6272A4),
      Color(0xFFFF6E6E),
      Color(0xFF69FF94),
      Color(0xFFFFFFA5),
      Color(0xFFD6ACFF),
      Color(0xFFFF92DF),
      Color(0xFFA4FFFF),
      Color(0xFFFFFFFF),
    ],
  );

  static const TerminalThemeTokens nord = TerminalThemeTokens(
    id: TerminalThemeId.nord,
    background: Color(0xFF2E3440),
    surface: Color(0xFF3B4252),
    foreground: Color(0xFFECEFF4),
    mutedForeground: Color(0xFFD8DEE9),
    cursor: Color(0xFF88C0D0),
    selection: Color(0x554C566A),
    ansiColors: <Color>[
      Color(0xFF3B4252),
      Color(0xFFBF616A),
      Color(0xFFA3BE8C),
      Color(0xFFEBCB8B),
      Color(0xFF81A1C1),
      Color(0xFFB48EAD),
      Color(0xFF88C0D0),
      Color(0xFFE5E9F0),
      Color(0xFF4C566A),
      Color(0xFFBF616A),
      Color(0xFFA3BE8C),
      Color(0xFFEBCB8B),
      Color(0xFF81A1C1),
      Color(0xFFB48EAD),
      Color(0xFF8FBCBB),
      Color(0xFFECEFF4),
    ],
  );

  static const TerminalThemeTokens oneDark = TerminalThemeTokens(
    id: TerminalThemeId.oneDark,
    background: Color(0xFF282C34),
    surface: Color(0xFF21252B),
    foreground: Color(0xFFABB2BF),
    mutedForeground: Color(0xFF848B98),
    cursor: Color(0xFF528BFF),
    selection: Color(0x553E4451),
    ansiColors: <Color>[
      Color(0xFF21252B),
      Color(0xFFE06C75),
      Color(0xFF98C379),
      Color(0xFFE5C07B),
      Color(0xFF61AFEF),
      Color(0xFFC678DD),
      Color(0xFF56B6C2),
      Color(0xFFABB2BF),
      Color(0xFF5C6370),
      Color(0xFFE06C75),
      Color(0xFF98C379),
      Color(0xFFE5C07B),
      Color(0xFF61AFEF),
      Color(0xFFC678DD),
      Color(0xFF56B6C2),
      Color(0xFFFFFFFF),
    ],
  );

  @override
  TerminalThemeTokens copyWith({
    TerminalThemeId? id,
    Color? background,
    Color? surface,
    Color? foreground,
    Color? mutedForeground,
    Color? cursor,
    Color? selection,
    List<Color>? ansiColors,
    double? defaultFontSize,
    double? minFontSize,
    double? maxFontSize,
  }) {
    return TerminalThemeTokens(
      id: id ?? this.id,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      foreground: foreground ?? this.foreground,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      cursor: cursor ?? this.cursor,
      selection: selection ?? this.selection,
      ansiColors: ansiColors ?? this.ansiColors,
      defaultFontSize: defaultFontSize ?? this.defaultFontSize,
      minFontSize: minFontSize ?? this.minFontSize,
      maxFontSize: maxFontSize ?? this.maxFontSize,
    );
  }

  @override
  TerminalThemeTokens lerp(TerminalThemeTokens? other, double t) {
    if (other is! TerminalThemeTokens) {
      return this;
    }
    return TerminalThemeTokens(
      id: t < 0.5 ? id : other.id,
      background: Color.lerp(background, other.background, t) ?? background,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      foreground: Color.lerp(foreground, other.foreground, t) ?? foreground,
      mutedForeground:
          Color.lerp(mutedForeground, other.mutedForeground, t) ??
          mutedForeground,
      cursor: Color.lerp(cursor, other.cursor, t) ?? cursor,
      selection: Color.lerp(selection, other.selection, t) ?? selection,
      ansiColors: List<Color>.generate(
        16,
        (index) =>
            Color.lerp(ansiColors[index], other.ansiColors[index], t) ??
            ansiColors[index],
      ),
      defaultFontSize:
          lerpDouble(defaultFontSize, other.defaultFontSize, t) ??
          defaultFontSize,
      minFontSize: lerpDouble(minFontSize, other.minFontSize, t) ?? minFontSize,
      maxFontSize: lerpDouble(maxFontSize, other.maxFontSize, t) ?? maxFontSize,
    );
  }
}
