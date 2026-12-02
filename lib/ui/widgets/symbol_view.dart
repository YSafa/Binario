import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../theme/app_colors.dart';

/// Draws a star or a moon (nothing for an empty cell) in the style of the
/// design's lucide icons: filled with a soft glow for player moves, a thin
/// outline for the puzzle's given cells.
class SymbolView extends StatelessWidget {
  const SymbolView(
    this.symbol, {
    super.key,
    this.outlined = false,
    this.scale = 0.5,
  });

  final CellSymbol symbol;

  /// Draw only the outline (given cells).
  final bool outlined;

  /// Icon size as a fraction of the box.
  final double scale;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = symbol == CellSymbol.star ? colors.star : colors.moon;
    return CustomPaint(
      painter: _SymbolPainter(symbol, color, outlined, scale),
      child: const SizedBox.expand(),
    );
  }
}

class _SymbolPainter extends CustomPainter {
  _SymbolPainter(this.symbol, this.color, this.outlined, this.scale);

  final CellSymbol symbol;
  final Color color;
  final bool outlined;
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    if (symbol == CellSymbol.empty) return;
    final side = size.shortestSide * scale;
    // Icons are designed on a 24x24 grid, like lucide.
    final unit = side / 24;
    canvas.save();
    canvas.translate((size.width - side) / 2, (size.height - side) / 2);
    canvas.scale(unit);
    final path = symbol == CellSymbol.star ? _star() : _moon();

    final glow = Paint()
      ..color = color.withValues(alpha: outlined ? 0.25 : 0.45)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 12 / unit / 2);
    canvas.drawPath(path, glow);

    final stroke = Paint()
      ..color = color.withValues(alpha: outlined ? 0.8 : 1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = outlined ? 1.5 * 32 / 24 : 2
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    if (!outlined) canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(path, stroke);
    canvas.restore();
  }

  /// Five-pointed star centred in the 24 grid.
  static Path _star() {
    const cx = 12.0, cy = 12.6, outer = 10.0, inner = 4.6;
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final r = i.isEven ? outer : inner;
      final a = -math.pi / 2 + i * math.pi / 5;
      final p = Offset(cx + r * math.cos(a), cy + r * math.sin(a));
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    return path..close();
  }

  /// lucide "moon": `M12 3a6 6 0 0 0 9 9 9 9 0 1 1-9-9Z`.
  static Path _moon() => Path()
    ..moveTo(12, 3)
    ..arcToPoint(
      const Offset(21, 12),
      radius: const Radius.circular(6),
      clockwise: false,
    )
    ..arcToPoint(
      const Offset(12, 3),
      radius: const Radius.circular(9),
      largeArc: true,
    )
    ..close();

  @override
  bool shouldRepaint(_SymbolPainter old) =>
      old.symbol != symbol ||
      old.color != color ||
      old.outlined != outlined ||
      old.scale != scale;
}
