import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../game/game_controller.dart';
import '../game/hints.dart';
import 'strings.dart';
import 'widgets/board_view.dart';
import 'widgets/hint_panel.dart';
import 'widgets/win_panel.dart';

/// The screen where a level is played. Expects a level to be started in
/// [gameControllerProvider] before it is shown.
class GameScreen extends ConsumerWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(gameControllerProvider);
    if (game == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final controller = ref.read(gameControllerProvider.notifier);
    final hint = game.hint;
    return Scaffold(
      appBar: AppBar(title: Text(Strings.level(game.level))),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.all(16),
              shrinkWrap: true,
              children: [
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
                  Center(
                    child: FilledButton.tonalIcon(
                      key: const ValueKey('hint-button'),
                      onPressed: controller.showHint,
                      icon: const Icon(Icons.lightbulb_outline),
                      label: const Text(Strings.hint),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
