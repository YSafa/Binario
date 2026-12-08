// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Afrikaans (`af`).
class AppLocalizationsAf extends AppLocalizations {
  AppLocalizationsAf([String locale = 'af']) : super(locale);

  @override
  String get subtitle => '\'n Logikaraaisel met sterre en mane';

  @override
  String get play => 'Speel';

  @override
  String get continueGame => 'Gaan voort';

  @override
  String get howToPlay => 'Hoe om te speel';

  @override
  String get ok => 'Goed';

  @override
  String get back => 'Terug';

  @override
  String level(int n) {
    return 'Vlak $n';
  }

  @override
  String playLevel(int n) {
    return 'Speel · Vlak $n';
  }

  @override
  String continueLevel(int n) {
    return 'Gaan voort · Vlak $n';
  }

  @override
  String get levels => 'Vlakke';

  @override
  String get levelNotSolved => 'Nog nie opgelos nie';

  @override
  String get levelNoRecord =>
      'Hierdie vlak het nog geen rekord nie. Los dit weer op om een hier te sien.';

  @override
  String get recordTime => 'Beste tyd';

  @override
  String get recordMoves => 'Minste skuiwe';

  @override
  String get recordNoHints => 'Sonder wenke';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get cancel => 'Kanselleer';

  @override
  String get abandonTitle => 'Onvoltooide vlak';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Vlak $unfinished is nie klaar nie. Wil jy dit los en vlak $next oopmaak? Die vordering in die onvoltooide vlak gaan verlore.';
  }

  @override
  String get challenge => 'Uitdaging ✦';

  @override
  String get challengeBody =>
      'Hierdie vlak verg \'n bietjie meer denkwerk: jy moet dalk \'n hele ry of kolom gelyk bekyk.';

  @override
  String get time => 'Tyd';

  @override
  String get moves => 'Skuiwe';

  @override
  String get levelLabel => 'Vlak';

  @override
  String get hints => 'Wenke';

  @override
  String get winTitle => 'Raaisel opgelos';

  @override
  String get nextLevel => 'Volgende vlak';

  @override
  String get mainMenu => 'Hoofkieslys';

  @override
  String get hint => 'Wenk';

  @override
  String get hintTitle => 'Wenk';

  @override
  String get hintMistakeTitle => 'Daar is \'n fout';

  @override
  String get applyHint => 'Plaas';

  @override
  String get clearCell => 'Maak skoon';

  @override
  String get close => 'Maak toe';

  @override
  String get undo => 'Ontdoen';

  @override
  String get restart => 'Begin oor';

  @override
  String get rewind => 'Foutloos';

  @override
  String get dust => 'Sterrestof';

  @override
  String get token => 'Munt';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Winkel';

  @override
  String get shopThemes => 'Temas';

  @override
  String get shopStars => 'Sterre';

  @override
  String get shopMoons => 'Mane';

  @override
  String get shopColors => 'Kleure';

  @override
  String get helpers => 'Hulpmiddels';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Wenk',
      'undo': 'Ontdoen',
      'other': 'Foutloos',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Wys die volgende stap en hoekom; as die bord \'n fout het, eers dit.',
      'undo': 'Ontdoen jou laaste skuif.',
      'other': 'Sit die bord terug na die laaste keer dat dit heeltemal reg was en ontdoen die skuiwe daarna.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Jy het: $n';
  }

  @override
  String get all => 'Alles';

  @override
  String get confirmPurchase => 'Aankoop';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Koop · $count × $name · $price stof';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name vir $price sterrestof. Bevestig?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name bygevoeg.';
  }

  @override
  String get colorFor => 'Kleur:';

  @override
  String get forStars => 'Sterre';

  @override
  String get forMoons => 'Mane';

  @override
  String get usedOnStars => 'by sterre';

  @override
  String get usedOnMoons => 'by mane';

  @override
  String usedOn(String where) {
    return 'In gebruik $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'mane',
      'other': 'sterre',
    });
    return 'Hierdie kleur word by die $_temp0 gebruik. Sterre en mane kan nie dieselfde kleur hê nie.';
  }

  @override
  String get inventory => 'Voorraad';

  @override
  String get inUse => 'In gebruik';

  @override
  String get owned => 'Joune';

  @override
  String get use => 'Gebruik';

  @override
  String buyFor(int price) {
    return 'Koop · $price sterrestof';
  }

  @override
  String get bought => 'Gekoop en in gebruik.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Voorkoms: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Nag',
      'sunset': 'Sonsondergang',
      'ocean': 'Oseaan',
      'forest': 'Woud',
      'lavender': 'Laventel',
      'aurora': 'Noorderlig',
      'desert': 'Woestyn',
      'glacier': 'Gletser',
      'nebula': 'Sterrestelsel',
      'coral': 'Rif',
      'midnight': 'Middernag',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Son',
      'nova': 'Vonkel',
      'polar': 'Poolster',
      'vega': 'Wega',
      'halo': 'Stralekrans',
      'aurora': 'Daeraad',
      'comet': 'Komeet',
      'zenith': 'Senit',
      'ember': 'Gloed',
      'astra': 'Astra',
      'lyra': 'Lier',
      'sirius': 'Sirius',
      'dawn': 'Dagbreek',
      'pulse': 'Polsslag',
      'prism': 'Prisma',
      'cosmos': 'Kosmos',
      'flare': 'Vlam',
      'arctic': 'Ryp',
      'lotus': 'Lotus',
      'ion': 'Ioon',
      'crown': 'Kroon',
      'echo': 'Eggo',
      'orbit': 'Wentelbaan',
      'radiant': 'Glans',
      'solstice': 'Sonstilstand',
      'mirage': 'Lugspieëling',
      'nebula': 'Newel',
      'photon': 'Foton',
      'celeste': 'Hemel',
      'equinox': 'Nagewening',
      'lumen': 'Lig',
      'quasar': 'Kwasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sekel',
      'dusk': 'Skemer',
      'eclipse': 'Verduistering',
      'tide': 'Gety',
      'selene': 'Volmaan',
      'noctis': 'Duisternis',
      'crescent': 'Krater',
      'velvet': 'Fluweel',
      'indigo': 'Nagblou',
      'twilight': 'Aand',
      'dream': 'Droom',
      'misty': 'Mistig',
      'opal': 'Opaal',
      'bluehour': 'Blou uur',
      'iris': 'Iris',
      'astral': 'Sterreryk',
      'rosemoon': 'Roosmaan',
      'coral': 'Koraal',
      'blush': 'Blos',
      'amethyst': 'Ametis',
      'lavender': 'Marmer',
      'marine': 'See',
      'lagoon': 'Baai',
      'mint': 'Bries',
      'jade': 'Jade',
      'pearl': 'Pêrel',
      'frost': 'Rypkors',
      'silver': 'Silwer',
      'cloud': 'Katoen',
      'moonstone': 'Maansteen',
      'horizon': 'Horison',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Goud',
      'cb692f6': 'Pers',
      'cfde047': 'Suurlemoen',
      'cfbbf24': 'Sonneblom',
      'cf59e0b': 'Amber',
      'cd97706': 'Heuning',
      'cfdba74': 'Perske',
      'cfb923c': 'Nartjie',
      'cf97316': 'Oranje',
      'cff8a5b': 'Salm',
      'cfb7185': 'Roos',
      'cfda4af': 'Poeierpienk',
      'cf472b6': 'Pienk',
      'cf0abfc': 'Orgidee',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Sering',
      'cc084fc': 'Ametis',
      'ca78bfa': 'Viooltjie',
      'c8b5cf6': 'Druif',
      'ca5b4fc': 'Wolk',
      'c818cf8': 'Maagdepalm',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Ysblou',
      'c60a5fa': 'Hemelsblou',
      'c38bdf8': 'See',
      'c0ea5e9': 'Saffier',
      'c67e8f9': 'Akwamaryn',
      'c22d3ee': 'Turkoois',
      'c5eead4': 'Watergroen',
      'c2dd4bf': 'Strandmeer',
      'c14b8a6': 'Blougroen',
      'c6ee7b7': 'Kruisement',
      'c86efac': 'Spruit',
      'ca3e635': 'Lemmetjie',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Teegroen',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x sterrestof · Kyk \'n advertensie';

  @override
  String dustAdOffer(int dust) {
    return 'Kyk \'n advertensie +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Jy het +$dust sterrestof gekry.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Beloning verdubbel: +$dust sterrestof.';
  }

  @override
  String get adUnavailable =>
      'Die advertensie kon nie nou laai nie. Probeer weer oor \'n rukkie.';

  @override
  String get privacyOptions => 'Privaatheidsopsies';

  @override
  String get notEnoughDust =>
      'Jy het nie genoeg sterrestof nie. Los vlakke op om meer te kry.';

  @override
  String get noMistakes => 'Geen foute nie, jou bord is op die regte pad.';

  @override
  String get alreadyChecked =>
      'Jy het hierdie bord al nagegaan. Maak eers \'n nuwe skuif.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust sterrestof · Wenke: $hintTokens · Ontdoen: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Wenke +$hints, Ontdoen +$undos';
  }

  @override
  String get settings => 'Instellings';

  @override
  String get sfxVolume => 'Klankeffekte';

  @override
  String get darkTheme => 'Donker tema';

  @override
  String get vibration => 'Vibrasie';

  @override
  String get language => 'Taal';

  @override
  String get languageSoon => 'Binnekort';

  @override
  String get backToMenu => 'Terug na hoofkieslys';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Weergawe $version';
  }

  @override
  String get tutorial => 'Inleiding';

  @override
  String get openTutorial => 'Maak inleiding oop';

  @override
  String get skip => 'Slaan oor';

  @override
  String get start => 'Begin';

  @override
  String get tutorialWrong => 'Nog nie, tik nog een keer.';

  @override
  String get tutorialWell => 'Uitstekend!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tik om te plaas',
      'pair': 'Hoogstens twee langs mekaar',
      'lineFull': 'Half sterre, half mane',
      'constraint': 'Die tekens = en ×',
      'other': 'Jy is gereed!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Elke tik op \'n blokkie verander dit: leeg → ster → maan. Sit \'n ster in die blokkie wat gloei.',
      'pair': 'In \'n ry of kolom mag drie dieselfde simbole nie langs mekaar wees nie. As jy vasval, help Wenk: druk die Wenk-knoppie hieronder.',
      'lineFull': 'Elke ry en kolom het 3 sterre en 3 mane. \'n Vierde maan is per ongeluk in hierdie ry geplaas. Ontdoen ontdoen jou laaste skuif: druk die Ontdoen-knoppie.',
      'constraint': 'Blokkies verbind met = is dieselfde, met × verskillend. Jou laaste twee skuiwe bevat \'n fout. Foutloos sit die bord terug na die laaste keer dat dit heeltemal reg was: druk die Foutloos-knoppie.',
      'other': 'Elke raaisel word net met logika opgelos, sonder om te raai. Wenk, Ontdoen en Foutloos is by jou in elke vlak. Geniet dit!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Wenk wys die volgende stap en hoekom: \'n derde maan kan nie langs die twee gemerkte mane wees nie. Sit \'n ster in die blokkie wat gloei.',
      'lineFull': 'Die maan is ontdoen. Die ry het reeds 3 mane; wat kom in die laaste blokkie?',
      'constraint': 'Die verkeerde skuiwe is ontdoen. Die buurblokkie is \'n maan en daar is \'n = tussen hulle; wat kom in die blokkie wat gloei?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Hulpmiddels en belonings';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'In elke vlak het jy gratis: wenke $hints, ontdoen $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Elke $every vlakke gee die eerste oplossing wenke +$hints en ontdoen +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Wanneer die gratis gebruike en munte op is, kos hulpmiddels sterrestof: wenk $hint, ontdoen $undo, Foutloos $rewind. Jy kan hulle ook vooraf koop onder die Hulpmiddels-oortjie in die winkel.';
  }

  @override
  String get helperRuleCheck =>
      'Foutloos gaan nie dieselfde bord twee keer na nie; maak \'n nuwe skuif voor jy dit weer gebruik.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Om \'n nuwe vlak vir die eerste keer op te los gee $reward sterrestof, en +$bonus meer sonder wenke. Uitdagings gee $multiplier keer soveel.';
  }

  @override
  String get statsTitle => 'Statistiek';

  @override
  String get statSolved => 'Opgelos';

  @override
  String get statBest => 'Beste tyd';

  @override
  String get statAverage => 'Gemiddeld';

  @override
  String get statNoHints => 'Opgelos sonder wenke';

  @override
  String get statLevel => 'Huidige vlak';

  @override
  String get statTotal => 'Totale tyd';

  @override
  String get statHintsUsed => 'Wenke gebruik';

  @override
  String get statFewestMoves => 'Minste skuiwe';

  @override
  String get statAverageMoves => 'Skuiwe gemiddeld';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (V$level)';
  }

  @override
  String get newRecord => 'Nuwe rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Nog geen vlakke opgelos nie. Jou statistiek sal hier verskyn na die eerste vlak.';

  @override
  String get rule1 =>
      'Sit \'n ster of \'n maan in elke blokkie. Elke tik verander dit: leeg → ster → maan → leeg.';

  @override
  String get rule2 =>
      'In \'n ry of kolom mag hoogstens twee dieselfde simbole langs mekaar wees.';

  @override
  String get rule3 => 'Elke ry en kolom het 3 sterre en 3 mane.';

  @override
  String get rule4 =>
      'Blokkies verbind met = moet dieselfde wees, met × verskillend.';

  @override
  String get rule5 =>
      'Elke raaisel kan net met logika opgelos word, sonder om te raai. As jy vasval, wys Wenk die volgende stap en hoekom.';

  @override
  String get hintThreeInARow =>
      'Drie dieselfde simbole mag nie langs mekaar wees nie. Verander een van die gemerkte blokkies.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ry',
      'other': 'kolom',
    });
    return 'Elke ry en kolom moet 3 sterre en 3 mane hê. Die gemerkte $_temp0 het te veel van hierdie simbool.';
  }

  @override
  String get hintSameBroken =>
      'Blokkies verbind met = moet dieselfde simbool hê.';

  @override
  String get hintDifferentBroken =>
      'Blokkies verbind met × moet verskillende simbole hê.';

  @override
  String get hintWrongCell =>
      'Die gemerkte blokkie is verkeerd. Geen reël word nou gebreek nie, maar met hierdie simbool kan die raaisel nie opgelos word nie. Maak die blokkie skoon.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    return 'Die gemerkte blokkie moet \'n $_temp0 wees.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'sterre',
      'other': 'mane',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'sterre',
      'other': 'mane',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    return 'Daar is twee $_temp0 langs mekaar. Drie $_temp1 in \'n ry mag nie, so die gemerkte blokkie moet \'n $_temp2 wees.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'sterre',
      'other': 'mane',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'Ster',
      'other': 'Maan',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    return 'Daar is net een gaping tussen twee $_temp0. \'n $_temp1 daar sou drie in \'n ry maak, so die gemerkte blokkie moet \'n $_temp2 wees.';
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
    return 'Die teken = beteken albei blokkies is dieselfde. Die buurblokkie is \'n $_temp0, so die gemerkte blokkie moet ook \'n $_temp1 wees.';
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
    return 'Die teken × beteken die twee blokkies is verskillend. Die buurblokkie is \'n $_temp0, so die gemerkte blokkie moet \'n $_temp1 wees.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ry',
      'other': 'kolom',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'sterre',
      'other': 'mane',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'sterre',
      'other': 'mane',
    });
    return 'Hierdie $_temp0 het reeds 3 $_temp1. Die oorblywende blokkies moet $_temp2 wees.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ry',
      'other': 'kolom',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ster',
      'other': 'maan',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'ry',
      'other': 'kolom',
    });
    return 'Elke manier om hierdie $_temp0 volgens die reëls te vul, sit \'n $_temp1 in die gemerkte blokkie. Dink saam oor die gapings en tekens in die $_temp2.';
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
