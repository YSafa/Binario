// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get subtitle => 'Logična uganka z zvezdami in lunami';

  @override
  String get play => 'Igraj';

  @override
  String get continueGame => 'Nadaljuj';

  @override
  String get howToPlay => 'Kako igrati';

  @override
  String get ok => 'V redu';

  @override
  String get back => 'Nazaj';

  @override
  String level(int n) {
    return 'Stopnja $n';
  }

  @override
  String playLevel(int n) {
    return 'Igraj · Stopnja $n';
  }

  @override
  String continueLevel(int n) {
    return 'Nadaljuj · Stopnja $n';
  }

  @override
  String get levels => 'Stopnje';

  @override
  String get levelNotSolved => 'Še ni rešeno';

  @override
  String get levelNoRecord =>
      'Ta stopnja še nima rekorda. Reši jo znova, da ga vidiš tukaj.';

  @override
  String get recordTime => 'Najboljši čas';

  @override
  String get recordMoves => 'Najmanj potez';

  @override
  String get recordNoHints => 'Brez namigov';

  @override
  String get yes => 'Da';

  @override
  String get no => 'Ne';

  @override
  String get cancel => 'Prekliči';

  @override
  String get abandonTitle => 'Nedokončana stopnja';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Stopnja $unfinished ni dokončana. Jo zapustiš in odpreš stopnjo $next? Napredek v nedokončani stopnji bo izgubljen.';
  }

  @override
  String get challenge => 'Izziv ✦';

  @override
  String get challengeBody =>
      'Ta stopnja zahteva malo več razmišljanja: morda boš moral pogledati celo vrstico ali stolpec hkrati.';

  @override
  String get time => 'Čas';

  @override
  String get moves => 'Poteze';

  @override
  String get levelLabel => 'Stopnja';

  @override
  String get hints => 'Namigi';

  @override
  String get winTitle => 'Uganka rešena';

  @override
  String get nextLevel => 'Naslednja stopnja';

  @override
  String get mainMenu => 'Glavni meni';

  @override
  String get hint => 'Namig';

  @override
  String get hintTitle => 'Namig';

  @override
  String get hintMistakeTitle => 'Tu je napaka';

  @override
  String get applyHint => 'Postavi';

  @override
  String get clearCell => 'Počisti';

  @override
  String get close => 'Zapri';

  @override
  String get undo => 'Razveljavi';

  @override
  String get restart => 'Znova';

  @override
  String get rewind => 'Brez napak';

  @override
  String get dust => 'Zvezdni prah';

  @override
  String get token => 'Žeton';

  @override
  String get free => 'Brezplačno';

  @override
  String get shop => 'Trgovina';

  @override
  String get shopThemes => 'Teme';

  @override
  String get shopStars => 'Zvezde';

  @override
  String get shopMoons => 'Lune';

  @override
  String get shopColors => 'Barve';

  @override
  String get helpers => 'Pomočniki';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Namig',
      'undo': 'Razveljavi',
      'other': 'Brez napak',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Pokaže naslednji korak in zakaj; če je na plošči napaka, najprej to.',
      'undo': 'Razveljavi tvojo zadnjo potezo.',
      'other': 'Vrne ploščo v zadnje povsem pravilno stanje in razveljavi poznejše poteze.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Imaš: $n';
  }

  @override
  String get all => 'Vse';

  @override
  String get confirmPurchase => 'Nakup';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Kupi · $count × $name · prah: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name za zvezdni prah: $price. Potrdiš?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Dodano: $count × $name.';
  }

  @override
  String get colorFor => 'Barva:';

  @override
  String get forStars => 'Zvezde';

  @override
  String get forMoons => 'Lune';

  @override
  String get usedOnStars => 'na zvezdah';

  @override
  String get usedOnMoons => 'na lunah';

  @override
  String usedOn(String where) {
    return 'V uporabi $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'lunah',
      'other': 'zvezdah',
    });
    return 'Ta barva je v uporabi na $_temp0. Zvezde in lune ne morejo imeti iste barve.';
  }

  @override
  String get inventory => 'Zaloga';

  @override
  String get inUse => 'V uporabi';

  @override
  String get owned => 'Tvoje';

  @override
  String get use => 'Uporabi';

  @override
  String buyFor(int price) {
    return 'Kupi · zvezdni prah: $price';
  }

  @override
  String get bought => 'Kupljeno in v uporabi.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Videz: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Noč',
      'sunset': 'Sončni zahod',
      'ocean': 'Ocean',
      'forest': 'Gozd',
      'lavender': 'Sivka',
      'aurora': 'Severni sij',
      'desert': 'Puščava',
      'glacier': 'Ledenik',
      'nebula': 'Galaksija',
      'coral': 'Greben',
      'midnight': 'Polnoč',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sonce',
      'nova': 'Iskra',
      'polar': 'Severnica',
      'vega': 'Vega',
      'halo': 'Svetniški sij',
      'aurora': 'Zora',
      'comet': 'Komet',
      'zenith': 'Zenit',
      'ember': 'Žerjavica',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirij',
      'dawn': 'Svit',
      'pulse': 'Utrip',
      'prism': 'Prizma',
      'cosmos': 'Kozmos',
      'flare': 'Plamen',
      'arctic': 'Mraz',
      'lotus': 'Lotos',
      'ion': 'Ion',
      'crown': 'Krona',
      'echo': 'Odmev',
      'orbit': 'Orbita',
      'radiant': 'Sijaj',
      'solstice': 'Solsticij',
      'mirage': 'Fatamorgana',
      'nebula': 'Meglica',
      'photon': 'Foton',
      'celeste': 'Nebo',
      'equinox': 'Enakonočje',
      'lumen': 'Svetloba',
      'quasar': 'Kvazar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Krajec',
      'dusk': 'Mrak',
      'eclipse': 'Mrk',
      'tide': 'Plima',
      'selene': 'Polna luna',
      'noctis': 'Tema',
      'crescent': 'Krater',
      'velvet': 'Žamet',
      'indigo': 'Nočno modra',
      'twilight': 'Večer',
      'dream': 'Sanje',
      'misty': 'Meglena',
      'opal': 'Opal',
      'bluehour': 'Modra ura',
      'iris': 'Perunika',
      'astral': 'Zvezdnata',
      'rosemoon': 'Rožnata luna',
      'coral': 'Korala',
      'blush': 'Rdečica',
      'amethyst': 'Ametist',
      'lavender': 'Marmor',
      'marine': 'Morje',
      'lagoon': 'Zaliv',
      'mint': 'Vetrič',
      'jade': 'Žad',
      'pearl': 'Biser',
      'frost': 'Ivje',
      'silver': 'Srebro',
      'cloud': 'Bombaž',
      'moonstone': 'Mesečev kamen',
      'horizon': 'Obzorje',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Zlata',
      'cb692f6': 'Škrlatna',
      'cfde047': 'Limona',
      'cfbbf24': 'Sončnica',
      'cf59e0b': 'Jantar',
      'cd97706': 'Med',
      'cfdba74': 'Breskev',
      'cfb923c': 'Mandarina',
      'cf97316': 'Oranžna',
      'cff8a5b': 'Losos',
      'cfb7185': 'Vrtnica',
      'cfda4af': 'Puder roza',
      'cf472b6': 'Roza',
      'cf0abfc': 'Orhideja',
      'ce879f9': 'Fuksija',
      'cd8b4fe': 'Lila',
      'cc084fc': 'Ametist',
      'ca78bfa': 'Vijolica',
      'c8b5cf6': 'Grozdje',
      'ca5b4fc': 'Oblak',
      'c818cf8': 'Zimzelen',
      'c7c83fd': 'Perunika',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Ledeno modra',
      'c60a5fa': 'Nebesno modra',
      'c38bdf8': 'Morje',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Akvamarin',
      'c22d3ee': 'Turkizna',
      'c5eead4': 'Vodno zelena',
      'c2dd4bf': 'Laguna',
      'c14b8a6': 'Modrozelena',
      'c6ee7b7': 'Meta',
      'c86efac': 'Kalček',
      'ca3e635': 'Limeta',
      'cbef264': 'Pistacija',
      'cd9f99d': 'Čajno zelena',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x zvezdni prah · Oglej si oglas';

  @override
  String dustAdOffer(int dust) {
    return 'Oglej si oglas +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Dobiš zvezdni prah: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Nagrada podvojena: zvezdni prah +$dust.';
  }

  @override
  String get adUnavailable =>
      'Oglasa zdaj ni bilo mogoče naložiti. Poskusi znova čez nekaj časa.';

  @override
  String get privacyOptions => 'Možnosti zasebnosti';

  @override
  String get notEnoughDust =>
      'Nimaš dovolj zvezdnega prahu. Rešuj stopnje, da ga dobiš več.';

  @override
  String get noMistakes => 'Ni napak, tvoja plošča je na pravi poti.';

  @override
  String get alreadyChecked =>
      'To ploščo si že preveril. Najprej naredi novo potezo.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Zvezdni prah: $dust · Namigi: $hintTokens · Razveljavitve: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Namigi +$hints, Razveljavitve +$undos';
  }

  @override
  String get settings => 'Nastavitve';

  @override
  String get sfxVolume => 'Zvočni učinki';

  @override
  String get darkTheme => 'Temna tema';

  @override
  String get vibration => 'Vibriranje';

  @override
  String get language => 'Jezik';

  @override
  String get languageSoon => 'Kmalu';

  @override
  String get backToMenu => 'Nazaj v glavni meni';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Različica $version';
  }

  @override
  String get tutorial => 'Navodila';

  @override
  String get openTutorial => 'Odpri navodila';

  @override
  String get skip => 'Preskoči';

  @override
  String get start => 'Začni';

  @override
  String get tutorialWrong => 'Še ne, tapni še enkrat.';

  @override
  String get tutorialWell => 'Odlično!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tapni in postavi',
      'pair': 'Največ dve drug ob drugem',
      'lineFull': 'Pol zvezd, pol lun',
      'constraint': 'Znaka = in ×',
      'other': 'Pripravljen si!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Vsak tap spremeni polje: prazno → zvezda → luna. Postavi zvezdo v polje, ki sveti.',
      'pair': 'V vrstici ali stolpcu ne smejo stati trije enaki simboli drug ob drugem. Če se zatakneš, pomaga Namig: pritisni gumb Namig spodaj.',
      'lineFull': 'Vsaka vrstica in stolpec imata 3 zvezde in 3 lune. V to vrstico je pomotoma prišla četrta luna. Razveljavi razveljavi tvojo zadnjo potezo: pritisni gumb Razveljavi.',
      'constraint': 'Polja, povezana z =, so enaka, povezana z × pa različna. V tvojih zadnjih dveh potezah je napaka. Brez napak vrne ploščo v zadnje povsem pravilno stanje: pritisni gumb Brez napak.',
      'other': 'Vsako uganko rešiš le z logiko, brez ugibanja. Namig, Razveljavi in Brez napak so s tabo na vsaki stopnji. Zabavaj se!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Namig pokaže naslednji korak in zakaj: ob dveh označenih lunah ne more stati tretja. Postavi zvezdo v polje, ki sveti.',
      'lineFull': 'Luna je razveljavljena. Vrstica že ima 3 lune; kaj spada v zadnje polje?',
      'constraint': 'Napačne poteze so razveljavljene. Sosednje polje je luna in med njima je =; kaj spada v polje, ki sveti?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Pomočniki in nagrade';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Na vsaki stopnji imaš brezplačno: namigi $hints, razveljavitve $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Vsakih $every stopenj ob prvi rešitvi dobiš namige +$hints in razveljavitve +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Ko porabiš brezplačne uporabe in žetone, pomočniki stanejo zvezdni prah: namig $hint, razveljavitev $undo, Brez napak $rewind. Kupiš jih lahko tudi vnaprej na zavihku Pomočniki v trgovini.';
  }

  @override
  String get helperRuleCheck =>
      'Brez napak ne preveri iste plošče dvakrat; pred ponovno uporabo naredi novo potezo.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Prva rešitev nove stopnje prinese zvezdni prah: $reward, brez namigov še +$bonus. Izzivi prinesejo $multiplier× več.';
  }

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statSolved => 'Rešeno';

  @override
  String get statBest => 'Najboljši čas';

  @override
  String get statAverage => 'Povprečje';

  @override
  String get statNoHints => 'Rešeno brez namigov';

  @override
  String get statLevel => 'Trenutna stopnja';

  @override
  String get statTotal => 'Skupni čas';

  @override
  String get statHintsUsed => 'Porabljeni namigi';

  @override
  String get statFewestMoves => 'Najmanj potez';

  @override
  String get statAverageMoves => 'Povprečno potez';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (S$level)';
  }

  @override
  String get newRecord => 'Nov rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Še ni rešenih stopenj. Statistika se bo pojavila tukaj po prvi stopnji.';

  @override
  String get rule1 =>
      'V vsako polje postavi zvezdo ali luno. Vsak tap ga spremeni: prazno → zvezda → luna → prazno.';

  @override
  String get rule2 =>
      'V vrstici ali stolpcu lahko stojita drug ob drugem največ dva enaka simbola.';

  @override
  String get rule3 => 'Vsaka vrstica in stolpec imata 3 zvezde in 3 lune.';

  @override
  String get rule4 =>
      'Polja, povezana z =, morajo biti enaka, povezana z × pa različna.';

  @override
  String get rule5 =>
      'Vsako uganko lahko rešiš le z logiko, brez ugibanja. Če se zatakneš, ti Namig pokaže naslednji korak in zakaj.';

  @override
  String get hintThreeInARow =>
      'Trije enaki simboli ne smejo stati drug ob drugem. Spremeni eno od označenih polj.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'i vrstici',
      'other': 'em stolpcu',
    });
    return 'Vsaka vrstica in stolpec morata imeti 3 zvezde in 3 lune. V označen$_temp0 je tega simbola preveč.';
  }

  @override
  String get hintSameBroken => 'Polja, povezana z =, morajo imeti isti simbol.';

  @override
  String get hintDifferentBroken =>
      'Polja, povezana z ×, morajo imeti različna simbola.';

  @override
  String get hintWrongCell =>
      'Označeno polje je napačno. Zdaj ni kršeno nobeno pravilo, a s tem simbolom uganke ni mogoče rešiti. Počisti polje.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'zvezda',
      'other': 'luna',
    });
    return 'V označenem polju mora biti $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'zvezdi',
      'other': 'luni',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvezda',
      'other': 'luna',
    });
    return 'Drug ob drugem stojita dva simbola: $_temp0. Trije enaki zapored niso dovoljeni, zato mora biti v označenem polju $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'zvezdi',
      'other': 'luni',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvezda',
      'other': 'luna',
    });
    return 'Med dvema enakima simboloma ($_temp0) je le eno prazno polje. Enak simbol tam bi dal tri zapored, zato mora biti v označenem polju $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'zvezda',
      'other': 'luna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvezda',
      'other': 'luna',
    });
    return 'Znak = pomeni, da sta polji enaki. V sosednjem polju je $_temp0, zato mora biti tudi v označenem polju $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'zvezda',
      'other': 'luna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvezda',
      'other': 'luna',
    });
    return 'Znak × pomeni, da sta polji različni. V sosednjem polju je $_temp0, zato mora biti v označenem polju $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Ta vrstica',
      'other': 'Ta stolpec',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'zvezde',
      'other': 'lune',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'zvezde',
      'other': 'lune',
    });
    return '$_temp0 že ima 3 simbole: $_temp1. V preostalih poljih morajo biti $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'te vrstice',
      'other': 'tega stolpca',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvezda',
      'other': 'luna',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'vrstici',
      'other': 'stolpcu',
    });
    return 'Vsak pravilen način izpolnitve $_temp0 postavi v označeno polje: $_temp1. Premisli prazna polja in znake v $_temp2 skupaj.';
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
