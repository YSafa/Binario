// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get subtitle => 'ვარსკვლავებისა და მთვარეების ლოგიკური თავსატეხი';

  @override
  String get play => 'თამაში';

  @override
  String get continueGame => 'გაგრძელება';

  @override
  String get howToPlay => 'როგორ ვითამაშოთ';

  @override
  String get ok => 'კარგი';

  @override
  String get back => 'უკან';

  @override
  String level(int n) {
    return 'დონე $n';
  }

  @override
  String playLevel(int n) {
    return 'თამაში · დონე $n';
  }

  @override
  String continueLevel(int n) {
    return 'გაგრძელება · დონე $n';
  }

  @override
  String get levels => 'დონეები';

  @override
  String get levelNotSolved => 'ჯერ არ არის ამოხსნილი';

  @override
  String get levelNoRecord =>
      'ამ დონეს ჯერ რეკორდი არ აქვს. ხელახლა ამოხსენით და აქ გამოჩნდება.';

  @override
  String get recordTime => 'საუკეთესო დრო';

  @override
  String get recordMoves => 'ყველაზე ცოტა სვლა';

  @override
  String get recordNoHints => 'მინიშნებების გარეშე';

  @override
  String get yes => 'დიახ';

  @override
  String get no => 'არა';

  @override
  String get cancel => 'გაუქმება';

  @override
  String get abandonTitle => 'დაუსრულებელი დონე';

  @override
  String abandonBody(int unfinished, int next) {
    return 'დონე $unfinished დაუსრულებელია. დავტოვოთ და გავხსნათ დონე $next? დაუსრულებელი დონის პროგრესი დაიკარგება.';
  }

  @override
  String get challenge => 'გამოწვევა ✦';

  @override
  String get challengeBody =>
      'ეს დონე ცოტა მეტ ფიქრს მოითხოვს: შეიძლება მთელი მწკრივის ან სვეტის ერთდროულად დანახვა დაგჭირდეთ.';

  @override
  String get time => 'დრო';

  @override
  String get moves => 'სვლები';

  @override
  String get levelLabel => 'დონე';

  @override
  String get hints => 'მინიშნებები';

  @override
  String get winTitle => 'თავსატეხი ამოხსნილია';

  @override
  String get nextLevel => 'შემდეგი დონე';

  @override
  String get mainMenu => 'მთავარი მენიუ';

  @override
  String get hint => 'მინიშნება';

  @override
  String get hintTitle => 'მინიშნება';

  @override
  String get hintMistakeTitle => 'შეცდომაა';

  @override
  String get applyHint => 'დასმა';

  @override
  String get clearCell => 'წაშლა';

  @override
  String get close => 'დახურვა';

  @override
  String get undo => 'დაბრუნება';

  @override
  String get restart => 'თავიდან';

  @override
  String get rewind => 'უშეცდომოდ';

  @override
  String get dust => 'ვარსკვლავის მტვერი';

  @override
  String get token => 'ჟეტონი';

  @override
  String get free => 'უფასო';

  @override
  String get shop => 'მაღაზია';

  @override
  String get shopThemes => 'თემები';

  @override
  String get shopStars => 'ვარსკვლავები';

  @override
  String get shopMoons => 'მთვარეები';

  @override
  String get shopColors => 'ფერები';

  @override
  String get helpers => 'დამხმარეები';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'მინიშნება',
      'undo': 'დაბრუნება',
      'other': 'უშეცდომოდ',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'აჩვენებს შემდეგ ნაბიჯს და მიზეზს; თუ დაფაზე შეცდომაა, ჯერ მას.',
      'undo': 'აბრუნებს თქვენს ბოლო სვლას.',
      'other': 'აბრუნებს დაფას ბოლოს სრულად სწორ მდგომარეობაში და აუქმებს შემდგომ სვლებს.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'გაქვთ: $n';
  }

  @override
  String get all => 'ყველა';

  @override
  String get confirmPurchase => 'ყიდვა';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'ყიდვა · $count × $name · მტვერი: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name ვარსკვლავის მტვრით: $price. დაადასტურებთ?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'დაემატა: $count × $name.';
  }

  @override
  String get colorFor => 'ფერი:';

  @override
  String get forStars => 'ვარსკვლავები';

  @override
  String get forMoons => 'მთვარეები';

  @override
  String get usedOnStars => 'ვარსკვლავებზე';

  @override
  String get usedOnMoons => 'მთვარეებზე';

  @override
  String usedOn(String where) {
    return 'გამოიყენება $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'მთვარეებზე',
      'other': 'ვარსკვლავებზე',
    });
    return 'ეს ფერი გამოიყენება $_temp0. ვარსკვლავები და მთვარეები ერთი ფერის ვერ იქნება.';
  }

  @override
  String get inventory => 'ინვენტარი';

  @override
  String get inUse => 'გამოიყენება';

  @override
  String get owned => 'თქვენია';

  @override
  String get use => 'გამოყენება';

  @override
  String buyFor(int price) {
    return 'ყიდვა · ვარსკვლავის მტვერი: $price';
  }

  @override
  String get bought => 'ნაყიდია და გამოიყენება.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'იერი: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'ღამე',
      'sunset': 'მზის ჩასვლა',
      'ocean': 'ოკეანე',
      'forest': 'ტყე',
      'lavender': 'ლავანდა',
      'aurora': 'ჩრდილოეთის ციალი',
      'desert': 'უდაბნო',
      'glacier': 'მყინვარი',
      'nebula': 'გალაქტიკა',
      'coral': 'რიფი',
      'midnight': 'შუაღამე',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'მზე',
      'nova': 'ნაპერწკალი',
      'polar': 'პოლარული',
      'vega': 'ვეგა',
      'halo': 'შარავანდი',
      'aurora': 'განთიადი',
      'comet': 'კომეტა',
      'zenith': 'ზენიტი',
      'ember': 'ნაკვერჩხალი',
      'astra': 'ასტრა',
      'lyra': 'ქნარი',
      'sirius': 'სირიუსი',
      'dawn': 'ცისკარი',
      'pulse': 'პულსი',
      'prism': 'პრიზმა',
      'cosmos': 'კოსმოსი',
      'flare': 'ალი',
      'arctic': 'ყინვა',
      'lotus': 'ლოტოსი',
      'ion': 'იონი',
      'crown': 'გვირგვინი',
      'echo': 'ექო',
      'orbit': 'ორბიტა',
      'radiant': 'ბრწყინვა',
      'solstice': 'ბუნიობა',
      'mirage': 'მირაჟი',
      'nebula': 'ნისლეული',
      'photon': 'ფოტონი',
      'celeste': 'ცა',
      'equinox': 'დღეღამტოლობა',
      'lumen': 'სინათლე',
      'quasar': 'კვაზარი',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'ნამგალი',
      'dusk': 'შებინდება',
      'eclipse': 'დაბნელება',
      'tide': 'მოქცევა',
      'selene': 'სავსე მთვარე',
      'noctis': 'სიბნელე',
      'crescent': 'კრატერი',
      'velvet': 'ხავერდი',
      'indigo': 'ღამის ლურჯი',
      'twilight': 'საღამო',
      'dream': 'სიზმარი',
      'misty': 'ნისლიანი',
      'opal': 'ოპალი',
      'bluehour': 'ლურჯი საათი',
      'iris': 'ზამბახი',
      'astral': 'ვარსკვლავიანი',
      'rosemoon': 'ვარდისფერი მთვარე',
      'coral': 'მარჯანი',
      'blush': 'სიწითლე',
      'amethyst': 'ამეთვისტო',
      'lavender': 'მარმარილო',
      'marine': 'ზღვა',
      'lagoon': 'ყურე',
      'mint': 'ნიავი',
      'jade': 'ნეფრიტი',
      'pearl': 'მარგალიტი',
      'frost': 'ჭირხლი',
      'silver': 'ვერცხლი',
      'cloud': 'ბამბა',
      'moonstone': 'მთვარის ქვა',
      'horizon': 'ჰორიზონტი',
      'aether': 'ეთერი',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'ოქროსფერი',
      'cb692f6': 'იისფერი',
      'cfde047': 'ლიმონი',
      'cfbbf24': 'მზესუმზირა',
      'cf59e0b': 'ქარვა',
      'cd97706': 'თაფლი',
      'cfdba74': 'ატამი',
      'cfb923c': 'მანდარინი',
      'cf97316': 'ნარინჯისფერი',
      'cff8a5b': 'ორაგული',
      'cfb7185': 'ვარდი',
      'cfda4af': 'ფერმკრთალი ვარდისფერი',
      'cf472b6': 'ვარდისფერი',
      'cf0abfc': 'ორქიდეა',
      'ce879f9': 'ფუქსია',
      'cd8b4fe': 'იასამანი',
      'cc084fc': 'ამეთვისტო',
      'ca78bfa': 'ია',
      'c8b5cf6': 'ყურძენი',
      'ca5b4fc': 'ღრუბელი',
      'c818cf8': 'საცხვრისა',
      'c7c83fd': 'ზამბახი',
      'c6366f1': 'ინდიგო',
      'c93c5fd': 'ყინულისფერი',
      'c60a5fa': 'ცისფერი',
      'c38bdf8': 'ზღვისფერი',
      'c0ea5e9': 'საფირონი',
      'c67e8f9': 'აკვამარინი',
      'c22d3ee': 'ფირუზი',
      'c5eead4': 'წყლის მწვანე',
      'c2dd4bf': 'ლაგუნა',
      'c14b8a6': 'ლურჯ-მწვანე',
      'c6ee7b7': 'პიტნა',
      'c86efac': 'ღივი',
      'ca3e635': 'ლაიმი',
      'cbef264': 'ფისტა',
      'cd9f99d': 'ჩაის მწვანე',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x ვარსკვლავის მტვერი · რეკლამის ნახვა';

  @override
  String dustAdOffer(int dust) {
    return 'რეკლამის ნახვა +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'მიიღეთ ვარსკვლავის მტვერი: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'ჯილდო გაორმაგდა: ვარსკვლავის მტვერი +$dust.';
  }

  @override
  String get adUnavailable => 'რეკლამა ახლა ვერ ჩაიტვირთა. ცოტა ხანში სცადეთ.';

  @override
  String get privacyOptions => 'კონფიდენციალურობის პარამეტრები';

  @override
  String get notEnoughDust =>
      'ვარსკვლავის მტვერი არ გყოფნით. მეტის მისაღებად ამოხსენით დონეები.';

  @override
  String get noMistakes => 'შეცდომა არ არის, თქვენი დაფა სწორ გზაზეა.';

  @override
  String get alreadyChecked =>
      'ეს დაფა უკვე შეამოწმეთ. ჯერ ახალი სვლა გააკეთეთ.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'ვარსკვლავის მტვერი: $dust · მინიშნებები: $hintTokens · დაბრუნებები: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'მინიშნებები +$hints, დაბრუნებები +$undos';
  }

  @override
  String get settings => 'პარამეტრები';

  @override
  String get sfxVolume => 'ხმოვანი ეფექტები';

  @override
  String get darkTheme => 'მუქი თემა';

  @override
  String get vibration => 'ვიბრაცია';

  @override
  String get language => 'ენა';

  @override
  String get languageSoon => 'მალე';

  @override
  String get backToMenu => 'მთავარ მენიუში დაბრუნება';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · ვერსია $version';
  }

  @override
  String get tutorial => 'სახელმძღვანელო';

  @override
  String get openTutorial => 'სახელმძღვანელოს გახსნა';

  @override
  String get skip => 'გამოტოვება';

  @override
  String get start => 'დაწყება';

  @override
  String get tutorialWrong => 'ჯერ არა, კიდევ ერთხელ შეეხეთ.';

  @override
  String get tutorialWell => 'შესანიშნავია!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'შეეხეთ და დასვით',
      'pair': 'გვერდიგვერდ მაქსიმუმ ორი',
      'lineFull': 'ნახევარი ვარსკვლავი, ნახევარი მთვარე',
      'constraint': 'ნიშნები = და ×',
      'other': 'მზად ხართ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'უჯრაზე ყოველი შეხება ცვლის მას: ცარიელი → ვარსკვლავი → მთვარე. დასვით ვარსკვლავი მანათობელ უჯრაში.',
      'pair': 'მწკრივში ან სვეტში სამი ერთნაირი ნიშანი გვერდიგვერდ ვერ იქნება. თუ გაიჭედეთ, მინიშნება დაგეხმარებათ: დააჭირეთ ქვემოთ მინიშნების ღილაკს.',
      'lineFull': 'ყოველ მწკრივსა და სვეტში 3 ვარსკვლავი და 3 მთვარეა. ამ მწკრივში შეცდომით მეოთხე მთვარე დაისვა. დაბრუნება აბრუნებს თქვენს ბოლო სვლას: დააჭირეთ დაბრუნების ღილაკს.',
      'constraint': '= ნიშნით დაკავშირებული უჯრები ერთნაირია, × ნიშნით დაკავშირებული განსხვავებული. თქვენს ბოლო ორ სვლაში შეცდომაა. უშეცდომოდ აბრუნებს დაფას ბოლოს სრულად სწორ მდგომარეობაში: დააჭირეთ ღილაკს უშეცდომოდ.',
      'other': 'ყოველი თავსატეხი მხოლოდ ლოგიკით იხსნება, გამოცნობის გარეშე. მინიშნება, დაბრუნება და უშეცდომოდ ყველა დონეზე თქვენთანაა. ისიამოვნეთ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'მინიშნება აჩვენებს შემდეგ ნაბიჯს და მიზეზს: მონიშნული ორი მთვარის გვერდით მესამე მთვარე ვერ იქნება. დასვით ვარსკვლავი მანათობელ უჯრაში.',
      'lineFull': 'მთვარე დაბრუნდა. ამ მწკრივში უკვე 3 მთვარეა; რა უნდა იყოს ბოლო უჯრაში?',
      'constraint': 'არასწორი სვლები დაბრუნდა. მეზობელი უჯრა მთვარეა და შუაში = დგას; რა უნდა იყოს მანათობელ უჯრაში?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'დამხმარეები და ჯილდოები';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'ყოველ დონეზე უფასოდ: მინიშნებები $hints, დაბრუნებები $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'ყოველ $every დონეზე პირველი ამოხსნა გაძლევთ მინიშნებებს +$hints და დაბრუნებებს +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'როცა უფასო გამოყენებები და ჟეტონები ამოიწურება, დამხმარეები ვარსკვლავის მტვერი ღირს: მინიშნება $hint, დაბრუნება $undo, უშეცდომოდ $rewind. მათი წინასწარ ყიდვა მაღაზიის დამხმარეების ჩანართშიც შეიძლება.';
  }

  @override
  String get helperRuleCheck =>
      'უშეცდომოდ ერთსა და იმავე დაფას ორჯერ არ ამოწმებს; ხელახლა გამოყენებამდე ახალი სვლა გააკეთეთ.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'ახალი დონის პირველი ამოხსნა გაძლევთ ვარსკვლავის მტვერს: $reward, მინიშნებების გარეშე კი კიდევ +$bonus. გამოწვევის დონეებზე ჯილდო $multiplier-ჯერ მეტია.';
  }

  @override
  String get statsTitle => 'სტატისტიკა';

  @override
  String get statSolved => 'ამოხსნილი';

  @override
  String get statBest => 'საუკეთესო დრო';

  @override
  String get statAverage => 'საშუალო';

  @override
  String get statNoHints => 'მინიშნებების გარეშე ამოხსნილი';

  @override
  String get statLevel => 'მიმდინარე დონე';

  @override
  String get statTotal => 'სულ დრო';

  @override
  String get statHintsUsed => 'გამოყენებული მინიშნებები';

  @override
  String get statFewestMoves => 'ყველაზე ცოტა სვლა';

  @override
  String get statAverageMoves => 'საშუალო სვლები';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (დონე $level)';
  }

  @override
  String get newRecord => 'ახალი რეკორდი!';

  @override
  String get record => 'რეკორდი';

  @override
  String get statsEmpty =>
      'ჯერ არცერთი დონე არ არის ამოხსნილი. სტატისტიკა აქ პირველი დონის შემდეგ გამოჩნდება.';

  @override
  String get rule1 =>
      'ყოველ უჯრაში დასვით ვარსკვლავი ან მთვარე. ყოველი შეხება ცვლის მას: ცარიელი → ვარსკვლავი → მთვარე → ცარიელი.';

  @override
  String get rule2 =>
      'მწკრივში ან სვეტში გვერდიგვერდ მაქსიმუმ ორი ერთნაირი ნიშანი შეიძლება იყოს.';

  @override
  String get rule3 => 'ყოველ მწკრივსა და სვეტში 3 ვარსკვლავი და 3 მთვარეა.';

  @override
  String get rule4 =>
      '= ნიშნით დაკავშირებული უჯრები ერთნაირი უნდა იყოს, × ნიშნით დაკავშირებული განსხვავებული.';

  @override
  String get rule5 =>
      'ყოველი თავსატეხი მხოლოდ ლოგიკით იხსნება, გამოცნობის გარეშე. თუ გაიჭედეთ, მინიშნება შემდეგ ნაბიჯს და მიზეზს გაჩვენებთ.';

  @override
  String get hintThreeInARow =>
      'სამი ერთნაირი ნიშანი გვერდიგვერდ ვერ იქნება. შეცვალეთ მონიშნული უჯრებიდან ერთ-ერთი.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'მწკრივში',
      'other': 'სვეტში',
    });
    return 'ყოველ მწკრივსა და სვეტში 3 ვარსკვლავი და 3 მთვარე უნდა იყოს. მონიშნულ $_temp0 ეს ნიშანი ზედმეტია.';
  }

  @override
  String get hintSameBroken =>
      '= ნიშნით დაკავშირებულ უჯრებში ერთი და იგივე ნიშანი უნდა იყოს.';

  @override
  String get hintDifferentBroken =>
      '× ნიშნით დაკავშირებულ უჯრებში განსხვავებული ნიშნები უნდა იყოს.';

  @override
  String get hintWrongCell =>
      'მონიშნული უჯრა არასწორია. ახლა არცერთი წესი არ ირღვევა, მაგრამ ამ ნიშნით თავსატეხი ვერ ამოიხსნება. წაშალეთ უჯრა.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ვარსკვლავი',
      'other': 'მთვარე',
    });
    return 'მონიშნულ უჯრაში უნდა იყოს $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ვარსკვლავები',
      'other': 'მთვარეები',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ვარსკვლავი',
      'other': 'მთვარე',
    });
    return 'გვერდიგვერდ ორი ნიშანია: $_temp0. ზედიზედ სამი არ შეიძლება, ამიტომ მონიშნულ უჯრაში უნდა იყოს $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ვარსკვლავები',
      'other': 'მთვარეები',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ვარსკვლავი',
      'other': 'მთვარე',
    });
    return 'ორ ერთნაირ ნიშანს ($_temp0) შორის მხოლოდ ერთი ცარიელი უჯრაა. იგივე ნიშანი იქ ზედიზედ სამს მისცემდა, ამიტომ მონიშნულ უჯრაში უნდა იყოს $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ვარსკვლავია',
      'other': 'მთვარეა',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ვარსკვლავი',
      'other': 'მთვარე',
    });
    return 'ნიშანი = ნიშნავს, რომ ორივე უჯრა ერთნაირია. მეზობელ უჯრაში $_temp0, ამიტომ მონიშნულ უჯრაშიც უნდა იყოს $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ვარსკვლავია',
      'other': 'მთვარეა',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ვარსკვლავი',
      'other': 'მთვარე',
    });
    return 'ნიშანი × ნიშნავს, რომ ორივე უჯრა განსხვავებულია. მეზობელ უჯრაში $_temp0, ამიტომ მონიშნულ უჯრაში უნდა იყოს $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'მწკრივში',
      'other': 'სვეტში',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ვარსკვლავები',
      'other': 'მთვარეები',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ვარსკვლავები',
      'other': 'მთვარეები',
    });
    return 'ამ $_temp0 უკვე 3 ნიშანია: $_temp1. დანარჩენ უჯრებში უნდა იყოს $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'მწკრივის',
      'other': 'სვეტის',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ვარსკვლავი',
      'other': 'მთვარე',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'მწკრივის',
      'other': 'სვეტის',
    });
    return 'ამ $_temp0 წესების მიხედვით შევსების ყოველ გზაზე მონიშნულ უჯრაში ხვდება: $_temp1. ერთად განიხილეთ $_temp2 ცარიელი უჯრები და ნიშნები.';
  }

  @override
  String get daily => 'დღის თავსატეხი';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'დღის თავსატეხი · $difficulty';
  }

  @override
  String get continueDaily => 'დღის თავსატეხის გაგრძელება';

  @override
  String todaysRanking(int rank) {
    return 'დღევანდელი რეიტინგი · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'ახალი თავსატეხი $time-ში';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours სთ $minutes წთ';
  }

  @override
  String get difficultyEasy => 'მარტივი';

  @override
  String get difficultyMedium => 'საშუალო';

  @override
  String get difficultyHard => 'რთული';

  @override
  String get dailyLabel => 'დღის';

  @override
  String get dailyStartBody =>
      'მხოლოდ პირველი მცდელობა ითვლება. როცა თავსატეხს შორდებით, საათი ჩერდება.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'ამ თავსატეხის დამხმარეები: მინიშნება ×$hints, დაბრუნება ×$undos. უშეცდომოდ არ არის.';
  }

  @override
  String get dailyStart => 'დაწყება';

  @override
  String get dailyOfflineTitle => 'ინტერნეტი არ არის';

  @override
  String get dailyOfflineBody =>
      'დღის თავსატეხს ინტერნეტი სჭირდება. სცადეთ ხელახლა, როცა ონლაინ იქნებით.';

  @override
  String get dailyNotReady =>
      'დღევანდელი თავსატეხი ჯერ მზად არ არის. სცადეთ ცოტა მოგვიანებით.';

  @override
  String get dailyClosed =>
      'ამ დღის თავსატეხი დახურულია. შემდეგი 00:00 UTC-ზე იწყება.';

  @override
  String get dailyFailed => 'რაღაც შეცდომა მოხდა. სცადეთ ცოტა მოგვიანებით.';

  @override
  String get dailyHelperUsedUp =>
      'ეს დამხმარე დღევანდელი თავსატეხისთვის ამოიწურა.';

  @override
  String get profileNameTitle => 'პროფილის სახელი';

  @override
  String profileNameBody(int min, int max) {
    return 'ამ სახელს სხვები ლიდერბორდზე ხედავენ. $min–$max ასო ან ციფრი, სიტყვებს შორის ერთი გამოტოვებით.';
  }

  @override
  String get profileNameHint => 'თქვენი სახელი';

  @override
  String get profileNameInvalid => 'ეს სახელი წესებს არ შეესაბამება.';

  @override
  String get save => 'შენახვა';

  @override
  String get dailySending => 'შედეგი იგზავნება…';

  @override
  String get dailySendFailed =>
      'შედეგი ვერ გაიგზავნა. გაიგზავნება, როცა ონლაინ იქნებით.';

  @override
  String get retry => 'ხელახლა ცდა';

  @override
  String dailyYourRank(int rank, int players) {
    return 'თქვენი ადგილი: $rank / $players';
  }

  @override
  String get leaderboard => 'ლიდერბორდი';

  @override
  String get leaderboardToday => 'დღეს';

  @override
  String get leaderboardYesterday => 'გუშინ';

  @override
  String get leaderboardNote => 'დღე იცვლება 00:00 UTC-ზე';

  @override
  String get leaderboardEmpty => 'ჯერ არავის ამოუხსნია.';

  @override
  String get leaderboardNotPlayed => 'ამ დღის თავსატეხი არ ამოგიხსნიათ.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'პრიზები პირველ 3-ს: $first / $second / $third ვარსკვლავის მტვერი';
  }

  @override
  String get streakTitle => 'დღიური სერია';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n დღე',
      one: '1 დღე',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'გაყინვები: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'ამოხსენით დღის თავსატეხი ყოველდღე, რომ სერია გაიზარდოს. გაყინვა გამოტოვებულ დღეს გადაარჩენს, მაგრამ სერიას არ ემატება. ყოველ $week დღეში იღებთ +$bonus ვარსკვლავის მტვერს.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'ამოხსენით კიდევ $solves დღის თავსატეხი გაყინვის მისაღებად.';
  }

  @override
  String get streakFreezeFull =>
      'გაყინვები სავსეა. ერთის გამოყენების შემდეგ ახალი დაგროვებას დაიწყებს.';

  @override
  String get prizeTitle => 'გილოცავთ!';

  @override
  String prizeBody(int rank, int dust) {
    return 'გუშინდელ დღის თავსატეხში #$rank ადგილი დაიკავეთ! +$dust ვარსკვლავის მტვერი';
  }

  @override
  String get freezeName => 'სერიის გაყინვა';

  @override
  String freezeInfo(int max) {
    return 'ინარჩუნებს დღიურ სერიას, როცა დღეს გამოტოვებთ. შეგიძლიათ შეინახოთ მაქსიმუმ $max.';
  }

  @override
  String get freezeBuy => 'ყიდვა';

  @override
  String freezeConfirm(int price) {
    return 'იყიდით 1 სერიის გაყინვას $price ვარსკვლავის მტვრად?';
  }

  @override
  String get freezeBought => 'სერიის გაყინვა ნაყიდია.';

  @override
  String get profileName => 'პროფილის სახელი';

  @override
  String get change => 'შეცვლა';

  @override
  String freezeFull(int max) {
    return 'შეგიძლიათ შეინახოთ მაქსიმუმ $max გაყინვა.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'დაკავშირება';

  @override
  String get linkedGooglePlay => 'დაკავშირებულია';

  @override
  String get linkedGooglePlayDone =>
      'თქვენი პროფილი Google Play-ს დაუკავშირდა. ახალ ტელეფონზეც დააკავშირეთ და სახელი, სერია და პროგრესი თან გადმოგყვებათ.';

  @override
  String get linkedGooglePlaySwitched =>
      'გადაირთო ამ Google Play ანგარიშის პროფილზე.';

  @override
  String get linkFailed =>
      'Google Play-სთან დაკავშირება ვერ მოხერხდა. სცადეთ ხელახლა.';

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
  String get unlinkTitle => 'გავთიშოთ Google Play?';

  @override
  String get unlinkBody =>
      'პროგრესი ამ ტელეფონზე რჩება; ღრუბლოვანი შენახვა, სახელი და სერია Google Play ანგარიშთან რჩება. ანგარიშის შესაცვლელად ჯერ Play Games აპში შეცვალეთ ანგარიში, შემდეგ აქ ისევ დააჭირეთ დაკავშირებას.';

  @override
  String get unlink => 'გათიშვა';

  @override
  String get unlinkDone => 'Google Play გაითიშა.';

  @override
  String get adFreeActive => 'რეკლამის გარეშე';

  @override
  String get redeemCode => 'კოდის გამოყენება';

  @override
  String get redeemCodeBody =>
      'შეიყვანეთ მიღებული კოდი. თითო კოდი ერთ ანგარიშზე ერთხელ მუშაობს.';

  @override
  String get redeem => 'გამოყენება';

  @override
  String get codeInvalid => 'ეს კოდი არასწორია. შეამოწმეთ ასოები.';

  @override
  String get codeAlreadyUsed => 'ეს კოდი უკვე გამოიყენეთ.';

  @override
  String get codeUsedUp => 'ეს კოდი ამოიწურა.';

  @override
  String get codeExpired => 'ამ კოდს ვადა გაუვიდა.';

  @override
  String get codeOffline => 'კოდის გამოსაყენებლად ინტერნეტი საჭიროა.';

  @override
  String get codeRedeemed => 'კოდი გამოყენებულია';

  @override
  String codeRewardDust(int dust) {
    return '+$dust ვარსკვლავის მტვერი';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'რეკლამა მოიხსნა';

  @override
  String codeRewardItem(String name) {
    return 'ახალი: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'ყველაფერი, რასაც ეს კოდი იძლევა, უკვე გაქვთ.';

  @override
  String get codeAdFreeLinkTip =>
      'დააკავშირეთ Google Play (პარამეტრები) და რეკლამის გარეშე თამაში ახალ ტელეფონზეც გადმოგყვებათ.';

  @override
  String get shopDust => 'მტვერი';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ვარსკვლავის მტვერი';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% მეტი';
  }

  @override
  String get removeAds => 'რეკლამის მოხსნა';

  @override
  String get removeAdsBody =>
      'აღარ იქნება რეკლამა დონეებს შორის. რჩება თქვენს Google ანგარიშთან, ახალ ტელეფონზეც.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'დაემატა $dustString ვარსკვლავის მტვერი.';
  }

  @override
  String get storePending =>
      'გადახდა მოლოდინშია. დადასტურებისთანავე დაემატება.';

  @override
  String get storeFailed => 'შეძენა ვერ შესრულდა. სცადეთ ხელახლა.';

  @override
  String get storeUnavailable =>
      'შესყიდვები ახლა მიუწვდომელია. დარწმუნდით, რომ Google Play Store დაყენებული და განახლებულია.';

  @override
  String get dailyReminder => 'დღიური შეხსენება';

  @override
  String get reminderTitle => 'ახალი დღის თავსატეხი მზადაა';

  @override
  String get reminderBody => 'დღევანდელი თავსატეხი გელოდებათ.';

  @override
  String reminderBodyStreak(int count) {
    return 'გააგრძელეთ თქვენი $count-დღიანი სერია!';
  }

  @override
  String get reminderAskTitle => 'შეგახსენოთ ხვალ?';

  @override
  String get reminderAskBody =>
      'შეგვიძლია შეტყობინება გამოგიგზავნოთ, როცა შემდეგი დღის თავსატეხი მზად იქნება. ნებისმიერ დროს შეგიძლიათ გამორთოთ პარამეტრებში.';

  @override
  String get reminderAskYes => 'დიახ, შემახსენეთ';

  @override
  String get reminderAskNo => 'ახლა არა';

  @override
  String get reminderDenied =>
      'ამ აპის შეტყობინებები გამორთულია. შეგიძლიათ ჩართოთ ტელეფონის პარამეტრებში.';

  @override
  String get cloudSaveTitle => 'ნაპოვნია ღრუბლოვანი შენახვა';

  @override
  String get cloudSaveBody =>
      'ამ Google Play ანგარიშზე სხვა პროგრესია შენახული. რომლის დატოვება გსურთ? მეორე ჩანაცვლდება.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'ღრუბელი: დონე $level · $dust ვარსკვლავის მტვერი';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'ეს ტელეფონი: დონე $level · $dust ვარსკვლავის მტვერი';
  }

  @override
  String get cloudSaveUseCloud => 'ღრუბელი';

  @override
  String get cloudSaveUsePhone => 'ეს ტელეფონი';

  @override
  String cloudSaveRestored(int level) {
    return 'ღრუბლოვანი შენახვა ჩაიტვირთა: დონე $level.';
  }

  @override
  String get deleteAccount => 'ჩემი ანგარიშის წაშლა';

  @override
  String get deleteAccountTitle => 'წავშალოთ თქვენი ანგარიში?';

  @override
  String get deleteAccountBody =>
      'წაიშლება პროფილის სახელი, სერია, ღრუბლოვანი შენახვა და ლიდერბორდის ჩანაწერები. დონეების პროგრესი და ვარსკვლავის მტვერი ამ ტელეფონზე რჩება. ამის გაუქმება შეუძლებელია.';

  @override
  String get deleteAccountDone => 'თქვენი ანგარიში წაიშალა.';

  @override
  String get delete => 'წაშლა';

  @override
  String dailyServerError(String code) {
    return 'სერვერზე რაღაც შეცდომა მოხდა ($code). სცადეთ ცოტა მოგვიანებით.';
  }
}
