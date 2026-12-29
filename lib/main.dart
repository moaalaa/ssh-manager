import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/bootstrap/app_preferences_providers.dart';
import 'app/preferences/shared_preferences_app_preferences_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();
  final repository = SharedPreferencesAppPreferencesRepository(
    preferences: sharedPreferences,
  );
  final initialPreferences = await repository.load();

  runApp(
    ProviderScope(
      overrides: [
        appPreferencesRepositoryProvider.overrideWithValue(repository),
        initialAppPreferencesProvider.overrideWithValue(initialPreferences),
      ],
      child: const SshManagerApp(),
    ),
  );
}
