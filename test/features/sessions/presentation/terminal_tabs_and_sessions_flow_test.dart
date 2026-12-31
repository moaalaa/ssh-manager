import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/navigation/app_routes.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/features/projects/data/drift_project_repository.dart';
import 'package:ssh_manager/features/projects/domain/project.dart';
import 'package:ssh_manager/features/projects/domain/project_type.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server.dart';
import 'package:ssh_manager/features/servers/domain/server_credential_store.dart';
import 'package:ssh_manager/features/ssh/data/drift_trusted_host_repository.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/ssh/domain/host_fingerprint.dart';

import '../../../helpers/fake_background_session_bridge.dart';
import '../../../helpers/fake_id_generator.dart';
import '../../../helpers/fake_secret_store.dart';
import '../../../helpers/fake_terminal_pty_transport.dart';
import '../../../helpers/test_app.dart';

void main() {
  testWidgets(
    'creates second tab, confirms closing only when running, and navigates from Active Sessions',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final secretStore = FakeSecretStore();
      final ptyTransport = FakeTerminalPtyTransport(
        presentedFingerprint: 'SHA256:TAB_FP',
      );
      final bgBridge = FakeBackgroundSessionBridge();
      final now = DateTime.utc(2026, 12, 30);

      await DriftServerRepository(db).upsertServer(
        Server(
          id: 'srv-1',
          name: 'Prod Node',
          host: '10.0.0.1',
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
          host: '10.0.0.1',
          port: 22,
          keyType: 'ssh-ed25519',
          fingerprint: 'SHA256:TAB_FP',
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
        groups: const [],
      );

      await pumpSshManagerApp(
        tester,
        database: db,
        secretStore: secretStore,
        terminalPtyTransport: ptyTransport,
        backgroundSessionBridge: bgBridge,
        idGenerator: FakeIdGenerator(prefix: 'tab'),
        initialLocation: AppRoutes.projectTerminalPath('srv-1', 'prj-1'),
      );

      // Connect tab-1 and start a running command.
      await tester.tap(find.byKey(const Key('terminal_connect_button')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('terminal_command_input')),
        'npm run watch',
      );
      await tester.tap(find.byKey(const Key('terminal_send_button')));
      await tester.pumpAndSettle();

      // Create tab-2 using Project path option.
      await tester.tap(find.byKey(const Key('terminal_new_tab_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('new_tab_project_path_button')));
      await tester.pumpAndSettle();
      expect(find.text('Terminal 2'), findsOneWidget);

      // Closing idle Terminal 2 happens immediately without dialog.
      // (`tab-2` id was consumed by recording command history for 'npm run watch'.)
      await tester.tap(find.byKey(const Key('terminal_tab_close_tab-3')));
      await tester.pumpAndSettle();
      expect(find.text('Close running tab?'), findsNothing);
      expect(find.text('Terminal 2'), findsNothing);

      // Closing running tab-1 shows confirmation dialog.
      await tester.tap(find.byKey(const Key('terminal_tab_close_tab-1')));
      await tester.pumpAndSettle();
      expect(find.text('Close running tab?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Terminal 1'), findsOneWidget);

      // Navigate to Active Sessions without disconnecting tab-1, then return.
      final router = GoRouter.of(
        tester.element(find.byKey(const Key('terminal_status_badge'))),
      );
      router.go(AppRoutes.sessions);
      await tester.pumpAndSettle();

      final sessionCard = find.byKey(const Key('active_session_card_tab-1'));
      expect(sessionCard, findsOneWidget);
      expect(find.text('Shop · Terminal 1'), findsOneWidget);
      expect(find.text('Running'), findsOneWidget);

      await tester.tap(sessionCard);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('terminal_status_badge')), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const Key('terminal_status_badge')),
          matching: find.text('Running'),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'shows Session Limit Reached dialog without auto-evicting existing session',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final secretStore = FakeSecretStore();
      final ptyTransport = FakeTerminalPtyTransport(
        presentedFingerprint: 'SHA256:LIMIT_FP',
      );
      final bgBridge = FakeBackgroundSessionBridge();
      final now = DateTime.utc(2026, 12, 30);

      await DriftServerRepository(db).upsertServer(
        Server(
          id: 'srv-1',
          name: 'Prod Node',
          host: '10.0.0.1',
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
          host: '10.0.0.1',
          port: 22,
          keyType: 'ssh-ed25519',
          fingerprint: 'SHA256:LIMIT_FP',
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
        groups: const [],
      );

      await pumpSshManagerApp(
        tester,
        database: db,
        secretStore: secretStore,
        terminalPtyTransport: ptyTransport,
        backgroundSessionBridge: bgBridge,
        initialPreferences: const AppPreferences(maxActiveSessions: 1),
        idGenerator: FakeIdGenerator(prefix: 'tab'),
        initialLocation: AppRoutes.projectTerminalPath('srv-1', 'prj-1'),
      );

      // Connect tab-1 (fills the 1-session limit).
      await tester.tap(find.byKey(const Key('terminal_connect_button')));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byKey(const Key('terminal_status_badge')),
          matching: find.text('Connected'),
        ),
        findsOneWidget,
      );

      // Create tab-2 and attempt to connect it.
      await tester.tap(find.byKey(const Key('terminal_new_tab_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('new_tab_project_path_button')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('terminal_connect_button')));
      await tester.pumpAndSettle();

      expect(find.text('Session Limit Reached'), findsOneWidget);
      expect(
        find.byKey(const Key('session_limit_open_sessions_button')),
        findsOneWidget,
      );

      // Dismiss dialog and confirm tab-1 remained connected (no auto-eviction).
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Terminal 1'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byKey(const Key('terminal_status_badge')),
          matching: find.text('Connected'),
        ),
        findsOneWidget,
      );
    },
  );
}
