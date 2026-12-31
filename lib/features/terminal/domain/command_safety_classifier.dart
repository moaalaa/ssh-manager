import '../../../core/preferences/command_risk_level.dart';

/// Severity of a potentially dangerous shell command (`§5.14`).
enum CommandRiskSeverity { none, cautious, medium, high }

/// Result of classifying a command before submitting it to the live shell.
class CommandRiskAssessment {
  const CommandRiskAssessment({
    required this.severity,
    this.matchedPatternLabel = '',
    this.requiresExtraConfirmation = false,
  });

  static const CommandRiskAssessment safe = CommandRiskAssessment(
    severity: CommandRiskSeverity.none,
  );

  final CommandRiskSeverity severity;
  final String matchedPatternLabel;
  final bool requiresExtraConfirmation;

  bool get shouldWarn => severity != CommandRiskSeverity.none;
}

class _RiskRule {
  const _RiskRule({
    required this.severity,
    required this.label,
    required this.pattern,
  });

  final CommandRiskSeverity severity;
  final String label;
  final RegExp pattern;
}

/// Pure-Dart dangerous-command classifier (`Product Requirements §5.14`).
///
/// This is strictly a warning and confirmation helper — it NEVER silently
/// blocks commands and NEVER introduces Production Mode or Server Group rules.
class CommandSafetyClassifier {
  const CommandSafetyClassifier._();

  static final List<_RiskRule> _rules = <_RiskRule>[
    // High-risk patterns (always require explicit extra confirmation).
    _RiskRule(
      severity: CommandRiskSeverity.high,
      label: 'rm -rf /',
      pattern: RegExp(
        r'\brm\s+(-[a-zA-Z]*r[a-zA-Z]*f[a-zA-Z]*|-[a-zA-Z]*f[a-zA-Z]*r[a-zA-Z]*)\s+(/|\*|\.)(\s|$|/)',
      ),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.high,
      label: 'mkfs',
      pattern: RegExp(r'\bmkfs(\.[a-z0-9]+)?\b'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.high,
      label: 'dd of=/dev/',
      pattern: RegExp(r'\bdd\b.*\bif=.*\bof=/dev/'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.high,
      label: 'shutdown / reboot',
      pattern: RegExp(r'\b(shutdown|reboot|poweroff|halt)\b'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.high,
      label: 'chmod -R 777 /',
      pattern: RegExp(r'\bchmod\s+-R\s+777\s+/'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.high,
      label: 'DROP / TRUNCATE SQL',
      pattern: RegExp(
        r'\b(drop\s+database|drop\s+table|truncate\s+table)\b',
        caseSensitive: false,
      ),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.high,
      label: 'php artisan migrate:fresh',
      pattern: RegExp(r'\bphp\s+artisan\s+migrate:fresh\b'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.high,
      label: 'git reset --hard',
      pattern: RegExp(r'\bgit\s+reset\s+--hard\b'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.high,
      label: 'git push --force',
      pattern: RegExp(r'\bgit\s+push\b.*(\s--force\b|\s-f\b)'),
    ),

    // Medium-risk patterns (warn under standard & strict).
    _RiskRule(
      severity: CommandRiskSeverity.medium,
      label: 'rm -r',
      pattern: RegExp(r'\brm\s+-[a-zA-Z]*r'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.medium,
      label: 'kill -9 / pkill',
      pattern: RegExp(r'\b(kill\s+-9|pkill)\b'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.medium,
      label: 'systemctl stop / restart',
      pattern: RegExp(r'\bsystemctl\s+(stop|restart)\b'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.medium,
      label: 'docker system prune',
      pattern: RegExp(r'\bdocker\s+system\s+prune\b'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.medium,
      label: 'docker rm -f',
      pattern: RegExp(r'\bdocker\s+rm\s+-[a-zA-Z]*f'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.medium,
      label: 'git clean -fd',
      pattern: RegExp(r'\bgit\s+clean\s+-[a-zA-Z]*f[a-zA-Z]*d'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.medium,
      label: 'php artisan db:wipe',
      pattern: RegExp(r'\bphp\s+artisan\s+db:wipe\b'),
    ),

    // Cautious patterns (warn only under strict).
    _RiskRule(
      severity: CommandRiskSeverity.cautious,
      label: 'sudo',
      pattern: RegExp(r'^\s*sudo\s+'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.cautious,
      label: 'chmod',
      pattern: RegExp(r'\bchmod\s+'),
    ),
    _RiskRule(
      severity: CommandRiskSeverity.cautious,
      label: 'chown',
      pattern: RegExp(r'\bchown\s+'),
    ),
  ];

  static CommandRiskAssessment assess(
    String command, {
    required CommandRiskLevel level,
  }) {
    if (level == CommandRiskLevel.off) {
      return CommandRiskAssessment.safe;
    }
    final trimmed = command.trim();
    if (trimmed.isEmpty) {
      return CommandRiskAssessment.safe;
    }

    for (final rule in _rules) {
      if (!rule.pattern.hasMatch(trimmed)) {
        continue;
      }
      final shouldWarn = switch (level) {
        CommandRiskLevel.off => false,
        CommandRiskLevel.highOnly => rule.severity == CommandRiskSeverity.high,
        CommandRiskLevel.standard =>
          rule.severity == CommandRiskSeverity.high ||
              rule.severity == CommandRiskSeverity.medium,
        CommandRiskLevel.strict => true,
      };
      if (shouldWarn) {
        return CommandRiskAssessment(
          severity: rule.severity,
          matchedPatternLabel: rule.label,
          requiresExtraConfirmation: rule.severity == CommandRiskSeverity.high,
        );
      }
    }

    return CommandRiskAssessment.safe;
  }
}
