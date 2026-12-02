/// All player-facing text, kept in one place (Turkish for the first release)
/// so it can be translated later without hunting through widgets.
abstract final class Strings {
  static const appTitle = 'Binario';
  static const play = 'Oyna';

  static String level(int n) => 'Bölüm $n';

  static const winTitle = 'Tebrikler!';
  static String winBody(int n) => 'Bölüm $n tamamlandı.';
  static const nextLevel = 'Sonraki bölüm';

  static const hint = 'İpucu';
  static const hintTitle = 'İpucu';
  static const hintMistakeTitle = 'Bir hata var';
  static const applyHint = 'Yerleştir';
  static const clearCell = 'Temizle';
  static const close = 'Kapat';
}
