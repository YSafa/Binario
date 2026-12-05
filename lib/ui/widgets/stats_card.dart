import 'package:material_ui/material_ui.dart';

import '../../storage/game_storage.dart';
import '../l10n.dart';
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
            context.s.upper(context.s.statsTitle),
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
                    context.s.statsEmpty,
                    style: AppTheme.text(weight: 300, color: c.textMuted),
                  )
                : SingleChildScrollView(child: StatsGrid(progress: progress)),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.s.ok, style: AppTheme.text(color: c.cyan)),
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
    String time(Duration? d) => d == null ? '-' : formatDuration(d);
    final rows = [
      (Icons.flag_outlined, context.s.statLevel, '${p.currentLevel}', c.amber),
      (
        Icons.check_circle_outline,
        context.s.statSolved,
        '${p.solvedCount}',
        c.cyan,
      ),
      (
        Icons.bolt,
        context.s.statBest,
        p.bestTime == null
            ? '-'
            : context.s.withLevel(time(p.bestTime), p.bestTimeLevel),
        c.purple,
      ),
      (
        Icons.timer_outlined,
        context.s.statAverage,
        time(p.averageTime),
        c.cyan,
      ),
      (
        Icons.hourglass_bottom,
        context.s.statTotal,
        time(p.totalTime),
        c.textMuted,
      ),
      (
        Icons.auto_awesome,
        context.s.statNoHints,
        '${p.solvedWithoutHints}',
        c.emerald,
      ),
      (
        Icons.lightbulb_outline,
        context.s.statHintsUsed,
        '${p.hintsUsed}',
        c.amber,
      ),
      (
        Icons.emoji_events_outlined,
        context.s.statFewestMoves,
        p.fewestMoves == null
            ? '-'
            : context.s.withLevel('${p.fewestMoves}', p.fewestMovesLevel),
        c.purple,
      ),
      (
        Icons.tag,
        context.s.statAverageMoves,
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
