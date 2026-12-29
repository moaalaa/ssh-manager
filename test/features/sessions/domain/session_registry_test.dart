import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/logging/redacting_logger.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/drift_diagnostic_repository.dart';
import 'package:ssh_manager/features/projects/data/drift_project_repository.dart';
import 'package:ssh_manager/features/projects/domain/connection_behavior.dart';
import 'package:ssh_manager/features/projects/domain/project.dart';
import 'package:ssh_manager/features/projects/domain/project_type.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server.dart';
import 'package:ssh_manager/features/sessions/domain/session_limit_exception.dart';
import 'package:ssh_manager/features/sessions/domain/session_registry.dart';
import 'package:ssh_manager/features/ssh/data/drift_trusted_host_repository.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/ssh/domain/connection_status.dart';
import 'package:ssh_manager/features/ssh/domain/host_fingerprint.dart';
import 'package:ssh_manager/features/ssh/domain/host_trust_verifier.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_transport.dart';
import 'package:ssh_manager/features/terminal/data/drift_terminal_tab_repository.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_session_state.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_tab.dart';

import '../../../helpers/fake_background_session_bridge.dart';
import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_id_generator.dart';
import '../../../helpers/fake_terminal_pty_transport.dart';

void main() {
  late AppDatabase db;
  late FakeClock clock;
  late FakeTerminalPtyTransport ptyTransport;
  late FakeBackgroundSessionBridge bgBridge;
  late HostTrustVerifier trustVerifier;
  late DriftTerminalTabRepository tabRepo;
  late Server server;
  late Project projectManual;
  late Project projectAutoNoNotify;
  int maxSessions = 2;

  SessionRegistry buildRegistry(FakeIdGenerator idGen) {
    return SessionRegistry(
      tabRepository: tabRepo,
      ptyTransport: ptyTransport,
      trustVerifier: trustVerifier,
      diagnostics: DriftDiagnosticRepository(
        database: db,
        redactor: SecretRedactor(),
        clock: clock,
      ),
      redactor: SecretRedactor(),
      backgroundBridge: bgBridge,
      idGenerator: idGen,
      clock: clock,
      getMaxActiveSessions: () => maxSessions,
    );
  }

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    clock = FakeClock(DateTime.utc(2026, 12, 30, 10, 0, 0));
    ptyTransport = FakeTerminalPtyTransport(
      presentedFingerprint: 'SHA256:TRUSTED',
    );
    bgBridge = FakeBackgroundSessionBridge();
    trustVerifier = HostTrustVerifier(
      repository: DriftTrustedHostRepository(db),
      clock: clock,
    );
    tabRepo = DriftTerminalTabRepository(db);
    maxSessions = 2;

    final now = clock.now();
    server = Server(
      id: 'srv-1',
      name: 'Alpha Server',
      host: '10.0.0.10',
      port: 22,
      username: 'deploy',
      authMethod: AuthMethod.password,
      createdAt: now,
      updatedAt: now,
    );
    projectManual = Project(
      id: 'prj-manual',
      serverId: 'srv-1',
      name: 'API',
      remotePath: '/var/www/api',
      projectType: ProjectType.laravel,
      connectionBehavior: ConnectionBehavior.manual,
      notifyOnCommandComplete: true,
      createdAt: now,
      updatedAt: now,
    );
    projectAutoNoNotify = Project(
      id: 'prj-auto',
      serverId: 'srv-1',
      name: 'Worker',
      remotePath: '/srv/worker',
      projectType: ProjectType.node,
      connectionBehavior: ConnectionBehavior.autoConnect,
      notifyOnCommandComplete: false,
      createdAt: now,
      updatedAt: now,
    );

    await DriftServerRepository(db).upsertServer(server);
    final prjRepo = DriftProjectRepository(db);
    await prjRepo.saveProjectWithShortcuts(
      project: projectManual,
      groups: const [],
    );
    await prjRepo.saveProjectWithShortcuts(
      project: projectAutoNoNotify,
      groups: const [],
    );
    await trustVerifier.trustHost(
      const HostTrustDecision(
        status: HostTrustStatus.unknownFirstConnection,
        host: '10.0.0.10',
        port: 22,
        presentedKeyType: 'ssh-ed25519',
        presentedFingerprint: 'SHA256:TRUSTED',
      ),
    );
  });

  tearDown(() async {
    await db.close();
  });

  const request = SshConnectionRequest(
    host: '10.0.0.10',
    port: 22,
    username: 'deploy',
    authMethod: AuthMethod.password,
    password: 'secret',
  );

  test('tab persistence, path source, rename/reorder, independent drafts, and restart semantics', () async {
    final registry = buildRegistry(FakeIdGenerator(prefix: 'tab'));
    addTearDown(registry.dispose);

    final initial = await registry.ensureProjectTabsLoaded(
      project: projectManual,
      server: server,
    );
    expect(initial.single.name, 'Terminal 1');
    expect(initial.single.currentPath, '/var/www/api');

    final c1 = registry.controllerForTab(initial.single.id)!;
    c1.draftCommandInput = 'git status';
    c1.lastKnownPath = '/var/www/api/app';

    // New tab defaults to creating tab's last-used path.
    final tab2 = await registry.createTab(
      project: projectManual,
      server: server,
      sourceTabId: initial.single.id,
      pathSource: NewTabPathSource.lastUsedPath,
    );
    expect(tab2.name, 'Terminal 2');
    expect(tab2.currentPath, '/var/www/api/app');
    expect(c1.draftCommandInput, 'git status');

    // Explicit projectPath alternative ignores last-used path.
    final tab3 = await registry.createTab(
      project: projectManual,
      server: server,
      sourceTabId: initial.single.id,
      pathSource: NewTabPathSource.projectPath,
    );
    expect(tab3.currentPath, '/var/www/api');

    await registry.renameTab(projectManual.id, tab2.id, 'Logs');
    await registry.reorderTabs(projectManual.id, 1, 0);
    final ordered = registry.tabsForProject(projectManual.id);
    expect(ordered.first.name, 'Logs');

    // Simulate cold process restart: new SessionRegistry over same DB.
    final restarted = buildRegistry(FakeIdGenerator(prefix: 'r'));
    addTearDown(restarted.dispose);
    final reloaded = await restarted.ensureProjectTabsLoaded(
      project: projectManual,
      server: server,
    );
    expect(reloaded.map((t) => t.name), <String>[
      'Logs',
      'Terminal 1',
      'Terminal 3',
    ]);
    for (final tab in reloaded) {
      final ctrl = restarted.controllerForTab(tab.id)!;
      expect(ctrl.state.phase, TerminalSessionPhase.disconnected);
      expect(ctrl.state.sessionGeneration, 0);
    }
  });

  test('enforces concurrency limit without auto-eviction, drives FGS lifecycle, and suppresses foreground notifications', () async {
    final registry = buildRegistry(FakeIdGenerator(prefix: 'tab'));
    addTearDown(registry.dispose);

    final t1 = (await registry.ensureProjectTabsLoaded(
      project: projectManual,
      server: server,
    )).first;
    final t2 = await registry.createTab(project: projectManual, server: server);
    final t3 = (await registry.ensureProjectTabsLoaded(
      project: projectAutoNoNotify,
      server: server,
    )).first;

    expect(registry.shouldAutoConnect(projectManual, t1.id), isFalse);
    expect(registry.shouldAutoConnect(projectAutoNoNotify, t3.id), isTrue);

    await registry.connectTab(tabId: t1.id, request: request);
    await registry.connectTab(tabId: t2.id, request: request);
    await Future<void>.delayed(Duration.zero);

    expect(registry.activeSessionCount, 2);
    expect(registry.statusForServer('srv-1'), ConnectionStatus.connected);
    expect(bgBridge.foregroundServiceRunning, isTrue);

    // Opening 3rd session at max=2 MUST throw and NEVER evict t1 or t2.
    await expectLater(
      registry.connectTab(tabId: t3.id, request: request),
      throwsA(isA<SessionLimitReachedException>()),
    );
    expect(registry.activeSessionCount, 2);

    // Command completion while foregrounded -> ZERO notifications!
    final c1 = registry.controllerForTab(t1.id)!;
    c1.sendCommand('php artisan test');
    c1.notifyCommandCompleted(exitCode: 0);
    expect(bgBridge.sentNotifications, isEmpty);

    // Backgrounded -> sends notification with Project & Tab identity.
    registry.handleAppBackgrounded();
    c1.sendCommand('composer install');
    c1.notifyCommandCompleted(exitCode: 0);
    expect(bgBridge.sentNotifications, hasLength(1));
    expect(bgBridge.sentNotifications.single.title, 'API · Terminal 1');

    // Disconnect all -> FGS stops cleanly.
    await registry.disconnectSession(t1.id);
    await registry.disconnectSession(t2.id);
    await Future<void>.delayed(Duration.zero);
    expect(registry.activeSessionCount, 0);
    expect(bgBridge.foregroundServiceRunning, isFalse);
  });

  test('closeTab removes persisted metadata, reindexes sortOrder, and promotes active tab', () async {
    final registry = buildRegistry(FakeIdGenerator(prefix: 'tab'));
    addTearDown(registry.dispose);

    final t1 = (await registry.ensureProjectTabsLoaded(
      project: projectManual,
      server: server,
    )).first;
    final t2 = await registry.createTab(project: projectManual, server: server);
    final t3 = await registry.createTab(project: projectManual, server: server);

    // t3 is currently active (sortOrder: 0=t1, 1=t2, 2=t3).
    await registry.closeTab(projectManual.id, t3.id);
    final afterActiveClose = registry.tabsForProject(projectManual.id);
    expect(afterActiveClose.map((t) => t.id), <String>[t1.id, t2.id]);
    expect(afterActiveClose.map((t) => t.sortOrder), <int>[0, 1]);
    expect(afterActiveClose.where((t) => t.isActive).single.id, t1.id);

    // Verify persistence matches in-memory state.
    final persisted = await tabRepo.listTabsForProject(projectManual.id);
    expect(persisted.map((t) => t.id), <String>[t1.id, t2.id]);
    expect(persisted.map((t) => t.sortOrder), <int>[0, 1]);
    expect(persisted.where((t) => t.isActive).single.id, t1.id);

    // Closing non-active t2 leaves t1 active and persisted.
    await registry.closeTab(projectManual.id, t2.id);
    final finalTabs = await tabRepo.listTabsForProject(projectManual.id);
    expect(finalTabs.single.id, t1.id);
    expect(finalTabs.single.sortOrder, 0);
    expect(finalTabs.single.isActive, isTrue);
  });
}
