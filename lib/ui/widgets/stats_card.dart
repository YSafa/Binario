import 'package:material_ui/material_ui.dart';

import '../../storage/game_storage.dart';
import '../strings.dart';

/// Small summary of the player's statistics for the main menu.
class StatsCard extends StatelessWidget {
  const StatsCard({super.key, required this.progress});

  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = progress;
    final items = [
      (Strings.statSolved, '${p.solvedCount}'),
      (Strings.statBest, p.bestTime == null ? '-' : Strings.duration(p.bestTime!)),
      (
        Strings.statAverage,
        p.averageTime == null ? '-' : Strings.duration(p.averageTime!)
      ),
      (Strings.statNoHints, '${p.solvedWithoutHints}'),
    ];
    return Card(
      key: const ValueKey('stats-card'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Text(Strings.statsTitle, style: theme.textTheme.titleSmall),
            const SizedBox(height: 12),
            Row(
              children: [
                for (final (label, value) in items)
                  Expanded(
                    child: Column(
                      children: [
                        Text(value, style: theme.textTheme.titleLarge),
                        const SizedBox(height: 2),
                        Text(label,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
