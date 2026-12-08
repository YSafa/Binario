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
