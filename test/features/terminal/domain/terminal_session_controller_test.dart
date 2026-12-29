import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/core/logging/redacting_logger.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/drift_diagnostic_repository.dart';
import 'package:ssh_manager/features/ssh/data/drift_trusted_host_repository.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/ssh/domain/host_fingerprint.dart';
import 'package:ssh_manager/features/ssh/domain/host_trust_verifier.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_transport.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_input_encoder.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_session_controller.dart';
import 'package:ssh_manager/features/terminal/domain/terminal_session_state.dart';

import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_terminal_pty_transport.dart';

void main() {
  late AppDatabase db;
  late FakeTerminalPtyTransport ptyTransport;
  late HostTrustVerifier trustVerifier;
  late DriftDiagnosticRepository diagnostics;
  late TerminalSessionController controller;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    final clock = FakeClock(DateTime.utc(2026, 12, 29, 12, 0, 0));
    ptyTransport = FakeTerminalPtyTransport();
    trustVerifier = HostTrustVerifier(
      repository: DriftTrustedHostRepository(db),
      clock: clock,
    );
    diagnostics = DriftDiagnosticRepository(
      database: db,
      redactor: SecretRedactor(),
      clock: clock,
    );
    controller = TerminalSessionController(
      ptyTransport: ptyTransport,
      trustVerifier: trustVerifier,
      diagnostics: diagnostics,
      redactor: SecretRedactor(),
    );
  });

  tearDown(() async {
    await controller.dispose();
    await db.close();
  });

  const request = SshConnectionRequest(
    host: 'term.example.com',
    port: 22,
    username: 'deploy',
    authMethod: AuthMethod.password,
    password: 'SecretTermPassword!',
  );

  test('disconnect during running command reports connectionLost + interruptedRunningCommand and reconnect starts a fresh shell', () async {
    await controller.connect(request, initialWorkingDirectory: '/var/www/app');
    expect(controller.state.phase, TerminalSessionPhase.failed);
    expect(
      controller.state.disconnectReason,
      TerminalDisconnectReason.hostKeyUntrusted,
    );
    expect(controller.state.hostTrustDecision, isNotNull);

    await controller.trustHostAndReconnect(
      request,
      controller.state.hostTrustDecision!,
      initialWorkingDirectory: '/var/www/app',
    );
    expect(controller.state.phase, TerminalSessionPhase.connected);
    expect(controller.state.sessionGeneration, 1);

    final firstSession = ptyTransport.latestSession!;
    expect(firstSession.writes.first, "cd '/var/www/app'\r");

    // Toggle Ctrl and send 'c' -> emits \x03 and auto-resets ctrlArmed.
    controller.toggleCtrl();
    expect(controller.state.ctrlArmed, isTrue);
    controller.sendRawInput('c');
    expect(firstSession.writes.last, '\x03');
    expect(controller.state.ctrlArmed, isFalse);

    // Start running command, then simulate unexpected network drop.
    controller.sendCommand('long-running-build');
    expect(controller.state.phase, TerminalSessionPhase.runningCommand);

    controller.sendToolbarKey(TerminalToolbarKey.arrowUp);
    expect(firstSession.writes.last, '\x1b[A');

    controller.resize(120, 40);
    expect(firstSession.resizes.last, (cols: 120, rows: 40));

    firstSession.simulateUnexpectedDrop();
    await Future<void>.delayed(Duration.zero);

    expect(controller.state.phase, TerminalSessionPhase.connectionLost);
    expect(controller.state.interruptedRunningCommand, isTrue);
    expect(controller.state.statusDetail, contains('was not restored'));

    // Reconnect must start a brand-new shell generation.
    await controller.connect(request);
    expect(controller.state.phase, TerminalSessionPhase.connected);
    expect(controller.state.sessionGeneration, 2);
    expect(controller.state.interruptedRunningCommand, isFalse);
    expect(ptyTransport.createdSessions, hasLength(2));
  });

  test('changed host fingerprint hard-blocks shell opening', () async {
    await trustVerifier.trustHost(
      const HostTrustDecision(
        status: HostTrustStatus.unknownFirstConnection,
        host: 'term.example.com',
        port: 22,
        presentedKeyType: 'ssh-ed25519',
        presentedFingerprint: 'SHA256:ORIGINAL',
      ),
    );
    ptyTransport.presentedFingerprint = 'SHA256:CHANGED';

    await controller.connect(request);
    expect(controller.state.phase, TerminalSessionPhase.failed);
    expect(
      controller.state.disconnectReason,
      TerminalDisconnectReason.hostFingerprintChanged,
    );
    expect(ptyTransport.createdSessions, isEmpty);
  });
}
