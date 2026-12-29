import 'package:file_picker/file_picker.dart';

import '../domain/device_file_picker.dart';

/// Production [DeviceFilePicker] adapter backed by `file_picker` (`v13+`).
///
/// Reads selected file bytes into memory without modifying or deleting the
/// original file on device storage.
class FilePickerDeviceFilePicker implements DeviceFilePicker {
  const FilePickerDeviceFilePicker();

  @override
  Future<PickedFileData?> pickFile({String? dialogTitle}) async {
    final file = await FilePicker.pickFile(dialogTitle: dialogTitle);
    if (file == null) {
      return null;
    }
    final bytes = await file.readAsBytes();
    return PickedFileData(name: file.name, bytes: bytes, path: file.path);
  }
}
