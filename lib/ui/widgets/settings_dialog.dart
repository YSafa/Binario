import 'dart:ui' show ImageFilter;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../ads/ad_service.dart';
import '../../game/cloud_save.dart';
import '../../game/cosmetics.dart';
import '../../game/daily_controller.dart';
import '../../game/daily_service.dart';
import '../../game/level_board.dart';
import '../../game/progress.dart';
import '../../game/reminders.dart';
import '../../game/settings.dart';
import '../../version.dart';
import '../daily_ui.dart';
import '../sound.dart';
import '../l10n.dart';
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
  barrierLabel: context.s.close,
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

  /// Asks first, then deletes the account (profile, streak, leaderboard
  /// rows) and says when it is done or why it failed.
  Future<void> _deleteAccount(BuildContext context, WidgetRef ref) async {
    playSfx(ref, Sfx.click);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) {
        final c = context.colors;
        return AlertDialog(
          key: const ValueKey('delete-account-confirm'),
          title: Text(
            context.s.deleteAccountTitle,
            style: AppTheme.text(size: 18, color: c.textStrong),
          ),
          content: Text(
            context.s.deleteAccountBody,
            style: AppTheme.text(size: 14, color: c.text),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                context.s.cancel,
                style: AppTheme.text(color: c.textMuted),
              ),
            ),
            TextButton(
              key: const ValueKey('delete-account-yes'),
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(
                context.s.delete,
                style: AppTheme.text(color: c.rose),
              ),
            ),
          ],
        );
      },
    );
    if (ok != true || !context.mounted) return;
    try {
      await ref.read(dailyProvider.notifier).deleteAccount();
      if (context.mounted) _say(context, context.s.deleteAccountDone);
    } on DailyException catch (e) {
      if (context.mounted) await showDailyProblem(context, e.problem, e.detail);
    }
  }

  /// Looks up the profile name (it lives on the server) and lets the player
  /// change it; explains it when there is no internet.
  Future<void> _changeProfileName(BuildContext context, WidgetRef ref) async {
    playSfx(ref, Sfx.click);
    try {
      final current = await ref.read(dailyProvider.notifier).profileName();
      if (context.mounted) {
        await showProfileNameDialog(context, ref, current: current);
      }
    } on DailyException catch (e) {
      if (context.mounted) await showDailyProblem(context, e.problem, e.detail);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final settings = ref.watch(settingsProvider);
    final cosmetics = ref.watch(cosmeticsProvider);
    String name(CosmeticSlot slot) =>
        context.s.cosmeticName(equippedItem(cosmetics, slot).id);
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
            // Scrolls on small screens with large text.
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.s.upper(context.s.settings),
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
                        tooltip: context.s.close,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.s.upper(context.s.sfxVolume),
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
                          context.s.upper(context.s.darkTheme),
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
                          context.s.upper(context.s.vibration),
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
                  const _ReminderRow(),
                  Row(
                    // The picker sits at the right edge, like the switches above.
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          context.s.upper(context.s.language),
                          style: AppTheme.label(color: c.textMuted),
                        ),
                      ),
                      Flexible(
                        child: _LanguagePicker(
                          onChanged: (code) {
                            playSfx(ref, Sfx.click);
                            controller.setLanguage(code);
                          },
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.s.upper(context.s.profileName),
                          style: AppTheme.label(color: c.textMuted),
                        ),
                      ),
                      TextButton(
                        key: const ValueKey('profile-name-change'),
                        onPressed: () => _changeProfileName(context, ref),
                        child: Text(
                          context.s.change,
                          style: AppTheme.text(size: 14, color: c.cyan),
                        ),
                      ),
                    ],
                  ),
                  const _GooglePlayRow(),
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
                        context.s.upper(context.s.backToMenu),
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
                        context.s.privacyOptions,
                        style: AppTheme.text(size: 13, color: c.textMuted),
                      ),
                    ),
                  ],
                  TextButton(
                    key: const ValueKey('delete-account'),
                    onPressed: () => _deleteAccount(context, ref),
                    child: Text(
                      context.s.deleteAccount,
                      style: AppTheme.text(size: 13, color: c.rose),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.s.appearance(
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
                    context.s.versionLabel(appVersion),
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

/// The language setting's button: the current language's own name. A tap
/// opens the list of languages.
class _LanguagePicker extends StatelessWidget {
  const _LanguagePicker({required this.onChanged});

  /// Called with the code of a translated language the player picked.
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final current = codeOfLocale(Localizations.localeOf(context));
    return TextButton(
      key: const ValueKey('language-picker'),
      style: TextButton.styleFrom(
        minimumSize: const Size(0, 48),
        padding: const EdgeInsetsDirectional.only(start: 12),
      ),
      onPressed: () async {
        final code = await showDialog<String>(
          context: context,
          builder: (_) => _LanguageList(current: current),
        );
        if (code != null && code != current) onChanged(code);
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              languageName(current),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.text(size: 14, color: c.cyan),
            ),
          ),
          // The chevron's glyph ends 7 px before its box; shifted so it
          // lines up with the switch tracks' outer edge (4 px inside the row);
          // the icon mirrors in right-to-left languages, so does the shift.
          Transform.translate(
            offset: Offset(
              Directionality.of(context) == TextDirection.rtl ? -3 : 3,
              0,
            ),
            child: Icon(Icons.chevron_right_rounded, size: 20, color: c.cyan),
          ),
        ],
      ),
    );
  }
}

/// Every language in alphabetical order of its own name. Translated ones can
/// be picked (the current one is ticked); the others say "coming soon".
class _LanguageList extends StatelessWidget {
  const _LanguageList({required this.current});

  final String current;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final s = context.s;
    return AlertDialog(
      key: const ValueKey('language-list'),
      title: Text(
        s.upper(s.language),
        style: AppTheme.text(
          size: 18,
          weight: 300,
          spacing: 0.15,
          color: c.textStrong,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      content: SizedBox(
        width: 320,
        height: (MediaQuery.sizeOf(context).height * 0.55).clamp(200, 420),
        child: Builder(
          builder: (context) {
            final codes = sortedLanguageCodes();
            const rowHeight = 48.0;
            // Opens with the current language in view.
            final at = codes.indexOf(current);
            return ListView.builder(
              itemExtent: rowHeight,
              controller: ScrollController(
                initialScrollOffset: at < 3 ? 0 : (at - 3) * rowHeight,
              ),
              itemCount: codes.length,
              itemBuilder: (_, i) => _LanguageTile(
                code: codes[i],
                ready: languageNames.containsKey(codes[i]),
                selected: codes[i] == current,
              ),
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(s.close),
        ),
      ],
    );
  }
}

/// One language in [_LanguageList].
class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.code,
    required this.ready,
    required this.selected,
  });

  final String code;

  /// Translated, so it can be picked.
  final bool ready;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ListTile(
      key: ValueKey('language-$code'),
      enabled: ready,
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
      title: Text(
        languageName(code),
        style: AppTheme.text(
          size: 15,
          color: !ready
              ? c.textMuted.withValues(alpha: 0.5)
              : selected
              ? c.cyan
              : c.textStrong,
        ),
      ),
      trailing: selected
          ? Icon(Icons.check_rounded, color: c.cyan)
          : ready
          ? null
          : Text(
              context.s.languageSoon,
              style: AppTheme.text(
                size: 11,
                color: c.textMuted.withValues(alpha: 0.6),
              ),
            ),
      onTap: ready ? () => Navigator.of(context).pop(code) : null,
    );
  }
}

/// A short message at the bottom of the screen.
void _say(BuildContext context, String message) =>
    ScaffoldMessenger.maybeOf(context)
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
        ),
      );

/// "GOOGLE PLAY  [Bağla]" or "GOOGLE PLAY  ✓ Bağlı": links the daily profile
/// to the player's Google Play account, so it moves to a new phone; tapping
/// "Bağlı" offers to unlink it (to switch accounts).
class _GooglePlayRow extends ConsumerStatefulWidget {
  const _GooglePlayRow();

  @override
  ConsumerState<_GooglePlayRow> createState() => _GooglePlayRowState();
}

class _GooglePlayRowState extends ConsumerState<_GooglePlayRow> {
  late Future<bool> _linked = _check();
  bool _linking = false;

  Future<bool> _check() => ref
      .read(dailyProvider.notifier)
      .isLinkedToGooglePlay()
      .catchError((Object _) => false);

  Future<void> _link() async {
    playSfx(ref, Sfx.click);
    setState(() => _linking = true);
    try {
      final switched = await ref.read(dailyProvider.notifier).linkGooglePlay();
      submitBestLevel(
        ref.read(levelBoardServiceProvider),
        ref.read(progressProvider),
      );
      final sync = ref.read(cloudSyncProvider);
      final cloud = await sync.afterLink();
      if (!mounted) return;
      if (cloud != null) {
        await _offerCloudSave(sync, cloud);
        return;
      }
      _say(
        context,
        switched
            ? context.s.linkedGooglePlaySwitched
            : context.s.linkedGooglePlayDone,
      );
    } on DailyException catch (e) {
      if (mounted) await showDailyProblem(context, e.problem, e.detail);
    } finally {
      if (mounted) {
        setState(() {
          _linking = false;
          _linked = _check();
        });
      }
    }
  }

  /// Asks first, then unlinks this phone from Google Play: the profile,
  /// cloud save and streak stay with the account; the phone starts a new
  /// anonymous profile and keeps its progress.
  Future<void> _unlink() async {
    playSfx(ref, Sfx.click);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) {
        final c = context.colors;
        return AlertDialog(
          key: const ValueKey('unlink-dialog'),
          title: Text(
            context.s.unlinkTitle,
            style: AppTheme.text(size: 18, weight: 500, color: c.textStrong),
          ),
          content: Text(
            context.s.unlinkBody,
            style: AppTheme.text(size: 14, color: c.text),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                context.s.cancel,
                style: AppTheme.text(color: c.textMuted),
              ),
            ),
            TextButton(
              key: const ValueKey('unlink-yes'),
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(
                context.s.unlink,
                style: AppTheme.text(color: c.rose),
              ),
            ),
          ],
        );
      },
    );
    if (ok != true || !mounted) return;
    setState(() => _linking = true);
    try {
      await ref.read(dailyProvider.notifier).unlinkGooglePlay();
      ref.read(cloudSyncProvider).forget();
      if (mounted) _say(context, context.s.unlinkDone);
    } on DailyException catch (e) {
      if (mounted) await showDailyProblem(context, e.problem, e.detail);
    } finally {
      if (mounted) {
        setState(() {
          _linking = false;
          _linked = _check();
        });
      }
    }
  }

  /// The Google Play account has a cloud save that differs from this phone:
  /// a phone that has not solved anything takes it, otherwise the player
  /// chooses. Taking it returns to the main menu first, since the open
  /// level may belong to the replaced progress.
  Future<void> _offerCloudSave(CloudSync sync, CloudSave cloud) async {
    final useCloud =
        sync.phoneIsNew ||
        await showCloudSaveDialog(context, cloud: cloud, phone: sync.collect());
    if (!mounted) return;
    if (!useCloud) {
      await sync.upload();
      if (mounted) _say(context, context.s.linkedGooglePlayDone);
      return;
    }
    final messenger = ScaffoldMessenger.maybeOf(context);
    final message = context.s.cloudSaveRestored(cloud.level);
    Navigator.of(context).popUntil((route) => route.isFirst);
    await sync.restore(cloud);
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Row(
      children: [
        Expanded(
          child: Text(
            context.s.upper(context.s.googlePlay),
            style: AppTheme.label(color: c.textMuted),
          ),
        ),
        FutureBuilder<bool>(
          future: _linked,
          builder: (context, snapshot) {
            if (snapshot.data ?? false) {
              // Tapping "Linked" offers to unlink (e.g. to switch accounts).
              return TextButton(
                key: const ValueKey('google-play-linked-button'),
                onPressed: _linking ? null : _unlink,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, size: 16, color: c.emerald),
                    const SizedBox(width: 6),
                    Text(
                      context.s.linkedGooglePlay,
                      key: const ValueKey('google-play-linked'),
                      style: AppTheme.text(size: 14, color: c.emerald),
                    ),
                  ],
                ),
              );
            }
            return TextButton(
              key: const ValueKey('google-play-link'),
              onPressed: _linking || !snapshot.hasData ? null : _link,
              child: Text(
                context.s.linkGooglePlay,
                style: AppTheme.text(size: 14, color: c.cyan),
              ),
            );
          },
        ),
      ],
    );
  }
}

/// Asks which progress to keep after linking: the Google Play account's
/// [cloud] save or this [phone]'s data. Returns whether the cloud save was
/// chosen; the player has to pick one.
Future<bool> showCloudSaveDialog(
  BuildContext context, {
  required CloudSave cloud,
  required CloudSave phone,
}) async {
  final useCloud = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      final c = context.colors;
      final s = context.s;
      return PopScope(
        canPop: false,
        child: AlertDialog(
          key: const ValueKey('cloud-save-dialog'),
          title: Text(
            s.upper(s.cloudSaveTitle),
            style: AppTheme.text(
              size: 18,
              weight: 300,
              spacing: 0.15,
              color: c.textStrong,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.cloudSaveBody,
                style: AppTheme.text(size: 14, color: c.text),
              ),
              const SizedBox(height: 12),
              Text(
                s.cloudSaveCloud(cloud.level, cloud.wallet.dust),
                style: AppTheme.text(size: 14, color: c.textStrong),
              ),
              const SizedBox(height: 4),
              Text(
                s.cloudSavePhone(phone.level, phone.wallet.dust),
                style: AppTheme.text(size: 14, color: c.textStrong),
              ),
            ],
          ),
          actions: [
            TextButton(
              key: const ValueKey('cloud-save-phone'),
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                s.cloudSaveUsePhone,
                style: AppTheme.text(color: c.textMuted),
              ),
            ),
            TextButton(
              key: const ValueKey('cloud-save-cloud'),
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(
                s.cloudSaveUseCloud,
                style: AppTheme.text(color: c.cyan),
              ),
            ),
          ],
        ),
      );
    },
  );
  return useCloud ?? false;
}

/// "GÜNLÜK BİLDİRİM" on/off: the daily puzzle reminder (only where the
/// device can show one). Turning it on asks for Android's permission; off
/// removes the reminder already set.
class _ReminderRow extends ConsumerWidget {
  const _ReminderRow();

  Future<void> _set(BuildContext context, WidgetRef ref, bool on) async {
    playSfx(ref, Sfx.click);
    final service = ref.read(reminderServiceProvider);
    final settings = ref.read(settingsProvider.notifier);
    if (!on) {
      settings.setDailyReminder(false);
      await service.cancel();
      return;
    }
    final allowed = await service.requestPermission();
    settings.setDailyReminder(allowed);
    if (!allowed && context.mounted) _say(context, context.s.reminderDenied);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(reminderServiceProvider).available) {
      return const SizedBox.shrink();
    }
    final c = context.colors;
    final on = ref.watch(settingsProvider.select((s) => s.dailyReminder));
    return Row(
      children: [
        Expanded(
          child: Text(
            context.s.upper(context.s.dailyReminder),
            style: AppTheme.label(color: c.textMuted),
          ),
        ),
        Switch(
          key: const ValueKey('reminder-switch'),
          value: on ?? false,
          activeThumbColor: const Color(0xFFCFFAFE),
          activeTrackColor: const Color(0x6606B6D4),
          onChanged: (v) => _set(context, ref, v),
        ),
      ],
    );
  }
}
