// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get subtitle => 'لغز منطقي من النجوم والأقمار';

  @override
  String get play => 'العب';

  @override
  String get continueGame => 'متابعة';

  @override
  String get howToPlay => 'طريقة اللعب';

  @override
  String get ok => 'حسنًا';

  @override
  String get back => 'رجوع';

  @override
  String level(int n) {
    return 'المستوى $n';
  }

  @override
  String playLevel(int n) {
    return 'العب · المستوى $n';
  }

  @override
  String continueLevel(int n) {
    return 'متابعة · المستوى $n';
  }

  @override
  String get levels => 'المستويات';

  @override
  String get levelNotSolved => 'لم يُحَل بعد';

  @override
  String get levelNoRecord =>
      'لا يوجد رقم قياسي لهذا المستوى بعد. حُلَّه مرة أخرى وسيظهر رقمك هنا.';

  @override
  String get recordTime => 'أفضل وقت';

  @override
  String get recordMoves => 'أقل حركات';

  @override
  String get recordNoHints => 'بلا تلميحات';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get cancel => 'إلغاء';

  @override
  String get abandonTitle => 'مستوى غير مكتمل';

  @override
  String abandonBody(int unfinished, int next) {
    return 'المستوى $unfinished غير مكتمل. هل تتركه وتفتح المستوى $next؟ سيُحذف تقدّمك في المستوى غير المكتمل.';
  }

  @override
  String get challenge => 'تحدٍّ ✦';

  @override
  String get challengeBody =>
      'يتطلب هذا المستوى تفكيرًا أعمق قليلًا: قد تحتاج إلى النظر في صف أو عمود كامل دفعة واحدة.';

  @override
  String get time => 'الوقت';

  @override
  String get moves => 'الحركات';

  @override
  String get levelLabel => 'المستوى';

  @override
  String get hints => 'التلميحات';

  @override
  String get winTitle => 'تم حل اللغز';

  @override
  String get nextLevel => 'المستوى التالي';

  @override
  String get mainMenu => 'القائمة الرئيسية';

  @override
  String get hint => 'تلميح';

  @override
  String get hintTitle => 'تلميح';

  @override
  String get hintMistakeTitle => 'هناك خطأ';

  @override
  String get applyHint => 'ضَع';

  @override
  String get clearCell => 'امسح';

  @override
  String get close => 'إغلاق';

  @override
  String get undo => 'تراجع';

  @override
  String get restart => 'إعادة';

  @override
  String get rewind => 'بلا أخطاء';

  @override
  String get dust => 'غبار النجوم';

  @override
  String get token => 'رصيد';

  @override
  String get free => 'مجانًا';

  @override
  String get shop => 'المتجر';

  @override
  String get shopThemes => 'السمات';

  @override
  String get shopStars => 'النجوم';

  @override
  String get shopMoons => 'الأقمار';

  @override
  String get shopColors => 'الألوان';

  @override
  String get helpers => 'المساعدات';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'تلميح',
      'undo': 'تراجع',
      'other': 'بلا أخطاء',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint':
          'يُظهر الحركة التالية وسببها؛ وإن كان على اللوحة خطأ فيُظهره أولًا.',
      'undo': 'يتراجع عن آخر حركة لك.',
      'other': 'يُعيد اللوحة إلى آخر لحظة كانت فيها صحيحة تمامًا ويتراجع عن الحركات التي بعدها.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'لديك: $n';
  }

  @override
  String get all => 'الكل';

  @override
  String get confirmPurchase => 'شراء';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'شراء · $count × $name · الغبار: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name مقابل $price من غبار النجوم. هل تؤكد؟';
  }

  @override
  String helpersBought(int count, String name) {
    return 'تمت الإضافة: $count × $name.';
  }

  @override
  String get colorFor => 'اللون لـ:';

  @override
  String get forStars => 'النجوم';

  @override
  String get forMoons => 'الأقمار';

  @override
  String get usedOnStars => 'على النجوم';

  @override
  String get usedOnMoons => 'على الأقمار';

  @override
  String usedOn(String where) {
    return 'مستخدم $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'الأقمار',
      'other': 'النجوم',
    });
    return 'هذا اللون مستخدم على $_temp0. لا يمكن أن تكون النجوم والأقمار بنفس اللون.';
  }

  @override
  String get inventory => 'المجموعة';

  @override
  String get inUse => 'قيد الاستخدام';

  @override
  String get owned => 'مملوك';

  @override
  String get use => 'استخدم';

  @override
  String buyFor(int price) {
    return 'شراء · غبار النجوم: $price';
  }

  @override
  String get bought => 'تم الشراء وهو قيد الاستخدام.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'المظهر: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'الليل',
      'sunset': 'الغروب',
      'ocean': 'المحيط',
      'forest': 'الغابة',
      'lavender': 'الخزامى',
      'aurora': 'الشفق القطبي',
      'desert': 'الصحراء',
      'glacier': 'النهر الجليدي',
      'nebula': 'المجرة',
      'coral': 'الشعاب',
      'midnight': 'منتصف الليل',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'الشمس',
      'nova': 'بريق',
      'polar': 'النجم القطبي',
      'vega': 'النسر الواقع',
      'halo': 'هالة',
      'aurora': 'الفجر',
      'comet': 'مذنّب',
      'zenith': 'السمت',
      'ember': 'جمرة',
      'astra': 'أسترا',
      'lyra': 'القيثارة',
      'sirius': 'الشِّعرى',
      'dawn': 'السَّحَر',
      'pulse': 'نبض',
      'prism': 'منشور',
      'cosmos': 'الكون',
      'flare': 'شُعلة',
      'arctic': 'صقيع',
      'lotus': 'لوتس',
      'ion': 'أيون',
      'crown': 'تاج',
      'echo': 'صدى',
      'orbit': 'مدار',
      'radiant': 'إشراق',
      'solstice': 'الانقلاب',
      'mirage': 'سراب',
      'nebula': 'سديم',
      'photon': 'فوتون',
      'celeste': 'السماء',
      'equinox': 'الاعتدال',
      'lumen': 'نور',
      'quasar': 'كوازار',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'هلال',
      'dusk': 'الغسق',
      'eclipse': 'خسوف',
      'tide': 'مدّ',
      'selene': 'بدر',
      'noctis': 'ظلام',
      'crescent': 'فوهة',
      'velvet': 'مخمل',
      'indigo': 'أزرق الليل',
      'twilight': 'المساء',
      'dream': 'حلم',
      'misty': 'ضبابي',
      'opal': 'أوبال',
      'bluehour': 'الساعة الزرقاء',
      'iris': 'سوسن',
      'astral': 'مُرصّع',
      'rosemoon': 'قمر وردي',
      'coral': 'مرجان',
      'blush': 'حُمرة',
      'amethyst': 'جمشت',
      'lavender': 'رخام',
      'marine': 'بحر',
      'lagoon': 'خليج',
      'mint': 'نسيم',
      'jade': 'يشم',
      'pearl': 'لؤلؤ',
      'frost': 'جليد',
      'silver': 'فضة',
      'cloud': 'قطن',
      'moonstone': 'حجر القمر',
      'horizon': 'الأفق',
      'aether': 'الأثير',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'ذهبي',
      'cb692f6': 'أرجواني',
      'cfde047': 'ليموني',
      'cfbbf24': 'دوّار الشمس',
      'cf59e0b': 'كهرماني',
      'cd97706': 'عسلي',
      'cfdba74': 'خوخي',
      'cfb923c': 'يوسفي',
      'cf97316': 'برتقالي',
      'cff8a5b': 'سلموني',
      'cfb7185': 'وردي',
      'cfda4af': 'وردي فاتح',
      'cf472b6': 'زهري',
      'cf0abfc': 'أوركيد',
      'ce879f9': 'فوشيا',
      'cd8b4fe': 'ليلكي',
      'cc084fc': 'جمشتي',
      'ca78bfa': 'بنفسجي',
      'c8b5cf6': 'عنبي',
      'ca5b4fc': 'غيمي',
      'c818cf8': 'عناقية',
      'c7c83fd': 'سوسني',
      'c6366f1': 'نيلي',
      'c93c5fd': 'أزرق جليدي',
      'c60a5fa': 'أزرق سماوي',
      'c38bdf8': 'بحري',
      'c0ea5e9': 'ياقوتي',
      'c67e8f9': 'زبرجدي',
      'c22d3ee': 'فيروزي',
      'c5eead4': 'مائي',
      'c2dd4bf': 'بحيرة',
      'c14b8a6': 'أزرق مخضر',
      'c6ee7b7': 'نعناعي',
      'c86efac': 'برعم',
      'ca3e635': 'ليموني أخضر',
      'cbef264': 'فستقي',
      'cd9f99d': 'أخضر الشاي',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => 'غبار النجوم ×2 · شاهد إعلانًا';

  @override
  String dustAdOffer(int dust) {
    return 'شاهد إعلانًا +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'حصلت على غبار النجوم: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'تضاعفت المكافأة: غبار النجوم +$dust.';
  }

  @override
  String get adUnavailable =>
      'تعذّر تحميل الإعلان الآن. حاول مرة أخرى بعد قليل.';

  @override
  String get privacyOptions => 'خيارات الخصوصية';

  @override
  String get notEnoughDust =>
      'ليس لديك ما يكفي من غبار النجوم. حُلَّ المستويات لتحصل على المزيد.';

  @override
  String get noMistakes => 'لا أخطاء، لوحتك على الطريق الصحيح.';

  @override
  String get alreadyChecked =>
      'لقد فحصت هذه اللوحة من قبل. قم بحركة جديدة أولًا.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'غبار النجوم: $dust · تلميح: $hintTokens · تراجع: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'تلميح +$hints، تراجع +$undos';
  }

  @override
  String get settings => 'الإعدادات';

  @override
  String get sfxVolume => 'المؤثرات الصوتية';

  @override
  String get darkTheme => 'السمة الداكنة';

  @override
  String get vibration => 'الاهتزاز';

  @override
  String get language => 'اللغة';

  @override
  String get languageSoon => 'قريبًا';

  @override
  String get backToMenu => 'العودة إلى القائمة الرئيسية';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · الإصدار $version';
  }

  @override
  String get tutorial => 'الدرس التعليمي';

  @override
  String get openTutorial => 'افتح الدرس التعليمي';

  @override
  String get skip => 'تخطَّ';

  @override
  String get start => 'ابدأ';

  @override
  String get tutorialWrong => 'ليس بعد، انقر مرة أخرى.';

  @override
  String get tutorialWell => 'أحسنت!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'انقر لتضع',
      'pair': 'اثنان معًا كحد أقصى',
      'lineFull': 'نصف نجوم ونصف أقمار',
      'constraint': 'علامتا = و ×',
      'other': 'أنت جاهز!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'كل نقرة على الخانة تغيّرها: فارغة ← نجمة ← قمر. ضع نجمة في الخانة المضيئة.',
      'pair': 'لا يمكن أن تتجاور ثلاثة رموز متماثلة في صف أو عمود. إن علقت فالتلميح يساعدك: اضغط زر التلميح في الأسفل.',
      'lineFull': 'في كل صف وعمود 3 نجوم و3 أقمار. وُضع في هذا الصف قمر رابع بالخطأ. التراجع يُلغي آخر حركة لك: اضغط زر التراجع.',
      'constraint': 'الخانات المتصلة بـ = متماثلة، والمتصلة بـ × مختلفة. في آخر حركتين لك خطأ. «بلا أخطاء» يُعيد اللوحة إلى آخر لحظة كانت فيها صحيحة تمامًا: اضغط زر «بلا أخطاء».',
      'other': 'كل لغز يُحَل بالمنطق وحده دون تخمين. التلميح والتراجع و«بلا أخطاء» معك في كل مستوى. استمتع!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'يُظهر التلميح الحركة التالية وسببها: لا يمكن وضع قمر ثالث بجانب القمرين المحدَّدين. ضع نجمة في الخانة المضيئة.',
      'lineFull': 'تم التراجع عن القمر. في هذا الصف 3 أقمار بالفعل؛ ماذا يوضع في الخانة الأخيرة؟',
      'constraint': 'تم التراجع عن الحركات الخاطئة. الخانة المجاورة قمر وبينهما =؛ ماذا يوضع في الخانة المضيئة؟',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'المساعدات والمكافآت';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'مجانًا في كل مستوى: تلميح $hints، تراجع $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'كل $every مستويات، يمنحك الحل الأول تلميح +$hints وتراجع +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'عند نفاد الاستخدامات المجانية والرصيد تُدفع المساعدات بغبار النجوم: تلميح $hint، تراجع $undo، بلا أخطاء $rewind. يمكنك أيضًا شراؤها مسبقًا من قسم المساعدات في المتجر.';
  }

  @override
  String get helperRuleCheck =>
      '«بلا أخطاء» لا يفحص اللوحة نفسها مرتين؛ قم بحركة جديدة قبل استخدامه مجددًا.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'حل مستوى جديد لأول مرة يمنحك غبار النجوم: $reward، و+$bonus إضافية بلا تلميحات. مكافأة مستويات التحدي مضاعفة ×$multiplier.';
  }

  @override
  String get statsTitle => 'الإحصاءات';

  @override
  String get statSolved => 'المحلولة';

  @override
  String get statBest => 'أفضل وقت';

  @override
  String get statAverage => 'المتوسط';

  @override
  String get statNoHints => 'محلولة بلا تلميحات';

  @override
  String get statLevel => 'المستوى الحالي';

  @override
  String get statTotal => 'الوقت الكلي';

  @override
  String get statHintsUsed => 'التلميحات المستخدمة';

  @override
  String get statFewestMoves => 'أقل حركات';

  @override
  String get statAverageMoves => 'متوسط الحركات';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (م$level)';
  }

  @override
  String get newRecord => 'رقم قياسي جديد!';

  @override
  String get record => 'رقم قياسي';

  @override
  String get statsEmpty =>
      'لم تحل أي مستوى بعد. ستظهر إحصاءاتك هنا عندما تُكمل أول مستوى.';

  @override
  String get rule1 =>
      'ضع نجمة أو قمرًا في كل خانة. كل نقرة تغيّرها: فارغة ← نجمة ← قمر ← فارغة.';

  @override
  String get rule2 => 'يمكن أن يتجاور رمزان متماثلان كحد أقصى في صف أو عمود.';

  @override
  String get rule3 => 'في كل صف وعمود 3 نجوم و3 أقمار.';

  @override
  String get rule4 =>
      'الخانات المتصلة بـ = يجب أن تكون متماثلة، والمتصلة بـ × مختلفة.';

  @override
  String get rule5 =>
      'كل لغز يمكن حله بالمنطق وحده دون تخمين. إن علقت فالتلميح يُظهر الحركة التالية وسببها.';

  @override
  String get hintThreeInARow =>
      'لا يمكن أن تتجاور ثلاثة رموز متماثلة. غيّر إحدى الخانات المحدَّدة.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'الصف',
      'other': 'العمود',
    });
    return 'يجب أن يكون في كل صف وعمود 3 نجوم و3 أقمار. في $_temp0 المحدَّد عدد زائد من هذا الرمز.';
  }

  @override
  String get hintSameBroken => 'الخانات المتصلة بـ = يجب أن تحمل الرمز نفسه.';

  @override
  String get hintDifferentBroken =>
      'الخانات المتصلة بـ × يجب أن تحمل رموزًا مختلفة.';

  @override
  String get hintWrongCell =>
      'الخانة المحدَّدة خاطئة. لم تُكسر أي قاعدة بعد، لكن لا يمكن حل اللغز بهذا الرمز. امسح الخانة.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'نجمة',
      'other': 'قمرًا',
    });
    return 'الخانة المحدَّدة يجب أن تكون $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'نجمتان',
      'other': 'قمران',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'نجمة',
      'other': 'قمرًا',
    });
    return 'هناك $_temp0 متجاوران. لا يمكن أن تتتالى ثلاثة، لذا يجب أن تكون الخانة المحدَّدة $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'نجمتين',
      'other': 'قمرين',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'نجمة',
      'other': 'قمر',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'نجمة',
      'other': 'قمرًا',
    });
    return 'بين $_temp0 خانة فارغة واحدة فقط. وضع $_temp1 فيها يجعلها ثلاثة متتالية، لذا يجب أن تكون الخانة المحدَّدة $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'نجمة',
      'other': 'قمر',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'نجمة',
      'other': 'قمرًا',
    });
    return '= تعني أن الخانتين متماثلتان. في الخانة المجاورة $_temp0، لذا يجب أن تكون الخانة المحدَّدة $_temp1 أيضًا.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'نجمة',
      'other': 'قمر',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'نجمة',
      'other': 'قمرًا',
    });
    return '× تعني أن الخانتين مختلفتان. في الخانة المجاورة $_temp0، لذا يجب أن تكون الخانة المحدَّدة $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'الصف',
      'other': 'العمود',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'نجوم',
      'other': 'أقمار',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'نجومًا',
      'other': 'أقمارًا',
    });
    return 'في هذا $_temp0 3 $_temp1 بالفعل. يجب أن تكون باقي الخانات $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'الصف',
      'other': 'العمود',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'نجمة',
      'other': 'قمرًا',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'الصف',
      'other': 'العمود',
    });
    return 'في كل طريقة لملء هذا $_temp0 وفق القواعد، تحمل الخانة المحدَّدة $_temp1. فكّر في الخانات الفارغة والعلامات في $_temp2 معًا.';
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
