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
  String get daily => 'Dagens oppgave';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Dagens oppgave · $difficulty';
  }

  @override
  String get continueDaily => 'Fortsett dagens oppgave';

  @override
  String todaysRanking(int rank) {
    return 'Dagens rangering · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Ny oppgave om $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours t $minutes min';
  }

  @override
  String get difficultyEasy => 'Lett';

  @override
  String get difficultyMedium => 'Middels';

  @override
  String get difficultyHard => 'Vanskelig';

  @override
  String get dailyLabel => 'Daglig';

  @override
  String get dailyStartBody =>
      'Bare det første forsøket ditt teller. Klokka stopper mens du er borte fra oppgaven.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Hjelpere i denne oppgaven: Hint ×$hints, Angre ×$undos. Ingen Feilfri.';
  }

  @override
  String get dailyStart => 'Start';

  @override
  String get dailyOfflineTitle => 'Ikke internett';

  @override
  String get dailyOfflineBody =>
      'Dagens oppgave krever internettilkobling. Prøv igjen når du er på nett.';

  @override
  String get dailyNotReady =>
      'Dagens oppgave er ikke klar ennå. Prøv igjen litt senere.';

  @override
  String get dailyClosed =>
      'Denne dagens oppgave er stengt. Den neste starter kl. 00:00 UTC.';

  @override
  String get dailyFailed => 'Noe gikk galt. Prøv igjen litt senere.';

  @override
  String get dailyHelperUsedUp =>
      'Denne hjelperen er brukt opp i dagens oppgave.';

  @override
  String get profileNameTitle => 'Profilnavn';

  @override
  String profileNameBody(int min, int max) {
    return 'Andre ser dette navnet på rangeringen. $min–$max bokstaver eller sifre, med ett mellomrom mellom ordene.';
  }

  @override
  String get profileNameHint => 'Navnet ditt';

  @override
  String get profileNameInvalid => 'Navnet følger ikke reglene.';

  @override
  String get save => 'Lagre';

  @override
  String get dailySending => 'Sender resultatet ditt…';

  @override
  String get dailySendFailed =>
      'Resultatet ditt kunne ikke sendes. Det sendes når du er på nett.';

  @override
  String get retry => 'Prøv igjen';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Din plass: $rank av $players';
  }

  @override
  String get leaderboard => 'Rangering';

  @override
  String get leaderboardToday => 'I dag';

  @override
  String get leaderboardYesterday => 'I går';

  @override
  String get leaderboardNote => 'Dagen skifter kl. 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Ingen har løst den ennå.';

  @override
  String get leaderboardNotPlayed => 'Du løste ikke denne dagens oppgave.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Premier til topp 3: $first / $second / $third stjernestøv';
  }

  @override
  String get streakTitle => 'Daglig rekke';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dager',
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
    return 'Løs dagens oppgave hver dag for å gjøre rekken din lengre. En frysning redder en tapt dag, men legges ikke til rekken. Hver $week. dag får du +$bonus stjernestøv.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Løs $solves daglige oppgaver til for å få en frysning.';
  }

  @override
  String get streakFreezeFull =>
      'Frysningene dine er fulle. En ny begynner å bygge seg opp når du bruker en.';

  @override
  String get prizeTitle => 'Gratulerer!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Du ble nr. $rank i gårsdagens oppgave! +$dust stjernestøv';
  }

  @override
  String get freezeName => 'Rekkefrysning';

  @override
  String freezeInfo(int max) {
    return 'Holder på den daglige rekken din når du går glipp av en dag. Du kan ha opptil $max.';
  }

  @override
  String get freezeBuy => 'Kjøp';

  @override
  String freezeConfirm(int price) {
    return 'Kjøpe 1 rekkefrysning for $price stjernestøv?';
  }

  @override
  String get freezeBought => 'Rekkefrysning kjøpt.';

  @override
  String get profileName => 'Profilnavn';

  @override
  String get change => 'Endre';

  @override
  String freezeFull(int max) {
    return 'Du kan ha maks $max frysninger.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Koble til';

  @override
  String get linkedGooglePlay => 'Tilkoblet';

  @override
  String get linkedGooglePlayDone =>
      'Profilen din er koblet til Google Play. Koble den til på en ny telefon også, så følger navnet, rekken og fremgangen din med.';

  @override
  String get linkedGooglePlaySwitched =>
      'Byttet til profilen for denne Google Play-kontoen.';

  @override
  String get linkFailed => 'Kunne ikke koble til Google Play. Prøv igjen.';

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
  String get unlinkTitle => 'Koble fra Google Play?';

  @override
  String get unlinkBody =>
      'Fremgangen din blir på denne telefonen; skylagringen, navnet og rekken blir på Google Play-kontoen. For å bytte konto, bytt først konto i Play Games-appen, og trykk så på Koble til her igjen.';

  @override
  String get unlink => 'Koble fra';

  @override
  String get unlinkDone => 'Google Play er koblet fra.';

  @override
  String get adFreeActive => 'Reklamefritt';

  @override
  String get redeemCode => 'Løs inn en kode';

  @override
  String get redeemCodeBody =>
      'Skriv inn koden du har fått. Hver kode virker én gang per konto.';

  @override
  String get redeem => 'Løs inn';

  @override
  String get codeInvalid => 'Koden er ugyldig. Sjekk bokstavene.';

  @override
  String get codeAlreadyUsed => 'Du har allerede brukt denne koden.';

  @override
  String get codeUsedUp => 'Denne koden er brukt opp.';

  @override
  String get codeExpired => 'Denne koden har utløpt.';

  @override
  String get codeOffline =>
      'Du trenger internettilkobling for å løse inn en kode.';

  @override
  String get codeRedeemed => 'Koden er løst inn';

  @override
  String codeRewardDust(int dust) {
    return '+$dust stjernestøv';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklame fjernet';

  @override
  String codeRewardItem(String name) {
    return 'Nytt: $name';
  }

  @override
  String get codeRewardNothingNew => 'Du har allerede alt denne koden gir.';

  @override
  String get codeAdFreeLinkTip =>
      'Koble til Google Play (Innstillinger), så følger reklamefri spilling med til en ny telefon.';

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
    return '$percent % mer';
  }

  @override
  String get removeAds => 'Fjern reklame';

  @override
  String get removeAdsBody =>
      'Ingen mer reklame mellom brettene. Blir på Google-kontoen din, også på en ny telefon.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString stjernestøv lagt til.';
  }

  @override
  String get storePending =>
      'Betalingen venter. Den legges til så snart den går gjennom.';

  @override
  String get storeFailed => 'Kjøpet gikk ikke gjennom. Prøv igjen.';

  @override
  String get storeUnavailable =>
      'Kjøp er ikke tilgjengelig akkurat nå. Sjekk at Google Play Store er installert og oppdatert.';

  @override
  String get dailyReminder => 'Daglig påminnelse';

  @override
  String get reminderTitle => 'En ny daglig oppgave er klar';

  @override
  String get reminderBody => 'Dagens oppgave venter på deg.';

  @override
  String reminderBodyStreak(int count) {
    return 'Hold rekken din på $count dager i gang!';
  }

  @override
  String get reminderAskTitle => 'Minne deg på det i morgen?';

  @override
  String get reminderAskBody =>
      'Vi kan sende et varsel når neste daglige oppgave er klar. Du kan slå det av i Innstillinger når som helst.';

  @override
  String get reminderAskYes => 'Ja, minn meg på det';

  @override
  String get reminderAskNo => 'Ikke nå';

  @override
  String get reminderDenied =>
      'Varsler er slått av for denne appen. Du kan tillate dem i telefonens innstillinger.';

  @override
  String get cloudSaveTitle => 'Fant skylagring';

  @override
  String get cloudSaveBody =>
      'Denne Google Play-kontoen har annen fremgang lagret. Hvilken vil du beholde? Den andre blir erstattet.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Sky: brett $level · $dust stjernestøv';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Denne telefonen: brett $level · $dust stjernestøv';
  }

  @override
  String get cloudSaveUseCloud => 'Sky';

  @override
  String get cloudSaveUsePhone => 'Denne telefonen';

  @override
  String cloudSaveRestored(int level) {
    return 'Skylagring lastet inn: brett $level.';
  }

  @override
  String get deleteAccount => 'Slett kontoen min';

  @override
  String get deleteAccountTitle => 'Slette kontoen din?';

  @override
  String get deleteAccountBody =>
      'Profilnavnet, rekken, skylagringen og radene dine på rangeringen slettes. Fremgangen i brettene og stjernestøvet ditt blir på denne telefonen. Dette kan ikke angres.';

  @override
  String get deleteAccountDone => 'Kontoen din er slettet.';

  @override
  String get delete => 'Slett';

  @override
  String dailyServerError(String code) {
    return 'Noe gikk galt på serveren ($code). Prøv igjen litt senere.';
  }
}
