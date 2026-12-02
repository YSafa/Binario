import 'package:material_ui/material_ui.dart';

/// Colours used across the game, in one place so the look can be tuned
/// without touching widget code.
abstract final class Palette {
  static const star = Color(0xFFF5A623);
  static const starRim = Color(0xFFE08A00);
  static const moon = Color(0xFF4A6CF7);
  static const moonRim = Color(0xFF2F4FD6);

  static const background = Color(0xFFFFF8EE);
  static const boardBackground = Color(0xFFFFFFFF);
  static const gridLine = Color(0xFFDDDDE3);
  static const lockedCell = Color(0xFFEEEEF2);
  static const markBackground = Color(0xFFFFFFFF);
  static const markText = Color(0xFF55555F);

  static const error = Color(0xFFE5484D);
  static const errorFill = Color(0x33E5484D);
  static const hint = Color(0xFF30A46C);
  static const hintFill = Color(0x3330A46C);
  static const hintReason = Color(0xFF8E4EC6);

  static const seed = Color(0xFFF5A623);
}
