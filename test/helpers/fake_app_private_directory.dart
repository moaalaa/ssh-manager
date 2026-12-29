import 'dart:io';

import 'package:ssh_manager/core/security/key_material_store.dart';

/// Temporary filesystem [AppPrivateDirectoryProvider] for key-material tests.
class FakeAppPrivateDirectory implements AppPrivateDirectoryProvider {
  FakeAppPrivateDirectory(this.directory);

  final Directory directory;

  @override
  Future<Directory> getKeysDirectory() async {
    if (!directory.existsSync()) {
      await directory.create(recursive: true);
    }
    return directory;
  }
}
