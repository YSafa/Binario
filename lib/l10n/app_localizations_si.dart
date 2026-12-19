// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Sinhala Sinhalese (`si`).
class AppLocalizationsSi extends AppLocalizations {
  AppLocalizationsSi([String locale = 'si']) : super(locale);

  @override
  String get subtitle => 'තරු සහ සඳ සහිත තර්ක ප්‍රහේලිකාව';

  @override
  String get play => 'ක්‍රීඩා කරන්න';

  @override
  String get continueGame => 'දිගටම කරන්න';

  @override
  String get howToPlay => 'ක්‍රීඩා කරන ආකාරය';

  @override
  String get ok => 'හරි';

  @override
  String get back => 'ආපසු';

  @override
  String level(int n) {
    return 'මට්ටම $n';
  }

  @override
  String playLevel(int n) {
    return 'ක්‍රීඩා කරන්න · මට්ටම $n';
  }

  @override
  String continueLevel(int n) {
    return 'දිගටම කරන්න · මට්ටම $n';
  }

  @override
  String get levels => 'මට්ටම්';

  @override
  String get levelNotSolved => 'තවම විසඳා නැත';

  @override
  String get levelNoRecord =>
      'මෙම මට්ටමට තවම වාර්තාවක් නැත. නැවත විසඳුවොත් මෙහි පෙනේ.';

  @override
  String get recordTime => 'හොඳම කාලය';

  @override
  String get recordMoves => 'අඩුම පියවර';

  @override
  String get recordNoHints => 'ඉඟි නොමැතිව';

  @override
  String get yes => 'ඔව්';

  @override
  String get no => 'නැත';

  @override
  String get cancel => 'අවලංගු කරන්න';

  @override
  String get abandonTitle => 'නිම නොකළ මට්ටම';

  @override
  String abandonBody(int unfinished, int next) {
    return 'මට්ටම $unfinished නිම වී නැත. එය අත්හැර මට්ටම $next විවෘත කරන්නද? නිම නොකළ මට්ටමේ ප්‍රගතිය මැකී යයි.';
  }

  @override
  String get challenge => 'අභියෝගය ✦';

  @override
  String get challengeBody =>
      'මෙම මට්ටමට තව ටිකක් සිතිය යුතුය: සමහරවිට සම්පූර්ණ පේළියක් හෝ තීරුවක් එකවර බැලීමට සිදුවේ.';

  @override
  String get time => 'කාලය';

  @override
  String get moves => 'පියවර';

  @override
  String get levelLabel => 'මට්ටම';

  @override
  String get hints => 'ඉඟි';

  @override
  String get winTitle => 'ප්‍රහේලිකාව විසඳුණා';

  @override
  String get nextLevel => 'ඊළඟ මට්ටම';

  @override
  String get mainMenu => 'ප්‍රධාන මෙනුව';

  @override
  String get hint => 'ඉඟිය';

  @override
  String get hintTitle => 'ඉඟිය';

  @override
  String get hintMistakeTitle => 'වැරැද්දක් ඇත';

  @override
  String get applyHint => 'තබන්න';

  @override
  String get clearCell => 'මකන්න';

  @override
  String get close => 'වසන්න';

  @override
  String get undo => 'අහෝසි කරන්න';

  @override
  String get restart => 'නැවත අරඹන්න';

  @override
  String get rewind => 'නිවැරදි';

  @override
  String get dust => 'තරු දූවිලි';

  @override
  String get token => 'ටෝකනය';

  @override
  String get free => 'නොමිලේ';

  @override
  String get shop => 'සාප්පුව';

  @override
  String get shopThemes => 'තේමා';

  @override
  String get shopStars => 'තරු';

  @override
  String get shopMoons => 'සඳ';

  @override
  String get shopColors => 'වර්ණ';

  @override
  String get helpers => 'උපකාරක';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'ඉඟිය',
      'undo': 'අහෝසි කරන්න',
      'other': 'නිවැරදි',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint':
          'ඊළඟ පියවර සහ එහි හේතුව පෙන්වයි; පුවරුවේ වැරැද්දක් ඇත්නම් මුලින් එය.',
      'undo': 'ඔබේ අවසාන පියවර අහෝසි කරයි.',
      'other': 'පුවරුව අවසන් වරට සම්පූර්ණයෙන් නිවැරදිව තිබූ තත්ත්වයට ගෙන පසු පියවර අහෝසි කරයි.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'ඔබ සතුව: $n';
  }

  @override
  String get all => 'සියල්ල';

  @override
  String get confirmPurchase => 'මිලදී ගැනීම';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'මිලදී ගන්න · $count × $name · දූවිලි: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name තරු දූවිලි $price කට. තහවුරු කරන්නද?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'එක් කළා: $count × $name.';
  }

  @override
  String get colorFor => 'වර්ණය:';

  @override
  String get forStars => 'තරු';

  @override
  String get forMoons => 'සඳ';

  @override
  String get usedOnStars => 'තරු මත';

  @override
  String get usedOnMoons => 'සඳ මත';

  @override
  String usedOn(String where) {
    return '$where භාවිතයේ';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'සඳ',
      'other': 'තරු',
    });
    return 'මෙම වර්ණය $_temp0 මත භාවිත වේ. තරු සහ සඳ එකම වර්ණයෙන් තිබිය නොහැක.';
  }

  @override
  String get inventory => 'එකතුව';

  @override
  String get inUse => 'භාවිතයේ';

  @override
  String get owned => 'ඔබේ';

  @override
  String get use => 'භාවිත කරන්න';

  @override
  String buyFor(int price) {
    return 'මිලදී ගන්න · තරු දූවිලි: $price';
  }

  @override
  String get bought => 'මිලදී ගෙන භාවිතයේ ඇත.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'පෙනුම: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'රාත්‍රිය',
      'sunset': 'හිරු බැසීම',
      'ocean': 'සාගරය',
      'forest': 'වනය',
      'lavender': 'ලැවෙන්ඩර්',
      'aurora': 'ධ්‍රැව ආලෝකය',
      'desert': 'කාන්තාරය',
      'glacier': 'ග්ලැසියරය',
      'nebula': 'මන්දාකිනිය',
      'coral': 'කොරල් පරය',
      'midnight': 'මධ්‍යම රාත්‍රිය',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'හිරු',
      'nova': 'දීප්තිය',
      'polar': 'ධ්‍රැව තාරකාව',
      'vega': 'වේගා',
      'halo': 'ප්‍රභා මණ්ඩලය',
      'aurora': 'අරුණෝදය',
      'comet': 'වල්ගා තරුව',
      'zenith': 'මුදුන',
      'ember': 'අඟුරු',
      'astra': 'අස්ත්‍රා',
      'lyra': 'වීණාව',
      'sirius': 'ලුබ්ධක',
      'dawn': 'අළුයම',
      'pulse': 'ස්පන්දනය',
      'prism': 'ප්‍රිස්මය',
      'cosmos': 'විශ්වය',
      'flare': 'ගිනිදැල්ල',
      'arctic': 'හිම',
      'lotus': 'නෙළුම',
      'ion': 'අයනය',
      'crown': 'ඔටුන්න',
      'echo': 'දෝංකාරය',
      'orbit': 'කක්ෂය',
      'radiant': 'තේජස',
      'solstice': 'අයනාන්තය',
      'mirage': 'මිරිඟුව',
      'nebula': 'නිහාරිකාව',
      'photon': 'ෆෝටෝනය',
      'celeste': 'අහස',
      'equinox': 'විෂුවය',
      'lumen': 'ආලෝකය',
      'quasar': 'ක්වාසාරය',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'අඩ සඳ',
      'dusk': 'සැන්දෑ අඳුර',
      'eclipse': 'චන්ද්‍ර ග්‍රහණය',
      'tide': 'වඩදිය',
      'selene': 'පුර පසළොස්වක',
      'noctis': 'අඳුර',
      'crescent': 'ආවාටය',
      'velvet': 'වෙල්වට්',
      'indigo': 'රාත්‍රී නිල්',
      'twilight': 'සවස',
      'dream': 'සිහිනය',
      'misty': 'මීදුම',
      'opal': 'ඔපල්',
      'bluehour': 'නිල් පැය',
      'iris': 'අයිරිස්',
      'astral': 'තරු පිරි',
      'rosemoon': 'රෝස සඳ',
      'coral': 'කොරල්',
      'blush': 'රත් පැහැය',
      'amethyst': 'ජමුනු මැණික',
      'lavender': 'කිරිගරුඬ',
      'marine': 'මුහුද',
      'lagoon': 'බොක්ක',
      'mint': 'සුළඟ',
      'jade': 'ජේඩ්',
      'pearl': 'මුතු',
      'frost': 'පිනි',
      'silver': 'රිදී',
      'cloud': 'කපු',
      'moonstone': 'සඳකැන්ත',
      'horizon': 'ක්ෂිතිජය',
      'aether': 'ඊතර්',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'රන්වන්',
      'cb692f6': 'දම්',
      'cfde047': 'දෙහි',
      'cfbbf24': 'සූරියකාන්ත',
      'cf59e0b': 'ඇම්බර්',
      'cd97706': 'මී පැණි',
      'cfdba74': 'පීච්',
      'cfb923c': 'නාරං',
      'cf97316': 'තැඹිලි',
      'cff8a5b': 'සැමන්',
      'cfb7185': 'රෝස මල්',
      'cfda4af': 'ලා රෝස',
      'cf472b6': 'රෝස',
      'cf0abfc': 'ඕකිඩ්',
      'ce879f9': 'ෆුෂියා',
      'cd8b4fe': 'ලයිලැක්',
      'cc084fc': 'ජමුනු',
      'ca78bfa': 'වයලට්',
      'c8b5cf6': 'මිදි',
      'ca5b4fc': 'වලාකුළ',
      'c818cf8': 'මිනිමල්',
      'c7c83fd': 'අයිරිස්',
      'c6366f1': 'ඉන්ඩිගෝ',
      'c93c5fd': 'අයිස් නිල්',
      'c60a5fa': 'අහස් නිල්',
      'c38bdf8': 'මුහුදු නිල්',
      'c0ea5e9': 'නිල් මැණික',
      'c67e8f9': 'ඇක්වාමරීන්',
      'c22d3ee': 'ටර්කොයිස්',
      'c5eead4': 'ජල කොළ',
      'c2dd4bf': 'කලපුව',
      'c14b8a6': 'නිල් කොළ',
      'c6ee7b7': 'මින්ට්',
      'c86efac': 'දළුව',
      'ca3e635': 'ලයිම්',
      'cbef264': 'පිස්තා',
      'cd9f99d': 'තේ කොළ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x තරු දූවිලි · දැන්වීම බලන්න';

  @override
  String dustAdOffer(int dust) {
    return 'දැන්වීම බලන්න +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'ඔබට තරු දූවිලි ලැබුණා: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'ත්‍යාගය දෙගුණයි: තරු දූවිලි +$dust.';
  }

  @override
  String get adUnavailable =>
      'දැන් දැන්වීම පූරණය කළ නොහැකි විය. ටික වේලාවකින් නැවත උත්සාහ කරන්න.';

  @override
  String get privacyOptions => 'පෞද්ගලිකත්ව විකල්ප';

  @override
  String get notEnoughDust =>
      'ප්‍රමාණවත් තරු දූවිලි නැත. තවත් ලබා ගැනීමට මට්ටම් විසඳන්න.';

  @override
  String get noMistakes => 'වැරදි නැත, ඔබේ පුවරුව නිවැරදි මඟේ ඇත.';

  @override
  String get alreadyChecked =>
      'ඔබ මෙම පුවරුව දැනටමත් පරීක්ෂා කළා. මුලින් නව පියවරක් තබන්න.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'තරු දූවිලි: $dust · ඉඟි: $hintTokens · අහෝසි: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'ඉඟි +$hints, අහෝසි +$undos';
  }

  @override
  String get settings => 'සැකසීම්';

  @override
  String get sfxVolume => 'ශබ්ද ප්‍රයෝග';

  @override
  String get darkTheme => 'අඳුරු තේමාව';

  @override
  String get vibration => 'කම්පනය';

  @override
  String get language => 'භාෂාව';

  @override
  String get languageSoon => 'ඉක්මනින්';

  @override
  String get backToMenu => 'ප්‍රධාන මෙනුවට';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · අනුවාදය $version';
  }

  @override
  String get tutorial => 'නිබන්ධනය';

  @override
  String get openTutorial => 'නිබන්ධනය විවෘත කරන්න';

  @override
  String get skip => 'මඟ හරින්න';

  @override
  String get start => 'අරඹන්න';

  @override
  String get tutorialWrong => 'තවම නැහැ, තව වරක් තට්ටු කරන්න.';

  @override
  String get tutorialWell => 'විශිෂ්ටයි!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'තට්ටු කර තබන්න',
      'pair': 'යාබදව උපරිම දෙකක්',
      'lineFull': 'අඩක් තරු, අඩක් සඳ',
      'constraint': '= සහ × සලකුණු',
      'other': 'ඔබ සූදානම්!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'කොටුවට තට්ටු කරන සෑම වරම එය වෙනස් වේ: හිස් → තරුව → සඳ. දිලිසෙන කොටුවේ තරුවක් තබන්න.',
      'pair': 'පේළියක හෝ තීරුවක එකම සලකුණු තුනක් යාබදව තිබිය නොහැක. සිරවුණොත් ඉඟිය උදව් කරයි: පහත ඉඟි බොත්තම ඔබන්න.',
      'lineFull': 'සෑම පේළියකම සහ තීරුවකම තරු 3ක් සහ සඳ 3ක් ඇත. මෙම පේළියට වැරදීමකින් හතරවන සඳක් තබා ඇත. අහෝසි කරන්න ඔබේ අවසාන පියවර අහෝසි කරයි: අහෝසි කරන්න බොත්තම ඔබන්න.',
      'constraint': '= න් සම්බන්ධ කොටු සමානයි, × න් සම්බන්ධ ඒවා වෙනස්. ඔබේ අවසාන පියවර දෙකේ වැරැද්දක් ඇත. නිවැරදි පුවරුව අවසන් වරට සම්පූර්ණයෙන් නිවැරදිව තිබූ තත්ත්වයට ගෙනෙයි: නිවැරදි බොත්තම ඔබන්න.',
      'other': 'සෑම ප්‍රහේලිකාවක්ම අනුමානයකින් තොරව තර්කයෙන් පමණක් විසඳේ. ඉඟිය, අහෝසි කරන්න සහ නිවැරදි සෑම මට්ටමකම ඔබ සමඟ ඇත. විනෝද වන්න!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'ඉඟිය ඊළඟ පියවර සහ හේතුව පෙන්වයි: සලකුණු කළ සඳ දෙක අසල තුන්වන සඳක් තිබිය නොහැක. දිලිසෙන කොටුවේ තරුවක් තබන්න.',
      'lineFull': 'සඳ අහෝසි කළා. මෙම පේළියේ දැනටමත් සඳ 3ක් ඇත; අවසාන කොටුවට කුමක් විය යුතුද?',
      'constraint': 'වැරදි පියවර අහෝසි කළා. අසල කොටුව සඳක් වන අතර අතර = ඇත; දිලිසෙන කොටුවට කුමක් විය යුතුද?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'උපකාරක සහ ත්‍යාග';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'සෑම මට්ටමකම නොමිලේ: ඉඟි $hints, අහෝසි $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'සෑම මට්ටම් $every කටම, පළමු විසඳුමෙන් ඉඟි +$hints සහ අහෝසි +$undos ලැබේ.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'නොමිලේ භාවිත සහ ටෝකන අවසන් වූ විට උපකාරකවලට තරු දූවිලි වැය වේ: ඉඟිය $hint, අහෝසි $undo, නිවැරදි $rewind. සාප්පුවේ උපකාරක ටැබයෙන් කලින් මිලදී ගත හැක.';
  }

  @override
  String get helperRuleCheck =>
      'නිවැරදි එකම පුවරුව දෙවරක් පරීක්ෂා නොකරයි; නැවත භාවිතයට පෙර නව පියවරක් තබන්න.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'නව මට්ටමක් පළමු වරට විසඳූ විට තරු දූවිලි: $reward, ඉඟි නොමැතිව නම් තවත් +$bonus. අභියෝග මට්ටම්වල ත්‍යාගය $multiplier ගුණයකි.';
  }

  @override
  String get statsTitle => 'සංඛ්‍යාලේඛන';

  @override
  String get statSolved => 'විසඳූ';

  @override
  String get statBest => 'හොඳම කාලය';

  @override
  String get statAverage => 'සාමාන්‍යය';

  @override
  String get statNoHints => 'ඉඟි නොමැතිව විසඳූ';

  @override
  String get statLevel => 'වත්මන් මට්ටම';

  @override
  String get statTotal => 'මුළු කාලය';

  @override
  String get statHintsUsed => 'භාවිත කළ ඉඟි';

  @override
  String get statFewestMoves => 'අඩුම පියවර';

  @override
  String get statAverageMoves => 'සාමාන්‍ය පියවර';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (මට්ටම $level)';
  }

  @override
  String get newRecord => 'නව වාර්තාවක්!';

  @override
  String get record => 'වාර්තාව';

  @override
  String get statsEmpty =>
      'තවම විසඳූ මට්ටම් නැත. පළමු මට්ටමෙන් පසු ඔබේ සංඛ්‍යාලේඛන මෙහි පෙනේ.';

  @override
  String get rule1 =>
      'සෑම කොටුවකම තරුවක් හෝ සඳක් තබන්න. සෑම තට්ටුවකින්ම වෙනස් වේ: හිස් → තරුව → සඳ → හිස්.';

  @override
  String get rule2 =>
      'පේළියක හෝ තීරුවක උපරිම එකම සලකුණු දෙකක් යාබදව තිබිය හැක.';

  @override
  String get rule3 => 'සෑම පේළියකම සහ තීරුවකම තරු 3ක් සහ සඳ 3ක් ඇත.';

  @override
  String get rule4 =>
      '= න් සම්බන්ධ කොටු සමාන විය යුතු අතර × න් සම්බන්ධ ඒවා වෙනස් විය යුතුය.';

  @override
  String get rule5 =>
      'සෑම ප්‍රහේලිකාවක්ම අනුමානයකින් තොරව තර්කයෙන් පමණක් විසඳිය හැක. සිරවුණොත් ඉඟිය ඊළඟ පියවර සහ හේතුව පෙන්වයි.';

  @override
  String get hintThreeInARow =>
      'එකම සලකුණු තුනක් යාබදව තිබිය නොහැක. සලකුණු කළ කොටුවලින් එකක් වෙනස් කරන්න.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'පේළියේ',
      'other': 'තීරුවේ',
    });
    return 'සෑම පේළියකම සහ තීරුවකම තරු 3ක් සහ සඳ 3ක් තිබිය යුතුය. සලකුණු කළ $_temp0 මෙම සලකුණ වැඩියි.';
  }

  @override
  String get hintSameBroken => '= න් සම්බන්ධ කොටුවල එකම සලකුණ තිබිය යුතුය.';

  @override
  String get hintDifferentBroken =>
      '× න් සම්බන්ධ කොටුවල වෙනස් සලකුණු තිබිය යුතුය.';

  @override
  String get hintWrongCell =>
      'සලකුණු කළ කොටුව වැරදියි. දැන් කිසිදු නීතියක් කැඩී නැත, නමුත් මෙම සලකුණෙන් ප්‍රහේලිකාව විසඳිය නොහැක. කොටුව මකන්න.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'තරුවක්',
      'other': 'සඳක්',
    });
    return 'සලකුණු කළ කොටුවේ $_temp0 තිබිය යුතුය.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'තරු',
      'other': 'සඳ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'තරුවක්',
      'other': 'සඳක්',
    });
    return '$_temp0 දෙකක් යාබදව ඇත. අඛණ්ඩව තුනක් තිබිය නොහැකි නිසා සලකුණු කළ කොටුවේ $_temp1 තිබිය යුතුය.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'තරු',
      'other': 'සඳ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'තරුවක්',
      'other': 'සඳක්',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'තරුවක්',
      'other': 'සඳක්',
    });
    return '$_temp0 දෙකක් අතර ඇත්තේ එක් හිස් කොටුවක් පමණි. එතැන $_temp1 තැබුවොත් අඛණ්ඩව තුනක් වේ, එබැවින් සලකුණු කළ කොටුවේ $_temp2 තිබිය යුතුය.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'තරුවක්',
      'other': 'සඳක්',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'තරුවක්',
      'other': 'සඳක්',
    });
    return '= යනු කොටු දෙක සමාන බවයි. අසල කොටුවේ $_temp0 ඇත, එබැවින් සලකුණු කළ කොටුවේද $_temp1 තිබිය යුතුය.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'තරුවක්',
      'other': 'සඳක්',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'තරුවක්',
      'other': 'සඳක්',
    });
    return '× යනු කොටු දෙක වෙනස් බවයි. අසල කොටුවේ $_temp0 ඇත, එබැවින් සලකුණු කළ කොටුවේ $_temp1 තිබිය යුතුය.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'පේළියේ',
      'other': 'තීරුවේ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'තරු',
      'other': 'සඳ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'තරු',
      'other': 'සඳ',
    });
    return 'මෙම $_temp0 දැනටමත් $_temp1 3ක් ඇත. ඉතිරි කොටුවල $_temp2 තිබිය යුතුය.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'පේළිය',
      'other': 'තීරුව',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'තරුවක්',
      'other': 'සඳක්',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'පේළියේ',
      'other': 'තීරුවේ',
    });
    return 'මෙම $_temp0 නීති අනුව පුරවන සෑම ක්‍රමයකදීම සලකුණු කළ කොටුවට $_temp1 එයි. $_temp2 හිස් කොටු සහ සලකුණු එකට සිතා බලන්න.';
  }

  @override
  String get daily => 'දෛනික ප්‍රහේලිකාව';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'දෛනික ප්‍රහේලිකාව · $difficulty';
  }

  @override
  String get continueDaily => 'දෛනික ප්‍රහේලිකාව දිගටම කරන්න';

  @override
  String todaysRanking(int rank) {
    return 'අද ශ්‍රේණිගත කිරීම · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'නව ප්‍රහේලිකාව $time කින්';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return 'පැ $hours මි $minutes';
  }

  @override
  String get difficultyEasy => 'පහසු';

  @override
  String get difficultyMedium => 'මධ්‍යම';

  @override
  String get difficultyHard => 'අමාරු';

  @override
  String get dailyLabel => 'දෛනික';

  @override
  String get dailyStartBody =>
      'ඔබේ පළමු උත්සාහය පමණක් ගණන් ගැනේ. ඔබ ප්‍රහේලිකාවෙන් ඈත්ව සිටින විට ඔරලෝසුව නවතී.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'මෙම ප්‍රහේලිකාවේ උපකාරක: ඉඟිය ×$hints, අහෝසි කරන්න ×$undos. නිවැරදි නැත.';
  }

  @override
  String get dailyStart => 'අරඹන්න';

  @override
  String get dailyOfflineTitle => 'අන්තර්ජාලය නැත';

  @override
  String get dailyOfflineBody =>
      'දෛනික ප්‍රහේලිකාවට අන්තර්ජාල සම්බන්ධතාවක් අවශ්‍යයි. සබැඳි වූ පසු නැවත උත්සාහ කරන්න.';

  @override
  String get dailyNotReady =>
      'අද ප්‍රහේලිකාව තවම සූදානම් නැත. ටික වේලාවකින් නැවත උත්සාහ කරන්න.';

  @override
  String get dailyClosed =>
      'මෙම දිනයේ ප්‍රහේලිකාව වසා ඇත. ඊළඟ එක 00:00 UTC ට ආරම්භ වේ.';

  @override
  String get dailyFailed => 'යමක් වැරදුණා. ටික වේලාවකින් නැවත උත්සාහ කරන්න.';

  @override
  String get dailyHelperUsedUp => 'අද ප්‍රහේලිකාව සඳහා මෙම උපකාරකය අවසන්.';

  @override
  String get profileNameTitle => 'පැතිකඩ නම';

  @override
  String profileNameBody(int min, int max) {
    return 'අනෙක් අය මෙම නම ප්‍රමුඛ පුවරුවේ දකිති. අකුරු හෝ ඉලක්කම් $min–$max, වචන අතර එක් හිස්තැනක් බැගින්.';
  }

  @override
  String get profileNameHint => 'ඔබේ නම';

  @override
  String get profileNameInvalid => 'මෙම නම නීතිවලට නොගැළපේ.';

  @override
  String get save => 'සුරකින්න';

  @override
  String get dailySending => 'ඔබේ ප්‍රතිඵලය යවමින්…';

  @override
  String get dailySendFailed =>
      'ඔබේ ප්‍රතිඵලය යැවිය නොහැකි විය. සබැඳි වූ විගස යවනු ලැබේ.';

  @override
  String get retry => 'නැවත උත්සාහ කරන්න';

  @override
  String dailyYourRank(int rank, int players) {
    return 'ඔබේ ස්ථානය: $players න් $rank';
  }

  @override
  String get leaderboard => 'ප්‍රමුඛ පුවරුව';

  @override
  String get leaderboardToday => 'අද';

  @override
  String get leaderboardYesterday => 'ඊයේ';

  @override
  String get leaderboardNote => 'දිනය 00:00 UTC ට මාරු වේ';

  @override
  String get leaderboardEmpty => 'තවම කිසිවෙක් එය විසඳා නැත.';

  @override
  String get leaderboardNotPlayed => 'ඔබ මෙම දිනයේ ප්‍රහේලිකාව විසඳුවේ නැත.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'ඉහළම 3 දෙනාට ත්‍යාග: තරු දූවිලි $first / $second / $third';
  }

  @override
  String get streakTitle => 'දෛනික අඛණ්ඩතාව';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n දින',
      one: '1 දිනයි',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'අයිස් කිරීම්: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'අඛණ්ඩතාව වැඩි කිරීමට සෑම දිනකම දෛනික ප්‍රහේලිකාව විසඳන්න. අයිස් කිරීමක් මඟ හැරුණු දිනයක් බේරා ගනී, නමුත් අඛණ්ඩතාවට එකතු නොවේ. සෑම දින $week කට වරක් ඔබට තරු දූවිලි +$bonus ලැබේ.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'අයිස් කිරීමක් ලබා ගැනීමට තවත් දෛනික ප්‍රහේලිකා $solves ක් විසඳන්න.';
  }

  @override
  String get streakFreezeFull =>
      'ඔබේ අයිස් කිරීම් පිරී ඇත. එකක් භාවිත කළ පසු අලුත් එකක් එකතු වීමට පටන් ගනී.';

  @override
  String get prizeTitle => 'සුබ පැතුම්!';

  @override
  String prizeBody(int rank, int dust) {
    return 'ඊයේ දෛනික ප්‍රහේලිකාවේ ඔබ #$rank ස්ථානයට පැමිණියා! තරු දූවිලි +$dust';
  }

  @override
  String get freezeName => 'අඛණ්ඩතා අයිස් කිරීම';

  @override
  String freezeInfo(int max) {
    return 'දිනයක් මඟ හැරුණු විට ඔබේ දෛනික අඛණ්ඩතාව රකී. උපරිම $max ක් තබා ගත හැක.';
  }

  @override
  String get freezeBuy => 'මිලදී ගන්න';

  @override
  String freezeConfirm(int price) {
    return 'තරු දූවිලි $price කට අඛණ්ඩතා අයිස් කිරීම් 1 ක් මිලදී ගන්නද?';
  }

  @override
  String get freezeBought => 'අඛණ්ඩතා අයිස් කිරීම මිලදී ගත්තා.';

  @override
  String get profileName => 'පැතිකඩ නම';

  @override
  String get change => 'වෙනස් කරන්න';

  @override
  String freezeFull(int max) {
    return 'ඔබට උපරිම අයිස් කිරීම් $max ක් තබා ගත හැක.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'සම්බන්ධ කරන්න';

  @override
  String get linkedGooglePlay => 'සම්බන්ධයි';

  @override
  String get linkedGooglePlayDone =>
      'ඔබේ පැතිකඩ Google Play වෙත සම්බන්ධ විය. නව දුරකථනයකත් සම්බන්ධ කළ විට ඔබේ නම, අඛණ්ඩතාව සහ ප්‍රගතිය ද එයි.';

  @override
  String get linkedGooglePlaySwitched =>
      'මෙම Google Play ගිණුමේ පැතිකඩට මාරු විය.';

  @override
  String get linkFailed =>
      'Google Play වෙත සම්බන්ධ කළ නොහැකි විය. නැවත උත්සාහ කරන්න.';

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
  String get unlinkTitle => 'Google Play විසන්ධි කරන්නද?';

  @override
  String get unlinkBody =>
      'ඔබේ ප්‍රගතිය මෙම දුරකථනයේ රැඳේ; වලාකුළු සුරැකුම, නම සහ අඛණ්ඩතාව Google Play ගිණුම සමඟ රැඳේ. ගිණුම මාරු කිරීමට පළමුව Play Games යෙදුමේ ගිණුම වෙනස් කර, පසුව මෙහි නැවත සම්බන්ධ කරන්න තට්ටු කරන්න.';

  @override
  String get unlink => 'විසන්ධි කරන්න';

  @override
  String get unlinkDone => 'Google Play විසන්ධි කළා.';

  @override
  String get adFreeActive => 'දැන්වීම් රහිත';

  @override
  String get redeemCode => 'කේතයක් භාවිත කරන්න';

  @override
  String get redeemCodeBody =>
      'ඔබට ලැබුණු කේතය ටයිප් කරන්න. සෑම කේතයක්ම එක් ගිණුමකට එක් වරක් පමණක් ක්‍රියා කරයි.';

  @override
  String get redeem => 'භාවිත කරන්න';

  @override
  String get codeInvalid => 'මෙම කේතය වලංගු නැත. අකුරු පරීක්ෂා කරන්න.';

  @override
  String get codeAlreadyUsed => 'ඔබ දැනටමත් මෙම කේතය භාවිත කර ඇත.';

  @override
  String get codeUsedUp => 'මෙම කේතය සම්පූර්ණයෙන් භාවිත වී ඇත.';

  @override
  String get codeExpired => 'මෙම කේතය කල් ඉකුත් වී ඇත.';

  @override
  String get codeOffline =>
      'කේතයක් භාවිත කිරීමට අන්තර්ජාල සම්බන්ධතාවක් අවශ්‍යයි.';

  @override
  String get codeRedeemed => 'කේතය භාවිත කළා';

  @override
  String codeRewardDust(int dust) {
    return 'තරු දූවිලි +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'දැන්වීම් ඉවත් කළා';

  @override
  String codeRewardItem(String name) {
    return 'නව: $name';
  }

  @override
  String get codeRewardNothingNew => 'මෙම කේතය දෙන සියල්ල දැනටමත් ඔබ සතුයි.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play සම්බන්ධ කරන්න (සැකසීම්), එවිට දැන්වීම් රහිත ක්‍රීඩාව නව දුරකථනයටත් එයි.';

  @override
  String get shopDust => 'දූවිලි';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'තරු දූවිලි $dustString';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% වැඩිපුර';
  }

  @override
  String get removeAds => 'දැන්වීම් ඉවත් කරන්න';

  @override
  String get removeAdsBody =>
      'මට්ටම් අතර තවත් දැන්වීම් නැත. ඔබේ Google ගිණුම සමඟ රැඳේ, නව දුරකථනයකත්.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'තරු දූවිලි $dustString එකතු කළා.';
  }

  @override
  String get storePending => 'ගෙවීම පොරොත්තුවෙන්. සම්පූර්ණ වූ විගස එකතු වේ.';

  @override
  String get storeFailed => 'මිලදී ගැනීම සාර්ථක නොවුණා. නැවත උත්සාහ කරන්න.';

  @override
  String get storeUnavailable =>
      'දැන් මිලදී ගැනීම් ලබා ගත නොහැක. Google Play Store ස්ථාපනය කර යාවත්කාලීන කර ඇති බව තහවුරු කරන්න.';

  @override
  String get dailyReminder => 'දෛනික සිහිකැඳවීම';

  @override
  String get reminderTitle => 'නව දෛනික ප්‍රහේලිකාවක් සූදානම්';

  @override
  String get reminderBody => 'අද ප්‍රහේලිකාව ඔබ එනතුරු බලා සිටී.';

  @override
  String reminderBodyStreak(int count) {
    return 'ඔබේ දින $count ක අඛණ්ඩතාව දිගටම පවත්වන්න!';
  }

  @override
  String get reminderAskTitle => 'හෙට සිහිපත් කරන්නද?';

  @override
  String get reminderAskBody =>
      'ඊළඟ දෛනික ප්‍රහේලිකාව සූදානම් වූ විට අපට දැනුම්දීමක් යැවිය හැක. සැකසීම්වල ඕනෑම වේලාවක එය අක්‍රිය කළ හැක.';

  @override
  String get reminderAskYes => 'ඔව්, සිහිපත් කරන්න';

  @override
  String get reminderAskNo => 'දැන් නොවේ';

  @override
  String get reminderDenied =>
      'මෙම යෙදුමේ දැනුම්දීම් අක්‍රියයි. දුරකථනයේ සැකසීම්වල ඒවාට ඉඩ දිය හැක.';

  @override
  String get cloudSaveTitle => 'වලාකුළු සුරැකුමක් හමු විය';

  @override
  String get cloudSaveBody =>
      'මෙම Google Play ගිණුමේ වෙනත් ප්‍රගතියක් සුරැකී ඇත. ඔබට තබා ගැනීමට අවශ්‍ය කුමක්ද? අනෙක ප්‍රතිස්ථාපනය වේ.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'වලාකුළ: මට්ටම $level · තරු දූවිලි $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'මෙම දුරකථනය: මට්ටම $level · තරු දූවිලි $dust';
  }

  @override
  String get cloudSaveUseCloud => 'වලාකුළ';

  @override
  String get cloudSaveUsePhone => 'මෙම දුරකථනය';

  @override
  String cloudSaveRestored(int level) {
    return 'වලාකුළු සුරැකුම පූරණය විය: මට්ටම $level.';
  }

  @override
  String get deleteAccount => 'මගේ ගිණුම මකන්න';

  @override
  String get deleteAccountTitle => 'ඔබේ ගිණුම මකන්නද?';

  @override
  String get deleteAccountBody =>
      'ඔබේ පැතිකඩ නම, අඛණ්ඩතාව, වලාකුළු සුරැකුම සහ ප්‍රමුඛ පුවරුවේ පේළි මැකේ. ඔබේ මට්ටම් ප්‍රගතිය සහ තරු දූවිලි මෙම දුරකථනයේ රැඳේ. මෙය අහෝසි කළ නොහැක.';

  @override
  String get deleteAccountDone => 'ඔබේ ගිණුම මකා දැමුවා.';

  @override
  String get delete => 'මකන්න';

  @override
  String dailyServerError(String code) {
    return 'සේවාදායකයේ යමක් වැරදුණා ($code). ටික වේලාවකින් නැවත උත්සාහ කරන්න.';
  }
}
