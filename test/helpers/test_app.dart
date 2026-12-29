import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/app.dart';
import 'package:ssh_manager/app/bootstrap/app_preferences_providers.dart';
import 'package:ssh_manager/app/navigation/app_router.dart';
import 'package:ssh_manager/app/navigation/app_routes.dart';
import 'package:ssh_manager/app/theme/app_theme.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/l10n/app_localizations.dart';

import 'in_memory_app_preferences_repository.dart';

/// Pumps [SshManagerApp] with fake preferences storage and optional route,
/// device locale, brightness, text scale, and Reduce Motion overrides.
Future<InMemoryAppPreferencesRepository> pumpSshManagerApp(
  WidgetTester tester, {
  AppPreferences initialPreferences = const AppPreferences(),
  String initialLocation = AppRoutes.servers,
  Locale? deviceLocale,
  Brightness? platformBrightness,
  TextScaler? textScaler,
  bool? disableAnimations,
}) async {
  if (deviceLocale != null) {
    tester.platformDispatcher.localeTestValue = deviceLocale;
    tester.platformDispatcher.localesTestValue = <Locale>[deviceLocale];
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  }
  if (platformBrightness != null) {
    tester.platformDispatcher.platformBrightnessTestValue = platformBrightness;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
  }

  final repository = InMemoryAppPreferencesRepository(
    initial: initialPreferences,
  );
  final router = createAppRouter(initialLocation: initialLocation);
  addTearDown(router.dispose);

  Widget app = const SshManagerApp();
  if (textScaler != null || disableAnimations != null) {
    final baseData = MediaQueryData.fromView(tester.view)
        .copyWith(textScaler: textScaler, disableAnimations: disableAnimations);
    app = MediaQuery(data: baseData, child: app);
  }

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appPreferencesRepositoryProvider.overrideWithValue(repository),
        initialAppPreferencesProvider.overrideWithValue(initialPreferences),
        goRouterProvider.overrideWithValue(router),
      ],
      child: app,
    ),
  );
  await tester.pumpAndSettle();
  return repository;
}

/// Pumps an isolated widget inside a themed, localized `MaterialApp` shell
/// for focused design-system component tests.
Future<void> pumpThemedWidget(
  WidgetTester tester,
  Widget child, {
  Brightness brightness = Brightness.dark,
  Locale locale = const Locale('en'),
  TextScaler? textScaler,
  bool disableAnimations = false,
  bool settle = true,
}) async {
  final baseData = MediaQueryData.fromView(tester.view)
      .copyWith(textScaler: textScaler, disableAnimations: disableAnimations);

  await tester.pumpWidget(
    MediaQuery(
      data: baseData,
      child: MaterialApp(
        theme: brightness == Brightness.dark
            ? AppTheme.dark()
            : AppTheme.light(),
        locale: locale,
        supportedLocales: const <Locale>[Locale('en'), Locale('ar')],
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: Scaffold(body: Center(child: child)),
      ),
    ),
  );
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
}
