import 'package:ssh_manager/core/time/clock.dart';

/// Deterministic mutable [Clock] for timeout, cooldown, and reveal tests.
class FakeClock implements Clock {
  FakeClock([DateTime? initial])
    : _now = (initial ?? DateTime.utc(2026, 12, 29, 12, 0, 0)).toUtc();

  DateTime _now;

  @override
  DateTime now() => _now;

  void advance(Duration duration) {
    _now = _now.add(duration);
  }

  void set(DateTime value) {
    _now = value.toUtc();
  }
}
