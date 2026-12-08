// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Basque (`eu`).
class AppLocalizationsEu extends AppLocalizations {
  AppLocalizationsEu([String locale = 'eu']) : super(locale);

  @override
  String get subtitle => 'Izar eta ilargien buru-hausgarri logikoa';

  @override
  String get play => 'Jokatu';

  @override
  String get continueGame => 'Jarraitu';

  @override
  String get howToPlay => 'Nola jokatu';

  @override
  String get ok => 'Ados';

  @override
  String get back => 'Atzera';

  @override
  String level(int n) {
    return '$n. maila';
  }

  @override
  String playLevel(int n) {
    return 'Jokatu · $n. maila';
  }

  @override
  String continueLevel(int n) {
    return 'Jarraitu · $n. maila';
  }

  @override
  String get levels => 'Mailak';

  @override
  String get levelNotSolved => 'Oraindik ebatzi gabe';

  @override
  String get levelNoRecord =>
      'Maila honek ez du errekorrik oraindik. Ebatzi berriro hemen ikusteko.';

  @override
  String get recordTime => 'Denborarik onena';

  @override
  String get recordMoves => 'Mugimendu gutxien';

  @override
  String get recordNoHints => 'Pistarik gabe';

  @override
  String get yes => 'Bai';

  @override
  String get no => 'Ez';

  @override
  String get cancel => 'Utzi';

  @override
  String get abandonTitle => 'Amaitu gabeko maila';

  @override
  String abandonBody(int unfinished, int next) {
    return '$unfinished. maila ez dago amaituta. Utzi eta $next. maila ireki nahi duzu? Amaitu gabeko mailako aurrerapena galdu egingo da.';
  }

  @override
  String get challenge => 'Erronka ✦';

  @override
  String get challengeBody =>
      'Maila honek pentsamendu pixka bat gehiago eskatzen du: baliteke errenkada edo zutabe oso bati batera begiratu behar izatea.';

  @override
  String get time => 'Denbora';

  @override
  String get moves => 'Mugimenduak';

  @override
  String get levelLabel => 'Maila';

  @override
  String get hints => 'Pistak';

  @override
  String get winTitle => 'Buru-hausgarria ebatzita';

  @override
  String get nextLevel => 'Hurrengo maila';

  @override
  String get mainMenu => 'Menu nagusia';

  @override
  String get hint => 'Pista';

  @override
  String get hintTitle => 'Pista';

  @override
  String get hintMistakeTitle => 'Akats bat dago';

  @override
  String get applyHint => 'Jarri';

  @override
  String get clearCell => 'Garbitu';

  @override
  String get close => 'Itxi';

  @override
  String get undo => 'Desegin';

  @override
  String get restart => 'Hasi berriro';

  @override
  String get rewind => 'Akatsik gabe';

  @override
  String get dust => 'Izar-hautsa';

  @override
  String get token => 'Fitxa';

  @override
  String get free => 'Doan';

  @override
  String get shop => 'Denda';

  @override
  String get shopThemes => 'Gaiak';

  @override
  String get shopStars => 'Izarrak';

  @override
  String get shopMoons => 'Ilargiak';

  @override
  String get shopColors => 'Koloreak';

  @override
  String get helpers => 'Laguntzak';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Pista',
      'undo': 'Desegin',
      'other': 'Akatsik gabe',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Hurrengo urratsa eta zergatia erakusten ditu; taulan akatsik badago, lehenik hura.',
      'undo': 'Zure azken mugimendua desegiten du.',
      'other': 'Taula guztiz zuzena zen azken unera itzultzen du eta ondorengo mugimenduak desegiten ditu.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Dituzu: $n';
  }

  @override
  String get all => 'Denak';

  @override
  String get confirmPurchase => 'Erosketa';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Erosi · $count × $name · hautsa: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name, izar-hautsa: $price. Berretsi?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Gehituta: $count × $name.';
  }

  @override
  String get colorFor => 'Kolorea:';

  @override
  String get forStars => 'Izarrak';

  @override
  String get forMoons => 'Ilargiak';

  @override
  String get usedOnStars => 'izarretan';

  @override
  String get usedOnMoons => 'ilargietan';

  @override
  String usedOn(String where) {
    return 'Erabilita $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ilargietan',
      'other': 'izarretan',
    });
    return 'Kolore hau $_temp0 erabiltzen ari da. Izarrek eta ilargiek ezin dute kolore bera izan.';
  }

  @override
  String get inventory => 'Inbentarioa';

  @override
  String get inUse => 'Erabiltzen';

  @override
  String get owned => 'Zurea';

  @override
  String get use => 'Erabili';

  @override
  String buyFor(int price) {
    return 'Erosi · izar-hautsa: $price';
  }

  @override
  String get bought => 'Erosita eta erabiltzen.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Itxura: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Gaua',
      'sunset': 'Ilunabarra',
      'ocean': 'Ozeanoa',
      'forest': 'Basoa',
      'lavender': 'Izpilikua',
      'aurora': 'Ipar argiak',
      'desert': 'Basamortua',
      'glacier': 'Glaziarra',
      'nebula': 'Galaxia',
      'coral': 'Arrezifea',
      'midnight': 'Gauerdia',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Eguzkia',
      'nova': 'Txinparta',
      'polar': 'Iparrizarra',
      'vega': 'Vega',
      'halo': 'Halo',
      'aurora': 'Egunsentia',
      'comet': 'Kometa',
      'zenith': 'Zenita',
      'ember': 'Txingarra',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirio',
      'dawn': 'Goiznabarra',
      'pulse': 'Taupada',
      'prism': 'Prisma',
      'cosmos': 'Kosmosa',
      'flare': 'Sugarra',
      'arctic': 'Izotza',
      'lotus': 'Lotoa',
      'ion': 'Ioia',
      'crown': 'Koroa',
      'echo': 'Oihartzuna',
      'orbit': 'Orbita',
      'radiant': 'Distira',
      'solstice': 'Solstizioa',
      'mirage': 'Espejismoa',
      'nebula': 'Nebulosa',
      'photon': 'Fotoia',
      'celeste': 'Zerua',
      'equinox': 'Ekinozioa',
      'lumen': 'Argia',
      'quasar': 'Kuasarra',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Igitaia',
      'dusk': 'Arratsa',
      'eclipse': 'Eklipsea',
      'tide': 'Itsasgora',
      'selene': 'Ilbetea',
      'noctis': 'Iluntasuna',
      'crescent': 'Kraterra',
      'velvet': 'Belusa',
      'indigo': 'Gau-urdina',
      'twilight': 'Iluntzea',
      'dream': 'Ametsa',
      'misty': 'Lainotsua',
      'opal': 'Opaloa',
      'bluehour': 'Ordu urdina',
      'iris': 'Ostadarra',
      'astral': 'Izartsua',
      'rosemoon': 'Ilargi arrosa',
      'coral': 'Koralea',
      'blush': 'Gorritasuna',
      'amethyst': 'Amatista',
      'lavender': 'Marmola',
      'marine': 'Itsasoa',
      'lagoon': 'Badia',
      'mint': 'Haizea',
      'jade': 'Jadea',
      'pearl': 'Perla',
      'frost': 'Intza izoztua',
      'silver': 'Zilarra',
      'cloud': 'Kotoia',
      'moonstone': 'Ilargi-harria',
      'horizon': 'Zerumuga',
      'aether': 'Eterra',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Urrea',
      'cb692f6': 'Morea',
      'cfde047': 'Limoia',
      'cfbbf24': 'Ekilorea',
      'cf59e0b': 'Anbarra',
      'cd97706': 'Eztia',
      'cfdba74': 'Mertxika',
      'cfb923c': 'Mandarina',
      'cf97316': 'Laranja',
      'cff8a5b': 'Izokina',
      'cfb7185': 'Arrosa',
      'cfda4af': 'Arrosa argia',
      'cf472b6': 'Arrosa bizia',
      'cf0abfc': 'Orkidea',
      'ce879f9': 'Fuksia',
      'cd8b4fe': 'Lila',
      'cc084fc': 'Amatista',
      'ca78bfa': 'Bioleta',
      'c8b5cf6': 'Mahatsa',
      'ca5b4fc': 'Hodeia',
      'c818cf8': 'Pintzel-lorea',
      'c7c83fd': 'Lirioa',
      'c6366f1': 'Indigoa',
      'c93c5fd': 'Izotz-urdina',
      'c60a5fa': 'Zeru-urdina',
      'c38bdf8': 'Itsasoa',
      'c0ea5e9': 'Zafiroa',
      'c67e8f9': 'Akuamarina',
      'c22d3ee': 'Turkesa',
      'c5eead4': 'Ur-berdea',
      'c2dd4bf': 'Aintzira',
      'c14b8a6': 'Berde urdinxka',
      'c6ee7b7': 'Menda',
      'c86efac': 'Kimua',
      'ca3e635': 'Lima',
      'cbef264': 'Pistatxoa',
      'cd9f99d': 'Te-berdea',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x izar-hautsa · Ikusi iragarkia';

  @override
  String dustAdOffer(int dust) {
    return 'Ikusi iragarkia +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Izar-hautsa irabazi duzu: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Saria bikoiztuta: izar-hautsa +$dust.';
  }

  @override
  String get adUnavailable =>
      'Ezin izan da iragarkia kargatu. Saiatu berriro pixka bat geroago.';

  @override
  String get privacyOptions => 'Pribatutasun-aukerak';

  @override
  String get notEnoughDust =>
      'Ez duzu izar-hauts nahikorik. Ebatzi mailak gehiago irabazteko.';

  @override
  String get noMistakes => 'Akatsik ez, zure taula bide onetik doa.';

  @override
  String get alreadyChecked =>
      'Taula hau egiaztatu duzu dagoeneko. Egin lehenik mugimendu berri bat.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Izar-hautsa: $dust · Pistak: $hintTokens · Deseginak: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Pistak +$hints, Deseginak +$undos';
  }

  @override
  String get settings => 'Ezarpenak';

  @override
  String get sfxVolume => 'Soinu-efektuak';

  @override
  String get darkTheme => 'Gai iluna';

  @override
  String get vibration => 'Bibrazioa';

  @override
  String get language => 'Hizkuntza';

  @override
  String get languageSoon => 'Laster';

  @override
  String get backToMenu => 'Itzuli menu nagusira';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · $version bertsioa';
  }

  @override
  String get tutorial => 'Tutoriala';

  @override
  String get openTutorial => 'Ireki tutoriala';

  @override
  String get skip => 'Saltatu';

  @override
  String get start => 'Hasi';

  @override
  String get tutorialWrong => 'Oraindik ez, sakatu beste behin.';

  @override
  String get tutorialWell => 'Bikain!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Sakatu jartzeko',
      'pair': 'Gehienez bi elkarren ondoan',
      'lineFull': 'Erdia izar, erdia ilargi',
      'constraint': '= eta × ikurrak',
      'other': 'Prest zaude!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Laukian sakatzen duzun bakoitzean aldatu egiten da: hutsik → izarra → ilargia. Jarri izar bat distiratzen ari den laukian.',
      'pair': 'Errenkada edo zutabe batean ezin dira hiru ikur berdin egon elkarren ondoan. Trabatzen bazara, Pistak laguntzen dizu: sakatu beheko Pista botoia.',
      'lineFull': 'Errenkada eta zutabe bakoitzak 3 izar eta 3 ilargi ditu. Errenkada honetan laugarren ilargi bat jarri da nahi gabe. Desegin-ek zure azken mugimendua desegiten du: sakatu Desegin botoia.',
      'constraint': '= ikurrez lotutako laukiak berdinak dira, × ikurrez lotutakoak desberdinak. Zure azken bi mugimenduetan akats bat dago. Akatsik gabe-k taula guztiz zuzena zen azken unera itzultzen du: sakatu Akatsik gabe botoia.',
      'other': 'Buru-hausgarri guztiak logikaz bakarrik ebazten dira, asmatu gabe. Pista, Desegin eta Akatsik gabe zurekin daude maila guztietan. Ondo pasa!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Pistak hurrengo urratsa eta zergatia erakusten ditu: markatutako bi ilargien ondoan ezin da hirugarren bat egon. Jarri izar bat distiratzen ari den laukian.',
      'lineFull': 'Ilargia desegin da. Errenkadak 3 ilargi ditu dagoeneko; zer doa azken laukian?',
      'constraint': 'Mugimendu okerrak desegin dira. Ondoko laukia ilargia da eta tartean = dago; zer doa distiratzen ari den laukian?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Laguntzak eta sariak';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Maila bakoitzean doan dituzu: pistak $hints, deseginak $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return '$every mailatik behin, lehen aldiz ebaztean pistak +$hints eta deseginak +$undos irabazten dituzu.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Doako erabilerak eta fitxak amaitzen direnean, laguntzek izar-hautsa balio dute: pista $hint, desegin $undo, Akatsik gabe $rewind. Aldez aurretik ere eros ditzakezu dendako Laguntzak fitxan.';
  }

  @override
  String get helperRuleCheck =>
      'Akatsik gabe-k ez du taula bera bi aldiz egiaztatzen; egin mugimendu berri bat berriro erabili aurretik.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Maila berri bat lehen aldiz ebazteak izar-hautsa ematen du: $reward, eta pistarik gabe +$bonus gehiago. Erronkek $multiplier aldiz gehiago ematen dute.';
  }

  @override
  String get statsTitle => 'Estatistikak';

  @override
  String get statSolved => 'Ebatzita';

  @override
  String get statBest => 'Denborarik onena';

  @override
  String get statAverage => 'Batez bestekoa';

  @override
  String get statNoHints => 'Pistarik gabe ebatzita';

  @override
  String get statLevel => 'Uneko maila';

  @override
  String get statTotal => 'Denbora guztira';

  @override
  String get statHintsUsed => 'Erabilitako pistak';

  @override
  String get statFewestMoves => 'Mugimendu gutxien';

  @override
  String get statAverageMoves => 'Batez besteko mugimenduak';

  @override
  String valueWithLevel(String value, int level) {
    return '$value ($level. m.)';
  }

  @override
  String get newRecord => 'Errekor berria!';

  @override
  String get record => 'Errekorra';

  @override
  String get statsEmpty =>
      'Oraindik ez duzu mailarik ebatzi. Zure estatistikak hemen agertuko dira lehen maila amaitzean.';

  @override
  String get rule1 =>
      'Jarri izar edo ilargi bat lauki bakoitzean. Sakatze bakoitzak aldatu egiten du: hutsik → izarra → ilargia → hutsik.';

  @override
  String get rule2 =>
      'Errenkada edo zutabe batean gehienez bi ikur berdin egon daitezke elkarren ondoan.';

  @override
  String get rule3 =>
      'Errenkada eta zutabe bakoitzak 3 izar eta 3 ilargi ditu.';

  @override
  String get rule4 =>
      '= ikurrez lotutako laukiek berdinak izan behar dute, × ikurrez lotutakoek desberdinak.';

  @override
  String get rule5 =>
      'Buru-hausgarri guztiak logikaz bakarrik ebatz daitezke, asmatu gabe. Trabatzen bazara, Pistak hurrengo urratsa eta zergatia erakutsiko dizkizu.';

  @override
  String get hintThreeInARow =>
      'Hiru ikur berdin ezin dira elkarren ondoan egon. Aldatu markatutako laukietako bat.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'errenkadak',
      'other': 'zutabeak',
    });
    return 'Errenkada eta zutabe bakoitzak 3 izar eta 3 ilargi izan behar ditu. Markatutako $_temp0 ikur honetatik gehiegi ditu.';
  }

  @override
  String get hintSameBroken =>
      '= ikurrez lotutako laukiek ikur bera izan behar dute.';

  @override
  String get hintDifferentBroken =>
      '× ikurrez lotutako laukiek ikur desberdinak izan behar dituzte.';

  @override
  String get hintWrongCell =>
      'Markatutako laukia okerra da. Orain ez da araurik hausten, baina ikur honekin buru-hausgarriak ez du soluziorik. Garbitu laukia.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'izarra',
      'other': 'ilargia',
    });
    return 'Markatutako laukian $_temp0 egon behar da.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'izarrak',
      'other': 'ilargiak',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'izarra',
      'other': 'ilargia',
    });
    return 'Bi ikur daude elkarren ondoan: $_temp0. Hiru berdin jarraian ezin dira egon, beraz markatutako laukian $_temp1 egon behar da.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'izarrak',
      'other': 'ilargiak',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'izarra',
      'other': 'ilargia',
    });
    return 'Bi ikur berdinen ($_temp0) artean hutsune bakarra dago. Ikur bera hor jarriz gero hiru egongo lirateke jarraian, beraz markatutako laukian $_temp1 egon behar da.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'izarra',
      'other': 'ilargia',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'izarra',
      'other': 'ilargia',
    });
    return '= ikurrak bi laukiak berdinak direla esan nahi du. Ondokoan $_temp0 dago, beraz markatutako laukian ere $_temp1 egon behar da.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'izarra',
      'other': 'ilargia',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'izarra',
      'other': 'ilargia',
    });
    return '× ikurrak bi laukiak desberdinak direla esan nahi du. Ondokoan $_temp0 dago, beraz markatutako laukian $_temp1 egon behar da.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Errenkada',
      'other': 'Zutabe',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'izarrak',
      'other': 'ilargiak',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'izarrak',
      'other': 'ilargiak',
    });
    return '$_temp0 honek 3 ikur ditu dagoeneko: $_temp1. Gainerako laukietan $_temp2 egon behar dute.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Errenkada',
      'other': 'Zutabe',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'izarra',
      'other': 'ilargia',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'errenkadako',
      'other': 'zutabeko',
    });
    return '$_temp0 hau arauen arabera betetzeko modu guztiek markatutako laukian jartzen dute: $_temp1. Pentsatu $_temp2 hutsuneak eta ikurrak batera.';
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
