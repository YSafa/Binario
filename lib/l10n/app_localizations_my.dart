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
    return '$value (အဆင့် $level)';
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
  String get daily => 'နေ့စဉ် ပဟေဠိ';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'နေ့စဉ် ပဟေဠိ · $difficulty';
  }

  @override
  String get continueDaily => 'နေ့စဉ် ပဟေဠိ ဆက်ကစားမည်';

  @override
  String todaysRanking(int rank) {
    return 'ယနေ့ အဆင့်စဉ် · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'ပဟေဠိအသစ် $time အတွင်း';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours နာရီ $minutes မိနစ်';
  }

  @override
  String get difficultyEasy => 'လွယ်';

  @override
  String get difficultyMedium => 'အလယ်အလတ်';

  @override
  String get difficultyHard => 'ခက်';

  @override
  String get dailyLabel => 'နေ့စဉ်';

  @override
  String get dailyStartBody =>
      'ပထမအကြိမ် ကြိုးစားမှုသာ တွက်ချက်သည်။ ပဟေဠိမှ ထွက်နေချိန်တွင် နာရီ ရပ်နေမည်။';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'ဤပဟေဠိရှိ အကူအညီများ- အရိပ်အမြွက် ×$hints, နောက်ပြန် ×$undos။ အမှားကင်း မပါ။';
  }

  @override
  String get dailyStart => 'စတင်မည်';

  @override
  String get dailyOfflineTitle => 'အင်တာနက် မရှိပါ';

  @override
  String get dailyOfflineBody =>
      'နေ့စဉ် ပဟေဠိအတွက် အင်တာနက်ချိတ်ဆက်မှု လိုသည်။ အွန်လိုင်းဖြစ်လျှင် ထပ်ကြိုးစားပါ။';

  @override
  String get dailyNotReady =>
      'ယနေ့ ပဟေဠိ မအဆင်သင့်သေးပါ။ ခဏနေမှ ထပ်ကြိုးစားပါ။';

  @override
  String get dailyClosed =>
      'ဤနေ့၏ ပဟေဠိ ပိတ်သွားပြီ။ နောက်တစ်ခု 00:00 UTC တွင် စမည်။';

  @override
  String get dailyFailed => 'တစ်ခုခု မှားသွားသည်။ ခဏနေမှ ထပ်ကြိုးစားပါ။';

  @override
  String get dailyHelperUsedUp => 'ယနေ့ ပဟေဠိအတွက် ဤအကူအညီ ကုန်သွားပြီ။';

  @override
  String get profileNameTitle => 'ပရိုဖိုင်အမည်';

  @override
  String profileNameBody(int min, int max) {
    return 'အခြားသူများက ဤအမည်ကို အဆင့်ဇယားတွင် မြင်ရမည်။ စာလုံး သို့မဟုတ် ဂဏန်း $min–$max လုံး၊ စကားလုံးကြား နေရာလွတ် တစ်ခုစီ။';
  }

  @override
  String get profileNameHint => 'သင့်အမည်';

  @override
  String get profileNameInvalid => 'ဤအမည်သည် စည်းမျဉ်းနှင့် မကိုက်ညီပါ။';

  @override
  String get save => 'သိမ်းမည်';

  @override
  String get dailySending => 'သင့်ရလဒ်ကို ပို့နေသည်…';

  @override
  String get dailySendFailed =>
      'သင့်ရလဒ်ကို မပို့နိုင်ပါ။ အွန်လိုင်းဖြစ်သည်နှင့် ပို့ပေးမည်။';

  @override
  String get retry => 'ထပ်ကြိုးစားမည်';

  @override
  String dailyYourRank(int rank, int players) {
    return 'သင့်နေရာ- $players ယောက်တွင် $rank';
  }

  @override
  String get leaderboard => 'အဆင့်ဇယား';

  @override
  String get leaderboardToday => 'ယနေ့';

  @override
  String get leaderboardYesterday => 'မနေ့က';

  @override
  String get leaderboardNote => 'နေ့သည် 00:00 UTC တွင် ပြောင်းသည်';

  @override
  String get leaderboardEmpty => 'မည်သူမျှ မဖြေရသေးပါ။';

  @override
  String get leaderboardNotPlayed => 'သင် ဤနေ့၏ ပဟေဠိကို မဖြေခဲ့ပါ။';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'ထိပ်ဆုံး 3 ဦးအတွက် ဆု- ကြယ်မှုန် $first / $second / $third';
  }

  @override
  String get streakTitle => 'နေ့စဉ် ဆက်တိုက်';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ရက်',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'အေးခဲမှု- $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'ဆက်တိုက်ကို တိုးရန် နေ့တိုင်း နေ့စဉ် ပဟေဠိကို ဖြေပါ။ အေးခဲမှုသည် လွတ်သွားသောနေ့ကို ကာကွယ်ပေးသော်လည်း ဆက်တိုက်တွင် မပေါင်းပါ။ $week ရက်တိုင်း ကြယ်မှုန် +$bonus ရမည်။';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'အေးခဲမှု တစ်ခုရရန် နေ့စဉ် ပဟေဠိ $solves ခု ထပ်ဖြေပါ။';
  }

  @override
  String get streakFreezeFull =>
      'အေးခဲမှုများ ပြည့်နေပြီ။ တစ်ခုသုံးပြီးမှ အသစ် စုမည်။';

  @override
  String get prizeTitle => 'ဂုဏ်ယူပါသည်!';

  @override
  String prizeBody(int rank, int dust) {
    return 'မနေ့က နေ့စဉ် ပဟေဠိတွင် သင် #$rank ရခဲ့သည်! ကြယ်မှုန် +$dust';
  }

  @override
  String get freezeName => 'ဆက်တိုက် အေးခဲမှု';

  @override
  String freezeInfo(int max) {
    return 'တစ်ရက် လွတ်သွားလျှင် နေ့စဉ် ဆက်တိုက်ကို ထိန်းပေးသည်။ အများဆုံး $max ခု ထားနိုင်သည်။';
  }

  @override
  String get freezeBuy => 'ဝယ်မည်';

  @override
  String freezeConfirm(int price) {
    return 'ကြယ်မှုန် $price ဖြင့် ဆက်တိုက် အေးခဲမှု 1 ခု ဝယ်မလား?';
  }

  @override
  String get freezeBought => 'ဆက်တိုက် အေးခဲမှု ဝယ်ပြီးပြီ။';

  @override
  String get profileName => 'ပရိုဖိုင်အမည်';

  @override
  String get change => 'ပြောင်းမည်';

  @override
  String freezeFull(int max) {
    return 'အေးခဲမှု အများဆုံး $max ခုသာ ထားနိုင်သည်။';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'ချိတ်မည်';

  @override
  String get linkedGooglePlay => 'ချိတ်ပြီး';

  @override
  String get linkedGooglePlayDone =>
      'သင့်ပရိုဖိုင်ကို Google Play နှင့် ချိတ်ပြီးပြီ။ ဖုန်းအသစ်တွင်လည်း ချိတ်ပါက အမည်၊ ဆက်တိုက်နှင့် တိုးတက်မှု လိုက်ပါလာမည်။';

  @override
  String get linkedGooglePlaySwitched =>
      'ဤ Google Play အကောင့်၏ ပရိုဖိုင်သို့ ပြောင်းပြီးပြီ။';

  @override
  String get linkFailed => 'Google Play နှင့် မချိတ်နိုင်ပါ။ ထပ်ကြိုးစားပါ။';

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
  String get unlinkTitle => 'Google Play ချိတ်ဆက်မှု ဖြုတ်မလား?';

  @override
  String get unlinkBody =>
      'သင့်တိုးတက်မှု ဤဖုန်းတွင် ကျန်မည်။ cloud သိမ်းဆည်းမှု၊ အမည်နှင့် ဆက်တိုက်သည် Google Play အကောင့်တွင် ကျန်မည်။ အကောင့်ပြောင်းရန် Play Games အက်ပ်တွင် အကောင့်ကို အရင်ပြောင်းပြီး ဤနေရာတွင် ချိတ်မည် ကို ထပ်နှိပ်ပါ။';

  @override
  String get unlink => 'ချိတ်ဆက်မှု ဖြုတ်မည်';

  @override
  String get unlinkDone => 'Google Play ချိတ်ဆက်မှု ဖြုတ်ပြီးပြီ။';

  @override
  String get adFreeActive => 'ကြော်ငြာမဲ့';

  @override
  String get redeemCode => 'ကုဒ် သုံးမည်';

  @override
  String get redeemCodeBody =>
      'ရရှိထားသော ကုဒ်ကို ရိုက်ထည့်ပါ။ ကုဒ်တစ်ခုစီသည် အကောင့်တစ်ခုလျှင် တစ်ကြိမ်သာ အလုပ်လုပ်သည်။';

  @override
  String get redeem => 'သုံးမည်';

  @override
  String get codeInvalid => 'ဤကုဒ် မမှန်ကန်ပါ။ စာလုံးများကို စစ်ပါ။';

  @override
  String get codeAlreadyUsed => 'ဤကုဒ်ကို သုံးပြီးသားဖြစ်သည်။';

  @override
  String get codeUsedUp => 'ဤကုဒ် အသုံးပြုမှု ကုန်သွားပြီ။';

  @override
  String get codeExpired => 'ဤကုဒ် သက်တမ်းကုန်သွားပြီ။';

  @override
  String get codeOffline => 'ကုဒ်သုံးရန် အင်တာနက်ချိတ်ဆက်မှု လိုသည်။';

  @override
  String get codeRedeemed => 'ကုဒ် သုံးပြီးပြီ';

  @override
  String codeRewardDust(int dust) {
    return 'ကြယ်မှုန် +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'ကြော်ငြာများ ဖယ်ရှားပြီး';

  @override
  String codeRewardItem(String name) {
    return 'အသစ်- $name';
  }

  @override
  String get codeRewardNothingNew =>
      'ဤကုဒ်ပေးသည့်အရာအားလုံး သင့်တွင် ရှိပြီးသားဖြစ်သည်။';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play ကို ချိတ်ပါ (ဆက်တင်များ)၊ ကြော်ငြာမဲ့ ကစားမှုသည် ဖုန်းအသစ်သို့ လိုက်ပါလာမည်။';

  @override
  String get shopDust => 'မှုန်';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'ကြယ်မှုန် $dustString';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ပိုများ';
  }

  @override
  String get removeAds => 'ကြော်ငြာ ဖယ်ရှားမည်';

  @override
  String get removeAdsBody =>
      'အဆင့်များကြားတွင် ကြော်ငြာ မရှိတော့ပါ။ သင့် Google အကောင့်နှင့်အတူ ရှိနေမည်၊ ဖုန်းအသစ်တွင်လည်း။';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'ကြယ်မှုန် $dustString ထည့်ပြီးပြီ။';
  }

  @override
  String get storePending =>
      'ငွေပေးချေမှု စောင့်ဆိုင်းနေသည်။ ပြီးသည်နှင့် ထည့်ပေးမည်။';

  @override
  String get storeFailed => 'ဝယ်ယူမှု မအောင်မြင်ပါ။ ထပ်ကြိုးစားပါ။';

  @override
  String get storeUnavailable =>
      'ယခု ဝယ်ယူ၍ မရပါ။ Google Play Store ထည့်သွင်းပြီး အပ်ဒိတ်ဖြစ်နေကြောင်း စစ်ပါ။';

  @override
  String get dailyReminder => 'နေ့စဉ် သတိပေးချက်';

  @override
  String get reminderTitle => 'နေ့စဉ် ပဟေဠိအသစ် အဆင်သင့်ဖြစ်ပြီ';

  @override
  String get reminderBody => 'ယနေ့ ပဟေဠိက သင့်ကို စောင့်နေသည်။';

  @override
  String reminderBodyStreak(int count) {
    return 'သင့် $count ရက် ဆက်တိုက်ကို ဆက်ထိန်းပါ!';
  }

  @override
  String get reminderAskTitle => 'မနက်ဖြန် သတိပေးမလား?';

  @override
  String get reminderAskBody =>
      'နောက် နေ့စဉ် ပဟေဠိ အဆင်သင့်ဖြစ်လျှင် အသိပေးချက် ပို့နိုင်သည်။ ဆက်တင်များတွင် အချိန်မရွေး ပိတ်နိုင်သည်။';

  @override
  String get reminderAskYes => 'ဟုတ်ကဲ့၊ သတိပေးပါ';

  @override
  String get reminderAskNo => 'ယခု မဟုတ်';

  @override
  String get reminderDenied =>
      'ဤအက်ပ်အတွက် အသိပေးချက်များ ပိတ်ထားသည်။ ဖုန်း၏ ဆက်တင်များတွင် ခွင့်ပြုနိုင်သည်။';

  @override
  String get cloudSaveTitle => 'cloud သိမ်းဆည်းမှု တွေ့ရှိသည်';

  @override
  String get cloudSaveBody =>
      'ဤ Google Play အကောင့်တွင် အခြား တိုးတက်မှု သိမ်းထားသည်။ မည်သည့်တစ်ခုကို ထားမလဲ? ကျန်တစ်ခုကို အစားထိုးမည်။';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud- အဆင့် $level · ကြယ်မှုန် $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'ဤဖုန်း- အဆင့် $level · ကြယ်မှုန် $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'ဤဖုန်း';

  @override
  String cloudSaveRestored(int level) {
    return 'cloud သိမ်းဆည်းမှု ဖွင့်ပြီး- အဆင့် $level။';
  }

  @override
  String get deleteAccount => 'ကျွန်ုပ်၏ အကောင့် ဖျက်မည်';

  @override
  String get deleteAccountTitle => 'သင့်အကောင့်ကို ဖျက်မလား?';

  @override
  String get deleteAccountBody =>
      'သင့် ပရိုဖိုင်အမည်၊ ဆက်တိုက်၊ cloud သိမ်းဆည်းမှုနှင့် အဆင့်ဇယား အတန်းများကို ဖျက်မည်။ အဆင့် တိုးတက်မှုနှင့် ကြယ်မှုန်သည် ဤဖုန်းတွင် ကျန်မည်။ ပြန်ပြင်၍ မရပါ။';

  @override
  String get deleteAccountDone => 'သင့်အကောင့်ကို ဖျက်ပြီးပြီ။';

  @override
  String get delete => 'ဖျက်မည်';

  @override
  String dailyServerError(String code) {
    return 'ဆာဗာတွင် တစ်ခုခု မှားသွားသည် ($code)။ ခဏနေမှ ထပ်ကြိုးစားပါ။';
  }
}
