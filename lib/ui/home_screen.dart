import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/model.dart';
import '../game/game_controller.dart';
import '../game/progress.dart';
import 'game_screen.dart';
import 'strings.dart';
import 'widgets/stats_card.dart';
import 'widgets/symbol_view.dart';

/// Main menu: title, a button that continues the endless level sequence and
/// the rules.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    final game = ref.watch(gameControllerProvider);
    final theme = Theme.of(context);
    final unfinished = game != null && !game.isWon;
    final level = unfinished ? game.level : progress.currentLevel;

    void open() {
      final controller = ref.read(gameControllerProvider.notifier);
      if (unfinished) {
        controller.resume();
      } else {
        controller.startLevel(level);
      }
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const GameScreen()),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox.square(
                        dimension: 56, child: SymbolView(CellSymbol.star)),
                    SizedBox.square(
                        dimension: 56, child: SymbolView(CellSymbol.moon)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(Strings.appTitle, style: theme.textTheme.displayMedium),
                const SizedBox(height: 40),
                FilledButton(
                  key: const ValueKey('play-button'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(240, 56),
                    textStyle: theme.textTheme.titleMedium,
                  ),
                  onPressed: open,
                  child: Text(unfinished
                      ? '${Strings.continueGame} · ${Strings.level(level)}'
                      : Strings.playLevel(level)),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => showRulesDialog(context),
                  child: const Text(Strings.howToPlay),
                ),
                if (progress.solvedCount > 0) ...[
                  const SizedBox(height: 24),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: StatsCard(progress: progress),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Shows the rules of the game.
Future<void> showRulesDialog(BuildContext context) => showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(Strings.howToPlay),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final rule in Strings.rules)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text('• $rule'),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(Strings.ok),
          ),
        ],
      ),
    );
