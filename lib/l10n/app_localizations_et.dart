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
  String get daily => 'Päeva mõistatus';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Päeva mõistatus · $difficulty';
  }

  @override
  String get continueDaily => 'Jätka päeva mõistatust';

  @override
  String todaysRanking(int rank) {
    return 'Tänane edetabel · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Uus mõistatus $time pärast';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Lihtne';

  @override
  String get difficultyMedium => 'Keskmine';

  @override
  String get difficultyHard => 'Raske';

  @override
  String get dailyLabel => 'Päeva';

  @override
  String get dailyStartBody =>
      'Arvesse läheb ainult su esimene katse. Kui oled mõistatusest eemal, seisab aeg.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Abilised selles mõistatuses: Vihje ×$hints, Võta tagasi ×$undos. Veatu pole saadaval.';
  }

  @override
  String get dailyStart => 'Alusta';

  @override
  String get dailyOfflineTitle => 'Internetti pole';

  @override
  String get dailyOfflineBody =>
      'Päeva mõistatus vajab internetiühendust. Proovi uuesti, kui oled võrgus.';

  @override
  String get dailyNotReady =>
      'Tänane mõistatus pole veel valmis. Proovi veidi hiljem.';

  @override
  String get dailyClosed =>
      'Selle päeva mõistatus on suletud. Järgmine algab kell 00:00 UTC.';

  @override
  String get dailyFailed => 'Midagi läks valesti. Proovi veidi hiljem.';

  @override
  String get dailyHelperUsedUp =>
      'See abiline on tänases mõistatuses ära kasutatud.';

  @override
  String get profileNameTitle => 'Profiili nimi';

  @override
  String profileNameBody(int min, int max) {
    return 'Teised näevad seda nime edetabelis. $min–$max tähte või numbrit, sõnade vahel üks tühik.';
  }

  @override
  String get profileNameHint => 'Sinu nimi';

  @override
  String get profileNameInvalid => 'See nimi ei vasta reeglitele.';

  @override
  String get save => 'Salvesta';

  @override
  String get dailySending => 'Saadan su tulemust…';

  @override
  String get dailySendFailed =>
      'Tulemust ei saanud saata. See saadetakse, kui oled võrgus.';

  @override
  String get retry => 'Proovi uuesti';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Sinu koht: $rank / $players';
  }

  @override
  String get leaderboard => 'Edetabel';

  @override
  String get leaderboardToday => 'Täna';

  @override
  String get leaderboardYesterday => 'Eile';

  @override
  String get leaderboardNote => 'Päev vahetub kell 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Keegi pole seda veel lahendanud.';

  @override
  String get leaderboardNotPlayed => 'Sa ei lahendanud selle päeva mõistatust.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Auhinnad esikolmikule (tähetolm): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Päevade seeria';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n päeva',
      one: '$n päev',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Külmutused: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Lahenda päeva mõistatust iga päev ja su seeria kasvab. Külmutus päästab vahele jäänud päeva, kuid seeriat ei pikenda. Iga $week päeva järel saad +$bonus tähetolmu.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Lahenda veel $solves päeva mõistatust, et teenida külmutus.';
  }

  @override
  String get streakFreezeFull =>
      'Su külmutused on täis. Uus hakkab kogunema, kui ühe ära kasutad.';

  @override
  String get prizeTitle => 'Palju õnne!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Saavutasid eilses päeva mõistatuses koha #$rank! +$dust tähetolmu';
  }

  @override
  String get freezeName => 'Seeria külmutus';

  @override
  String freezeInfo(int max) {
    return 'Hoiab su päevade seeriat, kui jätad päeva vahele. Sul võib olla kuni $max.';
  }

  @override
  String get freezeBuy => 'Osta';

  @override
  String freezeConfirm(int price) {
    return 'Kas osta 1 seeria külmutus $price tähetolmu eest?';
  }

  @override
  String get freezeBought => 'Seeria külmutus ostetud.';

  @override
  String get profileName => 'Profiili nimi';

  @override
  String get change => 'Muuda';

  @override
  String freezeFull(int max) {
    return 'Sul võib olla kuni $max külmutust.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Seo';

  @override
  String get linkedGooglePlay => 'Seotud';

  @override
  String get linkedGooglePlayDone =>
      'Su profiil on seotud Google Playga. Seo see ka uues telefonis ja su nimi, seeria ning edenemine tulevad kaasa.';

  @override
  String get linkedGooglePlaySwitched =>
      'Lülitati selle Google Play konto profiilile.';

  @override
  String get linkFailed =>
      'Google Playga sidumine ei õnnestunud. Proovi uuesti.';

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
  String get unlinkTitle => 'Kas eemaldada Google Play sidumine?';

  @override
  String get unlinkBody =>
      'Edenemine jääb sellesse telefoni; pilvesalvestus, nimi ja seeria jäävad Google Play kontole. Konto vahetamiseks vaheta see esmalt rakenduses Play Games, siis puuduta siin uuesti Seo.';

  @override
  String get unlink => 'Eemalda sidumine';

  @override
  String get unlinkDone => 'Google Play sidumine on eemaldatud.';

  @override
  String get adFreeActive => 'Reklaamivaba';

  @override
  String get redeemCode => 'Lunasta kood';

  @override
  String get redeemCodeBody =>
      'Sisesta saadud kood. Iga kood töötab ühe konto kohta üks kord.';

  @override
  String get redeem => 'Lunasta';

  @override
  String get codeInvalid => 'See kood ei kehti. Kontrolli tähti.';

  @override
  String get codeAlreadyUsed => 'Oled seda koodi juba kasutanud.';

  @override
  String get codeUsedUp => 'See kood on ära kasutatud.';

  @override
  String get codeExpired => 'Selle koodi kehtivus on lõppenud.';

  @override
  String get codeOffline => 'Koodi lunastamiseks on vaja internetti.';

  @override
  String get codeRedeemed => 'Kood lunastatud';

  @override
  String codeRewardDust(int dust) {
    return '+$dust tähetolmu';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklaamid eemaldatud';

  @override
  String codeRewardItem(String name) {
    return 'Uus: $name';
  }

  @override
  String get codeRewardNothingNew => 'Sul on juba kõik, mida see kood annab.';

  @override
  String get codeAdFreeLinkTip =>
      'Seo Google Play (Seaded) ja reklaamivabadus tuleb kaasa ka uude telefoni.';

  @override
  String get shopDust => 'Tolm';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString tähetolmu';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% rohkem';
  }

  @override
  String get removeAds => 'Eemalda reklaamid';

  @override
  String get removeAdsBody =>
      'Tasemete vahel pole enam reklaame. Jääb su Google\'i kontole, ka uues telefonis.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Lisati $dustString tähetolmu.';
  }

  @override
  String get storePending =>
      'Makse ootab. See lisatakse kohe, kui makse läbi läheb.';

  @override
  String get storeFailed => 'Ost ei õnnestunud. Proovi uuesti.';

  @override
  String get storeUnavailable =>
      'Ostud pole praegu saadaval. Veendu, et Google Play pood on installitud ja ajakohane.';

  @override
  String get dailyReminder => 'Päeva meeldetuletus';

  @override
  String get reminderTitle => 'Uus päeva mõistatus on valmis';

  @override
  String get reminderBody => 'Tänane mõistatus ootab sind.';

  @override
  String reminderBodyStreak(int count) {
    return 'Hoia oma $count-päevast seeriat!';
  }

  @override
  String get reminderAskTitle => 'Kas meenutada homme?';

  @override
  String get reminderAskBody =>
      'Saame saata teate, kui järgmine päeva mõistatus on valmis. Saad selle igal ajal Seadetes välja lülitada.';

  @override
  String get reminderAskYes => 'Jah, tuleta meelde';

  @override
  String get reminderAskNo => 'Mitte praegu';

  @override
  String get reminderDenied =>
      'Selle rakenduse teated on välja lülitatud. Saad need lubada telefoni seadetes.';

  @override
  String get cloudSaveTitle => 'Leiti pilvesalvestus';

  @override
  String get cloudSaveBody =>
      'Sellel Google Play kontol on salvestatud teine edenemine. Kumma soovid alles jätta? Teine asendatakse.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Pilv: Tase $level · $dust tähetolmu';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'See telefon: Tase $level · $dust tähetolmu';
  }

  @override
  String get cloudSaveUseCloud => 'Pilv';

  @override
  String get cloudSaveUsePhone => 'See telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Pilvesalvestus laaditud: Tase $level.';
  }

  @override
  String get deleteAccount => 'Kustuta mu konto';

  @override
  String get deleteAccountTitle => 'Kas kustutada konto?';

  @override
  String get deleteAccountBody =>
      'Kustutatakse su profiili nimi, seeria, pilvesalvestus ja read edetabelis. Tasemete edenemine ja tähetolm jäävad sellesse telefoni. Seda ei saa tagasi võtta.';

  @override
  String get deleteAccountDone => 'Su konto kustutati.';

  @override
  String get delete => 'Kustuta';

  @override
  String dailyServerError(String code) {
    return 'Serveris läks midagi valesti ($code). Proovi veidi hiljem.';
  }
}
