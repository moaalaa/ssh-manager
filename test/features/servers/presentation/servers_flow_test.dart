import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/core/preferences/app_locale.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/features/ssh_keys/domain/device_file_picker.dart';

import '../../../helpers/fake_device_file_picker.dart';
import '../../../helpers/fake_ssh_transport.dart';
import '../../../helpers/test_app.dart';

void main() {
  testWidgets(
    'add server -> test connection -> first-connection trust -> save -> list',
    (tester) async {
      final transport = FakeSshTransport(
        presentedFingerprint: 'SHA256:FIRST_TEST_FP',
      );
      await pumpSshManagerApp(tester, sshTransport: transport);

      await tester.tap(find.byKey(const Key('servers_add_fab')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('server_name_field')),
        'Production API',
      );
      await tester.enterText(
        find.byKey(const Key('server_host_field')),
        'api.example.com',
      );
      await tester.enterText(
        find.byKey(const Key('server_username_field')),
        'deploy',
      );
      await tester.enterText(
        find.byKey(const Key('server_password_field')),
        'SecretPass!1',
      );

      final testButton = find.byKey(const Key('server_test_connection_button'));
      await tester.scrollUntilVisible(
        testButton,
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.ensureVisible(testButton);
      await tester.pumpAndSettle();
      await tester.tap(testButton);
      await tester.pumpAndSettle();

      // First-connection trust dialog appears with fingerprint.
      expect(find.text('SHA256:FIRST_TEST_FP'), findsOneWidget);
      await tester.tap(find.byKey(const Key('host_trust_confirm_button')));
      await tester.pumpAndSettle();

      expect(
        find.text('Connection and authentication succeeded.'),
        findsOneWidget,
      );

      final saveButton = find.byKey(const Key('server_save_button'));
      await tester.ensureVisible(saveButton);
      await tester.pumpAndSettle();
      await tester.tap(saveButton);
      await tester.pumpAndSettle();

      expect(find.text('Production API'), findsOneWidget);
      expect(find.text('deploy@api.example.com:22'), findsOneWidget);
      expect(find.text('0 projects'), findsOneWidget);
      expect(find.text('Disconnected'), findsOneWidget);
    },
  );

  testWidgets('SSH config import surfaces explicit ProxyJump warning', (
    tester,
  ) async {
    const configContent = '''
Host jump-target
  HostName 10.0.0.5
  User admin
  ProxyJump bastion.example.com
''';
    final picker = FakeDeviceFilePicker(<PickedFileData>[
      PickedFileData(
        name: 'config',
        bytes: Uint8List.fromList(utf8.encode(configContent)),
      ),
    ]);
    await pumpSshManagerApp(tester, deviceFilePicker: picker);

    await tester.tap(find.byKey(const Key('servers_import_config_button')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('ssh_config_empty_pick_button')));
    await tester.pumpAndSettle();

    expect(find.text('jump-target'), findsAtLeastNWidgets(1));
    expect(find.textContaining('ProxyJump is not supported'), findsOneWidget);
  });

  testWidgets('renders endpoint LTR under Arabic RTL locale', (tester) async {
    await pumpSshManagerApp(
      tester,
      initialPreferences: const AppPreferences(locale: AppLocale.arabic),
    );

    await tester.tap(find.byKey(const Key('servers_add_fab')));
    await tester.pumpAndSettle();

    expect(
      Directionality.of(
        tester.element(find.byKey(const Key('server_host_field'))),
      ),
      TextDirection.ltr,
    );
  });
}
