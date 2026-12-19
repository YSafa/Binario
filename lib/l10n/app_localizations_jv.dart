// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Javanese (`jv`).
class AppLocalizationsJv extends AppLocalizations {
  AppLocalizationsJv([String locale = 'jv']) : super(locale);

  @override
  String get subtitle => 'Teka-teki logika lintang lan rembulan';

  @override
  String get play => 'Dolanan';

  @override
  String get continueGame => 'Terusake';

  @override
  String get howToPlay => 'Cara dolanan';

  @override
  String get ok => 'Oke';

  @override
  String get back => 'Bali';

  @override
  String level(int n) {
    return 'Level $n';
  }

  @override
  String playLevel(int n) {
    return 'Dolanan · Level $n';
  }

  @override
  String continueLevel(int n) {
    return 'Terusake · Level $n';
  }

  @override
  String get levels => 'Level';

  @override
  String get levelNotSolved => 'Durung rampung';

  @override
  String get levelNoRecord =>
      'Level iki durung duwe rekor. Rampungna maneh supaya katon ing kene.';

  @override
  String get recordTime => 'Wektu paling apik';

  @override
  String get recordMoves => 'Langkah paling sithik';

  @override
  String get recordNoHints => 'Tanpa pitunjuk';

  @override
  String get yes => 'Ya';

  @override
  String get no => 'Ora';

  @override
  String get cancel => 'Batal';

  @override
  String get abandonTitle => 'Level durung rampung';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Level $unfinished durung rampung. Ditinggal lan mbukak level $next? Kemajuan ing level sing durung rampung bakal ilang.';
  }

  @override
  String get challenge => 'Tantangan ✦';

  @override
  String get challengeBody =>
      'Level iki mbutuhake mikir rada akeh: bisa uga kowe kudu ndeleng siji baris utawa kolom wutuh sekaligus.';

  @override
  String get time => 'Wektu';

  @override
  String get moves => 'Langkah';

  @override
  String get levelLabel => 'Level';

  @override
  String get hints => 'Pitunjuk';

  @override
  String get winTitle => 'Teka-teki rampung';

  @override
  String get nextLevel => 'Level sabanjure';

  @override
  String get mainMenu => 'Menu utama';

  @override
  String get hint => 'Pitunjuk';

  @override
  String get hintTitle => 'Pitunjuk';

  @override
  String get hintMistakeTitle => 'Ana sing salah';

  @override
  String get applyHint => 'Pasang';

  @override
  String get clearCell => 'Kosongna';

  @override
  String get close => 'Tutup';

  @override
  String get undo => 'Wurungna';

  @override
  String get restart => 'Baleni';

  @override
  String get rewind => 'Tanpa luput';

  @override
  String get dust => 'Bledug lintang';

  @override
  String get token => 'Token';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Toko';

  @override
  String get shopThemes => 'Tema';

  @override
  String get shopStars => 'Lintang';

  @override
  String get shopMoons => 'Rembulan';

  @override
  String get shopColors => 'Warna';

  @override
  String get helpers => 'Pambiyantu';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Pitunjuk',
      'undo': 'Wurungna',
      'other': 'Tanpa luput',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Nuduhake langkah sabanjure lan sababe; yen papan ana sing salah, sing kuwi dhisik.',
      'undo': 'Wurungake langkahmu sing pungkasan.',
      'other': 'Mbalekake papan menyang wektu pungkasan nalika bener kabeh lan wurungake langkah sakwise.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Duwekmu: $n';
  }

  @override
  String get all => 'Kabeh';

  @override
  String get confirmPurchase => 'Tuku';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Tuku · $count × $name · bledug: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name kanthi bledug lintang: $price. Yakin?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Ditambahake: $count × $name.';
  }

  @override
  String get colorFor => 'Warna:';

  @override
  String get forStars => 'Lintang';

  @override
  String get forMoons => 'Rembulan';

  @override
  String get usedOnStars => 'ing lintang';

  @override
  String get usedOnMoons => 'ing rembulan';

  @override
  String usedOn(String where) {
    return 'Dienggo $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'rembulan',
      'other': 'lintang',
    });
    return 'Warna iki dienggo ing $_temp0. Lintang lan rembulan ora kena padha warnane.';
  }

  @override
  String get inventory => 'Inventaris';

  @override
  String get inUse => 'Dienggo';

  @override
  String get owned => 'Duwekmu';

  @override
  String get use => 'Enggo';

  @override
  String buyFor(int price) {
    return 'Tuku · bledug lintang: $price';
  }

  @override
  String get bought => 'Wis dituku lan dienggo.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Tampilan: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Wengi',
      'sunset': 'Srengenge surup',
      'ocean': 'Samodra',
      'forest': 'Alas',
      'lavender': 'Lavender',
      'aurora': 'Cahya lor',
      'desert': 'Ara-ara',
      'glacier': 'Gletser',
      'nebula': 'Galaksi',
      'coral': 'Karang laut',
      'midnight': 'Tengah wengi',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Srengenge',
      'nova': 'Pletik',
      'polar': 'Lintang kutub',
      'vega': 'Vega',
      'halo': 'Bunderan cahya',
      'aurora': 'Byar',
      'comet': 'Lintang kemukus',
      'zenith': 'Zenit',
      'ember': 'Mawa',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirius',
      'dawn': 'Fajar',
      'pulse': 'Detak',
      'prism': 'Prisma',
      'cosmos': 'Jagad',
      'flare': 'Urubing geni',
      'arctic': 'Adhem',
      'lotus': 'Tunjung',
      'ion': 'Ion',
      'crown': 'Makutha',
      'echo': 'Kumandhang',
      'orbit': 'Orbit',
      'radiant': 'Sorot',
      'solstice': 'Titik balik',
      'mirage': 'Fatamorgana',
      'nebula': 'Nebula',
      'photon': 'Foton',
      'celeste': 'Langit',
      'equinox': 'Ekuinoks',
      'lumen': 'Pepadhang',
      'quasar': 'Kuasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sabit',
      'dusk': 'Sandhyakala',
      'eclipse': 'Grahana',
      'tide': 'Pasang',
      'selene': 'Purnama',
      'noctis': 'Peteng',
      'crescent': 'Kawah',
      'velvet': 'Beludru',
      'indigo': 'Biru wengi',
      'twilight': 'Sore',
      'dream': 'Impen',
      'misty': 'Pedhut',
      'opal': 'Opal',
      'bluehour': 'Jam biru',
      'iris': 'Iris',
      'astral': 'Lintang-lintangan',
      'rosemoon': 'Rembulan mawar',
      'coral': 'Koral',
      'blush': 'Semu abang',
      'amethyst': 'Kecubung',
      'lavender': 'Marmer',
      'marine': 'Segara',
      'lagoon': 'Teluk',
      'mint': 'Angin sumilir',
      'jade': 'Giok',
      'pearl': 'Mutiara',
      'frost': 'Embun beku',
      'silver': 'Salaka',
      'cloud': 'Kapuk',
      'moonstone': 'Watu rembulan',
      'horizon': 'Cakrawala',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Emas',
      'cb692f6': 'Wungu',
      'cfde047': 'Jeruk lemon',
      'cfbbf24': 'Kembang srengenge',
      'cf59e0b': 'Amber',
      'cd97706': 'Madu',
      'cfdba74': 'Persik',
      'cfb923c': 'Jeruk keprok',
      'cf97316': 'Oranye',
      'cff8a5b': 'Salem',
      'cfb7185': 'Mawar',
      'cfda4af': 'Jambon alus',
      'cf472b6': 'Jambon',
      'cf0abfc': 'Anggrek',
      'ce879f9': 'Fusia',
      'cd8b4fe': 'Lila',
      'cc084fc': 'Kecubung',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Anggur',
      'ca5b4fc': 'Mega',
      'c818cf8': 'Tapak dara',
      'c7c83fd': 'Iris',
      'c6366f1': 'Nila',
      'c93c5fd': 'Biru es',
      'c60a5fa': 'Biru langit',
      'c38bdf8': 'Segara',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Akuamarin',
      'c22d3ee': 'Pirus',
      'c5eead4': 'Ijo banyu',
      'c2dd4bf': 'Laguna',
      'c14b8a6': 'Ijo biru',
      'c6ee7b7': 'Mint',
      'c86efac': 'Trubus',
      'ca3e635': 'Jeruk pecel',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Ijo teh',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x bledug lintang · Nonton iklan';

  @override
  String dustAdOffer(int dust) {
    return 'Nonton iklan +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Kowe entuk bledug lintang: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Ganjaran dipindho: bledug lintang +$dust.';
  }

  @override
  String get adUnavailable =>
      'Iklan ora bisa dimuat saiki. Jajal maneh sedhela engkas.';

  @override
  String get privacyOptions => 'Pilihan privasi';

  @override
  String get notEnoughDust =>
      'Bledug lintangmu ora cukup. Rampungna level supaya entuk luwih akeh.';

  @override
  String get noMistakes => 'Ora ana sing salah, papanmu wis bener dalane.';

  @override
  String get alreadyChecked =>
      'Papan iki wis kokpriksa. Gawe langkah anyar dhisik.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Bledug lintang: $dust · Pitunjuk: $hintTokens · Wurung: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Pitunjuk +$hints, Wurung +$undos';
  }

  @override
  String get settings => 'Setelan';

  @override
  String get sfxVolume => 'Efek swara';

  @override
  String get darkTheme => 'Tema peteng';

  @override
  String get vibration => 'Geter';

  @override
  String get language => 'Basa';

  @override
  String get languageSoon => 'Enggal teka';

  @override
  String get backToMenu => 'Bali menyang menu utama';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versi $version';
  }

  @override
  String get tutorial => 'Tutorial';

  @override
  String get openTutorial => 'Bukak tutorial';

  @override
  String get skip => 'Liwati';

  @override
  String get start => 'Wiwit';

  @override
  String get tutorialWrong => 'Durung, tutul sepisan maneh.';

  @override
  String get tutorialWell => 'Apik tenan!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tutul kanggo masang',
      'pair': 'Paling akeh loro jejer',
      'lineFull': 'Separo lintang, separo rembulan',
      'constraint': 'Tandha = lan ×',
      'other': 'Kowe wis siyap!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Saben tutul ing kothak ngowahi isine: kosong → lintang → rembulan. Pasang lintang ing kothak sing sumunar.',
      'pair': 'Ing siji baris utawa kolom ora kena ana telung simbol padha jejer. Yen buntu, Pitunjuk mbiyantu: pencet tombol Pitunjuk ing ngisor.',
      'lineFull': 'Saben baris lan kolom ana 3 lintang lan 3 rembulan. Ing baris iki ora sengaja ana rembulan kaping papat. Wurungna wurungake langkahmu sing pungkasan: pencet tombol Wurungna.',
      'constraint': 'Kothak sing disambung = padha, sing disambung × beda. Rong langkahmu sing pungkasan ana sing salah. Tanpa luput mbalekake papan menyang wektu pungkasan nalika bener kabeh: pencet tombol Tanpa luput.',
      'other': 'Saben teka-teki bisa dirampungake mung nganggo logika, tanpa ngira-ira. Pitunjuk, Wurungna lan Tanpa luput tansah bareng kowe ing saben level. Sugeng dolanan!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Pitunjuk nuduhake langkah sabanjure lan sababe: rembulan katelu ora kena jejer karo rong rembulan sing ditandhani. Pasang lintang ing kothak sing sumunar.',
      'lineFull': 'Rembulan wis diwurungake. Baris iki wis ana 3 rembulan; apa isine kothak pungkasan?',
      'constraint': 'Langkah sing salah wis diwurungake. Kothak sandhinge rembulan lan ing antarane ana =; apa isine kothak sing sumunar?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Pambiyantu lan ganjaran';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Ing saben level kowe entuk gratis: pitunjuk $hints, wurung $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Saben $every level, rampung pisanan menehi pitunjuk +$hints lan wurung +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Yen jatah gratis lan token wis entek, pambiyantu dibayar nganggo bledug lintang: pitunjuk $hint, wurung $undo, Tanpa luput $rewind. Kowe uga bisa tuku dhisik ing tab Pambiyantu ing toko.';
  }

  @override
  String get helperRuleCheck =>
      'Tanpa luput ora mriksa papan sing padha kaping pindho; gawe langkah anyar sadurunge nganggo maneh.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Ngrampungake level anyar kaping pisan menehi bledug lintang: $reward, lan +$bonus maneh tanpa pitunjuk. Tantangan menehi kaping $multiplier.';
  }

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statSolved => 'Rampung';

  @override
  String get statBest => 'Wektu paling apik';

  @override
  String get statAverage => 'Rata-rata';

  @override
  String get statNoHints => 'Rampung tanpa pitunjuk';

  @override
  String get statLevel => 'Level saiki';

  @override
  String get statTotal => 'Total wektu';

  @override
  String get statHintsUsed => 'Pitunjuk sing dienggo';

  @override
  String get statFewestMoves => 'Langkah paling sithik';

  @override
  String get statAverageMoves => 'Rata-rata langkah';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Rekor anyar!';

  @override
  String get record => 'Rekor';

  @override
  String get statsEmpty =>
      'Durung ana level sing rampung. Statistikmu bakal katon ing kene sakwise level pisanan.';

  @override
  String get rule1 =>
      'Isinen saben kothak nganggo lintang utawa rembulan. Saben tutul ngowahi isine: kosong → lintang → rembulan → kosong.';

  @override
  String get rule2 =>
      'Ing siji baris utawa kolom paling akeh mung loro simbol padha sing kena jejer.';

  @override
  String get rule3 => 'Saben baris lan kolom ana 3 lintang lan 3 rembulan.';

  @override
  String get rule4 =>
      'Kothak sing disambung = kudu padha, sing disambung × kudu beda.';

  @override
  String get rule5 =>
      'Saben teka-teki bisa dirampungake mung nganggo logika, tanpa ngira-ira. Yen buntu, Pitunjuk nuduhake langkah sabanjure lan sababe.';

  @override
  String get hintThreeInARow =>
      'Telung simbol padha ora kena jejer. Owahi salah siji kothak sing ditandhani.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Baris',
      'other': 'Kolom',
    });
    return 'Saben baris lan kolom kudu ana 3 lintang lan 3 rembulan. $_temp0 sing ditandhani kakehan simbol iki.';
  }

  @override
  String get hintSameBroken => 'Kothak sing disambung = kudu padha simbole.';

  @override
  String get hintDifferentBroken =>
      'Kothak sing disambung × kudu beda simbole.';

  @override
  String get hintWrongCell =>
      'Kothak sing ditandhani salah. Saiki ora ana aturan sing dilanggar, nanging nganggo simbol iki teka-teki ora bisa dirampungake. Kosongna kothake.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    return 'Kothak sing ditandhani kudu $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    return 'Ana loro $_temp0 jejer. Telu urut ora kena, dadi kothak sing ditandhani kudu $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    return 'Mung ana siji longkangan ing antarane loro $_temp0. Yen ing kono uga $_temp1, dadi telu urut, mula kothak sing ditandhani kudu $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    return 'Tandha = tegese kothak loro iku padha. Sandhinge $_temp0, dadi kothak sing ditandhani uga kudu $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    return 'Tandha × tegese kothak loro iku beda. Sandhinge $_temp0, dadi kothak sing ditandhani kudu $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Baris',
      'other': 'Kolom',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    return '$_temp0 iki wis ana 3 $_temp1. Kothak sing isih ana kudu $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'baris',
      'other': 'kolom',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'lintang',
      'other': 'rembulan',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'baris',
      'other': 'kolom',
    });
    return 'Saben cara ngisi $_temp0 iki miturut aturan mesthi ndadekake kothak sing ditandhani isine $_temp1. Pikirna bebarengan longkangan lan tandha ing $_temp2 kuwi.';
  }

  @override
  String get daily => 'Teka-teki saben dina';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Teka-teki saben dina · $difficulty';
  }

  @override
  String get continueDaily => 'Terusna teka-teki saben dina';

  @override
  String todaysRanking(int rank) {
    return 'Peringkat dina iki · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Teka-teki anyar ing $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours jam $minutes mnt';
  }

  @override
  String get difficultyEasy => 'Gampang';

  @override
  String get difficultyMedium => 'Sedheng';

  @override
  String get difficultyHard => 'Angel';

  @override
  String get dailyLabel => 'Saben dina';

  @override
  String get dailyStartBody =>
      'Mung jajalan pisanan sing diitung. Wektu mandheg nalika kowe ninggal teka-teki.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Pambiyantu ing teka-teki iki: Pitunjuk ×$hints, Wurungna ×$undos. Tanpa luput ora ana.';
  }

  @override
  String get dailyStart => 'Wiwit';

  @override
  String get dailyOfflineTitle => 'Ora ana internet';

  @override
  String get dailyOfflineBody =>
      'Teka-teki saben dina butuh sambungan internet. Jajal maneh yen wis online.';

  @override
  String get dailyNotReady =>
      'Teka-teki dina iki durung siap. Jajal maneh mengko sedhela.';

  @override
  String get dailyClosed =>
      'Teka-teki dina kuwi wis ditutup. Sing sabanjure diwiwiti jam 00:00 UTC.';

  @override
  String get dailyFailed => 'Ana sing salah. Jajal maneh mengko sedhela.';

  @override
  String get dailyHelperUsedUp =>
      'Pambiyantu iki wis entek kanggo teka-teki dina iki.';

  @override
  String get profileNameTitle => 'Jeneng profil';

  @override
  String profileNameBody(int min, int max) {
    return 'Wong liya ndeleng jeneng iki ing papan peringkat. $min–$max aksara utawa angka, siji spasi ing antarane tembung.';
  }

  @override
  String get profileNameHint => 'Jenengmu';

  @override
  String get profileNameInvalid => 'Jeneng iki ora cocog karo aturan.';

  @override
  String get save => 'Simpen';

  @override
  String get dailySending => 'Ngirim asilmu…';

  @override
  String get dailySendFailed =>
      'Asilmu ora bisa dikirim. Bakal dikirim yen kowe wis online.';

  @override
  String get retry => 'Jajal maneh';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Peringkatmu: $rank saka $players';
  }

  @override
  String get leaderboard => 'Papan peringkat';

  @override
  String get leaderboardToday => 'Dina iki';

  @override
  String get leaderboardYesterday => 'Wingi';

  @override
  String get leaderboardNote => 'Dina ganti jam 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Durung ana sing ngrampungake.';

  @override
  String get leaderboardNotPlayed =>
      'Kowe ora ngrampungake teka-teki dina kuwi.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Hadiah kanggo 3 paling dhuwur: $first / $second / $third bledug lintang';
  }

  @override
  String get streakTitle => 'Runtutan saben dina';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dina',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Pembeku: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Rampungna teka-teki saben dina supaya runtutanmu tambah dawa. Pembeku nylametake dina sing kliwat nanging ora nambah runtutan. Saben $week dina kowe entuk +$bonus bledug lintang.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Rampungna $solves teka-teki saben dina maneh kanggo entuk pembeku.';
  }

  @override
  String get streakFreezeFull =>
      'Pembekumu wis kebak. Sing anyar wiwit nglumpuk sawise kowe nganggo siji.';

  @override
  String get prizeTitle => 'Sugeng!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Kowe entuk peringkat #$rank ing teka-teki saben dina wingi! +$dust bledug lintang';
  }

  @override
  String get freezeName => 'Pembeku runtutan';

  @override
  String freezeInfo(int max) {
    return 'Njaga runtutan saben dinamu nalika kowe kliwat sedina. Kowe bisa nyimpen nganti $max.';
  }

  @override
  String get freezeBuy => 'Tuku';

  @override
  String freezeConfirm(int price) {
    return 'Tuku 1 pembeku runtutan kanthi $price bledug lintang?';
  }

  @override
  String get freezeBought => 'Pembeku runtutan wis dituku.';

  @override
  String get profileName => 'Jeneng profil';

  @override
  String get change => 'Ganti';

  @override
  String freezeFull(int max) {
    return 'Kowe mung bisa nyimpen paling akeh $max pembeku.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Sambungake';

  @override
  String get linkedGooglePlay => 'Kasambung';

  @override
  String get linkedGooglePlayDone =>
      'Profilmu wis kasambung karo Google Play. Sambungake uga ing HP anyar, jeneng, runtutan lan kemajuanmu bakal melu.';

  @override
  String get linkedGooglePlaySwitched =>
      'Wis pindhah menyang profil akun Google Play iki.';

  @override
  String get linkFailed =>
      'Ora bisa nyambung menyang Google Play. Jajal maneh.';

  @override
  String get levelBoardSignIn =>
      'The level leaderboard works with your Google Play account. Link your profile to Google Play in the settings.';

  @override
  String get levelBoardNote =>
      'The highest levels solved, on Google Play Games';

  @override
  String get leaderboardLevels => 'Levels';

  @override
  String get noHelpersBadge => 'No helpers';

  @override
  String get dailyPlayedOnDevice =>
      'Today\'s daily puzzle was already played on this phone with another profile. A new one comes tomorrow.';

  @override
  String get unlinkTitle => 'Pedhot Google Play?';

  @override
  String get unlinkBody =>
      'Kemajuanmu tetep ing HP iki; simpenan awan, jeneng lan runtutanmu tetep ing akun Google Play. Kanggo ganti akun, ganti dhisik akun ing aplikasi Play Games, banjur tutul Sambungake ing kene maneh.';

  @override
  String get unlink => 'Pedhot';

  @override
  String get unlinkDone => 'Google Play wis dipedhot.';

  @override
  String get adFreeActive => 'Tanpa iklan';

  @override
  String get redeemCode => 'Tukar kode';

  @override
  String get redeemCodeBody =>
      'Ketik kode sing diwenehake marang kowe. Saben kode mung bisa dienggo sepisan saben akun.';

  @override
  String get redeem => 'Tukar';

  @override
  String get codeInvalid => 'Kode iki ora sah. Priksa aksarane.';

  @override
  String get codeAlreadyUsed => 'Kowe wis nganggo kode iki.';

  @override
  String get codeUsedUp => 'Kode iki wis entek.';

  @override
  String get codeExpired => 'Kode iki wis kedaluwarsa.';

  @override
  String get codeOffline => 'Nukar kode butuh sambungan internet.';

  @override
  String get codeRedeemed => 'Kode wis ditukar';

  @override
  String codeRewardDust(int dust) {
    return '+$dust bledug lintang';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Iklan dibusak';

  @override
  String codeRewardItem(String name) {
    return 'Anyar: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Kowe wis duwe kabeh sing diwenehake kode iki.';

  @override
  String get codeAdFreeLinkTip =>
      'Sambungake Google Play (Setelan) lan dolanan tanpa iklan melu menyang HP anyar.';

  @override
  String get shopDust => 'Bledug';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString bledug lintang';
  }

  @override
  String dustBonus(int percent) {
    return 'Luwih $percent%';
  }

  @override
  String get removeAds => 'Busak iklan';

  @override
  String get removeAdsBody =>
      'Ora ana iklan maneh ing antarane level. Tetep ing akun Google-mu, uga ing HP anyar.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString bledug lintang ditambahake.';
  }

  @override
  String get storePending =>
      'Pambayaran isih ditundha. Bakal ditambahake sawise kasil.';

  @override
  String get storeFailed => 'Tuku ora kasil. Jajal maneh.';

  @override
  String get storeUnavailable =>
      'Saiki ora bisa tuku. Priksa yen Google Play Store wis dipasang lan paling anyar.';

  @override
  String get dailyReminder => 'Pangeling saben dina';

  @override
  String get reminderTitle => 'Teka-teki saben dina anyar wis siap';

  @override
  String get reminderBody => 'Teka-teki dina iki ngenteni kowe.';

  @override
  String reminderBodyStreak(int count) {
    return 'Terusna runtutan $count dinamu!';
  }

  @override
  String get reminderAskTitle => 'Dielingake sesuk?';

  @override
  String get reminderAskBody =>
      'Awake dhewe bisa ngirim kabar nalika teka-teki saben dina sabanjure wis siap. Kowe bisa mateni kapan wae ing Setelan.';

  @override
  String get reminderAskYes => 'Iya, elingake aku';

  @override
  String get reminderAskNo => 'Mengko wae';

  @override
  String get reminderDenied =>
      'Kabar kanggo aplikasi iki dipateni. Kowe bisa ngidini ing setelan HP.';

  @override
  String get cloudSaveTitle => 'Simpenan awan ketemu';

  @override
  String get cloudSaveBody =>
      'Akun Google Play iki duwe kemajuan liya sing disimpen. Sing endi sing arep kokjaga? Sijine bakal diganti.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Awan: Level $level · $dust bledug lintang';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'HP iki: Level $level · $dust bledug lintang';
  }

  @override
  String get cloudSaveUseCloud => 'Awan';

  @override
  String get cloudSaveUsePhone => 'HP iki';

  @override
  String cloudSaveRestored(int level) {
    return 'Simpenan awan dimuat: Level $level.';
  }

  @override
  String get deleteAccount => 'Busak akunku';

  @override
  String get deleteAccountTitle => 'Busak akunmu?';

  @override
  String get deleteAccountBody =>
      'Jeneng profil, runtutan, simpenan awan lan baris papan peringkatmu bakal dibusak. Kemajuan level lan bledug lintangmu tetep ing HP iki. Iki ora bisa diwurungake.';

  @override
  String get deleteAccountDone => 'Akunmu wis dibusak.';

  @override
  String get delete => 'Busak';

  @override
  String dailyServerError(String code) {
    return 'Ana masalah ing server ($code). Jajal maneh mengko sedhela.';
  }
}
