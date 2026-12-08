// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get subtitle => 'Un puzzle logic cu stele și luni';

  @override
  String get play => 'Joacă';

  @override
  String get continueGame => 'Continuă';

  @override
  String get howToPlay => 'Cum se joacă';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Înapoi';

  @override
  String level(int n) {
    return 'Nivelul $n';
  }

  @override
  String playLevel(int n) {
    return 'Joacă · Nivelul $n';
  }

  @override
  String continueLevel(int n) {
    return 'Continuă · Nivelul $n';
  }

  @override
  String get levels => 'Niveluri';

  @override
  String get levelNotSolved => 'Încă nerezolvat';

  @override
  String get levelNoRecord =>
      'Acest nivel nu are încă un record. Rezolvă-l din nou ca să vezi unul aici.';

  @override
  String get recordTime => 'Cel mai bun timp';

  @override
  String get recordMoves => 'Cele mai puține mutări';

  @override
  String get recordNoHints => 'Fără indicii';

  @override
  String get yes => 'Da';

  @override
  String get no => 'Nu';

  @override
  String get cancel => 'Anulează';

  @override
  String get abandonTitle => 'Nivel neterminat';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Nivelul $unfinished nu e terminat. Îl lași și deschizi nivelul $next? Progresul din nivelul neterminat se va pierde.';
  }

  @override
  String get challenge => 'Provocare ✦';

  @override
  String get challengeBody =>
      'Acest nivel cere ceva mai multă gândire: s-ar putea să trebuiască să privești un rând sau o coloană întreagă deodată.';

  @override
  String get time => 'Timp';

  @override
  String get moves => 'Mutări';

  @override
  String get levelLabel => 'Nivel';

  @override
  String get hints => 'Indicii';

  @override
  String get winTitle => 'Puzzle rezolvat';

  @override
  String get nextLevel => 'Nivelul următor';

  @override
  String get mainMenu => 'Meniul principal';

  @override
  String get hint => 'Indiciu';

  @override
  String get hintTitle => 'Indiciu';

  @override
  String get hintMistakeTitle => 'Există o greșeală';

  @override
  String get applyHint => 'Plasează';

  @override
  String get clearCell => 'Golește';

  @override
  String get close => 'Închide';

  @override
  String get undo => 'Anulează';

  @override
  String get restart => 'De la capăt';

  @override
  String get rewind => 'Fără greșeli';

  @override
  String get dust => 'Praf de stele';

  @override
  String get token => 'Jeton';

  @override
  String get free => 'Gratuit';

  @override
  String get shop => 'Magazin';

  @override
  String get shopThemes => 'Teme';

  @override
  String get shopStars => 'Stele';

  @override
  String get shopMoons => 'Luni';

  @override
  String get shopColors => 'Culori';

  @override
  String get helpers => 'Ajutoare';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Indiciu',
      'undo': 'Anulează',
      'other': 'Fără greșeli',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Arată pasul următor și de ce; dacă tabla are o greșeală, mai întâi pe aceasta.',
      'undo': 'Anulează ultima ta mutare.',
      'other': 'Readuce tabla la ultima stare complet corectă și anulează mutările de după.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Ai: $n';
  }

  @override
  String get all => 'Toate';

  @override
  String get confirmPurchase => 'Cumpărare';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Cumpără · $count × $name · $price praf';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name pentru $price praf de stele. Confirmi?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Adăugat: $count × $name.';
  }

  @override
  String get colorFor => 'Culoare:';

  @override
  String get forStars => 'Stele';

  @override
  String get forMoons => 'Luni';

  @override
  String get usedOnStars => 'la stele';

  @override
  String get usedOnMoons => 'la luni';

  @override
  String usedOn(String where) {
    return 'Folosită $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'luni',
      'other': 'stele',
    });
    return 'Această culoare e folosită la $_temp0. Stelele și lunile nu pot avea aceeași culoare.';
  }

  @override
  String get inventory => 'Inventar';

  @override
  String get inUse => 'În uz';

  @override
  String get owned => 'Deținut';

  @override
  String get use => 'Folosește';

  @override
  String buyFor(int price) {
    return 'Cumpără · $price praf de stele';
  }

  @override
  String get bought => 'Cumpărat și în uz.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Aspect: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Noapte',
      'sunset': 'Apus',
      'ocean': 'Ocean',
      'forest': 'Pădure',
      'lavender': 'Lavandă',
      'aurora': 'Aurora boreală',
      'desert': 'Deșert',
      'glacier': 'Ghețar',
      'nebula': 'Galaxie',
      'coral': 'Recif',
      'midnight': 'Miezul nopții',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Soare',
      'nova': 'Scânteie',
      'polar': 'Polara',
      'vega': 'Vega',
      'halo': 'Aureolă',
      'aurora': 'Zori',
      'comet': 'Cometă',
      'zenith': 'Zenit',
      'ember': 'Jar',
      'astra': 'Astra',
      'lyra': 'Liră',
      'sirius': 'Sirius',
      'dawn': 'Răsărit',
      'pulse': 'Puls',
      'prism': 'Prismă',
      'cosmos': 'Cosmos',
      'flare': 'Flacără',
      'arctic': 'Ger',
      'lotus': 'Lotus',
      'ion': 'Ion',
      'crown': 'Coroană',
      'echo': 'Ecou',
      'orbit': 'Orbită',
      'radiant': 'Strălucire',
      'solstice': 'Solstițiu',
      'mirage': 'Miraj',
      'nebula': 'Nebuloasă',
      'photon': 'Foton',
      'celeste': 'Cer',
      'equinox': 'Echinocțiu',
      'lumen': 'Lumină',
      'quasar': 'Quasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Seceră',
      'dusk': 'Amurg',
      'eclipse': 'Eclipsă',
      'tide': 'Maree',
      'selene': 'Lună plină',
      'noctis': 'Întuneric',
      'crescent': 'Crater',
      'velvet': 'Catifea',
      'indigo': 'Albastru de noapte',
      'twilight': 'Seară',
      'dream': 'Vis',
      'misty': 'Cețoasă',
      'opal': 'Opal',
      'bluehour': 'Ora albastră',
      'iris': 'Iris',
      'astral': 'Înstelată',
      'rosemoon': 'Lună roz',
      'coral': 'Coral',
      'blush': 'Rumen',
      'amethyst': 'Ametist',
      'lavender': 'Marmură',
      'marine': 'Mare',
      'lagoon': 'Golf',
      'mint': 'Briză',
      'jade': 'Jad',
      'pearl': 'Perlă',
      'frost': 'Brumă',
      'silver': 'Argint',
      'cloud': 'Bumbac',
      'moonstone': 'Piatra lunii',
      'horizon': 'Orizont',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Auriu',
      'cb692f6': 'Mov',
      'cfde047': 'Lămâie',
      'cfbbf24': 'Floarea-soarelui',
      'cf59e0b': 'Chihlimbar',
      'cd97706': 'Miere',
      'cfdba74': 'Piersică',
      'cfb923c': 'Mandarină',
      'cf97316': 'Portocaliu',
      'cff8a5b': 'Somon',
      'cfb7185': 'Trandafiriu',
      'cfda4af': 'Roz pudrat',
      'cf472b6': 'Roz',
      'cf0abfc': 'Orhidee',
      'ce879f9': 'Fucsia',
      'cd8b4fe': 'Liliachiu',
      'cc084fc': 'Ametist',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Strugure',
      'ca5b4fc': 'Nor',
      'c818cf8': 'Saschiu',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Albastru gheață',
      'c60a5fa': 'Albastru cer',
      'c38bdf8': 'Mare',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Acvamarin',
      'c22d3ee': 'Turcoaz',
      'c5eead4': 'Verde apă',
      'c2dd4bf': 'Lagună',
      'c14b8a6': 'Verde-albăstrui',
      'c6ee7b7': 'Mentă',
      'c86efac': 'Mugur',
      'ca3e635': 'Lime',
      'cbef264': 'Fistic',
      'cd9f99d': 'Verde ceai',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x praf de stele · Vezi o reclamă';

  @override
  String dustAdOffer(int dust) {
    return 'Vezi o reclamă +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Ai primit +$dust praf de stele.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Recompensă dublată: +$dust praf de stele.';
  }

  @override
  String get adUnavailable =>
      'Reclama nu s-a putut încărca acum. Încearcă din nou puțin mai târziu.';

  @override
  String get privacyOptions => 'Opțiuni de confidențialitate';

  @override
  String get notEnoughDust =>
      'Nu ai destul praf de stele. Rezolvă niveluri ca să câștigi mai mult.';

  @override
  String get noMistakes => 'Nicio greșeală, tabla ta e pe drumul cel bun.';

  @override
  String get alreadyChecked =>
      'Ai verificat deja această tablă. Fă mai întâi o mutare nouă.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust praf de stele · Indicii: $hintTokens · Anulări: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Indicii +$hints, Anulări +$undos';
  }

  @override
  String get settings => 'Setări';

  @override
  String get sfxVolume => 'Efecte sonore';

  @override
  String get darkTheme => 'Temă întunecată';

  @override
  String get vibration => 'Vibrații';

  @override
  String get language => 'Limbă';

  @override
  String get languageSoon => 'În curând';

  @override
  String get backToMenu => 'Înapoi la meniul principal';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versiunea $version';
  }

  @override
  String get tutorial => 'Tutorial';

  @override
  String get openTutorial => 'Deschide tutorialul';

  @override
  String get skip => 'Sari peste';

  @override
  String get start => 'Începe';

  @override
  String get tutorialWrong => 'Încă nu, mai atinge o dată.';

  @override
  String get tutorialWell => 'Super!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Atinge pentru a plasa',
      'pair': 'Cel mult două alăturate',
      'lineFull': 'Jumătate stele, jumătate luni',
      'constraint': 'Semnele = și ×',
      'other': 'Ești gata!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Fiecare atingere schimbă căsuța: goală → stea → lună. Pune o stea în căsuța care strălucește.',
      'pair': 'Pe un rând sau o coloană nu pot sta trei simboluri la fel unul lângă altul. Dacă te blochezi, Indiciu te ajută: apasă butonul Indiciu de mai jos.',
      'lineFull': 'Fiecare rând și coloană are 3 stele și 3 luni. Pe acest rând a ajuns din greșeală o a patra lună. Anulează anulează ultima ta mutare: apasă butonul Anulează.',
      'constraint': 'Căsuțele unite prin = sunt la fel, cele unite prin × sunt diferite. Ultimele tale două mutări conțin o greșeală. Fără greșeli readuce tabla la ultima stare complet corectă: apasă butonul Fără greșeli.',
      'other': 'Fiecare puzzle se rezolvă doar prin logică, fără să ghicești. Indiciu, Anulează și Fără greșeli te însoțesc în fiecare nivel. Distracție plăcută!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Indiciu arată pasul următor și de ce: lângă cele două luni marcate nu poate sta o a treia. Pune o stea în căsuța care strălucește.',
      'lineFull': 'Luna a fost anulată. Rândul are deja 3 luni; ce trebuie în ultima căsuță?',
      'constraint': 'Mutările greșite au fost anulate. Căsuța vecină e o lună și între ele e un =; ce trebuie în căsuța care strălucește?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Ajutoare și recompense';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'În fiecare nivel ai gratuit: indicii $hints, anulări $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'La fiecare $every niveluri, prima rezolvare îți aduce indicii +$hints și anulări +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Când se termină folosirile gratuite și jetoanele, ajutoarele costă praf de stele: indiciu $hint, anulare $undo, Fără greșeli $rewind. Le poți cumpăra și dinainte din fila Ajutoare a magazinului.';
  }

  @override
  String get helperRuleCheck =>
      'Fără greșeli nu verifică de două ori aceeași tablă; fă o mutare nouă înainte să-l folosești din nou.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Prima rezolvare a unui nivel nou aduce $reward praf de stele, iar fără indicii încă +$bonus. Provocările aduc de $multiplier ori mai mult.';
  }

  @override
  String get statsTitle => 'Statistici';

  @override
  String get statSolved => 'Rezolvate';

  @override
  String get statBest => 'Cel mai bun timp';

  @override
  String get statAverage => 'Medie';

  @override
  String get statNoHints => 'Rezolvate fără indicii';

  @override
  String get statLevel => 'Nivelul curent';

  @override
  String get statTotal => 'Timp total';

  @override
  String get statHintsUsed => 'Indicii folosite';

  @override
  String get statFewestMoves => 'Cele mai puține mutări';

  @override
  String get statAverageMoves => 'Mutări în medie';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (N$level)';
  }

  @override
  String get newRecord => 'Record nou!';

  @override
  String get record => 'Record';

  @override
  String get statsEmpty =>
      'Încă niciun nivel rezolvat. Statisticile tale vor apărea aici după primul nivel.';

  @override
  String get rule1 =>
      'Pune o stea sau o lună în fiecare căsuță. Fiecare atingere o schimbă: goală → stea → lună → goală.';

  @override
  String get rule2 =>
      'Pe un rând sau o coloană pot sta alăturate cel mult două simboluri la fel.';

  @override
  String get rule3 => 'Fiecare rând și coloană are 3 stele și 3 luni.';

  @override
  String get rule4 =>
      'Căsuțele unite prin = trebuie să fie la fel, cele unite prin × diferite.';

  @override
  String get rule5 =>
      'Fiecare puzzle se poate rezolva doar prin logică, fără să ghicești. Dacă te blochezi, Indiciu îți arată pasul următor și de ce.';

  @override
  String get hintThreeInARow =>
      'Trei simboluri la fel nu pot sta alăturate. Schimbă una dintre căsuțele marcate.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Rândul marcat',
      'other': 'Coloana marcată',
    });
    return 'Fiecare rând și coloană trebuie să aibă 3 stele și 3 luni. $_temp0 are prea multe din acest simbol.';
  }

  @override
  String get hintSameBroken =>
      'Căsuțele unite prin = trebuie să aibă același simbol.';

  @override
  String get hintDifferentBroken =>
      'Căsuțele unite prin × trebuie să aibă simboluri diferite.';

  @override
  String get hintWrongCell =>
      'Căsuța marcată e greșită. Acum nu se încalcă nicio regulă, dar cu acest simbol puzzle-ul nu are soluție. Golește căsuța.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stea',
      'other': 'lună',
    });
    return 'Căsuța marcată trebuie să fie o $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stele',
      'other': 'luni',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stele',
      'other': 'luni',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stea',
      'other': 'lună',
    });
    return 'Sunt două $_temp0 alăturate. Trei $_temp1 la rând nu se poate, deci căsuța marcată trebuie să fie o $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stele',
      'other': 'luni',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stea',
      'other': 'lună',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'stele',
      'other': 'luni',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'stea',
      'other': 'lună',
    });
    return 'Între două $_temp0 e un singur loc liber. O $_temp1 acolo ar face trei $_temp2 la rând, deci căsuța marcată trebuie să fie o $_temp3.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stea',
      'other': 'lună',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stea',
      'other': 'lună',
    });
    return 'Semnul = înseamnă că cele două căsuțe sunt la fel. Vecina ei e o $_temp0, deci și căsuța marcată trebuie să fie o $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stea',
      'other': 'lună',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stea',
      'other': 'lună',
    });
    return 'Semnul × înseamnă că cele două căsuțe sunt diferite. Vecina ei e o $_temp0, deci căsuța marcată trebuie să fie o $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Acest rând are',
      'other': 'Această coloană are',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stele',
      'other': 'luni',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stele',
      'other': 'luni',
    });
    return '$_temp0 deja 3 $_temp1. Căsuțele rămase trebuie să fie $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'acest rând',
      'other': 'această coloană',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stea',
      'other': 'lună',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'rând',
      'other': 'coloană',
    });
    return 'Orice mod de a completa $_temp0 după reguli pune o $_temp1 în căsuța marcată. Gândește împreună locurile libere și semnele din $_temp2.';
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
