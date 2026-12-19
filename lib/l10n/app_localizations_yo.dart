// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Yoruba (`yo`).
class AppLocalizationsYo extends AppLocalizations {
  AppLocalizationsYo([String locale = 'yo']) : super(locale);

  @override
  String get subtitle => 'Àdìtú ọgbọ́n ti ìràwọ̀ àti òṣùpá';

  @override
  String get play => 'Ṣeré';

  @override
  String get continueGame => 'Tẹ̀síwájú';

  @override
  String get howToPlay => 'Bí a ṣe ń ṣeré';

  @override
  String get ok => 'Ó dáa';

  @override
  String get back => 'Padà';

  @override
  String level(int n) {
    return 'Ìpele $n';
  }

  @override
  String playLevel(int n) {
    return 'Ṣeré · Ìpele $n';
  }

  @override
  String continueLevel(int n) {
    return 'Tẹ̀síwájú · Ìpele $n';
  }

  @override
  String get levels => 'Àwọn ìpele';

  @override
  String get levelNotSolved => 'Kò tíì yanjú';

  @override
  String get levelNoRecord =>
      'Ìpele yìí kò tíì ní àkọsílẹ̀. Yanjú rẹ̀ lẹ́ẹ̀kan sí i kí o rí i níbí.';

  @override
  String get recordTime => 'Àkókò tó dára jù';

  @override
  String get recordMoves => 'Ìgbésẹ̀ tó kéré jù';

  @override
  String get recordNoHints => 'Láìsí ìtọ́ka';

  @override
  String get yes => 'Bẹ́ẹ̀ni';

  @override
  String get no => 'Rárá';

  @override
  String get cancel => 'Fagilé';

  @override
  String get abandonTitle => 'Ìpele tí kò parí';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Ìpele $unfinished kò tíì parí. Ṣé kí o fi sílẹ̀ kí o ṣí ìpele $next? Ìlọsíwájú nínú ìpele tí kò parí yóò sọnù.';
  }

  @override
  String get challenge => 'Ìpèníjà ✦';

  @override
  String get challengeBody =>
      'Ìpele yìí nílò ìrònú díẹ̀ sí i: o lè ní láti wo ìlà tàbí ọ̀wọ̀n kan lódindi lẹ́ẹ̀kan náà.';

  @override
  String get time => 'Àkókò';

  @override
  String get moves => 'Ìgbésẹ̀';

  @override
  String get levelLabel => 'Ìpele';

  @override
  String get hints => 'Àwọn ìtọ́ka';

  @override
  String get winTitle => 'A ti yanjú àdìtú náà';

  @override
  String get nextLevel => 'Ìpele tó kàn';

  @override
  String get mainMenu => 'Àkójọ àkọ́kọ́';

  @override
  String get hint => 'Ìtọ́ka';

  @override
  String get hintTitle => 'Ìtọ́ka';

  @override
  String get hintMistakeTitle => 'Àṣìṣe wà';

  @override
  String get applyHint => 'Fi síbẹ̀';

  @override
  String get clearCell => 'Pa rẹ́';

  @override
  String get close => 'Tì';

  @override
  String get undo => 'Dápadà';

  @override
  String get restart => 'Bẹ̀rẹ̀ lẹ́ẹ̀kan sí i';

  @override
  String get rewind => 'Láìsí àṣìṣe';

  @override
  String get dust => 'Eruku ìràwọ̀';

  @override
  String get token => 'Àmì';

  @override
  String get free => 'Ọ̀fẹ́';

  @override
  String get shop => 'Ṣọ́ọ̀bù';

  @override
  String get shopThemes => 'Àwọn àwòrán';

  @override
  String get shopStars => 'Ìràwọ̀';

  @override
  String get shopMoons => 'Òṣùpá';

  @override
  String get shopColors => 'Àwọ̀';

  @override
  String get helpers => 'Àwọn olùrànlọ́wọ́';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ìtọ́ka',
      'undo': 'Dápadà',
      'other': 'Láìsí àṣìṣe',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ó ń fi ìgbésẹ̀ tó kàn àti ìdí rẹ̀ hàn; tí àṣìṣe bá wà lórí pátákó, ìyẹn lákọ̀ọ́kọ́.',
      'undo': 'Ó ń dá ìgbésẹ̀ rẹ tó kẹ́yìn padà.',
      'other': 'Ó ń dá pátákó padà sí ìgbà tó gbẹ̀yìn tí ó péye pátápátá, ó sì ń dá àwọn ìgbésẹ̀ tó tẹ̀lé e padà.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'O ní: $n';
  }

  @override
  String get all => 'Gbogbo';

  @override
  String get confirmPurchase => 'Rírà';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Rà · $count × $name · eruku: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name fún eruku ìràwọ̀: $price. Ṣé o fọwọ́ sí i?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'A ti fi kún un: $count × $name.';
  }

  @override
  String get colorFor => 'Àwọ̀:';

  @override
  String get forStars => 'Ìràwọ̀';

  @override
  String get forMoons => 'Òṣùpá';

  @override
  String get usedOnStars => 'lórí ìràwọ̀';

  @override
  String get usedOnMoons => 'lórí òṣùpá';

  @override
  String usedOn(String where) {
    return 'A ń lò ó $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'òṣùpá',
      'other': 'ìràwọ̀',
    });
    return 'A ń lo àwọ̀ yìí lórí $_temp0. Ìràwọ̀ àti òṣùpá kò lè ní àwọ̀ kan náà.';
  }

  @override
  String get inventory => 'Àpò ẹrù';

  @override
  String get inUse => 'A ń lò ó';

  @override
  String get owned => 'Tìrẹ';

  @override
  String get use => 'Lò ó';

  @override
  String buyFor(int price) {
    return 'Rà · eruku ìràwọ̀: $price';
  }

  @override
  String get bought => 'A ti rà á, a sì ń lò ó.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Ìrísí: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Òru',
      'sunset': 'Ìwọ̀ oòrùn',
      'ocean': 'Òkun ńlá',
      'forest': 'Igbó',
      'lavender': 'Lafẹ́ńdà',
      'aurora': 'Ìmọ́lẹ̀ àríwá',
      'desert': 'Aṣálẹ̀',
      'glacier': 'Yìnyín ńlá',
      'nebula': 'Ìṣùpọ̀ ìràwọ̀',
      'coral': 'Òkúta òkun',
      'midnight': 'Ọ̀gànjọ́ òru',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Oòrùn',
      'nova': 'Ìtànná',
      'polar': 'Ìràwọ̀ àríwá',
      'vega': 'Vega',
      'halo': 'Òrùka ìmọ́lẹ̀',
      'aurora': 'Kùtùkùtù',
      'comet': 'Ìràwọ̀ oníru',
      'zenith': 'Òkè téńté',
      'ember': 'Ẹyín iná',
      'astra': 'Astra',
      'lyra': 'Dùùrù',
      'sirius': 'Sirius',
      'dawn': 'Àfẹ̀mọ́júmọ́',
      'pulse': 'Ìlù ọkàn',
      'prism': 'Prizimu',
      'cosmos': 'Àgbáyé',
      'flare': 'Ọwọ́ iná',
      'arctic': 'Òtútù',
      'lotus': 'Òdòdó lótọ́sì',
      'ion': 'Íọ́nù',
      'crown': 'Adé',
      'echo': 'Ìró padà',
      'orbit': 'Ọ̀nà yíká',
      'radiant': 'Dídán',
      'solstice': 'Ìdúró oòrùn',
      'mirage': 'Ìtànjẹ ojú',
      'nebula': 'Ìkùukùu ìràwọ̀',
      'photon': 'Fọ́tọ́nù',
      'celeste': 'Ojú ọ̀run',
      'equinox': 'Ìdọ́gba ọ̀sán àti òru',
      'lumen': 'Ìmọ́lẹ̀',
      'quasar': 'Kwasá',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Òṣùpá tuntun',
      'dusk': 'Ìrọ̀lẹ́ ṣúṣú',
      'eclipse': 'Òkùnkùn òṣùpá',
      'tide': 'Ìgbì òkun',
      'selene': 'Òṣùpá kíkún',
      'noctis': 'Òkùnkùn',
      'crescent': 'Ihò ńlá',
      'velvet': 'Aṣọ felifẹ́ẹ̀tì',
      'indigo': 'Búlúù òru',
      'twilight': 'Ìrọ̀lẹ́',
      'dream': 'Àlá',
      'misty': 'Kùrukùru',
      'opal': 'Ópálì',
      'bluehour': 'Wákàtí búlúù',
      'iris': 'Írísì',
      'astral': 'Kún fún ìràwọ̀',
      'rosemoon': 'Òṣùpá Rósì',
      'coral': 'Iyùn',
      'blush': 'Pípọ́n',
      'amethyst': 'Amẹ́tísì',
      'lavender': 'Òkúta mábù',
      'marine': 'Òkun',
      'lagoon': 'Èbúté',
      'mint': 'Atẹ́gùn',
      'jade': 'Jéèdì',
      'pearl': 'Péálì',
      'frost': 'Ìrì dídì',
      'silver': 'Fàdákà',
      'cloud': 'Òwú',
      'moonstone': 'Òkúta òṣùpá',
      'horizon': 'Ìpẹ̀kun ojú ọ̀run',
      'aether': 'Étà',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Wúrà',
      'cb692f6': 'Àlùkò',
      'cfde047': 'Ọsàn wẹ́wẹ́',
      'cfbbf24': 'Òdòdó oòrùn',
      'cf59e0b': 'Ámbà',
      'cd97706': 'Oyin',
      'cfdba74': 'Píìṣì',
      'cfb923c': 'Tanjarín',
      'cf97316': 'Ọsàn',
      'cff8a5b': 'Ẹja salmon',
      'cfb7185': 'Rósì',
      'cfda4af': 'Píńkì rírọ̀',
      'cf472b6': 'Píńkì',
      'cf0abfc': 'Ọ̀kídì',
      'ce879f9': 'Fúṣíà',
      'cd8b4fe': 'Láílákì',
      'cc084fc': 'Amẹ́tísì',
      'ca78bfa': 'Fáyọ́lẹ́tì',
      'c8b5cf6': 'Èso àjàrà',
      'ca5b4fc': 'Àwọsánmà',
      'c818cf8': 'Pẹ̀ríwíńkù',
      'c7c83fd': 'Írísì',
      'c6366f1': 'Aró',
      'c93c5fd': 'Búlúù yìnyín',
      'c60a5fa': 'Búlúù ojú ọ̀run',
      'c38bdf8': 'Òkun',
      'c0ea5e9': 'Sáfáyà',
      'c67e8f9': 'Akuamarínì',
      'c22d3ee': 'Tọ́kúwáàsì',
      'c5eead4': 'Ewé omi',
      'c2dd4bf': 'Adágún',
      'c14b8a6': 'Búlúù-ewé',
      'c6ee7b7': 'Míńtì',
      'c86efac': 'Èèhù',
      'ca3e635': 'Ọsàn wẹ́wẹ́ ewé',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Ewé tíì',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x eruku ìràwọ̀ · Wo ìpolówó';

  @override
  String dustAdOffer(int dust) {
    return 'Wo ìpolówó +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'O gba eruku ìràwọ̀: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Ẹ̀bùn di ìlọ́po méjì: eruku ìràwọ̀ +$dust.';
  }

  @override
  String get adUnavailable =>
      'Kò ṣeé ṣe láti gbé ìpolówó wá báyìí. Gbìyànjú lẹ́ẹ̀kan sí i ní ìṣẹ́jú díẹ̀.';

  @override
  String get privacyOptions => 'Àwọn àṣàyàn àṣírí';

  @override
  String get notEnoughDust =>
      'O kò ní eruku ìràwọ̀ tó tó. Yanjú àwọn ìpele láti rí púpọ̀ sí i.';

  @override
  String get noMistakes => 'Kò sí àṣìṣe, pátákó rẹ wà lójú ọ̀nà tó tọ́.';

  @override
  String get alreadyChecked =>
      'O ti yẹ pátákó yìí wò tẹ́lẹ̀. Kọ́kọ́ ṣe ìgbésẹ̀ tuntun.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Eruku ìràwọ̀: $dust · Ìtọ́ka: $hintTokens · Ìdápadà: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Ìtọ́ka +$hints, Ìdápadà +$undos';
  }

  @override
  String get settings => 'Ètò';

  @override
  String get sfxVolume => 'Ìró ìṣeré';

  @override
  String get darkTheme => 'Àwòrán dúdú';

  @override
  String get vibration => 'Ìgbọ̀n';

  @override
  String get language => 'Èdè';

  @override
  String get languageSoon => 'Láìpẹ́';

  @override
  String get backToMenu => 'Padà sí àkójọ àkọ́kọ́';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Ẹ̀yà $version';
  }

  @override
  String get tutorial => 'Ìtọ́sọ́nà';

  @override
  String get openTutorial => 'Ṣí ìtọ́sọ́nà';

  @override
  String get skip => 'Fò ó';

  @override
  String get start => 'Bẹ̀rẹ̀';

  @override
  String get tutorialWrong => 'Kò tíì tọ́, tẹ̀ ẹ́ lẹ́ẹ̀kan sí i.';

  @override
  String get tutorialWell => 'Ó dára gan-an!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tẹ̀ láti fi síbẹ̀',
      'pair': 'Méjì péré lẹ́gbẹ̀ẹ́ ara wọn',
      'lineFull': 'Ààbọ̀ ìràwọ̀, ààbọ̀ òṣùpá',
      'constraint': 'Àmì = àti ×',
      'other': 'O ti ṣetán!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Gbogbo ìgbà tí o bá tẹ àpótí kan, ó ń yí padà: òfo → ìràwọ̀ → òṣùpá. Fi ìràwọ̀ sí àpótí tó ń tàn.',
      'pair': 'Nínú ìlà tàbí ọ̀wọ̀n, àmì mẹ́ta tó jọra kò lè wà lẹ́gbẹ̀ẹ́ ara wọn. Tí o bá há, Ìtọ́ka yóò ràn ọ́ lọ́wọ́: tẹ bọ́tìnnì Ìtọ́ka nísàlẹ̀.',
      'lineFull': 'Ìlà àti ọ̀wọ̀n kọ̀ọ̀kan ní ìràwọ̀ 3 àti òṣùpá 3. A ṣèèṣì fi òṣùpá kẹrin sí ìlà yìí. Dápadà ń dá ìgbésẹ̀ rẹ tó kẹ́yìn padà: tẹ bọ́tìnnì Dápadà.',
      'constraint': 'Àwọn àpótí tí = so pọ̀ jọra, àwọn tí × so pọ̀ yàtọ̀. Àṣìṣe wà nínú ìgbésẹ̀ méjì rẹ tó kẹ́yìn. Láìsí àṣìṣe ń dá pátákó padà sí ìgbà tó gbẹ̀yìn tí ó péye pátápátá: tẹ bọ́tìnnì Láìsí àṣìṣe.',
      'other': 'Gbogbo àdìtú ni a ń yanjú pẹ̀lú ọgbọ́n nìkan, láìfi àmọ̀ràn. Ìtọ́ka, Dápadà àti Láìsí àṣìṣe wà pẹ̀lú rẹ ní gbogbo ìpele. Gbádùn rẹ̀!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Ìtọ́ka ń fi ìgbésẹ̀ tó kàn àti ìdí rẹ̀ hàn: òṣùpá kẹta kò lè wà lẹ́gbẹ̀ẹ́ òṣùpá méjì tí a sàmì sí. Fi ìràwọ̀ sí àpótí tó ń tàn.',
      'lineFull': 'A ti dá òṣùpá náà padà. Ìlà yìí ti ní òṣùpá 3; kí ló yẹ kó wà nínú àpótí tó kẹ́yìn?',
      'constraint': 'A ti dá àwọn ìgbésẹ̀ tí kò tọ́ padà. Àpótí ẹ̀gbẹ́ jẹ́ òṣùpá, = sì wà láàrin wọn; kí ló yẹ kó wà nínú àpótí tó ń tàn?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Àwọn olùrànlọ́wọ́ àti ẹ̀bùn';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Ní ìpele kọ̀ọ̀kan o ní lọ́fẹ̀ẹ́: ìtọ́ka $hints, ìdápadà $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Ní gbogbo ìpele $every, ìyanjú àkọ́kọ́ ń fún ọ ní ìtọ́ka +$hints àti ìdápadà +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Tí ìlò ọ̀fẹ́ àti àwọn àmì bá tán, àwọn olùrànlọ́wọ́ ń ná eruku ìràwọ̀: ìtọ́ka $hint, ìdápadà $undo, Láìsí àṣìṣe $rewind. O tún lè rà wọ́n ṣáájú ní apá Àwọn olùrànlọ́wọ́ nínú ṣọ́ọ̀bù.';
  }

  @override
  String get helperRuleCheck =>
      'Láìsí àṣìṣe kò ní yẹ pátákó kan náà wò lẹ́ẹ̀mejì; ṣe ìgbésẹ̀ tuntun kí o tó lò ó lẹ́ẹ̀kan sí i.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Yíyanjú ìpele tuntun fún ìgbà àkọ́kọ́ ń fún ọ ní eruku ìràwọ̀: $reward, àti +$bonus sí i láìsí ìtọ́ka. Àwọn ìpèníjà ń fún ọ ní ìlọ́po $multiplier.';
  }

  @override
  String get statsTitle => 'Ìṣirò';

  @override
  String get statSolved => 'Tí a yanjú';

  @override
  String get statBest => 'Àkókò tó dára jù';

  @override
  String get statAverage => 'Ààbọ̀';

  @override
  String get statNoHints => 'Tí a yanjú láìsí ìtọ́ka';

  @override
  String get statLevel => 'Ìpele lọ́wọ́lọ́wọ́';

  @override
  String get statTotal => 'Àpapọ̀ àkókò';

  @override
  String get statHintsUsed => 'Ìtọ́ka tí a lò';

  @override
  String get statFewestMoves => 'Ìgbésẹ̀ tó kéré jù';

  @override
  String get statAverageMoves => 'Ààbọ̀ ìgbésẹ̀';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (Ì$level)';
  }

  @override
  String get newRecord => 'Àkọsílẹ̀ tuntun!';

  @override
  String get record => 'Àkọsílẹ̀';

  @override
  String get statsEmpty =>
      'Kò sí ìpele tí a yanjú síbẹ̀. Ìṣirò rẹ yóò hàn níbí lẹ́yìn ìpele àkọ́kọ́.';

  @override
  String get rule1 =>
      'Fi ìràwọ̀ tàbí òṣùpá sí gbogbo àpótí. Gbogbo ìgbà tí o bá tẹ̀ ẹ́, ó ń yí padà: òfo → ìràwọ̀ → òṣùpá → òfo.';

  @override
  String get rule2 =>
      'Nínú ìlà tàbí ọ̀wọ̀n, àmì méjì tó jọra péré ló lè wà lẹ́gbẹ̀ẹ́ ara wọn.';

  @override
  String get rule3 => 'Ìlà àti ọ̀wọ̀n kọ̀ọ̀kan ní ìràwọ̀ 3 àti òṣùpá 3.';

  @override
  String get rule4 =>
      'Àwọn àpótí tí = so pọ̀ gbọ́dọ̀ jọra, àwọn tí × so pọ̀ gbọ́dọ̀ yàtọ̀.';

  @override
  String get rule5 =>
      'Gbogbo àdìtú ni a lè yanjú pẹ̀lú ọgbọ́n nìkan, láìfi àmọ̀ràn. Tí o bá há, Ìtọ́ka yóò fi ìgbésẹ̀ tó kàn àti ìdí rẹ̀ hàn ọ́.';

  @override
  String get hintThreeInARow =>
      'Àmì mẹ́ta tó jọra kò lè wà lẹ́gbẹ̀ẹ́ ara wọn. Yí ọ̀kan lára àwọn àpótí tí a sàmì sí padà.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Ìlà',
      'other': 'Ọ̀wọ̀n',
    });
    return 'Ìlà àti ọ̀wọ̀n kọ̀ọ̀kan gbọ́dọ̀ ní ìràwọ̀ 3 àti òṣùpá 3. $_temp0 tí a sàmì sí ní àmì yìí jù.';
  }

  @override
  String get hintSameBroken => 'Àwọn àpótí tí = so pọ̀ gbọ́dọ̀ ní àmì kan náà.';

  @override
  String get hintDifferentBroken =>
      'Àwọn àpótí tí × so pọ̀ gbọ́dọ̀ ní àmì tó yàtọ̀.';

  @override
  String get hintWrongCell =>
      'Àpótí tí a sàmì sí kò tọ́. Kò sí òfin tí a ń rú báyìí, ṣùgbọ́n pẹ̀lú àmì yìí a kò lè yanjú àdìtú náà. Pa àpótí náà rẹ́.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    return 'Àpótí tí a sàmì sí gbọ́dọ̀ jẹ́ $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'Ìràwọ̀',
      'other': 'Òṣùpá',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    return '$_temp0 méjì wà lẹ́gbẹ̀ẹ́ ara wọn. Mẹ́ta kò lè tẹ̀lé ara wọn, nítorí náà àpótí tí a sàmì sí gbọ́dọ̀ jẹ́ $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    return 'Àlàfo kan ṣoṣo ló wà láàrin $_temp0 méjì. Tí a bá fi $_temp1 síbẹ̀, mẹ́ta yóò tẹ̀lé ara wọn, nítorí náà àpótí tí a sàmì sí gbọ́dọ̀ jẹ́ $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    return 'Àmì = túmọ̀ sí pé àpótí méjèèjì jọra. Àpótí ẹ̀gbẹ́ rẹ̀ jẹ́ $_temp0, nítorí náà àpótí tí a sàmì sí náà gbọ́dọ̀ jẹ́ $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    return 'Àmì × túmọ̀ sí pé àpótí méjèèjì yàtọ̀. Àpótí ẹ̀gbẹ́ rẹ̀ jẹ́ $_temp0, nítorí náà àpótí tí a sàmì sí gbọ́dọ̀ jẹ́ $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Ìlà',
      'other': 'Ọ̀wọ̀n',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    return '$_temp0 yìí ti ní $_temp1 3. Àwọn àpótí tó kù gbọ́dọ̀ jẹ́ $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ìlà',
      'other': 'ọ̀wọ̀n',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ìràwọ̀',
      'other': 'òṣùpá',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'ìlà',
      'other': 'ọ̀wọ̀n',
    });
    return 'Gbogbo ọ̀nà láti kún $_temp0 yìí gẹ́gẹ́ bí òfin ṣe sọ ń fi $_temp1 sí àpótí tí a sàmì sí. Ronú nípa àwọn àlàfo àti àmì inú $_temp2 náà papọ̀.';
  }

  @override
  String get daily => 'Àdìtú ojoojúmọ́';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Àdìtú ojoojúmọ́ · $difficulty';
  }

  @override
  String get continueDaily => 'Tẹ̀síwájú àdìtú ojoojúmọ́';

  @override
  String todaysRanking(int rank) {
    return 'Ipò ti òní · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Àdìtú tuntun ní $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return 'wákàtí $hours ìṣẹ́jú $minutes';
  }

  @override
  String get difficultyEasy => 'Rọrùn';

  @override
  String get difficultyMedium => 'Àárín';

  @override
  String get difficultyHard => 'Le';

  @override
  String get dailyLabel => 'Ojoojúmọ́';

  @override
  String get dailyStartBody =>
      'Ìgbìyànjú àkọ́kọ́ rẹ nìkan ló ka. Aago máa dúró nígbà tí o kò bá sí nínú àdìtú náà.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Àwọn olùrànlọ́wọ́ nínú àdìtú yìí: Ìtọ́ka ×$hints, Dápadà ×$undos. Kò sí Láìsí àṣìṣe.';
  }

  @override
  String get dailyStart => 'Bẹ̀rẹ̀';

  @override
  String get dailyOfflineTitle => 'Kò sí íntánẹ́ẹ̀tì';

  @override
  String get dailyOfflineBody =>
      'Àdìtú ojoojúmọ́ nílò ìsopọ̀ íntánẹ́ẹ̀tì. Gbìyànjú lẹ́ẹ̀kan sí i nígbà tí o bá wà lórí ayélujára.';

  @override
  String get dailyNotReady =>
      'Àdìtú òní kò tíì ṣetán. Gbìyànjú lẹ́ẹ̀kan sí i díẹ̀ lẹ́yìn náà.';

  @override
  String get dailyClosed =>
      'Àdìtú ọjọ́ yìí ti parí. Èyí tó kàn yóò bẹ̀rẹ̀ ní 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Ohun kan ṣàṣìṣe. Gbìyànjú lẹ́ẹ̀kan sí i díẹ̀ lẹ́yìn náà.';

  @override
  String get dailyHelperUsedUp => 'Olùrànlọ́wọ́ yìí ti tán fún àdìtú òní.';

  @override
  String get profileNameTitle => 'Orúkọ profaili';

  @override
  String profileNameBody(int min, int max) {
    return 'Àwọn mìíràn máa rí orúkọ yìí lórí tábìlì àwọn aṣáájú. Lẹ́tà tàbí nọ́mbà $min–$max, pẹ̀lú àlàfo kan láàrin àwọn ọ̀rọ̀.';
  }

  @override
  String get profileNameHint => 'Orúkọ rẹ';

  @override
  String get profileNameInvalid => 'Orúkọ yìí kò bá àwọn òfin mu.';

  @override
  String get save => 'Fipamọ́';

  @override
  String get dailySending => 'À ń fi èsì rẹ ránṣẹ́…';

  @override
  String get dailySendFailed =>
      'A kò lè fi èsì rẹ ránṣẹ́. A ó fi ránṣẹ́ nígbà tí o bá wà lórí ayélujára.';

  @override
  String get retry => 'Gbìyànjú lẹ́ẹ̀kan sí i';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Ipò rẹ: $rank nínú $players';
  }

  @override
  String get leaderboard => 'Tábìlì àwọn aṣáájú';

  @override
  String get leaderboardToday => 'Òní';

  @override
  String get leaderboardYesterday => 'Àná';

  @override
  String get leaderboardNote => 'Ọjọ́ máa yí padà ní 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Kò sí ẹni tó tíì yanjú rẹ̀.';

  @override
  String get leaderboardNotPlayed => 'O kò yanjú àdìtú ọjọ́ yìí.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Ẹ̀bùn fún àwọn 3 àkọ́kọ́: $first / $second / $third eruku ìràwọ̀';
  }

  @override
  String get streakTitle => 'Ọ̀wọ́ ojoojúmọ́';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ọjọ́ $n',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Àwọn ìdádúró: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Yanjú àdìtú ojoojúmọ́ lójoojúmọ́ kí ọ̀wọ́ rẹ lè pọ̀ sí i. Ìdádúró máa gba ọjọ́ tí o pàdánù là ṣùgbọ́n kò ní fi kún ọ̀wọ́ náà. Ní gbogbo ọjọ́ $week o máa gba +$bonus eruku ìràwọ̀.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Yanjú àdìtú ojoojúmọ́ $solves sí i láti gba ìdádúró kan.';
  }

  @override
  String get streakFreezeFull =>
      'Àwọn ìdádúró rẹ ti kún. Tuntun kan yóò bẹ̀rẹ̀ sí kó jọ nígbà tí o bá lo ọ̀kan.';

  @override
  String get prizeTitle => 'Ẹ kú oríire!';

  @override
  String prizeBody(int rank, int dust) {
    return 'O gbé ipò #$rank nínú àdìtú ojoojúmọ́ àná! +$dust eruku ìràwọ̀';
  }

  @override
  String get freezeName => 'Ìdádúró ọ̀wọ́';

  @override
  String freezeInfo(int max) {
    return 'Ó máa pa ọ̀wọ́ ojoojúmọ́ rẹ mọ́ nígbà tí o bá pàdánù ọjọ́ kan. O lè ní tó $max.';
  }

  @override
  String get freezeBuy => 'Rà';

  @override
  String freezeConfirm(int price) {
    return 'Ra ìdádúró ọ̀wọ́ 1 ní $price eruku ìràwọ̀?';
  }

  @override
  String get freezeBought => 'O ti ra ìdádúró ọ̀wọ́.';

  @override
  String get profileName => 'Orúkọ profaili';

  @override
  String get change => 'Yí padà';

  @override
  String freezeFull(int max) {
    return 'O lè ní ìdádúró $max ní púpọ̀ jùlọ.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'So pọ̀';

  @override
  String get linkedGooglePlay => 'Ti so pọ̀';

  @override
  String get linkedGooglePlayDone =>
      'Profaili rẹ ti so pọ̀ mọ́ Google Play. So ó pọ̀ lórí fóònù tuntun pẹ̀lú, orúkọ rẹ, ọ̀wọ́ àti ìlọsíwájú rẹ yóò tẹ̀lé ọ.';

  @override
  String get linkedGooglePlaySwitched =>
      'O ti yí padà sí profaili àkọọ́lẹ̀ Google Play yìí.';

  @override
  String get linkFailed =>
      'A kò lè so pọ̀ mọ́ Google Play. Gbìyànjú lẹ́ẹ̀kan sí i.';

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
  String get unlinkTitle => 'Ya Google Play kúrò?';

  @override
  String get unlinkBody =>
      'Ìlọsíwájú rẹ wà lórí fóònù yìí; ìfipamọ́ ìkùukùu, orúkọ àti ọ̀wọ́ rẹ wà pẹ̀lú àkọọ́lẹ̀ Google Play. Láti yí àkọọ́lẹ̀ padà, kọ́kọ́ yí àkọọ́lẹ̀ padà nínú áàpù Play Games, lẹ́yìn náà tẹ So pọ̀ níbí lẹ́ẹ̀kan sí i.';

  @override
  String get unlink => 'Ya kúrò';

  @override
  String get unlinkDone => 'A ti ya Google Play kúrò.';

  @override
  String get adFreeActive => 'Láìsí ìpolówó';

  @override
  String get redeemCode => 'Lo kóòdù';

  @override
  String get redeemCodeBody =>
      'Tẹ kóòdù tí wọ́n fún ọ. Kóòdù kọ̀ọ̀kan máa ṣiṣẹ́ lẹ́ẹ̀kan fún àkọọ́lẹ̀ kọ̀ọ̀kan.';

  @override
  String get redeem => 'Lò ó';

  @override
  String get codeInvalid => 'Kóòdù yìí kò wúlò. Ṣàyẹ̀wò àwọn lẹ́tà.';

  @override
  String get codeAlreadyUsed => 'O ti lo kóòdù yìí tẹ́lẹ̀.';

  @override
  String get codeUsedUp => 'Kóòdù yìí ti tán.';

  @override
  String get codeExpired => 'Kóòdù yìí ti parí àkókò rẹ̀.';

  @override
  String get codeOffline => 'Lílo kóòdù nílò ìsopọ̀ íntánẹ́ẹ̀tì.';

  @override
  String get codeRedeemed => 'A ti lo kóòdù náà';

  @override
  String codeRewardDust(int dust) {
    return '+$dust eruku ìràwọ̀';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'A ti yọ ìpolówó kúrò';

  @override
  String codeRewardItem(String name) {
    return 'Tuntun: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'O ti ní gbogbo ohun tí kóòdù yìí ń fúnni.';

  @override
  String get codeAdFreeLinkTip =>
      'So Google Play pọ̀ (Ètò), eré láìsí ìpolówó yóò tẹ̀lé ọ lọ sí fóònù tuntun.';

  @override
  String get shopDust => 'Eruku';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString eruku ìràwọ̀';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% sí i';
  }

  @override
  String get removeAds => 'Yọ ìpolówó kúrò';

  @override
  String get removeAdsBody =>
      'Kò sí ìpolówó mọ́ láàrin àwọn ìpele. Ó wà pẹ̀lú àkọọ́lẹ̀ Google rẹ, lórí fóònù tuntun pẹ̀lú.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'A ti fi $dustString eruku ìràwọ̀ kún un.';
  }

  @override
  String get storePending => 'Ìsanwó ń dúró. A ó fi kún un ní kété tí ó bá lọ.';

  @override
  String get storeFailed => 'Rírà náà kò ṣeé ṣe. Gbìyànjú lẹ́ẹ̀kan sí i.';

  @override
  String get storeUnavailable =>
      'Rírà kò sí báyìí. Rí i dájú pé Google Play Store wà lórí fóònù rẹ, ó sì jẹ́ tuntun.';

  @override
  String get dailyReminder => 'Ìrántí ojoojúmọ́';

  @override
  String get reminderTitle => 'Àdìtú ojoojúmọ́ tuntun ti ṣetán';

  @override
  String get reminderBody => 'Àdìtú òní ń dúró dè ọ́.';

  @override
  String reminderBodyStreak(int count) {
    return 'Má jẹ́ kí ọ̀wọ́ ọjọ́ $count rẹ dúró!';
  }

  @override
  String get reminderAskTitle => 'Ṣé kí a rán ọ létí lọ́la?';

  @override
  String get reminderAskBody =>
      'A lè fi ìfitónilétí ránṣẹ́ nígbà tí àdìtú ojoojúmọ́ tó kàn bá ṣetán. O lè pa á nínú Ètò nígbàkúùgbà.';

  @override
  String get reminderAskYes => 'Bẹ́ẹ̀ni, rán mi létí';

  @override
  String get reminderAskNo => 'Kì í ṣe báyìí';

  @override
  String get reminderDenied =>
      'Ìfitónilétí ti wà ní pípa fún áàpù yìí. O lè gbà wọ́n láàyè nínú ètò fóònù.';

  @override
  String get cloudSaveTitle => 'A rí ìfipamọ́ ìkùukùu';

  @override
  String get cloudSaveBody =>
      'Àkọọ́lẹ̀ Google Play yìí ní ìlọsíwájú mìíràn tí a fipamọ́. Èwo ni o fẹ́ pa mọ́? A ó rọ́pò èkejì.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Ìkùukùu: Ìpele $level · $dust eruku ìràwọ̀';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Fóònù yìí: Ìpele $level · $dust eruku ìràwọ̀';
  }

  @override
  String get cloudSaveUseCloud => 'Ìkùukùu';

  @override
  String get cloudSaveUsePhone => 'Fóònù yìí';

  @override
  String cloudSaveRestored(int level) {
    return 'A ti gbé ìfipamọ́ ìkùukùu wọlé: Ìpele $level.';
  }

  @override
  String get deleteAccount => 'Pa àkọọ́lẹ̀ mi rẹ́';

  @override
  String get deleteAccountTitle => 'Pa àkọọ́lẹ̀ rẹ rẹ́?';

  @override
  String get deleteAccountBody =>
      'Orúkọ profaili rẹ, ọ̀wọ́, ìfipamọ́ ìkùukùu àti àwọn ìlà rẹ lórí tábìlì àwọn aṣáájú yóò pa rẹ́. Ìlọsíwájú ìpele àti eruku ìràwọ̀ rẹ yóò wà lórí fóònù yìí. A kò lè dá èyí padà.';

  @override
  String get deleteAccountDone => 'A ti pa àkọọ́lẹ̀ rẹ rẹ́.';

  @override
  String get delete => 'Pa rẹ́';

  @override
  String dailyServerError(String code) {
    return 'Ohun kan ṣàṣìṣe lórí sáfà ($code). Gbìyànjú lẹ́ẹ̀kan sí i díẹ̀ lẹ́yìn náà.';
  }
}
