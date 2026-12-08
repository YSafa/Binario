// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get subtitle => 'നക്ഷത്രങ്ങളും ചന്ദ്രന്മാരുമുള്ള യുക്തി പസിൽ';

  @override
  String get play => 'കളിക്കുക';

  @override
  String get continueGame => 'തുടരുക';

  @override
  String get howToPlay => 'എങ്ങനെ കളിക്കാം';

  @override
  String get ok => 'ശരി';

  @override
  String get back => 'പിന്നോട്ട്';

  @override
  String level(int n) {
    return 'ലെവൽ $n';
  }

  @override
  String playLevel(int n) {
    return 'കളിക്കുക · ലെവൽ $n';
  }

  @override
  String continueLevel(int n) {
    return 'തുടരുക · ലെവൽ $n';
  }

  @override
  String get levels => 'ലെവലുകൾ';

  @override
  String get levelNotSolved => 'ഇതുവരെ പരിഹരിച്ചിട്ടില്ല';

  @override
  String get levelNoRecord =>
      'ഈ ലെവലിന് ഇതുവരെ റെക്കോർഡ് ഇല്ല. വീണ്ടും പരിഹരിച്ചാൽ ഇവിടെ കാണാം.';

  @override
  String get recordTime => 'മികച്ച സമയം';

  @override
  String get recordMoves => 'കുറഞ്ഞ നീക്കങ്ങൾ';

  @override
  String get recordNoHints => 'സൂചനയില്ലാതെ';

  @override
  String get yes => 'അതെ';

  @override
  String get no => 'ഇല്ല';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get abandonTitle => 'പൂർത്തിയാകാത്ത ലെവൽ';

  @override
  String abandonBody(int unfinished, int next) {
    return 'ലെവൽ $unfinished പൂർത്തിയായിട്ടില്ല. അത് ഉപേക്ഷിച്ച് ലെവൽ $next തുറക്കണോ? പൂർത്തിയാകാത്ത ലെവലിലെ പുരോഗതി നഷ്ടമാകും.';
  }

  @override
  String get challenge => 'വെല്ലുവിളി ✦';

  @override
  String get challengeBody =>
      'ഈ ലെവലിന് അല്പം കൂടുതൽ ചിന്ത വേണം: ഒരു മുഴുവൻ വരിയോ നിരയോ ഒരുമിച്ച് നോക്കേണ്ടി വന്നേക്കാം.';

  @override
  String get time => 'സമയം';

  @override
  String get moves => 'നീക്കങ്ങൾ';

  @override
  String get levelLabel => 'ലെവൽ';

  @override
  String get hints => 'സൂചനകൾ';

  @override
  String get winTitle => 'പസിൽ പരിഹരിച്ചു';

  @override
  String get nextLevel => 'അടുത്ത ലെവൽ';

  @override
  String get mainMenu => 'പ്രധാന മെനു';

  @override
  String get hint => 'സൂചന';

  @override
  String get hintTitle => 'സൂചന';

  @override
  String get hintMistakeTitle => 'ഒരു തെറ്റുണ്ട്';

  @override
  String get applyHint => 'വയ്ക്കുക';

  @override
  String get clearCell => 'മായ്ക്കുക';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get undo => 'പഴയപടിയാക്കുക';

  @override
  String get restart => 'വീണ്ടും തുടങ്ങുക';

  @override
  String get rewind => 'പിഴവില്ലാതെ';

  @override
  String get dust => 'നക്ഷത്രപ്പൊടി';

  @override
  String get token => 'ടോക്കൺ';

  @override
  String get free => 'സൗജന്യം';

  @override
  String get shop => 'കട';

  @override
  String get shopThemes => 'തീമുകൾ';

  @override
  String get shopStars => 'നക്ഷത്രങ്ങൾ';

  @override
  String get shopMoons => 'ചന്ദ്രന്മാർ';

  @override
  String get shopColors => 'നിറങ്ങൾ';

  @override
  String get helpers => 'സഹായികൾ';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'സൂചന',
      'undo': 'പഴയപടിയാക്കുക',
      'other': 'പിഴവില്ലാതെ',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'അടുത്ത ചുവടും അതിന്റെ കാരണവും കാണിക്കുന്നു; ബോർഡിൽ തെറ്റുണ്ടെങ്കിൽ ആദ്യം അത്.',
      'undo': 'നിങ്ങളുടെ അവസാന നീക്കം പഴയപടിയാക്കുന്നു.',
      'other': 'ബോർഡിനെ അവസാനമായി പൂർണ്ണമായി ശരിയായിരുന്ന അവസ്ഥയിലേക്ക് മടക്കി, തുടർന്നുള്ള നീക്കങ്ങൾ പഴയപടിയാക്കുന്നു.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'നിങ്ങളുടെ കൈവശം: $n';
  }

  @override
  String get all => 'എല്ലാം';

  @override
  String get confirmPurchase => 'വാങ്ങൽ';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'വാങ്ങുക · $count × $name · പൊടി: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name നക്ഷത്രപ്പൊടി $priceന്. സ്ഥിരീകരിക്കണോ?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'ചേർത്തു: $count × $name.';
  }

  @override
  String get colorFor => 'നിറം:';

  @override
  String get forStars => 'നക്ഷത്രങ്ങൾ';

  @override
  String get forMoons => 'ചന്ദ്രന്മാർ';

  @override
  String get usedOnStars => 'നക്ഷത്രങ്ങളിൽ';

  @override
  String get usedOnMoons => 'ചന്ദ്രന്മാരിൽ';

  @override
  String usedOn(String where) {
    return '$where ഉപയോഗത്തിൽ';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ചന്ദ്രന്മാരിൽ',
      'other': 'നക്ഷത്രങ്ങളിൽ',
    });
    return 'ഈ നിറം $_temp0 ഉപയോഗത്തിലാണ്. നക്ഷത്രങ്ങൾക്കും ചന്ദ്രന്മാർക്കും ഒരേ നിറം പാടില്ല.';
  }

  @override
  String get inventory => 'ശേഖരം';

  @override
  String get inUse => 'ഉപയോഗത്തിൽ';

  @override
  String get owned => 'നിങ്ങളുടേത്';

  @override
  String get use => 'ഉപയോഗിക്കുക';

  @override
  String buyFor(int price) {
    return 'വാങ്ങുക · നക്ഷത്രപ്പൊടി: $price';
  }

  @override
  String get bought => 'വാങ്ങി, ഉപയോഗത്തിലാണ്.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'രൂപം: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'രാത്രി',
      'sunset': 'സൂര്യാസ്തമയം',
      'ocean': 'മഹാസമുദ്രം',
      'forest': 'കാട്',
      'lavender': 'ലാവെൻഡർ',
      'aurora': 'ധ്രുവദീപ്തി',
      'desert': 'മരുഭൂമി',
      'glacier': 'ഹിമാനി',
      'nebula': 'ആകാശഗംഗ',
      'coral': 'പവിഴപ്പുറ്റ്',
      'midnight': 'അർധരാത്രി',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'സൂര്യൻ',
      'nova': 'മിന്നൽ',
      'polar': 'ധ്രുവനക്ഷത്രം',
      'vega': 'വേഗ',
      'halo': 'പ്രഭാവലയം',
      'aurora': 'ഉഷസ്സ്',
      'comet': 'വാൽനക്ഷത്രം',
      'zenith': 'ശീർഷബിന്ദു',
      'ember': 'കനൽ',
      'astra': 'അസ്ത്ര',
      'lyra': 'വീണ',
      'sirius': 'സിറിയസ്',
      'dawn': 'പുലരി',
      'pulse': 'സ്പന്ദനം',
      'prism': 'പ്രിസം',
      'cosmos': 'പ്രപഞ്ചം',
      'flare': 'ജ്വാല',
      'arctic': 'മഞ്ഞ്',
      'lotus': 'താമര',
      'ion': 'അയോൺ',
      'crown': 'കിരീടം',
      'echo': 'പ്രതിധ്വനി',
      'orbit': 'ഭ്രമണപഥം',
      'radiant': 'തേജസ്സ്',
      'solstice': 'അയനാന്തം',
      'mirage': 'മരീചിക',
      'nebula': 'നീഹാരിക',
      'photon': 'ഫോട്ടോൺ',
      'celeste': 'ആകാശം',
      'equinox': 'വിഷുവം',
      'lumen': 'വെളിച്ചം',
      'quasar': 'ക്വാസർ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'ചന്ദ്രക്കല',
      'dusk': 'സന്ധ്യ',
      'eclipse': 'ചന്ദ്രഗ്രഹണം',
      'tide': 'വേലിയേറ്റം',
      'selene': 'പൗർണമി',
      'noctis': 'ഇരുട്ട്',
      'crescent': 'ഗർത്തം',
      'velvet': 'വെൽവെറ്റ്',
      'indigo': 'രാത്രിനീല',
      'twilight': 'വൈകുന്നേരം',
      'dream': 'സ്വപ്നം',
      'misty': 'മൂടൽമഞ്ഞ്',
      'opal': 'ഓപൽ',
      'bluehour': 'നീലയാമം',
      'iris': 'ഐറിസ്',
      'astral': 'നക്ഷത്രരാവ്',
      'rosemoon': 'റോസ് ചന്ദ്രൻ',
      'coral': 'പവിഴം',
      'blush': 'ചുവപ്പ്',
      'amethyst': 'ജമന്തിക്കല്ല്',
      'lavender': 'മാർബിൾ',
      'marine': 'കടൽ',
      'lagoon': 'ഉൾക്കടൽ',
      'mint': 'ഇളംകാറ്റ്',
      'jade': 'മരതകം',
      'pearl': 'മുത്ത്',
      'frost': 'തുഷാരം',
      'silver': 'വെള്ളി',
      'cloud': 'പഞ്ഞി',
      'moonstone': 'ചന്ദ്രകാന്തം',
      'horizon': 'ചക്രവാളം',
      'aether': 'ഈഥർ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'സ്വർണം',
      'cb692f6': 'പർപ്പിൾ',
      'cfde047': 'നാരങ്ങ',
      'cfbbf24': 'സൂര്യകാന്തി',
      'cf59e0b': 'ആംബർ',
      'cd97706': 'തേൻ',
      'cfdba74': 'പീച്ച്',
      'cfb923c': 'മധുരനാരങ്ങ',
      'cf97316': 'ഓറഞ്ച്',
      'cff8a5b': 'സാൽമൺ',
      'cfb7185': 'റോസ്',
      'cfda4af': 'ഇളം പിങ്ക്',
      'cf472b6': 'പിങ്ക്',
      'cf0abfc': 'ഓർക്കിഡ്',
      'ce879f9': 'ഫ്യൂഷിയ',
      'cd8b4fe': 'ലൈലാക്',
      'cc084fc': 'അമേത്തിസ്റ്റ്',
      'ca78bfa': 'വയലറ്റ്',
      'c8b5cf6': 'മുന്തിരി',
      'ca5b4fc': 'മേഘം',
      'c818cf8': 'നിത്യകല്യാണി',
      'c7c83fd': 'ഐറിസ്',
      'c6366f1': 'നീലം',
      'c93c5fd': 'ഹിമനീല',
      'c60a5fa': 'ആകാശനീല',
      'c38bdf8': 'കടൽനീല',
      'c0ea5e9': 'ഇന്ദ്രനീലം',
      'c67e8f9': 'അക്വാമറൈൻ',
      'c22d3ee': 'ടർക്കോയ്സ്',
      'c5eead4': 'വെള്ളപ്പച്ച',
      'c2dd4bf': 'കായൽ',
      'c14b8a6': 'നീലപ്പച്ച',
      'c6ee7b7': 'പുതിന',
      'c86efac': 'മുള',
      'ca3e635': 'ലൈം',
      'cbef264': 'പിസ്ത',
      'cd9f99d': 'ചായപ്പച്ച',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x നക്ഷത്രപ്പൊടി · പരസ്യം കാണുക';

  @override
  String dustAdOffer(int dust) {
    return 'പരസ്യം കാണുക +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'നക്ഷത്രപ്പൊടി ലഭിച്ചു: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'സമ്മാനം ഇരട്ടിയായി: നക്ഷത്രപ്പൊടി +$dust.';
  }

  @override
  String get adUnavailable =>
      'ഇപ്പോൾ പരസ്യം ലോഡ് ചെയ്യാനായില്ല. അല്പസമയം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get privacyOptions => 'സ്വകാര്യതാ ഓപ്ഷനുകൾ';

  @override
  String get notEnoughDust =>
      'ആവശ്യത്തിന് നക്ഷത്രപ്പൊടി ഇല്ല. കൂടുതൽ നേടാൻ ലെവലുകൾ പരിഹരിക്കുക.';

  @override
  String get noMistakes => 'തെറ്റുകളില്ല, നിങ്ങളുടെ ബോർഡ് ശരിയായ വഴിയിലാണ്.';

  @override
  String get alreadyChecked =>
      'ഈ ബോർഡ് നിങ്ങൾ ഇതിനകം പരിശോധിച്ചു. ആദ്യം ഒരു പുതിയ നീക്കം നടത്തുക.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'നക്ഷത്രപ്പൊടി: $dust · സൂചന: $hintTokens · പഴയപടി: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'സൂചന +$hints, പഴയപടി +$undos';
  }

  @override
  String get settings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get sfxVolume => 'ശബ്ദ ഇഫക്റ്റുകൾ';

  @override
  String get darkTheme => 'ഡാർക്ക് തീം';

  @override
  String get vibration => 'വൈബ്രേഷൻ';

  @override
  String get language => 'ഭാഷ';

  @override
  String get languageSoon => 'ഉടൻ വരുന്നു';

  @override
  String get backToMenu => 'പ്രധാന മെനുവിലേക്ക്';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · പതിപ്പ് $version';
  }

  @override
  String get tutorial => 'ട്യൂട്ടോറിയൽ';

  @override
  String get openTutorial => 'ട്യൂട്ടോറിയൽ തുറക്കുക';

  @override
  String get skip => 'ഒഴിവാക്കുക';

  @override
  String get start => 'തുടങ്ങുക';

  @override
  String get tutorialWrong => 'ഇതുവരെ ആയില്ല, ഒരിക്കൽ കൂടി ടാപ്പ് ചെയ്യുക.';

  @override
  String get tutorialWell => 'ഗംഭീരം!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ടാപ്പ് ചെയ്ത് വയ്ക്കുക',
      'pair': 'അടുത്തടുത്ത് പരമാവധി രണ്ട്',
      'lineFull': 'പകുതി നക്ഷത്രം, പകുതി ചന്ദ്രൻ',
      'constraint': '= ഉം × ഉം ചിഹ്നങ്ങൾ',
      'other': 'നിങ്ങൾ തയ്യാർ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'കള്ളിയിൽ ഓരോ തവണ ടാപ്പ് ചെയ്യുമ്പോഴും മാറും: ശൂന്യം → നക്ഷത്രം → ചന്ദ്രൻ. തിളങ്ങുന്ന കള്ളിയിൽ ഒരു നക്ഷത്രം വയ്ക്കുക.',
      'pair': 'ഒരു വരിയിലോ നിരയിലോ ഒരേ മൂന്ന് ചിഹ്നങ്ങൾ അടുത്തടുത്ത് വരരുത്. കുടുങ്ങിയാൽ സൂചന സഹായിക്കും: താഴെയുള്ള സൂചന ബട്ടൺ അമർത്തുക.',
      'lineFull': 'ഓരോ വരിയിലും നിരയിലും 3 നക്ഷത്രങ്ങളും 3 ചന്ദ്രന്മാരും ഉണ്ട്. ഈ വരിയിൽ അബദ്ധത്തിൽ നാലാമത്തെ ചന്ദ്രനെ വച്ചിട്ടുണ്ട്. പഴയപടിയാക്കുക നിങ്ങളുടെ അവസാന നീക്കം പഴയപടിയാക്കും: പഴയപടിയാക്കുക ബട്ടൺ അമർത്തുക.',
      'constraint': '= കൊണ്ട് ചേർന്ന കള്ളികൾ ഒന്നുതന്നെ, × കൊണ്ട് ചേർന്നവ വ്യത്യസ്തം. നിങ്ങളുടെ അവസാന രണ്ട് നീക്കങ്ങളിൽ തെറ്റുണ്ട്. പിഴവില്ലാതെ ബോർഡിനെ അവസാനമായി പൂർണ്ണമായി ശരിയായിരുന്ന അവസ്ഥയിലേക്ക് മടക്കും: പിഴവില്ലാതെ ബട്ടൺ അമർത്തുക.',
      'other': 'ഓരോ പസിലും ഊഹിക്കാതെ യുക്തികൊണ്ട് മാത്രം പരിഹരിക്കാം. സൂചന, പഴയപടിയാക്കുക, പിഴവില്ലാതെ എന്നിവ എല്ലാ ലെവലിലും കൂടെയുണ്ട്. ആസ്വദിക്കൂ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'സൂചന അടുത്ത ചുവടും കാരണവും കാണിക്കുന്നു: അടയാളപ്പെടുത്തിയ രണ്ട് ചന്ദ്രന്മാർക്കരികിൽ മൂന്നാമതൊരു ചന്ദ്രൻ വരില്ല. തിളങ്ങുന്ന കള്ളിയിൽ ഒരു നക്ഷത്രം വയ്ക്കുക.',
      'lineFull': 'ചന്ദ്രനെ പഴയപടിയാക്കി. ഈ വരിയിൽ ഇതിനകം 3 ചന്ദ്രന്മാരുണ്ട്; അവസാന കള്ളിയിൽ എന്ത് വരണം?',
      'constraint': 'തെറ്റായ നീക്കങ്ങൾ പഴയപടിയാക്കി. അടുത്ത കള്ളി ചന്ദ്രനാണ്, ഇടയിൽ = ഉണ്ട്; തിളങ്ങുന്ന കള്ളിയിൽ എന്ത് വരണം?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'സഹായികളും സമ്മാനങ്ങളും';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'ഓരോ ലെവലിലും സൗജന്യം: സൂചന $hints, പഴയപടി $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'ഓരോ $every ലെവലിലും ആദ്യമായി പരിഹരിക്കുമ്പോൾ സൂചന +$hints, പഴയപടി +$undos ലഭിക്കും.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'സൗജന്യ ഉപയോഗങ്ങളും ടോക്കണുകളും തീർന്നാൽ സഹായികൾക്ക് നക്ഷത്രപ്പൊടി വേണം: സൂചന $hint, പഴയപടി $undo, പിഴവില്ലാതെ $rewind. കടയിലെ സഹായികൾ ടാബിൽ നിന്ന് മുൻകൂട്ടിയും വാങ്ങാം.';
  }

  @override
  String get helperRuleCheck =>
      'പിഴവില്ലാതെ ഒരേ ബോർഡ് രണ്ടുതവണ പരിശോധിക്കില്ല; വീണ്ടും ഉപയോഗിക്കും മുമ്പ് പുതിയ നീക്കം നടത്തുക.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'പുതിയ ലെവൽ ആദ്യമായി പരിഹരിച്ചാൽ നക്ഷത്രപ്പൊടി: $reward, സൂചനയില്ലാതെയെങ്കിൽ +$bonus കൂടി. വെല്ലുവിളി ലെവലുകളിൽ സമ്മാനം $multiplier മടങ്ങ്.';
  }

  @override
  String get statsTitle => 'സ്ഥിതിവിവരം';

  @override
  String get statSolved => 'പരിഹരിച്ചവ';

  @override
  String get statBest => 'മികച്ച സമയം';

  @override
  String get statAverage => 'ശരാശരി';

  @override
  String get statNoHints => 'സൂചനയില്ലാതെ പരിഹരിച്ചവ';

  @override
  String get statLevel => 'നിലവിലെ ലെവൽ';

  @override
  String get statTotal => 'ആകെ സമയം';

  @override
  String get statHintsUsed => 'ഉപയോഗിച്ച സൂചനകൾ';

  @override
  String get statFewestMoves => 'കുറഞ്ഞ നീക്കങ്ങൾ';

  @override
  String get statAverageMoves => 'ശരാശരി നീക്കങ്ങൾ';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'പുതിയ റെക്കോർഡ്!';

  @override
  String get record => 'റെക്കോർഡ്';

  @override
  String get statsEmpty =>
      'ഇതുവരെ ലെവലുകളൊന്നും പരിഹരിച്ചിട്ടില്ല. ആദ്യ ലെവലിന് ശേഷം സ്ഥിതിവിവരം ഇവിടെ കാണാം.';

  @override
  String get rule1 =>
      'ഓരോ കള്ളിയിലും ഒരു നക്ഷത്രമോ ചന്ദ്രനോ വയ്ക്കുക. ഓരോ ടാപ്പിലും മാറും: ശൂന്യം → നക്ഷത്രം → ചന്ദ്രൻ → ശൂന്യം.';

  @override
  String get rule2 =>
      'ഒരു വരിയിലോ നിരയിലോ പരമാവധി രണ്ട് ഒരേ ചിഹ്നങ്ങൾ അടുത്തടുത്ത് വരാം.';

  @override
  String get rule3 =>
      'ഓരോ വരിയിലും നിരയിലും 3 നക്ഷത്രങ്ങളും 3 ചന്ദ്രന്മാരും ഉണ്ട്.';

  @override
  String get rule4 =>
      '= കൊണ്ട് ചേർന്ന കള്ളികൾ ഒന്നുതന്നെയും × കൊണ്ട് ചേർന്നവ വ്യത്യസ്തവുമായിരിക്കണം.';

  @override
  String get rule5 =>
      'ഓരോ പസിലും ഊഹിക്കാതെ യുക്തികൊണ്ട് മാത്രം പരിഹരിക്കാം. കുടുങ്ങിയാൽ സൂചന അടുത്ത ചുവടും കാരണവും കാണിക്കും.';

  @override
  String get hintThreeInARow =>
      'ഒരേ മൂന്ന് ചിഹ്നങ്ങൾ അടുത്തടുത്ത് വരരുത്. അടയാളപ്പെടുത്തിയ കള്ളികളിൽ ഒന്ന് മാറ്റുക.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'വരിയിൽ',
      'other': 'നിരയിൽ',
    });
    return 'ഓരോ വരിയിലും നിരയിലും 3 നക്ഷത്രങ്ങളും 3 ചന്ദ്രന്മാരും വേണം. അടയാളപ്പെടുത്തിയ $_temp0 ഈ ചിഹ്നം കൂടുതലാണ്.';
  }

  @override
  String get hintSameBroken => '= കൊണ്ട് ചേർന്ന കള്ളികളിൽ ഒരേ ചിഹ്നം വേണം.';

  @override
  String get hintDifferentBroken =>
      '× കൊണ്ട് ചേർന്ന കള്ളികളിൽ വ്യത്യസ്ത ചിഹ്നങ്ങൾ വേണം.';

  @override
  String get hintWrongCell =>
      'അടയാളപ്പെടുത്തിയ കള്ളി തെറ്റാണ്. ഇപ്പോൾ നിയമലംഘനമൊന്നുമില്ല, പക്ഷേ ഈ ചിഹ്നം കൊണ്ട് പസിൽ പരിഹരിക്കാനാവില്ല. കള്ളി മായ്ക്കുക.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'നക്ഷത്രം',
      'other': 'ചന്ദ്രൻ',
    });
    return 'അടയാളപ്പെടുത്തിയ കള്ളിയിൽ $_temp0 വേണം.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'നക്ഷത്രങ്ങൾ',
      'other': 'ചന്ദ്രന്മാർ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'നക്ഷത്രം',
      'other': 'ചന്ദ്രൻ',
    });
    return 'രണ്ട് $_temp0 അടുത്തടുത്തുണ്ട്. തുടർച്ചയായി മൂന്നെണ്ണം പാടില്ല, അതിനാൽ അടയാളപ്പെടുത്തിയ കള്ളിയിൽ $_temp1 വേണം.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'നക്ഷത്രങ്ങൾക്കിടയിൽ',
      'other': 'ചന്ദ്രന്മാർക്കിടയിൽ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'നക്ഷത്രം',
      'other': 'ചന്ദ്രൻ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'നക്ഷത്രം',
      'other': 'ചന്ദ്രൻ',
    });
    return 'രണ്ട് $_temp0 ഒരു ശൂന്യ കള്ളി മാത്രം. അവിടെ $_temp1 വച്ചാൽ തുടർച്ചയായി മൂന്നാകും, അതിനാൽ അടയാളപ്പെടുത്തിയ കള്ളിയിൽ $_temp2 വേണം.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'നക്ഷത്രം',
      'other': 'ചന്ദ്രൻ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'നക്ഷത്രം',
      'other': 'ചന്ദ്രൻ',
    });
    return '= എന്നാൽ രണ്ട് കള്ളികളും ഒന്നുതന്നെ. അടുത്ത കള്ളിയിൽ $_temp0 ആണ്, അതിനാൽ അടയാളപ്പെടുത്തിയ കള്ളിയിലും $_temp1 വേണം.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'നക്ഷത്രം',
      'other': 'ചന്ദ്രൻ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'നക്ഷത്രം',
      'other': 'ചന്ദ്രൻ',
    });
    return '× എന്നാൽ രണ്ട് കള്ളികളും വ്യത്യസ്തം. അടുത്ത കള്ളിയിൽ $_temp0 ആണ്, അതിനാൽ അടയാളപ്പെടുത്തിയ കള്ളിയിൽ $_temp1 വേണം.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'വരിയിൽ',
      'other': 'നിരയിൽ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'നക്ഷത്രങ്ങൾ',
      'other': 'ചന്ദ്രന്മാർ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'നക്ഷത്രങ്ങൾ',
      'other': 'ചന്ദ്രന്മാർ',
    });
    return 'ഈ $_temp0 ഇതിനകം 3 $_temp1 ഉണ്ട്. ബാക്കി കള്ളികളിൽ $_temp2 വേണം.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': 'വരി', 'other': 'നിര'});
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'നക്ഷത്രം',
      'other': 'ചന്ദ്രൻ',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'വരിയിലെ',
      'other': 'നിരയിലെ',
    });
    return 'ഈ $_temp0 നിയമപ്രകാരം നിറയ്ക്കുന്ന എല്ലാ വഴികളിലും അടയാളപ്പെടുത്തിയ കള്ളിയിൽ $_temp1 വരുന്നു. $_temp2 ശൂന്യ കള്ളികളും ചിഹ്നങ്ങളും ഒരുമിച്ച് ചിന്തിക്കുക.';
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
