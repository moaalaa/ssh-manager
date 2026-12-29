import '../../ssh/domain/connection_status.dart';
import '../../terminal/domain/terminal_session_state.dart';

/// Immutable snapshot of a live or active SSH session listed in the global
/// Active Sessions registry (`Product Requirements §5.5`).
class ActiveSessionEntry {
  const ActiveSessionEntry({
    required this.tabId,
    required this.serverId,
    required this.serverName,
    required this.projectId,
    required this.projectName,
    required this.tabName,
    required this.phase,
    required this.connectionStatus,
    required this.isRunningCommand,
    required this.sessionGeneration,
    required this.currentPath,
    required this.notifyOnCommandComplete,
  });

  final String tabId;
  final String serverId;
  final String serverName;
  final String projectId;
  final String projectName;
  final String tabName;
  final TerminalSessionPhase phase;
  final ConnectionStatus connectionStatus;
  final bool isRunningCommand;
  final int sessionGeneration;
  final String currentPath;
  final bool notifyOnCommandComplete;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ActiveSessionEntry &&
            other.tabId == tabId &&
            other.serverId == serverId &&
            other.serverName == serverName &&
            other.projectId == projectId &&
            other.projectName == projectName &&
            other.tabName == tabName &&
            other.phase == phase &&
            other.connectionStatus == connectionStatus &&
            other.isRunningCommand == isRunningCommand &&
            other.sessionGeneration == sessionGeneration &&
            other.currentPath == currentPath &&
            other.notifyOnCommandComplete == notifyOnCommandComplete);
  }

  @override
  int get hashCode => Object.hash(
    tabId,
    serverId,
    serverName,
    projectId,
    projectName,
    tabName,
    phase,
    connectionStatus,
    isRunningCommand,
    sessionGeneration,
    currentPath,
    notifyOnCommandComplete,
  );
}
