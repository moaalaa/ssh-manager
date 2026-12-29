/// Severity levels for sanitized diagnostic logs.
///
/// Persisted exclusively by explicit stable string [value] — never `.index`.
enum LogLevel {
  debug('debug'),
  info('info'),
  warning('warning'),
  error('error');

  const LogLevel(this.value);

  final String value;

  static LogLevel fromValue(String value) {
    return LogLevel.values.firstWhere(
      (level) => level.value == value,
      orElse: () => throw FormatException('Unknown LogLevel: $value'),
    );
  }
}

/// Scrubs SSH private keys, passwords, passphrases, PINs, bearer tokens, and
/// any explicitly registered secret literals from log/diagnostic text.
class SecretRedactor {
  SecretRedactor([Iterable<String> initialSecrets = const <String>[]]) {
    for (final secret in initialSecrets) {
      registerSecret(secret);
    }
  }

  static const String replacement = '[REDACTED]';

  final Set<String> _registeredSecrets = <String>{};

  static final RegExp _privateKeyBlockPattern = RegExp(
    r'-----BEGIN [A-Z0-9 ]*PRIVATE KEY-----[\s\S]*?-----END [A-Z0-9 ]*PRIVATE KEY-----',
    multiLine: true,
  );

  static final RegExp _keyValueSecretPattern = RegExp(
    r'(password|passphrase|pin|token|secret|api_?key)(\s*[:=]\s*)([^\s,;]+)',
    caseSensitive: false,
  );

  static final RegExp _bearerPattern = RegExp(
    r'(Bearer\s+)[^\s,;]+',
    caseSensitive: false,
  );

  void registerSecret(String secret) {
    final trimmed = secret.trim();
    if (trimmed.isNotEmpty) {
      _registeredSecrets.add(trimmed);
    }
  }

  void clearSecrets() {
    _registeredSecrets.clear();
  }

  String redact(String input) {
    var result = input.replaceAll(
      _privateKeyBlockPattern,
      '[REDACTED_PRIVATE_KEY]',
    );
    result = result.replaceAllMapped(
      _bearerPattern,
      (match) => '${match.group(1)}$replacement',
    );
    result = result.replaceAllMapped(
      _keyValueSecretPattern,
      (match) => '${match.group(1)}${match.group(2)}$replacement',
    );
    // Replace longer literals first to prevent partial remnants.
    final sortedSecrets = _registeredSecrets.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    for (final secret in sortedSecrets) {
      result = result.replaceAll(secret, replacement);
    }
    return result;
  }
}

/// Immutable, sanitized diagnostic log entry stored locally.
class DiagnosticEntry {
  const DiagnosticEntry({
    required this.id,
    required this.level,
    required this.category,
    required this.message,
    required this.createdAt,
  });

  final String id;
  final LogLevel level;
  final String category;
  final String message;
  final DateTime createdAt;

  DiagnosticEntry copyWith({
    String? id,
    LogLevel? level,
    String? category,
    String? message,
    DateTime? createdAt,
  }) {
    return DiagnosticEntry(
      id: id ?? this.id,
      level: level ?? this.level,
      category: category ?? this.category,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'id': id,
      'level': level.value,
      'category': category,
      'message': message,
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }

  factory DiagnosticEntry.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final level = json['level'];
    final category = json['category'];
    final message = json['message'];
    final createdAt = json['createdAt'];

    if (id is! String ||
        level is! String ||
        category is! String ||
        message is! String ||
        createdAt is! String) {
      throw const FormatException('Invalid DiagnosticEntry JSON field types');
    }

    return DiagnosticEntry(
      id: id,
      level: LogLevel.fromValue(level),
      category: category,
      message: message,
      createdAt: DateTime.parse(createdAt).toUtc(),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is DiagnosticEntry &&
            other.id == id &&
            other.level == level &&
            other.category == category &&
            other.message == message &&
            other.createdAt == createdAt);
  }

  @override
  int get hashCode => Object.hash(id, level, category, message, createdAt);
}

/// Persistence contract for sanitized diagnostic entries.
abstract interface class DiagnosticRepository {
  Future<void> record({
    required LogLevel level,
    required String category,
    required String message,
  });

  Future<List<DiagnosticEntry>> listRecent({int limit = 100});

  Future<void> clear();
}
