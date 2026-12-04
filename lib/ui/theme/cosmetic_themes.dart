import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// The colours of one shop theme in one brightness. A theme only changes
/// the backdrop and the title; the symbols keep the player's own colours.
class _Palette {
  const _Palette({
    required this.background,
    required this.blobs,
    required this.title,
  });

  final List<Color> background;
  final List<Color> blobs;
  final List<Color> title;
}

/// Shop themes by id (see `game/cosmetics.dart`): (dark, light) palettes.
/// "night" is the design's own look and has no entry.
const _themes = <String, (_Palette, _Palette)>{
  'sunset': (
    _Palette(
      background: [Color(0xFF3B1530), Color(0xFF1A0A14), Color(0xFF080305)],
      blobs: [Color(0x1A9D174D), Color(0x1AF97316), Color(0x00000000)],
      title: [Color(0xFFFFE4E6), Color(0xFFFFFFFF), Color(0xFFFED7AA)],
    ),
    _Palette(
      background: [Color(0xFFF7EDE8), Color(0xFFF5E6E0), Color(0xFFF0DCD4)],
      blobs: [Color(0x66FBCFE8), Color(0x66FED7AA), Color(0x66FFE4E6)],
      title: [Color(0xFFEA580C), Color(0xFF1E293B), Color(0xFFDB2777)],
    ),
  ),
  'ocean': (
    _Palette(
      background: [Color(0xFF0C2340), Color(0xFF06121F), Color(0xFF02060B)],
      blobs: [Color(0x1A0E7490), Color(0x1A1E3A8A), Color(0x00000000)],
      title: [Color(0xFFCFFAFE), Color(0xFFFFFFFF), Color(0xFFBAE6FD)],
    ),
    _Palette(
      background: [Color(0xFFEEF6F9), Color(0xFFE4F0F5), Color(0xFFD9E9F0)],
      blobs: [Color(0x66BAE6FD), Color(0x66A5F3FC), Color(0x66DBEAFE)],
      title: [Color(0xFF0891B2), Color(0xFF1E293B), Color(0xFF2563EB)],
    ),
  ),
  'forest': (
    _Palette(
      background: [Color(0xFF0F2A1E), Color(0xFF07140E), Color(0xFF020604)],
      blobs: [Color(0x1A166534), Color(0x1A3F6212), Color(0x00000000)],
      title: [Color(0xFFD9F99D), Color(0xFFFFFFFF), Color(0xFFA7F3D0)],
    ),
    _Palette(
      background: [Color(0xFFF1F5EC), Color(0xFFE8EFE1), Color(0xFFDEE7D4)],
      blobs: [Color(0x66BBF7D0), Color(0x66D9F99D), Color(0x66ECFCCB)],
      title: [Color(0xFF15803D), Color(0xFF1E293B), Color(0xFFA16207)],
    ),
  ),
  'lavender': (
    _Palette(
      background: [Color(0xFF2A1B45), Color(0xFF120A22), Color(0xFF06030C)],
      blobs: [Color(0x1A6D28D9), Color(0x1AC026D3), Color(0x00000000)],
      title: [Color(0xFFF5D0FE), Color(0xFFFFFFFF), Color(0xFFDDD6FE)],
    ),
    _Palette(
      background: [Color(0xFFF6F1FA), Color(0xFFEFE7F6), Color(0xFFE7DCF1)],
      blobs: [Color(0x66E9D5FF), Color(0x66F5D0FE), Color(0x66EDE9FE)],
      title: [Color(0xFF9333EA), Color(0xFF1E293B), Color(0xFFC026D3)],
    ),
  ),
  'aurora': (
    _Palette(
      background: [Color(0xFF0B2E2E), Color(0xFF071A1C), Color(0xFF020708)],
      blobs: [Color(0x1A10B981), Color(0x1A8B5CF6), Color(0x0A22D3EE)],
      title: [Color(0xFFA7F3D0), Color(0xFFFFFFFF), Color(0xFFDDD6FE)],
    ),
    _Palette(
      background: [Color(0xFFEDF8F5), Color(0xFFE3F3EF), Color(0xFFD8ECE8)],
      blobs: [Color(0x66A7F3D0), Color(0x66DDD6FE), Color(0x66A5F3FC)],
      title: [Color(0xFF059669), Color(0xFF1E293B), Color(0xFF7C3AED)],
    ),
  ),
  'desert': (
    _Palette(
      background: [Color(0xFF3A2414), Color(0xFF1C120A), Color(0xFF080503)],
      blobs: [Color(0x1AB45309), Color(0x1AEAB308), Color(0x00000000)],
      title: [Color(0xFFFDE68A), Color(0xFFFFFFFF), Color(0xFFFED7AA)],
    ),
    _Palette(
      background: [Color(0xFFF8F1E6), Color(0xFFF3E8D8), Color(0xFFEDDDC7)],
      blobs: [Color(0x66FDE68A), Color(0x66FED7AA), Color(0x66FEF3C7)],
      title: [Color(0xFFB45309), Color(0xFF1E293B), Color(0xFFA16207)],
    ),
  ),
  'glacier': (
    _Palette(
      background: [Color(0xFF1B2E44), Color(0xFF0D1826), Color(0xFF04080D)],
      blobs: [Color(0x1A93C5FD), Color(0x1AE0F2FE), Color(0x0A67E8F9)],
      title: [Color(0xFFE0F2FE), Color(0xFFFFFFFF), Color(0xFFBFDBFE)],
    ),
    _Palette(
      background: [Color(0xFFF1F7FC), Color(0xFFE7F1F9), Color(0xFFDCEAF5)],
      blobs: [Color(0x66E0F2FE), Color(0x66BFDBFE), Color(0x66F0F9FF)],
      title: [Color(0xFF0369A1), Color(0xFF1E293B), Color(0xFF1D4ED8)],
    ),
  ),
  'nebula': (
    _Palette(
      background: [Color(0xFF341340), Color(0xFF170A26), Color(0xFF07030D)],
      blobs: [Color(0x1ADB2777), Color(0x1A4F46E5), Color(0x0AF0ABFC)],
      title: [Color(0xFFFBCFE8), Color(0xFFFFFFFF), Color(0xFFC7D2FE)],
    ),
    _Palette(
      background: [Color(0xFFF9F0F7), Color(0xFFF2E6F2), Color(0xFFE9DCEC)],
      blobs: [Color(0x66FBCFE8), Color(0x66C7D2FE), Color(0x66F5D0FE)],
      title: [Color(0xFFDB2777), Color(0xFF1E293B), Color(0xFF4F46E5)],
    ),
  ),
  'coral': (
    _Palette(
      background: [Color(0xFF3B1A22), Color(0xFF1C0D12), Color(0xFF080406)],
      blobs: [Color(0x1AFB7185), Color(0x1A14B8A6), Color(0x0AFDA4AF)],
      title: [Color(0xFFFECDD3), Color(0xFFFFFFFF), Color(0xFF99F6E4)],
    ),
    _Palette(
      background: [Color(0xFFFBF0EF), Color(0xFFF6E5E4), Color(0xFFEFDAD9)],
      blobs: [Color(0x66FECDD3), Color(0x6699F6E4), Color(0x66FFE4E6)],
      title: [Color(0xFFE11D48), Color(0xFF1E293B), Color(0xFF0D9488)],
    ),
  ),
  'midnight': (
    _Palette(
      background: [Color(0xFF0F1424), Color(0xFF070A12), Color(0xFF000000)],
      blobs: [Color(0x0F6366F1), Color(0x0F0EA5E9), Color(0x00000000)],
      title: [Color(0xFFE2E8F0), Color(0xFFFFFFFF), Color(0xFFCBD5E1)],
    ),
    _Palette(
      background: [Color(0xFFEEF0F5), Color(0xFFE4E7EF), Color(0xFFD9DDE8)],
      blobs: [Color(0x66CBD5E1), Color(0x66C7D2FE), Color(0x66E2E8F0)],
      title: [Color(0xFF334155), Color(0xFF0F172A), Color(0xFF475569)],
    ),
  ),
};

/// The design colours for [dark] / light with the shop background
/// [themeId] and the symbol colours [starColor] / [moonColor] (colour ids,
/// `color.<hex>`) applied. Unknown ids give the design's own look.
AppColors themedColors(
  String themeId, {
  required bool dark,
  String? starColor,
  String? moonColor,
}) {
  final base = dark ? AppColors.dark : AppColors.light;
  final pair = _themes[themeId];
  final p = pair == null ? null : (dark ? pair.$1 : pair.$2);
  final star = symbolColor(starColor, dark: dark) ?? base.star;
  final moon = symbolColor(moonColor, dark: dark) ?? base.moon;
  if (p == null && star == base.star && moon == base.moon) return base;
  final symbolsChanged = star != base.star || moon != base.moon;
  return base.withPalette(
    backgroundGradient: p?.background ?? base.backgroundGradient,
    blobs: p?.blobs ?? base.blobs,
    titleGradient: p?.title ?? base.titleGradient,
    star: star,
    moon: moon,
    // The hint glows follow the symbol colours.
    hintFill: symbolsChanged
        ? star.withValues(alpha: dark ? 0.2 : 0.18)
        : base.hintFill,
    hintRing: symbolsChanged
        ? star.withValues(alpha: dark ? 0.7 : 0.6)
        : base.hintRing,
    reasonRing: symbolsChanged ? moon.withValues(alpha: 0.6) : base.reasonRing,
  );
}

/// The design's own symbol colours: its dark-mode star and moon are the
/// two default shop colours, and light mode has deeper versions of them.
const _lightDefaults = {
  'color.f2c94c': Color(0xFFF59E0B),
  'color.b692f6': Color(0xFF6366F1),
};

/// The colour of the shop colour [id] (`color.<hex>`) for [dark] / light
/// mode, or `null` for an unknown id. On the light background pale colours
/// are deepened so the symbols stay easy to see.
Color? symbolColor(String? id, {required bool dark}) {
  if (id == null || !id.startsWith('color.')) return null;
  final rgb = int.tryParse(id.substring(6), radix: 16);
  if (rgb == null) return null;
  final color = Color(0xFF000000 | rgb);
  if (dark) return color;
  final known = _lightDefaults[id];
  if (known != null) return known;
  final hsl = HSLColor.fromColor(color);
  return hsl.lightness <= 0.5 ? color : hsl.withLightness(0.5).toColor();
}
