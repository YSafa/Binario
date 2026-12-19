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
  String get daily => 'Dnevna uganka';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Dnevna uganka · $difficulty';
  }

  @override
  String get continueDaily => 'Nadaljuj dnevno uganko';

  @override
  String todaysRanking(int rank) {
    return 'Današnja uvrstitev · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Nova uganka čez $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Lahka';

  @override
  String get difficultyMedium => 'Srednja';

  @override
  String get difficultyHard => 'Težka';

  @override
  String get dailyLabel => 'Dnevna';

  @override
  String get dailyStartBody =>
      'Šteje samo tvoj prvi poskus. Ko zapustiš uganko, se čas ustavi.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Pomočniki v tej uganki: Namig ×$hints, Razveljavi ×$undos. Brez napak ni na voljo.';
  }

  @override
  String get dailyStart => 'Začni';

  @override
  String get dailyOfflineTitle => 'Ni interneta';

  @override
  String get dailyOfflineBody =>
      'Dnevna uganka potrebuje internetno povezavo. Poskusi znova, ko boš na spletu.';

  @override
  String get dailyNotReady =>
      'Današnja uganka še ni pripravljena. Poskusi malo kasneje.';

  @override
  String get dailyClosed =>
      'Uganka tega dne je zaprta. Naslednja se začne ob 00:00 UTC.';

  @override
  String get dailyFailed => 'Nekaj je šlo narobe. Poskusi malo kasneje.';

  @override
  String get dailyHelperUsedUp =>
      'Tega pomočnika si v današnji uganki že porabil.';

  @override
  String get profileNameTitle => 'Ime profila';

  @override
  String profileNameBody(int min, int max) {
    return 'To ime bodo drugi videli na lestvici. $min–$max črk ali števk, med besedami po en presledek.';
  }

  @override
  String get profileNameHint => 'Tvoje ime';

  @override
  String get profileNameInvalid => 'To ime ne ustreza pravilom.';

  @override
  String get save => 'Shrani';

  @override
  String get dailySending => 'Pošiljam tvoj rezultat…';

  @override
  String get dailySendFailed =>
      'Rezultata ni bilo mogoče poslati. Poslan bo, ko boš na spletu.';

  @override
  String get retry => 'Poskusi znova';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Tvoje mesto: $rank od $players';
  }

  @override
  String get leaderboard => 'Lestvica';

  @override
  String get leaderboardToday => 'Danes';

  @override
  String get leaderboardYesterday => 'Včeraj';

  @override
  String get leaderboardNote => 'Dan se zamenja ob 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Nihče je še ni rešil.';

  @override
  String get leaderboardNotPlayed => 'Uganke tega dne nisi rešil.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Nagrade za prve 3 (zvezdni prah): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Dnevni niz';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dni',
      few: '$n dnevi',
      two: '$n dneva',
      one: '$n dan',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Zamrznitve: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Reši dnevno uganko vsak dan in tvoj niz bo rasel. Zamrznitev reši zamujeni dan, a niza ne podaljša. Vsakih $week dni dobiš +$bonus zvezdnega prahu.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Reši še toliko dnevnih ugank za zamrznitev: $solves.';
  }

  @override
  String get streakFreezeFull =>
      'Zamrznitev imaš polno. Nova se začne nabirati, ko eno porabiš.';

  @override
  String get prizeTitle => 'Čestitke!';

  @override
  String prizeBody(int rank, int dust) {
    return 'V včerajšnji dnevni uganki si bil #$rank! +$dust zvezdnega prahu';
  }

  @override
  String get freezeName => 'Zamrznitev niza';

  @override
  String freezeInfo(int max) {
    return 'Ohrani tvoj dnevni niz, ko zamudiš dan. Imaš jih lahko največ $max.';
  }

  @override
  String get freezeBuy => 'Kupi';

  @override
  String freezeConfirm(int price) {
    return 'Kupiš 1 zamrznitev niza? Zvezdni prah: $price';
  }

  @override
  String get freezeBought => 'Zamrznitev niza kupljena.';

  @override
  String get profileName => 'Ime profila';

  @override
  String get change => 'Spremeni';

  @override
  String freezeFull(int max) {
    return 'Zamrznitev imaš lahko največ $max.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Poveži';

  @override
  String get linkedGooglePlay => 'Povezano';

  @override
  String get linkedGooglePlayDone =>
      'Tvoj profil je povezan z Google Play. Poveži ga tudi na novem telefonu in tvoje ime, niz in napredek gredo s tabo.';

  @override
  String get linkedGooglePlaySwitched =>
      'Preklopljeno na profil tega računa Google Play.';

  @override
  String get linkFailed => 'Povezava z Google Play ni uspela. Poskusi znova.';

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
  String get unlinkTitle => 'Prekinem povezavo z Google Play?';

  @override
  String get unlinkBody =>
      'Napredek ostane na tem telefonu; shranjena igra v oblaku, ime in niz ostanejo pri računu Google Play. Če želiš zamenjati račun, ga najprej zamenjaj v aplikaciji Play Games, nato tukaj znova tapni Poveži.';

  @override
  String get unlink => 'Prekini povezavo';

  @override
  String get unlinkDone => 'Povezava z Google Play je prekinjena.';

  @override
  String get adFreeActive => 'Brez oglasov';

  @override
  String get redeemCode => 'Unovči kodo';

  @override
  String get redeemCodeBody =>
      'Vpiši kodo, ki si jo dobil. Vsaka koda deluje enkrat na račun.';

  @override
  String get redeem => 'Unovči';

  @override
  String get codeInvalid => 'Ta koda ni veljavna. Preveri črke.';

  @override
  String get codeAlreadyUsed => 'To kodo si že uporabil.';

  @override
  String get codeUsedUp => 'Ta koda je porabljena.';

  @override
  String get codeExpired => 'Ta koda je potekla.';

  @override
  String get codeOffline => 'Za unovčenje kode potrebuješ internet.';

  @override
  String get codeRedeemed => 'Koda unovčena';

  @override
  String codeRewardDust(int dust) {
    return 'Zvezdni prah +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Oglasi odstranjeni';

  @override
  String codeRewardItem(String name) {
    return 'Novo: $name';
  }

  @override
  String get codeRewardNothingNew => 'Vse, kar daje ta koda, že imaš.';

  @override
  String get codeAdFreeLinkTip =>
      'Poveži Google Play (Nastavitve) in igra brez oglasov gre s tabo tudi na nov telefon.';

  @override
  String get shopDust => 'Prah';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Zvezdni prah: $dustString';
  }

  @override
  String dustBonus(int percent) {
    return '$percent % več';
  }

  @override
  String get removeAds => 'Odstrani oglase';

  @override
  String get removeAdsBody =>
      'Nič več oglasov med stopnjami. Ostane pri tvojem Google računu, tudi na novem telefonu.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Dodan zvezdni prah: $dustString.';
  }

  @override
  String get storePending =>
      'Plačilo je v obdelavi. Dodano bo, ko bo opravljeno.';

  @override
  String get storeFailed => 'Nakup ni uspel. Poskusi znova.';

  @override
  String get storeUnavailable =>
      'Nakupi trenutno niso na voljo. Preveri, ali je Trgovina Google Play nameščena in posodobljena.';

  @override
  String get dailyReminder => 'Dnevni opomnik';

  @override
  String get reminderTitle => 'Nova dnevna uganka je pripravljena';

  @override
  String get reminderBody => 'Današnja uganka te čaka.';

  @override
  String reminderBodyStreak(int count) {
    return 'Ohrani svoj niz (dni: $count)!';
  }

  @override
  String get reminderAskTitle => 'Te jutri opomnimo?';

  @override
  String get reminderAskBody =>
      'Ko bo naslednja dnevna uganka pripravljena, ti lahko pošljemo obvestilo. V Nastavitvah ga lahko kadar koli izklopiš.';

  @override
  String get reminderAskYes => 'Ja, opomni me';

  @override
  String get reminderAskNo => 'Ne zdaj';

  @override
  String get reminderDenied =>
      'Obvestila za to aplikacijo so izklopljena. Vklopiš jih lahko v nastavitvah telefona.';

  @override
  String get cloudSaveTitle => 'Najdena shranjena igra v oblaku';

  @override
  String get cloudSaveBody =>
      'Ta račun Google Play ima shranjen drug napredek. Katerega želiš obdržati? Drugi bo zamenjan.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Oblak: Stopnja $level · zvezdni prah: $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Ta telefon: Stopnja $level · zvezdni prah: $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Oblak';

  @override
  String get cloudSaveUsePhone => 'Ta telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Shranjena igra iz oblaka naložena: Stopnja $level.';
  }

  @override
  String get deleteAccount => 'Izbriši moj račun';

  @override
  String get deleteAccountTitle => 'Izbrišem račun?';

  @override
  String get deleteAccountBody =>
      'Izbrisani bodo ime profila, niz, shranjena igra v oblaku in tvoje vrstice na lestvici. Napredek po stopnjah in zvezdni prah ostanejo na tem telefonu. Tega ni mogoče razveljaviti.';

  @override
  String get deleteAccountDone => 'Tvoj račun je izbrisan.';

  @override
  String get delete => 'Izbriši';

  @override
  String dailyServerError(String code) {
    return 'Na strežniku je šlo nekaj narobe ($code). Poskusi malo kasneje.';
  }
}
