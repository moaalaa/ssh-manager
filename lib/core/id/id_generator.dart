import 'dart:math';

/// Injectable identifier generator for deterministic testing.
abstract interface class IdGenerator {
  String nextId();
}

/// Generates RFC 4122 version 4 UUID strings backed by [Random.secure].
///
/// Output characters are strictly `[0-9a-f-]` (36 chars), matching
/// `KeyMaterialStore`'s safe filename identifier rules.
class RandomIdGenerator implements IdGenerator {
  RandomIdGenerator([Random? random]) : _random = random ?? Random.secure();

  final Random _random;

  @override
  String nextId() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;

    final hex = StringBuffer();
    for (var i = 0; i < bytes.length; i++) {
      if (i == 4 || i == 6 || i == 8 || i == 10) {
        hex.write('-');
      }
      hex.write(bytes[i].toRadixString(16).padLeft(2, '0'));
    }
    return hex.toString();
  }
}
