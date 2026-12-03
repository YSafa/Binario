/// All player-facing text, kept in one place (Turkish, except the game's
/// name) so it can be translated later without hunting through widgets.
abstract final class Strings {
  static const appTitle = 'Celestial Grid';
  static const subtitle = 'Yıldızlar ve aylarla bir mantık bulmacası';
  static const play = 'Oyna';
  static const continueGame = 'Devam et';
  static const howToPlay = 'Nasıl oynanır?';
  static const ok = 'Tamam';
  static const back = 'Geri';

  static String level(int n) => 'Bölüm $n';
  static String playLevel(int n) => 'Oyna · Bölüm $n';
  static String continueLevel(int n) => 'Devam et · Bölüm $n';

  static const levels = 'Bölümler';
  static const levelNotSolved = 'Henüz çözülmedi';
  static const levelNoRecord =
      'Bu bölümün rekoru yok. Bir daha çözünce burada görünecek.';
  static const recordTime = 'En iyi süre';
  static const recordMoves = 'En az hamle';
  static const recordNoHints = 'İpucusuz';
  static const yes = 'Evet';
  static const no = 'Hayır';
  static const cancel = 'Vazgeç';
  static const abandonTitle = 'Yarım bölüm';
  static String abandonBody(int unfinished, int next) =>
      'Bölüm $unfinished yarım kaldı. Onu bırakıp Bölüm $next açılsın mı? '
      'Yarım bölümdeki ilerleme silinir.';

  static const challenge = 'Meydan okuma ✦';
  static const challengeBody =
      'Bu bölüm biraz daha düşündürecek: bir satırı ya da sütunu bütün '
      'olarak düşünmen gerekebilir.';

  static const time = 'Süre';
  static const moves = 'Hamle';
  static const levelLabel = 'Bölüm';
  static const hints = 'İpucu';

  static const winTitle = 'Bulmaca çözüldü';
  static const nextLevel = 'Sonraki bölüm';
  static const mainMenu = 'Ana menü';

  static const hint = 'İpucu';
  static const hintTitle = 'İpucu';
  static const hintMistakeTitle = 'Bir hata var';
  static const applyHint = 'Yerleştir';
  static const clearCell = 'Temizle';
  static const close = 'Kapat';
  static const undo = 'Geri al';
  static const restart = 'Baştan';
  static const rewind = 'Hatasız';

  static const dust = 'Yıldız tozu';
  static const token = 'Hak';
  static const free = 'Ücretsiz';

  static const shop = 'Mağaza';
  static const shopThemes = 'Temalar';
  static const shopStars = 'Yıldızlar';
  static const shopMoons = 'Aylar';
  static const inventory = 'Envanter';
  static const inUse = 'Kullanılıyor';
  static const owned = 'Sahipsin';
  static const use = 'Kullan';
  static String buyFor(int price) => 'Satın al · $price yıldız tozu';
  static const bought = 'Satın alındı ve kullanılıyor.';
  static String appearance(String theme, String star, String moon) =>
      'Görünüm: $theme · $star · $moon';

  /// Shop item names by id (see `game/cosmetics.dart`).
  static const cosmeticNames = {
    'night': 'Gece',
    'sunset': 'Gün batımı',
    'ocean': 'Okyanus',
    'forest': 'Orman',
    'lavender': 'Lavanta',
    'star.classic': 'Klasik yıldız',
    'star.sparkle': 'Parıltı',
    'star.crystal': 'Kristal',
    'star.neon': 'Neon yıldız',
    'moon.classic': 'Klasik ay',
    'moon.thin': 'İnce hilal',
    'moon.full': 'Dolunay',
    'moon.neon': 'Neon ay',
  };

  static String cosmeticName(String id) => cosmeticNames[id] ?? id;
  static const watchAdDouble = '2x yıldız tozu · Reklam izle';
  static const adsSoon = 'Reklamlar yakında geliyor.';
  static const notEnoughDust = 'Yeterli yıldız tozun yok. Bölüm çözerek '
      'kazanabilirsin.';
  static const noMistakes = 'Hata yok, tahtan doğru gidiyor.';
  static String dustBalance(int dust, int hintTokens, int undoTokens) =>
      '$dust yıldız tozu · $hintTokens ipucu hakkı · $undoTokens geri al hakkı';
  static String rewardTokens(int hints, int undos) =>
      '+$hints ipucu hakkı, +$undos geri al hakkı';

  static const leftClick = 'Sol tık';
  static const rightClick = 'Sağ tık';

  static const settings = 'Ayarlar';
  static const sfxVolume = 'Efekt sesi';
  static const darkTheme = 'Karanlık tema';
  static const backToMenu = 'Ana menüye dön';
  static String versionLabel(String v) => '$appTitle · Sürüm $v';

  static const tutorial = 'Öğretici';
  static const openTutorial = 'Öğreticiyi aç';
  static const skip = 'Atla';
  static const start = 'Başla';
  static const tutorialWrong = 'Henüz değil, bir kez daha dokun.';
  static const tutorialWell = 'Harika!';

  static String tutorialProgress(int step, int total) => '$step / $total';

  static const tutorialTitles = {
    'tap': 'Dokun ve yerleştir',
    'pair': 'Yan yana en fazla iki',
    'lineFull': 'Yarısı yıldız, yarısı ay',
    'constraint': '= ve × işaretleri',
    'finish': 'Hazırsın!',
  };

  static const tutorialBodies = {
    'tap': 'Bir hücreye her dokunduğunda boş → yıldız → ay sırasıyla '
        'değişir. Parlayan hücreye bir yıldız koy.',
    'pair': 'Bir satırda ya da sütunda üç aynı sembol yan yana gelemez. '
        'İşaretli iki ayın yanındaki hücreye ne gelmeli?',
    'lineFull': 'Her satırda ve sütunda 3 yıldız ve 3 ay bulunur. Bu satırda '
        'zaten 3 ay var; son hücre ne olmalı?',
    'constraint': '= ile bağlı hücreler aynı, × ile bağlı hücreler farklı '
        'olur. Komşu hücre ay ve aralarında = var.',
    'finish': 'Takılırsan İpucu sana bir sonraki adımı ve nedenini gösterir; '
        'yanlış yaparsan Geri al ile dönebilirsin. Her bulmaca tahmin '
        'yapmadan, sadece mantıkla çözülür. Keyifli oyunlar!',
  };

  static const statsTitle = 'İstatistikler';
  static const statSolved = 'Çözülen';
  static const statBest = 'En iyi süre';
  static const statAverage = 'Ortalama';
  static const statNoHints = 'İpucusuz çözülen';
  static const statLevel = 'Şu anki bölüm';
  static const statTotal = 'Toplam süre';
  static const statHintsUsed = 'Kullanılan ipucu';
  static const statFewestMoves = 'En az hamle';
  static const statAverageMoves = 'Ortalama hamle';

  /// A record value with the level it was set in: `01:48 (B12)`.
  static String withLevel(String value, int? level) =>
      level == null ? value : '$value (B$level)';
  static const newRecord = 'Yeni rekor!';
  static const record = 'Rekor';
  static const statsEmpty =
      'Henüz çözülmüş bölüm yok. İlk bölümü bitirince istatistiklerin '
      'burada görünecek.';

  static const rules = [
    'Her hücreye bir yıldız ya da ay koy. Dokundukça boş → yıldız → ay → boş '
        'olarak değişir (bilgisayarda sağ tık ters yönde döner).',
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

  /// Turkish-aware upper case (`i` -> `İ`, `ı` -> `I`), for the design's
  /// all-caps labels.
  static String upper(String s) =>
      s.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase();
}
