// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Irish (`ga`).
class AppLocalizationsGa extends AppLocalizations {
  AppLocalizationsGa([String locale = 'ga']) : super(locale);

  @override
  String get subtitle => 'Dúshlán loighce le réaltaí agus gealacha';

  @override
  String get play => 'Imir';

  @override
  String get continueGame => 'Lean ar aghaidh';

  @override
  String get howToPlay => 'Conas imirt';

  @override
  String get ok => 'Ceart go leor';

  @override
  String get back => 'Siar';

  @override
  String level(int n) {
    return 'Leibhéal $n';
  }

  @override
  String playLevel(int n) {
    return 'Imir · Leibhéal $n';
  }

  @override
  String continueLevel(int n) {
    return 'Lean ar aghaidh · Leibhéal $n';
  }

  @override
  String get levels => 'Leibhéil';

  @override
  String get levelNotSolved => 'Gan réiteach fós';

  @override
  String get levelNoRecord =>
      'Níl curiarracht ag an leibhéal seo fós. Réitigh arís é chun ceann a fheiceáil anseo.';

  @override
  String get recordTime => 'An t-am is fearr';

  @override
  String get recordMoves => 'Na beartanna is lú';

  @override
  String get recordNoHints => 'Gan leideanna';

  @override
  String get yes => 'Tá';

  @override
  String get no => 'Níl';

  @override
  String get cancel => 'Cealaigh';

  @override
  String get abandonTitle => 'Leibhéal neamhchríochnaithe';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Níl leibhéal $unfinished críochnaithe. É a fhágáil agus leibhéal $next a oscailt? Caillfear an dul chun cinn sa leibhéal neamhchríochnaithe.';
  }

  @override
  String get challenge => 'Dúshlán ✦';

  @override
  String get challengeBody =>
      'Teastaíonn beagán níos mó smaointeoireachta don leibhéal seo: b\'fhéidir go mbeidh ort féachaint ar shraith nó ar cholún iomlán ag an am céanna.';

  @override
  String get time => 'Am';

  @override
  String get moves => 'Beartanna';

  @override
  String get levelLabel => 'Leibhéal';

  @override
  String get hints => 'Leideanna';

  @override
  String get winTitle => 'Puzal réitithe';

  @override
  String get nextLevel => 'An chéad leibhéal eile';

  @override
  String get mainMenu => 'Príomh-roghchlár';

  @override
  String get hint => 'Leid';

  @override
  String get hintTitle => 'Leid';

  @override
  String get hintMistakeTitle => 'Tá botún ann';

  @override
  String get applyHint => 'Cuir isteach';

  @override
  String get clearCell => 'Glan';

  @override
  String get close => 'Dún';

  @override
  String get undo => 'Cealaigh beart';

  @override
  String get restart => 'Atosaigh';

  @override
  String get rewind => 'Gan locht';

  @override
  String get dust => 'Deannach réaltaí';

  @override
  String get token => 'Comhartha';

  @override
  String get free => 'Saor in aisce';

  @override
  String get shop => 'Siopa';

  @override
  String get shopThemes => 'Téamaí';

  @override
  String get shopStars => 'Réaltaí';

  @override
  String get shopMoons => 'Gealacha';

  @override
  String get shopColors => 'Dathanna';

  @override
  String get helpers => 'Áiseanna';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Leid',
      'undo': 'Cealaigh beart',
      'other': 'Gan locht',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Taispeánann sé an chéad chéim eile agus an fáth; má tá botún ar an gclár, é sin ar dtús.',
      'undo': 'Cealaíonn sé do bheart deireanach.',
      'other': 'Tugann sé an clár ar ais go dtí an uair dheireanach a bhí sé ceart go hiomlán agus cealaíonn sé na beartanna ina dhiaidh.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Agat: $n';
  }

  @override
  String get all => 'Gach ceann';

  @override
  String get confirmPurchase => 'Ceannach';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Ceannaigh · $count × $name · deannach: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name ar dheannach réaltaí: $price. Deimhnigh?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Curtha leis: $count × $name.';
  }

  @override
  String get colorFor => 'Dath:';

  @override
  String get forStars => 'Réaltaí';

  @override
  String get forMoons => 'Gealacha';

  @override
  String get usedOnStars => 'ar na réaltaí';

  @override
  String get usedOnMoons => 'ar na gealacha';

  @override
  String usedOn(String where) {
    return 'In úsáid $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'gealacha',
      'other': 'réaltaí',
    });
    return 'Tá an dath seo in úsáid ar na $_temp0. Ní féidir an dath céanna a bheith ar réaltaí agus ar ghealacha.';
  }

  @override
  String get inventory => 'Stór';

  @override
  String get inUse => 'In úsáid';

  @override
  String get owned => 'Leatsa';

  @override
  String get use => 'Úsáid';

  @override
  String buyFor(int price) {
    return 'Ceannaigh · deannach réaltaí: $price';
  }

  @override
  String get bought => 'Ceannaithe agus in úsáid.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Cuma: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Oíche',
      'sunset': 'Luí na gréine',
      'ocean': 'Aigéan',
      'forest': 'Foraois',
      'lavender': 'Labhandar',
      'aurora': 'Na Saighneáin',
      'desert': 'Fásach',
      'glacier': 'Oighearshruth',
      'nebula': 'Réaltra',
      'coral': 'Sceir',
      'midnight': 'Meán oíche',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Grian',
      'nova': 'Drithle',
      'polar': 'Réalta an tuaiscirt',
      'vega': 'Vega',
      'halo': 'Fáinne solais',
      'aurora': 'Breacadh',
      'comet': 'Cóiméad',
      'zenith': 'Buaicphointe',
      'ember': 'Aibhleog',
      'astra': 'Astra',
      'lyra': 'Cruit',
      'sirius': 'Sirius',
      'dawn': 'Camhaoir',
      'pulse': 'Cuisle',
      'prism': 'Priosma',
      'cosmos': 'Cosmas',
      'flare': 'Lasair',
      'arctic': 'Sioc',
      'lotus': 'Lótas',
      'ion': 'Ian',
      'crown': 'Coróin',
      'echo': 'Macalla',
      'orbit': 'Fithis',
      'radiant': 'Loinnir',
      'solstice': 'Grianstad',
      'mirage': 'Mearú súl',
      'nebula': 'Réaltnéal',
      'photon': 'Fótón',
      'celeste': 'Spéir',
      'equinox': 'Cónocht',
      'lumen': 'Solas',
      'quasar': 'Cuasár',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Corrán',
      'dusk': 'Clapsholas',
      'eclipse': 'Urú',
      'tide': 'Taoide',
      'selene': 'Gealach lán',
      'noctis': 'Dorchadas',
      'crescent': 'Cráitéar',
      'velvet': 'Veilbhit',
      'indigo': 'Gorm oíche',
      'twilight': 'Tráthnóna',
      'dream': 'Aisling',
      'misty': 'Ceomhar',
      'opal': 'Ópal',
      'bluehour': 'An uair ghorm',
      'iris': 'Feileastram',
      'astral': 'Réaltach',
      'rosemoon': 'Gealach rós',
      'coral': 'Coiréal',
      'blush': 'Luisne',
      'amethyst': 'Aimitis',
      'lavender': 'Marmar',
      'marine': 'Farraige',
      'lagoon': 'Cuas',
      'mint': 'Leoithne',
      'jade': 'Séad',
      'pearl': 'Péarla',
      'frost': 'Sioc liath',
      'silver': 'Airgead',
      'cloud': 'Cadás',
      'moonstone': 'Cloch ghealaí',
      'horizon': 'Bun na spéire',
      'aether': 'Éitear',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Ór',
      'cb692f6': 'Corcra',
      'cfde047': 'Líomóid',
      'cfbbf24': 'Lus na gréine',
      'cf59e0b': 'Ómra',
      'cd97706': 'Mil',
      'cfdba74': 'Péitseog',
      'cfb923c': 'Táinséirín',
      'cf97316': 'Oráiste',
      'cff8a5b': 'Bradán',
      'cfb7185': 'Rós',
      'cfda4af': 'Bándearg púdair',
      'cf472b6': 'Bándearg',
      'cf0abfc': 'Magairlín',
      'ce879f9': 'Fiúise',
      'cd8b4fe': 'Líológ',
      'cc084fc': 'Aimitis',
      'ca78bfa': 'Sailchuach',
      'c8b5cf6': 'Fíonchaor',
      'ca5b4fc': 'Néal',
      'c818cf8': 'Gormchorcra',
      'c7c83fd': 'Feileastram',
      'c6366f1': 'Indeagó',
      'c93c5fd': 'Gorm oighir',
      'c60a5fa': 'Gorm spéire',
      'c38bdf8': 'Muir',
      'c0ea5e9': 'Saifír',
      'c67e8f9': 'Aquamairín',
      'c22d3ee': 'Turcaid',
      'c5eead4': 'Glas uisce',
      'c2dd4bf': 'Murlach',
      'c14b8a6': 'Glasghorm',
      'c6ee7b7': 'Mismín',
      'c86efac': 'Péacán',
      'ca3e635': 'Líoma',
      'cbef264': 'Piostáise',
      'cd9f99d': 'Glas tae',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x deannach réaltaí · Féach ar fhógra';

  @override
  String dustAdOffer(int dust) {
    return 'Féach ar fhógra +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Fuair tú deannach réaltaí: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Duais dúbailte: deannach réaltaí +$dust.';
  }

  @override
  String get adUnavailable =>
      'Níorbh fhéidir an fógra a lódáil anois. Bain triail eile as ar ball.';

  @override
  String get privacyOptions => 'Roghanna príobháideachais';

  @override
  String get notEnoughDust =>
      'Níl go leor deannaigh réaltaí agat. Réitigh leibhéil chun tuilleadh a fháil.';

  @override
  String get noMistakes => 'Gan botúin, tá do chlár ar an mbóthar ceart.';

  @override
  String get alreadyChecked =>
      'Sheiceáil tú an clár seo cheana. Déan beart nua ar dtús.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Deannach réaltaí: $dust · Leideanna: $hintTokens · Cealuithe: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Leideanna +$hints, Cealuithe +$undos';
  }

  @override
  String get settings => 'Socruithe';

  @override
  String get sfxVolume => 'Maisíochtaí fuaime';

  @override
  String get darkTheme => 'Téama dorcha';

  @override
  String get vibration => 'Crith';

  @override
  String get language => 'Teanga';

  @override
  String get languageSoon => 'Go luath';

  @override
  String get backToMenu => 'Ar ais go dtí an príomh-roghchlár';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Leagan $version';
  }

  @override
  String get tutorial => 'Treoir';

  @override
  String get openTutorial => 'Oscail an treoir';

  @override
  String get skip => 'Scipeáil';

  @override
  String get start => 'Tosaigh';

  @override
  String get tutorialWrong => 'Ní fós, tapáil uair amháin eile.';

  @override
  String get tutorialWell => 'Ar fheabhas!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tapáil chun cur isteach',
      'pair': 'Dhá cheann taobh le taobh ar a mhéad',
      'lineFull': 'Leath réaltaí, leath gealacha',
      'constraint': 'Na comharthaí = agus ×',
      'other': 'Tá tú réidh!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Athraíonn gach tapáil an cearnóg: folamh → réalta → gealach. Cuir réalta sa chearnóg atá ag lonrú.',
      'pair': 'I sraith nó i gcolún ní féidir trí shiombail chomhionanna a bheith taobh le taobh. Má bhíonn tú i bhfostú, cabhraíonn Leid: brúigh an cnaipe Leid thíos.',
      'lineFull': 'Tá 3 réalta agus 3 ghealach i ngach sraith agus colún. Cuireadh ceathrú gealach sa tsraith seo trí bhotún. Cealaíonn Cealaigh beart do bheart deireanach: brúigh an cnaipe Cealaigh beart.',
      'constraint': 'Tá cearnóga atá ceangailte le = mar an gcéanna, agus iad siúd le × difriúil. Tá botún i do dhá bheart dheireanacha. Tugann Gan locht an clár ar ais go dtí an uair dheireanach a bhí sé ceart go hiomlán: brúigh an cnaipe Gan locht.',
      'other': 'Réitítear gach puzal le loighic amháin, gan buille faoi thuairim. Tá Leid, Cealaigh beart agus Gan locht leat i ngach leibhéal. Bain sult as!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Taispeánann Leid an chéad chéim eile agus an fáth: ní féidir an tríú gealach a chur in aice leis an dá ghealach mharcáilte. Cuir réalta sa chearnóg atá ag lonrú.',
      'lineFull': 'Cealaíodh an ghealach. Tá 3 ghealach sa tsraith cheana; cad a théann sa chearnóg dheireanach?',
      'constraint': 'Cealaíodh na beartanna míchearta. Gealach atá sa chearnóg in aice léi agus tá = eatarthu; cad a théann sa chearnóg atá ag lonrú?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Áiseanna agus duaiseanna';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'I ngach leibhéal tá saor in aisce agat: leideanna $hints, cealuithe $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Gach $every leibhéal, tugann an chéad réiteach leideanna +$hints agus cealuithe +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Nuair a bhíonn na húsáidí saor in aisce agus na comharthaí ídithe, cosnaíonn áiseanna deannach réaltaí: leid $hint, cealú $undo, Gan locht $rewind. Is féidir iad a cheannach roimh ré sa chluaisín Áiseanna sa siopa freisin.';
  }

  @override
  String get helperRuleCheck =>
      'Ní sheiceálann Gan locht an clár céanna faoi dhó; déan beart nua sula n-úsáideann tú arís é.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Tugann an chéad réiteach ar leibhéal nua deannach réaltaí: $reward, agus +$bonus eile gan leideanna. Tugann dúshláin $multiplier oiread.';
  }

  @override
  String get statsTitle => 'Staitisticí';

  @override
  String get statSolved => 'Réitithe';

  @override
  String get statBest => 'An t-am is fearr';

  @override
  String get statAverage => 'Meán';

  @override
  String get statNoHints => 'Réitithe gan leideanna';

  @override
  String get statLevel => 'Leibhéal reatha';

  @override
  String get statTotal => 'Am iomlán';

  @override
  String get statHintsUsed => 'Leideanna a úsáideadh';

  @override
  String get statFewestMoves => 'Na beartanna is lú';

  @override
  String get statAverageMoves => 'Meánlíon beart';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Curiarracht nua!';

  @override
  String get record => 'Curiarracht';

  @override
  String get statsEmpty =>
      'Níl aon leibhéal réitithe fós. Beidh do staitisticí le feiceáil anseo tar éis an chéad leibhéil.';

  @override
  String get rule1 =>
      'Cuir réalta nó gealach i ngach cearnóg. Athraíonn gach tapáil í: folamh → réalta → gealach → folamh.';

  @override
  String get rule2 =>
      'I sraith nó i gcolún ní féidir níos mó ná dhá shiombail chomhionanna a bheith taobh le taobh.';

  @override
  String get rule3 => 'Tá 3 réalta agus 3 ghealach i ngach sraith agus colún.';

  @override
  String get rule4 =>
      'Caithfidh cearnóga atá ceangailte le = a bheith mar an gcéanna, agus iad siúd le × difriúil.';

  @override
  String get rule5 =>
      'Is féidir gach puzal a réiteach le loighic amháin, gan buille faoi thuairim. Má bhíonn tú i bhfostú, taispeánann Leid an chéad chéim eile agus an fáth.';

  @override
  String get hintThreeInARow =>
      'Ní féidir trí shiombail chomhionanna a bheith taobh le taobh. Athraigh ceann de na cearnóga marcáilte.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'tsraith',
      'other': 'cholún',
    });
    return 'Caithfidh 3 réalta agus 3 ghealach a bheith i ngach sraith agus colún. Tá an iomarca den tsiombail seo sa $_temp0 marcáilte.';
  }

  @override
  String get hintSameBroken =>
      'Caithfidh an tsiombail chéanna a bheith i gcearnóga atá ceangailte le =.';

  @override
  String get hintDifferentBroken =>
      'Caithfidh siombailí difriúla a bheith i gcearnóga atá ceangailte le ×.';

  @override
  String get hintWrongCell =>
      'Tá an chearnóg mharcáilte mícheart. Níl aon riail á briseadh anois, ach leis an tsiombail seo ní féidir an puzal a réiteach. Glan an chearnóg.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'réalta',
      'other': 'gealach',
    });
    return 'Caithfidh $_temp0 a bheith sa chearnóg mharcáilte.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'réaltaí',
      'other': 'gealacha',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'réalta',
      'other': 'gealach',
    });
    return 'Tá dhá shiombail taobh le taobh: $_temp0. Ní cheadaítear trí cinn as a chéile, mar sin caithfidh $_temp1 a bheith sa chearnóg mharcáilte.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'réaltaí',
      'other': 'gealacha',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'réalta',
      'other': 'gealach',
    });
    return 'Níl ach bearna amháin idir dhá shiombail chomhionanna ($_temp0). Dhéanfadh an tsiombail chéanna ansin trí cinn as a chéile, mar sin caithfidh $_temp1 a bheith sa chearnóg mharcáilte.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'réalta',
      'other': 'gealach',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'réalta',
      'other': 'gealach',
    });
    return 'Ciallaíonn an comhartha = go bhfuil an dá chearnóg mar an gcéanna. Tá $_temp0 sa chearnóg in aice léi, mar sin caithfidh $_temp1 a bheith sa chearnóg mharcáilte freisin.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'réalta',
      'other': 'gealach',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'réalta',
      'other': 'gealach',
    });
    return 'Ciallaíonn an comhartha × go bhfuil an dá chearnóg difriúil. Tá $_temp0 sa chearnóg in aice léi, mar sin caithfidh $_temp1 a bheith sa chearnóg mharcáilte.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'tsraith',
      'other': 'cholún',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'réaltaí',
      'other': 'gealacha',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'réaltaí',
      'other': 'gealacha',
    });
    return 'Tá 3 shiombail sa $_temp0 seo cheana: $_temp1. Caithfidh na cearnóga eile a bheith ina $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'tsraith',
      'other': 'colún',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'réalta',
      'other': 'gealach',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'tsraith',
      'other': 'cholúin',
    });
    return 'Cuireann gach bealach rialta chun an $_temp0 seo a líonadh an méid seo sa chearnóg mharcáilte: $_temp1. Smaoinigh ar bhearnaí agus ar chomharthaí an $_temp2 le chéile.';
  }

  @override
  String get daily => 'Puzal an lae';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Puzal an lae · $difficulty';
  }

  @override
  String get continueDaily => 'Lean le puzal an lae';

  @override
  String todaysRanking(int rank) {
    return 'Rangú an lae inniu · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Puzal nua i gceann $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours u $minutes nóim';
  }

  @override
  String get difficultyEasy => 'Éasca';

  @override
  String get difficultyMedium => 'Measartha';

  @override
  String get difficultyHard => 'Deacair';

  @override
  String get dailyLabel => 'Laethúil';

  @override
  String get dailyStartBody =>
      'Ní áirítear ach an chéad iarracht. Stopann an clog nuair nach bhfuil tú ag an bpuzal.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Áiseanna sa phuzal seo: Leid ×$hints, Cealaigh beart ×$undos. Níl Gan locht ar fáil.';
  }

  @override
  String get dailyStart => 'Tosaigh';

  @override
  String get dailyOfflineTitle => 'Gan idirlíon';

  @override
  String get dailyOfflineBody =>
      'Teastaíonn ceangal idirlín don phuzal laethúil. Bain triail eile as nuair a bheidh tú ar líne.';

  @override
  String get dailyNotReady =>
      'Níl puzal an lae inniu réidh fós. Bain triail eile as ar ball.';

  @override
  String get dailyClosed =>
      'Tá puzal an lae seo dúnta. Tosaíonn an chéad cheann eile ag 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Chuaigh rud éigin amú. Bain triail eile as ar ball.';

  @override
  String get dailyHelperUsedUp =>
      'Tá an áis seo ídithe do phuzal an lae inniu.';

  @override
  String get profileNameTitle => 'Ainm próifíle';

  @override
  String profileNameBody(int min, int max) {
    return 'Feiceann daoine eile an t-ainm seo ar an gclár ceannairí. $min–$max litir nó digit, le spás amháin idir focail.';
  }

  @override
  String get profileNameHint => 'D\'ainm';

  @override
  String get profileNameInvalid =>
      'Ní réitíonn an t-ainm seo leis na rialacha.';

  @override
  String get save => 'Sábháil';

  @override
  String get dailySending => 'Do thoradh á sheoladh…';

  @override
  String get dailySendFailed =>
      'Níorbh fhéidir do thoradh a sheoladh. Seolfar é nuair a bheidh tú ar líne.';

  @override
  String get retry => 'Bain triail eile as';

  @override
  String dailyYourRank(int rank, int players) {
    return 'D\'áit: $rank as $players';
  }

  @override
  String get leaderboard => 'Clár ceannairí';

  @override
  String get leaderboardToday => 'Inniu';

  @override
  String get leaderboardYesterday => 'Inné';

  @override
  String get leaderboardNote => 'Athraíonn an lá ag 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Níor réitigh aon duine é fós.';

  @override
  String get leaderboardNotPlayed => 'Níor réitigh tú puzal an lae seo.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Duaiseanna don 3 is fearr: $first / $second / $third deannach réaltaí';
  }

  @override
  String get streakTitle => 'Sraith laethúil';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n lá',
      one: '1 lá',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Reoiteoirí: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Réitigh puzal an lae gach lá chun do shraith a mhéadú. Sábhálann reoiteoir lá a chailltear ach ní chuireann sé leis an tsraith. Gach $week lá gheobhaidh tú +$bonus deannach réaltaí.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Réitigh $solves phuzal laethúla eile chun reoiteoir a thuilleamh.';
  }

  @override
  String get streakFreezeFull =>
      'Tá do reoiteoirí lán. Tosaíonn ceann nua ag carnadh nuair a úsáideann tú ceann.';

  @override
  String get prizeTitle => 'Comhghairdeas!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Bhí tú #$rank i bpuzal an lae inné! +$dust deannach réaltaí';
  }

  @override
  String get freezeName => 'Reoiteoir sraithe';

  @override
  String freezeInfo(int max) {
    return 'Coinníonn sé do shraith laethúil nuair a chailleann tú lá. Is féidir leat suas le $max a bheith agat.';
  }

  @override
  String get freezeBuy => 'Ceannaigh';

  @override
  String freezeConfirm(int price) {
    return '1 reoiteoir sraithe a cheannach ar $price deannach réaltaí?';
  }

  @override
  String get freezeBought => 'Reoiteoir sraithe ceannaithe.';

  @override
  String get profileName => 'Ainm próifíle';

  @override
  String get change => 'Athraigh';

  @override
  String freezeFull(int max) {
    return 'Ní féidir leat níos mó ná $max reoiteoir a bheith agat.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Nasc';

  @override
  String get linkedGooglePlay => 'Nasctha';

  @override
  String get linkedGooglePlayDone =>
      'Tá do phróifíl nasctha le Google Play. Nasc é ar fhón nua freisin agus tiocfaidh d\'ainm, do shraith agus do dhul chun cinn leat.';

  @override
  String get linkedGooglePlaySwitched =>
      'Aistrithe go próifíl an chuntais Google Play seo.';

  @override
  String get linkFailed =>
      'Níorbh fhéidir nascadh le Google Play. Bain triail eile as.';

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
  String get unlinkTitle => 'Google Play a dhínascadh?';

  @override
  String get unlinkBody =>
      'Fanann do dhul chun cinn ar an bhfón seo; fanann do shábháil scamaill, d\'ainm agus do shraith leis an gcuntas Google Play. Chun cuntas a athrú, athraigh an cuntas san aip Play Games ar dtús, ansin tapáil Nasc anseo arís.';

  @override
  String get unlink => 'Dínasc';

  @override
  String get unlinkDone => 'Tá Google Play dínasctha.';

  @override
  String get adFreeActive => 'Gan fógraí';

  @override
  String get redeemCode => 'Fuascail cód';

  @override
  String get redeemCodeBody =>
      'Clóscríobh an cód a tugadh duit. Oibríonn gach cód uair amháin in aghaidh an chuntais.';

  @override
  String get redeem => 'Fuascail';

  @override
  String get codeInvalid => 'Níl an cód seo bailí. Seiceáil na litreacha.';

  @override
  String get codeAlreadyUsed => 'D\'úsáid tú an cód seo cheana.';

  @override
  String get codeUsedUp => 'Tá an cód seo ídithe.';

  @override
  String get codeExpired => 'Tá an cód seo imithe in éag.';

  @override
  String get codeOffline => 'Teastaíonn ceangal idirlín chun cód a fhuascailt.';

  @override
  String get codeRedeemed => 'Cód fuascailte';

  @override
  String codeRewardDust(int dust) {
    return '+$dust deannach réaltaí';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Fógraí bainte';

  @override
  String codeRewardItem(String name) {
    return 'Nua: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Tá gach rud a thugann an cód seo agat cheana.';

  @override
  String get codeAdFreeLinkTip =>
      'Nasc Google Play (Socruithe) agus tiocfaidh an imirt gan fógraí leat chuig fón nua.';

  @override
  String get shopDust => 'Deannach';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString deannach réaltaí';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% níos mó';
  }

  @override
  String get removeAds => 'Bain na fógraí';

  @override
  String get removeAdsBody =>
      'Gan fógraí idir leibhéil níos mó. Fanann sé le do chuntas Google, ar fhón nua freisin.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString deannach réaltaí curtha leis.';
  }

  @override
  String get storePending =>
      'Íocaíocht ar feitheamh. Cuirfear leis é a luaithe a théann sé tríd.';

  @override
  String get storeFailed =>
      'Níor éirigh leis an gceannach. Bain triail eile as.';

  @override
  String get storeUnavailable =>
      'Níl ceannacháin ar fáil faoi láthair. Bí cinnte go bhfuil Google Play Store suiteáilte agus cothrom le dáta.';

  @override
  String get dailyReminder => 'Meabhrúchán laethúil';

  @override
  String get reminderTitle => 'Tá puzal nua an lae réidh';

  @override
  String get reminderBody => 'Tá puzal an lae inniu ag fanacht leat.';

  @override
  String reminderBodyStreak(int count) {
    return 'Coinnigh do shraith $count lá ag dul!';
  }

  @override
  String get reminderAskTitle => 'An gcuirfimid i gcuimhne duit amárach?';

  @override
  String get reminderAskBody =>
      'Is féidir linn fógra a sheoladh nuair a bheidh an chéad phuzal laethúil eile réidh. Is féidir leat é a mhúchadh i Socruithe am ar bith.';

  @override
  String get reminderAskYes => 'Cuir, le do thoil';

  @override
  String get reminderAskNo => 'Ní anois';

  @override
  String get reminderDenied =>
      'Tá fógraí múchta don aip seo. Is féidir leat iad a cheadú i socruithe an fhóin.';

  @override
  String get cloudSaveTitle => 'Sábháil scamaill aimsithe';

  @override
  String get cloudSaveBody =>
      'Tá dul chun cinn eile sábháilte ag an gcuntas Google Play seo. Cé acu ar mhaith leat a choinneáil? Cuirfear an ceann eile ina áit.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Scamall: Leibhéal $level · $dust deannach réaltaí';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'An fón seo: Leibhéal $level · $dust deannach réaltaí';
  }

  @override
  String get cloudSaveUseCloud => 'Scamall';

  @override
  String get cloudSaveUsePhone => 'An fón seo';

  @override
  String cloudSaveRestored(int level) {
    return 'Sábháil scamaill lódáilte: Leibhéal $level.';
  }

  @override
  String get deleteAccount => 'Scrios mo chuntas';

  @override
  String get deleteAccountTitle => 'Do chuntas a scriosadh?';

  @override
  String get deleteAccountBody =>
      'Scriosfar d\'ainm próifíle, do shraith, do shábháil scamaill agus do línte ar an gclár ceannairí. Fanfaidh do dhul chun cinn sna leibhéil agus do dheannach réaltaí ar an bhfón seo. Ní féidir é seo a chealú.';

  @override
  String get deleteAccountDone => 'Scriosadh do chuntas.';

  @override
  String get delete => 'Scrios';

  @override
  String dailyServerError(String code) {
    return 'Chuaigh rud éigin amú ar an bhfreastalaí ($code). Bain triail eile as ar ball.';
  }
}
