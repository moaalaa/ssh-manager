import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/preferences/app_locale.dart';
import '../core/preferences/app_preferences.dart';
import '../core/preferences/app_theme_preference.dart';
import '../features/app_lock/presentation/app_lock_providers.dart';
import '../features/sessions/presentation/sessions_providers.dart';
import '../l10n/app_localizations.dart';
import 'bootstrap/app_preferences_providers.dart';
import 'navigation/app_router.dart';
import 'theme/app_theme.dart';

/// Root application widget wiring Riverpod state, `go_router`, themes,
/// App Lock lifecycle tracking, and Arabic/English localization delegates via
/// decoupled `material_ui`.
class SshManagerApp extends ConsumerStatefulWidget {
  const SshManagerApp({super.key});

  @override
  ConsumerState<SshManagerApp> createState() => _SshManagerAppState();
}

class _SshManagerAppState extends ConsumerState<SshManagerApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final lockController = ref.read(appLockControllerProvider.notifier);
    final sessionRegistry = ref.read(sessionRegistryProvider);
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        lockController.handleAppBackgrounded();
        sessionRegistry.handleAppBackgrounded();
      case AppLifecycleState.resumed:
        lockController.handleAppResumed();
        sessionRegistry.handleAppResumed();
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final prefs =
        ref.watch(appPreferencesControllerProvider).value ??
        const AppPreferences();
    final router = ref.watch(goRouterProvider);

    final themeMode = switch (prefs.themePreference) {
      AppThemePreference.system => ThemeMode.system,
      AppThemePreference.light => ThemeMode.light,
      AppThemePreference.dark => ThemeMode.dark,
    };

    final locale = switch (prefs.locale) {
      AppLocale.system => null,
      AppLocale.english => const Locale('en'),
      AppLocale.arabic => const Locale('ar'),
    };

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: AppTheme.light(terminalTheme: prefs.terminalTheme),
      darkTheme: AppTheme.dark(terminalTheme: prefs.terminalTheme),
      locale: locale,
      supportedLocales: const <Locale>[Locale('en'), Locale('ar')],
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      localeListResolutionCallback: (locales, supportedLocales) {
        final deviceLang = (locales != null && locales.isNotEmpty)
            ? locales.first.languageCode
            : 'en';
        final code = resolveLanguageCode(prefs.locale, deviceLang);
        return Locale(code);
      },
      routerConfig: router,
    );
  }
}
