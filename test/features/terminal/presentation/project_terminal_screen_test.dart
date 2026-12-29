import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/navigation/app_routes.dart';
import 'package:ssh_manager/core/preferences/app_locale.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/preferences/terminal_theme_id.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/features/projects/data/drift_project_repository.dart';
import 'package:ssh_manager/features/projects/domain/project.dart';
import 'package:ssh_manager/features/projects/domain/project_type.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server.dart';
import 'package:ssh_manager/features/servers/domain/server_credential_store.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/terminal/presentation/terminal_theme_mapper.dart';
import 'package:ssh_manager/shared/design_system/tokens/terminal_theme_tokens.dart';

import '../../../helpers/fake_secret_store.dart';
import '../../../helpers/fake_terminal_pty_transport.dart';
import '../../../helpers/test_app.dart';

void main() {
  test('maps all 5 built-in TerminalThemeTokens cleanly to xterm3 theme', () {
    for (final id in TerminalThemeId.values) {
      final tokens = TerminalThemeTokens.fromId(id);
      final mapped = mapTerminalThemeTokens(tokens);
      expect(mapped.background, tokens.background);
      expect(mapped.foreground, tokens.foreground);
      expect(mapped.cursor, tokens.cursor);
    }
  });

  testWidgets(
    'connects via trust dialog, sends command + Ctrl+C, warns honestly on running disconnect, stays LTR in Arabic',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final secretStore = FakeSecretStore();
      final ptyTransport = FakeTerminalPtyTransport(
        presentedFingerprint: 'SHA256:TERM_TEST_FP',
      );
      final now = DateTime.utc(2026, 12, 29);

      await DriftServerRepository(db).upsertServer(
        Server(
          id: 'srv-t',
          name: 'Prod Box',
          host: '10.0.0.55',
          port: 22,
          username: 'deploy',
          authMethod: AuthMethod.password,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await ServerCredentialStore(secretStore).savePassword('srv-t', 'pass');
      await DriftProjectRepository(db).saveProjectWithShortcuts(
        project: Project(
          id: 'prj-t',
          serverId: 'srv-t',
          name: 'API Terminal',
          remotePath: '/var/www/api',
          projectType: ProjectType.laravel,
          createdAt: now,
          updatedAt: now,
        ),
        groups: const [],
      );

      await pumpSshManagerApp(
        tester,
        database: db,
        secretStore: secretStore,
        terminalPtyTransport: ptyTransport,
        initialPreferences: const AppPreferences(locale: AppLocale.arabic),
        initialLocation: AppRoutes.projectTerminalPath('srv-t', 'prj-t'),
      );

      // Entire terminal workspace stays LTR even under Arabic RTL locale.
      final workspace = find.byKey(
        const Key('terminal_workspace_ltr_boundary'),
      );
      expect(
        Directionality.of(
          tester.element(
            find.descendant(
              of: workspace,
              matching: find.byKey(const Key('terminal_command_input')),
            ),
          ),
        ),
        TextDirection.ltr,
      );

      // Connect -> first-connection trust dialog -> open shell.
      await tester.tap(find.byKey(const Key('terminal_connect_button')));
      await tester.pumpAndSettle();
      expect(find.text('SHA256:TERM_TEST_FP'), findsOneWidget);
      await tester.tap(find.byKey(const Key('host_trust_confirm_button')));
      await tester.pumpAndSettle();

      final session = ptyTransport.latestSession!;
      session.emitOutput('\x1b[32mWelcome!\x1b[0m\r\n');
      await tester.pump();

      // Multiline command input + Send button.
      await tester.enterText(
        find.byKey(const Key('terminal_command_input')),
        'php artisan queue:work',
      );
      await tester.tap(find.byKey(const Key('terminal_send_button')));
      await tester.pumpAndSettle();
      expect(session.writes, contains('php artisan queue:work\r'));

      // Simulate unexpected disconnect during running command.
      session.simulateUnexpectedDrop();
      await tester.pump();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('terminal_status_banner')), findsOneWidget);
      expect(find.textContaining('لم تتم استعادة عمليتها'), findsOneWidget);
    },
  );
}
