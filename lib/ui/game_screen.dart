import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/model.dart';
import '../game/game_controller.dart';
import '../game/game_state.dart';
import '../game/hints.dart';
import 'sound.dart';
import 'strings.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/board_view.dart';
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
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onHide: () => ref.read(gameControllerProvider.notifier).pause(),
      onShow: () => ref.read(gameControllerProvider.notifier).resume(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  /// Plays the matching sound when a move lands.
  void _onGameChanged(GameState? before, GameState? after) {
    if (before == null || after == null || before.level != after.level) return;
    if (after.moves > before.moves) {
      final cell = after.lastMove;
      playSfx(
        ref,
        after.isWon
            ? Sfx.win
            : cell != null && after.errorCells.contains(cell)
            ? Sfx.error
            : Sfx.move,
      );
    } else if (after.moves < before.moves) {
      playSfx(ref, Sfx.click);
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
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: [
                  _Header(
                    onBack: () => Navigator.of(context).maybePop(),
                    onSettings: () =>
                        showSettingsDialog(context, onBackToMenu: _backToMenu),
                  ),
                  const SizedBox(height: 20),
                  _StatusBar(game: game),
                  if (game.isHard) ...[
                    const SizedBox(height: 12),
                    const _HardLevelBanner(),
                  ],
                  const SizedBox(height: 24),
                  BoardView(
                    puzzle: game.puzzle,
                    board: game.board,
                    errorCells: game.errorCells,
                    hintTarget: hint?.target,
                    hintTargetIsMistake: hint?.kind == HintKind.wrongCell,
                    hintReasons: hint?.highlight ?? const {},
                    onCellTap: game.isWon ? null : controller.tapCell,
                    onCellSecondaryTap: game.isWon
                        ? null
                        : (pos) => controller.tapCell(pos, reverse: true),
                    overlay: game.isWon
                        ? WinPanel(
                            time: game.elapsedBefore,
                            moves: game.moves,
                            hints: game.hintsUsed,
                            onNext: () => click(
                              () => controller.startLevel(game.level + 1),
                            ),
                            onMenu: () => click(_backToMenu),
                          )
                        : null,
                  ),
                  const SizedBox(height: 24),
                  if (hint != null) ...[
                    HintPanel(
                      hint: hint,
                      puzzle: game.puzzle,
                      onApply: controller.applyHint,
                      onClose: () => click(controller.dismissHint),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (desktop && !game.isWon) ...[
                    const _MouseHelp(),
                    const SizedBox(height: 16),
                  ],
                  if (!game.isWon)
                    Row(
                      children: [
                        Expanded(
                          child: ActionButton(
                            key: const ValueKey('hint-button'),
                            icon: Icons.lightbulb_outline,
                            label: Strings.hint,
                            variant: ActionVariant.primary,
                            onPressed: hint == null
                                ? () => click(controller.showHint)
                                : null,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ActionButton(
                            key: const ValueKey('undo-button'),
                            icon: Icons.undo,
                            label: Strings.undo,
                            onPressed: game.canUndo ? controller.undo : null,
                          ),
                        ),
                        const SizedBox(width: 10),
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Back button, the game's title and the settings button.
class _Header extends StatelessWidget {
  const _Header({required this.onBack, required this.onSettings});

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
          child: Column(
            children: [
              const FittedBox(
                fit: BoxFit.scaleDown,
                child: GradientTitle(Strings.appTitle, size: 28),
              ),
              const SizedBox(height: 6),
              Text(
                Strings.upper(Strings.subtitle),
                textAlign: TextAlign.center,
                style: AppTheme.text(
                  size: 10,
                  weight: 300,
                  spacing: 0.15,
                  color: c.subtitle,
                ),
              ),
            ],
          ),
        ),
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

/// Time, moves and level pills.
class _StatusBar extends ConsumerWidget {
  const _StatusBar({required this.game});

  final GameState game;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final clock = ref.read(clockProvider);
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
      runSpacing: 10,
      children: [
        StatPill(
          label: Strings.time,
          valueColor: c.cyan,
          value: TimerText(
            elapsed: () => game.elapsedAt(clock()),
            running: game.runningSince != null,
          ),
        ),
        StatPill(
          label: Strings.moves,
          valueColor: c.purple,
          value: Text('${game.moves}', key: const ValueKey('moves')),
        ),
        StatPill(
          label: Strings.levelLabel,
          valueColor: c.amber,
          value: Text('${game.level}', key: const ValueKey('level')),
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

class _HardLevelBanner extends StatelessWidget {
  const _HardLevelBanner();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GlassCard(
      key: const ValueKey('hard-banner'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(Icons.local_fire_department, color: c.rose),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Strings.hardLevel,
                  style: AppTheme.text(
                    size: 14,
                    weight: 500,
                    spacing: 0.05,
                    color: c.rose,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  Strings.hardLevelBody,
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
