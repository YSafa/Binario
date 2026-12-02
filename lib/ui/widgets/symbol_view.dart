import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../palette.dart';

/// Draws a star or a moon (or nothing for an empty cell), scaled to its box.
class SymbolView extends StatelessWidget {
  const SymbolView(this.symbol, {super.key});

  final CellSymbol symbol;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _SymbolPainter(symbol),
      child: const SizedBox.expand(),
    );
  }
}

class _SymbolPainter extends CustomPainter {
  _SymbolPainter(this.symbol);

  final CellSymbol symbol;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide * 0.32;
    switch (symbol) {
      case CellSymbol.empty:
        return;
      case CellSymbol.star:
        canvas.drawCircle(center, radius, Paint()..color = Palette.star);
        canvas.drawCircle(
          center,
          radius,
          Paint()
            ..color = Palette.starRim
            ..style = PaintingStyle.stroke
            ..strokeWidth = radius * 0.14,
        );
      case CellSymbol.moon:
        // A crescent: a full disc minus a shifted disc.
        final disc = Path()
          ..addOval(Rect.fromCircle(center: center, radius: radius));
        final bite = Path()
          ..addOval(Rect.fromCircle(
            center: center + Offset(radius * 0.55, -radius * 0.35),
            radius: radius * 0.85,
          ));
        final crescent = Path.combine(PathOperation.difference, disc, bite);
        canvas.drawPath(crescent, Paint()..color = Palette.moon);
        canvas.drawPath(
          crescent,
          Paint()
            ..color = Palette.moonRim
            ..style = PaintingStyle.stroke
            ..strokeWidth = radius * 0.1
            ..strokeJoin = StrokeJoin.round,
        );
    }
  }

  @override
  bool shouldRepaint(_SymbolPainter old) => old.symbol != symbol;
}
