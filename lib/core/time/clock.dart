/// Injectable wall-clock abstraction for deterministic timeout, lockout,
/// and reveal-expiry testing.
abstract interface class Clock {
  DateTime now();
}

/// Production [Clock] backed by [DateTime.now].
class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now().toUtc();
}
