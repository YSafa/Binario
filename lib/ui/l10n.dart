import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoLocalizations, GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';

import '../game/economy.dart';
import '../l10n/app_localizations.dart';

export '../l10n/app_localizations.dart';

/// The game's name, the same in every language.
const appTitle = 'Celestial Grid';

/// The languages the game is translated into, by language code, each with its
/// own name in that language (shown in the settings).
///
/// Add a language here (and remove it from [upcomingLanguageNames]) when its
/// `lib/l10n/app_<code>.arb` file is added.
const languageNames = {
  'en': 'English',
  'tr': 'Türkçe',
  'de': 'Deutsch',
  'es': 'Español',
  'fr': 'Français',
  'it': 'Italiano',
  'pt': 'Português',
  'nl': 'Nederlands',
  'pl': 'Polski',
  'sv': 'Svenska',
  'da': 'Dansk',
  'nb': 'Norsk bokmål',
  'fi': 'Suomi',
  'cs': 'Čeština',
  'sk': 'Slovenčina',
  'hu': 'Magyar',
  'ro': 'Română',
  'hr': 'Hrvatski',
  'ca': 'Català',
  'id': 'Bahasa Indonesia',
  'ms': 'Bahasa Melayu',
  'bs': 'Bosanski',
  'sl': 'Slovenščina',
  'et': 'Eesti',
  'lt': 'Lietuvių',
  'lv': 'Latviešu',
  'is': 'Íslenska',
  'sq': 'Shqip',
  'gl': 'Galego',
  'eu': 'Euskara',
  'cy': 'Cymraeg',
  'ga': 'Gaeilge',
  'mt': 'Malti',
  'af': 'Afrikaans',
  'fil': 'Filipino',
  'sw': 'Kiswahili',
  'uz': "O'zbekcha",
  'tk': 'Türkmençe',
  'jv': 'Basa Jawa',
  'so': 'Soomaali',
  'xh': 'isiXhosa',
  'zu': 'isiZulu',
  'ru': 'Русский',
  'uk': 'Українська',
  'bg': 'Български',
  'sr': 'Српски',
  'mk': 'Македонски',
  'be': 'Беларуская',
  'kk': 'Қазақ тілі',
  'ky': 'Кыргызча',
  'mn': 'Монгол',
  'el': 'Ελληνικά',
  'vi': 'Tiếng Việt',
  'az': 'Azərbaycan dili',
  'yo': 'Yorùbá',
  'ha': 'Hausa',
  'ig': 'Igbo',
  'ja': '日本語',
  'ko': '한국어',
  'zh': '简体中文',
  'zh_Hant': '繁體中文',
  'th': 'ไทย',
  'hi': 'हिन्दी',
  'bn': 'বাংলা',
  'ta': 'தமிழ்',
  'te': 'తెలుగు',
  'mr': 'मराठी',
  'gu': 'ગુજરાતી',
  'kn': 'ಕನ್ನಡ',
  'ml': 'മലയാളം',
  'pa': 'ਪੰਜਾਬੀ',
  'ne': 'नेपाली',
  'si': 'සිංහල',
  'km': 'ខ្មែរ',
  'lo': 'ລາວ',
  'my': 'မြန်မာ',
  'ka': 'ქართული',
  'hy': 'Հայերեն',
  'am': 'አማርኛ',
  'ar': 'العربية',
  'fa': 'فارسی',
  'he': 'עברית',
  'ps': 'پښتو',
  'ur': 'اردو',
};

/// Languages listed in the settings as "coming soon": not translated yet, so
/// they cannot be picked. Each in its own name.
const upcomingLanguageNames = <String, String>{};

/// The game's texts plus the Material, Cupertino and widget texts (e.g. the
/// back button's tooltip) in every language the game is translated into.
///
/// Used instead of `AppLocalizations.localizationsDelegates`, whose Material
/// and Cupertino delegates are the deprecated ones from before Material moved
/// to its own package.
const gameLocalizationsDelegates = <LocalizationsDelegate<Object?>>[
  AppLocalizations.delegate,
  _EnglishFallback<MaterialLocalizations>(GlobalMaterialLocalizations.delegate),
  _EnglishFallback<CupertinoLocalizations>(
    GlobalCupertinoLocalizations.delegate,
  ),
  GlobalWidgetsLocalizations.delegate,
];

/// Wraps Flutter's own Material or Cupertino texts (tooltips, dialog
/// buttons) so a language the game is translated into but Flutter is not
/// (e.g. Javanese) gets them in English instead of failing.
class _EnglishFallback<T> extends LocalizationsDelegate<T> {
  const _EnglishFallback(this.inner);

  final LocalizationsDelegate<T> inner;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<T> load(Locale locale) =>
      inner.load(inner.isSupported(locale) ? locale : const Locale('en'));

  @override
  bool shouldReload(_EnglishFallback<T> old) => false;
}

/// The language used when the phone's language has no translation.
const fallbackLanguage = 'en';

/// Picks the game's locale: [chosen] (a code from [languageNames], set in the
/// settings) or else the first of the phone's [deviceLocales] the game is
/// translated into, or else [fallbackLanguage].
Locale resolveGameLocale(String? chosen, List<Locale>? deviceLocales) {
  if (chosen != null && languageNames.containsKey(chosen)) {
    return localeOfCode(chosen);
  }
  for (final l in deviceLocales ?? const <Locale>[]) {
    final code = _gameCodeOfDevice(l);
    if (languageNames.containsKey(code)) return localeOfCode(code);
  }
  return const Locale(fallbackLanguage);
}

/// Phone language codes that mean one of the game's languages under another
/// code (Norwegian, Filipino).
const _languageAliases = {'no': 'nb', 'nn': 'nb', 'tl': 'fil'};

/// The game's language code for a phone locale: Chinese in Taiwan, Hong Kong
/// and Macau, or written in traditional script, is `zh_Hant`.
String _gameCodeOfDevice(Locale l) {
  if (l.languageCode == 'zh') {
    final traditional =
        l.scriptCode == 'Hant' ||
        (l.scriptCode == null &&
            const {'TW', 'HK', 'MO'}.contains(l.countryCode));
    return traditional ? 'zh_Hant' : 'zh';
  }
  return _languageAliases[l.languageCode] ?? l.languageCode;
}

/// The locale of a code from [languageNames] (`zh_Hant` has a script).
Locale localeOfCode(String code) {
  final parts = code.split('_');
  return parts.length == 1
      ? Locale(code)
      : Locale.fromSubtags(languageCode: parts[0], scriptCode: parts[1]);
}

/// The [languageNames] code of the game's current [locale].
String codeOfLocale(Locale locale) =>
    locale.scriptCode == null || locale.scriptCode!.isEmpty
    ? locale.languageCode
    : '${locale.languageCode}_${locale.scriptCode}';

/// Short access to the player-facing texts: `context.s.play`.
extension L10nContext on BuildContext {
  /// The texts in the game's current language.
  AppLocalizations get s => AppLocalizations.of(this);
}

/// Texts built from several messages or from ids, on top of the generated
/// [AppLocalizations].
extension AppStrings on AppLocalizations {
  /// Upper case for the design's all-caps labels. Turkish and Azerbaijani
  /// map `i` to `İ` and `ı` to `I`; Greek capitals drop their accents.
  /// Georgian stays as it is: its capital letters (Mtavruli) are missing from
  /// many phones' fonts.
  String upper(String text) => switch (localeName) {
    'tr' ||
    'az' => text.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase(),
    'el' => _withoutGreekAccents(text.toUpperCase()),
    'ka' => text,
    _ => text.toUpperCase(),
  };

  /// A helper's name, as on the game screen's buttons.
  String helper(Helper helper) => helperName(helper.name);

  /// What a helper does.
  String helperInfo(Helper helper) => helperDescription(helper.name);

  /// The name of a shop item by its id (see `game/cosmetics.dart`).
  String cosmeticName(String id) {
    final dot = id.indexOf('.');
    if (dot < 0) return themeName(id);
    final key = id.substring(dot + 1);
    return switch (id.substring(0, dot)) {
      'star' => starName(key),
      'moon' => moonName(key),
      'color' => colorName('c$key'),
      _ => id,
    };
  }

  /// Why a colour cannot be picked: the other symbol wears it.
  String colorTakenOn({required bool onMoons}) =>
      colorTaken(onMoons ? 'moons' : 'stars');

  /// A tutorial lesson's text once its helper was pressed, if it has one.
  String? tutorialAfter(String lesson) {
    final text = tutorialAfterHelper(lesson);
    return text.isEmpty ? null : text;
  }

  /// A record value with the level it was set in, when known.
  String withLevel(String value, int? level) =>
      level == null ? value : valueWithLevel(value, level);

  /// The game's rules, as on the "How to play" page.
  List<String> get rules => [rule1, rule2, rule3, rule4, rule5];

  /// The helper and reward rules, from the numbers in `game/economy.dart`.
  List<String> get helperRules => [
    helperRuleFree(Economy.freeHintsPerLevel, Economy.freeUndosPerLevel),
    helperRuleMilestone(
      Economy.milestoneEvery,
      Economy.milestoneHintTokens,
      Economy.milestoneUndoTokens,
    ),
    helperRulePrices(Economy.hintPrice, Economy.undoPrice, Economy.rewindPrice),
    helperRuleCheck,
    helperRuleRewards(
      Economy.solveReward,
      Economy.noHintBonus,
      Economy.challengeMultiplier,
    ),
  ];
}

/// `mm:ss`, or `h:mm:ss` from one hour on (the same in every language).
String formatDuration(Duration d) {
  String two(int n) => n.toString().padLeft(2, '0');
  final h = d.inHours, m = d.inMinutes % 60, s = d.inSeconds % 60;
  return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
}

/// A language's own name, translated or upcoming.
String languageName(String code) =>
    languageNames[code] ?? upcomingLanguageNames[code] ?? code;

/// Every language of [languageNames] and [upcomingLanguageNames], in
/// alphabetical order of their own names, as the settings list them.
///
/// Accented Latin letters sort with their plain letter (`Čeština` with C);
/// names in other scripts come after the Latin ones.
List<String> sortedLanguageCodes() {
  final codes = [...languageNames.keys, ...upcomingLanguageNames.keys];
  final keys = {for (final c in codes) c: _sortKey(languageName(c))};
  return codes..sort((a, b) => keys[a]!.compareTo(keys[b]!));
}

/// Accented Latin letters and the letters they sort with.
const _accents = 'àáâãäåāăąçćčďđèéêëēęěğìíîïīıłñńňòóôõöøőřśşšťùúûüūůűýÿźżž';
const _plain = 'aaaaaaaaacccddeeeeeeegiiiiiilnnnooooooorsssstuuuuuuuyyzzz';

String _sortKey(String name) {
  final lower = name.toLowerCase();
  final out = StringBuffer();
  for (final rune in lower.runes) {
    final ch = String.fromCharCode(rune);
    final i = _accents.indexOf(ch);
    out.write(i < 0 ? ch : _plain[i]);
  }
  return out.toString();
}

/// Greek capitals with accents and their plain forms (all-caps Greek is
/// written without accents).
const _greekAccented = 'ΆΈΉΊΌΎΏΪΫ';
const _greekPlain = 'ΑΕΗΙΟΥΩΙΥ';

String _withoutGreekAccents(String text) {
  final out = StringBuffer();
  for (final rune in text.runes) {
    final ch = String.fromCharCode(rune);
    final i = _greekAccented.indexOf(ch);
    // ΐ and ΰ upper-case to two letters plus marks; drop the marks.
    out.write(
      i >= 0 ? _greekPlain[i] : (rune == 0x0301 || rune == 0x0308 ? '' : ch),
    );
  }
  return out.toString();
}
