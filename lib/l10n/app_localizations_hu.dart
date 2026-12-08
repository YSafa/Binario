// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get subtitle => 'Logikai fejtörő csillagokkal és holdakkal';

  @override
  String get play => 'Játék';

  @override
  String get continueGame => 'Folytatás';

  @override
  String get howToPlay => 'Játékszabály';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Vissza';

  @override
  String level(int n) {
    return '$n. pálya';
  }

  @override
  String playLevel(int n) {
    return 'Játék · $n. pálya';
  }

  @override
  String continueLevel(int n) {
    return 'Folytatás · $n. pálya';
  }

  @override
  String get levels => 'Pályák';

  @override
  String get levelNotSolved => 'Még nincs megoldva';

  @override
  String get levelNoRecord =>
      'Ennek a pályának még nincs rekordja. Oldd meg újra, és itt megjelenik.';

  @override
  String get recordTime => 'Legjobb idő';

  @override
  String get recordMoves => 'Legkevesebb lépés';

  @override
  String get recordNoHints => 'Tipp nélkül';

  @override
  String get yes => 'Igen';

  @override
  String get no => 'Nem';

  @override
  String get cancel => 'Mégse';

  @override
  String get abandonTitle => 'Félbehagyott pálya';

  @override
  String abandonBody(int unfinished, int next) {
    return 'A(z) $unfinished. pálya nincs befejezve. Otthagyod, és megnyitod a(z) $next. pályát? A félbehagyott pálya állása elvész.';
  }

  @override
  String get challenge => 'Kihívás ✦';

  @override
  String get challengeBody =>
      'Ez a pálya egy kicsit több gondolkodást igényel: lehet, hogy egy egész sort vagy oszlopot kell egyszerre nézned.';

  @override
  String get time => 'Idő';

  @override
  String get moves => 'Lépések';

  @override
  String get levelLabel => 'Pálya';

  @override
  String get hints => 'Tippek';

  @override
  String get winTitle => 'Fejtörő megoldva';

  @override
  String get nextLevel => 'Következő pálya';

  @override
  String get mainMenu => 'Főmenü';

  @override
  String get hint => 'Tipp';

  @override
  String get hintTitle => 'Tipp';

  @override
  String get hintMistakeTitle => 'Hiba van a táblán';

  @override
  String get applyHint => 'Lerakás';

  @override
  String get clearCell => 'Törlés';

  @override
  String get close => 'Bezárás';

  @override
  String get undo => 'Visszavonás';

  @override
  String get restart => 'Újrakezdés';

  @override
  String get rewind => 'Hibátlan';

  @override
  String get dust => 'Csillagpor';

  @override
  String get token => 'Zseton';

  @override
  String get free => 'Ingyen';

  @override
  String get shop => 'Bolt';

  @override
  String get shopThemes => 'Témák';

  @override
  String get shopStars => 'Csillagok';

  @override
  String get shopMoons => 'Holdak';

  @override
  String get shopColors => 'Színek';

  @override
  String get helpers => 'Segítségek';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Tipp',
      'undo': 'Visszavonás',
      'other': 'Hibátlan',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Megmutatja a következő lépést és az okát; ha hiba van a táblán, először azt.',
      'undo': 'Visszavonja az utolsó lépésedet.',
      'other': 'Visszaállítja a táblát arra az állapotra, amikor utoljára teljesen helyes volt, és visszavonja az azutáni lépéseket.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Készlet: $n';
  }

  @override
  String get all => 'Mind';

  @override
  String get confirmPurchase => 'Vásárlás';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Vétel · $count × $name · $price por';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name $price csillagporért. Megerősíted?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Hozzáadva: $count × $name.';
  }

  @override
  String get colorFor => 'Szín:';

  @override
  String get forStars => 'Csillagok';

  @override
  String get forMoons => 'Holdak';

  @override
  String get usedOnStars => 'a csillagokon';

  @override
  String get usedOnMoons => 'a holdakon';

  @override
  String usedOn(String where) {
    return 'Használatban $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'holdakon',
      'other': 'csillagokon',
    });
    return 'Ez a szín használatban van a $_temp0. A csillagok és a holdak nem lehetnek azonos színűek.';
  }

  @override
  String get inventory => 'Készlet';

  @override
  String get inUse => 'Használatban';

  @override
  String get owned => 'A tiéd';

  @override
  String get use => 'Használat';

  @override
  String buyFor(int price) {
    return 'Vétel · $price csillagpor';
  }

  @override
  String get bought => 'Megvetted, és használatban van.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Megjelenés: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Éjszaka',
      'sunset': 'Naplemente',
      'ocean': 'Óceán',
      'forest': 'Erdő',
      'lavender': 'Levendula',
      'aurora': 'Sarki fény',
      'desert': 'Sivatag',
      'glacier': 'Gleccser',
      'nebula': 'Galaxis',
      'coral': 'Zátony',
      'midnight': 'Éjfél',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Nap',
      'nova': 'Szikra',
      'polar': 'Sarkcsillag',
      'vega': 'Vega',
      'halo': 'Glória',
      'aurora': 'Pirkadat',
      'comet': 'Üstökös',
      'zenith': 'Zenit',
      'ember': 'Parázs',
      'astra': 'Astra',
      'lyra': 'Lant',
      'sirius': 'Szíriusz',
      'dawn': 'Hajnal',
      'pulse': 'Pulzus',
      'prism': 'Prizma',
      'cosmos': 'Kozmosz',
      'flare': 'Láng',
      'arctic': 'Fagy',
      'lotus': 'Lótusz',
      'ion': 'Ion',
      'crown': 'Korona',
      'echo': 'Visszhang',
      'orbit': 'Pálya',
      'radiant': 'Ragyogás',
      'solstice': 'Napforduló',
      'mirage': 'Délibáb',
      'nebula': 'Köd',
      'photon': 'Foton',
      'celeste': 'Égbolt',
      'equinox': 'Napéjegyenlőség',
      'lumen': 'Fény',
      'quasar': 'Kvazár',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sarló',
      'dusk': 'Alkony',
      'eclipse': 'Fogyatkozás',
      'tide': 'Árapály',
      'selene': 'Telihold',
      'noctis': 'Sötétség',
      'crescent': 'Kráter',
      'velvet': 'Bársony',
      'indigo': 'Éjkék',
      'twilight': 'Este',
      'dream': 'Álom',
      'misty': 'Ködös',
      'opal': 'Opál',
      'bluehour': 'Kék óra',
      'iris': 'Írisz',
      'astral': 'Csillagos',
      'rosemoon': 'Rózsahold',
      'coral': 'Korall',
      'blush': 'Pír',
      'amethyst': 'Ametiszt',
      'lavender': 'Márvány',
      'marine': 'Tenger',
      'lagoon': 'Öböl',
      'mint': 'Szellő',
      'jade': 'Jáde',
      'pearl': 'Gyöngy',
      'frost': 'Dér',
      'silver': 'Ezüst',
      'cloud': 'Pamut',
      'moonstone': 'Holdkő',
      'horizon': 'Láthatár',
      'aether': 'Éter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Arany',
      'cb692f6': 'Bíbor',
      'cfde047': 'Citrom',
      'cfbbf24': 'Napraforgó',
      'cf59e0b': 'Borostyán',
      'cd97706': 'Méz',
      'cfdba74': 'Barack',
      'cfb923c': 'Mandarin',
      'cf97316': 'Narancs',
      'cff8a5b': 'Lazac',
      'cfb7185': 'Rózsa',
      'cfda4af': 'Púder',
      'cf472b6': 'Pink',
      'cf0abfc': 'Orchidea',
      'ce879f9': 'Fukszia',
      'cd8b4fe': 'Orgona',
      'cc084fc': 'Ametiszt',
      'ca78bfa': 'Ibolya',
      'c8b5cf6': 'Szőlő',
      'ca5b4fc': 'Felhő',
      'c818cf8': 'Meténg',
      'c7c83fd': 'Írisz',
      'c6366f1': 'Indigó',
      'c93c5fd': 'Jégkék',
      'c60a5fa': 'Égkék',
      'c38bdf8': 'Tenger',
      'c0ea5e9': 'Zafír',
      'c67e8f9': 'Akvamarin',
      'c22d3ee': 'Türkiz',
      'c5eead4': 'Vízzöld',
      'c2dd4bf': 'Lagúna',
      'c14b8a6': 'Kékeszöld',
      'c6ee7b7': 'Menta',
      'c86efac': 'Hajtás',
      'ca3e635': 'Lime',
      'cbef264': 'Pisztácia',
      'cd9f99d': 'Teazöld',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x csillagpor · Reklám megnézése';

  @override
  String dustAdOffer(int dust) {
    return 'Reklám megnézése +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Kaptál +$dust csillagport.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Jutalom megduplázva: +$dust csillagpor.';
  }

  @override
  String get adUnavailable =>
      'A reklámot most nem sikerült betölteni. Próbáld újra egy kicsit később.';

  @override
  String get privacyOptions => 'Adatvédelmi beállítások';

  @override
  String get notEnoughDust =>
      'Nincs elég csillagporod. Oldj meg pályákat, hogy többet szerezz.';

  @override
  String get noMistakes => 'Nincs hiba, a táblád jó úton halad.';

  @override
  String get alreadyChecked =>
      'Ezt a táblát már ellenőrizted. Előbb lépj egy újat.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust csillagpor · Tippek: $hintTokens · Visszavonás: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Tippek +$hints, Visszavonás +$undos';
  }

  @override
  String get settings => 'Beállítások';

  @override
  String get sfxVolume => 'Hangeffektek';

  @override
  String get darkTheme => 'Sötét téma';

  @override
  String get vibration => 'Rezgés';

  @override
  String get language => 'Nyelv';

  @override
  String get languageSoon => 'Hamarosan';

  @override
  String get backToMenu => 'Vissza a főmenübe';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · $version verzió';
  }

  @override
  String get tutorial => 'Bemutató';

  @override
  String get openTutorial => 'Bemutató megnyitása';

  @override
  String get skip => 'Kihagyás';

  @override
  String get start => 'Kezdés';

  @override
  String get tutorialWrong => 'Még nem, koppints még egyszer.';

  @override
  String get tutorialWell => 'Szuper!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Koppints és rakd le',
      'pair': 'Legfeljebb kettő egymás mellett',
      'lineFull': 'Fele csillag, fele hold',
      'constraint': 'Az = és × jelek',
      'other': 'Készen állsz!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Minden koppintás megváltoztatja a mezőt: üres → csillag → hold. Tegyél csillagot a világító mezőbe.',
      'pair': 'Egy sorban vagy oszlopban nem állhat három egyforma jel egymás mellett. Ha elakadsz, a Tipp segít: nyomd meg lent a Tipp gombot.',
      'lineFull': 'Minden sorban és oszlopban 3 csillag és 3 hold van. Ebbe a sorba tévedésből egy negyedik hold került. A Visszavonás visszavonja az utolsó lépésedet: nyomd meg a Visszavonás gombot.',
      'constraint': 'Az = jellel összekötött mezők egyformák, a × jellel összekötöttek különbözők. Az utolsó két lépésedben hiba van. A Hibátlan visszaállítja a táblát arra az állapotra, amikor utoljára teljesen helyes volt: nyomd meg a Hibátlan gombot.',
      'other': 'Minden fejtörő megoldható pusztán logikával, találgatás nélkül. A Tipp, a Visszavonás és a Hibátlan minden pályán veled van. Jó szórakozást!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'A Tipp megmutatja a következő lépést és az okát: a két megjelölt hold mellé nem kerülhet harmadik. Tegyél csillagot a világító mezőbe.',
      'lineFull': 'A hold visszavonva. A sorban már 3 hold van; mi kerül az utolsó mezőbe?',
      'constraint': 'A hibás lépések visszavonva. A szomszéd mező hold, és köztük = jel van; mi kerül a világító mezőbe?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Segítségek és jutalmak';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Minden pályán ingyen jár: tipp $hints, visszavonás $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Minden $every. pálya első megoldásáért tipp +$hints és visszavonás +$undos jár.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Ha elfogytak az ingyenes használatok és a zsetonok, a segítségek csillagporba kerülnek: tipp $hint, visszavonás $undo, Hibátlan $rewind. Előre is megveheted őket a bolt Segítségek fülén.';
  }

  @override
  String get helperRuleCheck =>
      'A Hibátlan nem ellenőrzi kétszer ugyanazt a táblát; lépj egy újat, mielőtt ismét használod.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Egy új pálya első megoldása $reward csillagport ér, tipp nélkül +$bonus többet. A kihívások $multiplier-szer annyit érnek.';
  }

  @override
  String get statsTitle => 'Statisztika';

  @override
  String get statSolved => 'Megoldva';

  @override
  String get statBest => 'Legjobb idő';

  @override
  String get statAverage => 'Átlag';

  @override
  String get statNoHints => 'Tipp nélkül megoldva';

  @override
  String get statLevel => 'Jelenlegi pálya';

  @override
  String get statTotal => 'Teljes idő';

  @override
  String get statHintsUsed => 'Felhasznált tippek';

  @override
  String get statFewestMoves => 'Legkevesebb lépés';

  @override
  String get statAverageMoves => 'Átlagos lépésszám';

  @override
  String valueWithLevel(String value, int level) {
    return '$value ($level.)';
  }

  @override
  String get newRecord => 'Új rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Még nincs megoldott pálya. A statisztikád itt jelenik meg, amint teljesíted az első pályát.';

  @override
  String get rule1 =>
      'Minden mezőbe tégy egy csillagot vagy egy holdat. Minden koppintás megváltoztatja: üres → csillag → hold → üres.';

  @override
  String get rule2 =>
      'Egy sorban vagy oszlopban legfeljebb két egyforma jel állhat egymás mellett.';

  @override
  String get rule3 => 'Minden sorban és oszlopban 3 csillag és 3 hold van.';

  @override
  String get rule4 =>
      'Az = jellel összekötött mezőknek egyformának, a × jellel összekötötteknek különbözőnek kell lenniük.';

  @override
  String get rule5 =>
      'Minden fejtörő megoldható pusztán logikával, találgatás nélkül. Ha elakadsz, a Tipp megmutatja a következő lépést és az okát.';

  @override
  String get hintThreeInARow =>
      'Három egyforma jel nem állhat egymás mellett. Változtasd meg az egyik megjelölt mezőt.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'sorban',
      'other': 'oszlopban',
    });
    return 'Minden sorban és oszlopban 3 csillagnak és 3 holdnak kell lennie. A megjelölt $_temp0 túl sok van ebből a jelből.';
  }

  @override
  String get hintSameBroken =>
      'Az = jellel összekötött mezőkben azonos jelnek kell lennie.';

  @override
  String get hintDifferentBroken =>
      'A × jellel összekötött mezőkben különböző jelnek kell lennie.';

  @override
  String get hintWrongCell =>
      'A megjelölt mező hibás. Most egyetlen szabály sem sérül, de ezzel a jellel a fejtörő nem oldható meg. Töröld a mezőt.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'csillag',
      'other': 'hold',
    });
    return 'A megjelölt mezőbe $_temp0 kell.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'csillag',
      'other': 'hold',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'csillag',
      'other': 'hold',
    });
    return 'Két $_temp0 áll egymás mellett. Három egymás után nem lehet, ezért a megjelölt mezőbe $_temp1 kell.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'csillag',
      'other': 'hold',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'csillag',
      'other': 'hold',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'csillag',
      'other': 'hold',
    });
    return 'Két $_temp0 között egyetlen üres mező van. Ha oda is $_temp1 kerülne, három lenne egymás után, ezért a megjelölt mezőbe $_temp2 kell.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'csillag',
      'other': 'hold',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'csillag',
      'other': 'hold',
    });
    return 'Az = jel azt jelenti, hogy a két mező egyforma. A szomszédja $_temp0, így a megjelölt mezőbe is $_temp1 kell.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'csillag',
      'other': 'hold',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'csillag',
      'other': 'hold',
    });
    return 'A × jel azt jelenti, hogy a két mező különböző. A szomszédja $_temp0, így a megjelölt mezőbe $_temp1 kell.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'sorban',
      'other': 'oszlopban',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'csillag',
      'other': 'hold',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'csillag',
      'other': 'hold',
    });
    return 'Ebben a $_temp0 már 3 $_temp1 van. A maradék mezőkbe $_temp2 kell.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'sornak',
      'other': 'oszlopnak',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'csillag',
      'other': 'hold',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'sor',
      'other': 'oszlop',
    });
    return 'Ennek a $_temp0 minden szabályos kitöltésében $_temp1 kerül a megjelölt mezőbe. Gondold végig együtt a $_temp2 üres mezőit és jeleit.';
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
