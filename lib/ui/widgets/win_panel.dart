import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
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
  });

  final Duration time;
  final int moves;
  final int hints;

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

  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 20),
  )..repeat();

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
        Strings.time,
        Strings.duration(widget.time),
        c.cyan,
        widget.newTimeRecord,
        'time-record',
      ),
      (
        Icons.tag,
        Strings.moves,
        '${widget.moves}',
        c.purple,
        widget.newMoveRecord,
        'move-record',
      ),
      (
        Icons.lightbulb_outline,
        Strings.hints,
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
                    turns: _spin,
                    child: const SizedBox.square(
                      dimension: 56,
                      child: SymbolView(CellSymbol.star, scale: 0.85),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    Strings.upper(Strings.winTitle),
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
                              Strings.upper(label),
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
      Strings.upper(Strings.record),
      style: AppTheme.label(size: 9, color: color),
    ),
  );
}

/// The win screen's buttons, shown under the board: a large "next level"
/// button and a smaller "main menu" one.
class WinActions extends StatelessWidget {
  const WinActions({super.key, required this.onNext, required this.onMenu});

  final VoidCallback onNext;
  final VoidCallback onMenu;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: OutlinedButton.icon(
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
              Strings.upper(Strings.nextLevel),
              style: AppTheme.text(
                size: 15,
                weight: 500,
                spacing: 0.12,
                color: c.textStrong,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: OutlinedButton(
            key: const ValueKey('win-menu'),
            style: OutlinedButton.styleFrom(
              backgroundColor: c.glassFill,
              side: BorderSide(color: c.glassBorder),
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: shape,
            ),
            onPressed: onMenu,
            child: Text(
              Strings.upper(Strings.mainMenu),
              style: AppTheme.text(
                size: 14,
                weight: 500,
                spacing: 0.1,
                color: c.textMuted,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
