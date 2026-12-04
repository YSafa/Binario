import '../game/economy.dart';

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
  static const shopColors = 'Renkler';
  static const helpers = 'Yardımcılar';

  /// Helper names, as on the game screen's buttons.
  static const helperNames = {
    Helper.hint: 'İpucu',
    Helper.undo: 'Geri al',
    Helper.rewind: 'Hatasız',
  };

  /// What each helper does.
  static const helperDescriptions = {
    Helper.hint:
        'Sıradaki adımı ve nedenini gösterir; tahtada hata varsa önce onu.',
    Helper.undo: 'Son hamleni geri alır.',
    Helper.rewind:
        'Tahtayı son tamamen doğru haline döndürür, sonraki hamleleri geri '
        'alır.',
  };
  static String ownedCount(int n) => 'Sende: $n';
  static const all = 'Tümü';
  static const confirmPurchase = 'Satın alma';
  static String buyHelpers(int count, String name, int price) =>
      'Satın al · $count $name · $price toz';
  static String confirmHelpers(int count, String name, int price) =>
      '$count $name hakkı için $price yıldız tozu ödenecek. Onaylıyor musun?';
  static String helpersBought(int count, String name) =>
      '$count $name hakkı eklendi.';
  static const colorFor = 'Renk:';
  static const forStars = 'Yıldızlar';
  static const forMoons = 'Aylar';
  static const usedOnStars = 'Yıldızlarda';
  static const usedOnMoons = 'Aylarda';
  static String usedOn(String where) => '$where kullanılıyor';
  static String colorTaken({required bool onMoons}) =>
      'Bu renk ${onMoons ? 'aylarda' : 'yıldızlarda'} kullanılıyor. Yıldızlar ve '
      'aylar aynı renkte olamaz.';
  static const inventory = 'Envanter';
  static const inUse = 'Kullanılıyor';
  static const owned = 'Sahipsin';
  static const use = 'Kullan';
  static String buyFor(int price) => 'Satın al · $price yıldız tozu';
  static const bought = 'Satın alındı ve kullanılıyor.';
  static String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) => 'Görünüm: $theme · $star ($starColor) · $moon ($moonColor)';

  /// Background theme names by id (see `game/cosmetics.dart`).
  static const themeNames = {
    'night': 'Gece',
    'sunset': 'Gün batımı',
    'ocean': 'Okyanus',
    'forest': 'Orman',
    'lavender': 'Lavanta',
    'aurora': 'Kuzey ışıkları',
    'desert': 'Çöl',
    'glacier': 'Buzul',
    'nebula': 'Galaksi',
    'coral': 'Resif',
    'midnight': 'Gece yarısı',
  };

  /// Star and moon shape names by id (shapes from the Figma design, whose
  /// English names became the ids).
  static const shapeNames = {
    'star.solar': 'Güneş',
    'star.nova': 'Işıltı',
    'star.polar': 'Kutup',
    'star.vega': 'Çoban',
    'star.halo': 'Hale',
    'star.aurora': 'Tan',
    'star.comet': 'Kuyruklu',
    'star.zenith': 'Doruk',
    'star.ember': 'Kor',
    'star.astra': 'Gökçe',
    'star.lyra': 'Lir',
    'star.sirius': 'Akyıldız',
    'star.dawn': 'Şafak',
    'star.pulse': 'Nabız',
    'star.prism': 'Prizma',
    'star.cosmos': 'Evren',
    'star.flare': 'Alev',
    'star.arctic': 'Ayaz',
    'star.lotus': 'Nilüfer',
    'star.ion': 'İyon',
    'star.crown': 'Taç',
    'star.echo': 'Yankı',
    'star.orbit': 'Yörünge',
    'star.radiant': 'Parıltı',
    'star.solstice': 'Gündönümü',
    'star.mirage': 'Serap',
    'star.nebula': 'Bulutsu',
    'star.photon': 'Foton',
    'star.celeste': 'Gök',
    'star.equinox': 'Ekinoks',
    'star.lumen': 'Işık',
    'star.quasar': 'Kuasar',
    'moon.luna': 'Hilal',
    'moon.dusk': 'Alacakaranlık',
    'moon.eclipse': 'Tutulma',
    'moon.tide': 'Gelgit',
    'moon.selene': 'Dolunay',
    'moon.noctis': 'Karanlık',
    'moon.crescent': 'Krater',
    'moon.velvet': 'Kadife',
    'moon.indigo': 'Gece mavisi',
    'moon.twilight': 'Akşam',
    'moon.dream': 'Düş',
    'moon.misty': 'Sisli',
    'moon.opal': 'Opal',
    'moon.bluehour': 'Mavi saat',
    'moon.iris': 'Süsen',
    'moon.astral': 'Yıldızlı',
    'moon.rosemoon': 'Gülay',
    'moon.coral': 'Mercan',
    'moon.blush': 'Kızıl',
    'moon.amethyst': 'Mor taş',
    'moon.lavender': 'Ebru',
    'moon.marine': 'Derya',
    'moon.lagoon': 'Koy',
    'moon.mint': 'Ferah',
    'moon.jade': 'Yeşim',
    'moon.pearl': 'İnci',
    'moon.frost': 'Kırağı',
    'moon.silver': 'Gümüş',
    'moon.cloud': 'Pamuk',
    'moon.moonstone': 'Aytaşı',
    'moon.horizon': 'Ufuk',
    'moon.aether': 'Esir',
  };

  /// Symbol colour names by id.
  static const colorNames = {
    'color.f2c94c': 'Altın',
    'color.b692f6': 'Mor',
    'color.fde047': 'Limon',
    'color.fbbf24': 'Ayçiçeği',
    'color.f59e0b': 'Kehribar',
    'color.d97706': 'Bal',
    'color.fdba74': 'Şeftali',
    'color.fb923c': 'Mandalina',
    'color.f97316': 'Turuncu',
    'color.ff8a5b': 'Somon',
    'color.fb7185': 'Gül',
    'color.fda4af': 'Pudra',
    'color.f472b6': 'Pembe',
    'color.f0abfc': 'Orkide',
    'color.e879f9': 'Fuşya',
    'color.d8b4fe': 'Leylak',
    'color.c084fc': 'Ametist',
    'color.a78bfa': 'Menekşe',
    'color.8b5cf6': 'Üzüm',
    'color.a5b4fc': 'Bulut',
    'color.818cf8': 'Çivit',
    'color.7c83fd': 'İris',
    'color.6366f1': 'İndigo',
    'color.93c5fd': 'Buz mavisi',
    'color.60a5fa': 'Gök mavisi',
    'color.38bdf8': 'Deniz',
    'color.0ea5e9': 'Safir',
    'color.67e8f9': 'Akuamarin',
    'color.22d3ee': 'Turkuaz',
    'color.5eead4': 'Su yeşili',
    'color.2dd4bf': 'Lagün',
    'color.14b8a6': 'Deniz yeşili',
    'color.6ee7b7': 'Nane',
    'color.86efac': 'Filiz',
    'color.a3e635': 'Misket',
    'color.bef264': 'Fıstık',
    'color.d9f99d': 'Çay yeşili',
  };

  /// The name of a shop item.
  static String cosmeticName(String id) =>
      themeNames[id] ?? shapeNames[id] ?? colorNames[id] ?? id;

  static const watchAdDouble = '2x yıldız tozu · Reklam izle';
  static String dustAdOffer(int dust) => 'Reklam izle +$dust';
  static String dustEarned(int dust) => '+$dust yıldız tozu kazandın.';
  static String rewardDoubled(int dust) =>
      'Ödül ikiye katlandı: +$dust yıldız tozu.';
  static const adUnavailable =
      'Şu an reklam yüklenemedi. Biraz sonra tekrar dene.';
  static const privacyOptions = 'Gizlilik seçenekleri';
  static const notEnoughDust = 'Yeterli yıldız tozun yok. Bölüm çözerek '
      'kazanabilirsin.';
  static const noMistakes = 'Hata yok, tahtan doğru gidiyor.';
  static const alreadyChecked =
      'Bu tahtayı zaten kontrol ettin. Önce yeni bir hamle yap.';
  static String dustBalance(int dust, int hintTokens, int undoTokens) =>
      '$dust yıldız tozu · $hintTokens ipucu hakkı · $undoTokens geri al hakkı';
  static String rewardTokens(int hints, int undos) =>
      '+$hints ipucu hakkı, +$undos geri al hakkı';


  static const settings = 'Ayarlar';
  static const sfxVolume = 'Efekt sesi';
  static const darkTheme = 'Karanlık tema';
  static const vibration = 'Titreşim';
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
        'Takıldığında İpucu yardım eder: aşağıdaki İpucu düğmesine bas.',
    'lineFull': 'Her satırda ve sütunda 3 yıldız ve 3 ay bulunur. Bu satıra '
        'yanlışlıkla dördüncü bir ay konmuş. Geri al son hamleni geri alır: '
        'Geri al düğmesine bas.',
    'constraint': '= ile bağlı hücreler aynı, × ile bağlı hücreler farklı '
        'olur. Son iki hamlende hata var. Hatasız, tahtayı son tamamen doğru '
        'haline döndürür: Hatasız düğmesine bas.',
    'finish': 'Her bulmaca tahmin yapmadan, sadece mantıkla çözülür. '
        'İpucu, Geri al ve Hatasız her bölümde yanında. Keyifli oyunlar!',
  };

  /// A lesson's text once its helper was pressed.
  static const tutorialAfterHelper = {
    'pair': 'İpucu sıradaki adımı ve nedenini gösterir: işaretli iki ayın '
        'yanına üçüncü bir ay gelemez. Parlayan hücreye yıldız koy.',
    'lineFull': 'Ay geri alındı. Satırda zaten 3 ay var; son hücreye ne '
        'gelmeli?',
    'constraint': 'Hatalı hamleler geri alındı. Komşu hücre ay ve aralarında '
        '= var; parlayan hücreye ne gelmeli?',
  };

  static const helpersAndRewards = 'Yardımcılar ve ödüller';

  /// The helper and reward rules, from the numbers in `game/economy.dart`.
  static List<String> get helperRules => [
    'Her bölümde ${Economy.freeHintsPerLevel} ücretsiz ipucu ve '
        '${Economy.freeUndosPerLevel} ücretsiz geri al hakkın var.',
    'Her ${Economy.milestoneEvery}. bölümü ilk kez çözünce '
        '+${Economy.milestoneHintTokens} ipucu ve '
        '+${Economy.milestoneUndoTokens} geri al hakkı kazanırsın.',
    'Ücretsiz hakların ve kazandığın haklar bitince yardımcılar yıldız '
        'tozuyla ödenir: ipucu ${Economy.hintPrice}, geri al '
        '${Economy.undoPrice}, Hatasız ${Economy.rewindPrice} toz. Mağazadaki '
        'Yardımcılar sekmesinden önceden de alabilirsin.',
    'Hatasız aynı tahtayı iki kez kontrol etmez; tekrar kullanmak için önce '
        'yeni bir hamle yap.',
    'Yeni bir bölümü ilk kez çözünce ${Economy.solveReward} yıldız tozu, '
        'ipucusuz çözersen +${Economy.noHintBonus} daha kazanırsın. Meydan '
        'okuma bölümlerinde ödül ${Economy.challengeMultiplier} katıdır.',
  ];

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

  /// Turkish-aware upper case (`i` -> `İ`, `ı` -> `I`), for the design's
  /// all-caps labels.
  static String upper(String s) =>
      s.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase();
}
