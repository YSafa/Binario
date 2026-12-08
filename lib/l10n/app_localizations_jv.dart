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
  String get daily => 'Daily puzzle';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Daily puzzle · $difficulty';
  }

  @override
  String get continueDaily => 'Continue daily puzzle';

  @override
  String todaysRanking(int rank) {
    return 'Today\'s ranking · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'New puzzle in $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get dailyLabel => 'Daily';

  @override
  String get dailyStartBody =>
      'Only your first attempt counts. The clock stops while you are away from the puzzle.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Helpers in this puzzle: Hint ×$hints, Undo ×$undos. No Flawless.';
  }

  @override
  String get dailyStart => 'Start';

  @override
  String get dailyOfflineTitle => 'No internet';

  @override
  String get dailyOfflineBody =>
      'The daily puzzle needs an internet connection. Try again once you are online.';

  @override
  String get dailyNotReady =>
      'Today\'s puzzle is not ready yet. Try again a little later.';

  @override
  String get dailyClosed =>
      'This day\'s puzzle is closed. The next one starts at 00:00 UTC.';

  @override
  String get dailyFailed => 'Something went wrong. Try again a little later.';

  @override
  String get dailyHelperUsedUp => 'This helper is used up for today\'s puzzle.';

  @override
  String get profileNameTitle => 'Profile name';

  @override
  String profileNameBody(int min, int max) {
    return 'Others see this name on the leaderboard. $min–$max letters or digits, with single spaces between words.';
  }

  @override
  String get profileNameHint => 'Your name';

  @override
  String get profileNameInvalid => 'This name does not fit the rules.';

  @override
  String get save => 'Save';

  @override
  String get dailySending => 'Sending your result…';

  @override
  String get dailySendFailed =>
      'Your result could not be sent. It will be sent once you are online.';

  @override
  String get retry => 'Try again';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Your place: $rank of $players';
  }

  @override
  String get leaderboard => 'Leaderboard';

  @override
  String get leaderboardToday => 'Today';

  @override
  String get leaderboardYesterday => 'Yesterday';

  @override
  String get leaderboardNote => 'The day changes at 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Nobody has solved it yet.';

  @override
  String get leaderboardNotPlayed => 'You did not solve this day\'s puzzle.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Prizes for the top 3: $first / $second / $third star dust';
  }

  @override
  String get streakTitle => 'Daily streak';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Freezes: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Solve the daily puzzle every day to grow your streak. A freeze saves a missed day but does not add to the streak. Every $week days you earn +$bonus star dust.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Solve $solves more daily puzzles to earn a freeze.';
  }

  @override
  String get streakFreezeFull =>
      'Your freezes are full. A new one starts building up once you use one.';

  @override
  String get prizeTitle => 'Congratulations!';

  @override
  String prizeBody(int rank, int dust) {
    return 'You placed #$rank in yesterday\'s daily puzzle! +$dust star dust';
  }

  @override
  String get freezeName => 'Streak freeze';

  @override
  String freezeInfo(int max) {
    return 'Keeps your daily streak when you miss a day. You can hold up to $max.';
  }

  @override
  String get freezeBuy => 'Buy';

  @override
  String freezeConfirm(int price) {
    return 'Buy 1 streak freeze for $price star dust?';
  }

  @override
  String get freezeBought => 'Streak freeze bought.';

  @override
  String get profileName => 'Profile name';

  @override
  String get change => 'Change';

  @override
  String freezeFull(int max) {
    return 'You can hold at most $max freezes.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Link';

  @override
  String get linkedGooglePlay => 'Linked';

  @override
  String get linkedGooglePlayDone =>
      'Your profile is linked to Google Play. Link it on a new phone too and your name, streak and progress come along.';

  @override
  String get linkedGooglePlaySwitched =>
      'Switched to the profile of this Google Play account.';

  @override
  String get linkFailed => 'Could not link to Google Play. Try again.';

  @override
  String get unlinkTitle => 'Unlink Google Play?';

  @override
  String get unlinkBody =>
      'Your progress stays on this phone; your cloud save, name and streak stay with the Google Play account. To switch accounts, change the account in the Play Games app first, then tap Link here again.';

  @override
  String get unlink => 'Unlink';

  @override
  String get unlinkDone => 'Google Play is unlinked.';

  @override
  String get adFreeActive => 'Ad-free';

  @override
  String get redeemCode => 'Redeem a code';

  @override
  String get redeemCodeBody =>
      'Type the code you were given. Each code works once per account.';

  @override
  String get redeem => 'Redeem';

  @override
  String get codeInvalid => 'This code is not valid. Check the letters.';

  @override
  String get codeAlreadyUsed => 'You already used this code.';

  @override
  String get codeUsedUp => 'This code has been used up.';

  @override
  String get codeExpired => 'This code has expired.';

  @override
  String get codeOffline => 'Redeeming a code needs an internet connection.';

  @override
  String get codeRedeemed => 'Code redeemed';

  @override
  String codeRewardDust(int dust) {
    return '+$dust star dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Ads removed';

  @override
  String codeRewardItem(String name) {
    return 'New: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'You already have everything this code gives.';

  @override
  String get codeAdFreeLinkTip =>
      'Link Google Play (Settings) and ad-free play comes along to a new phone.';

  @override
  String get shopDust => 'Dust';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString star dust';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% more';
  }

  @override
  String get removeAds => 'Remove ads';

  @override
  String get removeAdsBody =>
      'No more ads between levels. Stays with your Google account, also on a new phone.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString star dust added.';
  }

  @override
  String get storePending =>
      'Payment pending. It is added as soon as it goes through.';

  @override
  String get storeFailed => 'The purchase did not go through. Try again.';

  @override
  String get storeUnavailable =>
      'Purchases are not available right now. Make sure Google Play Store is installed and up to date.';

  @override
  String get dailyReminder => 'Daily reminder';

  @override
  String get reminderTitle => 'A new daily puzzle is ready';

  @override
  String get reminderBody => 'Today\'s puzzle is waiting for you.';

  @override
  String reminderBodyStreak(int count) {
    return 'Keep your $count-day streak going!';
  }

  @override
  String get reminderAskTitle => 'Remind you tomorrow?';

  @override
  String get reminderAskBody =>
      'We can send a notification when the next daily puzzle is ready. You can turn it off in Settings any time.';

  @override
  String get reminderAskYes => 'Yes, remind me';

  @override
  String get reminderAskNo => 'Not now';

  @override
  String get reminderDenied =>
      'Notifications are off for this app. You can allow them in the phone\'s settings.';

  @override
  String get cloudSaveTitle => 'Cloud save found';

  @override
  String get cloudSaveBody =>
      'This Google Play account has other progress saved. Which one do you want to keep? The other one is replaced.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: Level $level · $dust star dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'This phone: Level $level · $dust star dust';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'This phone';

  @override
  String cloudSaveRestored(int level) {
    return 'Cloud save loaded: Level $level.';
  }

  @override
  String get deleteAccount => 'Delete my account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'Your profile name, streak, cloud save and leaderboard rows are deleted. Your level progress and star dust stay on this phone. This cannot be undone.';

  @override
  String get deleteAccountDone => 'Your account was deleted.';

  @override
  String get delete => 'Delete';

  @override
  String dailyServerError(String code) {
    return 'Something went wrong on the server ($code). Try again a little later.';
  }
}
