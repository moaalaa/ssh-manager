import 'dart:typed_data';

/// Immutable snapshot of a user-selected device file read into memory without
/// mutating the original source file.
class PickedFileData {
  const PickedFileData({required this.name, required this.bytes, this.path});

  final String name;
  final Uint8List bytes;
  final String? path;
}

/// Pure-Dart abstraction over device file selection (`file_picker`).
abstract interface class DeviceFilePicker {
  Future<PickedFileData?> pickFile({String? dialogTitle});
}
