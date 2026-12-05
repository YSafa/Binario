import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../../game/economy.dart';
import '../l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dust_counter.dart';
import 'symbol_view.dart';

/// Victory overlay drawn over the board: blurred veil, slowly turning star,
/// "puzzle solved" and the time / moves / hints rows, each marked when it
/// sets a new record. The buttons live under the board in [WinActions].
class WinPanel extends StatefulWidget {
  const WinPanel({
    super.key,
    required this.time,
    required this.moves,
    required this.hints,
    this.newTimeRecord = false,
    this.newMoveRecord = false,
    this.reward = Reward.none,
  });

  final Duration time;
  final int moves;
  final int hints;

  /// Dust and tokens the solve earned (nothing for replays).
  final Reward reward;

  /// The time beats an earlier solve of this level.
  final bool newTimeRecord;

  /// The moves beat an earlier solve of this level.
  final bool newMoveRecord;

  @override
  State<WinPanel> createState() => _WinPanelState();
}

class _WinPanelState extends State<WinPanel> with TickerProviderStateMixin {
  late final AnimationController _enter = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  )..forward();

  // One calm turn on entrance, then still: an endless spin would keep the
  // blurred panel and the board redrawing every frame.
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..forward();

  late final Animation<double> _turn = CurvedAnimation(
    parent: _spin,
    curve: Curves.easeOutCubic,
  );

  @override
  void dispose() {
    _enter.dispose();
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final rows = [
      (
        Icons.timer_outlined,
        context.s.time,
        formatDuration(widget.time),
        c.cyan,
        widget.newTimeRecord,
        'time-record',
      ),
      (
        Icons.tag,
        context.s.moves,
        '${widget.moves}',
        c.purple,
        widget.newMoveRecord,
        'move-record',
      ),
      (
        Icons.lightbulb_outline,
        context.s.hints,
        '${widget.hints}',
        c.amber,
        false,
        'hint-record',
      ),
    ];
    return AnimatedBuilder(
      animation: _enter,
      builder: (context, child) => ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 12 * _enter.value,
            sigmaY: 12 * _enter.value,
          ),
          child: Opacity(opacity: _enter.value, child: child),
        ),
      ),
      child: Container(
        key: const ValueKey('win-panel'),
        decoration: BoxDecoration(
          color: c.overlay,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: c.glassBorder),
        ),
        padding: const EdgeInsets.all(20),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              width: 300,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RotationTransition(
                    turns: _turn,
                    child: const SizedBox.square(
                      dimension: 56,
                      child: SymbolView(CellSymbol.star, scale: 0.85),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    context.s.upper(context.s.winTitle),
                    textAlign: TextAlign.center,
                    style: AppTheme.text(
                      size: 28,
                      weight: 300,
                      spacing: 0.12,
                      color: c.textStrong,
                    ),
                  ),
                  const SizedBox(height: 22),
                  for (final (icon, label, value, color, record, key) in rows)
                    Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: c.glassFill,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: record
                              ? color.withValues(alpha: 0.5)
                              : c.glassBorder,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(icon, size: 18, color: c.textMuted),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              context.s.upper(label),
                              style: AppTheme.label(
                                size: 13,
                                color: c.textMuted,
                              ),
                            ),
                          ),
                          if (record) ...[
                            _RecordChip(key: ValueKey(key), color: color),
                            const SizedBox(width: 10),
                          ],
                          Text(
                            value,
                            style: AppTheme.monoText(size: 20, color: color),
                          ),
                        ],
                      ),
                    ),
                  if (widget.reward.dust > 0) ...[
                    const SizedBox(height: 4),
                    Row(
                      key: const ValueKey('win-reward'),
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '+${widget.reward.dust}',
                          style: AppTheme.monoText(size: 20, color: c.amber),
                        ),
                        const SizedBox(width: 6),
                        const DustIcon(size: 18),
                        const SizedBox(width: 8),
                        Text(
                          context.s.dust,
                          style: AppTheme.text(weight: 300, color: c.text),
                        ),
                      ],
                    ),
                  ],
                  if (widget.reward.hintTokens > 0 ||
                      widget.reward.undoTokens > 0) ...[
                    const SizedBox(height: 6),
                    Text(
                      context.s.rewardTokens(
                        widget.reward.hintTokens,
                        widget.reward.undoTokens,
                      ),
                      textAlign: TextAlign.center,
                      style: AppTheme.text(
                        size: 13,
                        weight: 500,
                        color: c.emerald,
                      ),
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

/// Small "record" tag next to a stat that beat the player's best.
class _RecordChip extends StatelessWidget {
  const _RecordChip({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: color.withValues(alpha: 0.45)),
    ),
    child: Text(
      context.s.upper(context.s.record),
      style: AppTheme.label(size: 9, color: color),
    ),
  );
}

/// The win screen's buttons, shown under the board, one per row: a large
/// "next level" button, "watch an ad for 2x star dust" under it (only when
/// the solve earned dust) and "main menu" at the bottom.
class WinActions extends StatelessWidget {
  const WinActions({
    super.key,
    required this.onNext,
    required this.onMenu,
    this.onWatchAd,
    this.nextLabel,
  });

  final VoidCallback onNext;
  final VoidCallback onMenu;

  /// The big button's text; "next level" when `null` (the daily puzzle
  /// shows "leaderboard" instead).
  final String? nextLabel;

  /// Doubles the solve's dust by watching an ad; `null` hides the button.
  final VoidCallback? onWatchAd;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );
    final onWatchAd = this.onWatchAd;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          key: const ValueKey('next-level'),
          style: OutlinedButton.styleFrom(
            backgroundColor: c.cyan.withValues(alpha: 0.10),
            side: BorderSide(color: c.cyanBorder),
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: shape,
          ),
          onPressed: onNext,
          iconAlignment: IconAlignment.end,
          icon: Icon(Icons.arrow_forward, size: 20, color: c.cyan),
          label: Text(
            context.s.upper(nextLabel ?? context.s.nextLevel),
            style: AppTheme.text(
              size: 15,
              weight: 500,
              spacing: 0.12,
              color: c.textStrong,
            ),
          ),
        ),
        if (onWatchAd != null) ...[
          const SizedBox(height: 10),
          OutlinedButton.icon(
            key: const ValueKey('watch-ad'),
            style: OutlinedButton.styleFrom(
              backgroundColor: c.amber.withValues(alpha: 0.08),
              side: BorderSide(color: c.amber.withValues(alpha: 0.45)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: shape,
            ),
            onPressed: onWatchAd,
            icon: Icon(Icons.ondemand_video_rounded, size: 20, color: c.amber),
            label: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                context.s.watchAdDouble,
                style: AppTheme.text(size: 14, weight: 500, color: c.amber),
              ),
            ),
          ),
        ],
        const SizedBox(height: 10),
        OutlinedButton(
          key: const ValueKey('win-menu'),
          style: OutlinedButton.styleFrom(
            backgroundColor: c.glassFill,
            side: BorderSide(color: c.glassBorder),
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: shape,
          ),
          onPressed: onMenu,
          child: Text(
            context.s.upper(context.s.mainMenu),
            style: AppTheme.text(
              size: 14,
              weight: 500,
              spacing: 0.1,
              color: c.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}
