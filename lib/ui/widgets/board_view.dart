import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'symbol_view.dart';

/// The square game board of the design: a rounded, softly shadowed panel
/// with a thin grid, stars and moons, `=` / `×` badges that turn green when
/// satisfied and pulse red when broken, and highlights for errors and hints.
class BoardView extends StatelessWidget {
  const BoardView({
    super.key,
    required this.puzzle,
    required this.board,
    this.onCellTap,
    this.onCellSecondaryTap,
    this.errorCells = const {},
    this.hintTarget,
    this.hintTargetIsMistake = false,
    this.hintReasons = const {},
    this.overlay,
  });

  final Puzzle puzzle;
  final Board board;

  /// Called when a cell is tapped; `null` makes the board read-only.
  final void Function(CellPosition pos)? onCellTap;

  /// Called on a right click (desktop).
  final void Function(CellPosition pos)? onCellSecondaryTap;

  /// Cells involved in a broken rule.
  final Set<CellPosition> errorCells;

  /// The cell a hint is about.
  final CellPosition? hintTarget;

  /// Shows [hintTarget] as a mistake (red) instead of a suggestion (amber).
  final bool hintTargetIsMistake;

  /// Cells a hint's explanation relies on.
  final Set<CellPosition> hintReasons;

  /// Drawn over the grid inside the panel (the win screen).
  final Widget? overlay;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AspectRatio(
      aspectRatio: 1,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.boardFill,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colors.boardBorder),
          boxShadow: colors.boardShadows,
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // The grid stays left-to-right in Arabic or Hebrew too: its cells
            // are placed by column, and mirroring it would change nothing in
            // the puzzle but misalign rows built with [Row].
            Positioned.fill(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: _grid(colors),
              ),
            ),
            if (overlay != null)
              Positioned.fill(
                left: -16,
                top: -16,
                right: -16,
                bottom: -16,
                child: overlay!,
              ),
          ],
        ),
      ),
    );
  }

  Widget _grid(AppColors colors) {
    return LayoutBuilder(
      builder: (context, box) {
        final cell = box.maxWidth / board.size;
        return Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(color: colors.gridLine),
              top: BorderSide(color: colors.gridLine),
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              for (final pos in board.positions)
                Positioned(
                  left: pos.col * cell,
                  top: pos.row * cell,
                  width: cell,
                  height: cell,
                  // Each cell on its own layer: a tap animates one cell
                  // without repainting the other 35.
                  child: RepaintBoundary(
                    child: _CellView(
                      key: ValueKey(pos),
                      position: pos,
                      symbol: board[pos],
                      locked: puzzle.isLocked(pos),
                      error: errorCells.contains(pos),
                      hint: hintTarget == pos
                          ? (hintTargetIsMistake ? _Hint.mistake : _Hint.target)
                          : hintReasons.contains(pos)
                          ? _Hint.reason
                          : _Hint.none,
                      onTap: onCellTap == null ? null : () => onCellTap!(pos),
                      onSecondaryTap: onCellSecondaryTap == null
                          ? null
                          : () => onCellSecondaryTap!(pos),
                    ),
                  ),
                ),
              for (final mark in puzzle.constraints) _badge(mark, cell),
            ],
          ),
        );
      },
    );
  }

  Widget _badge(Constraint mark, double cell) {
    final size = math.min(24.0, cell * 0.38);
    final horizontal = mark.first.row == mark.second.row;
    final cx = horizontal
        ? (mark.first.col + 1) * cell
        : (mark.first.col + 0.5) * cell;
    final cy = horizontal
        ? (mark.first.row + 0.5) * cell
        : (mark.first.row + 1) * cell;
    final a = board[mark.first], b = board[mark.second];
    final filled = a != CellSymbol.empty && b != CellSymbol.empty;
    // A broken mark only turns red once its cells are shown as errors, so it
    // follows the same delay as the cells.
    final shownBroken =
        errorCells.contains(mark.first) && errorCells.contains(mark.second);
    final state = !filled
        ? _BadgeState.open
        : mark.isSatisfiedBy(board)
        ? _BadgeState.ok
        : shownBroken
        ? _BadgeState.broken
        : _BadgeState.open;
    return Positioned(
      left: cx - size / 2,
      top: cy - size / 2,
      width: size,
      height: size,
      child: IgnorePointer(
        child: RepaintBoundary(
          child: _MarkBadge(
            key: ValueKey('mark-${mark.first}-${mark.second}'),
            same: mark.type == ConstraintType.same,
            state: state,
            size: size,
          ),
        ),
      ),
    );
  }
}

enum _Hint { none, target, mistake, reason }

enum _BadgeState { open, ok, broken }

class _CellView extends StatelessWidget {
  const _CellView({
    super.key,
    required this.position,
    required this.symbol,
    required this.locked,
    required this.error,
    required this.hint,
    required this.onTap,
    required this.onSecondaryTap,
  });

  final CellPosition position;
  final CellSymbol symbol;
  final bool locked;
  final bool error;
  final _Hint hint;
  final VoidCallback? onTap;
  final VoidCallback? onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final red = error || hint == _Hint.mistake;
    final Color? fill = red
        ? colors.errorFill
        : hint == _Hint.target
        ? colors.hintFill
        : locked
        ? colors.lockedCell
        : symbol != CellSymbol.empty
        ? colors.filledCellShade
        : null;
    final Color? ring = red
        ? colors.errorRing
        : hint == _Hint.target
        ? colors.hintRing
        : hint == _Hint.reason
        ? colors.reasonRing
        : null;

    Widget content = AnimatedSwitcher(
      duration: const Duration(milliseconds: 280),
      switchInCurve: Curves.easeOutBack,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        // Stars spin in from -45°, moons from +45° (as in the design).
        final from = child.key == const ValueKey(CellSymbol.star)
            ? -0.125
            : 0.125;
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween(begin: 0.5, end: 1.0).animate(animation),
            child: RotationTransition(
              turns: Tween(begin: from, end: 0.0).animate(animation),
              child: child,
            ),
          ),
        );
      },
      child: SymbolView(
        symbol,
        key: ValueKey(symbol),
        outlined: locked,
        scale: locked ? 0.36 : 0.48,
      ),
    );
    content = _Shake(active: error && !locked, child: content);
    if (hint == _Hint.target) content = _Pulse(child: content);

    return Semantics(
      label: 'cell ${position.row},${position.col} ${symbol.name}',
      button: !locked,
      child: MouseRegion(
        cursor: locked || onTap == null
            ? SystemMouseCursors.basic
            : SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: locked ? null : onTap,
          onSecondaryTap: locked ? null : onSecondaryTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: fill,
              border: Border(
                right: BorderSide(color: colors.gridLine),
                bottom: BorderSide(color: colors.gridLine),
              ),
            ),
            foregroundDecoration: ring == null
                ? null
                : BoxDecoration(border: Border.all(color: ring, width: 2)),
            child: content,
          ),
        ),
      ),
    );
  }
}

/// The round `=` / `×` badge sitting on the edge between two cells.
class _MarkBadge extends StatefulWidget {
  const _MarkBadge({
    super.key,
    required this.same,
    required this.state,
    required this.size,
  });

  final bool same;
  final _BadgeState state;
  final double size;

  @override
  State<_MarkBadge> createState() => _MarkBadgeState();
}

class _MarkBadgeState extends State<_MarkBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  /// Whether the mark already pulsed since it last became broken.
  bool _pulsed = false;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(_MarkBadge old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    if (widget.state == _BadgeState.broken) {
      // A few pulses draw the eye; an endless one would keep the whole
      // board redrawing.
      if (!_pulsed) {
        _pulsed = true;
        _pulse.repeat(count: 4).whenComplete(() {
          if (mounted) _pulse.value = 0;
        });
      }
    } else {
      _pulsed = false;
      _pulse
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final (fill, border, text) = switch (widget.state) {
      _BadgeState.open => (c.markFill, c.markBorder, c.markText),
      _BadgeState.ok => (c.markOkFill, c.markOkBorder, c.markOkText),
      _BadgeState.broken => (c.markBadFill, c.markBadBorder, c.markBadText),
    };
    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, child) {
        final wave = math.sin(_pulse.value * math.pi);
        return Transform.scale(
          scale: 1 + 0.1 * wave,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: fill,
              shape: BoxShape.circle,
              border: Border.all(color: border, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: widget.state == _BadgeState.broken
                      ? c.markBadBorder.withValues(alpha: 0.6 * wave)
                      : const Color(0x2E1F2937),
                  blurRadius: widget.state == _BadgeState.broken ? 15 : 6,
                  offset: widget.state == _BadgeState.broken
                      ? Offset.zero
                      : const Offset(0, 2),
                ),
              ],
            ),
            child: child,
          ),
        );
      },
      child: Center(
        child: Text(
          widget.same ? '=' : '×',
          style: AppTheme.text(
            size: widget.size * 0.62,
            weight: 700,
            height: 1,
            color: text,
          ),
        ),
      ),
    );
  }
}

/// Shakes its child sideways once each time [active] turns on.
class _Shake extends StatefulWidget {
  const _Shake({required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  State<_Shake> createState() => _ShakeState();
}

class _ShakeState extends State<_Shake> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );

  @override
  void initState() {
    super.initState();
    if (widget.active) _c.forward();
  }

  @override
  void didUpdateWidget(_Shake old) {
    super.didUpdateWidget(old);
    if (widget.active && !old.active) _c.forward(from: 0);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (context, child) => Transform.translate(
      offset: Offset(2 * math.sin(_c.value * 4 * math.pi) * (1 - _c.value), 0),
      child: child,
    ),
    child: widget.child,
  );
}

/// Gently pulses its child's opacity (the hinted cell) a few times, then
/// rests fully visible.
class _Pulse extends StatefulWidget {
  const _Pulse({required this.child});

  final Widget child;

  @override
  State<_Pulse> createState() => _PulseState();
}

class _PulseState extends State<_Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true, count: 6).whenComplete(_rest);

  void _rest() {
    if (mounted) _c.value = 0;
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: Tween(begin: 1.0, end: 0.55).animate(_c),
    child: widget.child,
  );
}
