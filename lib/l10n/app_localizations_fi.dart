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
  String get daily => 'Päivän pulma';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Päivän pulma · $difficulty';
  }

  @override
  String get continueDaily => 'Jatka päivän pulmaa';

  @override
  String todaysRanking(int rank) {
    return 'Tämän päivän sijoitus · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Uusi pulma: $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Helppo';

  @override
  String get difficultyMedium => 'Keskitaso';

  @override
  String get difficultyHard => 'Vaikea';

  @override
  String get dailyLabel => 'Päivittäinen';

  @override
  String get dailyStartBody =>
      'Vain ensimmäinen yrityksesi lasketaan. Kello pysähtyy, kun et ole pulmassa.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Apuvälineet tässä pulmassa: Vihje ×$hints, Kumoa ×$undos. Ei Virheetöntä.';
  }

  @override
  String get dailyStart => 'Aloita';

  @override
  String get dailyOfflineTitle => 'Ei internetyhteyttä';

  @override
  String get dailyOfflineBody =>
      'Päivän pulma vaatii internetyhteyden. Yritä uudelleen, kun olet verkossa.';

  @override
  String get dailyNotReady =>
      'Tämän päivän pulma ei ole vielä valmis. Yritä vähän myöhemmin uudelleen.';

  @override
  String get dailyClosed =>
      'Tämän päivän pulma on suljettu. Seuraava alkaa klo 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Jokin meni vikaan. Yritä vähän myöhemmin uudelleen.';

  @override
  String get dailyHelperUsedUp =>
      'Tämä apuväline on käytetty tämän päivän pulmassa.';

  @override
  String get profileNameTitle => 'Profiilin nimi';

  @override
  String profileNameBody(int min, int max) {
    return 'Muut näkevät tämän nimen tulostaulukossa. $min–$max kirjainta tai numeroa, sanojen välissä yksi välilyönti.';
  }

  @override
  String get profileNameHint => 'Nimesi';

  @override
  String get profileNameInvalid => 'Nimi ei noudata sääntöjä.';

  @override
  String get save => 'Tallenna';

  @override
  String get dailySending => 'Lähetetään tulostasi…';

  @override
  String get dailySendFailed =>
      'Tulostasi ei voitu lähettää. Se lähetetään, kun olet verkossa.';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Sijoituksesi: $rank / $players';
  }

  @override
  String get leaderboard => 'Tulostaulukko';

  @override
  String get leaderboardToday => 'Tänään';

  @override
  String get leaderboardYesterday => 'Eilen';

  @override
  String get leaderboardNote => 'Päivä vaihtuu klo 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Kukaan ei ole vielä ratkaissut sitä.';

  @override
  String get leaderboardNotPlayed => 'Et ratkaissut tämän päivän pulmaa.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Palkinnot kolmelle parhaalle: $first / $second / $third tähtipölyä';
  }

  @override
  String get streakTitle => 'Päiväputki';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n päivää',
      one: '$n päivä',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Jäädytykset: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Ratkaise päivän pulma joka päivä, niin putkesi kasvaa. Jäädytys pelastaa väliin jääneen päivän, mutta ei kasvata putkea. Joka $week. päivä saat +$bonus tähtipölyä.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Ratkaise vielä $solves päivän pulmaa saadaksesi jäädytyksen.';
  }

  @override
  String get streakFreezeFull =>
      'Jäädytyksesi ovat täynnä. Uusi alkaa kertyä, kun käytät yhden.';

  @override
  String get prizeTitle => 'Onneksi olkoon!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Sijoituit #$rank eilisessä päivän pulmassa! +$dust tähtipölyä';
  }

  @override
  String get freezeName => 'Putken jäädytys';

  @override
  String freezeInfo(int max) {
    return 'Pitää päiväputkesi, kun jätät päivän väliin. Voit pitää enintään $max.';
  }

  @override
  String get freezeBuy => 'Osta';

  @override
  String freezeConfirm(int price) {
    return 'Ostetaanko 1 putken jäädytys hintaan $price tähtipölyä?';
  }

  @override
  String get freezeBought => 'Putken jäädytys ostettu.';

  @override
  String get profileName => 'Profiilin nimi';

  @override
  String get change => 'Vaihda';

  @override
  String freezeFull(int max) {
    return 'Voit pitää enintään $max jäädytystä.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Yhdistä';

  @override
  String get linkedGooglePlay => 'Yhdistetty';

  @override
  String get linkedGooglePlayDone =>
      'Profiilisi on yhdistetty Google Playhin. Yhdistä se myös uudessa puhelimessa, niin nimesi, putkesi ja edistymisesi tulevat mukana.';

  @override
  String get linkedGooglePlaySwitched =>
      'Vaihdettiin tämän Google Play -tilin profiiliin.';

  @override
  String get linkFailed =>
      'Google Playhin yhdistäminen epäonnistui. Yritä uudelleen.';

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
  String get unlinkTitle => 'Poistetaanko Google Play -yhteys?';

  @override
  String get unlinkBody =>
      'Edistymisesi jää tähän puhelimeen; pilvitallennus, nimi ja putki jäävät Google Play -tilille. Vaihtaaksesi tiliä vaihda ensin tili Play Games -sovelluksessa ja napauta sitten täällä uudelleen Yhdistä.';

  @override
  String get unlink => 'Poista yhteys';

  @override
  String get unlinkDone => 'Google Play -yhteys on poistettu.';

  @override
  String get adFreeActive => 'Mainokseton';

  @override
  String get redeemCode => 'Lunasta koodi';

  @override
  String get redeemCodeBody =>
      'Kirjoita saamasi koodi. Jokainen koodi toimii kerran tiliä kohden.';

  @override
  String get redeem => 'Lunasta';

  @override
  String get codeInvalid => 'Koodi ei kelpaa. Tarkista kirjaimet.';

  @override
  String get codeAlreadyUsed => 'Olet jo käyttänyt tämän koodin.';

  @override
  String get codeUsedUp => 'Tämä koodi on käytetty loppuun.';

  @override
  String get codeExpired => 'Tämä koodi on vanhentunut.';

  @override
  String get codeOffline => 'Koodin lunastaminen vaatii internetyhteyden.';

  @override
  String get codeRedeemed => 'Koodi lunastettu';

  @override
  String codeRewardDust(int dust) {
    return '+$dust tähtipölyä';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Mainokset poistettu';

  @override
  String codeRewardItem(String name) {
    return 'Uusi: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Sinulla on jo kaikki, mitä tämä koodi antaa.';

  @override
  String get codeAdFreeLinkTip =>
      'Yhdistä Google Play (Asetukset), niin mainokseton pelaaminen siirtyy mukana uuteen puhelimeen.';

  @override
  String get shopDust => 'Pöly';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString tähtipölyä';
  }

  @override
  String dustBonus(int percent) {
    return '$percent % enemmän';
  }

  @override
  String get removeAds => 'Poista mainokset';

  @override
  String get removeAdsBody =>
      'Ei enää mainoksia tasojen välillä. Pysyy Google-tililläsi, myös uudessa puhelimessa.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString tähtipölyä lisätty.';
  }

  @override
  String get storePending =>
      'Maksu odottaa. Se lisätään heti, kun maksu menee läpi.';

  @override
  String get storeFailed => 'Osto ei onnistunut. Yritä uudelleen.';

  @override
  String get storeUnavailable =>
      'Ostot eivät ole nyt käytettävissä. Varmista, että Google Play Store on asennettu ja päivitetty.';

  @override
  String get dailyReminder => 'Päivittäinen muistutus';

  @override
  String get reminderTitle => 'Uusi päivän pulma on valmis';

  @override
  String get reminderBody => 'Tämän päivän pulma odottaa sinua.';

  @override
  String reminderBodyStreak(int count) {
    return 'Jatka $count päivän putkeasi!';
  }

  @override
  String get reminderAskTitle => 'Muistutetaanko huomenna?';

  @override
  String get reminderAskBody =>
      'Voimme lähettää ilmoituksen, kun seuraava päivän pulma on valmis. Voit poistaa sen käytöstä Asetuksista milloin tahansa.';

  @override
  String get reminderAskYes => 'Kyllä, muistuta';

  @override
  String get reminderAskNo => 'Ei nyt';

  @override
  String get reminderDenied =>
      'Ilmoitukset ovat pois päältä tältä sovellukselta. Voit sallia ne puhelimen asetuksista.';

  @override
  String get cloudSaveTitle => 'Pilvitallennus löytyi';

  @override
  String get cloudSaveBody =>
      'Tälle Google Play -tilille on tallennettu muuta edistymistä. Kumman haluat säilyttää? Toinen korvataan.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Pilvi: taso $level · $dust tähtipölyä';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Tämä puhelin: taso $level · $dust tähtipölyä';
  }

  @override
  String get cloudSaveUseCloud => 'Pilvi';

  @override
  String get cloudSaveUsePhone => 'Tämä puhelin';

  @override
  String cloudSaveRestored(int level) {
    return 'Pilvitallennus ladattu: taso $level.';
  }

  @override
  String get deleteAccount => 'Poista tilini';

  @override
  String get deleteAccountTitle => 'Poistetaanko tilisi?';

  @override
  String get deleteAccountBody =>
      'Profiilisi nimi, putki, pilvitallennus ja rivisi tulostaulukossa poistetaan. Tasojen edistyminen ja tähtipöly jäävät tähän puhelimeen. Tätä ei voi kumota.';

  @override
  String get deleteAccountDone => 'Tilisi poistettiin.';

  @override
  String get delete => 'Poista';

  @override
  String dailyServerError(String code) {
    return 'Palvelimella meni jokin vikaan ($code). Yritä vähän myöhemmin uudelleen.';
  }
}
