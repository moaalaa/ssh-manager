import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/id/id_generator.dart';
import '../../../core/storage/models/ssh_key_metadata.dart';
import '../../app_lock/presentation/app_lock_providers.dart';
import '../../projects/data/drift_project_repository.dart';
import '../../servers/data/drift_server_repository.dart';
import '../../ssh/data/dartssh2_transport.dart';
import '../../ssh/data/drift_trusted_host_repository.dart';
import '../../ssh/domain/host_trust_verifier.dart';
import '../../ssh/domain/ssh_connection_service.dart';
import '../../ssh/domain/ssh_transport.dart';
import '../../ssh/domain/trusted_host_repository.dart';
import '../data/file_picker_device_file_picker.dart';
import '../domain/device_file_picker.dart';
import '../domain/ssh_key_library_service.dart';
import '../domain/ssh_key_usage.dart';

/// Pure-Dart ID generator provider (overridable in tests).
final idGeneratorProvider = Provider<IdGenerator>((ref) => RandomIdGenerator());

/// Device file picker provider (overridable in tests).
final deviceFilePickerProvider = Provider<DeviceFilePicker>(
  (ref) => const FilePickerDeviceFilePicker(),
);

/// SSH transport adapter provider (overridable with fake in tests).
final sshTransportProvider = Provider<SshTransport>(
  (ref) => const DartSshTransport(),
);

/// Trusted host fingerprint repository backed by Drift schema v2.
final trustedHostRepositoryProvider = Provider<TrustedHostRepository>(
  (ref) => DriftTrustedHostRepository(ref.watch(appDatabaseProvider)),
);

/// Host fingerprint verification service.
final hostTrustVerifierProvider = Provider<HostTrustVerifier>((ref) {
  return HostTrustVerifier(
    repository: ref.watch(trustedHostRepositoryProvider),
    clock: ref.watch(clockProvider),
  );
});

/// High-level SSH connection testing and host-trust coordinator.
final sshConnectionServiceProvider = Provider<SshConnectionService>((ref) {
  return SshConnectionService(
    transport: ref.watch(sshTransportProvider),
    trustVerifier: ref.watch(hostTrustVerifierProvider),
    diagnostics: ref.watch(diagnosticRepositoryProvider),
    redactor: ref.watch(secretRedactorProvider),
  );
});

/// Combines referencing Servers (Stage 3) and Projects (Stage 4) when
/// checking SSH key usage prior to deletion.
class CompositeSshKeyUsageLookup implements SshKeyUsageLookup {
  const CompositeSshKeyUsageLookup(this._lookups);

  final List<SshKeyUsageLookup> _lookups;

  @override
  Future<List<SshKeyUsageReference>> findUsages(String keyId) async {
    final results = <SshKeyUsageReference>[];
    for (final lookup in _lookups) {
      results.addAll(await lookup.findUsages(keyId));
    }
    return List<SshKeyUsageReference>.unmodifiable(results);
  }
}

/// Key usage lookup combining [DriftServerRepository] and
/// [DriftProjectRepository].
final sshKeyUsageLookupProvider = Provider<SshKeyUsageLookup>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return CompositeSshKeyUsageLookup(<SshKeyUsageLookup>[
    DriftServerRepository(db),
    DriftProjectRepository(db),
  ]);
});

/// Shared SSH Key Library service.
final sshKeyLibraryServiceProvider = Provider<SshKeyLibraryService>((ref) {
  return SshKeyLibraryService(
    metadataRepository: ref.watch(sshKeyMetadataRepositoryProvider),
    keyMaterialStore: ref.watch(keyMaterialStoreProvider),
    sshTransport: ref.watch(sshTransportProvider),
    usageLookup: ref.watch(sshKeyUsageLookupProvider),
    idGenerator: ref.watch(idGeneratorProvider),
    clock: ref.watch(clockProvider),
  );
});

/// Coordinates the shared SSH Key Library list and mutations.
class SshKeysController extends AsyncNotifier<List<SshKeyMetadata>> {
  @override
  Future<List<SshKeyMetadata>> build() async {
    return ref.watch(sshKeyLibraryServiceProvider).listKeys();
  }

  Future<void> refresh() async {
    final keys = await ref.read(sshKeyLibraryServiceProvider).listKeys();
    if (!ref.mounted) {
      return;
    }
    state = AsyncData<List<SshKeyMetadata>>(keys);
  }

  Future<SshKeyMetadata> importKey({
    required String name,
    required List<int> keyBytes,
    String? passphrase,
    bool savePassphrase = true,
  }) async {
    final imported = await ref
        .read(sshKeyLibraryServiceProvider)
        .importKey(
          name: name,
          keyBytes: keyBytes,
          passphrase: passphrase,
          savePassphrase: savePassphrase,
        );
    if (ref.mounted) {
      await refresh();
    }
    return imported;
  }

  Future<SshKeyMetadata> replaceKey({
    required String keyId,
    required List<int> newKeyBytes,
    String? newName,
    String? passphrase,
    bool savePassphrase = true,
  }) async {
    final updated = await ref
        .read(sshKeyLibraryServiceProvider)
        .replaceKey(
          keyId: keyId,
          newKeyBytes: newKeyBytes,
          newName: newName,
          passphrase: passphrase,
          savePassphrase: savePassphrase,
        );
    if (ref.mounted) {
      await refresh();
    }
    return updated;
  }

  Future<List<SshKeyUsageReference>> getUsages(String keyId) {
    return ref.read(sshKeyLibraryServiceProvider).getUsages(keyId);
  }

  Future<void> deleteKey(String keyId) async {
    await ref.read(sshKeyLibraryServiceProvider).deleteKey(keyId);
    if (ref.mounted) {
      await refresh();
    }
  }
}

final sshKeysControllerProvider =
    AsyncNotifierProvider<SshKeysController, List<SshKeyMetadata>>(
      SshKeysController.new,
    );
