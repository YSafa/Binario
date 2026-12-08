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
    return '$value (L$level)';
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
