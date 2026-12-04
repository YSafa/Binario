import 'dart:ui' show ImageFilter;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../ads/ad_service.dart';
import '../../game/cosmetics.dart';
import '../../game/settings.dart';
import '../../version.dart';
import '../sound.dart';
import '../strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Opens the design's settings modal: effect volume, dark theme and (when
/// [onBackToMenu] is given) a button that returns to the main menu.
Future<void> showSettingsDialog(
  BuildContext context, {
  VoidCallback? onBackToMenu,
}) => showGeneralDialog<void>(
  context: context,
  barrierDismissible: true,
  barrierLabel: Strings.close,
  barrierColor: Colors.transparent,
  transitionDuration: const Duration(milliseconds: 300),
  pageBuilder: (_, _, _) => _SettingsDialog(onBackToMenu: onBackToMenu),
  transitionBuilder: (context, animation, _, child) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutBack,
    );
    return BackdropFilter(
      filter: ImageFilter.blur(
        sigmaX: 8 * animation.value,
        sigmaY: 8 * animation.value,
      ),
      child: ColoredBox(
        color: context.colors.overlay.withValues(alpha: 0.5 * animation.value),
        child: FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween(begin: 0.95, end: 1.0).animate(curved),
            child: child,
          ),
        ),
      ),
    );
  },
);

class _SettingsDialog extends ConsumerWidget {
  const _SettingsDialog({this.onBackToMenu});

  final VoidCallback? onBackToMenu;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final settings = ref.watch(settingsProvider);
    final cosmetics = ref.watch(cosmeticsProvider);
    String name(CosmeticSlot slot) =>
        Strings.cosmeticName(equippedItem(cosmetics, slot).id);
    final controller = ref.read(settingsProvider.notifier);
    final dark = settings.darkMode;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Material(
            key: const ValueKey('settings-dialog'),
            color: dark ? const Color(0xE60B0D1C) : const Color(0xE6FFFFFF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(
                color: dark ? const Color(0x1AFFFFFF) : Colors.white,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          Strings.upper(Strings.settings),
                          style: AppTheme.text(
                            size: 18,
                            weight: 300,
                            spacing: 0.2,
                            color: c.textStrong,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: Icon(Icons.close, color: c.textMuted),
                        tooltip: Strings.close,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          Strings.upper(Strings.sfxVolume),
                          style: AppTheme.label(color: c.textMuted),
                        ),
                      ),
                      Text(
                        '${settings.sfxVolume}%',
                        style: AppTheme.monoText(size: 12, color: c.cyan),
                      ),
                    ],
                  ),
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: dark
                          ? const Color(0xFF06B6D4)
                          : const Color(0xFF22D3EE),
                      inactiveTrackColor: dark
                          ? const Color(0x1AFFFFFF)
                          : const Color(0xFFE2E8F0),
                      thumbColor: Colors.white,
                      trackHeight: 6,
                      overlayColor: const Color(0x2222D3EE),
                    ),
                    child: Slider(
                      key: const ValueKey('sfx-slider'),
                      value: settings.sfxVolume.toDouble(),
                      max: 100,
                      onChanged: (v) => controller.setSfxVolume(v.round()),
                      onChangeEnd: (_) => playSfx(ref, Sfx.move),
                    ),
                  ),
                  Divider(color: c.glassBorder, height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          Strings.upper(Strings.darkTheme),
                          style: AppTheme.label(color: c.textMuted),
                        ),
                      ),
                      Switch(
                        key: const ValueKey('dark-switch'),
                        value: dark,
                        activeThumbColor: const Color(0xFFCFFAFE),
                        activeTrackColor: const Color(0x6606B6D4),
                        onChanged: (v) {
                          playSfx(ref, Sfx.click);
                          controller.setDarkMode(v);
                        },
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          Strings.upper(Strings.vibration),
                          style: AppTheme.label(color: c.textMuted),
                        ),
                      ),
                      Switch(
                        key: const ValueKey('vibration-switch'),
                        value: settings.vibration,
                        activeThumbColor: const Color(0xFFCFFAFE),
                        activeTrackColor: const Color(0x6606B6D4),
                        onChanged: (v) {
                          playSfx(ref, Sfx.click);
                          controller.setVibration(v);
                        },
                      ),
                    ],
                  ),
                  if (onBackToMenu != null) ...[
                    const SizedBox(height: 24),
                    OutlinedButton.icon(
                      key: const ValueKey('back-to-menu'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: c.rose,
                        backgroundColor: c.rose.withValues(alpha: 0.08),
                        side: BorderSide(color: c.roseBorder),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                        onBackToMenu!();
                      },
                      iconAlignment: IconAlignment.end,
                      icon: const Icon(Icons.arrow_forward, size: 16),
                      label: Text(
                        Strings.upper(Strings.backToMenu),
                        style: AppTheme.label(size: 12, color: c.rose),
                      ),
                    ),
                  ],
                  if (ref.read(adServiceProvider).privacyOptionsRequired) ...[
                    const SizedBox(height: 8),
                    TextButton(
                      key: const ValueKey('privacy-options'),
                      onPressed: () =>
                          ref.read(adServiceProvider).showPrivacyOptions(),
                      child: Text(
                        Strings.privacyOptions,
                        style: AppTheme.text(size: 13, color: c.textMuted),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Text(
                    Strings.appearance(
                      name(CosmeticSlot.theme),
                      name(CosmeticSlot.star),
                      name(CosmeticSlot.starColor),
                      name(CosmeticSlot.moon),
                      name(CosmeticSlot.moonColor),
                    ),
                    key: const ValueKey('appearance'),
                    textAlign: TextAlign.center,
                    style: AppTheme.text(size: 12, color: c.textMuted),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    Strings.versionLabel(appVersion),
                    key: const ValueKey('app-version'),
                    textAlign: TextAlign.center,
                    style: AppTheme.text(
                      size: 11,
                      weight: 300,
                      color: c.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
