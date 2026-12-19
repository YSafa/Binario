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
  String get daily => 'Tagesrätsel';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Tagesrätsel · $difficulty';
  }

  @override
  String get continueDaily => 'Tagesrätsel fortsetzen';

  @override
  String todaysRanking(int rank) {
    return 'Heutige Rangliste · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Neues Rätsel in $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String get difficultyEasy => 'Leicht';

  @override
  String get difficultyMedium => 'Mittel';

  @override
  String get difficultyHard => 'Schwer';

  @override
  String get dailyLabel => 'Täglich';

  @override
  String get dailyStartBody =>
      'Nur dein erster Versuch zählt. Die Uhr hält an, solange du nicht im Rätsel bist.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Helfer in diesem Rätsel: Tipp ×$hints, Zurück ×$undos. Kein Fehlerfrei.';
  }

  @override
  String get dailyStart => 'Los';

  @override
  String get dailyOfflineTitle => 'Kein Internet';

  @override
  String get dailyOfflineBody =>
      'Für das Tagesrätsel brauchst du eine Internetverbindung. Versuch es noch mal, wenn du online bist.';

  @override
  String get dailyNotReady =>
      'Das heutige Rätsel ist noch nicht bereit. Versuch es etwas später noch mal.';

  @override
  String get dailyClosed =>
      'Das Rätsel dieses Tages ist geschlossen. Das nächste beginnt um 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Etwas ist schiefgelaufen. Versuch es etwas später noch mal.';

  @override
  String get dailyHelperUsedUp =>
      'Dieser Helfer ist für das heutige Rätsel aufgebraucht.';

  @override
  String get profileNameTitle => 'Profilname';

  @override
  String profileNameBody(int min, int max) {
    return 'Andere sehen diesen Namen in der Rangliste. $min–$max Buchstaben oder Ziffern, mit einzelnen Leerzeichen zwischen Wörtern.';
  }

  @override
  String get profileNameHint => 'Dein Name';

  @override
  String get profileNameInvalid => 'Dieser Name passt nicht zu den Regeln.';

  @override
  String get save => 'Speichern';

  @override
  String get dailySending => 'Ergebnis wird gesendet…';

  @override
  String get dailySendFailed =>
      'Dein Ergebnis konnte nicht gesendet werden. Es wird gesendet, sobald du online bist.';

  @override
  String get retry => 'Nochmal versuchen';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Dein Platz: $rank von $players';
  }

  @override
  String get leaderboard => 'Rangliste';

  @override
  String get leaderboardToday => 'Heute';

  @override
  String get leaderboardYesterday => 'Gestern';

  @override
  String get leaderboardNote => 'Der Tag wechselt um 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Noch niemand hat es gelöst.';

  @override
  String get leaderboardNotPlayed =>
      'Du hast das Rätsel dieses Tages nicht gelöst.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Preise für die Top 3: $first / $second / $third Sternenstaub';
  }

  @override
  String get streakTitle => 'Tagesserie';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Serienschutz: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Löse das Tagesrätsel jeden Tag, damit deine Serie wächst. Ein Serienschutz rettet einen verpassten Tag, zählt aber nicht zur Serie. Alle $week Tage bekommst du +$bonus Sternenstaub.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Löse noch $solves Tagesrätsel, um einen Serienschutz zu bekommen.';
  }

  @override
  String get streakFreezeFull =>
      'Dein Serienschutz-Vorrat ist voll. Sobald du einen benutzt, sammelt sich ein neuer an.';

  @override
  String get prizeTitle => 'Glückwunsch!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Du bist im gestrigen Tagesrätsel auf Platz $rank gelandet! +$dust Sternenstaub';
  }

  @override
  String get freezeName => 'Serienschutz';

  @override
  String freezeInfo(int max) {
    return 'Hält deine Tagesserie, wenn du einen Tag verpasst. Du kannst bis zu $max besitzen.';
  }

  @override
  String get freezeBuy => 'Kaufen';

  @override
  String freezeConfirm(int price) {
    return '1 Serienschutz für $price Sternenstaub kaufen?';
  }

  @override
  String get freezeBought => 'Serienschutz gekauft.';

  @override
  String get profileName => 'Profilname';

  @override
  String get change => 'Ändern';

  @override
  String freezeFull(int max) {
    return 'Du kannst höchstens $max Serienschutz besitzen.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Verknüpfen';

  @override
  String get linkedGooglePlay => 'Verknüpft';

  @override
  String get linkedGooglePlayDone =>
      'Dein Profil ist mit Google Play verknüpft. Verknüpfe es auch auf einem neuen Handy, dann kommen Name, Serie und Fortschritt mit.';

  @override
  String get linkedGooglePlaySwitched =>
      'Zum Profil dieses Google-Play-Kontos gewechselt.';

  @override
  String get linkFailed =>
      'Verknüpfung mit Google Play fehlgeschlagen. Versuch es noch mal.';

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
  String get unlinkTitle => 'Google Play trennen?';

  @override
  String get unlinkBody =>
      'Dein Fortschritt bleibt auf diesem Handy; Cloud-Speicherstand, Name und Serie bleiben beim Google-Play-Konto. Um das Konto zu wechseln, ändere zuerst das Konto in der Play Games-App und tippe dann hier wieder auf Verknüpfen.';

  @override
  String get unlink => 'Trennen';

  @override
  String get unlinkDone => 'Google Play ist getrennt.';

  @override
  String get adFreeActive => 'Werbefrei';

  @override
  String get redeemCode => 'Code einlösen';

  @override
  String get redeemCodeBody =>
      'Gib den Code ein, den du bekommen hast. Jeder Code funktioniert einmal pro Konto.';

  @override
  String get redeem => 'Einlösen';

  @override
  String get codeInvalid => 'Dieser Code ist ungültig. Prüfe die Buchstaben.';

  @override
  String get codeAlreadyUsed => 'Du hast diesen Code schon benutzt.';

  @override
  String get codeUsedUp => 'Dieser Code ist aufgebraucht.';

  @override
  String get codeExpired => 'Dieser Code ist abgelaufen.';

  @override
  String get codeOffline =>
      'Zum Einlösen eines Codes brauchst du eine Internetverbindung.';

  @override
  String get codeRedeemed => 'Code eingelöst';

  @override
  String codeRewardDust(int dust) {
    return '+$dust Sternenstaub';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Werbung entfernt';

  @override
  String codeRewardItem(String name) {
    return 'Neu: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Du hast schon alles, was dieser Code gibt.';

  @override
  String get codeAdFreeLinkTip =>
      'Verknüpfe Google Play (Einstellungen), dann kommt das werbefreie Spielen auf ein neues Handy mit.';

  @override
  String get shopDust => 'Staub';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString Sternenstaub';
  }

  @override
  String dustBonus(int percent) {
    return '$percent % mehr';
  }

  @override
  String get removeAds => 'Werbung entfernen';

  @override
  String get removeAdsBody =>
      'Keine Werbung mehr zwischen den Levels. Bleibt bei deinem Google-Konto, auch auf einem neuen Handy.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString Sternenstaub hinzugefügt.';
  }

  @override
  String get storePending =>
      'Zahlung ausstehend. Sie wird hinzugefügt, sobald sie durch ist.';

  @override
  String get storeFailed => 'Der Kauf hat nicht geklappt. Versuch es noch mal.';

  @override
  String get storeUnavailable =>
      'Käufe sind gerade nicht möglich. Stell sicher, dass der Google Play Store installiert und aktuell ist.';

  @override
  String get dailyReminder => 'Tägliche Erinnerung';

  @override
  String get reminderTitle => 'Ein neues Tagesrätsel ist da';

  @override
  String get reminderBody => 'Das heutige Rätsel wartet auf dich.';

  @override
  String reminderBodyStreak(int count) {
    return 'Halte deine $count-Tage-Serie am Laufen!';
  }

  @override
  String get reminderAskTitle => 'Morgen erinnern?';

  @override
  String get reminderAskBody =>
      'Wir können dir eine Benachrichtigung schicken, wenn das nächste Tagesrätsel bereit ist. Du kannst das jederzeit in den Einstellungen ausschalten.';

  @override
  String get reminderAskYes => 'Ja, erinnere mich';

  @override
  String get reminderAskNo => 'Jetzt nicht';

  @override
  String get reminderDenied =>
      'Benachrichtigungen sind für diese App aus. Du kannst sie in den Einstellungen des Handys erlauben.';

  @override
  String get cloudSaveTitle => 'Cloud-Speicherstand gefunden';

  @override
  String get cloudSaveBody =>
      'Dieses Google-Play-Konto hat einen anderen Fortschritt gespeichert. Welchen willst du behalten? Der andere wird ersetzt.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: Level $level · $dust Sternenstaub';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Dieses Handy: Level $level · $dust Sternenstaub';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'Dieses Handy';

  @override
  String cloudSaveRestored(int level) {
    return 'Cloud-Speicherstand geladen: Level $level.';
  }

  @override
  String get deleteAccount => 'Mein Konto löschen';

  @override
  String get deleteAccountTitle => 'Konto löschen?';

  @override
  String get deleteAccountBody =>
      'Dein Profilname, deine Serie, dein Cloud-Speicherstand und deine Ranglisteneinträge werden gelöscht. Dein Level-Fortschritt und Sternenstaub bleiben auf diesem Handy. Das kann nicht rückgängig gemacht werden.';

  @override
  String get deleteAccountDone => 'Dein Konto wurde gelöscht.';

  @override
  String get delete => 'Löschen';

  @override
  String dailyServerError(String code) {
    return 'Auf dem Server ist etwas schiefgelaufen ($code). Versuch es etwas später noch mal.';
  }
}
