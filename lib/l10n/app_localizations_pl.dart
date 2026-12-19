// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get subtitle => 'Łamigłówka logiczna z gwiazdami i księżycami';

  @override
  String get play => 'Graj';

  @override
  String get continueGame => 'Kontynuuj';

  @override
  String get howToPlay => 'Jak grać';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Wstecz';

  @override
  String level(int n) {
    return 'Poziom $n';
  }

  @override
  String playLevel(int n) {
    return 'Graj · Poziom $n';
  }

  @override
  String continueLevel(int n) {
    return 'Kontynuuj · Poziom $n';
  }

  @override
  String get levels => 'Poziomy';

  @override
  String get levelNotSolved => 'Jeszcze nierozwiązany';

  @override
  String get levelNoRecord =>
      'Ten poziom nie ma jeszcze rekordu. Rozwiąż go ponownie, aby zobaczyć go tutaj.';

  @override
  String get recordTime => 'Najlepszy czas';

  @override
  String get recordMoves => 'Najmniej ruchów';

  @override
  String get recordNoHints => 'Bez podpowiedzi';

  @override
  String get yes => 'Tak';

  @override
  String get no => 'Nie';

  @override
  String get cancel => 'Anuluj';

  @override
  String get abandonTitle => 'Niedokończony poziom';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Poziom $unfinished nie jest skończony. Zostawić go i otworzyć poziom $next? Postęp w niedokończonym poziomie przepadnie.';
  }

  @override
  String get challenge => 'Wyzwanie ✦';

  @override
  String get challengeBody =>
      'Ten poziom wymaga nieco więcej myślenia: być może trzeba będzie spojrzeć na cały wiersz lub kolumnę naraz.';

  @override
  String get time => 'Czas';

  @override
  String get moves => 'Ruchy';

  @override
  String get levelLabel => 'Poziom';

  @override
  String get hints => 'Podpowiedzi';

  @override
  String get winTitle => 'Łamigłówka rozwiązana';

  @override
  String get nextLevel => 'Następny poziom';

  @override
  String get mainMenu => 'Menu główne';

  @override
  String get hint => 'Podpowiedź';

  @override
  String get hintTitle => 'Podpowiedź';

  @override
  String get hintMistakeTitle => 'Jest błąd';

  @override
  String get applyHint => 'Wstaw';

  @override
  String get clearCell => 'Wyczyść';

  @override
  String get close => 'Zamknij';

  @override
  String get undo => 'Cofnij';

  @override
  String get restart => 'Od nowa';

  @override
  String get rewind => 'Bez błędów';

  @override
  String get dust => 'Gwiezdny pył';

  @override
  String get token => 'Żeton';

  @override
  String get free => 'Za darmo';

  @override
  String get shop => 'Sklep';

  @override
  String get shopThemes => 'Motywy';

  @override
  String get shopStars => 'Gwiazdy';

  @override
  String get shopMoons => 'Księżyce';

  @override
  String get shopColors => 'Kolory';

  @override
  String get helpers => 'Pomocnicy';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Podpowiedź',
      'undo': 'Cofnij',
      'other': 'Bez błędów',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Pokazuje następny krok i dlaczego; jeśli na planszy jest błąd, najpierw go.',
      'undo': 'Cofa twój ostatni ruch.',
      'other': 'Przywraca planszę do ostatniego całkowicie poprawnego stanu i cofa późniejsze ruchy.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Masz: $n';
  }

  @override
  String get all => 'Wszystko';

  @override
  String get confirmPurchase => 'Zakup';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Kup · $count × $name · pył: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name za gwiezdny pył: $price. Potwierdzasz?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Dodano: $count × $name.';
  }

  @override
  String get colorFor => 'Kolor:';

  @override
  String get forStars => 'Gwiazdy';

  @override
  String get forMoons => 'Księżyce';

  @override
  String get usedOnStars => 'na gwiazdach';

  @override
  String get usedOnMoons => 'na księżycach';

  @override
  String usedOn(String where) {
    return 'Używany $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'księżycach',
      'other': 'gwiazdach',
    });
    return 'Ten kolor jest używany na $_temp0. Gwiazdy i księżyce nie mogą mieć tego samego koloru.';
  }

  @override
  String get inventory => 'Ekwipunek';

  @override
  String get inUse => 'W użyciu';

  @override
  String get owned => 'Posiadany';

  @override
  String get use => 'Użyj';

  @override
  String buyFor(int price) {
    return 'Kup · gwiezdny pył: $price';
  }

  @override
  String get bought => 'Kupiono i używasz.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Wygląd: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Noc',
      'sunset': 'Zachód słońca',
      'ocean': 'Ocean',
      'forest': 'Las',
      'lavender': 'Lawenda',
      'aurora': 'Zorza polarna',
      'desert': 'Pustynia',
      'glacier': 'Lodowiec',
      'nebula': 'Galaktyka',
      'coral': 'Rafa',
      'midnight': 'Północ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Słońce',
      'nova': 'Błysk',
      'polar': 'Polarna',
      'vega': 'Wega',
      'halo': 'Aureola',
      'aurora': 'Brzask',
      'comet': 'Kometa',
      'zenith': 'Zenit',
      'ember': 'Żar',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Syriusz',
      'dawn': 'Świt',
      'pulse': 'Puls',
      'prism': 'Pryzmat',
      'cosmos': 'Kosmos',
      'flare': 'Płomień',
      'arctic': 'Mróz',
      'lotus': 'Lotos',
      'ion': 'Jon',
      'crown': 'Korona',
      'echo': 'Echo',
      'orbit': 'Orbita',
      'radiant': 'Blask',
      'solstice': 'Przesilenie',
      'mirage': 'Miraż',
      'nebula': 'Mgławica',
      'photon': 'Foton',
      'celeste': 'Niebo',
      'equinox': 'Równonoc',
      'lumen': 'Światło',
      'quasar': 'Kwazar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sierp',
      'dusk': 'Zmierzch',
      'eclipse': 'Zaćmienie',
      'tide': 'Przypływ',
      'selene': 'Pełnia',
      'noctis': 'Ciemność',
      'crescent': 'Krater',
      'velvet': 'Aksamit',
      'indigo': 'Granat nocy',
      'twilight': 'Wieczór',
      'dream': 'Sen',
      'misty': 'Mglisty',
      'opal': 'Opal',
      'bluehour': 'Niebieska godzina',
      'iris': 'Irys',
      'astral': 'Gwiaździsty',
      'rosemoon': 'Różany księżyc',
      'coral': 'Koral',
      'blush': 'Rumieniec',
      'amethyst': 'Ametyst',
      'lavender': 'Marmur',
      'marine': 'Morze',
      'lagoon': 'Zatoczka',
      'mint': 'Bryza',
      'jade': 'Jadeit',
      'pearl': 'Perła',
      'frost': 'Szron',
      'silver': 'Srebro',
      'cloud': 'Bawełna',
      'moonstone': 'Kamień księżycowy',
      'horizon': 'Horyzont',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Złoty',
      'cb692f6': 'Purpurowy',
      'cfde047': 'Cytrynowy',
      'cfbbf24': 'Słonecznikowy',
      'cf59e0b': 'Bursztynowy',
      'cd97706': 'Miodowy',
      'cfdba74': 'Brzoskwiniowy',
      'cfb923c': 'Mandarynkowy',
      'cf97316': 'Pomarańczowy',
      'cff8a5b': 'Łososiowy',
      'cfb7185': 'Różany',
      'cfda4af': 'Pudrowy róż',
      'cf472b6': 'Różowy',
      'cf0abfc': 'Orchideowy',
      'ce879f9': 'Fuksja',
      'cd8b4fe': 'Liliowy',
      'cc084fc': 'Ametystowy',
      'ca78bfa': 'Fiołkowy',
      'c8b5cf6': 'Winogronowy',
      'ca5b4fc': 'Chmurka',
      'c818cf8': 'Barwinkowy',
      'c7c83fd': 'Irysowy',
      'c6366f1': 'Indygo',
      'c93c5fd': 'Lodowy błękit',
      'c60a5fa': 'Błękit nieba',
      'c38bdf8': 'Morski',
      'c0ea5e9': 'Szafirowy',
      'c67e8f9': 'Akwamaryna',
      'c22d3ee': 'Turkusowy',
      'c5eead4': 'Wodna zieleń',
      'c2dd4bf': 'Lagunowy',
      'c14b8a6': 'Morska zieleń',
      'c6ee7b7': 'Miętowy',
      'c86efac': 'Kiełek',
      'ca3e635': 'Limonkowy',
      'cbef264': 'Pistacjowy',
      'cd9f99d': 'Herbaciana zieleń',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x gwiezdny pył · Obejrzyj reklamę';

  @override
  String dustAdOffer(int dust) {
    return 'Obejrzyj reklamę +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Zdobywasz gwiezdny pył: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Nagroda podwojona: gwiezdny pył +$dust.';
  }

  @override
  String get adUnavailable =>
      'Nie udało się teraz wczytać reklamy. Spróbuj ponownie za chwilę.';

  @override
  String get privacyOptions => 'Opcje prywatności';

  @override
  String get notEnoughDust =>
      'Masz za mało gwiezdnego pyłu. Rozwiązuj poziomy, aby zdobyć więcej.';

  @override
  String get noMistakes => 'Brak błędów, plansza idzie dobrze.';

  @override
  String get alreadyChecked =>
      'Ta plansza była już sprawdzona. Najpierw wykonaj nowy ruch.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Gwiezdny pył: $dust · Podpowiedzi: $hintTokens · Cofnięcia: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Podpowiedzi +$hints, Cofnięcia +$undos';
  }

  @override
  String get settings => 'Ustawienia';

  @override
  String get sfxVolume => 'Efekty dźwiękowe';

  @override
  String get darkTheme => 'Ciemny motyw';

  @override
  String get vibration => 'Wibracje';

  @override
  String get language => 'Język';

  @override
  String get languageSoon => 'Wkrótce';

  @override
  String get backToMenu => 'Wróć do menu głównego';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Wersja $version';
  }

  @override
  String get tutorial => 'Samouczek';

  @override
  String get openTutorial => 'Otwórz samouczek';

  @override
  String get skip => 'Pomiń';

  @override
  String get start => 'Zacznij';

  @override
  String get tutorialWrong => 'Jeszcze nie, dotknij jeszcze raz.';

  @override
  String get tutorialWell => 'Świetnie!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Dotknij, aby wstawić',
      'pair': 'Najwyżej dwa obok siebie',
      'lineFull': 'Pół gwiazd, pół księżyców',
      'constraint': 'Znaki = i ×',
      'other': 'Gotowe!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Każde dotknięcie pola zmienia je: puste → gwiazda → księżyc. Wstaw gwiazdę w świecące pole.',
      'pair': 'W wierszu ani kolumnie nie mogą stać trzy takie same symbole obok siebie. Gdy utkniesz, pomoże Podpowiedź: naciśnij przycisk Podpowiedź poniżej.',
      'lineFull': 'Każdy wiersz i kolumna ma 3 gwiazdy i 3 księżyce. W tym wierszu przez pomyłkę postawiono czwarty księżyc. Cofnij cofa twój ostatni ruch: naciśnij przycisk Cofnij.',
      'constraint': 'Pola połączone znakiem = są takie same, połączone znakiem × różne. W twoich dwóch ostatnich ruchach jest błąd. Bez błędów przywraca planszę do ostatniego całkowicie poprawnego stanu: naciśnij przycisk Bez błędów.',
      'other': 'Każdą łamigłówkę da się rozwiązać samą logiką, bez zgadywania. Podpowiedź, Cofnij i Bez błędów są z tobą na każdym poziomie. Miłej zabawy!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Podpowiedź pokazuje następny krok i dlaczego: obok dwóch zaznaczonych księżyców nie może stać trzeci. Wstaw gwiazdę w świecące pole.',
      'lineFull': 'Księżyc został cofnięty. Wiersz ma już 3 księżyce; co powinno być w ostatnim polu?',
      'constraint': 'Błędne ruchy zostały cofnięte. Sąsiednie pole to księżyc i między nimi jest =; co powinno być w świecącym polu?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Pomocnicy i nagrody';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Na każdym poziomie masz za darmo: podpowiedzi $hints, cofnięcia $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Co $every poziomów, przy pierwszym rozwiązaniu, dostajesz podpowiedzi +$hints i cofnięcia +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Gdy skończą się darmowe użycia i żetony, pomocnicy kosztują gwiezdny pył: podpowiedź $hint, cofnięcie $undo, Bez błędów $rewind. Możesz też kupić je wcześniej w zakładce Pomocnicy w sklepie.';
  }

  @override
  String get helperRuleCheck =>
      'Bez błędów nie sprawdza dwa razy tej samej planszy; wykonaj nowy ruch, zanim użyjesz go ponownie.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Pierwsze rozwiązanie nowego poziomu daje gwiezdny pył: $reward, a bez podpowiedzi jeszcze +$bonus. Wyzwania dają $multiplier× więcej.';
  }

  @override
  String get statsTitle => 'Statystyki';

  @override
  String get statSolved => 'Rozwiązane';

  @override
  String get statBest => 'Najlepszy czas';

  @override
  String get statAverage => 'Średnio';

  @override
  String get statNoHints => 'Rozwiązane bez podpowiedzi';

  @override
  String get statLevel => 'Obecny poziom';

  @override
  String get statTotal => 'Łączny czas';

  @override
  String get statHintsUsed => 'Użyte podpowiedzi';

  @override
  String get statFewestMoves => 'Najmniej ruchów';

  @override
  String get statAverageMoves => 'Średnio ruchów';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (P$level)';
  }

  @override
  String get newRecord => 'Nowy rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Brak rozwiązanych poziomów. Statystyki pojawią się tutaj po ukończeniu pierwszego poziomu.';

  @override
  String get rule1 =>
      'W każde pole wstaw gwiazdę albo księżyc. Każde dotknięcie zmienia je: puste → gwiazda → księżyc → puste.';

  @override
  String get rule2 =>
      'W wierszu lub kolumnie mogą stać obok siebie najwyżej dwa takie same symbole.';

  @override
  String get rule3 => 'Każdy wiersz i kolumna ma 3 gwiazdy i 3 księżyce.';

  @override
  String get rule4 =>
      'Pola połączone znakiem = muszą być takie same, połączone znakiem × różne.';

  @override
  String get rule5 =>
      'Każdą łamigłówkę da się rozwiązać samą logiką, bez zgadywania. Gdy utkniesz, Podpowiedź pokaże następny krok i dlaczego.';

  @override
  String get hintThreeInARow =>
      'Trzy takie same symbole nie mogą stać obok siebie. Zmień jedno z zaznaczonych pól.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'wierszu',
      'other': 'kolumnie',
    });
    return 'Każdy wiersz i kolumna musi mieć 3 gwiazdy i 3 księżyce. W zaznaczonym $_temp0 jest za dużo tego symbolu.';
  }

  @override
  String get hintSameBroken =>
      'Pola połączone znakiem = muszą mieć ten sam symbol.';

  @override
  String get hintDifferentBroken =>
      'Pola połączone znakiem × muszą mieć różne symbole.';

  @override
  String get hintWrongCell =>
      'Zaznaczone pole jest błędne. Teraz żadna reguła nie jest złamana, ale z tym symbolem łamigłówki nie da się rozwiązać. Wyczyść pole.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'gwiazda',
      'other': 'księżyc',
    });
    return 'W zaznaczonym polu musi być $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'gwiazdy',
      'other': 'księżyce',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'gwiazda',
      'other': 'księżyc',
    });
    return 'Obok siebie stoją dwa symbole: $_temp0. Trzy takie w rzędzie są niedozwolone, więc w zaznaczonym polu musi być $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'gwiazdy',
      'other': 'księżyce',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'gwiazda',
      'other': 'księżyc',
    });
    return 'Między dwoma symbolami ($_temp0) jest jedno wolne pole. Taki sam symbol w tym miejscu dałby trzy w rzędzie, więc w zaznaczonym polu musi być $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'gwiazda',
      'other': 'księżyc',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'gwiazda',
      'other': 'księżyc',
    });
    return 'Znak = oznacza, że oba pola są takie same. W sąsiednim polu jest $_temp0, więc w zaznaczonym polu też musi być $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'gwiazda',
      'other': 'księżyc',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'gwiazda',
      'other': 'księżyc',
    });
    return 'Znak × oznacza, że oba pola są różne. W sąsiednim polu jest $_temp0, więc w zaznaczonym polu musi być $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Ten wiersz',
      'other': 'Ta kolumna',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'gwiazdy',
      'other': 'księżyce',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'gwiazdy',
      'other': 'księżyce',
    });
    return '$_temp0 ma już 3 symbole: $_temp1. W pozostałych polach muszą być $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'tego wiersza',
      'other': 'tej kolumny',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'gwiazda',
      'other': 'księżyc',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'wierszu',
      'other': 'kolumnie',
    });
    return 'Każdy zgodny z regułami sposób wypełnienia $_temp0 daje w zaznaczonym polu: $_temp1. Przemyśl razem wolne pola i znaki w $_temp2.';
  }

  @override
  String get daily => 'Zagadka dnia';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Zagadka dnia · $difficulty';
  }

  @override
  String get continueDaily => 'Kontynuuj zagadkę dnia';

  @override
  String todaysRanking(int rank) {
    return 'Dzisiejszy ranking · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Nowa zagadka za $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours godz. $minutes min';
  }

  @override
  String get difficultyEasy => 'Łatwa';

  @override
  String get difficultyMedium => 'Średnia';

  @override
  String get difficultyHard => 'Trudna';

  @override
  String get dailyLabel => 'Dzienna';

  @override
  String get dailyStartBody =>
      'Liczy się tylko pierwsza próba. Czas stoi, gdy wyjdziesz z zagadki.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Pomocnicy w tej zagadce: Podpowiedź ×$hints, Cofnij ×$undos. Bez błędów niedostępne.';
  }

  @override
  String get dailyStart => 'Start';

  @override
  String get dailyOfflineTitle => 'Brak internetu';

  @override
  String get dailyOfflineBody =>
      'Zagadka dnia wymaga połączenia z internetem. Spróbuj ponownie, gdy będziesz online.';

  @override
  String get dailyNotReady =>
      'Dzisiejsza zagadka nie jest jeszcze gotowa. Spróbuj trochę później.';

  @override
  String get dailyClosed =>
      'Zagadka tego dnia jest zamknięta. Następna startuje o 00:00 UTC.';

  @override
  String get dailyFailed => 'Coś poszło nie tak. Spróbuj trochę później.';

  @override
  String get dailyHelperUsedUp =>
      'Ten pomocnik jest już wykorzystany w dzisiejszej zagadce.';

  @override
  String get profileNameTitle => 'Nazwa profilu';

  @override
  String profileNameBody(int min, int max) {
    return 'Inni zobaczą tę nazwę w rankingu. $min–$max liter lub cyfr, pojedyncze spacje między słowami.';
  }

  @override
  String get profileNameHint => 'Twoja nazwa';

  @override
  String get profileNameInvalid => 'Ta nazwa nie spełnia zasad.';

  @override
  String get save => 'Zapisz';

  @override
  String get dailySending => 'Wysyłanie wyniku…';

  @override
  String get dailySendFailed =>
      'Nie udało się wysłać wyniku. Zostanie wysłany, gdy będziesz online.';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Twoje miejsce: $rank z $players';
  }

  @override
  String get leaderboard => 'Ranking';

  @override
  String get leaderboardToday => 'Dziś';

  @override
  String get leaderboardYesterday => 'Wczoraj';

  @override
  String get leaderboardNote => 'Dzień zmienia się o 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Nikt jeszcze jej nie rozwiązał.';

  @override
  String get leaderboardNotPlayed => 'Nie rozwiązałeś zagadki tego dnia.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Nagrody dla pierwszej trójki (gwiezdny pył): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Seria dzienna';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dnia',
      many: '$n dni',
      few: '$n dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Zamrożenia: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Rozwiązuj zagadkę dnia codziennie, aby wydłużać serię. Zamrożenie ratuje opuszczony dzień, ale nie wydłuża serii. Co $week dni dostajesz +$bonus gwiezdnego pyłu.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Rozwiąż jeszcze $solves zagadek dnia, aby zdobyć zamrożenie.';
  }

  @override
  String get streakFreezeFull =>
      'Masz komplet zamrożeń. Nowe zacznie się zbierać, gdy jakieś wykorzystasz.';

  @override
  String get prizeTitle => 'Gratulacje!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Zająłeś miejsce #$rank we wczorajszej zagadce dnia! +$dust gwiezdnego pyłu';
  }

  @override
  String get freezeName => 'Zamrożenie serii';

  @override
  String freezeInfo(int max) {
    return 'Chroni twoją serię, gdy opuścisz dzień. Możesz mieć najwyżej $max.';
  }

  @override
  String get freezeBuy => 'Kup';

  @override
  String freezeConfirm(int price) {
    return 'Kupić 1 zamrożenie serii? Gwiezdny pył: $price';
  }

  @override
  String get freezeBought => 'Kupiono zamrożenie serii.';

  @override
  String get profileName => 'Nazwa profilu';

  @override
  String get change => 'Zmień';

  @override
  String freezeFull(int max) {
    return 'Możesz mieć najwyżej $max zamrożeń.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Połącz';

  @override
  String get linkedGooglePlay => 'Połączono';

  @override
  String get linkedGooglePlayDone =>
      'Twój profil jest połączony z Google Play. Połącz go też na nowym telefonie, a twoja nazwa, seria i postępy przejdą razem z tobą.';

  @override
  String get linkedGooglePlaySwitched =>
      'Przełączono na profil tego konta Google Play.';

  @override
  String get linkFailed =>
      'Nie udało się połączyć z Google Play. Spróbuj ponownie.';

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
  String get unlinkTitle => 'Odłączyć Google Play?';

  @override
  String get unlinkBody =>
      'Postępy zostają na tym telefonie; zapis w chmurze, nazwa i seria zostają na koncie Google Play. Aby zmienić konto, najpierw zmień je w aplikacji Play Games, a potem znów dotknij tu Połącz.';

  @override
  String get unlink => 'Odłącz';

  @override
  String get unlinkDone => 'Google Play odłączono.';

  @override
  String get adFreeActive => 'Bez reklam';

  @override
  String get redeemCode => 'Użyj kodu';

  @override
  String get redeemCodeBody =>
      'Wpisz otrzymany kod. Każdy kod działa raz na konto.';

  @override
  String get redeem => 'Użyj';

  @override
  String get codeInvalid => 'Ten kod jest nieprawidłowy. Sprawdź litery.';

  @override
  String get codeAlreadyUsed => 'Ten kod został już przez ciebie użyty.';

  @override
  String get codeUsedUp => 'Limit użyć tego kodu się wyczerpał.';

  @override
  String get codeExpired => 'Ten kod wygasł.';

  @override
  String get codeOffline => 'Do użycia kodu potrzebny jest internet.';

  @override
  String get codeRedeemed => 'Kod użyty';

  @override
  String codeRewardDust(int dust) {
    return 'Gwiezdny pył +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklamy usunięte';

  @override
  String codeRewardItem(String name) {
    return 'Nowość: $name';
  }

  @override
  String get codeRewardNothingNew => 'Masz już wszystko, co daje ten kod.';

  @override
  String get codeAdFreeLinkTip =>
      'Połącz Google Play (Ustawienia), a brak reklam przejdzie z tobą na nowy telefon.';

  @override
  String get shopDust => 'Pył';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Gwiezdny pył: $dustString';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% więcej';
  }

  @override
  String get removeAds => 'Usuń reklamy';

  @override
  String get removeAdsBody =>
      'Koniec reklam między poziomami. Zostaje na twoim koncie Google, także na nowym telefonie.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Dodano gwiezdny pył: $dustString.';
  }

  @override
  String get storePending =>
      'Płatność w toku. Zostanie dodane, gdy tylko przejdzie.';

  @override
  String get storeFailed => 'Zakup się nie powiódł. Spróbuj ponownie.';

  @override
  String get storeUnavailable =>
      'Zakupy są teraz niedostępne. Upewnij się, że Sklep Google Play jest zainstalowany i aktualny.';

  @override
  String get dailyReminder => 'Codzienne przypomnienie';

  @override
  String get reminderTitle => 'Nowa zagadka dnia jest gotowa';

  @override
  String get reminderBody => 'Dzisiejsza zagadka czeka na ciebie.';

  @override
  String reminderBodyStreak(int count) {
    return 'Podtrzymaj swoją serię ($count dni)!';
  }

  @override
  String get reminderAskTitle => 'Przypomnieć ci jutro?';

  @override
  String get reminderAskBody =>
      'Możemy wysłać powiadomienie, gdy następna zagadka dnia będzie gotowa. W każdej chwili wyłączysz to w Ustawieniach.';

  @override
  String get reminderAskYes => 'Tak, przypomnij';

  @override
  String get reminderAskNo => 'Nie teraz';

  @override
  String get reminderDenied =>
      'Powiadomienia tej aplikacji są wyłączone. Możesz je włączyć w ustawieniach telefonu.';

  @override
  String get cloudSaveTitle => 'Znaleziono zapis w chmurze';

  @override
  String get cloudSaveBody =>
      'To konto Google Play ma zapisane inne postępy. Które chcesz zachować? Drugie zostanie zastąpione.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Chmura: Poziom $level · gwiezdny pył: $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Ten telefon: Poziom $level · gwiezdny pył: $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Chmura';

  @override
  String get cloudSaveUsePhone => 'Ten telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Wczytano zapis z chmury: Poziom $level.';
  }

  @override
  String get deleteAccount => 'Usuń moje konto';

  @override
  String get deleteAccountTitle => 'Usunąć konto?';

  @override
  String get deleteAccountBody =>
      'Twoja nazwa profilu, seria, zapis w chmurze i wpisy w rankingu zostaną usunięte. Postępy w poziomach i gwiezdny pył zostają na tym telefonie. Tego nie można cofnąć.';

  @override
  String get deleteAccountDone => 'Twoje konto zostało usunięte.';

  @override
  String get delete => 'Usuń';

  @override
  String dailyServerError(String code) {
    return 'Wystąpił błąd serwera ($code). Spróbuj trochę później.';
  }
}
