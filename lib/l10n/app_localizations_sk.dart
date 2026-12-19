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
  String get daily => 'Denný hlavolam';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Denný hlavolam · $difficulty';
  }

  @override
  String get continueDaily => 'Pokračovať v dennom hlavolame';

  @override
  String todaysRanking(int rank) {
    return 'Dnešné poradie · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Nový hlavolam o $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Ľahký';

  @override
  String get difficultyMedium => 'Stredný';

  @override
  String get difficultyHard => 'Ťažký';

  @override
  String get dailyLabel => 'Denný';

  @override
  String get dailyStartBody =>
      'Počíta sa len tvoj prvý pokus. Keď hlavolam opustíš, čas sa zastaví.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Pomocníci v tomto hlavolame: Nápoveda ×$hints, Späť ×$undos. Bez chýb nie je k dispozícii.';
  }

  @override
  String get dailyStart => 'Začať';

  @override
  String get dailyOfflineTitle => 'Žiadny internet';

  @override
  String get dailyOfflineBody =>
      'Denný hlavolam potrebuje pripojenie na internet. Skús to znova, keď budeš online.';

  @override
  String get dailyNotReady =>
      'Dnešný hlavolam ešte nie je pripravený. Skús to o chvíľu.';

  @override
  String get dailyClosed =>
      'Hlavolam tohto dňa je uzavretý. Ďalší začína o 00:00 UTC.';

  @override
  String get dailyFailed => 'Niečo sa pokazilo. Skús to o chvíľu.';

  @override
  String get dailyHelperUsedUp =>
      'Tohto pomocníka si už v dnešnom hlavolame minul.';

  @override
  String get profileNameTitle => 'Meno profilu';

  @override
  String profileNameBody(int min, int max) {
    return 'Toto meno uvidia ostatní v rebríčku. $min–$max písmen alebo číslic, medzi slovami jedna medzera.';
  }

  @override
  String get profileNameHint => 'Tvoje meno';

  @override
  String get profileNameInvalid => 'Toto meno nespĺňa pravidlá.';

  @override
  String get save => 'Uložiť';

  @override
  String get dailySending => 'Odosielam tvoj výsledok…';

  @override
  String get dailySendFailed =>
      'Výsledok sa nepodarilo odoslať. Odošle sa, keď budeš online.';

  @override
  String get retry => 'Skúsiť znova';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Tvoje miesto: $rank z $players';
  }

  @override
  String get leaderboard => 'Rebríček';

  @override
  String get leaderboardToday => 'Dnes';

  @override
  String get leaderboardYesterday => 'Včera';

  @override
  String get leaderboardNote => 'Deň sa mení o 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Zatiaľ ho nikto nevyriešil.';

  @override
  String get leaderboardNotPlayed => 'Hlavolam tohto dňa si nevyriešil.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Ceny pre prvých 3 (hviezdny prach): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Denná séria';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dní',
      many: '$n dňa',
      few: '$n dni',
      one: '1 deň',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Zmrazenia: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Rieš denný hlavolam každý deň a tvoja séria porastie. Zmrazenie zachráni zmeškaný deň, ale do série sa nepočíta. Každých $week dní získaš +$bonus hviezdneho prachu.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Vyrieš ešte $solves denných hlavolamov a získaš zmrazenie.';
  }

  @override
  String get streakFreezeFull =>
      'Máš plno zmrazení. Nové sa začne zbierať, keď jedno použiješ.';

  @override
  String get prizeTitle => 'Gratulujeme!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Vo včerajšom dennom hlavolame si skončil #$rank! +$dust hviezdneho prachu';
  }

  @override
  String get freezeName => 'Zmrazenie série';

  @override
  String freezeInfo(int max) {
    return 'Udrží tvoju dennú sériu, keď jeden deň vynecháš. Môžeš mať najviac $max.';
  }

  @override
  String get freezeBuy => 'Kúpiť';

  @override
  String freezeConfirm(int price) {
    return 'Kúpiť 1 zmrazenie série? Hviezdny prach: $price';
  }

  @override
  String get freezeBought => 'Zmrazenie série kúpené.';

  @override
  String get profileName => 'Meno profilu';

  @override
  String get change => 'Zmeniť';

  @override
  String freezeFull(int max) {
    return 'Môžeš mať najviac $max zmrazení.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Prepojiť';

  @override
  String get linkedGooglePlay => 'Prepojené';

  @override
  String get linkedGooglePlayDone =>
      'Tvoj profil je prepojený s Google Play. Prepoj ho aj na novom telefóne a tvoje meno, séria aj postup pôjdu s tebou.';

  @override
  String get linkedGooglePlaySwitched =>
      'Prepnuté na profil tohto účtu Google Play.';

  @override
  String get linkFailed => 'Prepojenie s Google Play zlyhalo. Skús to znova.';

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
  String get unlinkTitle => 'Odpojiť Google Play?';

  @override
  String get unlinkBody =>
      'Postup zostane v tomto telefóne; uložená hra v cloude, meno a séria zostanú pri účte Google Play. Ak chceš zmeniť účet, najprv ho zmeň v aplikácii Play Games a potom tu znova ťukni na Prepojiť.';

  @override
  String get unlink => 'Odpojiť';

  @override
  String get unlinkDone => 'Google Play je odpojené.';

  @override
  String get adFreeActive => 'Bez reklám';

  @override
  String get redeemCode => 'Uplatniť kód';

  @override
  String get redeemCodeBody =>
      'Zadaj kód, ktorý si dostal. Každý kód funguje raz na účet.';

  @override
  String get redeem => 'Uplatniť';

  @override
  String get codeInvalid => 'Tento kód nie je platný. Skontroluj písmená.';

  @override
  String get codeAlreadyUsed => 'Tento kód si už použil.';

  @override
  String get codeUsedUp => 'Tento kód je vyčerpaný.';

  @override
  String get codeExpired => 'Platnosť tohto kódu vypršala.';

  @override
  String get codeOffline => 'Na uplatnenie kódu treba internet.';

  @override
  String get codeRedeemed => 'Kód uplatnený';

  @override
  String codeRewardDust(int dust) {
    return 'Hviezdny prach +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklamy odstránené';

  @override
  String codeRewardItem(String name) {
    return 'Nové: $name';
  }

  @override
  String get codeRewardNothingNew => 'Všetko, čo tento kód dáva, už máš.';

  @override
  String get codeAdFreeLinkTip =>
      'Prepoj Google Play (Nastavenia) a hra bez reklám prejde aj na nový telefón.';

  @override
  String get shopDust => 'Prach';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Hviezdny prach: $dustString';
  }

  @override
  String dustBonus(int percent) {
    return 'o $percent % viac';
  }

  @override
  String get removeAds => 'Odstrániť reklamy';

  @override
  String get removeAdsBody =>
      'Žiadne ďalšie reklamy medzi úrovňami. Zostane pri tvojom účte Google, aj na novom telefóne.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Pridaný hviezdny prach: $dustString.';
  }

  @override
  String get storePending =>
      'Platba čaká na spracovanie. Pripíše sa, hneď ako prejde.';

  @override
  String get storeFailed => 'Nákup neprebehol. Skús to znova.';

  @override
  String get storeUnavailable =>
      'Nákupy teraz nie sú dostupné. Skontroluj, či máš nainštalovaný a aktuálny Obchod Google Play.';

  @override
  String get dailyReminder => 'Denná pripomienka';

  @override
  String get reminderTitle => 'Nový denný hlavolam je pripravený';

  @override
  String get reminderBody => 'Dnešný hlavolam na teba čaká.';

  @override
  String reminderBodyStreak(int count) {
    return 'Udrž svoju sériu (dní: $count)!';
  }

  @override
  String get reminderAskTitle => 'Pripomenúť ti to zajtra?';

  @override
  String get reminderAskBody =>
      'Môžeme poslať upozornenie, keď bude ďalší denný hlavolam pripravený. V Nastaveniach to kedykoľvek vypneš.';

  @override
  String get reminderAskYes => 'Áno, pripomeň mi';

  @override
  String get reminderAskNo => 'Teraz nie';

  @override
  String get reminderDenied =>
      'Upozornenia sú pre túto aplikáciu vypnuté. Môžeš ich povoliť v nastaveniach telefónu.';

  @override
  String get cloudSaveTitle => 'Našla sa uložená hra v cloude';

  @override
  String get cloudSaveBody =>
      'Tento účet Google Play má uložený iný postup. Ktorý si chceš ponechať? Druhý bude nahradený.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: Úroveň $level · hviezdny prach: $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Tento telefón: Úroveň $level · hviezdny prach: $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'Tento telefón';

  @override
  String cloudSaveRestored(int level) {
    return 'Uložená hra z cloudu načítaná: Úroveň $level.';
  }

  @override
  String get deleteAccount => 'Odstrániť môj účet';

  @override
  String get deleteAccountTitle => 'Odstrániť účet?';

  @override
  String get deleteAccountBody =>
      'Odstráni sa meno profilu, séria, uložená hra v cloude a tvoje riadky v rebríčku. Postup v úrovniach a hviezdny prach zostanú v tomto telefóne. Nedá sa to vrátiť.';

  @override
  String get deleteAccountDone => 'Tvoj účet bol odstránený.';

  @override
  String get delete => 'Odstrániť';

  @override
  String dailyServerError(String code) {
    return 'Na serveri sa niečo pokazilo ($code). Skús to o chvíľu.';
  }
}
