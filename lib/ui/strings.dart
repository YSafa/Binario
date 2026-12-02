/// All player-facing text, kept in one place (Turkish for the first release)
/// so it can be translated later without hunting through widgets.
abstract final class Strings {
  static const appTitle = 'Binario';
  static const play = 'Oyna';
  static const continueGame = 'Devam et';
  static const howToPlay = 'Nasıl oynanır?';
  static const ok = 'Tamam';

  static String level(int n) => 'Bölüm $n';
  static String playLevel(int n) => 'Oyna · Bölüm $n';

  static const hardLevel = 'Zor bölüm!';
  static const hardLevelBody =
      'Bu bölümde bir satırı veya sütunu bütün olarak düşünmen gerekecek.';

  static const winTitle = 'Tebrikler!';
  static String winBody(int n) => 'Bölüm $n tamamlandı.';
  static const nextLevel = 'Sonraki bölüm';
  static String winTime(Duration d) => 'Süre: ${duration(d)}';
  static String winHints(int n) => n == 0 ? 'İpucusuz!' : 'Kullanılan ipucu: $n';

  static const hint = 'İpucu';
  static const hintTitle = 'İpucu';
  static const hintMistakeTitle = 'Bir hata var';
  static const applyHint = 'Yerleştir';
  static const clearCell = 'Temizle';
  static const close = 'Kapat';
  static const undo = 'Geri al';

  static const statsTitle = 'İstatistikler';
  static const statSolved = 'Çözülen';
  static const statBest = 'En iyi süre';
  static const statAverage = 'Ortalama';
  static const statNoHints = 'İpucusuz';

  static const rules = [
    'Her hücreye bir yıldız ya da ay koy. Dokundukça boş → yıldız → ay → boş '
        'olarak değişir.',
    'Bir satırda veya sütunda yan yana en fazla iki aynı sembol olabilir.',
    'Her satır ve sütunda 3 yıldız ve 3 ay bulunur.',
    '= ile bağlı hücreler aynı, × ile bağlı hücreler farklı olmalı.',
    'Her bulmaca tahmin yapmadan, sadece mantıkla çözülebilir. Takılırsan '
        'İpucu sana bir sonraki adımı ve nedenini gösterir.',
  ];

  /// `mm:ss`, or `h:mm:ss` from one hour on.
  static String duration(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    final h = d.inHours, m = d.inMinutes % 60, s = d.inSeconds % 60;
    return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
  }
}
