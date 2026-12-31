import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_lock/presentation/app_lock_providers.dart';
import '../../projects/domain/project.dart';
import '../../projects/presentation/projects_providers.dart';
import '../../servers/domain/server.dart';
import '../../servers/presentation/servers_providers.dart';
import '../../ssh/domain/auth_method.dart';
import '../../ssh/domain/ssh_transport.dart';
import '../../ssh_keys/presentation/ssh_keys_providers.dart';
import '../data/dartssh2_pty_transport.dart';
import '../data/drift_command_history_repository.dart';
import '../domain/command_history.dart';
import '../domain/command_history_repository.dart';
import '../domain/terminal_pty_channel.dart';

/// Drift-backed Project-level Command History repository (schema v5).
final commandHistoryRepositoryProvider = Provider<CommandHistoryRepository>(
  (ref) => DriftCommandHistoryRepository(ref.watch(appDatabaseProvider)),
);

/// Loaded Project-level Command History entries (shared across tabs).
final projectCommandHistoryProvider =
    FutureProvider.family<List<CommandHistoryEntry>, String>((ref, projectId) {
      return ref
          .watch(commandHistoryRepositoryProvider)
          .listForProject(projectId);
    });

/// Overridable PTY transport provider (`DartSshPtyTransport` in production,
/// fake in automated tests).
final terminalPtyTransportProvider = Provider<TerminalPtyTransport>(
  (ref) => const DartSshPtyTransport(),
);

/// Loaded non-secret context needed to display and launch a Project Terminal.
class ProjectTerminalTarget {
  const ProjectTerminalTarget({required this.project, required this.server});

  final Project project;
  final Server server;
}

final projectTerminalTargetProvider =
    FutureProvider.family<
      ProjectTerminalTarget?,
      ({String serverId, String projectId})
    >((ref, args) async {
      final project = await ref
          .watch(projectRepositoryProvider)
          .getProjectById(args.projectId);
      final server = await ref
          .watch(serverRepositoryProvider)
          .getServerById(args.serverId);
      if (project == null || server == null) {
        return null;
      }
      return ProjectTerminalTarget(project: project, server: server);
    });

/// Resolves a transient [SshConnectionRequest] in memory from stored server
/// credentials or the shared SSH Key Library.
Future<SshConnectionRequest?> buildTerminalConnectionRequest(
  WidgetRef ref,
  Server server, {
  String? sshKeyIdOverride,
  String? ephemeralPassphrase,
}) async {
  if (server.authMethod == AuthMethod.password) {
    final password = await ref
        .read(serverCredentialStoreProvider)
        .readPassword(server.id);
    return SshConnectionRequest(
      host: server.host,
      port: server.port,
      username: server.username,
      authMethod: AuthMethod.password,
      password: password,
    );
  }

  final keyId = sshKeyIdOverride ?? server.sshKeyId;
  if (keyId == null || keyId.isEmpty) {
    return null;
  }
  final loaded = await ref
      .read(sshKeyLibraryServiceProvider)
      .loadKeyForConnection(keyId);
  if (loaded == null) {
    return null;
  }
  final passphrase =
      (ephemeralPassphrase != null && ephemeralPassphrase.isNotEmpty)
      ? ephemeralPassphrase
      : loaded.savedPassphrase;
  return SshConnectionRequest(
    host: server.host,
    port: server.port,
    username: server.username,
    authMethod: AuthMethod.privateKey,
    privateKeyBytes: loaded.keyBytes,
    passphrase: passphrase,
  );
}
