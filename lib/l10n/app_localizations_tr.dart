// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get subtitle => 'Yıldızlar ve aylarla bir mantık bulmacası';

  @override
  String get play => 'Oyna';

  @override
  String get continueGame => 'Devam et';

  @override
  String get howToPlay => 'Nasıl oynanır?';

  @override
  String get ok => 'Tamam';

  @override
  String get back => 'Geri';

  @override
  String level(int n) {
    return 'Bölüm $n';
  }

  @override
  String playLevel(int n) {
    return 'Oyna · Bölüm $n';
  }

  @override
  String continueLevel(int n) {
    return 'Devam et · Bölüm $n';
  }

  @override
  String get levels => 'Bölümler';

  @override
  String get levelNotSolved => 'Henüz çözülmedi';

  @override
  String get levelNoRecord =>
      'Bu bölümün rekoru yok. Bir daha çözünce burada görünecek.';

  @override
  String get recordTime => 'En iyi süre';

  @override
  String get recordMoves => 'En az hamle';

  @override
  String get recordNoHints => 'İpucusuz';

  @override
  String get yes => 'Evet';

  @override
  String get no => 'Hayır';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get abandonTitle => 'Yarım bölüm';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Bölüm $unfinished yarım kaldı. Onu bırakıp Bölüm $next açılsın mı? Yarım bölümdeki ilerleme silinir.';
  }

  @override
  String get challenge => 'Meydan okuma ✦';

  @override
  String get challengeBody =>
      'Bu bölüm biraz daha düşündürecek: bir satırı ya da sütunu bütün olarak düşünmen gerekebilir.';

  @override
  String get time => 'Süre';

  @override
  String get moves => 'Hamle';

  @override
  String get levelLabel => 'Bölüm';

  @override
  String get hints => 'İpucu';

  @override
  String get winTitle => 'Bulmaca çözüldü';

  @override
  String get nextLevel => 'Sonraki bölüm';

  @override
  String get mainMenu => 'Ana menü';

  @override
  String get hint => 'İpucu';

  @override
  String get hintTitle => 'İpucu';

  @override
  String get hintMistakeTitle => 'Bir hata var';

  @override
  String get applyHint => 'Yerleştir';

  @override
  String get clearCell => 'Temizle';

  @override
  String get close => 'Kapat';

  @override
  String get undo => 'Geri al';

  @override
  String get restart => 'Baştan';

  @override
  String get rewind => 'Hatasız';

  @override
  String get dust => 'Yıldız tozu';

  @override
  String get token => 'Hak';

  @override
  String get free => 'Ücretsiz';

  @override
  String get shop => 'Mağaza';

  @override
  String get shopThemes => 'Temalar';

  @override
  String get shopStars => 'Yıldızlar';

  @override
  String get shopMoons => 'Aylar';

  @override
  String get shopColors => 'Renkler';

  @override
  String get helpers => 'Yardımcılar';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'İpucu',
      'undo': 'Geri al',
      'other': 'Hatasız',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint':
          'Sıradaki adımı ve nedenini gösterir; tahtada hata varsa önce onu.',
      'undo': 'Son hamleni geri alır.',
      'other': 'Tahtayı son tamamen doğru haline döndürür, sonraki hamleleri geri alır.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Sende: $n';
  }

  @override
  String get all => 'Tümü';

  @override
  String get confirmPurchase => 'Satın alma';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Satın al · $count $name · $price toz';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count $name hakkı için $price yıldız tozu ödenecek. Onaylıyor musun?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count $name hakkı eklendi.';
  }

  @override
  String get colorFor => 'Renk:';

  @override
  String get forStars => 'Yıldızlar';

  @override
  String get forMoons => 'Aylar';

  @override
  String get usedOnStars => 'Yıldızlarda';

  @override
  String get usedOnMoons => 'Aylarda';

  @override
  String usedOn(String where) {
    return '$where kullanılıyor';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'aylarda',
      'other': 'yıldızlarda',
    });
    return 'Bu renk $_temp0 kullanılıyor. Yıldızlar ve aylar aynı renkte olamaz.';
  }

  @override
  String get inventory => 'Envanter';

  @override
  String get inUse => 'Kullanılıyor';

  @override
  String get owned => 'Sahipsin';

  @override
  String get use => 'Kullan';

  @override
  String buyFor(int price) {
    return 'Satın al · $price yıldız tozu';
  }

  @override
  String get bought => 'Satın alındı ve kullanılıyor.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Görünüm: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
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
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Güneş',
      'nova': 'Işıltı',
      'polar': 'Kutup',
      'vega': 'Çoban',
      'halo': 'Hale',
      'aurora': 'Tan',
      'comet': 'Kuyruklu',
      'zenith': 'Doruk',
      'ember': 'Kor',
      'astra': 'Gökçe',
      'lyra': 'Lir',
      'sirius': 'Akyıldız',
      'dawn': 'Şafak',
      'pulse': 'Nabız',
      'prism': 'Prizma',
      'cosmos': 'Evren',
      'flare': 'Alev',
      'arctic': 'Ayaz',
      'lotus': 'Nilüfer',
      'ion': 'İyon',
      'crown': 'Taç',
      'echo': 'Yankı',
      'orbit': 'Yörünge',
      'radiant': 'Parıltı',
      'solstice': 'Gündönümü',
      'mirage': 'Serap',
      'nebula': 'Bulutsu',
      'photon': 'Foton',
      'celeste': 'Gök',
      'equinox': 'Ekinoks',
      'lumen': 'Işık',
      'quasar': 'Kuasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Hilal',
      'dusk': 'Alacakaranlık',
      'eclipse': 'Tutulma',
      'tide': 'Gelgit',
      'selene': 'Dolunay',
      'noctis': 'Karanlık',
      'crescent': 'Krater',
      'velvet': 'Kadife',
      'indigo': 'Gece mavisi',
      'twilight': 'Akşam',
      'dream': 'Düş',
      'misty': 'Sisli',
      'opal': 'Opal',
      'bluehour': 'Mavi saat',
      'iris': 'Süsen',
      'astral': 'Yıldızlı',
      'rosemoon': 'Gülay',
      'coral': 'Mercan',
      'blush': 'Kızıl',
      'amethyst': 'Mor taş',
      'lavender': 'Ebru',
      'marine': 'Derya',
      'lagoon': 'Koy',
      'mint': 'Ferah',
      'jade': 'Yeşim',
      'pearl': 'İnci',
      'frost': 'Kırağı',
      'silver': 'Gümüş',
      'cloud': 'Pamuk',
      'moonstone': 'Aytaşı',
      'horizon': 'Ufuk',
      'aether': 'Esir',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Altın',
      'cb692f6': 'Mor',
      'cfde047': 'Limon',
      'cfbbf24': 'Ayçiçeği',
      'cf59e0b': 'Kehribar',
      'cd97706': 'Bal',
      'cfdba74': 'Şeftali',
      'cfb923c': 'Mandalina',
      'cf97316': 'Turuncu',
      'cff8a5b': 'Somon',
      'cfb7185': 'Gül',
      'cfda4af': 'Pudra',
      'cf472b6': 'Pembe',
      'cf0abfc': 'Orkide',
      'ce879f9': 'Fuşya',
      'cd8b4fe': 'Leylak',
      'cc084fc': 'Ametist',
      'ca78bfa': 'Menekşe',
      'c8b5cf6': 'Üzüm',
      'ca5b4fc': 'Bulut',
      'c818cf8': 'Çivit',
      'c7c83fd': 'İris',
      'c6366f1': 'İndigo',
      'c93c5fd': 'Buz mavisi',
      'c60a5fa': 'Gök mavisi',
      'c38bdf8': 'Deniz',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Akuamarin',
      'c22d3ee': 'Turkuaz',
      'c5eead4': 'Su yeşili',
      'c2dd4bf': 'Lagün',
      'c14b8a6': 'Deniz yeşili',
      'c6ee7b7': 'Nane',
      'c86efac': 'Filiz',
      'ca3e635': 'Misket',
      'cbef264': 'Fıstık',
      'cd9f99d': 'Çay yeşili',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x yıldız tozu · Reklam izle';

  @override
  String dustAdOffer(int dust) {
    return 'Reklam izle +$dust';
  }

  @override
  String dustEarned(int dust) {
    return '+$dust yıldız tozu kazandın.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Ödül ikiye katlandı: +$dust yıldız tozu.';
  }

  @override
  String get adUnavailable =>
      'Şu an reklam yüklenemedi. Biraz sonra tekrar dene.';

  @override
  String get privacyOptions => 'Gizlilik seçenekleri';

  @override
  String get notEnoughDust =>
      'Yeterli yıldız tozun yok. Bölüm çözerek kazanabilirsin.';

  @override
  String get noMistakes => 'Hata yok, tahtan doğru gidiyor.';

  @override
  String get alreadyChecked =>
      'Bu tahtayı zaten kontrol ettin. Önce yeni bir hamle yap.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust yıldız tozu · $hintTokens ipucu hakkı · $undoTokens geri al hakkı';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return '+$hints ipucu hakkı, +$undos geri al hakkı';
  }

  @override
  String get settings => 'Ayarlar';

  @override
  String get sfxVolume => 'Efekt sesi';

  @override
  String get darkTheme => 'Karanlık tema';

  @override
  String get vibration => 'Titreşim';

  @override
  String get language => 'Dil';

  @override
  String get languageSoon => 'Yakında';

  @override
  String get backToMenu => 'Ana menüye dön';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Sürüm $version';
  }

  @override
  String get tutorial => 'Öğretici';

  @override
  String get openTutorial => 'Öğreticiyi aç';

  @override
  String get skip => 'Atla';

  @override
  String get start => 'Başla';

  @override
  String get tutorialWrong => 'Henüz değil, bir kez daha dokun.';

  @override
  String get tutorialWell => 'Harika!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Dokun ve yerleştir',
      'pair': 'Yan yana en fazla iki',
      'lineFull': 'Yarısı yıldız, yarısı ay',
      'constraint': '= ve × işaretleri',
      'other': 'Hazırsın!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Bir hücreye her dokunduğunda boş → yıldız → ay sırasıyla değişir. Parlayan hücreye bir yıldız koy.',
      'pair': 'Bir satırda ya da sütunda üç aynı sembol yan yana gelemez. Takıldığında İpucu yardım eder: aşağıdaki İpucu düğmesine bas.',
      'lineFull': 'Her satırda ve sütunda 3 yıldız ve 3 ay bulunur. Bu satıra yanlışlıkla dördüncü bir ay konmuş. Geri al son hamleni geri alır: Geri al düğmesine bas.',
      'constraint': '= ile bağlı hücreler aynı, × ile bağlı hücreler farklı olur. Son iki hamlende hata var. Hatasız, tahtayı son tamamen doğru haline döndürür: Hatasız düğmesine bas.',
      'other': 'Her bulmaca tahmin yapmadan, sadece mantıkla çözülür. İpucu, Geri al ve Hatasız her bölümde yanında. Keyifli oyunlar!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'İpucu sıradaki adımı ve nedenini gösterir: işaretli iki ayın yanına üçüncü bir ay gelemez. Parlayan hücreye yıldız koy.',
      'lineFull':
          'Ay geri alındı. Satırda zaten 3 ay var; son hücreye ne gelmeli?',
      'constraint': 'Hatalı hamleler geri alındı. Komşu hücre ay ve aralarında = var; parlayan hücreye ne gelmeli?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Yardımcılar ve ödüller';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Her bölümde $hints ücretsiz ipucu ve $undos ücretsiz geri al hakkın var.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Her $every. bölümü ilk kez çözünce +$hints ipucu ve +$undos geri al hakkı kazanırsın.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Ücretsiz hakların ve kazandığın haklar bitince yardımcılar yıldız tozuyla ödenir: ipucu $hint, geri al $undo, Hatasız $rewind toz. Mağazadaki Yardımcılar sekmesinden önceden de alabilirsin.';
  }

  @override
  String get helperRuleCheck =>
      'Hatasız aynı tahtayı iki kez kontrol etmez; tekrar kullanmak için önce yeni bir hamle yap.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Yeni bir bölümü ilk kez çözünce $reward yıldız tozu, ipucusuz çözersen +$bonus daha kazanırsın. Meydan okuma bölümlerinde ödül $multiplier katıdır.';
  }

  @override
  String get statsTitle => 'İstatistikler';

  @override
  String get statSolved => 'Çözülen';

  @override
  String get statBest => 'En iyi süre';

  @override
  String get statAverage => 'Ortalama';

  @override
  String get statNoHints => 'İpucusuz çözülen';

  @override
  String get statLevel => 'Şu anki bölüm';

  @override
  String get statTotal => 'Toplam süre';

  @override
  String get statHintsUsed => 'Kullanılan ipucu';

  @override
  String get statFewestMoves => 'En az hamle';

  @override
  String get statAverageMoves => 'Ortalama hamle';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (B$level)';
  }

  @override
  String get newRecord => 'Yeni rekor!';

  @override
  String get record => 'Rekor';

  @override
  String get statsEmpty =>
      'Henüz çözülmüş bölüm yok. İlk bölümü bitirince istatistiklerin burada görünecek.';

  @override
  String get rule1 =>
      'Her hücreye bir yıldız ya da ay koy. Dokundukça boş → yıldız → ay → boş olarak değişir.';

  @override
  String get rule2 =>
      'Bir satırda veya sütunda yan yana en fazla iki aynı sembol olabilir.';

  @override
  String get rule3 => 'Her satır ve sütunda 3 yıldız ve 3 ay bulunur.';

  @override
  String get rule4 =>
      '= ile bağlı hücreler aynı, × ile bağlı hücreler farklı olmalı.';

  @override
  String get rule5 =>
      'Her bulmaca tahmin yapmadan, sadece mantıkla çözülebilir. Takılırsan İpucu sana bir sonraki adımı ve nedenini gösterir.';

  @override
  String get hintThreeInARow =>
      'Yan yana üç aynı sembol olamaz. İşaretli hücrelerden birini değiştir.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'satırda',
      'other': 'sütunda',
    });
    return 'Her satır ve sütunda 3 yıldız ve 3 ay olmalı. İşaretli $_temp0 bu sembolden fazla var.';
  }

  @override
  String get hintSameBroken => '= ile bağlı hücreler aynı sembolü taşımalı.';

  @override
  String get hintDifferentBroken =>
      '× ile bağlı hücreler farklı sembol taşımalı.';

  @override
  String get hintWrongCell =>
      'İşaretli hücre yanlış. Şu an bir kural bozulmuyor ama bu sembolle bulmaca çözülemez. Hücreyi temizle.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'yıldız',
      'other': 'ay',
    });
    return 'İşaretli hücre $_temp0 olmalı.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yıldız',
      'other': 'ay',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'yıldız',
      'other': 'ay',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'yıldız',
      'other': 'ay',
    });
    return 'Yan yana iki $_temp0 var. Üç $_temp1 yan yana gelemeyeceği için işaretli hücre $_temp2 olmalı.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yıldız',
      'other': 'ay',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'yıldız',
      'other': 'ay',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'yıldız',
      'other': 'ay',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'yıldız',
      'other': 'ay',
    });
    return 'İki $_temp0 arasında tek bir boşluk var. Oraya $_temp1 gelirse üç $_temp2 yan yana olur, bu yüzden işaretli hücre $_temp3 olmalı.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'yıldız',
      'other': 'ay',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yıldız',
      'other': 'ay',
    });
    return '= işareti iki hücrenin aynı olmasını ister. Komşusu $_temp0 olduğu için işaretli hücre de $_temp1 olmalı.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yıldız',
      'other': 'ay',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yıldız',
      'other': 'ay',
    });
    return '× işareti iki hücrenin farklı olmasını ister. Komşusu $_temp0 olduğu için işaretli hücre $_temp1 olmalı.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'satırda',
      'other': 'sütunda',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'yıldız',
      'other': 'ay',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'yıldız',
      'other': 'ay',
    });
    return 'Bu $_temp0 zaten 3 $_temp1 var. Kalan hücreler $_temp2 olmalı.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'satırı',
      'other': 'sütunu',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yıldız',
      'other': 'ay',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'Satırdaki',
      'other': 'Sütundaki',
    });
    return 'Bu $_temp0 kurallara uygun doldurmanın her yolunda işaretli hücre $_temp1 çıkıyor. $_temp2 boşlukları ve işaretleri birlikte düşün.';
  }

  @override
  String get daily => 'Günlük bulmaca';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Günlük bulmaca · $difficulty';
  }

  @override
  String get continueDaily => 'Günlüğe devam et';

  @override
  String todaysRanking(int rank) {
    return 'Bugünün sıralaması · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Yeni bulmaca: $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours sa $minutes dk';
  }

  @override
  String get difficultyEasy => 'Kolay';

  @override
  String get difficultyMedium => 'Orta';

  @override
  String get difficultyHard => 'Zor';

  @override
  String get dailyLabel => 'Günlük';

  @override
  String get dailyStartBody =>
      'Sadece ilk denemen sayılır. Bulmacadan çıkınca süre durur.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Bu bulmacadaki yardımcılar: İpucu ×$hints, Geri al ×$undos. Hatasız yok.';
  }

  @override
  String get dailyStart => 'Başla';

  @override
  String get dailyOfflineTitle => 'İnternet yok';

  @override
  String get dailyOfflineBody =>
      'Günlük bulmaca için internet bağlantısı gerekli. Bağlanınca tekrar dene.';

  @override
  String get dailyNotReady =>
      'Bugünün bulmacası henüz hazır değil. Biraz sonra tekrar dene.';

  @override
  String get dailyClosed =>
      'Bu günün bulmacası kapandı. Yeni bulmaca 00:00 UTC\'de başlar.';

  @override
  String get dailyFailed => 'Bir sorun oldu. Biraz sonra tekrar dene.';

  @override
  String get dailyHelperUsedUp => 'Bu bulmacada bu yardımcının hakkı bitti.';

  @override
  String get profileNameTitle => 'Profil adı';

  @override
  String profileNameBody(int min, int max) {
    return 'Sıralamada bu adla görüneceksin. $min–$max harf ya da rakam, kelimeler arasında tek boşluk.';
  }

  @override
  String get profileNameHint => 'Adın';

  @override
  String get profileNameInvalid => 'Bu ad kurallara uymuyor.';

  @override
  String get save => 'Kaydet';

  @override
  String get dailySending => 'Sonuç gönderiliyor…';

  @override
  String get dailySendFailed =>
      'Sonuç gönderilemedi. İnternete bağlanınca tekrar gönderilecek.';

  @override
  String get retry => 'Tekrar dene';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Sıran: $rank / $players';
  }

  @override
  String get leaderboard => 'Sıralama';

  @override
  String get leaderboardToday => 'Bugün';

  @override
  String get leaderboardYesterday => 'Dün';

  @override
  String get leaderboardNote => 'Gün 00:00 UTC\'de değişir';

  @override
  String get leaderboardEmpty => 'Henüz kimse çözmedi.';

  @override
  String get leaderboardNotPlayed => 'Bu günün bulmacasını çözmedin.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'İlk üçe ödül: $first / $second / $third yıldız tozu';
  }

  @override
  String get streakTitle => 'Günlük seri';

  @override
  String streakDays(int n) {
    return '$n gün';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Dondurma: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Günlük bulmacayı her gün çözünce serin büyür. Kaçırdığın bir günü dondurma kurtarır ama seriye eklemez. Her $week günde bir +$bonus yıldız tozu kazanırsın.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return '$solves günlük bulmaca daha çözünce 1 dondurma kazanırsın.';
  }

  @override
  String get streakFreezeFull =>
      'Dondurmaların tam. Birini kullanınca yenisi birikmeye başlar.';

  @override
  String get prizeTitle => 'Tebrikler!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Dünkü günlük bulmacada $rank. oldun! +$dust yıldız tozu';
  }

  @override
  String get freezeName => 'Seri dondurma';

  @override
  String freezeInfo(int max) {
    return 'Günlük bulmacayı kaçırdığın bir günde serini korur. En fazla $max tane tutabilirsin.';
  }

  @override
  String get freezeBuy => 'Al';

  @override
  String freezeConfirm(int price) {
    return '$price yıldız tozuna 1 seri dondurma alınsın mı?';
  }

  @override
  String get freezeBought => 'Seri dondurma alındı.';

  @override
  String get profileName => 'Profil adı';

  @override
  String get change => 'Değiştir';

  @override
  String freezeFull(int max) {
    return 'En fazla $max dondurma tutabilirsin.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Bağla';

  @override
  String get linkedGooglePlay => 'Bağlı';

  @override
  String get linkedGooglePlayDone =>
      'Profilin Google Play\'e bağlandı. Yeni telefonda da bağlayınca adın, serin ve ilerlemen gelir.';

  @override
  String get linkedGooglePlaySwitched =>
      'Bu Google Play hesabındaki profile geçildi.';

  @override
  String get linkFailed => 'Google Play\'e bağlanılamadı. Tekrar dene.';

  @override
  String get levelBoardSignIn =>
      'Bölüm sıralaması Google Play hesabınla çalışır. Ayarlar\'dan profilini Google Play\'e bağla.';

  @override
  String get levelBoardNote =>
      'Google Play Oyunlar\'da en yüksek bölümü çözenler';

  @override
  String get leaderboardLevels => 'Bölüm';

  @override
  String get noHelpersBadge => 'Yardımcısız';

  @override
  String get dailyPlayedOnDevice =>
      'Bugünün günlük bulmacası bu telefonda başka bir profille oynandı. Yarın yeni bulmaca seni bekliyor.';

  @override
  String get unlinkTitle => 'Google Play bağlantısı kesilsin mi?';

  @override
  String get unlinkBody =>
      'İlerlemen bu telefonda kalır; bulut kaydın, adın ve serin Google Play hesabında durur. Başka bir hesaba geçmek için önce Play Oyunlar uygulamasından hesabını değiştir, sonra burada yeniden Bağla\'ya bas.';

  @override
  String get unlink => 'Bağlantıyı kes';

  @override
  String get unlinkDone => 'Google Play bağlantısı kesildi.';

  @override
  String get adFreeActive => 'Reklamsız';

  @override
  String get redeemCode => 'Kod kullan';

  @override
  String get redeemCodeBody =>
      'Sana verilen kodu yaz. Her kod bir hesapta bir kez kullanılabilir.';

  @override
  String get redeem => 'Kullan';

  @override
  String get codeInvalid => 'Bu kod geçersiz. Harfleri kontrol et.';

  @override
  String get codeAlreadyUsed => 'Bu kodu zaten kullandın.';

  @override
  String get codeUsedUp => 'Bu kodun kullanım hakkı doldu.';

  @override
  String get codeExpired => 'Bu kodun süresi doldu.';

  @override
  String get codeOffline => 'Kod kullanmak için internet bağlantısı gerekli.';

  @override
  String get codeRedeemed => 'Kod kullanıldı';

  @override
  String codeRewardDust(int dust) {
    return '+$dust yıldız tozu';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count $name hakkı';
  }

  @override
  String get codeRewardAdFree => 'Reklamlar kaldırıldı';

  @override
  String codeRewardItem(String name) {
    return 'Yeni: $name';
  }

  @override
  String get codeRewardNothingNew => 'Bu koddakilerin hepsine zaten sahipsin.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play\'e bağlarsan reklamsızlık yeni telefonuna da gelir (Ayarlar).';

  @override
  String get shopDust => 'Toz';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString yıldız tozu';
  }

  @override
  String dustBonus(int percent) {
    return '%$percent avantajlı';
  }

  @override
  String get removeAds => 'Reklamları kaldır';

  @override
  String get removeAdsBody =>
      'Bölüm aralarındaki reklamlar bir daha çıkmaz. Google hesabında kalır, yeni telefonda da geçerli.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString yıldız tozu eklendi.';
  }

  @override
  String get storePending =>
      'Ödeme bekleniyor. Tamamlanınca kendiliğinden eklenecek.';

  @override
  String get storeFailed => 'Satın alma tamamlanamadı. Tekrar dene.';

  @override
  String get storeUnavailable =>
      'Satın alma şu an kullanılamıyor. Google Play Store\'un yüklü ve güncel olduğundan emin ol.';

  @override
  String get dailyReminder => 'Günlük bildirim';

  @override
  String get reminderTitle => 'Yeni günlük bulmaca hazır';

  @override
  String get reminderBody => 'Bugünün bulmacası seni bekliyor.';

  @override
  String reminderBodyStreak(int count) {
    return '$count günlük serini sürdür!';
  }

  @override
  String get reminderAskTitle => 'Yarın haber verelim mi?';

  @override
  String get reminderAskBody =>
      'Yeni günlük bulmaca hazır olunca bir bildirim gönderelim. Ayarlardan istediğin zaman kapatabilirsin.';

  @override
  String get reminderAskYes => 'Evet, haber ver';

  @override
  String get reminderAskNo => 'Şimdi değil';

  @override
  String get reminderDenied =>
      'Bildirim izni kapalı. Telefonun ayarlarından açabilirsin.';

  @override
  String get cloudSaveTitle => 'Bulut kaydı bulundu';

  @override
  String get cloudSaveBody =>
      'Bu Google Play hesabında başka bir ilerleme kayıtlı. Hangisiyle devam edilsin? Seçilmeyen silinir.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Bulutta: Bölüm $level · $dust yıldız tozu';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Bu telefonda: Bölüm $level · $dust yıldız tozu';
  }

  @override
  String get cloudSaveUseCloud => 'Buluttaki';

  @override
  String get cloudSaveUsePhone => 'Bu telefondaki';

  @override
  String cloudSaveRestored(int level) {
    return 'Bulut kaydı yüklendi: Bölüm $level.';
  }

  @override
  String get deleteAccount => 'Hesabımı sil';

  @override
  String get deleteAccountTitle => 'Hesap silinsin mi?';

  @override
  String get deleteAccountBody =>
      'Profil adın, serin, bulut kaydın ve sıralamadaki satırların silinir. Bölüm ilerlemen ve yıldız tozun bu telefonda kalır. Bu geri alınamaz.';

  @override
  String get deleteAccountDone => 'Hesabın silindi.';

  @override
  String get delete => 'Sil';

  @override
  String dailyServerError(String code) {
    return 'Sunucuda bir sorun oldu ($code). Biraz sonra tekrar dene.';
  }
}
