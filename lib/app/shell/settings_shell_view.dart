import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../navigation/app_routes.dart';

import '../../core/preferences/app_locale.dart';
import '../../core/preferences/app_preferences.dart';
import '../../core/preferences/app_theme_preference.dart';
import '../../core/preferences/command_risk_level.dart';
import '../../core/preferences/terminal_theme_id.dart';
import '../../core/storage/models/app_lock_timeout.dart';
import '../../features/app_lock/domain/biometric_authenticator.dart';
import '../../features/app_lock/presentation/app_lock_providers.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/design_system/components/app_button.dart';
import '../../shared/design_system/components/app_surface_card.dart';
import '../../shared/design_system/components/ltr_boundary.dart';
import '../../shared/design_system/tokens/design_system_context.dart';
import '../../shared/design_system/tokens/terminal_theme_tokens.dart';
import '../bootstrap/app_preferences_providers.dart';

/// Stage 1–2 Settings shell providing persisted language, app theme,
/// independent terminal theme switching with an LTR preview swatch, and App
/// Lock timeout/biometric controls.
class SettingsShellView extends ConsumerWidget {
  const SettingsShellView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final prefs =
        ref.watch(appPreferencesControllerProvider).value ??
        const AppPreferences();
    final controller = ref.read(appPreferencesControllerProvider.notifier);
    final lockState = ref.watch(appLockControllerProvider).value;
    final lockController = ref.read(appLockControllerProvider.notifier);
    final spacing = context.spacing;

    return ListView(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: spacing.screenHorizontal,
        vertical: spacing.md,
      ),
      children: <Widget>[
        _SectionCard(
          title: l10n.settingsLanguageTitle,
          subtitle: l10n.settingsLanguageSubtitle,
          child: Wrap(
            spacing: spacing.xs,
            runSpacing: spacing.xs,
            children: <Widget>[
              for (final option in AppLocale.values)
                _PreferenceChip(
                  key: Key('locale_option_${option.value}'),
                  label: _localeLabel(l10n, option),
                  selected: prefs.locale == option,
                  onSelected: () => controller.setLocale(option),
                ),
            ],
          ),
        ),
        SizedBox(height: spacing.sectionGap),
        _SectionCard(
          title: l10n.settingsAppThemeTitle,
          subtitle: l10n.settingsAppThemeSubtitle,
          child: Wrap(
            spacing: spacing.xs,
            runSpacing: spacing.xs,
            children: <Widget>[
              for (final option in AppThemePreference.values)
                _PreferenceChip(
                  key: Key('theme_option_${option.value}'),
                  label: _themeLabel(l10n, option),
                  selected: prefs.themePreference == option,
                  onSelected: () => controller.setThemePreference(option),
                ),
            ],
          ),
        ),
        SizedBox(height: spacing.sectionGap),
        _SectionCard(
          title: l10n.settingsTerminalThemeTitle,
          subtitle: l10n.settingsTerminalThemeSubtitle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Wrap(
                spacing: spacing.xs,
                runSpacing: spacing.xs,
                children: <Widget>[
                  for (final option in TerminalThemeId.values)
                    _PreferenceChip(
                      key: Key('terminal_theme_option_${option.value}'),
                      label: _terminalThemeLabel(l10n, option),
                      selected: prefs.terminalTheme == option,
                      onSelected: () => controller.setTerminalTheme(option),
                    ),
                ],
              ),
              SizedBox(height: spacing.md),
              _TerminalPreviewSwatch(
                label: l10n.terminalPreviewLabel,
                tokens: TerminalThemeTokens.fromId(prefs.terminalTheme),
              ),
            ],
          ),
        ),
        if (lockState != null && lockState.config.isConfigured) ...<Widget>[
          SizedBox(height: spacing.sectionGap),
          _SectionCard(
            title: l10n.settingsAppLockTitle,
            subtitle: l10n.settingsAppLockSubtitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.appLockTimeoutTitle,
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(color: context.colors.foreground),
                ),
                SizedBox(height: spacing.xs),
                Wrap(
                  spacing: spacing.xs,
                  runSpacing: spacing.xs,
                  children: <Widget>[
                    for (final option in AppLockTimeout.values)
                      _PreferenceChip(
                        key: Key('settings_lock_timeout_${option.value}'),
                        label: _lockTimeoutLabel(l10n, option),
                        selected: lockState.config.timeout == option,
                        onSelected: () => lockController.updateTimeout(option),
                      ),
                  ],
                ),
                if (lockState.biometricAvailability ==
                    BiometricAvailability.available) ...<Widget>[
                  SizedBox(height: spacing.md),
                  SwitchListTile(
                    key: const Key('settings_biometrics_switch'),
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.appLockBiometricsToggleTitle),
                    subtitle: Text(l10n.appLockBiometricsToggleSubtitle),
                    value: lockState.config.biometricEnabled,
                    onChanged: (value) =>
                        lockController.setBiometricEnabled(value),
                  ),
                ],
                SizedBox(height: spacing.md),
                AppButton(
                  key: const Key('settings_lock_now_button'),
                  label: l10n.appLockNowAction,
                  variant: AppButtonVariant.outlined,
                  leadingIcon: Icons.lock_outline,
                  onPressed: lockController.lockNow,
                ),
              ],
            ),
          ),
        ],
        SizedBox(height: spacing.sectionGap),
        _SectionCard(
          title: l10n.settingsKeysTitle,
          subtitle: l10n.settingsKeysSubtitle,
          child: AppButton(
            key: const Key('settings_manage_keys_button'),
            label: l10n.settingsKeysAction,
            variant: AppButtonVariant.outlined,
            leadingIcon: Icons.vpn_key_outlined,
            onPressed: () => context.push(AppRoutes.sshKeys),
          ),
        ),
        SizedBox(height: spacing.sectionGap),
        _SectionCard(
          title: l10n.settingsTemplatesTitle,
          subtitle: l10n.settingsTemplatesSubtitle,
          child: AppButton(
            key: const Key('settings_manage_templates_button'),
            label: l10n.settingsTemplatesAction,
            variant: AppButtonVariant.outlined,
            leadingIcon: Icons.layers_outlined,
            onPressed: () => context.push(AppRoutes.templates),
          ),
        ),
        SizedBox(height: spacing.sectionGap),
        _SectionCard(
          title: l10n.settingsGlobalShortcutsTitle,
          subtitle: l10n.settingsGlobalShortcutsSubtitle,
          child: AppButton(
            key: const Key('settings_manage_global_shortcuts_button'),
            label: l10n.settingsGlobalShortcutsAction,
            variant: AppButtonVariant.outlined,
            leadingIcon: Icons.bolt_outlined,
            onPressed: () => context.push(AppRoutes.shortcuts),
          ),
        ),
        SizedBox(height: spacing.sectionGap),
        _SectionCard(
          title: l10n.settingsHapticsTitle,
          subtitle: l10n.settingsHapticsSubtitle,
          child: SwitchListTile(
            key: const Key('settings_haptics_switch'),
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.settingsHapticsToggleLabel),
            value: prefs.hapticsEnabled,
            onChanged: controller.setHapticsEnabled,
          ),
        ),
        SizedBox(height: spacing.sectionGap),
        _SectionCard(
          title: l10n.settingsRiskLevelTitle,
          subtitle: l10n.settingsRiskLevelSubtitle,
          child: Wrap(
            spacing: spacing.xs,
            runSpacing: spacing.xs,
            children: <Widget>[
              for (final level in CommandRiskLevel.values)
                _PreferenceChip(
                  key: Key('settings_risk_level_${level.value}'),
                  label: _riskLevelLabel(l10n, level),
                  selected: prefs.commandRiskLevel == level,
                  onSelected: () => controller.setCommandRiskLevel(level),
                ),
            ],
          ),
        ),
        SizedBox(height: spacing.sectionGap),
        _SectionCard(
          title: l10n.settingsSessionLimitTitle,
          subtitle: l10n.settingsSessionLimitSubtitle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Wrap(
                spacing: spacing.xs,
                runSpacing: spacing.xs,
                children: <Widget>[
                  for (final limit in const <int>[1, 3, 5, 10, 15])
                    _PreferenceChip(
                      key: Key('settings_session_limit_$limit'),
                      label: '$limit',
                      selected: prefs.maxActiveSessions == limit,
                      onSelected: () => controller.setMaxActiveSessions(limit),
                    ),
                ],
              ),
              SizedBox(height: spacing.sm),
              Text(
                l10n.backgroundLimitationNote,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: context.colors.mutedForeground),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _localeLabel(AppLocalizations l10n, AppLocale locale) {
    return switch (locale) {
      AppLocale.system => l10n.languageSystem,
      AppLocale.english => l10n.languageEnglish,
      AppLocale.arabic => l10n.languageArabic,
    };
  }

  String _themeLabel(AppLocalizations l10n, AppThemePreference theme) {
    return switch (theme) {
      AppThemePreference.system => l10n.themeSystem,
      AppThemePreference.light => l10n.themeLight,
      AppThemePreference.dark => l10n.themeDark,
    };
  }

  String _terminalThemeLabel(AppLocalizations l10n, TerminalThemeId theme) {
    return switch (theme) {
      TerminalThemeId.dark => l10n.terminalThemeDark,
      TerminalThemeId.light => l10n.terminalThemeLight,
      TerminalThemeId.dracula => l10n.terminalThemeDracula,
      TerminalThemeId.nord => l10n.terminalThemeNord,
      TerminalThemeId.oneDark => l10n.terminalThemeOneDark,
    };
  }

  String _riskLevelLabel(AppLocalizations l10n, CommandRiskLevel level) {
    return switch (level) {
      CommandRiskLevel.off => l10n.riskLevelOff,
      CommandRiskLevel.highOnly => l10n.riskLevelHighOnly,
      CommandRiskLevel.standard => l10n.riskLevelStandard,
      CommandRiskLevel.strict => l10n.riskLevelStrict,
    };
  }

  String _lockTimeoutLabel(AppLocalizations l10n, AppLockTimeout timeout) {
    return switch (timeout) {
      AppLockTimeout.immediately => l10n.lockTimeoutImmediately,
      AppLockTimeout.thirtySeconds => l10n.lockTimeout30Seconds,
      AppLockTimeout.oneMinute => l10n.lockTimeout1Minute,
      AppLockTimeout.fiveMinutes => l10n.lockTimeout5Minutes,
      AppLockTimeout.fifteenMinutes => l10n.lockTimeout15Minutes,
    };
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final textTheme = Theme.of(context).textTheme;

    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Semantics(
            header: true,
            child: Text(
              title,
              style: textTheme.titleMedium?.copyWith(
                color: colors.foreground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: spacing.xxs),
          Text(
            subtitle,
            style: textTheme.bodySmall?.copyWith(color: colors.mutedForeground),
          ),
          SizedBox(height: spacing.md),
          child,
        ],
      ),
    );
  }
}

class _PreferenceChip extends StatelessWidget {
  const _PreferenceChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final radii = context.radii;
    final sizing = context.sizing;

    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      showCheckmark: false,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      visualDensity: VisualDensity.standard,
      backgroundColor: colors.elevatedSurface,
      selectedColor: colors.primary,
      side: BorderSide(color: selected ? colors.primary : colors.border),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radii.control),
      ),
      labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: selected ? colors.onPrimary : colors.foreground,
        fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
      ),
      iconTheme: IconThemeData(size: sizing.iconSm),
    );
  }
}

class _TerminalPreviewSwatch extends StatelessWidget {
  const _TerminalPreviewSwatch({required this.label, required this.tokens});

  final String label;
  final TerminalThemeTokens tokens;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: colors.mutedForeground),
        ),
        SizedBox(height: spacing.xs),
        LtrBoundary(
          key: const Key('terminal_preview_ltr_boundary'),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(spacing.sm),
            decoration: BoxDecoration(
              color: tokens.background,
              borderRadius: BorderRadius.circular(radii.terminalSurface),
              border: Border.all(color: colors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  r'user@server:/var/www/app$ ls -la',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: tokens.defaultFontSize,
                    color: tokens.foreground,
                  ),
                ),
                SizedBox(height: spacing.xxs),
                Text(
                  'drwxr-xr-x  app  storage  public',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: tokens.defaultFontSize - 1,
                    color: tokens.ansiColors[2],
                  ),
                ),
                SizedBox(height: spacing.xs),
                Row(
                  children: <Widget>[
                    for (var i = 1; i <= 6; i++)
                      Container(
                        width: 14,
                        height: 6,
                        margin: const EdgeInsets.only(right: 4),
                        decoration: BoxDecoration(
                          color: tokens.ansiColors[i],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    const Spacer(),
                    Container(width: 8, height: 14, color: tokens.cursor),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
