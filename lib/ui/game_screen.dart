import 'dart:async';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/model.dart';
import '../game/economy.dart';
import '../game/game_controller.dart';
import '../game/game_state.dart';
import '../game/hints.dart';
import '../game/wallet.dart';
import 'sound.dart';
import 'strings.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/board_view.dart';
import 'widgets/dust_counter.dart';
import 'widgets/glass.dart';
import 'widgets/hint_panel.dart';
import 'widgets/settings_dialog.dart';
import 'widgets/symbol_view.dart';
import 'widgets/timer_text.dart';
import 'widgets/win_panel.dart';

/// The screen where a level is played, laid out like the design: title and
/// settings, time / moves / level pills, the board, mouse help (desktop),
/// hint panel and the hint / undo / restart buttons.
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
      setState(() => _shownErrors = {...now});
    });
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
    // Mouse help only makes sense with a mouse: desktop platforms, and only
    // when the window is wider than a phone screen.
    final desktop = switch (defaultTargetPlatform) {
      TargetPlatform.windows ||
      TargetPlatform.macOS ||
      TargetPlatform.linux => MediaQuery.sizeOf(context).width >= 600,
      _ => false,
    };

    void click(VoidCallback action) {
      playSfx(ref, Sfx.click);
      action();
    }

    final wallet = ref.watch(walletProvider);

    /// Shows a short message at the bottom of the screen.
    void say(String message) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(message),
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
    }

    /// Runs a paid action and tells the player when it did not do anything
    /// useful (too little dust, or "Hatasız" found no mistake).
    void paid(PaidResult Function() action) {
      playSfx(ref, Sfx.click);
      final message = switch (action()) {
        PaidResult.notEnoughDust => Strings.notEnoughDust,
        PaidResult.noMistakes => Strings.noMistakes,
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
                      onNext: () =>
                          click(() => controller.startLevel(game.level + 1)),
                      onMenu: () => click(_backToMenu),
                      // Ads are not in the game yet (stage C3): the button
                      // is shown but only says so.
                      onWatchAd: game.reward.dust > 0
                          ? () => click(() => say(Strings.adsSoon))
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
                  if (desktop && !game.isWon) ...[
                    const _MouseHelp(),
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
                            label: Strings.hint,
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
                            label: Strings.undo,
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
                            label: Strings.rewind,
                            variant: ActionVariant.success,
                            badge: const CostBadge(Economy.rewindCost),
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
                            label: Strings.restart,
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
          tooltip: Strings.back,
          onPressed: onBack,
          icon: Icon(Icons.chevron_left, color: c.textMuted),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                Strings.upper(Strings.levelLabel),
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
        const DustCounter(),
        IconButton(
          key: const ValueKey('game-settings'),
          tooltip: Strings.settings,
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
            label: Strings.time,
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
            label: Strings.moves,
            valueColor: c.purple,
            value: Text('${game.moves}', key: const ValueKey('moves')),
          ),
        ),
      ],
    );
  }
}

/// Left / right click legend, shown on desktop only.
class _MouseHelp extends StatelessWidget {
  const _MouseHelp();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    Widget sym(CellSymbol s) =>
        SizedBox.square(dimension: 18, child: SymbolView(s, scale: 0.8));
    Widget arrow() => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Text('→', style: AppTheme.text(size: 12, color: c.textMuted)),
    );
    Widget empty() => Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        border: Border.all(color: c.textMuted, width: 1.5),
      ),
    );
    Widget card(String label, Color iconColor, bool flip, List<Widget> seq) =>
        Expanded(
          child: GlassCard(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Transform.flip(
                  flipX: flip,
                  child: Icon(Icons.mouse_outlined, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Strings.upper(label),
                        style: AppTheme.label(size: 9, color: c.textMuted),
                      ),
                      const SizedBox(height: 4),
                      Row(children: seq),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
    return Row(
      children: [
        card(Strings.leftClick, c.cyan, false, [
          sym(CellSymbol.star),
          arrow(),
          sym(CellSymbol.moon),
          arrow(),
          empty(),
        ]),
        const SizedBox(width: 12),
        card(Strings.rightClick, c.purple, true, [
          sym(CellSymbol.moon),
          arrow(),
          sym(CellSymbol.star),
          arrow(),
          empty(),
        ]),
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
                  Strings.challenge,
                  style: AppTheme.text(
                    size: 14,
                    weight: 500,
                    spacing: 0.05,
                    color: c.purple,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  Strings.challengeBody,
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
