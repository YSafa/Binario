// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get subtitle => 'معمای منطقی ستاره‌ها و ماه‌ها';

  @override
  String get play => 'بازی';

  @override
  String get continueGame => 'ادامه';

  @override
  String get howToPlay => 'روش بازی';

  @override
  String get ok => 'باشه';

  @override
  String get back => 'بازگشت';

  @override
  String level(int n) {
    return 'مرحله $n';
  }

  @override
  String playLevel(int n) {
    return 'بازی · مرحله $n';
  }

  @override
  String continueLevel(int n) {
    return 'ادامه · مرحله $n';
  }

  @override
  String get levels => 'مرحله‌ها';

  @override
  String get levelNotSolved => 'هنوز حل نشده';

  @override
  String get levelNoRecord =>
      'هنوز رکوردی برای این مرحله نیست. دوباره حلش کنید تا رکوردتان اینجا نمایش داده شود.';

  @override
  String get recordTime => 'بهترین زمان';

  @override
  String get recordMoves => 'کمترین حرکت';

  @override
  String get recordNoHints => 'بدون راهنما';

  @override
  String get yes => 'بله';

  @override
  String get no => 'خیر';

  @override
  String get cancel => 'لغو';

  @override
  String get abandonTitle => 'مرحلهٔ نیمه‌تمام';

  @override
  String abandonBody(int unfinished, int next) {
    return 'مرحلهٔ $unfinished نیمه‌تمام است. آن را رها کنید و مرحلهٔ $next را باز کنید؟ پیشرفت مرحلهٔ نیمه‌تمام پاک می‌شود.';
  }

  @override
  String get challenge => 'چالش ✦';

  @override
  String get challengeBody =>
      'این مرحله کمی فکر بیشتری می‌خواهد: شاید لازم باشد یک سطر یا ستون کامل را یک‌جا بررسی کنید.';

  @override
  String get time => 'زمان';

  @override
  String get moves => 'حرکت‌ها';

  @override
  String get levelLabel => 'مرحله';

  @override
  String get hints => 'راهنماها';

  @override
  String get winTitle => 'معما حل شد';

  @override
  String get nextLevel => 'مرحلهٔ بعد';

  @override
  String get mainMenu => 'منوی اصلی';

  @override
  String get hint => 'راهنما';

  @override
  String get hintTitle => 'راهنما';

  @override
  String get hintMistakeTitle => 'یک اشتباه هست';

  @override
  String get applyHint => 'بگذار';

  @override
  String get clearCell => 'پاک کن';

  @override
  String get close => 'بستن';

  @override
  String get undo => 'واگرد';

  @override
  String get restart => 'از نو';

  @override
  String get rewind => 'بی‌خطا';

  @override
  String get dust => 'غبار ستاره';

  @override
  String get token => 'سهمیه';

  @override
  String get free => 'رایگان';

  @override
  String get shop => 'فروشگاه';

  @override
  String get shopThemes => 'پوسته‌ها';

  @override
  String get shopStars => 'ستاره‌ها';

  @override
  String get shopMoons => 'ماه‌ها';

  @override
  String get shopColors => 'رنگ‌ها';

  @override
  String get helpers => 'کمک‌ها';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'راهنما',
      'undo': 'واگرد',
      'other': 'بی‌خطا',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'حرکت بعدی و دلیلش را نشان می‌دهد؛ اگر روی صفحه اشتباهی باشد، اول آن را.',
      'undo': 'آخرین حرکت شما را برمی‌گرداند.',
      'other': 'صفحه را به آخرین لحظه‌ای که کاملاً درست بود برمی‌گرداند و حرکت‌های بعد از آن را پس می‌گیرد.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'دارید: $n';
  }

  @override
  String get all => 'همه';

  @override
  String get confirmPurchase => 'خرید';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'خرید · $count × $name · غبار: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name به بهای $price غبار ستاره. تأیید می‌کنید؟';
  }

  @override
  String helpersBought(int count, String name) {
    return 'اضافه شد: $count × $name.';
  }

  @override
  String get colorFor => 'رنگ برای:';

  @override
  String get forStars => 'ستاره‌ها';

  @override
  String get forMoons => 'ماه‌ها';

  @override
  String get usedOnStars => 'روی ستاره‌ها';

  @override
  String get usedOnMoons => 'روی ماه‌ها';

  @override
  String usedOn(String where) {
    return 'در استفاده $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ماه‌ها',
      'other': 'ستاره‌ها',
    });
    return 'این رنگ روی $_temp0 استفاده شده است. ستاره‌ها و ماه‌ها نمی‌توانند هم‌رنگ باشند.';
  }

  @override
  String get inventory => 'مجموعه';

  @override
  String get inUse => 'در حال استفاده';

  @override
  String get owned => 'خریده‌شده';

  @override
  String get use => 'استفاده';

  @override
  String buyFor(int price) {
    return 'خرید · غبار ستاره: $price';
  }

  @override
  String get bought => 'خریده شد و در حال استفاده است.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'ظاهر: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'شب',
      'sunset': 'غروب',
      'ocean': 'اقیانوس',
      'forest': 'جنگل',
      'lavender': 'اسطوخودوس',
      'aurora': 'شفق قطبی',
      'desert': 'بیابان',
      'glacier': 'یخچال',
      'nebula': 'کهکشان',
      'coral': 'آبسنگ',
      'midnight': 'نیمه‌شب',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'خورشید',
      'nova': 'درخشش',
      'polar': 'ستارهٔ قطبی',
      'vega': 'نسر واقع',
      'halo': 'هاله',
      'aurora': 'سپیده',
      'comet': 'دنباله‌دار',
      'zenith': 'سرسو',
      'ember': 'اخگر',
      'astra': 'آسترا',
      'lyra': 'چنگ',
      'sirius': 'شباهنگ',
      'dawn': 'بامداد',
      'pulse': 'تپش',
      'prism': 'منشور',
      'cosmos': 'کیهان',
      'flare': 'شعله',
      'arctic': 'سرما',
      'lotus': 'نیلوفر',
      'ion': 'یون',
      'crown': 'تاج',
      'echo': 'پژواک',
      'orbit': 'مدار',
      'radiant': 'تابش',
      'solstice': 'انقلاب',
      'mirage': 'سراب',
      'nebula': 'سحابی',
      'photon': 'فوتون',
      'celeste': 'آسمان',
      'equinox': 'اعتدال',
      'lumen': 'نور',
      'quasar': 'اختروش',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'هلال',
      'dusk': 'شامگاه',
      'eclipse': 'ماه‌گرفتگی',
      'tide': 'مد',
      'selene': 'ماه کامل',
      'noctis': 'تاریکی',
      'crescent': 'دهانه',
      'velvet': 'مخمل',
      'indigo': 'آبی شب',
      'twilight': 'غروبگاه',
      'dream': 'رؤیا',
      'misty': 'مه‌آلود',
      'opal': 'اوپال',
      'bluehour': 'ساعت آبی',
      'iris': 'زنبق',
      'astral': 'پرستاره',
      'rosemoon': 'ماه صورتی',
      'coral': 'مرجان',
      'blush': 'سرخی',
      'amethyst': 'آمتیست',
      'lavender': 'مرمر',
      'marine': 'دریا',
      'lagoon': 'خلیج',
      'mint': 'نسیم',
      'jade': 'یشم',
      'pearl': 'مروارید',
      'frost': 'شبنم یخ‌زده',
      'silver': 'نقره',
      'cloud': 'پنبه',
      'moonstone': 'سنگ ماه',
      'horizon': 'افق',
      'aether': 'اثیر',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'طلایی',
      'cb692f6': 'ارغوانی',
      'cfde047': 'لیمویی',
      'cfbbf24': 'آفتابگردان',
      'cf59e0b': 'کهربایی',
      'cd97706': 'عسلی',
      'cfdba74': 'هلویی',
      'cfb923c': 'نارنگی',
      'cf97316': 'نارنجی',
      'cff8a5b': 'قزل‌آلایی',
      'cfb7185': 'گلی',
      'cfda4af': 'صورتی کم‌رنگ',
      'cf472b6': 'صورتی',
      'cf0abfc': 'ارکیده',
      'ce879f9': 'سرخابی',
      'cd8b4fe': 'یاسی',
      'cc084fc': 'آمتیستی',
      'ca78bfa': 'بنفش',
      'c8b5cf6': 'انگوری',
      'ca5b4fc': 'ابری',
      'c818cf8': 'پروانش',
      'c7c83fd': 'زنبقی',
      'c6366f1': 'نیلی',
      'c93c5fd': 'آبی یخی',
      'c60a5fa': 'آبی آسمانی',
      'c38bdf8': 'دریایی',
      'c0ea5e9': 'یاقوتی',
      'c67e8f9': 'زبرجدی',
      'c22d3ee': 'فیروزه‌ای',
      'c5eead4': 'آبگون',
      'c2dd4bf': 'مردابی',
      'c14b8a6': 'سبزآبی',
      'c6ee7b7': 'نعنایی',
      'c86efac': 'جوانه',
      'ca3e635': 'لیمو سبز',
      'cbef264': 'پسته‌ای',
      'cd9f99d': 'سبز چای',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => 'غبار ستاره ×2 · دیدن تبلیغ';

  @override
  String dustAdOffer(int dust) {
    return 'دیدن تبلیغ +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'غبار ستاره گرفتید: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'پاداش دو برابر شد: غبار ستاره +$dust.';
  }

  @override
  String get adUnavailable =>
      'الان تبلیغ بارگیری نشد. کمی بعد دوباره امتحان کنید.';

  @override
  String get privacyOptions => 'گزینه‌های حریم خصوصی';

  @override
  String get notEnoughDust =>
      'غبار ستارهٔ کافی ندارید. برای گرفتن بیشتر، مرحله‌ها را حل کنید.';

  @override
  String get noMistakes => 'اشتباهی نیست، صفحهٔ شما در مسیر درست است.';

  @override
  String get alreadyChecked =>
      'این صفحه را قبلاً بررسی کرده‌اید. اول یک حرکت تازه بزنید.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'غبار ستاره: $dust · راهنما: $hintTokens · واگرد: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'راهنما +$hints، واگرد +$undos';
  }

  @override
  String get settings => 'تنظیمات';

  @override
  String get sfxVolume => 'جلوه‌های صوتی';

  @override
  String get darkTheme => 'پوستهٔ تیره';

  @override
  String get vibration => 'لرزش';

  @override
  String get language => 'زبان';

  @override
  String get languageSoon => 'به‌زودی';

  @override
  String get backToMenu => 'بازگشت به منوی اصلی';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · نسخهٔ $version';
  }

  @override
  String get tutorial => 'آموزش';

  @override
  String get openTutorial => 'باز کردن آموزش';

  @override
  String get skip => 'رد شدن';

  @override
  String get start => 'شروع';

  @override
  String get tutorialWrong => 'هنوز نه، یک بار دیگر بزنید.';

  @override
  String get tutorialWell => 'آفرین!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'بزنید و بگذارید',
      'pair': 'حداکثر دو تا کنار هم',
      'lineFull': 'نیمی ستاره، نیمی ماه',
      'constraint': 'علامت‌های = و ×',
      'other': 'آماده‌اید!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'هر ضربه روی خانه آن را عوض می‌کند: خالی ← ستاره ← ماه. در خانهٔ روشن یک ستاره بگذارید.',
      'pair': 'سه نماد یکسان نمی‌توانند در یک سطر یا ستون کنار هم باشند. اگر گیر کردید راهنما کمک می‌کند: دکمهٔ راهنما را در پایین بزنید.',
      'lineFull': 'در هر سطر و ستون 3 ستاره و 3 ماه هست. در این سطر اشتباهاً ماه چهارم گذاشته شده. واگرد آخرین حرکت شما را برمی‌گرداند: دکمهٔ واگرد را بزنید.',
      'constraint': 'خانه‌هایی که با = وصل‌اند یکسان‌اند و آن‌هایی که با × وصل‌اند متفاوت. در دو حرکت آخر شما اشتباهی هست. «بی‌خطا» صفحه را به آخرین لحظه‌ای که کاملاً درست بود برمی‌گرداند: دکمهٔ «بی‌خطا» را بزنید.',
      'other': 'هر معما فقط با منطق و بدون حدس حل می‌شود. راهنما، واگرد و «بی‌خطا» در هر مرحله همراه شما هستند. خوش بگذرد!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'راهنما حرکت بعدی و دلیلش را نشان می‌دهد: کنار دو ماه علامت‌خورده ماه سوم نمی‌آید. در خانهٔ روشن یک ستاره بگذارید.',
      'lineFull': 'ماه برگردانده شد. این سطر از قبل 3 ماه دارد؛ در خانهٔ آخر چه می‌آید؟',
      'constraint': 'حرکت‌های اشتباه برگردانده شدند. خانهٔ کناری ماه است و بینشان = هست؛ در خانهٔ روشن چه می‌آید؟',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'کمک‌ها و پاداش‌ها';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'رایگان در هر مرحله: راهنما $hints، واگرد $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'هر $every مرحله، اولین حل به شما راهنما +$hints و واگرد +$undos می‌دهد.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'وقتی استفاده‌های رایگان و سهمیه تمام شود، کمک‌ها با غبار ستاره پرداخت می‌شوند: راهنما $hint، واگرد $undo، بی‌خطا $rewind. می‌توانید آن‌ها را از پیش هم از بخش کمک‌های فروشگاه بخرید.';
  }

  @override
  String get helperRuleCheck =>
      '«بی‌خطا» یک صفحه را دو بار بررسی نمی‌کند؛ پیش از استفادهٔ دوباره یک حرکت تازه بزنید.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'اولین حل یک مرحلهٔ تازه غبار ستاره می‌دهد: $reward، و بدون راهنما +$bonus بیشتر. پاداش مرحله‌های چالش $multiplier برابر است.';
  }

  @override
  String get statsTitle => 'آمار';

  @override
  String get statSolved => 'حل‌شده';

  @override
  String get statBest => 'بهترین زمان';

  @override
  String get statAverage => 'میانگین';

  @override
  String get statNoHints => 'حل‌شده بدون راهنما';

  @override
  String get statLevel => 'مرحلهٔ فعلی';

  @override
  String get statTotal => 'زمان کل';

  @override
  String get statHintsUsed => 'راهنماهای استفاده‌شده';

  @override
  String get statFewestMoves => 'کمترین حرکت';

  @override
  String get statAverageMoves => 'میانگین حرکت';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (م$level)';
  }

  @override
  String get newRecord => 'رکورد تازه!';

  @override
  String get record => 'رکورد';

  @override
  String get statsEmpty =>
      'هنوز هیچ مرحله‌ای حل نشده. وقتی اولین مرحله را تمام کنید، آمارتان اینجا نمایش داده می‌شود.';

  @override
  String get rule1 =>
      'در هر خانه یک ستاره یا یک ماه بگذارید. هر ضربه آن را عوض می‌کند: خالی ← ستاره ← ماه ← خالی.';

  @override
  String get rule2 =>
      'در یک سطر یا ستون حداکثر دو نماد یکسان می‌توانند کنار هم باشند.';

  @override
  String get rule3 => 'در هر سطر و ستون 3 ستاره و 3 ماه هست.';

  @override
  String get rule4 =>
      'خانه‌هایی که با = وصل‌اند باید یکسان و آن‌هایی که با × وصل‌اند باید متفاوت باشند.';

  @override
  String get rule5 =>
      'هر معما فقط با منطق و بدون حدس حل‌شدنی است. اگر گیر کردید، راهنما حرکت بعدی و دلیلش را نشان می‌دهد.';

  @override
  String get hintThreeInARow =>
      'سه نماد یکسان نمی‌توانند کنار هم باشند. یکی از خانه‌های علامت‌خورده را عوض کنید.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'سطر',
      'other': 'ستون',
    });
    return 'در هر سطر و ستون باید 3 ستاره و 3 ماه باشد. در $_temp0 علامت‌خورده این نماد زیادی است.';
  }

  @override
  String get hintSameBroken =>
      'خانه‌هایی که با = وصل‌اند باید نماد یکسان داشته باشند.';

  @override
  String get hintDifferentBroken =>
      'خانه‌هایی که با × وصل‌اند باید نمادهای متفاوت داشته باشند.';

  @override
  String get hintWrongCell =>
      'خانهٔ علامت‌خورده اشتباه است. هنوز هیچ قاعده‌ای شکسته نشده، اما معما با این نماد حل نمی‌شود. خانه را پاک کنید.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    return 'خانهٔ علامت‌خورده باید $_temp0 باشد.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    return 'دو $_temp0 کنار هم هستند. سه تا نمی‌توانند پشت سر هم باشند، پس خانهٔ علامت‌خورده باید $_temp1 باشد.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    return 'بین دو $_temp0 فقط یک خانهٔ خالی هست. گذاشتن $_temp1 در آن سه تا پشت سر هم می‌سازد، پس خانهٔ علامت‌خورده باید $_temp2 باشد.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    return '= یعنی دو خانه یکسان‌اند. خانهٔ کناری $_temp0 است، پس خانهٔ علامت‌خورده هم باید $_temp1 باشد.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    return '× یعنی دو خانه متفاوت‌اند. خانهٔ کناری $_temp0 است، پس خانهٔ علامت‌خورده باید $_temp1 باشد.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'سطر',
      'other': 'ستون',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    return 'این $_temp0 از قبل 3 $_temp1 دارد. بقیهٔ خانه‌ها باید $_temp2 باشند.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'سطر',
      'other': 'ستون',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستاره',
      'other': 'ماه',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'سطر',
      'other': 'ستون',
    });
    return 'در هر روشی که این $_temp0 را طبق قواعد پر کنید، خانهٔ علامت‌خورده $_temp1 می‌شود. خانه‌های خالی و علامت‌های $_temp2 را با هم در نظر بگیرید.';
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
