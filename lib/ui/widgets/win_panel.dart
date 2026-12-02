import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'symbol_view.dart';

/// Victory overlay drawn over the board: blurred veil, slowly turning star,
/// "puzzle solved", time / moves / hints rows and the next-level and
/// main-menu buttons.
class WinPanel extends StatefulWidget {
  const WinPanel({
    super.key,
    required this.time,
    required this.moves,
    required this.hints,
    this.newMoveRecord = false,
    required this.onNext,
    required this.onMenu,
  });

  final Duration time;
  final int moves;
  final int hints;

  /// Shows a "new record" badge (fewest moves so far).
  final bool newMoveRecord;
  final VoidCallback onNext;
  final VoidCallback onMenu;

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
      ),
      (Icons.tag, Strings.moves, '${widget.moves}', c.purple),
      (Icons.lightbulb_outline, Strings.hints, '${widget.hints}', c.amber),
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
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(
            width: 260,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RotationTransition(
                  turns: _spin,
                  child: const SizedBox.square(
                    dimension: 56,
                    child: SymbolView(CellSymbol.star, scale: 0.8),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  Strings.upper(Strings.winTitle),
                  textAlign: TextAlign.center,
                  style: AppTheme.text(
                    size: 24,
                    weight: 300,
                    spacing: 0.15,
                    color: c.textStrong,
                  ),
                ),
                if (widget.newMoveRecord) ...[
                  const SizedBox(height: 10),
                  Container(
                    key: const ValueKey('new-record'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: c.purple.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: c.purple.withValues(alpha: 0.4)),
                    ),
                    child: Text(
                      Strings.upper(Strings.newRecord),
                      style: AppTheme.label(size: 10, color: c.purple),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                for (final (icon, label, value, color) in rows)
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: c.glassFill,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: c.glassBorder),
                    ),
                    child: Row(
                      children: [
                        Icon(icon, size: 14, color: c.textMuted),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            Strings.upper(label),
                            style: AppTheme.label(color: c.textMuted),
                          ),
                        ),
                        Text(
                          value,
                          style: AppTheme.monoText(size: 14, color: color),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    key: const ValueKey('next-level'),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: c.glassFill,
                      side: BorderSide(color: c.glassBorder),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: widget.onNext,
                    child: Text(
                      Strings.upper(Strings.nextLevel),
                      style: AppTheme.text(
                        size: 13,
                        weight: 500,
                        spacing: 0.15,
                        color: c.textStrong,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                TextButton(
                  key: const ValueKey('win-menu'),
                  onPressed: widget.onMenu,
                  child: Text(
                    Strings.upper(Strings.mainMenu),
                    style: AppTheme.label(size: 11, color: c.textMuted),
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
