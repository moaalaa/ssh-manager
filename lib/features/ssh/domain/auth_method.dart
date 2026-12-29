/// Supported SSH authentication methods for a Server.
///
/// Persisted exclusively by explicit stable string [value] — never `.index`.
enum AuthMethod {
  password('password'),
  privateKey('private_key');

  const AuthMethod(this.value);

  final String value;

  static AuthMethod fromValue(String value) {
    return AuthMethod.values.firstWhere(
      (method) => method.value == value,
      orElse: () => throw FormatException('Unknown AuthMethod: $value'),
    );
  }
}
