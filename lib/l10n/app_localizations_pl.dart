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
