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
  String get daily => 'Eguneko erronka';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Eguneko erronka · $difficulty';
  }

  @override
  String get continueDaily => 'Jarraitu eguneko erronkarekin';

  @override
  String todaysRanking(int rank) {
    return 'Gaurko sailkapena · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Erronka berria: $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Erraza';

  @override
  String get difficultyMedium => 'Ertaina';

  @override
  String get difficultyHard => 'Zaila';

  @override
  String get dailyLabel => 'Egunekoa';

  @override
  String get dailyStartBody =>
      'Lehen saiakerak bakarrik balio du. Erlojua gelditu egiten da erronkatik kanpo zaudenean.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Erronka honetako laguntzak: Pista ×$hints, Desegin ×$undos. Akatsik gabe ez dago.';
  }

  @override
  String get dailyStart => 'Hasi';

  @override
  String get dailyOfflineTitle => 'Ez dago internetik';

  @override
  String get dailyOfflineBody =>
      'Eguneko erronkak interneteko konexioa behar du. Saiatu berriro konektatuta zaudenean.';

  @override
  String get dailyNotReady =>
      'Gaurko erronka ez dago prest oraindik. Saiatu berriro pixka bat geroago.';

  @override
  String get dailyClosed =>
      'Egun honetako erronka itxita dago. Hurrengoa 00:00 UTC-etan hasiko da.';

  @override
  String get dailyFailed =>
      'Zerbait gaizki joan da. Saiatu berriro pixka bat geroago.';

  @override
  String get dailyHelperUsedUp => 'Laguntza hau agortu duzu gaurko erronkan.';

  @override
  String get profileNameTitle => 'Profilaren izena';

  @override
  String profileNameBody(int min, int max) {
    return 'Besteek izen hau ikusiko dute sailkapenean. $min–$max letra edo zenbaki, hitzen artean zuriune bakarra.';
  }

  @override
  String get profileNameHint => 'Zure izena';

  @override
  String get profileNameInvalid => 'Izen honek ez ditu arauak betetzen.';

  @override
  String get save => 'Gorde';

  @override
  String get dailySending => 'Emaitza bidaltzen…';

  @override
  String get dailySendFailed =>
      'Ezin izan da emaitza bidali. Konektatzen zarenean bidaliko da.';

  @override
  String get retry => 'Saiatu berriro';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Zure postua: $rank / $players';
  }

  @override
  String get leaderboard => 'Sailkapena';

  @override
  String get leaderboardToday => 'Gaur';

  @override
  String get leaderboardYesterday => 'Atzo';

  @override
  String get leaderboardNote => 'Eguna 00:00 UTC-etan aldatzen da';

  @override
  String get leaderboardEmpty => 'Inork ez du ebatzi oraindik.';

  @override
  String get leaderboardNotPlayed => 'Ez duzu egun honetako erronka ebatzi.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Lehen 3entzako sariak: $first / $second / $third izar-hauts';
  }

  @override
  String get streakTitle => 'Eguneko segida';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n egun',
      one: 'egun 1',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Izozteak: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Ebatzi eguneko erronka egunero zure segida hazteko. Izozte batek galdutako egun bat salbatzen du, baina ez dio segidari gehitzen. $week egunetik behin +$bonus izar-hauts irabazten duzu.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Ebatzi beste $solves eguneko erronka izozte bat irabazteko.';
  }

  @override
  String get streakFreezeFull =>
      'Izozteak beteta dituzu. Bat erabiltzean, beste bat pilatzen hasiko da.';

  @override
  String get prizeTitle => 'Zorionak!';

  @override
  String prizeBody(int rank, int dust) {
    return '#$rank. geratu zara atzoko eguneko erronkan! +$dust izar-hauts';
  }

  @override
  String get freezeName => 'Segida izoztea';

  @override
  String freezeInfo(int max) {
    return 'Zure eguneko segida gordetzen du egun bat galtzen duzunean. Gehienez $max izan ditzakezu.';
  }

  @override
  String get freezeBuy => 'Erosi';

  @override
  String freezeConfirm(int price) {
    return 'Segida izozte 1 erosi $price izar-hautsen truke?';
  }

  @override
  String get freezeBought => 'Segida izoztea erosi da.';

  @override
  String get profileName => 'Profilaren izena';

  @override
  String get change => 'Aldatu';

  @override
  String freezeFull(int max) {
    return 'Gehienez $max izozte izan ditzakezu.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Lotu';

  @override
  String get linkedGooglePlay => 'Lotuta';

  @override
  String get linkedGooglePlayDone =>
      'Zure profila Google Play-ri lotuta dago. Lotu telefono berrian ere, eta zure izena, segida eta aurrerapena zurekin etorriko dira.';

  @override
  String get linkedGooglePlaySwitched =>
      'Google Play kontu honetako profilera aldatu da.';

  @override
  String get linkFailed =>
      'Ezin izan da Google Play-rekin lotu. Saiatu berriro.';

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
  String get unlinkTitle => 'Google Play deslotu?';

  @override
  String get unlinkBody =>
      'Zure aurrerapena telefono honetan geratzen da; hodeiko gordetzea, izena eta segida Google Play kontuan geratzen dira. Kontua aldatzeko, aldatu lehenik kontua Play Games aplikazioan, eta sakatu berriro Lotu hemen.';

  @override
  String get unlink => 'Deslotu';

  @override
  String get unlinkDone => 'Google Play deslotu da.';

  @override
  String get adFreeActive => 'Iragarkirik gabe';

  @override
  String get redeemCode => 'Trukatu kode bat';

  @override
  String get redeemCodeBody =>
      'Idatzi eman dizuten kodea. Kode bakoitzak behin balio du kontu bakoitzeko.';

  @override
  String get redeem => 'Trukatu';

  @override
  String get codeInvalid => 'Kode hau ez da baliozkoa. Egiaztatu letrak.';

  @override
  String get codeAlreadyUsed => 'Kode hau erabili duzu dagoeneko.';

  @override
  String get codeUsedUp => 'Kode hau agortu da.';

  @override
  String get codeExpired => 'Kode hau iraungi da.';

  @override
  String get codeOffline =>
      'Kode bat trukatzeko interneteko konexioa behar da.';

  @override
  String get codeRedeemed => 'Kodea trukatuta';

  @override
  String codeRewardDust(int dust) {
    return '+$dust izar-hauts';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Iragarkiak kenduta';

  @override
  String codeRewardItem(String name) {
    return 'Berria: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Kode honek ematen duen guztia baduzu dagoeneko.';

  @override
  String get codeAdFreeLinkTip =>
      'Lotu Google Play (Ezarpenak), eta iragarkirik gabe jolasteko aukera telefono berrira ere etorriko da.';

  @override
  String get shopDust => 'Hautsa';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString izar-hauts';
  }

  @override
  String dustBonus(int percent) {
    return '% $percent gehiago';
  }

  @override
  String get removeAds => 'Kendu iragarkiak';

  @override
  String get removeAdsBody =>
      'Ez da iragarki gehiagorik mailen artean. Zure Google kontuan geratzen da, baita telefono berrian ere.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString izar-hauts gehitu da.';
  }

  @override
  String get storePending =>
      'Ordainketa zain. Osatu bezain laster gehituko da.';

  @override
  String get storeFailed => 'Erosketa ez da osatu. Saiatu berriro.';

  @override
  String get storeUnavailable =>
      'Erosketak ez daude erabilgarri orain. Ziurtatu Google Play Store instalatuta eta eguneratuta dagoela.';

  @override
  String get dailyReminder => 'Eguneko oroigarria';

  @override
  String get reminderTitle => 'Eguneko erronka berria prest dago';

  @override
  String get reminderBody => 'Gaurko erronka zure zain dago.';

  @override
  String reminderBodyStreak(int count) {
    return 'Jarraitu zure $count eguneko segidarekin!';
  }

  @override
  String get reminderAskTitle => 'Bihar gogoraraziko dizugu?';

  @override
  String get reminderAskBody =>
      'Jakinarazpen bat bidal dezakegu hurrengo eguneko erronka prest dagoenean. Ezarpenetan desaktiba dezakezu nahi duzunean.';

  @override
  String get reminderAskYes => 'Bai, gogorarazi';

  @override
  String get reminderAskNo => 'Orain ez';

  @override
  String get reminderDenied =>
      'Jakinarazpenak desaktibatuta daude aplikazio honetan. Telefonoaren ezarpenetan baimendu ditzakezu.';

  @override
  String get cloudSaveTitle => 'Hodeiko gordetzea aurkitu da';

  @override
  String get cloudSaveBody =>
      'Google Play kontu honek beste aurrerapen bat du gordeta. Zein gorde nahi duzu? Bestea ordeztu egingo da.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Hodeia: $level. maila · $dust izar-hauts';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Telefono hau: $level. maila · $dust izar-hauts';
  }

  @override
  String get cloudSaveUseCloud => 'Hodeia';

  @override
  String get cloudSaveUsePhone => 'Telefono hau';

  @override
  String cloudSaveRestored(int level) {
    return 'Hodeiko gordetzea kargatu da: $level. maila.';
  }

  @override
  String get deleteAccount => 'Ezabatu nire kontua';

  @override
  String get deleteAccountTitle => 'Kontua ezabatu?';

  @override
  String get deleteAccountBody =>
      'Zure profilaren izena, segida, hodeiko gordetzea eta sailkapeneko errenkadak ezabatuko dira. Mailetako aurrerapena eta izar-hautsa telefono honetan geratzen dira. Ezin da desegin.';

  @override
  String get deleteAccountDone => 'Zure kontua ezabatu da.';

  @override
  String get delete => 'Ezabatu';

  @override
  String dailyServerError(String code) {
    return 'Zerbait gaizki joan da zerbitzarian ($code). Saiatu berriro pixka bat geroago.';
  }
}
