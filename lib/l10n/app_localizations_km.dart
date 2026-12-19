// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Khmer Central Khmer (`km`).
class AppLocalizationsKm extends AppLocalizations {
  AppLocalizationsKm([String locale = 'km']) : super(locale);

  @override
  String get subtitle => 'ល្បែងផ្គុំតក្កវិជ្ជានៃផ្កាយ និងព្រះច័ន្ទ';

  @override
  String get play => 'លេង';

  @override
  String get continueGame => 'បន្ត';

  @override
  String get howToPlay => 'របៀបលេង';

  @override
  String get ok => 'យល់ព្រម';

  @override
  String get back => 'ថយក្រោយ';

  @override
  String level(int n) {
    return 'កម្រិត $n';
  }

  @override
  String playLevel(int n) {
    return 'លេង · កម្រិត $n';
  }

  @override
  String continueLevel(int n) {
    return 'បន្ត · កម្រិត $n';
  }

  @override
  String get levels => 'កម្រិត';

  @override
  String get levelNotSolved => 'មិនទាន់ដោះស្រាយ';

  @override
  String get levelNoRecord =>
      'កម្រិតនេះមិនទាន់មានកំណត់ត្រាទេ។ ដោះស្រាយម្ដងទៀត ដើម្បីឃើញវានៅទីនេះ។';

  @override
  String get recordTime => 'ពេលល្អបំផុត';

  @override
  String get recordMoves => 'ជំហានតិចបំផុត';

  @override
  String get recordNoHints => 'គ្មានតម្រុយ';

  @override
  String get yes => 'បាទ/ចាស';

  @override
  String get no => 'ទេ';

  @override
  String get cancel => 'បោះបង់';

  @override
  String get abandonTitle => 'កម្រិតមិនទាន់ចប់';

  @override
  String abandonBody(int unfinished, int next) {
    return 'កម្រិត $unfinished មិនទាន់ចប់ទេ។ ទុកវាចោល ហើយបើកកម្រិត $next ឬ? វឌ្ឍនភាពក្នុងកម្រិតមិនទាន់ចប់នឹងបាត់។';
  }

  @override
  String get challenge => 'បញ្ហាប្រឈម ✦';

  @override
  String get challengeBody =>
      'កម្រិតនេះត្រូវការគិតច្រើនបន្តិច៖ ប្រហែលជាត្រូវមើលជួរដេក ឬជួរឈរទាំងមូលក្នុងពេលតែមួយ។';

  @override
  String get time => 'ពេលវេលា';

  @override
  String get moves => 'ជំហាន';

  @override
  String get levelLabel => 'កម្រិត';

  @override
  String get hints => 'តម្រុយ';

  @override
  String get winTitle => 'បានដោះស្រាយល្បែងផ្គុំ';

  @override
  String get nextLevel => 'កម្រិតបន្ទាប់';

  @override
  String get mainMenu => 'ម៉ឺនុយមេ';

  @override
  String get hint => 'តម្រុយ';

  @override
  String get hintTitle => 'តម្រុយ';

  @override
  String get hintMistakeTitle => 'មានកំហុសមួយ';

  @override
  String get applyHint => 'ដាក់';

  @override
  String get clearCell => 'លុប';

  @override
  String get close => 'បិទ';

  @override
  String get undo => 'ត្រឡប់វិញ';

  @override
  String get restart => 'ចាប់ផ្ដើមឡើងវិញ';

  @override
  String get rewind => 'គ្មានកំហុស';

  @override
  String get dust => 'ធូលីផ្កាយ';

  @override
  String get token => 'សិទ្ធិ';

  @override
  String get free => 'ឥតគិតថ្លៃ';

  @override
  String get shop => 'ហាង';

  @override
  String get shopThemes => 'រចនាប័ទ្ម';

  @override
  String get shopStars => 'ផ្កាយ';

  @override
  String get shopMoons => 'ព្រះច័ន្ទ';

  @override
  String get shopColors => 'ពណ៌';

  @override
  String get helpers => 'ជំនួយ';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'តម្រុយ',
      'undo': 'ត្រឡប់វិញ',
      'other': 'គ្មានកំហុស',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint':
          'បង្ហាញជំហានបន្ទាប់ និងមូលហេតុ។ បើក្ដារមានកំហុស បង្ហាញកំហុសនោះមុន។',
      'undo': 'ត្រឡប់ជំហានចុងក្រោយរបស់អ្នកវិញ។',
      'other': 'នាំក្ដារត្រឡប់ទៅពេលដែលវាត្រឹមត្រូវទាំងស្រុងចុងក្រោយ ហើយត្រឡប់ជំហានក្រោយៗវិញ។',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'អ្នកមាន៖ $n';
  }

  @override
  String get all => 'ទាំងអស់';

  @override
  String get confirmPurchase => 'ការទិញ';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'ទិញ · $name ×$count · ធូលី៖ $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return 'ទិញ $name ×$count ដោយធូលីផ្កាយ $price? បញ្ជាក់ឬ?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'បានបន្ថែម៖ $name ×$count។';
  }

  @override
  String get colorFor => 'ពណ៌៖';

  @override
  String get forStars => 'ផ្កាយ';

  @override
  String get forMoons => 'ព្រះច័ន្ទ';

  @override
  String get usedOnStars => 'លើផ្កាយ';

  @override
  String get usedOnMoons => 'លើព្រះច័ន្ទ';

  @override
  String usedOn(String where) {
    return 'កំពុងប្រើ$where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ព្រះច័ន្ទ',
      'other': 'ផ្កាយ',
    });
    return 'ពណ៌នេះកំពុងប្រើលើ$_temp0។ ផ្កាយ និងព្រះច័ន្ទមិនអាចមានពណ៌ដូចគ្នាទេ។';
  }

  @override
  String get inventory => 'សម្ភារៈ';

  @override
  String get inUse => 'កំពុងប្រើ';

  @override
  String get owned => 'របស់អ្នក';

  @override
  String get use => 'ប្រើ';

  @override
  String buyFor(int price) {
    return 'ទិញ · ធូលីផ្កាយ៖ $price';
  }

  @override
  String get bought => 'បានទិញ ហើយកំពុងប្រើ។';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'រូបរាង៖ $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'យប់',
      'sunset': 'ថ្ងៃលិច',
      'ocean': 'មហាសមុទ្រ',
      'forest': 'ព្រៃ',
      'lavender': 'ឡាវេនឌ័រ',
      'aurora': 'ពន្លឺខាងជើង',
      'desert': 'វាលខ្សាច់',
      'glacier': 'ផ្ទាំងទឹកកក',
      'nebula': 'កាឡាក់ស៊ី',
      'coral': 'ថ្មផ្កាថ្ម',
      'midnight': 'អធ្រាត្រ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'ព្រះអាទិត្យ',
      'nova': 'ភ្លឺភ្លែត',
      'polar': 'ផ្កាយទិសខាងជើង',
      'vega': 'វេហ្គា',
      'halo': 'រង្វង់ពន្លឺ',
      'aurora': 'អរុណរះ',
      'comet': 'ផ្កាយដុះកន្ទុយ',
      'zenith': 'កំពូលមេឃ',
      'ember': 'រងើកភ្លើង',
      'astra': 'អាស្ត្រា',
      'lyra': 'ពិណ',
      'sirius': 'ស៊ីរីយូស',
      'dawn': 'ព្រលឹម',
      'pulse': 'ជីពចរ',
      'prism': 'ព្រីស',
      'cosmos': 'សកលលោក',
      'flare': 'អណ្ដាតភ្លើង',
      'arctic': 'ទឹកកកស',
      'lotus': 'ផ្កាឈូក',
      'ion': 'អ៊ីយ៉ុង',
      'crown': 'មកុដ',
      'echo': 'សំឡេងបន្ទរ',
      'orbit': 'គន្លង',
      'radiant': 'រស្មី',
      'solstice': 'អយនកាល',
      'mirage': 'ក្រឡេកភ្នែក',
      'nebula': 'ណេប៊ុយឡា',
      'photon': 'ហ្វូតុង',
      'celeste': 'មេឃ',
      'equinox': 'វិសុវកាល',
      'lumen': 'ពន្លឺ',
      'quasar': 'ក្វាសារ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'ព្រះច័ន្ទកណ្ដៀវ',
      'dusk': 'ពេលព្រលប់',
      'eclipse': 'ចន្ទគ្រាស',
      'tide': 'ទឹកឡើង',
      'selene': 'ព្រះច័ន្ទពេញវង់',
      'noctis': 'ភាពងងឹត',
      'crescent': 'រណ្ដៅ',
      'velvet': 'ក្រណាត់ល្មើត',
      'indigo': 'ខៀវយប់',
      'twilight': 'ល្ងាច',
      'dream': 'សុបិន',
      'misty': 'អ័ព្ទ',
      'opal': 'អូប៉ាល់',
      'bluehour': 'ម៉ោងខៀវ',
      'iris': 'អាយរីស',
      'astral': 'យប់ផ្កាយ',
      'rosemoon': 'ព្រះច័ន្ទផ្កាកុលាប',
      'coral': 'ផ្កាថ្ម',
      'blush': 'ភាពក្រហម',
      'amethyst': 'ត្បូងស្វាយ',
      'lavender': 'ថ្មម៉ាប',
      'marine': 'សមុទ្រ',
      'lagoon': 'ឈូងសមុទ្រ',
      'mint': 'ខ្យល់រំភើយ',
      'jade': 'ត្បូងជេដ',
      'pearl': 'គុជ',
      'frost': 'សន្សើម',
      'silver': 'ប្រាក់',
      'cloud': 'កប្បាស',
      'moonstone': 'ត្បូងព្រះច័ន្ទ',
      'horizon': 'ជើងមេឃ',
      'aether': 'អេធ័រ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'មាស',
      'cb692f6': 'ស្វាយ',
      'cfde047': 'ក្រូចឆ្មា',
      'cfbbf24': 'ផ្កាឈូករ័ត្ន',
      'cf59e0b': 'អំពិល',
      'cd97706': 'ទឹកឃ្មុំ',
      'cfdba74': 'ប៉េស',
      'cfb923c': 'ក្រូចខ្វិច',
      'cf97316': 'ទឹកក្រូច',
      'cff8a5b': 'សាម៉ុង',
      'cfb7185': 'ផ្កាកុលាប',
      'cfda4af': 'ផ្កាឈូកស្រាល',
      'cf472b6': 'ផ្កាឈូក',
      'cf0abfc': 'អ័រគីដេ',
      'ce879f9': 'ហ្វុកស៊ីយ៉ា',
      'cd8b4fe': 'ឡាយឡាក់',
      'cc084fc': 'ត្បូងស្វាយ',
      'ca78bfa': 'ស្វាយស្រាល',
      'c8b5cf6': 'ទំពាំងបាយជូ',
      'ca5b4fc': 'ពពក',
      'c818cf8': 'ផ្កាស្លឹកត្រចៀក',
      'c7c83fd': 'អាយរីស',
      'c6366f1': 'ខៀវចាស់',
      'c93c5fd': 'ខៀវទឹកកក',
      'c60a5fa': 'ខៀវមេឃ',
      'c38bdf8': 'ខៀវសមុទ្រ',
      'c0ea5e9': 'ត្បូងកណ្ដៀង',
      'c67e8f9': 'អាក្វាម៉ារីន',
      'c22d3ee': 'ទួគ័រ',
      'c5eead4': 'បៃតងទឹក',
      'c2dd4bf': 'បឹង',
      'c14b8a6': 'ខៀវបៃតង',
      'c6ee7b7': 'ជីអង្កាម',
      'c86efac': 'ពន្លក',
      'ca3e635': 'ក្រូចឆ្មាបៃតង',
      'cbef264': 'ពីស្តាស្យូ',
      'cd9f99d': 'បៃតងតែ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => 'ធូលីផ្កាយ 2 ដង · មើលពាណិជ្ជកម្ម';

  @override
  String dustAdOffer(int dust) {
    return 'មើលពាណិជ្ជកម្ម +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'អ្នកទទួលបានធូលីផ្កាយ៖ +$dust។';
  }

  @override
  String rewardDoubled(int dust) {
    return 'រង្វាន់កើនទ្វេ៖ ធូលីផ្កាយ +$dust។';
  }

  @override
  String get adUnavailable =>
      'មិនអាចផ្ទុកពាណិជ្ជកម្មបានទេពេលនេះ។ សូមព្យាយាមម្ដងទៀតបន្តិចក្រោយ។';

  @override
  String get privacyOptions => 'ជម្រើសឯកជនភាព';

  @override
  String get notEnoughDust =>
      'ធូលីផ្កាយមិនគ្រប់គ្រាន់។ ដោះស្រាយកម្រិត ដើម្បីទទួលបានបន្ថែម។';

  @override
  String get noMistakes => 'គ្មានកំហុសទេ ក្ដាររបស់អ្នកកំពុងដើរត្រូវផ្លូវ។';

  @override
  String get alreadyChecked =>
      'អ្នកបានពិនិត្យក្ដារនេះរួចហើយ។ សូមដើរជំហានថ្មីជាមុនសិន។';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'ធូលីផ្កាយ៖ $dust · តម្រុយ៖ $hintTokens · ត្រឡប់៖ $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'តម្រុយ +$hints, ត្រឡប់ +$undos';
  }

  @override
  String get settings => 'ការកំណត់';

  @override
  String get sfxVolume => 'បែបផែនសំឡេង';

  @override
  String get darkTheme => 'រចនាប័ទ្មងងឹត';

  @override
  String get vibration => 'ការញ័រ';

  @override
  String get language => 'ភាសា';

  @override
  String get languageSoon => 'ឆាប់ៗនេះ';

  @override
  String get backToMenu => 'ត្រឡប់ទៅម៉ឺនុយមេ';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · កំណែ $version';
  }

  @override
  String get tutorial => 'មេរៀនណែនាំ';

  @override
  String get openTutorial => 'បើកមេរៀនណែនាំ';

  @override
  String get skip => 'រំលង';

  @override
  String get start => 'ចាប់ផ្ដើម';

  @override
  String get tutorialWrong => 'មិនទាន់ទេ សូមចុចម្ដងទៀត។';

  @override
  String get tutorialWell => 'ល្អណាស់!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ចុចដើម្បីដាក់',
      'pair': 'ជាប់គ្នាច្រើនបំផុតពីរ',
      'lineFull': 'ផ្កាយពាក់កណ្ដាល ព្រះច័ន្ទពាក់កណ្ដាល',
      'constraint': 'សញ្ញា = និង ×',
      'other': 'អ្នករួចរាល់ហើយ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'រាល់ពេលចុចប្រអប់ វានឹងប្ដូរ៖ ទទេ → ផ្កាយ → ព្រះច័ន្ទ។ ដាក់ផ្កាយមួយក្នុងប្រអប់ដែលភ្លឺ។',
      'pair': 'ក្នុងជួរដេក ឬជួរឈរ មិនអាចមាននិមិត្តសញ្ញាដូចគ្នាបីជាប់គ្នាទេ។ បើជាប់គាំង តម្រុយនឹងជួយ៖ ចុចប៊ូតុងតម្រុយខាងក្រោម។',
      'lineFull': 'ជួរដេក និងជួរឈរនីមួយៗមានផ្កាយ 3 និងព្រះច័ន្ទ 3។ ជួរនេះមានព្រះច័ន្ទទីបួនដាក់ខុស។ ត្រឡប់វិញនឹងត្រឡប់ជំហានចុងក្រោយរបស់អ្នក៖ ចុចប៊ូតុងត្រឡប់វិញ។',
      'constraint': 'ប្រអប់ភ្ជាប់ដោយ = គឺដូចគ្នា ប្រអប់ភ្ជាប់ដោយ × គឺខុសគ្នា។ ជំហានពីរចុងក្រោយរបស់អ្នកមានកំហុស។ គ្មានកំហុសនាំក្ដារត្រឡប់ទៅពេលដែលវាត្រឹមត្រូវទាំងស្រុងចុងក្រោយ៖ ចុចប៊ូតុងគ្មានកំហុស។',
      'other': 'ល្បែងផ្គុំនីមួយៗដោះស្រាយបានដោយតក្កវិជ្ជាតែប៉ុណ្ណោះ គ្មានការទាយ។ តម្រុយ ត្រឡប់វិញ និងគ្មានកំហុសនៅជាមួយអ្នកគ្រប់កម្រិត។ រីករាយលេង!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'តម្រុយបង្ហាញជំហានបន្ទាប់ និងមូលហេតុ៖ ព្រះច័ន្ទទីបីមិនអាចនៅក្បែរព្រះច័ន្ទពីរដែលបានសម្គាល់ទេ។ ដាក់ផ្កាយមួយក្នុងប្រអប់ដែលភ្លឺ។',
      'lineFull': 'បានត្រឡប់ព្រះច័ន្ទវិញ។ ជួរនេះមានព្រះច័ន្ទ 3 រួចហើយ តើប្រអប់ចុងក្រោយត្រូវជាអ្វី?',
      'constraint': 'បានត្រឡប់ជំហានខុសវិញ។ ប្រអប់ក្បែរជាព្រះច័ន្ទ ហើយមាន = នៅចន្លោះ តើប្រអប់ដែលភ្លឺត្រូវជាអ្វី?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'ជំនួយ និងរង្វាន់';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'កម្រិតនីមួយៗឥតគិតថ្លៃ៖ តម្រុយ $hints, ត្រឡប់ $undos។';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'រៀងរាល់ $every កម្រិត ការដោះស្រាយលើកដំបូងផ្ដល់តម្រុយ +$hints និងត្រឡប់ +$undos។';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'ពេលការប្រើឥតគិតថ្លៃ និងសិទ្ធិអស់ ជំនួយត្រូវចំណាយធូលីផ្កាយ៖ តម្រុយ $hint, ត្រឡប់ $undo, គ្មានកំហុស $rewind។ អាចទិញទុកមុនក្នុងផ្ទាំងជំនួយនៃហាងផងដែរ។';
  }

  @override
  String get helperRuleCheck =>
      'គ្មានកំហុសមិនពិនិត្យក្ដារដដែលពីរដងទេ។ សូមដើរជំហានថ្មីមុនប្រើម្ដងទៀត។';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'ដោះស្រាយកម្រិតថ្មីលើកដំបូង ទទួលធូលីផ្កាយ៖ $reward ហើយបើគ្មានតម្រុយ បន្ថែម +$bonus។ កម្រិតបញ្ហាប្រឈមផ្ដល់ $multiplier ដង។';
  }

  @override
  String get statsTitle => 'ស្ថិតិ';

  @override
  String get statSolved => 'បានដោះស្រាយ';

  @override
  String get statBest => 'ពេលល្អបំផុត';

  @override
  String get statAverage => 'មធ្យម';

  @override
  String get statNoHints => 'ដោះស្រាយគ្មានតម្រុយ';

  @override
  String get statLevel => 'កម្រិតបច្ចុប្បន្ន';

  @override
  String get statTotal => 'ពេលសរុប';

  @override
  String get statHintsUsed => 'តម្រុយបានប្រើ';

  @override
  String get statFewestMoves => 'ជំហានតិចបំផុត';

  @override
  String get statAverageMoves => 'ជំហានមធ្យម';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (កម្រិត $level)';
  }

  @override
  String get newRecord => 'កំណត់ត្រាថ្មី!';

  @override
  String get record => 'កំណត់ត្រា';

  @override
  String get statsEmpty =>
      'មិនទាន់មានកម្រិតដែលបានដោះស្រាយទេ។ ស្ថិតិរបស់អ្នកនឹងបង្ហាញនៅទីនេះក្រោយកម្រិតដំបូង។';

  @override
  String get rule1 =>
      'ដាក់ផ្កាយ ឬព្រះច័ន្ទក្នុងប្រអប់នីមួយៗ។ ការចុចនីមួយៗប្ដូរវា៖ ទទេ → ផ្កាយ → ព្រះច័ន្ទ → ទទេ។';

  @override
  String get rule2 =>
      'ក្នុងជួរដេក ឬជួរឈរ និមិត្តសញ្ញាដូចគ្នាជាប់គ្នាបានច្រើនបំផុតពីរ។';

  @override
  String get rule3 => 'ជួរដេក និងជួរឈរនីមួយៗមានផ្កាយ 3 និងព្រះច័ន្ទ 3។';

  @override
  String get rule4 =>
      'ប្រអប់ភ្ជាប់ដោយ = ត្រូវដូចគ្នា ប្រអប់ភ្ជាប់ដោយ × ត្រូវខុសគ្នា។';

  @override
  String get rule5 =>
      'ល្បែងផ្គុំនីមួយៗអាចដោះស្រាយដោយតក្កវិជ្ជាតែប៉ុណ្ណោះ គ្មានការទាយ។ បើជាប់គាំង តម្រុយបង្ហាញជំហានបន្ទាប់ និងមូលហេតុ។';

  @override
  String get hintThreeInARow =>
      'និមិត្តសញ្ញាដូចគ្នាបីមិនអាចជាប់គ្នាទេ។ សូមប្ដូរប្រអប់ដែលបានសម្គាល់មួយ។';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ជួរដេក',
      'other': 'ជួរឈរ',
    });
    return 'ជួរដេក និងជួរឈរនីមួយៗត្រូវមានផ្កាយ 3 និងព្រះច័ន្ទ 3។ $_temp0ដែលបានសម្គាល់មាននិមិត្តសញ្ញានេះច្រើនពេក។';
  }

  @override
  String get hintSameBroken => 'ប្រអប់ភ្ជាប់ដោយ = ត្រូវមាននិមិត្តសញ្ញាដូចគ្នា។';

  @override
  String get hintDifferentBroken =>
      'ប្រអប់ភ្ជាប់ដោយ × ត្រូវមាននិមិត្តសញ្ញាខុសគ្នា។';

  @override
  String get hintWrongCell =>
      'ប្រអប់ដែលបានសម្គាល់ខុស។ ឥឡូវគ្មានច្បាប់ណាត្រូវបំពានទេ ប៉ុន្តែជាមួយនិមិត្តសញ្ញានេះ មិនអាចដោះស្រាយល្បែងផ្គុំបានទេ។ សូមលុបប្រអប់។';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    return 'ប្រអប់ដែលបានសម្គាល់ត្រូវជា$_temp0។';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    return 'មាន$_temp0ពីរជាប់គ្នា។ បីជាប់គ្នាមិនបានទេ ដូច្នេះប្រអប់ដែលបានសម្គាល់ត្រូវជា$_temp1។';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    return 'រវាង$_temp0ពីរ មានប្រអប់ទទេតែមួយ។ បើដាក់$_temp1នៅទីនោះ នឹងជាប់គ្នាបី ដូច្នេះប្រអប់ដែលបានសម្គាល់ត្រូវជា$_temp2។';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    return 'សញ្ញា = មានន័យថាប្រអប់ទាំងពីរដូចគ្នា។ ប្រអប់ក្បែរជា$_temp0 ដូច្នេះប្រអប់ដែលបានសម្គាល់ក៏ត្រូវជា$_temp1ដែរ។';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    return 'សញ្ញា × មានន័យថាប្រអប់ទាំងពីរខុសគ្នា។ ប្រអប់ក្បែរជា$_temp0 ដូច្នេះប្រអប់ដែលបានសម្គាល់ត្រូវជា$_temp1។';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ជួរដេក',
      'other': 'ជួរឈរ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    return '$_temp0នេះមាន$_temp1 3 រួចហើយ។ ប្រអប់ដែលនៅសល់ត្រូវជា$_temp2។';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ជួរដេក',
      'other': 'ជួរឈរ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ផ្កាយ',
      'other': 'ព្រះច័ន្ទ',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'ជួរដេក',
      'other': 'ជួរឈរ',
    });
    return 'គ្រប់វិធីបំពេញ$_temp0នេះតាមច្បាប់ ប្រអប់ដែលបានសម្គាល់តែងតែជា$_temp1។ សូមគិតពីប្រអប់ទទេ និងសញ្ញានៃ$_temp2នោះរួមគ្នា។';
  }

  @override
  String get daily => 'ល្បែងប្រចាំថ្ងៃ';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'ល្បែងប្រចាំថ្ងៃ · $difficulty';
  }

  @override
  String get continueDaily => 'បន្តល្បែងប្រចាំថ្ងៃ';

  @override
  String todaysRanking(int rank) {
    return 'ចំណាត់ថ្នាក់ថ្ងៃនេះ · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'ល្បែងថ្មីក្នុងរយៈពេល $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ម៉ោង $minutes នាទី';
  }

  @override
  String get difficultyEasy => 'ងាយ';

  @override
  String get difficultyMedium => 'មធ្យម';

  @override
  String get difficultyHard => 'ពិបាក';

  @override
  String get dailyLabel => 'ប្រចាំថ្ងៃ';

  @override
  String get dailyStartBody =>
      'មានតែការសាកល្បងលើកដំបូងរបស់អ្នកប៉ុណ្ណោះដែលរាប់។ នាឡិកាឈប់ពេលអ្នកចាកចេញពីល្បែង។';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'ជំនួយក្នុងល្បែងនេះ៖ តម្រុយ ×$hints, ត្រឡប់វិញ ×$undos។ គ្មាន គ្មានកំហុស។';
  }

  @override
  String get dailyStart => 'ចាប់ផ្ដើម';

  @override
  String get dailyOfflineTitle => 'គ្មានអ៊ីនធឺណិត';

  @override
  String get dailyOfflineBody =>
      'ល្បែងប្រចាំថ្ងៃត្រូវការអ៊ីនធឺណិត។ សូមសាកម្ដងទៀតពេលអ្នកភ្ជាប់អ៊ីនធឺណិត។';

  @override
  String get dailyNotReady =>
      'ល្បែងថ្ងៃនេះមិនទាន់រួចរាល់ទេ។ សូមសាកម្ដងទៀតបន្តិចក្រោយ។';

  @override
  String get dailyClosed =>
      'ល្បែងនៃថ្ងៃនេះបានបិទហើយ។ ល្បែងបន្ទាប់ចាប់ផ្ដើមនៅ 00:00 UTC។';

  @override
  String get dailyFailed => 'មានបញ្ហាអ្វីមួយ។ សូមសាកម្ដងទៀតបន្តិចក្រោយ។';

  @override
  String get dailyHelperUsedUp => 'ជំនួយនេះអស់ហើយសម្រាប់ល្បែងថ្ងៃនេះ។';

  @override
  String get profileNameTitle => 'ឈ្មោះប្រវត្តិរូប';

  @override
  String profileNameBody(int min, int max) {
    return 'អ្នកផ្សេងឃើញឈ្មោះនេះលើតារាងពិន្ទុ។ អក្សរ ឬលេខ $min–$max តួ ដកឃ្លាមួយរវាងពាក្យ។';
  }

  @override
  String get profileNameHint => 'ឈ្មោះរបស់អ្នក';

  @override
  String get profileNameInvalid => 'ឈ្មោះនេះមិនត្រូវតាមច្បាប់ទេ។';

  @override
  String get save => 'រក្សាទុក';

  @override
  String get dailySending => 'កំពុងផ្ញើលទ្ធផលរបស់អ្នក…';

  @override
  String get dailySendFailed =>
      'មិនអាចផ្ញើលទ្ធផលរបស់អ្នកបានទេ។ វានឹងត្រូវផ្ញើពេលអ្នកភ្ជាប់អ៊ីនធឺណិត។';

  @override
  String get retry => 'សាកម្ដងទៀត';

  @override
  String dailyYourRank(int rank, int players) {
    return 'ចំណាត់ថ្នាក់អ្នក៖ $rank ក្នុងចំណោម $players';
  }

  @override
  String get leaderboard => 'តារាងពិន្ទុ';

  @override
  String get leaderboardToday => 'ថ្ងៃនេះ';

  @override
  String get leaderboardYesterday => 'ម្សិលមិញ';

  @override
  String get leaderboardNote => 'ថ្ងៃប្ដូរនៅម៉ោង 00:00 UTC';

  @override
  String get leaderboardEmpty => 'មិនទាន់មាននរណាដោះស្រាយវានៅឡើយ។';

  @override
  String get leaderboardNotPlayed => 'អ្នកមិនបានដោះស្រាយល្បែងនៃថ្ងៃនេះទេ។';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'រង្វាន់សម្រាប់ 3 នាក់ដំបូង៖ ធូលីផ្កាយ $first / $second / $third';
  }

  @override
  String get streakTitle => 'ស៊េរីប្រចាំថ្ងៃ';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ថ្ងៃ',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'ការបង្កក៖ $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'ដោះស្រាយល្បែងប្រចាំថ្ងៃរៀងរាល់ថ្ងៃ ដើម្បីបង្កើនស៊េរី។ ការបង្កកការពារថ្ងៃដែលខកខាន ប៉ុន្តែមិនបូកចូលស៊េរីទេ។ រៀងរាល់ $week ថ្ងៃ អ្នកទទួលបានធូលីផ្កាយ +$bonus។';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'ដោះស្រាយល្បែងប្រចាំថ្ងៃ $solves ទៀត ដើម្បីទទួលបានការបង្កកមួយ។';
  }

  @override
  String get streakFreezeFull =>
      'ការបង្កករបស់អ្នកពេញហើយ។ ការបង្កកថ្មីចាប់ផ្ដើមប្រមូលពេលអ្នកប្រើមួយ។';

  @override
  String get prizeTitle => 'សូមអបអរ!';

  @override
  String prizeBody(int rank, int dust) {
    return 'អ្នកបានចំណាត់ថ្នាក់ #$rank ក្នុងល្បែងប្រចាំថ្ងៃម្សិលមិញ! ធូលីផ្កាយ +$dust';
  }

  @override
  String get freezeName => 'ការបង្កកស៊េរី';

  @override
  String freezeInfo(int max) {
    return 'រក្សាស៊េរីប្រចាំថ្ងៃរបស់អ្នកពេលខកខានមួយថ្ងៃ។ អ្នកអាចមានច្រើនបំផុត $max។';
  }

  @override
  String get freezeBuy => 'ទិញ';

  @override
  String freezeConfirm(int price) {
    return 'ទិញការបង្កកស៊េរី 1 ដោយធូលីផ្កាយ $price?';
  }

  @override
  String get freezeBought => 'បានទិញការបង្កកស៊េរី។';

  @override
  String get profileName => 'ឈ្មោះប្រវត្តិរូប';

  @override
  String get change => 'ប្ដូរ';

  @override
  String freezeFull(int max) {
    return 'អ្នកអាចមានការបង្កកច្រើនបំផុត $max។';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'ភ្ជាប់';

  @override
  String get linkedGooglePlay => 'បានភ្ជាប់';

  @override
  String get linkedGooglePlayDone =>
      'ប្រវត្តិរូបរបស់អ្នកបានភ្ជាប់ជាមួយ Google Play។ ភ្ជាប់នៅលើទូរសព្ទថ្មីផងដែរ ហើយឈ្មោះ ស៊េរី និងវឌ្ឍនភាពរបស់អ្នកនឹងមកជាមួយ។';

  @override
  String get linkedGooglePlaySwitched =>
      'បានប្ដូរទៅប្រវត្តិរូបនៃគណនី Google Play នេះ។';

  @override
  String get linkFailed =>
      'មិនអាចភ្ជាប់ជាមួយ Google Play បានទេ។ សូមសាកម្ដងទៀត។';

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
  String get unlinkTitle => 'ផ្ដាច់ Google Play?';

  @override
  String get unlinkBody =>
      'វឌ្ឍនភាពរបស់អ្នកនៅលើទូរសព្ទនេះ។ ការរក្សាទុកលើពពក ឈ្មោះ និងស៊េរីនៅជាមួយគណនី Google Play។ ដើម្បីប្ដូរគណនី សូមប្ដូរគណនីក្នុងកម្មវិធី Play Games ជាមុនសិន រួចចុច ភ្ជាប់ នៅទីនេះម្ដងទៀត។';

  @override
  String get unlink => 'ផ្ដាច់';

  @override
  String get unlinkDone => 'បានផ្ដាច់ Google Play។';

  @override
  String get adFreeActive => 'គ្មានពាណិជ្ជកម្ម';

  @override
  String get redeemCode => 'ប្ដូរកូដ';

  @override
  String get redeemCodeBody =>
      'វាយកូដដែលអ្នកបានទទួល។ កូដនីមួយៗប្រើបានម្ដងក្នុងមួយគណនី។';

  @override
  String get redeem => 'ប្ដូរ';

  @override
  String get codeInvalid => 'កូដនេះមិនត្រឹមត្រូវទេ។ សូមពិនិត្យអក្សរ។';

  @override
  String get codeAlreadyUsed => 'អ្នកបានប្រើកូដនេះរួចហើយ។';

  @override
  String get codeUsedUp => 'កូដនេះត្រូវបានប្រើអស់ហើយ។';

  @override
  String get codeExpired => 'កូដនេះផុតកំណត់ហើយ។';

  @override
  String get codeOffline => 'ការប្ដូរកូដត្រូវការអ៊ីនធឺណិត។';

  @override
  String get codeRedeemed => 'បានប្ដូរកូដ';

  @override
  String codeRewardDust(int dust) {
    return 'ធូលីផ្កាយ +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'បានដកពាណិជ្ជកម្មចេញ';

  @override
  String codeRewardItem(String name) {
    return 'ថ្មី៖ $name';
  }

  @override
  String get codeRewardNothingNew => 'អ្នកមានអ្វីៗដែលកូដនេះផ្ដល់ឱ្យរួចហើយ។';

  @override
  String get codeAdFreeLinkTip =>
      'ភ្ជាប់ Google Play (ការកំណត់) ហើយការលេងគ្មានពាណិជ្ជកម្មនឹងមកជាមួយទូរសព្ទថ្មី។';

  @override
  String get shopDust => 'ធូលី';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'ធូលីផ្កាយ $dustString';
  }

  @override
  String dustBonus(int percent) {
    return 'ច្រើនជាង $percent%';
  }

  @override
  String get removeAds => 'ដកពាណិជ្ជកម្មចេញ';

  @override
  String get removeAdsBody =>
      'គ្មានពាណិជ្ជកម្មរវាងកម្រិតទៀតទេ។ នៅជាមួយគណនី Google របស់អ្នក ទាំងលើទូរសព្ទថ្មី។';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'បានបន្ថែមធូលីផ្កាយ $dustString។';
  }

  @override
  String get storePending =>
      'ការបង់ប្រាក់កំពុងរង់ចាំ។ វានឹងត្រូវបន្ថែមភ្លាមៗពេលជោគជ័យ។';

  @override
  String get storeFailed => 'ការទិញមិនបានសម្រេចទេ។ សូមសាកម្ដងទៀត។';

  @override
  String get storeUnavailable =>
      'ការទិញមិនអាចប្រើបានឥឡូវនេះទេ។ សូមប្រាកដថា Google Play Store បានដំឡើង និងធ្វើបច្ចុប្បន្នភាព។';

  @override
  String get dailyReminder => 'ការរំលឹកប្រចាំថ្ងៃ';

  @override
  String get reminderTitle => 'ល្បែងប្រចាំថ្ងៃថ្មីរួចរាល់ហើយ';

  @override
  String get reminderBody => 'ល្បែងថ្ងៃនេះកំពុងរង់ចាំអ្នក។';

  @override
  String reminderBodyStreak(int count) {
    return 'បន្តស៊េរី $count ថ្ងៃរបស់អ្នក!';
  }

  @override
  String get reminderAskTitle => 'រំលឹកអ្នកថ្ងៃស្អែក?';

  @override
  String get reminderAskBody =>
      'យើងអាចផ្ញើការជូនដំណឹងពេលល្បែងប្រចាំថ្ងៃបន្ទាប់រួចរាល់។ អ្នកអាចបិទវាក្នុងការកំណត់គ្រប់ពេល។';

  @override
  String get reminderAskYes => 'បាទ/ចាស រំលឹកខ្ញុំ';

  @override
  String get reminderAskNo => 'មិនមែនឥឡូវ';

  @override
  String get reminderDenied =>
      'ការជូនដំណឹងសម្រាប់កម្មវិធីនេះត្រូវបានបិទ។ អ្នកអាចអនុញ្ញាតក្នុងការកំណត់ទូរសព្ទ។';

  @override
  String get cloudSaveTitle => 'រកឃើញការរក្សាទុកលើពពក';

  @override
  String get cloudSaveBody =>
      'គណនី Google Play នេះមានវឌ្ឍនភាពផ្សេងដែលបានរក្សាទុក។ តើអ្នកចង់រក្សាមួយណា? មួយទៀតនឹងត្រូវជំនួស។';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'ពពក៖ កម្រិត $level · ធូលីផ្កាយ $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'ទូរសព្ទនេះ៖ កម្រិត $level · ធូលីផ្កាយ $dust';
  }

  @override
  String get cloudSaveUseCloud => 'ពពក';

  @override
  String get cloudSaveUsePhone => 'ទូរសព្ទនេះ';

  @override
  String cloudSaveRestored(int level) {
    return 'បានផ្ទុកការរក្សាទុកលើពពក៖ កម្រិត $level។';
  }

  @override
  String get deleteAccount => 'លុបគណនីរបស់ខ្ញុំ';

  @override
  String get deleteAccountTitle => 'លុបគណនីរបស់អ្នក?';

  @override
  String get deleteAccountBody =>
      'ឈ្មោះប្រវត្តិរូប ស៊េរី ការរក្សាទុកលើពពក និងជួរលើតារាងពិន្ទុរបស់អ្នកនឹងត្រូវលុប។ វឌ្ឍនភាពកម្រិត និងធូលីផ្កាយនៅលើទូរសព្ទនេះ។ មិនអាចត្រឡប់វិញបានទេ។';

  @override
  String get deleteAccountDone => 'គណនីរបស់អ្នកត្រូវបានលុប។';

  @override
  String get delete => 'លុប';

  @override
  String dailyServerError(String code) {
    return 'មានបញ្ហានៅលើម៉ាស៊ីនមេ ($code)។ សូមសាកម្ដងទៀតបន្តិចក្រោយ។';
  }
}
