import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../theme/app_colors.dart';
import 'glyphs.dart';

/// Which star and moon shape the player uses (shape numbers 0-31, see
/// `glyphs.dart`). Lives in the theme so every [SymbolView] — board,
/// tutorial, win screen — draws the same shapes; shop previews override it
/// locally. The colours come from [AppColors.star] and [AppColors.moon].
@immutable
class SymbolStyles extends ThemeExtension<SymbolStyles> {
  const SymbolStyles({this.star = 0, this.moon = 0});

  final int star;
  final int moon;

  @override
  SymbolStyles copyWith({int? star, int? moon}) =>
      SymbolStyles(star: star ?? this.star, moon: moon ?? this.moon);

  @override
  SymbolStyles lerp(SymbolStyles? other, double t) =>
      other == null || t < 0.5 ? this : other;
}

/// Draws a star or a moon (nothing for an empty cell) in the chosen shape
/// and colour: filled with a soft glow for player moves, a thin outline for
/// the puzzle's given cells.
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
        switch (symbol) {
          CellSymbol.star => starGlyph(styles.star),
          CellSymbol.moon => moonGlyph(styles.moon),
          CellSymbol.empty => null,
        },
        star ? colors.star : colors.moon,
        outlined,
        scale,
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _SymbolPainter extends CustomPainter {
  _SymbolPainter(this.glyph, this.color, this.outlined, this.scale);

  final Glyph? glyph;
  final Color color;
  final bool outlined;
  final double scale;

  /// Lines of the design are thin for a phone-sized cell; player symbols
  /// draw them a bit bolder.
  static const _lineBoost = 1.3;

  /// Outline width of given cells, on the 32 grid.
  static const _outlineWidth = 2.0;

  @override
  void paint(Canvas canvas, Size size) {
    final glyph = this.glyph;
    if (glyph == null) return;
    final side = size.shortestSide * scale;
    // Shapes are designed on a 32x32 grid.
    final unit = side / 32;
    canvas.save();
    canvas.translate((size.width - side) / 2, (size.height - side) / 2);
    canvas.scale(unit);

    canvas.drawPath(
      glyph.glowPath,
      Paint()
        ..color = color.withValues(alpha: outlined ? 0.25 : 0.45)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 6 / unit),
    );

    final alpha = outlined ? 0.8 : 1.0;
    for (final part in glyph.parts) {
      final paint = Paint()
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round;
      switch (part.kind) {
        case GlyphPartKind.fill when outlined:
          paint
            ..color = color.withValues(alpha: alpha * part.opacity)
            ..style = PaintingStyle.stroke
            ..strokeWidth = _outlineWidth;
        case GlyphPartKind.fill:
          paint.color = color.withValues(alpha: part.opacity);
        case GlyphPartKind.stroke:
          paint
            ..color = color.withValues(alpha: alpha * part.opacity)
            ..style = PaintingStyle.stroke
            ..strokeWidth = part.width * (outlined ? 1 : _lineBoost);
        case GlyphPartKind.highlight:
          if (outlined) continue;
          paint.color = Colors.white.withValues(alpha: part.opacity);
      }
      canvas.drawPath(part.path, paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_SymbolPainter old) =>
      old.glyph != glyph ||
      old.color != color ||
      old.outlined != outlined ||
      old.scale != scale;
}
