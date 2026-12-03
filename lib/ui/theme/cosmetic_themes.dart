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
