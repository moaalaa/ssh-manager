import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/features/projects/domain/shortcut_insertion_contract.dart';
import 'package:ssh_manager/features/shortcuts/domain/shortcut_variable_resolver.dart';

void main() {
  const ctx = ShortcutVariableContext(
    projectPath: '/var/www/shop',
    projectName: 'Shop API',
    serverHost: 'prod.example.com',
  );

  test('resolves built-in variables and returns autoExecute false', () {
    final req = ShortcutVariableResolver.resolve(
      command: 'echo "{project_name}@{server_host}:{project_path}"',
      context: ctx,
    );
    expect(req.command, 'echo "Shop API@prod.example.com:/var/www/shop"');
    expect(req.autoExecute, isFalse);
  });

  test('extracts custom variables excluding built-ins and resolves them', () {
    const cmd = 'tail -n {lines} {project_path}/storage/logs/{file}';
    expect(ShortcutVariableResolver.extractCustomVariables(cmd), <String>[
      'lines',
      'file',
    ]);
    final req = ShortcutVariableResolver.resolve(
      command: cmd,
      context: ctx,
      customValues: const <String, String>{
        'lines': '100',
        'file': 'laravel.log',
      },
    );
    expect(req.command, 'tail -n 100 /var/www/shop/storage/logs/laravel.log');
    expect(req.autoExecute, isFalse);
  });

  test('validates single command and custom variable values', () {
    expect(ShortcutVariableResolver.validateSingleCommand(''), 'empty');
    expect(
      ShortcutVariableResolver.validateSingleCommand('ls -la\npwd'),
      'multiline',
    );
    expect(
      ShortcutVariableResolver.validateSingleCommand('git status'),
      isNull,
    );
    expect(ShortcutVariableResolver.validateCustomValue('x', '  '), 'empty');
    expect(
      ShortcutVariableResolver.validateCustomValue('x', 'a\nb'),
      'newline',
    );
    expect(ShortcutVariableResolver.validateCustomValue('x', 'ok'), isNull);
  });

  test(
    'inserts resolved command at cursor without replacing surrounding text',
    () {
      final result = ShortcutInputBuffer.insertAtCursor(
        currentText: 'sudo  --verbose',
        cursorOffset: 5,
        request: ShortcutVariableResolver.resolve(
          command: 'systemctl status {service}',
          context: ctx,
          customValues: const <String, String>{'service': 'nginx'},
        ),
      );
      expect(result.text, 'sudo systemctl status nginx --verbose');
      expect(result.cursorOffset, 27);
    },
  );
}
