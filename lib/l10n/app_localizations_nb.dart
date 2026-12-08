// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get subtitle => 'Et logikkpuslespill med stjerner og måner';

  @override
  String get play => 'Spill';

  @override
  String get continueGame => 'Fortsett';

  @override
  String get howToPlay => 'Slik spiller du';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Tilbake';

  @override
  String level(int n) {
    return 'Brett $n';
  }

  @override
  String playLevel(int n) {
    return 'Spill · Brett $n';
  }

  @override
  String continueLevel(int n) {
    return 'Fortsett · Brett $n';
  }

  @override
  String get levels => 'Brett';

  @override
  String get levelNotSolved => 'Ikke løst ennå';

  @override
  String get levelNoRecord =>
      'Dette brettet har ingen rekord ennå. Løs det igjen for å se en her.';

  @override
  String get recordTime => 'Beste tid';

  @override
  String get recordMoves => 'Færrest trekk';

  @override
  String get recordNoHints => 'Uten hint';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nei';

  @override
  String get cancel => 'Avbryt';

  @override
  String get abandonTitle => 'Påbegynt brett';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Brett $unfinished er ikke ferdig. Vil du forlate det og åpne brett $next? Fremgangen i det påbegynte brettet går tapt.';
  }

  @override
  String get challenge => 'Utfordring ✦';

  @override
  String get challengeBody =>
      'Dette brettet krever litt mer tenking: Du må kanskje se på en hel rad eller kolonne på én gang.';

  @override
  String get time => 'Tid';

  @override
  String get moves => 'Trekk';

  @override
  String get levelLabel => 'Brett';

  @override
  String get hints => 'Hint';

  @override
  String get winTitle => 'Puslespillet er løst';

  @override
  String get nextLevel => 'Neste brett';

  @override
  String get mainMenu => 'Hovedmeny';

  @override
  String get hint => 'Hint';

  @override
  String get hintTitle => 'Hint';

  @override
  String get hintMistakeTitle => 'Det er en feil';

  @override
  String get applyHint => 'Plasser';

  @override
  String get clearCell => 'Tøm';

  @override
  String get close => 'Lukk';

  @override
  String get undo => 'Angre';

  @override
  String get restart => 'Start på nytt';

  @override
  String get rewind => 'Feilfri';

  @override
  String get dust => 'Stjernestøv';

  @override
  String get token => 'Polett';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Butikk';

  @override
  String get shopThemes => 'Temaer';

  @override
  String get shopStars => 'Stjerner';

  @override
  String get shopMoons => 'Måner';

  @override
  String get shopColors => 'Farger';

  @override
  String get helpers => 'Hjelpere';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Hint',
      'undo': 'Angre',
      'other': 'Feilfri',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Viser neste steg og hvorfor; er det en feil på brettet, vises den først.',
      'undo': 'Angrer det siste trekket ditt.',
      'other': 'Setter brettet tilbake til sist det var helt riktig, og angrer trekkene etter.',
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
  String get confirmPurchase => 'Kjøp';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Kjøp · $count × $name · $price støv';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name for $price stjernestøv. Bekreft?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name lagt til.';
  }

  @override
  String get colorFor => 'Farge:';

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
    return 'Brukes $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'månene',
      'other': 'stjernene',
    });
    return 'Denne fargen brukes på $_temp0. Stjerner og måner kan ikke ha samme farge.';
  }

  @override
  String get inventory => 'Beholdning';

  @override
  String get inUse => 'I bruk';

  @override
  String get owned => 'Eid';

  @override
  String get use => 'Bruk';

  @override
  String buyFor(int price) {
    return 'Kjøp · $price stjernestøv';
  }

  @override
  String get bought => 'Kjøpt og i bruk.';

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
      'sunset': 'Solnedgang',
      'ocean': 'Hav',
      'forest': 'Skog',
      'lavender': 'Lavendel',
      'aurora': 'Nordlys',
      'desert': 'Ørken',
      'glacier': 'Isbre',
      'nebula': 'Galakse',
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
      'nova': 'Gnist',
      'polar': 'Nordstjerne',
      'vega': 'Vega',
      'halo': 'Glorie',
      'aurora': 'Daggry',
      'comet': 'Komet',
      'zenith': 'Senit',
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
      'solstice': 'Solverv',
      'mirage': 'Hildring',
      'nebula': 'Tåke',
      'photon': 'Foton',
      'celeste': 'Himmel',
      'equinox': 'Jevndøgn',
      'lumen': 'Lys',
      'quasar': 'Kvasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sigd',
      'dusk': 'Skumring',
      'eclipse': 'Formørkelse',
      'tide': 'Tidevann',
      'selene': 'Fullmåne',
      'noctis': 'Mørke',
      'crescent': 'Krater',
      'velvet': 'Fløyel',
      'indigo': 'Nattblå',
      'twilight': 'Kveld',
      'dream': 'Drøm',
      'misty': 'Tåkete',
      'opal': 'Opal',
      'bluehour': 'Blåtimen',
      'iris': 'Iris',
      'astral': 'Stjerneklar',
      'rosemoon': 'Rosemåne',
      'coral': 'Korall',
      'blush': 'Rødme',
      'amethyst': 'Ametyst',
      'lavender': 'Marmor',
      'marine': 'Sjø',
      'lagoon': 'Vik',
      'mint': 'Bris',
      'jade': 'Jade',
      'pearl': 'Perle',
      'frost': 'Rimfrost',
      'silver': 'Sølv',
      'cloud': 'Bomull',
      'moonstone': 'Månestein',
      'horizon': 'Horisont',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Gull',
      'cb692f6': 'Lilla',
      'cfde047': 'Sitron',
      'cfbbf24': 'Solsikke',
      'cf59e0b': 'Rav',
      'cd97706': 'Honning',
      'cfdba74': 'Fersken',
      'cfb923c': 'Mandarin',
      'cf97316': 'Oransje',
      'cff8a5b': 'Laks',
      'cfb7185': 'Rose',
      'cfda4af': 'Pudderrosa',
      'cf472b6': 'Rosa',
      'cf0abfc': 'Orkidé',
      'ce879f9': 'Fuksia',
      'cd8b4fe': 'Syrin',
      'cc084fc': 'Ametyst',
      'ca78bfa': 'Fiol',
      'c8b5cf6': 'Drue',
      'ca5b4fc': 'Sky',
      'c818cf8': 'Gravmyrt',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Isblå',
      'c60a5fa': 'Himmelblå',
      'c38bdf8': 'Sjø',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Akvamarin',
      'c22d3ee': 'Turkis',
      'c5eead4': 'Vanngrønn',
      'c2dd4bf': 'Lagune',
      'c14b8a6': 'Blågrønn',
      'c6ee7b7': 'Mynte',
      'c86efac': 'Spire',
      'ca3e635': 'Lime',
      'cbef264': 'Pistasj',
      'cd9f99d': 'Tegrønn',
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
    return 'Du fikk +$dust stjernestøv.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Belønningen doblet: +$dust stjernestøv.';
  }

  @override
  String get adUnavailable =>
      'Reklamen kunne ikke lastes nå. Prøv igjen om litt.';

  @override
  String get privacyOptions => 'Personvernvalg';

  @override
  String get notEnoughDust =>
      'Du har ikke nok stjernestøv. Løs brett for å få mer.';

  @override
  String get noMistakes => 'Ingen feil, brettet ditt er på rett vei.';

  @override
  String get alreadyChecked =>
      'Du har allerede sjekket dette brettet. Gjør et nytt trekk først.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust stjernestøv · Hint: $hintTokens · Angre: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Hint +$hints, Angre +$undos';
  }

  @override
  String get settings => 'Innstillinger';

  @override
  String get sfxVolume => 'Lydeffekter';

  @override
  String get darkTheme => 'Mørkt tema';

  @override
  String get vibration => 'Vibrasjon';

  @override
  String get language => 'Språk';

  @override
  String get languageSoon => 'Kommer snart';

  @override
  String get backToMenu => 'Tilbake til hovedmenyen';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versjon $version';
  }

  @override
  String get tutorial => 'Innføring';

  @override
  String get openTutorial => 'Åpne innføringen';

  @override
  String get skip => 'Hopp over';

  @override
  String get start => 'Start';

  @override
  String get tutorialWrong => 'Ikke ennå, trykk én gang til.';

  @override
  String get tutorialWell => 'Flott!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Trykk for å plassere',
      'pair': 'Høyst to ved siden av hverandre',
      'lineFull': 'Halvt stjerner, halvt måner',
      'constraint': 'Tegnene = og ×',
      'other': 'Du er klar!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Hvert trykk på en rute endrer den: tom → stjerne → måne. Sett en stjerne i den lysende ruten.',
      'pair': 'I en rad eller kolonne kan ikke tre like symboler stå ved siden av hverandre. Står du fast, hjelper Hint: trykk på Hint nedenfor.',
      'lineFull': 'Hver rad og kolonne har 3 stjerner og 3 måner. I denne raden ble det satt en fjerde måne ved en feil. Angre angrer det siste trekket ditt: trykk på Angre.',
      'constraint': 'Ruter forbundet med = er like, med × ulike. De to siste trekkene dine har en feil. Feilfri setter brettet tilbake til sist det var helt riktig: trykk på Feilfri.',
      'other': 'Hvert puslespill kan løses med ren logikk, uten gjetting. Hint, Angre og Feilfri er med deg på hvert brett. Lykke til!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Hint viser neste steg og hvorfor: en tredje måne kan ikke stå ved siden av de to markerte månene. Sett en stjerne i den lysende ruten.',
      'lineFull': 'Månen ble angret. Raden har allerede 3 måner; hva skal stå i den siste ruten?',
      'constraint': 'De gale trekkene ble angret. Naboruten er en måne, og det står et = mellom dem; hva skal stå i den lysende ruten?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Hjelpere og belønninger';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'På hvert brett har du gratis: hint $hints, angre $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'For hvert $every. brett gir første løsning hint +$hints og angre +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Når gratisbruk og poletter er brukt opp, koster hjelpere stjernestøv: hint $hint, angre $undo, Feilfri $rewind. Du kan også kjøpe dem på forhånd under fanen Hjelpere i butikken.';
  }

  @override
  String get helperRuleCheck =>
      'Feilfri sjekker ikke det samme brettet to ganger; gjør et nytt trekk før du bruker den igjen.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Å løse et nytt brett første gang gir $reward stjernestøv, og +$bonus til uten hint. Utfordringer gir $multiplier ganger så mye.';
  }

  @override
  String get statsTitle => 'Statistikk';

  @override
  String get statSolved => 'Løst';

  @override
  String get statBest => 'Beste tid';

  @override
  String get statAverage => 'Snitt';

  @override
  String get statNoHints => 'Løst uten hint';

  @override
  String get statLevel => 'Nåværende brett';

  @override
  String get statTotal => 'Total tid';

  @override
  String get statHintsUsed => 'Brukte hint';

  @override
  String get statFewestMoves => 'Færrest trekk';

  @override
  String get statAverageMoves => 'Trekk i snitt';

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
      'Ingen løste brett ennå. Statistikken din vises her når du har klart det første brettet.';

  @override
  String get rule1 =>
      'Sett en stjerne eller en måne i hver rute. Hvert trykk endrer den: tom → stjerne → måne → tom.';

  @override
  String get rule2 =>
      'I en rad eller kolonne kan høyst to like symboler stå ved siden av hverandre.';

  @override
  String get rule3 => 'Hver rad og kolonne har 3 stjerner og 3 måner.';

  @override
  String get rule4 => 'Ruter forbundet med = må være like, med × ulike.';

  @override
  String get rule5 =>
      'Hvert puslespill kan løses med ren logikk, uten gjetting. Står du fast, viser Hint neste steg og hvorfor.';

  @override
  String get hintThreeInARow =>
      'Tre like symboler kan ikke stå ved siden av hverandre. Endre en av de markerte rutene.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'raden',
      'other': 'kolonnen',
    });
    return 'Hver rad og kolonne må ha 3 stjerner og 3 måner. Den markerte $_temp0 har for mange av dette symbolet.';
  }

  @override
  String get hintSameBroken => 'Ruter forbundet med = må ha samme symbol.';

  @override
  String get hintDifferentBroken =>
      'Ruter forbundet med × må ha ulike symboler.';

  @override
  String get hintWrongCell =>
      'Den markerte ruten er feil. Ingen regel er brutt nå, men med dette symbolet kan ikke puslespillet løses. Tøm ruten.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerne',
      'other': 'måne',
    });
    return 'Den markerte ruten må være en $_temp0.';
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
    return 'To $_temp0 står ved siden av hverandre. Tre $_temp1 på rad er ikke lov, så den markerte ruten må være en $_temp2.';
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
    return 'Det er bare én tom rute mellom to $_temp0. En $_temp1 der ville gitt tre $_temp2 på rad, så den markerte ruten må være en $_temp3.';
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
    return 'Tegnet = betyr at begge rutene er like. Naboruten er en $_temp0, så den markerte ruten må også være en $_temp1.';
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
    return 'Tegnet × betyr at de to rutene er ulike. Naboruten er en $_temp0, så den markerte ruten må være en $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'raden',
      'other': 'kolonnen',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stjerner',
      'other': 'måner',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerner',
      'other': 'måner',
    });
    return 'Denne $_temp0 har allerede 3 $_temp1. De andre rutene må være $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'raden',
      'other': 'kolonnen',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjerne',
      'other': 'måne',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'raden',
      'other': 'kolonnen',
    });
    return 'Alle måter å fylle denne $_temp0 på etter reglene gir en $_temp1 i den markerte ruten. Tenk på de tomme rutene og tegnene i $_temp2 sammen.';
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
