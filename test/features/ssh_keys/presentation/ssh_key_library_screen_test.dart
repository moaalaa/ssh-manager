import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/navigation/app_routes.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/core/storage/models/ssh_key_metadata.dart';
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_transport.dart';
import 'package:ssh_manager/features/ssh_keys/domain/device_file_picker.dart';

import '../../../helpers/fake_device_file_picker.dart';
import '../../../helpers/fake_id_generator.dart';
import '../../../helpers/fake_secret_store.dart';
import '../../../helpers/fake_ssh_transport.dart';
import '../../../helpers/test_app.dart';

void main() {
  testWidgets(
    'imports encrypted key with passphrase opt-out and lists server usages on delete',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final secretStore = FakeSecretStore();
      final transport = FakeSshTransport()
        ..inspectHandler = (bytes, passphrase) {
          if (passphrase == null || passphrase.isEmpty) {
            return const SshKeyInspection(
              isValid: false,
              keyType: SshKeyType.unknown,
              isEncrypted: true,
              passphraseRequired: true,
            );
          }
          return const SshKeyInspection(
            isValid: true,
            keyType: SshKeyType.ed25519,
            isEncrypted: true,
            passphraseRequired: false,
            fingerprint: 'SHA256:WIDGETKEY',
          );
        };
      final picker = FakeDeviceFilePicker(<PickedFileData>[
        PickedFileData(
          name: 'id_ed25519',
          bytes: Uint8List.fromList(utf8.encode('ENC_PEM')),
        ),
      ]);

      await pumpSshManagerApp(
        tester,
        initialLocation: AppRoutes.sshKeys,
        database: db,
        secretStore: secretStore,
        sshTransport: transport,
        deviceFilePicker: picker,
        idGenerator: FakeIdGenerator(prefix: 'key'),
      );

      await tester.tap(find.byKey(const Key('ssh_keys_empty_import_button')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('ssh_key_dialog_passphrase_field')),
        'my-passphrase',
      );
      // Opt out of saving passphrase.
      await tester.tap(
        find.byKey(const Key('ssh_key_save_passphrase_checkbox')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('ssh_key_dialog_save_button')));
      await tester.pumpAndSettle();

      expect(find.text('id_ed25519'), findsOneWidget);
      expect(find.text('Prompt on connect'), findsOneWidget);

      // Attach a referencing server directly in DB and verify delete dialog lists it.
      final now = DateTime.utc(2026, 12, 29);
      await DriftServerRepository(db).upsertServer(
        Server(
          id: 'srv-ref',
          name: 'Billing Server',
          host: '10.0.0.99',
          port: 22,
          username: 'deploy',
          authMethod: AuthMethod.privateKey,
          sshKeyId: 'key-1',
          createdAt: now,
          updatedAt: now,
        ),
      );

      await tester.tap(find.byKey(const Key('ssh_key_delete_key-1')));
      await tester.pumpAndSettle();

      expect(find.textContaining('Billing Server'), findsOneWidget);
    },
  );
}
