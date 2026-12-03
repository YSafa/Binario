import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// The colours of one shop theme in one brightness.
class _Palette {
  const _Palette({
    required this.background,
    required this.blobs,
    required this.title,
    required this.star,
    required this.moon,
  });

  final List<Color> background;
  final List<Color> blobs;
  final List<Color> title;
  final Color star;
  final Color moon;
}

/// Shop themes by id (see `game/cosmetics.dart`): (dark, light) palettes.
/// "night" is the design's own look and has no entry.
const _themes = <String, (_Palette, _Palette)>{
  'sunset': (
    _Palette(
      background: [Color(0xFF3B1530), Color(0xFF1A0A14), Color(0xFF080305)],
      blobs: [Color(0x1A9D174D), Color(0x1AF97316), Color(0x00000000)],
      title: [Color(0xFFFFE4E6), Color(0xFFFFFFFF), Color(0xFFFED7AA)],
      star: Color(0xFFFFB86B),
      moon: Color(0xFFF472B6),
    ),
    _Palette(
      background: [Color(0xFFF7EDE8), Color(0xFFF5E6E0), Color(0xFFF0DCD4)],
      blobs: [Color(0x66FBCFE8), Color(0x66FED7AA), Color(0x66FFE4E6)],
      title: [Color(0xFFEA580C), Color(0xFF1E293B), Color(0xFFDB2777)],
      star: Color(0xFFEA580C),
      moon: Color(0xFFDB2777),
    ),
  ),
  'ocean': (
    _Palette(
      background: [Color(0xFF0C2340), Color(0xFF06121F), Color(0xFF02060B)],
      blobs: [Color(0x1A0E7490), Color(0x1A1E3A8A), Color(0x00000000)],
      title: [Color(0xFFCFFAFE), Color(0xFFFFFFFF), Color(0xFFBAE6FD)],
      star: Color(0xFF67E8F9),
      moon: Color(0xFF60A5FA),
    ),
    _Palette(
      background: [Color(0xFFEEF6F9), Color(0xFFE4F0F5), Color(0xFFD9E9F0)],
      blobs: [Color(0x66BAE6FD), Color(0x66A5F3FC), Color(0x66DBEAFE)],
      title: [Color(0xFF0891B2), Color(0xFF1E293B), Color(0xFF2563EB)],
      star: Color(0xFF0891B2),
      moon: Color(0xFF2563EB),
    ),
  ),
  'forest': (
    _Palette(
      background: [Color(0xFF0F2A1E), Color(0xFF07140E), Color(0xFF020604)],
      blobs: [Color(0x1A166534), Color(0x1A3F6212), Color(0x00000000)],
      title: [Color(0xFFD9F99D), Color(0xFFFFFFFF), Color(0xFFA7F3D0)],
      star: Color(0xFFFDE047),
      moon: Color(0xFF6EE7B7),
    ),
    _Palette(
      background: [Color(0xFFF1F5EC), Color(0xFFE8EFE1), Color(0xFFDEE7D4)],
      blobs: [Color(0x66BBF7D0), Color(0x66D9F99D), Color(0x66ECFCCB)],
      title: [Color(0xFF15803D), Color(0xFF1E293B), Color(0xFFA16207)],
      star: Color(0xFFCA8A04),
      moon: Color(0xFF059669),
    ),
  ),
  'lavender': (
    _Palette(
      background: [Color(0xFF2A1B45), Color(0xFF120A22), Color(0xFF06030C)],
      blobs: [Color(0x1A6D28D9), Color(0x1AC026D3), Color(0x00000000)],
      title: [Color(0xFFF5D0FE), Color(0xFFFFFFFF), Color(0xFFDDD6FE)],
      star: Color(0xFFF0ABFC),
      moon: Color(0xFFA78BFA),
    ),
    _Palette(
      background: [Color(0xFFF6F1FA), Color(0xFFEFE7F6), Color(0xFFE7DCF1)],
      blobs: [Color(0x66E9D5FF), Color(0x66F5D0FE), Color(0x66EDE9FE)],
      title: [Color(0xFF9333EA), Color(0xFF1E293B), Color(0xFFC026D3)],
      star: Color(0xFFC026D3),
      moon: Color(0xFF7C3AED),
    ),
  ),
};

/// The design colours for [dark] / light with the shop theme [themeId]
/// applied. Unknown ids and "night" give the plain design colours.
AppColors themedColors(String themeId, {required bool dark}) {
  final base = dark ? AppColors.dark : AppColors.light;
  final pair = _themes[themeId];
  if (pair == null) return base;
  final p = dark ? pair.$1 : pair.$2;
  return base.withPalette(
    backgroundGradient: p.background,
    blobs: p.blobs,
    titleGradient: p.title,
    star: p.star,
    moon: p.moon,
    hintFill: p.star.withValues(alpha: dark ? 0.2 : 0.18),
    hintRing: p.star.withValues(alpha: dark ? 0.7 : 0.6),
    reasonRing: p.moon.withValues(alpha: 0.6),
  );
}
