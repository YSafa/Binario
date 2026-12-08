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
