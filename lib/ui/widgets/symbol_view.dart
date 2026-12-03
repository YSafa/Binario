import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../theme/app_colors.dart';

/// Which star and moon drawing the player chose in the shop (ids from
/// `game/cosmetics.dart`). Lives in the theme so every [SymbolView] — board,
/// tutorial, win screen — draws the same style; the shop preview overrides
/// it locally.
@immutable
class SymbolStyles extends ThemeExtension<SymbolStyles> {
  const SymbolStyles({this.star = 'star.classic', this.moon = 'moon.classic'});

  final String star;
  final String moon;

  @override
  SymbolStyles copyWith({String? star, String? moon}) =>
      SymbolStyles(star: star ?? this.star, moon: moon ?? this.moon);

  @override
  SymbolStyles lerp(SymbolStyles? other, double t) =>
      other == null || t < 0.5 ? this : other;
}

/// Draws a star or a moon (nothing for an empty cell) in the style of the
/// design's lucide icons: filled with a soft glow for player moves, a thin
/// outline for the puzzle's given cells. The shape follows the chosen
/// [SymbolStyles].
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
    final styles =
        Theme.of(context).extension<SymbolStyles>() ?? const SymbolStyles();
    final star = symbol == CellSymbol.star;
    return CustomPaint(
      painter: _SymbolPainter(
        symbol,
        star ? colors.star : colors.moon,
        outlined,
        scale,
        star ? styles.star : styles.moon,
      ),
      child: const SizedBox.expand(),
    );
  }
}

/// The geometry of one style on the 24x24 icon grid: the main [shape], an
/// optional [detail] drawn as thin lines on top (crystal facets, the full
/// moon's ring), and whether player symbols are filled.
class _Shape {
  const _Shape(this.shape, {this.detail, this.filled = true});

  final Path shape;
  final Path? detail;
  final bool filled;
}

class _SymbolPainter extends CustomPainter {
  _SymbolPainter(
    this.symbol,
    this.color,
    this.outlined,
    this.scale,
    this.style,
  );

  final CellSymbol symbol;
  final Color color;
  final bool outlined;
  final double scale;
  final String style;

  @override
  void paint(Canvas canvas, Size size) {
    if (symbol == CellSymbol.empty) return;
    final side = size.shortestSide * scale;
    // Icons are designed on a 24x24 grid, like lucide.
    final unit = side / 24;
    canvas.save();
    canvas.translate((size.width - side) / 2, (size.height - side) / 2);
    canvas.scale(unit);
    final s = symbol == CellSymbol.star ? _starShape(style) : _moonShape(style);
    final neon = !s.filled && !outlined;

    final glow = Paint()
      ..color = color.withValues(alpha: outlined ? 0.25 : (neon ? 0.7 : 0.45))
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 12 / unit / 2);
    canvas.drawPath(s.shape, glow);

    final stroke = Paint()
      ..color = color.withValues(alpha: outlined ? 0.8 : 1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = outlined ? 1.5 * 32 / 24 : (neon ? 2.6 : 2)
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    if (!outlined && s.filled) canvas.drawPath(s.shape, Paint()..color = color);
    canvas.drawPath(s.shape, stroke);
    final detail = s.detail;
    if (detail != null) {
      // Darker lines on a filled symbol, the symbol colour on an outline.
      final lines = Paint()
        ..color = outlined || !s.filled
            ? color.withValues(alpha: 0.7)
            : Color.alphaBlend(const Color(0x47000000), color)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1
        ..strokeCap = StrokeCap.round;
      canvas.drawPath(detail, lines);
    }
    canvas.restore();
  }

  static _Shape _starShape(String style) => switch (style) {
    'star.sparkle' => _Shape(_sparkle()),
    'star.crystal' => _Shape(
      _polygonStar(outer: 10.8, inner: 3.9),
      detail: _crystalFacets(),
    ),
    'star.neon' => _Shape(_polygonStar(), filled: false),
    _ => _Shape(_polygonStar()),
  };

  static _Shape _moonShape(String style) => switch (style) {
    'moon.thin' => _Shape(_thinCrescent()),
    'moon.full' => _Shape(
      Path()
        ..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 6.5)),
      detail: Path()..addOval(const Rect.fromLTRB(1.5, 9.2, 22.5, 14.8)),
    ),
    'moon.neon' => _Shape(_moon(), filled: false),
    _ => _Shape(_moon()),
  };

  /// Five-pointed star centred in the 24 grid.
  static Path _polygonStar({double outer = 10.0, double inner = 4.6}) {
    const cx = 12.0, cy = 12.6;
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final r = i.isEven ? outer : inner;
      final a = -math.pi / 2 + i * math.pi / 5;
      final p = Offset(cx + r * math.cos(a), cy + r * math.sin(a));
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    return path..close();
  }

  /// Lines from the centre to the five tips of the crystal star.
  static Path _crystalFacets() {
    const cx = 12.0, cy = 12.6, r = 10.8 * 0.78;
    final path = Path();
    for (var i = 0; i < 5; i++) {
      final a = -math.pi / 2 + i * 2 * math.pi / 5;
      path
        ..moveTo(cx, cy)
        ..lineTo(cx + r * math.cos(a), cy + r * math.sin(a));
    }
    return path;
  }

  /// Four-pointed sparkle with curved sides.
  static Path _sparkle() {
    const c = 12.0, tip = 11.0, pinch = 1.6;
    return Path()
      ..moveTo(c, c - tip)
      ..quadraticBezierTo(c + pinch, c - pinch, c + tip, c)
      ..quadraticBezierTo(c + pinch, c + pinch, c, c + tip)
      ..quadraticBezierTo(c - pinch, c + pinch, c - tip, c)
      ..quadraticBezierTo(c - pinch, c - pinch, c, c - tip)
      ..close();
  }

  /// A slim crescent: a circle with a slightly smaller, offset circle cut out.
  static Path _thinCrescent() => Path.combine(
    PathOperation.difference,
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 9.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(15.6, 9.6), radius: 8.6)),
  );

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
      old.scale != scale ||
      old.style != style;
}
