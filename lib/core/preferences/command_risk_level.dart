/// Configurable dangerous-command protection level (`Product Requirements §5.14`).
///
/// Persisted via explicit string [value] (never `.index`).
enum CommandRiskLevel {
  off('off'),
  highOnly('high_only'),
  standard('standard'),
  strict('strict');

  const CommandRiskLevel(this.value);

  final String value;

  static CommandRiskLevel fromValue(String raw) {
    for (final level in CommandRiskLevel.values) {
      if (level.value == raw) {
        return level;
      }
    }
    throw FormatException('Unknown CommandRiskLevel value: "$raw"');
  }
}
