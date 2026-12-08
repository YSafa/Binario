// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get subtitle => 'Logický hlavolam s hviezdami a mesiacmi';

  @override
  String get play => 'Hrať';

  @override
  String get continueGame => 'Pokračovať';

  @override
  String get howToPlay => 'Ako hrať';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Späť';

  @override
  String level(int n) {
    return 'Úroveň $n';
  }

  @override
  String playLevel(int n) {
    return 'Hrať · Úroveň $n';
  }

  @override
  String continueLevel(int n) {
    return 'Pokračovať · Úroveň $n';
  }

  @override
  String get levels => 'Úrovne';

  @override
  String get levelNotSolved => 'Zatiaľ nevyriešené';

  @override
  String get levelNoRecord =>
      'Táto úroveň zatiaľ nemá rekord. Vyrieš ju znova a uvidíš ho tu.';

  @override
  String get recordTime => 'Najlepší čas';

  @override
  String get recordMoves => 'Najmenej ťahov';

  @override
  String get recordNoHints => 'Bez nápovedy';

  @override
  String get yes => 'Áno';

  @override
  String get no => 'Nie';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get abandonTitle => 'Rozohraná úroveň';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Úroveň $unfinished nie je dokončená. Opustiť ju a otvoriť úroveň $next? Postup v rozohranej úrovni sa stratí.';
  }

  @override
  String get challenge => 'Výzva ✦';

  @override
  String get challengeBody =>
      'Táto úroveň si vyžaduje trochu viac premýšľania: možno budeš musieť sledovať celý riadok alebo stĺpec naraz.';

  @override
  String get time => 'Čas';

  @override
  String get moves => 'Ťahy';

  @override
  String get levelLabel => 'Úroveň';

  @override
  String get hints => 'Nápovedy';

  @override
  String get winTitle => 'Hlavolam vyriešený';

  @override
  String get nextLevel => 'Ďalšia úroveň';

  @override
  String get mainMenu => 'Hlavná ponuka';

  @override
  String get hint => 'Nápoveda';

  @override
  String get hintTitle => 'Nápoveda';

  @override
  String get hintMistakeTitle => 'Je tu chyba';

  @override
  String get applyHint => 'Vložiť';

  @override
  String get clearCell => 'Vymazať';

  @override
  String get close => 'Zavrieť';

  @override
  String get undo => 'Späť';

  @override
  String get restart => 'Znova';

  @override
  String get rewind => 'Bez chýb';

  @override
  String get dust => 'Hviezdny prach';

  @override
  String get token => 'Žetón';

  @override
  String get free => 'Zadarmo';

  @override
  String get shop => 'Obchod';

  @override
  String get shopThemes => 'Motívy';

  @override
  String get shopStars => 'Hviezdy';

  @override
  String get shopMoons => 'Mesiace';

  @override
  String get shopColors => 'Farby';

  @override
  String get helpers => 'Pomocníci';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Nápoveda',
      'undo': 'Späť',
      'other': 'Bez chýb',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint':
          'Ukáže ďalší krok a prečo; ak je na hracej ploche chyba, najprv ju.',
      'undo': 'Vráti tvoj posledný ťah.',
      'other': 'Vráti hraciu plochu do posledného úplne správneho stavu a zruší neskoršie ťahy.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Máš: $n';
  }

  @override
  String get all => 'Všetko';

  @override
  String get confirmPurchase => 'Nákup';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Kúpiť · $count × $name · prach: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name za hviezdny prach: $price. Potvrdiť?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Pridané: $count × $name.';
  }

  @override
  String get colorFor => 'Farba:';

  @override
  String get forStars => 'Hviezdy';

  @override
  String get forMoons => 'Mesiace';

  @override
  String get usedOnStars => 'na hviezdach';

  @override
  String get usedOnMoons => 'na mesiacoch';

  @override
  String usedOn(String where) {
    return 'Použité $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'mesiacoch',
      'other': 'hviezdach',
    });
    return 'Táto farba je použitá na $_temp0. Hviezdy a mesiace nemôžu mať rovnakú farbu.';
  }

  @override
  String get inventory => 'Inventár';

  @override
  String get inUse => 'Používa sa';

  @override
  String get owned => 'Vlastníš';

  @override
  String get use => 'Použiť';

  @override
  String buyFor(int price) {
    return 'Kúpiť · hviezdny prach: $price';
  }

  @override
  String get bought => 'Kúpené a používa sa.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Vzhľad: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Noc',
      'sunset': 'Západ slnka',
      'ocean': 'Oceán',
      'forest': 'Les',
      'lavender': 'Levanduľa',
      'aurora': 'Polárna žiara',
      'desert': 'Púšť',
      'glacier': 'Ľadovec',
      'nebula': 'Galaxia',
      'coral': 'Útes',
      'midnight': 'Polnoc',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Slnko',
      'nova': 'Iskra',
      'polar': 'Polárka',
      'vega': 'Vega',
      'halo': 'Svätožiara',
      'aurora': 'Úsvit',
      'comet': 'Kométa',
      'zenith': 'Zenit',
      'ember': 'Žeravý uhlík',
      'astra': 'Astra',
      'lyra': 'Lýra',
      'sirius': 'Sírius',
      'dawn': 'Brieždenie',
      'pulse': 'Pulz',
      'prism': 'Hranol',
      'cosmos': 'Kozmos',
      'flare': 'Plameň',
      'arctic': 'Mráz',
      'lotus': 'Lotos',
      'ion': 'Ión',
      'crown': 'Koruna',
      'echo': 'Ozvena',
      'orbit': 'Obežná dráha',
      'radiant': 'Žiara',
      'solstice': 'Slnovrat',
      'mirage': 'Fatamorgána',
      'nebula': 'Hmlovina',
      'photon': 'Fotón',
      'celeste': 'Nebo',
      'equinox': 'Rovnodennosť',
      'lumen': 'Svetlo',
      'quasar': 'Kvazar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Kosák',
      'dusk': 'Súmrak',
      'eclipse': 'Zatmenie',
      'tide': 'Príliv',
      'selene': 'Spln',
      'noctis': 'Tma',
      'crescent': 'Kráter',
      'velvet': 'Zamat',
      'indigo': 'Nočná modrá',
      'twilight': 'Večer',
      'dream': 'Sen',
      'misty': 'Hmlistý',
      'opal': 'Opál',
      'bluehour': 'Modrá hodinka',
      'iris': 'Kosatec',
      'astral': 'Hviezdnatý',
      'rosemoon': 'Ružový mesiac',
      'coral': 'Koral',
      'blush': 'Rumenec',
      'amethyst': 'Ametyst',
      'lavender': 'Mramor',
      'marine': 'More',
      'lagoon': 'Zátoka',
      'mint': 'Vánok',
      'jade': 'Nefrit',
      'pearl': 'Perla',
      'frost': 'Inovať',
      'silver': 'Striebro',
      'cloud': 'Bavlna',
      'moonstone': 'Mesačný kameň',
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
      'cfde047': 'Citrónová',
      'cfbbf24': 'Slnečnicová',
      'cf59e0b': 'Jantárová',
      'cd97706': 'Medová',
      'cfdba74': 'Broskyňová',
      'cfb923c': 'Mandarínková',
      'cf97316': 'Oranžová',
      'cff8a5b': 'Lososová',
      'cfb7185': 'Ružová',
      'cfda4af': 'Púdrová',
      'cf472b6': 'Sýto ružová',
      'cf0abfc': 'Orchideová',
      'ce879f9': 'Fuchsiová',
      'cd8b4fe': 'Orgovánová',
      'cc084fc': 'Ametystová',
      'ca78bfa': 'Fialková',
      'c8b5cf6': 'Hroznová',
      'ca5b4fc': 'Oblačná',
      'c818cf8': 'Zimozelená',
      'c7c83fd': 'Kosatcová',
      'c6366f1': 'Indigová',
      'c93c5fd': 'Ľadovo modrá',
      'c60a5fa': 'Nebesky modrá',
      'c38bdf8': 'Morská',
      'c0ea5e9': 'Zafírová',
      'c67e8f9': 'Akvamarínová',
      'c22d3ee': 'Tyrkysová',
      'c5eead4': 'Vodovo zelená',
      'c2dd4bf': 'Lagúnová',
      'c14b8a6': 'Modrozelená',
      'c6ee7b7': 'Mätová',
      'c86efac': 'Výhonková',
      'ca3e635': 'Limetková',
      'cbef264': 'Pistáciová',
      'cd9f99d': 'Čajovo zelená',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x hviezdny prach · Pozrieť reklamu';

  @override
  String dustAdOffer(int dust) {
    return 'Pozrieť reklamu +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Získavaš hviezdny prach: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Odmena zdvojnásobená: hviezdny prach +$dust.';
  }

  @override
  String get adUnavailable =>
      'Reklamu sa teraz nepodarilo načítať. Skús to o chvíľu znova.';

  @override
  String get privacyOptions => 'Možnosti súkromia';

  @override
  String get notEnoughDust =>
      'Nemáš dosť hviezdneho prachu. Rieš úrovne a získaš ďalší.';

  @override
  String get noMistakes =>
      'Žiadne chyby, tvoja hracia plocha je na dobrej ceste.';

  @override
  String get alreadyChecked =>
      'Túto hraciu plochu si už kontroloval. Najprv urob nový ťah.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Hviezdny prach: $dust · Nápovedy: $hintTokens · Späť: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Nápovedy +$hints, Späť +$undos';
  }

  @override
  String get settings => 'Nastavenia';

  @override
  String get sfxVolume => 'Zvukové efekty';

  @override
  String get darkTheme => 'Tmavý motív';

  @override
  String get vibration => 'Vibrácie';

  @override
  String get language => 'Jazyk';

  @override
  String get languageSoon => 'Už čoskoro';

  @override
  String get backToMenu => 'Späť do hlavnej ponuky';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Verzia $version';
  }

  @override
  String get tutorial => 'Výučba';

  @override
  String get openTutorial => 'Otvoriť výučbu';

  @override
  String get skip => 'Preskočiť';

  @override
  String get start => 'Začať';

  @override
  String get tutorialWrong => 'Ešte nie, ťukni ešte raz.';

  @override
  String get tutorialWell => 'Výborne!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Ťukni a vlož',
      'pair': 'Najviac dva vedľa seba',
      'lineFull': 'Polovica hviezd, polovica mesiacov',
      'constraint': 'Znaky = a ×',
      'other': 'Si pripravený!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Každé ťuknutie políčko zmení: prázdne → hviezda → mesiac. Vlož hviezdu do žiariaceho políčka.',
      'pair': 'V riadku ani stĺpci nesmú byť tri rovnaké symboly vedľa seba. Keď sa zasekneš, pomôže Nápoveda: stlač tlačidlo Nápoveda dole.',
      'lineFull': 'Každý riadok aj stĺpec má 3 hviezdy a 3 mesiace. Do tohto riadka sa omylom dostal štvrtý mesiac. Späť vráti tvoj posledný ťah: stlač tlačidlo Späť.',
      'constraint': 'Políčka spojené znakom = sú rovnaké, spojené znakom × rôzne. V tvojich posledných dvoch ťahoch je chyba. Bez chýb vráti hraciu plochu do posledného úplne správneho stavu: stlač tlačidlo Bez chýb.',
      'other': 'Každý hlavolam vyriešiš čistou logikou, bez hádania. Nápoveda, Späť a Bez chýb sú s tebou v každej úrovni. Bav sa!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Nápoveda ukazuje ďalší krok a prečo: vedľa dvoch označených mesiacov nemôže byť tretí. Vlož hviezdu do žiariaceho políčka.',
      'lineFull': 'Mesiac bol vrátený. Riadok už má 3 mesiace; čo patrí do posledného políčka?',
      'constraint': 'Chybné ťahy boli vrátené. Susedné políčko je mesiac a medzi nimi je =; čo patrí do žiariaceho políčka?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Pomocníci a odmeny';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'V každej úrovni máš zadarmo: nápovedy $hints, kroky späť $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Každých $every úrovní dostaneš pri prvom vyriešení nápovedy +$hints a kroky späť +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Keď sa minú bezplatné použitia a žetóny, pomocníci stoja hviezdny prach: nápoveda $hint, späť $undo, Bez chýb $rewind. Môžeš ich kúpiť aj vopred na karte Pomocníci v obchode.';
  }

  @override
  String get helperRuleCheck =>
      'Bez chýb nekontroluje rovnakú hraciu plochu dvakrát; pred ďalším použitím urob nový ťah.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Prvé vyriešenie novej úrovne dáva hviezdny prach: $reward, bez nápovedy ešte +$bonus. Výzvy dávajú $multiplier× viac.';
  }

  @override
  String get statsTitle => 'Štatistiky';

  @override
  String get statSolved => 'Vyriešené';

  @override
  String get statBest => 'Najlepší čas';

  @override
  String get statAverage => 'Priemer';

  @override
  String get statNoHints => 'Vyriešené bez nápovedy';

  @override
  String get statLevel => 'Aktuálna úroveň';

  @override
  String get statTotal => 'Celkový čas';

  @override
  String get statHintsUsed => 'Použité nápovedy';

  @override
  String get statFewestMoves => 'Najmenej ťahov';

  @override
  String get statAverageMoves => 'Priemerne ťahov';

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
      'Zatiaľ žiadne vyriešené úrovne. Štatistiky sa tu objavia po dokončení prvej úrovne.';

  @override
  String get rule1 =>
      'Do každého políčka daj hviezdu alebo mesiac. Každé ťuknutie ho zmení: prázdne → hviezda → mesiac → prázdne.';

  @override
  String get rule2 =>
      'V riadku alebo stĺpci môžu byť vedľa seba najviac dva rovnaké symboly.';

  @override
  String get rule3 => 'Každý riadok aj stĺpec má 3 hviezdy a 3 mesiace.';

  @override
  String get rule4 =>
      'Políčka spojené znakom = musia byť rovnaké, spojené znakom × rôzne.';

  @override
  String get rule5 =>
      'Každý hlavolam sa dá vyriešiť čistou logikou, bez hádania. Keď sa zasekneš, Nápoveda ti ukáže ďalší krok a prečo.';

  @override
  String get hintThreeInARow =>
      'Tri rovnaké symboly nesmú byť vedľa seba. Zmeň jedno z označených políčok.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'riadku',
      'other': 'stĺpci',
    });
    return 'Každý riadok aj stĺpec musí mať 3 hviezdy a 3 mesiace. V označenom $_temp0 je tohto symbolu priveľa.';
  }

  @override
  String get hintSameBroken =>
      'Políčka spojené znakom = musia mať rovnaký symbol.';

  @override
  String get hintDifferentBroken =>
      'Políčka spojené znakom × musia mať rôzne symboly.';

  @override
  String get hintWrongCell =>
      'Označené políčko je zlé. Teraz sa neporušuje žiadne pravidlo, ale s týmto symbolom sa hlavolam nedá vyriešiť. Vymaž políčko.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'hviezda',
      'other': 'mesiac',
    });
    return 'V označenom políčku musí byť $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'hviezdy',
      'other': 'mesiace',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'hviezda',
      'other': 'mesiac',
    });
    return 'Vedľa seba stoja dva symboly: $_temp0. Tri rovnaké za sebou nie sú dovolené, takže v označenom políčku musí byť $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'hviezdy',
      'other': 'mesiace',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'hviezda',
      'other': 'mesiac',
    });
    return 'Medzi dvoma rovnakými symbolmi ($_temp0) je jedno voľné políčko. Rovnaký symbol tam by dal tri za sebou, takže v označenom políčku musí byť $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'hviezda',
      'other': 'mesiac',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'hviezda',
      'other': 'mesiac',
    });
    return 'Znak = znamená, že obe políčka sú rovnaké. V susednom políčku je $_temp0, takže aj v označenom políčku musí byť $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'hviezda',
      'other': 'mesiac',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'hviezda',
      'other': 'mesiac',
    });
    return 'Znak × znamená, že obe políčka sú rôzne. V susednom políčku je $_temp0, takže v označenom políčku musí byť $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Tento riadok',
      'other': 'Tento stĺpec',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'hviezdy',
      'other': 'mesiace',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'hviezdy',
      'other': 'mesiace',
    });
    return '$_temp0 už má 3 symboly: $_temp1. Vo zvyšných políčkach musia byť $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'tento riadok',
      'other': 'tento stĺpec',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'hviezda',
      'other': 'mesiac',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'riadku',
      'other': 'stĺpci',
    });
    return 'Každý správny spôsob, ako vyplniť $_temp0, dá do označeného políčka: $_temp1. Premysli voľné políčka a znaky v $_temp2 spoločne.';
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
