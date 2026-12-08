// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get subtitle => 'ستاروں اور چاندوں کی منطقی پہیلی';

  @override
  String get play => 'کھیلیں';

  @override
  String get continueGame => 'جاری رکھیں';

  @override
  String get howToPlay => 'کیسے کھیلیں';

  @override
  String get ok => 'ٹھیک ہے';

  @override
  String get back => 'واپس';

  @override
  String level(int n) {
    return 'لیول $n';
  }

  @override
  String playLevel(int n) {
    return 'کھیلیں · لیول $n';
  }

  @override
  String continueLevel(int n) {
    return 'جاری رکھیں · لیول $n';
  }

  @override
  String get levels => 'لیول';

  @override
  String get levelNotSolved => 'ابھی حل نہیں ہوا';

  @override
  String get levelNoRecord =>
      'اس لیول کا ابھی کوئی ریکارڈ نہیں۔ اسے دوبارہ حل کریں، ریکارڈ یہاں نظر آئے گا۔';

  @override
  String get recordTime => 'بہترین وقت';

  @override
  String get recordMoves => 'کم ترین چالیں';

  @override
  String get recordNoHints => 'اشارے کے بغیر';

  @override
  String get yes => 'ہاں';

  @override
  String get no => 'نہیں';

  @override
  String get cancel => 'منسوخ';

  @override
  String get abandonTitle => 'ادھورا لیول';

  @override
  String abandonBody(int unfinished, int next) {
    return 'لیول $unfinished ادھورا ہے۔ اسے چھوڑ کر لیول $next کھولیں؟ ادھورے لیول کی پیش رفت مٹ جائے گی۔';
  }

  @override
  String get challenge => 'چیلنج ✦';

  @override
  String get challengeBody =>
      'اس لیول میں تھوڑا زیادہ سوچنا ہوگا: شاید آپ کو پوری قطار یا کالم ایک ساتھ دیکھنا پڑے۔';

  @override
  String get time => 'وقت';

  @override
  String get moves => 'چالیں';

  @override
  String get levelLabel => 'لیول';

  @override
  String get hints => 'اشارے';

  @override
  String get winTitle => 'پہیلی حل ہو گئی';

  @override
  String get nextLevel => 'اگلا لیول';

  @override
  String get mainMenu => 'مین مینو';

  @override
  String get hint => 'اشارہ';

  @override
  String get hintTitle => 'اشارہ';

  @override
  String get hintMistakeTitle => 'ایک غلطی ہے';

  @override
  String get applyHint => 'رکھیں';

  @override
  String get clearCell => 'مٹائیں';

  @override
  String get close => 'بند کریں';

  @override
  String get undo => 'واپس لیں';

  @override
  String get restart => 'دوبارہ';

  @override
  String get rewind => 'بے داغ';

  @override
  String get dust => 'ستاروں کی دھول';

  @override
  String get token => 'ٹوکن';

  @override
  String get free => 'مفت';

  @override
  String get shop => 'دکان';

  @override
  String get shopThemes => 'تھیمز';

  @override
  String get shopStars => 'ستارے';

  @override
  String get shopMoons => 'چاند';

  @override
  String get shopColors => 'رنگ';

  @override
  String get helpers => 'مددگار';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'اشارہ',
      'undo': 'واپس لیں',
      'other': 'بے داغ',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'اگلی چال اور اس کی وجہ دکھاتا ہے؛ بورڈ پر غلطی ہو تو پہلے وہ۔',
      'undo': 'آپ کی آخری چال واپس لیتا ہے۔',
      'other': 'بورڈ کو اس لمحے پر لوٹاتا ہے جب وہ آخری بار مکمل درست تھا اور اس کے بعد کی چالیں واپس لیتا ہے۔',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'آپ کے پاس: $n';
  }

  @override
  String get all => 'سب';

  @override
  String get confirmPurchase => 'خریداری';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'خریدیں · $count × $name · دھول: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name، $price ستاروں کی دھول میں۔ تصدیق کریں؟';
  }

  @override
  String helpersBought(int count, String name) {
    return 'شامل ہو گیا: $count × $name۔';
  }

  @override
  String get colorFor => 'رنگ برائے:';

  @override
  String get forStars => 'ستارے';

  @override
  String get forMoons => 'چاند';

  @override
  String get usedOnStars => 'ستاروں پر';

  @override
  String get usedOnMoons => 'چاندوں پر';

  @override
  String usedOn(String where) {
    return '$where استعمال میں';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'چاندوں',
      'other': 'ستاروں',
    });
    return 'یہ رنگ $_temp0 پر استعمال ہو رہا ہے۔ ستارے اور چاند ایک ہی رنگ کے نہیں ہو سکتے۔';
  }

  @override
  String get inventory => 'مجموعہ';

  @override
  String get inUse => 'استعمال میں';

  @override
  String get owned => 'آپ کا';

  @override
  String get use => 'استعمال کریں';

  @override
  String buyFor(int price) {
    return 'خریدیں · ستاروں کی دھول: $price';
  }

  @override
  String get bought => 'خرید لیا گیا اور استعمال میں ہے۔';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'ظاہری شکل: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'رات',
      'sunset': 'غروبِ آفتاب',
      'ocean': 'سمندر',
      'forest': 'جنگل',
      'lavender': 'لیونڈر',
      'aurora': 'قطبی روشنی',
      'desert': 'صحرا',
      'glacier': 'گلیشیئر',
      'nebula': 'کہکشاں',
      'coral': 'مونگے کی چٹان',
      'midnight': 'آدھی رات',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'سورج',
      'nova': 'چمک',
      'polar': 'قطبی ستارہ',
      'vega': 'نسرِ واقع',
      'halo': 'ہالہ',
      'aurora': 'صبح',
      'comet': 'دم دار ستارہ',
      'zenith': 'سمت الراس',
      'ember': 'انگارہ',
      'astra': 'آسترا',
      'lyra': 'بربط',
      'sirius': 'شعریٰ',
      'dawn': 'سحر',
      'pulse': 'دھڑکن',
      'prism': 'منشور',
      'cosmos': 'کائنات',
      'flare': 'شعلہ',
      'arctic': 'پالا',
      'lotus': 'کنول',
      'ion': 'آئن',
      'crown': 'تاج',
      'echo': 'گونج',
      'orbit': 'مدار',
      'radiant': 'تابانی',
      'solstice': 'انقلاب',
      'mirage': 'سراب',
      'nebula': 'سحابیہ',
      'photon': 'فوٹون',
      'celeste': 'آسمان',
      'equinox': 'اعتدال',
      'lumen': 'نور',
      'quasar': 'کوازار',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'ہلال',
      'dusk': 'شام کا جھٹپٹا',
      'eclipse': 'گرہن',
      'tide': 'جوار',
      'selene': 'پورا چاند',
      'noctis': 'اندھیرا',
      'crescent': 'گڑھا',
      'velvet': 'مخمل',
      'indigo': 'رات کا نیلا',
      'twilight': 'شام',
      'dream': 'خواب',
      'misty': 'دھندلا',
      'opal': 'اوپل',
      'bluehour': 'نیلا پہر',
      'iris': 'سوسن',
      'astral': 'ستاروں بھرا',
      'rosemoon': 'گلابی چاند',
      'coral': 'مونگا',
      'blush': 'سرخی',
      'amethyst': 'جمشت',
      'lavender': 'سنگِ مرمر',
      'marine': 'سمندر',
      'lagoon': 'خلیج',
      'mint': 'ہوا کا جھونکا',
      'jade': 'یشب',
      'pearl': 'موتی',
      'frost': 'کہر',
      'silver': 'چاندی',
      'cloud': 'روئی',
      'moonstone': 'سنگِ ماہ',
      'horizon': 'افق',
      'aether': 'اثیر',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'سنہرا',
      'cb692f6': 'ارغوانی',
      'cfde047': 'لیموں',
      'cfbbf24': 'سورج مکھی',
      'cf59e0b': 'کہربائی',
      'cd97706': 'شہد',
      'cfdba74': 'آڑو',
      'cfb923c': 'کینو',
      'cf97316': 'نارنجی',
      'cff8a5b': 'سالمن',
      'cfb7185': 'گلاب',
      'cfda4af': 'ہلکا گلابی',
      'cf472b6': 'گلابی',
      'cf0abfc': 'آرکڈ',
      'ce879f9': 'فوشیا',
      'cd8b4fe': 'بکائن',
      'cc084fc': 'جامنی',
      'ca78bfa': 'بنفشی',
      'c8b5cf6': 'انگوری',
      'ca5b4fc': 'بادل',
      'c818cf8': 'سدابہار',
      'c7c83fd': 'سوسنی',
      'c6366f1': 'نیل',
      'c93c5fd': 'برفیلا نیلا',
      'c60a5fa': 'آسمانی',
      'c38bdf8': 'سمندری',
      'c0ea5e9': 'نیلم',
      'c67e8f9': 'ایکوامرین',
      'c22d3ee': 'فیروزی',
      'c5eead4': 'آبی',
      'c2dd4bf': 'جھیل',
      'c14b8a6': 'سبز نیلا',
      'c6ee7b7': 'پودینہ',
      'c86efac': 'کونپل',
      'ca3e635': 'ہرا لیموں',
      'cbef264': 'پستئی',
      'cd9f99d': 'چائے سبز',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => 'ستاروں کی دھول ×2 · اشتہار دیکھیں';

  @override
  String dustAdOffer(int dust) {
    return 'اشتہار دیکھیں +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'آپ کو ستاروں کی دھول ملی: +$dust۔';
  }

  @override
  String rewardDoubled(int dust) {
    return 'انعام دوگنا: ستاروں کی دھول +$dust۔';
  }

  @override
  String get adUnavailable =>
      'ابھی اشتہار لوڈ نہیں ہو سکا۔ تھوڑی دیر بعد دوبارہ کوشش کریں۔';

  @override
  String get privacyOptions => 'رازداری کے اختیارات';

  @override
  String get notEnoughDust =>
      'آپ کے پاس کافی ستاروں کی دھول نہیں ہے۔ مزید پانے کے لیے لیول حل کریں۔';

  @override
  String get noMistakes => 'کوئی غلطی نہیں، آپ کا بورڈ درست راہ پر ہے۔';

  @override
  String get alreadyChecked =>
      'آپ یہ بورڈ پہلے ہی جانچ چکے ہیں۔ پہلے نئی چال چلیں۔';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'ستاروں کی دھول: $dust · اشارہ: $hintTokens · واپسی: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'اشارہ +$hints، واپسی +$undos';
  }

  @override
  String get settings => 'ترتیبات';

  @override
  String get sfxVolume => 'صوتی اثرات';

  @override
  String get darkTheme => 'گہری تھیم';

  @override
  String get vibration => 'وائبریشن';

  @override
  String get language => 'زبان';

  @override
  String get languageSoon => 'جلد آ رہا ہے';

  @override
  String get backToMenu => 'مین مینو پر واپس جائیں';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · ورژن $version';
  }

  @override
  String get tutorial => 'سبق';

  @override
  String get openTutorial => 'سبق کھولیں';

  @override
  String get skip => 'چھوڑیں';

  @override
  String get start => 'شروع کریں';

  @override
  String get tutorialWrong => 'ابھی نہیں، ایک بار اور ٹیپ کریں۔';

  @override
  String get tutorialWell => 'بہت خوب!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ٹیپ کر کے رکھیں',
      'pair': 'زیادہ سے زیادہ دو ساتھ',
      'lineFull': 'آدھے ستارے، آدھے چاند',
      'constraint': '= اور × کے نشان',
      'other': 'آپ تیار ہیں!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'خانے پر ہر ٹیپ اسے بدلتا ہے: خالی ← ستارہ ← چاند۔ چمکتے خانے میں ستارہ رکھیں۔',
      'pair': 'کسی قطار یا کالم میں تین ایک جیسے نشان ساتھ ساتھ نہیں ہو سکتے۔ اٹک جائیں تو اشارہ مدد کرتا ہے: نیچے اشارے کا بٹن دبائیں۔',
      'lineFull': 'ہر قطار اور کالم میں 3 ستارے اور 3 چاند ہوتے ہیں۔ اس قطار میں غلطی سے چوتھا چاند رکھ دیا گیا ہے۔ واپس لیں آپ کی آخری چال واپس لیتا ہے: واپس لیں کا بٹن دبائیں۔',
      'constraint': '= سے جڑے خانے ایک جیسے ہوتے ہیں، × سے جڑے مختلف۔ آپ کی آخری دو چالوں میں غلطی ہے۔ بے داغ بورڈ کو اس لمحے پر لوٹاتا ہے جب وہ آخری بار مکمل درست تھا: بے داغ کا بٹن دبائیں۔',
      'other': 'ہر پہیلی بغیر اندازے، صرف منطق سے حل ہوتی ہے۔ اشارہ، واپس لیں اور بے داغ ہر لیول میں آپ کے ساتھ ہیں۔ لطف اٹھائیں!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'اشارہ اگلی چال اور اس کی وجہ دکھاتا ہے: نشان زدہ دو چاندوں کے ساتھ تیسرا چاند نہیں آ سکتا۔ چمکتے خانے میں ستارہ رکھیں۔',
      'lineFull': 'چاند واپس لے لیا گیا۔ اس قطار میں پہلے سے 3 چاند ہیں؛ آخری خانے میں کیا آئے گا؟',
      'constraint': 'غلط چالیں واپس لے لی گئیں۔ ساتھ والا خانہ چاند ہے اور دونوں کے بیچ = ہے؛ چمکتے خانے میں کیا آئے گا؟',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'مددگار اور انعامات';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'ہر لیول میں مفت: اشارہ $hints، واپسی $undos۔';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'ہر $every لیول پر پہلی بار حل کرنے سے اشارہ +$hints اور واپسی +$undos ملتے ہیں۔';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'مفت استعمال اور ٹوکن ختم ہونے پر مددگار ستاروں کی دھول سے ملتے ہیں: اشارہ $hint، واپسی $undo، بے داغ $rewind۔ آپ انہیں دکان کے مددگار حصے سے پہلے بھی خرید سکتے ہیں۔';
  }

  @override
  String get helperRuleCheck =>
      'بے داغ ایک ہی بورڈ کو دو بار نہیں جانچتا؛ دوبارہ استعمال سے پہلے نئی چال چلیں۔';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'نیا لیول پہلی بار حل کرنے پر ستاروں کی دھول ملتی ہے: $reward، اور اشارے کے بغیر +$bonus مزید۔ چیلنج لیول میں انعام $multiplier گنا ہے۔';
  }

  @override
  String get statsTitle => 'اعداد و شمار';

  @override
  String get statSolved => 'حل شدہ';

  @override
  String get statBest => 'بہترین وقت';

  @override
  String get statAverage => 'اوسط';

  @override
  String get statNoHints => 'اشارے کے بغیر حل';

  @override
  String get statLevel => 'موجودہ لیول';

  @override
  String get statTotal => 'کل وقت';

  @override
  String get statHintsUsed => 'استعمال شدہ اشارے';

  @override
  String get statFewestMoves => 'کم ترین چالیں';

  @override
  String get statAverageMoves => 'اوسط چالیں';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'نیا ریکارڈ!';

  @override
  String get record => 'ریکارڈ';

  @override
  String get statsEmpty =>
      'ابھی کوئی لیول حل نہیں ہوا۔ پہلا لیول مکمل کرنے پر آپ کے اعداد و شمار یہاں نظر آئیں گے۔';

  @override
  String get rule1 =>
      'ہر خانے میں ایک ستارہ یا ایک چاند رکھیں۔ ہر ٹیپ اسے بدلتا ہے: خالی ← ستارہ ← چاند ← خالی۔';

  @override
  String get rule2 =>
      'کسی قطار یا کالم میں زیادہ سے زیادہ دو ایک جیسے نشان ساتھ ساتھ ہو سکتے ہیں۔';

  @override
  String get rule3 => 'ہر قطار اور کالم میں 3 ستارے اور 3 چاند ہوتے ہیں۔';

  @override
  String get rule4 =>
      '= سے جڑے خانے ایک جیسے اور × سے جڑے خانے مختلف ہونے چاہییں۔';

  @override
  String get rule5 =>
      'ہر پہیلی بغیر اندازے، صرف منطق سے حل ہو سکتی ہے۔ اٹک جائیں تو اشارہ اگلی چال اور اس کی وجہ دکھاتا ہے۔';

  @override
  String get hintThreeInARow =>
      'تین ایک جیسے نشان ساتھ ساتھ نہیں ہو سکتے۔ نشان زدہ خانوں میں سے ایک بدلیں۔';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'قطار',
      'other': 'کالم',
    });
    return 'ہر قطار اور کالم میں 3 ستارے اور 3 چاند ہونے چاہییں۔ نشان زدہ $_temp0 میں یہ نشان زیادہ ہے۔';
  }

  @override
  String get hintSameBroken => '= سے جڑے خانوں میں ایک ہی نشان ہونا چاہیے۔';

  @override
  String get hintDifferentBroken =>
      '× سے جڑے خانوں میں مختلف نشان ہونے چاہییں۔';

  @override
  String get hintWrongCell =>
      'نشان زدہ خانہ غلط ہے۔ ابھی کوئی اصول نہیں ٹوٹا، لیکن اس نشان سے پہیلی حل نہیں ہو سکتی۔ خانہ مٹائیں۔';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ستارہ',
      'other': 'چاند',
    });
    return 'نشان زدہ خانے میں $_temp0 ہونا چاہیے۔';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ستارے',
      'other': 'چاند',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستارہ',
      'other': 'چاند',
    });
    return 'دو $_temp0 ساتھ ساتھ ہیں۔ تین لگاتار نہیں ہو سکتے، اس لیے نشان زدہ خانے میں $_temp1 ہونا چاہیے۔';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ستاروں',
      'other': 'چاندوں',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ستارہ',
      'other': 'چاند',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ستارہ',
      'other': 'چاند',
    });
    return 'دو $_temp0 کے بیچ صرف ایک خالی خانہ ہے۔ وہاں $_temp1 رکھنے سے تین لگاتار ہو جائیں گے، اس لیے نشان زدہ خانے میں $_temp2 ہونا چاہیے۔';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ستارہ',
      'other': 'چاند',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستارہ',
      'other': 'چاند',
    });
    return '= کا مطلب ہے دونوں خانے ایک جیسے ہیں۔ ساتھ والے خانے میں $_temp0 ہے، اس لیے نشان زدہ خانے میں بھی $_temp1 ہونا چاہیے۔';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ستارہ',
      'other': 'چاند',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستارہ',
      'other': 'چاند',
    });
    return '× کا مطلب ہے دونوں خانے مختلف ہیں۔ ساتھ والے خانے میں $_temp0 ہے، اس لیے نشان زدہ خانے میں $_temp1 ہونا چاہیے۔';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'قطار',
      'other': 'کالم',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ستارے',
      'other': 'چاند',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ستارے',
      'other': 'چاند',
    });
    return 'اس $_temp0 میں پہلے سے 3 $_temp1 ہیں۔ باقی خانوں میں $_temp2 ہونے چاہییں۔';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'قطار',
      'other': 'کالم',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ستارہ',
      'other': 'چاند',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'قطار',
      'other': 'کالم',
    });
    return 'اس $_temp0 کو اصولوں کے مطابق بھرنے کے ہر طریقے میں نشان زدہ خانے میں $_temp1 آتا ہے۔ $_temp2 کے خالی خانوں اور نشانات پر ایک ساتھ غور کریں۔';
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
