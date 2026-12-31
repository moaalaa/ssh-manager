import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/features/projects/domain/project_type.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_autocomplete.dart';

void main() {
  test('suggests project-type commands, shortcuts, and history', () {
    final suggestions = TerminalAutocompleteEngine.suggest(
      currentText: 'php art',
      cursorOffset: 7,
      projectType: ProjectType.laravel,
      currentPath: '/var/www/shop',
      projectPath: '/var/www/shop',
      shortcutCommands: const <String>['php artisan horizon:status'],
      historyCommands: const <String>['php artisan about'],
    );
    expect(
      suggestions.map((s) => s.insertText),
      containsAll(<String>['php artisan about', 'php artisan horizon:status']),
    );
  });

  test('suggests paths in path mode and replaces only active token', () {
    final suggestions = TerminalAutocompleteEngine.suggest(
      currentText: 'cd /var/w',
      cursorOffset: 9,
      projectType: ProjectType.custom,
      currentPath: '/var/www/shop',
      projectPath: '/var/www/shop',
      recentOutputLines: const <String>['drwxr-xr-x /var/www/logs'],
    );
    expect(
      suggestions.map((s) => s.insertText),
      containsAll(<String>['/var/www/shop', '/var/www/logs']),
    );

    final applied = TerminalAutocompleteEngine.applySuggestion(
      currentText: 'cd /var/w',
      cursorOffset: 9,
      suggestion: suggestions.first,
    );
    expect(applied.text, 'cd /var/www/shop');
    expect(applied.cursorOffset, 16);
  });
}
