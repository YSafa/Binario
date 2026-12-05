import 'package:binario/core/levels.dart';
import 'package:binario/game/cosmetics.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/ui/l10n.dart';
import 'package:binario/ui/theme/app_colors.dart';
import 'package:binario/ui/theme/cosmetic_themes.dart';
import 'package:binario/ui/widgets/glyphs.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('all 32 star and 32 moon shapes build inside the 32 grid', () {
    for (var v = 0; v < glyphVariants; v++) {
      for (final glyph in [starGlyph(v), moonGlyph(v)]) {
        expect(glyph.parts, isNotEmpty);
        expect(glyph.glowPath.getBounds().isEmpty, isFalse);
        for (final part in glyph.parts) {
          // (getBounds includes arc control points, so sample the outline.)
          for (final metric in part.path.computeMetrics()) {
            for (var d = 0.0; d <= metric.length; d += 0.5) {
              final at = metric.getTangentForOffset(d)!.position;
              expect(
                const Rect.fromLTRB(-1, -1, 33, 33).contains(at),
                isTrue,
                reason: 'variant $v stays on the grid',
              );
            }
          }
        }
      }
    }
    expect(identical(starGlyph(3), starGlyph(3)), isTrue, reason: 'cached');
  });

  test('symbol colours: defaults are the design colours, pale colours '
      'are deepened on the light background', () {
    expect(symbolColor('color.f2c94c', dark: true), AppColors.dark.star);
    expect(symbolColor('color.b692f6', dark: true), AppColors.dark.moon);
    expect(symbolColor('color.f2c94c', dark: false), AppColors.light.star);
    expect(symbolColor('color.b692f6', dark: false), AppColors.light.moon);
    expect(symbolColor('color.d9f99d', dark: true), const Color(0xFFD9F99D));
    final light = symbolColor('color.d9f99d', dark: false)!;
    expect(HSLColor.fromColor(light).lightness, lessThanOrEqualTo(0.51));
    expect(symbolColor('night', dark: true), isNull);
  });

  test('every shop item has its own name in every language', () {
    for (final code in languageNames.keys) {
      final s = lookupAppLocalizations(localeOfCode(code));
      for (final kind in CosmeticKind.values) {
        final names = [
          for (final item in CosmeticCatalog.ofKind(kind))
            s.cosmeticName(item.id),
        ];
        expect(
          names.where((n) => n.contains('.') || n == '?'),
          isEmpty,
          reason: '$code $kind',
        );
        expect(names.toSet(), hasLength(names.length), reason: '$code $kind');
      }
    }
    final tr = lookupAppLocalizations(const Locale('tr'));
    expect(tr.cosmeticName('star.solar'), 'Güneş');
    expect(tr.cosmeticName('moon.luna'), 'Hilal');
    expect(tr.cosmeticName('color.0ea5e9'), 'Safir');
    expect(tr.cosmeticName('night'), 'Gece');
  });

  test('a theme changes only the background, not the symbols', () {
    final ocean = themedColors('ocean', dark: true);
    expect(ocean.backgroundGradient, isNot(AppColors.dark.backgroundGradient));
    expect(ocean.star, AppColors.dark.star);
    expect(ocean.moon, AppColors.dark.moon);
    final pink = themedColors('night', dark: true, starColor: 'color.f472b6');
    expect(pink.star, const Color(0xFFF472B6));
    expect(pink.backgroundGradient, AppColors.dark.backgroundGradient);
  });

  test(
    'the level loader builds the real level on a background isolate',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final loaded = await container.read(levelLoaderProvider)(7);
      expect(
        loaded.puzzle.initialBoard(),
        generateLevel(7).puzzle.initialBoard(),
      );
    },
  );
}
