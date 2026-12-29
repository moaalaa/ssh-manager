import 'connection_behavior.dart';

/// Pure-Dart launch contract handed from Projects to Terminal/Sessions
/// (Stages 5–6) without depending on terminal widgets.
class ProjectLaunchConfig {
  const ProjectLaunchConfig({
    required this.projectId,
    required this.serverId,
    required this.remotePath,
    required this.connectionBehavior,
    this.sshKeyId,
    required this.notifyOnCommandComplete,
  });

  final String projectId;
  final String serverId;
  final String remotePath;
  final ConnectionBehavior connectionBehavior;
  final String? sshKeyId;
  final bool notifyOnCommandComplete;
}

/// Stable contract describing inserting a Shortcut into Terminal Command Input.
///
/// Selecting a Shortcut ALWAYS inserts text for review and NEVER executes it
/// automatically (`Product Requirements §4.1`).
class ShortcutInsertionRequest {
  const ShortcutInsertionRequest({
    required this.command,
    this.autoExecute = false,
  }) : assert(!autoExecute, 'Shortcuts must never auto-execute.');

  final String command;
  final bool autoExecute;
}

/// Pure-Dart cursor insertion helper reused by the Terminal input in Stages 5/7.
class ShortcutInputBuffer {
  const ShortcutInputBuffer._();

  static ({String text, int cursorOffset}) insertAtCursor({
    required String currentText,
    required int cursorOffset,
    required ShortcutInsertionRequest request,
  }) {
    final safeOffset = cursorOffset.clamp(0, currentText.length);
    final before = currentText.substring(0, safeOffset);
    final after = currentText.substring(safeOffset);
    final updated = '$before${request.command}$after';
    return (text: updated, cursorOffset: safeOffset + request.command.length);
  }
}
