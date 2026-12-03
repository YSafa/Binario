import 'package:material_ui/material_ui.dart';

import '../../storage/game_storage.dart';
import '../strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Opens the statistics window from the main menu.
Future<void> showStatsDialog(BuildContext context, Progress progress) =>
    showDialog<void>(
      context: context,
      builder: (context) {
        final c = context.colors;
        return AlertDialog(
          key: const ValueKey('stats-dialog'),
          title: Text(
            Strings.upper(Strings.statsTitle),
            style: AppTheme.text(
              size: 18,
              weight: 300,
              spacing: 0.15,
              color: c.textStrong,
            ),
          ),
          content: SizedBox(
            width: 340,
            child: progress.solvedCount == 0
                ? Text(
                    Strings.statsEmpty,
                    style: AppTheme.text(weight: 300, color: c.textMuted),
                  )
                : SingleChildScrollView(child: StatsGrid(progress: progress)),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(Strings.ok, style: AppTheme.text(color: c.cyan)),
            ),
          ],
        );
      },
    );

/// The player's statistics as label / value rows.
class StatsGrid extends StatelessWidget {
  const StatsGrid({super.key, required this.progress});

  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final p = progress;
    String time(Duration? d) => d == null ? '-' : Strings.duration(d);
    final rows = [
      (Icons.flag_outlined, Strings.statLevel, '${p.currentLevel}', c.amber),
      (Icons.check_circle_outline, Strings.statSolved, '${p.solvedCount}', c.cyan),
      (
        Icons.bolt,
        Strings.statBest,
        p.bestTime == null
            ? '-'
            : Strings.withLevel(time(p.bestTime), p.bestTimeLevel),
        c.purple,
      ),
      (Icons.timer_outlined, Strings.statAverage, time(p.averageTime), c.cyan),
      (Icons.hourglass_bottom, Strings.statTotal, time(p.totalTime), c.textMuted),
      (Icons.auto_awesome, Strings.statNoHints, '${p.solvedWithoutHints}', c.emerald),
      (Icons.lightbulb_outline, Strings.statHintsUsed, '${p.hintsUsed}', c.amber),
      (
        Icons.emoji_events_outlined,
        Strings.statFewestMoves,
        p.fewestMoves == null
            ? '-'
            : Strings.withLevel('${p.fewestMoves}', p.fewestMovesLevel),
        c.purple,
      ),
      (
        Icons.tag,
        Strings.statAverageMoves,
        p.averageMoves == null ? '-' : p.averageMoves!.toStringAsFixed(1),
        c.purple,
      ),
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (icon, label, value, color) in rows)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: c.glassFill,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: c.glassBorder),
            ),
            child: Row(
              children: [
                Icon(icon, size: 16, color: c.textMuted),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: AppTheme.text(weight: 300, color: c.text),
                  ),
                ),
                Text(value, style: AppTheme.monoText(size: 15, color: color)),
              ],
            ),
          ),
      ],
    );
  }
}
