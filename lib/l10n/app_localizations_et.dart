// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get subtitle => 'Tähtede ja kuude loogikamõistatus';

  @override
  String get play => 'Mängi';

  @override
  String get continueGame => 'Jätka';

  @override
  String get howToPlay => 'Kuidas mängida';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Tagasi';

  @override
  String level(int n) {
    return 'Tase $n';
  }

  @override
  String playLevel(int n) {
    return 'Mängi · Tase $n';
  }

  @override
  String continueLevel(int n) {
    return 'Jätka · Tase $n';
  }

  @override
  String get levels => 'Tasemed';

  @override
  String get levelNotSolved => 'Veel lahendamata';

  @override
  String get levelNoRecord =>
      'Sellel tasemel pole veel rekordit. Lahenda see uuesti, et seda siin näha.';

  @override
  String get recordTime => 'Parim aeg';

  @override
  String get recordMoves => 'Vähim käike';

  @override
  String get recordNoHints => 'Vihjeteta';

  @override
  String get yes => 'Jah';

  @override
  String get no => 'Ei';

  @override
  String get cancel => 'Tühista';

  @override
  String get abandonTitle => 'Pooleli tase';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Tase $unfinished on pooleli. Kas jätad selle ja avad taseme $next? Pooleli taseme edenemine läheb kaotsi.';
  }

  @override
  String get challenge => 'Väljakutse ✦';

  @override
  String get challengeBody =>
      'See tase nõuab veidi rohkem mõtlemist: võib-olla pead vaatama tervet rida või veergu korraga.';

  @override
  String get time => 'Aeg';

  @override
  String get moves => 'Käigud';

  @override
  String get levelLabel => 'Tase';

  @override
  String get hints => 'Vihjed';

  @override
  String get winTitle => 'Mõistatus lahendatud';

  @override
  String get nextLevel => 'Järgmine tase';

  @override
  String get mainMenu => 'Peamenüü';

  @override
  String get hint => 'Vihje';

  @override
  String get hintTitle => 'Vihje';

  @override
  String get hintMistakeTitle => 'Siin on viga';

  @override
  String get applyHint => 'Aseta';

  @override
  String get clearCell => 'Tühjenda';

  @override
  String get close => 'Sulge';

  @override
  String get undo => 'Võta tagasi';

  @override
  String get restart => 'Otsast';

  @override
  String get rewind => 'Veatu';

  @override
  String get dust => 'Tähetolm';

  @override
  String get token => 'Žetoon';

  @override
  String get free => 'Tasuta';

  @override
  String get shop => 'Pood';

  @override
  String get shopThemes => 'Teemad';

  @override
  String get shopStars => 'Tähed';

  @override
  String get shopMoons => 'Kuud';

  @override
  String get shopColors => 'Värvid';

  @override
  String get helpers => 'Abilised';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Vihje',
      'undo': 'Võta tagasi',
      'other': 'Veatu',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Näitab järgmist sammu ja põhjust; kui laual on viga, siis kõigepealt seda.',
      'undo': 'Võtab sinu viimase käigu tagasi.',
      'other': 'Viib laua tagasi viimasesse täiesti õigesse seisu ja võtab hilisemad käigud tagasi.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Sul on: $n';
  }

  @override
  String get all => 'Kõik';

  @override
  String get confirmPurchase => 'Ost';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Osta · $count × $name · tolmu $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name, hind $price tähetolmu. Kinnitad?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Lisatud: $count × $name.';
  }

  @override
  String get colorFor => 'Värv:';

  @override
  String get forStars => 'Tähed';

  @override
  String get forMoons => 'Kuud';

  @override
  String get usedOnStars => 'tähtedel';

  @override
  String get usedOnMoons => 'kuudel';

  @override
  String usedOn(String where) {
    return 'Kasutusel $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'kuudel',
      'other': 'tähtedel',
    });
    return 'See värv on kasutusel $_temp0. Tähtedel ja kuudel ei saa olla sama värv.';
  }

  @override
  String get inventory => 'Varud';

  @override
  String get inUse => 'Kasutusel';

  @override
  String get owned => 'Sinu oma';

  @override
  String get use => 'Kasuta';

  @override
  String buyFor(int price) {
    return 'Osta · $price tähetolmu';
  }

  @override
  String get bought => 'Ostetud ja kasutusel.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Välimus: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Öö',
      'sunset': 'Päikeseloojang',
      'ocean': 'Ookean',
      'forest': 'Mets',
      'lavender': 'Lavendel',
      'aurora': 'Virmalised',
      'desert': 'Kõrb',
      'glacier': 'Liustik',
      'nebula': 'Galaktika',
      'coral': 'Riff',
      'midnight': 'Kesköö',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Päike',
      'nova': 'Säde',
      'polar': 'Põhjanael',
      'vega': 'Vega',
      'halo': 'Oreool',
      'aurora': 'Koidik',
      'comet': 'Komeet',
      'zenith': 'Seniit',
      'ember': 'Hõõg',
      'astra': 'Astra',
      'lyra': 'Lüüra',
      'sirius': 'Siirius',
      'dawn': 'Koit',
      'pulse': 'Pulss',
      'prism': 'Prisma',
      'cosmos': 'Kosmos',
      'flare': 'Leek',
      'arctic': 'Pakane',
      'lotus': 'Lootos',
      'ion': 'Ioon',
      'crown': 'Kroon',
      'echo': 'Kaja',
      'orbit': 'Orbiit',
      'radiant': 'Kiirgus',
      'solstice': 'Pööripäev',
      'mirage': 'Miraaž',
      'nebula': 'Udukogu',
      'photon': 'Footon',
      'celeste': 'Taevas',
      'equinox': 'Võrdpäevsus',
      'lumen': 'Valgus',
      'quasar': 'Kvasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sirp',
      'dusk': 'Hämarik',
      'eclipse': 'Varjutus',
      'tide': 'Tõus',
      'selene': 'Täiskuu',
      'noctis': 'Pimedus',
      'crescent': 'Kraater',
      'velvet': 'Samet',
      'indigo': 'Öösinine',
      'twilight': 'Õhtu',
      'dream': 'Unenägu',
      'misty': 'Udune',
      'opal': 'Opaal',
      'bluehour': 'Sinine tund',
      'iris': 'Iiris',
      'astral': 'Tähistaevas',
      'rosemoon': 'Roosikuu',
      'coral': 'Korall',
      'blush': 'Puna',
      'amethyst': 'Ametüst',
      'lavender': 'Marmor',
      'marine': 'Meri',
      'lagoon': 'Laht',
      'mint': 'Tuuleõhk',
      'jade': 'Jade',
      'pearl': 'Pärl',
      'frost': 'Hall',
      'silver': 'Hõbe',
      'cloud': 'Puuvill',
      'moonstone': 'Kuukivi',
      'horizon': 'Silmapiir',
      'aether': 'Eeter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Kuld',
      'cb692f6': 'Lilla',
      'cfde047': 'Sidrun',
      'cfbbf24': 'Päevalill',
      'cf59e0b': 'Merevaik',
      'cd97706': 'Mesi',
      'cfdba74': 'Virsik',
      'cfb923c': 'Mandariin',
      'cf97316': 'Oranž',
      'cff8a5b': 'Lõhe',
      'cfb7185': 'Roos',
      'cfda4af': 'Puuderroosa',
      'cf472b6': 'Roosa',
      'cf0abfc': 'Orhidee',
      'ce879f9': 'Fuksia',
      'cd8b4fe': 'Sirel',
      'cc084fc': 'Ametüst',
      'ca78bfa': 'Kannike',
      'c8b5cf6': 'Viinamari',
      'ca5b4fc': 'Pilv',
      'c818cf8': 'Igihali',
      'c7c83fd': 'Iiris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Jääsinine',
      'c60a5fa': 'Taevasinine',
      'c38bdf8': 'Meri',
      'c0ea5e9': 'Safiir',
      'c67e8f9': 'Akvamariin',
      'c22d3ee': 'Türkiis',
      'c5eead4': 'Veeroheline',
      'c2dd4bf': 'Laguun',
      'c14b8a6': 'Sinakasroheline',
      'c6ee7b7': 'Münt',
      'c86efac': 'Võrse',
      'ca3e635': 'Laim',
      'cbef264': 'Pistaatsia',
      'cd9f99d': 'Teeroheline',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x tähetolm · Vaata reklaami';

  @override
  String dustAdOffer(int dust) {
    return 'Vaata reklaami +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Said +$dust tähetolmu.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Tasu kahekordistus: +$dust tähetolmu.';
  }

  @override
  String get adUnavailable =>
      'Reklaami ei õnnestunud praegu laadida. Proovi veidi aja pärast uuesti.';

  @override
  String get privacyOptions => 'Privaatsusvalikud';

  @override
  String get notEnoughDust =>
      'Sul pole piisavalt tähetolmu. Lahenda tasemeid, et seda juurde saada.';

  @override
  String get noMistakes => 'Vigu pole, su laud on õigel teel.';

  @override
  String get alreadyChecked =>
      'Selle laua oled juba kontrollinud. Tee enne uus käik.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Tähetolmu $dust · Vihjed: $hintTokens · Tagasivõtmised: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Vihjed +$hints, Tagasivõtmised +$undos';
  }

  @override
  String get settings => 'Seaded';

  @override
  String get sfxVolume => 'Heliefektid';

  @override
  String get darkTheme => 'Tume teema';

  @override
  String get vibration => 'Vibreerimine';

  @override
  String get language => 'Keel';

  @override
  String get languageSoon => 'Tulekul';

  @override
  String get backToMenu => 'Tagasi peamenüüsse';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versioon $version';
  }

  @override
  String get tutorial => 'Õpetus';

  @override
  String get openTutorial => 'Ava õpetus';

  @override
  String get skip => 'Jäta vahele';

  @override
  String get start => 'Alusta';

  @override
  String get tutorialWrong => 'Veel mitte, puuduta veel korra.';

  @override
  String get tutorialWell => 'Tubli!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Puuduta ja aseta',
      'pair': 'Kõige rohkem kaks kõrvuti',
      'lineFull': 'Pooled tähed, pooled kuud',
      'constraint': 'Märgid = ja ×',
      'other': 'Oled valmis!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Iga puudutus muudab ruutu: tühi → täht → kuu. Pane täht helendavasse ruutu.',
      'pair': 'Reas ega veerus ei tohi olla kolm ühesugust sümbolit kõrvuti. Kui jääd kinni, aitab Vihje: vajuta all olevat nuppu Vihje.',
      'lineFull': 'Igas reas ja veerus on 3 tähte ja 3 kuud. Sellesse ritta sattus kogemata neljas kuu. Võta tagasi võtab sinu viimase käigu tagasi: vajuta nuppu Võta tagasi.',
      'constraint': 'Märgiga = ühendatud ruudud on samad, märgiga × ühendatud erinevad. Sinu kahes viimases käigus on viga. Veatu viib laua tagasi viimasesse täiesti õigesse seisu: vajuta nuppu Veatu.',
      'other': 'Iga mõistatus laheneb puhta loogikaga, ilma arvamata. Vihje, Võta tagasi ja Veatu on igal tasemel sinuga. Head mängu!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Vihje näitab järgmist sammu ja põhjust: kahe märgitud kuu kõrvale ei saa tulla kolmandat. Pane täht helendavasse ruutu.',
      'lineFull':
          'Kuu võeti tagasi. Reas on juba 3 kuud; mis tuleb viimasesse ruutu?',
      'constraint': 'Valed käigud võeti tagasi. Naaberruut on kuu ja nende vahel on =; mis tuleb helendavasse ruutu?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Abilised ja tasud';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Igal tasemel on sul tasuta: vihjed $hints, tagasivõtmised $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Iga $every taseme järel annab esimene lahendus vihjed +$hints ja tagasivõtmised +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Kui tasuta kasutused ja žetoonid saavad otsa, maksavad abilised tähetolmu: vihje $hint, tagasivõtmine $undo, Veatu $rewind. Neid saab osta ka ette poe vahekaardilt Abilised.';
  }

  @override
  String get helperRuleCheck =>
      'Veatu ei kontrolli sama lauda kaks korda; tee enne uut kasutamist uus käik.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Uue taseme esimene lahendus annab $reward tähetolmu ja vihjeteta +$bonus lisaks. Väljakutsed annavad $multiplier korda rohkem.';
  }

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statSolved => 'Lahendatud';

  @override
  String get statBest => 'Parim aeg';

  @override
  String get statAverage => 'Keskmine';

  @override
  String get statNoHints => 'Lahendatud vihjeteta';

  @override
  String get statLevel => 'Praegune tase';

  @override
  String get statTotal => 'Koguaeg';

  @override
  String get statHintsUsed => 'Kasutatud vihjed';

  @override
  String get statFewestMoves => 'Vähim käike';

  @override
  String get statAverageMoves => 'Keskmiselt käike';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (T$level)';
  }

  @override
  String get newRecord => 'Uus rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Lahendatud tasemeid veel pole. Statistika ilmub siia pärast esimest taset.';

  @override
  String get rule1 =>
      'Pane igasse ruutu täht või kuu. Iga puudutus muudab ruutu: tühi → täht → kuu → tühi.';

  @override
  String get rule2 =>
      'Reas või veerus võib kõrvuti olla kõige rohkem kaks ühesugust sümbolit.';

  @override
  String get rule3 => 'Igas reas ja veerus on 3 tähte ja 3 kuud.';

  @override
  String get rule4 =>
      'Märgiga = ühendatud ruudud peavad olema samad, märgiga × ühendatud erinevad.';

  @override
  String get rule5 =>
      'Iga mõistatuse saab lahendada puhta loogikaga, ilma arvamata. Kui jääd kinni, näitab Vihje järgmist sammu ja põhjust.';

  @override
  String get hintThreeInARow =>
      'Kolm ühesugust sümbolit ei tohi olla kõrvuti. Muuda üht märgitud ruutu.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'reas',
      'other': 'veerus',
    });
    return 'Igas reas ja veerus peab olema 3 tähte ja 3 kuud. Märgitud $_temp0 on seda sümbolit liiga palju.';
  }

  @override
  String get hintSameBroken =>
      'Märgiga = ühendatud ruutudes peab olema sama sümbol.';

  @override
  String get hintDifferentBroken =>
      'Märgiga × ühendatud ruutudes peavad olema erinevad sümbolid.';

  @override
  String get hintWrongCell =>
      'Märgitud ruut on vale. Praegu ei rikuta ühtki reeglit, kuid selle sümboliga pole mõistatus lahendatav. Tühjenda ruut.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'täht',
      'other': 'kuu',
    });
    return 'Märgitud ruudus peab olema $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'tähed',
      'other': 'kuud',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'täht',
      'other': 'kuu',
    });
    return 'Kõrvuti on kaks sümbolit: $_temp0. Kolm ühesugust järjest pole lubatud, seega peab märgitud ruudus olema $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'tähed',
      'other': 'kuud',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'täht',
      'other': 'kuu',
    });
    return 'Kahe ühesuguse sümboli ($_temp0) vahel on üks tühi ruut. Sama sümbol sinna annaks kolm järjest, seega peab märgitud ruudus olema $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'täht',
      'other': 'kuu',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'täht',
      'other': 'kuu',
    });
    return 'Märk = tähendab, et ruudud on samad. Naaberruudus on $_temp0, seega peab ka märgitud ruudus olema $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'täht',
      'other': 'kuu',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'täht',
      'other': 'kuu',
    });
    return 'Märk × tähendab, et ruudud on erinevad. Naaberruudus on $_temp0, seega peab märgitud ruudus olema $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'reas',
      'other': 'veerus',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'tähed',
      'other': 'kuud',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'tähed',
      'other': 'kuud',
    });
    return 'Selles $_temp0 on juba 3 sümbolit: $_temp1. Ülejäänud ruutudes peavad olema $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rea',
      'other': 'veeru',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'täht',
      'other': 'kuu',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'rea',
      'other': 'veeru',
    });
    return 'Iga reeglitekohane viis selle $_temp0 täitmiseks paneb märgitud ruutu: $_temp1. Mõtle $_temp2 tühjadele ruutudele ja märkidele koos.';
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
