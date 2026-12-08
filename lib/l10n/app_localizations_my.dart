// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get subtitle => 'ကြယ်နှင့် လတို့၏ ယုတ္တိဗေဒ ပဟေဠိ';

  @override
  String get play => 'ကစားမည်';

  @override
  String get continueGame => 'ဆက်ကစားမည်';

  @override
  String get howToPlay => 'ကစားနည်း';

  @override
  String get ok => 'အိုကေ';

  @override
  String get back => 'နောက်သို့';

  @override
  String level(int n) {
    return 'အဆင့် $n';
  }

  @override
  String playLevel(int n) {
    return 'ကစားမည် · အဆင့် $n';
  }

  @override
  String continueLevel(int n) {
    return 'ဆက်ကစားမည် · အဆင့် $n';
  }

  @override
  String get levels => 'အဆင့်များ';

  @override
  String get levelNotSolved => 'မဖြေရသေး';

  @override
  String get levelNoRecord =>
      'ဤအဆင့်တွင် မှတ်တမ်း မရှိသေးပါ။ ထပ်ဖြေပါက ဤနေရာတွင် မြင်ရပါမည်။';

  @override
  String get recordTime => 'အကောင်းဆုံးအချိန်';

  @override
  String get recordMoves => 'အနည်းဆုံးရွှေ့ကွက်';

  @override
  String get recordNoHints => 'အရိပ်အမြွက်မပါ';

  @override
  String get yes => 'ဟုတ်';

  @override
  String get no => 'မဟုတ်';

  @override
  String get cancel => 'ပယ်ဖျက်';

  @override
  String get abandonTitle => 'မပြီးသေးသော အဆင့်';

  @override
  String abandonBody(int unfinished, int next) {
    return 'အဆင့် $unfinished မပြီးသေးပါ။ ၎င်းကို ချန်ပြီး အဆင့် $next ကို ဖွင့်မလား။ မပြီးသေးသော အဆင့်၏ တိုးတက်မှု ပျောက်သွားပါမည်။';
  }

  @override
  String get challenge => 'စိန်ခေါ်မှု ✦';

  @override
  String get challengeBody =>
      'ဤအဆင့်သည် နည်းနည်းပိုစဉ်းစားရပါမည်- အတန်း သို့မဟုတ် ကော်လံ တစ်ခုလုံးကို တစ်ပြိုင်နက် ကြည့်ရနိုင်သည်။';

  @override
  String get time => 'အချိန်';

  @override
  String get moves => 'ရွှေ့ကွက်';

  @override
  String get levelLabel => 'အဆင့်';

  @override
  String get hints => 'အရိပ်အမြွက်များ';

  @override
  String get winTitle => 'ပဟေဠိ ဖြေပြီး';

  @override
  String get nextLevel => 'နောက်အဆင့်';

  @override
  String get mainMenu => 'ပင်မမီနူး';

  @override
  String get hint => 'အရိပ်အမြွက်';

  @override
  String get hintTitle => 'အရိပ်အမြွက်';

  @override
  String get hintMistakeTitle => 'အမှားတစ်ခု ရှိသည်';

  @override
  String get applyHint => 'ထားမည်';

  @override
  String get clearCell => 'ဖျက်မည်';

  @override
  String get close => 'ပိတ်မည်';

  @override
  String get undo => 'နောက်ပြန်';

  @override
  String get restart => 'အစမှပြန်';

  @override
  String get rewind => 'အမှားကင်း';

  @override
  String get dust => 'ကြယ်မှုန်';

  @override
  String get token => 'အခွင့်';

  @override
  String get free => 'အခမဲ့';

  @override
  String get shop => 'ဆိုင်';

  @override
  String get shopThemes => 'အပြင်အဆင်များ';

  @override
  String get shopStars => 'ကြယ်များ';

  @override
  String get shopMoons => 'လများ';

  @override
  String get shopColors => 'အရောင်များ';

  @override
  String get helpers => 'အကူအညီများ';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'အရိပ်အမြွက်',
      'undo': 'နောက်ပြန်',
      'other': 'အမှားကင်း',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'နောက်တစ်ဆင့်နှင့် အကြောင်းရင်းကို ပြသည်။ ကွက်တွင် အမှားရှိပါက ၎င်းကို အရင်ပြသည်။',
      'undo': 'သင်၏ နောက်ဆုံးရွှေ့ကွက်ကို နောက်ပြန်သည်။',
      'other': 'ကွက်ကို နောက်ဆုံး လုံးဝမှန်ခဲ့သော အခြေအနေသို့ ပြန်ပို့ပြီး နောက်ပိုင်းရွှေ့ကွက်များကို နောက်ပြန်သည်။',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'သင့်တွင်- $n';
  }

  @override
  String get all => 'အားလုံး';

  @override
  String get confirmPurchase => 'ဝယ်ယူမှု';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'ဝယ်မည် · $name ×$count · မှုန်- $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$name ×$count ကို ကြယ်မှုန် $price ဖြင့် ဝယ်မလား။';
  }

  @override
  String helpersBought(int count, String name) {
    return 'ထည့်ပြီး- $name ×$count။';
  }

  @override
  String get colorFor => 'အရောင်-';

  @override
  String get forStars => 'ကြယ်များ';

  @override
  String get forMoons => 'လများ';

  @override
  String get usedOnStars => 'ကြယ်များတွင်';

  @override
  String get usedOnMoons => 'လများတွင်';

  @override
  String usedOn(String where) {
    return '$where အသုံးပြုနေသည်';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'လများ',
      'other': 'ကြယ်များ',
    });
    return 'ဤအရောင်ကို $_temp0တွင် အသုံးပြုနေသည်။ ကြယ်နှင့် လ တစ်ရောင်တည်း မဖြစ်ရပါ။';
  }

  @override
  String get inventory => 'ပစ္စည်းစာရင်း';

  @override
  String get inUse => 'အသုံးပြုနေသည်';

  @override
  String get owned => 'သင့်ပိုင်';

  @override
  String get use => 'အသုံးပြုမည်';

  @override
  String buyFor(int price) {
    return 'ဝယ်မည် · ကြယ်မှုန်- $price';
  }

  @override
  String get bought => 'ဝယ်ပြီး အသုံးပြုနေသည်။';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'ပုံစံ- $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'ညဉ့်',
      'sunset': 'နေဝင်ချိန်',
      'ocean': 'သမုဒ္ဒရာ',
      'forest': 'တော',
      'lavender': 'လာဗင်ဒါ',
      'aurora': 'မြောက်ဘက်အလင်း',
      'desert': 'သဲကန္တာရ',
      'glacier': 'ရေခဲမြစ်',
      'nebula': 'နဂါးငွေ့တန်း',
      'coral': 'သန္တာကျောက်တန်း',
      'midnight': 'သန်းခေါင်',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'နေ',
      'nova': 'တဖျပ်ဖျပ်',
      'polar': 'ဓူဝံကြယ်',
      'vega': 'ဗီဂါ',
      'halo': 'အလင်းဝန်း',
      'aurora': 'အရုဏ်',
      'comet': 'ကြယ်တံခွန်',
      'zenith': 'ထိပ်ဆုံး',
      'ember': 'မီးကျီး',
      'astra': 'အက်စထရာ',
      'lyra': 'စောင်း',
      'sirius': 'ဆီးရီးယပ်',
      'dawn': 'မိုးသောက်',
      'pulse': 'သွေးခုန်',
      'prism': 'ပရစ်ဇမ်',
      'cosmos': 'စကြဝဠာ',
      'flare': 'မီးလျှံ',
      'arctic': 'ဆီးနှင်း',
      'lotus': 'ကြာ',
      'ion': 'အိုင်းယွန်း',
      'crown': 'သရဖူ',
      'echo': 'ပဲ့တင်သံ',
      'orbit': 'ပတ်လမ်း',
      'radiant': 'တောက်ပ',
      'solstice': 'နေဝင်ရိုး',
      'mirage': 'တံလျှပ်',
      'nebula': 'နက်ဗျူလာ',
      'photon': 'ဖိုတွန်',
      'celeste': 'ကောင်းကင်',
      'equinox': 'နေ့ညမျှ',
      'lumen': 'အလင်း',
      'quasar': 'ကွာဆာ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'လခြမ်း',
      'dusk': 'ညနေစောင်း',
      'eclipse': 'လကြတ်',
      'tide': 'ဒီရေ',
      'selene': 'လပြည့်',
      'noctis': 'အမှောင်',
      'crescent': 'ချိုင့်',
      'velvet': 'ကတ္တီပါ',
      'indigo': 'ညပြာ',
      'twilight': 'ညနေ',
      'dream': 'အိပ်မက်',
      'misty': 'မြူ',
      'opal': 'အိုပယ်',
      'bluehour': 'အပြာနာရီ',
      'iris': 'အိုင်းရစ်',
      'astral': 'ကြယ်စုံည',
      'rosemoon': 'နှင်းဆီလ',
      'coral': 'သန္တာ',
      'blush': 'ပါးနီ',
      'amethyst': 'ကျောက်ခရမ်း',
      'lavender': 'စကျင်ကျောက်',
      'marine': 'ပင်လယ်',
      'lagoon': 'ပင်လယ်အော်',
      'mint': 'လေညှင်း',
      'jade': 'ကျောက်စိမ်း',
      'pearl': 'ပုလဲ',
      'frost': 'နှင်းခဲ',
      'silver': 'ငွေ',
      'cloud': 'ဝါဂွမ်း',
      'moonstone': 'လကျောက်',
      'horizon': 'မိုးကုတ်စက်ဝိုင်း',
      'aether': 'အီသာ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'ရွှေ',
      'cb692f6': 'ခရမ်း',
      'cfde047': 'သံပရာ',
      'cfbbf24': 'နေကြာ',
      'cf59e0b': 'ပယင်း',
      'cd97706': 'ပျားရည်',
      'cfdba74': 'မက်မွန်',
      'cfb923c': 'လိမ္မော်သီး',
      'cf97316': 'လိမ္မော်',
      'cff8a5b': 'ဆော်လမွန်',
      'cfb7185': 'နှင်းဆီ',
      'cfda4af': 'ပန်းနုရောင်',
      'cf472b6': 'ပန်းရောင်',
      'cf0abfc': 'သစ်ခွ',
      'ce879f9': 'ဖူးရှား',
      'cd8b4fe': 'လိုင်လက်',
      'cc084fc': 'ကျောက်ခရမ်းရောင်',
      'ca78bfa': 'ခရမ်းနု',
      'c8b5cf6': 'စပျစ်',
      'ca5b4fc': 'တိမ်',
      'c818cf8': 'ကန်တော့ပန်း',
      'c7c83fd': 'အိုင်းရစ်',
      'c6366f1': 'မဲနယ်',
      'c93c5fd': 'ရေခဲပြာ',
      'c60a5fa': 'မိုးပြာ',
      'c38bdf8': 'ပင်လယ်ပြာ',
      'c0ea5e9': 'နီလာ',
      'c67e8f9': 'အကွာမရင်း',
      'c22d3ee': 'စိမ်းပြာ',
      'c5eead4': 'ရေစိမ်း',
      'c2dd4bf': 'ရေအိုင်',
      'c14b8a6': 'ပြာစိမ်း',
      'c6ee7b7': 'ပူစီနံ',
      'c86efac': 'အညှောက်',
      'ca3e635': 'သံပုရာစိမ်း',
      'cbef264': 'ပစ္စတာချီယို',
      'cd9f99d': 'လက်ဖက်စိမ်း',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => 'ကြယ်မှုန် ၂ ဆ · ကြော်ငြာကြည့်မည်';

  @override
  String dustAdOffer(int dust) {
    return 'ကြော်ငြာကြည့်မည် +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'ကြယ်မှုန် ရရှိသည်- +$dust။';
  }

  @override
  String rewardDoubled(int dust) {
    return 'ဆုလာဘ် နှစ်ဆ- ကြယ်မှုန် +$dust။';
  }

  @override
  String get adUnavailable =>
      'ယခု ကြော်ငြာ မဖွင့်နိုင်ပါ။ ခဏနေမှ ထပ်ကြိုးစားပါ။';

  @override
  String get privacyOptions => 'ကိုယ်ရေးကိုယ်တာ ရွေးချယ်မှုများ';

  @override
  String get notEnoughDust => 'ကြယ်မှုန် မလုံလောက်ပါ။ ပိုရရန် အဆင့်များ ဖြေပါ။';

  @override
  String get noMistakes => 'အမှားမရှိ၊ သင့်ကွက် လမ်းမှန်ပေါ်တွင် ရှိသည်။';

  @override
  String get alreadyChecked =>
      'ဤကွက်ကို စစ်ဆေးပြီးပါပြီ။ ရွှေ့ကွက်အသစ် အရင်ရွှေ့ပါ။';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'ကြယ်မှုန်- $dust · အရိပ်အမြွက်- $hintTokens · နောက်ပြန်- $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'အရိပ်အမြွက် +$hints၊ နောက်ပြန် +$undos';
  }

  @override
  String get settings => 'ဆက်တင်များ';

  @override
  String get sfxVolume => 'အသံပြယုဂ်များ';

  @override
  String get darkTheme => 'အမှောင်အပြင်အဆင်';

  @override
  String get vibration => 'တုန်ခါမှု';

  @override
  String get language => 'ဘာသာစကား';

  @override
  String get languageSoon => 'မကြာမီ';

  @override
  String get backToMenu => 'ပင်မမီနူးသို့';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · ဗားရှင်း $version';
  }

  @override
  String get tutorial => 'သင်ခန်းစာ';

  @override
  String get openTutorial => 'သင်ခန်းစာ ဖွင့်မည်';

  @override
  String get skip => 'ကျော်မည်';

  @override
  String get start => 'စမည်';

  @override
  String get tutorialWrong => 'မဟုတ်သေးပါ၊ နောက်တစ်ကြိမ် နှိပ်ပါ။';

  @override
  String get tutorialWell => 'တော်လိုက်တာ!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'နှိပ်၍ ထားပါ',
      'pair': 'ဘေးချင်း အများဆုံး နှစ်ခု',
      'lineFull': 'ကြယ်တစ်ဝက်၊ လတစ်ဝက်',
      'constraint': '= နှင့် × သင်္ကေတများ',
      'other': 'အသင့်ဖြစ်ပြီ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'အကွက်ကို နှိပ်တိုင်း ပြောင်းသည်- ဗလာ → ကြယ် → လ။ လင်းနေသော အကွက်တွင် ကြယ်တစ်လုံး ထားပါ။',
      'pair': 'အတန်း သို့မဟုတ် ကော်လံတွင် တူညီသော သင်္ကေတ သုံးခု ဘေးချင်းကပ် မရှိရပါ။ ပိတ်မိပါက အရိပ်အမြွက် ကူညီမည်- အောက်ရှိ အရိပ်အမြွက် ခလုတ်ကို နှိပ်ပါ။',
      'lineFull': 'အတန်းနှင့် ကော်လံတိုင်းတွင် ကြယ် ၃ လုံးနှင့် လ ၃ စင်း ရှိသည်။ ဤအတန်းတွင် လ စတုတ္ထ တစ်စင်းကို မှားထားသည်။ နောက်ပြန်သည် သင်၏ နောက်ဆုံးရွှေ့ကွက်ကို နောက်ပြန်သည်- နောက်ပြန် ခလုတ်ကို နှိပ်ပါ။',
      'constraint': '= ဖြင့် ဆက်ထားသော အကွက်များ တူပြီး × ဖြင့် ဆက်ထားသည်များ မတူပါ။ သင်၏ နောက်ဆုံးရွှေ့ကွက် နှစ်ခုတွင် အမှားရှိသည်။ အမှားကင်းသည် ကွက်ကို နောက်ဆုံး လုံးဝမှန်ခဲ့သော အခြေအနေသို့ ပြန်ပို့သည်- အမှားကင်း ခလုတ်ကို နှိပ်ပါ။',
      'other': 'ပဟေဠိတိုင်းကို ခန့်မှန်းစရာမလိုဘဲ ယုတ္တိဖြင့်သာ ဖြေနိုင်သည်။ အရိပ်အမြွက်၊ နောက်ပြန်နှင့် အမှားကင်းတို့ အဆင့်တိုင်းတွင် သင်နှင့်အတူ ရှိသည်။ ပျော်ရွှင်ပါစေ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'အရိပ်အမြွက်သည် နောက်တစ်ဆင့်နှင့် အကြောင်းရင်းကို ပြသည်- မှတ်ထားသော လ နှစ်စင်းဘေးတွင် တတိယ လ မထားနိုင်ပါ။ လင်းနေသော အကွက်တွင် ကြယ်တစ်လုံး ထားပါ။',
      'lineFull': 'လကို နောက်ပြန်ပြီး။ ဤအတန်းတွင် လ ၃ စင်း ရှိပြီး၊ နောက်ဆုံးအကွက်တွင် ဘာဖြစ်ရမလဲ။',
      'constraint': 'မှားသော ရွှေ့ကွက်များကို နောက်ပြန်ပြီး။ ဘေးအကွက်သည် လ ဖြစ်ပြီး ကြားတွင် = ရှိသည်၊ လင်းနေသော အကွက်တွင် ဘာဖြစ်ရမလဲ။',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'အကူအညီနှင့် ဆုလာဘ်များ';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'အဆင့်တိုင်းတွင် အခမဲ့- အရိပ်အမြွက် $hints၊ နောက်ပြန် $undos။';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'အဆင့် $every ခုတိုင်း ပထမအကြိမ် ဖြေလျှင် အရိပ်အမြွက် +$hints နှင့် နောက်ပြန် +$undos ရသည်။';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'အခမဲ့သုံးခွင့်နှင့် အခွင့်များ ကုန်လျှင် အကူအညီများအတွက် ကြယ်မှုန် ကုန်ကျသည်- အရိပ်အမြွက် $hint၊ နောက်ပြန် $undo၊ အမှားကင်း $rewind။ ဆိုင်ရှိ အကူအညီများ တဘ်တွင် ကြိုတင်ဝယ်နိုင်သည်။';
  }

  @override
  String get helperRuleCheck =>
      'အမှားကင်းသည် တူညီသော ကွက်ကို နှစ်ကြိမ် မစစ်ပါ၊ ထပ်သုံးမီ ရွှေ့ကွက်အသစ် ရွှေ့ပါ။';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'အဆင့်အသစ်ကို ပထမအကြိမ် ဖြေလျှင် ကြယ်မှုန်- $reward၊ အရိပ်အမြွက်မသုံးလျှင် +$bonus ထပ်ရသည်။ စိန်ခေါ်မှုအဆင့်များတွင် ဆုလာဘ် $multiplier ဆ။';
  }

  @override
  String get statsTitle => 'စာရင်းအင်း';

  @override
  String get statSolved => 'ဖြေပြီး';

  @override
  String get statBest => 'အကောင်းဆုံးအချိန်';

  @override
  String get statAverage => 'ပျမ်းမျှ';

  @override
  String get statNoHints => 'အရိပ်အမြွက်မပါ ဖြေပြီး';

  @override
  String get statLevel => 'လက်ရှိအဆင့်';

  @override
  String get statTotal => 'စုစုပေါင်းအချိန်';

  @override
  String get statHintsUsed => 'သုံးခဲ့သော အရိပ်အမြွက်';

  @override
  String get statFewestMoves => 'အနည်းဆုံးရွှေ့ကွက်';

  @override
  String get statAverageMoves => 'ပျမ်းမျှရွှေ့ကွက်';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'မှတ်တမ်းသစ်!';

  @override
  String get record => 'မှတ်တမ်း';

  @override
  String get statsEmpty =>
      'ဖြေပြီးသော အဆင့် မရှိသေးပါ။ ပထမအဆင့်ပြီးနောက် စာရင်းအင်း ဤနေရာတွင် ပေါ်လာမည်။';

  @override
  String get rule1 =>
      'အကွက်တိုင်းတွင် ကြယ် သို့မဟုတ် လ ထားပါ။ နှိပ်တိုင်း ပြောင်းသည်- ဗလာ → ကြယ် → လ → ဗလာ။';

  @override
  String get rule2 =>
      'အတန်း သို့မဟုတ် ကော်လံတွင် တူညီသော သင်္ကေတ အများဆုံး နှစ်ခုသာ ဘေးချင်းကပ်နိုင်သည်။';

  @override
  String get rule3 =>
      'အတန်းနှင့် ကော်လံတိုင်းတွင် ကြယ် ၃ လုံးနှင့် လ ၃ စင်း ရှိသည်။';

  @override
  String get rule4 =>
      '= ဖြင့် ဆက်ထားသော အကွက်များ တူရမည်၊ × ဖြင့် ဆက်ထားသည်များ မတူရ။';

  @override
  String get rule5 =>
      'ပဟေဠိတိုင်းကို ခန့်မှန်းစရာမလိုဘဲ ယုတ္တိဖြင့်သာ ဖြေနိုင်သည်။ ပိတ်မိပါက အရိပ်အမြွက်က နောက်တစ်ဆင့်နှင့် အကြောင်းရင်းကို ပြမည်။';

  @override
  String get hintThreeInARow =>
      'တူညီသော သင်္ကေတ သုံးခု ဘေးချင်းကပ် မရှိရပါ။ မှတ်ထားသော အကွက်တစ်ခုကို ပြောင်းပါ။';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'အတန်း',
      'other': 'ကော်လံ',
    });
    return 'အတန်းနှင့် ကော်လံတိုင်းတွင် ကြယ် ၃ လုံးနှင့် လ ၃ စင်း ရှိရမည်။ မှတ်ထားသော $_temp0တွင် ဤသင်္ကေတ များလွန်းသည်။';
  }

  @override
  String get hintSameBroken =>
      '= ဖြင့် ဆက်ထားသော အကွက်များတွင် တူညီသော သင်္ကေတ ရှိရမည်။';

  @override
  String get hintDifferentBroken =>
      '× ဖြင့် ဆက်ထားသော အကွက်များတွင် မတူညီသော သင်္ကေတ ရှိရမည်။';

  @override
  String get hintWrongCell =>
      'မှတ်ထားသော အကွက် မှားနေသည်။ ယခု မည်သည့်စည်းမျဉ်းမှ မချိုးဖောက်သေးသော်လည်း ဤသင်္ကေတဖြင့် ပဟေဠိ မဖြေနိုင်ပါ။ အကွက်ကို ဖျက်ပါ။';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    return 'မှတ်ထားသော အကွက်သည် $_temp0 ဖြစ်ရမည်။';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    return '$_temp0 နှစ်ခု ဘေးချင်းကပ်နေသည်။ သုံးခု ဆက်တိုက် မဖြစ်ရ၍ မှတ်ထားသော အကွက်သည် $_temp1 ဖြစ်ရမည်။';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    return '$_temp0 နှစ်ခုကြားတွင် ဗလာအကွက် တစ်ခုသာ ရှိသည်။ ထိုနေရာတွင် $_temp1 ထားလျှင် သုံးခု ဆက်တိုက်ဖြစ်မည်၊ ထို့ကြောင့် မှတ်ထားသော အကွက်သည် $_temp2 ဖြစ်ရမည်။';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    return '= ဆိုသည်မှာ အကွက်နှစ်ခု တူသည်။ ဘေးအကွက်သည် $_temp0 ဖြစ်၍ မှတ်ထားသော အကွက်လည်း $_temp1 ဖြစ်ရမည်။';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    return '× ဆိုသည်မှာ အကွက်နှစ်ခု မတူပါ။ ဘေးအကွက်သည် $_temp0 ဖြစ်၍ မှတ်ထားသော အကွက်သည် $_temp1 ဖြစ်ရမည်။';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'အတန်း',
      'other': 'ကော်လံ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    return 'ဤ$_temp0တွင် $_temp1 ၃ ခု ရှိပြီး။ ကျန်အကွက်များသည် $_temp2 ဖြစ်ရမည်။';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'အတန်း',
      'other': 'ကော်လံ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ကြယ်',
      'other': 'လ',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'အတန်း',
      'other': 'ကော်လံ',
    });
    return 'ဤ$_temp0ကို စည်းမျဉ်းအတိုင်း ဖြည့်သည့် နည်းလမ်းတိုင်းတွင် မှတ်ထားသော အကွက်သည် $_temp1 ဖြစ်သည်။ $_temp2၏ ဗလာအကွက်နှင့် သင်္ကေတများကို အတူ စဉ်းစားပါ။';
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
