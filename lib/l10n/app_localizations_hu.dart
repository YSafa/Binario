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
  String get daily => 'Napi rejtvény';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Napi rejtvény · $difficulty';
  }

  @override
  String get continueDaily => 'Napi rejtvény folytatása';

  @override
  String todaysRanking(int rank) {
    return 'Mai helyezés · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Új rejtvény: $time múlva';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ó $minutes p';
  }

  @override
  String get difficultyEasy => 'Könnyű';

  @override
  String get difficultyMedium => 'Közepes';

  @override
  String get difficultyHard => 'Nehéz';

  @override
  String get dailyLabel => 'Napi';

  @override
  String get dailyStartBody =>
      'Csak az első próbálkozásod számít. Az óra megáll, amíg nem vagy a rejtvénynél.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Segítségek ebben a rejtvényben: Tipp ×$hints, Visszavonás ×$undos. Hibátlan nincs.';
  }

  @override
  String get dailyStart => 'Indítás';

  @override
  String get dailyOfflineTitle => 'Nincs internet';

  @override
  String get dailyOfflineBody =>
      'A napi rejtvényhez internetkapcsolat kell. Próbáld újra, ha online vagy.';

  @override
  String get dailyNotReady =>
      'A mai rejtvény még nincs kész. Próbáld újra kicsit később.';

  @override
  String get dailyClosed =>
      'Ennek a napnak a rejtvénye lezárult. A következő 00:00 UTC-kor indul.';

  @override
  String get dailyFailed => 'Valami hiba történt. Próbáld újra kicsit később.';

  @override
  String get dailyHelperUsedUp =>
      'Ezt a segítséget már elhasználtad a mai rejtvényben.';

  @override
  String get profileNameTitle => 'Profilnév';

  @override
  String profileNameBody(int min, int max) {
    return 'Mások ezt a nevet látják a ranglistán. $min–$max betű vagy számjegy, a szavak között egy szóközzel.';
  }

  @override
  String get profileNameHint => 'A neved';

  @override
  String get profileNameInvalid => 'Ez a név nem felel meg a szabályoknak.';

  @override
  String get save => 'Mentés';

  @override
  String get dailySending => 'Eredmény küldése…';

  @override
  String get dailySendFailed =>
      'Az eredményedet nem sikerült elküldeni. Elküldjük, amint online leszel.';

  @override
  String get retry => 'Újra';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Helyezésed: $rank / $players';
  }

  @override
  String get leaderboard => 'Ranglista';

  @override
  String get leaderboardToday => 'Ma';

  @override
  String get leaderboardYesterday => 'Tegnap';

  @override
  String get leaderboardNote => 'A nap 00:00 UTC-kor vált';

  @override
  String get leaderboardEmpty => 'Még senki sem oldotta meg.';

  @override
  String get leaderboardNotPlayed =>
      'Ennek a napnak a rejtvényét nem oldottad meg.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Díjak az első 3 helyezettnek: $first / $second / $third csillagpor';
  }

  @override
  String get streakTitle => 'Napi sorozat';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nap',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Fagyasztások: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Oldd meg minden nap a napi rejtvényt, hogy nőjön a sorozatod. A fagyasztás megment egy kihagyott napot, de nem növeli a sorozatot. Minden $week. nap után +$bonus csillagport kapsz.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Oldj meg még $solves napi rejtvényt egy fagyasztásért.';
  }

  @override
  String get streakFreezeFull =>
      'A fagyasztásaid tele vannak. Ha felhasználsz egyet, elkezd gyűlni egy új.';

  @override
  String get prizeTitle => 'Gratulálunk!';

  @override
  String prizeBody(int rank, int dust) {
    return '$rank. helyezést értél el a tegnapi napi rejtvényben! +$dust csillagpor';
  }

  @override
  String get freezeName => 'Sorozatfagyasztás';

  @override
  String freezeInfo(int max) {
    return 'Megőrzi a napi sorozatodat, ha kihagysz egy napot. Legfeljebb $max lehet nálad.';
  }

  @override
  String get freezeBuy => 'Vásárlás';

  @override
  String freezeConfirm(int price) {
    return 'Megveszel 1 sorozatfagyasztást $price csillagporért?';
  }

  @override
  String get freezeBought => 'Sorozatfagyasztás megvéve.';

  @override
  String get profileName => 'Profilnév';

  @override
  String get change => 'Módosítás';

  @override
  String freezeFull(int max) {
    return 'Legfeljebb $max fagyasztás lehet nálad.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Összekapcsolás';

  @override
  String get linkedGooglePlay => 'Összekapcsolva';

  @override
  String get linkedGooglePlayDone =>
      'A profilod össze van kapcsolva a Google Play-jel. Új telefonon is kapcsold össze, és a neved, sorozatod és haladásod veled jön.';

  @override
  String get linkedGooglePlaySwitched =>
      'Átváltottál ennek a Google Play-fióknak a profiljára.';

  @override
  String get linkFailed =>
      'Nem sikerült összekapcsolni a Google Play-jel. Próbáld újra.';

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
  String get unlinkTitle => 'Leválasztod a Google Play-t?';

  @override
  String get unlinkBody =>
      'A haladásod ezen a telefonon marad; a felhőmentés, a neved és a sorozatod a Google Play-fióknál marad. Fiókváltáshoz előbb a Play Games alkalmazásban válts fiókot, majd koppints itt újra az Összekapcsolásra.';

  @override
  String get unlink => 'Leválasztás';

  @override
  String get unlinkDone => 'A Google Play leválasztva.';

  @override
  String get adFreeActive => 'Reklámmentes';

  @override
  String get redeemCode => 'Kód beváltása';

  @override
  String get redeemCodeBody =>
      'Írd be a kapott kódot. Minden kód fiókonként egyszer használható.';

  @override
  String get redeem => 'Beváltás';

  @override
  String get codeInvalid => 'Ez a kód érvénytelen. Ellenőrizd a betűket.';

  @override
  String get codeAlreadyUsed => 'Ezt a kódot már felhasználtad.';

  @override
  String get codeUsedUp => 'Ez a kód elfogyott.';

  @override
  String get codeExpired => 'Ez a kód lejárt.';

  @override
  String get codeOffline => 'A kód beváltásához internetkapcsolat kell.';

  @override
  String get codeRedeemed => 'Kód beváltva';

  @override
  String codeRewardDust(int dust) {
    return '+$dust csillagpor';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklámok eltávolítva';

  @override
  String codeRewardItem(String name) {
    return 'Új: $name';
  }

  @override
  String get codeRewardNothingNew => 'Már mindened megvan, amit ez a kód ad.';

  @override
  String get codeAdFreeLinkTip =>
      'Kapcsold össze a Google Play-t (Beállítások), és a reklámmentesség új telefonra is veled jön.';

  @override
  String get shopDust => 'Por';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString csillagpor';
  }

  @override
  String dustBonus(int percent) {
    return '$percent%-kal több';
  }

  @override
  String get removeAds => 'Reklámok eltávolítása';

  @override
  String get removeAdsBody =>
      'Nincs több reklám a pályák között. A Google-fiókodhoz kötődik, új telefonon is.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString csillagpor hozzáadva.';
  }

  @override
  String get storePending =>
      'A fizetés folyamatban. Amint teljesül, jóváírjuk.';

  @override
  String get storeFailed => 'A vásárlás nem sikerült. Próbáld újra.';

  @override
  String get storeUnavailable =>
      'A vásárlás most nem érhető el. Ellenőrizd, hogy a Google Play Áruház telepítve és naprakész-e.';

  @override
  String get dailyReminder => 'Napi emlékeztető';

  @override
  String get reminderTitle => 'Kész az új napi rejtvény';

  @override
  String get reminderBody => 'A mai rejtvény vár rád.';

  @override
  String reminderBodyStreak(int count) {
    return 'Tartsd meg a $count napos sorozatodat!';
  }

  @override
  String get reminderAskTitle => 'Emlékeztesselek holnap?';

  @override
  String get reminderAskBody =>
      'Küldhetünk értesítést, amikor kész a következő napi rejtvény. A Beállításokban bármikor kikapcsolhatod.';

  @override
  String get reminderAskYes => 'Igen, emlékeztess';

  @override
  String get reminderAskNo => 'Most nem';

  @override
  String get reminderDenied =>
      'Az értesítések ki vannak kapcsolva ennél az alkalmazásnál. A telefon beállításaiban engedélyezheted őket.';

  @override
  String get cloudSaveTitle => 'Felhőmentés található';

  @override
  String get cloudSaveBody =>
      'Ehhez a Google Play-fiókhoz másik haladás van mentve. Melyiket szeretnéd megtartani? A másikat felülírjuk.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Felhő: $level. pálya · $dust csillagpor';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Ez a telefon: $level. pálya · $dust csillagpor';
  }

  @override
  String get cloudSaveUseCloud => 'Felhő';

  @override
  String get cloudSaveUsePhone => 'Ez a telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Felhőmentés betöltve: $level. pálya.';
  }

  @override
  String get deleteAccount => 'Fiókom törlése';

  @override
  String get deleteAccountTitle => 'Törlöd a fiókodat?';

  @override
  String get deleteAccountBody =>
      'A profilneved, sorozatod, felhőmentésed és ranglista-bejegyzéseid törlődnek. A pályahaladásod és a csillagpor ezen a telefonon marad. Ez nem vonható vissza.';

  @override
  String get deleteAccountDone => 'A fiókod törölve.';

  @override
  String get delete => 'Törlés';

  @override
  String dailyServerError(String code) {
    return 'Hiba történt a szerveren ($code). Próbáld újra kicsit később.';
  }
}
