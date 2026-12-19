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
  String get daily => 'חידה יומית';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'חידה יומית · $difficulty';
  }

  @override
  String get continueDaily => 'המשך בחידה היומית';

  @override
  String todaysRanking(int rank) {
    return 'הדירוג היום · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'חידה חדשה בעוד $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours שעות $minutes דקות';
  }

  @override
  String get difficultyEasy => 'קל';

  @override
  String get difficultyMedium => 'בינוני';

  @override
  String get difficultyHard => 'קשה';

  @override
  String get dailyLabel => 'יומי';

  @override
  String get dailyStartBody =>
      'רק הניסיון הראשון נחשב. השעון עוצר כשאתם מחוץ לחידה.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'עזרים בחידה הזו: רמז ×$hints, בטל ×$undos. בלי ללא טעויות.';
  }

  @override
  String get dailyStart => 'התחל';

  @override
  String get dailyOfflineTitle => 'אין אינטרנט';

  @override
  String get dailyOfflineBody =>
      'החידה היומית דורשת חיבור לאינטרנט. נסו שוב כשתהיו מחוברים.';

  @override
  String get dailyNotReady => 'החידה של היום עדיין לא מוכנה. נסו שוב בעוד מעט.';

  @override
  String get dailyClosed => 'החידה של היום הזה נסגרה. הבאה מתחילה ב-00:00 UTC.';

  @override
  String get dailyFailed => 'משהו השתבש. נסו שוב בעוד מעט.';

  @override
  String get dailyHelperUsedUp => 'העזר הזה נגמר בחידה של היום.';

  @override
  String get profileNameTitle => 'שם פרופיל';

  @override
  String profileNameBody(int min, int max) {
    return 'אחרים רואים את השם הזה בטבלת המובילים. $min–$max אותיות או ספרות, עם רווח אחד בין מילים.';
  }

  @override
  String get profileNameHint => 'השם שלכם';

  @override
  String get profileNameInvalid => 'השם הזה לא עומד בכללים.';

  @override
  String get save => 'שמור';

  @override
  String get dailySending => 'שולחים את התוצאה…';

  @override
  String get dailySendFailed =>
      'לא ניתן היה לשלוח את התוצאה. היא תישלח כשתהיו מחוברים.';

  @override
  String get retry => 'נסו שוב';

  @override
  String dailyYourRank(int rank, int players) {
    return 'המקום שלכם: $rank מתוך $players';
  }

  @override
  String get leaderboard => 'טבלת המובילים';

  @override
  String get leaderboardToday => 'היום';

  @override
  String get leaderboardYesterday => 'אתמול';

  @override
  String get leaderboardNote => 'היום מתחלף ב-00:00 UTC';

  @override
  String get leaderboardEmpty => 'עוד אף אחד לא פתר.';

  @override
  String get leaderboardNotPlayed => 'לא פתרתם את החידה של היום הזה.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'פרסים ל-3 הראשונים: $first / $second / $third אבק כוכבים';
  }

  @override
  String get streakTitle => 'רצף יומי';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ימים',
      two: 'יומיים',
      one: 'יום אחד',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'הקפאות: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'פתרו את החידה היומית כל יום כדי להגדיל את הרצף. הקפאה מצילה יום שפספסתם אבל לא מוסיפה לרצף. כל $week ימים תקבלו +$bonus אבק כוכבים.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'פתרו עוד $solves חידות יומיות כדי לקבל הקפאה.';
  }

  @override
  String get streakFreezeFull =>
      'ההקפאות שלכם מלאות. הקפאה חדשה תתחיל להצטבר כשתשתמשו באחת.';

  @override
  String get prizeTitle => 'כל הכבוד!';

  @override
  String prizeBody(int rank, int dust) {
    return 'הגעתם למקום #$rank בחידה היומית של אתמול! +$dust אבק כוכבים';
  }

  @override
  String get freezeName => 'הקפאת רצף';

  @override
  String freezeInfo(int max) {
    return 'שומרת על הרצף היומי כשאתם מפספסים יום. אפשר להחזיק עד $max.';
  }

  @override
  String get freezeBuy => 'קנה';

  @override
  String freezeConfirm(int price) {
    return 'לקנות הקפאת רצף אחת ב-$price אבק כוכבים?';
  }

  @override
  String get freezeBought => 'הקפאת הרצף נקנתה.';

  @override
  String get profileName => 'שם פרופיל';

  @override
  String get change => 'שנה';

  @override
  String freezeFull(int max) {
    return 'אפשר להחזיק לכל היותר $max הקפאות.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'קישור';

  @override
  String get linkedGooglePlay => 'מקושר';

  @override
  String get linkedGooglePlayDone =>
      'הפרופיל שלכם מקושר ל-Google Play. קשרו אותו גם בטלפון חדש, והשם, הרצף וההתקדמות יעברו איתכם.';

  @override
  String get linkedGooglePlaySwitched =>
      'עברתם לפרופיל של חשבון Google Play הזה.';

  @override
  String get linkFailed => 'הקישור ל-Google Play נכשל. נסו שוב.';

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
  String get unlinkTitle => 'לנתק את Google Play?';

  @override
  String get unlinkBody =>
      'ההתקדמות נשארת בטלפון הזה; השמירה בענן, השם והרצף נשארים עם חשבון Google Play. כדי להחליף חשבון, החליפו קודם את החשבון באפליקציית Play Games, ואז הקישו כאן שוב על קישור.';

  @override
  String get unlink => 'נתק';

  @override
  String get unlinkDone => 'Google Play נותק.';

  @override
  String get adFreeActive => 'ללא פרסומות';

  @override
  String get redeemCode => 'מימוש קוד';

  @override
  String get redeemCodeBody =>
      'הקלידו את הקוד שקיבלתם. כל קוד עובד פעם אחת לכל חשבון.';

  @override
  String get redeem => 'מימוש';

  @override
  String get codeInvalid => 'הקוד הזה לא תקף. בדקו את האותיות.';

  @override
  String get codeAlreadyUsed => 'כבר השתמשתם בקוד הזה.';

  @override
  String get codeUsedUp => 'הקוד הזה כבר נוצל עד הסוף.';

  @override
  String get codeExpired => 'תוקף הקוד הזה פג.';

  @override
  String get codeOffline => 'מימוש קוד דורש חיבור לאינטרנט.';

  @override
  String get codeRedeemed => 'הקוד מומש';

  @override
  String codeRewardDust(int dust) {
    return '+$dust אבק כוכבים';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'הפרסומות הוסרו';

  @override
  String codeRewardItem(String name) {
    return 'חדש: $name';
  }

  @override
  String get codeRewardNothingNew => 'כבר יש לכם כל מה שהקוד הזה נותן.';

  @override
  String get codeAdFreeLinkTip =>
      'קשרו את Google Play (הגדרות), והמשחק ללא פרסומות יעבור איתכם לטלפון חדש.';

  @override
  String get shopDust => 'אבק';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString אבק כוכבים';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% יותר';
  }

  @override
  String get removeAds => 'הסרת פרסומות';

  @override
  String get removeAdsBody =>
      'אין יותר פרסומות בין שלבים. נשאר עם חשבון Google שלכם, גם בטלפון חדש.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'נוספו $dustString אבק כוכבים.';
  }

  @override
  String get storePending => 'התשלום ממתין. הוא יתווסף ברגע שיעבור.';

  @override
  String get storeFailed => 'הרכישה לא הצליחה. נסו שוב.';

  @override
  String get storeUnavailable =>
      'רכישות לא זמינות כרגע. ודאו ש-Google Play Store מותקנת ומעודכנת.';

  @override
  String get dailyReminder => 'תזכורת יומית';

  @override
  String get reminderTitle => 'חידה יומית חדשה מוכנה';

  @override
  String get reminderBody => 'החידה של היום מחכה לכם.';

  @override
  String reminderBodyStreak(int count) {
    return 'המשיכו את רצף $count הימים שלכם!';
  }

  @override
  String get reminderAskTitle => 'להזכיר לכם מחר?';

  @override
  String get reminderAskBody =>
      'נוכל לשלוח התראה כשהחידה היומית הבאה מוכנה. אפשר לכבות את זה בהגדרות בכל עת.';

  @override
  String get reminderAskYes => 'כן, תזכירו לי';

  @override
  String get reminderAskNo => 'לא עכשיו';

  @override
  String get reminderDenied =>
      'ההתראות של האפליקציה כבויות. אפשר להפעיל אותן בהגדרות הטלפון.';

  @override
  String get cloudSaveTitle => 'נמצאה שמירה בענן';

  @override
  String get cloudSaveBody =>
      'בחשבון Google Play הזה שמורה התקדמות אחרת. איזו לשמור? השנייה תוחלף.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'ענן: שלב $level · $dust אבק כוכבים';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'הטלפון הזה: שלב $level · $dust אבק כוכבים';
  }

  @override
  String get cloudSaveUseCloud => 'ענן';

  @override
  String get cloudSaveUsePhone => 'הטלפון הזה';

  @override
  String cloudSaveRestored(int level) {
    return 'השמירה בענן נטענה: שלב $level.';
  }

  @override
  String get deleteAccount => 'מחיקת החשבון שלי';

  @override
  String get deleteAccountTitle => 'למחוק את החשבון?';

  @override
  String get deleteAccountBody =>
      'שם הפרופיל, הרצף, השמירה בענן והשורות שלכם בטבלת המובילים יימחקו. ההתקדמות בשלבים ואבק הכוכבים נשארים בטלפון הזה. אי אפשר לבטל את זה.';

  @override
  String get deleteAccountDone => 'החשבון שלכם נמחק.';

  @override
  String get delete => 'מחק';

  @override
  String dailyServerError(String code) {
    return 'משהו השתבש בשרת ($code). נסו שוב בעוד מעט.';
  }
}
