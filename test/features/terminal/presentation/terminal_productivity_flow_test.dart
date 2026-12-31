import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/navigation/app_routes.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/features/projects/data/drift_project_repository.dart';
import 'package:ssh_manager/features/projects/domain/project.dart';
import 'package:ssh_manager/features/projects/domain/project_shortcut.dart';
import 'package:ssh_manager/features/projects/domain/project_type.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server.dart';
import 'package:ssh_manager/features/servers/domain/server_credential_store.dart';
import 'package:ssh_manager/features/shortcuts/data/drift_global_shortcut_repository.dart';
import 'package:ssh_manager/features/shortcuts/domain/global_shortcut.dart';
import 'package:ssh_manager/features/ssh/data/drift_trusted_host_repository.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/ssh/domain/host_fingerprint.dart';

import '../../../helpers/fake_app_haptics.dart';
import '../../../helpers/fake_id_generator.dart';
import '../../../helpers/fake_secret_store.dart';
import '../../../helpers/fake_terminal_pty_transport.dart';
import '../../../helpers/test_app.dart';

void main() {
  testWidgets(
    'shortcuts sheet inserts without executing, custom vars prompt, multiline paste safe, search highlights, risk confirmation requires ack, and history is insert-only',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final secretStore = FakeSecretStore();
      final ptyTransport = FakeTerminalPtyTransport(
        presentedFingerprint: 'SHA256:PROD_FP',
      );
      final haptics = FakeAppHaptics();
      final now = DateTime.utc(2026, 12, 31);

      await DriftServerRepository(db).upsertServer(
        Server(
          id: 'srv-1',
          name: 'Prod Node',
          host: '10.0.0.9',
          port: 22,
          username: 'deploy',
          authMethod: AuthMethod.password,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await ServerCredentialStore(secretStore).savePassword('srv-1', 'pass');
      await DriftTrustedHostRepository(db).saveTrusted(
        HostFingerprint(
          host: '10.0.0.9',
          port: 22,
          keyType: 'ssh-ed25519',
          fingerprint: 'SHA256:PROD_FP',
          trustedAt: now,
          updatedAt: now,
        ),
      );
      await DriftProjectRepository(db).saveProjectWithShortcuts(
        project: Project(
          id: 'prj-1',
          serverId: 'srv-1',
          name: 'Shop',
          remotePath: '/var/www/shop',
          projectType: ProjectType.laravel,
          createdAt: now,
          updatedAt: now,
        ),
        groups: <ProjectShortcutGroup>[
          ProjectShortcutGroup(
            id: 'pg-1',
            projectId: 'prj-1',
            name: 'Laravel',
            sortOrder: 0,
            createdAt: now,
            updatedAt: now,
            shortcuts: <ProjectShortcut>[
              ProjectShortcut(
                id: 'ps-1',
                projectId: 'prj-1',
                groupId: 'pg-1',
                name: 'Tail Log',
                command: 'tail -n {lines} {project_path}/storage/logs/app.log',
                isFavorite: true,
                sortOrder: 0,
                createdAt: now,
                updatedAt: now,
              ),
            ],
          ),
        ],
      );
      await DriftGlobalShortcutRepository(db).upsertGroup(
        GlobalShortcutGroup(
          id: 'gg-1',
          name: 'Git',
          sortOrder: 0,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await DriftGlobalShortcutRepository(db).upsertShortcut(
        GlobalShortcut(
          id: 'gs-1',
          groupId: 'gg-1',
          name: 'Status',
          command: 'git status',
          isFavorite: false,
          sortOrder: 0,
          createdAt: now,
          updatedAt: now,
        ),
      );

      // Mock clipboard with multiline text.
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
            if (call.method == 'Clipboard.getData') {
              return <String, Object?>{'text': 'echo one\necho two'};
            }
            if (call.method == 'Clipboard.setData') {
              return null;
            }
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null),
      );

      await pumpSshManagerApp(
        tester,
        database: db,
        secretStore: secretStore,
        terminalPtyTransport: ptyTransport,
        appHaptics: haptics,
        initialPreferences: const AppPreferences(hapticsEnabled: true),
        idGenerator: FakeIdGenerator(prefix: 'id'),
        initialLocation: AppRoutes.projectTerminalPath('srv-1', 'prj-1'),
      );

      // Shortcuts sheet is closed by default.
      expect(find.text('Favorites'), findsNothing);

      // Connect tab.
      await tester.tap(find.byKey(const Key('terminal_connect_button')));
      await tester.pumpAndSettle();
      expect(haptics.mediumImpacts, 1);

      final session = ptyTransport.latestSession!;
      session.writes.clear();

      // Open Shortcuts sheet, pick favorite with custom variable -> inserts, NEVER executes.
      await tester.tap(find.byKey(const Key('terminal_shortcuts_button')));
      await tester.pumpAndSettle();
      expect(find.text('Favorites'), findsOneWidget);
      await tester.tap(find.byKey(const Key('shortcut_fav_item_ps-1')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('shortcut_var_field_lines')),
        '50',
      );
      await tester.tap(find.byKey(const Key('shortcut_vars_insert_button')));
      await tester.pumpAndSettle();

      final inputField = tester.widget<TextField>(
        find.byKey(const Key('terminal_command_input')),
      );
      expect(
        inputField.controller!.text,
        'tail -n 50 /var/www/shop/storage/logs/app.log',
      );
      expect(session.writes, isEmpty);
      expect(haptics.selectionClicks, greaterThanOrEqualTo(1));

      // Clear and test multiline paste never auto-executes.
      inputField.controller!.clear();
      await tester.ensureVisible(
        find.byKey(const Key('terminal_paste_button')),
      );
      await tester.tap(find.byKey(const Key('terminal_paste_button')));
      await tester.pumpAndSettle();
      expect(inputField.controller!.text, 'echo one\necho two');
      expect(session.writes, isEmpty);

      // Search retained in-memory output.
      session.emitOutput('alpha beta\r\ngamma alpha\r\n');
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('terminal_search_toggle_button')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('terminal_search_field')),
        'alpha',
      );
      await tester.pumpAndSettle();
      expect(find.text('1 / 2'), findsOneWidget);
      await tester.tap(find.byKey(const Key('terminal_search_next_button')));
      await tester.pumpAndSettle();
      expect(find.text('2 / 2'), findsOneWidget);
      await tester.tap(find.byKey(const Key('terminal_search_close_button')));
      await tester.pumpAndSettle();

      // Dangerous command warning identifies Server & Project and requires ack for high risk.
      await tester.enterText(
        find.byKey(const Key('terminal_command_input')),
        'rm -rf /',
      );
      await tester.tap(find.byKey(const Key('terminal_send_button')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('command_risk_dialog')), findsOneWidget);
      expect(find.textContaining('Prod Node'), findsWidgets);
      expect(find.textContaining('Shop'), findsWidgets);
      expect(session.writes, isEmpty);

      // Check ack checkbox and confirm execution.
      await tester.tap(find.byKey(const Key('command_risk_ack_checkbox')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('command_risk_confirm_button')));
      await tester.pumpAndSettle();
      expect(session.writes, isNotEmpty);

      // Open Project Command History sheet -> selecting inserts without executing.
      session.writes.clear();
      await tester.ensureVisible(
        find.byKey(const Key('terminal_history_button')),
      );
      await tester.tap(find.byKey(const Key('terminal_history_button')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('terminal_history_item_0')), findsOneWidget);
      await tester.tap(find.byKey(const Key('terminal_history_item_0')));
      await tester.pumpAndSettle();
      expect(inputField.controller!.text, 'rm -rf /');
      expect(session.writes, isEmpty);
    },
  );
}
