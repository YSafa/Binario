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
  String get daily => 'Dnevna zagonetka';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Dnevna zagonetka · $difficulty';
  }

  @override
  String get continueDaily => 'Nastavi dnevnu zagonetku';

  @override
  String todaysRanking(int rank) {
    return 'Današnji poredak · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Nova zagonetka za $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Lako';

  @override
  String get difficultyMedium => 'Srednje';

  @override
  String get difficultyHard => 'Teško';

  @override
  String get dailyLabel => 'Dnevna';

  @override
  String get dailyStartBody =>
      'Računa se samo tvoj prvi pokušaj. Kad izađeš iz zagonetke, vrijeme stane.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Pomagala u ovoj zagonetki: Savjet ×$hints, Poništi ×$undos. Bez greške nije dostupno.';
  }

  @override
  String get dailyStart => 'Počni';

  @override
  String get dailyOfflineTitle => 'Nema interneta';

  @override
  String get dailyOfflineBody =>
      'Za dnevnu zagonetku treba internetska veza. Pokušaj ponovno kad budeš online.';

  @override
  String get dailyNotReady =>
      'Današnja zagonetka još nije spremna. Pokušaj malo kasnije.';

  @override
  String get dailyClosed =>
      'Zagonetka ovog dana je zatvorena. Sljedeća počinje u 00:00 UTC.';

  @override
  String get dailyFailed => 'Nešto je pošlo po zlu. Pokušaj malo kasnije.';

  @override
  String get dailyHelperUsedUp =>
      'Ovo pomagalo je potrošeno za današnju zagonetku.';

  @override
  String get profileNameTitle => 'Ime profila';

  @override
  String profileNameBody(int min, int max) {
    return 'Drugi će vidjeti ovo ime na ljestvici. $min–$max slova ili znamenki, s jednim razmakom između riječi.';
  }

  @override
  String get profileNameHint => 'Tvoje ime';

  @override
  String get profileNameInvalid => 'Ovo ime ne odgovara pravilima.';

  @override
  String get save => 'Spremi';

  @override
  String get dailySending => 'Šaljem tvoj rezultat…';

  @override
  String get dailySendFailed =>
      'Rezultat nije poslan. Bit će poslan kad budeš online.';

  @override
  String get retry => 'Pokušaj ponovno';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Tvoje mjesto: $rank od $players';
  }

  @override
  String get leaderboard => 'Ljestvica';

  @override
  String get leaderboardToday => 'Danas';

  @override
  String get leaderboardYesterday => 'Jučer';

  @override
  String get leaderboardNote => 'Dan se mijenja u 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Još je nitko nije riješio.';

  @override
  String get leaderboardNotPlayed => 'Nisi riješio zagonetku ovog dana.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Nagrade za prva 3 (zvjezdana prašina): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Dnevni niz';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dana',
      few: '$n dana',
      one: '$n dan',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Zamrzavanja: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Rješavaj dnevnu zagonetku svaki dan i niz će ti rasti. Zamrzavanje spašava propušteni dan, ali ne produžuje niz. Svakih $week dana dobivaš +$bonus zvjezdane prašine.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Riješi još $solves dnevnih zagonetki i dobit ćeš zamrzavanje.';
  }

  @override
  String get streakFreezeFull =>
      'Zamrzavanja su ti puna. Novo se počinje skupljati kad iskoristiš jedno.';

  @override
  String get prizeTitle => 'Čestitamo!';

  @override
  String prizeBody(int rank, int dust) {
    return 'U jučerašnjoj dnevnoj zagonetki bio si #$rank! +$dust zvjezdane prašine';
  }

  @override
  String get freezeName => 'Zamrzavanje niza';

  @override
  String freezeInfo(int max) {
    return 'Čuva tvoj dnevni niz kad propustiš dan. Možeš ih imati najviše $max.';
  }

  @override
  String get freezeBuy => 'Kupi';

  @override
  String freezeConfirm(int price) {
    return 'Kupiti 1 zamrzavanje niza? Zvjezdana prašina: $price';
  }

  @override
  String get freezeBought => 'Zamrzavanje niza kupljeno.';

  @override
  String get profileName => 'Ime profila';

  @override
  String get change => 'Promijeni';

  @override
  String freezeFull(int max) {
    return 'Možeš imati najviše $max zamrzavanja.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Poveži';

  @override
  String get linkedGooglePlay => 'Povezano';

  @override
  String get linkedGooglePlayDone =>
      'Tvoj profil je povezan s Google Playom. Poveži ga i na novom mobitelu pa će tvoje ime, niz i napredak ići s tobom.';

  @override
  String get linkedGooglePlaySwitched =>
      'Prebačeno na profil ovog Google Play računa.';

  @override
  String get linkFailed =>
      'Povezivanje s Google Playom nije uspjelo. Pokušaj ponovno.';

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
  String get unlinkTitle => 'Prekinuti vezu s Google Playom?';

  @override
  String get unlinkBody =>
      'Napredak ostaje na ovom mobitelu; spremanje u oblaku, ime i niz ostaju na Google Play računu. Za promjenu računa najprije ga promijeni u aplikaciji Play Games, a zatim ovdje ponovno dodirni Poveži.';

  @override
  String get unlink => 'Prekini vezu';

  @override
  String get unlinkDone => 'Veza s Google Playom je prekinuta.';

  @override
  String get adFreeActive => 'Bez oglasa';

  @override
  String get redeemCode => 'Iskoristi kod';

  @override
  String get redeemCodeBody =>
      'Upiši kod koji si dobio. Svaki kod vrijedi jednom po računu.';

  @override
  String get redeem => 'Iskoristi';

  @override
  String get codeInvalid => 'Ovaj kod nije valjan. Provjeri slova.';

  @override
  String get codeAlreadyUsed => 'Ovaj kod si već iskoristio.';

  @override
  String get codeUsedUp => 'Ovaj kod je potrošen.';

  @override
  String get codeExpired => 'Ovaj kod je istekao.';

  @override
  String get codeOffline => 'Za korištenje koda treba internet.';

  @override
  String get codeRedeemed => 'Kod iskorišten';

  @override
  String codeRewardDust(int dust) {
    return 'Zvjezdana prašina +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Oglasi uklonjeni';

  @override
  String codeRewardItem(String name) {
    return 'Novo: $name';
  }

  @override
  String get codeRewardNothingNew => 'Već imaš sve što ovaj kod daje.';

  @override
  String get codeAdFreeLinkTip =>
      'Poveži Google Play (Postavke) i igra bez oglasa prelazi s tobom na novi mobitel.';

  @override
  String get shopDust => 'Prašina';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Zvjezdana prašina: $dustString';
  }

  @override
  String dustBonus(int percent) {
    return '$percent % više';
  }

  @override
  String get removeAds => 'Ukloni oglase';

  @override
  String get removeAdsBody =>
      'Nema više oglasa između razina. Ostaje na tvom Google računu, i na novom mobitelu.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Dodana zvjezdana prašina: $dustString.';
  }

  @override
  String get storePending => 'Plaćanje je na čekanju. Dodat će se čim prođe.';

  @override
  String get storeFailed => 'Kupnja nije uspjela. Pokušaj ponovno.';

  @override
  String get storeUnavailable =>
      'Kupnje trenutno nisu dostupne. Provjeri je li Trgovina Google Play instalirana i ažurirana.';

  @override
  String get dailyReminder => 'Dnevni podsjetnik';

  @override
  String get reminderTitle => 'Nova dnevna zagonetka je spremna';

  @override
  String get reminderBody => 'Današnja zagonetka te čeka.';

  @override
  String reminderBodyStreak(int count) {
    return 'Nastavi svoj niz (dana: $count)!';
  }

  @override
  String get reminderAskTitle => 'Da te sutra podsjetimo?';

  @override
  String get reminderAskBody =>
      'Možemo poslati obavijest kad sljedeća dnevna zagonetka bude spremna. Možeš je isključiti u Postavkama kad god želiš.';

  @override
  String get reminderAskYes => 'Da, podsjeti me';

  @override
  String get reminderAskNo => 'Ne sada';

  @override
  String get reminderDenied =>
      'Obavijesti za ovu aplikaciju su isključene. Možeš ih uključiti u postavkama mobitela.';

  @override
  String get cloudSaveTitle => 'Pronađeno spremanje u oblaku';

  @override
  String get cloudSaveBody =>
      'Ovaj Google Play račun ima spremljen drugi napredak. Koji želiš zadržati? Drugi će biti zamijenjen.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Oblak: Razina $level · zvjezdana prašina: $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Ovaj mobitel: Razina $level · zvjezdana prašina: $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Oblak';

  @override
  String get cloudSaveUsePhone => 'Ovaj mobitel';

  @override
  String cloudSaveRestored(int level) {
    return 'Spremanje iz oblaka učitano: Razina $level.';
  }

  @override
  String get deleteAccount => 'Izbriši moj račun';

  @override
  String get deleteAccountTitle => 'Izbrisati račun?';

  @override
  String get deleteAccountBody =>
      'Brišu se ime profila, niz, spremanje u oblaku i tvoji retci na ljestvici. Napredak kroz razine i zvjezdana prašina ostaju na ovom mobitelu. To se ne može poništiti.';

  @override
  String get deleteAccountDone => 'Tvoj račun je izbrisan.';

  @override
  String get delete => 'Izbriši';

  @override
  String dailyServerError(String code) {
    return 'Na poslužitelju je nešto pošlo po zlu ($code). Pokušaj malo kasnije.';
  }
}
