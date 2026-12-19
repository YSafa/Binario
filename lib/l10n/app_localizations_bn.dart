// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get subtitle => 'তারা আর চাঁদের যুক্তির ধাঁধা';

  @override
  String get play => 'খেলুন';

  @override
  String get continueGame => 'চালিয়ে যান';

  @override
  String get howToPlay => 'কীভাবে খেলবেন';

  @override
  String get ok => 'ঠিক আছে';

  @override
  String get back => 'ফিরে যান';

  @override
  String level(int n) {
    return 'লেভেল $n';
  }

  @override
  String playLevel(int n) {
    return 'খেলুন · লেভেল $n';
  }

  @override
  String continueLevel(int n) {
    return 'চালিয়ে যান · লেভেল $n';
  }

  @override
  String get levels => 'লেভেল';

  @override
  String get levelNotSolved => 'এখনও সমাধান হয়নি';

  @override
  String get levelNoRecord =>
      'এই লেভেলের এখনও কোনো রেকর্ড নেই। আবার সমাধান করলে এখানে দেখা যাবে।';

  @override
  String get recordTime => 'সেরা সময়';

  @override
  String get recordMoves => 'সবচেয়ে কম চাল';

  @override
  String get recordNoHints => 'ইঙ্গিত ছাড়া';

  @override
  String get yes => 'হ্যাঁ';

  @override
  String get no => 'না';

  @override
  String get cancel => 'বাতিল';

  @override
  String get abandonTitle => 'অসমাপ্ত লেভেল';

  @override
  String abandonBody(int unfinished, int next) {
    return 'লেভেল $unfinished শেষ হয়নি। এটি ছেড়ে লেভেল $next খুলবেন? অসমাপ্ত লেভেলের অগ্রগতি মুছে যাবে।';
  }

  @override
  String get challenge => 'চ্যালেঞ্জ ✦';

  @override
  String get challengeBody =>
      'এই লেভেলে একটু বেশি ভাবতে হবে: হয়তো পুরো সারি বা কলাম একসাথে দেখতে হবে।';

  @override
  String get time => 'সময়';

  @override
  String get moves => 'চাল';

  @override
  String get levelLabel => 'লেভেল';

  @override
  String get hints => 'ইঙ্গিত';

  @override
  String get winTitle => 'ধাঁধার সমাধান হয়েছে';

  @override
  String get nextLevel => 'পরের লেভেল';

  @override
  String get mainMenu => 'প্রধান মেনু';

  @override
  String get hint => 'ইঙ্গিত';

  @override
  String get hintTitle => 'ইঙ্গিত';

  @override
  String get hintMistakeTitle => 'একটি ভুল আছে';

  @override
  String get applyHint => 'বসান';

  @override
  String get clearCell => 'মুছুন';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get undo => 'ফিরিয়ে নিন';

  @override
  String get restart => 'আবার শুরু';

  @override
  String get rewind => 'নির্ভুল';

  @override
  String get dust => 'তারার ধুলো';

  @override
  String get token => 'টোকেন';

  @override
  String get free => 'বিনামূল্যে';

  @override
  String get shop => 'দোকান';

  @override
  String get shopThemes => 'থিম';

  @override
  String get shopStars => 'তারা';

  @override
  String get shopMoons => 'চাঁদ';

  @override
  String get shopColors => 'রং';

  @override
  String get helpers => 'সহায়ক';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'ইঙ্গিত',
      'undo': 'ফিরিয়ে নিন',
      'other': 'নির্ভুল',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'পরের ধাপ আর তার কারণ দেখায়; বোর্ডে ভুল থাকলে আগে সেটি।',
      'undo': 'আপনার শেষ চাল ফিরিয়ে নেয়।',
      'other': 'বোর্ডকে শেষবার পুরোপুরি সঠিক অবস্থায় ফিরিয়ে দেয় এবং তার পরের চালগুলো ফিরিয়ে নেয়।',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'আপনার আছে: $n';
  }

  @override
  String get all => 'সব';

  @override
  String get confirmPurchase => 'কেনাকাটা';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'কিনুন · $count × $name · ধুলো: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name তারার ধুলো $price দিয়ে কিনবেন?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'যোগ হয়েছে: $count × $name।';
  }

  @override
  String get colorFor => 'রং:';

  @override
  String get forStars => 'তারা';

  @override
  String get forMoons => 'চাঁদ';

  @override
  String get usedOnStars => 'তারায়';

  @override
  String get usedOnMoons => 'চাঁদে';

  @override
  String usedOn(String where) {
    return '$where ব্যবহৃত';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'চাঁদে',
      'other': 'তারায়',
    });
    return 'এই রং $_temp0 ব্যবহার হচ্ছে। তারা আর চাঁদ একই রঙের হতে পারে না।';
  }

  @override
  String get inventory => 'সংগ্রহ';

  @override
  String get inUse => 'ব্যবহৃত হচ্ছে';

  @override
  String get owned => 'আপনার';

  @override
  String get use => 'ব্যবহার করুন';

  @override
  String buyFor(int price) {
    return 'কিনুন · তারার ধুলো: $price';
  }

  @override
  String get bought => 'কেনা হয়েছে এবং ব্যবহৃত হচ্ছে।';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'চেহারা: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'রাত',
      'sunset': 'সূর্যাস্ত',
      'ocean': 'মহাসাগর',
      'forest': 'বন',
      'lavender': 'ল্যাভেন্ডার',
      'aurora': 'মেরুজ্যোতি',
      'desert': 'মরুভূমি',
      'glacier': 'হিমবাহ',
      'nebula': 'ছায়াপথ',
      'coral': 'প্রবাল প্রাচীর',
      'midnight': 'মধ্যরাত',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'সূর্য',
      'nova': 'ঝিলিক',
      'polar': 'ধ্রুবতারা',
      'vega': 'অভিজিৎ',
      'halo': 'জ্যোতির্বলয়',
      'aurora': 'ঊষা',
      'comet': 'ধূমকেতু',
      'zenith': 'মধ্যগগন',
      'ember': 'অঙ্গার',
      'astra': 'অস্ত্রা',
      'lyra': 'বীণা',
      'sirius': 'লুব্ধক',
      'dawn': 'ভোর',
      'pulse': 'স্পন্দন',
      'prism': 'প্রিজম',
      'cosmos': 'মহাবিশ্ব',
      'flare': 'শিখা',
      'arctic': 'তুষার',
      'lotus': 'পদ্ম',
      'ion': 'আয়ন',
      'crown': 'মুকুট',
      'echo': 'প্রতিধ্বনি',
      'orbit': 'কক্ষপথ',
      'radiant': 'দীপ্তি',
      'solstice': 'অয়নান্ত',
      'mirage': 'মরীচিকা',
      'nebula': 'নীহারিকা',
      'photon': 'ফোটন',
      'celeste': 'আকাশ',
      'equinox': 'বিষুব',
      'lumen': 'আলো',
      'quasar': 'কোয়েসার',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'অর্ধচন্দ্র',
      'dusk': 'গোধূলি',
      'eclipse': 'চন্দ্রগ্রহণ',
      'tide': 'জোয়ার',
      'selene': 'পূর্ণিমা',
      'noctis': 'অন্ধকার',
      'crescent': 'গহ্বর',
      'velvet': 'মখমল',
      'indigo': 'রাতের নীল',
      'twilight': 'সন্ধ্যা',
      'dream': 'স্বপ্ন',
      'misty': 'কুয়াশা',
      'opal': 'ওপাল',
      'bluehour': 'নীল প্রহর',
      'iris': 'আইরিস',
      'astral': 'তারাভরা',
      'rosemoon': 'গোলাপি চাঁদ',
      'coral': 'প্রবাল',
      'blush': 'লালিমা',
      'amethyst': 'নীলকান্তমণি',
      'lavender': 'মার্বেল',
      'marine': 'সাগর',
      'lagoon': 'উপসাগর',
      'mint': 'মৃদু হাওয়া',
      'jade': 'পান্না',
      'pearl': 'মুক্তো',
      'frost': 'শিশির-বরফ',
      'silver': 'রুপো',
      'cloud': 'তুলো',
      'moonstone': 'চন্দ্রকান্তমণি',
      'horizon': 'দিগন্ত',
      'aether': 'ইথার',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'সোনালি',
      'cb692f6': 'বেগুনি',
      'cfde047': 'লেবু',
      'cfbbf24': 'সূর্যমুখী',
      'cf59e0b': 'অ্যাম্বার',
      'cd97706': 'মধু',
      'cfdba74': 'পিচ',
      'cfb923c': 'কমলালেবু',
      'cf97316': 'কমলা',
      'cff8a5b': 'স্যামন',
      'cfb7185': 'গোলাপ',
      'cfda4af': 'হালকা গোলাপি',
      'cf472b6': 'গোলাপি',
      'cf0abfc': 'অর্কিড',
      'ce879f9': 'ফুশিয়া',
      'cd8b4fe': 'লাইল্যাক',
      'cc084fc': 'জামরঙা',
      'ca78bfa': 'ভায়োলেট',
      'c8b5cf6': 'আঙুর',
      'ca5b4fc': 'মেঘ',
      'c818cf8': 'নয়নতারা',
      'c7c83fd': 'আইরিস',
      'c6366f1': 'নীল',
      'c93c5fd': 'বরফ নীল',
      'c60a5fa': 'আকাশি',
      'c38bdf8': 'সাগর',
      'c0ea5e9': 'নীলা',
      'c67e8f9': 'অ্যাকোয়ামেরিন',
      'c22d3ee': 'ফিরোজা',
      'c5eead4': 'জল-সবুজ',
      'c2dd4bf': 'লেগুন',
      'c14b8a6': 'নীল-সবুজ',
      'c6ee7b7': 'পুদিনা',
      'c86efac': 'অঙ্কুর',
      'ca3e635': 'লাইম',
      'cbef264': 'পেস্তা',
      'cd9f99d': 'চা-সবুজ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x তারার ধুলো · বিজ্ঞাপন দেখুন';

  @override
  String dustAdOffer(int dust) {
    return 'বিজ্ঞাপন দেখুন +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'আপনি তারার ধুলো পেয়েছেন: +$dust।';
  }

  @override
  String rewardDoubled(int dust) {
    return 'পুরস্কার দ্বিগুণ: তারার ধুলো +$dust।';
  }

  @override
  String get adUnavailable =>
      'এখন বিজ্ঞাপন লোড করা যায়নি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get privacyOptions => 'গোপনীয়তার বিকল্প';

  @override
  String get notEnoughDust =>
      'যথেষ্ট তারার ধুলো নেই। আরও পেতে লেভেল সমাধান করুন।';

  @override
  String get noMistakes => 'কোনো ভুল নেই, আপনার বোর্ড ঠিক পথে আছে।';

  @override
  String get alreadyChecked =>
      'এই বোর্ড আপনি আগেই যাচাই করেছেন। আগে নতুন চাল দিন।';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'তারার ধুলো: $dust · ইঙ্গিত: $hintTokens · ফেরত: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'ইঙ্গিত +$hints, ফেরত +$undos';
  }

  @override
  String get settings => 'সেটিংস';

  @override
  String get sfxVolume => 'শব্দ প্রভাব';

  @override
  String get darkTheme => 'ডার্ক থিম';

  @override
  String get vibration => 'কম্পন';

  @override
  String get language => 'ভাষা';

  @override
  String get languageSoon => 'শীঘ্রই আসছে';

  @override
  String get backToMenu => 'প্রধান মেনুতে ফিরুন';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · সংস্করণ $version';
  }

  @override
  String get tutorial => 'টিউটোরিয়াল';

  @override
  String get openTutorial => 'টিউটোরিয়াল খুলুন';

  @override
  String get skip => 'এড়িয়ে যান';

  @override
  String get start => 'শুরু করুন';

  @override
  String get tutorialWrong => 'এখনও নয়, আরেকবার ট্যাপ করুন।';

  @override
  String get tutorialWell => 'দারুণ!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ট্যাপ করে বসান',
      'pair': 'পাশাপাশি সর্বোচ্চ দুটি',
      'lineFull': 'অর্ধেক তারা, অর্ধেক চাঁদ',
      'constraint': '= আর × চিহ্ন',
      'other': 'আপনি তৈরি!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ঘরে প্রতিবার ট্যাপ করলে বদলায়: খালি → তারা → চাঁদ। জ্বলজ্বলে ঘরে একটি তারা বসান।',
      'pair': 'সারি বা কলামে তিনটি একই চিহ্ন পাশাপাশি থাকতে পারে না। আটকে গেলে ইঙ্গিত সাহায্য করে: নিচের ইঙ্গিত বোতাম চাপুন।',
      'lineFull': 'প্রতিটি সারি আর কলামে 3টি তারা আর 3টি চাঁদ থাকে। এই সারিতে ভুল করে চতুর্থ চাঁদ বসানো হয়েছে। ফিরিয়ে নিন আপনার শেষ চাল ফিরিয়ে নেয়: ফিরিয়ে নিন বোতাম চাপুন।',
      'constraint': '= দিয়ে যুক্ত ঘর একই, × দিয়ে যুক্ত ঘর আলাদা। আপনার শেষ দুটি চালে ভুল আছে। নির্ভুল বোর্ডকে শেষবার পুরোপুরি সঠিক অবস্থায় ফিরিয়ে দেয়: নির্ভুল বোতাম চাপুন।',
      'other': 'প্রতিটি ধাঁধা অনুমান ছাড়া শুধু যুক্তি দিয়েই সমাধান হয়। ইঙ্গিত, ফিরিয়ে নিন আর নির্ভুল প্রতিটি লেভেলে আপনার সঙ্গে আছে। মজা করুন!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'ইঙ্গিত পরের ধাপ আর তার কারণ দেখায়: চিহ্নিত দুটি চাঁদের পাশে তৃতীয় চাঁদ বসতে পারে না। জ্বলজ্বলে ঘরে একটি তারা বসান।',
      'lineFull': 'চাঁদটি ফিরিয়ে নেওয়া হয়েছে। এই সারিতে আগেই 3টি চাঁদ আছে; শেষ ঘরে কী বসবে?',
      'constraint': 'ভুল চালগুলো ফিরিয়ে নেওয়া হয়েছে। পাশের ঘরটি চাঁদ এবং মাঝে = আছে; জ্বলজ্বলে ঘরে কী বসবে?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'সহায়ক আর পুরস্কার';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'প্রতি লেভেলে বিনামূল্যে: ইঙ্গিত $hints, ফেরত $undos।';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'প্রতি $every লেভেলে প্রথমবার সমাধানে ইঙ্গিত +$hints আর ফেরত +$undos পাবেন।';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'বিনামূল্যের ব্যবহার আর টোকেন শেষ হলে সহায়কের দাম তারার ধুলো: ইঙ্গিত $hint, ফেরত $undo, নির্ভুল $rewind। দোকানের সহায়ক ট্যাব থেকে আগেভাগেও কেনা যায়।';
  }

  @override
  String get helperRuleCheck =>
      'নির্ভুল একই বোর্ড দুবার যাচাই করে না; আবার ব্যবহার করার আগে নতুন চাল দিন।';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'নতুন লেভেল প্রথমবার সমাধান করলে তারার ধুলো: $reward, ইঙ্গিত ছাড়া হলে আরও +$bonus। চ্যালেঞ্জ লেভেলে পুরস্কার $multiplier গুণ।';
  }

  @override
  String get statsTitle => 'পরিসংখ্যান';

  @override
  String get statSolved => 'সমাধান হয়েছে';

  @override
  String get statBest => 'সেরা সময়';

  @override
  String get statAverage => 'গড়';

  @override
  String get statNoHints => 'ইঙ্গিত ছাড়া সমাধান';

  @override
  String get statLevel => 'বর্তমান লেভেল';

  @override
  String get statTotal => 'মোট সময়';

  @override
  String get statHintsUsed => 'ব্যবহৃত ইঙ্গিত';

  @override
  String get statFewestMoves => 'সবচেয়ে কম চাল';

  @override
  String get statAverageMoves => 'গড় চাল';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (লেভেল $level)';
  }

  @override
  String get newRecord => 'নতুন রেকর্ড!';

  @override
  String get record => 'রেকর্ড';

  @override
  String get statsEmpty =>
      'এখনও কোনো লেভেল সমাধান হয়নি। প্রথম লেভেলের পর আপনার পরিসংখ্যান এখানে দেখা যাবে।';

  @override
  String get rule1 =>
      'প্রতিটি ঘরে একটি তারা বা একটি চাঁদ বসান। প্রতিবার ট্যাপে বদলায়: খালি → তারা → চাঁদ → খালি।';

  @override
  String get rule2 =>
      'সারি বা কলামে সর্বোচ্চ দুটি একই চিহ্ন পাশাপাশি থাকতে পারে।';

  @override
  String get rule3 => 'প্রতিটি সারি আর কলামে 3টি তারা আর 3টি চাঁদ থাকে।';

  @override
  String get rule4 => '= দিয়ে যুক্ত ঘর একই আর × দিয়ে যুক্ত ঘর আলাদা হতে হবে।';

  @override
  String get rule5 =>
      'প্রতিটি ধাঁধা অনুমান ছাড়া শুধু যুক্তি দিয়েই সমাধান করা যায়। আটকে গেলে ইঙ্গিত পরের ধাপ আর তার কারণ দেখায়।';

  @override
  String get hintThreeInARow =>
      'তিনটি একই চিহ্ন পাশাপাশি থাকতে পারে না। চিহ্নিত ঘরগুলোর একটি বদলান।';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'সারিতে',
      'other': 'কলামে',
    });
    return 'প্রতিটি সারি আর কলামে 3টি তারা আর 3টি চাঁদ থাকতে হবে। চিহ্নিত $_temp0 এই চিহ্ন বেশি আছে।';
  }

  @override
  String get hintSameBroken => '= দিয়ে যুক্ত ঘরে একই চিহ্ন থাকতে হবে।';

  @override
  String get hintDifferentBroken => '× দিয়ে যুক্ত ঘরে আলাদা চিহ্ন থাকতে হবে।';

  @override
  String get hintWrongCell =>
      'চিহ্নিত ঘরটি ভুল। এখন কোনো নিয়ম ভাঙছে না, কিন্তু এই চিহ্ন দিয়ে ধাঁধার সমাধান হবে না। ঘরটি মুছুন।';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    return 'চিহ্নিত ঘরে $_temp0 থাকতে হবে।';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    return 'দুটি $_temp0 পাশাপাশি আছে। পরপর তিনটি হতে পারে না, তাই চিহ্নিত ঘরে $_temp1 থাকতে হবে।';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'তারার',
      'other': 'চাঁদের',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    return 'দুটি $_temp0 মাঝে মাত্র একটি খালি ঘর। সেখানে $_temp1 বসালে পরপর তিনটি হবে, তাই চিহ্নিত ঘরে $_temp2 থাকতে হবে।';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    return '= মানে দুটি ঘর একই। পাশের ঘরে $_temp0 আছে, তাই চিহ্নিত ঘরেও $_temp1 থাকতে হবে।';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    return '× মানে দুটি ঘর আলাদা। পাশের ঘরে $_temp0 আছে, তাই চিহ্নিত ঘরে $_temp1 থাকতে হবে।';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'সারিতে',
      'other': 'কলামে',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    return 'এই $_temp0 আগেই 3টি $_temp1 আছে। বাকি ঘরগুলোতে $_temp2 থাকতে হবে।';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'সারি',
      'other': 'কলাম',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'তারা',
      'other': 'চাঁদ',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'সারির',
      'other': 'কলামের',
    });
    return 'এই $_temp0 নিয়ম মেনে ভরার প্রতিটি উপায়ে চিহ্নিত ঘরে $_temp1 আসে। $_temp2 খালি ঘর আর চিহ্নগুলো একসাথে ভাবুন।';
  }

  @override
  String get daily => 'দৈনিক ধাঁধা';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'দৈনিক ধাঁধা · $difficulty';
  }

  @override
  String get continueDaily => 'দৈনিক ধাঁধা চালিয়ে যান';

  @override
  String todaysRanking(int rank) {
    return 'আজকের অবস্থান · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'নতুন ধাঁধা $time পরে';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ঘ $minutes মি';
  }

  @override
  String get difficultyEasy => 'সহজ';

  @override
  String get difficultyMedium => 'মাঝারি';

  @override
  String get difficultyHard => 'কঠিন';

  @override
  String get dailyLabel => 'দৈনিক';

  @override
  String get dailyStartBody =>
      'শুধু আপনার প্রথম চেষ্টাই গণ্য হয়। ধাঁধা থেকে দূরে থাকলে ঘড়ি থেমে থাকে।';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'এই ধাঁধায় সহায়ক: ইঙ্গিত ×$hints, ফিরিয়ে নিন ×$undos। নির্ভুল নেই।';
  }

  @override
  String get dailyStart => 'শুরু করুন';

  @override
  String get dailyOfflineTitle => 'ইন্টারনেট নেই';

  @override
  String get dailyOfflineBody =>
      'দৈনিক ধাঁধার জন্য ইন্টারনেট সংযোগ দরকার। অনলাইনে এলে আবার চেষ্টা করুন।';

  @override
  String get dailyNotReady =>
      'আজকের ধাঁধা এখনও তৈরি হয়নি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get dailyClosed =>
      'এই দিনের ধাঁধা বন্ধ হয়ে গেছে। পরেরটি 00:00 UTC-তে শুরু হবে।';

  @override
  String get dailyFailed => 'কিছু একটা ভুল হয়েছে। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get dailyHelperUsedUp => 'আজকের ধাঁধার জন্য এই সহায়ক শেষ হয়ে গেছে।';

  @override
  String get profileNameTitle => 'প্রোফাইলের নাম';

  @override
  String profileNameBody(int min, int max) {
    return 'অন্যরা লিডারবোর্ডে এই নাম দেখে। $min–$maxটি অক্ষর বা সংখ্যা, শব্দের মাঝে একটি করে স্পেস।';
  }

  @override
  String get profileNameHint => 'আপনার নাম';

  @override
  String get profileNameInvalid => 'এই নাম নিয়মের সাথে মেলে না।';

  @override
  String get save => 'সংরক্ষণ করুন';

  @override
  String get dailySending => 'আপনার ফলাফল পাঠানো হচ্ছে…';

  @override
  String get dailySendFailed =>
      'আপনার ফলাফল পাঠানো যায়নি। অনলাইনে এলেই পাঠানো হবে।';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String dailyYourRank(int rank, int players) {
    return 'আপনার স্থান: $players জনের মধ্যে $rank';
  }

  @override
  String get leaderboard => 'লিডারবোর্ড';

  @override
  String get leaderboardToday => 'আজ';

  @override
  String get leaderboardYesterday => 'গতকাল';

  @override
  String get leaderboardNote => 'দিন বদলায় 00:00 UTC-তে';

  @override
  String get leaderboardEmpty => 'এখনও কেউ এটি সমাধান করেনি।';

  @override
  String get leaderboardNotPlayed => 'আপনি এই দিনের ধাঁধা সমাধান করেননি।';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'সেরা 3 জনের পুরস্কার: $first / $second / $third তারার ধুলো';
  }

  @override
  String get streakTitle => 'দৈনিক ধারা';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিন',
      one: '1 দিন',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'ফ্রিজ: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'ধারা বাড়াতে প্রতিদিন দৈনিক ধাঁধা সমাধান করুন। ফ্রিজ একটি বাদ পড়া দিন বাঁচায়, কিন্তু ধারায় যোগ হয় না। প্রতি $week দিনে আপনি +$bonus তারার ধুলো পান।';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'একটি ফ্রিজ পেতে আরও $solvesটি দৈনিক ধাঁধা সমাধান করুন।';
  }

  @override
  String get streakFreezeFull =>
      'আপনার ফ্রিজ পূর্ণ। একটি ব্যবহার করলে নতুনটি জমা হতে শুরু করবে।';

  @override
  String get prizeTitle => 'অভিনন্দন!';

  @override
  String prizeBody(int rank, int dust) {
    return 'গতকালের দৈনিক ধাঁধায় আপনি #$rank হয়েছেন! +$dust তারার ধুলো';
  }

  @override
  String get freezeName => 'ধারা ফ্রিজ';

  @override
  String freezeInfo(int max) {
    return 'কোনো দিন বাদ পড়লে আপনার দৈনিক ধারা রক্ষা করে। সর্বোচ্চ $maxটি রাখতে পারবেন।';
  }

  @override
  String get freezeBuy => 'কিনুন';

  @override
  String freezeConfirm(int price) {
    return '$price তারার ধুলোয় 1টি ধারা ফ্রিজ কিনবেন?';
  }

  @override
  String get freezeBought => 'ধারা ফ্রিজ কেনা হয়েছে।';

  @override
  String get profileName => 'প্রোফাইলের নাম';

  @override
  String get change => 'বদলান';

  @override
  String freezeFull(int max) {
    return 'আপনি সর্বোচ্চ $maxটি ফ্রিজ রাখতে পারবেন।';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'যুক্ত করুন';

  @override
  String get linkedGooglePlay => 'যুক্ত';

  @override
  String get linkedGooglePlayDone =>
      'আপনার প্রোফাইল Google Play-এর সাথে যুক্ত হয়েছে। নতুন ফোনেও যুক্ত করুন, আপনার নাম, ধারা ও অগ্রগতি সাথে আসবে।';

  @override
  String get linkedGooglePlaySwitched =>
      'এই Google Play অ্যাকাউন্টের প্রোফাইলে বদলানো হয়েছে।';

  @override
  String get linkFailed =>
      'Google Play-এর সাথে যুক্ত করা যায়নি। আবার চেষ্টা করুন।';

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
  String get unlinkTitle => 'Google Play বিচ্ছিন্ন করবেন?';

  @override
  String get unlinkBody =>
      'আপনার অগ্রগতি এই ফোনে থাকবে; ক্লাউড সেভ, নাম ও ধারা Google Play অ্যাকাউন্টে থাকবে। অ্যাকাউন্ট বদলাতে আগে Play Games অ্যাপে অ্যাকাউন্ট বদলান, তারপর এখানে আবার যুক্ত করুন-এ ট্যাপ করুন।';

  @override
  String get unlink => 'বিচ্ছিন্ন করুন';

  @override
  String get unlinkDone => 'Google Play বিচ্ছিন্ন করা হয়েছে।';

  @override
  String get adFreeActive => 'বিজ্ঞাপনমুক্ত';

  @override
  String get redeemCode => 'কোড ব্যবহার করুন';

  @override
  String get redeemCodeBody =>
      'আপনাকে দেওয়া কোডটি লিখুন। প্রতিটি কোড প্রতি অ্যাকাউন্টে একবার কাজ করে।';

  @override
  String get redeem => 'ব্যবহার করুন';

  @override
  String get codeInvalid => 'এই কোডটি বৈধ নয়। অক্ষরগুলো দেখে নিন।';

  @override
  String get codeAlreadyUsed => 'আপনি এই কোড আগেই ব্যবহার করেছেন।';

  @override
  String get codeUsedUp => 'এই কোডের ব্যবহার শেষ হয়ে গেছে।';

  @override
  String get codeExpired => 'এই কোডের মেয়াদ শেষ হয়ে গেছে।';

  @override
  String get codeOffline => 'কোড ব্যবহার করতে ইন্টারনেট সংযোগ দরকার।';

  @override
  String get codeRedeemed => 'কোড ব্যবহার হয়েছে';

  @override
  String codeRewardDust(int dust) {
    return '+$dust তারার ধুলো';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'বিজ্ঞাপন সরানো হয়েছে';

  @override
  String codeRewardItem(String name) {
    return 'নতুন: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'এই কোডে যা আছে, সবই আপনার কাছে আগে থেকে আছে।';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play যুক্ত করুন (সেটিংস), তাহলে বিজ্ঞাপনমুক্ত খেলা নতুন ফোনেও আসবে।';

  @override
  String get shopDust => 'ধুলো';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString তারার ধুলো';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% বেশি';
  }

  @override
  String get removeAds => 'বিজ্ঞাপন সরান';

  @override
  String get removeAdsBody =>
      'লেভেলের মাঝে আর কোনো বিজ্ঞাপন নয়। আপনার Google অ্যাকাউন্টে থাকে, নতুন ফোনেও।';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString তারার ধুলো যোগ হয়েছে।';
  }

  @override
  String get storePending => 'পেমেন্ট বাকি আছে। সম্পন্ন হলেই যোগ করা হবে।';

  @override
  String get storeFailed => 'কেনাকাটা সম্পন্ন হয়নি। আবার চেষ্টা করুন।';

  @override
  String get storeUnavailable =>
      'এখন কেনাকাটা করা যাচ্ছে না। Google Play Store ইনস্টল ও আপডেট করা আছে কিনা দেখুন।';

  @override
  String get dailyReminder => 'দৈনিক রিমাইন্ডার';

  @override
  String get reminderTitle => 'নতুন দৈনিক ধাঁধা তৈরি';

  @override
  String get reminderBody => 'আজকের ধাঁধা আপনার অপেক্ষায়।';

  @override
  String reminderBodyStreak(int count) {
    return 'আপনার $count দিনের ধারা চালিয়ে যান!';
  }

  @override
  String get reminderAskTitle => 'আগামীকাল মনে করিয়ে দেব?';

  @override
  String get reminderAskBody =>
      'পরের দৈনিক ধাঁধা তৈরি হলে আমরা একটি বিজ্ঞপ্তি পাঠাতে পারি। সেটিংসে যেকোনো সময় বন্ধ করতে পারবেন।';

  @override
  String get reminderAskYes => 'হ্যাঁ, মনে করিয়ে দিন';

  @override
  String get reminderAskNo => 'এখন না';

  @override
  String get reminderDenied =>
      'এই অ্যাপের বিজ্ঞপ্তি বন্ধ আছে। ফোনের সেটিংসে চালু করতে পারবেন।';

  @override
  String get cloudSaveTitle => 'ক্লাউড সেভ পাওয়া গেছে';

  @override
  String get cloudSaveBody =>
      'এই Google Play অ্যাকাউন্টে অন্য অগ্রগতি সংরক্ষিত আছে। কোনটি রাখতে চান? অন্যটি প্রতিস্থাপিত হবে।';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'ক্লাউড: লেভেল $level · $dust তারার ধুলো';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'এই ফোন: লেভেল $level · $dust তারার ধুলো';
  }

  @override
  String get cloudSaveUseCloud => 'ক্লাউড';

  @override
  String get cloudSaveUsePhone => 'এই ফোন';

  @override
  String cloudSaveRestored(int level) {
    return 'ক্লাউড সেভ লোড হয়েছে: লেভেল $level।';
  }

  @override
  String get deleteAccount => 'আমার অ্যাকাউন্ট মুছুন';

  @override
  String get deleteAccountTitle => 'আপনার অ্যাকাউন্ট মুছবেন?';

  @override
  String get deleteAccountBody =>
      'আপনার প্রোফাইলের নাম, ধারা, ক্লাউড সেভ ও লিডারবোর্ডের সারি মুছে যাবে। আপনার লেভেলের অগ্রগতি ও তারার ধুলো এই ফোনে থাকবে। এটি ফেরানো যাবে না।';

  @override
  String get deleteAccountDone => 'আপনার অ্যাকাউন্ট মুছে ফেলা হয়েছে।';

  @override
  String get delete => 'মুছুন';

  @override
  String dailyServerError(String code) {
    return 'সার্ভারে কিছু ভুল হয়েছে ($code)। একটু পরে আবার চেষ্টা করুন।';
  }
}
