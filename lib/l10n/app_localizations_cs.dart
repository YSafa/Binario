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
  String get daily => 'Denní hádanka';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Denní hádanka · $difficulty';
  }

  @override
  String get continueDaily => 'Pokračovat v denní hádance';

  @override
  String todaysRanking(int rank) {
    return 'Dnešní pořadí · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Nová hádanka za $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Lehká';

  @override
  String get difficultyMedium => 'Střední';

  @override
  String get difficultyHard => 'Těžká';

  @override
  String get dailyLabel => 'Denní';

  @override
  String get dailyStartBody =>
      'Počítá se jen tvůj první pokus. Když hádanku opustíš, čas se zastaví.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Pomocníci v této hádance: Nápověda ×$hints, Zpět ×$undos. Bez chyb není k dispozici.';
  }

  @override
  String get dailyStart => 'Začít';

  @override
  String get dailyOfflineTitle => 'Žádný internet';

  @override
  String get dailyOfflineBody =>
      'Denní hádanka potřebuje připojení k internetu. Zkus to znovu, až budeš online.';

  @override
  String get dailyNotReady =>
      'Dnešní hádanka ještě není připravená. Zkus to o něco později.';

  @override
  String get dailyClosed =>
      'Hádanka tohoto dne je uzavřená. Další začíná v 00:00 UTC.';

  @override
  String get dailyFailed => 'Něco se pokazilo. Zkus to o něco později.';

  @override
  String get dailyHelperUsedUp =>
      'Tohoto pomocníka už jsi v dnešní hádance vyčerpal.';

  @override
  String get profileNameTitle => 'Jméno profilu';

  @override
  String profileNameBody(int min, int max) {
    return 'Toto jméno uvidí ostatní v žebříčku. $min–$max písmen nebo číslic, mezi slovy jedna mezera.';
  }

  @override
  String get profileNameHint => 'Tvoje jméno';

  @override
  String get profileNameInvalid => 'Toto jméno nesplňuje pravidla.';

  @override
  String get save => 'Uložit';

  @override
  String get dailySending => 'Odesílám tvůj výsledek…';

  @override
  String get dailySendFailed =>
      'Výsledek se nepodařilo odeslat. Odešle se, až budeš online.';

  @override
  String get retry => 'Zkusit znovu';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Tvoje místo: $rank z $players';
  }

  @override
  String get leaderboard => 'Žebříček';

  @override
  String get leaderboardToday => 'Dnes';

  @override
  String get leaderboardYesterday => 'Včera';

  @override
  String get leaderboardNote => 'Den se mění v 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Zatím ji nikdo nevyřešil.';

  @override
  String get leaderboardNotPlayed => 'Hádanku tohoto dne jsi nevyřešil.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Ceny pro první 3 (hvězdný prach): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Denní série';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dní',
      many: '$n dne',
      few: '$n dny',
      one: '1 den',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Zmrazení: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Řeš denní hádanku každý den a tvoje série poroste. Zmrazení zachrání zmeškaný den, ale do série se nepočítá. Každých $week dní získáš +$bonus hvězdného prachu.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Vyřeš ještě $solves denních hádanek a získáš zmrazení.';
  }

  @override
  String get streakFreezeFull =>
      'Máš plno zmrazení. Nové se začne sbírat, až jedno použiješ.';

  @override
  String get prizeTitle => 'Gratulujeme!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Ve včerejší denní hádance jsi skončil #$rank! +$dust hvězdného prachu';
  }

  @override
  String get freezeName => 'Zmrazení série';

  @override
  String freezeInfo(int max) {
    return 'Udrží tvoji denní sérii, když jeden den vynecháš. Můžeš mít nejvýš $max.';
  }

  @override
  String get freezeBuy => 'Koupit';

  @override
  String freezeConfirm(int price) {
    return 'Koupit 1 zmrazení série? Hvězdný prach: $price';
  }

  @override
  String get freezeBought => 'Zmrazení série koupeno.';

  @override
  String get profileName => 'Jméno profilu';

  @override
  String get change => 'Změnit';

  @override
  String freezeFull(int max) {
    return 'Můžeš mít nejvýš $max zmrazení.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Propojit';

  @override
  String get linkedGooglePlay => 'Propojeno';

  @override
  String get linkedGooglePlayDone =>
      'Tvůj profil je propojený s Google Play. Propoj ho i na novém telefonu a tvoje jméno, série i postup půjdou s tebou.';

  @override
  String get linkedGooglePlaySwitched =>
      'Přepnuto na profil tohoto účtu Google Play.';

  @override
  String get linkFailed =>
      'Propojení s Google Play se nezdařilo. Zkus to znovu.';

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
  String get unlinkTitle => 'Odpojit Google Play?';

  @override
  String get unlinkBody =>
      'Postup zůstane v tomto telefonu; uložená hra v cloudu, jméno a série zůstanou u účtu Google Play. Chceš-li změnit účet, nejdřív ho změň v aplikaci Play Games a pak tu znovu klepni na Propojit.';

  @override
  String get unlink => 'Odpojit';

  @override
  String get unlinkDone => 'Google Play je odpojeno.';

  @override
  String get adFreeActive => 'Bez reklam';

  @override
  String get redeemCode => 'Uplatnit kód';

  @override
  String get redeemCodeBody =>
      'Zadej kód, který jsi dostal. Každý kód funguje jednou na účet.';

  @override
  String get redeem => 'Uplatnit';

  @override
  String get codeInvalid => 'Tento kód není platný. Zkontroluj písmena.';

  @override
  String get codeAlreadyUsed => 'Tento kód jsi už použil.';

  @override
  String get codeUsedUp => 'Tento kód je vyčerpaný.';

  @override
  String get codeExpired => 'Platnost tohoto kódu vypršela.';

  @override
  String get codeOffline => 'K uplatnění kódu je potřeba internet.';

  @override
  String get codeRedeemed => 'Kód uplatněn';

  @override
  String codeRewardDust(int dust) {
    return 'Hvězdný prach +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklamy odstraněny';

  @override
  String codeRewardItem(String name) {
    return 'Nové: $name';
  }

  @override
  String get codeRewardNothingNew => 'Všechno, co tento kód dává, už máš.';

  @override
  String get codeAdFreeLinkTip =>
      'Propoj Google Play (Nastavení) a hra bez reklam přejde i na nový telefon.';

  @override
  String get shopDust => 'Prach';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Hvězdný prach: $dustString';
  }

  @override
  String dustBonus(int percent) {
    return 'o $percent % víc';
  }

  @override
  String get removeAds => 'Odstranit reklamy';

  @override
  String get removeAdsBody =>
      'Žádné další reklamy mezi úrovněmi. Zůstane u tvého účtu Google, i na novém telefonu.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Přidán hvězdný prach: $dustString.';
  }

  @override
  String get storePending =>
      'Platba čeká na vyřízení. Připíše se, jakmile projde.';

  @override
  String get storeFailed => 'Nákup neproběhl. Zkus to znovu.';

  @override
  String get storeUnavailable =>
      'Nákupy teď nejsou dostupné. Zkontroluj, že máš nainstalovaný a aktuální Obchod Google Play.';

  @override
  String get dailyReminder => 'Denní připomínka';

  @override
  String get reminderTitle => 'Nová denní hádanka je připravená';

  @override
  String get reminderBody => 'Dnešní hádanka na tebe čeká.';

  @override
  String reminderBodyStreak(int count) {
    return 'Udrž svou sérii (dní: $count)!';
  }

  @override
  String get reminderAskTitle => 'Připomenout ti to zítra?';

  @override
  String get reminderAskBody =>
      'Můžeme poslat oznámení, až bude další denní hádanka připravená. V Nastavení to kdykoli vypneš.';

  @override
  String get reminderAskYes => 'Ano, připomeň mi';

  @override
  String get reminderAskNo => 'Teď ne';

  @override
  String get reminderDenied =>
      'Oznámení jsou pro tuto aplikaci vypnutá. Můžeš je povolit v nastavení telefonu.';

  @override
  String get cloudSaveTitle => 'Nalezena uložená hra v cloudu';

  @override
  String get cloudSaveBody =>
      'Tento účet Google Play má uložený jiný postup. Který si chceš ponechat? Druhý bude nahrazen.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: Úroveň $level · hvězdný prach: $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Tento telefon: Úroveň $level · hvězdný prach: $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'Tento telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Uložená hra z cloudu načtena: Úroveň $level.';
  }

  @override
  String get deleteAccount => 'Smazat můj účet';

  @override
  String get deleteAccountTitle => 'Smazat účet?';

  @override
  String get deleteAccountBody =>
      'Smaže se jméno profilu, série, uložená hra v cloudu a tvoje řádky v žebříčku. Postup v úrovních a hvězdný prach zůstanou v tomto telefonu. Nelze to vrátit.';

  @override
  String get deleteAccountDone => 'Tvůj účet byl smazán.';

  @override
  String get delete => 'Smazat';

  @override
  String dailyServerError(String code) {
    return 'Na serveru se něco pokazilo ($code). Zkus to o něco později.';
  }
}
