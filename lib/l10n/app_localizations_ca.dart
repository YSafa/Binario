// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get subtitle => 'Un trencaclosques lògic d\'estrelles i llunes';

  @override
  String get play => 'Juga';

  @override
  String get continueGame => 'Continua';

  @override
  String get howToPlay => 'Com es juga';

  @override
  String get ok => 'D\'acord';

  @override
  String get back => 'Enrere';

  @override
  String level(int n) {
    return 'Nivell $n';
  }

  @override
  String playLevel(int n) {
    return 'Juga · Nivell $n';
  }

  @override
  String continueLevel(int n) {
    return 'Continua · Nivell $n';
  }

  @override
  String get levels => 'Nivells';

  @override
  String get levelNotSolved => 'Encara no resolt';

  @override
  String get levelNoRecord =>
      'Aquest nivell encara no té rècord. Resol-lo una altra vegada per veure\'n un aquí.';

  @override
  String get recordTime => 'Millor temps';

  @override
  String get recordMoves => 'Menys moviments';

  @override
  String get recordNoHints => 'Sense pistes';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get cancel => 'Cancel·la';

  @override
  String get abandonTitle => 'Nivell a mitges';

  @override
  String abandonBody(int unfinished, int next) {
    return 'El nivell $unfinished està a mitges. El deixes i obres el nivell $next? Es perdrà el progrés del nivell a mitges.';
  }

  @override
  String get challenge => 'Repte ✦';

  @override
  String get challengeBody =>
      'Aquest nivell demana pensar una mica més: potser hauràs de mirar una fila o una columna sencera alhora.';

  @override
  String get time => 'Temps';

  @override
  String get moves => 'Moviments';

  @override
  String get levelLabel => 'Nivell';

  @override
  String get hints => 'Pistes';

  @override
  String get winTitle => 'Trencaclosques resolt';

  @override
  String get nextLevel => 'Nivell següent';

  @override
  String get mainMenu => 'Menú principal';

  @override
  String get hint => 'Pista';

  @override
  String get hintTitle => 'Pista';

  @override
  String get hintMistakeTitle => 'Hi ha un error';

  @override
  String get applyHint => 'Posa';

  @override
  String get clearCell => 'Esborra';

  @override
  String get close => 'Tanca';

  @override
  String get undo => 'Desfés';

  @override
  String get restart => 'Reinicia';

  @override
  String get rewind => 'Sense errors';

  @override
  String get dust => 'Pols d\'estels';

  @override
  String get token => 'Fitxa';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Botiga';

  @override
  String get shopThemes => 'Temes';

  @override
  String get shopStars => 'Estrelles';

  @override
  String get shopMoons => 'Llunes';

  @override
  String get shopColors => 'Colors';

  @override
  String get helpers => 'Ajudes';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Pista',
      'undo': 'Desfés',
      'other': 'Sense errors',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Mostra el pas següent i per què; si el tauler té un error, primer aquest.',
      'undo': 'Desfà el teu últim moviment.',
      'other': 'Torna el tauler a l\'última vegada que estava del tot bé i desfà els moviments posteriors.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'En tens: $n';
  }

  @override
  String get all => 'Tot';

  @override
  String get confirmPurchase => 'Compra';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Compra · $count × $name · $price de pols';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name per $price de pols d\'estels. Ho confirmes?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'S\'han afegit: $count × $name.';
  }

  @override
  String get colorFor => 'Color:';

  @override
  String get forStars => 'Estrelles';

  @override
  String get forMoons => 'Llunes';

  @override
  String get usedOnStars => 'a les estrelles';

  @override
  String get usedOnMoons => 'a les llunes';

  @override
  String usedOn(String where) {
    return 'En ús $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'llunes',
      'other': 'estrelles',
    });
    return 'Aquest color s\'utilitza a les $_temp0. Les estrelles i les llunes no poden tenir el mateix color.';
  }

  @override
  String get inventory => 'Inventari';

  @override
  String get inUse => 'En ús';

  @override
  String get owned => 'Teu';

  @override
  String get use => 'Utilitza';

  @override
  String buyFor(int price) {
    return 'Compra · $price de pols d\'estels';
  }

  @override
  String get bought => 'Comprat i en ús.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Aspecte: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Nit',
      'sunset': 'Posta de sol',
      'ocean': 'Oceà',
      'forest': 'Bosc',
      'lavender': 'Lavanda',
      'aurora': 'Aurora boreal',
      'desert': 'Desert',
      'glacier': 'Glacera',
      'nebula': 'Galàxia',
      'coral': 'Escull',
      'midnight': 'Mitjanit',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sol',
      'nova': 'Espurna',
      'polar': 'Polar',
      'vega': 'Vega',
      'halo': 'Halo',
      'aurora': 'Albada',
      'comet': 'Cometa',
      'zenith': 'Zenit',
      'ember': 'Brasa',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sírius',
      'dawn': 'Alba',
      'pulse': 'Pols',
      'prism': 'Prisma',
      'cosmos': 'Cosmos',
      'flare': 'Flama',
      'arctic': 'Gebre',
      'lotus': 'Lotus',
      'ion': 'Ió',
      'crown': 'Corona',
      'echo': 'Eco',
      'orbit': 'Òrbita',
      'radiant': 'Resplendor',
      'solstice': 'Solstici',
      'mirage': 'Miratge',
      'nebula': 'Nebulosa',
      'photon': 'Fotó',
      'celeste': 'Cel',
      'equinox': 'Equinocci',
      'lumen': 'Llum',
      'quasar': 'Quàsar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Creixent',
      'dusk': 'Capvespre',
      'eclipse': 'Eclipsi',
      'tide': 'Marea',
      'selene': 'Lluna plena',
      'noctis': 'Foscor',
      'crescent': 'Cràter',
      'velvet': 'Vellut',
      'indigo': 'Blau nit',
      'twilight': 'Vesprada',
      'dream': 'Somni',
      'misty': 'Boirosa',
      'opal': 'Òpal',
      'bluehour': 'Hora blava',
      'iris': 'Iris',
      'astral': 'Estelada',
      'rosemoon': 'Lluna rosa',
      'coral': 'Corall',
      'blush': 'Rubor',
      'amethyst': 'Ametista',
      'lavender': 'Marbre',
      'marine': 'Mar',
      'lagoon': 'Cala',
      'mint': 'Brisa',
      'jade': 'Jade',
      'pearl': 'Perla',
      'frost': 'Rosada gelada',
      'silver': 'Plata',
      'cloud': 'Cotó',
      'moonstone': 'Pedra de lluna',
      'horizon': 'Horitzó',
      'aether': 'Èter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Or',
      'cb692f6': 'Porpra',
      'cfde047': 'Llimona',
      'cfbbf24': 'Gira-sol',
      'cf59e0b': 'Ambre',
      'cd97706': 'Mel',
      'cfdba74': 'Préssec',
      'cfb923c': 'Mandarina',
      'cf97316': 'Taronja',
      'cff8a5b': 'Salmó',
      'cfb7185': 'Rosa',
      'cfda4af': 'Rosa pàl·lid',
      'cf472b6': 'Rosa intens',
      'cf0abfc': 'Orquídia',
      'ce879f9': 'Fúcsia',
      'cd8b4fe': 'Lila',
      'cc084fc': 'Ametista',
      'ca78bfa': 'Violeta',
      'c8b5cf6': 'Raïm',
      'ca5b4fc': 'Núvol',
      'c818cf8': 'Vinca',
      'c7c83fd': 'Iris',
      'c6366f1': 'Índigo',
      'c93c5fd': 'Blau gel',
      'c60a5fa': 'Blau cel',
      'c38bdf8': 'Mar',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Aiguamarina',
      'c22d3ee': 'Turquesa',
      'c5eead4': 'Verd aigua',
      'c2dd4bf': 'Llacuna',
      'c14b8a6': 'Verd blavós',
      'c6ee7b7': 'Menta',
      'c86efac': 'Brot',
      'ca3e635': 'Llima',
      'cbef264': 'Festuc',
      'cd9f99d': 'Verd te',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x pols d\'estels · Mira un anunci';

  @override
  String dustAdOffer(int dust) {
    return 'Mira un anunci +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Has guanyat +$dust de pols d\'estels.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Recompensa doblada: +$dust de pols d\'estels.';
  }

  @override
  String get adUnavailable =>
      'No s\'ha pogut carregar l\'anunci. Torna-ho a provar d\'aquí a una estona.';

  @override
  String get privacyOptions => 'Opcions de privadesa';

  @override
  String get notEnoughDust =>
      'No tens prou pols d\'estels. Resol nivells per guanyar-ne més.';

  @override
  String get noMistakes => 'Cap error, el teu tauler va bé.';

  @override
  String get alreadyChecked =>
      'Ja has comprovat aquest tauler. Fes primer un moviment nou.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust de pols d\'estels · Pistes: $hintTokens · Desfer: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Pistes +$hints, Desfer +$undos';
  }

  @override
  String get settings => 'Configuració';

  @override
  String get sfxVolume => 'Efectes de so';

  @override
  String get darkTheme => 'Tema fosc';

  @override
  String get vibration => 'Vibració';

  @override
  String get language => 'Llengua';

  @override
  String get languageSoon => 'Aviat';

  @override
  String get backToMenu => 'Torna al menú principal';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versió $version';
  }

  @override
  String get tutorial => 'Tutorial';

  @override
  String get openTutorial => 'Obre el tutorial';

  @override
  String get skip => 'Omet';

  @override
  String get start => 'Comença';

  @override
  String get tutorialWrong => 'Encara no, toca-hi un cop més.';

  @override
  String get tutorialWell => 'Molt bé!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Toca per posar',
      'pair': 'Com a molt dues seguides',
      'lineFull': 'Meitat estrelles, meitat llunes',
      'constraint': 'Els signes = i ×',
      'other': 'Ja estàs a punt!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Cada toc en una casella la canvia: buida → estrella → lluna. Posa una estrella a la casella que brilla.',
      'pair': 'En una fila o columna no hi pot haver tres símbols iguals seguits. Si t\'encalles, Pista t\'ajuda: prem el botó Pista de sota.',
      'lineFull': 'Cada fila i columna té 3 estrelles i 3 llunes. En aquesta fila s\'hi ha posat per error una quarta lluna. Desfés desfà el teu últim moviment: prem el botó Desfés.',
      'constraint': 'Les caselles unides per = són iguals i les unides per × són diferents. Els teus dos últims moviments tenen un error. Sense errors torna el tauler a l\'última vegada que estava del tot bé: prem el botó Sense errors.',
      'other': 'Tots els trencaclosques es resolen només amb lògica, sense endevinar. Pista, Desfés i Sense errors t\'acompanyen a cada nivell. Que t\'hi diverteixis!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Pista mostra el pas següent i per què: al costat de les dues llunes marcades no hi pot anar una tercera lluna. Posa una estrella a la casella que brilla.',
      'lineFull': 'S\'ha desfet la lluna. La fila ja té 3 llunes; què hi va a l\'última casella?',
      'constraint': 'S\'han desfet els moviments erronis. La casella veïna és una lluna i entre elles hi ha un =; què hi va a la casella que brilla?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Ajudes i recompenses';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'A cada nivell tens de franc: pistes $hints, desfer $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Cada $every nivells, en resoldre\'ls per primer cop, guanyes pistes +$hints i desfer +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Quan s\'acaben els usos gratuïts i les fitxes, les ajudes costen pols d\'estels: pista $hint, desfer $undo, Sense errors $rewind. També les pots comprar abans a la pestanya Ajudes de la botiga.';
  }

  @override
  String get helperRuleCheck =>
      'Sense errors no comprova dues vegades el mateix tauler; fes un moviment nou abans de tornar-lo a fer servir.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Resoldre un nivell nou per primer cop dona $reward de pols d\'estels, i +$bonus més sense pistes. Els reptes donen $multiplier vegades més.';
  }

  @override
  String get statsTitle => 'Estadístiques';

  @override
  String get statSolved => 'Resolts';

  @override
  String get statBest => 'Millor temps';

  @override
  String get statAverage => 'Mitjana';

  @override
  String get statNoHints => 'Resolts sense pistes';

  @override
  String get statLevel => 'Nivell actual';

  @override
  String get statTotal => 'Temps total';

  @override
  String get statHintsUsed => 'Pistes utilitzades';

  @override
  String get statFewestMoves => 'Menys moviments';

  @override
  String get statAverageMoves => 'Moviments de mitjana';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (N$level)';
  }

  @override
  String get newRecord => 'Nou rècord!';

  @override
  String get record => 'Rècord';

  @override
  String get statsEmpty =>
      'Encara no has resolt cap nivell. Les teves estadístiques apareixeran aquí quan acabis el primer.';

  @override
  String get rule1 =>
      'Posa una estrella o una lluna a cada casella. Cada toc la canvia: buida → estrella → lluna → buida.';

  @override
  String get rule2 =>
      'En una fila o columna hi pot haver com a molt dos símbols iguals seguits.';

  @override
  String get rule3 => 'Cada fila i columna té 3 estrelles i 3 llunes.';

  @override
  String get rule4 =>
      'Les caselles unides per = han de ser iguals i les unides per × diferents.';

  @override
  String get rule5 =>
      'Tots els trencaclosques es poden resoldre només amb lògica, sense endevinar. Si t\'encalles, Pista et mostra el pas següent i per què.';

  @override
  String get hintThreeInARow =>
      'No hi pot haver tres símbols iguals seguits. Canvia una de les caselles marcades.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    return 'Cada fila i columna ha de tenir 3 estrelles i 3 llunes. La $_temp0 marcada té massa símbols d\'aquest tipus.';
  }

  @override
  String get hintSameBroken =>
      'Les caselles unides per = han de tenir el mateix símbol.';

  @override
  String get hintDifferentBroken =>
      'Les caselles unides per × han de tenir símbols diferents.';

  @override
  String get hintWrongCell =>
      'La casella marcada no és correcta. Ara no es trenca cap regla, però amb aquest símbol el trencaclosques no té solució. Esborra la casella.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'lluna',
    });
    return 'La casella marcada ha de ser una $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrelles',
      'other': 'llunes',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrelles',
      'other': 'llunes',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'lluna',
    });
    return 'Hi ha dues $_temp0 seguides. No hi pot haver tres $_temp1 seguides, així que la casella marcada ha de ser una $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrelles',
      'other': 'llunes',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrella',
      'other': 'lluna',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'estrelles',
      'other': 'llunes',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'lluna',
    });
    return 'Hi ha un sol forat entre dues $_temp0. Una $_temp1 allà faria tres $_temp2 seguides, així que la casella marcada ha de ser una $_temp3.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'lluna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'lluna',
    });
    return 'El signe = indica que les dues caselles són iguals. La veïna és una $_temp0, així que la casella marcada també ha de ser una $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrella',
      'other': 'lluna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'lluna',
    });
    return 'El signe × indica que les dues caselles són diferents. La veïna és una $_temp0, així que la casella marcada ha de ser una $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrelles',
      'other': 'llunes',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'estrelles',
      'other': 'llunes',
    });
    return 'Aquesta $_temp0 ja té 3 $_temp1. Les caselles que queden han de ser $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'lluna',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    return 'Qualsevol manera d\'omplir aquesta $_temp0 segons les regles posa una $_temp1 a la casella marcada. Pensa alhora en els forats i els signes de la $_temp2.';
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
