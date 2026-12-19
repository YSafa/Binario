// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Welsh (`cy`).
class AppLocalizationsCy extends AppLocalizations {
  AppLocalizationsCy([String locale = 'cy']) : super(locale);

  @override
  String get subtitle => 'Pos rhesymeg o sêr a lleuadau';

  @override
  String get play => 'Chwarae';

  @override
  String get continueGame => 'Parhau';

  @override
  String get howToPlay => 'Sut i chwarae';

  @override
  String get ok => 'Iawn';

  @override
  String get back => 'Yn ôl';

  @override
  String level(int n) {
    return 'Lefel $n';
  }

  @override
  String playLevel(int n) {
    return 'Chwarae · Lefel $n';
  }

  @override
  String continueLevel(int n) {
    return 'Parhau · Lefel $n';
  }

  @override
  String get levels => 'Lefelau';

  @override
  String get levelNotSolved => 'Heb ei datrys eto';

  @override
  String get levelNoRecord =>
      'Does dim record i\'r lefel hon eto. Datryswch hi eto i weld un yma.';

  @override
  String get recordTime => 'Amser gorau';

  @override
  String get recordMoves => 'Lleiaf o symudiadau';

  @override
  String get recordNoHints => 'Heb awgrymiadau';

  @override
  String get yes => 'Ie';

  @override
  String get no => 'Na';

  @override
  String get cancel => 'Canslo';

  @override
  String get abandonTitle => 'Lefel heb ei gorffen';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Dydy lefel $unfinished ddim wedi\'i gorffen. Ei gadael ac agor lefel $next? Bydd y cynnydd yn y lefel heb ei gorffen yn cael ei golli.';
  }

  @override
  String get challenge => 'Her ✦';

  @override
  String get challengeBody =>
      'Mae\'r lefel hon angen ychydig mwy o feddwl: efallai y bydd angen edrych ar res neu golofn gyfan ar unwaith.';

  @override
  String get time => 'Amser';

  @override
  String get moves => 'Symudiadau';

  @override
  String get levelLabel => 'Lefel';

  @override
  String get hints => 'Awgrymiadau';

  @override
  String get winTitle => 'Pos wedi\'i ddatrys';

  @override
  String get nextLevel => 'Lefel nesaf';

  @override
  String get mainMenu => 'Prif ddewislen';

  @override
  String get hint => 'Awgrym';

  @override
  String get hintTitle => 'Awgrym';

  @override
  String get hintMistakeTitle => 'Mae camgymeriad';

  @override
  String get applyHint => 'Gosod';

  @override
  String get clearCell => 'Clirio';

  @override
  String get close => 'Cau';

  @override
  String get undo => 'Dadwneud';

  @override
  String get restart => 'Ailddechrau';

  @override
  String get rewind => 'Di-fai';

  @override
  String get dust => 'Llwch sêr';

  @override
  String get token => 'Tocyn';

  @override
  String get free => 'Am ddim';

  @override
  String get shop => 'Siop';

  @override
  String get shopThemes => 'Themâu';

  @override
  String get shopStars => 'Sêr';

  @override
  String get shopMoons => 'Lleuadau';

  @override
  String get shopColors => 'Lliwiau';

  @override
  String get helpers => 'Cymhorthion';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Awgrym',
      'undo': 'Dadwneud',
      'other': 'Di-fai',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Yn dangos y cam nesaf a pham; os oes camgymeriad ar y bwrdd, hwnnw yn gyntaf.',
      'undo': 'Yn dadwneud eich symudiad olaf.',
      'other': 'Yn mynd â\'r bwrdd yn ôl i\'r tro olaf roedd yn hollol gywir ac yn dadwneud y symudiadau wedyn.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Gennych: $n';
  }

  @override
  String get all => 'Y cyfan';

  @override
  String get confirmPurchase => 'Prynu';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Prynu · $count × $name · llwch: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name am lwch sêr: $price. Cadarnhau?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Wedi ychwanegu: $count × $name.';
  }

  @override
  String get colorFor => 'Lliw:';

  @override
  String get forStars => 'Sêr';

  @override
  String get forMoons => 'Lleuadau';

  @override
  String get usedOnStars => 'ar y sêr';

  @override
  String get usedOnMoons => 'ar y lleuadau';

  @override
  String usedOn(String where) {
    return 'Yn cael ei ddefnyddio $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'lleuadau',
      'other': 'sêr',
    });
    return 'Mae\'r lliw hwn yn cael ei ddefnyddio ar y $_temp0. Does dim modd i sêr a lleuadau fod yr un lliw.';
  }

  @override
  String get inventory => 'Stoc';

  @override
  String get inUse => 'Ar waith';

  @override
  String get owned => 'Eich un chi';

  @override
  String get use => 'Defnyddio';

  @override
  String buyFor(int price) {
    return 'Prynu · llwch sêr: $price';
  }

  @override
  String get bought => 'Wedi\'i brynu ac ar waith.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Golwg: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Nos',
      'sunset': 'Machlud',
      'ocean': 'Cefnfor',
      'forest': 'Coedwig',
      'lavender': 'Lafant',
      'aurora': 'Goleuni\'r gogledd',
      'desert': 'Anialwch',
      'glacier': 'Rhewlif',
      'nebula': 'Galaeth',
      'coral': 'Rîff',
      'midnight': 'Hanner nos',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Haul',
      'nova': 'Gwreichionen',
      'polar': 'Seren y gogledd',
      'vega': 'Fega',
      'halo': 'Eurgylch',
      'aurora': 'Glasddydd',
      'comet': 'Comed',
      'zenith': 'Sênit',
      'ember': 'Marworyn',
      'astra': 'Astra',
      'lyra': 'Telyn',
      'sirius': 'Sirius',
      'dawn': 'Gwawr',
      'pulse': 'Curiad',
      'prism': 'Prism',
      'cosmos': 'Cosmos',
      'flare': 'Fflam',
      'arctic': 'Rhew',
      'lotus': 'Lotws',
      'ion': 'Ïon',
      'crown': 'Coron',
      'echo': 'Atsain',
      'orbit': 'Orbit',
      'radiant': 'Disgleirdeb',
      'solstice': 'Heuldro',
      'mirage': 'Rhith',
      'nebula': 'Nifwl',
      'photon': 'Ffoton',
      'celeste': 'Wybren',
      'equinox': 'Cyhydnos',
      'lumen': 'Golau',
      'quasar': 'Cwasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Cilgant',
      'dusk': 'Cyfnos',
      'eclipse': 'Diffyg',
      'tide': 'Llanw',
      'selene': 'Lleuad lawn',
      'noctis': 'Tywyllwch',
      'crescent': 'Crater',
      'velvet': 'Melfed',
      'indigo': 'Glas nos',
      'twilight': 'Noswaith',
      'dream': 'Breuddwyd',
      'misty': 'Niwlog',
      'opal': 'Opal',
      'bluehour': 'Awr las',
      'iris': 'Iris',
      'astral': 'Serennog',
      'rosemoon': 'Lleuad rosyn',
      'coral': 'Cwrel',
      'blush': 'Gwrid',
      'amethyst': 'Amethyst',
      'lavender': 'Marmor',
      'marine': 'Môr',
      'lagoon': 'Cilfach',
      'mint': 'Awel',
      'jade': 'Jâd',
      'pearl': 'Perl',
      'frost': 'Llwydrew',
      'silver': 'Arian',
      'cloud': 'Cotwm',
      'moonstone': 'Maen lleuad',
      'horizon': 'Gorwel',
      'aether': 'Ether',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Aur',
      'cb692f6': 'Porffor',
      'cfde047': 'Lemwn',
      'cfbbf24': 'Blodyn haul',
      'cf59e0b': 'Ambr',
      'cd97706': 'Mêl',
      'cfdba74': 'Eirinen wlanog',
      'cfb923c': 'Tanjerîn',
      'cf97316': 'Oren',
      'cff8a5b': 'Eog',
      'cfb7185': 'Rhosyn',
      'cfda4af': 'Pinc powdr',
      'cf472b6': 'Pinc',
      'cf0abfc': 'Tegeirian',
      'ce879f9': 'Ffiwsia',
      'cd8b4fe': 'Lelog',
      'cc084fc': 'Amethyst',
      'ca78bfa': 'Fioled',
      'c8b5cf6': 'Grawnwin',
      'ca5b4fc': 'Cwmwl',
      'c818cf8': 'Pyrwinc',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Glas rhew',
      'c60a5fa': 'Glas awyr',
      'c38bdf8': 'Môr',
      'c0ea5e9': 'Saffir',
      'c67e8f9': 'Acwamarin',
      'c22d3ee': 'Gwyrddlas',
      'c5eead4': 'Gwyrdd dŵr',
      'c2dd4bf': 'Morlyn',
      'c14b8a6': 'Corhwyaden',
      'c6ee7b7': 'Mintys',
      'c86efac': 'Eginyn',
      'ca3e635': 'Leim',
      'cbef264': 'Pistasio',
      'cd9f99d': 'Gwyrdd te',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x llwch sêr · Gwylio hysbyseb';

  @override
  String dustAdOffer(int dust) {
    return 'Gwylio hysbyseb +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Rydych wedi ennill llwch sêr: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Gwobr wedi\'i dyblu: llwch sêr +$dust.';
  }

  @override
  String get adUnavailable =>
      'Doedd dim modd llwytho\'r hysbyseb nawr. Rhowch gynnig arall ymhen ychydig.';

  @override
  String get privacyOptions => 'Dewisiadau preifatrwydd';

  @override
  String get notEnoughDust =>
      'Does gennych chi ddim digon o lwch sêr. Datryswch lefelau i ennill mwy.';

  @override
  String get noMistakes =>
      'Dim camgymeriadau, mae\'ch bwrdd ar y trywydd iawn.';

  @override
  String get alreadyChecked =>
      'Rydych wedi gwirio\'r bwrdd hwn yn barod. Gwnewch symudiad newydd yn gyntaf.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Llwch sêr: $dust · Awgrymiadau: $hintTokens · Dadwneud: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Awgrymiadau +$hints, Dadwneud +$undos';
  }

  @override
  String get settings => 'Gosodiadau';

  @override
  String get sfxVolume => 'Effeithiau sain';

  @override
  String get darkTheme => 'Thema dywyll';

  @override
  String get vibration => 'Dirgrynu';

  @override
  String get language => 'Iaith';

  @override
  String get languageSoon => 'Yn fuan';

  @override
  String get backToMenu => 'Yn ôl i\'r brif ddewislen';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Fersiwn $version';
  }

  @override
  String get tutorial => 'Tiwtorial';

  @override
  String get openTutorial => 'Agor y tiwtorial';

  @override
  String get skip => 'Hepgor';

  @override
  String get start => 'Dechrau';

  @override
  String get tutorialWrong => 'Ddim eto, tapiwch unwaith eto.';

  @override
  String get tutorialWell => 'Gwych!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tapio i osod',
      'pair': 'Dim mwy na dau ochr yn ochr',
      'lineFull': 'Hanner sêr, hanner lleuadau',
      'constraint': 'Yr arwyddion = a ×',
      'other': 'Rydych chi\'n barod!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Mae pob tap ar sgwâr yn ei newid: gwag → seren → lleuad. Rhowch seren yn y sgwâr disglair.',
      'pair': 'Mewn rhes neu golofn ni all tri symbol tebyg fod ochr yn ochr. Os ydych chi\'n sownd, mae Awgrym yn helpu: pwyswch y botwm Awgrym isod.',
      'lineFull': 'Mae gan bob rhes a cholofn 3 seren a 3 lleuad. Cafodd pedwaredd lleuad ei rhoi yn y rhes hon trwy gamgymeriad. Mae Dadwneud yn dadwneud eich symudiad olaf: pwyswch y botwm Dadwneud.',
      'constraint': 'Mae sgwariau wedi\'u cysylltu â = yr un fath, a rhai â × yn wahanol. Mae camgymeriad yn eich dau symudiad olaf. Mae Di-fai yn mynd â\'r bwrdd yn ôl i\'r tro olaf roedd yn hollol gywir: pwyswch y botwm Di-fai.',
      'other': 'Mae pob pos yn cael ei ddatrys trwy resymeg yn unig, heb ddyfalu. Mae Awgrym, Dadwneud a Di-fai gyda chi ym mhob lefel. Mwynhewch!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Mae Awgrym yn dangos y cam nesaf a pham: ni all trydedd lleuad fynd wrth ymyl y ddwy leuad sydd wedi\'u marcio. Rhowch seren yn y sgwâr disglair.',
      'lineFull': 'Mae\'r lleuad wedi\'i dadwneud. Mae gan y rhes 3 lleuad yn barod; beth sy\'n mynd yn y sgwâr olaf?',
      'constraint': 'Mae\'r symudiadau anghywir wedi\'u dadwneud. Lleuad yw\'r sgwâr cyfagos ac mae = rhyngddynt; beth sy\'n mynd yn y sgwâr disglair?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Cymhorthion a gwobrau';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Ym mhob lefel mae gennych am ddim: awgrymiadau $hints, dadwneud $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Bob $every lefel, mae\'r datrysiad cyntaf yn rhoi awgrymiadau +$hints a dadwneud +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Pan fydd y defnyddiau am ddim a\'r tocynnau wedi gorffen, mae cymhorthion yn costio llwch sêr: awgrym $hint, dadwneud $undo, Di-fai $rewind. Gallwch hefyd eu prynu ymlaen llaw yn nhab Cymhorthion y siop.';
  }

  @override
  String get helperRuleCheck =>
      'Dydy Di-fai ddim yn gwirio\'r un bwrdd ddwywaith; gwnewch symudiad newydd cyn ei ddefnyddio eto.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Mae datrys lefel newydd am y tro cyntaf yn rhoi llwch sêr: $reward, a +$bonus arall heb awgrymiadau. Mae heriau\'n rhoi $multiplier gwaith cymaint.';
  }

  @override
  String get statsTitle => 'Ystadegau';

  @override
  String get statSolved => 'Wedi\'u datrys';

  @override
  String get statBest => 'Amser gorau';

  @override
  String get statAverage => 'Cyfartaledd';

  @override
  String get statNoHints => 'Wedi\'u datrys heb awgrymiadau';

  @override
  String get statLevel => 'Lefel bresennol';

  @override
  String get statTotal => 'Cyfanswm amser';

  @override
  String get statHintsUsed => 'Awgrymiadau a ddefnyddiwyd';

  @override
  String get statFewestMoves => 'Lleiaf o symudiadau';

  @override
  String get statAverageMoves => 'Symudiadau ar gyfartaledd';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Record newydd!';

  @override
  String get record => 'Record';

  @override
  String get statsEmpty =>
      'Dim lefelau wedi\'u datrys eto. Bydd eich ystadegau\'n ymddangos yma ar ôl y lefel gyntaf.';

  @override
  String get rule1 =>
      'Rhowch seren neu leuad ym mhob sgwâr. Mae pob tap yn ei newid: gwag → seren → lleuad → gwag.';

  @override
  String get rule2 =>
      'Mewn rhes neu golofn gall dim mwy na dau symbol tebyg fod ochr yn ochr.';

  @override
  String get rule3 => 'Mae gan bob rhes a cholofn 3 seren a 3 lleuad.';

  @override
  String get rule4 =>
      'Rhaid i sgwariau wedi\'u cysylltu â = fod yr un fath, a rhai â × yn wahanol.';

  @override
  String get rule5 =>
      'Mae modd datrys pob pos trwy resymeg yn unig, heb ddyfalu. Os ydych chi\'n sownd, mae Awgrym yn dangos y cam nesaf a pham.';

  @override
  String get hintThreeInARow =>
      'Ni all tri symbol tebyg fod ochr yn ochr. Newidiwch un o\'r sgwariau sydd wedi\'u marcio.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rhes',
      'other': 'golofn',
    });
    return 'Rhaid i bob rhes a cholofn gael 3 seren a 3 lleuad. Mae gan y $_temp0 sydd wedi\'i marcio ormod o\'r symbol hwn.';
  }

  @override
  String get hintSameBroken =>
      'Rhaid i sgwariau wedi\'u cysylltu â = gael yr un symbol.';

  @override
  String get hintDifferentBroken =>
      'Rhaid i sgwariau wedi\'u cysylltu â × gael symbolau gwahanol.';

  @override
  String get hintWrongCell =>
      'Mae\'r sgwâr sydd wedi\'i farcio\'n anghywir. Does dim rheol yn cael ei thorri nawr, ond gyda\'r symbol hwn does dim modd datrys y pos. Cliriwch y sgwâr.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'seren',
      'other': 'lleuad',
    });
    return 'Rhaid i\'r sgwâr sydd wedi\'i farcio fod yn $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'sêr',
      'other': 'lleuadau',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'seren',
      'other': 'lleuad',
    });
    return 'Mae dau symbol ochr yn ochr: $_temp0. Ni chaniateir tri yn olynol, felly rhaid i\'r sgwâr sydd wedi\'i farcio fod yn $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'sêr',
      'other': 'lleuadau',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'seren',
      'other': 'lleuad',
    });
    return 'Mae un bwlch yn unig rhwng dau symbol tebyg ($_temp0). Byddai\'r un symbol yno\'n gwneud tri yn olynol, felly rhaid i\'r sgwâr sydd wedi\'i farcio fod yn $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'seren',
      'other': 'lleuad',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'seren',
      'other': 'lleuad',
    });
    return 'Mae\'r arwydd = yn golygu bod y ddau sgwâr yr un fath. Mae\'r sgwâr cyfagos yn $_temp0, felly rhaid i\'r sgwâr sydd wedi\'i farcio hefyd fod yn $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'seren',
      'other': 'lleuad',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'seren',
      'other': 'lleuad',
    });
    return 'Mae\'r arwydd × yn golygu bod y ddau sgwâr yn wahanol. Mae\'r sgwâr cyfagos yn $_temp0, felly rhaid i\'r sgwâr sydd wedi\'i farcio fod yn $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rhes',
      'other': 'golofn',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'sêr',
      'other': 'lleuadau',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'sêr',
      'other': 'lleuadau',
    });
    return 'Mae gan y $_temp0 hon 3 symbol yn barod: $_temp1. Rhaid i\'r sgwariau eraill fod yn $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rhes',
      'other': 'golofn',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'seren',
      'other': 'lleuad',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'rhes',
      'other': 'golofn',
    });
    return 'Mae pob ffordd o lenwi\'r $_temp0 hon yn ôl y rheolau yn rhoi hyn yn y sgwâr sydd wedi\'i farcio: $_temp1. Meddyliwch am fylchau ac arwyddion y $_temp2 gyda\'i gilydd.';
  }

  @override
  String get daily => 'Pos y dydd';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Pos y dydd · $difficulty';
  }

  @override
  String get continueDaily => 'Parhau â phos y dydd';

  @override
  String todaysRanking(int rank) {
    return 'Safle heddiw · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Pos newydd ymhen $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours awr $minutes mun';
  }

  @override
  String get difficultyEasy => 'Hawdd';

  @override
  String get difficultyMedium => 'Canolig';

  @override
  String get difficultyHard => 'Anodd';

  @override
  String get dailyLabel => 'Dyddiol';

  @override
  String get dailyStartBody =>
      'Dim ond eich ymgais gyntaf sy\'n cyfrif. Mae\'r cloc yn stopio tra byddwch chi i ffwrdd o\'r pos.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Cymhorthion yn y pos hwn: Awgrym ×$hints, Dadwneud ×$undos. Dim Di-fai.';
  }

  @override
  String get dailyStart => 'Dechrau';

  @override
  String get dailyOfflineTitle => 'Dim rhyngrwyd';

  @override
  String get dailyOfflineBody =>
      'Mae angen cysylltiad rhyngrwyd ar gyfer pos y dydd. Rhowch gynnig arall arni pan fyddwch chi ar-lein.';

  @override
  String get dailyNotReady =>
      'Dydy pos heddiw ddim yn barod eto. Rhowch gynnig arall arni ychydig yn nes ymlaen.';

  @override
  String get dailyClosed =>
      'Mae pos y diwrnod hwn wedi cau. Mae\'r un nesaf yn dechrau am 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Aeth rhywbeth o\'i le. Rhowch gynnig arall arni ychydig yn nes ymlaen.';

  @override
  String get dailyHelperUsedUp =>
      'Mae\'r cymorth hwn wedi\'i ddefnyddio i gyd ar gyfer pos heddiw.';

  @override
  String get profileNameTitle => 'Enw proffil';

  @override
  String profileNameBody(int min, int max) {
    return 'Mae eraill yn gweld yr enw hwn ar y tabl arweinwyr. $min–$max llythyren neu ddigid, gydag un bwlch rhwng geiriau.';
  }

  @override
  String get profileNameHint => 'Eich enw';

  @override
  String get profileNameInvalid => 'Dydy\'r enw hwn ddim yn dilyn y rheolau.';

  @override
  String get save => 'Cadw';

  @override
  String get dailySending => 'Yn anfon eich canlyniad…';

  @override
  String get dailySendFailed =>
      'Doedd dim modd anfon eich canlyniad. Bydd yn cael ei anfon pan fyddwch chi ar-lein.';

  @override
  String get retry => 'Ceisio eto';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Eich safle: $rank o $players';
  }

  @override
  String get leaderboard => 'Tabl arweinwyr';

  @override
  String get leaderboardToday => 'Heddiw';

  @override
  String get leaderboardYesterday => 'Ddoe';

  @override
  String get leaderboardNote => 'Mae\'r diwrnod yn newid am 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Does neb wedi\'i ddatrys eto.';

  @override
  String get leaderboardNotPlayed =>
      'Wnaethoch chi ddim datrys pos y diwrnod hwn.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Gwobrau i\'r 3 uchaf: $first / $second / $third llwch sêr';
  }

  @override
  String get streakTitle => 'Rhediad dyddiol';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n diwrnod',
      one: '1 diwrnod',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Rhewiadau: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Datryswch bos y dydd bob dydd i dyfu eich rhediad. Mae rhewiad yn achub diwrnod a gollwyd ond nid yw\'n ychwanegu at y rhediad. Bob $week diwrnod rydych chi\'n ennill +$bonus llwch sêr.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Datryswch $solves pos dyddiol arall i ennill rhewiad.';
  }

  @override
  String get streakFreezeFull =>
      'Mae eich rhewiadau\'n llawn. Mae un newydd yn dechrau cronni pan fyddwch chi\'n defnyddio un.';

  @override
  String get prizeTitle => 'Llongyfarchiadau!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Daethoch chi\'n #$rank ym mhos y dydd ddoe! +$dust llwch sêr';
  }

  @override
  String get freezeName => 'Rhewiad rhediad';

  @override
  String freezeInfo(int max) {
    return 'Yn cadw eich rhediad dyddiol pan fyddwch chi\'n colli diwrnod. Gallwch gadw hyd at $max.';
  }

  @override
  String get freezeBuy => 'Prynu';

  @override
  String freezeConfirm(int price) {
    return 'Prynu 1 rhewiad rhediad am $price llwch sêr?';
  }

  @override
  String get freezeBought => 'Rhewiad rhediad wedi\'i brynu.';

  @override
  String get profileName => 'Enw proffil';

  @override
  String get change => 'Newid';

  @override
  String freezeFull(int max) {
    return 'Gallwch gadw $max rhewiad ar y mwyaf.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Cysylltu';

  @override
  String get linkedGooglePlay => 'Wedi cysylltu';

  @override
  String get linkedGooglePlayDone =>
      'Mae eich proffil wedi\'i gysylltu â Google Play. Cysylltwch ef ar ffôn newydd hefyd a bydd eich enw, eich rhediad a\'ch cynnydd yn dod gyda chi.';

  @override
  String get linkedGooglePlaySwitched =>
      'Wedi newid i broffil y cyfrif Google Play hwn.';

  @override
  String get linkFailed =>
      'Methu cysylltu â Google Play. Rhowch gynnig arall arni.';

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
  String get unlinkTitle => 'Datgysylltu Google Play?';

  @override
  String get unlinkBody =>
      'Mae eich cynnydd yn aros ar y ffôn hwn; mae eich cadw yn y cwmwl, eich enw a\'ch rhediad yn aros gyda\'r cyfrif Google Play. I newid cyfrif, newidiwch y cyfrif yn ap Play Games yn gyntaf, yna tapiwch Cysylltu yma eto.';

  @override
  String get unlink => 'Datgysylltu';

  @override
  String get unlinkDone => 'Mae Google Play wedi\'i ddatgysylltu.';

  @override
  String get adFreeActive => 'Heb hysbysebion';

  @override
  String get redeemCode => 'Defnyddio cod';

  @override
  String get redeemCodeBody =>
      'Teipiwch y cod a gawsoch chi. Mae pob cod yn gweithio unwaith i bob cyfrif.';

  @override
  String get redeem => 'Defnyddio';

  @override
  String get codeInvalid =>
      'Dydy\'r cod hwn ddim yn ddilys. Gwiriwch y llythrennau.';

  @override
  String get codeAlreadyUsed => 'Rydych chi eisoes wedi defnyddio\'r cod hwn.';

  @override
  String get codeUsedUp => 'Mae\'r cod hwn wedi\'i ddefnyddio i gyd.';

  @override
  String get codeExpired => 'Mae\'r cod hwn wedi dod i ben.';

  @override
  String get codeOffline => 'Mae angen cysylltiad rhyngrwyd i ddefnyddio cod.';

  @override
  String get codeRedeemed => 'Cod wedi\'i ddefnyddio';

  @override
  String codeRewardDust(int dust) {
    return '+$dust llwch sêr';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Hysbysebion wedi\'u tynnu';

  @override
  String codeRewardItem(String name) {
    return 'Newydd: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Mae gennych chi bopeth mae\'r cod hwn yn ei roi yn barod.';

  @override
  String get codeAdFreeLinkTip =>
      'Cysylltwch Google Play (Gosodiadau) a bydd chwarae heb hysbysebion yn dod gyda chi i ffôn newydd.';

  @override
  String get shopDust => 'Llwch';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString llwch sêr';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% yn fwy';
  }

  @override
  String get removeAds => 'Tynnu hysbysebion';

  @override
  String get removeAdsBody =>
      'Dim mwy o hysbysebion rhwng lefelau. Yn aros gyda\'ch cyfrif Google, ar ffôn newydd hefyd.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString llwch sêr wedi\'i ychwanegu.';
  }

  @override
  String get storePending =>
      'Taliad yn aros. Bydd yn cael ei ychwanegu cyn gynted ag y bydd yn mynd drwodd.';

  @override
  String get storeFailed =>
      'Doedd dim modd cwblhau\'r pryniant. Rhowch gynnig arall arni.';

  @override
  String get storeUnavailable =>
      'Does dim modd prynu ar hyn o bryd. Gwnewch yn siŵr bod Google Play Store wedi\'i osod ac yn gyfredol.';

  @override
  String get dailyReminder => 'Nodyn atgoffa dyddiol';

  @override
  String get reminderTitle => 'Mae pos y dydd newydd yn barod';

  @override
  String get reminderBody => 'Mae pos heddiw yn aros amdanoch chi.';

  @override
  String reminderBodyStreak(int count) {
    return 'Cadwch eich rhediad $count diwrnod i fynd!';
  }

  @override
  String get reminderAskTitle => 'Eich atgoffa yfory?';

  @override
  String get reminderAskBody =>
      'Gallwn anfon hysbysiad pan fydd y pos dyddiol nesaf yn barod. Gallwch ei ddiffodd yn y Gosodiadau unrhyw bryd.';

  @override
  String get reminderAskYes => 'Iawn, atgoffwch fi';

  @override
  String get reminderAskNo => 'Ddim nawr';

  @override
  String get reminderDenied =>
      'Mae hysbysiadau wedi\'u diffodd ar gyfer yr ap hwn. Gallwch eu caniatáu yng ngosodiadau\'r ffôn.';

  @override
  String get cloudSaveTitle => 'Cadw yn y cwmwl wedi\'i ganfod';

  @override
  String get cloudSaveBody =>
      'Mae gan y cyfrif Google Play hwn gynnydd arall wedi\'i gadw. Pa un ydych chi am ei gadw? Bydd y llall yn cael ei ddisodli.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cwmwl: Lefel $level · $dust llwch sêr';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Y ffôn hwn: Lefel $level · $dust llwch sêr';
  }

  @override
  String get cloudSaveUseCloud => 'Cwmwl';

  @override
  String get cloudSaveUsePhone => 'Y ffôn hwn';

  @override
  String cloudSaveRestored(int level) {
    return 'Cadw yn y cwmwl wedi\'i lwytho: Lefel $level.';
  }

  @override
  String get deleteAccount => 'Dileu fy nghyfrif';

  @override
  String get deleteAccountTitle => 'Dileu eich cyfrif?';

  @override
  String get deleteAccountBody =>
      'Bydd eich enw proffil, eich rhediad, eich cadw yn y cwmwl a\'ch rhesi ar y tabl arweinwyr yn cael eu dileu. Mae eich cynnydd yn y lefelau a\'ch llwch sêr yn aros ar y ffôn hwn. Does dim modd dadwneud hyn.';

  @override
  String get deleteAccountDone => 'Cafodd eich cyfrif ei ddileu.';

  @override
  String get delete => 'Dileu';

  @override
  String dailyServerError(String code) {
    return 'Aeth rhywbeth o\'i le ar y gweinydd ($code). Rhowch gynnig arall arni ychydig yn nes ymlaen.';
  }
}
