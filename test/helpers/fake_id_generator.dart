import 'package:ssh_manager/core/id/id_generator.dart';

/// Deterministic sequential [IdGenerator] for unit and widget tests.
class FakeIdGenerator implements IdGenerator {
  FakeIdGenerator({this.prefix = 'id', int start = 1}) : _next = start;

  final String prefix;
  int _next;

  @override
  String nextId() => '$prefix-${_next++}';
}
