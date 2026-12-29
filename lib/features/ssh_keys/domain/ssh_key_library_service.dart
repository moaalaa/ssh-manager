import '../../../core/id/id_generator.dart';
import '../../../core/security/key_material_store.dart';
import '../../../core/storage/models/ssh_key_metadata.dart';
import '../../../core/storage/ssh_key_metadata_repository.dart';
import '../../../core/time/clock.dart';
import '../../ssh/domain/ssh_transport.dart';
import 'ssh_key_usage.dart';

/// Typed failure codes for SSH Key Library operations.
enum SshKeyLibraryErrorCode {
  invalidName('invalid_name'),
  invalidKey('invalid_key'),
  passphraseRequired('passphrase_required'),
  keyNotFound('key_not_found');

  const SshKeyLibraryErrorCode(this.value);

  final String value;
}

class SshKeyLibraryException implements Exception {
  const SshKeyLibraryException(this.code, [this.message]);

  final SshKeyLibraryErrorCode code;
  final String? message;

  @override
  String toString() =>
      'SshKeyLibraryException(${code.value}${message == null ? '' : ': $message'})';
}

/// Loaded key material bundle returned strictly for in-memory SSH auth.
class LoadedSshKeyMaterial {
  const LoadedSshKeyMaterial({
    required this.metadata,
    required this.keyBytes,
    this.savedPassphrase,
  });

  final SshKeyMetadata metadata;
  final List<int> keyBytes;
  final String? savedPassphrase;
}

/// Coordinates the shared SSH Key Library (`Product Requirements §6.2–6.3`).
///
/// - Imports a secure internal copy into [KeyMaterialStore]; never mutates the
///   original device file.
/// - Offers saving passphrase securely by default (`savePassphrase = true`),
///   while supporting opt-out (`savePassphrase = false`).
/// - Supports key replacement preserving the key ID and references.
/// - Supports usage lookup prior to safe deletion.
class SshKeyLibraryService {
  const SshKeyLibraryService({
    required this._metadataRepository,
    required this._keyMaterialStore,
    required this._sshTransport,
    required this._usageLookup,
    required this._idGenerator,
    required this._clock,
  });

  final SshKeyMetadataRepository _metadataRepository;
  final KeyMaterialStore _keyMaterialStore;
  final SshTransport _sshTransport;
  final SshKeyUsageLookup _usageLookup;
  final IdGenerator _idGenerator;
  final Clock _clock;

  Future<List<SshKeyMetadata>> listKeys() => _metadataRepository.listAll();

  Future<SshKeyMetadata?> getKeyById(String keyId) =>
      _metadataRepository.getById(keyId);

  Future<SshKeyInspection> inspectKeyBytes(
    List<int> keyBytes, {
    String? passphrase,
  }) {
    return _sshTransport.inspectPrivateKey(keyBytes, passphrase: passphrase);
  }

  /// Imports a secure copy of [keyBytes] into the shared Key Library.
  Future<SshKeyMetadata> importKey({
    required String name,
    required List<int> keyBytes,
    String? passphrase,
    bool savePassphrase = true,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw const SshKeyLibraryException(
        SshKeyLibraryErrorCode.invalidName,
        'Key name cannot be empty.',
      );
    }

    final inspection = await _sshTransport.inspectPrivateKey(
      keyBytes,
      passphrase: passphrase,
    );
    if (!inspection.isValid) {
      if (inspection.passphraseRequired) {
        throw SshKeyLibraryException(
          SshKeyLibraryErrorCode.passphraseRequired,
          inspection.errorDetail,
        );
      }
      throw SshKeyLibraryException(
        SshKeyLibraryErrorCode.invalidKey,
        inspection.errorDetail,
      );
    }

    final keyId = _idGenerator.nextId();
    final copiedBytes = List<int>.of(keyBytes, growable: false);
    final storageMode = await _keyMaterialStore.saveKeyBytes(
      keyId: keyId,
      keyBytes: copiedBytes,
    );

    final shouldSavePassphrase =
        inspection.isEncrypted &&
        savePassphrase &&
        passphrase != null &&
        passphrase.isNotEmpty;
    if (shouldSavePassphrase) {
      await _keyMaterialStore.savePassphrase(
        keyId: keyId,
        passphrase: passphrase,
      );
    }

    final now = _clock.now().toUtc();
    final metadata = SshKeyMetadata(
      id: keyId,
      name: trimmedName,
      fingerprint: inspection.fingerprint ?? 'SHA256:unknown',
      keyType: inspection.keyType,
      hasPassphrase: inspection.isEncrypted,
      passphraseSaved: shouldSavePassphrase,
      storageMode: storageMode,
      createdAt: now,
      updatedAt: now,
    );
    await _metadataRepository.upsert(metadata);
    return metadata;
  }

  /// Replaces the private key material for an existing [keyId] while keeping
  /// the ID intact so referencing Servers/Projects remain linked.
  Future<SshKeyMetadata> replaceKey({
    required String keyId,
    required List<int> newKeyBytes,
    String? newName,
    String? passphrase,
    bool savePassphrase = true,
  }) async {
    final existing = await _metadataRepository.getById(keyId);
    if (existing == null) {
      throw const SshKeyLibraryException(
        SshKeyLibraryErrorCode.keyNotFound,
        'SSH key not found.',
      );
    }

    final effectiveName = (newName ?? existing.name).trim();
    if (effectiveName.isEmpty) {
      throw const SshKeyLibraryException(
        SshKeyLibraryErrorCode.invalidName,
        'Key name cannot be empty.',
      );
    }

    final inspection = await _sshTransport.inspectPrivateKey(
      newKeyBytes,
      passphrase: passphrase,
    );
    if (!inspection.isValid) {
      if (inspection.passphraseRequired) {
        throw SshKeyLibraryException(
          SshKeyLibraryErrorCode.passphraseRequired,
          inspection.errorDetail,
        );
      }
      throw SshKeyLibraryException(
        SshKeyLibraryErrorCode.invalidKey,
        inspection.errorDetail,
      );
    }

    final copiedBytes = List<int>.of(newKeyBytes, growable: false);
    final storageMode = await _keyMaterialStore.saveKeyBytes(
      keyId: keyId,
      keyBytes: copiedBytes,
    );

    final shouldSavePassphrase =
        inspection.isEncrypted &&
        savePassphrase &&
        passphrase != null &&
        passphrase.isNotEmpty;
    if (shouldSavePassphrase) {
      await _keyMaterialStore.savePassphrase(
        keyId: keyId,
        passphrase: passphrase,
      );
    } else {
      await _keyMaterialStore.deletePassphrase(keyId);
    }

    final updated = existing.copyWith(
      name: effectiveName,
      fingerprint: inspection.fingerprint ?? 'SHA256:unknown',
      keyType: inspection.keyType,
      hasPassphrase: inspection.isEncrypted,
      passphraseSaved: shouldSavePassphrase,
      storageMode: storageMode,
      updatedAt: _clock.now().toUtc(),
    );
    await _metadataRepository.upsert(updated);
    return updated;
  }

  /// Returns all Servers (and Projects in Stage 4+) referencing [keyId].
  Future<List<SshKeyUsageReference>> getUsages(String keyId) {
    return _usageLookup.findUsages(keyId);
  }

  /// Permanently removes key material, saved passphrase, and metadata.
  Future<void> deleteKey(String keyId) async {
    await _keyMaterialStore.deleteKeyMaterial(keyId);
    await _metadataRepository.delete(keyId);
  }

  /// Loads key bytes and any saved passphrase strictly for active connection
  /// or connection testing.
  Future<LoadedSshKeyMaterial?> loadKeyForConnection(String keyId) async {
    final metadata = await _metadataRepository.getById(keyId);
    if (metadata == null) {
      return null;
    }
    final keyBytes = await _keyMaterialStore.readKeyBytes(
      keyId: keyId,
      mode: metadata.storageMode,
    );
    if (keyBytes == null) {
      return null;
    }
    final savedPassphrase = metadata.passphraseSaved
        ? await _keyMaterialStore.readPassphrase(keyId)
        : null;
    return LoadedSshKeyMaterial(
      metadata: metadata,
      keyBytes: keyBytes,
      savedPassphrase: savedPassphrase,
    );
  }
}
