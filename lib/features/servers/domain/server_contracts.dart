import '../../ssh/domain/connection_status.dart';

/// Explicit feature contract for resolving associated Project counts per Server.
///
/// Stage 3 binds [ZeroServerProjectCountProvider]; Stage 4 swaps in the
/// Drift-backed Projects count query without changing Server UI code.
abstract interface class ServerProjectCountProvider {
  Future<Map<String, int>> getProjectCountsByServer();
}

/// Stage 3 default [ServerProjectCountProvider] reporting `0` projects until
/// Stage 4 implements Projects.
class ZeroServerProjectCountProvider implements ServerProjectCountProvider {
  const ZeroServerProjectCountProvider();

  @override
  Future<Map<String, int>> getProjectCountsByServer() async =>
      const <String, int>{};
}

/// Explicit feature contract for resolving live connection status per Server.
///
/// Stage 3 binds [DisconnectedServerConnectionStatusProvider]; Stages 5–6 swap
/// in the live Session Registry without changing Server UI code.
abstract interface class ServerConnectionStatusProvider {
  ConnectionStatus statusForServer(String serverId);
}

/// Stage 3 default [ServerConnectionStatusProvider] truthfully reporting
/// [ConnectionStatus.disconnected] until interactive sessions exist.
class DisconnectedServerConnectionStatusProvider
    implements ServerConnectionStatusProvider {
  const DisconnectedServerConnectionStatusProvider();

  @override
  ConnectionStatus statusForServer(String serverId) =>
      ConnectionStatus.disconnected;
}
