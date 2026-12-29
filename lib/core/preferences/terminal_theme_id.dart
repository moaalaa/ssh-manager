/// Built-in terminal color scheme identifier.
///
/// Persisted exclusively by its stable string [value] — never by `.index`.
/// Terminal theme is independent from the application Light/Dark theme.
enum TerminalThemeId {
  dark('dark'),
  light('light'),
  dracula('dracula'),
  nord('nord'),
  oneDark('one_dark');

  const TerminalThemeId(this.value);

  final String value;

  static TerminalThemeId fromValue(String value) {
    return TerminalThemeId.values.firstWhere(
      (theme) => theme.value == value,
      orElse: () => throw FormatException('Unknown TerminalThemeId: $value'),
    );
  }
}
