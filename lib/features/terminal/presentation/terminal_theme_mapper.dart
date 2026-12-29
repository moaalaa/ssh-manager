import 'package:xterm3/xterm.dart' as xterm;

import '../../../shared/design_system/tokens/terminal_theme_tokens.dart';

/// Maps our independent [TerminalThemeTokens] presets (all 5 built-in themes)
/// onto `xterm3`'s [xterm.TerminalTheme] without hard-coding color literals.
xterm.TerminalTheme mapTerminalThemeTokens(TerminalThemeTokens tokens) {
  final ansi = tokens.ansiColors;
  return xterm.TerminalTheme(
    cursor: tokens.cursor,
    selection: tokens.selection,
    foreground: tokens.foreground,
    background: tokens.background,
    black: ansi[0],
    red: ansi[1],
    green: ansi[2],
    yellow: ansi[3],
    blue: ansi[4],
    magenta: ansi[5],
    cyan: ansi[6],
    white: ansi[7],
    brightBlack: ansi[8],
    brightRed: ansi[9],
    brightGreen: ansi[10],
    brightYellow: ansi[11],
    brightBlue: ansi[12],
    brightMagenta: ansi[13],
    brightCyan: ansi[14],
    brightWhite: ansi[15],
    searchHitBackground: tokens.selection,
    searchHitBackgroundCurrent: tokens.cursor,
    searchHitForeground: tokens.background,
  );
}
