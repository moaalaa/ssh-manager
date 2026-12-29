import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_lock/presentation/app_lock_providers.dart';
import '../../projects/data/drift_project_repository.dart';
import '../../sessions/presentation/sessions_providers.dart';
import '../../ssh/domain/host_fingerprint.dart';
import '../../ssh/domain/ssh_transport.dart';
import '../../ssh_keys/domain/ssh_key_usage.dart';
import '../../ssh_keys/presentation/ssh_keys_providers.dart';
import '../data/drift_server_repository.dart';
import '../domain/server.dart';
import '../domain/server_contracts.dart';
import '../domain/server_credential_store.dart';
import '../domain/server_group.dart';
import '../domain/server_management_service.dart';
import '../domain/server_repository.dart';
import '../domain/server_summary.dart';
import '../domain/server_tag.dart';
import '../domain/server_validator.dart';
import '../domain/ssh_config_import_service.dart';

/// Shared Drift repository implementing both [ServerRepository] and
/// [SshKeyUsageLookup].
final driftServerRepositoryProvider = Provider<DriftServerRepository>(
  (ref) => DriftServerRepository(ref.watch(appDatabaseProvider)),
);

final serverRepositoryProvider = Provider<ServerRepository>(
  (ref) => ref.watch(driftServerRepositoryProvider),
);

final serverCredentialStoreProvider = Provider<ServerCredentialStore>(
  (ref) => ServerCredentialStore(ref.watch(secretStoreProvider)),
);

final serverProjectCountProvider = Provider<ServerProjectCountProvider>(
  (ref) => DriftProjectRepository(ref.watch(appDatabaseProvider)),
);

final serverConnectionStatusProvider = Provider<ServerConnectionStatusProvider>(
  (ref) => ref.watch(sessionRegistryProvider),
);

final serverManagementServiceProvider = Provider<ServerManagementService>((
  ref,
) {
  return ServerManagementService(
    serverRepository: ref.watch(serverRepositoryProvider),
    credentialStore: ref.watch(serverCredentialStoreProvider),
    sshKeyLibrary: ref.watch(sshKeyLibraryServiceProvider),
    sshConnectionService: ref.watch(sshConnectionServiceProvider),
    projectCountProvider: ref.watch(serverProjectCountProvider),
    connectionStatusProvider: ref.watch(serverConnectionStatusProvider),
    idGenerator: ref.watch(idGeneratorProvider),
    clock: ref.watch(clockProvider),
  );
});

final sshConfigImportServiceProvider = Provider<SshConfigImportService>((ref) {
  return SshConfigImportService(
    serverManagementService: ref.watch(serverManagementServiceProvider),
  );
});

/// Immutable UI state for the Servers list screen including search & filters.
class ServersListState {
  const ServersListState({
    required this.summaries,
    required this.groups,
    required this.tags,
    this.searchQuery = '',
    this.selectedGroupId,
    this.selectedTagId,
  });

  final List<ServerSummary> summaries;
  final List<ServerGroup> groups;
  final List<ServerTag> tags;
  final String searchQuery;
  final String? selectedGroupId;
  final String? selectedTagId;

  ServersListState copyWith({
    List<ServerSummary>? summaries,
    List<ServerGroup>? groups,
    List<ServerTag>? tags,
    String? searchQuery,
    String? selectedGroupId,
    bool clearGroup = false,
    String? selectedTagId,
    bool clearTag = false,
  }) {
    return ServersListState(
      summaries: summaries ?? this.summaries,
      groups: groups ?? this.groups,
      tags: tags ?? this.tags,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedGroupId: clearGroup
          ? null
          : (selectedGroupId ?? this.selectedGroupId),
      selectedTagId: clearTag ? null : (selectedTagId ?? this.selectedTagId),
    );
  }
}

/// Coordinates Servers list, search, group/tag filtering, and CRUD refreshes.
class ServersController extends AsyncNotifier<ServersListState> {
  @override
  Future<ServersListState> build() async {
    final catalog = await ref
        .watch(serverManagementServiceProvider)
        .loadCatalog();
    return ServersListState(
      summaries: catalog.summaries,
      groups: catalog.groups,
      tags: catalog.tags,
    );
  }

  Future<void> refresh() async {
    final current = state.value;
    final catalog = await ref
        .read(serverManagementServiceProvider)
        .loadCatalog();
    if (!ref.mounted) {
      return;
    }
    final validGroupIds = catalog.groups.map((g) => g.id).toSet();
    final validTagIds = catalog.tags.map((t) => t.id).toSet();
    state = AsyncData<ServersListState>(
      ServersListState(
        summaries: catalog.summaries,
        groups: catalog.groups,
        tags: catalog.tags,
        searchQuery: current?.searchQuery ?? '',
        selectedGroupId:
            current?.selectedGroupId != null &&
                validGroupIds.contains(current!.selectedGroupId)
            ? current.selectedGroupId
            : null,
        selectedTagId:
            current?.selectedTagId != null &&
                validTagIds.contains(current!.selectedTagId)
            ? current.selectedTagId
            : null,
      ),
    );
  }

  void setSearchQuery(String query) {
    final current = state.value;
    if (current == null) {
      return;
    }
    state = AsyncData<ServersListState>(current.copyWith(searchQuery: query));
  }

  void toggleGroupFilter(String groupId) {
    final current = state.value;
    if (current == null) {
      return;
    }
    final clear = current.selectedGroupId == groupId;
    state = AsyncData<ServersListState>(
      current.copyWith(
        selectedGroupId: clear ? null : groupId,
        clearGroup: clear,
      ),
    );
  }

  void toggleTagFilter(String tagId) {
    final current = state.value;
    if (current == null) {
      return;
    }
    final clear = current.selectedTagId == tagId;
    state = AsyncData<ServersListState>(
      current.copyWith(selectedTagId: clear ? null : tagId, clearTag: clear),
    );
  }

  void clearFilters() {
    final current = state.value;
    if (current == null) {
      return;
    }
    state = AsyncData<ServersListState>(
      current.copyWith(searchQuery: '', clearGroup: true, clearTag: true),
    );
  }

  Future<Server> saveServer(ServerDraft draft) async {
    final saved = await ref
        .read(serverManagementServiceProvider)
        .saveServer(draft);
    if (ref.mounted) {
      await refresh();
    }
    return saved;
  }

  Future<void> deleteServer(String serverId) async {
    await ref.read(serverManagementServiceProvider).deleteServer(serverId);
    if (ref.mounted) {
      await refresh();
    }
  }

  Future<ServerGroup> saveGroup({
    String? existingId,
    required String name,
  }) async {
    final group = await ref
        .read(serverManagementServiceProvider)
        .saveGroup(existingId: existingId, name: name);
    if (ref.mounted) {
      await refresh();
    }
    return group;
  }

  Future<void> deleteGroup(String groupId) async {
    await ref.read(serverManagementServiceProvider).deleteGroup(groupId);
    if (ref.mounted) {
      await refresh();
    }
  }

  Future<ServerTag> saveTag({String? existingId, required String name}) async {
    final tag = await ref
        .read(serverManagementServiceProvider)
        .saveTag(existingId: existingId, name: name);
    if (ref.mounted) {
      await refresh();
    }
    return tag;
  }

  Future<void> deleteTag(String tagId) async {
    await ref.read(serverManagementServiceProvider).deleteTag(tagId);
    if (ref.mounted) {
      await refresh();
    }
  }

  Future<SshTestResult> testDraftConnection(
    ServerDraft draft, {
    String? ephemeralPassphrase,
  }) {
    return ref
        .read(serverManagementServiceProvider)
        .testDraftConnection(draft, ephemeralPassphrase: ephemeralPassphrase);
  }

  Future<SshTestResult> trustHostAndRetest(
    ServerDraft draft,
    HostTrustDecision decision, {
    String? ephemeralPassphrase,
  }) {
    return ref
        .read(serverManagementServiceProvider)
        .trustHostAndRetest(
          draft,
          decision,
          ephemeralPassphrase: ephemeralPassphrase,
        );
  }
}

final serversControllerProvider =
    AsyncNotifierProvider<ServersController, ServersListState>(
      ServersController.new,
    );
