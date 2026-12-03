import 'package:material_ui/material_ui.dart';

/// Every colour of the Celestial Grid design, in a light and a dark variant.
///
/// Values come from the Figma Make design (`design/figma-make`), where they
/// are Tailwind classes such as `text-cyan-600 dark:text-cyan-100`. Widgets
/// read them with `context.colors`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.backgroundGradient,
    required this.blobs,
    required this.text,
    required this.textStrong,
    required this.textMuted,
    required this.titleGradient,
    required this.subtitle,
    required this.glassFill,
    required this.glassBorder,
    required this.glassShadow,
    required this.boardFill,
    required this.boardBorder,
    required this.boardShadows,
    required this.gridLine,
    required this.lockedCell,
    required this.filledCellShade,
    required this.star,
    required this.moon,
    required this.errorFill,
    required this.errorRing,
    required this.hintFill,
    required this.hintRing,
    required this.reasonRing,
    required this.markFill,
    required this.markBorder,
    required this.markText,
    required this.markOkFill,
    required this.markOkBorder,
    required this.markOkText,
    required this.markBadFill,
    required this.markBadBorder,
    required this.markBadText,
    required this.cyan,
    required this.purple,
    required this.amber,
    required this.emerald,
    required this.rose,
    required this.cyanBorder,
    required this.roseBorder,
    required this.overlay,
  });

  /// Page background: radial gradient from the top centre.
  final List<Color> backgroundGradient;

  /// Soft blurred colour blobs drawn over the background.
  final List<Color> blobs;

  final Color text;
  final Color textStrong;
  final Color textMuted;

  /// Left-to-right gradient of the big title.
  final List<Color> titleGradient;
  final Color subtitle;

  final Color glassFill;
  final Color glassBorder;
  final Color glassShadow;

  final Color boardFill;
  final Color boardBorder;
  final List<BoxShadow> boardShadows;
  final Color gridLine;
  final Color lockedCell;

  /// Very light inner shade of a cell the player has filled.
  final Color filledCellShade;

  final Color star;
  final Color moon;

  final Color errorFill;
  final Color errorRing;
  final Color hintFill;
  final Color hintRing;

  /// Frame of the cells a hint's explanation relies on.
  final Color reasonRing;

  final Color markFill;
  final Color markBorder;
  final Color markText;
  final Color markOkFill;
  final Color markOkBorder;
  final Color markOkText;
  final Color markBadFill;
  final Color markBadBorder;
  final Color markBadText;

  /// Accents: time (cyan), moves (purple), level (amber), success, danger.
  final Color cyan;
  final Color purple;
  final Color amber;
  final Color emerald;
  final Color rose;
  final Color cyanBorder;
  final Color roseBorder;

  /// Veil behind dialogs and the win panel.
  final Color overlay;

  static const light = AppColors(
    backgroundGradient: [
      Color(0xFFF7F4ED),
      Color(0xFFF2EEE6),
      Color(0xFFECE7DC),
    ],
    blobs: [Color(0x66E5DDC9), Color(0x73D9DCE6), Color(0x66EFE6D2)],
    text: Color(0xFF334155),
    textStrong: Color(0xFF1E293B),
    textMuted: Color(0xFF64748B),
    titleGradient: [Color(0xFF0891B2), Color(0xFF1E293B), Color(0xFF9333EA)],
    subtitle: Color(0xB36366F1),
    glassFill: Color(0x66FFFFFF),
    glassBorder: Color(0x99FFFFFF),
    glassShadow: Color(0x0D000000),
    boardFill: Color(0xF2FFFFFF),
    boardBorder: Color(0xFFFFFFFF),
    boardShadows: [
      BoxShadow(color: Color(0x0A1F2937), blurRadius: 2, offset: Offset(0, 1)),
      BoxShadow(color: Color(0x1A1F2937), blurRadius: 24, offset: Offset(0, 8)),
    ],
    gridLine: Color(0xB394A3B8),
    lockedCell: Color(0xB3F1F5F9),
    filledCellShade: Color(0x0A1F2937),
    star: Color(0xFFF59E0B),
    moon: Color(0xFF6366F1),
    errorFill: Color(0xFFFFF1F2),
    errorRing: Color(0x8CB23A48),
    hintFill: Color(0xFFFEF3C7),
    hintRing: Color(0x99F59E0B),
    reasonRing: Color(0x998B5CF6),
    markFill: Color(0xFFFFFFFF),
    markBorder: Color(0xFF94A3B8),
    markText: Color(0xFF334155),
    markOkFill: Color(0xFFECFDF5),
    markOkBorder: Color(0xFF10B981),
    markOkText: Color(0xFF047857),
    markBadFill: Color(0xFFFFF1F2),
    markBadBorder: Color(0xFFF43F5E),
    markBadText: Color(0xFFBE123C),
    cyan: Color(0xFF0891B2),
    purple: Color(0xFF9333EA),
    amber: Color(0xFFD97706),
    emerald: Color(0xFF059669),
    rose: Color(0xFFE11D48),
    cyanBorder: Color(0xFFA5F3FC),
    roseBorder: Color(0xFFFECDD3),
    overlay: Color(0x99FFFFFF),
  );

  static const dark = AppColors(
    backgroundGradient: [
      Color(0xFF17153B),
      Color(0xFF080A1A),
      Color(0xFF030408),
    ],
    blobs: [Color(0x1A312E81), Color(0x1A164E63), Color(0x00000000)],
    text: Color(0xFFE2E8F0),
    textStrong: Color(0xE6FFFFFF),
    textMuted: Color(0xFF94A3B8),
    titleGradient: [Color(0xFFCFFAFE), Color(0xFFFFFFFF), Color(0xFFE9D5FF)],
    subtitle: Color(0xB3A5B4FC),
    glassFill: Color(0x05FFFFFF),
    glassBorder: Color(0x0DFFFFFF),
    glassShadow: Color(0x66000000),
    boardFill: Color(0x990B0D1C),
    boardBorder: Color(0x14FFFFFF),
    boardShadows: [BoxShadow(color: Color(0x80000000), blurRadius: 40)],
    gridLine: Color(0x99334155),
    lockedCell: Color(0x05FFFFFF),
    filledCellShade: Color(0x4D000000),
    star: Color(0xFFF2C94C),
    moon: Color(0xFFB692F6),
    errorFill: Color(0x4D450A0A),
    errorRing: Color(0x8CEF4444),
    hintFill: Color(0x33F2C94C),
    hintRing: Color(0xB3F2C94C),
    reasonRing: Color(0x99B692F6),
    markFill: Color(0xFF111322),
    markBorder: Color(0x1AFFFFFF),
    markText: Color(0x4DFFFFFF),
    markOkFill: Color(0xCC022C22),
    markOkBorder: Color(0x8010B981),
    markOkText: Color(0xFF34D399),
    markBadFill: Color(0xE6450A0A),
    markBadBorder: Color(0xCCEF4444),
    markBadText: Color(0xFFF87171),
    cyan: Color(0xFFCFFAFE),
    purple: Color(0xFFE9D5FF),
    amber: Color(0xE6FEF3C7),
    emerald: Color(0xFF34D399),
    rose: Color(0xFFFB7185),
    cyanBorder: Color(0x3306B6D4),
    roseBorder: Color(0x33F43F5E),
    overlay: Color(0x99030408),
  );

  /// A copy with a shop colour theme applied: background, title and
  /// symbol colours (and the hint glows derived from them). Everything else
  /// keeps the light / dark design colours.
  AppColors withPalette({
    required List<Color> backgroundGradient,
    required List<Color> blobs,
    required List<Color> titleGradient,
    required Color star,
    required Color moon,
    required Color hintFill,
    required Color hintRing,
    required Color reasonRing,
  }) => AppColors(
    backgroundGradient: backgroundGradient,
    blobs: blobs,
    text: text,
    textStrong: textStrong,
    textMuted: textMuted,
    titleGradient: titleGradient,
    subtitle: subtitle,
    glassFill: glassFill,
    glassBorder: glassBorder,
    glassShadow: glassShadow,
    boardFill: boardFill,
    boardBorder: boardBorder,
    boardShadows: boardShadows,
    gridLine: gridLine,
    lockedCell: lockedCell,
    filledCellShade: filledCellShade,
    star: star,
    moon: moon,
    errorFill: errorFill,
    errorRing: errorRing,
    hintFill: hintFill,
    hintRing: hintRing,
    reasonRing: reasonRing,
    markFill: markFill,
    markBorder: markBorder,
    markText: markText,
    markOkFill: markOkFill,
    markOkBorder: markOkBorder,
    markOkText: markOkText,
    markBadFill: markBadFill,
    markBadBorder: markBadBorder,
    markBadText: markBadText,
    cyan: cyan,
    purple: purple,
    amber: amber,
    emerald: emerald,
    rose: rose,
    cyanBorder: cyanBorder,
    roseBorder: roseBorder,
    overlay: overlay,
  );

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(AppColors? other, double t) =>
      other == null || t < 0.5 ? this : other;
}

/// Shortcut: `context.colors.star`. Falls back to the light colours when
/// the theme has no [AppColors] (e.g. a bare `MaterialApp` in tests).
extension AppColorsContext on BuildContext {
  AppColors get colors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.light;
}
