// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get subtitle => 'Logička zagonetka sa zvijezdama i mjesecima';

  @override
  String get play => 'Igraj';

  @override
  String get continueGame => 'Nastavi';

  @override
  String get howToPlay => 'Kako igrati';

  @override
  String get ok => 'U redu';

  @override
  String get back => 'Natrag';

  @override
  String level(int n) {
    return 'Razina $n';
  }

  @override
  String playLevel(int n) {
    return 'Igraj · Razina $n';
  }

  @override
  String continueLevel(int n) {
    return 'Nastavi · Razina $n';
  }

  @override
  String get levels => 'Razine';

  @override
  String get levelNotSolved => 'Još nije riješeno';

  @override
  String get levelNoRecord =>
      'Ova razina još nema rekord. Riješi je ponovno da ga vidiš ovdje.';

  @override
  String get recordTime => 'Najbolje vrijeme';

  @override
  String get recordMoves => 'Najmanje poteza';

  @override
  String get recordNoHints => 'Bez savjeta';

  @override
  String get yes => 'Da';

  @override
  String get no => 'Ne';

  @override
  String get cancel => 'Odustani';

  @override
  String get abandonTitle => 'Nedovršena razina';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Razina $unfinished nije dovršena. Napustiti je i otvoriti razinu $next? Napredak u nedovršenoj razini bit će izgubljen.';
  }

  @override
  String get challenge => 'Izazov ✦';

  @override
  String get challengeBody =>
      'Ova razina traži malo više razmišljanja: možda ćeš morati gledati cijeli redak ili stupac odjednom.';

  @override
  String get time => 'Vrijeme';

  @override
  String get moves => 'Potezi';

  @override
  String get levelLabel => 'Razina';

  @override
  String get hints => 'Savjeti';

  @override
  String get winTitle => 'Zagonetka riješena';

  @override
  String get nextLevel => 'Sljedeća razina';

  @override
  String get mainMenu => 'Glavni izbornik';

  @override
  String get hint => 'Savjet';

  @override
  String get hintTitle => 'Savjet';

  @override
  String get hintMistakeTitle => 'Postoji pogreška';

  @override
  String get applyHint => 'Postavi';

  @override
  String get clearCell => 'Očisti';

  @override
  String get close => 'Zatvori';

  @override
  String get undo => 'Poništi';

  @override
  String get restart => 'Ispočetka';

  @override
  String get rewind => 'Bez greške';

  @override
  String get dust => 'Zvjezdana prašina';

  @override
  String get token => 'Žeton';

  @override
  String get free => 'Besplatno';

  @override
  String get shop => 'Trgovina';

  @override
  String get shopThemes => 'Teme';

  @override
  String get shopStars => 'Zvijezde';

  @override
  String get shopMoons => 'Mjeseci';

  @override
  String get shopColors => 'Boje';

  @override
  String get helpers => 'Pomagala';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Savjet',
      'undo': 'Poništi',
      'other': 'Bez greške',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Pokazuje sljedeći korak i zašto; ako na ploči postoji pogreška, najprije nju.',
      'undo': 'Poništava tvoj posljednji potez.',
      'other': 'Vraća ploču na posljednje potpuno ispravno stanje i poništava kasnije poteze.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Imaš: $n';
  }

  @override
  String get all => 'Sve';

  @override
  String get confirmPurchase => 'Kupnja';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Kupi · $count × $name · prašina: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name za zvjezdanu prašinu: $price. Potvrđuješ?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Dodano: $count × $name.';
  }

  @override
  String get colorFor => 'Boja:';

  @override
  String get forStars => 'Zvijezde';

  @override
  String get forMoons => 'Mjeseci';

  @override
  String get usedOnStars => 'na zvijezdama';

  @override
  String get usedOnMoons => 'na mjesecima';

  @override
  String usedOn(String where) {
    return 'Koristi se $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'mjesecima',
      'other': 'zvijezdama',
    });
    return 'Ova se boja koristi na $_temp0. Zvijezde i mjeseci ne mogu imati istu boju.';
  }

  @override
  String get inventory => 'Inventar';

  @override
  String get inUse => 'U upotrebi';

  @override
  String get owned => 'Tvoje';

  @override
  String get use => 'Koristi';

  @override
  String buyFor(int price) {
    return 'Kupi · zvjezdana prašina: $price';
  }

  @override
  String get bought => 'Kupljeno i u upotrebi.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Izgled: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Noć',
      'sunset': 'Zalazak sunca',
      'ocean': 'Ocean',
      'forest': 'Šuma',
      'lavender': 'Lavanda',
      'aurora': 'Polarna svjetlost',
      'desert': 'Pustinja',
      'glacier': 'Ledenjak',
      'nebula': 'Galaksija',
      'coral': 'Greben',
      'midnight': 'Ponoć',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sunce',
      'nova': 'Iskra',
      'polar': 'Sjevernjača',
      'vega': 'Vega',
      'halo': 'Aureola',
      'aurora': 'Zora',
      'comet': 'Komet',
      'zenith': 'Zenit',
      'ember': 'Žar',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirius',
      'dawn': 'Svitanje',
      'pulse': 'Puls',
      'prism': 'Prizma',
      'cosmos': 'Kozmos',
      'flare': 'Plamen',
      'arctic': 'Mraz',
      'lotus': 'Lotos',
      'ion': 'Ion',
      'crown': 'Kruna',
      'echo': 'Jeka',
      'orbit': 'Orbita',
      'radiant': 'Sjaj',
      'solstice': 'Suncostaj',
      'mirage': 'Fatamorgana',
      'nebula': 'Maglica',
      'photon': 'Foton',
      'celeste': 'Nebo',
      'equinox': 'Ekvinocij',
      'lumen': 'Svjetlo',
      'quasar': 'Kvazar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Srp',
      'dusk': 'Sumrak',
      'eclipse': 'Pomrčina',
      'tide': 'Plima',
      'selene': 'Pun mjesec',
      'noctis': 'Tama',
      'crescent': 'Krater',
      'velvet': 'Baršun',
      'indigo': 'Noćno plava',
      'twilight': 'Večer',
      'dream': 'San',
      'misty': 'Maglovit',
      'opal': 'Opal',
      'bluehour': 'Plavi sat',
      'iris': 'Perunika',
      'astral': 'Zvjezdan',
      'rosemoon': 'Ružičasti mjesec',
      'coral': 'Koralj',
      'blush': 'Rumenilo',
      'amethyst': 'Ametist',
      'lavender': 'Mramor',
      'marine': 'More',
      'lagoon': 'Uvala',
      'mint': 'Povjetarac',
      'jade': 'Žad',
      'pearl': 'Biser',
      'frost': 'Inje',
      'silver': 'Srebro',
      'cloud': 'Pamuk',
      'moonstone': 'Mjesečev kamen',
      'horizon': 'Obzor',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Zlatna',
      'cb692f6': 'Ljubičasta',
      'cfde047': 'Limun',
      'cfbbf24': 'Suncokret',
      'cf59e0b': 'Jantar',
      'cd97706': 'Med',
      'cfdba74': 'Breskva',
      'cfb923c': 'Mandarina',
      'cf97316': 'Narančasta',
      'cff8a5b': 'Losos',
      'cfb7185': 'Ruža',
      'cfda4af': 'Puder roza',
      'cf472b6': 'Ružičasta',
      'cf0abfc': 'Orhideja',
      'ce879f9': 'Fuksija',
      'cd8b4fe': 'Jorgovan',
      'cc084fc': 'Ametist',
      'ca78bfa': 'Ljubica',
      'c8b5cf6': 'Grožđe',
      'ca5b4fc': 'Oblak',
      'c818cf8': 'Zimzelen',
      'c7c83fd': 'Perunika',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Ledeno plava',
      'c60a5fa': 'Nebesko plava',
      'c38bdf8': 'More',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Akvamarin',
      'c22d3ee': 'Tirkizna',
      'c5eead4': 'Vodeno zelena',
      'c2dd4bf': 'Laguna',
      'c14b8a6': 'Plavozelena',
      'c6ee7b7': 'Metvica',
      'c86efac': 'Klica',
      'ca3e635': 'Limeta',
      'cbef264': 'Pistacija',
      'cd9f99d': 'Čajno zelena',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x zvjezdana prašina · Pogledaj oglas';

  @override
  String dustAdOffer(int dust) {
    return 'Pogledaj oglas +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Dobivaš zvjezdanu prašinu: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Nagrada udvostručena: zvjezdana prašina +$dust.';
  }

  @override
  String get adUnavailable =>
      'Oglas se sada nije mogao učitati. Pokušaj ponovno malo kasnije.';

  @override
  String get privacyOptions => 'Mogućnosti privatnosti';

  @override
  String get notEnoughDust =>
      'Nemaš dovoljno zvjezdane prašine. Rješavaj razine da zaradiš još.';

  @override
  String get noMistakes => 'Nema pogrešaka, tvoja ploča je na dobrom putu.';

  @override
  String get alreadyChecked =>
      'Ovu si ploču već provjerio. Najprije odigraj novi potez.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Zvjezdana prašina: $dust · Savjeti: $hintTokens · Poništavanja: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Savjeti +$hints, Poništavanja +$undos';
  }

  @override
  String get settings => 'Postavke';

  @override
  String get sfxVolume => 'Zvučni efekti';

  @override
  String get darkTheme => 'Tamna tema';

  @override
  String get vibration => 'Vibracija';

  @override
  String get language => 'Jezik';

  @override
  String get languageSoon => 'Uskoro';

  @override
  String get backToMenu => 'Natrag na glavni izbornik';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Verzija $version';
  }

  @override
  String get tutorial => 'Upute';

  @override
  String get openTutorial => 'Otvori upute';

  @override
  String get skip => 'Preskoči';

  @override
  String get start => 'Kreni';

  @override
  String get tutorialWrong => 'Još ne, dodirni još jednom.';

  @override
  String get tutorialWell => 'Odlično!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Dodirni i postavi',
      'pair': 'Najviše dva jedan do drugog',
      'lineFull': 'Pola zvijezda, pola mjeseci',
      'constraint': 'Znakovi = i ×',
      'other': 'Spreman si!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Svaki dodir mijenja polje: prazno → zvijezda → mjesec. Stavi zvijezdu u polje koje svijetli.',
      'pair': 'U retku ili stupcu ne smiju stajati tri ista simbola jedan do drugog. Ako zapneš, pomaže Savjet: pritisni gumb Savjet dolje.',
      'lineFull': 'Svaki redak i stupac ima 3 zvijezde i 3 mjeseca. U ovaj je redak greškom stavljen četvrti mjesec. Poništi poništava tvoj posljednji potez: pritisni gumb Poništi.',
      'constraint': 'Polja spojena znakom = su ista, spojena znakom × različita. U tvoja posljednja dva poteza ima pogreška. Bez greške vraća ploču na posljednje potpuno ispravno stanje: pritisni gumb Bez greške.',
      'other': 'Svaka se zagonetka rješava samo logikom, bez pogađanja. Savjet, Poništi i Bez greške uz tebe su na svakoj razini. Uživaj!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Savjet pokazuje sljedeći korak i zašto: pokraj dva označena mjeseca ne može stajati treći. Stavi zvijezdu u polje koje svijetli.',
      'lineFull': 'Mjesec je poništen. Redak već ima 3 mjeseca; što ide u posljednje polje?',
      'constraint': 'Pogrešni potezi su poništeni. Susjedno polje je mjesec, a između njih je =; što ide u polje koje svijetli?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Pomagala i nagrade';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Na svakoj razini imaš besplatno: savjeti $hints, poništavanja $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Svakih $every razina, pri prvom rješavanju dobivaš savjete +$hints i poništavanja +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Kad potrošiš besplatna korištenja i žetone, pomagala koštaju zvjezdanu prašinu: savjet $hint, poništavanje $undo, Bez greške $rewind. Možeš ih kupiti i unaprijed na kartici Pomagala u trgovini.';
  }

  @override
  String get helperRuleCheck =>
      'Bez greške ne provjerava istu ploču dvaput; odigraj novi potez prije ponovne upotrebe.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Prvo rješavanje nove razine donosi zvjezdanu prašinu: $reward, a bez savjeta još +$bonus. Izazovi donose $multiplier× više.';
  }

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statSolved => 'Riješeno';

  @override
  String get statBest => 'Najbolje vrijeme';

  @override
  String get statAverage => 'Prosjek';

  @override
  String get statNoHints => 'Riješeno bez savjeta';

  @override
  String get statLevel => 'Trenutna razina';

  @override
  String get statTotal => 'Ukupno vrijeme';

  @override
  String get statHintsUsed => 'Iskorišteni savjeti';

  @override
  String get statFewestMoves => 'Najmanje poteza';

  @override
  String get statAverageMoves => 'Prosječno poteza';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (R$level)';
  }

  @override
  String get newRecord => 'Novi rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Još nema riješenih razina. Statistika će se pojaviti ovdje nakon prve razine.';

  @override
  String get rule1 =>
      'U svako polje stavi zvijezdu ili mjesec. Svaki dodir ga mijenja: prazno → zvijezda → mjesec → prazno.';

  @override
  String get rule2 =>
      'U retku ili stupcu mogu stajati najviše dva ista simbola jedan do drugog.';

  @override
  String get rule3 => 'Svaki redak i stupac ima 3 zvijezde i 3 mjeseca.';

  @override
  String get rule4 =>
      'Polja spojena znakom = moraju biti ista, spojena znakom × različita.';

  @override
  String get rule5 =>
      'Svaka se zagonetka može riješiti samo logikom, bez pogađanja. Ako zapneš, Savjet ti pokazuje sljedeći korak i zašto.';

  @override
  String get hintThreeInARow =>
      'Tri ista simbola ne smiju stajati jedan do drugog. Promijeni jedno od označenih polja.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'retku',
      'other': 'stupcu',
    });
    return 'Svaki redak i stupac mora imati 3 zvijezde i 3 mjeseca. U označenom $_temp0 ima previše ovog simbola.';
  }

  @override
  String get hintSameBroken =>
      'Polja spojena znakom = moraju imati isti simbol.';

  @override
  String get hintDifferentBroken =>
      'Polja spojena znakom × moraju imati različite simbole.';

  @override
  String get hintWrongCell =>
      'Označeno polje je pogrešno. Sada se ne krši nijedno pravilo, ali s ovim simbolom zagonetka nema rješenja. Očisti polje.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'zvijezda',
      'other': 'mjesec',
    });
    return 'U označenom polju mora biti $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'zvijezde',
      'other': 'mjeseci',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvijezda',
      'other': 'mjesec',
    });
    return 'Jedan do drugog stoje dva simbola: $_temp0. Tri ista zaredom nisu dopuštena, pa u označenom polju mora biti $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'zvijezde',
      'other': 'mjeseci',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvijezda',
      'other': 'mjesec',
    });
    return 'Između dva ista simbola ($_temp0) samo je jedno prazno polje. Isti simbol tamo dao bi tri zaredom, pa u označenom polju mora biti $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'zvijezda',
      'other': 'mjesec',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvijezda',
      'other': 'mjesec',
    });
    return 'Znak = znači da su oba polja ista. U susjednom polju je $_temp0, pa i u označenom polju mora biti $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'zvijezda',
      'other': 'mjesec',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvijezda',
      'other': 'mjesec',
    });
    return 'Znak × znači da su polja različita. U susjednom polju je $_temp0, pa u označenom polju mora biti $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Ovaj redak',
      'other': 'Ovaj stupac',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'zvijezde',
      'other': 'mjeseci',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'zvijezde',
      'other': 'mjeseci',
    });
    return '$_temp0 već ima 3 simbola: $_temp1. U preostalim poljima moraju biti $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ovog retka',
      'other': 'ovog stupca',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvijezda',
      'other': 'mjesec',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'retku',
      'other': 'stupcu',
    });
    return 'Svaki ispravan način popunjavanja $_temp0 stavlja u označeno polje: $_temp1. Razmisli zajedno o praznim poljima i znakovima u $_temp2.';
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
