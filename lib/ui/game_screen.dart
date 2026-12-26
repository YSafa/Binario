import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:material_ui/material_ui.dart';

import '../core/daily.dart';
import '../core/model.dart';
import '../game/daily_controller.dart';
import '../game/economy.dart';
import '../game/game_controller.dart';
import '../game/game_state.dart';
import '../game/hints.dart';
import '../game/level_board.dart';
import '../game/progress.dart';
import '../game/settings.dart';
import '../ads/ad_service.dart';
import '../game/ads.dart';
import '../game/wallet.dart';
import 'app.dart';
import 'daily_ui.dart';
import 'leaderboard_screen.dart';
import 'loading_screen.dart';
import 'haptics.dart';
import 'sound.dart';
import 'l10n.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/ad_offers.dart';
import 'widgets/board_view.dart';
import 'widgets/dust_counter.dart';
import 'widgets/glass.dart';
import 'widgets/hint_panel.dart';
import 'widgets/settings_dialog.dart';
import 'widgets/timer_text.dart';
import 'widgets/win_panel.dart';

/// The screen where a level is played, laid out like the design: title and
/// settings, time / moves / level pills, the board, hint panel and the
/// hint / undo / "Hatasız" / restart buttons.
///
/// Expects a level to be started in [gameControllerProvider]. Pauses the
/// clock when the app goes to the background or the player leaves.
///
/// With [daily] it plays the daily puzzle of [dailyGameControllerProvider]
/// instead: the day and difficulty in the header, only the day's free hint
/// and undos, no "Hatasız", and the leaderboard on the win screen.
class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key, this.daily = false});

  /// Plays the daily puzzle instead of the current level.
  final bool daily;

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  /// The game shown: the level or the daily puzzle.
  ProviderListenable<GameState?> get _gameProvider =>
      widget.daily ? dailyGameControllerProvider : gameControllerProvider;

  /// The controller of [_gameProvider].
  GameController get _controller => widget.daily
      ? ref.read(dailyGameControllerProvider.notifier)
      : ref.read(gameControllerProvider.notifier);

  /// How long a new rule break waits before it is shown, so the player can
  /// fix a slip (or finish a two-tap change) without being flagged.
  static const errorDelay = Duration(seconds: 1);

  late final AppLifecycleListener _lifecycle;

  /// Error cells currently highlighted (a delayed copy of the game's).
  Set<CellPosition> _shownErrors = {};

  /// Scrolls the page back to the top when a new level starts.
  final _scroll = ScrollController();
  Timer? _errorTimer;

  /// Whether the first challenge's explanation was already queued.
  bool _challengeIntroQueued = false;

  /// On the player's first challenge level, explains it once in a dialog
  /// (later challenges only show the icon by the level number).
  void _maybeExplainChallenge(GameState game) {
    if (!game.isChallenge || _challengeIntroQueued) return;
    if (ref.read(settingsProvider).challengeSeen) return;
    _challengeIntroQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      ref.read(settingsProvider.notifier).markChallengeSeen();
      await showChallengeInfo(context);
    });
  }

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onHide: () => _controller.pause(),
      onShow: () => _controller.resume(),
    );
    // A restored game shows its existing mistakes right away.
    _shownErrors = {...?ref.read(_gameProvider)?.errorCells};
  }

  @override
  void dispose() {
    _errorTimer?.cancel();
    _lifecycle.dispose();
    _scroll.dispose();
    super.dispose();
  }

  /// Plays the matching sound when a move lands and schedules error display.
  void _onGameChanged(GameState? before, GameState? after) {
    if (before?.level != after?.level) {
      _errorTimer?.cancel();
      setState(() => _shownErrors = {});
      if (_scroll.hasClients) _scroll.jumpTo(0);
    }
    _syncErrors(after);
    if (before != null &&
        after != null &&
        before.level == after.level &&
        !before.isWon &&
        after.isWon) {
      playSfx(ref, Sfx.win);
      buzz(ref, Buzz.win);
      if (after.isDaily) unawaited(remindAfterDaily(context, ref));
      // The level leaderboard keeps the best solved level (progress moves
      // on with this win first).
      if (!after.isDaily) {
        Future.microtask(() {
          if (!mounted) return;
          submitBestLevel(
            ref.read(levelBoardServiceProvider),
            ref.read(progressProvider),
          );
        });
      }
      // A full-screen ad is shown when leaving this win screen: request it
      // now, only when one is due (never earlier, so none goes unshown).
      if (!after.isDaily &&
          ref.read(adsProvider.notifier).interstitialDue(after.level)) {
        ref.read(adServiceProvider).prepareInterstitial();
      }
    }
  }

  /// Taps a cell and plays the move sound if the board changed (the win
  /// sound comes from [_onGameChanged]).
  void _tap(CellPosition pos, {bool reverse = false}) {
    final before = ref.read(_gameProvider)?.board;
    _controller.tapCell(pos, reverse: reverse);
    final after = ref.read(_gameProvider);
    if (after != null && !after.isWon && after.board != before) {
      playSfx(ref, Sfx.move);
    }
  }

  /// Fixed errors disappear at once; new ones appear (with the error sound)
  /// only after [errorDelay] without further changes.
  void _syncErrors(GameState? game) {
    final current = game?.errorCells ?? const <CellPosition>{};
    final kept = _shownErrors.intersection(current);
    if (kept.length != _shownErrors.length) {
      setState(() => _shownErrors = kept);
    }
    _errorTimer?.cancel();
    if (current.difference(_shownErrors).isEmpty) return;
    _errorTimer = Timer(errorDelay, () {
      if (!mounted) return;
      final now = ref.read(_gameProvider)?.errorCells ?? const {};
      if (now.difference(_shownErrors).isEmpty) return;
      playSfx(ref, Sfx.error);
      buzz(ref, Buzz.mistake);
      setState(() => _shownErrors = {...now});
    });
  }

  /// Leaves the win screen with [go] (next level or menu), first showing a
  /// full-screen ad when one is due (see [AdsController.interstitialDue]).
  Future<void> _leaveWin(GameState game, VoidCallback go) async {
    playSfx(ref, Sfx.click);
    final ads = ref.read(adServiceProvider);
    final counter = ref.read(adsProvider.notifier);
    if (ads.available &&
        counter.interstitialDue(
          game.level,
          watchedRewarded: game.rewardDoubled,
        )) {
      await ads.showInterstitial();
      counter.interstitialShown();
      if (!mounted) return;
    }
    go();
  }

  bool _watchingAd = false;

  /// Shows a rewarded ad and doubles the win's dust when it was watched.
  Future<void> _watchAdToDouble() async {
    if (_watchingAd) return;
    playSfx(ref, Sfx.click);
    setState(() => _watchingAd = true);
    final earned = await ref.read(adServiceProvider).showRewarded();
    if (!mounted) return;
    setState(() => _watchingAd = false);
    if (!earned) {
      showGameSnackBar(context, context.s.adUnavailable);
      return;
    }
    final extra = _controller.doubleReward();
    if (extra > 0) {
      playSfx(ref, Sfx.win);
      showGameSnackBar(context, context.s.rewardDoubled(extra));
    }
  }

  /// The difficulty of the daily puzzle shown, or `null` for a level.
  DailyDifficulty? get _dailyDifficulty => widget.daily
      ? ref.read(dailyGameControllerProvider.notifier).difficulty
      : null;

  void _backToMenu() {
    _controller.pause();
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<GameState?>(_gameProvider, _onGameChanged);
    final game = ref.watch(_gameProvider);
    if (game == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final controller = _controller;
    final hint = game.hint;
    _maybeExplainChallenge(game);

    void click(VoidCallback action) {
      playSfx(ref, Sfx.click);
      action();
    }

    final wallet = ref.watch(walletProvider);

    /// Shows a short message at the bottom of the screen.
    void say(String message) => showGameSnackBar(context, message);

    /// Runs a paid action and tells the player when it did not do anything
    /// useful (too little dust, or "Hatasız" found no mistake).
    void paid(PaidResult Function() action) {
      playSfx(ref, Sfx.click);
      final result = action();
      if (result == PaidResult.notEnoughDust) {
        sayNotEnoughDust(context, ref);
        return;
      }
      final message = switch (result) {
        PaidResult.notEnoughDust => null,
        PaidResult.noMistakes => context.s.noMistakes,
        PaidResult.alreadyChecked => context.s.alreadyChecked,
        PaidResult.limitReached => context.s.dailyHelperUsedUp,
        PaidResult.done || PaidResult.unavailable => null,
      };
      if (message != null) say(message);
    }

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) controller.pause();
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: ListView(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: [
                  _Header(
                    label: game.isDaily
                        ? context.s.dailyLabel
                        : context.s.levelLabel,
                    value: game.isDaily
                        ? MaterialLocalizations.of(context)
                              .formatShortMonthDay(game.day!.start)
                        : '${game.level}',
                    showDust: !game.isDaily,
                    challenge: game.isChallenge,
                    tag: switch (_dailyDifficulty) {
                      final d? => difficultyName(context, d),
                      null => null,
                    },
                    onBack: () => Navigator.of(context).maybePop(),
                    onSettings: () =>
                        showSettingsDialog(context, onBackToMenu: _backToMenu),
                  ),
                  const SizedBox(height: 20),
                  _StatusBar(game: game),
                  const SizedBox(height: 24),
                  BoardView(
                    puzzle: game.puzzle,
                    board: game.board,
                    errorCells: _shownErrors,
                    hintTarget: hint?.target,
                    hintTargetIsMistake: hint?.kind == HintKind.wrongCell,
                    hintReasons: hint?.highlight ?? const {},
                    onCellTap: game.isWon ? null : _tap,
                    onCellSecondaryTap: game.isWon
                        ? null
                        : (pos) => _tap(pos, reverse: true),
                    overlay: game.isWon
                        ? WinPanel(
                            time: game.elapsedBefore,
                            moves: game.moves,
                            hints: game.hintsUsed,
                            newTimeRecord: game.newTimeRecord,
                            newMoveRecord: game.newMoveRecord,
                            reward: game.reward,
                          )
                        : null,
                  ),
                  const SizedBox(height: 24),
                  if (game.isWon && game.isDaily) ...[
                    DailyWinBox(day: game.day!),
                    const SizedBox(height: 16),
                    WinActions(
                      nextLabel: context.s.leaderboard,
                      onNext: () {
                        playSfx(ref, Sfx.click);
                        Navigator.of(context).pushReplacement(
                          fadeRoute<void>(const LeaderboardScreen()),
                        );
                      },
                      onMenu: () {
                        playSfx(ref, Sfx.click);
                        _backToMenu();
                      },
                    ),
                  ] else if (game.isWon)
                    WinActions(
                      onNext: () => _leaveWin(
                        game,
                        () => openLevel(
                          Navigator.of(context),
                          game.level + 1,
                          replace: true,
                        ),
                      ),
                      onMenu: () => _leaveWin(game, _backToMenu),
                      // Only where ads work, once per win, and only when
                      // the solve earned dust.
                      onWatchAd:
                          ref.read(adServiceProvider).available &&
                              game.reward.dust > 0 &&
                              !game.rewardDoubled &&
                              !_watchingAd
                          ? _watchAdToDouble
                          : null,
                    ),
                  if (hint != null) ...[
                    HintPanel(
                      hint: hint,
                      puzzle: game.puzzle,
                      onApply: () {
                        controller.applyHint();
                        final g = ref.read(_gameProvider);
                        if (g != null && !g.isWon) playSfx(ref, Sfx.move);
                      },
                      onClose: () => click(controller.dismissHint),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (!game.isWon) ...[
                    // Main actions: big, with what is left for free.
                    Row(
                      children: [
                        Expanded(
                          child: ActionButton(
                            key: const ValueKey('hint-button'),
                            icon: Icons.lightbulb_outline,
                            label: context.s.hint,
                            variant: ActionVariant.primary,
                            large: true,
                            badge: game.isDaily
                                ? CostBadge(
                                    Cost.free,
                                    freeLeft:
                                        Economy.dailyFreeHints - game.hintsUsed,
                                  )
                                : CostBadge(
                                    Economy.hintCost(game.hintsUsed, wallet),
                                    freeLeft:
                                        Economy.freeHintsPerLevel -
                                        game.hintsUsed,
                                    tokens: wallet.hintTokens,
                                  ),
                            onPressed:
                                hint == null &&
                                    controller.canUse(Helper.hint, game)
                                ? () => paid(controller.showHint)
                                : null,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ActionButton(
                            key: const ValueKey('undo-button'),
                            icon: Icons.undo,
                            label: context.s.undo,
                            large: true,
                            badge: game.isDaily
                                ? CostBadge(
                                    Cost.free,
                                    freeLeft:
                                        Economy.dailyFreeUndos - game.undosUsed,
                                  )
                                : CostBadge(
                                    Economy.undoCost(game.undosUsed, wallet),
                                    freeLeft:
                                        Economy.freeUndosPerLevel -
                                        game.undosUsed,
                                    tokens: wallet.undoTokens,
                                  ),
                            onPressed:
                                game.canUndo &&
                                    controller.canUse(Helper.undo, game)
                                ? () => paid(controller.undo)
                                : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        // Enabled whenever there is a move to take back, not
                        // only when the board has a mistake, so the button
                        // does not give away whether the board is correct.
                        // The daily puzzle has no "Hatasız".
                        if (!game.isDaily) ...[
                          Expanded(
                            child: ActionButton(
                              key: const ValueKey('rewind-button'),
                              icon: Icons.verified_outlined,
                              label: context.s.rewind,
                              variant: ActionVariant.success,
                              badge: CostBadge(
                                Economy.rewindCost(wallet),
                                tokens: wallet.rewindTokens,
                              ),
                              onPressed: game.canUndo
                                  ? () => paid(controller.rewindToLastCorrect)
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          child: ActionButton(
                            key: const ValueKey('restart-button'),
                            icon: Icons.restart_alt,
                            label: context.s.restart,
                            variant: ActionVariant.danger,
                            onPressed: game.board == game.puzzle.initialBoard()
                                ? null
                                : () => click(controller.restart),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Back button, what is played ("BÖLÜM 12", or "GÜNLÜK 6 Ara" with the
/// difficulty) and the settings button. The game's big title is left to the
/// main menu so the board gets the space.
class _Header extends StatelessWidget {
  const _Header({
    required this.label,
    required this.value,
    this.tag,
    this.showDust = true,
    this.challenge = false,
    required this.onBack,
    required this.onSettings,
  });

  /// Shows the challenge icon by [value] (tap: what a challenge is).
  final bool challenge;

  /// "Bölüm" or "Günlük".
  final String label;

  /// The level number or the daily's date.
  final String value;

  /// A small tag after [value] (the daily's difficulty).
  final String? tag;

  /// Whether the star dust is shown (not in the daily puzzle, which
  /// cannot spend it).
  final bool showDust;

  final VoidCallback onBack;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Row(
      children: [
        IconButton(
          key: const ValueKey('game-back'),
          tooltip: context.s.back,
          onPressed: onBack,
          icon: Icon(Icons.chevron_left, color: c.textMuted),
        ),
        Expanded(
          // Shrinks on very narrow phones instead of overflowing.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  context.s.upper(label),
                  style: AppTheme.label(size: 13, color: c.textMuted),
                ),
                const SizedBox(width: 10),
                Text(
                  value,
                  key: const ValueKey('level'),
                  style: AppTheme.monoText(size: 20, color: c.amber),
                ),
                if (challenge) ...[
                  const SizedBox(width: 4),
                  InkWell(
                    key: const ValueKey('challenge-icon'),
                    customBorder: const CircleBorder(),
                    onTap: () => showChallengeInfo(context),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Icon(
                        Icons.auto_awesome,
                        size: 18,
                        color: c.purple,
                        semanticLabel: context.s.challenge,
                      ),
                    ),
                  ),
                ],
                if (tag case final tag?) ...[
                  const SizedBox(width: 10),
                  Text(
                    context.s.upper(tag),
                    key: const ValueKey('daily-difficulty'),
                    style: AppTheme.label(size: 11, color: c.purple),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (showDust) const DustCounter(),
        IconButton(
          key: const ValueKey('game-settings'),
          tooltip: context.s.settings,
          onPressed: onSettings,
          icon: Icon(Icons.settings_outlined, color: c.textMuted),
        ),
      ],
    );
  }
}

/// Time and moves pills, in two equal columns so growing numbers never
/// re-flow the row (and push the board down).
class _StatusBar extends ConsumerWidget {
  const _StatusBar({required this.game});

  final GameState game;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final clock = ref.read(clockProvider);
    return Row(
      children: [
        Expanded(
          child: StatPill(
            label: context.s.time,
            valueColor: c.cyan,
            value: TimerText(
              elapsed: () => game.elapsedAt(clock()),
              running: game.runningSince != null,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: StatPill(
            label: context.s.moves,
            valueColor: c.purple,
            value: Text('${game.moves}', key: const ValueKey('moves')),
          ),
        ),
      ],
    );
  }
}

/// What a challenge level ("Meydan okuma") is, in a small dialog: shown on
/// the first challenge and when its icon by the level number is tapped. A
/// dialog, so the board never moves down for it.
Future<void> showChallengeInfo(BuildContext context) => showDialog<void>(
  context: context,
  builder: (context) => Dialog(
    key: const ValueKey('challenge-info'),
    backgroundColor: Colors.transparent,
    child: GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: const _ChallengeCard(),
    ),
  ),
);

class _ChallengeCard extends StatelessWidget {
  const _ChallengeCard();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(Icons.auto_awesome, color: c.purple),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              // Only as tall as the text: a dialog offers the whole screen.
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.s.challenge,
                  style: AppTheme.text(
                    size: 14,
                    weight: 500,
                    spacing: 0.05,
                    color: c.purple,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.s.challengeBody,
                  style: AppTheme.text(
                    size: 12,
                    weight: 300,
                    color: c.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
