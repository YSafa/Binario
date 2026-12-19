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
  String get daily => 'لغز اليوم';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'لغز اليوم · $difficulty';
  }

  @override
  String get continueDaily => 'متابعة لغز اليوم';

  @override
  String todaysRanking(int rank) {
    return 'ترتيب اليوم · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'لغز جديد بعد $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get difficultyEasy => 'سهل';

  @override
  String get difficultyMedium => 'متوسط';

  @override
  String get difficultyHard => 'صعب';

  @override
  String get dailyLabel => 'يومي';

  @override
  String get dailyStartBody =>
      'تُحتسب محاولتك الأولى فقط. يتوقف المؤقت عندما تبتعد عن اللغز.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'المساعدات في هذا اللغز: تلميح ×$hints، تراجع ×$undos. لا يوجد بلا أخطاء.';
  }

  @override
  String get dailyStart => 'ابدأ';

  @override
  String get dailyOfflineTitle => 'لا يوجد اتصال بالإنترنت';

  @override
  String get dailyOfflineBody =>
      'يحتاج لغز اليوم إلى اتصال بالإنترنت. حاول مجددًا عندما تتصل.';

  @override
  String get dailyNotReady => 'لغز اليوم ليس جاهزًا بعد. حاول مجددًا بعد قليل.';

  @override
  String get dailyClosed =>
      'أُغلق لغز هذا اليوم. يبدأ اللغز التالي في 00:00 UTC.';

  @override
  String get dailyFailed => 'حدث خطأ ما. حاول مجددًا بعد قليل.';

  @override
  String get dailyHelperUsedUp => 'نفد هذا المساعد في لغز اليوم.';

  @override
  String get profileNameTitle => 'اسم الملف الشخصي';

  @override
  String profileNameBody(int min, int max) {
    return 'يرى الآخرون هذا الاسم في لوحة المتصدرين. من $min إلى $max حروف أو أرقام، مع مسافة واحدة بين الكلمات.';
  }

  @override
  String get profileNameHint => 'اسمك';

  @override
  String get profileNameInvalid => 'هذا الاسم لا يطابق القواعد.';

  @override
  String get save => 'حفظ';

  @override
  String get dailySending => 'جارٍ إرسال نتيجتك…';

  @override
  String get dailySendFailed =>
      'تعذّر إرسال نتيجتك. ستُرسل عندما تتصل بالإنترنت.';

  @override
  String get retry => 'حاول مجددًا';

  @override
  String dailyYourRank(int rank, int players) {
    return 'مركزك: $rank من $players';
  }

  @override
  String get leaderboard => 'لوحة المتصدرين';

  @override
  String get leaderboardToday => 'اليوم';

  @override
  String get leaderboardYesterday => 'أمس';

  @override
  String get leaderboardNote => 'يتغير اليوم في 00:00 UTC';

  @override
  String get leaderboardEmpty => 'لم يحلّه أحد بعد.';

  @override
  String get leaderboardNotPlayed => 'لم تحلّ لغز هذا اليوم.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'جوائز المراكز الثلاثة الأولى: $first / $second / $third من غبار النجوم';
  }

  @override
  String get streakTitle => 'السلسلة اليومية';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n يوم',
      many: '$n يومًا',
      few: '$n أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'التجميدات: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'حُلّ لغز اليوم كل يوم لتطيل سلسلتك. التجميد ينقذ يومًا فائتًا لكنه لا يُضاف إلى السلسلة. كل $week أيام تكسب +$bonus من غبار النجوم.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'حُلّ $solves ألغاز يومية أخرى لتكسب تجميدًا.';
  }

  @override
  String get streakFreezeFull =>
      'تجميداتك ممتلئة. يبدأ تجميد جديد بالتجمّع عندما تستخدم واحدًا.';

  @override
  String get prizeTitle => 'تهانينا!';

  @override
  String prizeBody(int rank, int dust) {
    return 'حللت في المركز #$rank في لغز الأمس! +$dust من غبار النجوم';
  }

  @override
  String get freezeName => 'تجميد السلسلة';

  @override
  String freezeInfo(int max) {
    return 'يحافظ على سلسلتك اليومية عندما يفوتك يوم. يمكنك الاحتفاظ بـ $max كحد أقصى.';
  }

  @override
  String get freezeBuy => 'شراء';

  @override
  String freezeConfirm(int price) {
    return 'هل تشتري تجميد سلسلة واحدًا مقابل $price من غبار النجوم؟';
  }

  @override
  String get freezeBought => 'تم شراء تجميد السلسلة.';

  @override
  String get profileName => 'اسم الملف الشخصي';

  @override
  String get change => 'تغيير';

  @override
  String freezeFull(int max) {
    return 'يمكنك الاحتفاظ بـ $max تجميدات كحد أقصى.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'ربط';

  @override
  String get linkedGooglePlay => 'مرتبط';

  @override
  String get linkedGooglePlayDone =>
      'تم ربط ملفك الشخصي بـ Google Play. اربطه على هاتف جديد أيضًا وسينتقل معك اسمك وسلسلتك وتقدّمك.';

  @override
  String get linkedGooglePlaySwitched =>
      'تم التبديل إلى الملف الشخصي لحساب Google Play هذا.';

  @override
  String get linkFailed => 'تعذّر الربط بـ Google Play. حاول مجددًا.';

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
  String get unlinkTitle => 'إلغاء ربط Google Play؟';

  @override
  String get unlinkBody =>
      'يبقى تقدّمك على هذا الهاتف، ويبقى حفظك السحابي واسمك وسلسلتك مع حساب Google Play. لتبديل الحساب، غيّر الحساب في تطبيق Play Games أولًا، ثم اضغط ربط هنا مجددًا.';

  @override
  String get unlink => 'إلغاء الربط';

  @override
  String get unlinkDone => 'تم إلغاء ربط Google Play.';

  @override
  String get adFreeActive => 'بلا إعلانات';

  @override
  String get redeemCode => 'استرداد رمز';

  @override
  String get redeemCodeBody =>
      'اكتب الرمز الذي حصلت عليه. يعمل كل رمز مرة واحدة لكل حساب.';

  @override
  String get redeem => 'استرداد';

  @override
  String get codeInvalid => 'هذا الرمز غير صالح. تحقّق من الحروف.';

  @override
  String get codeAlreadyUsed => 'لقد استخدمت هذا الرمز من قبل.';

  @override
  String get codeUsedUp => 'نفدت استخدامات هذا الرمز.';

  @override
  String get codeExpired => 'انتهت صلاحية هذا الرمز.';

  @override
  String get codeOffline => 'يحتاج استرداد الرمز إلى اتصال بالإنترنت.';

  @override
  String get codeRedeemed => 'تم استرداد الرمز';

  @override
  String codeRewardDust(int dust) {
    return '+$dust من غبار النجوم';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'أُزيلت الإعلانات';

  @override
  String codeRewardItem(String name) {
    return 'جديد: $name';
  }

  @override
  String get codeRewardNothingNew => 'لديك بالفعل كل ما يمنحه هذا الرمز.';

  @override
  String get codeAdFreeLinkTip =>
      'اربط Google Play (الإعدادات) لينتقل اللعب بلا إعلانات إلى هاتفك الجديد.';

  @override
  String get shopDust => 'الغبار';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString من غبار النجوم';
  }

  @override
  String dustBonus(int percent) {
    return 'أكثر بنسبة $percent%';
  }

  @override
  String get removeAds => 'إزالة الإعلانات';

  @override
  String get removeAdsBody =>
      'لا مزيد من الإعلانات بين المستويات. يبقى مع حساب Google الخاص بك، حتى على هاتف جديد.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'أُضيف $dustString من غبار النجوم.';
  }

  @override
  String get storePending => 'الدفع قيد الانتظار. ستُضاف فور إتمامه.';

  @override
  String get storeFailed => 'لم تتم عملية الشراء. حاول مجددًا.';

  @override
  String get storeUnavailable =>
      'الشراء غير متاح حاليًا. تأكّد من تثبيت متجر Google Play وتحديثه.';

  @override
  String get dailyReminder => 'تذكير يومي';

  @override
  String get reminderTitle => 'لغز يومي جديد جاهز';

  @override
  String get reminderBody => 'لغز اليوم بانتظارك.';

  @override
  String reminderBodyStreak(int count) {
    return 'حافظ على سلسلتك المستمرة منذ $count يوم!';
  }

  @override
  String get reminderAskTitle => 'هل نذكّرك غدًا؟';

  @override
  String get reminderAskBody =>
      'يمكننا إرسال إشعار عندما يصبح لغز اليوم التالي جاهزًا. يمكنك إيقافه من الإعدادات في أي وقت.';

  @override
  String get reminderAskYes => 'نعم، ذكّرني';

  @override
  String get reminderAskNo => 'ليس الآن';

  @override
  String get reminderDenied =>
      'الإشعارات متوقفة لهذا التطبيق. يمكنك السماح بها من إعدادات الهاتف.';

  @override
  String get cloudSaveTitle => 'تم العثور على حفظ سحابي';

  @override
  String get cloudSaveBody =>
      'يحتوي حساب Google Play هذا على تقدّم محفوظ مختلف. أيّهما تريد الاحتفاظ به؟ سيُستبدل الآخر.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'السحابة: المستوى $level · $dust من غبار النجوم';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'هذا الهاتف: المستوى $level · $dust من غبار النجوم';
  }

  @override
  String get cloudSaveUseCloud => 'السحابة';

  @override
  String get cloudSaveUsePhone => 'هذا الهاتف';

  @override
  String cloudSaveRestored(int level) {
    return 'تم تحميل الحفظ السحابي: المستوى $level.';
  }

  @override
  String get deleteAccount => 'حذف حسابي';

  @override
  String get deleteAccountTitle => 'حذف حسابك؟';

  @override
  String get deleteAccountBody =>
      'سيُحذف اسم ملفك الشخصي وسلسلتك وحفظك السحابي وصفوفك في لوحة المتصدرين. يبقى تقدّمك في المستويات وغبار النجوم على هذا الهاتف. لا يمكن التراجع عن ذلك.';

  @override
  String get deleteAccountDone => 'تم حذف حسابك.';

  @override
  String get delete => 'حذف';

  @override
  String dailyServerError(String code) {
    return 'حدث خطأ ما في الخادم ($code). حاول مجددًا بعد قليل.';
  }
}
