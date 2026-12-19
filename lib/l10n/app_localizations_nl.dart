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
  String get daily => 'Dagpuzzel';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Dagpuzzel · $difficulty';
  }

  @override
  String get continueDaily => 'Verder met dagpuzzel';

  @override
  String todaysRanking(int rank) {
    return 'Ranglijst van vandaag · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Nieuwe puzzel over $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours u $minutes min';
  }

  @override
  String get difficultyEasy => 'Makkelijk';

  @override
  String get difficultyMedium => 'Gemiddeld';

  @override
  String get difficultyHard => 'Moeilijk';

  @override
  String get dailyLabel => 'Dagelijks';

  @override
  String get dailyStartBody =>
      'Alleen je eerste poging telt. De klok stopt zolang je niet in de puzzel bent.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Hulpjes in deze puzzel: Hint ×$hints, Ongedaan ×$undos. Geen Foutloos.';
  }

  @override
  String get dailyStart => 'Beginnen';

  @override
  String get dailyOfflineTitle => 'Geen internet';

  @override
  String get dailyOfflineBody =>
      'Voor de dagpuzzel heb je internet nodig. Probeer het opnieuw zodra je online bent.';

  @override
  String get dailyNotReady =>
      'De puzzel van vandaag is nog niet klaar. Probeer het straks opnieuw.';

  @override
  String get dailyClosed =>
      'De puzzel van deze dag is gesloten. De volgende begint om 00:00 UTC.';

  @override
  String get dailyFailed => 'Er ging iets mis. Probeer het straks opnieuw.';

  @override
  String get dailyHelperUsedUp =>
      'Dit hulpje is op voor de puzzel van vandaag.';

  @override
  String get profileNameTitle => 'Profielnaam';

  @override
  String profileNameBody(int min, int max) {
    return 'Anderen zien deze naam in de ranglijst. $min–$max letters of cijfers, met één spatie tussen woorden.';
  }

  @override
  String get profileNameHint => 'Je naam';

  @override
  String get profileNameInvalid => 'Deze naam voldoet niet aan de regels.';

  @override
  String get save => 'Opslaan';

  @override
  String get dailySending => 'Je resultaat wordt verstuurd…';

  @override
  String get dailySendFailed =>
      'Je resultaat kon niet worden verstuurd. Het wordt verstuurd zodra je online bent.';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Je plaats: $rank van $players';
  }

  @override
  String get leaderboard => 'Ranglijst';

  @override
  String get leaderboardToday => 'Vandaag';

  @override
  String get leaderboardYesterday => 'Gisteren';

  @override
  String get leaderboardNote => 'De dag wisselt om 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Nog niemand heeft hem opgelost.';

  @override
  String get leaderboardNotPlayed =>
      'Je hebt de puzzel van deze dag niet opgelost.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Prijzen voor de top 3: $first / $second / $third sterrenstof';
  }

  @override
  String get streakTitle => 'Dagreeks';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Bevriezers: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Los elke dag de dagpuzzel op om je reeks te laten groeien. Een bevriezer redt een gemiste dag, maar telt niet mee voor de reeks. Elke $week dagen krijg je +$bonus sterrenstof.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Los nog $solves dagpuzzels op om een bevriezer te verdienen.';
  }

  @override
  String get streakFreezeFull =>
      'Je bevriezers zijn vol. Zodra je er een gebruikt, begint er een nieuwe op te bouwen.';

  @override
  String get prizeTitle => 'Gefeliciteerd!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Je werd #$rank in de dagpuzzel van gisteren! +$dust sterrenstof';
  }

  @override
  String get freezeName => 'Reeksbevriezer';

  @override
  String freezeInfo(int max) {
    return 'Houdt je dagreeks vast als je een dag mist. Je kunt er maximaal $max hebben.';
  }

  @override
  String get freezeBuy => 'Kopen';

  @override
  String freezeConfirm(int price) {
    return '1 reeksbevriezer kopen voor $price sterrenstof?';
  }

  @override
  String get freezeBought => 'Reeksbevriezer gekocht.';

  @override
  String get profileName => 'Profielnaam';

  @override
  String get change => 'Wijzigen';

  @override
  String freezeFull(int max) {
    return 'Je kunt maximaal $max bevriezers hebben.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Koppelen';

  @override
  String get linkedGooglePlay => 'Gekoppeld';

  @override
  String get linkedGooglePlayDone =>
      'Je profiel is gekoppeld aan Google Play. Koppel het ook op een nieuwe telefoon en je naam, reeks en voortgang gaan mee.';

  @override
  String get linkedGooglePlaySwitched =>
      'Overgeschakeld naar het profiel van dit Google Play-account.';

  @override
  String get linkFailed =>
      'Koppelen met Google Play is mislukt. Probeer het opnieuw.';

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
  String get unlinkTitle => 'Google Play ontkoppelen?';

  @override
  String get unlinkBody =>
      'Je voortgang blijft op deze telefoon; je cloudopslag, naam en reeks blijven bij het Google Play-account. Wil je van account wisselen, verander dan eerst het account in de Play Games-app en tik hier daarna opnieuw op Koppelen.';

  @override
  String get unlink => 'Ontkoppelen';

  @override
  String get unlinkDone => 'Google Play is ontkoppeld.';

  @override
  String get adFreeActive => 'Reclamevrij';

  @override
  String get redeemCode => 'Code inwisselen';

  @override
  String get redeemCodeBody =>
      'Typ de code die je hebt gekregen. Elke code werkt één keer per account.';

  @override
  String get redeem => 'Inwisselen';

  @override
  String get codeInvalid => 'Deze code is ongeldig. Controleer de letters.';

  @override
  String get codeAlreadyUsed => 'Je hebt deze code al gebruikt.';

  @override
  String get codeUsedUp => 'Deze code is opgebruikt.';

  @override
  String get codeExpired => 'Deze code is verlopen.';

  @override
  String get codeOffline =>
      'Voor het inwisselen van een code heb je internet nodig.';

  @override
  String get codeRedeemed => 'Code ingewisseld';

  @override
  String codeRewardDust(int dust) {
    return '+$dust sterrenstof';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reclame verwijderd';

  @override
  String codeRewardItem(String name) {
    return 'Nieuw: $name';
  }

  @override
  String get codeRewardNothingNew => 'Je hebt alles wat deze code geeft al.';

  @override
  String get codeAdFreeLinkTip =>
      'Koppel Google Play (Instellingen) en reclamevrij spelen gaat mee naar een nieuwe telefoon.';

  @override
  String get shopDust => 'Stof';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString sterrenstof';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% extra';
  }

  @override
  String get removeAds => 'Reclame verwijderen';

  @override
  String get removeAdsBody =>
      'Geen reclame meer tussen levels. Blijft bij je Google-account, ook op een nieuwe telefoon.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString sterrenstof toegevoegd.';
  }

  @override
  String get storePending =>
      'Betaling in behandeling. Het wordt toegevoegd zodra die rond is.';

  @override
  String get storeFailed => 'De aankoop is niet gelukt. Probeer het opnieuw.';

  @override
  String get storeUnavailable =>
      'Aankopen zijn nu niet beschikbaar. Zorg dat de Google Play Store geïnstalleerd en bijgewerkt is.';

  @override
  String get dailyReminder => 'Dagelijkse herinnering';

  @override
  String get reminderTitle => 'Er staat een nieuwe dagpuzzel klaar';

  @override
  String get reminderBody => 'De puzzel van vandaag wacht op je.';

  @override
  String reminderBodyStreak(int count) {
    return 'Houd je reeks van $count dagen vol!';
  }

  @override
  String get reminderAskTitle => 'Morgen een herinnering?';

  @override
  String get reminderAskBody =>
      'We kunnen een melding sturen als de volgende dagpuzzel klaar is. Je kunt het altijd uitzetten in Instellingen.';

  @override
  String get reminderAskYes => 'Ja, herinner me';

  @override
  String get reminderAskNo => 'Niet nu';

  @override
  String get reminderDenied =>
      'Meldingen staan uit voor deze app. Je kunt ze toestaan in de instellingen van je telefoon.';

  @override
  String get cloudSaveTitle => 'Cloudopslag gevonden';

  @override
  String get cloudSaveBody =>
      'Dit Google Play-account heeft andere voortgang opgeslagen. Welke wil je houden? De andere wordt vervangen.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: level $level · $dust sterrenstof';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Deze telefoon: level $level · $dust sterrenstof';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'Deze telefoon';

  @override
  String cloudSaveRestored(int level) {
    return 'Cloudopslag geladen: level $level.';
  }

  @override
  String get deleteAccount => 'Mijn account verwijderen';

  @override
  String get deleteAccountTitle => 'Je account verwijderen?';

  @override
  String get deleteAccountBody =>
      'Je profielnaam, reeks, cloudopslag en regels in de ranglijst worden verwijderd. Je levelvoortgang en sterrenstof blijven op deze telefoon. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get deleteAccountDone => 'Je account is verwijderd.';

  @override
  String get delete => 'Verwijderen';

  @override
  String dailyServerError(String code) {
    return 'Er ging iets mis op de server ($code). Probeer het straks opnieuw.';
  }
}
