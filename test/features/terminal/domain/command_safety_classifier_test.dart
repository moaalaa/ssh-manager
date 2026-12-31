import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/preferences/command_risk_level.dart';
import 'package:ssh_manager/features/terminal/domain/command_safety_classifier.dart';

void main() {
  test('off level never warns even for high-risk commands', () {
    final res = CommandSafetyClassifier.assess(
      'rm -rf /',
      level: CommandRiskLevel.off,
    );
    expect(res.shouldWarn, isFalse);
  });

  test('high-risk commands always require extra confirmation when enabled', () {
    for (final cmd in <String>[
      'rm -rf /',
      'php artisan migrate:fresh',
      'DROP TABLE users;',
      'git reset --hard HEAD~1',
      'git push origin main --force',
      'reboot',
    ]) {
      final res = CommandSafetyClassifier.assess(
        cmd,
        level: CommandRiskLevel.highOnly,
      );
      expect(res.severity, CommandRiskSeverity.high, reason: cmd);
      expect(res.requiresExtraConfirmation, isTrue, reason: cmd);
    }
  });

  test('medium and cautious commands respect risk level thresholds', () {
    expect(
      CommandSafetyClassifier.assess(
        'systemctl restart nginx',
        level: CommandRiskLevel.highOnly,
      ).shouldWarn,
      isFalse,
    );
    expect(
      CommandSafetyClassifier.assess(
        'systemctl restart nginx',
        level: CommandRiskLevel.standard,
      ).severity,
      CommandRiskSeverity.medium,
    );
    expect(
      CommandSafetyClassifier.assess(
        'sudo ls -la',
        level: CommandRiskLevel.standard,
      ).shouldWarn,
      isFalse,
    );
    expect(
      CommandSafetyClassifier.assess(
        'sudo ls -la',
        level: CommandRiskLevel.strict,
      ).severity,
      CommandRiskSeverity.cautious,
    );
  });
}
