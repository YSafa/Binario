// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get subtitle => 'Un rompicapo logico di stelle e lune';

  @override
  String get play => 'Gioca';

  @override
  String get continueGame => 'Continua';

  @override
  String get howToPlay => 'Come si gioca';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Indietro';

  @override
  String level(int n) {
    return 'Livello $n';
  }

  @override
  String playLevel(int n) {
    return 'Gioca · Livello $n';
  }

  @override
  String continueLevel(int n) {
    return 'Continua · Livello $n';
  }

  @override
  String get levels => 'Livelli';

  @override
  String get levelNotSolved => 'Non ancora risolto';

  @override
  String get levelNoRecord =>
      'Questo livello non ha ancora un record. Risolvilo di nuovo per vederlo qui.';

  @override
  String get recordTime => 'Tempo migliore';

  @override
  String get recordMoves => 'Meno mosse';

  @override
  String get recordNoHints => 'Senza aiuti';

  @override
  String get yes => 'Sì';

  @override
  String get no => 'No';

  @override
  String get cancel => 'Annulla';

  @override
  String get abandonTitle => 'Livello in sospeso';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Il livello $unfinished non è finito. Lasciarlo e aprire il livello $next? I progressi del livello in sospeso andranno persi.';
  }

  @override
  String get challenge => 'Sfida ✦';

  @override
  String get challengeBody =>
      'Questo livello richiede un po\' più di ragionamento: potresti dover guardare un\'intera riga o colonna insieme.';

  @override
  String get time => 'Tempo';

  @override
  String get moves => 'Mosse';

  @override
  String get levelLabel => 'Livello';

  @override
  String get hints => 'Suggerimenti';

  @override
  String get winTitle => 'Rompicapo risolto';

  @override
  String get nextLevel => 'Livello successivo';

  @override
  String get mainMenu => 'Menu principale';

  @override
  String get hint => 'Suggerimento';

  @override
  String get hintTitle => 'Suggerimento';

  @override
  String get hintMistakeTitle => 'C\'è un errore';

  @override
  String get applyHint => 'Inserisci';

  @override
  String get clearCell => 'Svuota';

  @override
  String get close => 'Chiudi';

  @override
  String get undo => 'Annulla';

  @override
  String get restart => 'Ricomincia';

  @override
  String get rewind => 'Senza errori';

  @override
  String get dust => 'Polvere di stelle';

  @override
  String get token => 'Gettone';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Negozio';

  @override
  String get shopThemes => 'Temi';

  @override
  String get shopStars => 'Stelle';

  @override
  String get shopMoons => 'Lune';

  @override
  String get shopColors => 'Colori';

  @override
  String get helpers => 'Aiuti';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Suggerimento',
      'undo': 'Annulla',
      'other': 'Senza errori',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Mostra il passo successivo e il perché; se la griglia ha un errore, prima quello.',
      'undo': 'Annulla la tua ultima mossa.',
      'other': 'Riporta la griglia all\'ultima volta in cui era del tutto giusta e annulla le mosse successive.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Ne hai: $n';
  }

  @override
  String get all => 'Tutti';

  @override
  String get confirmPurchase => 'Acquisto';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Compra · $count × $name · $price polvere';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name per $price polvere di stelle. Confermi?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name aggiunti.';
  }

  @override
  String get colorFor => 'Colore:';

  @override
  String get forStars => 'Stelle';

  @override
  String get forMoons => 'Lune';

  @override
  String get usedOnStars => 'sulle stelle';

  @override
  String get usedOnMoons => 'sulle lune';

  @override
  String usedOn(String where) {
    return 'Usato $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'lune',
      'other': 'stelle',
    });
    return 'Questo colore è usato sulle $_temp0. Stelle e lune non possono avere lo stesso colore.';
  }

  @override
  String get inventory => 'Inventario';

  @override
  String get inUse => 'In uso';

  @override
  String get owned => 'Posseduto';

  @override
  String get use => 'Usa';

  @override
  String buyFor(int price) {
    return 'Compra · $price polvere di stelle';
  }

  @override
  String get bought => 'Comprato e in uso.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Aspetto: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Notte',
      'sunset': 'Tramonto',
      'ocean': 'Oceano',
      'forest': 'Foresta',
      'lavender': 'Lavanda',
      'aurora': 'Aurora boreale',
      'desert': 'Deserto',
      'glacier': 'Ghiacciaio',
      'nebula': 'Galassia',
      'coral': 'Barriera corallina',
      'midnight': 'Mezzanotte',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sole',
      'nova': 'Scintilla',
      'polar': 'Polare',
      'vega': 'Vega',
      'halo': 'Alone',
      'aurora': 'Albeggiare',
      'comet': 'Cometa',
      'zenith': 'Zenit',
      'ember': 'Brace',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirio',
      'dawn': 'Alba',
      'pulse': 'Battito',
      'prism': 'Prisma',
      'cosmos': 'Cosmo',
      'flare': 'Fiamma',
      'arctic': 'Brina',
      'lotus': 'Loto',
      'ion': 'Ione',
      'crown': 'Corona',
      'echo': 'Eco',
      'orbit': 'Orbita',
      'radiant': 'Splendore',
      'solstice': 'Solstizio',
      'mirage': 'Miraggio',
      'nebula': 'Nebulosa',
      'photon': 'Fotone',
      'celeste': 'Cielo',
      'equinox': 'Equinozio',
      'lumen': 'Luce',
      'quasar': 'Quasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Falce',
      'dusk': 'Crepuscolo',
      'eclipse': 'Eclissi',
      'tide': 'Marea',
      'selene': 'Luna piena',
      'noctis': 'Oscurità',
      'crescent': 'Cratere',
      'velvet': 'Velluto',
      'indigo': 'Blu notte',
      'twilight': 'Sera',
      'dream': 'Sogno',
      'misty': 'Nebbiosa',
      'opal': 'Opale',
      'bluehour': 'Ora blu',
      'iris': 'Iris',
      'astral': 'Stellata',
      'rosemoon': 'Luna rosa',
      'coral': 'Corallo',
      'blush': 'Rossore',
      'amethyst': 'Ametista',
      'lavender': 'Marmo',
      'marine': 'Mare',
      'lagoon': 'Caletta',
      'mint': 'Brezza',
      'jade': 'Giada',
      'pearl': 'Perla',
      'frost': 'Galaverna',
      'silver': 'Argento',
      'cloud': 'Cotone',
      'moonstone': 'Pietra di luna',
      'horizon': 'Orizzonte',
      'aether': 'Etere',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Oro',
      'cb692f6': 'Porpora',
      'cfde047': 'Limone',
      'cfbbf24': 'Girasole',
      'cf59e0b': 'Ambra',
      'cd97706': 'Miele',
      'cfdba74': 'Pesca',
      'cfb923c': 'Mandarino',
      'cf97316': 'Arancione',
      'cff8a5b': 'Salmone',
      'cfb7185': 'Rosa',
      'cfda4af': 'Rosa cipria',
      'cf472b6': 'Rosa acceso',
      'cf0abfc': 'Orchidea',
      'ce879f9': 'Fucsia',
      'cd8b4fe': 'Lilla',
      'cc084fc': 'Ametista',
      'ca78bfa': 'Viola',
      'c8b5cf6': 'Uva',
      'ca5b4fc': 'Nuvola',
      'c818cf8': 'Pervinca',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indaco',
      'c93c5fd': 'Blu ghiaccio',
      'c60a5fa': 'Azzurro cielo',
      'c38bdf8': 'Mare',
      'c0ea5e9': 'Zaffiro',
      'c67e8f9': 'Acquamarina',
      'c22d3ee': 'Turchese',
      'c5eead4': 'Verde acqua',
      'c2dd4bf': 'Laguna',
      'c14b8a6': 'Verde petrolio',
      'c6ee7b7': 'Menta',
      'c86efac': 'Germoglio',
      'ca3e635': 'Lime',
      'cbef264': 'Pistacchio',
      'cd9f99d': 'Verde tè',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x polvere di stelle · Guarda un video';

  @override
  String dustAdOffer(int dust) {
    return 'Guarda un video +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Hai ottenuto +$dust polvere di stelle.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Premio raddoppiato: +$dust polvere di stelle.';
  }

  @override
  String get adUnavailable =>
      'Non è stato possibile caricare il video. Riprova tra poco.';

  @override
  String get privacyOptions => 'Opzioni privacy';

  @override
  String get notEnoughDust =>
      'Non hai abbastanza polvere di stelle. Risolvi livelli per guadagnarne.';

  @override
  String get noMistakes => 'Nessun errore, la tua griglia va bene.';

  @override
  String get alreadyChecked =>
      'Hai già controllato questa griglia. Fai prima una nuova mossa.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust polvere di stelle · Suggerimenti: $hintTokens · Annulla: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Suggerimenti +$hints, Annulla +$undos';
  }

  @override
  String get settings => 'Impostazioni';

  @override
  String get sfxVolume => 'Effetti sonori';

  @override
  String get darkTheme => 'Tema scuro';

  @override
  String get vibration => 'Vibrazione';

  @override
  String get language => 'Lingua';

  @override
  String get languageSoon => 'In arrivo';

  @override
  String get backToMenu => 'Torna al menu principale';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versione $version';
  }

  @override
  String get tutorial => 'Tutorial';

  @override
  String get openTutorial => 'Apri il tutorial';

  @override
  String get skip => 'Salta';

  @override
  String get start => 'Inizia';

  @override
  String get tutorialWrong => 'Non ancora, tocca ancora una volta.';

  @override
  String get tutorialWell => 'Ottimo!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tocca per inserire',
      'pair': 'Al massimo due vicini',
      'lineFull': 'Metà stelle, metà lune',
      'constraint': 'I segni = e ×',
      'other': 'Sei pronto!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Ogni tocco su una casella la cambia: vuota → stella → luna. Metti una stella nella casella che brilla.',
      'pair': 'In una riga o colonna non possono esserci tre simboli uguali di fila. Se ti blocchi, Suggerimento ti aiuta: premi il pulsante Suggerimento in basso.',
      'lineFull': 'Ogni riga e colonna ha 3 stelle e 3 lune. In questa riga è stata messa per sbaglio una quarta luna. Annulla annulla la tua ultima mossa: premi il pulsante Annulla.',
      'constraint': 'Le caselle unite da = sono uguali, quelle unite da × sono diverse. Nelle tue ultime due mosse c\'è un errore. Senza errori riporta la griglia all\'ultima volta in cui era del tutto giusta: premi il pulsante Senza errori.',
      'other': 'Ogni rompicapo si risolve solo con la logica, senza tirare a indovinare. Suggerimento, Annulla e Senza errori sono con te in ogni livello. Buon divertimento!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Suggerimento mostra il passo successivo e il perché: accanto alle due lune segnate non può andare una terza luna. Metti una stella nella casella che brilla.',
      'lineFull': 'La luna è stata annullata. La riga ha già 3 lune; cosa va nell\'ultima casella?',
      'constraint': 'Le mosse sbagliate sono state annullate. La casella vicina è una luna e tra loro c\'è un =; cosa va nella casella che brilla?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Aiuti e premi';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'In ogni livello hai gratis: suggerimenti $hints, annulla $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Ogni $every livelli, alla prima soluzione ottieni suggerimenti +$hints e annulla +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Finiti gli aiuti gratuiti e i gettoni, gli aiuti costano polvere di stelle: suggerimento $hint, annulla $undo, Senza errori $rewind. Puoi anche comprarli prima nella scheda Aiuti del negozio.';
  }

  @override
  String get helperRuleCheck =>
      'Senza errori non controlla due volte la stessa griglia; fai una nuova mossa prima di usarlo ancora.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Risolvere un nuovo livello per la prima volta dà $reward polvere di stelle, e +$bonus in più senza suggerimenti. Le sfide danno $multiplier volte tanto.';
  }

  @override
  String get statsTitle => 'Statistiche';

  @override
  String get statSolved => 'Risolti';

  @override
  String get statBest => 'Tempo migliore';

  @override
  String get statAverage => 'Media';

  @override
  String get statNoHints => 'Risolti senza aiuti';

  @override
  String get statLevel => 'Livello attuale';

  @override
  String get statTotal => 'Tempo totale';

  @override
  String get statHintsUsed => 'Suggerimenti usati';

  @override
  String get statFewestMoves => 'Meno mosse';

  @override
  String get statAverageMoves => 'Mosse in media';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Nuovo record!';

  @override
  String get record => 'Record';

  @override
  String get statsEmpty =>
      'Nessun livello risolto finora. Le tue statistiche appariranno qui dopo il primo livello.';

  @override
  String get rule1 =>
      'Metti una stella o una luna in ogni casella. Ogni tocco la cambia: vuota → stella → luna → vuota.';

  @override
  String get rule2 =>
      'In una riga o colonna possono esserci al massimo due simboli uguali di fila.';

  @override
  String get rule3 => 'Ogni riga e colonna ha 3 stelle e 3 lune.';

  @override
  String get rule4 =>
      'Le caselle unite da = devono essere uguali, quelle unite da × diverse.';

  @override
  String get rule5 =>
      'Ogni rompicapo si può risolvere solo con la logica, senza tirare a indovinare. Se ti blocchi, Suggerimento ti mostra il passo successivo e il perché.';

  @override
  String get hintThreeInARow =>
      'Non possono esserci tre simboli uguali di fila. Cambia una delle caselle segnate.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'riga',
      'other': 'colonna',
    });
    return 'Ogni riga e colonna deve avere 3 stelle e 3 lune. La $_temp0 segnata ha troppi simboli di questo tipo.';
  }

  @override
  String get hintSameBroken =>
      'Le caselle unite da = devono avere lo stesso simbolo.';

  @override
  String get hintDifferentBroken =>
      'Le caselle unite da × devono avere simboli diversi.';

  @override
  String get hintWrongCell =>
      'La casella segnata è sbagliata. Ora nessuna regola è violata, ma con questo simbolo il rompicapo non ha soluzione. Svuota la casella.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stella',
      'other': 'luna',
    });
    return 'La casella segnata deve essere una $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stelle',
      'other': 'lune',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stelle',
      'other': 'lune',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stella',
      'other': 'luna',
    });
    return 'Ci sono due $_temp0 vicine. Tre $_temp1 di fila non sono ammesse, quindi la casella segnata deve essere una $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stelle',
      'other': 'lune',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stella',
      'other': 'luna',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'stelle',
      'other': 'lune',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'stella',
      'other': 'luna',
    });
    return 'C\'è un solo spazio tra due $_temp0. Una $_temp1 lì farebbe tre $_temp2 di fila, quindi la casella segnata deve essere una $_temp3.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stella',
      'other': 'luna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stella',
      'other': 'luna',
    });
    return 'Il segno = indica che le due caselle sono uguali. La vicina è una $_temp0, quindi anche la casella segnata deve essere una $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stella',
      'other': 'luna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stella',
      'other': 'luna',
    });
    return 'Il segno × indica che le due caselle sono diverse. La vicina è una $_temp0, quindi la casella segnata deve essere una $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'riga',
      'other': 'colonna',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stelle',
      'other': 'lune',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stelle',
      'other': 'lune',
    });
    return 'Questa $_temp0 ha già 3 $_temp1. Le caselle rimaste devono essere $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'riga',
      'other': 'colonna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stella',
      'other': 'luna',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'riga',
      'other': 'colonna',
    });
    return 'Ogni modo di riempire questa $_temp0 secondo le regole mette una $_temp1 nella casella segnata. Considera insieme gli spazi vuoti e i segni della $_temp2.';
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
