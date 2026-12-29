import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/features/projects/domain/connection_behavior.dart';
import 'package:ssh_manager/features/projects/domain/project.dart';
import 'package:ssh_manager/features/projects/domain/project_note.dart';
import 'package:ssh_manager/features/projects/domain/project_type.dart';
import 'package:ssh_manager/features/projects/domain/shortcut_insertion_contract.dart';

void main() {
  test('enums round-trip explicit string values and reject unknown', () {
    for (final type in ProjectType.values) {
      expect(ProjectType.fromValue(type.value), type);
    }
    for (final behavior in ConnectionBehavior.values) {
      expect(ConnectionBehavior.fromValue(behavior.value), behavior);
    }
    expect(() => ProjectType.fromValue('rails'), throwsFormatException);
    expect(() => ConnectionBehavior.fromValue('always'), throwsFormatException);
  });

  test('Project and ProjectNote JSON round-trip accurately', () {
    final now = DateTime.utc(2026, 12, 29, 12, 0, 0);
    final project = Project(
      id: 'prj-1',
      serverId: 'srv-1',
      name: 'Shop API',
      remotePath: '/srv/shop',
      projectType: ProjectType.node,
      sshKeyId: 'key-1',
      connectionBehavior: ConnectionBehavior.autoConnect,
      notifyOnCommandComplete: false,
      createdAt: now,
      updatedAt: now,
    );
    expect(Project.fromJson(project.toJson()), project);

    final note = ProjectNote(
      projectId: 'prj-1',
      content: 'Restart PM2 after build',
      updatedAt: now,
    );
    expect(ProjectNote.fromJson(note.toJson()), note);
  });

  test('ShortcutInputBuffer inserts at cursor without auto-execute', () {
    const request = ShortcutInsertionRequest(command: 'git status');
    expect(request.autoExecute, isFalse);

    final result = ShortcutInputBuffer.insertAtCursor(
      currentText: 'cd /app && ',
      cursorOffset: 11,
      request: request,
    );
    expect(result.text, 'cd /app && git status');
    expect(result.cursorOffset, 21);
  });
}
