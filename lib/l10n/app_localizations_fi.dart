// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get subtitle => 'Tähtien ja kuiden logiikkapulma';

  @override
  String get play => 'Pelaa';

  @override
  String get continueGame => 'Jatka';

  @override
  String get howToPlay => 'Näin pelaat';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Takaisin';

  @override
  String level(int n) {
    return 'Taso $n';
  }

  @override
  String playLevel(int n) {
    return 'Pelaa · Taso $n';
  }

  @override
  String continueLevel(int n) {
    return 'Jatka · Taso $n';
  }

  @override
  String get levels => 'Tasot';

  @override
  String get levelNotSolved => 'Ei vielä ratkaistu';

  @override
  String get levelNoRecord =>
      'Tällä tasolla ei ole vielä ennätystä. Ratkaise se uudelleen, niin näet sen tässä.';

  @override
  String get recordTime => 'Paras aika';

  @override
  String get recordMoves => 'Vähiten siirtoja';

  @override
  String get recordNoHints => 'Ilman vihjeitä';

  @override
  String get yes => 'Kyllä';

  @override
  String get no => 'Ei';

  @override
  String get cancel => 'Peruuta';

  @override
  String get abandonTitle => 'Kesken jäänyt taso';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Taso $unfinished on kesken. Jätetäänkö se ja avataan taso $next? Kesken jääneen tason edistyminen menetetään.';
  }

  @override
  String get challenge => 'Haaste ✦';

  @override
  String get challengeBody =>
      'Tämä taso vaatii hieman enemmän pohdintaa: saatat joutua katsomaan koko riviä tai saraketta kerralla.';

  @override
  String get time => 'Aika';

  @override
  String get moves => 'Siirrot';

  @override
  String get levelLabel => 'Taso';

  @override
  String get hints => 'Vihjeet';

  @override
  String get winTitle => 'Pulma ratkaistu';

  @override
  String get nextLevel => 'Seuraava taso';

  @override
  String get mainMenu => 'Päävalikko';

  @override
  String get hint => 'Vihje';

  @override
  String get hintTitle => 'Vihje';

  @override
  String get hintMistakeTitle => 'Ruudukossa on virhe';

  @override
  String get applyHint => 'Aseta';

  @override
  String get clearCell => 'Tyhjennä';

  @override
  String get close => 'Sulje';

  @override
  String get undo => 'Kumoa';

  @override
  String get restart => 'Alusta';

  @override
  String get rewind => 'Virheetön';

  @override
  String get dust => 'Tähtipöly';

  @override
  String get token => 'Merkki';

  @override
  String get free => 'Ilmainen';

  @override
  String get shop => 'Kauppa';

  @override
  String get shopThemes => 'Teemat';

  @override
  String get shopStars => 'Tähdet';

  @override
  String get shopMoons => 'Kuut';

  @override
  String get shopColors => 'Värit';

  @override
  String get helpers => 'Apuvälineet';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Vihje',
      'undo': 'Kumoa',
      'other': 'Virheetön',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Näyttää seuraavan vaiheen ja syyn; jos ruudukossa on virhe, ensin sen.',
      'undo': 'Kumoaa viimeisimmän siirtosi.',
      'other': 'Palauttaa ruudukon siihen, kun se oli viimeksi täysin oikein, ja kumoaa sen jälkeiset siirrot.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Sinulla: $n';
  }

  @override
  String get all => 'Kaikki';

  @override
  String get confirmPurchase => 'Osto';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Osta · $count × $name · pölyä $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name, hinta $price tähtipölyä. Vahvistetaanko?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Lisätty: $count × $name.';
  }

  @override
  String get colorFor => 'Väri:';

  @override
  String get forStars => 'Tähdet';

  @override
  String get forMoons => 'Kuut';

  @override
  String get usedOnStars => 'tähdillä';

  @override
  String get usedOnMoons => 'kuilla';

  @override
  String usedOn(String where) {
    return 'Käytössä $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'kuilla',
      'other': 'tähdillä',
    });
    return 'Tämä väri on käytössä $_temp0. Tähdillä ja kuilla ei voi olla samaa väriä.';
  }

  @override
  String get inventory => 'Varasto';

  @override
  String get inUse => 'Käytössä';

  @override
  String get owned => 'Omistat';

  @override
  String get use => 'Käytä';

  @override
  String buyFor(int price) {
    return 'Osta · $price tähtipölyä';
  }

  @override
  String get bought => 'Ostettu ja käytössä.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Ulkoasu: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Yö',
      'sunset': 'Auringonlasku',
      'ocean': 'Valtameri',
      'forest': 'Metsä',
      'lavender': 'Laventeli',
      'aurora': 'Revontulet',
      'desert': 'Aavikko',
      'glacier': 'Jäätikkö',
      'nebula': 'Galaksi',
      'coral': 'Riutta',
      'midnight': 'Keskiyö',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Aurinko',
      'nova': 'Kipinä',
      'polar': 'Pohjantähti',
      'vega': 'Vega',
      'halo': 'Sädekehä',
      'aurora': 'Sarastus',
      'comet': 'Komeetta',
      'zenith': 'Zeniitti',
      'ember': 'Hiillos',
      'astra': 'Astra',
      'lyra': 'Lyyra',
      'sirius': 'Sirius',
      'dawn': 'Aamunkoitto',
      'pulse': 'Syke',
      'prism': 'Prisma',
      'cosmos': 'Kosmos',
      'flare': 'Liekki',
      'arctic': 'Pakkanen',
      'lotus': 'Lootus',
      'ion': 'Ioni',
      'crown': 'Kruunu',
      'echo': 'Kaiku',
      'orbit': 'Kiertorata',
      'radiant': 'Säteily',
      'solstice': 'Päivänseisaus',
      'mirage': 'Kangastus',
      'nebula': 'Tähtisumu',
      'photon': 'Fotoni',
      'celeste': 'Taivas',
      'equinox': 'Päiväntasaus',
      'lumen': 'Valo',
      'quasar': 'Kvasaari',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sirppi',
      'dusk': 'Hämärä',
      'eclipse': 'Pimennys',
      'tide': 'Vuorovesi',
      'selene': 'Täysikuu',
      'noctis': 'Pimeys',
      'crescent': 'Kraatteri',
      'velvet': 'Sametti',
      'indigo': 'Yönsininen',
      'twilight': 'Ilta',
      'dream': 'Uni',
      'misty': 'Usvainen',
      'opal': 'Opaali',
      'bluehour': 'Sininen hetki',
      'iris': 'Iiris',
      'astral': 'Tähtikirkas',
      'rosemoon': 'Ruusukuu',
      'coral': 'Koralli',
      'blush': 'Puna',
      'amethyst': 'Ametisti',
      'lavender': 'Marmori',
      'marine': 'Meri',
      'lagoon': 'Poukama',
      'mint': 'Tuulahdus',
      'jade': 'Jade',
      'pearl': 'Helmi',
      'frost': 'Kuura',
      'silver': 'Hopea',
      'cloud': 'Puuvilla',
      'moonstone': 'Kuukivi',
      'horizon': 'Horisontti',
      'aether': 'Eetteri',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Kulta',
      'cb692f6': 'Purppura',
      'cfde047': 'Sitruuna',
      'cfbbf24': 'Auringonkukka',
      'cf59e0b': 'Meripihka',
      'cd97706': 'Hunaja',
      'cfdba74': 'Persikka',
      'cfb923c': 'Mandariini',
      'cf97316': 'Oranssi',
      'cff8a5b': 'Lohi',
      'cfb7185': 'Ruusu',
      'cfda4af': 'Puuteri',
      'cf472b6': 'Pinkki',
      'cf0abfc': 'Orkidea',
      'ce879f9': 'Fuksia',
      'cd8b4fe': 'Sireeni',
      'cc084fc': 'Ametisti',
      'ca78bfa': 'Orvokki',
      'c8b5cf6': 'Rypäle',
      'ca5b4fc': 'Pilvi',
      'c818cf8': 'Talvio',
      'c7c83fd': 'Iiris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Jäänsininen',
      'c60a5fa': 'Taivaansininen',
      'c38bdf8': 'Meri',
      'c0ea5e9': 'Safiiri',
      'c67e8f9': 'Akvamariini',
      'c22d3ee': 'Turkoosi',
      'c5eead4': 'Vedenvihreä',
      'c2dd4bf': 'Laguuni',
      'c14b8a6': 'Sinivihreä',
      'c6ee7b7': 'Minttu',
      'c86efac': 'Verso',
      'ca3e635': 'Lime',
      'cbef264': 'Pistaasi',
      'cd9f99d': 'Teenvihreä',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x tähtipöly · Katso mainos';

  @override
  String dustAdOffer(int dust) {
    return 'Katso mainos +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Sait +$dust tähtipölyä.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Palkinto tuplattiin: +$dust tähtipölyä.';
  }

  @override
  String get adUnavailable =>
      'Mainosta ei voitu ladata juuri nyt. Yritä hetken päästä uudelleen.';

  @override
  String get privacyOptions => 'Tietosuoja-asetukset';

  @override
  String get notEnoughDust =>
      'Sinulla ei ole tarpeeksi tähtipölyä. Ratkaise tasoja saadaksesi lisää.';

  @override
  String get noMistakes => 'Ei virheitä, ruudukkosi on oikealla tiellä.';

  @override
  String get alreadyChecked =>
      'Tarkistit jo tämän ruudukon. Tee ensin uusi siirto.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Tähtipölyä $dust · Vihjeet: $hintTokens · Kumoamiset: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Vihjeet +$hints, Kumoamiset +$undos';
  }

  @override
  String get settings => 'Asetukset';

  @override
  String get sfxVolume => 'Ääniefektit';

  @override
  String get darkTheme => 'Tumma teema';

  @override
  String get vibration => 'Värinä';

  @override
  String get language => 'Kieli';

  @override
  String get languageSoon => 'Tulossa';

  @override
  String get backToMenu => 'Takaisin päävalikkoon';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versio $version';
  }

  @override
  String get tutorial => 'Opastus';

  @override
  String get openTutorial => 'Avaa opastus';

  @override
  String get skip => 'Ohita';

  @override
  String get start => 'Aloita';

  @override
  String get tutorialWrong => 'Ei vielä, napauta vielä kerran.';

  @override
  String get tutorialWell => 'Hienoa!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Napauta ja aseta',
      'pair': 'Enintään kaksi vierekkäin',
      'lineFull': 'Puolet tähtiä, puolet kuita',
      'constraint': 'Merkit = ja ×',
      'other': 'Olet valmis!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Jokainen napautus muuttaa ruutua: tyhjä → tähti → kuu. Aseta tähti hehkuvaan ruutuun.',
      'pair': 'Rivillä tai sarakkeella ei saa olla kolmea samaa symbolia vierekkäin. Jos jumitut, Vihje auttaa: paina alla olevaa Vihje-painiketta.',
      'lineFull': 'Jokaisella rivillä ja sarakkeella on 3 tähteä ja 3 kuuta. Tälle riville on vahingossa laitettu neljäs kuu. Kumoa kumoaa viimeisimmän siirtosi: paina Kumoa-painiketta.',
      'constraint': 'Merkillä = yhdistetyt ruudut ovat samat, merkillä × yhdistetyt erilaiset. Kahdessa viimeisessä siirrossasi on virhe. Virheetön palauttaa ruudukon siihen, kun se oli viimeksi täysin oikein: paina Virheetön-painiketta.',
      'other': 'Jokainen pulma ratkeaa pelkällä logiikalla, ilman arvaamista. Vihje, Kumoa ja Virheetön ovat mukanasi jokaisella tasolla. Hauskoja hetkiä!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Vihje näyttää seuraavan vaiheen ja syyn: kahden merkityn kuun viereen ei voi tulla kolmatta kuuta. Aseta tähti hehkuvaan ruutuun.',
      'lineFull': 'Kuu kumottiin. Rivillä on jo 3 kuuta; mitä viimeiseen ruutuun tulee?',
      'constraint': 'Väärät siirrot kumottiin. Viereinen ruutu on kuu ja niiden välissä on =; mitä hehkuvaan ruutuun tulee?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Apuvälineet ja palkinnot';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Jokaisella tasolla saat ilmaiseksi: vihjeet $hints, kumoamiset $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Joka $every. tason ensimmäinen ratkaisu antaa vihjeet +$hints ja kumoamiset +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Kun ilmaiset käyttökerrat ja merkit loppuvat, apuvälineet maksavat tähtipölyä: vihje $hint, kumoa $undo, Virheetön $rewind. Voit myös ostaa niitä etukäteen kaupan Apuvälineet-välilehdeltä.';
  }

  @override
  String get helperRuleCheck =>
      'Virheetön ei tarkista samaa ruudukkoa kahdesti; tee uusi siirto ennen kuin käytät sitä uudelleen.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Uuden tason ensimmäinen ratkaisu antaa $reward tähtipölyä ja ilman vihjeitä +$bonus lisää. Haasteet antavat $multiplier-kertaisesti.';
  }

  @override
  String get statsTitle => 'Tilastot';

  @override
  String get statSolved => 'Ratkaistu';

  @override
  String get statBest => 'Paras aika';

  @override
  String get statAverage => 'Keskiarvo';

  @override
  String get statNoHints => 'Ratkaistu ilman vihjeitä';

  @override
  String get statLevel => 'Nykyinen taso';

  @override
  String get statTotal => 'Kokonaisaika';

  @override
  String get statHintsUsed => 'Käytetyt vihjeet';

  @override
  String get statFewestMoves => 'Vähiten siirtoja';

  @override
  String get statAverageMoves => 'Siirtoja keskimäärin';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (T$level)';
  }

  @override
  String get newRecord => 'Uusi ennätys!';

  @override
  String get record => 'Ennätys';

  @override
  String get statsEmpty =>
      'Ei vielä ratkaistuja tasoja. Tilastosi näkyvät täällä, kun olet läpäissyt ensimmäisen tason.';

  @override
  String get rule1 =>
      'Laita jokaiseen ruutuun tähti tai kuu. Jokainen napautus muuttaa ruutua: tyhjä → tähti → kuu → tyhjä.';

  @override
  String get rule2 =>
      'Rivillä tai sarakkeella saa olla vierekkäin enintään kaksi samaa symbolia.';

  @override
  String get rule3 =>
      'Jokaisella rivillä ja sarakkeella on 3 tähteä ja 3 kuuta.';

  @override
  String get rule4 =>
      'Merkillä = yhdistettyjen ruutujen on oltava samat, merkillä × yhdistettyjen erilaiset.';

  @override
  String get rule5 =>
      'Jokainen pulma ratkeaa pelkällä logiikalla, ilman arvaamista. Jos jumitut, Vihje näyttää seuraavan vaiheen ja syyn.';

  @override
  String get hintThreeInARow =>
      'Kolme samaa symbolia ei saa olla vierekkäin. Muuta yhtä merkityistä ruuduista.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rivillä',
      'other': 'sarakkeella',
    });
    return 'Jokaisella rivillä ja sarakkeella on oltava 3 tähteä ja 3 kuuta. Merkityllä $_temp0 on liikaa tätä symbolia.';
  }

  @override
  String get hintSameBroken =>
      'Merkillä = yhdistetyissä ruuduissa on oltava sama symboli.';

  @override
  String get hintDifferentBroken =>
      'Merkillä × yhdistetyissä ruuduissa on oltava eri symbolit.';

  @override
  String get hintWrongCell =>
      'Merkitty ruutu on väärin. Mikään sääntö ei nyt rikkoudu, mutta tällä symbolilla pulmaa ei voi ratkaista. Tyhjennä ruutu.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'tähti',
      'other': 'kuu',
    });
    return 'Merkityn ruudun on oltava $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'tähdet',
      'other': 'kuut',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'tähti',
      'other': 'kuu',
    });
    return 'Vierekkäin on kaksi symbolia: $_temp0. Kolme samaa peräkkäin ei ole sallittua, joten merkityn ruudun on oltava $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'tähdet',
      'other': 'kuut',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'tähti',
      'other': 'kuu',
    });
    return 'Kahden samanlaisen symbolin ($_temp0) välissä on yksi tyhjä ruutu. Sama symboli siihen tekisi kolme peräkkäin, joten merkityn ruudun on oltava $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'tähti',
      'other': 'kuu',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'tähti',
      'other': 'kuu',
    });
    return 'Merkki = tarkoittaa, että ruudut ovat samat. Viereinen ruutu on $_temp0, joten myös merkityn ruudun on oltava $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'tähti',
      'other': 'kuu',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'tähti',
      'other': 'kuu',
    });
    return 'Merkki × tarkoittaa, että ruudut ovat erilaiset. Viereinen ruutu on $_temp0, joten merkityn ruudun on oltava $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rivillä',
      'other': 'sarakkeella',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'tähdet',
      'other': 'kuut',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'tähdet',
      'other': 'kuut',
    });
    return 'Tällä $_temp0 on jo 3 symbolia: $_temp1. Muiden ruutujen on oltava: $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rivi',
      'other': 'sarake',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'tähti',
      'other': 'kuu',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'rivin',
      'other': 'sarakkeen',
    });
    return 'Jokainen sääntöjen mukainen tapa täyttää tämä $_temp0 antaa merkittyyn ruutuun: $_temp1. Mieti $_temp2 tyhjiä ruutuja ja merkkejä yhdessä.';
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
