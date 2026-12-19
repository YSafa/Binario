// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get subtitle => 'ਤਾਰਿਆਂ ਅਤੇ ਚੰਨਾਂ ਦੀ ਤਰਕ ਬੁਝਾਰਤ';

  @override
  String get play => 'ਖੇਡੋ';

  @override
  String get continueGame => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get howToPlay => 'ਕਿਵੇਂ ਖੇਡਣਾ ਹੈ';

  @override
  String get ok => 'ਠੀਕ ਹੈ';

  @override
  String get back => 'ਪਿੱਛੇ';

  @override
  String level(int n) {
    return 'ਪੱਧਰ $n';
  }

  @override
  String playLevel(int n) {
    return 'ਖੇਡੋ · ਪੱਧਰ $n';
  }

  @override
  String continueLevel(int n) {
    return 'ਜਾਰੀ ਰੱਖੋ · ਪੱਧਰ $n';
  }

  @override
  String get levels => 'ਪੱਧਰ';

  @override
  String get levelNotSolved => 'ਅਜੇ ਹੱਲ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get levelNoRecord =>
      'ਇਸ ਪੱਧਰ ਦਾ ਅਜੇ ਕੋਈ ਰਿਕਾਰਡ ਨਹੀਂ। ਦੁਬਾਰਾ ਹੱਲ ਕਰੋ ਤਾਂ ਇੱਥੇ ਦਿਸੇਗਾ।';

  @override
  String get recordTime => 'ਸਭ ਤੋਂ ਵਧੀਆ ਸਮਾਂ';

  @override
  String get recordMoves => 'ਸਭ ਤੋਂ ਘੱਟ ਚਾਲਾਂ';

  @override
  String get recordNoHints => 'ਬਿਨਾਂ ਸੰਕੇਤ';

  @override
  String get yes => 'ਹਾਂ';

  @override
  String get no => 'ਨਹੀਂ';

  @override
  String get cancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get abandonTitle => 'ਅਧੂਰਾ ਪੱਧਰ';

  @override
  String abandonBody(int unfinished, int next) {
    return 'ਪੱਧਰ $unfinished ਅਧੂਰਾ ਹੈ। ਇਸਨੂੰ ਛੱਡ ਕੇ ਪੱਧਰ $next ਖੋਲ੍ਹਣਾ ਹੈ? ਅਧੂਰੇ ਪੱਧਰ ਦੀ ਤਰੱਕੀ ਮਿਟ ਜਾਵੇਗੀ।';
  }

  @override
  String get challenge => 'ਚੁਣੌਤੀ ✦';

  @override
  String get challengeBody =>
      'ਇਸ ਪੱਧਰ ਵਿੱਚ ਥੋੜ੍ਹਾ ਹੋਰ ਸੋਚਣਾ ਪਵੇਗਾ: ਸ਼ਾਇਦ ਪੂਰੀ ਕਤਾਰ ਜਾਂ ਕਾਲਮ ਇਕੱਠੇ ਦੇਖਣਾ ਪਵੇ।';

  @override
  String get time => 'ਸਮਾਂ';

  @override
  String get moves => 'ਚਾਲਾਂ';

  @override
  String get levelLabel => 'ਪੱਧਰ';

  @override
  String get hints => 'ਸੰਕੇਤ';

  @override
  String get winTitle => 'ਬੁਝਾਰਤ ਹੱਲ ਹੋ ਗਈ';

  @override
  String get nextLevel => 'ਅਗਲਾ ਪੱਧਰ';

  @override
  String get mainMenu => 'ਮੁੱਖ ਮੀਨੂ';

  @override
  String get hint => 'ਸੰਕੇਤ';

  @override
  String get hintTitle => 'ਸੰਕੇਤ';

  @override
  String get hintMistakeTitle => 'ਇੱਕ ਗ਼ਲਤੀ ਹੈ';

  @override
  String get applyHint => 'ਰੱਖੋ';

  @override
  String get clearCell => 'ਮਿਟਾਓ';

  @override
  String get close => 'ਬੰਦ ਕਰੋ';

  @override
  String get undo => 'ਵਾਪਸ ਲਓ';

  @override
  String get restart => 'ਮੁੜ ਸ਼ੁਰੂ';

  @override
  String get rewind => 'ਬੇਦਾਗ਼';

  @override
  String get dust => 'ਤਾਰਿਆਂ ਦੀ ਧੂੜ';

  @override
  String get token => 'ਟੋਕਨ';

  @override
  String get free => 'ਮੁਫ਼ਤ';

  @override
  String get shop => 'ਦੁਕਾਨ';

  @override
  String get shopThemes => 'ਥੀਮ';

  @override
  String get shopStars => 'ਤਾਰੇ';

  @override
  String get shopMoons => 'ਚੰਨ';

  @override
  String get shopColors => 'ਰੰਗ';

  @override
  String get helpers => 'ਸਹਾਇਕ';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'ਸੰਕੇਤ',
      'undo': 'ਵਾਪਸ ਲਓ',
      'other': 'ਬੇਦਾਗ਼',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'ਅਗਲਾ ਕਦਮ ਅਤੇ ਉਸਦਾ ਕਾਰਨ ਦਿਖਾਉਂਦਾ ਹੈ; ਬੋਰਡ ਉੱਤੇ ਗ਼ਲਤੀ ਹੋਵੇ ਤਾਂ ਪਹਿਲਾਂ ਉਹ।',
      'undo': 'ਤੁਹਾਡੀ ਆਖ਼ਰੀ ਚਾਲ ਵਾਪਸ ਲੈਂਦਾ ਹੈ।',
      'other': 'ਬੋਰਡ ਨੂੰ ਆਖ਼ਰੀ ਵਾਰ ਪੂਰੀ ਤਰ੍ਹਾਂ ਸਹੀ ਹਾਲਤ ਵਿੱਚ ਮੋੜਦਾ ਹੈ ਅਤੇ ਬਾਅਦ ਦੀਆਂ ਚਾਲਾਂ ਵਾਪਸ ਲੈਂਦਾ ਹੈ।',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'ਤੁਹਾਡੇ ਕੋਲ: $n';
  }

  @override
  String get all => 'ਸਾਰੇ';

  @override
  String get confirmPurchase => 'ਖ਼ਰੀਦਦਾਰੀ';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'ਖ਼ਰੀਦੋ · $count × $name · ਧੂੜ: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name ਤਾਰਿਆਂ ਦੀ ਧੂੜ $price ਵਿੱਚ। ਪੁਸ਼ਟੀ ਕਰਨੀ ਹੈ?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'ਜੋੜਿਆ ਗਿਆ: $count × $name।';
  }

  @override
  String get colorFor => 'ਰੰਗ:';

  @override
  String get forStars => 'ਤਾਰੇ';

  @override
  String get forMoons => 'ਚੰਨ';

  @override
  String get usedOnStars => 'ਤਾਰਿਆਂ ਉੱਤੇ';

  @override
  String get usedOnMoons => 'ਚੰਨਾਂ ਉੱਤੇ';

  @override
  String usedOn(String where) {
    return '$where ਵਰਤੋਂ ਵਿੱਚ';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ਚੰਨਾਂ',
      'other': 'ਤਾਰਿਆਂ',
    });
    return 'ਇਹ ਰੰਗ $_temp0 ਉੱਤੇ ਵਰਤਿਆ ਜਾ ਰਿਹਾ ਹੈ। ਤਾਰੇ ਅਤੇ ਚੰਨ ਇੱਕੋ ਰੰਗ ਦੇ ਨਹੀਂ ਹੋ ਸਕਦੇ।';
  }

  @override
  String get inventory => 'ਸੰਗ੍ਰਹਿ';

  @override
  String get inUse => 'ਵਰਤੋਂ ਵਿੱਚ';

  @override
  String get owned => 'ਤੁਹਾਡਾ';

  @override
  String get use => 'ਵਰਤੋ';

  @override
  String buyFor(int price) {
    return 'ਖ਼ਰੀਦੋ · ਤਾਰਿਆਂ ਦੀ ਧੂੜ: $price';
  }

  @override
  String get bought => 'ਖ਼ਰੀਦਿਆ ਅਤੇ ਵਰਤੋਂ ਵਿੱਚ ਹੈ।';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'ਦਿੱਖ: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'ਰਾਤ',
      'sunset': 'ਸੂਰਜ ਡੁੱਬਣਾ',
      'ocean': 'ਮਹਾਂਸਾਗਰ',
      'forest': 'ਜੰਗਲ',
      'lavender': 'ਲਵੈਂਡਰ',
      'aurora': 'ਧਰੁਵੀ ਰੌਸ਼ਨੀ',
      'desert': 'ਮਾਰੂਥਲ',
      'glacier': 'ਗਲੇਸ਼ੀਅਰ',
      'nebula': 'ਆਕਾਸ਼ਗੰਗਾ',
      'coral': 'ਮੂੰਗੇ ਦੀ ਚਟਾਨ',
      'midnight': 'ਅੱਧੀ ਰਾਤ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'ਸੂਰਜ',
      'nova': 'ਚਮਕ',
      'polar': 'ਧਰੂ ਤਾਰਾ',
      'vega': 'ਵੇਗਾ',
      'halo': 'ਪ੍ਰਭਾ ਮੰਡਲ',
      'aurora': 'ਊਸ਼ਾ',
      'comet': 'ਪੂਛਲ ਤਾਰਾ',
      'zenith': 'ਸਿਖਰ',
      'ember': 'ਅੰਗਿਆਰ',
      'astra': 'ਅਸਤਰਾ',
      'lyra': 'ਵੀਣਾ',
      'sirius': 'ਸਿਰੀਅਸ',
      'dawn': 'ਸਵੇਰ',
      'pulse': 'ਧੜਕਣ',
      'prism': 'ਪ੍ਰਿਜ਼ਮ',
      'cosmos': 'ਬ੍ਰਹਿਮੰਡ',
      'flare': 'ਲਾਟ',
      'arctic': 'ਕੋਰਾ',
      'lotus': 'ਕਮਲ',
      'ion': 'ਆਇਨ',
      'crown': 'ਤਾਜ',
      'echo': 'ਗੂੰਜ',
      'orbit': 'ਪੰਧ',
      'radiant': 'ਤੇਜ',
      'solstice': 'ਸੰਗਰਾਂਦ',
      'mirage': 'ਮ੍ਰਿਗਤ੍ਰਿਸ਼ਨਾ',
      'nebula': 'ਨੀਹਾਰਿਕਾ',
      'photon': 'ਫ਼ੋਟੋਨ',
      'celeste': 'ਅਸਮਾਨ',
      'equinox': 'ਸਮਰਾਤ',
      'lumen': 'ਚਾਨਣ',
      'quasar': 'ਕਵਾਸਰ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'ਦੂਜ ਦਾ ਚੰਨ',
      'dusk': 'ਤਰਕਾਲਾਂ',
      'eclipse': 'ਚੰਨ ਗ੍ਰਹਿਣ',
      'tide': 'ਜਵਾਰ',
      'selene': 'ਪੂਰਨਮਾਸ਼ੀ',
      'noctis': 'ਹਨੇਰਾ',
      'crescent': 'ਟੋਆ',
      'velvet': 'ਮਖ਼ਮਲ',
      'indigo': 'ਰਾਤ ਦਾ ਨੀਲਾ',
      'twilight': 'ਸ਼ਾਮ',
      'dream': 'ਸੁਪਨਾ',
      'misty': 'ਧੁੰਦ',
      'opal': 'ਓਪਲ',
      'bluehour': 'ਨੀਲਾ ਪਹਿਰ',
      'iris': 'ਆਇਰਿਸ',
      'astral': 'ਤਾਰਿਆਂ ਭਰੀ',
      'rosemoon': 'ਗੁਲਾਬੀ ਚੰਨ',
      'coral': 'ਮੂੰਗਾ',
      'blush': 'ਲਾਲੀ',
      'amethyst': 'ਜਾਮਨੀ ਨਗ',
      'lavender': 'ਸੰਗਮਰਮਰ',
      'marine': 'ਸਮੁੰਦਰ',
      'lagoon': 'ਖਾੜੀ',
      'mint': 'ਪੌਣ',
      'jade': 'ਪੰਨਾ',
      'pearl': 'ਮੋਤੀ',
      'frost': 'ਤ੍ਰੇਲ',
      'silver': 'ਚਾਂਦੀ',
      'cloud': 'ਰੂੰ',
      'moonstone': 'ਚੰਦਰਕਾਂਤ',
      'horizon': 'ਦਿਸਹੱਦਾ',
      'aether': 'ਈਥਰ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'ਸੁਨਹਿਰੀ',
      'cb692f6': 'ਬੈਂਗਣੀ',
      'cfde047': 'ਨਿੰਬੂ',
      'cfbbf24': 'ਸੂਰਜਮੁਖੀ',
      'cf59e0b': 'ਅੰਬਰ',
      'cd97706': 'ਸ਼ਹਿਦ',
      'cfdba74': 'ਆੜੂ',
      'cfb923c': 'ਕਿੰਨੂ',
      'cf97316': 'ਸੰਤਰੀ',
      'cff8a5b': 'ਸੈਮਨ',
      'cfb7185': 'ਗੁਲਾਬ',
      'cfda4af': 'ਹਲਕਾ ਗੁਲਾਬੀ',
      'cf472b6': 'ਗੁਲਾਬੀ',
      'cf0abfc': 'ਆਰਕਿਡ',
      'ce879f9': 'ਫ਼ੂਸ਼ੀਆ',
      'cd8b4fe': 'ਲਾਈਲੈਕ',
      'cc084fc': 'ਜਾਮਨੀ',
      'ca78bfa': 'ਬਨਫ਼ਸ਼ੀ',
      'c8b5cf6': 'ਅੰਗੂਰੀ',
      'ca5b4fc': 'ਬੱਦਲ',
      'c818cf8': 'ਸਦਾਬਹਾਰ',
      'c7c83fd': 'ਆਇਰਿਸ',
      'c6366f1': 'ਨੀਲ',
      'c93c5fd': 'ਬਰਫ਼ੀਲਾ ਨੀਲਾ',
      'c60a5fa': 'ਅਸਮਾਨੀ',
      'c38bdf8': 'ਸਮੁੰਦਰੀ',
      'c0ea5e9': 'ਨੀਲਮ',
      'c67e8f9': 'ਐਕਵਾਮਰੀਨ',
      'c22d3ee': 'ਫ਼ਿਰੋਜ਼ੀ',
      'c5eead4': 'ਪਾਣੀ ਹਰਾ',
      'c2dd4bf': 'ਲੈਗੂਨ',
      'c14b8a6': 'ਨੀਲਾ-ਹਰਾ',
      'c6ee7b7': 'ਪੁਦੀਨਾ',
      'c86efac': 'ਕਰੂੰਬਲ',
      'ca3e635': 'ਲਾਈਮ',
      'cbef264': 'ਪਿਸਤਾ',
      'cd9f99d': 'ਚਾਹ ਹਰਾ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x ਤਾਰਿਆਂ ਦੀ ਧੂੜ · ਇਸ਼ਤਿਹਾਰ ਦੇਖੋ';

  @override
  String dustAdOffer(int dust) {
    return 'ਇਸ਼ਤਿਹਾਰ ਦੇਖੋ +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'ਤੁਹਾਨੂੰ ਤਾਰਿਆਂ ਦੀ ਧੂੜ ਮਿਲੀ: +$dust।';
  }

  @override
  String rewardDoubled(int dust) {
    return 'ਇਨਾਮ ਦੁੱਗਣਾ: ਤਾਰਿਆਂ ਦੀ ਧੂੜ +$dust।';
  }

  @override
  String get adUnavailable =>
      'ਹੁਣੇ ਇਸ਼ਤਿਹਾਰ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ। ਥੋੜ੍ਹੀ ਦੇਰ ਬਾਅਦ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get privacyOptions => 'ਪਰਦੇਦਾਰੀ ਵਿਕਲਪ';

  @override
  String get notEnoughDust =>
      'ਲੋੜੀਂਦੀ ਤਾਰਿਆਂ ਦੀ ਧੂੜ ਨਹੀਂ ਹੈ। ਹੋਰ ਲੈਣ ਲਈ ਪੱਧਰ ਹੱਲ ਕਰੋ।';

  @override
  String get noMistakes => 'ਕੋਈ ਗ਼ਲਤੀ ਨਹੀਂ, ਤੁਹਾਡਾ ਬੋਰਡ ਸਹੀ ਰਾਹ ਉੱਤੇ ਹੈ।';

  @override
  String get alreadyChecked =>
      'ਤੁਸੀਂ ਇਹ ਬੋਰਡ ਪਹਿਲਾਂ ਹੀ ਜਾਂਚ ਚੁੱਕੇ ਹੋ। ਪਹਿਲਾਂ ਨਵੀਂ ਚਾਲ ਚੱਲੋ।';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'ਤਾਰਿਆਂ ਦੀ ਧੂੜ: $dust · ਸੰਕੇਤ: $hintTokens · ਵਾਪਸੀ: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'ਸੰਕੇਤ +$hints, ਵਾਪਸੀ +$undos';
  }

  @override
  String get settings => 'ਸੈਟਿੰਗਾਂ';

  @override
  String get sfxVolume => 'ਧੁਨੀ ਪ੍ਰਭਾਵ';

  @override
  String get darkTheme => 'ਡਾਰਕ ਥੀਮ';

  @override
  String get vibration => 'ਕੰਬਣੀ';

  @override
  String get language => 'ਭਾਸ਼ਾ';

  @override
  String get languageSoon => 'ਜਲਦੀ ਆ ਰਿਹਾ ਹੈ';

  @override
  String get backToMenu => 'ਮੁੱਖ ਮੀਨੂ ਉੱਤੇ ਵਾਪਸ';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · ਸੰਸਕਰਣ $version';
  }

  @override
  String get tutorial => 'ਟਿਊਟੋਰੀਅਲ';

  @override
  String get openTutorial => 'ਟਿਊਟੋਰੀਅਲ ਖੋਲ੍ਹੋ';

  @override
  String get skip => 'ਛੱਡੋ';

  @override
  String get start => 'ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get tutorialWrong => 'ਅਜੇ ਨਹੀਂ, ਇੱਕ ਵਾਰ ਹੋਰ ਟੈਪ ਕਰੋ।';

  @override
  String get tutorialWell => 'ਬਹੁਤ ਵਧੀਆ!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ਟੈਪ ਕਰਕੇ ਰੱਖੋ',
      'pair': 'ਨਾਲ-ਨਾਲ ਵੱਧ ਤੋਂ ਵੱਧ ਦੋ',
      'lineFull': 'ਅੱਧੇ ਤਾਰੇ, ਅੱਧੇ ਚੰਨ',
      'constraint': '= ਅਤੇ × ਨਿਸ਼ਾਨ',
      'other': 'ਤੁਸੀਂ ਤਿਆਰ ਹੋ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ਖਾਨੇ ਉੱਤੇ ਹਰ ਟੈਪ ਉਸਨੂੰ ਬਦਲਦਾ ਹੈ: ਖ਼ਾਲੀ → ਤਾਰਾ → ਚੰਨ। ਚਮਕਦੇ ਖਾਨੇ ਵਿੱਚ ਇੱਕ ਤਾਰਾ ਰੱਖੋ।',
      'pair': 'ਕਤਾਰ ਜਾਂ ਕਾਲਮ ਵਿੱਚ ਤਿੰਨ ਇੱਕੋ ਜਿਹੇ ਨਿਸ਼ਾਨ ਨਾਲ-ਨਾਲ ਨਹੀਂ ਹੋ ਸਕਦੇ। ਅਟਕ ਜਾਓ ਤਾਂ ਸੰਕੇਤ ਮਦਦ ਕਰਦਾ ਹੈ: ਹੇਠਾਂ ਸੰਕੇਤ ਬਟਨ ਦਬਾਓ।',
      'lineFull': 'ਹਰ ਕਤਾਰ ਅਤੇ ਕਾਲਮ ਵਿੱਚ 3 ਤਾਰੇ ਅਤੇ 3 ਚੰਨ ਹੁੰਦੇ ਹਨ। ਇਸ ਕਤਾਰ ਵਿੱਚ ਗ਼ਲਤੀ ਨਾਲ ਚੌਥਾ ਚੰਨ ਰੱਖਿਆ ਗਿਆ ਹੈ। ਵਾਪਸ ਲਓ ਤੁਹਾਡੀ ਆਖ਼ਰੀ ਚਾਲ ਵਾਪਸ ਲੈਂਦਾ ਹੈ: ਵਾਪਸ ਲਓ ਬਟਨ ਦਬਾਓ।',
      'constraint': '= ਨਾਲ ਜੁੜੇ ਖਾਨੇ ਇੱਕੋ ਜਿਹੇ, × ਨਾਲ ਜੁੜੇ ਵੱਖਰੇ ਹੁੰਦੇ ਹਨ। ਤੁਹਾਡੀਆਂ ਆਖ਼ਰੀ ਦੋ ਚਾਲਾਂ ਵਿੱਚ ਗ਼ਲਤੀ ਹੈ। ਬੇਦਾਗ਼ ਬੋਰਡ ਨੂੰ ਆਖ਼ਰੀ ਵਾਰ ਪੂਰੀ ਤਰ੍ਹਾਂ ਸਹੀ ਹਾਲਤ ਵਿੱਚ ਮੋੜਦਾ ਹੈ: ਬੇਦਾਗ਼ ਬਟਨ ਦਬਾਓ।',
      'other': 'ਹਰ ਬੁਝਾਰਤ ਅੰਦਾਜ਼ੇ ਬਿਨਾਂ ਸਿਰਫ਼ ਤਰਕ ਨਾਲ ਹੱਲ ਹੁੰਦੀ ਹੈ। ਸੰਕੇਤ, ਵਾਪਸ ਲਓ ਅਤੇ ਬੇਦਾਗ਼ ਹਰ ਪੱਧਰ ਉੱਤੇ ਤੁਹਾਡੇ ਨਾਲ ਹਨ। ਮਜ਼ਾ ਲਓ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'ਸੰਕੇਤ ਅਗਲਾ ਕਦਮ ਅਤੇ ਕਾਰਨ ਦਿਖਾਉਂਦਾ ਹੈ: ਨਿਸ਼ਾਨ ਲੱਗੇ ਦੋ ਚੰਨਾਂ ਦੇ ਨਾਲ ਤੀਜਾ ਚੰਨ ਨਹੀਂ ਆ ਸਕਦਾ। ਚਮਕਦੇ ਖਾਨੇ ਵਿੱਚ ਇੱਕ ਤਾਰਾ ਰੱਖੋ।',
      'lineFull': 'ਚੰਨ ਵਾਪਸ ਲੈ ਲਿਆ ਗਿਆ। ਇਸ ਕਤਾਰ ਵਿੱਚ ਪਹਿਲਾਂ ਹੀ 3 ਚੰਨ ਹਨ; ਆਖ਼ਰੀ ਖਾਨੇ ਵਿੱਚ ਕੀ ਆਵੇਗਾ?',
      'constraint': 'ਗ਼ਲਤ ਚਾਲਾਂ ਵਾਪਸ ਲੈ ਲਈਆਂ ਗਈਆਂ। ਨਾਲ ਵਾਲਾ ਖਾਨਾ ਚੰਨ ਹੈ ਅਤੇ ਵਿਚਕਾਰ = ਹੈ; ਚਮਕਦੇ ਖਾਨੇ ਵਿੱਚ ਕੀ ਆਵੇਗਾ?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'ਸਹਾਇਕ ਅਤੇ ਇਨਾਮ';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'ਹਰ ਪੱਧਰ ਵਿੱਚ ਮੁਫ਼ਤ: ਸੰਕੇਤ $hints, ਵਾਪਸੀ $undos।';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'ਹਰ $every ਪੱਧਰਾਂ ਉੱਤੇ ਪਹਿਲੀ ਵਾਰ ਹੱਲ ਕਰਨ ਨਾਲ ਸੰਕੇਤ +$hints ਅਤੇ ਵਾਪਸੀ +$undos ਮਿਲਦੇ ਹਨ।';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'ਮੁਫ਼ਤ ਵਰਤੋਂ ਅਤੇ ਟੋਕਨ ਮੁੱਕਣ ਉੱਤੇ ਸਹਾਇਕਾਂ ਲਈ ਤਾਰਿਆਂ ਦੀ ਧੂੜ ਲੱਗਦੀ ਹੈ: ਸੰਕੇਤ $hint, ਵਾਪਸੀ $undo, ਬੇਦਾਗ਼ $rewind। ਦੁਕਾਨ ਦੇ ਸਹਾਇਕ ਟੈਬ ਤੋਂ ਪਹਿਲਾਂ ਵੀ ਖ਼ਰੀਦ ਸਕਦੇ ਹੋ।';
  }

  @override
  String get helperRuleCheck =>
      'ਬੇਦਾਗ਼ ਇੱਕੋ ਬੋਰਡ ਦੋ ਵਾਰ ਨਹੀਂ ਜਾਂਚਦਾ; ਮੁੜ ਵਰਤਣ ਤੋਂ ਪਹਿਲਾਂ ਨਵੀਂ ਚਾਲ ਚੱਲੋ।';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'ਨਵਾਂ ਪੱਧਰ ਪਹਿਲੀ ਵਾਰ ਹੱਲ ਕਰਨ ਉੱਤੇ ਤਾਰਿਆਂ ਦੀ ਧੂੜ: $reward, ਬਿਨਾਂ ਸੰਕੇਤ ਹੋਰ +$bonus। ਚੁਣੌਤੀ ਪੱਧਰਾਂ ਵਿੱਚ ਇਨਾਮ $multiplier ਗੁਣਾ।';
  }

  @override
  String get statsTitle => 'ਅੰਕੜੇ';

  @override
  String get statSolved => 'ਹੱਲ ਕੀਤੇ';

  @override
  String get statBest => 'ਸਭ ਤੋਂ ਵਧੀਆ ਸਮਾਂ';

  @override
  String get statAverage => 'ਔਸਤ';

  @override
  String get statNoHints => 'ਬਿਨਾਂ ਸੰਕੇਤ ਹੱਲ ਕੀਤੇ';

  @override
  String get statLevel => 'ਮੌਜੂਦਾ ਪੱਧਰ';

  @override
  String get statTotal => 'ਕੁੱਲ ਸਮਾਂ';

  @override
  String get statHintsUsed => 'ਵਰਤੇ ਸੰਕੇਤ';

  @override
  String get statFewestMoves => 'ਸਭ ਤੋਂ ਘੱਟ ਚਾਲਾਂ';

  @override
  String get statAverageMoves => 'ਔਸਤ ਚਾਲਾਂ';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (ਪੱਧਰ $level)';
  }

  @override
  String get newRecord => 'ਨਵਾਂ ਰਿਕਾਰਡ!';

  @override
  String get record => 'ਰਿਕਾਰਡ';

  @override
  String get statsEmpty =>
      'ਅਜੇ ਕੋਈ ਪੱਧਰ ਹੱਲ ਨਹੀਂ ਹੋਇਆ। ਪਹਿਲੇ ਪੱਧਰ ਤੋਂ ਬਾਅਦ ਤੁਹਾਡੇ ਅੰਕੜੇ ਇੱਥੇ ਦਿਸਣਗੇ।';

  @override
  String get rule1 =>
      'ਹਰ ਖਾਨੇ ਵਿੱਚ ਤਾਰਾ ਜਾਂ ਚੰਨ ਰੱਖੋ। ਹਰ ਟੈਪ ਉਸਨੂੰ ਬਦਲਦਾ ਹੈ: ਖ਼ਾਲੀ → ਤਾਰਾ → ਚੰਨ → ਖ਼ਾਲੀ।';

  @override
  String get rule2 =>
      'ਕਤਾਰ ਜਾਂ ਕਾਲਮ ਵਿੱਚ ਵੱਧ ਤੋਂ ਵੱਧ ਦੋ ਇੱਕੋ ਜਿਹੇ ਨਿਸ਼ਾਨ ਨਾਲ-ਨਾਲ ਹੋ ਸਕਦੇ ਹਨ।';

  @override
  String get rule3 => 'ਹਰ ਕਤਾਰ ਅਤੇ ਕਾਲਮ ਵਿੱਚ 3 ਤਾਰੇ ਅਤੇ 3 ਚੰਨ ਹੁੰਦੇ ਹਨ।';

  @override
  String get rule4 =>
      '= ਨਾਲ ਜੁੜੇ ਖਾਨੇ ਇੱਕੋ ਜਿਹੇ ਅਤੇ × ਨਾਲ ਜੁੜੇ ਵੱਖਰੇ ਹੋਣੇ ਚਾਹੀਦੇ ਹਨ।';

  @override
  String get rule5 =>
      'ਹਰ ਬੁਝਾਰਤ ਅੰਦਾਜ਼ੇ ਬਿਨਾਂ ਸਿਰਫ਼ ਤਰਕ ਨਾਲ ਹੱਲ ਹੋ ਸਕਦੀ ਹੈ। ਅਟਕ ਜਾਓ ਤਾਂ ਸੰਕੇਤ ਅਗਲਾ ਕਦਮ ਅਤੇ ਕਾਰਨ ਦਿਖਾਉਂਦਾ ਹੈ।';

  @override
  String get hintThreeInARow =>
      'ਤਿੰਨ ਇੱਕੋ ਜਿਹੇ ਨਿਸ਼ਾਨ ਨਾਲ-ਨਾਲ ਨਹੀਂ ਹੋ ਸਕਦੇ। ਨਿਸ਼ਾਨ ਲੱਗੇ ਖਾਨਿਆਂ ਵਿੱਚੋਂ ਇੱਕ ਬਦਲੋ।';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ਕਤਾਰ',
      'other': 'ਕਾਲਮ',
    });
    return 'ਹਰ ਕਤਾਰ ਅਤੇ ਕਾਲਮ ਵਿੱਚ 3 ਤਾਰੇ ਅਤੇ 3 ਚੰਨ ਹੋਣੇ ਚਾਹੀਦੇ ਹਨ। ਨਿਸ਼ਾਨ ਲੱਗੀ $_temp0 ਵਿੱਚ ਇਹ ਨਿਸ਼ਾਨ ਵੱਧ ਹੈ।';
  }

  @override
  String get hintSameBroken =>
      '= ਨਾਲ ਜੁੜੇ ਖਾਨਿਆਂ ਵਿੱਚ ਇੱਕੋ ਨਿਸ਼ਾਨ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';

  @override
  String get hintDifferentBroken =>
      '× ਨਾਲ ਜੁੜੇ ਖਾਨਿਆਂ ਵਿੱਚ ਵੱਖਰੇ ਨਿਸ਼ਾਨ ਹੋਣੇ ਚਾਹੀਦੇ ਹਨ।';

  @override
  String get hintWrongCell =>
      'ਨਿਸ਼ਾਨ ਲੱਗਿਆ ਖਾਨਾ ਗ਼ਲਤ ਹੈ। ਹੁਣ ਕੋਈ ਨਿਯਮ ਨਹੀਂ ਟੁੱਟਿਆ, ਪਰ ਇਸ ਨਿਸ਼ਾਨ ਨਾਲ ਬੁਝਾਰਤ ਹੱਲ ਨਹੀਂ ਹੋਵੇਗੀ। ਖਾਨਾ ਮਿਟਾਓ।';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ਤਾਰਾ',
      'other': 'ਚੰਨ',
    });
    return 'ਨਿਸ਼ਾਨ ਲੱਗੇ ਖਾਨੇ ਵਿੱਚ $_temp0 ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ਤਾਰੇ',
      'other': 'ਚੰਨ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ਤਾਰਾ',
      'other': 'ਚੰਨ',
    });
    return 'ਦੋ $_temp0 ਨਾਲ-ਨਾਲ ਹਨ। ਲਗਾਤਾਰ ਤਿੰਨ ਨਹੀਂ ਹੋ ਸਕਦੇ, ਇਸ ਲਈ ਨਿਸ਼ਾਨ ਲੱਗੇ ਖਾਨੇ ਵਿੱਚ $_temp1 ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ਤਾਰਿਆਂ',
      'other': 'ਚੰਨਾਂ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ਤਾਰਾ',
      'other': 'ਚੰਨ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ਤਾਰਾ',
      'other': 'ਚੰਨ',
    });
    return 'ਦੋ $_temp0 ਵਿਚਕਾਰ ਸਿਰਫ਼ ਇੱਕ ਖ਼ਾਲੀ ਖਾਨਾ ਹੈ। ਉੱਥੇ $_temp1 ਰੱਖਣ ਨਾਲ ਲਗਾਤਾਰ ਤਿੰਨ ਹੋ ਜਾਣਗੇ, ਇਸ ਲਈ ਨਿਸ਼ਾਨ ਲੱਗੇ ਖਾਨੇ ਵਿੱਚ $_temp2 ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ਤਾਰਾ',
      'other': 'ਚੰਨ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ਤਾਰਾ',
      'other': 'ਚੰਨ',
    });
    return '= ਦਾ ਮਤਲਬ ਹੈ ਦੋਵੇਂ ਖਾਨੇ ਇੱਕੋ ਜਿਹੇ ਹਨ। ਨਾਲ ਵਾਲੇ ਖਾਨੇ ਵਿੱਚ $_temp0 ਹੈ, ਇਸ ਲਈ ਨਿਸ਼ਾਨ ਲੱਗੇ ਖਾਨੇ ਵਿੱਚ ਵੀ $_temp1 ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ਤਾਰਾ',
      'other': 'ਚੰਨ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ਤਾਰਾ',
      'other': 'ਚੰਨ',
    });
    return '× ਦਾ ਮਤਲਬ ਹੈ ਦੋਵੇਂ ਖਾਨੇ ਵੱਖਰੇ ਹਨ। ਨਾਲ ਵਾਲੇ ਖਾਨੇ ਵਿੱਚ $_temp0 ਹੈ, ਇਸ ਲਈ ਨਿਸ਼ਾਨ ਲੱਗੇ ਖਾਨੇ ਵਿੱਚ $_temp1 ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ।';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ਕਤਾਰ',
      'other': 'ਕਾਲਮ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ਤਾਰੇ',
      'other': 'ਚੰਨ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ਤਾਰੇ',
      'other': 'ਚੰਨ',
    });
    return 'ਇਸ $_temp0 ਵਿੱਚ ਪਹਿਲਾਂ ਹੀ 3 $_temp1 ਹਨ। ਬਾਕੀ ਖਾਨਿਆਂ ਵਿੱਚ $_temp2 ਹੋਣੇ ਚਾਹੀਦੇ ਹਨ।';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ਕਤਾਰ',
      'other': 'ਕਾਲਮ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ਤਾਰਾ',
      'other': 'ਚੰਨ',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'ਕਤਾਰ',
      'other': 'ਕਾਲਮ',
    });
    return 'ਇਸ $_temp0 ਨੂੰ ਨਿਯਮਾਂ ਅਨੁਸਾਰ ਭਰਨ ਦੇ ਹਰ ਤਰੀਕੇ ਵਿੱਚ ਨਿਸ਼ਾਨ ਲੱਗੇ ਖਾਨੇ ਵਿੱਚ $_temp1 ਆਉਂਦਾ ਹੈ। $_temp2 ਦੇ ਖ਼ਾਲੀ ਖਾਨਿਆਂ ਅਤੇ ਨਿਸ਼ਾਨਾਂ ਬਾਰੇ ਇਕੱਠੇ ਸੋਚੋ।';
  }

  @override
  String get daily => 'ਰੋਜ਼ਾਨਾ ਬੁਝਾਰਤ';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'ਰੋਜ਼ਾਨਾ ਬੁਝਾਰਤ · $difficulty';
  }

  @override
  String get continueDaily => 'ਰੋਜ਼ਾਨਾ ਬੁਝਾਰਤ ਜਾਰੀ ਰੱਖੋ';

  @override
  String todaysRanking(int rank) {
    return 'ਅੱਜ ਦੀ ਦਰਜਾਬੰਦੀ · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'ਨਵੀਂ ਬੁਝਾਰਤ $time ਵਿੱਚ';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ਘੰ $minutes ਮਿੰ';
  }

  @override
  String get difficultyEasy => 'ਆਸਾਨ';

  @override
  String get difficultyMedium => 'ਦਰਮਿਆਨੀ';

  @override
  String get difficultyHard => 'ਔਖੀ';

  @override
  String get dailyLabel => 'ਰੋਜ਼ਾਨਾ';

  @override
  String get dailyStartBody =>
      'ਸਿਰਫ਼ ਤੁਹਾਡੀ ਪਹਿਲੀ ਕੋਸ਼ਿਸ਼ ਗਿਣੀ ਜਾਂਦੀ ਹੈ। ਜਦੋਂ ਤੁਸੀਂ ਬੁਝਾਰਤ ਤੋਂ ਦੂਰ ਹੁੰਦੇ ਹੋ, ਘੜੀ ਰੁਕ ਜਾਂਦੀ ਹੈ।';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'ਇਸ ਬੁਝਾਰਤ ਵਿੱਚ ਸਹਾਇਕ: ਸੰਕੇਤ ×$hints, ਵਾਪਸ ਲਓ ×$undos। ਬੇਦਾਗ਼ ਨਹੀਂ।';
  }

  @override
  String get dailyStart => 'ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get dailyOfflineTitle => 'ਇੰਟਰਨੈੱਟ ਨਹੀਂ ਹੈ';

  @override
  String get dailyOfflineBody =>
      'ਰੋਜ਼ਾਨਾ ਬੁਝਾਰਤ ਲਈ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਚਾਹੀਦਾ ਹੈ। ਔਨਲਾਈਨ ਹੋਣ ਤੋਂ ਬਾਅਦ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get dailyNotReady =>
      'ਅੱਜ ਦੀ ਬੁਝਾਰਤ ਅਜੇ ਤਿਆਰ ਨਹੀਂ ਹੈ। ਥੋੜ੍ਹੀ ਦੇਰ ਬਾਅਦ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get dailyClosed =>
      'ਇਸ ਦਿਨ ਦੀ ਬੁਝਾਰਤ ਬੰਦ ਹੋ ਗਈ ਹੈ। ਅਗਲੀ 00:00 UTC ਤੇ ਸ਼ੁਰੂ ਹੋਵੇਗੀ।';

  @override
  String get dailyFailed =>
      'ਕੁਝ ਗਲਤ ਹੋ ਗਿਆ। ਥੋੜ੍ਹੀ ਦੇਰ ਬਾਅਦ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get dailyHelperUsedUp => 'ਅੱਜ ਦੀ ਬੁਝਾਰਤ ਲਈ ਇਹ ਸਹਾਇਕ ਖ਼ਤਮ ਹੋ ਗਿਆ ਹੈ।';

  @override
  String get profileNameTitle => 'ਪ੍ਰੋਫਾਈਲ ਨਾਮ';

  @override
  String profileNameBody(int min, int max) {
    return 'ਦੂਜੇ ਲੋਕ ਇਹ ਨਾਮ ਲੀਡਰਬੋਰਡ ਤੇ ਵੇਖਦੇ ਹਨ। $min–$max ਅੱਖਰ ਜਾਂ ਅੰਕ, ਸ਼ਬਦਾਂ ਵਿਚਕਾਰ ਇੱਕ-ਇੱਕ ਸਪੇਸ।';
  }

  @override
  String get profileNameHint => 'ਤੁਹਾਡਾ ਨਾਮ';

  @override
  String get profileNameInvalid => 'ਇਹ ਨਾਮ ਨਿਯਮਾਂ ਮੁਤਾਬਕ ਨਹੀਂ ਹੈ।';

  @override
  String get save => 'ਸੰਭਾਲੋ';

  @override
  String get dailySending => 'ਤੁਹਾਡਾ ਨਤੀਜਾ ਭੇਜਿਆ ਜਾ ਰਿਹਾ ਹੈ…';

  @override
  String get dailySendFailed =>
      'ਤੁਹਾਡਾ ਨਤੀਜਾ ਭੇਜਿਆ ਨਹੀਂ ਜਾ ਸਕਿਆ। ਔਨਲਾਈਨ ਹੁੰਦੇ ਹੀ ਭੇਜ ਦਿੱਤਾ ਜਾਵੇਗਾ।';

  @override
  String get retry => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String dailyYourRank(int rank, int players) {
    return 'ਤੁਹਾਡਾ ਸਥਾਨ: $players ਵਿੱਚੋਂ $rank';
  }

  @override
  String get leaderboard => 'ਲੀਡਰਬੋਰਡ';

  @override
  String get leaderboardToday => 'ਅੱਜ';

  @override
  String get leaderboardYesterday => 'ਕੱਲ੍ਹ';

  @override
  String get leaderboardNote => 'ਦਿਨ 00:00 UTC ਤੇ ਬਦਲਦਾ ਹੈ';

  @override
  String get leaderboardEmpty => 'ਅਜੇ ਤੱਕ ਕਿਸੇ ਨੇ ਇਸਨੂੰ ਹੱਲ ਨਹੀਂ ਕੀਤਾ।';

  @override
  String get leaderboardNotPlayed => 'ਤੁਸੀਂ ਇਸ ਦਿਨ ਦੀ ਬੁਝਾਰਤ ਹੱਲ ਨਹੀਂ ਕੀਤੀ।';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'ਸਿਖਰਲੇ 3 ਲਈ ਇਨਾਮ: $first / $second / $third ਤਾਰਿਆਂ ਦੀ ਧੂੜ';
  }

  @override
  String get streakTitle => 'ਰੋਜ਼ਾਨਾ ਲੜੀ';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਦਿਨ',
      one: '1 ਦਿਨ',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'ਫ੍ਰੀਜ਼: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'ਆਪਣੀ ਲੜੀ ਵਧਾਉਣ ਲਈ ਹਰ ਰੋਜ਼ ਰੋਜ਼ਾਨਾ ਬੁਝਾਰਤ ਹੱਲ ਕਰੋ। ਫ੍ਰੀਜ਼ ਇੱਕ ਖੁੰਝਿਆ ਦਿਨ ਬਚਾਉਂਦਾ ਹੈ, ਪਰ ਲੜੀ ਵਿੱਚ ਨਹੀਂ ਜੁੜਦਾ। ਹਰ $week ਦਿਨਾਂ ਬਾਅਦ ਤੁਹਾਨੂੰ +$bonus ਤਾਰਿਆਂ ਦੀ ਧੂੜ ਮਿਲਦੀ ਹੈ।';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'ਇੱਕ ਫ੍ਰੀਜ਼ ਲੈਣ ਲਈ $solves ਹੋਰ ਰੋਜ਼ਾਨਾ ਬੁਝਾਰਤਾਂ ਹੱਲ ਕਰੋ।';
  }

  @override
  String get streakFreezeFull =>
      'ਤੁਹਾਡੇ ਫ੍ਰੀਜ਼ ਭਰੇ ਹੋਏ ਹਨ। ਇੱਕ ਵਰਤਣ ਤੇ ਨਵਾਂ ਬਣਨਾ ਸ਼ੁਰੂ ਹੋਵੇਗਾ।';

  @override
  String get prizeTitle => 'ਵਧਾਈਆਂ!';

  @override
  String prizeBody(int rank, int dust) {
    return 'ਕੱਲ੍ਹ ਦੀ ਰੋਜ਼ਾਨਾ ਬੁਝਾਰਤ ਵਿੱਚ ਤੁਸੀਂ #$rank ਤੇ ਰਹੇ! +$dust ਤਾਰਿਆਂ ਦੀ ਧੂੜ';
  }

  @override
  String get freezeName => 'ਲੜੀ ਫ੍ਰੀਜ਼';

  @override
  String freezeInfo(int max) {
    return 'ਕੋਈ ਦਿਨ ਖੁੰਝ ਜਾਵੇ ਤਾਂ ਤੁਹਾਡੀ ਰੋਜ਼ਾਨਾ ਲੜੀ ਬਚਾਉਂਦਾ ਹੈ। ਤੁਸੀਂ ਵੱਧ ਤੋਂ ਵੱਧ $max ਰੱਖ ਸਕਦੇ ਹੋ।';
  }

  @override
  String get freezeBuy => 'ਖ਼ਰੀਦੋ';

  @override
  String freezeConfirm(int price) {
    return '$price ਤਾਰਿਆਂ ਦੀ ਧੂੜ ਵਿੱਚ 1 ਲੜੀ ਫ੍ਰੀਜ਼ ਖ਼ਰੀਦਣਾ ਹੈ?';
  }

  @override
  String get freezeBought => 'ਲੜੀ ਫ੍ਰੀਜ਼ ਖ਼ਰੀਦ ਲਿਆ।';

  @override
  String get profileName => 'ਪ੍ਰੋਫਾਈਲ ਨਾਮ';

  @override
  String get change => 'ਬਦਲੋ';

  @override
  String freezeFull(int max) {
    return 'ਤੁਸੀਂ ਵੱਧ ਤੋਂ ਵੱਧ $max ਫ੍ਰੀਜ਼ ਰੱਖ ਸਕਦੇ ਹੋ।';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'ਜੋੜੋ';

  @override
  String get linkedGooglePlay => 'ਜੁੜਿਆ ਹੋਇਆ';

  @override
  String get linkedGooglePlayDone =>
      'ਤੁਹਾਡੀ ਪ੍ਰੋਫਾਈਲ Google Play ਨਾਲ ਜੁੜ ਗਈ ਹੈ। ਨਵੇਂ ਫ਼ੋਨ ਤੇ ਵੀ ਜੋੜੋ, ਤੁਹਾਡਾ ਨਾਮ, ਲੜੀ ਅਤੇ ਤਰੱਕੀ ਨਾਲ ਆਉਣਗੇ।';

  @override
  String get linkedGooglePlaySwitched =>
      'ਇਸ Google Play ਖਾਤੇ ਦੀ ਪ੍ਰੋਫਾਈਲ ਤੇ ਬਦਲਿਆ ਗਿਆ।';

  @override
  String get linkFailed =>
      'Google Play ਨਾਲ ਜੋੜਿਆ ਨਹੀਂ ਜਾ ਸਕਿਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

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
  String get unlinkTitle => 'Google Play ਵੱਖ ਕਰਨਾ ਹੈ?';

  @override
  String get unlinkBody =>
      'ਤੁਹਾਡੀ ਤਰੱਕੀ ਇਸ ਫ਼ੋਨ ਤੇ ਰਹੇਗੀ; ਕਲਾਊਡ ਸੇਵ, ਨਾਮ ਅਤੇ ਲੜੀ Google Play ਖਾਤੇ ਨਾਲ ਰਹਿਣਗੇ। ਖਾਤਾ ਬਦਲਣ ਲਈ ਪਹਿਲਾਂ Play Games ਐਪ ਵਿੱਚ ਖਾਤਾ ਬਦਲੋ, ਫਿਰ ਇੱਥੇ ਦੁਬਾਰਾ ਜੋੜੋ ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get unlink => 'ਵੱਖ ਕਰੋ';

  @override
  String get unlinkDone => 'Google Play ਵੱਖ ਕਰ ਦਿੱਤਾ ਗਿਆ।';

  @override
  String get adFreeActive => 'ਇਸ਼ਤਿਹਾਰ-ਮੁਕਤ';

  @override
  String get redeemCode => 'ਕੋਡ ਵਰਤੋ';

  @override
  String get redeemCodeBody =>
      'ਤੁਹਾਨੂੰ ਮਿਲਿਆ ਕੋਡ ਲਿਖੋ। ਹਰ ਕੋਡ ਇੱਕ ਖਾਤੇ ਤੇ ਇੱਕ ਵਾਰ ਚੱਲਦਾ ਹੈ।';

  @override
  String get redeem => 'ਵਰਤੋ';

  @override
  String get codeInvalid => 'ਇਹ ਕੋਡ ਵੈਧ ਨਹੀਂ ਹੈ। ਅੱਖਰ ਜਾਂਚੋ।';

  @override
  String get codeAlreadyUsed => 'ਤੁਸੀਂ ਇਹ ਕੋਡ ਪਹਿਲਾਂ ਹੀ ਵਰਤ ਚੁੱਕੇ ਹੋ।';

  @override
  String get codeUsedUp => 'ਇਹ ਕੋਡ ਪੂਰਾ ਵਰਤਿਆ ਜਾ ਚੁੱਕਾ ਹੈ।';

  @override
  String get codeExpired => 'ਇਸ ਕੋਡ ਦੀ ਮਿਆਦ ਖ਼ਤਮ ਹੋ ਗਈ ਹੈ।';

  @override
  String get codeOffline => 'ਕੋਡ ਵਰਤਣ ਲਈ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਚਾਹੀਦਾ ਹੈ।';

  @override
  String get codeRedeemed => 'ਕੋਡ ਵਰਤਿਆ ਗਿਆ';

  @override
  String codeRewardDust(int dust) {
    return '+$dust ਤਾਰਿਆਂ ਦੀ ਧੂੜ';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'ਇਸ਼ਤਿਹਾਰ ਹਟਾਏ ਗਏ';

  @override
  String codeRewardItem(String name) {
    return 'ਨਵਾਂ: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'ਇਹ ਕੋਡ ਜੋ ਦਿੰਦਾ ਹੈ, ਉਹ ਸਭ ਤੁਹਾਡੇ ਕੋਲ ਪਹਿਲਾਂ ਹੀ ਹੈ।';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play ਜੋੜੋ (ਸੈਟਿੰਗਾਂ), ਤਾਂ ਇਸ਼ਤਿਹਾਰ-ਮੁਕਤ ਖੇਡ ਨਵੇਂ ਫ਼ੋਨ ਤੇ ਵੀ ਆਵੇਗੀ।';

  @override
  String get shopDust => 'ਧੂੜ';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ਤਾਰਿਆਂ ਦੀ ਧੂੜ';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ਵੱਧ';
  }

  @override
  String get removeAds => 'ਇਸ਼ਤਿਹਾਰ ਹਟਾਓ';

  @override
  String get removeAdsBody =>
      'ਪੱਧਰਾਂ ਵਿਚਕਾਰ ਹੁਣ ਕੋਈ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ। ਤੁਹਾਡੇ Google ਖਾਤੇ ਨਾਲ ਰਹਿੰਦਾ ਹੈ, ਨਵੇਂ ਫ਼ੋਨ ਤੇ ਵੀ।';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ਤਾਰਿਆਂ ਦੀ ਧੂੜ ਜੋੜੀ ਗਈ।';
  }

  @override
  String get storePending => 'ਭੁਗਤਾਨ ਬਾਕੀ ਹੈ। ਪੂਰਾ ਹੁੰਦੇ ਹੀ ਜੋੜ ਦਿੱਤਾ ਜਾਵੇਗਾ।';

  @override
  String get storeFailed => 'ਖ਼ਰੀਦਦਾਰੀ ਪੂਰੀ ਨਹੀਂ ਹੋਈ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get storeUnavailable =>
      'ਹੁਣੇ ਖ਼ਰੀਦਦਾਰੀ ਉਪਲਬਧ ਨਹੀਂ ਹੈ। ਪੱਕਾ ਕਰੋ ਕਿ Google Play Store ਇੰਸਟਾਲ ਅਤੇ ਅੱਪਡੇਟ ਹੈ।';

  @override
  String get dailyReminder => 'ਰੋਜ਼ਾਨਾ ਯਾਦ';

  @override
  String get reminderTitle => 'ਨਵੀਂ ਰੋਜ਼ਾਨਾ ਬੁਝਾਰਤ ਤਿਆਰ ਹੈ';

  @override
  String get reminderBody => 'ਅੱਜ ਦੀ ਬੁਝਾਰਤ ਤੁਹਾਡੀ ਉਡੀਕ ਕਰ ਰਹੀ ਹੈ।';

  @override
  String reminderBodyStreak(int count) {
    return 'ਆਪਣੀ $count ਦਿਨਾਂ ਦੀ ਲੜੀ ਜਾਰੀ ਰੱਖੋ!';
  }

  @override
  String get reminderAskTitle => 'ਕੱਲ੍ਹ ਯਾਦ ਕਰਵਾਈਏ?';

  @override
  String get reminderAskBody =>
      'ਅਗਲੀ ਰੋਜ਼ਾਨਾ ਬੁਝਾਰਤ ਤਿਆਰ ਹੋਣ ਤੇ ਅਸੀਂ ਸੂਚਨਾ ਭੇਜ ਸਕਦੇ ਹਾਂ। ਤੁਸੀਂ ਇਸਨੂੰ ਕਦੇ ਵੀ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਬੰਦ ਕਰ ਸਕਦੇ ਹੋ।';

  @override
  String get reminderAskYes => 'ਹਾਂ, ਯਾਦ ਕਰਵਾਓ';

  @override
  String get reminderAskNo => 'ਹੁਣੇ ਨਹੀਂ';

  @override
  String get reminderDenied =>
      'ਇਸ ਐਪ ਦੀਆਂ ਸੂਚਨਾਵਾਂ ਬੰਦ ਹਨ। ਤੁਸੀਂ ਫ਼ੋਨ ਦੀਆਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਇਜਾਜ਼ਤ ਦੇ ਸਕਦੇ ਹੋ।';

  @override
  String get cloudSaveTitle => 'ਕਲਾਊਡ ਸੇਵ ਮਿਲਿਆ';

  @override
  String get cloudSaveBody =>
      'ਇਸ Google Play ਖਾਤੇ ਵਿੱਚ ਹੋਰ ਤਰੱਕੀ ਸੰਭਾਲੀ ਹੋਈ ਹੈ। ਤੁਸੀਂ ਕਿਹੜੀ ਰੱਖਣਾ ਚਾਹੁੰਦੇ ਹੋ? ਦੂਜੀ ਬਦਲ ਦਿੱਤੀ ਜਾਵੇਗੀ।';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'ਕਲਾਊਡ: ਪੱਧਰ $level · $dust ਤਾਰਿਆਂ ਦੀ ਧੂੜ';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'ਇਹ ਫ਼ੋਨ: ਪੱਧਰ $level · $dust ਤਾਰਿਆਂ ਦੀ ਧੂੜ';
  }

  @override
  String get cloudSaveUseCloud => 'ਕਲਾਊਡ';

  @override
  String get cloudSaveUsePhone => 'ਇਹ ਫ਼ੋਨ';

  @override
  String cloudSaveRestored(int level) {
    return 'ਕਲਾਊਡ ਸੇਵ ਲੋਡ ਹੋਇਆ: ਪੱਧਰ $level।';
  }

  @override
  String get deleteAccount => 'ਮੇਰਾ ਖਾਤਾ ਮਿਟਾਓ';

  @override
  String get deleteAccountTitle => 'ਆਪਣਾ ਖਾਤਾ ਮਿਟਾਉਣਾ ਹੈ?';

  @override
  String get deleteAccountBody =>
      'ਤੁਹਾਡਾ ਪ੍ਰੋਫਾਈਲ ਨਾਮ, ਲੜੀ, ਕਲਾਊਡ ਸੇਵ ਅਤੇ ਲੀਡਰਬੋਰਡ ਦੀਆਂ ਕਤਾਰਾਂ ਮਿਟਾ ਦਿੱਤੀਆਂ ਜਾਣਗੀਆਂ। ਤੁਹਾਡੀ ਪੱਧਰ ਤਰੱਕੀ ਅਤੇ ਤਾਰਿਆਂ ਦੀ ਧੂੜ ਇਸ ਫ਼ੋਨ ਤੇ ਰਹਿਣਗੇ। ਇਸਨੂੰ ਵਾਪਸ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਦਾ।';

  @override
  String get deleteAccountDone => 'ਤੁਹਾਡਾ ਖਾਤਾ ਮਿਟਾ ਦਿੱਤਾ ਗਿਆ।';

  @override
  String get delete => 'ਮਿਟਾਓ';

  @override
  String dailyServerError(String code) {
    return 'ਸਰਵਰ ਤੇ ਕੁਝ ਗਲਤ ਹੋ ਗਿਆ ($code)। ਥੋੜ੍ਹੀ ਦੇਰ ਬਾਅਦ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
  }
}
