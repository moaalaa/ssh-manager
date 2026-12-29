import '../time/clock.dart';

/// Policy controlling temporary reveal of sensitive values (PINs, passwords,
/// passphrases, private keys). Values are always hidden by default.
class SecretRevealPolicy {
  const SecretRevealPolicy({this.revealDuration = defaultRevealDuration});

  static const Duration defaultRevealDuration = Duration(seconds: 15);

  final Duration revealDuration;
}

/// Pure-Dart state tracker for temporary secret reveal using an injectable
/// [Clock] for deterministic testing.
class SecretRevealController {
  SecretRevealController({
    required this._clock,
    this.policy = const SecretRevealPolicy(),
  });

  final Clock _clock;
  final SecretRevealPolicy policy;
  DateTime? _revealExpiresAt;

  bool get isRevealed {
    final expiresAt = _revealExpiresAt;
    if (expiresAt == null) {
      return false;
    }
    if (!_clock.now().isBefore(expiresAt)) {
      _revealExpiresAt = null;
      return false;
    }
    return true;
  }

  void reveal() {
    _revealExpiresAt = _clock.now().add(policy.revealDuration);
  }

  void hide() {
    _revealExpiresAt = null;
  }

  bool toggle() {
    if (isRevealed) {
      hide();
      return false;
    }
    reveal();
    return true;
  }
}
