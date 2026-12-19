// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hausa (`ha`).
class AppLocalizationsHa extends AppLocalizations {
  AppLocalizationsHa([String locale = 'ha']) : super(locale);

  @override
  String get subtitle => 'Wasan wasa ƙwaƙwalwa na taurari da watanni';

  @override
  String get play => 'Yi wasa';

  @override
  String get continueGame => 'Ci gaba';

  @override
  String get howToPlay => 'Yadda ake wasa';

  @override
  String get ok => 'To';

  @override
  String get back => 'Koma';

  @override
  String level(int n) {
    return 'Mataki $n';
  }

  @override
  String playLevel(int n) {
    return 'Yi wasa · Mataki $n';
  }

  @override
  String continueLevel(int n) {
    return 'Ci gaba · Mataki $n';
  }

  @override
  String get levels => 'Matakai';

  @override
  String get levelNotSolved => 'Ba a warware ba tukuna';

  @override
  String get levelNoRecord =>
      'Wannan mataki bai da tarihi tukuna. Sake warware shi don ganin ɗaya a nan.';

  @override
  String get recordTime => 'Mafi kyawun lokaci';

  @override
  String get recordMoves => 'Mafi ƙarancin motsi';

  @override
  String get recordNoHints => 'Ba tare da alama ba';

  @override
  String get yes => 'Ee';

  @override
  String get no => 'A\'a';

  @override
  String get cancel => 'Soke';

  @override
  String get abandonTitle => 'Matakin da bai ƙare ba';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Mataki $unfinished bai ƙare ba. Ka bar shi ka buɗe mataki $next? Ci gaban da ke matakin da bai ƙare ba zai ɓace.';
  }

  @override
  String get challenge => 'Ƙalubale ✦';

  @override
  String get challengeBody =>
      'Wannan mataki yana buƙatar ƙarin tunani kaɗan: wataƙila sai ka duba layi ko ginshiƙi gaba ɗaya a lokaci ɗaya.';

  @override
  String get time => 'Lokaci';

  @override
  String get moves => 'Motsi';

  @override
  String get levelLabel => 'Mataki';

  @override
  String get hints => 'Alamomi';

  @override
  String get winTitle => 'An warware wasan';

  @override
  String get nextLevel => 'Mataki na gaba';

  @override
  String get mainMenu => 'Babban menu';

  @override
  String get hint => 'Alama';

  @override
  String get hintTitle => 'Alama';

  @override
  String get hintMistakeTitle => 'Akwai kuskure';

  @override
  String get applyHint => 'Saka';

  @override
  String get clearCell => 'Goge';

  @override
  String get close => 'Rufe';

  @override
  String get undo => 'Mayar';

  @override
  String get restart => 'Sake farawa';

  @override
  String get rewind => 'Ba kuskure';

  @override
  String get dust => 'Ƙurar taurari';

  @override
  String get token => 'Tikiti';

  @override
  String get free => 'Kyauta';

  @override
  String get shop => 'Shago';

  @override
  String get shopThemes => 'Jigogi';

  @override
  String get shopStars => 'Taurari';

  @override
  String get shopMoons => 'Watanni';

  @override
  String get shopColors => 'Launuka';

  @override
  String get helpers => 'Mataimaka';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Alama',
      'undo': 'Mayar',
      'other': 'Ba kuskure',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Yana nuna mataki na gaba da dalilinsa; idan akwai kuskure a allo, wannan da farko.',
      'undo': 'Yana mayar da motsinka na ƙarshe.',
      'other': 'Yana mayar da allo zuwa lokacin ƙarshe da ya yi daidai gaba ɗaya, kuma yana mayar da motsin da suka biyo baya.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Kana da: $n';
  }

  @override
  String get all => 'Duka';

  @override
  String get confirmPurchase => 'Saye';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Saya · $count × $name · ƙura: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name da ƙurar taurari: $price. Ka tabbatar?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'An ƙara: $count × $name.';
  }

  @override
  String get colorFor => 'Launi:';

  @override
  String get forStars => 'Taurari';

  @override
  String get forMoons => 'Watanni';

  @override
  String get usedOnStars => 'a kan taurari';

  @override
  String get usedOnMoons => 'a kan watanni';

  @override
  String usedOn(String where) {
    return 'Ana amfani da shi $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'watanni',
      'other': 'taurari',
    });
    return 'Ana amfani da wannan launi a kan $_temp0. Taurari da watanni ba za su iya zama launi ɗaya ba.';
  }

  @override
  String get inventory => 'Kaya';

  @override
  String get inUse => 'Ana amfani';

  @override
  String get owned => 'Naka';

  @override
  String get use => 'Yi amfani';

  @override
  String buyFor(int price) {
    return 'Saya · ƙurar taurari: $price';
  }

  @override
  String get bought => 'An saya kuma ana amfani da shi.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Kamanni: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Dare',
      'sunset': 'Faɗuwar rana',
      'ocean': 'Teku',
      'forest': 'Daji',
      'lavender': 'Lavender',
      'aurora': 'Hasken arewa',
      'desert': 'Hamada',
      'glacier': 'Ƙanƙara',
      'nebula': 'Taurarin sama',
      'coral': 'Duwatsun teku',
      'midnight': 'Tsakar dare',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Rana',
      'nova': 'Walƙiya',
      'polar': 'Tauraron arewa',
      'vega': 'Vega',
      'halo': 'Zoben haske',
      'aurora': 'Asuba',
      'comet': 'Tauraro mai wutsiya',
      'zenith': 'Ƙololuwa',
      'ember': 'Garwashi',
      'astra': 'Astra',
      'lyra': 'Garaya',
      'sirius': 'Sirius',
      'dawn': 'Alfijir',
      'pulse': 'Bugun zuciya',
      'prism': 'Firizim',
      'cosmos': 'Duniya',
      'flare': 'Harshen wuta',
      'arctic': 'Sanyi',
      'lotus': 'Furen lotus',
      'ion': 'Ayon',
      'crown': 'Rawani',
      'echo': 'Amsa kuwwa',
      'orbit': 'Kewaye',
      'radiant': 'Haske mai ƙarfi',
      'solstice': 'Tsayuwar rana',
      'mirage': 'Ƙawalwal',
      'nebula': 'Gajimaren taurari',
      'photon': 'Foton',
      'celeste': 'Sama',
      'equinox': 'Daidaiton dare da rana',
      'lumen': 'Haske',
      'quasar': 'Kwasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Jinjirin wata',
      'dusk': 'Magariba',
      'eclipse': 'Husufi',
      'tide': 'Kogin teku',
      'selene': 'Cikakken wata',
      'noctis': 'Duhu',
      'crescent': 'Rami',
      'velvet': 'Karammiski',
      'indigo': 'Shuɗin dare',
      'twilight': 'Yamma',
      'dream': 'Mafarki',
      'misty': 'Hazo',
      'opal': 'Opal',
      'bluehour': 'Sa\'ar shuɗi',
      'iris': 'Iris',
      'astral': 'Mai taurari',
      'rosemoon': 'Watan fure',
      'coral': 'Murjani',
      'blush': 'Ja-ja',
      'amethyst': 'Amethyst',
      'lavender': 'Marmara',
      'marine': 'Ruwa',
      'lagoon': 'Mashigi',
      'mint': 'Iska mai laushi',
      'jade': 'Jade',
      'pearl': 'Lu\'u-lu\'u',
      'frost': 'Raɓa mai sanyi',
      'silver': 'Azurfa',
      'cloud': 'Auduga',
      'moonstone': 'Dutsen wata',
      'horizon': 'Sararin sama',
      'aether': 'Ether',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Zinariya',
      'cb692f6': 'Shunayya',
      'cfde047': 'Lemo',
      'cfbbf24': 'Furen rana',
      'cf59e0b': 'Amber',
      'cd97706': 'Zuma',
      'cfdba74': 'Peach',
      'cfb923c': 'Tanjarin',
      'cf97316': 'Lemu',
      'cff8a5b': 'Kifin salmon',
      'cfb7185': 'Fure',
      'cfda4af': 'Ruwan hoda mai laushi',
      'cf472b6': 'Ruwan hoda',
      'cf0abfc': 'Orchid',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Lilac',
      'cc084fc': 'Amethyst mai launi',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Inabi',
      'ca5b4fc': 'Gajimare',
      'c818cf8': 'Periwinkle',
      'c7c83fd': 'Iris mai launi',
      'c6366f1': 'Baba',
      'c93c5fd': 'Shuɗin ƙanƙara',
      'c60a5fa': 'Shuɗin sama',
      'c38bdf8': 'Teku',
      'c0ea5e9': 'Saffir',
      'c67e8f9': 'Aquamarine',
      'c22d3ee': 'Firoza',
      'c5eead4': 'Koren ruwa',
      'c2dd4bf': 'Tafki',
      'c14b8a6': 'Shuɗi-kore',
      'c6ee7b7': 'Na\'a-na\'a',
      'c86efac': 'Tsiro',
      'ca3e635': 'Lemun tsami',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Koren shayi',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x ƙurar taurari · Kalli talla';

  @override
  String dustAdOffer(int dust) {
    return 'Kalli talla +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Ka sami ƙurar taurari: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'An ninka lada: ƙurar taurari +$dust.';
  }

  @override
  String get adUnavailable =>
      'Ba a iya loda talla yanzu ba. Sake gwadawa nan ba da jimawa ba.';

  @override
  String get privacyOptions => 'Zaɓuɓɓukan sirri';

  @override
  String get notEnoughDust =>
      'Ba ka da isasshen ƙurar taurari. Warware matakai don samun ƙari.';

  @override
  String get noMistakes => 'Babu kuskure, allonka yana kan hanya madaidaiciya.';

  @override
  String get alreadyChecked =>
      'Ka riga ka duba wannan allo. Fara da sabon motsi.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Ƙurar taurari: $dust · Alamomi: $hintTokens · Mayarwa: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Alamomi +$hints, Mayarwa +$undos';
  }

  @override
  String get settings => 'Saituna';

  @override
  String get sfxVolume => 'Tasirin sauti';

  @override
  String get darkTheme => 'Jigo mai duhu';

  @override
  String get vibration => 'Girgiza';

  @override
  String get language => 'Harshe';

  @override
  String get languageSoon => 'Nan ba da jimawa ba';

  @override
  String get backToMenu => 'Koma babban menu';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Siga $version';
  }

  @override
  String get tutorial => 'Koyarwa';

  @override
  String get openTutorial => 'Buɗe koyarwa';

  @override
  String get skip => 'Tsallake';

  @override
  String get start => 'Fara';

  @override
  String get tutorialWrong => 'Ba tukuna ba, sake taɓawa sau ɗaya.';

  @override
  String get tutorialWell => 'Madalla!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Taɓa don saka',
      'pair': 'Biyu kawai a jere',
      'lineFull': 'Rabi taurari, rabi watanni',
      'constraint': 'Alamomin = da ×',
      'other': 'Ka shirya!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Kowace taɓawa a akwati tana canza shi: fanko → tauraro → wata. Saka tauraro a akwatin da ke haskakawa.',
      'pair': 'A layi ko ginshiƙi, alamomi uku iri ɗaya ba za su iya kasancewa a jere ba. Idan ka makale, Alama tana taimakawa: danna maɓallin Alama a ƙasa.',
      'lineFull': 'Kowane layi da ginshiƙi yana da taurari 3 da watanni 3. An saka wata na huɗu a wannan layi bisa kuskure. Mayar tana mayar da motsinka na ƙarshe: danna maɓallin Mayar.',
      'constraint': 'Akwatunan da = ya haɗa iri ɗaya ne, waɗanda × ya haɗa sun bambanta. Akwai kuskure a motsinka biyu na ƙarshe. Ba kuskure yana mayar da allo zuwa lokacin ƙarshe da ya yi daidai gaba ɗaya: danna maɓallin Ba kuskure.',
      'other': 'Kowane wasa ana warware shi da hankali kawai, ba tare da hasashe ba. Alama, Mayar da Ba kuskure suna tare da kai a kowane mataki. Ji daɗi!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Alama tana nuna mataki na gaba da dalilinsa: wata na uku ba zai iya kasancewa kusa da watanni biyu da aka yi wa alama ba. Saka tauraro a akwatin da ke haskakawa.',
      'lineFull': 'An mayar da watan. Layin yana da watanni 3 riga; me ya kamata ya shiga akwati na ƙarshe?',
      'constraint': 'An mayar da motsin da ba daidai ba. Akwatin maƙwabci wata ne kuma akwai = tsakaninsu; me ya kamata ya shiga akwatin da ke haskakawa?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Mataimaka da lada';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'A kowane mataki kana da kyauta: alamomi $hints, mayarwa $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Kowane mataki $every, warwarewa ta farko tana ba ka alamomi +$hints da mayarwa +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Idan amfani na kyauta da tikiti sun ƙare, mataimaka suna biyan ƙurar taurari: alama $hint, mayarwa $undo, Ba kuskure $rewind. Za ka iya saya su tun da wuri a shafin Mataimaka na shago.';
  }

  @override
  String get helperRuleCheck =>
      'Ba kuskure ba ya duba allo ɗaya sau biyu; yi sabon motsi kafin ka sake amfani da shi.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Warware sabon mataki a karon farko yana ba ka ƙurar taurari: $reward, da ƙarin +$bonus ba tare da alama ba. Ƙalubale suna ba da ninki $multiplier.';
  }

  @override
  String get statsTitle => 'Ƙididdiga';

  @override
  String get statSolved => 'An warware';

  @override
  String get statBest => 'Mafi kyawun lokaci';

  @override
  String get statAverage => 'Matsakaici';

  @override
  String get statNoHints => 'An warware ba tare da alama ba';

  @override
  String get statLevel => 'Matakin yanzu';

  @override
  String get statTotal => 'Jimlar lokaci';

  @override
  String get statHintsUsed => 'Alamomin da aka yi amfani da su';

  @override
  String get statFewestMoves => 'Mafi ƙarancin motsi';

  @override
  String get statAverageMoves => 'Matsakaicin motsi';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (M$level)';
  }

  @override
  String get newRecord => 'Sabon tarihi!';

  @override
  String get record => 'Tarihi';

  @override
  String get statsEmpty =>
      'Babu matakin da aka warware tukuna. Ƙididdigarka za ta bayyana a nan bayan mataki na farko.';

  @override
  String get rule1 =>
      'Saka tauraro ko wata a kowane akwati. Kowace taɓawa tana canza shi: fanko → tauraro → wata → fanko.';

  @override
  String get rule2 =>
      'A layi ko ginshiƙi, alamomi biyu iri ɗaya kawai za su iya kasancewa a jere.';

  @override
  String get rule3 => 'Kowane layi da ginshiƙi yana da taurari 3 da watanni 3.';

  @override
  String get rule4 =>
      'Akwatunan da = ya haɗa dole su zama iri ɗaya, waɗanda × ya haɗa dole su bambanta.';

  @override
  String get rule5 =>
      'Ana iya warware kowane wasa da hankali kawai, ba tare da hasashe ba. Idan ka makale, Alama tana nuna maka mataki na gaba da dalilinsa.';

  @override
  String get hintThreeInARow =>
      'Alamomi uku iri ɗaya ba za su iya kasancewa a jere ba. Canza ɗaya daga cikin akwatunan da aka yi wa alama.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Layin',
      'other': 'Ginshiƙin',
    });
    return 'Kowane layi da ginshiƙi dole ya kasance da taurari 3 da watanni 3. $_temp0 da aka yi wa alama yana da wannan alama da yawa.';
  }

  @override
  String get hintSameBroken =>
      'Akwatunan da = ya haɗa dole su kasance da alama ɗaya.';

  @override
  String get hintDifferentBroken =>
      'Akwatunan da × ya haɗa dole su kasance da alamomi daban-daban.';

  @override
  String get hintWrongCell =>
      'Akwatin da aka yi wa alama ba daidai ba ne. Babu dokar da aka karya yanzu, amma da wannan alama ba za a iya warware wasan ba. Goge akwatin.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'tauraro',
      'other': 'wata',
    });
    return 'Akwatin da aka yi wa alama dole ya zama $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'taurari',
      'other': 'watanni',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'tauraro',
      'other': 'wata',
    });
    return 'Akwai $_temp0 biyu a jere. Uku a jere ba a yarda ba, don haka akwatin da aka yi wa alama dole ya zama $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'taurari',
      'other': 'watanni',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'Tauraro',
      'other': 'Wata',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'tauraro',
      'other': 'wata',
    });
    return 'Fili ɗaya kawai ke tsakanin $_temp0 biyu. $_temp1 a can zai sa uku a jere, don haka akwatin da aka yi wa alama dole ya zama $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'tauraro',
      'other': 'wata',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'tauraro',
      'other': 'wata',
    });
    return 'Alamar = tana nufin akwatuna biyun iri ɗaya ne. Maƙwabcinsa $_temp0 ne, don haka akwatin da aka yi wa alama shi ma dole ya zama $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'tauraro',
      'other': 'wata',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'tauraro',
      'other': 'wata',
    });
    return 'Alamar × tana nufin akwatuna biyun sun bambanta. Maƙwabcinsa $_temp0 ne, don haka akwatin da aka yi wa alama dole ya zama $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'layin',
      'other': 'ginshiƙin',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'taurari',
      'other': 'watanni',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'taurari',
      'other': 'watanni',
    });
    return 'Wannan $_temp0 yana da $_temp1 3 riga. Sauran akwatuna dole su zama $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'layin',
      'other': 'ginshiƙin',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'tauraro',
      'other': 'wata',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'layin',
      'other': 'ginshiƙin',
    });
    return 'Duk hanyar cike wannan $_temp0 bisa ƙa\'ida tana saka $_temp1 a akwatin da aka yi wa alama. Ka yi tunani game da filayen da alamomin $_temp2 tare.';
  }

  @override
  String get daily => 'Wasan yau da kullum';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Wasan yau da kullum · $difficulty';
  }

  @override
  String get continueDaily => 'Ci gaba da wasan yau da kullum';

  @override
  String todaysRanking(int rank) {
    return 'Matsayin yau · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Sabon wasa cikin $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return 'awa $hours minti $minutes';
  }

  @override
  String get difficultyEasy => 'Mai sauƙi';

  @override
  String get difficultyMedium => 'Matsakaici';

  @override
  String get difficultyHard => 'Mai wuya';

  @override
  String get dailyLabel => 'Kullum';

  @override
  String get dailyStartBody =>
      'Ƙoƙarinka na farko kaɗai ne ake ƙirgawa. Agogo yana tsayawa lokacin da ba ka cikin wasan.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Mataimaka a wannan wasa: Alama ×$hints, Mayar ×$undos. Babu Ba kuskure.';
  }

  @override
  String get dailyStart => 'Fara';

  @override
  String get dailyOfflineTitle => 'Babu intanet';

  @override
  String get dailyOfflineBody =>
      'Wasan yau da kullum yana buƙatar haɗin intanet. Sake gwadawa idan ka shiga intanet.';

  @override
  String get dailyNotReady =>
      'Wasan yau bai shirya ba tukuna. Sake gwadawa nan gaba kaɗan.';

  @override
  String get dailyClosed =>
      'An rufe wasan wannan rana. Na gaba zai fara da 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Wani abu ya faru ba daidai ba. Sake gwadawa nan gaba kaɗan.';

  @override
  String get dailyHelperUsedUp => 'Wannan mataimaki ya ƙare don wasan yau.';

  @override
  String get profileNameTitle => 'Sunan bayanin martaba';

  @override
  String profileNameBody(int min, int max) {
    return 'Wasu suna ganin wannan suna a allon jagorori. Haruffa ko lambobi $min–$max, da sarari ɗaya tsakanin kalmomi.';
  }

  @override
  String get profileNameHint => 'Sunanka';

  @override
  String get profileNameInvalid => 'Wannan suna bai dace da ƙa\'idodi ba.';

  @override
  String get save => 'Ajiye';

  @override
  String get dailySending => 'Ana aika sakamakonka…';

  @override
  String get dailySendFailed =>
      'Ba a iya aika sakamakonka ba. Za a aika shi da zarar ka shiga intanet.';

  @override
  String get retry => 'Sake gwadawa';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Matsayinka: $rank cikin $players';
  }

  @override
  String get leaderboard => 'Allon jagorori';

  @override
  String get leaderboardToday => 'Yau';

  @override
  String get leaderboardYesterday => 'Jiya';

  @override
  String get leaderboardNote => 'Rana tana canzawa da 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Babu wanda ya warware shi tukuna.';

  @override
  String get leaderboardNotPlayed => 'Ba ka warware wasan wannan rana ba.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Kyaututtuka ga 3 na farko: $first / $second / $third ƙurar taurari';
  }

  @override
  String get streakTitle => 'Jerin kwanaki';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'kwanaki $n',
      one: 'kwana 1',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Daskarewa: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Warware wasan yau da kullum kowace rana don jerinka ya ƙaru. Daskarewa tana ceton ranar da ka rasa amma ba ta ƙara wa jerin ba. Duk bayan kwanaki $week kana samun +$bonus ƙurar taurari.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Warware ƙarin wasannin yau da kullum $solves don samun daskarewa.';
  }

  @override
  String get streakFreezeFull =>
      'Daskarewarka ta cika. Sabuwa za ta fara taruwa da zarar ka yi amfani da ɗaya.';

  @override
  String get prizeTitle => 'Barka da nasara!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Ka zo na #$rank a wasan yau da kullum na jiya! +$dust ƙurar taurari';
  }

  @override
  String get freezeName => 'Daskarewar jeri';

  @override
  String freezeInfo(int max) {
    return 'Tana kiyaye jerin kwanakinka idan ka rasa rana. Za ka iya riƙe har $max.';
  }

  @override
  String get freezeBuy => 'Saya';

  @override
  String freezeConfirm(int price) {
    return 'Ka sayi daskarewar jeri 1 da ƙurar taurari $price?';
  }

  @override
  String get freezeBought => 'An sayi daskarewar jeri.';

  @override
  String get profileName => 'Sunan bayanin martaba';

  @override
  String get change => 'Canza';

  @override
  String freezeFull(int max) {
    return 'Za ka iya riƙe daskarewa $max kawai.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Haɗa';

  @override
  String get linkedGooglePlay => 'An haɗa';

  @override
  String get linkedGooglePlayDone =>
      'An haɗa bayanin martabarka da Google Play. Haɗa shi a sabuwar waya ma, sunanka, jerinka da ci gabanka za su biyo ka.';

  @override
  String get linkedGooglePlaySwitched =>
      'An koma bayanin martabar wannan asusun Google Play.';

  @override
  String get linkFailed => 'Ba a iya haɗawa da Google Play ba. Sake gwadawa.';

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
  String get unlinkTitle => 'Cire haɗin Google Play?';

  @override
  String get unlinkBody =>
      'Ci gabanka yana nan a wannan waya; ajiyar gajimare, sunanka da jerinka suna nan tare da asusun Google Play. Don canza asusu, fara canza asusun a manhajar Play Games, sannan ka sake taɓa Haɗa a nan.';

  @override
  String get unlink => 'Cire haɗi';

  @override
  String get unlinkDone => 'An cire haɗin Google Play.';

  @override
  String get adFreeActive => 'Ba talla';

  @override
  String get redeemCode => 'Yi amfani da lamba';

  @override
  String get redeemCodeBody =>
      'Rubuta lambar da aka ba ka. Kowace lamba tana aiki sau ɗaya ga kowane asusu.';

  @override
  String get redeem => 'Yi amfani';

  @override
  String get codeInvalid => 'Wannan lamba ba ta da inganci. Duba haruffan.';

  @override
  String get codeAlreadyUsed => 'Ka riga ka yi amfani da wannan lamba.';

  @override
  String get codeUsedUp => 'An gama amfani da wannan lamba.';

  @override
  String get codeExpired => 'Wa\'adin wannan lamba ya ƙare.';

  @override
  String get codeOffline => 'Amfani da lamba yana buƙatar haɗin intanet.';

  @override
  String get codeRedeemed => 'An yi amfani da lambar';

  @override
  String codeRewardDust(int dust) {
    return '+$dust ƙurar taurari';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'An cire tallace-tallace';

  @override
  String codeRewardItem(String name) {
    return 'Sabo: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Ka riga ka mallaki duk abin da wannan lamba take bayarwa.';

  @override
  String get codeAdFreeLinkTip =>
      'Haɗa Google Play (Saituna) kuma wasa ba talla zai biyo ka zuwa sabuwar waya.';

  @override
  String get shopDust => 'Ƙura';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ƙurar taurari';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ƙari';
  }

  @override
  String get removeAds => 'Cire tallace-tallace';

  @override
  String get removeAdsBody =>
      'Babu sauran talla tsakanin matakai. Yana tare da asusunka na Google, har a sabuwar waya.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'An ƙara ƙurar taurari $dustString.';
  }

  @override
  String get storePending =>
      'Biyan kuɗi yana jira. Za a ƙara shi da zarar ya wuce.';

  @override
  String get storeFailed => 'Sayen bai yi nasara ba. Sake gwadawa.';

  @override
  String get storeUnavailable =>
      'Babu saye a yanzu. Tabbatar an saka Google Play Store kuma an sabunta shi.';

  @override
  String get dailyReminder => 'Tunatarwa ta kullum';

  @override
  String get reminderTitle => 'Sabon wasan yau da kullum ya shirya';

  @override
  String get reminderBody => 'Wasan yau yana jiranka.';

  @override
  String reminderBodyStreak(int count) {
    return 'Ci gaba da jerin kwanakinka $count!';
  }

  @override
  String get reminderAskTitle => 'Mu tunatar da kai gobe?';

  @override
  String get reminderAskBody =>
      'Za mu iya aika sanarwa idan wasan yau da kullum na gaba ya shirya. Za ka iya kashe shi a Saituna a kowane lokaci.';

  @override
  String get reminderAskYes => 'I, tunatar da ni';

  @override
  String get reminderAskNo => 'Ba yanzu ba';

  @override
  String get reminderDenied =>
      'An kashe sanarwa don wannan manhaja. Za ka iya ba da izini a saitunan waya.';

  @override
  String get cloudSaveTitle => 'An sami ajiyar gajimare';

  @override
  String get cloudSaveBody =>
      'Wannan asusun Google Play yana da wani ci gaba da aka ajiye. Wanne kake son riƙewa? Za a maye gurbin ɗayan.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Gajimare: Mataki $level · ƙurar taurari $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Wannan waya: Mataki $level · ƙurar taurari $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Gajimare';

  @override
  String get cloudSaveUsePhone => 'Wannan waya';

  @override
  String cloudSaveRestored(int level) {
    return 'An loda ajiyar gajimare: Mataki $level.';
  }

  @override
  String get deleteAccount => 'Goge asusuna';

  @override
  String get deleteAccountTitle => 'Goge asusunka?';

  @override
  String get deleteAccountBody =>
      'Za a goge sunan bayanin martabarka, jerinka, ajiyar gajimare da layukanka a allon jagorori. Ci gaban matakanka da ƙurar taurari za su kasance a wannan waya. Ba za a iya mayar da wannan ba.';

  @override
  String get deleteAccountDone => 'An goge asusunka.';

  @override
  String get delete => 'Goge';

  @override
  String dailyServerError(String code) {
    return 'Wani abu ya faru ba daidai ba a sabar ($code). Sake gwadawa nan gaba kaɗan.';
  }
}
