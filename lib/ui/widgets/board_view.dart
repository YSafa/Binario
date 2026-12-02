import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../palette.dart';
import 'symbol_view.dart';

/// The square game board: cells, `=` / `×` marks between them, and optional
/// highlights for errors and hints.
class BoardView extends StatelessWidget {
  const BoardView({
    super.key,
    required this.puzzle,
    required this.board,
    this.onCellTap,
    this.errorCells = const {},
    this.hintTarget,
    this.hintTargetIsMistake = false,
    this.hintReasons = const {},
  });

  final Puzzle puzzle;
  final Board board;

  /// Called when a cell is tapped; `null` makes the board read-only.
  final void Function(CellPosition pos)? onCellTap;

  /// Cells involved in a broken rule; drawn with a red tint.
  final Set<CellPosition> errorCells;

  /// The cell a hint is about; drawn with a green frame.
  final CellPosition? hintTarget;

  /// Frames [hintTarget] in red instead of green (a wrong cell).
  final bool hintTargetIsMistake;

  /// Cells a hint's explanation relies on; drawn with a purple frame.
  final Set<CellPosition> hintReasons;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(builder: (context, constraints) {
        final cell = constraints.maxWidth / board.size;
        return DecoratedBox(
          decoration: BoxDecoration(
            color: Palette.boardBackground,
            borderRadius: BorderRadius.circular(cell * 0.15),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x1F000000), blurRadius: 12, offset: Offset(0, 4)),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(cell * 0.15),
            child: Stack(children: [
              for (final pos in board.positions)
                Positioned(
                  left: pos.col * cell,
                  top: pos.row * cell,
                  width: cell,
                  height: cell,
                  child: _CellView(
                    key: ValueKey(pos),
                    position: pos,
                    symbol: board[pos],
                    locked: puzzle.isLocked(pos),
                    error: errorCells.contains(pos),
                    hintTarget: hintTarget == pos,
                    mistake: hintTargetIsMistake,
                    hintReason: hintReasons.contains(pos),
                    onTap: onCellTap == null ? null : () => onCellTap!(pos),
                  ),
                ),
              for (final mark in puzzle.constraints) _markFor(mark, cell),
            ]),
          ),
        );
      }),
    );
  }

  Widget _markFor(Constraint mark, double cell) {
    final size = cell * 0.34;
    final horizontal = mark.first.row == mark.second.row;
    final cx = horizontal
        ? (mark.first.col + 1) * cell
        : (mark.first.col + 0.5) * cell;
    final cy = horizontal
        ? (mark.first.row + 0.5) * cell
        : (mark.first.row + 1) * cell;
    return Positioned(
      left: cx - size / 2,
      top: cy - size / 2,
      width: size,
      height: size,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Palette.markBackground,
            shape: BoxShape.circle,
            border: Border.all(color: Palette.gridLine),
          ),
          child: Center(
            child: Text(
              mark.type == ConstraintType.same ? '=' : '×',
              key: ValueKey('mark-${mark.first}-${mark.second}'),
              style: TextStyle(
                fontSize: size * 0.8,
                height: 1,
                fontWeight: FontWeight.w700,
                color: Palette.markText,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CellView extends StatelessWidget {
  const _CellView({
    super.key,
    required this.position,
    required this.symbol,
    required this.locked,
    required this.error,
    required this.hintTarget,
    required this.mistake,
    required this.hintReason,
    required this.onTap,
  });

  final CellPosition position;
  final CellSymbol symbol;
  final bool locked;
  final bool error;
  final bool hintTarget;
  final bool mistake;
  final bool hintReason;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color? frame = hintTarget
        ? (mistake ? Palette.error : Palette.hint)
        : hintReason
            ? Palette.hintReason
            : null;
    return Semantics(
      label: 'cell ${position.row},${position.col} ${symbol.name}',
      button: !locked,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: locked ? null : onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: error || (hintTarget && mistake)
                ? Palette.errorFill
                : hintTarget
                    ? Palette.hintFill
                    : locked
                        ? Palette.lockedCell
                        : null,
            border: Border.all(color: Palette.gridLine, width: 0.5),
          ),
          foregroundDecoration: frame == null
              ? null
              : BoxDecoration(border: Border.all(color: frame, width: 3)),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 160),
            transitionBuilder: (child, animation) => ScaleTransition(
              scale: CurvedAnimation(
                  parent: animation, curve: Curves.easeOutBack),
              child: child,
            ),
            child: SymbolView(symbol, key: ValueKey(symbol)),
          ),
        ),
      ),
    );
  }
}
