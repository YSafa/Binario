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
    return '$value (ലെവൽ $level)';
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
  String get daily => 'ദിവസ പസിൽ';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'ദിവസ പസിൽ · $difficulty';
  }

  @override
  String get continueDaily => 'ദിവസ പസിൽ തുടരുക';

  @override
  String todaysRanking(int rank) {
    return 'ഇന്നത്തെ റാങ്കിങ് · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'പുതിയ പസിൽ $time കഴിഞ്ഞ്';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours മ $minutes മി';
  }

  @override
  String get difficultyEasy => 'എളുപ്പം';

  @override
  String get difficultyMedium => 'ഇടത്തരം';

  @override
  String get difficultyHard => 'കഠിനം';

  @override
  String get dailyLabel => 'ദിവസ';

  @override
  String get dailyStartBody =>
      'നിങ്ങളുടെ ആദ്യ ശ്രമം മാത്രമേ കണക്കാക്കൂ. പസിലിൽ നിന്ന് മാറി നിൽക്കുമ്പോൾ ക്ലോക്ക് നിൽക്കും.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'ഈ പസിലിലെ സഹായികൾ: സൂചന ×$hints, പഴയപടിയാക്കുക ×$undos. പിഴവില്ലാതെ ഇല്ല.';
  }

  @override
  String get dailyStart => 'തുടങ്ങുക';

  @override
  String get dailyOfflineTitle => 'ഇന്റർനെറ്റ് ഇല്ല';

  @override
  String get dailyOfflineBody =>
      'ദിവസ പസിലിന് ഇന്റർനെറ്റ് കണക്ഷൻ വേണം. ഓൺലൈനായ ശേഷം വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get dailyNotReady =>
      'ഇന്നത്തെ പസിൽ ഇതുവരെ തയ്യാറായിട്ടില്ല. അൽപ്പം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get dailyClosed =>
      'ഈ ദിവസത്തെ പസിൽ അടച്ചു. അടുത്തത് 00:00 UTC-ന് തുടങ്ങും.';

  @override
  String get dailyFailed =>
      'എന്തോ പിശക് സംഭവിച്ചു. അൽപ്പം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get dailyHelperUsedUp => 'ഇന്നത്തെ പസിലിന് ഈ സഹായി തീർന്നു.';

  @override
  String get profileNameTitle => 'പ്രൊഫൈൽ പേര്';

  @override
  String profileNameBody(int min, int max) {
    return 'ലീഡർബോർഡിൽ മറ്റുള്ളവർ ഈ പേര് കാണും. $min–$max അക്ഷരങ്ങളോ അക്കങ്ങളോ, വാക്കുകൾക്കിടയിൽ ഓരോ സ്പേസ്.';
  }

  @override
  String get profileNameHint => 'നിങ്ങളുടെ പേര്';

  @override
  String get profileNameInvalid => 'ഈ പേര് നിയമങ്ങൾക്ക് യോജിക്കുന്നില്ല.';

  @override
  String get save => 'സേവ് ചെയ്യുക';

  @override
  String get dailySending => 'നിങ്ങളുടെ ഫലം അയയ്ക്കുന്നു…';

  @override
  String get dailySendFailed =>
      'നിങ്ങളുടെ ഫലം അയയ്ക്കാനായില്ല. ഓൺലൈനായാലുടൻ അയയ്ക്കും.';

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String dailyYourRank(int rank, int players) {
    return 'നിങ്ങളുടെ സ്ഥാനം: $players-ൽ $rank';
  }

  @override
  String get leaderboard => 'ലീഡർബോർഡ്';

  @override
  String get leaderboardToday => 'ഇന്ന്';

  @override
  String get leaderboardYesterday => 'ഇന്നലെ';

  @override
  String get leaderboardNote => 'ദിവസം 00:00 UTC-ന് മാറും';

  @override
  String get leaderboardEmpty => 'ഇതുവരെ ആരും ഇത് പരിഹരിച്ചിട്ടില്ല.';

  @override
  String get leaderboardNotPlayed => 'ഈ ദിവസത്തെ പസിൽ നിങ്ങൾ പരിഹരിച്ചില്ല.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'ആദ്യ 3 പേർക്ക് സമ്മാനം: $first / $second / $third നക്ഷത്രപ്പൊടി';
  }

  @override
  String get streakTitle => 'ദിവസ തുടർച്ച';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ദിവസം',
      one: '1 ദിവസം',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'ഫ്രീസുകൾ: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'തുടർച്ച വളർത്താൻ എല്ലാ ദിവസവും ദിവസ പസിൽ പരിഹരിക്കുക. ഫ്രീസ് നഷ്ടമായ ഒരു ദിവസം രക്ഷിക്കും, പക്ഷേ തുടർച്ചയിൽ കൂട്ടില്ല. ഓരോ $week ദിവസത്തിലും +$bonus നക്ഷത്രപ്പൊടി കിട്ടും.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'ഒരു ഫ്രീസ് നേടാൻ $solves ദിവസ പസിലുകൾ കൂടി പരിഹരിക്കുക.';
  }

  @override
  String get streakFreezeFull =>
      'നിങ്ങളുടെ ഫ്രീസുകൾ നിറഞ്ഞു. ഒന്ന് ഉപയോഗിച്ചാൽ പുതിയത് ശേഖരിക്കാൻ തുടങ്ങും.';

  @override
  String get prizeTitle => 'അഭിനന്ദനങ്ങൾ!';

  @override
  String prizeBody(int rank, int dust) {
    return 'ഇന്നലത്തെ ദിവസ പസിലിൽ നിങ്ങൾ #$rank സ്ഥാനം നേടി! +$dust നക്ഷത്രപ്പൊടി';
  }

  @override
  String get freezeName => 'തുടർച്ച ഫ്രീസ്';

  @override
  String freezeInfo(int max) {
    return 'ഒരു ദിവസം നഷ്ടമായാൽ നിങ്ങളുടെ ദിവസ തുടർച്ച നിലനിർത്തും. പരമാവധി $max എണ്ണം സൂക്ഷിക്കാം.';
  }

  @override
  String get freezeBuy => 'വാങ്ങുക';

  @override
  String freezeConfirm(int price) {
    return '$price നക്ഷത്രപ്പൊടിക്ക് 1 തുടർച്ച ഫ്രീസ് വാങ്ങണോ?';
  }

  @override
  String get freezeBought => 'തുടർച്ച ഫ്രീസ് വാങ്ങി.';

  @override
  String get profileName => 'പ്രൊഫൈൽ പേര്';

  @override
  String get change => 'മാറ്റുക';

  @override
  String freezeFull(int max) {
    return 'പരമാവധി $max ഫ്രീസുകൾ സൂക്ഷിക്കാം.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'ലിങ്ക് ചെയ്യുക';

  @override
  String get linkedGooglePlay => 'ലിങ്ക് ചെയ്തു';

  @override
  String get linkedGooglePlayDone =>
      'നിങ്ങളുടെ പ്രൊഫൈൽ Google Play-യുമായി ലിങ്ക് ചെയ്തു. പുതിയ ഫോണിലും ലിങ്ക് ചെയ്താൽ പേരും തുടർച്ചയും പുരോഗതിയും കൂടെ വരും.';

  @override
  String get linkedGooglePlaySwitched =>
      'ഈ Google Play അക്കൗണ്ടിന്റെ പ്രൊഫൈലിലേക്ക് മാറി.';

  @override
  String get linkFailed =>
      'Google Play-യുമായി ലിങ്ക് ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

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
  String get unlinkTitle => 'Google Play ലിങ്ക് ഒഴിവാക്കണോ?';

  @override
  String get unlinkBody =>
      'നിങ്ങളുടെ പുരോഗതി ഈ ഫോണിൽ തുടരും; ക്ലൗഡ് സേവും പേരും തുടർച്ചയും Google Play അക്കൗണ്ടിൽ തുടരും. അക്കൗണ്ട് മാറാൻ ആദ്യം Play Games ആപ്പിൽ അക്കൗണ്ട് മാറ്റുക, പിന്നെ ഇവിടെ വീണ്ടും ലിങ്ക് ചെയ്യുക ടാപ്പ് ചെയ്യുക.';

  @override
  String get unlink => 'ലിങ്ക് ഒഴിവാക്കുക';

  @override
  String get unlinkDone => 'Google Play ലിങ്ക് ഒഴിവാക്കി.';

  @override
  String get adFreeActive => 'പരസ്യരഹിതം';

  @override
  String get redeemCode => 'കോഡ് ഉപയോഗിക്കുക';

  @override
  String get redeemCodeBody =>
      'നിങ്ങൾക്ക് കിട്ടിയ കോഡ് ടൈപ്പ് ചെയ്യുക. ഓരോ കോഡും ഒരു അക്കൗണ്ടിൽ ഒരിക്കൽ മാത്രം പ്രവർത്തിക്കും.';

  @override
  String get redeem => 'ഉപയോഗിക്കുക';

  @override
  String get codeInvalid => 'ഈ കോഡ് സാധുവല്ല. അക്ഷരങ്ങൾ പരിശോധിക്കുക.';

  @override
  String get codeAlreadyUsed => 'നിങ്ങൾ ഈ കോഡ് മുമ്പേ ഉപയോഗിച്ചു.';

  @override
  String get codeUsedUp => 'ഈ കോഡ് മുഴുവനായും ഉപയോഗിച്ചുകഴിഞ്ഞു.';

  @override
  String get codeExpired => 'ഈ കോഡിന്റെ കാലാവധി കഴിഞ്ഞു.';

  @override
  String get codeOffline => 'കോഡ് ഉപയോഗിക്കാൻ ഇന്റർനെറ്റ് കണക്ഷൻ വേണം.';

  @override
  String get codeRedeemed => 'കോഡ് ഉപയോഗിച്ചു';

  @override
  String codeRewardDust(int dust) {
    return '+$dust നക്ഷത്രപ്പൊടി';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'പരസ്യങ്ങൾ നീക്കി';

  @override
  String codeRewardItem(String name) {
    return 'പുതിയത്: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'ഈ കോഡ് നൽകുന്നതെല്ലാം നിങ്ങളുടെ കൈയിൽ ഇതിനകം ഉണ്ട്.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play ലിങ്ക് ചെയ്താൽ (ക്രമീകരണങ്ങൾ) പരസ്യരഹിത കളി പുതിയ ഫോണിലേക്കും വരും.';

  @override
  String get shopDust => 'പൊടി';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString നക്ഷത്രപ്പൊടി';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% കൂടുതൽ';
  }

  @override
  String get removeAds => 'പരസ്യങ്ങൾ നീക്കുക';

  @override
  String get removeAdsBody =>
      'ലെവലുകൾക്കിടയിൽ ഇനി പരസ്യങ്ങളില്ല. നിങ്ങളുടെ Google അക്കൗണ്ടിനൊപ്പം നിൽക്കും, പുതിയ ഫോണിലും.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString നക്ഷത്രപ്പൊടി ചേർത്തു.';
  }

  @override
  String get storePending =>
      'പേയ്മെന്റ് തീർപ്പാകാനുണ്ട്. പൂർത്തിയായാലുടൻ ചേർക്കും.';

  @override
  String get storeFailed => 'വാങ്ങൽ പൂർത്തിയായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get storeUnavailable =>
      'ഇപ്പോൾ വാങ്ങലുകൾ ലഭ്യമല്ല. Google Play Store ഇൻസ്റ്റാൾ ചെയ്ത് അപ്ഡേറ്റ് ചെയ്തിട്ടുണ്ടോ എന്ന് നോക്കുക.';

  @override
  String get dailyReminder => 'ദിവസ ഓർമ്മപ്പെടുത്തൽ';

  @override
  String get reminderTitle => 'പുതിയ ദിവസ പസിൽ തയ്യാർ';

  @override
  String get reminderBody => 'ഇന്നത്തെ പസിൽ നിങ്ങളെ കാത്തിരിക്കുന്നു.';

  @override
  String reminderBodyStreak(int count) {
    return 'നിങ്ങളുടെ $count ദിവസ തുടർച്ച തുടരൂ!';
  }

  @override
  String get reminderAskTitle => 'നാളെ ഓർമ്മിപ്പിക്കണോ?';

  @override
  String get reminderAskBody =>
      'അടുത്ത ദിവസ പസിൽ തയ്യാറാകുമ്പോൾ ഞങ്ങൾക്ക് അറിയിപ്പ് അയയ്ക്കാം. ക്രമീകരണങ്ങളിൽ എപ്പോൾ വേണമെങ്കിലും ഓഫ് ചെയ്യാം.';

  @override
  String get reminderAskYes => 'അതെ, ഓർമ്മിപ്പിക്കൂ';

  @override
  String get reminderAskNo => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get reminderDenied =>
      'ഈ ആപ്പിന്റെ അറിയിപ്പുകൾ ഓഫാണ്. ഫോണിന്റെ ക്രമീകരണങ്ങളിൽ അനുവദിക്കാം.';

  @override
  String get cloudSaveTitle => 'ക്ലൗഡ് സേവ് കണ്ടെത്തി';

  @override
  String get cloudSaveBody =>
      'ഈ Google Play അക്കൗണ്ടിൽ മറ്റൊരു പുരോഗതി സേവ് ചെയ്തിട്ടുണ്ട്. ഏത് സൂക്ഷിക്കണം? മറ്റേത് മാറ്റിസ്ഥാപിക്കും.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'ക്ലൗഡ്: ലെവൽ $level · $dust നക്ഷത്രപ്പൊടി';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'ഈ ഫോൺ: ലെവൽ $level · $dust നക്ഷത്രപ്പൊടി';
  }

  @override
  String get cloudSaveUseCloud => 'ക്ലൗഡ്';

  @override
  String get cloudSaveUsePhone => 'ഈ ഫോൺ';

  @override
  String cloudSaveRestored(int level) {
    return 'ക്ലൗഡ് സേവ് ലോഡ് ചെയ്തു: ലെവൽ $level.';
  }

  @override
  String get deleteAccount => 'എന്റെ അക്കൗണ്ട് ഇല്ലാതാക്കുക';

  @override
  String get deleteAccountTitle => 'നിങ്ങളുടെ അക്കൗണ്ട് ഇല്ലാതാക്കണോ?';

  @override
  String get deleteAccountBody =>
      'നിങ്ങളുടെ പ്രൊഫൈൽ പേര്, തുടർച്ച, ക്ലൗഡ് സേവ്, ലീഡർബോർഡ് വരികൾ എന്നിവ ഇല്ലാതാകും. ലെവൽ പുരോഗതിയും നക്ഷത്രപ്പൊടിയും ഈ ഫോണിൽ തുടരും. ഇത് പഴയപടിയാക്കാനാവില്ല.';

  @override
  String get deleteAccountDone => 'നിങ്ങളുടെ അക്കൗണ്ട് ഇല്ലാതാക്കി.';

  @override
  String get delete => 'ഇല്ലാതാക്കുക';

  @override
  String dailyServerError(String code) {
    return 'സെർവറിൽ എന്തോ പിശക് സംഭവിച്ചു ($code). അൽപ്പം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';
  }
}
