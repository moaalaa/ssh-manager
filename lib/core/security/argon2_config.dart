/// Immutable Argon2id KDF parameters shared by PIN verification and
/// encrypted backup envelopes (ADR-0009).
class Argon2Config {
  const Argon2Config({
    required this.memoryKib,
    required this.iterations,
    required this.parallelism,
    this.hashLength = 32,
  });

  /// OWASP recommended minimum memory-hard Argon2id baseline (~19 MiB).
  static const Argon2Config owaspDefault = Argon2Config(
    memoryKib: 19456,
    iterations: 2,
    parallelism: 2,
    hashLength: 32,
  );

  final int memoryKib;
  final int iterations;
  final int parallelism;
  final int hashLength;

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'memoryKib': memoryKib,
      'iterations': iterations,
      'parallelism': parallelism,
      'hashLength': hashLength,
    };
  }

  factory Argon2Config.fromJson(Map<String, Object?> json) {
    final memoryKib = json['memoryKib'];
    final iterations = json['iterations'];
    final parallelism = json['parallelism'];
    final hashLength = json['hashLength'] ?? 32;

    if (memoryKib is! int ||
        iterations is! int ||
        parallelism is! int ||
        hashLength is! int ||
        memoryKib <= 0 ||
        iterations <= 0 ||
        parallelism <= 0 ||
        hashLength <= 0) {
      throw const FormatException('Invalid Argon2Config parameters');
    }

    return Argon2Config(
      memoryKib: memoryKib,
      iterations: iterations,
      parallelism: parallelism,
      hashLength: hashLength,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Argon2Config &&
            other.memoryKib == memoryKib &&
            other.iterations == iterations &&
            other.parallelism == parallelism &&
            other.hashLength == hashLength);
  }

  @override
  int get hashCode =>
      Object.hash(memoryKib, iterations, parallelism, hashLength);
}
