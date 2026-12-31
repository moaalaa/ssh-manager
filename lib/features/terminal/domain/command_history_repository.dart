import 'command_history.dart';

/// Persistence contract for Project-level Command History (Drift schema v5).
abstract class CommandHistoryRepository {
  Future<List<CommandHistoryEntry>> listForProject(String projectId);
  Future<void> record({
    required String id,
    required String projectId,
    required String command,
    required DateTime createdAt,
  });
  Future<void> clearForProject(String projectId);
}
