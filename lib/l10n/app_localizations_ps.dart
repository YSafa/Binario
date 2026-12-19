// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Pushto Pashto (`ps`).
class AppLocalizationsPs extends AppLocalizations {
  AppLocalizationsPs([String locale = 'ps']) : super(locale);

  @override
  String get subtitle => 'د ستورو او سپوږمیو منطقي معما';

  @override
  String get play => 'لوبه';

  @override
  String get continueGame => 'دوام';

  @override
  String get howToPlay => 'د لوبې طریقه';

  @override
  String get ok => 'سمه ده';

  @override
  String get back => 'شاته';

  @override
  String level(int n) {
    return 'پړاو $n';
  }

  @override
  String playLevel(int n) {
    return 'لوبه · پړاو $n';
  }

  @override
  String continueLevel(int n) {
    return 'دوام · پړاو $n';
  }

  @override
  String get levels => 'پړاوونه';

  @override
  String get levelNotSolved => 'لا نه دی حل شوی';

  @override
  String get levelNoRecord =>
      'د دې پړاو لپاره لا ریکارډ نشته. بیا یې حل کړئ، ستاسو ریکارډ به دلته ښکاره شي.';

  @override
  String get recordTime => 'غوره وخت';

  @override
  String get recordMoves => 'لږ حرکتونه';

  @override
  String get recordNoHints => 'پرته له لارښوونې';

  @override
  String get yes => 'هو';

  @override
  String get no => 'نه';

  @override
  String get cancel => 'لغوه';

  @override
  String get abandonTitle => 'نیمګړی پړاو';

  @override
  String abandonBody(int unfinished, int next) {
    return 'پړاو $unfinished نیمګړی دی. پرېږدئ یې او پړاو $next پرانیزئ؟ د نیمګړي پړاو پرمختګ به پاک شي.';
  }

  @override
  String get challenge => 'ننګونه ✦';

  @override
  String get challengeBody =>
      'دا پړاو لږ ډېر فکر غواړي: کېدای شي اړتیا وي چې یو بشپړ قطار یا ستن یوځای وګورئ.';

  @override
  String get time => 'وخت';

  @override
  String get moves => 'حرکتونه';

  @override
  String get levelLabel => 'پړاو';

  @override
  String get hints => 'لارښوونې';

  @override
  String get winTitle => 'معما حل شوه';

  @override
  String get nextLevel => 'بل پړاو';

  @override
  String get mainMenu => 'اصلي مینو';

  @override
  String get hint => 'لارښوونه';

  @override
  String get hintTitle => 'لارښوونه';

  @override
  String get hintMistakeTitle => 'یوه تېروتنه شته';

  @override
  String get applyHint => 'کېږده';

  @override
  String get clearCell => 'پاک کړه';

  @override
  String get close => 'بندول';

  @override
  String get undo => 'بېرته';

  @override
  String get restart => 'له سره';

  @override
  String get rewind => 'بې تېروتنې';

  @override
  String get dust => 'د ستورو دوړې';

  @override
  String get token => 'ټوکن';

  @override
  String get free => 'وړیا';

  @override
  String get shop => 'هټۍ';

  @override
  String get shopThemes => 'بڼې';

  @override
  String get shopStars => 'ستوري';

  @override
  String get shopMoons => 'سپوږمۍ';

  @override
  String get shopColors => 'رنګونه';

  @override
  String get helpers => 'مرستندویان';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'لارښوونه',
      'undo': 'بېرته',
      'other': 'بې تېروتنې',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'بل حرکت او د هغه لامل ښيي؛ که په تخته تېروتنه وي، لومړی هغه.',
      'undo': 'ستاسو وروستی حرکت بېرته اخلي.',
      'other': 'تخته هغې شېبې ته ګرځوي چې وروستی ځل بشپړه سمه وه او له هغې وروسته حرکتونه بېرته اخلي.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'ستاسو سره: $n';
  }

  @override
  String get all => 'ټول';

  @override
  String get confirmPurchase => 'پېرود';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'پېرل · $count × $name · دوړې: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name د $price ستورو دوړو په بدل کې. تایید یې کوئ؟';
  }

  @override
  String helpersBought(int count, String name) {
    return 'زیات شو: $count × $name.';
  }

  @override
  String get colorFor => 'رنګ د:';

  @override
  String get forStars => 'ستورو';

  @override
  String get forMoons => 'سپوږمیو';

  @override
  String get usedOnStars => 'په ستورو';

  @override
  String get usedOnMoons => 'په سپوږمیو';

  @override
  String usedOn(String where) {
    return '$where کارول کېږي';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'سپوږمیو',
      'other': 'ستورو',
    });
    return 'دا رنګ په $_temp0 کارول کېږي. ستوري او سپوږمۍ یو رنګ نشي کېدای.';
  }

  @override
  String get inventory => 'ټولګه';

  @override
  String get inUse => 'کارول کېږي';

  @override
  String get owned => 'ستاسو';

  @override
  String get use => 'کارول';

  @override
  String buyFor(int price) {
    return 'پېرل · د ستورو دوړې: $price';
  }

  @override
  String get bought => 'وپېرل شو او کارول کېږي.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'بڼه: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'شپه',
      'sunset': 'لمر لوېده',
      'ocean': 'سمندر',
      'forest': 'ځنګل',
      'lavender': 'لاونډر',
      'aurora': 'قطبي رڼا',
      'desert': 'دښته',
      'glacier': 'یخچال',
      'nebula': 'کهکشان',
      'coral': 'مرجاني ډبره',
      'midnight': 'نیمه شپه',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'لمر',
      'nova': 'ځلا',
      'polar': 'قطبي ستوری',
      'vega': 'ویګا',
      'halo': 'هاله',
      'aurora': 'سهار',
      'comet': 'لکۍ لرونکی ستوری',
      'zenith': 'سمت الراس',
      'ember': 'سکروټه',
      'astra': 'آسترا',
      'lyra': 'رباب',
      'sirius': 'شعرا',
      'dawn': 'سپېده',
      'pulse': 'درزا',
      'prism': 'منشور',
      'cosmos': 'کائنات',
      'flare': 'لمبه',
      'arctic': 'کنګل',
      'lotus': 'نیلوفر',
      'ion': 'ایون',
      'crown': 'تاج',
      'echo': 'انګازه',
      'orbit': 'مدار',
      'radiant': 'وړانګه',
      'solstice': 'انقلاب',
      'mirage': 'سراب',
      'nebula': 'سحابیه',
      'photon': 'فوټون',
      'celeste': 'اسمان',
      'equinox': 'اعتدال',
      'lumen': 'رڼا',
      'quasar': 'کوازار',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'میاشت',
      'dusk': 'ماښامګرۍ',
      'eclipse': 'سپوږمۍ تندر',
      'tide': 'مد',
      'selene': 'بشپړه سپوږمۍ',
      'noctis': 'تیاره',
      'crescent': 'کنده',
      'velvet': 'مخمل',
      'indigo': 'د شپې شین',
      'twilight': 'ماښام',
      'dream': 'خوب',
      'misty': 'لړلی',
      'opal': 'اوپال',
      'bluehour': 'شین ساعت',
      'iris': 'زنبق',
      'astral': 'ستوري لرونکی',
      'rosemoon': 'ګلابي سپوږمۍ',
      'coral': 'مرجان',
      'blush': 'سوروالی',
      'amethyst': 'ارغواني ډبره',
      'lavender': 'مرمر',
      'marine': 'بحر',
      'lagoon': 'خلیج',
      'mint': 'شمال',
      'jade': 'یشم',
      'pearl': 'ملغلره',
      'frost': 'پرخه',
      'silver': 'سپین زر',
      'cloud': 'مالۍ',
      'moonstone': 'د سپوږمۍ ډبره',
      'horizon': 'افق',
      'aether': 'اثیر',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'سرو زرو',
      'cb692f6': 'ارغواني',
      'cfde047': 'لیمویي',
      'cfbbf24': 'لمرګلی',
      'cf59e0b': 'کهربايي',
      'cd97706': 'شاتو',
      'cfdba74': 'شفتالو',
      'cfb923c': 'نارنګي',
      'cf97316': 'نارنجي',
      'cff8a5b': 'ماهي رنګ',
      'cfb7185': 'ګلاب',
      'cfda4af': 'خړ ګلابي',
      'cf472b6': 'ګلابي',
      'cf0abfc': 'ارکېډ',
      'ce879f9': 'فوشیا',
      'cd8b4fe': 'یاسمني',
      'cc084fc': 'جمشتي',
      'ca78bfa': 'بنفش',
      'c8b5cf6': 'انګوري',
      'ca5b4fc': 'ورېځ',
      'c818cf8': 'پروانش',
      'c7c83fd': 'زنبقي',
      'c6366f1': 'نیلي',
      'c93c5fd': 'یخ شین',
      'c60a5fa': 'اسماني',
      'c38bdf8': 'سمندري',
      'c0ea5e9': 'یاقوت',
      'c67e8f9': 'زبرجد',
      'c22d3ee': 'فیروزه یي',
      'c5eead4': 'اوبلن',
      'c2dd4bf': 'ډنډ',
      'c14b8a6': 'شنه اسماني',
      'c6ee7b7': 'پودینه',
      'c86efac': 'ټوکه',
      'ca3e635': 'شین لیمو',
      'cbef264': 'پستې',
      'cd9f99d': 'د چای شین',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => 'د ستورو دوړې ×2 · اعلان وګورئ';

  @override
  String dustAdOffer(int dust) {
    return 'اعلان وګورئ +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'تاسو د ستورو دوړې ترلاسه کړې: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'انعام دوه چنده شو: د ستورو دوړې +$dust.';
  }

  @override
  String get adUnavailable =>
      'اوس اعلان نشي پورته کېدای. لږ وروسته بیا هڅه وکړئ.';

  @override
  String get privacyOptions => 'د محرمیت انتخابونه';

  @override
  String get notEnoughDust =>
      'تاسو کافي د ستورو دوړې نه لرئ. د نورو لپاره پړاوونه حل کړئ.';

  @override
  String get noMistakes => 'تېروتنه نشته، ستاسو تخته په سمه لار ده.';

  @override
  String get alreadyChecked =>
      'تاسو دا تخته مخکې کتلې ده. لومړی نوی حرکت وکړئ.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'د ستورو دوړې: $dust · لارښوونه: $hintTokens · بېرته: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'لارښوونه +$hints، بېرته +$undos';
  }

  @override
  String get settings => 'امستنې';

  @override
  String get sfxVolume => 'غږیز اغېزې';

  @override
  String get darkTheme => 'تیاره بڼه';

  @override
  String get vibration => 'لړزه';

  @override
  String get language => 'ژبه';

  @override
  String get languageSoon => 'ډېر ژر';

  @override
  String get backToMenu => 'اصلي مینو ته ستنېدل';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · نسخه $version';
  }

  @override
  String get tutorial => 'زده کړه';

  @override
  String get openTutorial => 'زده کړه پرانیزئ';

  @override
  String get skip => 'تېرول';

  @override
  String get start => 'پیل';

  @override
  String get tutorialWrong => 'لا نه، یو ځل بیا ټک کړئ.';

  @override
  String get tutorialWell => 'شاباس!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ټک کړئ او کېږدئ',
      'pair': 'تر ټولو ډېر دوه سره',
      'lineFull': 'نیم ستوري، نیمې سپوږمۍ',
      'constraint': 'د = او × نښې',
      'other': 'تاسو چمتو یاست!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'په خانه هر ټک هغه بدلوي: تشه ← ستوری ← سپوږمۍ. په ځلېدونکې خانه کې یو ستوری کېږدئ.',
      'pair': 'په یو قطار یا ستن کې درې ورته نښې یو بل ته نږدې نشي کېدای. که ودرېدئ، لارښوونه مرسته کوي: لاندې د لارښوونې تڼۍ کېکاږئ.',
      'lineFull': 'په هر قطار او ستن کې 3 ستوري او 3 سپوږمۍ وي. په دې قطار کې په تېروتنه څلورمه سپوږمۍ ایښودل شوې. بېرته ستاسو وروستی حرکت بېرته اخلي: د بېرته تڼۍ کېکاږئ.',
      'constraint': 'هغه خانې چې په = سره تړلې دي ورته وي، او چې په × سره تړلې دي توپیر لري. ستاسو په وروستیو دوو حرکتونو کې تېروتنه ده. «بې تېروتنې» تخته هغې شېبې ته ګرځوي چې وروستی ځل بشپړه سمه وه: د «بې تېروتنې» تڼۍ کېکاږئ.',
      'other': 'هره معما یوازې په منطق، پرته له اټکله حل کېږي. لارښوونه، بېرته او «بې تېروتنې» په هر پړاو کې ستاسو سره دي. خوند واخلئ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'لارښوونه بل حرکت او د هغه لامل ښيي: د دوو نښه شویو سپوږمیو تر څنګ درېیمه سپوږمۍ نشي راتلای. په ځلېدونکې خانه کې یو ستوری کېږدئ.',
      'lineFull': 'سپوږمۍ بېرته واخیستل شوه. په دې قطار کې مخکې 3 سپوږمۍ دي؛ وروستۍ خانه کې څه راځي؟',
      'constraint': 'غلط حرکتونه بېرته واخیستل شول. څنګ ته خانه سپوږمۍ ده او ترمنځ یې = دی؛ ځلېدونکې خانه کې څه راځي؟',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'مرستندویان او انعامونه';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'په هر پړاو کې وړیا: لارښوونه $hints، بېرته $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'هر $every پړاوه، لومړنی حل تاسو ته لارښوونه +$hints او بېرته +$undos درکوي.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'کله چې وړیا کارونې او ټوکنونه خلاص شي، مرستندویان په د ستورو دوړو اخیستل کېږي: لارښوونه $hint، بېرته $undo، بې تېروتنې $rewind. تاسو یې د هټۍ د مرستندویانو برخې څخه مخکې هم پېرلی شئ.';
  }

  @override
  String get helperRuleCheck =>
      '«بې تېروتنې» یوه تخته دوه ځله نه ګوري؛ د بیا کارولو مخکې نوی حرکت وکړئ.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'د نوي پړاو لومړنی حل د ستورو دوړې درکوي: $reward، او پرته له لارښوونې +$bonus نور. د ننګونې پړاوونو انعام $multiplier چنده دی.';
  }

  @override
  String get statsTitle => 'شمېرنې';

  @override
  String get statSolved => 'حل شوي';

  @override
  String get statBest => 'غوره وخت';

  @override
  String get statAverage => 'منځنی';

  @override
  String get statNoHints => 'پرته له لارښوونې حل شوي';

  @override
  String get statLevel => 'اوسنی پړاو';

  @override
  String get statTotal => 'ټول وخت';

  @override
  String get statHintsUsed => 'کارول شوې لارښوونې';

  @override
  String get statFewestMoves => 'لږ حرکتونه';

  @override
  String get statAverageMoves => 'منځني حرکتونه';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (پړاو $level)';
  }

  @override
  String get newRecord => 'نوی ریکارډ!';

  @override
  String get record => 'ریکارډ';

  @override
  String get statsEmpty =>
      'لا هېڅ پړاو نه دی حل شوی. کله چې لومړی پړاو بشپړ کړئ، ستاسو شمېرنې به دلته ښکاره شي.';

  @override
  String get rule1 =>
      'په هره خانه کې یو ستوری یا یوه سپوږمۍ کېږدئ. هر ټک هغه بدلوي: تشه ← ستوری ← سپوږمۍ ← تشه.';

  @override
  String get rule2 =>
      'په یو قطار یا ستن کې تر ټولو ډېر دوه ورته نښې یو بل ته نږدې کېدای شي.';

  @override
  String get rule3 => 'په هر قطار او ستن کې 3 ستوري او 3 سپوږمۍ وي.';

  @override
  String get rule4 =>
      'هغه خانې چې په = سره تړلې دي باید ورته وي، او چې په × سره تړلې دي باید توپیر ولري.';

  @override
  String get rule5 =>
      'هره معما یوازې په منطق، پرته له اټکله حل کېدای شي. که ودرېدئ، لارښوونه بل حرکت او د هغه لامل ښيي.';

  @override
  String get hintThreeInARow =>
      'درې ورته نښې یو بل ته نږدې نشي کېدای. له نښه شویو خانو یوه بدله کړئ.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'قطار',
      'other': 'ستن',
    });
    return 'په هر قطار او ستن کې باید 3 ستوري او 3 سپوږمۍ وي. په نښه شوي $_temp0 کې دا نښه ډېره ده.';
  }

  @override
  String get hintSameBroken =>
      'هغه خانې چې په = سره تړلې دي باید یوه نښه ولري.';

  @override
  String get hintDifferentBroken =>
      'هغه خانې چې په × سره تړلې دي باید بېلې نښې ولري.';

  @override
  String get hintWrongCell =>
      'نښه شوې خانه غلطه ده. لا هېڅ قاعده نه ده ماته شوې، خو په دې نښه معما نشي حل کېدای. خانه پاکه کړئ.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ستوری',
      'other': 'سپوږمۍ',
    });
    return 'نښه شوې خانه باید $_temp0 وي.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ستوري',
      'other': 'سپوږمۍ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستوری',
      'other': 'سپوږمۍ',
    });
    return 'دوه $_temp0 یو بل ته نږدې دي. درې پرله پسې نشي کېدای، نو نښه شوې خانه باید $_temp1 وي.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ستورو',
      'other': 'سپوږمیو',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ستوری',
      'other': 'سپوږمۍ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ستوری',
      'other': 'سپوږمۍ',
    });
    return 'د دوو $_temp0 ترمنځ یوازې یوه تشه خانه ده. هلته $_temp1 ایښودل درې پرله پسې جوړوي، نو نښه شوې خانه باید $_temp2 وي.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ستوری',
      'other': 'سپوږمۍ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستوری',
      'other': 'سپوږمۍ',
    });
    return '= مانا دا چې دواړه خانې ورته دي. څنګ ته خانه کې $_temp0 ده، نو نښه شوې خانه هم باید $_temp1 وي.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ستوری',
      'other': 'سپوږمۍ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستوری',
      'other': 'سپوږمۍ',
    });
    return '× مانا دا چې دواړه خانې توپیر لري. څنګ ته خانه کې $_temp0 ده، نو نښه شوې خانه باید $_temp1 وي.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'قطار',
      'other': 'ستن',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ستوري',
      'other': 'سپوږمۍ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ستوري',
      'other': 'سپوږمۍ',
    });
    return 'په دې $_temp0 کې مخکې 3 $_temp1 دي. پاتې خانې باید $_temp2 وي.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'قطار',
      'other': 'ستن',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستوری',
      'other': 'سپوږمۍ',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'قطار',
      'other': 'ستن',
    });
    return 'د دې $_temp0 د قاعدو سره سم ډکولو په هره لاره کې نښه شوې خانه $_temp1 کېږي. د $_temp2 تشې خانې او نښې یوځای وګورئ.';
  }

  @override
  String get daily => 'د ورځې معما';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'د ورځې معما · $difficulty';
  }

  @override
  String get continueDaily => 'د ورځې معما ته دوام ورکړئ';

  @override
  String todaysRanking(int rank) {
    return 'د نن درجه · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'نوې معما $time وروسته';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ساعته $minutes دقیقې';
  }

  @override
  String get difficultyEasy => 'اسانه';

  @override
  String get difficultyMedium => 'منځنۍ';

  @override
  String get difficultyHard => 'سخته';

  @override
  String get dailyLabel => 'ورځنۍ';

  @override
  String get dailyStartBody =>
      'یوازې ستاسو لومړۍ هڅه شمېرل کېږي. کله چې له معما لرې یاست، ساعت درېږي.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'په دې معما کې مرستندویان: لارښوونه ×$hints، بېرته ×$undos. بې تېروتنې نشته.';
  }

  @override
  String get dailyStart => 'پیل';

  @override
  String get dailyOfflineTitle => 'انټرنېټ نشته';

  @override
  String get dailyOfflineBody =>
      'د ورځې معما انټرنېټ ته اړتیا لري. کله چې آنلاین شوئ بیا هڅه وکړئ.';

  @override
  String get dailyNotReady =>
      'د نن معما لا چمتو نه ده. لږ وروسته بیا هڅه وکړئ.';

  @override
  String get dailyClosed =>
      'د دې ورځې معما تړل شوې. بله یې په 00:00 UTC پیلېږي.';

  @override
  String get dailyFailed => 'یوه ستونزه رامنځته شوه. لږ وروسته بیا هڅه وکړئ.';

  @override
  String get dailyHelperUsedUp => 'دا مرستندوی د نن معما لپاره خلاص شو.';

  @override
  String get profileNameTitle => 'د پروفایل نوم';

  @override
  String profileNameBody(int min, int max) {
    return 'نور دا نوم د مخکښانو په جدول کې ویني. $min تر $max توري یا شمېرې، د کلمو ترمنځ یو تش ځای.';
  }

  @override
  String get profileNameHint => 'ستاسو نوم';

  @override
  String get profileNameInvalid => 'دا نوم له قواعدو سره سم نه دی.';

  @override
  String get save => 'خوندي کړئ';

  @override
  String get dailySending => 'ستاسو پایله لېږل کېږي…';

  @override
  String get dailySendFailed =>
      'ستاسو پایله ونه لېږل شوه. کله چې آنلاین شوئ لېږل کېږي.';

  @override
  String get retry => 'بیا هڅه';

  @override
  String dailyYourRank(int rank, int players) {
    return 'ستاسو ځای: له $players څخه $rank';
  }

  @override
  String get leaderboard => 'د مخکښانو جدول';

  @override
  String get leaderboardToday => 'نن';

  @override
  String get leaderboardYesterday => 'پرون';

  @override
  String get leaderboardNote => 'ورځ په 00:00 UTC بدلېږي';

  @override
  String get leaderboardEmpty => 'تر اوسه چا حل کړې نه ده.';

  @override
  String get leaderboardNotPlayed => 'تاسو د دې ورځې معما نه ده حل کړې.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'لومړیو 3 ته جایزې: $first / $second / $third د ستورو دوړې';
  }

  @override
  String get streakTitle => 'ورځنۍ لړۍ';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ورځې',
      one: '1 ورځ',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'کنګلونې: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'هره ورځ د ورځې معما حل کړئ چې لړۍ مو اوږده شي. کنګلونه له لاسه وتلې ورځ ژغوري، خو لړۍ ته نه ورزیاتېږي. هرو $week ورځو کې +$bonus د ستورو دوړې ګټئ.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'د یوې کنګلونې لپاره نورې $solves ورځنۍ معماوې حل کړئ.';
  }

  @override
  String get streakFreezeFull =>
      'ستاسو کنګلونې بشپړې دي. کله چې یوه وکاروئ، نوې په راټولېدو پیل کوي.';

  @override
  String get prizeTitle => 'مبارک شه!';

  @override
  String prizeBody(int rank, int dust) {
    return 'تاسو د پرون په ورځنۍ معما کې #$rank ځای ونیو! +$dust د ستورو دوړې';
  }

  @override
  String get freezeName => 'د لړۍ کنګلونه';

  @override
  String freezeInfo(int max) {
    return 'کله چې یوه ورځ له لاسه ورکړئ، ستاسو ورځنۍ لړۍ ساتي. تر $max پورې یې ساتلی شئ.';
  }

  @override
  String get freezeBuy => 'پېرل';

  @override
  String freezeConfirm(int price) {
    return '1 د لړۍ کنګلونه په $price د ستورو دوړو پېرئ؟';
  }

  @override
  String get freezeBought => 'د لړۍ کنګلونه وپېرل شوه.';

  @override
  String get profileName => 'د پروفایل نوم';

  @override
  String get change => 'بدلول';

  @override
  String freezeFull(int max) {
    return 'تاسو تر $max پورې کنګلونې ساتلی شئ.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'نښلول';

  @override
  String get linkedGooglePlay => 'نښتی';

  @override
  String get linkedGooglePlayDone =>
      'ستاسو پروفایل له Google Play سره ونښلول شو. په نوي تلیفون کې یې هم ونښلوئ، نوم، لړۍ او پرمختګ به مو درسره راشي.';

  @override
  String get linkedGooglePlaySwitched =>
      'د دې Google Play حساب پروفایل ته واوښتل.';

  @override
  String get linkFailed => 'له Google Play سره ونښلول نه شو. بیا هڅه وکړئ.';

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
  String get unlinkTitle => 'Google Play بېل کړو؟';

  @override
  String get unlinkBody =>
      'ستاسو پرمختګ په دې تلیفون کې پاتې کېږي؛ وریځنۍ خوندي کول، نوم او لړۍ له Google Play حساب سره پاتې کېږي. د حساب بدلولو لپاره لومړی په Play Games اپ کې حساب بدل کړئ، بیا دلته بیا په نښلول ټک وکړئ.';

  @override
  String get unlink => 'بېلول';

  @override
  String get unlinkDone => 'Google Play بېل شو.';

  @override
  String get adFreeActive => 'بې اعلانه';

  @override
  String get redeemCode => 'کوډ کارول';

  @override
  String get redeemCodeBody =>
      'هغه کوډ ولیکئ چې درکړل شوی. هر کوډ په هر حساب یو ځل کار کوي.';

  @override
  String get redeem => 'کارول';

  @override
  String get codeInvalid => 'دا کوډ سم نه دی. توري وګورئ.';

  @override
  String get codeAlreadyUsed => 'تاسو دا کوډ مخکې کارولی دی.';

  @override
  String get codeUsedUp => 'دا کوډ بشپړ کارول شوی.';

  @override
  String get codeExpired => 'د دې کوډ موده پای ته رسېدلې.';

  @override
  String get codeOffline => 'د کوډ کارولو لپاره انټرنېټ ته اړتیا ده.';

  @override
  String get codeRedeemed => 'کوډ وکارول شو';

  @override
  String codeRewardDust(int dust) {
    return '+$dust د ستورو دوړې';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'اعلانونه لرې شول';

  @override
  String codeRewardItem(String name) {
    return 'نوی: $name';
  }

  @override
  String get codeRewardNothingNew => 'هر څه چې دا کوډ ورکوي، تاسو یې دمخه لرئ.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play ونښلوئ (امستنې) او بې اعلانه لوبه به نوي تلیفون ته هم درسره راشي.';

  @override
  String get shopDust => 'دوړې';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString د ستورو دوړې';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ډېر';
  }

  @override
  String get removeAds => 'اعلانونه لرې کړئ';

  @override
  String get removeAdsBody =>
      'د پړاوونو ترمنځ نور اعلانونه نشته. ستاسو له Google حساب سره پاتې کېږي، په نوي تلیفون کې هم.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString د ستورو دوړې ورزیاتې شوې.';
  }

  @override
  String get storePending => 'تادیه په تمه ده. څنګه چې بشپړه شي، ورزیاتېږي.';

  @override
  String get storeFailed => 'پېرود ترسره نه شو. بیا هڅه وکړئ.';

  @override
  String get storeUnavailable =>
      'پېرودونه اوس نشته. ډاډ ترلاسه کړئ چې Google Play Store نصب او تازه دی.';

  @override
  String get dailyReminder => 'ورځنۍ یادونه';

  @override
  String get reminderTitle => 'نوې ورځنۍ معما چمتو ده';

  @override
  String get reminderBody => 'د نن معما ستاسو په تمه ده.';

  @override
  String reminderBodyStreak(int count) {
    return 'خپله $count ورځنۍ لړۍ ته دوام ورکړئ!';
  }

  @override
  String get reminderAskTitle => 'سبا درته یادونه وکړو؟';

  @override
  String get reminderAskBody =>
      'کله چې بله ورځنۍ معما چمتو شي، خبرتیا درلېږلی شو. هر وخت یې په امستنو کې بندولی شئ.';

  @override
  String get reminderAskYes => 'هو، را یاده کړئ';

  @override
  String get reminderAskNo => 'اوس نه';

  @override
  String get reminderDenied =>
      'د دې اپ خبرتیاوې بندې دي. د تلیفون په امستنو کې یې اجازه ورکولی شئ.';

  @override
  String get cloudSaveTitle => 'وریځنۍ خوندي کول وموندل شول';

  @override
  String get cloudSaveBody =>
      'په دې Google Play حساب کې بل پرمختګ خوندي دی. کوم یو ساتل غواړئ؟ بل به ځای ناستی شي.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'وریځ: پړاو $level · $dust د ستورو دوړې';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'دا تلیفون: پړاو $level · $dust د ستورو دوړې';
  }

  @override
  String get cloudSaveUseCloud => 'وریځ';

  @override
  String get cloudSaveUsePhone => 'دا تلیفون';

  @override
  String cloudSaveRestored(int level) {
    return 'وریځنۍ خوندي کول پورته شول: پړاو $level.';
  }

  @override
  String get deleteAccount => 'زما حساب ړنګ کړئ';

  @override
  String get deleteAccountTitle => 'خپل حساب ړنګوئ؟';

  @override
  String get deleteAccountBody =>
      'ستاسو د پروفایل نوم، لړۍ، وریځنۍ خوندي کول او د مخکښانو جدول کرښې ړنګېږي. د پړاوونو پرمختګ او د ستورو دوړې په دې تلیفون کې پاتې کېږي. دا بېرته نه شي راګرځېدای.';

  @override
  String get deleteAccountDone => 'ستاسو حساب ړنګ شو.';

  @override
  String get delete => 'ړنګول';

  @override
  String dailyServerError(String code) {
    return 'په سرور کې یوه ستونزه رامنځته شوه ($code). لږ وروسته بیا هڅه وکړئ.';
  }
}
