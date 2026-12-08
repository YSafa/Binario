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
