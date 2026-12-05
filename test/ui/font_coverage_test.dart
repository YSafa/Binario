import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:binario/ui/l10n.dart';
import 'package:binario/ui/theme/app_theme.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

/// The characters a TrueType font has glyphs for (its `cmap` table, formats
/// 4 and 12).
Set<int> _fontCharacters(String path) {
  final b = ByteData.sublistView(File(path).readAsBytesSync());
  var cmap = 0;
  for (var i = 0; i < b.getUint16(4); i++) {
    final record = 12 + i * 16;
    final tag = String.fromCharCodes([
      for (var k = 0; k < 4; k++) b.getUint8(record + k),
    ]);
    if (tag == 'cmap') cmap = b.getUint32(record + 8);
  }
  final chars = <int>{};
  for (var i = 0; i < b.getUint16(cmap + 2); i++) {
    final table = cmap + b.getUint32(cmap + 4 + i * 8 + 4);
    final format = b.getUint16(table);
    if (format == 4) {
      final segX2 = b.getUint16(table + 6);
      final ends = table + 14, starts = ends + segX2 + 2;
      final deltas = starts + segX2, ranges = deltas + segX2;
      for (var s = 0; s < segX2 ~/ 2; s++) {
        final end = b.getUint16(ends + s * 2);
        final start = b.getUint16(starts + s * 2);
        final delta = b.getUint16(deltas + s * 2);
        final range = b.getUint16(ranges + s * 2);
        for (var c = start; c <= end && c != 0xFFFF; c++) {
          var glyph = range == 0
              ? (c + delta) & 0xFFFF
              : b.getUint16(ranges + s * 2 + range + (c - start) * 2);
          if (range != 0 && glyph != 0) glyph = (glyph + delta) & 0xFFFF;
          if (glyph != 0) chars.add(c);
        }
      }
    } else if (format == 12) {
      for (var g = 0; g < b.getUint32(table + 12); g++) {
        final group = table + 16 + g * 12;
        for (var c = b.getUint32(group); c <= b.getUint32(group + 4); c++) {
          chars.add(c);
        }
      }
    }
  }
  return chars;
}

void main() {
  final outfit = _fontCharacters('assets/fonts/Outfit-Variable.ttf');
  final noto = _fontCharacters('assets/fonts/NotoSans-Variable.ttf');

  test('every translation can be drawn with its own fonts', () {
    // Characters left to the phone's fonts on purpose.
    const allowed = {0x2726 /* ✦ */};
    for (final code in languageNames.keys) {
      final json = jsonDecode(
        File('lib/l10n/app_$code.arb').readAsStringSync(),
      ) as Map<String, Object?>;
      final fonts = AppTheme.notoLanguages.contains(code)
          ? noto.union(outfit)
          : outfit;
      // Asian and Indian scripts come from the phone's fonts; only the
      // Latin letters, digits and signs mixed into them must be in Outfit.
      final phoneScript = AppTheme.phoneFontLanguages.contains(code);
      final missing = <String>{};
      for (final entry in json.entries) {
        if (entry.key.startsWith('@')) continue;
        for (final rune in (entry.value as String).runes) {
          if (phoneScript && rune >= 0x0370 && !_signs.contains(rune)) continue;
          if (rune > 0x20 && !fonts.contains(rune) && !allowed.contains(rune)) {
            missing.add(String.fromCharCode(rune));
          }
        }
      }
      expect(missing, isEmpty, reason: '$code needs ${missing.join()}');
    }
  });

  test('the language decides the body font', () {
    addTearDown(() => AppTheme.useFontFor('en'));
    AppTheme.useFontFor('ru');
    expect(AppTheme.body, AppTheme.noto);
    expect(AppTheme.text().fontFamily, AppTheme.noto);
    AppTheme.useFontFor('tr');
    expect(AppTheme.body, AppTheme.outfit);
    expect(AppTheme.text().fontFamily, AppTheme.outfit);
  });

  test('upper case follows Azerbaijani and Greek rules', () {
    expect(lookupAppLocalizations(const Locale('az')).upper('ipucu'), 'İPUCU');
    expect(
      lookupAppLocalizations(const Locale('el')).upper('Ρυθμίσεις'),
      'ΡΥΘΜΙΣΕΙΣ',
    );
  });
}

/// Signs above the Latin range the game uses in every language (they must be
/// in the bundled fonts even in Asian translations).
const _signs = {0x00D7 /* × */, 0x2192 /* → */, 0x00B7 /* · */};
