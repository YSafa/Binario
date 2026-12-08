// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get subtitle => 'የኮከቦችና የጨረቃዎች የአመክንዮ እንቆቅልሽ';

  @override
  String get play => 'ተጫወት';

  @override
  String get continueGame => 'ቀጥል';

  @override
  String get howToPlay => 'እንዴት እንደሚጫወቱ';

  @override
  String get ok => 'እሺ';

  @override
  String get back => 'ተመለስ';

  @override
  String level(int n) {
    return 'ደረጃ $n';
  }

  @override
  String playLevel(int n) {
    return 'ተጫወት · ደረጃ $n';
  }

  @override
  String continueLevel(int n) {
    return 'ቀጥል · ደረጃ $n';
  }

  @override
  String get levels => 'ደረጃዎች';

  @override
  String get levelNotSolved => 'ገና አልተፈታም';

  @override
  String get levelNoRecord => 'ይህ ደረጃ ገና መዝገብ የለውም። እንደገና ሲፈቱት እዚህ ይታያል።';

  @override
  String get recordTime => 'ምርጥ ጊዜ';

  @override
  String get recordMoves => 'ትንሹ እንቅስቃሴ';

  @override
  String get recordNoHints => 'ያለ ፍንጭ';

  @override
  String get yes => 'አዎ';

  @override
  String get no => 'አይ';

  @override
  String get cancel => 'ይቅር';

  @override
  String get abandonTitle => 'ያልተጠናቀቀ ደረጃ';

  @override
  String abandonBody(int unfinished, int next) {
    return 'ደረጃ $unfinished አልተጠናቀቀም። ትተው ደረጃ $nextን ይክፈቱ? ያልተጠናቀቀው ደረጃ እድገት ይጠፋል።';
  }

  @override
  String get challenge => 'ፈተና ✦';

  @override
  String get challengeBody =>
      'ይህ ደረጃ ትንሽ ተጨማሪ ማሰብ ይፈልጋል፦ ሙሉ ረድፍ ወይም ዓምድ በአንድ ጊዜ ማየት ሊያስፈልግ ይችላል።';

  @override
  String get time => 'ጊዜ';

  @override
  String get moves => 'እንቅስቃሴዎች';

  @override
  String get levelLabel => 'ደረጃ';

  @override
  String get hints => 'ፍንጮች';

  @override
  String get winTitle => 'እንቆቅልሹ ተፈቷል';

  @override
  String get nextLevel => 'ቀጣይ ደረጃ';

  @override
  String get mainMenu => 'ዋና ምናሌ';

  @override
  String get hint => 'ፍንጭ';

  @override
  String get hintTitle => 'ፍንጭ';

  @override
  String get hintMistakeTitle => 'ስህተት አለ';

  @override
  String get applyHint => 'አስቀምጥ';

  @override
  String get clearCell => 'አጥፋ';

  @override
  String get close => 'ዝጋ';

  @override
  String get undo => 'መልስ';

  @override
  String get restart => 'እንደገና ጀምር';

  @override
  String get rewind => 'ያለ ስህተት';

  @override
  String get dust => 'የኮከብ አቧራ';

  @override
  String get token => 'ማስመሰያ';

  @override
  String get free => 'ነጻ';

  @override
  String get shop => 'ሱቅ';

  @override
  String get shopThemes => 'ገጽታዎች';

  @override
  String get shopStars => 'ኮከቦች';

  @override
  String get shopMoons => 'ጨረቃዎች';

  @override
  String get shopColors => 'ቀለሞች';

  @override
  String get helpers => 'ረዳቶች';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'ፍንጭ',
      'undo': 'መልስ',
      'other': 'ያለ ስህተት',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'ቀጣዩን እርምጃና ምክንያቱን ያሳያል፤ ሰሌዳው ላይ ስህተት ካለ መጀመሪያ እሱን።',
      'undo': 'የመጨረሻ እንቅስቃሴዎን ይመልሳል።',
      'other': 'ሰሌዳውን ለመጨረሻ ጊዜ ሙሉ በሙሉ ትክክል ወደነበረበት ይመልሳል፣ ከዚያ በኋላ ያሉትንም እንቅስቃሴዎች ይመልሳል።',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'ያለዎት፦ $n';
  }

  @override
  String get all => 'ሁሉም';

  @override
  String get confirmPurchase => 'ግዢ';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'ግዛ · $count × $name · አቧራ፦ $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name በኮከብ አቧራ $price። ያረጋግጡ?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'ታክሏል፦ $count × $name።';
  }

  @override
  String get colorFor => 'ቀለም፦';

  @override
  String get forStars => 'ኮከቦች';

  @override
  String get forMoons => 'ጨረቃዎች';

  @override
  String get usedOnStars => 'በኮከቦች ላይ';

  @override
  String get usedOnMoons => 'በጨረቃዎች ላይ';

  @override
  String usedOn(String where) {
    return '$where ጥቅም ላይ ነው';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'በጨረቃዎች',
      'other': 'በኮከቦች',
    });
    return 'ይህ ቀለም $_temp0 ላይ ጥቅም ላይ ነው። ኮከቦችና ጨረቃዎች አንድ ቀለም ሊኖራቸው አይችልም።';
  }

  @override
  String get inventory => 'ዕቃዎች';

  @override
  String get inUse => 'ጥቅም ላይ ነው';

  @override
  String get owned => 'የእርስዎ';

  @override
  String get use => 'ተጠቀም';

  @override
  String buyFor(int price) {
    return 'ግዛ · የኮከብ አቧራ፦ $price';
  }

  @override
  String get bought => 'ተገዝቷል፣ ጥቅም ላይም ነው።';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'መልክ፦ $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'ሌሊት',
      'sunset': 'ጀንበር ስትጠልቅ',
      'ocean': 'ውቅያኖስ',
      'forest': 'ጫካ',
      'lavender': 'ላቬንደር',
      'aurora': 'የሰሜን ብርሃን',
      'desert': 'በረሃ',
      'glacier': 'የበረዶ ግግር',
      'nebula': 'ጋላክሲ',
      'coral': 'የኮራል ሪፍ',
      'midnight': 'እኩለ ሌሊት',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'ፀሐይ',
      'nova': 'ብልጭታ',
      'polar': 'የሰሜን ኮከብ',
      'vega': 'ቬጋ',
      'halo': 'የብርሃን ክበብ',
      'aurora': 'ንጋት',
      'comet': 'ጅራታም ኮከብ',
      'zenith': 'ከፍታ',
      'ember': 'ፍም',
      'astra': 'አስትራ',
      'lyra': 'በገና',
      'sirius': 'ሲሪየስ',
      'dawn': 'ማለዳ',
      'pulse': 'የልብ ምት',
      'prism': 'ፕሪዝም',
      'cosmos': 'ጠፈር',
      'flare': 'ነበልባል',
      'arctic': 'ውርጭ',
      'lotus': 'ሎተስ',
      'ion': 'አዮን',
      'crown': 'ዘውድ',
      'echo': 'ማሚቶ',
      'orbit': 'ምህዋር',
      'radiant': 'ፀዳል',
      'solstice': 'ሶልስቲስ',
      'mirage': 'ሕልመ ዓይን',
      'nebula': 'ኔቡላ',
      'photon': 'ፎቶን',
      'celeste': 'ሰማይ',
      'equinox': 'ኢኩኖክስ',
      'lumen': 'ብርሃን',
      'quasar': 'ኩዌሳር',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'ግማሽ ጨረቃ',
      'dusk': 'ምሽት',
      'eclipse': 'ግርዶሽ',
      'tide': 'ማዕበል',
      'selene': 'ሙሉ ጨረቃ',
      'noctis': 'ጨለማ',
      'crescent': 'ጉድጓድ',
      'velvet': 'ቬልቬት',
      'indigo': 'የሌሊት ሰማያዊ',
      'twilight': 'ማታ',
      'dream': 'ሕልም',
      'misty': 'ጭጋጋማ',
      'opal': 'ኦፓል',
      'bluehour': 'ሰማያዊ ሰዓት',
      'iris': 'አይሪስ',
      'astral': 'ኮከባማ',
      'rosemoon': 'የጽጌረዳ ጨረቃ',
      'coral': 'ኮራል',
      'blush': 'መቅላት',
      'amethyst': 'አሜቲስት',
      'lavender': 'እብነበረድ',
      'marine': 'ባሕር',
      'lagoon': 'የባሕር ወሽመጥ',
      'mint': 'ነፋሻ',
      'jade': 'ጄድ',
      'pearl': 'ዕንቁ',
      'frost': 'ጤዛ',
      'silver': 'ብር',
      'cloud': 'ጥጥ',
      'moonstone': 'የጨረቃ ድንጋይ',
      'horizon': 'አድማስ',
      'aether': 'ኤተር',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'ወርቃማ',
      'cb692f6': 'ሐምራዊ',
      'cfde047': 'ሎሚ',
      'cfbbf24': 'የሱፍ አበባ',
      'cf59e0b': 'አምበር',
      'cd97706': 'ማር',
      'cfdba74': 'ኮክ',
      'cfb923c': 'መንደሪን',
      'cf97316': 'ብርቱካናማ',
      'cff8a5b': 'ሳልሞን',
      'cfb7185': 'ጽጌረዳ',
      'cfda4af': 'ፈዛዛ ሮዝ',
      'cf472b6': 'ሮዝ',
      'cf0abfc': 'ኦርኪድ',
      'ce879f9': 'ፉሺያ',
      'cd8b4fe': 'ላይላክ',
      'cc084fc': 'አሜቲስት',
      'ca78bfa': 'ቫዮሌት',
      'c8b5cf6': 'ወይን',
      'ca5b4fc': 'ደመና',
      'c818cf8': 'ፔሪዊንክል',
      'c7c83fd': 'አይሪስ',
      'c6366f1': 'ኢንዲጎ',
      'c93c5fd': 'የበረዶ ሰማያዊ',
      'c60a5fa': 'ሰማያዊ',
      'c38bdf8': 'የባሕር ሰማያዊ',
      'c0ea5e9': 'ሰንፔር',
      'c67e8f9': 'አኳማሪን',
      'c22d3ee': 'ቱርኩዝ',
      'c5eead4': 'የውሃ አረንጓዴ',
      'c2dd4bf': 'ሐይቅ',
      'c14b8a6': 'ሰማያዊ አረንጓዴ',
      'c6ee7b7': 'ናና',
      'c86efac': 'ቡቃያ',
      'ca3e635': 'ላይም',
      'cbef264': 'ፒስታቹ',
      'cd9f99d': 'የሻይ አረንጓዴ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x የኮከብ አቧራ · ማስታወቂያ ይመልከቱ';

  @override
  String dustAdOffer(int dust) {
    return 'ማስታወቂያ ይመልከቱ +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'የኮከብ አቧራ አግኝተዋል፦ +$dust።';
  }

  @override
  String rewardDoubled(int dust) {
    return 'ሽልማቱ በእጥፍ፦ የኮከብ አቧራ +$dust።';
  }

  @override
  String get adUnavailable => 'ማስታወቂያው አሁን ሊጫን አልቻለም። ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String get privacyOptions => 'የግላዊነት አማራጮች';

  @override
  String get notEnoughDust => 'በቂ የኮከብ አቧራ የለዎትም። ተጨማሪ ለማግኘት ደረጃዎችን ይፍቱ።';

  @override
  String get noMistakes => 'ስህተት የለም፣ ሰሌዳዎ በትክክለኛው መንገድ ላይ ነው።';

  @override
  String get alreadyChecked => 'ይህን ሰሌዳ አስቀድመው አረጋግጠዋል። መጀመሪያ አዲስ እንቅስቃሴ ያድርጉ።';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'የኮከብ አቧራ፦ $dust · ፍንጮች፦ $hintTokens · መመለሻዎች፦ $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'ፍንጮች +$hints፣ መመለሻዎች +$undos';
  }

  @override
  String get settings => 'ቅንብሮች';

  @override
  String get sfxVolume => 'የድምፅ ውጤቶች';

  @override
  String get darkTheme => 'ጨለማ ገጽታ';

  @override
  String get vibration => 'ንዝረት';

  @override
  String get language => 'ቋንቋ';

  @override
  String get languageSoon => 'በቅርቡ';

  @override
  String get backToMenu => 'ወደ ዋና ምናሌ ተመለስ';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · ስሪት $version';
  }

  @override
  String get tutorial => 'መማሪያ';

  @override
  String get openTutorial => 'መማሪያውን ክፈት';

  @override
  String get skip => 'ዝለል';

  @override
  String get start => 'ጀምር';

  @override
  String get tutorialWrong => 'ገና አይደለም፣ አንድ ጊዜ እንደገና ይንኩ።';

  @override
  String get tutorialWell => 'በጣም ጥሩ!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ነክተው ያስቀምጡ',
      'pair': 'ጎን ለጎን ቢበዛ ሁለት',
      'lineFull': 'ግማሽ ኮከብ፣ ግማሽ ጨረቃ',
      'constraint': 'የ = እና × ምልክቶች',
      'other': 'ዝግጁ ነዎት!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ሳጥኑን በነኩ ቁጥር ይቀየራል፦ ባዶ → ኮከብ → ጨረቃ። በሚያበራው ሳጥን ውስጥ ኮከብ ያስቀምጡ።',
      'pair': 'በረድፍ ወይም በዓምድ ሦስት ተመሳሳይ ምልክቶች ጎን ለጎን ሊሆኑ አይችሉም። ከተቸገሩ ፍንጭ ይረዳዎታል፦ ከታች ያለውን የፍንጭ ቁልፍ ይጫኑ።',
      'lineFull': 'እያንዳንዱ ረድፍና ዓምድ 3 ኮከቦችና 3 ጨረቃዎች አሉት። በዚህ ረድፍ በስህተት አራተኛ ጨረቃ ተቀምጧል። መልስ የመጨረሻ እንቅስቃሴዎን ይመልሳል፦ የመልስ ቁልፍን ይጫኑ።',
      'constraint': 'በ = የተገናኙ ሳጥኖች ተመሳሳይ ናቸው፣ በ × የተገናኙት ደግሞ የተለያዩ። የመጨረሻ ሁለት እንቅስቃሴዎችዎ ስህተት አላቸው። ያለ ስህተት ሰሌዳውን ለመጨረሻ ጊዜ ሙሉ በሙሉ ትክክል ወደነበረበት ይመልሳል፦ የያለ ስህተት ቁልፍን ይጫኑ።',
      'other': 'እያንዳንዱ እንቆቅልሽ ያለ ግምት በአመክንዮ ብቻ ይፈታል። ፍንጭ፣ መልስ እና ያለ ስህተት በየደረጃው ከእርስዎ ጋር ናቸው። ይደሰቱ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'ፍንጭ ቀጣዩን እርምጃና ምክንያቱን ያሳያል፦ ምልክት ከተደረገባቸው ሁለት ጨረቃዎች አጠገብ ሦስተኛ ጨረቃ ሊኖር አይችልም። በሚያበራው ሳጥን ውስጥ ኮከብ ያስቀምጡ።',
      'lineFull':
          'ጨረቃው ተመልሷል። ይህ ረድፍ አስቀድሞ 3 ጨረቃዎች አሉት፤ የመጨረሻው ሳጥን ምን መሆን አለበት?',
      'constraint': 'የተሳሳቱ እንቅስቃሴዎች ተመልሰዋል። አጠገቡ ያለው ሳጥን ጨረቃ ነው፣ መሃላቸውም = አለ፤ የሚያበራው ሳጥን ምን መሆን አለበት?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'ረዳቶችና ሽልማቶች';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'በየደረጃው በነጻ፦ ፍንጮች $hints፣ መመለሻዎች $undos።';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'በየ $every ደረጃው የመጀመሪያ መፍትሔ ፍንጮች +$hints እና መመለሻዎች +$undos ይሰጣል።';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'ነጻ አጠቃቀሞችና ማስመሰያዎች ሲያልቁ ረዳቶች የኮከብ አቧራ ያስከፍላሉ፦ ፍንጭ $hint፣ መመለሻ $undo፣ ያለ ስህተት $rewind። በሱቁ የረዳቶች ትር ውስጥ አስቀድመውም መግዛት ይችላሉ።';
  }

  @override
  String get helperRuleCheck =>
      'ያለ ስህተት አንድን ሰሌዳ ሁለት ጊዜ አያረጋግጥም፤ እንደገና ከመጠቀምዎ በፊት አዲስ እንቅስቃሴ ያድርጉ።';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'አዲስ ደረጃን ለመጀመሪያ ጊዜ መፍታት የኮከብ አቧራ ይሰጣል፦ $reward፣ ያለ ፍንጭ ከሆነ ደግሞ ተጨማሪ +$bonus። የፈተና ደረጃዎች ሽልማት $multiplier እጥፍ ነው።';
  }

  @override
  String get statsTitle => 'ስታቲስቲክስ';

  @override
  String get statSolved => 'የተፈቱ';

  @override
  String get statBest => 'ምርጥ ጊዜ';

  @override
  String get statAverage => 'አማካይ';

  @override
  String get statNoHints => 'ያለ ፍንጭ የተፈቱ';

  @override
  String get statLevel => 'የአሁኑ ደረጃ';

  @override
  String get statTotal => 'ጠቅላላ ጊዜ';

  @override
  String get statHintsUsed => 'የተጠቀሙባቸው ፍንጮች';

  @override
  String get statFewestMoves => 'ትንሹ እንቅስቃሴ';

  @override
  String get statAverageMoves => 'አማካይ እንቅስቃሴ';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'አዲስ መዝገብ!';

  @override
  String get record => 'መዝገብ';

  @override
  String get statsEmpty =>
      'ገና የተፈታ ደረጃ የለም። ስታቲስቲክስዎ ከመጀመሪያው ደረጃ በኋላ እዚህ ይታያል።';

  @override
  String get rule1 =>
      'በእያንዳንዱ ሳጥን ውስጥ ኮከብ ወይም ጨረቃ ያስቀምጡ። እያንዳንዱ ንክኪ ይቀይረዋል፦ ባዶ → ኮከብ → ጨረቃ → ባዶ።';

  @override
  String get rule2 => 'በረድፍ ወይም በዓምድ ቢበዛ ሁለት ተመሳሳይ ምልክቶች ጎን ለጎን ሊሆኑ ይችላሉ።';

  @override
  String get rule3 => 'እያንዳንዱ ረድፍና ዓምድ 3 ኮከቦችና 3 ጨረቃዎች አሉት።';

  @override
  String get rule4 => 'በ = የተገናኙ ሳጥኖች ተመሳሳይ፣ በ × የተገናኙት ደግሞ የተለያዩ መሆን አለባቸው።';

  @override
  String get rule5 =>
      'እያንዳንዱ እንቆቅልሽ ያለ ግምት በአመክንዮ ብቻ ሊፈታ ይችላል። ከተቸገሩ ፍንጭ ቀጣዩን እርምጃና ምክንያቱን ያሳያል።';

  @override
  String get hintThreeInARow =>
      'ሦስት ተመሳሳይ ምልክቶች ጎን ለጎን ሊሆኑ አይችሉም። ምልክት ከተደረገባቸው ሳጥኖች አንዱን ይቀይሩ።';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': 'ረድፍ', 'other': 'ዓምድ'});
    return 'እያንዳንዱ ረድፍና ዓምድ 3 ኮከቦችና 3 ጨረቃዎች ሊኖሩት ይገባል። ምልክት የተደረገበት $_temp0 ይህ ምልክት በዝቶበታል።';
  }

  @override
  String get hintSameBroken => 'በ = የተገናኙ ሳጥኖች አንድ አይነት ምልክት ሊኖራቸው ይገባል።';

  @override
  String get hintDifferentBroken => 'በ × የተገናኙ ሳጥኖች የተለያዩ ምልክቶች ሊኖራቸው ይገባል።';

  @override
  String get hintWrongCell =>
      'ምልክት የተደረገበት ሳጥን ስህተት ነው። አሁን ምንም ደንብ አልተጣሰም፣ ነገር ግን በዚህ ምልክት እንቆቅልሹ አይፈታም። ሳጥኑን ያጥፉ።';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ኮከብ',
      'other': 'ጨረቃ',
    });
    return 'ምልክት የተደረገበት ሳጥን $_temp0 መሆን አለበት።';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ኮከቦች',
      'other': 'ጨረቃዎች',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ኮከብ',
      'other': 'ጨረቃ',
    });
    return 'ሁለት $_temp0 ጎን ለጎን አሉ። ሦስት በተከታታይ አይፈቀድም፣ ስለዚህ ምልክት የተደረገበት ሳጥን $_temp1 መሆን አለበት።';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ኮከቦች',
      'other': 'ጨረቃዎች',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ኮከብ',
      'other': 'ጨረቃ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ኮከብ',
      'other': 'ጨረቃ',
    });
    return 'በሁለት $_temp0 መካከል አንድ ባዶ ሳጥን ብቻ አለ። እዚያ $_temp1 ቢቀመጥ ሦስት በተከታታይ ይሆናል፣ ስለዚህ ምልክት የተደረገበት ሳጥን $_temp2 መሆን አለበት።';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ኮከብ',
      'other': 'ጨረቃ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ኮከብ',
      'other': 'ጨረቃ',
    });
    return '= ማለት ሁለቱ ሳጥኖች ተመሳሳይ ናቸው። አጠገቡ ያለው ሳጥን $_temp0 ነው፣ ስለዚህ ምልክት የተደረገበትም ሳጥን $_temp1 መሆን አለበት።';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ኮከብ',
      'other': 'ጨረቃ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ኮከብ',
      'other': 'ጨረቃ',
    });
    return '× ማለት ሁለቱ ሳጥኖች የተለያዩ ናቸው። አጠገቡ ያለው ሳጥን $_temp0 ነው፣ ስለዚህ ምልክት የተደረገበት ሳጥን $_temp1 መሆን አለበት።';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': 'ረድፍ', 'other': 'ዓምድ'});
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ኮከቦች',
      'other': 'ጨረቃዎች',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ኮከቦች',
      'other': 'ጨረቃዎች',
    });
    return 'ይህ $_temp0 አስቀድሞ 3 $_temp1 አሉት። የቀሩት ሳጥኖች $_temp2 መሆን አለባቸው።';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': 'ረድፍ', 'other': 'ዓምድ'});
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ኮከብ',
      'other': 'ጨረቃ',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'ረድፉን',
      'other': 'ዓምዱን',
    });
    return 'ይህን $_temp0 በደንቡ መሠረት የሚሞሉበት እያንዳንዱ መንገድ ምልክት በተደረገበት ሳጥን ውስጥ $_temp1 ያስቀምጣል። የ$_temp2 ባዶ ሳጥኖችና ምልክቶች አንድ ላይ ያስቡ።';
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
