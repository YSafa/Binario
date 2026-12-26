import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/daily.dart';
import '../core/daily_reminder.dart';
import '../game/daily_controller.dart';
import '../game/daily_service.dart';
import '../game/economy.dart';
import '../game/game_controller.dart';
import '../game/level_board.dart';
import '../game/progress.dart';
import '../game/reminders.dart';
import '../game/settings.dart';
import 'app.dart';
import 'game_screen.dart';
import 'l10n.dart';
import 'leaderboard_screen.dart';
import 'sound.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/glass.dart';

/// The daily button's icon at [now]: a sun from 06:00 to 18:00 on the
/// phone's clock, a moon the rest of the day (the daily puzzle itself still
/// changes at 00:00 UTC).
IconData dailyTimeIcon(DateTime now) {
  final hour = now.toLocal().hour;
  return hour >= 6 && hour < 18
      ? Icons.wb_sunny_outlined
      : Icons.nightlight_outlined;
}

/// The name of a daily difficulty in the app's language.
String difficultyName(BuildContext context, DailyDifficulty d) => switch (d) {
  DailyDifficulty.easy => context.s.difficultyEasy,
  DailyDifficulty.medium => context.s.difficultyMedium,
  DailyDifficulty.hard => context.s.difficultyHard,
};

/// "4 sa 20 dk": a countdown in whole minutes.
String hoursMinutes(BuildContext context, Duration d) =>
    context.s.hoursMinutes(d.inHours, d.inMinutes % 60);

/// What to tell the player about [problem]; [detail] is the server's error
/// code for [DailyProblem.server].
String dailyProblemText(
  BuildContext context,
  DailyProblem problem, [
  String? detail,
]) => switch (problem) {
  DailyProblem.offline => context.s.dailyOfflineBody,
  DailyProblem.notReady => context.s.dailyNotReady,
  DailyProblem.closed => context.s.dailyClosed,
  DailyProblem.rejected || DailyProblem.noName => context.s.dailyFailed,
  DailyProblem.linkFailed => context.s.linkFailed,
  DailyProblem.playedOnDevice => context.s.dailyPlayedOnDevice,
  DailyProblem.server => context.s.dailyServerError(detail ?? '?'),
};

/// A short dialog explaining [problem] (no internet, not ready, a server
/// error with its [detail] code...).
Future<void> showDailyProblem(
  BuildContext context,
  DailyProblem problem, [
  String? detail,
]) => showDialog<void>(
  context: context,
  builder: (context) {
    final c = context.colors;
    return AlertDialog(
      key: ValueKey('daily-problem-${problem.name}'),
      title: problem == DailyProblem.offline
          ? Text(
              context.s.dailyOfflineTitle,
              style: AppTheme.text(size: 18, color: c.textStrong),
            )
          : null,
      content: Text(
        dailyProblemText(context, problem, detail),
        style: AppTheme.text(size: 14, color: c.text),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.s.ok, style: AppTheme.text(color: c.cyan)),
        ),
      ],
    );
  },
);

/// Asks for the profile name (shown on the leaderboard) and saves it.
/// Returns whether a name was saved. [current] fills in the field.
Future<bool> showProfileNameDialog(
  BuildContext context,
  WidgetRef ref, {
  String? current,
}) async {
  final saved = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => _ProfileNameDialog(ref: ref, current: current),
  );
  return saved ?? false;
}

class _ProfileNameDialog extends StatefulWidget {
  const _ProfileNameDialog({required this.ref, this.current});

  final WidgetRef ref;
  final String? current;

  @override
  State<_ProfileNameDialog> createState() => _ProfileNameDialogState();
}

class _ProfileNameDialogState extends State<_ProfileNameDialog> {
  late final _field = TextEditingController(text: widget.current);
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _field.text.trim();
    if (!DailyRules.isValidName(name)) {
      setState(() => _error = context.s.profileNameInvalid);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.ref.read(dailyProvider.notifier).setProfileName(name);
      if (mounted) Navigator.of(context).pop(true);
    } on DailyException catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = dailyProblemText(context, e.problem, e.detail);
      });
    } on ArgumentError {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = context.s.profileNameInvalid;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AlertDialog(
      key: const ValueKey('profile-name-dialog'),
      title: Text(
        context.s.upper(context.s.profileNameTitle),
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
            context.s.profileNameBody(
              DailyRules.nameMinLength,
              DailyRules.nameMaxLength,
            ),
            style: AppTheme.text(size: 13, color: c.textMuted),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('profile-name-field'),
            controller: _field,
            autofocus: true,
            maxLength: DailyRules.nameMaxLength,
            enabled: !_saving,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _save(),
            decoration: InputDecoration(
              hintText: context.s.profileNameHint,
              errorText: _error,
              errorMaxLines: 3,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: Text(
            context.s.cancel,
            style: AppTheme.text(color: c.textMuted),
          ),
        ),
        TextButton(
          key: const ValueKey('profile-name-save'),
          onPressed: _saving ? null : _save,
          child: Text(context.s.save, style: AppTheme.text(color: c.cyan)),
        ),
      ],
    );
  }
}

/// Announces a top-3 [prize] of yesterday's daily (already paid).
Future<void> showPrizeDialog(BuildContext context, DailyPrize prize) =>
    showDialog<void>(
      context: context,
      builder: (context) {
        final c = context.colors;
        return AlertDialog(
          key: const ValueKey('prize-dialog'),
          icon: Icon(Icons.emoji_events, color: c.amber, size: 40),
          title: Text(
            context.s.prizeTitle,
            textAlign: TextAlign.center,
            style: AppTheme.text(size: 20, weight: 500, color: c.textStrong),
          ),
          content: Text(
            context.s.prizeBody(prize.rank, prize.dust),
            textAlign: TextAlign.center,
            style: AppTheme.text(size: 15, color: c.text),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.s.ok, style: AppTheme.text(color: c.cyan)),
            ),
          ],
        );
      },
    );

/// Explains the daily rules before the clock starts; returns whether the
/// player chose to start.
Future<bool> showDailyStartDialog(BuildContext context) async {
  final start = await showDialog<bool>(
    context: context,
    builder: (context) {
      final c = context.colors;
      return AlertDialog(
        key: const ValueKey('daily-start-dialog'),
        title: Text(
          context.s.upper(context.s.daily),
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
              context.s.dailyStartBody,
              style: AppTheme.text(size: 14, color: c.text),
            ),
            const SizedBox(height: 12),
            Text(
              context.s.dailyHelpers(
                Economy.dailyFreeHints,
                Economy.dailyFreeUndos,
              ),
              style: AppTheme.text(size: 13, color: c.textMuted),
            ),
          ],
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
            key: const ValueKey('daily-start'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              context.s.dailyStart,
              style: AppTheme.text(color: c.cyan),
            ),
          ),
        ],
      );
    },
  );
  return start ?? false;
}

/// What the menu's daily button does: continues today's daily, shows today's
/// leaderboard once it is solved, or (after asking for a profile name the
/// first time and explaining the rules) starts it. Problems such as no
/// internet are explained in a dialog.
Future<void> openDaily(BuildContext context, WidgetRef ref) async {
  playSfx(ref, Sfx.click);
  final navigator = Navigator.of(context);
  final daily = ref.read(dailyProvider.notifier);
  final today = daily.today;
  final game = ref.read(dailyGameControllerProvider);
  if (game != null && game.day == today && !game.isWon) {
    ref.read(dailyGameControllerProvider.notifier).resume();
    navigator.push(fadeRoute<void>(const GameScreen(daily: true)));
    return;
  }
  if (ref.read(dailyProvider).resultOf(today) != null) {
    navigator.push(fadeRoute<void>(const LeaderboardScreen()));
    return;
  }
  try {
    // The menu may not have heard back from the server yet (just opened,
    // slow internet): ask whether today is solved before showing the rules.
    final (solved, name) = await _withProgress(
      context,
      () async => (await daily.checkToday(), await daily.profileName()),
    );
    if (!context.mounted) return;
    if (solved != null) {
      navigator.push(fadeRoute<void>(const LeaderboardScreen()));
      return;
    }
    if (daily.lockedToday) {
      await showDailyProblem(context, DailyProblem.playedOnDevice);
      return;
    }
    if (name == null && !await showProfileNameDialog(context, ref)) return;
    if (!context.mounted) return;
    if (!await showDailyStartDialog(context)) return;
    final attempt = await daily.open();
    if (attempt.result != null) {
      navigator.push(fadeRoute<void>(const LeaderboardScreen()));
    } else {
      navigator.push(fadeRoute<void>(const GameScreen(daily: true)));
    }
  } on DailyException catch (e) {
    if (context.mounted) await showDailyProblem(context, e.problem, e.detail);
  }
}

/// Runs [work], covering the screen with a spinner if it takes longer than a
/// moment (so a quick answer shows nothing).
Future<T> _withProgress<T>(
  BuildContext context,
  Future<T> Function() work,
) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  var shown = false;
  final timer = Timer(const Duration(milliseconds: 250), () {
    if (!context.mounted) return;
    shown = true;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const PopScope(
        canPop: false,
        child: Center(
          child: CircularProgressIndicator(key: ValueKey('daily-checking')),
        ),
      ),
    );
  });
  try {
    return await work();
  } finally {
    timer.cancel();
    if (shown) navigator.pop();
  }
}

/// The menu's daily button, under "play" and as wide: "daily puzzle ·
/// medium", "continue", or today's place with the time to the next puzzle.
///
/// When it first appears it sends a waiting result and looks up today's
/// difficulty and place (see [DailyController.refresh]).
class DailyMenuButton extends ConsumerStatefulWidget {
  const DailyMenuButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  ConsumerState<DailyMenuButton> createState() => _DailyMenuButtonState();
}

class _DailyMenuButtonState extends ConsumerState<DailyMenuButton> {
  @override
  void initState() {
    super.initState();
    Future.microtask(_checkServer);
  }

  /// Pays and announces yesterday's prize, if any, and refreshes today.
  /// Also sends the best solved level to the level leaderboard (levels
  /// solved before it existed, or offline).
  Future<void> _checkServer() async {
    if (!mounted) return;
    final daily = ref.read(dailyProvider.notifier);
    final prize = await daily.checkPrizes();
    if (prize != null && mounted) {
      playSfx(ref, Sfx.win);
      await showPrizeDialog(context, prize);
    }
    if (mounted) await daily.refresh();
    // After the daily calls, which sign in to the server first.
    if (mounted) {
      submitBestLevel(
        ref.read(levelBoardServiceProvider),
        ref.read(progressProvider),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final status = ref.watch(dailyProvider);
    final daily = ref.read(dailyProvider.notifier);
    final today = daily.today;
    final game = ref.watch(dailyGameControllerProvider);
    final result = status.resultOf(today);
    final difficulty = status.difficultyOf(today);
    final inProgress = game != null && game.day == today && !game.isWon;

    var icon = dailyTimeIcon(ref.read(clockProvider)());
    String? detail;
    final String label;
    if (result != null) {
      icon = Icons.emoji_events_outlined;
      label = context.s.todaysRanking(result.rank);
      final left = today.timeLeft(ref.read(clockProvider)());
      detail = context.s.nextDailyIn(hoursMinutes(context, left));
    } else if (inProgress) {
      label = context.s.continueDaily;
    } else if (difficulty != null) {
      label = context.s.dailyWithDifficulty(
        difficultyName(context, difficulty),
      );
    } else {
      label = context.s.daily;
    }

    return GlassCard(
      key: const ValueKey('daily-button'),
      radius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
      onTap: widget.onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: c.amber, size: 20),
          const SizedBox(width: 12),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                children: [
                  Text(
                    context.s.upper(label),
                    style: AppTheme.text(
                      size: 13,
                      weight: 500,
                      spacing: 0.15,
                      color: c.textStrong,
                    ),
                  ),
                  if (detail != null)
                    Text(
                      detail,
                      key: const ValueKey('daily-next-in'),
                      style: AppTheme.text(size: 11, color: c.textMuted),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Under the daily win panel: "sending...", "could not send" with a retry
/// button, or the player's place and the leaderboard top.
class DailyWinBox extends ConsumerWidget {
  const DailyWinBox({super.key, required this.day});

  final DailyDay day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final status = ref.watch(dailyProvider);
    final result = status.resultOf(day);
    final Widget top;
    if (result != null) {
      top = Text(
        context.s.upper(context.s.todaysRanking(result.rank)),
        key: const ValueKey('daily-rank'),
        textAlign: TextAlign.center,
        style: AppTheme.text(
          size: 15,
          weight: 500,
          spacing: 0.12,
          color: c.amber,
        ),
      );
    } else if (status.sending || status.sendProblem == null) {
      top = Text(
        context.s.dailySending,
        key: const ValueKey('daily-sending'),
        textAlign: TextAlign.center,
        style: AppTheme.text(size: 14, color: c.textMuted),
      );
    } else {
      top = Column(
        children: [
          Text(
            status.sendProblem == DailyProblem.offline
                ? context.s.dailySendFailed
                : dailyProblemText(context, status.sendProblem!),
            key: const ValueKey('daily-send-failed'),
            textAlign: TextAlign.center,
            style: AppTheme.text(size: 14, color: c.textMuted),
          ),
          TextButton(
            key: const ValueKey('daily-retry'),
            onPressed: () => ref.read(dailyProvider.notifier).submitPending(),
            child: Text(context.s.retry, style: AppTheme.text(color: c.cyan)),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        top,
        const SizedBox(height: 12),
        DailyDayLeaderboard(day: day),
      ],
    );
  }
}

/// After a daily is won: sets the reminder for the next one
/// ([DailyReminder.after]), replacing the previous one. The first time, it
/// asks the player (then Android's permission dialog); when they say no,
/// the reminder stays off until they turn it on in Settings.
Future<void> remindAfterDaily(BuildContext context, WidgetRef ref) async {
  final service = ref.read(reminderServiceProvider);
  if (!service.available) return;
  final settings = ref.read(settingsProvider.notifier);
  var on = ref.read(settingsProvider).dailyReminder;
  if (on == null) {
    // Let the win sound and box settle before asking.
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!context.mounted) return;
    final yes = await showReminderAskDialog(context);
    on = yes && await service.requestPermission();
    settings.setDailyReminder(on);
  }
  if (!on || !context.mounted) return;
  await scheduleDailyReminder(context, ref);
}

/// Sets the reminder for one day after now (see [DailyReminder.after]),
/// with the streak in its text when there is one.
Future<void> scheduleDailyReminder(BuildContext context, WidgetRef ref) {
  final s = context.s;
  final streak = ref.read(dailyProvider.notifier).streak.count;
  final now = ref.read(clockProvider)();
  return ref
      .read(reminderServiceProvider)
      .schedule(
        DailyReminder.after(now.toLocal()),
        title: s.reminderTitle,
        body: streak > 1 ? s.reminderBodyStreak(streak) : s.reminderBody,
      );
}

/// "Remind you tomorrow?": returns whether the player said yes.
Future<bool> showReminderAskDialog(BuildContext context) async {
  final yes = await showDialog<bool>(
    context: context,
    builder: (context) {
      final c = context.colors;
      return AlertDialog(
        key: const ValueKey('reminder-ask'),
        icon: Icon(
          Icons.notifications_active_outlined,
          color: c.cyan,
          size: 36,
        ),
        title: Text(
          context.s.reminderAskTitle,
          textAlign: TextAlign.center,
          style: AppTheme.text(size: 18, weight: 500, color: c.textStrong),
        ),
        content: Text(
          context.s.reminderAskBody,
          textAlign: TextAlign.center,
          style: AppTheme.text(size: 14, color: c.text),
        ),
        actions: [
          TextButton(
            key: const ValueKey('reminder-no'),
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              context.s.reminderAskNo,
              style: AppTheme.text(color: c.textMuted),
            ),
          ),
          TextButton(
            key: const ValueKey('reminder-yes'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              context.s.reminderAskYes,
              style: AppTheme.text(color: c.cyan),
            ),
          ),
        ],
      );
    },
  );
  return yes ?? false;
}
