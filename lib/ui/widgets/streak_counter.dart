import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/daily.dart';
import '../../game/daily_controller.dart';
import '../../game/economy.dart';
import '../l10n.dart';
import '../sound.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// The daily streak as a small pill next to the star dust: a flame and the
/// number of days. A tap explains the streak and its freezes.
class StreakCounter extends ConsumerWidget {
  const StreakCounter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    ref.watch(dailyProvider);
    final streak = ref.read(dailyProvider.notifier).streak;
    final shape = BorderRadius.circular(999);
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        key: const ValueKey('streak-counter'),
        borderRadius: shape,
        onTap: () {
          playSfx(ref, Sfx.click);
          showStreakDialog(context, streak);
        },
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: c.glassFill,
            borderRadius: shape,
            border: Border.all(color: c.glassBorder),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.local_fire_department_outlined,
                size: 16,
                color: streak.count > 0 ? c.rose : c.textMuted,
              ),
              const SizedBox(width: 4),
              Text(
                '${streak.count}',
                key: const ValueKey('streak-count'),
                style: AppTheme.monoText(
                  size: 14,
                  color: streak.count > 0 ? c.rose : c.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Explains [streak]: its length, the freezes held and how the next one is
/// earned, and the weekly bonus.
Future<void> showStreakDialog(BuildContext context, DailyStreak streak) =>
    showDialog<void>(
      context: context,
      builder: (context) {
        final c = context.colors;
        final refill = streak.canAddFreeze
            ? context.s.streakFreezeRefill(
                DailyRules.solvesPerFreeze - streak.solvesTowardFreeze,
              )
            : context.s.streakFreezeFull;
        return AlertDialog(
          key: const ValueKey('streak-dialog'),
          title: Text(
            context.s.upper(context.s.streakTitle),
            style: AppTheme.text(
              size: 18,
              weight: 300,
              spacing: 0.15,
              color: c.textStrong,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.s.streakDays(streak.count),
                style: AppTheme.text(size: 22, weight: 500, color: c.rose),
              ),
              const SizedBox(height: 4),
              Text(
                context.s.streakFreezes(streak.freezes, DailyRules.maxFreezes),
                key: const ValueKey('streak-freezes'),
                style: AppTheme.text(size: 14, color: c.cyan),
              ),
              const SizedBox(height: 12),
              Text(
                context.s.streakRules(
                  DailyRules.weekLength,
                  Economy.dailyWeekBonus,
                ),
                style: AppTheme.text(size: 13, color: c.text),
              ),
              const SizedBox(height: 8),
              Text(refill, style: AppTheme.text(size: 13, color: c.textMuted)),
            ],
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
