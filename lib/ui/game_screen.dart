import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../game/game_controller.dart';
import '../game/hints.dart';
import 'palette.dart';
import 'strings.dart';
import 'widgets/board_view.dart';
import 'widgets/hint_panel.dart';
import 'widgets/timer_text.dart';
import 'widgets/win_panel.dart';

/// The screen where a level is played. Expects a level to be started in
/// [gameControllerProvider] before it is shown.
///
/// Pauses the clock when the app goes to the background or the player goes
/// back to the menu.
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

  @override
  Widget build(BuildContext context) {
    final game = ref.watch(gameControllerProvider);
    if (game == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final controller = ref.read(gameControllerProvider.notifier);
    final clock = ref.read(clockProvider);
    final hint = game.hint;
    final theme = Theme.of(context);

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) controller.pause();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(Strings.level(game.level)),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: TimerText(
                  elapsed: () => game.elapsedAt(clock()),
                  running: game.runningSince != null,
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: ListView(
                padding: const EdgeInsets.all(16),
                shrinkWrap: true,
                children: [
                  if (game.isHard) ...[
                    const _HardLevelBanner(),
                    const SizedBox(height: 12),
                  ],
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      BoardView(
                        puzzle: game.puzzle,
                        board: game.board,
                        errorCells: game.errorCells,
                        hintTarget: hint?.target,
                        hintTargetIsMistake: hint?.kind == HintKind.wrongCell,
                        hintReasons: hint?.highlight ?? const {},
                        onCellTap: game.isWon ? null : controller.tapCell,
                      ),
                      if (game.isWon)
                        WinPanel(
                          level: game.level,
                          details: [
                            Strings.winTime(game.elapsedBefore),
                            Strings.winHints(game.hintsUsed),
                          ],
                          onNext: () => controller.startLevel(game.level + 1),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (hint != null)
                    HintPanel(
                      hint: hint,
                      puzzle: game.puzzle,
                      onApply: controller.applyHint,
                      onClose: controller.dismissHint,
                    )
                  else if (!game.isWon)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          key: const ValueKey('undo-button'),
                          onPressed: game.canUndo ? controller.undo : null,
                          icon: const Icon(Icons.undo),
                          label: const Text(Strings.undo),
                        ),
                        const SizedBox(width: 12),
                        FilledButton.tonalIcon(
                          key: const ValueKey('hint-button'),
                          onPressed: controller.showHint,
                          icon: const Icon(Icons.lightbulb_outline),
                          label: const Text(Strings.hint),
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

class _HardLevelBanner extends StatelessWidget {
  const _HardLevelBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      key: const ValueKey('hard-banner'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Palette.errorFill,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_fire_department, color: Palette.error),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(Strings.hardLevel,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(color: Palette.error)),
                Text(Strings.hardLevelBody, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
