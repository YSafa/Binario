// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Maltese (`mt`).
class AppLocalizationsMt extends AppLocalizations {
  AppLocalizationsMt([String locale = 'mt']) : super(locale);

  @override
  String get subtitle => 'Puzzle loġiku ta\' stilel u qmura';

  @override
  String get play => 'Ilgħab';

  @override
  String get continueGame => 'Kompli';

  @override
  String get howToPlay => 'Kif tilgħab';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Lura';

  @override
  String level(int n) {
    return 'Livell $n';
  }

  @override
  String playLevel(int n) {
    return 'Ilgħab · Livell $n';
  }

  @override
  String continueLevel(int n) {
    return 'Kompli · Livell $n';
  }

  @override
  String get levels => 'Livelli';

  @override
  String get levelNotSolved => 'Għadu mhux solvut';

  @override
  String get levelNoRecord =>
      'Dan il-livell għad m\'għandux rekord. Erġa\' solvih biex tara wieħed hawn.';

  @override
  String get recordTime => 'L-aħjar ħin';

  @override
  String get recordMoves => 'L-inqas mossi';

  @override
  String get recordNoHints => 'Mingħajr ħjiel';

  @override
  String get yes => 'Iva';

  @override
  String get no => 'Le';

  @override
  String get cancel => 'Ikkanċella';

  @override
  String get abandonTitle => 'Livell mhux lest';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Il-livell $unfinished mhux lest. Tħallih u tiftaħ il-livell $next? Il-progress fil-livell mhux lest jintilef.';
  }

  @override
  String get challenge => 'Sfida ✦';

  @override
  String get challengeBody =>
      'Dan il-livell jitlob ftit aktar ħsieb: forsi jkollok tħares lejn ringiela jew kolonna sħiħa f\'daqqa.';

  @override
  String get time => 'Ħin';

  @override
  String get moves => 'Mossi';

  @override
  String get levelLabel => 'Livell';

  @override
  String get hints => 'Ħjiel';

  @override
  String get winTitle => 'Puzzle solvut';

  @override
  String get nextLevel => 'Il-livell li jmiss';

  @override
  String get mainMenu => 'Menu ewlieni';

  @override
  String get hint => 'Ħjiel';

  @override
  String get hintTitle => 'Ħjiel';

  @override
  String get hintMistakeTitle => 'Hemm żball';

  @override
  String get applyHint => 'Poġġi';

  @override
  String get clearCell => 'Ħassar';

  @override
  String get close => 'Agħlaq';

  @override
  String get undo => 'Erġa\' lura';

  @override
  String get restart => 'Erġa\' ibda';

  @override
  String get rewind => 'Bla żbalji';

  @override
  String get dust => 'Trab tal-istilel';

  @override
  String get token => 'Token';

  @override
  String get free => 'B\'xejn';

  @override
  String get shop => 'Ħanut';

  @override
  String get shopThemes => 'Temi';

  @override
  String get shopStars => 'Stilel';

  @override
  String get shopMoons => 'Qmura';

  @override
  String get shopColors => 'Kuluri';

  @override
  String get helpers => 'Għajnuniet';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ħjiel',
      'undo': 'Erġa\' lura',
      'other': 'Bla żbalji',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Juri l-pass li jmiss u għaliex; jekk hemm żball fuq il-bord, l-ewwel dak.',
      'undo': 'Ineħħi l-aħħar mossa tiegħek.',
      'other': 'Iġib il-bord lura għall-aħħar darba li kien kollu tajjeb u jneħħi l-mossi ta\' wara.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Għandek: $n';
  }

  @override
  String get all => 'Kollha';

  @override
  String get confirmPurchase => 'Xiri';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Ixtri · $count × $name · trab: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name għal trab tal-istilel: $price. Tikkonferma?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Miżjud: $count × $name.';
  }

  @override
  String get colorFor => 'Kulur:';

  @override
  String get forStars => 'Stilel';

  @override
  String get forMoons => 'Qmura';

  @override
  String get usedOnStars => 'fuq l-istilel';

  @override
  String get usedOnMoons => 'fuq il-qmura';

  @override
  String usedOn(String where) {
    return 'Qed jintuża $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'il-qmura',
      'other': 'l-istilel',
    });
    return 'Dan il-kulur qed jintuża fuq $_temp0. L-istilel u l-qmura ma jistgħux ikollhom l-istess kulur.';
  }

  @override
  String get inventory => 'Inventarju';

  @override
  String get inUse => 'Qed jintuża';

  @override
  String get owned => 'Tiegħek';

  @override
  String get use => 'Uża';

  @override
  String buyFor(int price) {
    return 'Ixtri · trab tal-istilel: $price';
  }

  @override
  String get bought => 'Mixtri u qed jintuża.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Dehra: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Lejl',
      'sunset': 'Nżul ix-xemx',
      'ocean': 'Oċean',
      'forest': 'Foresta',
      'lavender': 'Lavanda',
      'aurora': 'Dawl tat-tramuntana',
      'desert': 'Deżert',
      'glacier': 'Glaċier',
      'nebula': 'Galassja',
      'coral': 'Sikka',
      'midnight': 'Nofsillejl',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Xemx',
      'nova': 'Xrara',
      'polar': 'Stilla tat-tramuntana',
      'vega': 'Vega',
      'halo': 'Diska tad-dawl',
      'aurora': 'Sebħ',
      'comet': 'Kometa',
      'zenith': 'Żenit',
      'ember': 'Ġamra',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirju',
      'dawn': 'Filgħodu kmieni',
      'pulse': 'Polz',
      'prism': 'Priżma',
      'cosmos': 'Kożmos',
      'flare': 'Fjamma',
      'arctic': 'Silġ',
      'lotus': 'Lotus',
      'ion': 'Jon',
      'crown': 'Kuruna',
      'echo': 'Eku',
      'orbit': 'Orbita',
      'radiant': 'Brilliż',
      'solstice': 'Solstizju',
      'mirage': 'Miraġġ',
      'nebula': 'Nebula',
      'photon': 'Foton',
      'celeste': 'Sema',
      'equinox': 'Ekwinozju',
      'lumen': 'Dawl',
      'quasar': 'Kwasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Nofs qamar',
      'dusk': 'Għabex',
      'eclipse': 'Eklissi',
      'tide': 'Marea',
      'selene': 'Qamar mimli',
      'noctis': 'Dlam',
      'crescent': 'Krater',
      'velvet': 'Bellus',
      'indigo': 'Blu tal-lejl',
      'twilight': 'Filgħaxija',
      'dream': 'Ħolma',
      'misty': 'Ċpar',
      'opal': 'Opal',
      'bluehour': 'Is-siegħa l-blu',
      'iris': 'Iris',
      'astral': 'Mimli stilel',
      'rosemoon': 'Qamar tal-ward',
      'coral': 'Qroll',
      'blush': 'Ħmura',
      'amethyst': 'Ametista',
      'lavender': 'Irħam',
      'marine': 'Baħar',
      'lagoon': 'Bajja',
      'mint': 'Riħ ħafif',
      'jade': 'Ġada',
      'pearl': 'Perla',
      'frost': 'Ġlata',
      'silver': 'Fidda',
      'cloud': 'Qoton',
      'moonstone': 'Ġebla tal-qamar',
      'horizon': 'Orizzont',
      'aether': 'Eteru',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Deheb',
      'cb692f6': 'Vjola',
      'cfde047': 'Lumi',
      'cfbbf24': 'Ġirasol',
      'cf59e0b': 'Ambra',
      'cd97706': 'Għasel',
      'cfdba74': 'Ħawħa',
      'cfb923c': 'Mandolina',
      'cf97316': 'Oranġjo',
      'cff8a5b': 'Salamun',
      'cfb7185': 'Ward',
      'cfda4af': 'Roża ċar',
      'cf472b6': 'Roża',
      'cf0abfc': 'Orkida',
      'ce879f9': 'Fuksja',
      'cd8b4fe': 'Lellux',
      'cc084fc': 'Ametista',
      'ca78bfa': 'Vjoletta',
      'c8b5cf6': 'Għeneb',
      'ca5b4fc': 'Sħab',
      'c818cf8': 'Pervinka',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Blu silġ',
      'c60a5fa': 'Blu sema',
      'c38bdf8': 'Baħar',
      'c0ea5e9': 'Żaffir',
      'c67e8f9': 'Akwamarina',
      'c22d3ee': 'Turkważ',
      'c5eead4': 'Aħdar ilma',
      'c2dd4bf': 'Laguna',
      'c14b8a6': 'Aħdar blu',
      'c6ee7b7': 'Nagħniegħ',
      'c86efac': 'Rimja',
      'ca3e635': 'Lajm',
      'cbef264': 'Pistaċċi',
      'cd9f99d': 'Aħdar te',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x trab tal-istilel · Ara reklam';

  @override
  String dustAdOffer(int dust) {
    return 'Ara reklam +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Qlajt trab tal-istilel: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Premju rduppjat: trab tal-istilel +$dust.';
  }

  @override
  String get adUnavailable =>
      'Ir-reklam ma setax jitniżżel issa. Erġa\' pprova ftit wara.';

  @override
  String get privacyOptions => 'Għażliet tal-privatezza';

  @override
  String get notEnoughDust =>
      'M\'għandekx biżżejjed trab tal-istilel. Solvi l-livelli biex tikseb aktar.';

  @override
  String get noMistakes => 'L-ebda żball, il-bord tiegħek miexi tajjeb.';

  @override
  String get alreadyChecked =>
      'Dan il-bord diġà ċċekkjajtu. L-ewwel agħmel mossa ġdida.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Trab tal-istilel: $dust · Ħjiel: $hintTokens · Lura: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Ħjiel +$hints, Lura +$undos';
  }

  @override
  String get settings => 'Issettjar';

  @override
  String get sfxVolume => 'Effetti tal-ħoss';

  @override
  String get darkTheme => 'Tema skura';

  @override
  String get vibration => 'Vibrazzjoni';

  @override
  String get language => 'Lingwa';

  @override
  String get languageSoon => 'Dalwaqt';

  @override
  String get backToMenu => 'Lura għall-menu ewlieni';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Verżjoni $version';
  }

  @override
  String get tutorial => 'Tutorja';

  @override
  String get openTutorial => 'Iftaħ it-tutorja';

  @override
  String get skip => 'Aqbeż';

  @override
  String get start => 'Ibda';

  @override
  String get tutorialWrong => 'Mhux għadu, erġa\' agħfas darba oħra.';

  @override
  String get tutorialWell => 'Prosit!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Agħfas biex tpoġġi',
      'pair': 'L-aktar tnejn ħdejn xulxin',
      'lineFull': 'Nofs stilel, nofs qmura',
      'constraint': 'Is-sinjali = u ×',
      'other': 'Int lest!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Kull darba li tagħfas kaxxa tinbidel: vojta → stilla → qamar. Poġġi stilla fil-kaxxa li tixgħel.',
      'pair': 'F\'ringiela jew kolonna ma jistgħux ikunu tliet simboli l-istess ħdejn xulxin. Jekk teħel, Ħjiel jgħinek: agħfas il-buttuna Ħjiel isfel.',
      'lineFull': 'Kull ringiela u kolonna għandha 3 stilel u 3 qmura. F\'din ir-ringiela tqiegħed ir-raba\' qamar bi żball. Erġa\' lura jneħħi l-aħħar mossa tiegħek: agħfas il-buttuna Erġa\' lura.',
      'constraint': 'Il-kaxxi magħquda b\'= huma l-istess, dawk b\'× huma differenti. L-aħħar żewġ mossi tiegħek fihom żball. Bla żbalji jġib il-bord lura għall-aħħar darba li kien kollu tajjeb: agħfas il-buttuna Bla żbalji.',
      'other': 'Kull puzzle jissolva bil-loġika biss, mingħajr ma taqta\'. Ħjiel, Erġa\' lura u Bla żbalji huma miegħek f\'kull livell. Ħu gost!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Ħjiel juri l-pass li jmiss u għaliex: ħdejn iż-żewġ qmura mmarkati ma jistax ikun hemm it-tielet wieħed. Poġġi stilla fil-kaxxa li tixgħel.',
      'lineFull': 'Il-qamar tneħħa. Ir-ringiela diġà għandha 3 qmura; x\'imur fl-aħħar kaxxa?',
      'constraint': 'Il-mossi żbaljati tneħħew. Il-kaxxa ta\' ħdejha hija qamar u bejniethom hemm =; x\'imur fil-kaxxa li tixgħel?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Għajnuniet u premjijiet';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'F\'kull livell għandek b\'xejn: ħjiel $hints, lura $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Kull $every livelli, l-ewwel soluzzjoni tagħtik ħjiel +$hints u lura +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Meta jispiċċaw l-użi b\'xejn u t-tokens, l-għajnuniet jiswew trab tal-istilel: ħjiel $hint, lura $undo, Bla żbalji $rewind. Tista\' tixtrihom ukoll minn qabel fit-tab Għajnuniet fil-ħanut.';
  }

  @override
  String get helperRuleCheck =>
      'Bla żbalji ma jiċċekkjax l-istess bord darbtejn; agħmel mossa ġdida qabel ma terġa\' tużah.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'L-ewwel soluzzjoni ta\' livell ġdid tagħti trab tal-istilel: $reward, u +$bonus oħra mingħajr ħjiel. L-isfidi jagħtu $multiplier darbiet aktar.';
  }

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statSolved => 'Solvuti';

  @override
  String get statBest => 'L-aħjar ħin';

  @override
  String get statAverage => 'Medja';

  @override
  String get statNoHints => 'Solvuti mingħajr ħjiel';

  @override
  String get statLevel => 'Livell attwali';

  @override
  String get statTotal => 'Ħin totali';

  @override
  String get statHintsUsed => 'Ħjiel użati';

  @override
  String get statFewestMoves => 'L-inqas mossi';

  @override
  String get statAverageMoves => 'Medja ta\' mossi';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Rekord ġdid!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Għad m\'hemmx livelli solvuti. L-istatistika tiegħek tidher hawn wara l-ewwel livell.';

  @override
  String get rule1 =>
      'Poġġi stilla jew qamar f\'kull kaxxa. Kull darba li tagħfas tinbidel: vojta → stilla → qamar → vojta.';

  @override
  String get rule2 =>
      'F\'ringiela jew kolonna jistgħu jkunu ħdejn xulxin l-aktar żewġ simboli l-istess.';

  @override
  String get rule3 => 'Kull ringiela u kolonna għandha 3 stilel u 3 qmura.';

  @override
  String get rule4 =>
      'Il-kaxxi magħquda b\'= għandhom ikunu l-istess, dawk b\'× differenti.';

  @override
  String get rule5 =>
      'Kull puzzle jista\' jissolva bil-loġika biss, mingħajr ma taqta\'. Jekk teħel, Ħjiel jurik il-pass li jmiss u għaliex.';

  @override
  String get hintThreeInARow =>
      'Tliet simboli l-istess ma jistgħux ikunu ħdejn xulxin. Ibdel waħda mill-kaxxi mmarkati.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Ir-ringiela mmarkata',
      'other': 'Il-kolonna mmarkata',
    });
    return 'Kull ringiela u kolonna għandu jkollha 3 stilel u 3 qmura. $_temp0 għandha wisq minn dan is-simbolu.';
  }

  @override
  String get hintSameBroken =>
      'Il-kaxxi magħquda b\'= għandu jkollhom l-istess simbolu.';

  @override
  String get hintDifferentBroken =>
      'Il-kaxxi magħquda b\'× għandu jkollhom simboli differenti.';

  @override
  String get hintWrongCell =>
      'Il-kaxxa mmarkata hija żbaljata. Bħalissa l-ebda regola mhi miksura, iżda b\'dan is-simbolu l-puzzle ma jistax jissolva. Ħassar il-kaxxa.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stilla',
      'other': 'qamar',
    });
    return 'Il-kaxxa mmarkata trid tkun $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stilel',
      'other': 'qmura',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stilla',
      'other': 'qamar',
    });
    return 'Hemm żewġ simboli ħdejn xulxin: $_temp0. Tlieta l-istess wara xulxin mhumiex permessi, għalhekk il-kaxxa mmarkata trid tkun $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stilel',
      'other': 'qmura',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stilla',
      'other': 'qamar',
    });
    return 'Bejn żewġ simboli l-istess ($_temp0) hemm kaxxa vojta waħda biss. L-istess simbolu hemm jagħmel tlieta wara xulxin, għalhekk il-kaxxa mmarkata trid tkun $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stilla',
      'other': 'qamar',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stilla',
      'other': 'qamar',
    });
    return 'Is-sinjal = ifisser li ż-żewġ kaxxi huma l-istess. Il-kaxxa ta\' ħdejha hija $_temp0, għalhekk il-kaxxa mmarkata wkoll trid tkun $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stilla',
      'other': 'qamar',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stilla',
      'other': 'qamar',
    });
    return 'Is-sinjal × ifisser li ż-żewġ kaxxi huma differenti. Il-kaxxa ta\' ħdejha hija $_temp0, għalhekk il-kaxxa mmarkata trid tkun $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Din ir-ringiela',
      'other': 'Din il-kolonna',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stilel',
      'other': 'qmura',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stilel',
      'other': 'qmura',
    });
    return '$_temp0 diġà għandha 3 simboli: $_temp1. Il-kaxxi l-oħra jridu jkunu $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'din ir-ringiela',
      'other': 'din il-kolonna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stilla',
      'other': 'qamar',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'ringiela',
      'other': 'kolonna',
    });
    return 'Kull mod regolari kif timla $_temp0 ipoġġi fil-kaxxa mmarkata: $_temp1. Aħseb flimkien fil-kaxxi vojta u s-sinjali tal-$_temp2.';
  }

  @override
  String get daily => 'Puzzle tal-ġurnata';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Puzzle tal-ġurnata · $difficulty';
  }

  @override
  String get continueDaily => 'Kompli l-puzzle tal-ġurnata';

  @override
  String todaysRanking(int rank) {
    return 'Il-klassifika tal-lum · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Puzzle ġdid fi $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours siegħa $minutes min';
  }

  @override
  String get difficultyEasy => 'Faċli';

  @override
  String get difficultyMedium => 'Medju';

  @override
  String get difficultyHard => 'Diffiċli';

  @override
  String get dailyLabel => 'Tal-ġurnata';

  @override
  String get dailyStartBody =>
      'L-ewwel tentattiv biss jgħodd. L-arloġġ jieqaf meta tkun \'il bogħod mill-puzzle.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Għajnuniet f\'dan il-puzzle: Ħjiel ×$hints, Erġa\' lura ×$undos. Bla żbalji mhux inkluż.';
  }

  @override
  String get dailyStart => 'Ibda';

  @override
  String get dailyOfflineTitle => 'M\'hemmx internet';

  @override
  String get dailyOfflineBody =>
      'Il-puzzle tal-ġurnata jeħtieġ konnessjoni tal-internet. Erġa\' pprova meta tkun online.';

  @override
  String get dailyNotReady =>
      'Il-puzzle tal-lum għadu mhux lest. Erġa\' pprova ftit wara.';

  @override
  String get dailyClosed =>
      'Il-puzzle ta\' din il-ġurnata għalaq. Li jmiss jibda fl-00:00 UTC.';

  @override
  String get dailyFailed => 'Xi ħaġa marret ħażin. Erġa\' pprova ftit wara.';

  @override
  String get dailyHelperUsedUp =>
      'Din l-għajnuna spiċċat għall-puzzle tal-lum.';

  @override
  String get profileNameTitle => 'Isem il-profil';

  @override
  String profileNameBody(int min, int max) {
    return 'Il-oħrajn jaraw dan l-isem fil-klassifika. $min–$max ittri jew ċifri, b\'spazju wieħed bejn il-kliem.';
  }

  @override
  String get profileNameHint => 'Ismek';

  @override
  String get profileNameInvalid => 'Dan l-isem ma jaqbilx mar-regoli.';

  @override
  String get save => 'Issejvja';

  @override
  String get dailySending => 'Qed nibagħtu r-riżultat tiegħek…';

  @override
  String get dailySendFailed =>
      'Ir-riżultat tiegħek ma ntbagħatx. Jintbagħat hekk kif tkun online.';

  @override
  String get retry => 'Erġa\' pprova';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Il-post tiegħek: $rank minn $players';
  }

  @override
  String get leaderboard => 'Klassifika';

  @override
  String get leaderboardToday => 'Illum';

  @override
  String get leaderboardYesterday => 'Ilbieraħ';

  @override
  String get leaderboardNote => 'Il-ġurnata tinbidel fl-00:00 UTC';

  @override
  String get leaderboardEmpty => 'Ħadd għadu ma solvieh.';

  @override
  String get leaderboardNotPlayed =>
      'Ma solvejtx il-puzzle ta\' din il-ġurnata.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Premjijiet għall-ewwel 3: $first / $second / $third trab tal-istilel';
  }

  @override
  String get streakTitle => 'Sensiela ta\' kuljum';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jum',
      few: '$n ijiem',
      one: '1 jum',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Iffriżar: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Solvi l-puzzle tal-ġurnata kuljum biex is-sensiela tiegħek tikber. Iffriżar isalva ġurnata mitlufa iżda ma jżidx mas-sensiela. Kull $week ijiem tirbaħ +$bonus trab tal-istilel.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Solvi $solves puzzles oħra tal-ġurnata biex tirbaħ iffriżar.';
  }

  @override
  String get streakFreezeFull =>
      'L-iffriżar tiegħek mimli. Wieħed ġdid jibda jinġabar hekk kif tuża wieħed.';

  @override
  String get prizeTitle => 'Prosit!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Ġejt #$rank fil-puzzle tal-ġurnata tal-bieraħ! +$dust trab tal-istilel';
  }

  @override
  String get freezeName => 'Iffriżar tas-sensiela';

  @override
  String freezeInfo(int max) {
    return 'Iżomm is-sensiela ta\' kuljum meta taqbeż ġurnata. Tista\' żżomm sa $max.';
  }

  @override
  String get freezeBuy => 'Ixtri';

  @override
  String freezeConfirm(int price) {
    return 'Tixtri iffriżar wieħed tas-sensiela għal $price trab tal-istilel?';
  }

  @override
  String get freezeBought => 'Iffriżar tas-sensiela mixtri.';

  @override
  String get profileName => 'Isem il-profil';

  @override
  String get change => 'Biddel';

  @override
  String freezeFull(int max) {
    return 'Tista\' żżomm l-aktar $max iffriżar.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Orbot';

  @override
  String get linkedGooglePlay => 'Marbut';

  @override
  String get linkedGooglePlayDone =>
      'Il-profil tiegħek huwa marbut ma\' Google Play. Orbtu anki fuq telefon ġdid u ismek, is-sensiela u l-progress tiegħek jiġu miegħek.';

  @override
  String get linkedGooglePlaySwitched =>
      'Qlibt għall-profil ta\' dan il-kont ta\' Google Play.';

  @override
  String get linkFailed =>
      'Ma setax jintrabat ma\' Google Play. Erġa\' pprova.';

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
  String get unlinkTitle => 'Tħoll Google Play?';

  @override
  String get unlinkBody =>
      'Il-progress tiegħek jibqa\' fuq dan it-telefon; is-save fil-cloud, ismek u s-sensiela jibqgħu mal-kont ta\' Google Play. Biex tibdel il-kont, l-ewwel ibdel il-kont fl-app Play Games, imbagħad erġa\' agħfas Orbot hawn.';

  @override
  String get unlink => 'Ħoll';

  @override
  String get unlinkDone => 'Google Play inħall.';

  @override
  String get adFreeActive => 'Bla reklami';

  @override
  String get redeemCode => 'Uża kodiċi';

  @override
  String get redeemCodeBody =>
      'Ikteb il-kodiċi li ngħatajt. Kull kodiċi jaħdem darba għal kull kont.';

  @override
  String get redeem => 'Uża';

  @override
  String get codeInvalid => 'Dan il-kodiċi mhuwiex validu. Iċċekkja l-ittri.';

  @override
  String get codeAlreadyUsed => 'Diġà użajt dan il-kodiċi.';

  @override
  String get codeUsedUp => 'Dan il-kodiċi spiċċa.';

  @override
  String get codeExpired => 'Dan il-kodiċi skada.';

  @override
  String get codeOffline => 'Biex tuża kodiċi trid konnessjoni tal-internet.';

  @override
  String get codeRedeemed => 'Kodiċi użat';

  @override
  String codeRewardDust(int dust) {
    return '+$dust trab tal-istilel';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Ir-reklami tneħħew';

  @override
  String codeRewardItem(String name) {
    return 'Ġdid: $name';
  }

  @override
  String get codeRewardNothingNew => 'Diġà għandek kulma jagħti dan il-kodiċi.';

  @override
  String get codeAdFreeLinkTip =>
      'Orbot Google Play (Issettjar) u l-logħob bla reklami jiġi miegħek fuq telefon ġdid.';

  @override
  String get shopDust => 'Trab';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString trab tal-istilel';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% aktar';
  }

  @override
  String get removeAds => 'Neħħi r-reklami';

  @override
  String get removeAdsBody =>
      'L-ebda reklami aktar bejn il-livelli. Jibqa\' mal-kont Google tiegħek, anki fuq telefon ġdid.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Żdied $dustString trab tal-istilel.';
  }

  @override
  String get storePending =>
      'Il-ħlas għadu pendenti. Jiżdied hekk kif jgħaddi.';

  @override
  String get storeFailed => 'Ix-xiri ma għaddiex. Erġa\' pprova.';

  @override
  String get storeUnavailable =>
      'Ix-xiri mhuwiex disponibbli bħalissa. Kun żgur li Google Play Store huwa installat u aġġornat.';

  @override
  String get dailyReminder => 'Tfakkira ta\' kuljum';

  @override
  String get reminderTitle => 'Puzzle ġdid tal-ġurnata lest';

  @override
  String get reminderBody => 'Il-puzzle tal-lum qed jistennik.';

  @override
  String reminderBodyStreak(int count) {
    return 'Żomm għaddejja s-sensiela ta\' $count jum!';
  }

  @override
  String get reminderAskTitle => 'Infakkruk għada?';

  @override
  String get reminderAskBody =>
      'Nistgħu nibagħtu notifika meta l-puzzle li jmiss tal-ġurnata jkun lest. Tista\' titfiha fl-Issettjar meta trid.';

  @override
  String get reminderAskYes => 'Iva, fakkarni';

  @override
  String get reminderAskNo => 'Mhux issa';

  @override
  String get reminderDenied =>
      'In-notifiki huma mitfija għal din l-app. Tista\' tippermettihom fl-issettjar tat-telefon.';

  @override
  String get cloudSaveTitle => 'Instab save fil-cloud';

  @override
  String get cloudSaveBody =>
      'Dan il-kont ta\' Google Play għandu progress ieħor issejvjat. Liema trid iżżomm? L-ieħor jinbidel.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: Livell $level · $dust trab tal-istilel';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Dan it-telefon: Livell $level · $dust trab tal-istilel';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'Dan it-telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Is-save fil-cloud ġie mtella\': Livell $level.';
  }

  @override
  String get deleteAccount => 'Ħassar il-kont tiegħi';

  @override
  String get deleteAccountTitle => 'Tħassar il-kont tiegħek?';

  @override
  String get deleteAccountBody =>
      'Isem il-profil, is-sensiela, is-save fil-cloud u r-ringieli tiegħek fil-klassifika jitħassru. Il-progress fil-livelli u t-trab tal-istilel jibqgħu fuq dan it-telefon. Dan ma jistax jitreġġa\' lura.';

  @override
  String get deleteAccountDone => 'Il-kont tiegħek tħassar.';

  @override
  String get delete => 'Ħassar';

  @override
  String dailyServerError(String code) {
    return 'Xi ħaġa marret ħażin fuq is-server ($code). Erġa\' pprova ftit wara.';
  }
}
