import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/preferences/app_preferences.dart';
import '../../core/preferences/app_preferences_repository.dart';
import '../../core/preferences/app_locale.dart';
import '../../core/preferences/app_theme_preference.dart';
import '../../core/preferences/command_risk_level.dart';
import '../../core/preferences/terminal_theme_id.dart';
import '../preferences/shared_preferences_app_preferences_repository.dart';

/// Optional preloaded preferences injected in `main.dart` to eliminate startup
/// theme/language flicker.
final initialAppPreferencesProvider = Provider<AppPreferences?>((ref) => null);

/// Repository dependency provider (overridden in tests via `ProviderScope` or
/// `ProviderContainer.test`).
final appPreferencesRepositoryProvider = Provider<AppPreferencesRepository>((
  ref,
) {
  return SharedPreferencesAppPreferencesRepository();
});

/// Coordinates loading and updating non-secret UI preferences (ADR-0001 /
/// ADR-0007). Business/persistence logic stays outside Riverpod inside
/// [AppPreferencesRepository].
class AppPreferencesController extends AsyncNotifier<AppPreferences> {
  @override
  Future<AppPreferences> build() async {
    final preloaded = ref.read(initialAppPreferencesProvider);
    if (preloaded != null) {
      return preloaded;
    }
    return ref.read(appPreferencesRepositoryProvider).load();
  }

  Future<void> setLocale(AppLocale locale) {
    return _update((current) => current.copyWith(locale: locale));
  }

  Future<void> setThemePreference(AppThemePreference themePreference) {
    return _update(
      (current) => current.copyWith(themePreference: themePreference),
    );
  }

  Future<void> setTerminalTheme(TerminalThemeId terminalTheme) {
    return _update((current) => current.copyWith(terminalTheme: terminalTheme));
  }

  Future<void> setMaxActiveSessions(int limit) {
    final clamped = AppPreferences.clampMaxActiveSessions(limit);
    return _update((current) => current.copyWith(maxActiveSessions: clamped));
  }

  Future<void> setHapticsEnabled(bool enabled) {
    return _update((current) => current.copyWith(hapticsEnabled: enabled));
  }

  Future<void> setCommandRiskLevel(CommandRiskLevel level) {
    return _update((current) => current.copyWith(commandRiskLevel: level));
  }

  /// Toggles cleanly between Light and Dark themes based on the current
  /// effective appearance (resolving [AppThemePreference.system] via
  /// [platformBrightness]).
  Future<void> toggleLightDark(Brightness platformBrightness) {
    return _update((current) {
      final isCurrentlyDark = switch (current.themePreference) {
        AppThemePreference.dark => true,
        AppThemePreference.light => false,
        AppThemePreference.system => platformBrightness == Brightness.dark,
      };
      final next = isCurrentlyDark
          ? AppThemePreference.light
          : AppThemePreference.dark;
      return current.copyWith(themePreference: next);
    });
  }

  Future<void> _update(
    AppPreferences Function(AppPreferences current) transform,
  ) async {
    final current = state.value ?? await future;
    if (!ref.mounted) {
      return;
    }
    final next = transform(current);
    if (next == current) {
      return;
    }
    // Reversible local UI preference: update immediately and persist.
    state = AsyncData<AppPreferences>(next);
    try {
      await ref.read(appPreferencesRepositoryProvider).save(next);
    } on Object catch (error, stackTrace) {
      if (!ref.mounted) {
        return;
      }
      state = AsyncError<AppPreferences>(error, stackTrace);
    }
  }
}

final appPreferencesControllerProvider =
    AsyncNotifierProvider<AppPreferencesController, AppPreferences>(
      AppPreferencesController.new,
    );
