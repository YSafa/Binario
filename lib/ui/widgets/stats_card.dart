import 'package:material_ui/material_ui.dart';

import '../../storage/game_storage.dart';
import '../strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';

/// Glass summary of the player's statistics for the main menu.
class StatsCard extends StatelessWidget {
  const StatsCard({super.key, required this.progress});

  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final p = progress;
    String time(Duration? d) => d == null ? '-' : Strings.duration(d);
    final items = [
      (Strings.statSolved, '${p.solvedCount}', c.cyan),
      (Strings.statBest, time(p.bestTime), c.purple),
      (Strings.statAverage, time(p.averageTime), c.amber),
      (Strings.statNoHints, '${p.solvedWithoutHints}', c.emerald),
    ];
    return GlassCard(
      key: const ValueKey('stats-card'),
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
      child: Column(
        children: [
          Text(
            Strings.upper(Strings.statsTitle),
            style: AppTheme.label(color: c.textMuted),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (final (label, value, color) in items)
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        value,
                        style: AppTheme.monoText(size: 18, color: color),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        label,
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
            ],
          ),
        ],
      ),
    );
  }
}
