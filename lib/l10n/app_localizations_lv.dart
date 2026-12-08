// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get subtitle => 'Loģiska mīkla ar zvaigznēm un mēnešiem';

  @override
  String get play => 'Spēlēt';

  @override
  String get continueGame => 'Turpināt';

  @override
  String get howToPlay => 'Kā spēlēt';

  @override
  String get ok => 'Labi';

  @override
  String get back => 'Atpakaļ';

  @override
  String level(int n) {
    return 'Līmenis $n';
  }

  @override
  String playLevel(int n) {
    return 'Spēlēt · Līmenis $n';
  }

  @override
  String continueLevel(int n) {
    return 'Turpināt · Līmenis $n';
  }

  @override
  String get levels => 'Līmeņi';

  @override
  String get levelNotSolved => 'Vēl nav atrisināts';

  @override
  String get levelNoRecord =>
      'Šim līmenim vēl nav rekorda. Atrisini to vēlreiz, lai to redzētu šeit.';

  @override
  String get recordTime => 'Labākais laiks';

  @override
  String get recordMoves => 'Vismazāk gājienu';

  @override
  String get recordNoHints => 'Bez padomiem';

  @override
  String get yes => 'Jā';

  @override
  String get no => 'Nē';

  @override
  String get cancel => 'Atcelt';

  @override
  String get abandonTitle => 'Nepabeigts līmenis';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Līmenis $unfinished nav pabeigts. Pamest to un atvērt līmeni $next? Nepabeigtā līmeņa progress tiks zaudēts.';
  }

  @override
  String get challenge => 'Izaicinājums ✦';

  @override
  String get challengeBody =>
      'Šis līmenis prasa nedaudz vairāk domāšanas: iespējams, būs jāskatās uz visu rindu vai kolonnu uzreiz.';

  @override
  String get time => 'Laiks';

  @override
  String get moves => 'Gājieni';

  @override
  String get levelLabel => 'Līmenis';

  @override
  String get hints => 'Padomi';

  @override
  String get winTitle => 'Mīkla atrisināta';

  @override
  String get nextLevel => 'Nākamais līmenis';

  @override
  String get mainMenu => 'Galvenā izvēlne';

  @override
  String get hint => 'Padoms';

  @override
  String get hintTitle => 'Padoms';

  @override
  String get hintMistakeTitle => 'Ir kļūda';

  @override
  String get applyHint => 'Novietot';

  @override
  String get clearCell => 'Notīrīt';

  @override
  String get close => 'Aizvērt';

  @override
  String get undo => 'Atsaukt';

  @override
  String get restart => 'No sākuma';

  @override
  String get rewind => 'Bez kļūdām';

  @override
  String get dust => 'Zvaigžņu putekļi';

  @override
  String get token => 'Žetons';

  @override
  String get free => 'Bez maksas';

  @override
  String get shop => 'Veikals';

  @override
  String get shopThemes => 'Tēmas';

  @override
  String get shopStars => 'Zvaigznes';

  @override
  String get shopMoons => 'Mēneši';

  @override
  String get shopColors => 'Krāsas';

  @override
  String get helpers => 'Palīgi';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Padoms',
      'undo': 'Atsaukt',
      'other': 'Bez kļūdām',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Parāda nākamo soli un kāpēc; ja laukumā ir kļūda, vispirms to.',
      'undo': 'Atsauc tavu pēdējo gājienu.',
      'other': 'Atgriež laukumu pēdējā pilnīgi pareizajā stāvoklī un atsauc vēlākos gājienus.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Tev ir: $n';
  }

  @override
  String get all => 'Visi';

  @override
  String get confirmPurchase => 'Pirkums';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Pirkt · $count × $name · putekļi: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name par zvaigžņu putekļiem: $price. Apstiprināt?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Pievienots: $count × $name.';
  }

  @override
  String get colorFor => 'Krāsa:';

  @override
  String get forStars => 'Zvaigznes';

  @override
  String get forMoons => 'Mēneši';

  @override
  String get usedOnStars => 'zvaigznēm';

  @override
  String get usedOnMoons => 'mēnešiem';

  @override
  String usedOn(String where) {
    return 'Izmantota $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'mēnešiem',
      'other': 'zvaigznēm',
    });
    return 'Šī krāsa tiek izmantota $_temp0. Zvaigznēm un mēnešiem nevar būt viena krāsa.';
  }

  @override
  String get inventory => 'Inventārs';

  @override
  String get inUse => 'Lietošanā';

  @override
  String get owned => 'Tev pieder';

  @override
  String get use => 'Lietot';

  @override
  String buyFor(int price) {
    return 'Pirkt · zvaigžņu putekļi: $price';
  }

  @override
  String get bought => 'Nopirkts un lietošanā.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Izskats: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Nakts',
      'sunset': 'Saulriets',
      'ocean': 'Okeāns',
      'forest': 'Mežs',
      'lavender': 'Lavanda',
      'aurora': 'Ziemeļblāzma',
      'desert': 'Tuksnesis',
      'glacier': 'Ledājs',
      'nebula': 'Galaktika',
      'coral': 'Rifs',
      'midnight': 'Pusnakts',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Saule',
      'nova': 'Dzirkstele',
      'polar': 'Polārzvaigzne',
      'vega': 'Vega',
      'halo': 'Oreols',
      'aurora': 'Rītausma',
      'comet': 'Komēta',
      'zenith': 'Zenīts',
      'ember': 'Ogle',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sīriuss',
      'dawn': 'Ausma',
      'pulse': 'Pulss',
      'prism': 'Prizma',
      'cosmos': 'Kosmoss',
      'flare': 'Liesma',
      'arctic': 'Sals',
      'lotus': 'Lotoss',
      'ion': 'Jons',
      'crown': 'Kronis',
      'echo': 'Atbalss',
      'orbit': 'Orbīta',
      'radiant': 'Mirdzums',
      'solstice': 'Saulgrieži',
      'mirage': 'Mirāža',
      'nebula': 'Miglājs',
      'photon': 'Fotons',
      'celeste': 'Debesis',
      'equinox': 'Ekvinokcija',
      'lumen': 'Gaisma',
      'quasar': 'Kvazārs',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sirpis',
      'dusk': 'Krēsla',
      'eclipse': 'Aptumsums',
      'tide': 'Paisums',
      'selene': 'Pilnmēness',
      'noctis': 'Tumsa',
      'crescent': 'Krāteris',
      'velvet': 'Samts',
      'indigo': 'Nakts zils',
      'twilight': 'Vakars',
      'dream': 'Sapnis',
      'misty': 'Miglains',
      'opal': 'Opāls',
      'bluehour': 'Zilā stunda',
      'iris': 'Īriss',
      'astral': 'Zvaigžņots',
      'rosemoon': 'Rožu mēness',
      'coral': 'Korallis',
      'blush': 'Sārtums',
      'amethyst': 'Ametists',
      'lavender': 'Marmors',
      'marine': 'Jūra',
      'lagoon': 'Līcis',
      'mint': 'Vējiņš',
      'jade': 'Nefrīts',
      'pearl': 'Pērle',
      'frost': 'Sarma',
      'silver': 'Sudrabs',
      'cloud': 'Kokvilna',
      'moonstone': 'Mēnessakmens',
      'horizon': 'Apvārsnis',
      'aether': 'Ēteris',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Zelta',
      'cb692f6': 'Purpura',
      'cfde047': 'Citrona',
      'cfbbf24': 'Saulespuķu',
      'cf59e0b': 'Dzintara',
      'cd97706': 'Medus',
      'cfdba74': 'Persiku',
      'cfb923c': 'Mandarīnu',
      'cf97316': 'Oranža',
      'cff8a5b': 'Laša',
      'cfb7185': 'Rožu',
      'cfda4af': 'Pūdera rozā',
      'cf472b6': 'Rozā',
      'cf0abfc': 'Orhideju',
      'ce879f9': 'Fuksija',
      'cd8b4fe': 'Ceriņu',
      'cc084fc': 'Ametista',
      'ca78bfa': 'Vijolīšu',
      'c8b5cf6': 'Vīnogu',
      'ca5b4fc': 'Mākoņu',
      'c818cf8': 'Mētrāju',
      'c7c83fd': 'Īrisu',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Ledus zila',
      'c60a5fa': 'Debesu zila',
      'c38bdf8': 'Jūras',
      'c0ea5e9': 'Safīra',
      'c67e8f9': 'Akvamarīna',
      'c22d3ee': 'Tirkīza',
      'c5eead4': 'Ūdens zaļa',
      'c2dd4bf': 'Lagūnas',
      'c14b8a6': 'Zilganzaļa',
      'c6ee7b7': 'Piparmētru',
      'c86efac': 'Asnu',
      'ca3e635': 'Laima',
      'cbef264': 'Pistāciju',
      'cd9f99d': 'Tējas zaļa',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x zvaigžņu putekļi · Skatīt reklāmu';

  @override
  String dustAdOffer(int dust) {
    return 'Skatīt reklāmu +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Tu ieguvi zvaigžņu putekļus: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Balva dubultota: zvaigžņu putekļi +$dust.';
  }

  @override
  String get adUnavailable =>
      'Reklāmu pašlaik neizdevās ielādēt. Pamēģini vēlreiz pēc brīža.';

  @override
  String get privacyOptions => 'Privātuma iespējas';

  @override
  String get notEnoughDust =>
      'Tev nepietiek zvaigžņu putekļu. Risini līmeņus, lai iegūtu vairāk.';

  @override
  String get noMistakes => 'Kļūdu nav, tavs laukums ir uz pareizā ceļa.';

  @override
  String get alreadyChecked =>
      'Šo laukumu tu jau pārbaudīji. Vispirms izdari jaunu gājienu.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Zvaigžņu putekļi: $dust · Padomi: $hintTokens · Atsaukumi: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Padomi +$hints, Atsaukumi +$undos';
  }

  @override
  String get settings => 'Iestatījumi';

  @override
  String get sfxVolume => 'Skaņas efekti';

  @override
  String get darkTheme => 'Tumšā tēma';

  @override
  String get vibration => 'Vibrācija';

  @override
  String get language => 'Valoda';

  @override
  String get languageSoon => 'Drīzumā';

  @override
  String get backToMenu => 'Atpakaļ uz galveno izvēlni';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versija $version';
  }

  @override
  String get tutorial => 'Apmācība';

  @override
  String get openTutorial => 'Atvērt apmācību';

  @override
  String get skip => 'Izlaist';

  @override
  String get start => 'Sākt';

  @override
  String get tutorialWrong => 'Vēl ne, pieskaries vēlreiz.';

  @override
  String get tutorialWell => 'Lieliski!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Pieskaries un novieto',
      'pair': 'Ne vairāk kā divi blakus',
      'lineFull': 'Puse zvaigžņu, puse mēnešu',
      'constraint': 'Zīmes = un ×',
      'other': 'Tu esi gatavs!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Katrs pieskāriens maina lauciņu: tukšs → zvaigzne → mēness. Novieto zvaigzni mirdzošajā lauciņā.',
      'pair': 'Rindā vai kolonnā nedrīkst būt trīs vienādi simboli blakus. Ja iestrēgsti, palīdz Padoms: nospied pogu Padoms zemāk.',
      'lineFull': 'Katrā rindā un kolonnā ir 3 zvaigznes un 3 mēneši. Šajā rindā kļūdas pēc nonāca ceturtais mēness. Atsaukt atsauc tavu pēdējo gājienu: nospied pogu Atsaukt.',
      'constraint': 'Ar = savienoti lauciņi ir vienādi, ar × savienoti atšķirīgi. Tavos pēdējos divos gājienos ir kļūda. Bez kļūdām atgriež laukumu pēdējā pilnīgi pareizajā stāvoklī: nospied pogu Bez kļūdām.',
      'other': 'Katru mīklu var atrisināt tikai ar loģiku, neminot. Padoms, Atsaukt un Bez kļūdām ir ar tevi katrā līmenī. Jautru spēli!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Padoms parāda nākamo soli un kāpēc: blakus diviem atzīmētajiem mēnešiem nevar būt trešais. Novieto zvaigzni mirdzošajā lauciņā.',
      'lineFull': 'Mēness ir atsaukts. Rindā jau ir 3 mēneši; kas jāliek pēdējā lauciņā?',
      'constraint': 'Kļūdainie gājieni ir atsaukti. Blakus lauciņš ir mēness, un starp tiem ir =; kas jāliek mirdzošajā lauciņā?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Palīgi un balvas';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Katrā līmenī tev bez maksas ir: padomi $hints, atsaukumi $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Ik pēc $every līmeņiem pirmais atrisinājums dod padomus +$hints un atsaukumus +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Kad bezmaksas lietojumi un žetoni beidzas, palīgi maksā zvaigžņu putekļus: padoms $hint, atsaukums $undo, Bez kļūdām $rewind. Tos var nopirkt arī iepriekš veikala cilnē Palīgi.';
  }

  @override
  String get helperRuleCheck =>
      'Bez kļūdām nepārbauda to pašu laukumu divreiz; pirms atkārtotas lietošanas izdari jaunu gājienu.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Jauna līmeņa pirmais atrisinājums dod zvaigžņu putekļus: $reward, bet bez padomiem vēl +$bonus. Izaicinājumi dod $multiplier× vairāk.';
  }

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statSolved => 'Atrisināti';

  @override
  String get statBest => 'Labākais laiks';

  @override
  String get statAverage => 'Vidēji';

  @override
  String get statNoHints => 'Atrisināti bez padomiem';

  @override
  String get statLevel => 'Pašreizējais līmenis';

  @override
  String get statTotal => 'Kopējais laiks';

  @override
  String get statHintsUsed => 'Izmantotie padomi';

  @override
  String get statFewestMoves => 'Vismazāk gājienu';

  @override
  String get statAverageMoves => 'Vidēji gājienu';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Jauns rekords!';

  @override
  String get record => 'Rekords';

  @override
  String get statsEmpty =>
      'Vēl nav atrisinātu līmeņu. Statistika parādīsies šeit pēc pirmā līmeņa.';

  @override
  String get rule1 =>
      'Katrā lauciņā novieto zvaigzni vai mēnesi. Katrs pieskāriens to maina: tukšs → zvaigzne → mēness → tukšs.';

  @override
  String get rule2 =>
      'Rindā vai kolonnā blakus var būt ne vairāk kā divi vienādi simboli.';

  @override
  String get rule3 => 'Katrā rindā un kolonnā ir 3 zvaigznes un 3 mēneši.';

  @override
  String get rule4 =>
      'Ar = savienotiem lauciņiem jābūt vienādiem, ar × savienotiem atšķirīgiem.';

  @override
  String get rule5 =>
      'Katru mīklu var atrisināt tikai ar loģiku, neminot. Ja iestrēgsti, Padoms parādīs nākamo soli un kāpēc.';

  @override
  String get hintThreeInARow =>
      'Trīs vienādi simboli nedrīkst būt blakus. Maini vienu no atzīmētajiem lauciņiem.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rindā',
      'other': 'kolonnā',
    });
    return 'Katrā rindā un kolonnā jābūt 3 zvaigznēm un 3 mēnešiem. Atzīmētajā $_temp0 šī simbola ir par daudz.';
  }

  @override
  String get hintSameBroken =>
      'Ar = savienotajos lauciņos jābūt vienam un tam pašam simbolam.';

  @override
  String get hintDifferentBroken =>
      'Ar × savienotajos lauciņos jābūt dažādiem simboliem.';

  @override
  String get hintWrongCell =>
      'Atzīmētais lauciņš ir nepareizs. Pašlaik neviens noteikums netiek pārkāpts, bet ar šo simbolu mīklu nevar atrisināt. Notīri lauciņu.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'zvaigzne',
      'other': 'mēness',
    });
    return 'Atzīmētajā lauciņā jābūt: $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'zvaigznes',
      'other': 'mēneši',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvaigzne',
      'other': 'mēness',
    });
    return 'Blakus ir divi simboli: $_temp0. Trīs vienādi pēc kārtas nav atļauti, tāpēc atzīmētajā lauciņā jābūt: $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'zvaigznes',
      'other': 'mēneši',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvaigzne',
      'other': 'mēness',
    });
    return 'Starp diviem vienādiem simboliem ($_temp0) ir viens tukšs lauciņš. Tāds pats simbols tur dotu trīs pēc kārtas, tāpēc atzīmētajā lauciņā jābūt: $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'zvaigzne',
      'other': 'mēness',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvaigzne',
      'other': 'mēness',
    });
    return 'Zīme = nozīmē, ka abi lauciņi ir vienādi. Blakus lauciņā ir $_temp0, tāpēc arī atzīmētajā lauciņā jābūt: $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'zvaigzne',
      'other': 'mēness',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvaigzne',
      'other': 'mēness',
    });
    return 'Zīme × nozīmē, ka lauciņi ir atšķirīgi. Blakus lauciņā ir $_temp0, tāpēc atzīmētajā lauciņā jābūt: $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rindā',
      'other': 'kolonnā',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'zvaigznes',
      'other': 'mēneši',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'zvaigznes',
      'other': 'mēneši',
    });
    return 'Šajā $_temp0 jau ir 3 simboli: $_temp1. Pārējos lauciņos jābūt: $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'rindu',
      'other': 'kolonnu',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'zvaigzne',
      'other': 'mēness',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'rindas',
      'other': 'kolonnas',
    });
    return 'Katrs noteikumiem atbilstošs veids, kā aizpildīt šo $_temp0, atzīmētajā lauciņā liek: $_temp1. Apdomā $_temp2 tukšos lauciņus un zīmes kopā.';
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
