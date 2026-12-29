/// Outcome of evaluating a server's presented SSH host key fingerprint.
///
/// Serialized exclusively by explicit stable string [value] — never `.index`.
enum HostTrustStatus {
  trusted('trusted'),
  unknownFirstConnection('unknown_first_connection'),
  mismatchChanged('mismatch_changed');

  const HostTrustStatus(this.value);

  final String value;

  static HostTrustStatus fromValue(String value) {
    return HostTrustStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => throw FormatException('Unknown HostTrustStatus: $value'),
    );
  }
}

/// Canonical lookup key for a remote SSH endpoint (`lowercase_host:port`).
String normalizeHostKey(String host, int port) {
  return '${host.trim().toLowerCase()}:$port';
}

/// Locally trusted SSH host key fingerprint record (non-secret).
class HostFingerprint {
  const HostFingerprint({
    required this.host,
    required this.port,
    required this.keyType,
    required this.fingerprint,
    required this.trustedAt,
    required this.updatedAt,
  });

  final String host;
  final int port;
  final String keyType;
  final String fingerprint;
  final DateTime trustedAt;
  final DateTime updatedAt;

  String get hostKey => normalizeHostKey(host, port);

  HostFingerprint copyWith({
    String? host,
    int? port,
    String? keyType,
    String? fingerprint,
    DateTime? trustedAt,
    DateTime? updatedAt,
  }) {
    return HostFingerprint(
      host: host ?? this.host,
      port: port ?? this.port,
      keyType: keyType ?? this.keyType,
      fingerprint: fingerprint ?? this.fingerprint,
      trustedAt: trustedAt ?? this.trustedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'host': host,
      'port': port,
      'keyType': keyType,
      'fingerprint': fingerprint,
      'trustedAt': trustedAt.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory HostFingerprint.fromJson(Map<String, Object?> json) {
    final host = json['host'];
    final port = json['port'];
    final keyType = json['keyType'];
    final fingerprint = json['fingerprint'];
    final trustedAt = json['trustedAt'];
    final updatedAt = json['updatedAt'];

    if (host is! String ||
        port is! int ||
        keyType is! String ||
        fingerprint is! String ||
        trustedAt is! String ||
        updatedAt is! String) {
      throw const FormatException('Invalid HostFingerprint JSON field types');
    }

    return HostFingerprint(
      host: host,
      port: port,
      keyType: keyType,
      fingerprint: fingerprint,
      trustedAt: DateTime.parse(trustedAt).toUtc(),
      updatedAt: DateTime.parse(updatedAt).toUtc(),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HostFingerprint &&
            other.host == host &&
            other.port == port &&
            other.keyType == keyType &&
            other.fingerprint == fingerprint &&
            other.trustedAt == trustedAt &&
            other.updatedAt == updatedAt);
  }

  @override
  int get hashCode =>
      Object.hash(host, port, keyType, fingerprint, trustedAt, updatedAt);
}

/// Result of comparing a presented SSH host fingerprint with local trust.
class HostTrustDecision {
  const HostTrustDecision({
    required this.status,
    required this.host,
    required this.port,
    required this.presentedKeyType,
    required this.presentedFingerprint,
    this.existingTrusted,
  });

  final HostTrustStatus status;
  final String host;
  final int port;
  final String presentedKeyType;
  final String presentedFingerprint;
  final HostFingerprint? existingTrusted;

  bool get isTrusted => status == HostTrustStatus.trusted;

  bool get isChanged => status == HostTrustStatus.mismatchChanged;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HostTrustDecision &&
            other.status == status &&
            other.host == host &&
            other.port == port &&
            other.presentedKeyType == presentedKeyType &&
            other.presentedFingerprint == presentedFingerprint &&
            other.existingTrusted == existingTrusted);
  }

  @override
  int get hashCode => Object.hash(
    status,
    host,
    port,
    presentedKeyType,
    presentedFingerprint,
    existingTrusted,
  );
}
