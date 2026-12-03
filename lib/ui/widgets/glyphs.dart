import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

/// The star and moon shapes of the shop, ported from the Figma Make design
/// (`design/figma-make/appearance.tsx`, `CelestialGlyph`).
///
/// Each family of 8 variants shares a decoration: stars are plain, outlined
/// with a core, layered, or ringed; moons are plain phases, ringed, with
/// sparkles, or with a dotted halo. Only the shapes are taken from the
/// design: the colour comes from the player's chosen star / moon colour.
///
/// Shapes live on the design's 32x32 grid and are built once, then cached.

/// How a [GlyphPart] is painted.
enum GlyphPartKind {
  /// Filled with the symbol colour (at [GlyphPart.opacity]).
  fill,

  /// A line in the symbol colour, [GlyphPart.width] wide.
  stroke,

  /// A white sheen on top of the fill (craters, a gem's core). Left out
  /// when the symbol is drawn as an outline.
  highlight,
}

/// One piece of a glyph.
class GlyphPart {
  const GlyphPart(
    this.kind,
    this.path, {
    this.width = 1,
    this.opacity = 1,
    this.glows = false,
  });

  final GlyphPartKind kind;
  final Path path;

  /// Line width for strokes, on the 32 grid.
  final double width;

  /// Opacity of the colour (fills, strokes) or of the white (highlights).
  final double opacity;

  /// Whether the soft glow behind the symbol follows this part. Thin
  /// decorations (rings, dots) do not glow, so the glow keeps the main
  /// silhouette.
  final bool glows;
}

/// A star or moon shape: its parts in painting order, and the outline the
/// glow follows.
class Glyph {
  Glyph(this.parts)
    : glowPath = parts
          .where((p) => p.glows)
          .fold(Path(), (all, p) => all..addPath(p.path, Offset.zero));

  final List<GlyphPart> parts;
  final Path glowPath;
}

/// Number of shapes per kind (stars and moons each have 32).
const glyphVariants = 32;

final _stars = List<Glyph?>.filled(glyphVariants, null);
final _moons = List<Glyph?>.filled(glyphVariants, null);

/// The star shape number [variant] (0-31), built on first use.
Glyph starGlyph(int variant) {
  final v = variant % glyphVariants;
  return _stars[v] ??= _buildStar(v);
}

/// The moon shape number [variant] (0-31), built on first use.
Glyph moonGlyph(int variant) {
  final v = variant % glyphVariants;
  return _moons[v] ??= _buildMoon(v);
}

const _centre = Offset(16, 16);

Path _circle(double cx, double cy, double r) =>
    Path()..addOval(Rect.fromCircle(center: Offset(cx, cy), radius: r));

GlyphPart _fill(Path p, {double opacity = 1, bool glows = true}) =>
    GlyphPart(GlyphPartKind.fill, p, opacity: opacity, glows: glows);

GlyphPart _stroke(Path p, double width, {bool glows = false}) =>
    GlyphPart(GlyphPartKind.stroke, p, width: width, glows: glows);

GlyphPart _sheen(Path p, double opacity) =>
    GlyphPart(GlyphPartKind.highlight, p, opacity: opacity);

/// `path` rotated by [degrees] around the grid centre (SVG
/// `rotate(deg 16 16)`).
Path _rotated(Path path, double degrees) {
  final a = degrees * math.pi / 180;
  final cos = math.cos(a), sin = math.sin(a);
  const c = _centre;
  // Column-major 4x4 matrix: rotate around the centre.
  return path.transform(
    Float64List.fromList([
      cos, sin, 0, 0, //
      -sin, cos, 0, 0, //
      0, 0, 1, 0, //
      c.dx - cos * c.dx + sin * c.dy, c.dy - sin * c.dx - cos * c.dy, 0, 1,
    ]),
  );
}

/// A star polygon: [points] tips at [outer], valleys at [inner], the first
/// tip at [rotation] degrees (design's `createStarPath`).
Path _starPath(
  int points,
  double inner, {
  double rotation = -90,
  double outer = 14,
}) {
  final path = Path();
  for (var i = 0; i < points * 2; i++) {
    final r = i.isEven ? outer : inner;
    final a = (rotation + i * 180 / points) * math.pi / 180;
    final x = 16 + math.cos(a) * r, y = 16 + math.sin(a) * r;
    i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
  }
  return path..close();
}

/// [path] cut into dashes of [on] with gaps of [off] (SVG
/// `stroke-dasharray`).
Path _dashed(Path path, double on, double off) {
  final out = Path();
  for (final metric in path.computeMetrics()) {
    var d = 0.0;
    while (d < metric.length) {
      out.addPath(metric.extractPath(d, d + on), Offset.zero);
      d += on + off;
    }
  }
  return out;
}

/// An ellipse around the centre, [rx] x [ry], turned by [degrees].
Path _ring(double rx, double ry, double degrees) => _rotated(
  Path()
    ..addOval(Rect.fromCenter(center: _centre, width: rx * 2, height: ry * 2)),
  degrees,
);

Glyph _buildStar(int v) {
  const pointCounts = [5, 8, 4, 6, 7, 9, 10, 12];
  const innerRadii = [6.1, 4.3, 5.2, 6.8, 7.4, 5.6, 8.0, 6.4];
  final family = v ~/ 8, i = v % 8;
  final points = pointCounts[i], inner = innerRadii[i];
  final main = _starPath(
    points,
    inner,
    rotation: i.isOdd ? -90 : -90 + 180 / points,
  );

  return Glyph(switch (family) {
    0 => [_fill(main)],
    1 => [
      _stroke(main, 1.7, glows: true),
      _fill(_circle(16, 16, i.isOdd ? 3.2 : 4.2)),
      if (i > 3) _sheen(_circle(16, 16, 1.35), 0.62),
    ],
    2 => [
      _fill(
        _starPath(
          points,
          math.max(3.5, inner - 1.4),
          rotation: -90 + 180 / points,
          outer: 14.5,
        ),
        opacity: 0.38,
      ),
      _fill(_starPath(math.max(4, points - 2), 4.5 + i % 3, outer: 10.5)),
      _sheen(_circle(16, 16, 2.1), 0.4),
    ],
    _ => [
      _fill(_starPath(points, math.min(inner, 6.2), outer: 11.5)),
      if (i.isEven)
        _stroke(_dashed(_circle(16, 16, 14), 1.5 + i / 3, 2.4 + i / 4), 1.1)
      else
        _stroke(_ring(15, 4.5 + i / 5, -28.0 + i * 8), 1.1),
      _fill(_circle(16, 2.2, 1), glows: false),
      _fill(_circle(16, 29.8, 1), glows: false),
    ],
  });
}

Glyph _buildMoon(int v) {
  final family = v ~/ 8, phase = v % 8;
  final disc = _circle(16, 16, 12);

  final List<GlyphPart> base;
  if (phase < 4) {
    // A disc with an offset disc cut out, then turned.
    const cuts = [
      (20.5, 12.5, 10.5, 0.0),
      (22.5, 14.0, 10.5, 0.0),
      (11.5, 13.5, 10.5, 180.0),
      (20.5, 12.5, 9.0, -32.0),
    ];
    final (cx, cy, r, turn) = cuts[phase];
    base = [
      _fill(
        _rotated(
          Path.combine(PathOperation.difference, disc, _circle(cx, cy, r)),
          turn,
        ),
      ),
    ];
  } else if (phase == 4) {
    // The design draws both halves of the disc, so it shows a full moon.
    base = [_fill(disc)];
  } else if (phase == 5) {
    base = [
      _fill(
        Path.combine(PathOperation.difference, disc, _circle(7.5, 13, 8.5)),
      ),
    ];
  } else if (phase == 6) {
    base = [
      _fill(_circle(16, 16, 11.5)),
      _sheen(_circle(11.5, 11.5, 2.2), 0.25),
      _sheen(_circle(19.8, 18.5, 3), 0.18),
      _sheen(_circle(12.5, 22, 1.2), 0.22),
    ];
  } else {
    // `M23.8 24.2A11.7 11.7 0 0110.2 5.1 12.3 12.3 0 1023.8 24.2z`
    final body = Path()
      ..moveTo(23.8, 24.2)
      ..arcToPoint(const Offset(10.2, 5.1), radius: const Radius.circular(11.7))
      ..arcToPoint(
        const Offset(23.8, 24.2),
        radius: const Radius.circular(12.3),
        largeArc: true,
        clockwise: false,
      )
      ..close();
    // `M20.8 8.2A8.7 8.7 0 0112 23.4`
    final arc = Path()
      ..moveTo(20.8, 8.2)
      ..arcToPoint(const Offset(12, 23.4), radius: const Radius.circular(8.7));
    base = [_fill(body), _stroke(arc, 1.4)];
  }

  final p = phase.toDouble();
  return Glyph([
    ...base,
    ...switch (family) {
      1 => [
        _stroke(_ring(15, 4.2 + p * 0.22, -25 + p * 7), 1.15),
        _fill(_circle(27 - p * 0.3, 10 + p * 0.45, 1.2), glows: false),
      ],
      2 => [
        _fill(_sparkle(25, 3.5), glows: false),
        if (phase.isEven)
          _fill(_sparkle(6, 20, small: true), glows: false)
        else
          _fill(_circle(6.5, 22.5, 1.3), glows: false),
      ],
      3 => [
        _stroke(
          _dashed(
            _circle(16, 16, 14 - p * 0.18),
            1.5 + p * 0.35,
            2.2 + p * 0.2,
          ),
          1,
        ),
        _stroke(
          Path()
            ..moveTo(7 + p * 0.3, 22 - p * 0.25)
            ..relativeCubicTo(4.8, 2.1, 10.2, 1.1, 14, -2.2),
          1.1,
        ),
      ],
      _ => <GlyphPart>[],
    },
  ]);
}

/// The design's four-pointed sparkles: `M25 3.5l1 3 3 1-3 1-1 3-1-3-3-1
/// 3-1 1-3z` (large) and `M6 20l.7 2.1 2.1.7-2.1.7L6 25.6l-.7-2.1-2.1-.7
/// 2.1-.7L6 20z` (small), starting at the top tip ([x], [y]).
Path _sparkle(double x, double y, {bool small = false}) {
  final steps = small
      ? const [
          (0.7, 2.1),
          (2.1, 0.7),
          (-2.1, 0.7),
          (-0.7, 2.1),
          (-0.7, -2.1),
          (-2.1, -0.7),
          (2.1, -0.7),
          (0.7, -2.1),
        ]
      : const [
          (1.0, 3.0),
          (3.0, 1.0),
          (-3.0, 1.0),
          (-1.0, 3.0),
          (-1.0, -3.0),
          (-3.0, -1.0),
          (3.0, -1.0),
          (1.0, -3.0),
        ];
  final path = Path()..moveTo(x, y);
  for (final (dx, dy) in steps) {
    path.relativeLineTo(dx, dy);
  }
  return path..close();
}
