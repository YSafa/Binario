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
