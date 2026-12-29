import '../../../core/id/id_generator.dart';
import '../../../core/time/clock.dart';
import '../../ssh/domain/auth_method.dart';
import '../../ssh/domain/host_fingerprint.dart';
import '../../ssh/domain/ssh_connection_service.dart';
import '../../ssh/domain/ssh_transport.dart';
import '../../ssh_keys/domain/ssh_key_library_service.dart';
import 'server.dart';
import 'server_contracts.dart';
import 'server_credential_store.dart';
import 'server_group.dart';
import 'server_repository.dart';
import 'server_summary.dart';
import 'server_tag.dart';
import 'server_validator.dart';

/// Raised when saving invalid server, group, or tag inputs.
class ServerValidationException implements Exception {
  const ServerValidationException(this.errors);

  final Set<ServerValidationErrorCode> errors;

  @override
  String toString() =>
      'ServerValidationException(${errors.map((e) => e.value).join(', ')})';
}

/// Snapshot of servers, groups, and tags used by list/filter UI.
class ServersCatalog {
  const ServersCatalog({
    required this.summaries,
    required this.groups,
    required this.tags,
  });

  final List<ServerSummary> summaries;
  final List<ServerGroup> groups;
  final List<ServerTag> tags;
}

/// Coordinates Server, Group, and Tag CRUD, credential storage lifecycle, and
/// truthful draft Test Connection without persisting unsaved form values.
class ServerManagementService {
  const ServerManagementService({
    required this._serverRepository,
    required this._credentialStore,
    required this._sshKeyLibrary,
    required this._sshConnectionService,
    required this._projectCountProvider,
    required this._connectionStatusProvider,
    required this._idGenerator,
    required this._clock,
    this.validator = const ServerValidator(),
  });

  final ServerRepository _serverRepository;
  final ServerCredentialStore _credentialStore;
  final SshKeyLibraryService _sshKeyLibrary;
  final SshConnectionService _sshConnectionService;
  final ServerProjectCountProvider _projectCountProvider;
  final ServerConnectionStatusProvider _connectionStatusProvider;
  final IdGenerator _idGenerator;
  final Clock _clock;
  final ServerValidator validator;

  Future<ServersCatalog> loadCatalog() async {
    final servers = await _serverRepository.listServers();
    final groups = await _serverRepository.listGroups();
    final tags = await _serverRepository.listTags();
    final keys = await _sshKeyLibrary.listKeys();
    final projectCounts = await _projectCountProvider
        .getProjectCountsByServer();

    final groupMap = <String, ServerGroup>{
      for (final group in groups) group.id: group,
    };
    final tagMap = <String, ServerTag>{for (final tag in tags) tag.id: tag};
    final keyNameMap = <String, String>{
      for (final key in keys) key.id: key.name,
    };

    final summaries = servers
        .map((server) {
          final resolvedTags = server.tagIds
              .map((id) => tagMap[id])
              .whereType<ServerTag>()
              .toList(growable: false);
          return ServerSummary(
            server: server,
            group: server.groupId == null ? null : groupMap[server.groupId!],
            tags: resolvedTags,
            sshKeyName: server.sshKeyId == null
                ? null
                : keyNameMap[server.sshKeyId!],
            projectCount: projectCounts[server.id] ?? 0,
            connectionStatus: _connectionStatusProvider.statusForServer(
              server.id,
            ),
          );
        })
        .toList(growable: false);

    return ServersCatalog(
      summaries: List<ServerSummary>.unmodifiable(summaries),
      groups: List<ServerGroup>.unmodifiable(groups),
      tags: List<ServerTag>.unmodifiable(tags),
    );
  }

  /// Applies case-insensitive search plus optional group and tag filters.
  List<ServerSummary> filterSummaries(
    List<ServerSummary> all, {
    String query = '',
    String? groupId,
    String? tagId,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    return all
        .where((summary) {
          if (groupId != null && summary.server.groupId != groupId) {
            return false;
          }
          if (tagId != null && !summary.server.tagIds.contains(tagId)) {
            return false;
          }
          if (normalizedQuery.isEmpty) {
            return true;
          }
          final server = summary.server;
          if (server.name.toLowerCase().contains(normalizedQuery) ||
              server.host.toLowerCase().contains(normalizedQuery) ||
              server.username.toLowerCase().contains(normalizedQuery)) {
            return true;
          }
          if (summary.group != null &&
              summary.group!.name.toLowerCase().contains(normalizedQuery)) {
            return true;
          }
          return summary.tags.any(
            (tag) => tag.name.toLowerCase().contains(normalizedQuery),
          );
        })
        .toList(growable: false);
  }

  Future<Server?> getServerById(String id) =>
      _serverRepository.getServerById(id);

  Future<bool> hasSavedPassword(String serverId) =>
      _credentialStore.hasPassword(serverId);

  /// Validates and persists a [ServerDraft].
  ///
  /// Passwords are written strictly to [ServerCredentialStore] (`SecretStore`).
  /// Switching from [AuthMethod.password] to [AuthMethod.privateKey] deletes
  /// any previously stored password.
  Future<Server> saveServer(ServerDraft draft) async {
    final existing = draft.existingServerId == null
        ? null
        : await _serverRepository.getServerById(draft.existingServerId!);
    final hasExistingPassword = existing == null
        ? false
        : await _credentialStore.hasPassword(existing.id);

    final effectiveDraft = ServerDraft(
      existingServerId: draft.existingServerId,
      name: draft.name,
      host: draft.host,
      port: draft.port,
      username: draft.username,
      authMethod: draft.authMethod,
      password: draft.password,
      hasExistingSavedPassword:
          draft.hasExistingSavedPassword || hasExistingPassword,
      sshKeyId: draft.sshKeyId,
      groupId: draft.groupId,
      tagIds: draft.tagIds,
    );

    final validation = validator.validate(effectiveDraft);
    if (!validation.isValid) {
      throw ServerValidationException(validation.errors);
    }

    final now = _clock.now().toUtc();
    final id = existing?.id ?? _idGenerator.nextId();
    final server = Server(
      id: id,
      name: draft.name.trim(),
      host: draft.host.trim(),
      port: draft.port!,
      username: draft.username.trim(),
      authMethod: draft.authMethod,
      sshKeyId: draft.authMethod == AuthMethod.privateKey
          ? draft.sshKeyId?.trim()
          : null,
      groupId: (draft.groupId == null || draft.groupId!.trim().isEmpty)
          ? null
          : draft.groupId!.trim(),
      tagIds: List<String>.unmodifiable(draft.tagIds.toSet().toList()),
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    if (draft.authMethod == AuthMethod.password) {
      if (draft.password != null && draft.password!.isNotEmpty) {
        await _credentialStore.savePassword(id, draft.password!);
      }
    } else {
      await _credentialStore.deletePassword(id);
    }

    await _serverRepository.upsertServer(server);
    return server;
  }

  /// Deletes the server record, its tag links (cascade), and its stored SSH
  /// password in [SecretStore]. Shared SSH keys remain untouched.
  Future<void> deleteServer(String serverId) async {
    await _credentialStore.deletePassword(serverId);
    await _serverRepository.deleteServer(serverId);
  }

  /// Builds a transient [SshConnectionRequest] and runs a truthful connection
  /// test **without persisting** unsaved server fields or passwords.
  Future<SshTestResult> testDraftConnection(
    ServerDraft draft, {
    String? ephemeralPassphrase,
  }) async {
    final request = await _buildTransientRequest(
      draft,
      ephemeralPassphrase: ephemeralPassphrase,
    );
    if (request == null) {
      return const SshTestResult.failure(
        failureKind: SshTestFailureKind.invalidPrivateKey,
        sanitizedDetail: 'Selected SSH key could not be loaded.',
      );
    }
    return _sshConnectionService.testConnection(request);
  }

  /// Persists explicit user trust for [decision] and immediately re-tests
  /// the unsaved [draft] without saving the server record itself.
  Future<SshTestResult> trustHostAndRetest(
    ServerDraft draft,
    HostTrustDecision decision, {
    String? ephemeralPassphrase,
  }) async {
    final request = await _buildTransientRequest(
      draft,
      ephemeralPassphrase: ephemeralPassphrase,
    );
    if (request == null) {
      return const SshTestResult.failure(
        failureKind: SshTestFailureKind.invalidPrivateKey,
        sanitizedDetail: 'Selected SSH key could not be loaded.',
      );
    }
    return _sshConnectionService.trustAndRetest(request, decision);
  }

  Future<SshConnectionRequest?> _buildTransientRequest(
    ServerDraft draft, {
    String? ephemeralPassphrase,
  }) async {
    String? password;
    List<int>? keyBytes;
    String? passphrase;

    if (draft.authMethod == AuthMethod.password) {
      if (draft.password != null && draft.password!.isNotEmpty) {
        password = draft.password;
      } else if (draft.existingServerId != null) {
        password = await _credentialStore.readPassword(draft.existingServerId!);
      }
    } else {
      final keyId = draft.sshKeyId;
      if (keyId == null || keyId.trim().isEmpty) {
        return null;
      }
      final loaded = await _sshKeyLibrary.loadKeyForConnection(keyId.trim());
      if (loaded == null) {
        return null;
      }
      keyBytes = loaded.keyBytes;
      passphrase =
          (ephemeralPassphrase != null && ephemeralPassphrase.isNotEmpty)
          ? ephemeralPassphrase
          : loaded.savedPassphrase;
    }

    return SshConnectionRequest(
      host: draft.host.trim(),
      port: draft.port ?? 22,
      username: draft.username.trim(),
      authMethod: draft.authMethod,
      password: password,
      privateKeyBytes: keyBytes,
      passphrase: passphrase,
    );
  }

  Future<ServerGroup> saveGroup({
    String? existingId,
    required String name,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('Group name cannot be empty.');
    }
    final existing = existingId == null
        ? null
        : (await _serverRepository.listGroups())
              .where((g) => g.id == existingId)
              .firstOrNull;
    final now = _clock.now().toUtc();
    final group = ServerGroup(
      id: existing?.id ?? _idGenerator.nextId(),
      name: trimmed,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );
    await _serverRepository.upsertGroup(group);
    return group;
  }

  Future<void> deleteGroup(String groupId) =>
      _serverRepository.deleteGroup(groupId);

  Future<ServerTag> saveTag({String? existingId, required String name}) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('Tag name cannot be empty.');
    }
    final existing = existingId == null
        ? null
        : (await _serverRepository.listTags())
              .where((t) => t.id == existingId)
              .firstOrNull;
    final now = _clock.now().toUtc();
    final tag = ServerTag(
      id: existing?.id ?? _idGenerator.nextId(),
      name: trimmed,
      createdAt: existing?.createdAt ?? now,
    );
    await _serverRepository.upsertTag(tag);
    return tag;
  }

  Future<void> deleteTag(String tagId) => _serverRepository.deleteTag(tagId);
}
