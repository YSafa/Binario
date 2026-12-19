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
  String get daily => 'Dagens opgave';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Dagens opgave · $difficulty';
  }

  @override
  String get continueDaily => 'Fortsæt dagens opgave';

  @override
  String todaysRanking(int rank) {
    return 'Dagens rangliste · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Ny opgave om $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours t $minutes min';
  }

  @override
  String get difficultyEasy => 'Let';

  @override
  String get difficultyMedium => 'Middel';

  @override
  String get difficultyHard => 'Svær';

  @override
  String get dailyLabel => 'Dagligt';

  @override
  String get dailyStartBody =>
      'Kun dit første forsøg tæller. Uret stopper, mens du er væk fra opgaven.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Hjælpere i denne opgave: Tip ×$hints, Fortryd ×$undos. Ingen Fejlfri.';
  }

  @override
  String get dailyStart => 'Start';

  @override
  String get dailyOfflineTitle => 'Intet internet';

  @override
  String get dailyOfflineBody =>
      'Dagens opgave kræver en internetforbindelse. Prøv igen, når du er online.';

  @override
  String get dailyNotReady =>
      'Dagens opgave er ikke klar endnu. Prøv igen lidt senere.';

  @override
  String get dailyClosed =>
      'Denne dags opgave er lukket. Den næste starter kl. 00:00 UTC.';

  @override
  String get dailyFailed => 'Noget gik galt. Prøv igen lidt senere.';

  @override
  String get dailyHelperUsedUp => 'Denne hjælper er brugt op i dagens opgave.';

  @override
  String get profileNameTitle => 'Profilnavn';

  @override
  String profileNameBody(int min, int max) {
    return 'Andre ser dette navn på ranglisten. $min–$max bogstaver eller tal, med ét mellemrum mellem ordene.';
  }

  @override
  String get profileNameHint => 'Dit navn';

  @override
  String get profileNameInvalid => 'Navnet følger ikke reglerne.';

  @override
  String get save => 'Gem';

  @override
  String get dailySending => 'Sender dit resultat…';

  @override
  String get dailySendFailed =>
      'Dit resultat kunne ikke sendes. Det bliver sendt, når du er online.';

  @override
  String get retry => 'Prøv igen';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Din placering: $rank af $players';
  }

  @override
  String get leaderboard => 'Rangliste';

  @override
  String get leaderboardToday => 'I dag';

  @override
  String get leaderboardYesterday => 'I går';

  @override
  String get leaderboardNote => 'Dagen skifter kl. 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Ingen har løst den endnu.';

  @override
  String get leaderboardNotPlayed => 'Du løste ikke denne dags opgave.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Præmier til top 3: $first / $second / $third stjernestøv';
  }

  @override
  String get streakTitle => 'Daglig stime';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dage',
      one: '$n dag',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Frysninger: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Løs dagens opgave hver dag for at gøre din stime længere. En frysning redder en mistet dag, men lægges ikke til stimen. Hver $week. dag får du +$bonus stjernestøv.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Løs $solves daglige opgaver mere for at få en frysning.';
  }

  @override
  String get streakFreezeFull =>
      'Dine frysninger er fyldt op. En ny begynder at blive optjent, når du bruger en.';

  @override
  String get prizeTitle => 'Tillykke!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Du blev nr. $rank i gårsdagens opgave! +$dust stjernestøv';
  }

  @override
  String get freezeName => 'Stimefrysning';

  @override
  String freezeInfo(int max) {
    return 'Bevarer din daglige stime, når du springer en dag over. Du kan have op til $max.';
  }

  @override
  String get freezeBuy => 'Køb';

  @override
  String freezeConfirm(int price) {
    return 'Køb 1 stimefrysning for $price stjernestøv?';
  }

  @override
  String get freezeBought => 'Stimefrysning købt.';

  @override
  String get profileName => 'Profilnavn';

  @override
  String get change => 'Skift';

  @override
  String freezeFull(int max) {
    return 'Du kan højst have $max frysninger.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Tilknyt';

  @override
  String get linkedGooglePlay => 'Tilknyttet';

  @override
  String get linkedGooglePlayDone =>
      'Din profil er tilknyttet Google Play. Tilknyt den også på en ny telefon, så følger dit navn, din stime og dine fremskridt med.';

  @override
  String get linkedGooglePlaySwitched =>
      'Skiftede til profilen for denne Google Play-konto.';

  @override
  String get linkFailed => 'Kunne ikke tilknytte Google Play. Prøv igen.';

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
  String get unlinkTitle => 'Fjern tilknytning til Google Play?';

  @override
  String get unlinkBody =>
      'Dine fremskridt bliver på denne telefon; din cloudlagring, dit navn og din stime bliver på Google Play-kontoen. Vil du skifte konto, så skift først konto i Play Games-appen, og tryk derefter på Tilknyt her igen.';

  @override
  String get unlink => 'Fjern tilknytning';

  @override
  String get unlinkDone => 'Google Play er ikke længere tilknyttet.';

  @override
  String get adFreeActive => 'Reklamefri';

  @override
  String get redeemCode => 'Indløs en kode';

  @override
  String get redeemCodeBody =>
      'Skriv den kode, du har fået. Hver kode virker én gang pr. konto.';

  @override
  String get redeem => 'Indløs';

  @override
  String get codeInvalid => 'Koden er ugyldig. Tjek bogstaverne.';

  @override
  String get codeAlreadyUsed => 'Du har allerede brugt denne kode.';

  @override
  String get codeUsedUp => 'Denne kode er brugt op.';

  @override
  String get codeExpired => 'Denne kode er udløbet.';

  @override
  String get codeOffline =>
      'Det kræver en internetforbindelse at indløse en kode.';

  @override
  String get codeRedeemed => 'Kode indløst';

  @override
  String codeRewardDust(int dust) {
    return '+$dust stjernestøv';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklamer fjernet';

  @override
  String codeRewardItem(String name) {
    return 'Nyt: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Du har allerede alt, hvad denne kode giver.';

  @override
  String get codeAdFreeLinkTip =>
      'Tilknyt Google Play (Indstillinger), så følger reklamefri spil med til en ny telefon.';

  @override
  String get shopDust => 'Støv';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString stjernestøv';
  }

  @override
  String dustBonus(int percent) {
    return '$percent % mere';
  }

  @override
  String get removeAds => 'Fjern reklamer';

  @override
  String get removeAdsBody =>
      'Ingen flere reklamer mellem banerne. Bliver på din Google-konto, også på en ny telefon.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString stjernestøv tilføjet.';
  }

  @override
  String get storePending =>
      'Betalingen afventer. Den bliver tilføjet, så snart den går igennem.';

  @override
  String get storeFailed => 'Købet gik ikke igennem. Prøv igen.';

  @override
  String get storeUnavailable =>
      'Køb er ikke tilgængelige lige nu. Sørg for, at Google Play Store er installeret og opdateret.';

  @override
  String get dailyReminder => 'Daglig påmindelse';

  @override
  String get reminderTitle => 'En ny daglig opgave er klar';

  @override
  String get reminderBody => 'Dagens opgave venter på dig.';

  @override
  String reminderBodyStreak(int count) {
    return 'Hold din stime på $count dage i gang!';
  }

  @override
  String get reminderAskTitle => 'Skal vi minde dig i morgen?';

  @override
  String get reminderAskBody =>
      'Vi kan sende en notifikation, når den næste daglige opgave er klar. Du kan slå det fra i Indstillinger når som helst.';

  @override
  String get reminderAskYes => 'Ja, mind mig';

  @override
  String get reminderAskNo => 'Ikke nu';

  @override
  String get reminderDenied =>
      'Notifikationer er slået fra for denne app. Du kan tillade dem i telefonens indstillinger.';

  @override
  String get cloudSaveTitle => 'Cloudlagring fundet';

  @override
  String get cloudSaveBody =>
      'Denne Google Play-konto har andre fremskridt gemt. Hvilke vil du beholde? De andre bliver erstattet.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: bane $level · $dust stjernestøv';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Denne telefon: bane $level · $dust stjernestøv';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'Denne telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Cloudlagring indlæst: bane $level.';
  }

  @override
  String get deleteAccount => 'Slet min konto';

  @override
  String get deleteAccountTitle => 'Slet din konto?';

  @override
  String get deleteAccountBody =>
      'Dit profilnavn, din stime, din cloudlagring og dine rækker på ranglisten slettes. Dine fremskridt i banerne og dit stjernestøv bliver på denne telefon. Det kan ikke fortrydes.';

  @override
  String get deleteAccountDone => 'Din konto er slettet.';

  @override
  String get delete => 'Slet';

  @override
  String dailyServerError(String code) {
    return 'Noget gik galt på serveren ($code). Prøv igen lidt senere.';
  }
}
