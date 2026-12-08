// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get subtitle => 'Logická hádanka s hvězdami a měsíci';

  @override
  String get play => 'Hrát';

  @override
  String get continueGame => 'Pokračovat';

  @override
  String get howToPlay => 'Jak hrát';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Zpět';

  @override
  String level(int n) {
    return 'Úroveň $n';
  }

  @override
  String playLevel(int n) {
    return 'Hrát · Úroveň $n';
  }

  @override
  String continueLevel(int n) {
    return 'Pokračovat · Úroveň $n';
  }

  @override
  String get levels => 'Úrovně';

  @override
  String get levelNotSolved => 'Zatím nevyřešeno';

  @override
  String get levelNoRecord =>
      'Tato úroveň zatím nemá rekord. Vyřeš ji znovu a uvidíš ho tady.';

  @override
  String get recordTime => 'Nejlepší čas';

  @override
  String get recordMoves => 'Nejméně tahů';

  @override
  String get recordNoHints => 'Bez nápověd';

  @override
  String get yes => 'Ano';

  @override
  String get no => 'Ne';

  @override
  String get cancel => 'Zrušit';

  @override
  String get abandonTitle => 'Rozehraná úroveň';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Úroveň $unfinished není dokončená. Opustit ji a otevřít úroveň $next? Postup v rozehrané úrovni se ztratí.';
  }

  @override
  String get challenge => 'Výzva ✦';

  @override
  String get challengeBody =>
      'Tato úroveň vyžaduje trochu víc přemýšlení: možná budeš muset sledovat celý řádek nebo sloupec najednou.';

  @override
  String get time => 'Čas';

  @override
  String get moves => 'Tahy';

  @override
  String get levelLabel => 'Úroveň';

  @override
  String get hints => 'Nápovědy';

  @override
  String get winTitle => 'Hádanka vyřešena';

  @override
  String get nextLevel => 'Další úroveň';

  @override
  String get mainMenu => 'Hlavní nabídka';

  @override
  String get hint => 'Nápověda';

  @override
  String get hintTitle => 'Nápověda';

  @override
  String get hintMistakeTitle => 'Je tu chyba';

  @override
  String get applyHint => 'Vložit';

  @override
  String get clearCell => 'Vymazat';

  @override
  String get close => 'Zavřít';

  @override
  String get undo => 'Zpět';

  @override
  String get restart => 'Znovu';

  @override
  String get rewind => 'Bez chyb';

  @override
  String get dust => 'Hvězdný prach';

  @override
  String get token => 'Žeton';

  @override
  String get free => 'Zdarma';

  @override
  String get shop => 'Obchod';

  @override
  String get shopThemes => 'Motivy';

  @override
  String get shopStars => 'Hvězdy';

  @override
  String get shopMoons => 'Měsíce';

  @override
  String get shopColors => 'Barvy';

  @override
  String get helpers => 'Pomocníci';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Nápověda',
      'undo': 'Zpět',
      'other': 'Bez chyb',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint':
          'Ukáže další krok a proč; pokud je na hrací ploše chyba, nejdřív ji.',
      'undo': 'Vrátí tvůj poslední tah.',
      'other': 'Vrátí hrací plochu do posledního zcela správného stavu a zruší pozdější tahy.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Máš: $n';
  }

  @override
  String get all => 'Vše';

  @override
  String get confirmPurchase => 'Nákup';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Koupit · $count × $name · prach: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name za hvězdný prach: $price. Potvrdit?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Přidáno: $count × $name.';
  }

  @override
  String get colorFor => 'Barva:';

  @override
  String get forStars => 'Hvězdy';

  @override
  String get forMoons => 'Měsíce';

  @override
  String get usedOnStars => 'na hvězdách';

  @override
  String get usedOnMoons => 'na měsících';

  @override
  String usedOn(String where) {
    return 'Použito $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'měsících',
      'other': 'hvězdách',
    });
    return 'Tato barva je použita na $_temp0. Hvězdy a měsíce nemohou mít stejnou barvu.';
  }

  @override
  String get inventory => 'Inventář';

  @override
  String get inUse => 'Používá se';

  @override
  String get owned => 'Vlastníš';

  @override
  String get use => 'Použít';

  @override
  String buyFor(int price) {
    return 'Koupit · hvězdný prach: $price';
  }

  @override
  String get bought => 'Koupeno a používá se.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Vzhled: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Noc',
      'sunset': 'Západ slunce',
      'ocean': 'Oceán',
      'forest': 'Les',
      'lavender': 'Levandule',
      'aurora': 'Polární záře',
      'desert': 'Poušť',
      'glacier': 'Ledovec',
      'nebula': 'Galaxie',
      'coral': 'Útes',
      'midnight': 'Půlnoc',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Slunce',
      'nova': 'Jiskra',
      'polar': 'Polárka',
      'vega': 'Vega',
      'halo': 'Svatozář',
      'aurora': 'Svítání',
      'comet': 'Kometa',
      'zenith': 'Zenit',
      'ember': 'Žhavý uhlík',
      'astra': 'Astra',
      'lyra': 'Lyra',
      'sirius': 'Sírius',
      'dawn': 'Rozbřesk',
      'pulse': 'Puls',
      'prism': 'Hranol',
      'cosmos': 'Kosmos',
      'flare': 'Plamen',
      'arctic': 'Mráz',
      'lotus': 'Lotos',
      'ion': 'Ion',
      'crown': 'Koruna',
      'echo': 'Ozvěna',
      'orbit': 'Oběžná dráha',
      'radiant': 'Záře',
      'solstice': 'Slunovrat',
      'mirage': 'Fata morgána',
      'nebula': 'Mlhovina',
      'photon': 'Foton',
      'celeste': 'Nebe',
      'equinox': 'Rovnodennost',
      'lumen': 'Světlo',
      'quasar': 'Kvasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Srpek',
      'dusk': 'Soumrak',
      'eclipse': 'Zatmění',
      'tide': 'Příliv',
      'selene': 'Úplněk',
      'noctis': 'Tma',
      'crescent': 'Kráter',
      'velvet': 'Samet',
      'indigo': 'Noční modř',
      'twilight': 'Večer',
      'dream': 'Sen',
      'misty': 'Mlžný',
      'opal': 'Opál',
      'bluehour': 'Modrá hodinka',
      'iris': 'Kosatec',
      'astral': 'Hvězdnatý',
      'rosemoon': 'Růžový měsíc',
      'coral': 'Korál',
      'blush': 'Ruměnec',
      'amethyst': 'Ametyst',
      'lavender': 'Mramor',
      'marine': 'Moře',
      'lagoon': 'Zátoka',
      'mint': 'Vánek',
      'jade': 'Nefrit',
      'pearl': 'Perla',
      'frost': 'Jinovatka',
      'silver': 'Stříbro',
      'cloud': 'Bavlna',
      'moonstone': 'Měsíční kámen',
      'horizon': 'Obzor',
      'aether': 'Éter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Zlatá',
      'cb692f6': 'Purpurová',
      'cfde047': 'Citronová',
      'cfbbf24': 'Slunečnicová',
      'cf59e0b': 'Jantarová',
      'cd97706': 'Medová',
      'cfdba74': 'Broskvová',
      'cfb923c': 'Mandarinková',
      'cf97316': 'Oranžová',
      'cff8a5b': 'Lososová',
      'cfb7185': 'Růžová',
      'cfda4af': 'Pudrová',
      'cf472b6': 'Sytě růžová',
      'cf0abfc': 'Orchidejová',
      'ce879f9': 'Fuchsiová',
      'cd8b4fe': 'Šeříková',
      'cc084fc': 'Ametystová',
      'ca78bfa': 'Fialková',
      'c8b5cf6': 'Hroznová',
      'ca5b4fc': 'Oblačná',
      'c818cf8': 'Barvínková',
      'c7c83fd': 'Kosatcová',
      'c6366f1': 'Indigová',
      'c93c5fd': 'Ledově modrá',
      'c60a5fa': 'Nebesky modrá',
      'c38bdf8': 'Mořská',
      'c0ea5e9': 'Safírová',
      'c67e8f9': 'Akvamarínová',
      'c22d3ee': 'Tyrkysová',
      'c5eead4': 'Vodově zelená',
      'c2dd4bf': 'Lagunová',
      'c14b8a6': 'Modrozelená',
      'c6ee7b7': 'Mátová',
      'c86efac': 'Výhonková',
      'ca3e635': 'Limetková',
      'cbef264': 'Pistáciová',
      'cd9f99d': 'Čajově zelená',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x hvězdný prach · Sledovat reklamu';

  @override
  String dustAdOffer(int dust) {
    return 'Sledovat reklamu +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Získáváš hvězdný prach: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Odměna zdvojnásobena: hvězdný prach +$dust.';
  }

  @override
  String get adUnavailable =>
      'Reklamu se teď nepodařilo načíst. Zkus to za chvíli znovu.';

  @override
  String get privacyOptions => 'Možnosti soukromí';

  @override
  String get notEnoughDust =>
      'Nemáš dost hvězdného prachu. Řeš úrovně a získáš další.';

  @override
  String get noMistakes => 'Žádné chyby, tvoje hrací plocha je na dobré cestě.';

  @override
  String get alreadyChecked =>
      'Tuto hrací plochu už jsi kontroloval. Nejdřív udělej nový tah.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Hvězdný prach: $dust · Nápovědy: $hintTokens · Zpět: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Nápovědy +$hints, Zpět +$undos';
  }

  @override
  String get settings => 'Nastavení';

  @override
  String get sfxVolume => 'Zvukové efekty';

  @override
  String get darkTheme => 'Tmavý motiv';

  @override
  String get vibration => 'Vibrace';

  @override
  String get language => 'Jazyk';

  @override
  String get languageSoon => 'Již brzy';

  @override
  String get backToMenu => 'Zpět do hlavní nabídky';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Verze $version';
  }

  @override
  String get tutorial => 'Výuka';

  @override
  String get openTutorial => 'Otevřít výuku';

  @override
  String get skip => 'Přeskočit';

  @override
  String get start => 'Začít';

  @override
  String get tutorialWrong => 'Ještě ne, klepni ještě jednou.';

  @override
  String get tutorialWell => 'Skvělé!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Klepni a vlož',
      'pair': 'Nejvýš dva vedle sebe',
      'lineFull': 'Půl hvězd, půl měsíců',
      'constraint': 'Znaky = a ×',
      'other': 'Jsi připraven!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Každé klepnutí políčko změní: prázdné → hvězda → měsíc. Vlož hvězdu do zářícího políčka.',
      'pair': 'V řádku ani sloupci nesmí být tři stejné symboly vedle sebe. Když se zasekneš, pomůže Nápověda: stiskni tlačítko Nápověda dole.',
      'lineFull': 'Každý řádek i sloupec má 3 hvězdy a 3 měsíce. Do tohoto řádku se omylem dostal čtvrtý měsíc. Zpět vrátí tvůj poslední tah: stiskni tlačítko Zpět.',
      'constraint': 'Políčka spojená znakem = jsou stejná, spojená znakem × různá. V tvých posledních dvou tazích je chyba. Bez chyb vrátí hrací plochu do posledního zcela správného stavu: stiskni tlačítko Bez chyb.',
      'other': 'Každou hádanku vyřešíš čistou logikou, bez hádání. Nápověda, Zpět a Bez chyb jsou s tebou v každé úrovni. Bav se!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Nápověda ukazuje další krok a proč: vedle dvou označených měsíců nemůže být třetí. Vlož hvězdu do zářícího políčka.',
      'lineFull': 'Měsíc byl vrácen. Řádek už má 3 měsíce; co patří do posledního políčka?',
      'constraint': 'Chybné tahy byly vráceny. Sousední políčko je měsíc a mezi nimi je =; co patří do zářícího políčka?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Pomocníci a odměny';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'V každé úrovni máš zdarma: nápovědy $hints, kroky zpět $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Každých $every úrovní dostaneš při prvním vyřešení nápovědy +$hints a kroky zpět +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Když dojdou bezplatná použití a žetony, pomocníci stojí hvězdný prach: nápověda $hint, zpět $undo, Bez chyb $rewind. Můžeš je koupit i předem na kartě Pomocníci v obchodě.';
  }

  @override
  String get helperRuleCheck =>
      'Bez chyb nekontroluje stejnou hrací plochu dvakrát; před dalším použitím udělej nový tah.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'První vyřešení nové úrovně dává hvězdný prach: $reward, bez nápověd ještě +$bonus. Výzvy dávají $multiplier× víc.';
  }

  @override
  String get statsTitle => 'Statistiky';

  @override
  String get statSolved => 'Vyřešeno';

  @override
  String get statBest => 'Nejlepší čas';

  @override
  String get statAverage => 'Průměr';

  @override
  String get statNoHints => 'Vyřešeno bez nápověd';

  @override
  String get statLevel => 'Aktuální úroveň';

  @override
  String get statTotal => 'Celkový čas';

  @override
  String get statHintsUsed => 'Použité nápovědy';

  @override
  String get statFewestMoves => 'Nejméně tahů';

  @override
  String get statAverageMoves => 'Průměrně tahů';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (Ú$level)';
  }

  @override
  String get newRecord => 'Nový rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Zatím žádné vyřešené úrovně. Statistiky se tu objeví po dokončení první úrovně.';

  @override
  String get rule1 =>
      'Do každého políčka dej hvězdu nebo měsíc. Každé klepnutí ho změní: prázdné → hvězda → měsíc → prázdné.';

  @override
  String get rule2 =>
      'V řádku nebo sloupci mohou být vedle sebe nejvýš dva stejné symboly.';

  @override
  String get rule3 => 'Každý řádek i sloupec má 3 hvězdy a 3 měsíce.';

  @override
  String get rule4 =>
      'Políčka spojená znakem = musí být stejná, spojená znakem × různá.';

  @override
  String get rule5 =>
      'Každou hádanku lze vyřešit čistou logikou, bez hádání. Když se zasekneš, Nápověda ti ukáže další krok a proč.';

  @override
  String get hintThreeInARow =>
      'Tři stejné symboly nesmí být vedle sebe. Změň jedno z označených políček.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'řádku',
      'other': 'sloupci',
    });
    return 'Každý řádek i sloupec musí mít 3 hvězdy a 3 měsíce. V označeném $_temp0 je tohoto symbolu příliš.';
  }

  @override
  String get hintSameBroken =>
      'Políčka spojená znakem = musí mít stejný symbol.';

  @override
  String get hintDifferentBroken =>
      'Políčka spojená znakem × musí mít různé symboly.';

  @override
  String get hintWrongCell =>
      'Označené políčko je špatně. Teď se neporušuje žádné pravidlo, ale s tímto symbolem hádanku nelze vyřešit. Vymaž políčko.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'hvězda',
      'other': 'měsíc',
    });
    return 'V označeném políčku musí být $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'hvězdy',
      'other': 'měsíce',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'hvězda',
      'other': 'měsíc',
    });
    return 'Vedle sebe stojí dva symboly: $_temp0. Tři stejné za sebou nejsou dovolené, takže v označeném políčku musí být $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'hvězdy',
      'other': 'měsíce',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'hvězda',
      'other': 'měsíc',
    });
    return 'Mezi dvěma stejnými symboly ($_temp0) je jedno volné políčko. Stejný symbol tam by dal tři za sebou, takže v označeném políčku musí být $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'hvězda',
      'other': 'měsíc',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'hvězda',
      'other': 'měsíc',
    });
    return 'Znak = znamená, že obě políčka jsou stejná. V sousedním políčku je $_temp0, takže i v označeném políčku musí být $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'hvězda',
      'other': 'měsíc',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'hvězda',
      'other': 'měsíc',
    });
    return 'Znak × znamená, že obě políčka jsou různá. V sousedním políčku je $_temp0, takže v označeném políčku musí být $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Tento řádek',
      'other': 'Tento sloupec',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'hvězdy',
      'other': 'měsíce',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'hvězdy',
      'other': 'měsíce',
    });
    return '$_temp0 už má 3 symboly: $_temp1. Ve zbylých políčkách musí být $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'tento řádek',
      'other': 'tento sloupec',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'hvězda',
      'other': 'měsíc',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'řádku',
      'other': 'sloupci',
    });
    return 'Každý správný způsob, jak vyplnit $_temp0, dá do označeného políčka: $_temp1. Promysli volná políčka a znaky v $_temp2 společně.';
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
