// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Zulu (`zu`).
class AppLocalizationsZu extends AppLocalizations {
  AppLocalizationsZu([String locale = 'zu']) : super(locale);

  @override
  String get subtitle => 'Iphazili yomqondo yezinkanyezi nezinyanga';

  @override
  String get play => 'Dlala';

  @override
  String get continueGame => 'Qhubeka';

  @override
  String get howToPlay => 'Indlela yokudlala';

  @override
  String get ok => 'Kulungile';

  @override
  String get back => 'Emuva';

  @override
  String level(int n) {
    return 'Izinga $n';
  }

  @override
  String playLevel(int n) {
    return 'Dlala · Izinga $n';
  }

  @override
  String continueLevel(int n) {
    return 'Qhubeka · Izinga $n';
  }

  @override
  String get levels => 'Amazinga';

  @override
  String get levelNotSolved => 'Alikaxazululwa';

  @override
  String get levelNoRecord =>
      'Leli zinga alinarekhodi okwamanje. Lixazulule futhi ukuze ubone elilodwa lapha.';

  @override
  String get recordTime => 'Isikhathi esingcono kakhulu';

  @override
  String get recordMoves => 'Ukunyakaza okumbalwa kakhulu';

  @override
  String get recordNoHints => 'Ngaphandle kwamathiphu';

  @override
  String get yes => 'Yebo';

  @override
  String get no => 'Cha';

  @override
  String get cancel => 'Khansela';

  @override
  String get abandonTitle => 'Izinga elingaqediwe';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Izinga $unfinished alikaqedwa. Ulishiye bese uvula izinga $next? Inqubekelaphambili ezingeni elingaqediwe izolahleka.';
  }

  @override
  String get challenge => 'Inselele ✦';

  @override
  String get challengeBody =>
      'Leli zinga lidinga ukucabanga okwengeziwe: kungase kudingeke ubheke umugqa noma ikholomu yonke ngesikhathi esisodwa.';

  @override
  String get time => 'Isikhathi';

  @override
  String get moves => 'Ukunyakaza';

  @override
  String get levelLabel => 'Izinga';

  @override
  String get hints => 'Amathiphu';

  @override
  String get winTitle => 'Iphazili ixazululiwe';

  @override
  String get nextLevel => 'Izinga elilandelayo';

  @override
  String get mainMenu => 'Imenyu eyinhloko';

  @override
  String get hint => 'Ithiphu';

  @override
  String get hintTitle => 'Ithiphu';

  @override
  String get hintMistakeTitle => 'Kukhona iphutha';

  @override
  String get applyHint => 'Beka';

  @override
  String get clearCell => 'Sula';

  @override
  String get close => 'Vala';

  @override
  String get undo => 'Hlehlisa';

  @override
  String get restart => 'Qala kabusha';

  @override
  String get rewind => 'Ngaphandle kwephutha';

  @override
  String get dust => 'Uthuli lwezinkanyezi';

  @override
  String get token => 'Ithokheni';

  @override
  String get free => 'Mahhala';

  @override
  String get shop => 'Isitolo';

  @override
  String get shopThemes => 'Izindikimba';

  @override
  String get shopStars => 'Izinkanyezi';

  @override
  String get shopMoons => 'Izinyanga';

  @override
  String get shopColors => 'Imibala';

  @override
  String get helpers => 'Abasizi';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ithiphu',
      'undo': 'Hlehlisa',
      'other': 'Ngaphandle kwephutha',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ikhombisa isinyathelo esilandelayo nesizathu; uma kukhona iphutha ebhodini, lelo kuqala.',
      'undo': 'Ihlehlisa ukunyakaza kwakho kokugcina.',
      'other': 'Ibuyisela ibhodi esikhathini sokugcina lapho yayilungile ngokuphelele futhi ihlehlise ukunyakaza okwalandela.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Unazo: $n';
  }

  @override
  String get all => 'Konke';

  @override
  String get confirmPurchase => 'Ukuthenga';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Thenga · $count × $name · uthuli: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name ngothuli lwezinkanyezi: $price. Uyaqinisekisa?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Kwengeziwe: $count × $name.';
  }

  @override
  String get colorFor => 'Umbala:';

  @override
  String get forStars => 'Izinkanyezi';

  @override
  String get forMoons => 'Izinyanga';

  @override
  String get usedOnStars => 'ezinkanyezini';

  @override
  String get usedOnMoons => 'ezinyangeni';

  @override
  String usedOn(String where) {
    return 'Iyasetshenziswa $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ezinyangeni',
      'other': 'ezinkanyezini',
    });
    return 'Lo mbala usetshenziswa $_temp0. Izinkanyezi nezinyanga azikwazi ukuba nombala ofanayo.';
  }

  @override
  String get inventory => 'Impahla';

  @override
  String get inUse => 'Iyasetshenziswa';

  @override
  String get owned => 'Okwakho';

  @override
  String get use => 'Sebenzisa';

  @override
  String buyFor(int price) {
    return 'Thenga · uthuli lwezinkanyezi: $price';
  }

  @override
  String get bought => 'Kuthengiwe futhi kuyasetshenziswa.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Ukubukeka: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Ubusuku',
      'sunset': 'Ukushona kwelanga',
      'ocean': 'Ulwandle olukhulu',
      'forest': 'Ihlathi',
      'lavender': 'Ilavenda',
      'aurora': 'Ukukhanya kwasenyakatho',
      'desert': 'Ugwadule',
      'glacier': 'Umfula weqhwa',
      'nebula': 'Umthala',
      'coral': 'Idwala lasolwandle',
      'midnight': 'Phakathi kwamabili',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Ilanga',
      'nova': 'Inhlansi',
      'polar': 'Inkanyezi yasenyakatho',
      'vega': 'Vega',
      'halo': 'Indingilizi yokukhanya',
      'aurora': 'Ukuntwela kokusa',
      'comet': 'Inkanyezi enomsila',
      'zenith': 'Isiqongo',
      'ember': 'Ilahle',
      'astra': 'Astra',
      'lyra': 'Ihabhu',
      'sirius': 'Sirius',
      'dawn': 'Ukusa',
      'pulse': 'Ukushaya kwenhliziyo',
      'prism': 'Iprizimu',
      'cosmos': 'Umhlaba wonke',
      'flare': 'Ilangabi',
      'arctic': 'Isithwathwa',
      'lotus': 'Ilotasi',
      'ion': 'I-ion',
      'crown': 'Umqhele',
      'echo': 'Isinanakazi',
      'orbit': 'Umzila',
      'radiant': 'Ukukhazimula',
      'solstice': 'Isolstice',
      'mirage': 'Inkohliso yamehlo',
      'nebula': 'Inebula',
      'photon': 'Ifothoni',
      'celeste': 'Isibhakabhaka',
      'equinox': 'I-ekhwinoksi',
      'lumen': 'Ukukhanya',
      'quasar': 'Ikhwazari',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Inyanga entsha',
      'dusk': 'Uhwalahwala',
      'eclipse': 'Ukusitheka',
      'tide': 'Amagagasi aphezulu',
      'selene': 'Inyanga egcwele',
      'noctis': 'Ubumnyama',
      'crescent': 'Umgodi',
      'velvet': 'Ivelvethi',
      'indigo': 'Okuluhlaza kobusuku',
      'twilight': 'Kusihlwa',
      'dream': 'Iphupho',
      'misty': 'Inkungu',
      'opal': 'I-opal',
      'bluehour': 'Ihora eliluhlaza',
      'iris': 'I-iris',
      'astral': 'Okunezinkanyezi',
      'rosemoon': 'Inyanga yerozi',
      'coral': 'Ikhorali',
      'blush': 'Ubomvu',
      'amethyst': 'I-amethyst',
      'lavender': 'Imabula',
      'marine': 'Ulwandle',
      'lagoon': 'Itheku',
      'mint': 'Umoya opholile',
      'jade': 'Ijeyidi',
      'pearl': 'Iparele',
      'frost': 'Iqhwa elincane',
      'silver': 'Isiliva',
      'cloud': 'Ukotini',
      'moonstone': 'Itshe lenyanga',
      'horizon': 'Umkhathizwe',
      'aether': 'I-ether',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Igolide',
      'cb692f6': 'Okunsomi',
      'cfde047': 'Ulamula',
      'cfbbf24': 'Ubhekilanga',
      'cf59e0b': 'I-amber',
      'cd97706': 'Uju',
      'cfdba74': 'Ipentshisi',
      'cfb923c': 'Inartjie',
      'cf97316': 'Iwolintshi',
      'cff8a5b': 'Isalmon',
      'cfb7185': 'Irozi',
      'cfda4af': 'Okupinki okuthambile',
      'cf472b6': 'Okupinki',
      'cf0abfc': 'I-orchid',
      'ce879f9': 'Ifuksiya',
      'cd8b4fe': 'Ililakhi',
      'cc084fc': 'I-amethyst',
      'ca78bfa': 'I-violet',
      'c8b5cf6': 'Amagilebhisi',
      'ca5b4fc': 'Ifu',
      'c818cf8': 'Iperiwinkle',
      'c7c83fd': 'I-iris',
      'c6366f1': 'I-indigo',
      'c93c5fd': 'Okuluhlaza kweqhwa',
      'c60a5fa': 'Okuluhlaza kwesibhakabhaka',
      'c38bdf8': 'Ulwandle',
      'c0ea5e9': 'Isafire',
      'c67e8f9': 'I-aquamarine',
      'c22d3ee': 'Ithekhwoyizi',
      'c5eead4': 'Okuluhlaza kwamanzi',
      'c2dd4bf': 'Ichibi',
      'c14b8a6': 'Ithiyali',
      'c6ee7b7': 'Iminti',
      'c86efac': 'Ihlumela',
      'ca3e635': 'Ulayimu',
      'cbef264': 'Ipistachio',
      'cd9f99d': 'Okuluhlaza kwetiye',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x uthuli lwezinkanyezi · Buka isikhangiso';

  @override
  String dustAdOffer(int dust) {
    return 'Buka isikhangiso +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Uthole uthuli lwezinkanyezi: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Umklomelo uphindwe kabili: uthuli lwezinkanyezi +$dust.';
  }

  @override
  String get adUnavailable =>
      'Isikhangiso asikwazanga ukulayishwa manje. Zama futhi kamuva kancane.';

  @override
  String get privacyOptions => 'Izinketho zobumfihlo';

  @override
  String get notEnoughDust =>
      'Awunalo uthuli lwezinkanyezi olwanele. Xazulula amazinga ukuze uthole okwengeziwe.';

  @override
  String get noMistakes =>
      'Awukho amaphutha, ibhodi yakho isendleleni efanele.';

  @override
  String get alreadyChecked =>
      'Usuyihlolile le bhodi. Yenza ukunyakaza okusha kuqala.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Uthuli lwezinkanyezi: $dust · Amathiphu: $hintTokens · Ukuhlehlisa: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Amathiphu +$hints, Ukuhlehlisa +$undos';
  }

  @override
  String get settings => 'Izilungiselelo';

  @override
  String get sfxVolume => 'Imisindo';

  @override
  String get darkTheme => 'Indikimba emnyama';

  @override
  String get vibration => 'Ukudlidliza';

  @override
  String get language => 'Ulimi';

  @override
  String get languageSoon => 'Maduze';

  @override
  String get backToMenu => 'Buyela kumenyu eyinhloko';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Inguqulo $version';
  }

  @override
  String get tutorial => 'Isiqondiso';

  @override
  String get openTutorial => 'Vula isiqondiso';

  @override
  String get skip => 'Yeqa';

  @override
  String get start => 'Qala';

  @override
  String get tutorialWrong => 'Hhayi okwamanje, thepha futhi kanye.';

  @override
  String get tutorialWell => 'Kuhle kakhulu!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Thepha ukuze ubeke',
      'pair': 'Ezimbili kuphela eceleni',
      'lineFull': 'Ingxenye izinkanyezi, ingxenye izinyanga',
      'constraint': 'Izimpawu = no-×',
      'other': 'Usukulungele!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Ukuthepha ngakunye ebhokisini kuyalishintsha: alinalutho → inkanyezi → inyanga. Beka inkanyezi ebhokisini elikhazimulayo.',
      'pair': 'Emugqeni noma ekholomu, izimpawu ezintathu ezifanayo azikwazi ukuba eceleni. Uma unamathele, Ithiphu iyasiza: cindezela inkinobho ethi Ithiphu ngezansi.',
      'lineFull': 'Umugqa ngamunye nekholomu ngayinye kunezinkanyezi ezi-3 nezinyanga ezi-3. Kulo mugqa kubekwe inyanga yesine ngephutha. Hlehlisa ihlehlisa ukunyakaza kwakho kokugcina: cindezela inkinobho ethi Hlehlisa.',
      'constraint': 'Amabhokisi axhunywe ngo-= ayafana, lawo ano-× ahlukile. Ukunyakaza kwakho okubili kokugcina kunephutha. Ngaphandle kwephutha ibuyisela ibhodi esikhathini sokugcina lapho yayilungile ngokuphelele: cindezela inkinobho ethi Ngaphandle kwephutha.',
      'other': 'Yonke iphazili ixazululwa ngomqondo kuphela, ngaphandle kokuqagela. Ithiphu, Hlehlisa noNgaphandle kwephutha kunawe kuwo wonke amazinga. Jabulela!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Ithiphu ikhombisa isinyathelo esilandelayo nesizathu: inyanga yesithathu ayikwazi ukuba eceleni kwezinyanga ezimbili eziphawuliwe. Beka inkanyezi ebhokisini elikhazimulayo.',
      'lineFull': 'Inyanga ihlehlisiwe. Umugqa usunezinyanga ezi-3; yini engena ebhokisini lokugcina?',
      'constraint': 'Ukunyakaza okungalungile kuhlehlisiwe. Ibhokisi elingumakhelwane liyinyanga futhi phakathi kwawo kukhona u-=; yini engena ebhokisini elikhazimulayo?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Abasizi nemiklomelo';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Ezingeni ngalinye unamahhala: amathiphu $hints, ukuhlehlisa $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Njalo emva kwamazinga angu-$every, isixazululo sokuqala sinikeza amathiphu +$hints nokuhlehlisa +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Uma ukusetshenziswa kwamahhala namathokheni sekuphelile, abasizi babiza uthuli lwezinkanyezi: ithiphu $hint, ukuhlehlisa $undo, Ngaphandle kwephutha $rewind. Ungabathenga kusengaphambili ethebhini yaBasizi esitolo.';
  }

  @override
  String get helperRuleCheck =>
      'Ngaphandle kwephutha ayihloli ibhodi efanayo kabili; yenza ukunyakaza okusha ngaphambi kokuyisebenzisa futhi.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Ukuxazulula izinga elisha okokuqala kunikeza uthuli lwezinkanyezi: $reward, kanye no-+$bonus okwengeziwe ngaphandle kwamathiphu. Izinselele zinikeza okuphindwe ka-$multiplier.';
  }

  @override
  String get statsTitle => 'Izibalo';

  @override
  String get statSolved => 'Axazululiwe';

  @override
  String get statBest => 'Isikhathi esingcono kakhulu';

  @override
  String get statAverage => 'Isilinganiso';

  @override
  String get statNoHints => 'Axazululwe ngaphandle kwamathiphu';

  @override
  String get statLevel => 'Izinga lamanje';

  @override
  String get statTotal => 'Isikhathi esiphelele';

  @override
  String get statHintsUsed => 'Amathiphu asetshenzisiwe';

  @override
  String get statFewestMoves => 'Ukunyakaza okumbalwa kakhulu';

  @override
  String get statAverageMoves => 'Isilinganiso sokunyakaza';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (Z$level)';
  }

  @override
  String get newRecord => 'Irekhodi elisha!';

  @override
  String get record => 'Irekhodi';

  @override
  String get statsEmpty =>
      'Alikabikho izinga elixazululiwe. Izibalo zakho zizovela lapha ngemva kwezinga lokuqala.';

  @override
  String get rule1 =>
      'Beka inkanyezi noma inyanga ebhokisini ngalinye. Ukuthepha ngakunye kuyalishintsha: alinalutho → inkanyezi → inyanga → alinalutho.';

  @override
  String get rule2 =>
      'Emugqeni noma ekholomu, izimpawu ezimbili kuphela ezifanayo ezingaba eceleni.';

  @override
  String get rule3 =>
      'Umugqa ngamunye nekholomu ngayinye kunezinkanyezi ezi-3 nezinyanga ezi-3.';

  @override
  String get rule4 =>
      'Amabhokisi axhunywe ngo-= kumele afane, lawo ano-× kumele ahluke.';

  @override
  String get rule5 =>
      'Yonke iphazili ingaxazululwa ngomqondo kuphela, ngaphandle kokuqagela. Uma unamathele, Ithiphu ikukhombisa isinyathelo esilandelayo nesizathu.';

  @override
  String get hintThreeInARow =>
      'Izimpawu ezintathu ezifanayo azikwazi ukuba eceleni. Shintsha elinye lamabhokisi aphawuliwe.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Umugqa ophawuliwe',
      'other': 'Ikholomu ephawuliwe',
    });
    return 'Umugqa ngamunye nekholomu ngayinye kumele kube nezinkanyezi ezi-3 nezinyanga ezi-3. $_temp0 inalolu phawu oluningi kakhulu.';
  }

  @override
  String get hintSameBroken =>
      'Amabhokisi axhunywe ngo-= kumele abe nophawu olufanayo.';

  @override
  String get hintDifferentBroken =>
      'Amabhokisi axhunywe ngo-× kumele abe nezimpawu ezahlukene.';

  @override
  String get hintWrongCell =>
      'Ibhokisi eliphawuliwe alilungile. Awukho umthetho owephulwayo manje, kodwa ngalolu phawu iphazili ayinakuxazululwa. Sula ibhokisi.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkanyezi',
      'other': 'yinyanga',
    });
    return 'Ibhokisi eliphawuliwe kumele libe $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'izinkanyezi',
      'other': 'izinyanga',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkanyezi',
      'other': 'yinyanga',
    });
    return 'Kunezimpawu ezimbili eceleni: $_temp0. Ezintathu ezilandelanayo azivunyelwe, ngakho ibhokisi eliphawuliwe kumele libe $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'izinkanyezi',
      'other': 'izinyanga',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkanyezi',
      'other': 'yinyanga',
    });
    return 'Phakathi kwezimpawu ezimbili ezifanayo ($_temp0) kunesikhala esisodwa kuphela. Uphawu olufanayo lapho lungenza ezintathu ezilandelanayo, ngakho ibhokisi eliphawuliwe kumele libe $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkanyezi',
      'other': 'yinyanga',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkanyezi',
      'other': 'yinyanga',
    });
    return 'Uphawu = lusho ukuthi amabhokisi amabili ayafana. Umakhelwane walo $_temp0, ngakho ibhokisi eliphawuliwe nalo kumele libe $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yinkanyezi',
      'other': 'yinyanga',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkanyezi',
      'other': 'yinyanga',
    });
    return 'Uphawu × lusho ukuthi amabhokisi amabili ahlukile. Umakhelwane walo $_temp0, ngakho ibhokisi eliphawuliwe kumele libe $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Lo mugqa',
      'other': 'Le kholomu',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'izinkanyezi',
      'other': 'izinyanga',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'yizinkanyezi',
      'other': 'yizinyanga',
    });
    return '$_temp0 sekunezimpawu ezi-3: $_temp1. Amabhokisi asele kumele abe $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'lo mugqa',
      'other': 'le kholomu',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'inkanyezi',
      'other': 'inyanga',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'zomugqa',
      'other': 'zekholomu',
    });
    return 'Yonke indlela yokugcwalisa $_temp0 ngokwemithetho ibeka lokhu ebhokisini eliphawuliwe: $_temp1. Cabanga ngezikhala nezimpawu $_temp2 ndawonye.';
  }

  @override
  String get daily => 'Iphazili yosuku';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Iphazili yosuku · $difficulty';
  }

  @override
  String get continueDaily => 'Qhubeka nephazili yosuku';

  @override
  String todaysRanking(int rank) {
    return 'Ukulinganiswa kwanamuhla · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Iphazili entsha ngemuva kuka-$time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Kulula';

  @override
  String get difficultyMedium => 'Maphakathi';

  @override
  String get difficultyHard => 'Kunzima';

  @override
  String get dailyLabel => 'Yosuku';

  @override
  String get dailyStartBody =>
      'Kubalwa umzamo wakho wokuqala kuphela. Iwashi liyama uma ungekho ephazilini.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Abasizi kule phazili: Ithiphu ×$hints, Hlehlisa ×$undos. Akukho Ngaphandle kwephutha.';
  }

  @override
  String get dailyStart => 'Qala';

  @override
  String get dailyOfflineTitle => 'Ayikho i-inthanethi';

  @override
  String get dailyOfflineBody =>
      'Iphazili yosuku idinga ukuxhumana ne-inthanethi. Zama futhi uma usuxhumekile.';

  @override
  String get dailyNotReady =>
      'Iphazili yanamuhla ayikakulungi. Zama futhi kamuva kancane.';

  @override
  String get dailyClosed =>
      'Iphazili yalolu suku ivaliwe. Elandelayo iqala ngo-00:00 UTC.';

  @override
  String get dailyFailed =>
      'Kukhona okungahambanga kahle. Zama futhi kamuva kancane.';

  @override
  String get dailyHelperUsedUp => 'Lo msizi usuphelile kuphazili yanamuhla.';

  @override
  String get profileNameTitle => 'Igama lephrofayela';

  @override
  String profileNameBody(int min, int max) {
    return 'Abanye babona leli gama ebhodini labaholayo. Izinhlamvu noma izinombolo ezingu-$min–$max, nesikhala esisodwa phakathi kwamagama.';
  }

  @override
  String get profileNameHint => 'Igama lakho';

  @override
  String get profileNameInvalid => 'Leli gama alihambisani nemithetho.';

  @override
  String get save => 'Londoloza';

  @override
  String get dailySending => 'Kuthunyelwa umphumela wakho…';

  @override
  String get dailySendFailed =>
      'Umphumela wakho awukwazanga ukuthunyelwa. Uzothunyelwa uma usuxhumekile.';

  @override
  String get retry => 'Zama futhi';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Indawo yakho: $rank kwabangu-$players';
  }

  @override
  String get leaderboard => 'Ibhodi labaholayo';

  @override
  String get leaderboardToday => 'Namuhla';

  @override
  String get leaderboardYesterday => 'Izolo';

  @override
  String get leaderboardNote => 'Usuku luyashintsha ngo-00:00 UTC';

  @override
  String get leaderboardEmpty => 'Akekho oseyixazulule.';

  @override
  String get leaderboardNotPlayed => 'Awuyixazululanga iphazili yalolu suku.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Imiklomelo yaba-3 abaphezulu: $first / $second / $third uthuli lwezinkanyezi';
  }

  @override
  String get streakTitle => 'Uchungechunge lwansuku zonke';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'izinsuku ezingu-$n',
      one: 'usuku olu-1',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Iziqandisi: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Xazulula iphazili yosuku nsuku zonke ukuze uchungechunge lwakho lukhule. Isiqandisi sisindisa usuku olulahlekile kodwa asengezi ochungechungeni. Njalo ezinsukwini ezingu-$week uthola +$bonus uthuli lwezinkanyezi.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Xazulula amaphazili osuku angu-$solves engeziwe ukuze uthole isiqandisi.';
  }

  @override
  String get streakFreezeFull =>
      'Iziqandisi zakho zigcwele. Esisha siqala ukwakheka uma usebenzisa esisodwa.';

  @override
  String get prizeTitle => 'Halala!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Ube #$rank kuphazili yosuku yayizolo! +$dust uthuli lwezinkanyezi';
  }

  @override
  String get freezeName => 'Isiqandisi sochungechunge';

  @override
  String freezeInfo(int max) {
    return 'Sigcina uchungechunge lwakho lwansuku zonke uma uphuthelwa usuku. Ungaba nezingafika ku-$max.';
  }

  @override
  String get freezeBuy => 'Thenga';

  @override
  String freezeConfirm(int price) {
    return 'Uthenge isiqandisi sochungechunge esi-1 ngo-$price uthuli lwezinkanyezi?';
  }

  @override
  String get freezeBought => 'Isiqandisi sochungechunge sithengiwe.';

  @override
  String get profileName => 'Igama lephrofayela';

  @override
  String get change => 'Shintsha';

  @override
  String freezeFull(int max) {
    return 'Ungaba neziqandisi ezingu-$max kuphela.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Xhuma';

  @override
  String get linkedGooglePlay => 'Kuxhunyiwe';

  @override
  String get linkedGooglePlayDone =>
      'Iphrofayela yakho ixhunywe ku-Google Play. Yixhume nakufoni entsha futhi igama lakho, uchungechunge nenqubekelaphambili kuzohamba nawe.';

  @override
  String get linkedGooglePlaySwitched =>
      'Ushintshele kuphrofayela yale akhawunti ye-Google Play.';

  @override
  String get linkFailed => 'Akukwazekanga ukuxhuma ku-Google Play. Zama futhi.';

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
  String get unlinkTitle => 'Nqamula i-Google Play?';

  @override
  String get unlinkBody =>
      'Inqubekelaphambili yakho ihlala kule foni; ukulondoloza kwefu, igama nochungechunge kuhlala ne-akhawunti ye-Google Play. Ukuze ushintshe i-akhawunti, qala ushintshe i-akhawunti ku-app ye-Play Games, bese uthepha u-Xhuma lapha futhi.';

  @override
  String get unlink => 'Nqamula';

  @override
  String get unlinkDone => 'I-Google Play inqanyuliwe.';

  @override
  String get adFreeActive => 'Ngaphandle kwezikhangiso';

  @override
  String get redeemCode => 'Sebenzisa ikhodi';

  @override
  String get redeemCodeBody =>
      'Thayipha ikhodi oyinikeziwe. Ikhodi ngayinye isebenza kanye nge-akhawunti ngayinye.';

  @override
  String get redeem => 'Sebenzisa';

  @override
  String get codeInvalid => 'Le khodi ayivumelekile. Hlola izinhlamvu.';

  @override
  String get codeAlreadyUsed => 'Usuyisebenzisile le khodi.';

  @override
  String get codeUsedUp => 'Le khodi isiphelile.';

  @override
  String get codeExpired => 'Le khodi isiphelelwe yisikhathi.';

  @override
  String get codeOffline =>
      'Ukusebenzisa ikhodi kudinga ukuxhumana ne-inthanethi.';

  @override
  String get codeRedeemed => 'Ikhodi isetshenzisiwe';

  @override
  String codeRewardDust(int dust) {
    return '+$dust uthuli lwezinkanyezi';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Izikhangiso zisusiwe';

  @override
  String codeRewardItem(String name) {
    return 'Okusha: $name';
  }

  @override
  String get codeRewardNothingNew => 'Usunakho konke le khodi ekunikezayo.';

  @override
  String get codeAdFreeLinkTip =>
      'Xhuma i-Google Play (Izilungiselelo) futhi ukudlala ngaphandle kwezikhangiso kuzohamba nawe kufoni entsha.';

  @override
  String get shopDust => 'Uthuli';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString uthuli lwezinkanyezi';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% okwengeziwe';
  }

  @override
  String get removeAds => 'Susa izikhangiso';

  @override
  String get removeAdsBody =>
      'Azisekho izikhangiso phakathi kwamazinga. Kuhlala ne-akhawunti yakho ye-Google, nakufoni entsha.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Kungezwe $dustString uthuli lwezinkanyezi.';
  }

  @override
  String get storePending =>
      'Inkokhelo isalindile. Izongezwa ngokushesha uma isiphumelele.';

  @override
  String get storeFailed => 'Ukuthenga akuphumelelanga. Zama futhi.';

  @override
  String get storeUnavailable =>
      'Ukuthenga akutholakali manje. Qinisekisa ukuthi i-Google Play Store ifakiwe futhi ibuyekeziwe.';

  @override
  String get dailyReminder => 'Isikhumbuzi sansuku zonke';

  @override
  String get reminderTitle => 'Iphazili entsha yosuku isilungile';

  @override
  String get reminderBody => 'Iphazili yanamuhla ikulindile.';

  @override
  String reminderBodyStreak(int count) {
    return 'Qhubeka nochungechunge lwakho lwezinsuku ezingu-$count!';
  }

  @override
  String get reminderAskTitle => 'Sikukhumbuze kusasa?';

  @override
  String get reminderAskBody =>
      'Singathumela isaziso uma iphazili elandelayo yosuku isilungile. Ungasivala kuZilungiselelo noma nini.';

  @override
  String get reminderAskYes => 'Yebo, ngikhumbuze';

  @override
  String get reminderAskNo => 'Hhayi manje';

  @override
  String get reminderDenied =>
      'Izaziso zivaliwe kule app. Ungazivumela kuzilungiselelo zefoni.';

  @override
  String get cloudSaveTitle => 'Kutholwe ukulondoloza kwefu';

  @override
  String get cloudSaveBody =>
      'Le akhawunti ye-Google Play inenye inqubekelaphambili elondoloziwe. Iyiphi ofuna ukuyigcina? Enye izoshintshwa.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Ifu: Izinga $level · $dust uthuli lwezinkanyezi';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Le foni: Izinga $level · $dust uthuli lwezinkanyezi';
  }

  @override
  String get cloudSaveUseCloud => 'Ifu';

  @override
  String get cloudSaveUsePhone => 'Le foni';

  @override
  String cloudSaveRestored(int level) {
    return 'Ukulondoloza kwefu kulayishiwe: Izinga $level.';
  }

  @override
  String get deleteAccount => 'Susa i-akhawunti yami';

  @override
  String get deleteAccountTitle => 'Susa i-akhawunti yakho?';

  @override
  String get deleteAccountBody =>
      'Igama lakho lephrofayela, uchungechunge, ukulondoloza kwefu nemigqa yakho ebhodini labaholayo kuzosuswa. Inqubekelaphambili yamazinga nothuli lwezinkanyezi kuhlala kule foni. Lokhu akunakuhlehliswa.';

  @override
  String get deleteAccountDone => 'I-akhawunti yakho isusiwe.';

  @override
  String get delete => 'Susa';

  @override
  String dailyServerError(String code) {
    return 'Kukhona okungahambanga kahle kuseva ($code). Zama futhi kamuva kancane.';
  }
}
