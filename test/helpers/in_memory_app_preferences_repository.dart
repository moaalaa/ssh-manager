import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/preferences/app_preferences_repository.dart';

/// Deterministic in-memory [AppPreferencesRepository] fake for unit and widget
/// tests. Never shipped in production code under `lib/`.
class InMemoryAppPreferencesRepository implements AppPreferencesRepository {
  InMemoryAppPreferencesRepository({
    AppPreferences initial = const AppPreferences(),
  }) : _stored = initial;

  AppPreferences _stored;
  int loadCalls = 0;
  int saveCalls = 0;
  AppPreferences get stored => _stored;

  Object? saveError;

  @override
  Future<AppPreferences> load() async {
    loadCalls++;
    return _stored;
  }

  @override
  Future<void> save(AppPreferences preferences) async {
    saveCalls++;
    final error = saveError;
    if (error != null) {
      throw error;
    }
    _stored = preferences;
  }
}
