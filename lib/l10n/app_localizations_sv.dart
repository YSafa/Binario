// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get subtitle => 'Ett logikpussel med stjärnor och månar';

  @override
  String get play => 'Spela';

  @override
  String get continueGame => 'Fortsätt';

  @override
  String get howToPlay => 'Så spelar du';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Tillbaka';

  @override
  String level(int n) {
    return 'Nivå $n';
  }

  @override
  String playLevel(int n) {
    return 'Spela · Nivå $n';
  }

  @override
  String continueLevel(int n) {
    return 'Fortsätt · Nivå $n';
  }

  @override
  String get levels => 'Nivåer';

  @override
  String get levelNotSolved => 'Inte löst än';

  @override
  String get levelNoRecord =>
      'Den här nivån har inget rekord än. Lös den igen för att se ett här.';

  @override
  String get recordTime => 'Bästa tid';

  @override
  String get recordMoves => 'Minst drag';

  @override
  String get recordNoHints => 'Utan ledtrådar';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nej';

  @override
  String get cancel => 'Avbryt';

  @override
  String get abandonTitle => 'Påbörjad nivå';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Nivå $unfinished är inte klar. Lämna den och öppna nivå $next? Det du gjort i den påbörjade nivån försvinner.';
  }

  @override
  String get challenge => 'Utmaning ✦';

  @override
  String get challengeBody =>
      'Den här nivån kräver lite mer tankearbete: du kan behöva se på en hel rad eller kolumn på en gång.';

  @override
  String get time => 'Tid';

  @override
  String get moves => 'Drag';

  @override
  String get levelLabel => 'Nivå';

  @override
  String get hints => 'Ledtrådar';

  @override
  String get winTitle => 'Pusslet är löst';

  @override
  String get nextLevel => 'Nästa nivå';

  @override
  String get mainMenu => 'Huvudmeny';

  @override
  String get hint => 'Ledtråd';

  @override
  String get hintTitle => 'Ledtråd';

  @override
  String get hintMistakeTitle => 'Det finns ett fel';

  @override
  String get applyHint => 'Placera';

  @override
  String get clearCell => 'Rensa';

  @override
  String get close => 'Stäng';

  @override
  String get undo => 'Ångra';

  @override
  String get restart => 'Börja om';

  @override
  String get rewind => 'Felfri';

  @override
  String get dust => 'Stjärnstoft';

  @override
  String get token => 'Polett';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Butik';

  @override
  String get shopThemes => 'Teman';

  @override
  String get shopStars => 'Stjärnor';

  @override
  String get shopMoons => 'Månar';

  @override
  String get shopColors => 'Färger';

  @override
  String get helpers => 'Hjälpmedel';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ledtråd',
      'undo': 'Ångra',
      'other': 'Felfri',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Visar nästa steg och varför; finns det ett fel på brädet visas det först.',
      'undo': 'Ångrar ditt senaste drag.',
      'other': 'Återställer brädet till när det senast var helt rätt och ångrar dragen efter det.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Du har: $n';
  }

  @override
  String get all => 'Alla';

  @override
  String get confirmPurchase => 'Köp';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Köp · $count × $name · $price stoft';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name för $price stjärnstoft. Bekräfta?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name har lagts till.';
  }

  @override
  String get colorFor => 'Färg:';

  @override
  String get forStars => 'Stjärnor';

  @override
  String get forMoons => 'Månar';

  @override
  String get usedOnStars => 'på stjärnor';

  @override
  String get usedOnMoons => 'på månar';

  @override
  String usedOn(String where) {
    return 'Används $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'månarna',
      'other': 'stjärnorna',
    });
    return 'Den här färgen används på $_temp0. Stjärnor och månar kan inte ha samma färg.';
  }

  @override
  String get inventory => 'Förråd';

  @override
  String get inUse => 'Används';

  @override
  String get owned => 'Din';

  @override
  String get use => 'Använd';

  @override
  String buyFor(int price) {
    return 'Köp · $price stjärnstoft';
  }

  @override
  String get bought => 'Köpt och används.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Utseende: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Natt',
      'sunset': 'Solnedgång',
      'ocean': 'Hav',
      'forest': 'Skog',
      'lavender': 'Lavendel',
      'aurora': 'Norrsken',
      'desert': 'Öken',
      'glacier': 'Glaciär',
      'nebula': 'Galax',
      'coral': 'Rev',
      'midnight': 'Midnatt',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sol',
      'nova': 'Gnistra',
      'polar': 'Polstjärna',
      'vega': 'Vega',
      'halo': 'Gloria',
      'aurora': 'Gryning',
      'comet': 'Komet',
      'zenith': 'Zenit',
      'ember': 'Glöd',
      'astra': 'Astra',
      'lyra': 'Lyra',
      'sirius': 'Sirius',
      'dawn': 'Morgonrodnad',
      'pulse': 'Puls',
      'prism': 'Prisma',
      'cosmos': 'Kosmos',
      'flare': 'Låga',
      'arctic': 'Frost',
      'lotus': 'Lotus',
      'ion': 'Jon',
      'crown': 'Krona',
      'echo': 'Eko',
      'orbit': 'Omloppsbana',
      'radiant': 'Strålglans',
      'solstice': 'Solstånd',
      'mirage': 'Hägring',
      'nebula': 'Nebulosa',
      'photon': 'Foton',
      'celeste': 'Himmel',
      'equinox': 'Dagjämning',
      'lumen': 'Ljus',
      'quasar': 'Kvasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Skära',
      'dusk': 'Skymning',
      'eclipse': 'Förmörkelse',
      'tide': 'Tidvatten',
      'selene': 'Fullmåne',
      'noctis': 'Mörker',
      'crescent': 'Krater',
      'velvet': 'Sammet',
      'indigo': 'Nattblå',
      'twilight': 'Kväll',
      'dream': 'Dröm',
      'misty': 'Dimmig',
      'opal': 'Opal',
      'bluehour': 'Blå timmen',
      'iris': 'Iris',
      'astral': 'Stjärnklar',
      'rosemoon': 'Rosenmåne',
      'coral': 'Korall',
      'blush': 'Rodnad',
      'amethyst': 'Ametist',
      'lavender': 'Marmor',
      'marine': 'Sjö',
      'lagoon': 'Vik',
      'mint': 'Bris',
      'jade': 'Jade',
      'pearl': 'Pärla',
      'frost': 'Rimfrost',
      'silver': 'Silver',
      'cloud': 'Bomull',
      'moonstone': 'Månsten',
      'horizon': 'Horisont',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Guld',
      'cb692f6': 'Lila',
      'cfde047': 'Citron',
      'cfbbf24': 'Solros',
      'cf59e0b': 'Bärnsten',
      'cd97706': 'Honung',
      'cfdba74': 'Persika',
      'cfb923c': 'Mandarin',
      'cf97316': 'Orange',
      'cff8a5b': 'Lax',
      'cfb7185': 'Ros',
      'cfda4af': 'Puderrosa',
      'cf472b6': 'Rosa',
      'cf0abfc': 'Orkidé',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Syren',
      'cc084fc': 'Ametist',
      'ca78bfa': 'Viol',
      'c8b5cf6': 'Druva',
      'ca5b4fc': 'Moln',
      'c818cf8': 'Vintergröna',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Isblå',
      'c60a5fa': 'Himmelsblå',
      'c38bdf8': 'Sjö',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Akvamarin',
      'c22d3ee': 'Turkos',
      'c5eead4': 'Vattengrön',
      'c2dd4bf': 'Lagun',
      'c14b8a6': 'Blågrön',
      'c6ee7b7': 'Mynta',
      'c86efac': 'Grodd',
      'ca3e635': 'Lime',
      'cbef264': 'Pistage',
      'cd9f99d': 'Tegrön',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x stjärnstoft · Se en annons';

  @override
  String dustAdOffer(int dust) {
    return 'Se en annons +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Du fick +$dust stjärnstoft.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Belöningen dubblad: +$dust stjärnstoft.';
  }

  @override
  String get adUnavailable =>
      'Annonsen kunde inte laddas just nu. Försök igen om en stund.';

  @override
  String get privacyOptions => 'Integritetsalternativ';

  @override
  String get notEnoughDust =>
      'Du har inte tillräckligt med stjärnstoft. Lös nivåer för att få mer.';

  @override
  String get noMistakes => 'Inga fel, ditt bräde är på rätt väg.';

  @override
  String get alreadyChecked =>
      'Du har redan kontrollerat det här brädet. Gör ett nytt drag först.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust stjärnstoft · Ledtrådar: $hintTokens · Ångra: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Ledtrådar +$hints, Ångra +$undos';
  }

  @override
  String get settings => 'Inställningar';

  @override
  String get sfxVolume => 'Ljudeffekter';

  @override
  String get darkTheme => 'Mörkt tema';

  @override
  String get vibration => 'Vibration';

  @override
  String get language => 'Språk';

  @override
  String get languageSoon => 'Kommer snart';

  @override
  String get backToMenu => 'Tillbaka till huvudmenyn';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Version $version';
  }

  @override
  String get tutorial => 'Introduktion';

  @override
  String get openTutorial => 'Öppna introduktionen';

  @override
  String get skip => 'Hoppa över';

  @override
  String get start => 'Börja';

  @override
  String get tutorialWrong => 'Inte än, tryck en gång till.';

  @override
  String get tutorialWell => 'Snyggt!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tryck för att placera',
      'pair': 'Högst två bredvid varandra',
      'lineFull': 'Hälften stjärnor, hälften månar',
      'constraint': 'Tecknen = och ×',
      'other': 'Du är redo!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Varje tryck på en ruta ändrar den: tom → stjärna → måne. Sätt en stjärna i den lysande rutan.',
      'pair': 'I en rad eller kolumn får tre likadana symboler inte stå bredvid varandra. Om du kör fast hjälper Ledtråd: tryck på Ledtråd nedan.',
      'lineFull': 'Varje rad och kolumn har 3 stjärnor och 3 månar. I den här raden hamnade en fjärde måne av misstag. Ångra ångrar ditt senaste drag: tryck på Ångra.',
      'constraint': 'Rutor förbundna med = är lika, med × olika. Dina två senaste drag innehåller ett fel. Felfri återställer brädet till när det senast var helt rätt: tryck på Felfri.',
      'other': 'Varje pussel går att lösa med bara logik, utan att gissa. Ledtråd, Ångra och Felfri finns med dig på varje nivå. Ha det kul!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Ledtråd visar nästa steg och varför: en tredje måne kan inte stå bredvid de två markerade månarna. Sätt en stjärna i den lysande rutan.',
      'lineFull':
          'Månen ångrades. Raden har redan 3 månar; vad ska stå i sista rutan?',
      'constraint': 'De felaktiga dragen ångrades. Grannrutan är en måne och mellan dem står ett =; vad ska stå i den lysande rutan?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Hjälpmedel och belöningar';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'På varje nivå har du gratis: ledtrådar $hints, ångra $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Var $every:e nivå ger första lösningen ledtrådar +$hints och ångra +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'När gratisanvändningarna och poletterna är slut kostar hjälpmedel stjärnstoft: ledtråd $hint, ångra $undo, Felfri $rewind. Du kan också köpa dem i förväg under fliken Hjälpmedel i butiken.';
  }

  @override
  String get helperRuleCheck =>
      'Felfri kontrollerar inte samma bräde två gånger; gör ett nytt drag innan du använder den igen.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Att lösa en ny nivå första gången ger $reward stjärnstoft, och +$bonus till utan ledtrådar. Utmaningar ger $multiplier gånger så mycket.';
  }

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statSolved => 'Lösta';

  @override
  String get statBest => 'Bästa tid';

  @override
  String get statAverage => 'Genomsnitt';

  @override
  String get statNoHints => 'Lösta utan ledtrådar';

  @override
  String get statLevel => 'Nuvarande nivå';

  @override
  String get statTotal => 'Total tid';

  @override
  String get statHintsUsed => 'Använda ledtrådar';

  @override
  String get statFewestMoves => 'Minst drag';

  @override
  String get statAverageMoves => 'Drag i snitt';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (N$level)';
  }

  @override
  String get newRecord => 'Nytt rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Inga lösta nivåer än. Din statistik visas här när du klarat den första nivån.';

  @override
  String get rule1 =>
      'Sätt en stjärna eller en måne i varje ruta. Varje tryck ändrar den: tom → stjärna → måne → tom.';

  @override
  String get rule2 =>
      'I en rad eller kolumn får högst två likadana symboler stå bredvid varandra.';

  @override
  String get rule3 => 'Varje rad och kolumn har 3 stjärnor och 3 månar.';

  @override
  String get rule4 => 'Rutor förbundna med = måste vara lika, med × olika.';

  @override
  String get rule5 =>
      'Varje pussel går att lösa med bara logik, utan att gissa. Om du kör fast visar Ledtråd nästa steg och varför.';

  @override
  String get hintThreeInARow =>
      'Tre likadana symboler får inte stå bredvid varandra. Ändra en av de markerade rutorna.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'raden',
      'other': 'kolumnen',
    });
    return 'Varje rad och kolumn måste ha 3 stjärnor och 3 månar. Den markerade $_temp0 har för många av den här symbolen.';
  }

  @override
  String get hintSameBroken => 'Rutor förbundna med = måste ha samma symbol.';

  @override
  String get hintDifferentBroken =>
      'Rutor förbundna med × måste ha olika symboler.';

  @override
  String get hintWrongCell =>
      'Den markerade rutan är fel. Ingen regel bryts just nu, men med den här symbolen går pusslet inte att lösa. Rensa rutan.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stjärna',
      'other': 'måne',
    });
    return 'Den markerade rutan måste vara en $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stjärnor',
      'other': 'månar',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stjärnor',
      'other': 'månar',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stjärna',
      'other': 'måne',
    });
    return 'Två $_temp0 står bredvid varandra. Tre $_temp1 i rad är inte tillåtet, så den markerade rutan måste vara en $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stjärnor',
      'other': 'månar',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stjärna',
      'other': 'måne',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'stjärnor',
      'other': 'månar',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'stjärna',
      'other': 'måne',
    });
    return 'Det finns bara en lucka mellan två $_temp0. En $_temp1 där skulle ge tre $_temp2 i rad, så den markerade rutan måste vara en $_temp3.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stjärna',
      'other': 'måne',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjärna',
      'other': 'måne',
    });
    return 'Tecknet = betyder att båda rutorna är lika. Grannrutan är en $_temp0, så den markerade rutan måste också vara en $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stjärna',
      'other': 'måne',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjärna',
      'other': 'måne',
    });
    return 'Tecknet × betyder att de två rutorna är olika. Grannrutan är en $_temp0, så den markerade rutan måste vara en $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'raden',
      'other': 'kolumnen',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stjärnor',
      'other': 'månar',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stjärnor',
      'other': 'månar',
    });
    return 'Den här $_temp0 har redan 3 $_temp1. De övriga rutorna måste vara $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'raden',
      'other': 'kolumnen',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjärna',
      'other': 'måne',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'raden',
      'other': 'kolumnen',
    });
    return 'Varje sätt att fylla den här $_temp0 enligt reglerna ger en $_temp1 i den markerade rutan. Tänk på luckorna och tecknen i $_temp2 tillsammans.';
  }

  @override
  String get daily => 'Dagens pussel';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Dagens pussel · $difficulty';
  }

  @override
  String get continueDaily => 'Fortsätt dagens pussel';

  @override
  String todaysRanking(int rank) {
    return 'Dagens topplista · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Nytt pussel om $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Lätt';

  @override
  String get difficultyMedium => 'Medel';

  @override
  String get difficultyHard => 'Svår';

  @override
  String get dailyLabel => 'Dagligt';

  @override
  String get dailyStartBody =>
      'Bara ditt första försök räknas. Klockan stannar medan du är borta från pusslet.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Hjälpmedel i det här pusslet: Ledtråd ×$hints, Ångra ×$undos. Ingen Felfri.';
  }

  @override
  String get dailyStart => 'Börja';

  @override
  String get dailyOfflineTitle => 'Inget internet';

  @override
  String get dailyOfflineBody =>
      'Dagens pussel kräver internetanslutning. Försök igen när du är online.';

  @override
  String get dailyNotReady =>
      'Dagens pussel är inte klart än. Försök igen lite senare.';

  @override
  String get dailyClosed =>
      'Den här dagens pussel är stängt. Nästa börjar 00:00 UTC.';

  @override
  String get dailyFailed => 'Något gick fel. Försök igen lite senare.';

  @override
  String get dailyHelperUsedUp =>
      'Det här hjälpmedlet är slut för dagens pussel.';

  @override
  String get profileNameTitle => 'Profilnamn';

  @override
  String profileNameBody(int min, int max) {
    return 'Andra ser det här namnet på topplistan. $min–$max bokstäver eller siffror, med ett mellanslag mellan orden.';
  }

  @override
  String get profileNameHint => 'Ditt namn';

  @override
  String get profileNameInvalid => 'Namnet följer inte reglerna.';

  @override
  String get save => 'Spara';

  @override
  String get dailySending => 'Skickar ditt resultat…';

  @override
  String get dailySendFailed =>
      'Ditt resultat kunde inte skickas. Det skickas när du är online.';

  @override
  String get retry => 'Försök igen';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Din placering: $rank av $players';
  }

  @override
  String get leaderboard => 'Topplista';

  @override
  String get leaderboardToday => 'Idag';

  @override
  String get leaderboardYesterday => 'Igår';

  @override
  String get leaderboardNote => 'Dagen byts 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Ingen har löst det än.';

  @override
  String get leaderboardNotPlayed => 'Du löste inte den här dagens pussel.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Priser till topp 3: $first / $second / $third stjärnstoft';
  }

  @override
  String get streakTitle => 'Daglig svit';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagar',
      one: '$n dag',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Frysningar: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Lös dagens pussel varje dag för att öka din svit. En frysning räddar en missad dag men läggs inte till sviten. Var $week:e dag får du +$bonus stjärnstoft.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Lös $solves dagliga pussel till för att få en frysning.';
  }

  @override
  String get streakFreezeFull =>
      'Dina frysningar är fulla. En ny börjar byggas upp när du använder en.';

  @override
  String get prizeTitle => 'Grattis!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Du kom på plats #$rank i gårdagens pussel! +$dust stjärnstoft';
  }

  @override
  String get freezeName => 'Svitfrysning';

  @override
  String freezeInfo(int max) {
    return 'Behåller din dagliga svit när du missar en dag. Du kan ha upp till $max.';
  }

  @override
  String get freezeBuy => 'Köp';

  @override
  String freezeConfirm(int price) {
    return 'Köpa 1 svitfrysning för $price stjärnstoft?';
  }

  @override
  String get freezeBought => 'Svitfrysning köpt.';

  @override
  String get profileName => 'Profilnamn';

  @override
  String get change => 'Ändra';

  @override
  String freezeFull(int max) {
    return 'Du kan ha högst $max frysningar.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Koppla';

  @override
  String get linkedGooglePlay => 'Kopplad';

  @override
  String get linkedGooglePlayDone =>
      'Din profil är kopplad till Google Play. Koppla den på en ny telefon också så följer ditt namn, din svit och dina framsteg med.';

  @override
  String get linkedGooglePlaySwitched =>
      'Bytte till profilen för det här Google Play-kontot.';

  @override
  String get linkFailed =>
      'Det gick inte att koppla till Google Play. Försök igen.';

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
  String get unlinkTitle => 'Koppla från Google Play?';

  @override
  String get unlinkBody =>
      'Dina framsteg stannar på den här telefonen; molnsparningen, namnet och sviten stannar på Google Play-kontot. För att byta konto, byt först konto i Play Games-appen och tryck sedan på Koppla här igen.';

  @override
  String get unlink => 'Koppla från';

  @override
  String get unlinkDone => 'Google Play är frånkopplat.';

  @override
  String get adFreeActive => 'Reklamfritt';

  @override
  String get redeemCode => 'Lös in en kod';

  @override
  String get redeemCodeBody =>
      'Skriv koden du har fått. Varje kod fungerar en gång per konto.';

  @override
  String get redeem => 'Lös in';

  @override
  String get codeInvalid => 'Koden är ogiltig. Kontrollera bokstäverna.';

  @override
  String get codeAlreadyUsed => 'Du har redan använt den här koden.';

  @override
  String get codeUsedUp => 'Den här koden är förbrukad.';

  @override
  String get codeExpired => 'Den här koden har gått ut.';

  @override
  String get codeOffline =>
      'Du behöver internetanslutning för att lösa in en kod.';

  @override
  String get codeRedeemed => 'Koden inlöst';

  @override
  String codeRewardDust(int dust) {
    return '+$dust stjärnstoft';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklam borttagen';

  @override
  String codeRewardItem(String name) {
    return 'Nytt: $name';
  }

  @override
  String get codeRewardNothingNew => 'Du har redan allt som den här koden ger.';

  @override
  String get codeAdFreeLinkTip =>
      'Koppla Google Play (Inställningar) så följer reklamfritt spel med till en ny telefon.';

  @override
  String get shopDust => 'Stoft';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString stjärnstoft';
  }

  @override
  String dustBonus(int percent) {
    return '$percent % mer';
  }

  @override
  String get removeAds => 'Ta bort reklam';

  @override
  String get removeAdsBody =>
      'Ingen mer reklam mellan nivåerna. Stannar på ditt Google-konto, även på en ny telefon.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString stjärnstoft har lagts till.';
  }

  @override
  String get storePending =>
      'Betalningen väntar. Den läggs till så fort den har gått igenom.';

  @override
  String get storeFailed => 'Köpet gick inte igenom. Försök igen.';

  @override
  String get storeUnavailable =>
      'Köp är inte tillgängliga just nu. Kontrollera att Google Play Store är installerad och uppdaterad.';

  @override
  String get dailyReminder => 'Daglig påminnelse';

  @override
  String get reminderTitle => 'Ett nytt dagligt pussel är klart';

  @override
  String get reminderBody => 'Dagens pussel väntar på dig.';

  @override
  String reminderBodyStreak(int count) {
    return 'Håll igång din svit på $count dagar!';
  }

  @override
  String get reminderAskTitle => 'Påminna dig i morgon?';

  @override
  String get reminderAskBody =>
      'Vi kan skicka en avisering när nästa dagliga pussel är klart. Du kan stänga av det i Inställningar när du vill.';

  @override
  String get reminderAskYes => 'Ja, påminn mig';

  @override
  String get reminderAskNo => 'Inte nu';

  @override
  String get reminderDenied =>
      'Aviseringar är avstängda för den här appen. Du kan tillåta dem i telefonens inställningar.';

  @override
  String get cloudSaveTitle => 'Molnsparning hittad';

  @override
  String get cloudSaveBody =>
      'Det här Google Play-kontot har andra framsteg sparade. Vilka vill du behålla? De andra ersätts.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Moln: nivå $level · $dust stjärnstoft';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Den här telefonen: nivå $level · $dust stjärnstoft';
  }

  @override
  String get cloudSaveUseCloud => 'Moln';

  @override
  String get cloudSaveUsePhone => 'Den här telefonen';

  @override
  String cloudSaveRestored(int level) {
    return 'Molnsparning laddad: nivå $level.';
  }

  @override
  String get deleteAccount => 'Radera mitt konto';

  @override
  String get deleteAccountTitle => 'Radera ditt konto?';

  @override
  String get deleteAccountBody =>
      'Ditt profilnamn, din svit, din molnsparning och dina rader på topplistan raderas. Dina nivåframsteg och ditt stjärnstoft stannar på den här telefonen. Det går inte att ångra.';

  @override
  String get deleteAccountDone => 'Ditt konto har raderats.';

  @override
  String get delete => 'Radera';

  @override
  String dailyServerError(String code) {
    return 'Något gick fel på servern ($code). Försök igen lite senare.';
  }
}
