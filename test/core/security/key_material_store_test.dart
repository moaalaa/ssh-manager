import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:ssh_manager/core/security/key_material_store.dart';

import '../../helpers/fake_app_private_directory.dart';
import '../../helpers/fake_secret_store.dart';

void main() {
  late Directory tempDir;
  late FakeSecretStore secretStore;
  late KeyMaterialStore keyStore;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('ssh_manager_keys_test_');
    secretStore = FakeSecretStore();
    keyStore = KeyMaterialStore(
      secretStore: secretStore,
      directoryProvider: FakeAppPrivateDirectory(tempDir),
      inlineThresholdBytes: 128,
    );
  });

  tearDown(() async {
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test(
    'stores small keys inline inside SecretStore and deletes cleanly',
    () async {
      final keyBytes = utf8.encode('SMALL-OPENSSH-KEY-MATERIAL');
      final mode = await keyStore.saveKeyBytes(
        keyId: 'small_key_1',
        keyBytes: keyBytes,
      );
      expect(mode, KeyStorageMode.secureStore);
      expect(
        await keyStore.readKeyBytes(keyId: 'small_key_1', mode: mode),
        keyBytes,
      );

      await keyStore.savePassphrase(keyId: 'small_key_1', passphrase: 'pass');
      expect(await keyStore.readPassphrase('small_key_1'), 'pass');

      await keyStore.deleteKeyMaterial('small_key_1');
      expect(
        await keyStore.readKeyBytes(keyId: 'small_key_1', mode: mode),
        isNull,
      );
      expect(await keyStore.readPassphrase('small_key_1'), isNull);
    },
  );

  test('encrypts oversized keys with AES-256-GCM wrapped file and zero plaintext leak', () async {
    final largeKey = utf8.encode('SENSITIVE-KEY-CONTENT-' * 20);
    final mode = await keyStore.saveKeyBytes(
      keyId: 'large_key_1',
      keyBytes: largeKey,
    );

    expect(mode, KeyStorageMode.wrappedFile);

    final encryptedFile = File(p.join(tempDir.path, 'large_key_1.enc'));
    expect(encryptedFile.existsSync(), isTrue);
    final rawFileText = await encryptedFile.readAsString();
    expect(rawFileText, isNot(contains('SENSITIVE-KEY-CONTENT')));

    final decrypted = await keyStore.readKeyBytes(
      keyId: 'large_key_1',
      mode: mode,
    );
    expect(decrypted, largeKey);

    await keyStore.deleteKeyMaterial('large_key_1');
    expect(encryptedFile.existsSync(), isFalse);
    expect(secretStore.values, isEmpty);
  });

  test(
    'replacing an oversized key with a small key removes old encrypted file',
    () async {
      await keyStore.saveKeyBytes(
        keyId: 'replace_key',
        keyBytes: List<int>.filled(256, 65),
      );
      final encryptedFile = File(p.join(tempDir.path, 'replace_key.enc'));
      expect(encryptedFile.existsSync(), isTrue);

      final newMode = await keyStore.saveKeyBytes(
        keyId: 'replace_key',
        keyBytes: utf8.encode('tiny-new-key'),
      );
      expect(newMode, KeyStorageMode.secureStore);
      expect(encryptedFile.existsSync(), isFalse);
      expect(
        utf8.decode(
          (await keyStore.readKeyBytes(keyId: 'replace_key', mode: newMode))!,
        ),
        'tiny-new-key',
      );
    },
  );

  test('rejects unsafe key identifiers', () {
    expect(
      () => keyStore.saveKeyBytes(keyId: '../evil', keyBytes: <int>[1, 2]),
      throwsFormatException,
    );
  });
}
