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
