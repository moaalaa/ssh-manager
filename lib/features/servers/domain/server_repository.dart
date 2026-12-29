import 'server.dart';
import 'server_group.dart';
import 'server_tag.dart';

/// Persistence contract for Servers, Server Groups, and Server Tags.
abstract interface class ServerRepository {
  Future<List<Server>> listServers();

  Future<Server?> getServerById(String id);

  Future<void> upsertServer(Server server);

  Future<void> deleteServer(String id);

  Future<List<Server>> findServersUsingKey(String sshKeyId);

  Future<List<ServerGroup>> listGroups();

  Future<void> upsertGroup(ServerGroup group);

  Future<void> deleteGroup(String id);

  Future<List<ServerTag>> listTags();

  Future<void> upsertTag(ServerTag tag);

  Future<void> deleteTag(String id);
}
