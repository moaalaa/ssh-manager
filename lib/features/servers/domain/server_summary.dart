import '../../ssh/domain/connection_status.dart';
import 'server.dart';
import 'server_group.dart';
import 'server_tag.dart';

/// Read model for displaying a Server in list and detail views.
class ServerSummary {
  const ServerSummary({
    required this.server,
    this.group,
    this.tags = const <ServerTag>[],
    this.sshKeyName,
    required this.projectCount,
    required this.connectionStatus,
  });

  final Server server;
  final ServerGroup? group;
  final List<ServerTag> tags;
  final String? sshKeyName;
  final int projectCount;
  final ConnectionStatus connectionStatus;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServerSummary &&
            other.server == server &&
            other.group == group &&
            _tagListEquals(other.tags, tags) &&
            other.sshKeyName == sshKeyName &&
            other.projectCount == projectCount &&
            other.connectionStatus == connectionStatus);
  }

  @override
  int get hashCode => Object.hash(
    server,
    group,
    Object.hashAll(tags),
    sshKeyName,
    projectCount,
    connectionStatus,
  );
}

bool _tagListEquals(List<ServerTag> a, List<ServerTag> b) {
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}
