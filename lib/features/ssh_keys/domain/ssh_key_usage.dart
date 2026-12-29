/// Entity kinds that can reference a shared SSH key in the Key Library.
///
/// Persisted/serialized exclusively by explicit stable string [value] —
/// never `.index`.
enum SshKeyUsageKind {
  server('server'),
  project('project');

  const SshKeyUsageKind(this.value);

  final String value;

  static SshKeyUsageKind fromValue(String value) {
    return SshKeyUsageKind.values.firstWhere(
      (kind) => kind.value == value,
      orElse: () => throw FormatException('Unknown SshKeyUsageKind: $value'),
    );
  }
}

/// Identifies a Server or Project referencing a shared SSH key.
class SshKeyUsageReference {
  const SshKeyUsageReference({
    required this.kind,
    required this.id,
    required this.name,
  });

  final SshKeyUsageKind kind;
  final String id;
  final String name;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SshKeyUsageReference &&
            other.kind == kind &&
            other.id == id &&
            other.name == name);
  }

  @override
  int get hashCode => Object.hash(kind, id, name);
}

/// Contract used by SSH Key Library before deleting a key.
///
/// Stage 3 returns referencing Servers; Stage 4 extends this to also include
/// referencing Projects.
abstract interface class SshKeyUsageLookup {
  Future<List<SshKeyUsageReference>> findUsages(String keyId);
}
