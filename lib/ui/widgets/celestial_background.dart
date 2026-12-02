import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Full-screen backdrop of the design: a radial gradient from the top
/// centre with a few large, soft colour blobs on top, behind [child].
class CelestialBackground extends StatelessWidget {
  const CelestialBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth, h = box.maxHeight;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topCenter,
              radius: 1.4,
              colors: colors.backgroundGradient,
              stops: const [0, 0.5, 1],
            ),
          ),
          child: Stack(
            children: [
              _blob(
                colors.blobs[0],
                left: -0.1 * w,
                top: -0.2 * h,
                size: 0.5 * w,
              ),
              _blob(
                colors.blobs[1],
                left: w - 0.3 * w,
                top: h - 0.2 * h - 0.4 * w,
                size: 0.4 * w,
              ),
              _blob(
                colors.blobs[2],
                left: 0.6 * w,
                top: 0.4 * h,
                size: 0.28 * w,
              ),
              Positioned.fill(child: child),
            ],
          ),
        );
      },
    );
  }

  /// A soft disc: [color] in the middle fading to transparent, standing in
  /// for the design's heavily blurred circles.
  Widget _blob(
    Color color, {
    required double left,
    required double top,
    required double size,
  }) {
    final reach = size * 2;
    return Positioned(
      left: left - size / 2,
      top: top - size / 2,
      width: reach,
      height: reach,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [color, color.withValues(alpha: 0)],
            ),
          ),
        ),
      ),
    );
  }
}
