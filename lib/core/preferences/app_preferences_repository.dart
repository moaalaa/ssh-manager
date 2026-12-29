import 'app_preferences.dart';

/// Storage-agnostic persistence boundary for non-secret UI preferences.
///
/// Secrets (passwords, private keys, passphrases, PIN hashes) must never pass
/// through this repository.
abstract interface class AppPreferencesRepository {
  Future<AppPreferences> load();

  Future<void> save(AppPreferences preferences);
}
