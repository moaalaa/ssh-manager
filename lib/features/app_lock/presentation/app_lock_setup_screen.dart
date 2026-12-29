import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/security/secret_reveal_policy.dart';
import '../../../core/storage/models/app_lock_timeout.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/design_system/components/app_button.dart';
import '../../../shared/design_system/components/app_surface_card.dart';
import '../../../shared/design_system/tokens/design_system_context.dart';
import '../domain/app_lock_service.dart';
import '../domain/biometric_authenticator.dart';
import 'app_lock_providers.dart';
import 'sensitive_screen_guard.dart';

/// Mandatory first-run App Lock setup screen (cannot be skipped or bypassed).
class AppLockSetupScreen extends ConsumerStatefulWidget {
  const AppLockSetupScreen({super.key});

  @override
  ConsumerState<AppLockSetupScreen> createState() => _AppLockSetupScreenState();
}

class _AppLockSetupScreenState extends ConsumerState<AppLockSetupScreen> {
  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _confirmPinController = TextEditingController();
  late final SecretRevealController _revealController;
  Timer? _revealTimer;

  bool _enableBiometrics = true;
  AppLockTimeout _timeout = AppLockTimeout.oneMinute;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _revealController = SecretRevealController(clock: ref.read(clockProvider));
  }

  @override
  void dispose() {
    _revealTimer?.cancel();
    _pinController.dispose();
    _confirmPinController.dispose();
    super.dispose();
  }

  void _toggleReveal() {
    _revealTimer?.cancel();
    final revealed = _revealController.toggle();
    setState(() {});
    if (revealed) {
      _revealTimer = Timer(_revealController.policy.revealDuration, () {
        if (mounted) {
          _revealController.hide();
          setState(() {});
        }
      });
    }
  }

  Future<void> _submit(bool biometricHardwareAvailable) async {
    setState(() => _submitting = true);
    await ref
        .read(appLockControllerProvider.notifier)
        .setupLock(
          pin: _pinController.text.trim(),
          confirmPin: _confirmPinController.text.trim(),
          enableBiometrics: biometricHardwareAvailable && _enableBiometrics,
          timeout: _timeout,
        );
    if (mounted) {
      setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final spacing = context.spacing;
    final lockState = ref.watch(appLockControllerProvider).value;
    final biometricAvailable =
        lockState?.biometricAvailability == BiometricAvailability.available;
    final errorMessage = _errorText(l10n, lockState?.errorCode);
    final obscured = !_revealController.isRevealed;

    return PopScope(
      canPop: false,
      child: SensitiveScreenGuard(
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text(l10n.appLockSetupTitle),
          ),
          body: SafeArea(
            child: ListView(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: spacing.screenHorizontal,
                vertical: spacing.md,
              ),
              children: <Widget>[
                AppSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Icon(Icons.lock_outline, color: colors.accent),
                          SizedBox(width: spacing.sm),
                          Expanded(
                            child: Semantics(
                              header: true,
                              child: Text(
                                l10n.appLockSetupHeading,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(
                                      color: colors.foreground,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: spacing.xs),
                      Text(
                        l10n.appLockSetupSubtitle,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: colors.mutedForeground),
                      ),
                      SizedBox(height: spacing.lg),
                      TextField(
                        key: const Key('app_lock_setup_pin_field'),
                        controller: _pinController,
                        obscureText: obscured,
                        keyboardType: TextInputType.number,
                        maxLength: AppLockService.maxPinLength,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          labelText: l10n.appLockPinLabel,
                          hintText: l10n.appLockPinHint,
                          counterText: '',
                          suffixIcon: IconButton(
                            key: const Key('app_lock_setup_reveal_button'),
                            tooltip: obscured
                                ? l10n.secretRevealTooltip
                                : l10n.secretHideTooltip,
                            icon: Icon(
                              obscured
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: _toggleReveal,
                          ),
                        ),
                      ),
                      SizedBox(height: spacing.md),
                      TextField(
                        key: const Key('app_lock_setup_confirm_pin_field'),
                        controller: _confirmPinController,
                        obscureText: obscured,
                        keyboardType: TextInputType.number,
                        maxLength: AppLockService.maxPinLength,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          labelText: l10n.appLockConfirmPinLabel,
                          counterText: '',
                        ),
                      ),
                      if (errorMessage != null) ...<Widget>[
                        SizedBox(height: spacing.sm),
                        Text(
                          errorMessage,
                          key: const Key('app_lock_setup_error'),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: colors.destructive),
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: spacing.sectionGap),
                if (biometricAvailable) ...<Widget>[
                  AppSurfaceCard(
                    child: SwitchListTile(
                      key: const Key('app_lock_setup_biometric_switch'),
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.appLockBiometricsToggleTitle),
                      subtitle: Text(l10n.appLockBiometricsToggleSubtitle),
                      value: _enableBiometrics,
                      onChanged: (value) =>
                          setState(() => _enableBiometrics = value),
                    ),
                  ),
                  SizedBox(height: spacing.sectionGap),
                ],
                AppSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        l10n.appLockTimeoutTitle,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: colors.foreground,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: spacing.sm),
                      Wrap(
                        spacing: spacing.xs,
                        runSpacing: spacing.xs,
                        children: <Widget>[
                          for (final option in AppLockTimeout.values)
                            ChoiceChip(
                              key: Key('setup_timeout_${option.value}'),
                              label: Text(_timeoutLabel(l10n, option)),
                              selected: _timeout == option,
                              showCheckmark: false,
                              onSelected: (_) =>
                                  setState(() => _timeout = option),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: spacing.sectionGap),
                Center(
                  child: AppButton(
                    key: const Key('app_lock_setup_submit_button'),
                    label: l10n.appLockSetupSubmit,
                    leadingIcon: Icons.shield_outlined,
                    isLoading: _submitting,
                    onPressed: () => _submit(biometricAvailable),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _timeoutLabel(AppLocalizations l10n, AppLockTimeout timeout) {
    return switch (timeout) {
      AppLockTimeout.immediately => l10n.lockTimeoutImmediately,
      AppLockTimeout.thirtySeconds => l10n.lockTimeout30Seconds,
      AppLockTimeout.oneMinute => l10n.lockTimeout1Minute,
      AppLockTimeout.fiveMinutes => l10n.lockTimeout5Minutes,
      AppLockTimeout.fifteenMinutes => l10n.lockTimeout15Minutes,
    };
  }

  String? _errorText(AppLocalizations l10n, AppLockErrorCode? code) {
    return switch (code) {
      AppLockErrorCode.invalidPinFormat => l10n.appLockErrorInvalidPin,
      AppLockErrorCode.pinMismatch => l10n.appLockErrorPinMismatch,
      _ => null,
    };
  }
}
