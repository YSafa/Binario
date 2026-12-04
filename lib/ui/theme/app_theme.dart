import 'package:material_ui/material_ui.dart';

import '../widgets/symbol_view.dart';
import '../transitions.dart';
import 'cosmetic_themes.dart';

/// Builds the app's [ThemeData] and text styles from the Figma design.
abstract final class AppTheme {
  /// Body and title font (variable weight).
  static const outfit = 'Outfit';

  /// Monospaced font for times and counters.
  static const mono = 'SpaceMono';

  /// [colorTheme] (background), [starColor] and [moonColor] are shop item
  /// ids from `game/cosmetics.dart`, [starShape] and [moonShape] the shape
  /// numbers in use; the defaults give the design look.
  static ThemeData build({
    required bool dark,
    String colorTheme = 'night',
    int starShape = 0,
    int moonShape = 0,
    String? starColor,
    String? moonColor,
  }) {
    final colors = themedColors(
      colorTheme,
      dark: dark,
      starColor: starColor,
      moonColor: moonColor,
    );
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0891B2),
      brightness: dark ? Brightness.dark : Brightness.light,
    );
    final base = ThemeData(colorScheme: scheme, fontFamily: outfit);
    return base.copyWith(
      scaffoldBackgroundColor: Colors.transparent,
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          for (final platform in TargetPlatform.values)
            platform: const CalmPageTransitionsBuilder(),
        },
      ),
      extensions: [
        colors,
        SymbolStyles(star: starShape, moon: moonShape),
      ],
      textTheme: base.textTheme.apply(
        fontFamily: outfit,
        bodyColor: colors.text,
        displayColor: colors.textStrong,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: dark
            ? const Color(0xF20B0D1C)
            : const Color(0xF2FFFFFF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }

  /// Outfit at a given weight. The font is variable, so the weight is also
  /// passed as a `wght` font variation.
  static TextStyle text({
    double size = 14,
    double weight = 400,
    double spacing = 0,
    Color? color,
    double? height,
  }) => TextStyle(
    fontFamily: outfit,
    fontSize: size,
    fontWeight: FontWeight.values[((weight / 100).round() - 1).clamp(0, 8)],
    fontVariations: [FontVariation('wght', weight)],
    letterSpacing: size * spacing,
    color: color,
    height: height,
  );

  /// Upper-case label style used all over the design (`tracking-widest`).
  static TextStyle label({
    double size = 11,
    Color? color,
    double weight = 500,
  }) => text(size: size, weight: weight, spacing: 0.2, color: color);

  /// Space Mono, for numbers.
  static TextStyle monoText({double size = 14, Color? color}) =>
      TextStyle(fontFamily: mono, fontSize: size, color: color);
}
