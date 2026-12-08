// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get subtitle => 'Et logisk puslespil med stjerner og måner';

  @override
  String get play => 'Spil';

  @override
  String get continueGame => 'Fortsæt';

  @override
  String get howToPlay => 'Sådan spiller du';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Tilbage';

  @override
  String level(int n) {
    return 'Bane $n';
  }

  @override
  String playLevel(int n) {
    return 'Spil · Bane $n';
  }

  @override
  String continueLevel(int n) {
    return 'Fortsæt · Bane $n';
  }

  @override
  String get levels => 'Baner';

  @override
  String get levelNotSolved => 'Ikke løst endnu';

  @override
  String get levelNoRecord =>
      'Denne bane har ingen rekord endnu. Løs den igen for at se en her.';

  @override
  String get recordTime => 'Bedste tid';

  @override
  String get recordMoves => 'Færrest træk';

  @override
  String get recordNoHints => 'Uden tip';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nej';

  @override
  String get cancel => 'Annuller';

  @override
  String get abandonTitle => 'Påbegyndt bane';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Bane $unfinished er ikke færdig. Vil du forlade den og åbne bane $next? Fremskridtet i den påbegyndte bane går tabt.';
  }

  @override
  String get challenge => 'Udfordring ✦';

  @override
  String get challengeBody =>
      'Denne bane kræver lidt mere omtanke: Du skal måske se på en hel række eller kolonne på én gang.';

  @override
  String get time => 'Tid';

  @override
  String get moves => 'Træk';

  @override
  String get levelLabel => 'Bane';

  @override
  String get hints => 'Tip';

  @override
  String get winTitle => 'Puslespillet er løst';

  @override
  String get nextLevel => 'Næste bane';

  @override
  String get mainMenu => 'Hovedmenu';

  @override
  String get hint => 'Tip';

  @override
  String get hintTitle => 'Tip';

  @override
  String get hintMistakeTitle => 'Der er en fejl';

  @override
  String get applyHint => 'Placer';

  @override
  String get clearCell => 'Ryd';

  @override
  String get close => 'Luk';

  @override
  String get undo => 'Fortryd';

  @override
  String get restart => 'Forfra';

  @override
  String get rewind => 'Fejlfri';

  @override
  String get dust => 'Stjernestøv';

  @override
  String get token => 'Polet';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Butik';

  @override
  String get shopThemes => 'Temaer';

  @override
  String get shopStars => 'Stjerner';

  @override
  String get shopMoons => 'Måner';

  @override
  String get shopColors => 'Farver';

  @override
  String get helpers => 'Hjælpere';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Tip',
      'undo': 'Fortryd',
      'other': 'Fejlfri',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Viser næste skridt og hvorfor; er der en fejl på brættet, vises den først.',
      'undo': 'Fortryder dit sidste træk.',
      'other': 'Sætter brættet tilbage til sidste gang, det var helt rigtigt, og fortryder trækkene efter.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Du har: $n';
  }

  @override
  String get all => 'Alle';

  @override
  String get confirmPurchase => 'Køb';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Køb · $count × $name · $price støv';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name for $price stjernestøv. Bekræft?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name tilføjet.';
  }

  @override
  String get colorFor => 'Farve:';

  @override
  String get forStars => 'Stjerner';

  @override
  String get forMoons => 'Måner';

  @override
  String get usedOnStars => 'på stjerner';

  @override
  String get usedOnMoons => 'på måner';

  @override
  String usedOn(String where) {
    return 'Bruges $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'månerne',
      'other': 'stjernerne',
    });
    return 'Denne farve bruges på $_temp0. Stjerner og måner kan ikke have samme farve.';
  }

  @override
  String get inventory => 'Beholdning';

  @override
  String get inUse => 'I brug';

  @override
  String get owned => 'Ejet';

  @override
  String get use => 'Brug';

  @override
  String buyFor(int price) {
    return 'Køb · $price stjernestøv';
  }

  @override
  String get bought => 'Købt og i brug.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Udseende: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Nat',
      'sunset': 'Solnedgang',
      'ocean': 'Ocean',
      'forest': 'Skov',
      'lavender': 'Lavendel',
      'aurora': 'Nordlys',
      'desert': 'Ørken',
      'glacier': 'Gletsjer',
      'nebula': 'Galakse',
      'coral': 'Rev',
      'midnight': 'Midnat',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sol',
      'nova': 'Gnist',
      'polar': 'Nordstjerne',
      'vega': 'Vega',
      'halo': 'Glorie',
      'aurora': 'Daggry',
      'comet': 'Komet',
      'zenith': 'Zenit',
      'ember': 'Glød',
      'astra': 'Astra',
      'lyra': 'Lyre',
      'sirius': 'Sirius',
      'dawn': 'Morgenrøde',
      'pulse': 'Puls',
      'prism': 'Prisme',
      'cosmos': 'Kosmos',
      'flare': 'Flamme',
      'arctic': 'Frost',
      'lotus': 'Lotus',
      'ion': 'Ion',
      'crown': 'Krone',
      'echo': 'Ekko',
      'orbit': 'Bane',
      'radiant': 'Stråleglans',
      'solstice': 'Solhverv',
      'mirage': 'Luftspejling',
      'nebula': 'Tåge',
      'photon': 'Foton',
      'celeste': 'Himmel',
      'equinox': 'Jævndøgn',
      'lumen': 'Lys',
      'quasar': 'Kvasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Segl',
      'dusk': 'Tusmørke',
      'eclipse': 'Formørkelse',
      'tide': 'Tidevand',
      'selene': 'Fuldmåne',
      'noctis': 'Mørke',
      'crescent': 'Krater',
      'velvet': 'Fløjl',
      'indigo': 'Natblå',
      'twilight': 'Aften',
      'dream': 'Drøm',
      'misty': 'Diset',
      'opal': 'Opal',
      'bluehour': 'Blå time',
      'iris': 'Iris',
      'astral': 'Stjerneklar',
      'rosemoon': 'Rosenmåne',
      'coral': 'Koral',
      'blush': 'Rødme',
      'amethyst': 'Ametyst',
      'lavender': 'Marmor',
      'marine': 'Hav',
      'lagoon': 'Vig',
      'mint': 'Brise',
      'jade': 'Jade',
      'pearl': 'Perle',
      'frost': 'Rimfrost',
      'silver': 'Sølv',
      'cloud': 'Bomuld',
      'moonstone': 'Månesten',
      'horizon': 'Horisont',
      'aether': 'Æter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Guld',
      'cb692f6': 'Lilla',
      'cfde047': 'Citron',
      'cfbbf24': 'Solsikke',
      'cf59e0b': 'Rav',
      'cd97706': 'Honning',
      'cfdba74': 'Fersken',
      'cfb923c': 'Mandarin',
      'cf97316': 'Orange',
      'cff8a5b': 'Laks',
      'cfb7185': 'Rose',
      'cfda4af': 'Pudderrosa',
      'cf472b6': 'Pink',
      'cf0abfc': 'Orkidé',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Syren',
      'cc084fc': 'Ametyst',
      'ca78bfa': 'Viol',
      'c8b5cf6': 'Drue',
      'ca5b4fc': 'Sky',
      'c818cf8': 'Singrøn',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Isblå',
      'c60a5fa': 'Himmelblå',
      'c38bdf8': 'Hav',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Akvamarin',
      'c22d3ee': 'Turkis',
      'c5eead4': 'Vandgrøn',
      'c2dd4bf': 'Lagune',
      'c14b8a6': 'Blågrøn',
      'c6ee7b7': 'Mynte',
      'c86efac': 'Spire',
      'ca3e635': 'Lime',
      'cbef264': 'Pistacie',
      'cd9f99d': 'Tegrøn',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x stjernestøv · Se en reklame';

  @override
  String dustAdOffer(int dust) {
    return 'Se en reklame +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Du fik +$dust stjernestøv.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Belønning fordoblet: +$dust stjernestøv.';
  }

  @override
  String get adUnavailable =>
      'Reklamen kunne ikke indlæses lige nu. Prøv igen om lidt.';

  @override
  String get privacyOptions => 'Privatlivsindstillinger';

  @override
  String get notEnoughDust =>
      'Du har ikke nok stjernestøv. Løs baner for at få mere.';

  @override
  String get noMistakes => 'Ingen fejl, dit bræt er på rette vej.';

  @override
  String get alreadyChecked =>
      'Du har allerede tjekket dette bræt. Lav et nyt træk først.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust stjernestøv · Tip: $hintTokens · Fortryd: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Tip +$hints, Fortryd +$undos';
  }

  @override
  String get settings => 'Indstillinger';

  @override
  String get sfxVolume => 'Lydeffekter';

  @override
  String get darkTheme => 'Mørkt tema';

  @override
  String get vibration => 'Vibration';

  @override
  String get language => 'Sprog';

  @override
  String get languageSoon => 'Kommer snart';

  @override
  String get backToMenu => 'Tilbage til hovedmenuen';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Version $version';
  }

  @override
  String get tutorial => 'Introduktion';

  @override
  String get openTutorial => 'Åbn introduktionen';

  @override
  String get skip => 'Spring over';

  @override
  String get start => 'Start';

  @override
  String get tutorialWrong => 'Ikke endnu, tryk en gang til.';

  @override
  String get tutorialWell => 'Flot!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tryk for at placere',
      'pair': 'Højst to ved siden af hinanden',
      'lineFull': 'Halvt stjerner, halvt måner',
      'constraint': 'Tegnene = og ×',
      'other': 'Du er klar!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Hvert tryk på et felt ændrer det: tomt → stjerne → måne. Sæt en stjerne i det lysende felt.',
      'pair': 'I en række eller kolonne må tre ens symboler ikke stå ved siden af hinanden. Hvis du sidder fast, hjælper Tip: tryk på Tip nedenfor.',
      'lineFull': 'Hver række og kolonne har 3 stjerner og 3 måner. I denne række er en fjerde måne kommet med ved en fejl. Fortryd fortryder dit sidste træk: tryk på Fortryd.',
      'constraint': 'Felter forbundet med = er ens, med × forskellige. Dine to sidste træk indeholder en fejl. Fejlfri sætter brættet tilbage til sidste gang, det var helt rigtigt: tryk på Fejlfri.',
      'other': 'Hvert puslespil kan løses med ren logik, uden at gætte. Tip, Fortryd og Fejlfri er med dig på hver bane. God fornøjelse!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Tip viser næste skridt og hvorfor: en tredje måne kan ikke stå ved siden af de to markerede måner. Sæt en stjerne i det lysende felt.',
      'lineFull': 'Månen blev fortrudt. Rækken har allerede 3 måner; hvad skal der stå i det sidste felt?',
      'constraint': 'De forkerte træk blev fortrudt. Nabofeltet er en måne, og der står et = imellem; hvad skal der stå i det lysende felt?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Hjælpere og belønninger';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'På hver bane har du gratis: tip $hints, fortryd $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'For hver $every baner giver første løsning tip +$hints og fortryd +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Når gratisbrug og poletter er brugt op, koster hjælpere stjernestøv: tip $hint, fortryd $undo, Fejlfri $rewind. Du kan også købe dem på forhånd under fanen Hjælpere i butikken.';
  }

  @override
  String get helperRuleCheck =>
      'Fejlfri tjekker ikke det samme bræt to gange; lav et nyt træk, før du bruger den igen.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'At løse en ny bane første gang giver $reward stjernestøv, og +$bonus mere uden tip. Udfordringer giver $multiplier gange så meget.';
  }

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statSolved => 'Løst';

  @override
  String get statBest => 'Bedste tid';

  @override
  String get statAverage => 'Gennemsnit';

  @override
  String get statNoHints => 'Løst uden tip';

  @override
  String get statLevel => 'Nuværende bane';

  @override
  String get statTotal => 'Samlet tid';

  @override
  String get statHintsUsed => 'Brugte tip';

  @override
  String get statFewestMoves => 'Færrest træk';

  @override
  String get statAverageMoves => 'Træk i snit';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (B$level)';
  }

  @override
  String get newRecord => 'Ny rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Ingen løste baner endnu. Din statistik vises her, når du har klaret den første bane.';

  @override
  String get rule1 =>
      'Sæt en stjerne eller en måne i hvert felt. Hvert tryk ændrer det: tomt → stjerne → måne → tomt.';

  @override
  String get rule2 =>
      'I en række eller kolonne må højst to ens symboler stå ved siden af hinanden.';

  @override
  String get rule3 => 'Hver række og kolonne har 3 stjerner og 3 måner.';

  @override
  String get rule4 =>
      'Felter forbundet med = skal være ens, med × forskellige.';

  @override
  String get rule5 =>
      'Hvert puslespil kan løses med ren logik, uden at gætte. Hvis du sidder fast, viser Tip næste skridt og hvorfor.';

  @override
  String get hintThreeInARow =>
      'Tre ens symboler må ikke stå ved siden af hinanden. Skift et af de markerede felter.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'række',
      'other': 'kolonne',
    });
    return 'Hver række og kolonne skal have 3 stjerner og 3 måner. Den markerede $_temp0 har for mange af dette symbol.';
  }

  @override
  String get hintSameBroken => 'Felter forbundet med = skal have samme symbol.';

  @override
  String get hintDifferentBroken =>
      'Felter forbundet med × skal have forskellige symboler.';

  @override
  String get hintWrongCell =>
      'Det markerede felt er forkert. Ingen regel er brudt lige nu, men med dette symbol kan puslespillet ikke løses. Ryd feltet.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerne',
      'other': 'måne',
    });
    return 'Det markerede felt skal være en $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stjerner',
      'other': 'måner',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stjerner',
      'other': 'måner',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerne',
      'other': 'måne',
    });
    return 'To $_temp0 står ved siden af hinanden. Tre $_temp1 på stribe er ikke tilladt, så det markerede felt skal være en $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stjerner',
      'other': 'måner',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stjerne',
      'other': 'måne',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'stjerner',
      'other': 'måner',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerne',
      'other': 'måne',
    });
    return 'Der er kun ét hul mellem to $_temp0. En $_temp1 der ville give tre $_temp2 på stribe, så det markerede felt skal være en $_temp3.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerne',
      'other': 'måne',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerne',
      'other': 'måne',
    });
    return 'Tegnet = betyder, at begge felter er ens. Nabofeltet er en $_temp0, så det markerede felt skal også være en $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stjerne',
      'other': 'måne',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerne',
      'other': 'måne',
    });
    return 'Tegnet × betyder, at de to felter er forskellige. Nabofeltet er en $_temp0, så det markerede felt skal være en $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'række',
      'other': 'kolonne',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stjerner',
      'other': 'måner',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerner',
      'other': 'måner',
    });
    return 'Denne $_temp0 har allerede 3 $_temp1. De øvrige felter skal være $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'række',
      'other': 'kolonne',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerne',
      'other': 'måne',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'rækken',
      'other': 'kolonnen',
    });
    return 'Enhver måde at udfylde denne $_temp0 efter reglerne giver en $_temp1 i det markerede felt. Tænk på hullerne og tegnene i $_temp2 samlet.';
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
