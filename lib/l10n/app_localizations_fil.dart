// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get subtitle => 'Isang logic puzzle ng mga bituin at buwan';

  @override
  String get play => 'Maglaro';

  @override
  String get continueGame => 'Ituloy';

  @override
  String get howToPlay => 'Paano maglaro';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Bumalik';

  @override
  String level(int n) {
    return 'Level $n';
  }

  @override
  String playLevel(int n) {
    return 'Maglaro · Level $n';
  }

  @override
  String continueLevel(int n) {
    return 'Ituloy · Level $n';
  }

  @override
  String get levels => 'Mga level';

  @override
  String get levelNotSolved => 'Hindi pa nalulutas';

  @override
  String get levelNoRecord =>
      'Wala pang record ang level na ito. Lutasin ulit para makita ito rito.';

  @override
  String get recordTime => 'Pinakamabilis na oras';

  @override
  String get recordMoves => 'Pinakakaunting galaw';

  @override
  String get recordNoHints => 'Walang pahiwatig';

  @override
  String get yes => 'Oo';

  @override
  String get no => 'Hindi';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get abandonTitle => 'Hindi tapos na level';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Hindi pa tapos ang level $unfinished. Iwan ito at buksan ang level $next? Mawawala ang progreso sa hindi tapos na level.';
  }

  @override
  String get challenge => 'Hamon ✦';

  @override
  String get challengeBody =>
      'Mas kailangan mag-isip sa level na ito: baka kailangan mong tingnan ang buong hanay o column nang sabay.';

  @override
  String get time => 'Oras';

  @override
  String get moves => 'Galaw';

  @override
  String get levelLabel => 'Level';

  @override
  String get hints => 'Mga pahiwatig';

  @override
  String get winTitle => 'Nalutas ang puzzle';

  @override
  String get nextLevel => 'Susunod na level';

  @override
  String get mainMenu => 'Pangunahing menu';

  @override
  String get hint => 'Pahiwatig';

  @override
  String get hintTitle => 'Pahiwatig';

  @override
  String get hintMistakeTitle => 'May mali';

  @override
  String get applyHint => 'Ilagay';

  @override
  String get clearCell => 'Burahin';

  @override
  String get close => 'Isara';

  @override
  String get undo => 'Bawiin';

  @override
  String get restart => 'Ulitin';

  @override
  String get rewind => 'Walang mali';

  @override
  String get dust => 'Alikabok ng bituin';

  @override
  String get token => 'Token';

  @override
  String get free => 'Libre';

  @override
  String get shop => 'Tindahan';

  @override
  String get shopThemes => 'Mga tema';

  @override
  String get shopStars => 'Mga bituin';

  @override
  String get shopMoons => 'Mga buwan';

  @override
  String get shopColors => 'Mga kulay';

  @override
  String get helpers => 'Mga tulong';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Pahiwatig',
      'undo': 'Bawiin',
      'other': 'Walang mali',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ipinapakita ang susunod na hakbang at kung bakit; kung may mali sa board, iyon muna.',
      'undo': 'Binabawi ang huli mong galaw.',
      'other': 'Ibinabalik ang board sa huling pagkakataong tama ito lahat at binabawi ang mga galaw pagkatapos.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Mayroon ka: $n';
  }

  @override
  String get all => 'Lahat';

  @override
  String get confirmPurchase => 'Pagbili';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Bilhin · $count × $name · alikabok: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name kapalit ng alikabok ng bituin: $price. Kumpirmahin?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Naidagdag: $count × $name.';
  }

  @override
  String get colorFor => 'Kulay:';

  @override
  String get forStars => 'Mga bituin';

  @override
  String get forMoons => 'Mga buwan';

  @override
  String get usedOnStars => 'sa mga bituin';

  @override
  String get usedOnMoons => 'sa mga buwan';

  @override
  String usedOn(String where) {
    return 'Ginagamit $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'buwan',
      'other': 'bituin',
    });
    return 'Ginagamit ang kulay na ito sa mga $_temp0. Hindi puwedeng magkapareho ang kulay ng mga bituin at buwan.';
  }

  @override
  String get inventory => 'Imbentaryo';

  @override
  String get inUse => 'Ginagamit';

  @override
  String get owned => 'Sa iyo';

  @override
  String get use => 'Gamitin';

  @override
  String buyFor(int price) {
    return 'Bilhin · alikabok ng bituin: $price';
  }

  @override
  String get bought => 'Nabili at ginagamit.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Itsura: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Gabi',
      'sunset': 'Paglubog ng araw',
      'ocean': 'Karagatan',
      'forest': 'Gubat',
      'lavender': 'Lavender',
      'aurora': 'Hilagang liwanag',
      'desert': 'Disyerto',
      'glacier': 'Glacier',
      'nebula': 'Kalawakan',
      'coral': 'Bahura',
      'midnight': 'Hatinggabi',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Araw',
      'nova': 'Kislap',
      'polar': 'Bituing polar',
      'vega': 'Vega',
      'halo': 'Sinag na bilog',
      'aurora': 'Bukang-liwayway',
      'comet': 'Kometa',
      'zenith': 'Rurok',
      'ember': 'Baga',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirius',
      'dawn': 'Madaling-araw',
      'pulse': 'Pintig',
      'prism': 'Prisma',
      'cosmos': 'Kosmos',
      'flare': 'Ningas',
      'arctic': 'Yelo',
      'lotus': 'Lotus',
      'ion': 'Ion',
      'crown': 'Korona',
      'echo': 'Alingawngaw',
      'orbit': 'Orbit',
      'radiant': 'Ningning',
      'solstice': 'Solstisyo',
      'mirage': 'Malikmata',
      'nebula': 'Nebula',
      'photon': 'Photon',
      'celeste': 'Langit',
      'equinox': 'Ekinoks',
      'lumen': 'Liwanag',
      'quasar': 'Quasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Gasuklay',
      'dusk': 'Takipsilim',
      'eclipse': 'Eklipse',
      'tide': 'Taog',
      'selene': 'Kabilugan',
      'noctis': 'Kadiliman',
      'crescent': 'Bunganga',
      'velvet': 'Pelus',
      'indigo': 'Asul ng gabi',
      'twilight': 'Dapithapon',
      'dream': 'Panaginip',
      'misty': 'Maulap',
      'opal': 'Opal',
      'bluehour': 'Asul na oras',
      'iris': 'Iris',
      'astral': 'Mabituin',
      'rosemoon': 'Buwang rosas',
      'coral': 'Korales',
      'blush': 'Pamumula',
      'amethyst': 'Amatista',
      'lavender': 'Marmol',
      'marine': 'Dagat',
      'lagoon': 'Look',
      'mint': 'Simoy',
      'jade': 'Hade',
      'pearl': 'Perlas',
      'frost': 'Hamog na yelo',
      'silver': 'Pilak',
      'cloud': 'Bulak',
      'moonstone': 'Batong buwan',
      'horizon': 'Abot-tanaw',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Ginto',
      'cb692f6': 'Lila',
      'cfde047': 'Limon',
      'cfbbf24': 'Mirasol',
      'cf59e0b': 'Amber',
      'cd97706': 'Pulot',
      'cfdba74': 'Melokoton',
      'cfb923c': 'Dalandan',
      'cf97316': 'Kahel',
      'cff8a5b': 'Salmon',
      'cfb7185': 'Rosas',
      'cfda4af': 'Rosas na pulbos',
      'cf472b6': 'Pink',
      'cf0abfc': 'Orkidyas',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Liryo',
      'cc084fc': 'Amatista',
      'ca78bfa': 'Biyoleta',
      'c8b5cf6': 'Ubas',
      'ca5b4fc': 'Ulap',
      'c818cf8': 'Periwinkle',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Asul na yelo',
      'c60a5fa': 'Asul na langit',
      'c38bdf8': 'Dagat',
      'c0ea5e9': 'Sapiro',
      'c67e8f9': 'Aquamarine',
      'c22d3ee': 'Turkesa',
      'c5eead4': 'Berdeng tubig',
      'c2dd4bf': 'Lagusan',
      'c14b8a6': 'Asul-berde',
      'c6ee7b7': 'Mint',
      'c86efac': 'Usbong',
      'ca3e635': 'Dayap',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Berdeng tsaa',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x alikabok ng bituin · Manood ng ad';

  @override
  String dustAdOffer(int dust) {
    return 'Manood ng ad +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Nakakuha ka ng alikabok ng bituin: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Nadoble ang gantimpala: alikabok ng bituin +$dust.';
  }

  @override
  String get adUnavailable =>
      'Hindi ma-load ang ad ngayon. Subukan ulit mamaya.';

  @override
  String get privacyOptions => 'Mga opsyon sa privacy';

  @override
  String get notEnoughDust =>
      'Kulang ang alikabok ng bituin mo. Lumutas ng mga level para makakuha pa.';

  @override
  String get noMistakes => 'Walang mali, nasa tamang landas ang board mo.';

  @override
  String get alreadyChecked =>
      'Nasuri mo na ang board na ito. Gumawa muna ng bagong galaw.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Alikabok ng bituin: $dust · Pahiwatig: $hintTokens · Bawi: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Pahiwatig +$hints, Bawi +$undos';
  }

  @override
  String get settings => 'Mga setting';

  @override
  String get sfxVolume => 'Mga sound effect';

  @override
  String get darkTheme => 'Madilim na tema';

  @override
  String get vibration => 'Pag-vibrate';

  @override
  String get language => 'Wika';

  @override
  String get languageSoon => 'Malapit na';

  @override
  String get backToMenu => 'Bumalik sa pangunahing menu';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Bersyon $version';
  }

  @override
  String get tutorial => 'Tutorial';

  @override
  String get openTutorial => 'Buksan ang tutorial';

  @override
  String get skip => 'Laktawan';

  @override
  String get start => 'Simulan';

  @override
  String get tutorialWrong => 'Hindi pa, i-tap ulit nang isang beses.';

  @override
  String get tutorialWell => 'Galing!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'I-tap para ilagay',
      'pair': 'Hanggang dalawa lang na magkatabi',
      'lineFull': 'Kalahating bituin, kalahating buwan',
      'constraint': 'Ang mga tandang = at ×',
      'other': 'Handa ka na!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Bawat tap sa isang kahon ay binabago ito: walang laman → bituin → buwan. Maglagay ng bituin sa kumikinang na kahon.',
      'pair': 'Sa isang hanay o column, hindi puwedeng magkatabi ang tatlong magkaparehong simbolo. Kapag naipit ka, tutulong ang Pahiwatig: pindutin ang Pahiwatig sa ibaba.',
      'lineFull': 'Bawat hanay at column ay may 3 bituin at 3 buwan. Nagkamaling nalagyan ang hanay na ito ng ikaapat na buwan. Binabawi ng Bawiin ang huli mong galaw: pindutin ang Bawiin.',
      'constraint': 'Magkapareho ang mga kahong pinagdugtong ng =, magkaiba ang may ×. May mali sa huli mong dalawang galaw. Ibinabalik ng Walang mali ang board sa huling pagkakataong tama ito lahat: pindutin ang Walang mali.',
      'other': 'Bawat puzzle ay nalulutas sa lohika lamang, nang walang hula. Kasama mo ang Pahiwatig, Bawiin at Walang mali sa bawat level. Magsaya ka!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Ipinapakita ng Pahiwatig ang susunod na hakbang at kung bakit: hindi puwedeng tumabi ang ikatlong buwan sa dalawang may markang buwan. Maglagay ng bituin sa kumikinang na kahon.',
      'lineFull': 'Nabawi ang buwan. May 3 buwan na ang hanay; ano ang ilalagay sa huling kahon?',
      'constraint': 'Nabawi ang mga maling galaw. Buwan ang katabing kahon at may = sa pagitan nila; ano ang ilalagay sa kumikinang na kahon?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Mga tulong at gantimpala';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Sa bawat level, libre ka sa: pahiwatig $hints, bawi $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Kada $every level, ang unang paglutas ay nagbibigay ng pahiwatig +$hints at bawi +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Kapag naubos ang libreng gamit at mga token, ang mga tulong ay may bayad na alikabok ng bituin: pahiwatig $hint, bawi $undo, Walang mali $rewind. Puwede mo rin silang bilhin nang maaga sa tab na Mga tulong sa tindahan.';
  }

  @override
  String get helperRuleCheck =>
      'Hindi sinusuri ng Walang mali ang parehong board nang dalawang beses; gumawa ng bagong galaw bago ito gamitin ulit.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Ang unang paglutas ng bagong level ay nagbibigay ng alikabok ng bituin: $reward, at +$bonus pa kung walang pahiwatig. Ang mga hamon ay nagbibigay ng $multiplier beses na dami.';
  }

  @override
  String get statsTitle => 'Mga istatistika';

  @override
  String get statSolved => 'Nalutas';

  @override
  String get statBest => 'Pinakamabilis na oras';

  @override
  String get statAverage => 'Karaniwan';

  @override
  String get statNoHints => 'Nalutas nang walang pahiwatig';

  @override
  String get statLevel => 'Kasalukuyang level';

  @override
  String get statTotal => 'Kabuuang oras';

  @override
  String get statHintsUsed => 'Nagamit na pahiwatig';

  @override
  String get statFewestMoves => 'Pinakakaunting galaw';

  @override
  String get statAverageMoves => 'Karaniwang galaw';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Bagong record!';

  @override
  String get record => 'Record';

  @override
  String get statsEmpty =>
      'Wala pang nalulutas na level. Lalabas dito ang mga istatistika mo pagkatapos ng unang level.';

  @override
  String get rule1 =>
      'Maglagay ng bituin o buwan sa bawat kahon. Binabago ito ng bawat tap: walang laman → bituin → buwan → walang laman.';

  @override
  String get rule2 =>
      'Sa isang hanay o column, hanggang dalawang magkaparehong simbolo lang ang puwedeng magkatabi.';

  @override
  String get rule3 => 'Bawat hanay at column ay may 3 bituin at 3 buwan.';

  @override
  String get rule4 =>
      'Dapat magkapareho ang mga kahong pinagdugtong ng =, at magkaiba ang may ×.';

  @override
  String get rule5 =>
      'Bawat puzzle ay malulutas sa lohika lamang, nang walang hula. Kapag naipit ka, ipinapakita ng Pahiwatig ang susunod na hakbang at kung bakit.';

  @override
  String get hintThreeInARow =>
      'Hindi puwedeng magkatabi ang tatlong magkaparehong simbolo. Palitan ang isa sa mga may markang kahon.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'hanay',
      'other': 'column',
    });
    return 'Dapat may 3 bituin at 3 buwan ang bawat hanay at column. Masyadong marami ang simbolong ito sa may markang $_temp0.';
  }

  @override
  String get hintSameBroken =>
      'Dapat magkapareho ang simbolo ng mga kahong pinagdugtong ng =.';

  @override
  String get hintDifferentBroken =>
      'Dapat magkaiba ang simbolo ng mga kahong pinagdugtong ng ×.';

  @override
  String get hintWrongCell =>
      'Mali ang may markang kahon. Walang nilalabag na patakaran ngayon, pero hindi malulutas ang puzzle sa simbolong ito. Burahin ang kahon.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'bituin',
      'other': 'buwan',
    });
    return 'Dapat $_temp0 ang may markang kahon.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'bituin',
      'other': 'buwan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'bituin',
      'other': 'buwan',
    });
    return 'May dalawang $_temp0 na magkatabi. Bawal ang tatlong sunod-sunod, kaya dapat $_temp1 ang may markang kahon.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'bituin',
      'other': 'buwan',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'bituin',
      'other': 'buwan',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'bituin',
      'other': 'buwan',
    });
    return 'Iisang puwang lang ang nasa pagitan ng dalawang $_temp0. Kapag $_temp1 ang inilagay doon, magiging tatlong sunod-sunod, kaya dapat $_temp2 ang may markang kahon.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'Bituin',
      'other': 'Buwan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'bituin',
      'other': 'buwan',
    });
    return 'Ang tandang = ay nangangahulugang magkapareho ang dalawang kahon. $_temp0 ang katabi nito, kaya dapat $_temp1 din ang may markang kahon.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'Bituin',
      'other': 'Buwan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'bituin',
      'other': 'buwan',
    });
    return 'Ang tandang × ay nangangahulugang magkaiba ang dalawang kahon. $_temp0 ang katabi nito, kaya dapat $_temp1 ang may markang kahon.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'bituin',
      'other': 'buwan',
    });
    String _temp1 = intl.Intl.selectLogic(line, {
      'row': 'hanay',
      'other': 'column',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'bituin',
      'other': 'buwan',
    });
    return 'May 3 $_temp0 na ang $_temp1 na ito. Dapat $_temp2 ang natitirang mga kahon.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'hanay',
      'other': 'column',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'bituin',
      'other': 'buwan',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'hanay',
      'other': 'column',
    });
    return 'Sa bawat paraan ng pagpuno sa $_temp0 na ito ayon sa patakaran, $_temp1 ang napupunta sa may markang kahon. Pag-isipan nang sabay ang mga puwang at tanda sa $_temp2.';
  }

  @override
  String get daily => 'Pang-araw-araw na puzzle';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Pang-araw-araw na puzzle · $difficulty';
  }

  @override
  String get continueDaily => 'Ituloy ang pang-araw-araw na puzzle';

  @override
  String todaysRanking(int rank) {
    return 'Ranggo ngayon · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Bagong puzzle sa loob ng $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours oras $minutes min';
  }

  @override
  String get difficultyEasy => 'Madali';

  @override
  String get difficultyMedium => 'Katamtaman';

  @override
  String get difficultyHard => 'Mahirap';

  @override
  String get dailyLabel => 'Araw-araw';

  @override
  String get dailyStartBody =>
      'Ang unang subok mo lang ang bibilangin. Hihinto ang orasan habang wala ka sa puzzle.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Mga tulong sa puzzle na ito: Pahiwatig ×$hints, Bawiin ×$undos. Walang Walang mali.';
  }

  @override
  String get dailyStart => 'Simulan';

  @override
  String get dailyOfflineTitle => 'Walang internet';

  @override
  String get dailyOfflineBody =>
      'Kailangan ng internet ang pang-araw-araw na puzzle. Subukan ulit kapag online ka na.';

  @override
  String get dailyNotReady =>
      'Hindi pa handa ang puzzle ngayong araw. Subukan ulit mamaya.';

  @override
  String get dailyClosed =>
      'Sarado na ang puzzle ng araw na ito. Magsisimula ang susunod sa 00:00 UTC.';

  @override
  String get dailyFailed => 'May nangyaring mali. Subukan ulit mamaya.';

  @override
  String get dailyHelperUsedUp =>
      'Ubos na ang tulong na ito para sa puzzle ngayong araw.';

  @override
  String get profileNameTitle => 'Pangalan sa profile';

  @override
  String profileNameBody(int min, int max) {
    return 'Makikita ng iba ang pangalang ito sa leaderboard. $min–$max letra o numero, may iisang espasyo sa pagitan ng mga salita.';
  }

  @override
  String get profileNameHint => 'Pangalan mo';

  @override
  String get profileNameInvalid =>
      'Hindi tugma sa mga patakaran ang pangalang ito.';

  @override
  String get save => 'I-save';

  @override
  String get dailySending => 'Ipinapadala ang resulta mo…';

  @override
  String get dailySendFailed =>
      'Hindi maipadala ang resulta mo. Ipapadala ito kapag online ka na.';

  @override
  String get retry => 'Subukan ulit';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Puwesto mo: $rank sa $players';
  }

  @override
  String get leaderboard => 'Leaderboard';

  @override
  String get leaderboardToday => 'Ngayon';

  @override
  String get leaderboardYesterday => 'Kahapon';

  @override
  String get leaderboardNote => 'Nagpapalit ang araw sa 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Wala pang nakalutas nito.';

  @override
  String get leaderboardNotPlayed =>
      'Hindi mo nalutas ang puzzle ng araw na ito.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Premyo sa top 3: $first / $second / $third alikabok ng bituin';
  }

  @override
  String get streakTitle => 'Araw-araw na streak';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n araw',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Freeze: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Lutasin ang pang-araw-araw na puzzle araw-araw para humaba ang streak mo. Sinasalba ng freeze ang araw na nalampasan pero hindi ito dagdag sa streak. Tuwing $week araw, makakakuha ka ng +$bonus alikabok ng bituin.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Lumutas ng $solves pang pang-araw-araw na puzzle para makakuha ng freeze.';
  }

  @override
  String get streakFreezeFull =>
      'Puno na ang mga freeze mo. Magsisimulang mag-ipon ng bago kapag gumamit ka ng isa.';

  @override
  String get prizeTitle => 'Binabati kita!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Pang-#$rank ka sa pang-araw-araw na puzzle kahapon! +$dust alikabok ng bituin';
  }

  @override
  String get freezeName => 'Streak freeze';

  @override
  String freezeInfo(int max) {
    return 'Pinapanatili ang araw-araw na streak mo kapag may nalampasan kang araw. Hanggang $max ang puwede mong hawakan.';
  }

  @override
  String get freezeBuy => 'Bilhin';

  @override
  String freezeConfirm(int price) {
    return 'Bumili ng 1 streak freeze sa halagang $price alikabok ng bituin?';
  }

  @override
  String get freezeBought => 'Nabili ang streak freeze.';

  @override
  String get profileName => 'Pangalan sa profile';

  @override
  String get change => 'Palitan';

  @override
  String freezeFull(int max) {
    return 'Hanggang $max freeze lang ang puwede mong hawakan.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'I-link';

  @override
  String get linkedGooglePlay => 'Naka-link';

  @override
  String get linkedGooglePlayDone =>
      'Naka-link na sa Google Play ang profile mo. I-link din sa bagong phone at sasama ang pangalan, streak at progreso mo.';

  @override
  String get linkedGooglePlaySwitched =>
      'Lumipat sa profile ng Google Play account na ito.';

  @override
  String get linkFailed => 'Hindi ma-link sa Google Play. Subukan ulit.';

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
  String get unlinkTitle => 'I-unlink ang Google Play?';

  @override
  String get unlinkBody =>
      'Mananatili sa phone na ito ang progreso mo; ang cloud save, pangalan at streak mo ay mananatili sa Google Play account. Para magpalit ng account, palitan muna ang account sa Play Games app, saka i-tap ulit ang I-link dito.';

  @override
  String get unlink => 'I-unlink';

  @override
  String get unlinkDone => 'Na-unlink na ang Google Play.';

  @override
  String get adFreeActive => 'Walang ads';

  @override
  String get redeemCode => 'Mag-redeem ng code';

  @override
  String get redeemCodeBody =>
      'I-type ang code na ibinigay sa iyo. Isang beses lang gumagana ang bawat code sa bawat account.';

  @override
  String get redeem => 'I-redeem';

  @override
  String get codeInvalid =>
      'Hindi valid ang code na ito. Suriin ang mga letra.';

  @override
  String get codeAlreadyUsed => 'Nagamit mo na ang code na ito.';

  @override
  String get codeUsedUp => 'Ubos na ang code na ito.';

  @override
  String get codeExpired => 'Expired na ang code na ito.';

  @override
  String get codeOffline => 'Kailangan ng internet para mag-redeem ng code.';

  @override
  String get codeRedeemed => 'Na-redeem ang code';

  @override
  String codeRewardDust(int dust) {
    return '+$dust alikabok ng bituin';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Inalis ang ads';

  @override
  String codeRewardItem(String name) {
    return 'Bago: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Nasa iyo na ang lahat ng ibinibigay ng code na ito.';

  @override
  String get codeAdFreeLinkTip =>
      'I-link ang Google Play (Mga setting) at sasama sa bagong phone ang paglalaro nang walang ads.';

  @override
  String get shopDust => 'Alikabok';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString alikabok ng bituin';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% dagdag';
  }

  @override
  String get removeAds => 'Alisin ang ads';

  @override
  String get removeAdsBody =>
      'Wala nang ads sa pagitan ng mga level. Nananatili sa Google account mo, pati sa bagong phone.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Naidagdag ang $dustString alikabok ng bituin.';
  }

  @override
  String get storePending =>
      'Nakabinbin ang bayad. Idadagdag ito kapag natuloy na.';

  @override
  String get storeFailed => 'Hindi natuloy ang pagbili. Subukan ulit.';

  @override
  String get storeUnavailable =>
      'Hindi puwedeng bumili ngayon. Tiyaking naka-install at updated ang Google Play Store.';

  @override
  String get dailyReminder => 'Araw-araw na paalala';

  @override
  String get reminderTitle => 'Handa na ang bagong pang-araw-araw na puzzle';

  @override
  String get reminderBody => 'Naghihintay sa iyo ang puzzle ngayong araw.';

  @override
  String reminderBodyStreak(int count) {
    return 'Ituloy ang $count-araw na streak mo!';
  }

  @override
  String get reminderAskTitle => 'Paalalahanan ka bukas?';

  @override
  String get reminderAskBody =>
      'Puwede kaming magpadala ng notification kapag handa na ang susunod na pang-araw-araw na puzzle. Puwede mo itong i-off sa Mga setting anumang oras.';

  @override
  String get reminderAskYes => 'Oo, paalalahanan ako';

  @override
  String get reminderAskNo => 'Hindi muna';

  @override
  String get reminderDenied =>
      'Naka-off ang notifications ng app na ito. Puwede mo itong payagan sa settings ng phone.';

  @override
  String get cloudSaveTitle => 'May nakitang cloud save';

  @override
  String get cloudSaveBody =>
      'May ibang progresong naka-save sa Google Play account na ito. Alin ang gusto mong panatilihin? Papalitan ang isa.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: Level $level · $dust alikabok ng bituin';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Phone na ito: Level $level · $dust alikabok ng bituin';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'Phone na ito';

  @override
  String cloudSaveRestored(int level) {
    return 'Na-load ang cloud save: Level $level.';
  }

  @override
  String get deleteAccount => 'Burahin ang account ko';

  @override
  String get deleteAccountTitle => 'Burahin ang account mo?';

  @override
  String get deleteAccountBody =>
      'Mabubura ang pangalan sa profile, streak, cloud save at mga row mo sa leaderboard. Mananatili sa phone na ito ang progreso mo sa level at ang alikabok ng bituin. Hindi na ito maibabalik.';

  @override
  String get deleteAccountDone => 'Nabura na ang account mo.';

  @override
  String get delete => 'Burahin';

  @override
  String dailyServerError(String code) {
    return 'May problema sa server ($code). Subukan ulit mamaya.';
  }
}
