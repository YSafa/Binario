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
