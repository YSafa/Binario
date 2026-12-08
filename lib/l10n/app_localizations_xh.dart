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
