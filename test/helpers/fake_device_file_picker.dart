import 'dart:collection';

import 'package:ssh_manager/features/ssh_keys/domain/device_file_picker.dart';

/// Deterministic fake [DeviceFilePicker] returning queued files in order.
class FakeDeviceFilePicker implements DeviceFilePicker {
  FakeDeviceFilePicker([Iterable<PickedFileData?> initial = const []])
    : _queue = Queue<PickedFileData?>.from(initial);

  final Queue<PickedFileData?> _queue;
  int callCount = 0;

  void enqueue(PickedFileData? file) => _queue.addLast(file);

  @override
  Future<PickedFileData?> pickFile({String? dialogTitle}) async {
    callCount++;
    if (_queue.isEmpty) {
      return null;
    }
    return _queue.removeFirst();
  }
}
