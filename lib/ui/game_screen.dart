import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/model.dart';
import '../game/economy.dart';
import '../game/game_controller.dart';
import '../game/game_state.dart';
import '../game/hints.dart';
import '../ads/ad_service.dart';
import '../game/ads.dart';
import '../game/wallet.dart';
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
class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  /// How long a new rule break waits before it is shown, so the player can
  /// fix a slip (or finish a two-tap change) without being flagged.
  static const errorDelay = Duration(seconds: 1);

  late final AppLifecycleListener _lifecycle;

  /// Error cells currently highlighted (a delayed copy of the game's).
  Set<CellPosition> _shownErrors = {};

  /// Scrolls the page back to the top when a new level starts.
  final _scroll = ScrollController();
  Timer? _errorTimer;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onHide: () => ref.read(gameControllerProvider.notifier).pause(),
      onShow: () => ref.read(gameControllerProvider.notifier).resume(),
    );
    // A restored game shows its existing mistakes right away.
    _shownErrors = {...?ref.read(gameControllerProvider)?.errorCells};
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
    }
  }

  /// Taps a cell and plays the move sound if the board changed (the win
  /// sound comes from [_onGameChanged]).
  void _tap(CellPosition pos, {bool reverse = false}) {
    final before = ref.read(gameControllerProvider)?.board;
    ref.read(gameControllerProvider.notifier).tapCell(pos, reverse: reverse);
    final after = ref.read(gameControllerProvider);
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
      final now = ref.read(gameControllerProvider)?.errorCells ?? const {};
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
    final extra = ref.read(gameControllerProvider.notifier).doubleReward();
    if (extra > 0) {
      playSfx(ref, Sfx.win);
      showGameSnackBar(context, context.s.rewardDoubled(extra));
    }
  }

  void _backToMenu() {
    ref.read(gameControllerProvider.notifier).pause();
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<GameState?>(gameControllerProvider, _onGameChanged);
    final game = ref.watch(gameControllerProvider);
    if (game == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final controller = ref.read(gameControllerProvider.notifier);
    final hint = game.hint;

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
        // Only in daily puzzles, which hide a helper once it is used up.
        PaidResult.done ||
        PaidResult.unavailable ||
        PaidResult.limitReached => null,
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
                    level: game.level,
                    onBack: () => Navigator.of(context).maybePop(),
                    onSettings: () =>
                        showSettingsDialog(context, onBackToMenu: _backToMenu),
                  ),
                  const SizedBox(height: 20),
                  _StatusBar(game: game),
                  if (game.isChallenge) ...[
                    const SizedBox(height: 12),
                    const _ChallengeBanner(),
                  ],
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
                  if (game.isWon)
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
                        final g = ref.read(gameControllerProvider);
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
                            badge: CostBadge(
                              Economy.hintCost(game.hintsUsed, wallet),
                              freeLeft:
                                  Economy.freeHintsPerLevel - game.hintsUsed,
                              tokens: wallet.hintTokens,
                            ),
                            onPressed: hint == null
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
                            badge: CostBadge(
                              Economy.undoCost(game.undosUsed, wallet),
                              freeLeft:
                                  Economy.freeUndosPerLevel - game.undosUsed,
                              tokens: wallet.undoTokens,
                            ),
                            onPressed: game.canUndo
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

/// Back button, the level number and the settings button. The game's big
/// title is left to the main menu so the board gets the space.
class _Header extends StatelessWidget {
  const _Header({
    required this.level,
    required this.onBack,
    required this.onSettings,
  });

  final int level;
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
                  context.s.upper(context.s.levelLabel),
                  style: AppTheme.label(size: 13, color: c.textMuted),
                ),
                const SizedBox(width: 10),
                Text(
                  '$level',
                  key: const ValueKey('level'),
                  style: AppTheme.monoText(size: 20, color: c.amber),
                ),
              ],
            ),
          ),
        ),
        const DustCounter(),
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

class _ChallengeBanner extends StatelessWidget {
  const _ChallengeBanner();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GlassCard(
      key: const ValueKey('challenge-banner'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(Icons.auto_awesome, color: c.purple),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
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
