// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get subtitle => 'Ein Logikrätsel mit Sternen und Monden';

  @override
  String get play => 'Spielen';

  @override
  String get continueGame => 'Weiter';

  @override
  String get howToPlay => 'Spielanleitung';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Zurück';

  @override
  String level(int n) {
    return 'Level $n';
  }

  @override
  String playLevel(int n) {
    return 'Spielen · Level $n';
  }

  @override
  String continueLevel(int n) {
    return 'Weiter · Level $n';
  }

  @override
  String get levels => 'Level';

  @override
  String get levelNotSolved => 'Noch nicht gelöst';

  @override
  String get levelNoRecord =>
      'Für dieses Level gibt es noch keinen Rekord. Löse es noch einmal, dann erscheint er hier.';

  @override
  String get recordTime => 'Bestzeit';

  @override
  String get recordMoves => 'Wenigste Züge';

  @override
  String get recordNoHints => 'Ohne Tipps';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get abandonTitle => 'Angefangenes Level';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Level $unfinished ist noch nicht fertig. Willst du es verlassen und Level $next öffnen? Der Fortschritt im angefangenen Level geht verloren.';
  }

  @override
  String get challenge => 'Herausforderung ✦';

  @override
  String get challengeBody =>
      'Dieses Level verlangt etwas mehr Nachdenken: Vielleicht musst du eine ganze Zeile oder Spalte auf einmal betrachten.';

  @override
  String get time => 'Zeit';

  @override
  String get moves => 'Züge';

  @override
  String get levelLabel => 'Level';

  @override
  String get hints => 'Tipps';

  @override
  String get winTitle => 'Rätsel gelöst';

  @override
  String get nextLevel => 'Nächstes Level';

  @override
  String get mainMenu => 'Hauptmenü';

  @override
  String get hint => 'Tipp';

  @override
  String get hintTitle => 'Tipp';

  @override
  String get hintMistakeTitle => 'Hier ist ein Fehler';

  @override
  String get applyHint => 'Setzen';

  @override
  String get clearCell => 'Leeren';

  @override
  String get close => 'Schließen';

  @override
  String get undo => 'Zurück';

  @override
  String get restart => 'Neu';

  @override
  String get rewind => 'Fehlerfrei';

  @override
  String get dust => 'Sternenstaub';

  @override
  String get token => 'Guthaben';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Shop';

  @override
  String get shopThemes => 'Themen';

  @override
  String get shopStars => 'Sterne';

  @override
  String get shopMoons => 'Monde';

  @override
  String get shopColors => 'Farben';

  @override
  String get helpers => 'Helfer';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Tipp',
      'undo': 'Zurück',
      'other': 'Fehlerfrei',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Zeigt den nächsten Schritt und warum; hat das Brett einen Fehler, zuerst diesen.',
      'undo': 'Nimmt deinen letzten Zug zurück.',
      'other': 'Setzt das Brett auf den letzten ganz richtigen Stand zurück und nimmt die Züge danach zurück.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Vorrat: $n';
  }

  @override
  String get all => 'Alle';

  @override
  String get confirmPurchase => 'Kauf';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Kaufen · $count × $name · $price Staub';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name für $price Sternenstaub. Bestätigen?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name hinzugefügt.';
  }

  @override
  String get colorFor => 'Farbe:';

  @override
  String get forStars => 'Sterne';

  @override
  String get forMoons => 'Monde';

  @override
  String get usedOnStars => 'bei Sternen';

  @override
  String get usedOnMoons => 'bei Monden';

  @override
  String usedOn(String where) {
    return 'Verwendet $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'Monden',
      'other': 'Sternen',
    });
    return 'Diese Farbe wird bei den $_temp0 verwendet. Sterne und Monde dürfen nicht dieselbe Farbe haben.';
  }

  @override
  String get inventory => 'Inventar';

  @override
  String get inUse => 'Aktiv';

  @override
  String get owned => 'Im Besitz';

  @override
  String get use => 'Verwenden';

  @override
  String buyFor(int price) {
    return 'Kaufen · $price Sternenstaub';
  }

  @override
  String get bought => 'Gekauft und aktiv.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Aussehen: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Nacht',
      'sunset': 'Sonnenuntergang',
      'ocean': 'Ozean',
      'forest': 'Wald',
      'lavender': 'Lavendel',
      'aurora': 'Polarlicht',
      'desert': 'Wüste',
      'glacier': 'Gletscher',
      'nebula': 'Galaxie',
      'coral': 'Riff',
      'midnight': 'Mitternacht',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sonne',
      'nova': 'Funkeln',
      'polar': 'Polarstern',
      'vega': 'Wega',
      'halo': 'Heiligenschein',
      'aurora': 'Tagesanbruch',
      'comet': 'Komet',
      'zenith': 'Zenit',
      'ember': 'Glut',
      'astra': 'Astra',
      'lyra': 'Leier',
      'sirius': 'Sirius',
      'dawn': 'Morgenröte',
      'pulse': 'Puls',
      'prism': 'Prisma',
      'cosmos': 'Kosmos',
      'flare': 'Flamme',
      'arctic': 'Frost',
      'lotus': 'Lotus',
      'ion': 'Ion',
      'crown': 'Krone',
      'echo': 'Echo',
      'orbit': 'Umlaufbahn',
      'radiant': 'Strahlen',
      'solstice': 'Sonnenwende',
      'mirage': 'Fata Morgana',
      'nebula': 'Nebel',
      'photon': 'Photon',
      'celeste': 'Himmel',
      'equinox': 'Tagundnachtgleiche',
      'lumen': 'Licht',
      'quasar': 'Quasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sichel',
      'dusk': 'Dämmerung',
      'eclipse': 'Finsternis',
      'tide': 'Gezeiten',
      'selene': 'Vollmond',
      'noctis': 'Dunkelheit',
      'crescent': 'Krater',
      'velvet': 'Samt',
      'indigo': 'Nachtblau',
      'twilight': 'Abend',
      'dream': 'Traum',
      'misty': 'Nebelig',
      'opal': 'Opal',
      'bluehour': 'Blaue Stunde',
      'iris': 'Iris',
      'astral': 'Sternklar',
      'rosemoon': 'Rosenmond',
      'coral': 'Koralle',
      'blush': 'Röte',
      'amethyst': 'Amethyst',
      'lavender': 'Marmor',
      'marine': 'Meer',
      'lagoon': 'Bucht',
      'mint': 'Brise',
      'jade': 'Jade',
      'pearl': 'Perle',
      'frost': 'Raureif',
      'silver': 'Silber',
      'cloud': 'Baumwolle',
      'moonstone': 'Mondstein',
      'horizon': 'Horizont',
      'aether': 'Äther',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Gold',
      'cb692f6': 'Lila',
      'cfde047': 'Zitrone',
      'cfbbf24': 'Sonnenblume',
      'cf59e0b': 'Bernstein',
      'cd97706': 'Honig',
      'cfdba74': 'Pfirsich',
      'cfb923c': 'Mandarine',
      'cf97316': 'Orange',
      'cff8a5b': 'Lachs',
      'cfb7185': 'Rose',
      'cfda4af': 'Puderrosa',
      'cf472b6': 'Pink',
      'cf0abfc': 'Orchidee',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Flieder',
      'cc084fc': 'Amethyst',
      'ca78bfa': 'Veilchen',
      'c8b5cf6': 'Traube',
      'ca5b4fc': 'Wolke',
      'c818cf8': 'Immergrün',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Eisblau',
      'c60a5fa': 'Himmelblau',
      'c38bdf8': 'Meer',
      'c0ea5e9': 'Saphir',
      'c67e8f9': 'Aquamarin',
      'c22d3ee': 'Türkis',
      'c5eead4': 'Wassergrün',
      'c2dd4bf': 'Lagune',
      'c14b8a6': 'Petrol',
      'c6ee7b7': 'Minze',
      'c86efac': 'Spross',
      'ca3e635': 'Limette',
      'cbef264': 'Pistazie',
      'cd9f99d': 'Teegrün',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x Sternenstaub · Werbung ansehen';

  @override
  String dustAdOffer(int dust) {
    return 'Werbung ansehen +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Du hast +$dust Sternenstaub bekommen.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Belohnung verdoppelt: +$dust Sternenstaub.';
  }

  @override
  String get adUnavailable =>
      'Die Werbung konnte gerade nicht geladen werden. Versuch es gleich noch einmal.';

  @override
  String get privacyOptions => 'Datenschutzoptionen';

  @override
  String get notEnoughDust =>
      'Du hast nicht genug Sternenstaub. Löse Level, um mehr zu bekommen.';

  @override
  String get noMistakes =>
      'Keine Fehler, dein Brett ist auf dem richtigen Weg.';

  @override
  String get alreadyChecked =>
      'Dieses Brett hast du schon geprüft. Mach zuerst einen neuen Zug.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust Sternenstaub · Tipps: $hintTokens · Zurück: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Tipps +$hints, Zurück +$undos';
  }

  @override
  String get settings => 'Einstellungen';

  @override
  String get sfxVolume => 'Soundeffekte';

  @override
  String get darkTheme => 'Dunkles Design';

  @override
  String get vibration => 'Vibration';

  @override
  String get language => 'Sprache';

  @override
  String get languageSoon => 'Bald verfügbar';

  @override
  String get backToMenu => 'Zurück zum Hauptmenü';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Version $version';
  }

  @override
  String get tutorial => 'Einführung';

  @override
  String get openTutorial => 'Einführung öffnen';

  @override
  String get skip => 'Überspringen';

  @override
  String get start => 'Los';

  @override
  String get tutorialWrong => 'Noch nicht, tippe noch einmal.';

  @override
  String get tutorialWell => 'Super!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tippen und setzen',
      'pair': 'Höchstens zwei nebeneinander',
      'lineFull': 'Halb Sterne, halb Monde',
      'constraint': 'Die Zeichen = und ×',
      'other': 'Du bist bereit!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Jedes Tippen auf ein Feld ändert es: leer → Stern → Mond. Setze einen Stern in das leuchtende Feld.',
      'pair': 'In einer Zeile oder Spalte dürfen nicht drei gleiche Symbole nebeneinander stehen. Wenn du nicht weiterkommst, hilft Tipp: Drück unten auf Tipp.',
      'lineFull': 'Jede Zeile und Spalte hat 3 Sterne und 3 Monde. In diese Zeile wurde aus Versehen ein vierter Mond gesetzt. Zurück nimmt deinen letzten Zug zurück: Drück auf Zurück.',
      'constraint': 'Mit = verbundene Felder sind gleich, mit × verbundene verschieden. In deinen letzten zwei Zügen steckt ein Fehler. Fehlerfrei setzt das Brett auf den letzten ganz richtigen Stand zurück: Drück auf Fehlerfrei.',
      'other': 'Jedes Rätsel lässt sich ohne Raten lösen, nur mit Logik. Tipp, Zurück und Fehlerfrei sind in jedem Level für dich da. Viel Spaß!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Tipp zeigt den nächsten Schritt und warum: Neben die zwei markierten Monde darf kein dritter Mond. Setze einen Stern in das leuchtende Feld.',
      'lineFull': 'Der Mond wurde zurückgenommen. Die Zeile hat schon 3 Monde; was gehört ins letzte Feld?',
      'constraint': 'Die falschen Züge wurden zurückgenommen. Das Nachbarfeld ist ein Mond und dazwischen steht ein =; was gehört ins leuchtende Feld?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Helfer und Belohnungen';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'In jedem Level hast du gratis: Tipps $hints, Zurück $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Alle $every Level bekommst du beim ersten Lösen Tipps +$hints und Zurück +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Sind deine Gratis-Helfer und dein Guthaben aufgebraucht, kosten Helfer Sternenstaub: Tipp $hint, Zurück $undo, Fehlerfrei $rewind Staub. Im Shop unter Helfer kannst du sie auch im Voraus kaufen.';
  }

  @override
  String get helperRuleCheck =>
      'Fehlerfrei prüft dasselbe Brett nicht zweimal; mach einen neuen Zug, bevor du es wieder nutzt.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Ein neues Level zum ersten Mal zu lösen bringt $reward Sternenstaub, ohne Tipps +$bonus mehr. Herausforderungen bringen das $multiplier-Fache.';
  }

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statSolved => 'Gelöst';

  @override
  String get statBest => 'Bestzeit';

  @override
  String get statAverage => 'Durchschnitt';

  @override
  String get statNoHints => 'Ohne Tipps gelöst';

  @override
  String get statLevel => 'Aktuelles Level';

  @override
  String get statTotal => 'Gesamtzeit';

  @override
  String get statHintsUsed => 'Genutzte Tipps';

  @override
  String get statFewestMoves => 'Wenigste Züge';

  @override
  String get statAverageMoves => 'Züge im Schnitt';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Neuer Rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Noch keine gelösten Level. Deine Statistik erscheint hier, sobald du das erste Level geschafft hast.';

  @override
  String get rule1 =>
      'Setze in jedes Feld einen Stern oder einen Mond. Jedes Tippen ändert es: leer → Stern → Mond → leer.';

  @override
  String get rule2 =>
      'In einer Zeile oder Spalte dürfen höchstens zwei gleiche Symbole nebeneinander stehen.';

  @override
  String get rule3 => 'Jede Zeile und Spalte hat 3 Sterne und 3 Monde.';

  @override
  String get rule4 =>
      'Mit = verbundene Felder müssen gleich sein, mit × verbundene verschieden.';

  @override
  String get rule5 =>
      'Jedes Rätsel lässt sich ohne Raten lösen, nur mit Logik. Wenn du nicht weiterkommst, zeigt dir Tipp den nächsten Schritt und warum.';

  @override
  String get hintThreeInARow =>
      'Drei gleiche Symbole dürfen nicht nebeneinander stehen. Ändere eines der markierten Felder.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Zeile',
      'other': 'Spalte',
    });
    return 'Jede Zeile und Spalte muss 3 Sterne und 3 Monde haben. Die markierte $_temp0 hat zu viele von diesem Symbol.';
  }

  @override
  String get hintSameBroken =>
      'Mit = verbundene Felder müssen dasselbe Symbol haben.';

  @override
  String get hintDifferentBroken =>
      'Mit × verbundene Felder müssen verschiedene Symbole haben.';

  @override
  String get hintWrongCell =>
      'Das markierte Feld ist falsch. Gerade wird keine Regel verletzt, aber mit diesem Symbol ist das Rätsel nicht lösbar. Leere das Feld.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'Stern',
      'other': 'Mond',
    });
    return 'Das markierte Feld muss ein $_temp0 sein.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'Sterne',
      'other': 'Monde',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'Sterne',
      'other': 'Monde',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'Stern',
      'other': 'Mond',
    });
    return 'Hier stehen zwei $_temp0 nebeneinander. Drei $_temp1 in einer Reihe sind nicht erlaubt, also muss das markierte Feld ein $_temp2 sein.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'Sternen',
      'other': 'Monden',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'Stern',
      'other': 'Mond',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'Sterne',
      'other': 'Monde',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'Stern',
      'other': 'Mond',
    });
    return 'Zwischen zwei $_temp0 ist genau eine Lücke. Ein $_temp1 dort ergäbe drei $_temp2 in einer Reihe, also muss das markierte Feld ein $_temp3 sein.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'Stern',
      'other': 'Mond',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'Stern',
      'other': 'Mond',
    });
    return 'Das Zeichen = bedeutet, dass beide Felder gleich sind. Das Nachbarfeld ist ein $_temp0, also muss auch das markierte Feld ein $_temp1 sein.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'Stern',
      'other': 'Mond',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'Stern',
      'other': 'Mond',
    });
    return 'Das Zeichen × bedeutet, dass die beiden Felder verschieden sind. Das Nachbarfeld ist ein $_temp0, also muss das markierte Feld ein $_temp1 sein.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Zeile',
      'other': 'Spalte',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'Sterne',
      'other': 'Monde',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'Sterne',
      'other': 'Monde',
    });
    return 'Diese $_temp0 hat schon 3 $_temp1. Die übrigen Felder müssen $_temp2 sein.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Zeile',
      'other': 'Spalte',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'Stern',
      'other': 'Mond',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'Zeile',
      'other': 'Spalte',
    });
    return 'Bei jeder regelgerechten Art, diese $_temp0 zu füllen, landet im markierten Feld ein $_temp1. Betrachte Lücken und Zeichen der $_temp2 zusammen.';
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
