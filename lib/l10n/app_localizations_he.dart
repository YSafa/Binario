// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get subtitle => 'חידת היגיון של כוכבים וירחים';

  @override
  String get play => 'שחק';

  @override
  String get continueGame => 'המשך';

  @override
  String get howToPlay => 'איך משחקים';

  @override
  String get ok => 'אישור';

  @override
  String get back => 'חזרה';

  @override
  String level(int n) {
    return 'שלב $n';
  }

  @override
  String playLevel(int n) {
    return 'שחק · שלב $n';
  }

  @override
  String continueLevel(int n) {
    return 'המשך · שלב $n';
  }

  @override
  String get levels => 'שלבים';

  @override
  String get levelNotSolved => 'עוד לא נפתר';

  @override
  String get levelNoRecord =>
      'אין עדיין שיא לשלב הזה. פתרו אותו שוב והשיא שלכם יופיע כאן.';

  @override
  String get recordTime => 'הזמן הטוב ביותר';

  @override
  String get recordMoves => 'הכי מעט מהלכים';

  @override
  String get recordNoHints => 'בלי רמזים';

  @override
  String get yes => 'כן';

  @override
  String get no => 'לא';

  @override
  String get cancel => 'ביטול';

  @override
  String get abandonTitle => 'שלב שלא הושלם';

  @override
  String abandonBody(int unfinished, int next) {
    return 'שלב $unfinished לא הושלם. לעזוב אותו ולפתוח את שלב $next? ההתקדמות בשלב שלא הושלם תימחק.';
  }

  @override
  String get challenge => 'אתגר ✦';

  @override
  String get challengeBody =>
      'השלב הזה דורש קצת יותר מחשבה: ייתכן שתצטרכו לבחון שורה או עמודה שלמה בבת אחת.';

  @override
  String get time => 'זמן';

  @override
  String get moves => 'מהלכים';

  @override
  String get levelLabel => 'שלב';

  @override
  String get hints => 'רמזים';

  @override
  String get winTitle => 'החידה נפתרה';

  @override
  String get nextLevel => 'השלב הבא';

  @override
  String get mainMenu => 'תפריט ראשי';

  @override
  String get hint => 'רמז';

  @override
  String get hintTitle => 'רמז';

  @override
  String get hintMistakeTitle => 'יש טעות';

  @override
  String get applyHint => 'הנח';

  @override
  String get clearCell => 'נקה';

  @override
  String get close => 'סגור';

  @override
  String get undo => 'בטל';

  @override
  String get restart => 'מההתחלה';

  @override
  String get rewind => 'ללא טעויות';

  @override
  String get dust => 'אבק כוכבים';

  @override
  String get token => 'אסימון';

  @override
  String get free => 'חינם';

  @override
  String get shop => 'חנות';

  @override
  String get shopThemes => 'ערכות נושא';

  @override
  String get shopStars => 'כוכבים';

  @override
  String get shopMoons => 'ירחים';

  @override
  String get shopColors => 'צבעים';

  @override
  String get helpers => 'עזרים';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'רמז',
      'undo': 'בטל',
      'other': 'ללא טעויות',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'מראה את המהלך הבא ואת הסיבה לו; אם יש טעות על הלוח, קודם אותה.',
      'undo': 'מבטל את המהלך האחרון שלכם.',
      'other': 'מחזיר את הלוח לרגע האחרון שבו היה נכון לגמרי ומבטל את המהלכים שאחריו.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'ברשותך: $n';
  }

  @override
  String get all => 'הכול';

  @override
  String get confirmPurchase => 'רכישה';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'קנה · $count × $name · אבק: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name תמורת $price אבק כוכבים. לאשר?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'נוסף: $count × $name.';
  }

  @override
  String get colorFor => 'צבע עבור:';

  @override
  String get forStars => 'כוכבים';

  @override
  String get forMoons => 'ירחים';

  @override
  String get usedOnStars => 'על הכוכבים';

  @override
  String get usedOnMoons => 'על הירחים';

  @override
  String usedOn(String where) {
    return 'בשימוש $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ירחים',
      'other': 'כוכבים',
    });
    return 'הצבע הזה בשימוש על ה$_temp0. כוכבים וירחים לא יכולים להיות באותו צבע.';
  }

  @override
  String get inventory => 'אוסף';

  @override
  String get inUse => 'בשימוש';

  @override
  String get owned => 'ברשותך';

  @override
  String get use => 'השתמש';

  @override
  String buyFor(int price) {
    return 'קנה · אבק כוכבים: $price';
  }

  @override
  String get bought => 'נקנה ונמצא בשימוש.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'מראה: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'לילה',
      'sunset': 'שקיעה',
      'ocean': 'אוקיינוס',
      'forest': 'יער',
      'lavender': 'לבנדר',
      'aurora': 'זוהר צפוני',
      'desert': 'מדבר',
      'glacier': 'קרחון',
      'nebula': 'גלקסיה',
      'coral': 'שונית',
      'midnight': 'חצות',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'שמש',
      'nova': 'ניצוץ',
      'polar': 'כוכב הצפון',
      'vega': 'וגה',
      'halo': 'הילה',
      'aurora': 'עלות השחר',
      'comet': 'שביט',
      'zenith': 'זנית',
      'ember': 'גחלת',
      'astra': 'אסטרה',
      'lyra': 'נבל',
      'sirius': 'סיריוס',
      'dawn': 'שחר',
      'pulse': 'דופק',
      'prism': 'מנסרה',
      'cosmos': 'קוסמוס',
      'flare': 'להבה',
      'arctic': 'קרה',
      'lotus': 'לוטוס',
      'ion': 'יון',
      'crown': 'כתר',
      'echo': 'הד',
      'orbit': 'מסלול',
      'radiant': 'זוהר',
      'solstice': 'היפוך',
      'mirage': 'תעתוע',
      'nebula': 'ערפילית',
      'photon': 'פוטון',
      'celeste': 'רקיע',
      'equinox': 'שוויון',
      'lumen': 'אור',
      'quasar': 'קוואזר',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'סהר',
      'dusk': 'דמדומים',
      'eclipse': 'ליקוי',
      'tide': 'גאות',
      'selene': 'ירח מלא',
      'noctis': 'חושך',
      'crescent': 'מכתש',
      'velvet': 'קטיפה',
      'indigo': 'כחול לילה',
      'twilight': 'ערב',
      'dream': 'חלום',
      'misty': 'ערפילי',
      'opal': 'אופל',
      'bluehour': 'השעה הכחולה',
      'iris': 'אירוס',
      'astral': 'זרוע כוכבים',
      'rosemoon': 'ירח ורוד',
      'coral': 'אלמוג',
      'blush': 'סומק',
      'amethyst': 'אחלמה',
      'lavender': 'שיש',
      'marine': 'ים',
      'lagoon': 'מפרץ',
      'mint': 'משב רוח',
      'jade': 'ירקן',
      'pearl': 'פנינה',
      'frost': 'כפור',
      'silver': 'כסף',
      'cloud': 'כותנה',
      'moonstone': 'אבן ירח',
      'horizon': 'אופק',
      'aether': 'אתר',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'זהב',
      'cb692f6': 'סגול',
      'cfde047': 'לימון',
      'cfbbf24': 'חמנייה',
      'cf59e0b': 'ענבר',
      'cd97706': 'דבש',
      'cfdba74': 'אפרסק',
      'cfb923c': 'מנדרינה',
      'cf97316': 'כתום',
      'cff8a5b': 'סלמון',
      'cfb7185': 'ורד',
      'cfda4af': 'ורוד פודרה',
      'cf472b6': 'ורוד',
      'cf0abfc': 'סחלב',
      'ce879f9': 'פוקסיה',
      'cd8b4fe': 'לילך',
      'cc084fc': 'אחלמה',
      'ca78bfa': 'סיגלית',
      'c8b5cf6': 'ענבים',
      'ca5b4fc': 'ענן',
      'c818cf8': 'וינקה',
      'c7c83fd': 'אירוס',
      'c6366f1': 'אינדיגו',
      'c93c5fd': 'כחול קרח',
      'c60a5fa': 'תכלת',
      'c38bdf8': 'ים',
      'c0ea5e9': 'ספיר',
      'c67e8f9': 'אקוומרין',
      'c22d3ee': 'טורקיז',
      'c5eead4': 'מים',
      'c2dd4bf': 'לגונה',
      'c14b8a6': 'כחול־ירוק',
      'c6ee7b7': 'נענע',
      'c86efac': 'נבט',
      'ca3e635': 'ליים',
      'cbef264': 'פיסטוק',
      'cd9f99d': 'ירוק תה',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => 'אבק כוכבים ×2 · צפו בפרסומת';

  @override
  String dustAdOffer(int dust) {
    return 'צפו בפרסומת +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'קיבלתם אבק כוכבים: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'הפרס הוכפל: אבק כוכבים +$dust.';
  }

  @override
  String get adUnavailable => 'לא ניתן לטעון פרסומת כרגע. נסו שוב בעוד רגע.';

  @override
  String get privacyOptions => 'אפשרויות פרטיות';

  @override
  String get notEnoughDust =>
      'אין לכם מספיק אבק כוכבים. פתרו שלבים כדי לקבל עוד.';

  @override
  String get noMistakes => 'אין טעויות, הלוח שלכם בדרך הנכונה.';

  @override
  String get alreadyChecked => 'כבר בדקתם את הלוח הזה. עשו קודם מהלך חדש.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'אבק כוכבים: $dust · רמז: $hintTokens · ביטול: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'רמז +$hints, ביטול +$undos';
  }

  @override
  String get settings => 'הגדרות';

  @override
  String get sfxVolume => 'אפקטים קוליים';

  @override
  String get darkTheme => 'ערכה כהה';

  @override
  String get vibration => 'רטט';

  @override
  String get language => 'שפה';

  @override
  String get languageSoon => 'בקרוב';

  @override
  String get backToMenu => 'חזרה לתפריט הראשי';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · גרסה $version';
  }

  @override
  String get tutorial => 'הדרכה';

  @override
  String get openTutorial => 'פתח את ההדרכה';

  @override
  String get skip => 'דלג';

  @override
  String get start => 'התחל';

  @override
  String get tutorialWrong => 'עוד לא, הקישו פעם נוספת.';

  @override
  String get tutorialWell => 'כל הכבוד!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'הקישו כדי להניח',
      'pair': 'לכל היותר שניים צמודים',
      'lineFull': 'חצי כוכבים, חצי ירחים',
      'constraint': 'הסימנים = ו־×',
      'other': 'אתם מוכנים!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'כל הקשה על משבצת משנה אותה: ריקה ← כוכב ← ירח. הניחו כוכב במשבצת המאירה.',
      'pair': 'שלושה סמלים זהים לא יכולים להיות צמודים בשורה או בעמודה. אם נתקעתם, הרמז עוזר: הקישו על כפתור הרמז למטה.',
      'lineFull': 'בכל שורה ועמודה יש 3 כוכבים ו־3 ירחים. בשורה הזו הונח בטעות ירח רביעי. הביטול מבטל את המהלך האחרון שלכם: הקישו על כפתור הביטול.',
      'constraint': 'משבצות שמחוברות ב־= זהות, ומשבצות שמחוברות ב־× שונות. בשני המהלכים האחרונים שלכם יש טעות. «ללא טעויות» מחזיר את הלוח לרגע האחרון שבו היה נכון לגמרי: הקישו על כפתור «ללא טעויות».',
      'other': 'כל חידה נפתרת בהיגיון בלבד, בלי ניחושים. רמז, ביטול ו«ללא טעויות» איתכם בכל שלב. תהנו!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'הרמז מראה את המהלך הבא ואת הסיבה לו: ליד שני הירחים המסומנים לא יכול לבוא ירח שלישי. הניחו כוכב במשבצת המאירה.',
      'lineFull': 'הירח בוטל. בשורה הזו כבר יש 3 ירחים; מה בא במשבצת האחרונה?',
      'constraint': 'המהלכים השגויים בוטלו. המשבצת הסמוכה היא ירח וביניהן יש =; מה בא במשבצת המאירה?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'עזרים ופרסים';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'חינם בכל שלב: רמז $hints, ביטול $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'כל $every שלבים, הפתרון הראשון נותן רמז +$hints וביטול +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'כשהשימושים החינמיים והאסימונים נגמרים, משלמים על העזרים באבק כוכבים: רמז $hint, ביטול $undo, ללא טעויות $rewind. אפשר גם לקנות אותם מראש בלשונית העזרים בחנות.';
  }

  @override
  String get helperRuleCheck =>
      '«ללא טעויות» לא בודק את אותו לוח פעמיים; עשו מהלך חדש לפני שימוש נוסף.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'פתרון ראשון של שלב חדש נותן אבק כוכבים: $reward, ועוד +$bonus בלי רמזים. בשלבי אתגר הפרס פי $multiplier.';
  }

  @override
  String get statsTitle => 'סטטיסטיקה';

  @override
  String get statSolved => 'נפתרו';

  @override
  String get statBest => 'הזמן הטוב ביותר';

  @override
  String get statAverage => 'ממוצע';

  @override
  String get statNoHints => 'נפתרו בלי רמזים';

  @override
  String get statLevel => 'השלב הנוכחי';

  @override
  String get statTotal => 'זמן כולל';

  @override
  String get statHintsUsed => 'רמזים שנוצלו';

  @override
  String get statFewestMoves => 'הכי מעט מהלכים';

  @override
  String get statAverageMoves => 'מהלכים בממוצע';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (ש$level)';
  }

  @override
  String get newRecord => 'שיא חדש!';

  @override
  String get record => 'שיא';

  @override
  String get statsEmpty =>
      'עוד לא נפתר אף שלב. הסטטיסטיקה שלכם תופיע כאן אחרי שתסיימו את השלב הראשון.';

  @override
  String get rule1 =>
      'הניחו כוכב או ירח בכל משבצת. כל הקשה משנה אותה: ריקה ← כוכב ← ירח ← ריקה.';

  @override
  String get rule2 =>
      'בשורה או בעמודה יכולים להיות צמודים לכל היותר שני סמלים זהים.';

  @override
  String get rule3 => 'בכל שורה ועמודה יש 3 כוכבים ו־3 ירחים.';

  @override
  String get rule4 =>
      'משבצות שמחוברות ב־= חייבות להיות זהות, ומשבצות שמחוברות ב־× שונות.';

  @override
  String get rule5 =>
      'כל חידה ניתנת לפתרון בהיגיון בלבד, בלי ניחושים. אם נתקעתם, הרמז מראה את המהלך הבא ואת הסיבה לו.';

  @override
  String get hintThreeInARow =>
      'שלושה סמלים זהים לא יכולים להיות צמודים. שנו אחת מהמשבצות המסומנות.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'שורה',
      'other': 'עמודה',
    });
    return 'בכל שורה ועמודה חייבים להיות 3 כוכבים ו־3 ירחים. ב$_temp0 המסומנת יש יותר מדי מהסמל הזה.';
  }

  @override
  String get hintSameBroken => 'משבצות שמחוברות ב־= חייבות להכיל את אותו סמל.';

  @override
  String get hintDifferentBroken =>
      'משבצות שמחוברות ב־× חייבות להכיל סמלים שונים.';

  @override
  String get hintWrongCell =>
      'המשבצת המסומנת שגויה. אף כלל עוד לא הופר, אבל עם הסמל הזה אי אפשר לפתור את החידה. נקו את המשבצת.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'כוכב',
      'other': 'ירח',
    });
    return 'במשבצת המסומנת חייב להיות $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'כוכבים',
      'other': 'ירחים',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'כוכב',
      'other': 'ירח',
    });
    return 'שני $_temp0 צמודים. שלושה ברצף אסורים, ולכן במשבצת המסומנת חייב להיות $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'כוכבים',
      'other': 'ירחים',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'כוכב',
      'other': 'ירח',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'כוכב',
      'other': 'ירח',
    });
    return 'בין שני $_temp0 יש רק משבצת ריקה אחת. $_temp1 בה ייצור שלושה ברצף, ולכן במשבצת המסומנת חייב להיות $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'כוכב',
      'other': 'ירח',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'כוכב',
      'other': 'ירח',
    });
    return '= אומר ששתי המשבצות זהות. במשבצת הסמוכה יש $_temp0, ולכן גם במשבצת המסומנת חייב להיות $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'כוכב',
      'other': 'ירח',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'כוכב',
      'other': 'ירח',
    });
    return '× אומר ששתי המשבצות שונות. במשבצת הסמוכה יש $_temp0, ולכן במשבצת המסומנת חייב להיות $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'שורה',
      'other': 'עמודה',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'כוכבים',
      'other': 'ירחים',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'כוכבים',
      'other': 'ירחים',
    });
    return 'ב$_temp0 הזו כבר יש 3 $_temp1. בשאר המשבצות חייבים להיות $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'שורה',
      'other': 'עמודה',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'כוכב',
      'other': 'ירח',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'שורה',
      'other': 'עמודה',
    });
    return 'בכל דרך למלא את ה$_temp0 הזו לפי הכללים, במשבצת המסומנת יוצא $_temp1. חשבו על המשבצות הריקות והסימנים ב$_temp2 יחד.';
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
