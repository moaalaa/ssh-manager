import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/app/theme/app_theme.dart';
import 'package:ssh_manager/core/preferences/terminal_theme_id.dart';
import 'package:ssh_manager/shared/design_system/tokens/app_color_tokens.dart';
import 'package:ssh_manager/shared/design_system/tokens/app_motion_tokens.dart';
import 'package:ssh_manager/shared/design_system/tokens/app_radius_tokens.dart';
import 'package:ssh_manager/shared/design_system/tokens/app_sizing_tokens.dart';
import 'package:ssh_manager/shared/design_system/tokens/app_spacing_tokens.dart';
import 'package:ssh_manager/shared/design_system/tokens/terminal_theme_tokens.dart';

double _contrastRatio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final lighter = math.max(la, lb);
  final darker = math.min(la, lb);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  group('AppColorTokens WCAG AA contrast', () {
    for (final entry in <(String, AppColorTokens)>[
      ('light', AppColorTokens.light),
      ('dark', AppColorTokens.dark),
    ]) {
      final name = entry.$1;
      final tokens = entry.$2;

      test('$name pairs meet WCAG AA contrast requirements', () {
        expect(
          _contrastRatio(tokens.foreground, tokens.background),
          greaterThanOrEqualTo(4.5),
          reason: '$name foreground/background',
        );
        expect(
          _contrastRatio(tokens.mutedForeground, tokens.background),
          greaterThanOrEqualTo(4.5),
          reason: '$name mutedForeground/background',
        );
        expect(
          _contrastRatio(tokens.mutedForeground, tokens.surface),
          greaterThanOrEqualTo(4.5),
          reason: '$name mutedForeground/surface',
        );
        expect(
          _contrastRatio(tokens.primary, tokens.onPrimary),
          greaterThanOrEqualTo(4.5),
          reason: '$name primary/onPrimary',
        );
        expect(
          _contrastRatio(tokens.accent, tokens.onAccent),
          greaterThanOrEqualTo(4.5),
          reason: '$name accent/onAccent',
        );
        expect(
          _contrastRatio(tokens.destructive, tokens.onDestructive),
          greaterThanOrEqualTo(4.5),
          reason: '$name destructive/onDestructive',
        );
        expect(
          _contrastRatio(tokens.inputBorder, tokens.background),
          greaterThanOrEqualTo(3.0),
          reason: '$name inputBorder/background',
        );
        expect(
          _contrastRatio(tokens.inputBorder, tokens.surface),
          greaterThanOrEqualTo(3.0),
          reason: '$name inputBorder/surface',
        );
      });
    }

    test('supports copyWith and lerp', () {
      final copied = AppColorTokens.light.copyWith(
        accent: AppColorTokens.dark.accent,
      );
      expect(copied.accent, AppColorTokens.dark.accent);
      expect(
        AppColorTokens.light.lerp(AppColorTokens.dark, 0.0).background,
        AppColorTokens.light.background,
      );
      expect(
        AppColorTokens.light.lerp(AppColorTokens.dark, 1.0).background,
        AppColorTokens.dark.background,
      );
    });
  });

  group('TerminalThemeTokens', () {
    test('defines all 5 built-in presets with 16 ANSI colors each', () {
      final backgrounds = <Color>{};
      for (final id in TerminalThemeId.values) {
        final tokens = TerminalThemeTokens.fromId(id);
        expect(tokens.id, id);
        expect(tokens.ansiColors.length, 16);
        backgrounds.add(tokens.background);
      }
      expect(backgrounds.length, 5);
    });

    test('supports copyWith and lerp', () {
      final mid = TerminalThemeTokens.dark.lerp(TerminalThemeTokens.light, 0.5);
      expect(mid.ansiColors.length, 16);
      final copied = TerminalThemeTokens.nord.copyWith(defaultFontSize: 15);
      expect(copied.defaultFontSize, 15);
    });
  });

  group('Other token extensions', () {
    test('spacing, radius, sizing lerp and copyWith work cleanly', () {
      expect(
        AppSpacingTokens.standard
            .lerp(AppSpacingTokens.standard.copyWith(lg: 32), 0.5)
            .lg,
        28,
      );
      expect(AppRadiusTokens.standard.copyWith(card: 14).card, 14);
      expect(AppSizingTokens.standard.minTouchTarget, 48);
    });

    test('AppTheme.fromTokens wires all extensions', () {
      final theme = AppTheme.fromTokens(
        colors: AppColorTokens.dark,
        brightness: Brightness.dark,
        terminalTheme: TerminalThemeTokens.dracula,
      );
      expect(theme.extension<AppColorTokens>(), AppColorTokens.dark);
      expect(
        theme.extension<TerminalThemeTokens>()?.id,
        TerminalThemeId.dracula,
      );
      expect(theme.extension<AppMotionTokens>(), isNotNull);
    });
  });

  group('AppMotionTokens Reduce Motion', () {
    testWidgets(
      'returns Duration.zero and scale 1.0 when animations disabled',
      (tester) async {
        late Duration resolvedDuration;
        late double resolvedScale;
        const motion = AppMotionTokens.standard;

        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Builder(
              builder: (context) {
                resolvedDuration = motion.resolveDuration(context, motion.fast);
                resolvedScale = motion.resolvePressScale(context);
                return const SizedBox.shrink();
              },
            ),
          ),
        );

        expect(resolvedDuration, Duration.zero);
        expect(resolvedScale, 1.0);
      },
    );

    testWidgets('returns base duration and press scale normally', (
      tester,
    ) async {
      late Duration resolvedDuration;
      late double resolvedScale;
      const motion = AppMotionTokens.standard;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(disableAnimations: false),
          child: Builder(
            builder: (context) {
              resolvedDuration = motion.resolveDuration(context, motion.fast);
              resolvedScale = motion.resolvePressScale(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(resolvedDuration, motion.fast);
      expect(resolvedScale, motion.pressScale);
    });
  });
}
