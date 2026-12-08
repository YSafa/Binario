// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get subtitle => 'Een logische puzzel met sterren en manen';

  @override
  String get play => 'Spelen';

  @override
  String get continueGame => 'Verder';

  @override
  String get howToPlay => 'Speluitleg';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Terug';

  @override
  String level(int n) {
    return 'Level $n';
  }

  @override
  String playLevel(int n) {
    return 'Spelen · Level $n';
  }

  @override
  String continueLevel(int n) {
    return 'Verder · Level $n';
  }

  @override
  String get levels => 'Levels';

  @override
  String get levelNotSolved => 'Nog niet opgelost';

  @override
  String get levelNoRecord =>
      'Dit level heeft nog geen record. Los het nog eens op om er hier een te zien.';

  @override
  String get recordTime => 'Beste tijd';

  @override
  String get recordMoves => 'Minste zetten';

  @override
  String get recordNoHints => 'Zonder hints';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get cancel => 'Annuleren';

  @override
  String get abandonTitle => 'Onafgemaakt level';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Level $unfinished is nog niet af. Wil je het verlaten en level $next openen? De voortgang in het onafgemaakte level gaat verloren.';
  }

  @override
  String get challenge => 'Uitdaging ✦';

  @override
  String get challengeBody =>
      'Dit level vraagt wat meer denkwerk: misschien moet je een hele rij of kolom tegelijk bekijken.';

  @override
  String get time => 'Tijd';

  @override
  String get moves => 'Zetten';

  @override
  String get levelLabel => 'Level';

  @override
  String get hints => 'Hints';

  @override
  String get winTitle => 'Puzzel opgelost';

  @override
  String get nextLevel => 'Volgend level';

  @override
  String get mainMenu => 'Hoofdmenu';

  @override
  String get hint => 'Hint';

  @override
  String get hintTitle => 'Hint';

  @override
  String get hintMistakeTitle => 'Er zit een fout in';

  @override
  String get applyHint => 'Plaatsen';

  @override
  String get clearCell => 'Wissen';

  @override
  String get close => 'Sluiten';

  @override
  String get undo => 'Ongedaan';

  @override
  String get restart => 'Opnieuw';

  @override
  String get rewind => 'Foutloos';

  @override
  String get dust => 'Sterrenstof';

  @override
  String get token => 'Tegoed';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Winkel';

  @override
  String get shopThemes => 'Thema\'s';

  @override
  String get shopStars => 'Sterren';

  @override
  String get shopMoons => 'Manen';

  @override
  String get shopColors => 'Kleuren';

  @override
  String get helpers => 'Hulpjes';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Hint',
      'undo': 'Ongedaan',
      'other': 'Foutloos',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Toont de volgende stap en waarom; zit er een fout op het bord, dan eerst die.',
      'undo': 'Maakt je laatste zet ongedaan.',
      'other': 'Zet het bord terug naar de laatste keer dat het helemaal goed was en maakt de zetten daarna ongedaan.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'In bezit: $n';
  }

  @override
  String get all => 'Alles';

  @override
  String get confirmPurchase => 'Aankoop';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Kopen · $count × $name · $price stof';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name voor $price sterrenstof. Bevestigen?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name toegevoegd.';
  }

  @override
  String get colorFor => 'Kleur:';

  @override
  String get forStars => 'Sterren';

  @override
  String get forMoons => 'Manen';

  @override
  String get usedOnStars => 'bij sterren';

  @override
  String get usedOnMoons => 'bij manen';

  @override
  String usedOn(String where) {
    return 'Gebruikt $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'manen',
      'other': 'sterren',
    });
    return 'Deze kleur wordt gebruikt bij de $_temp0. Sterren en manen kunnen niet dezelfde kleur hebben.';
  }

  @override
  String get inventory => 'Inventaris';

  @override
  String get inUse => 'In gebruik';

  @override
  String get owned => 'In bezit';

  @override
  String get use => 'Gebruiken';

  @override
  String buyFor(int price) {
    return 'Kopen · $price sterrenstof';
  }

  @override
  String get bought => 'Gekocht en in gebruik.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Uiterlijk: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Nacht',
      'sunset': 'Zonsondergang',
      'ocean': 'Oceaan',
      'forest': 'Bos',
      'lavender': 'Lavendel',
      'aurora': 'Noorderlicht',
      'desert': 'Woestijn',
      'glacier': 'Gletsjer',
      'nebula': 'Melkweg',
      'coral': 'Rif',
      'midnight': 'Middernacht',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Zon',
      'nova': 'Fonkeling',
      'polar': 'Poolster',
      'vega': 'Wega',
      'halo': 'Halo',
      'aurora': 'Dageraad',
      'comet': 'Komeet',
      'zenith': 'Zenit',
      'ember': 'Gloed',
      'astra': 'Astra',
      'lyra': 'Lier',
      'sirius': 'Sirius',
      'dawn': 'Ochtendrood',
      'pulse': 'Pols',
      'prism': 'Prisma',
      'cosmos': 'Kosmos',
      'flare': 'Vlam',
      'arctic': 'Vorst',
      'lotus': 'Lotus',
      'ion': 'Ion',
      'crown': 'Kroon',
      'echo': 'Echo',
      'orbit': 'Baan',
      'radiant': 'Straling',
      'solstice': 'Zonnewende',
      'mirage': 'Luchtspiegeling',
      'nebula': 'Nevel',
      'photon': 'Foton',
      'celeste': 'Hemel',
      'equinox': 'Equinox',
      'lumen': 'Licht',
      'quasar': 'Quasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sikkel',
      'dusk': 'Schemer',
      'eclipse': 'Verduistering',
      'tide': 'Getij',
      'selene': 'Volle maan',
      'noctis': 'Duisternis',
      'crescent': 'Krater',
      'velvet': 'Fluweel',
      'indigo': 'Nachtblauw',
      'twilight': 'Avond',
      'dream': 'Droom',
      'misty': 'Nevelig',
      'opal': 'Opaal',
      'bluehour': 'Blauw uur',
      'iris': 'Iris',
      'astral': 'Sterrenhemel',
      'rosemoon': 'Rozenmaan',
      'coral': 'Koraal',
      'blush': 'Blos',
      'amethyst': 'Amethist',
      'lavender': 'Marmer',
      'marine': 'Zee',
      'lagoon': 'Inham',
      'mint': 'Bries',
      'jade': 'Jade',
      'pearl': 'Parel',
      'frost': 'Rijp',
      'silver': 'Zilver',
      'cloud': 'Katoen',
      'moonstone': 'Maansteen',
      'horizon': 'Horizon',
      'aether': 'Ether',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Goud',
      'cb692f6': 'Paars',
      'cfde047': 'Citroen',
      'cfbbf24': 'Zonnebloem',
      'cf59e0b': 'Amber',
      'cd97706': 'Honing',
      'cfdba74': 'Perzik',
      'cfb923c': 'Mandarijn',
      'cf97316': 'Oranje',
      'cff8a5b': 'Zalm',
      'cfb7185': 'Roos',
      'cfda4af': 'Poederroze',
      'cf472b6': 'Roze',
      'cf0abfc': 'Orchidee',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Lila',
      'cc084fc': 'Amethist',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Druif',
      'ca5b4fc': 'Wolk',
      'c818cf8': 'Maagdenpalm',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'IJsblauw',
      'c60a5fa': 'Hemelsblauw',
      'c38bdf8': 'Zee',
      'c0ea5e9': 'Saffier',
      'c67e8f9': 'Aquamarijn',
      'c22d3ee': 'Turkoois',
      'c5eead4': 'Watergroen',
      'c2dd4bf': 'Lagune',
      'c14b8a6': 'Petrol',
      'c6ee7b7': 'Munt',
      'c86efac': 'Scheut',
      'ca3e635': 'Limoen',
      'cbef264': 'Pistache',
      'cd9f99d': 'Theegroen',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x sterrenstof · Advertentie kijken';

  @override
  String dustAdOffer(int dust) {
    return 'Advertentie kijken +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Je hebt +$dust sterrenstof verdiend.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Beloning verdubbeld: +$dust sterrenstof.';
  }

  @override
  String get adUnavailable =>
      'De advertentie kon nu niet laden. Probeer het straks opnieuw.';

  @override
  String get privacyOptions => 'Privacyopties';

  @override
  String get notEnoughDust =>
      'Je hebt niet genoeg sterrenstof. Los levels op om meer te verdienen.';

  @override
  String get noMistakes => 'Geen fouten, je bord is op de goede weg.';

  @override
  String get alreadyChecked =>
      'Dit bord heb je al gecontroleerd. Doe eerst een nieuwe zet.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust sterrenstof · Hints: $hintTokens · Ongedaan: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Hints +$hints, Ongedaan +$undos';
  }

  @override
  String get settings => 'Instellingen';

  @override
  String get sfxVolume => 'Geluidseffecten';

  @override
  String get darkTheme => 'Donker thema';

  @override
  String get vibration => 'Trillen';

  @override
  String get language => 'Taal';

  @override
  String get languageSoon => 'Binnenkort';

  @override
  String get backToMenu => 'Terug naar hoofdmenu';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versie $version';
  }

  @override
  String get tutorial => 'Uitleg';

  @override
  String get openTutorial => 'Uitleg openen';

  @override
  String get skip => 'Overslaan';

  @override
  String get start => 'Beginnen';

  @override
  String get tutorialWrong => 'Nog niet, tik nog een keer.';

  @override
  String get tutorialWell => 'Top!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tik om te plaatsen',
      'pair': 'Hooguit twee naast elkaar',
      'lineFull': 'Half sterren, half manen',
      'constraint': 'De tekens = en ×',
      'other': 'Je bent er klaar voor!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Elke tik op een vakje verandert het: leeg → ster → maan. Zet een ster in het oplichtende vakje.',
      'pair': 'In een rij of kolom mogen geen drie gelijke symbolen naast elkaar staan. Zit je vast, dan helpt Hint: druk hieronder op Hint.',
      'lineFull': 'Elke rij en kolom heeft 3 sterren en 3 manen. In deze rij is per ongeluk een vierde maan gezet. Ongedaan maakt je laatste zet ongedaan: druk op Ongedaan.',
      'constraint': 'Vakjes verbonden met = zijn gelijk, met × verschillend. In je laatste twee zetten zit een fout. Foutloos zet het bord terug naar de laatste keer dat het helemaal goed was: druk op Foutloos.',
      'other': 'Elke puzzel is zonder gokken op te lossen, alleen met logica. Hint, Ongedaan en Foutloos staan in elk level voor je klaar. Veel plezier!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Hint toont de volgende stap en waarom: naast de twee gemarkeerde manen mag geen derde maan. Zet een ster in het oplichtende vakje.',
      'lineFull': 'De maan is ongedaan gemaakt. De rij heeft al 3 manen; wat hoort er in het laatste vakje?',
      'constraint': 'De foute zetten zijn ongedaan gemaakt. Het buurvakje is een maan en er staat een = tussen; wat hoort er in het oplichtende vakje?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Hulpjes en beloningen';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'In elk level heb je gratis: hints $hints, ongedaan $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Elke $every levels krijg je bij de eerste oplossing hints +$hints en ongedaan +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Zijn je gratis hulpjes en je tegoed op, dan kosten hulpjes sterrenstof: hint $hint, ongedaan $undo, Foutloos $rewind. Je kunt ze ook vooraf kopen in het tabblad Hulpjes van de winkel.';
  }

  @override
  String get helperRuleCheck =>
      'Foutloos controleert hetzelfde bord niet twee keer; doe een nieuwe zet voor je het weer gebruikt.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Een nieuw level voor het eerst oplossen levert $reward sterrenstof op, en +$bonus extra zonder hints. Uitdagingen leveren $multiplier keer zoveel op.';
  }

  @override
  String get statsTitle => 'Statistieken';

  @override
  String get statSolved => 'Opgelost';

  @override
  String get statBest => 'Beste tijd';

  @override
  String get statAverage => 'Gemiddeld';

  @override
  String get statNoHints => 'Opgelost zonder hints';

  @override
  String get statLevel => 'Huidig level';

  @override
  String get statTotal => 'Totale tijd';

  @override
  String get statHintsUsed => 'Gebruikte hints';

  @override
  String get statFewestMoves => 'Minste zetten';

  @override
  String get statAverageMoves => 'Gemiddeld aantal zetten';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Nieuw record!';

  @override
  String get record => 'Record';

  @override
  String get statsEmpty =>
      'Nog geen opgeloste levels. Je statistieken verschijnen hier zodra je het eerste level af hebt.';

  @override
  String get rule1 =>
      'Zet in elk vakje een ster of een maan. Elke tik verandert het: leeg → ster → maan → leeg.';

  @override
  String get rule2 =>
      'In een rij of kolom mogen hooguit twee gelijke symbolen naast elkaar staan.';

  @override
  String get rule3 => 'Elke rij en kolom heeft 3 sterren en 3 manen.';

  @override
  String get rule4 =>
      'Vakjes verbonden met = moeten gelijk zijn, met × verschillend.';

  @override
  String get rule5 =>
      'Elke puzzel is zonder gokken op te lossen, alleen met logica. Zit je vast, dan laat Hint de volgende stap zien en waarom.';

  @override
  String get hintThreeInARow =>
      'Drie gelijke symbolen mogen niet naast elkaar staan. Verander een van de gemarkeerde vakjes.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rij',
      'other': 'kolom',
    });
    return 'Elke rij en kolom moet 3 sterren en 3 manen hebben. De gemarkeerde $_temp0 heeft te veel van dit symbool.';
  }

  @override
  String get hintSameBroken =>
      'Vakjes verbonden met = moeten hetzelfde symbool hebben.';

  @override
  String get hintDifferentBroken =>
      'Vakjes verbonden met × moeten verschillende symbolen hebben.';

  @override
  String get hintWrongCell =>
      'Het gemarkeerde vakje is fout. Er wordt nu geen regel gebroken, maar met dit symbool is de puzzel niet op te lossen. Wis het vakje.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    return 'Het gemarkeerde vakje moet een $_temp0 zijn.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'sterren',
      'other': 'manen',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'sterren',
      'other': 'manen',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    return 'Er staan twee $_temp0 naast elkaar. Drie $_temp1 op een rij mag niet, dus het gemarkeerde vakje moet een $_temp2 zijn.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'sterren',
      'other': 'manen',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ster',
      'other': 'maan',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'sterren',
      'other': 'manen',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    return 'Tussen twee $_temp0 zit precies één leeg vakje. Een $_temp1 daar geeft drie $_temp2 op een rij, dus het gemarkeerde vakje moet een $_temp3 zijn.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    return 'Het teken = betekent dat beide vakjes gelijk zijn. Het buurvakje is een $_temp0, dus het gemarkeerde vakje moet ook een $_temp1 zijn.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ster',
      'other': 'maan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    return 'Het teken × betekent dat de twee vakjes verschillend zijn. Het buurvakje is een $_temp0, dus het gemarkeerde vakje moet een $_temp1 zijn.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rij',
      'other': 'kolom',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'sterren',
      'other': 'manen',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'sterren',
      'other': 'manen',
    });
    return 'Deze $_temp0 heeft al 3 $_temp1. De overige vakjes moeten $_temp2 zijn.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rij',
      'other': 'kolom',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'rij',
      'other': 'kolom',
    });
    return 'Elke manier om deze $_temp0 volgens de regels te vullen, zet een $_temp1 in het gemarkeerde vakje. Bekijk de lege vakjes en tekens van de $_temp2 samen.';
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
