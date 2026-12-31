/// Immutable persistent Project-level Command History entry (`SSHM-11`).
///
/// Shared across all Terminal Tabs of one Project; strictly separate from
/// transient Terminal Output and excluded from Project duplication.
class CommandHistoryEntry {
  const CommandHistoryEntry({
    required this.id,
    required this.projectId,
    required this.command,
    required this.createdAt,
  });

  final String id;
  final String projectId;
  final String command;
  final DateTime createdAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CommandHistoryEntry &&
            other.id == id &&
            other.projectId == projectId &&
            other.command == command &&
            other.createdAt == createdAt);
  }

  @override
  int get hashCode => Object.hash(id, projectId, command, createdAt);
}

/// Retention and privacy guardrails for Project Command History (`ADR-0011`).
class CommandHistoryPolicy {
  const CommandHistoryPolicy._();

  static const int maxEntriesPerProject = 500;

  static final RegExp _inlineSecretPattern = RegExp(
    r'(\bpassword=|\bpasswd=|\bmysql_pwd=|\bpgpassword=|\bsecret=|\bapi[_-]?key=|\btoken=|--password[= ]|--passphrase[= ])',
    caseSensitive: false,
  );

  /// Returns `false` for blank commands, active no-echo/password prompts, or
  /// obvious inline secret assignments so credentials are never persisted.
  static bool shouldRecord(
    String command, {
    required bool isSecretPromptActive,
  }) {
    if (isSecretPromptActive) {
      return false;
    }
    final trimmed = command.trim();
    if (trimmed.isEmpty) {
      return false;
    }
    if (_inlineSecretPattern.hasMatch(trimmed)) {
      return false;
    }
    return true;
  }
}
