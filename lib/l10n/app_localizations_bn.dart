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
    return '$value (L$level)';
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
