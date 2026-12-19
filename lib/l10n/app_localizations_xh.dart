// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Xhosa (`xh`).
class AppLocalizationsXh extends AppLocalizations {
  AppLocalizationsXh([String locale = 'xh']) : super(locale);

  @override
  String get subtitle => 'Iphazili yengqiqo yeenkwenkwezi neenyanga';

  @override
  String get play => 'Dlala';

  @override
  String get continueGame => 'Qhubeka';

  @override
  String get howToPlay => 'Indlela yokudlala';

  @override
  String get ok => 'Kulungile';

  @override
  String get back => 'Buyela umva';

  @override
  String level(int n) {
    return 'Inqanaba $n';
  }

  @override
  String playLevel(int n) {
    return 'Dlala · Inqanaba $n';
  }

  @override
  String continueLevel(int n) {
    return 'Qhubeka · Inqanaba $n';
  }

  @override
  String get levels => 'Amanqanaba';

  @override
  String get levelNotSolved => 'Alikasonjululwa';

  @override
  String get levelNoRecord =>
      'Eli nqanaba alinarekhodi okwangoku. Lisombulule kwakhona ukuze ubone enye apha.';

  @override
  String get recordTime => 'Elona xesha lingcono';

  @override
  String get recordMoves => 'Ezona ntshukumo zimbalwa';

  @override
  String get recordNoHints => 'Ngaphandle kwamacebiso';

  @override
  String get yes => 'Ewe';

  @override
  String get no => 'Hayi';

  @override
  String get cancel => 'Rhoxisa';

  @override
  String get abandonTitle => 'Inqanaba elingagqitywanga';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Inqanaba $unfinished aligqitywanga. Ulishiye uze uvule inqanaba $next? Inkqubela kwinqanaba elingagqitywanga iya kulahleka.';
  }

  @override
  String get challenge => 'Umceli mngeni ✦';

  @override
  String get challengeBody =>
      'Eli nqanaba lifuna ukucinga okungakumbi: usenokufuna ukujonga umqolo okanye ikholamu yonke ngaxeshanye.';

  @override
  String get time => 'Ixesha';

  @override
  String get moves => 'Iintshukumo';

  @override
  String get levelLabel => 'Inqanaba';

  @override
  String get hints => 'Amacebiso';

  @override
  String get winTitle => 'Iphazili isonjululiwe';

  @override
  String get nextLevel => 'Inqanaba elilandelayo';

  @override
  String get mainMenu => 'Imenyu engundoqo';

  @override
  String get hint => 'Icebiso';

  @override
  String get hintTitle => 'Icebiso';

  @override
  String get hintMistakeTitle => 'Kukho impazamo';

  @override
  String get applyHint => 'Beka';

  @override
  String get clearCell => 'Cima';

  @override
  String get close => 'Vala';

  @override
  String get undo => 'Buyisa';

  @override
  String get restart => 'Qala kwakhona';

  @override
  String get rewind => 'Ngaphandle kwempazamo';

  @override
  String get dust => 'Uthuli lweenkwenkwezi';

  @override
  String get token => 'Ithokheni';

  @override
  String get free => 'Simahla';

  @override
  String get shop => 'Ivenkile';

  @override
  String get shopThemes => 'Imixholo';

  @override
  String get shopStars => 'Iinkwenkwezi';

  @override
  String get shopMoons => 'Iinyanga';

  @override
  String get shopColors => 'Imibala';

  @override
  String get helpers => 'Abancedisi';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Icebiso',
      'undo': 'Buyisa',
      'other': 'Ngaphandle kwempazamo',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ibonisa inyathelo elilandelayo nesizathu; ukuba kukho impazamo ebhodini, leyo kuqala.',
      'undo': 'Ibuyisa intshukumo yakho yokugqibela.',
      'other': 'Ibuyisela ibhodi kwixesha lokugqibela yayichanekile ngokupheleleyo kwaye ibuyisa iintshukumo ezalandelayo.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Unazo: $n';
  }

  @override
  String get all => 'Zonke';

  @override
  String get confirmPurchase => 'Ukuthenga';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Thenga · $count × $name · uthuli: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name ngothuli lweenkwenkwezi: $price. Uyaqinisekisa?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Kongezwe: $count × $name.';
  }

  @override
  String get colorFor => 'Umbala:';

  @override
  String get forStars => 'Iinkwenkwezi';

  @override
  String get forMoons => 'Iinyanga';

  @override
  String get usedOnStars => 'kwiinkwenkwezi';

  @override
  String get usedOnMoons => 'kwiinyanga';

  @override
  String usedOn(String where) {
    return 'Uyasetyenziswa $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'kwiinyanga',
      'other': 'kwiinkwenkwezi',
    });
    return 'Lo mbala usetyenziswa $_temp0. Iinkwenkwezi neenyanga azinakuba nombala omnye.';
  }

  @override
  String get inventory => 'Uvimba';

  @override
  String get inUse => 'Iyasetyenziswa';

  @override
  String get owned => 'Yeyakho';

  @override
  String get use => 'Sebenzisa';

  @override
  String buyFor(int price) {
    return 'Thenga · uthuli lweenkwenkwezi: $price';
  }

  @override
  String get bought => 'Ithengiwe kwaye iyasetyenziswa.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Inkangeleko: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Ubusuku',
      'sunset': 'Ukutshona kwelanga',
      'ocean': 'Ulwandle olukhulu',
      'forest': 'Ihlathi',
      'lavender': 'Ilavenda',
      'aurora': 'Ukukhanya kwasemantla',
      'desert': 'Intlango',
      'glacier': 'Umkhenkce omkhulu',
      'nebula': 'Igalaksi',
      'coral': 'Ingqaka',
      'midnight': 'Ezinzulwini zobusuku',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Ilanga',
      'nova': 'Intlantsi',
      'polar': 'Inkwenkwezi yasemantla',
      'vega': 'Vega',
      'halo': 'Isangqa sokukhanya',
      'aurora': 'Ukusa',
      'comet': 'Inkwenkwezi enomsila',
      'zenith': 'Incopho',
      'ember': 'Ilahle',
      'astra': 'Astra',
      'lyra': 'Uhadi',
      'sirius': 'Sirius',
      'dawn': 'Intathakusa',
      'pulse': 'Ukubetha',
      'prism': 'Iprizim',
      'cosmos': 'Indalo',
      'flare': 'Idangatye',
      'arctic': 'Ingqele',
      'lotus': 'Ilotasi',
      'ion': 'Iayoni',
      'crown': 'Isithsaba',
      'echo': 'Intlokoma',
      'orbit': 'Umjikelo',
      'radiant': 'Ukukhazimla',
      'solstice': 'Isolstice',
      'mirage': 'Inkohliso yamehlo',
      'nebula': 'Inebula',
      'photon': 'Ifoton',
      'celeste': 'Isibhakabhaka',
      'equinox': 'Iekwinoksi',
      'lumen': 'Ukukhanya',
      'quasar': 'Ikhwasa',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Inyanga entsha',
      'dusk': 'Ingcwangu',
      'eclipse': 'Ukufiphala',
      'tide': 'Amaza aphakamileyo',
      'selene': 'Inyanga ezeleyo',
      'noctis': 'Ubumnyama',
      'crescent': 'Umngxuma',
      'velvet': 'Ivelvethi',
      'indigo': 'Uluhlaza bobusuku',
      'twilight': 'Ngorhatya',
      'dream': 'Iphupha',
      'misty': 'Inkungu',
      'opal': 'Iopali',
      'bluehour': 'Iyure eluhlaza',
      'iris': 'Iayirisi',
      'astral': 'Ezinkwenkwezi',
      'rosemoon': 'Inyanga yerozi',
      'coral': 'Ikorale',
      'blush': 'Ubomvu',
      'amethyst': 'Iamethisti',
      'lavender': 'Ibhastile',
      'marine': 'Ulwandle',
      'lagoon': 'Ichweba',
      'mint': 'Impepho',
      'jade': 'Ijeyidi',
      'pearl': 'Iperile',
      'frost': 'Iqabaka',
      'silver': 'Isilivere',
      'cloud': 'Umqhaphu',
      'moonstone': 'Ilitye lenyanga',
      'horizon': 'Umda wezulu',
      'aether': 'Iethe',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Igolide',
      'cb692f6': 'Mfusa',
      'cfde047': 'Ilamuni',
      'cfbbf24': 'Ijongilanga',
      'cf59e0b': 'Iamba',
      'cd97706': 'Ubusi',
      'cfdba74': 'Ipesika',
      'cfb923c': 'Inartjie',
      'cf97316': 'Iorenji',
      'cff8a5b': 'Isalmon',
      'cfb7185': 'Irozi',
      'cfda4af': 'Pinki ethambileyo',
      'cf472b6': 'Pinki',
      'cf0abfc': 'Iokhidi',
      'ce879f9': 'Ifuksiya',
      'cd8b4fe': 'Ililakhi',
      'cc084fc': 'Iamethisti',
      'ca78bfa': 'Ivayolethi',
      'c8b5cf6': 'Umdiliya',
      'ca5b4fc': 'Ilifu',
      'c818cf8': 'Ipheriwinkile',
      'c7c83fd': 'Iayirisi',
      'c6366f1': 'Iindigo',
      'c93c5fd': 'Uluhlaza lomkhenkce',
      'c60a5fa': 'Uluhlaza lwesibhakabhaka',
      'c38bdf8': 'Ulwandle',
      'c0ea5e9': 'Isafire',
      'c67e8f9': 'Iakwamarini',
      'c22d3ee': 'Ithekhwoyizi',
      'c5eead4': 'Luhlaza lwamanzi',
      'c2dd4bf': 'Ilagoon',
      'c14b8a6': 'Itiyali',
      'c6ee7b7': 'Iminti',
      'c86efac': 'Ihlumelo',
      'ca3e635': 'Ilayimi',
      'cbef264': 'Ipistachio',
      'cd9f99d': 'Luhlaza lweti',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x uthuli lweenkwenkwezi · Bukela intengiso';

  @override
  String dustAdOffer(int dust) {
    return 'Bukela intengiso +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Ufumene uthuli lweenkwenkwezi: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Umvuzo uphindwe kabini: uthuli lweenkwenkwezi +$dust.';
  }

  @override
  String get adUnavailable =>
      'Intengiso ayikwazanga ukulayishwa ngoku. Zama kwakhona kamva kancinci.';

  @override
  String get privacyOptions => 'Ukhetho lwabucala';

  @override
  String get notEnoughDust =>
      'Awunalo uthuli lweenkwenkwezi olwaneleyo. Sombulula amanqanaba ukuze ufumane ngakumbi.';

  @override
  String get noMistakes =>
      'Akukho mpazamo, ibhodi yakho isendleleni efanelekileyo.';

  @override
  String get alreadyChecked =>
      'Usele uyijongile le bhodi. Yenza intshukumo entsha kuqala.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Uthuli lweenkwenkwezi: $dust · Amacebiso: $hintTokens · Ukubuyisa: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Amacebiso +$hints, Ukubuyisa +$undos';
  }

  @override
  String get settings => 'Iisetingi';

  @override
  String get sfxVolume => 'Iziphumo zesandi';

  @override
  String get darkTheme => 'Umxholo omnyama';

  @override
  String get vibration => 'Ukungcangcazela';

  @override
  String get language => 'Ulwimi';

  @override
  String get languageSoon => 'Kungekudala';

  @override
  String get backToMenu => 'Buyela kwimenyu engundoqo';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Inguqulelo $version';
  }

  @override
  String get tutorial => 'Isikhokelo';

  @override
  String get openTutorial => 'Vula isikhokelo';

  @override
  String get skip => 'Tsiba';

  @override
  String get start => 'Qala';

  @override
  String get tutorialWrong => 'Hayi okwangoku, cofa kwakhona kanye.';

  @override
  String get tutorialWell => 'Kuhle kakhulu!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Cofa ukuze ubeke',
      'pair': 'Ezimbini kuphela ecaleni',
      'lineFull': 'Isiqingatha iinkwenkwezi, isiqingatha iinyanga',
      'constraint': 'Iimpawu = no-×',
      'other': 'Ulungile!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Ukucofa ngakunye kwibhokisi kuyayitshintsha: ingenanto → inkwenkwezi → inyanga. Beka inkwenkwezi kwibhokisi ekhazimlayo.',
      'pair': 'Kumqolo okanye ikholamu, iimpawu ezintathu ezifanayo azinakuba ecaleni. Ukuba ubambekile, Icebiso liyanceda: cofa iqhosha leCebiso ngezantsi.',
      'lineFull': 'Umqolo ngamnye nekholamu nganye zineenkwenkwezi ezi-3 neenyanga ezi-3. Kulo mqolo kubekwe inyanga yesine ngempazamo. Buyisa ibuyisa intshukumo yakho yokugqibela: cofa iqhosha elithi Buyisa.',
      'constraint': 'Iibhokisi ezidityaniswe ngo-= ziyafana, ezo zino-× zahlukile. Iintshukumo zakho ezimbini zokugqibela zinempazamo. Ngaphandle kwempazamo ibuyisela ibhodi kwixesha lokugqibela yayichanekile ngokupheleleyo: cofa iqhosha elithi Ngaphandle kwempazamo.',
      'other': 'Yonke iphazili isonjululwa ngengqiqo kuphela, ngaphandle kokuqikelela. Icebiso, Buyisa kunye noNgaphandle kwempazamo zinawe kuwo onke amanqanaba. Yonwabela!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Icebiso libonisa inyathelo elilandelayo nesizathu: inyanga yesithathu ayinakuba ecaleni kweenyanga ezimbini eziphawuliweyo. Beka inkwenkwezi kwibhokisi ekhazimlayo.',
      'lineFull': 'Inyanga ibuyisiwe. Umqolo sele uneenyanga ezi-3; yintoni engena kwibhokisi yokugqibela?',
      'constraint': 'Iintshukumo ezingalunganga zibuyisiwe. Ibhokisi engummelwane yinyanga kwaye phakathi kwazo kukho u-=; yintoni engena kwibhokisi ekhazimlayo?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Abancedisi nemivuzo';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Kwinqanaba ngalinye unesimahla: amacebiso $hints, ukubuyisa $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Rhoqo emva kwamanqanaba ali-$every, isisombululo sokuqala sinika amacebiso +$hints nokubuyisa +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Xa ukusetyenziswa kwesimahla neethokheni ziphelile, abancedisi babiza uthuli lweenkwenkwezi: icebiso $hint, ukubuyisa $undo, Ngaphandle kwempazamo $rewind. Ungabathenga kwangaphambili kwithebhu yaBancedisi evenkileni.';
  }

  @override
  String get helperRuleCheck =>
      'Ngaphandle kwempazamo ayijongi ibhodi enye kabini; yenza intshukumo entsha ngaphambi kokuyisebenzisa kwakhona.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Ukusombulula inqanaba elitsha okokuqala kunika uthuli lweenkwenkwezi: $reward, kunye no-+$bonus ngaphezulu ngaphandle kwamacebiso. Imiceli mngeni inika ngokuphindwe ka-$multiplier.';
  }

  @override
  String get statsTitle => 'Izibalo';

  @override
  String get statSolved => 'Asonjululweyo';

  @override
  String get statBest => 'Elona xesha lingcono';

  @override
  String get statAverage => 'Umndilili';

  @override
  String get statNoHints => 'Asonjululwe ngaphandle kwamacebiso';

  @override
  String get statLevel => 'Inqanaba langoku';

  @override
  String get statTotal => 'Ixesha elipheleleyo';

  @override
  String get statHintsUsed => 'Amacebiso asetyenzisiweyo';

  @override
  String get statFewestMoves => 'Ezona ntshukumo zimbalwa';

  @override
  String get statAverageMoves => 'Umndilili weentshukumo';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (N$level)';
  }

  @override
  String get newRecord => 'Irekhodi entsha!';

  @override
  String get record => 'Irekhodi';

  @override
  String get statsEmpty =>
      'Akukabikho nqanaba lisonjululweyo. Izibalo zakho ziya kubonakala apha emva kwenqanaba lokuqala.';

  @override
  String get rule1 =>
      'Beka inkwenkwezi okanye inyanga kwibhokisi nganye. Ukucofa ngakunye kuyayitshintsha: ingenanto → inkwenkwezi → inyanga → ingenanto.';

  @override
  String get rule2 =>
      'Kumqolo okanye ikholamu, ziimpawu ezimbini kuphela ezifanayo ezinokuba ecaleni.';

  @override
  String get rule3 =>
      'Umqolo ngamnye nekholamu nganye zineenkwenkwezi ezi-3 neenyanga ezi-3.';

  @override
  String get rule4 =>
      'Iibhokisi ezidityaniswe ngo-= kufuneka zifane, ezo zino-× kufuneka zahluke.';

  @override
  String get rule5 =>
      'Yonke iphazili inokusonjululwa ngengqiqo kuphela, ngaphandle kokuqikelela. Ukuba ubambekile, Icebiso likubonisa inyathelo elilandelayo nesizathu.';

  @override
  String get hintThreeInARow =>
      'Iimpawu ezintathu ezifanayo azinakuba ecaleni. Tshintsha enye yeebhokisi eziphawuliweyo.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Umqolo ophawuliweyo',
      'other': 'Ikholamu ephawuliweyo',
    });
    return 'Umqolo ngamnye nekholamu nganye kufuneka zibe neenkwenkwezi ezi-3 neenyanga ezi-3. $_temp0 unalo olu phawu kakhulu.';
  }

  @override
  String get hintSameBroken =>
      'Iibhokisi ezidityaniswe ngo-= kufuneka zibe nophawu olufanayo.';

  @override
  String get hintDifferentBroken =>
      'Iibhokisi ezidityaniswe ngo-× kufuneka zibe neempawu ezahlukileyo.';

  @override
  String get hintWrongCell =>
      'Ibhokisi ephawuliweyo ayichanekanga. Akukho mthetho waphulwayo ngoku, kodwa ngolu phawu iphazili ayinakusonjululwa. Cima ibhokisi.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkwenkwezi',
      'other': 'yinyanga',
    });
    return 'Ibhokisi ephawuliweyo kufuneka ibe $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'iinkwenkwezi',
      'other': 'iinyanga',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkwenkwezi',
      'other': 'yinyanga',
    });
    return 'Kukho iimpawu ezimbini ecaleni: $_temp0. Ezintathu ezilandelelanayo azivumelekanga, ngoko ibhokisi ephawuliweyo kufuneka ibe $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'iinkwenkwezi',
      'other': 'iinyanga',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkwenkwezi',
      'other': 'yinyanga',
    });
    return 'Phakathi kweempawu ezimbini ezifanayo ($_temp0) kukho isithuba esinye kuphela. Uphawu olufanayo apho lunokwenza ezintathu ezilandelelanayo, ngoko ibhokisi ephawuliweyo kufuneka ibe $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkwenkwezi',
      'other': 'yinyanga',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkwenkwezi',
      'other': 'yinyanga',
    });
    return 'Uphawu = luthetha ukuba iibhokisi ezimbini ziyafana. Ummelwane wayo $_temp0, ngoko ibhokisi ephawuliweyo nayo kufuneka ibe $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yinkwenkwezi',
      'other': 'yinyanga',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yinkwenkwezi',
      'other': 'yinyanga',
    });
    return 'Uphawu × luthetha ukuba iibhokisi ezimbini zahlukile. Ummelwane wayo $_temp0, ngoko ibhokisi ephawuliweyo kufuneka ibe $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Lo mqolo',
      'other': 'Le kholamu',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'iinkwenkwezi',
      'other': 'iinyanga',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ziinkwenkwezi',
      'other': 'ziinyanga',
    });
    return '$_temp0 sele unempawu ezi-3: $_temp1. Iibhokisi eziseleyo kufuneka zibe $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'lo mqolo',
      'other': 'le kholamu',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'inkwenkwezi',
      'other': 'inyanga',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'zomqolo',
      'other': 'zekholamu',
    });
    return 'Yonke indlela yokuzalisa $_temp0 ngokwemithetho ibeka oku kwibhokisi ephawuliweyo: $_temp1. Cinga ngezithuba neempawu $_temp2 kunye.';
  }

  @override
  String get daily => 'Iphazili yemihla ngemihla';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Iphazili yemihla ngemihla · $difficulty';
  }

  @override
  String get continueDaily => 'Qhubeka nephazili yemihla ngemihla';

  @override
  String todaysRanking(int rank) {
    return 'Ulungelelwaniso lwanamhlanje · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Iphazili entsha emva kwe-$time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Lula';

  @override
  String get difficultyMedium => 'Phakathi';

  @override
  String get difficultyHard => 'Nzima';

  @override
  String get dailyLabel => 'Yemihla';

  @override
  String get dailyStartBody =>
      'Kubalwa kuphela umzamo wakho wokuqala. Iwotshi liyema xa ungekho kwiphazili.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Abancedisi kule phazili: Icebiso ×$hints, Buyisa ×$undos. Akukho Ngaphandle kwempazamo.';
  }

  @override
  String get dailyStart => 'Qala';

  @override
  String get dailyOfflineTitle => 'Akukho ntanethi';

  @override
  String get dailyOfflineBody =>
      'Iphazili yemihla ngemihla ifuna uqhagamshelo lwe-intanethi. Zama kwakhona xa uqhagamshelwe.';

  @override
  String get dailyNotReady =>
      'Iphazili yanamhlanje ayikalungi. Zama kwakhona kamva kancinci.';

  @override
  String get dailyClosed =>
      'Iphazili yalo mhla ivaliwe. Elandelayo iqala ngo-00:00 UTC.';

  @override
  String get dailyFailed =>
      'Kukho into engahambanga kakuhle. Zama kwakhona kamva kancinci.';

  @override
  String get dailyHelperUsedUp =>
      'Lo mncedisi uphelile kwiphazili yanamhlanje.';

  @override
  String get profileNameTitle => 'Igama leprofayile';

  @override
  String profileNameBody(int min, int max) {
    return 'Abanye babona eli gama kwibhodi yabakhokeli. Oonobumba okanye amanani ali-$min–$max, nesithuba esinye phakathi kwamagama.';
  }

  @override
  String get profileNameHint => 'Igama lakho';

  @override
  String get profileNameInvalid => 'Eli gama alihambelani nemithetho.';

  @override
  String get save => 'Gcina';

  @override
  String get dailySending => 'Kuthunyelwa iziphumo zakho…';

  @override
  String get dailySendFailed =>
      'Iziphumo zakho azikwazanga ukuthunyelwa. Ziya kuthunyelwa xa uqhagamshelwe.';

  @override
  String get retry => 'Zama kwakhona';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Indawo yakho: $rank kwaba-$players';
  }

  @override
  String get leaderboard => 'Ibhodi yabakhokeli';

  @override
  String get leaderboardToday => 'Namhlanje';

  @override
  String get leaderboardYesterday => 'Izolo';

  @override
  String get leaderboardNote => 'Usuku luyatshintsha ngo-00:00 UTC';

  @override
  String get leaderboardEmpty => 'Akukho mntu uyisombululileyo okwangoku.';

  @override
  String get leaderboardNotPlayed => 'Awuyisombululanga iphazili yalo mhla.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Amabhaso aba-3 abaphezulu: $first / $second / $third uthuli lweenkwenkwezi';
  }

  @override
  String get streakTitle => 'Uthotho lwemihla ngemihla';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'iintsuku ezi-$n',
      one: 'usuku olu-1',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Izikhenkcezi: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Sombulula iphazili yemihla ngemihla yonke imihla ukuze uthotho lwakho lukhule. Isikhenkcezi sisindisa usuku olulahlekileyo kodwa asongezi kuthotho. Rhoqo emva kweentsuku ezi-$week ufumana +$bonus uthuli lweenkwenkwezi.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Sombulula iiphazili zemihla ezi-$solves ezongezelelweyo ukuze ufumane isikhenkcezi.';
  }

  @override
  String get streakFreezeFull =>
      'Izikhenkcezi zakho zigcwele. Esitsha siqala ukwakheka xa usebenzisa esinye.';

  @override
  String get prizeTitle => 'Siyavuyisana nawe!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Ube #$rank kwiphazili yemihla yayizolo! +$dust uthuli lweenkwenkwezi';
  }

  @override
  String get freezeName => 'Isikhenkcezi sothotho';

  @override
  String freezeInfo(int max) {
    return 'Sigcina uthotho lwakho lwemihla xa uphosa usuku. Ungaba nezifikelela kwi-$max.';
  }

  @override
  String get freezeBuy => 'Thenga';

  @override
  String freezeConfirm(int price) {
    return 'Uthenge isikhenkcezi sothotho esi-1 nge-$price uthuli lweenkwenkwezi?';
  }

  @override
  String get freezeBought => 'Isikhenkcezi sothotho sithengiwe.';

  @override
  String get profileName => 'Igama leprofayile';

  @override
  String get change => 'Tshintsha';

  @override
  String freezeFull(int max) {
    return 'Ungaba nezikhenkcezi ezi-$max kuphela.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Qhagamshela';

  @override
  String get linkedGooglePlay => 'Iqhagamshelwe';

  @override
  String get linkedGooglePlayDone =>
      'Iprofayile yakho iqhagamshelwe kwi-Google Play. Yiqhagamshele nakwifowuni entsha kwaye igama lakho, uthotho nenkqubela ziya kuza nawe.';

  @override
  String get linkedGooglePlaySwitched =>
      'Utshintshele kwiprofayile yale akhawunti ye-Google Play.';

  @override
  String get linkFailed =>
      'Ayikwazanga ukuqhagamshela kwi-Google Play. Zama kwakhona.';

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
  String get unlinkTitle => 'Qhawula i-Google Play?';

  @override
  String get unlinkBody =>
      'Inkqubela yakho ihlala kule fowuni; ugcino lwelifu, igama nothotho zihlala ne-akhawunti ye-Google Play. Ukutshintsha i-akhawunti, qala utshintshe i-akhawunti kwi-app ye-Play Games, emva koko ucofe u-Qhagamshela apha kwakhona.';

  @override
  String get unlink => 'Qhawula';

  @override
  String get unlinkDone => 'I-Google Play iqhawulwe.';

  @override
  String get adFreeActive => 'Ngaphandle kwezibhengezo';

  @override
  String get redeemCode => 'Sebenzisa ikhowudi';

  @override
  String get redeemCodeBody =>
      'Chwetheza ikhowudi oyinikiweyo. Ikhowudi nganye isebenza kanye kwi-akhawunti nganye.';

  @override
  String get redeem => 'Sebenzisa';

  @override
  String get codeInvalid => 'Le khowudi ayisebenzi. Jonga oonobumba.';

  @override
  String get codeAlreadyUsed => 'Sele uyisebenzisile le khowudi.';

  @override
  String get codeUsedUp => 'Le khowudi isetyenzisiwe yaphela.';

  @override
  String get codeExpired => 'Le khowudi iphelelwe lixesha.';

  @override
  String get codeOffline =>
      'Ukusebenzisa ikhowudi kufuna uqhagamshelo lwe-intanethi.';

  @override
  String get codeRedeemed => 'Ikhowudi isetyenzisiwe';

  @override
  String codeRewardDust(int dust) {
    return '+$dust uthuli lweenkwenkwezi';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Izibhengezo zisusiwe';

  @override
  String codeRewardItem(String name) {
    return 'Entsha: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Sele unayo yonke into enikwa yile khowudi.';

  @override
  String get codeAdFreeLinkTip =>
      'Qhagamshela i-Google Play (Iisetingi) kwaye ukudlala ngaphandle kwezibhengezo kuya kuza nawe kwifowuni entsha.';

  @override
  String get shopDust => 'Uthuli';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString uthuli lweenkwenkwezi';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ngaphezulu';
  }

  @override
  String get removeAds => 'Susa izibhengezo';

  @override
  String get removeAdsBody =>
      'Akusekho zibhengezo phakathi kwamanqanaba. Kuhlala ne-akhawunti yakho ye-Google, nakwifowuni entsha.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Kongezwe $dustString uthuli lweenkwenkwezi.';
  }

  @override
  String get storePending =>
      'Intlawulo isalindile. Iya kongezwa nje ukuba iphumelele.';

  @override
  String get storeFailed => 'Ukuthenga akuphumelelanga. Zama kwakhona.';

  @override
  String get storeUnavailable =>
      'Ukuthenga akufumaneki ngoku. Qinisekisa ukuba i-Google Play Store ifakiwe kwaye ihlaziyiwe.';

  @override
  String get dailyReminder => 'Isikhumbuzi semihla ngemihla';

  @override
  String get reminderTitle => 'Iphazili entsha yemihla ilungile';

  @override
  String get reminderBody => 'Iphazili yanamhlanje iyakulinda.';

  @override
  String reminderBodyStreak(int count) {
    return 'Qhubeka nothotho lwakho lweentsuku ezi-$count!';
  }

  @override
  String get reminderAskTitle => 'Sikukhumbuze ngomso?';

  @override
  String get reminderAskBody =>
      'Singathumela isaziso xa iphazili yemihla elandelayo ilungile. Ungasicima kwiiSetingi nanini na.';

  @override
  String get reminderAskYes => 'Ewe, ndikhumbuze';

  @override
  String get reminderAskNo => 'Hayi ngoku';

  @override
  String get reminderDenied =>
      'Izaziso zicinyiwe kule app. Ungazivumela kwiisetingi zefowuni.';

  @override
  String get cloudSaveTitle => 'Kufunyenwe ugcino lwelifu';

  @override
  String get cloudSaveBody =>
      'Le akhawunti ye-Google Play inenye inkqubela egciniweyo. Yeyiphi ofuna ukuyigcina? Enye iya kutshintshwa.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Ilifu: Inqanaba $level · $dust uthuli lweenkwenkwezi';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Le fowuni: Inqanaba $level · $dust uthuli lweenkwenkwezi';
  }

  @override
  String get cloudSaveUseCloud => 'Ilifu';

  @override
  String get cloudSaveUsePhone => 'Le fowuni';

  @override
  String cloudSaveRestored(int level) {
    return 'Ugcino lwelifu lulayishiwe: Inqanaba $level.';
  }

  @override
  String get deleteAccount => 'Cima i-akhawunti yam';

  @override
  String get deleteAccountTitle => 'Cima i-akhawunti yakho?';

  @override
  String get deleteAccountBody =>
      'Igama lakho leprofayile, uthotho, ugcino lwelifu nemiqolo yakho kwibhodi yabakhokeli ziya kucinywa. Inkqubela yamanqanaba nothuli lweenkwenkwezi zihlala kule fowuni. Oku akunakubuyiswa.';

  @override
  String get deleteAccountDone => 'I-akhawunti yakho icinyiwe.';

  @override
  String get delete => 'Cima';

  @override
  String dailyServerError(String code) {
    return 'Kukho into engahambanga kakuhle kwiseva ($code). Zama kwakhona kamva kancinci.';
  }
}
