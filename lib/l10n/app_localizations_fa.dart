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
  String get daily => 'معمای روز';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'معمای روز · $difficulty';
  }

  @override
  String get continueDaily => 'ادامهٔ معمای روز';

  @override
  String todaysRanking(int rank) {
    return 'رتبهٔ امروز · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'معمای جدید تا $time دیگر';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ساعت $minutes دقیقه';
  }

  @override
  String get difficultyEasy => 'آسان';

  @override
  String get difficultyMedium => 'متوسط';

  @override
  String get difficultyHard => 'سخت';

  @override
  String get dailyLabel => 'روزانه';

  @override
  String get dailyStartBody =>
      'فقط اولین تلاش شما حساب می‌شود. وقتی از معما دور هستید، ساعت متوقف می‌شود.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'کمک‌های این معما: راهنما ×$hints، واگرد ×$undos. بی‌خطا ندارد.';
  }

  @override
  String get dailyStart => 'شروع';

  @override
  String get dailyOfflineTitle => 'اینترنت وصل نیست';

  @override
  String get dailyOfflineBody =>
      'معمای روز به اینترنت نیاز دارد. وقتی آنلاین شدید دوباره امتحان کنید.';

  @override
  String get dailyNotReady =>
      'معمای امروز هنوز آماده نیست. کمی بعد دوباره امتحان کنید.';

  @override
  String get dailyClosed =>
      'معمای این روز بسته شده است. معمای بعدی ساعت 00:00 UTC شروع می‌شود.';

  @override
  String get dailyFailed => 'مشکلی پیش آمد. کمی بعد دوباره امتحان کنید.';

  @override
  String get dailyHelperUsedUp => 'این کمک برای معمای امروز تمام شده است.';

  @override
  String get profileNameTitle => 'نام نمایه';

  @override
  String profileNameBody(int min, int max) {
    return 'دیگران این نام را در جدول برترین‌ها می‌بینند. $min تا $max حرف یا رقم، با یک فاصله بین کلمه‌ها.';
  }

  @override
  String get profileNameHint => 'نام شما';

  @override
  String get profileNameInvalid => 'این نام با قوانین جور نیست.';

  @override
  String get save => 'ذخیره';

  @override
  String get dailySending => 'در حال ارسال نتیجه…';

  @override
  String get dailySendFailed =>
      'نتیجهٔ شما ارسال نشد. وقتی آنلاین شوید ارسال می‌شود.';

  @override
  String get retry => 'دوباره امتحان کنید';

  @override
  String dailyYourRank(int rank, int players) {
    return 'جایگاه شما: $rank از $players';
  }

  @override
  String get leaderboard => 'جدول برترین‌ها';

  @override
  String get leaderboardToday => 'امروز';

  @override
  String get leaderboardYesterday => 'دیروز';

  @override
  String get leaderboardNote => 'روز ساعت 00:00 UTC عوض می‌شود';

  @override
  String get leaderboardEmpty => 'هنوز کسی آن را حل نکرده است.';

  @override
  String get leaderboardNotPlayed => 'معمای این روز را حل نکردید.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'جایزهٔ 3 نفر اول: $first / $second / $third غبار ستاره';
  }

  @override
  String get streakTitle => 'زنجیرهٔ روزانه';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n روز',
      one: '1 روز',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'انجمادها: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'هر روز معمای روز را حل کنید تا زنجیره‌تان بلندتر شود. انجماد یک روز ازدست‌رفته را نجات می‌دهد اما به زنجیره اضافه نمی‌شود. هر $week روز +$bonus غبار ستاره می‌گیرید.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return '$solves معمای روز دیگر حل کنید تا یک انجماد بگیرید.';
  }

  @override
  String get streakFreezeFull =>
      'انجمادهای شما پر است. وقتی یکی را استفاده کنید، انجماد تازه‌ای جمع می‌شود.';

  @override
  String get prizeTitle => 'تبریک!';

  @override
  String prizeBody(int rank, int dust) {
    return 'در معمای روز دیروز رتبهٔ #$rank را گرفتید! +$dust غبار ستاره';
  }

  @override
  String get freezeName => 'انجماد زنجیره';

  @override
  String freezeInfo(int max) {
    return 'وقتی روزی را از دست بدهید، زنجیرهٔ روزانه‌تان را حفظ می‌کند. حداکثر $max عدد می‌توانید داشته باشید.';
  }

  @override
  String get freezeBuy => 'خرید';

  @override
  String freezeConfirm(int price) {
    return '1 انجماد زنجیره به قیمت $price غبار ستاره می‌خرید؟';
  }

  @override
  String get freezeBought => 'انجماد زنجیره خریده شد.';

  @override
  String get profileName => 'نام نمایه';

  @override
  String get change => 'تغییر';

  @override
  String freezeFull(int max) {
    return 'حداکثر $max انجماد می‌توانید داشته باشید.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'اتصال';

  @override
  String get linkedGooglePlay => 'متصل';

  @override
  String get linkedGooglePlayDone =>
      'نمایهٔ شما به Google Play متصل شد. در گوشی جدید هم وصلش کنید تا نام، زنجیره و پیشرفتتان همراهتان بیاید.';

  @override
  String get linkedGooglePlaySwitched =>
      'به نمایهٔ این حساب Google Play رفتید.';

  @override
  String get linkFailed =>
      'اتصال به Google Play انجام نشد. دوباره امتحان کنید.';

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
  String get unlinkTitle => 'اتصال Google Play قطع شود؟';

  @override
  String get unlinkBody =>
      'پیشرفت شما روی این گوشی می‌ماند؛ ذخیرهٔ ابری، نام و زنجیره‌تان با حساب Google Play می‌ماند. برای عوض کردن حساب، اول حساب را در برنامهٔ Play Games عوض کنید، بعد اینجا دوباره روی اتصال بزنید.';

  @override
  String get unlink => 'قطع اتصال';

  @override
  String get unlinkDone => 'اتصال Google Play قطع شد.';

  @override
  String get adFreeActive => 'بدون تبلیغ';

  @override
  String get redeemCode => 'استفاده از کد';

  @override
  String get redeemCodeBody =>
      'کدی را که گرفته‌اید وارد کنید. هر کد برای هر حساب یک بار کار می‌کند.';

  @override
  String get redeem => 'استفاده';

  @override
  String get codeInvalid => 'این کد معتبر نیست. حروف را بررسی کنید.';

  @override
  String get codeAlreadyUsed => 'قبلاً از این کد استفاده کرده‌اید.';

  @override
  String get codeUsedUp => 'ظرفیت این کد تمام شده است.';

  @override
  String get codeExpired => 'این کد منقضی شده است.';

  @override
  String get codeOffline => 'استفاده از کد به اینترنت نیاز دارد.';

  @override
  String get codeRedeemed => 'کد استفاده شد';

  @override
  String codeRewardDust(int dust) {
    return '+$dust غبار ستاره';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'تبلیغ‌ها حذف شد';

  @override
  String codeRewardItem(String name) {
    return 'جدید: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'همهٔ چیزهایی که این کد می‌دهد را از قبل دارید.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play را وصل کنید (تنظیمات) تا بازی بدون تبلیغ به گوشی جدید هم بیاید.';

  @override
  String get shopDust => 'غبار';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString غبار ستاره';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% بیشتر';
  }

  @override
  String get removeAds => 'حذف تبلیغ‌ها';

  @override
  String get removeAdsBody =>
      'دیگر بین مرحله‌ها تبلیغی نیست. با حساب Google شما می‌ماند، در گوشی جدید هم.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString غبار ستاره اضافه شد.';
  }

  @override
  String get storePending =>
      'پرداخت در انتظار است. به محض انجام شدن اضافه می‌شود.';

  @override
  String get storeFailed => 'خرید انجام نشد. دوباره امتحان کنید.';

  @override
  String get storeUnavailable =>
      'خرید در حال حاضر ممکن نیست. مطمئن شوید Google Play Store نصب و به‌روز است.';

  @override
  String get dailyReminder => 'یادآور روزانه';

  @override
  String get reminderTitle => 'معمای روز جدید آماده است';

  @override
  String get reminderBody => 'معمای امروز منتظر شماست.';

  @override
  String reminderBodyStreak(int count) {
    return 'زنجیرهٔ $count روزه‌تان را ادامه دهید!';
  }

  @override
  String get reminderAskTitle => 'فردا یادتان بیندازیم؟';

  @override
  String get reminderAskBody =>
      'می‌توانیم وقتی معمای روز بعد آماده شد اعلان بفرستیم. هر وقت خواستید می‌توانید آن را در تنظیمات خاموش کنید.';

  @override
  String get reminderAskYes => 'بله، یادم بینداز';

  @override
  String get reminderAskNo => 'الان نه';

  @override
  String get reminderDenied =>
      'اعلان‌های این برنامه خاموش است. می‌توانید آن‌ها را در تنظیمات گوشی مجاز کنید.';

  @override
  String get cloudSaveTitle => 'ذخیرهٔ ابری پیدا شد';

  @override
  String get cloudSaveBody =>
      'این حساب Google Play پیشرفت دیگری ذخیره کرده است. کدام را می‌خواهید نگه دارید؟ دیگری جایگزین می‌شود.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'ابر: مرحله $level · $dust غبار ستاره';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'این گوشی: مرحله $level · $dust غبار ستاره';
  }

  @override
  String get cloudSaveUseCloud => 'ابر';

  @override
  String get cloudSaveUsePhone => 'این گوشی';

  @override
  String cloudSaveRestored(int level) {
    return 'ذخیرهٔ ابری بارگیری شد: مرحله $level.';
  }

  @override
  String get deleteAccount => 'حذف حساب من';

  @override
  String get deleteAccountTitle => 'حسابتان حذف شود؟';

  @override
  String get deleteAccountBody =>
      'نام نمایه، زنجیره، ذخیرهٔ ابری و ردیف‌های شما در جدول برترین‌ها حذف می‌شود. پیشرفت مرحله‌ها و غبار ستاره روی این گوشی می‌ماند. این کار برگشت‌پذیر نیست.';

  @override
  String get deleteAccountDone => 'حساب شما حذف شد.';

  @override
  String get delete => 'حذف';

  @override
  String dailyServerError(String code) {
    return 'مشکلی در سرور پیش آمد ($code). کمی بعد دوباره امتحان کنید.';
  }
}
