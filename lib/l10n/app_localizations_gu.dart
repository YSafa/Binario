// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get subtitle => 'તારા અને ચંદ્રની તર્ક કોયડો';

  @override
  String get play => 'રમો';

  @override
  String get continueGame => 'ચાલુ રાખો';

  @override
  String get howToPlay => 'કેવી રીતે રમવું';

  @override
  String get ok => 'ઠીક છે';

  @override
  String get back => 'પાછળ';

  @override
  String level(int n) {
    return 'લેવલ $n';
  }

  @override
  String playLevel(int n) {
    return 'રમો · લેવલ $n';
  }

  @override
  String continueLevel(int n) {
    return 'ચાલુ રાખો · લેવલ $n';
  }

  @override
  String get levels => 'લેવલ';

  @override
  String get levelNotSolved => 'હજુ ઉકેલાયું નથી';

  @override
  String get levelNoRecord =>
      'આ લેવલનો હજુ કોઈ રેકોર્ડ નથી. ફરીથી ઉકેલશો તો અહીં દેખાશે.';

  @override
  String get recordTime => 'શ્રેષ્ઠ સમય';

  @override
  String get recordMoves => 'સૌથી ઓછી ચાલ';

  @override
  String get recordNoHints => 'સંકેત વગર';

  @override
  String get yes => 'હા';

  @override
  String get no => 'ના';

  @override
  String get cancel => 'રદ કરો';

  @override
  String get abandonTitle => 'અધૂરું લેવલ';

  @override
  String abandonBody(int unfinished, int next) {
    return 'લેવલ $unfinished અધૂરું છે. તેને છોડીને લેવલ $next ખોલવું છે? અધૂરા લેવલની પ્રગતિ ભૂંસાઈ જશે.';
  }

  @override
  String get challenge => 'પડકાર ✦';

  @override
  String get challengeBody =>
      'આ લેવલમાં થોડું વધુ વિચારવું પડશે: કદાચ આખી હરોળ કે સ્તંભ એકસાથે જોવો પડે.';

  @override
  String get time => 'સમય';

  @override
  String get moves => 'ચાલ';

  @override
  String get levelLabel => 'લેવલ';

  @override
  String get hints => 'સંકેતો';

  @override
  String get winTitle => 'કોયડો ઉકેલાયો';

  @override
  String get nextLevel => 'આગળનું લેવલ';

  @override
  String get mainMenu => 'મુખ્ય મેનુ';

  @override
  String get hint => 'સંકેત';

  @override
  String get hintTitle => 'સંકેત';

  @override
  String get hintMistakeTitle => 'એક ભૂલ છે';

  @override
  String get applyHint => 'મૂકો';

  @override
  String get clearCell => 'ભૂંસો';

  @override
  String get close => 'બંધ કરો';

  @override
  String get undo => 'પાછું લો';

  @override
  String get restart => 'ફરી શરૂ';

  @override
  String get rewind => 'ભૂલ વગર';

  @override
  String get dust => 'તારાની ધૂળ';

  @override
  String get token => 'ટોકન';

  @override
  String get free => 'મફત';

  @override
  String get shop => 'દુકાન';

  @override
  String get shopThemes => 'થીમ';

  @override
  String get shopStars => 'તારા';

  @override
  String get shopMoons => 'ચંદ્ર';

  @override
  String get shopColors => 'રંગો';

  @override
  String get helpers => 'સહાયકો';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'સંકેત',
      'undo': 'પાછું લો',
      'other': 'ભૂલ વગર',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'આગળનું પગલું અને તેનું કારણ બતાવે છે; બોર્ડ પર ભૂલ હોય તો પહેલાં તે.',
      'undo': 'તમારી છેલ્લી ચાલ પાછી લે છે.',
      'other': 'બોર્ડને છેલ્લે સંપૂર્ણ સાચું હતું તે સ્થિતિમાં પાછું લાવે છે અને પછીની ચાલ પાછી લે છે.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'તમારી પાસે: $n';
  }

  @override
  String get all => 'બધા';

  @override
  String get confirmPurchase => 'ખરીદી';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'ખરીદો · $count × $name · ધૂળ: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name તારાની ધૂળ $price માં. પુષ્ટિ કરો?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'ઉમેરાયું: $count × $name.';
  }

  @override
  String get colorFor => 'રંગ:';

  @override
  String get forStars => 'તારા';

  @override
  String get forMoons => 'ચંદ્ર';

  @override
  String get usedOnStars => 'તારા પર';

  @override
  String get usedOnMoons => 'ચંદ્ર પર';

  @override
  String usedOn(String where) {
    return '$where વપરાય છે';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ચંદ્ર',
      'other': 'તારા',
    });
    return 'આ રંગ $_temp0 પર વપરાય છે. તારા અને ચંદ્ર એક જ રંગના ન હોઈ શકે.';
  }

  @override
  String get inventory => 'સંગ્રહ';

  @override
  String get inUse => 'વપરાશમાં';

  @override
  String get owned => 'તમારું';

  @override
  String get use => 'વાપરો';

  @override
  String buyFor(int price) {
    return 'ખરીદો · તારાની ધૂળ: $price';
  }

  @override
  String get bought => 'ખરીદ્યું અને વપરાશમાં છે.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'દેખાવ: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'રાત',
      'sunset': 'સૂર્યાસ્ત',
      'ocean': 'મહાસાગર',
      'forest': 'જંગલ',
      'lavender': 'લવંડર',
      'aurora': 'ધ્રુવીય પ્રકાશ',
      'desert': 'રણ',
      'glacier': 'હિમનદી',
      'nebula': 'આકાશગંગા',
      'coral': 'પરવાળાનો ખડક',
      'midnight': 'મધરાત',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'સૂર્ય',
      'nova': 'ઝબકાર',
      'polar': 'ધ્રુવતારો',
      'vega': 'અભિજિત',
      'halo': 'પ્રભામંડળ',
      'aurora': 'ઉષા',
      'comet': 'ધૂમકેતુ',
      'zenith': 'શિરોબિંદુ',
      'ember': 'અંગારો',
      'astra': 'અસ્ત્રા',
      'lyra': 'વીણા',
      'sirius': 'વ્યાધ',
      'dawn': 'પરોઢ',
      'pulse': 'ધબકાર',
      'prism': 'પ્રિઝમ',
      'cosmos': 'બ્રહ્માંડ',
      'flare': 'જ્વાળા',
      'arctic': 'હિમ',
      'lotus': 'કમળ',
      'ion': 'આયન',
      'crown': 'મુગટ',
      'echo': 'પડઘો',
      'orbit': 'ભ્રમણકક્ષા',
      'radiant': 'તેજ',
      'solstice': 'અયનાંત',
      'mirage': 'મૃગજળ',
      'nebula': 'નિહારિકા',
      'photon': 'ફોટોન',
      'celeste': 'આકાશ',
      'equinox': 'વિષુવ',
      'lumen': 'પ્રકાશ',
      'quasar': 'ક્વાસાર',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'બીજનો ચંદ્ર',
      'dusk': 'સંધ્યાકાળ',
      'eclipse': 'ચંદ્રગ્રહણ',
      'tide': 'ભરતી',
      'selene': 'પૂનમ',
      'noctis': 'અંધકાર',
      'crescent': 'ખાડો',
      'velvet': 'મખમલ',
      'indigo': 'રાત્રિ વાદળી',
      'twilight': 'સાંજ',
      'dream': 'સપનું',
      'misty': 'ધુમ્મસ',
      'opal': 'ઓપલ',
      'bluehour': 'વાદળી પ્રહર',
      'iris': 'આઇરિસ',
      'astral': 'તારાભરી રાત',
      'rosemoon': 'ગુલાબી ચંદ્ર',
      'coral': 'પરવાળું',
      'blush': 'લાલી',
      'amethyst': 'જાંબલી મણિ',
      'lavender': 'આરસ',
      'marine': 'સમુદ્ર',
      'lagoon': 'ખાડી',
      'mint': 'લહેરખી',
      'jade': 'પન્નું',
      'pearl': 'મોતી',
      'frost': 'ઝાકળ',
      'silver': 'ચાંદી',
      'cloud': 'રૂ',
      'moonstone': 'ચંદ્રકાંત',
      'horizon': 'ક્ષિતિજ',
      'aether': 'ઈથર',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'સોનેરી',
      'cb692f6': 'જાંબલી',
      'cfde047': 'લીંબુ',
      'cfbbf24': 'સૂરજમુખી',
      'cf59e0b': 'અંબર',
      'cd97706': 'મધ',
      'cfdba74': 'પીચ',
      'cfb923c': 'સંતરું',
      'cf97316': 'નારંગી',
      'cff8a5b': 'સૅલ્મોન',
      'cfb7185': 'ગુલાબ',
      'cfda4af': 'આછો ગુલાબી',
      'cf472b6': 'ગુલાબી',
      'cf0abfc': 'ઑર્કિડ',
      'ce879f9': 'ફ્યુશિયા',
      'cd8b4fe': 'લાઇલૅક',
      'cc084fc': 'જાંબુ',
      'ca78bfa': 'વાયોલેટ',
      'c8b5cf6': 'દ્રાક્ષ',
      'ca5b4fc': 'વાદળ',
      'c818cf8': 'બારમાસી',
      'c7c83fd': 'આઇરિસ',
      'c6366f1': 'ગળી',
      'c93c5fd': 'બરફીલો વાદળી',
      'c60a5fa': 'આસમાની',
      'c38bdf8': 'દરિયાઈ',
      'c0ea5e9': 'નીલમ',
      'c67e8f9': 'એક્વામરીન',
      'c22d3ee': 'પીરોજ',
      'c5eead4': 'પાણી લીલો',
      'c2dd4bf': 'લગૂન',
      'c14b8a6': 'વાદળી-લીલો',
      'c6ee7b7': 'ફુદીનો',
      'c86efac': 'અંકુર',
      'ca3e635': 'લાઇમ',
      'cbef264': 'પિસ્તા',
      'cd9f99d': 'ચા લીલો',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x તારાની ધૂળ · જાહેરાત જુઓ';

  @override
  String dustAdOffer(int dust) {
    return 'જાહેરાત જુઓ +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'તમને તારાની ધૂળ મળી: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'ઇનામ બમણું: તારાની ધૂળ +$dust.';
  }

  @override
  String get adUnavailable =>
      'હમણાં જાહેરાત લોડ થઈ શકી નહીં. થોડી વાર પછી ફરી પ્રયાસ કરો.';

  @override
  String get privacyOptions => 'ગોપનીયતા વિકલ્પો';

  @override
  String get notEnoughDust => 'પૂરતી તારાની ધૂળ નથી. વધુ મેળવવા લેવલ ઉકેલો.';

  @override
  String get noMistakes => 'કોઈ ભૂલ નથી, તમારું બોર્ડ સાચા માર્ગે છે.';

  @override
  String get alreadyChecked =>
      'તમે આ બોર્ડ પહેલેથી તપાસ્યું છે. પહેલાં નવી ચાલ કરો.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'તારાની ધૂળ: $dust · સંકેત: $hintTokens · પાછું: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'સંકેત +$hints, પાછું +$undos';
  }

  @override
  String get settings => 'સેટિંગ્સ';

  @override
  String get sfxVolume => 'ધ્વનિ અસરો';

  @override
  String get darkTheme => 'ડાર્ક થીમ';

  @override
  String get vibration => 'કંપન';

  @override
  String get language => 'ભાષા';

  @override
  String get languageSoon => 'ટૂંક સમયમાં';

  @override
  String get backToMenu => 'મુખ્ય મેનુ પર પાછા';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · આવૃત્તિ $version';
  }

  @override
  String get tutorial => 'ટ્યુટોરિયલ';

  @override
  String get openTutorial => 'ટ્યુટોરિયલ ખોલો';

  @override
  String get skip => 'છોડો';

  @override
  String get start => 'શરૂ કરો';

  @override
  String get tutorialWrong => 'હજુ નહીં, ફરી એક વાર ટૅપ કરો.';

  @override
  String get tutorialWell => 'સરસ!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ટૅપ કરીને મૂકો',
      'pair': 'બાજુબાજુમાં વધુમાં વધુ બે',
      'lineFull': 'અડધા તારા, અડધા ચંદ્ર',
      'constraint': '= અને × ચિહ્નો',
      'other': 'તમે તૈયાર છો!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ખાનાને દરેક ટૅપે તે બદલાય છે: ખાલી → તારો → ચંદ્ર. ચમકતા ખાનામાં તારો મૂકો.',
      'pair': 'હરોળ કે સ્તંભમાં ત્રણ સરખા ચિહ્નો બાજુબાજુમાં ન આવી શકે. અટકો તો સંકેત મદદ કરે છે: નીચેનું સંકેત બટન દબાવો.',
      'lineFull': 'દરેક હરોળ અને સ્તંભમાં 3 તારા અને 3 ચંદ્ર હોય છે. આ હરોળમાં ભૂલથી ચોથો ચંદ્ર મુકાયો છે. પાછું લો તમારી છેલ્લી ચાલ પાછી લે છે: પાછું લો બટન દબાવો.',
      'constraint': '= થી જોડાયેલાં ખાનાં સરખાં, × થી જોડાયેલાં અલગ હોય છે. તમારી છેલ્લી બે ચાલમાં ભૂલ છે. ભૂલ વગર બોર્ડને છેલ્લે સંપૂર્ણ સાચું હતું ત્યાં લાવે છે: ભૂલ વગર બટન દબાવો.',
      'other': 'દરેક કોયડો અનુમાન વગર માત્ર તર્કથી ઉકલે છે. સંકેત, પાછું લો અને ભૂલ વગર દરેક લેવલમાં તમારી સાથે છે. મજા કરો!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'સંકેત આગળનું પગલું અને કારણ બતાવે છે: ચિહ્નિત બે ચંદ્રની બાજુમાં ત્રીજો ચંદ્ર ન આવી શકે. ચમકતા ખાનામાં તારો મૂકો.',
      'lineFull': 'ચંદ્ર પાછો લેવાયો. આ હરોળમાં પહેલેથી 3 ચંદ્ર છે; છેલ્લા ખાનામાં શું આવે?',
      'constraint': 'ખોટી ચાલ પાછી લેવાઈ. બાજુનું ખાનું ચંદ્ર છે અને વચ્ચે = છે; ચમકતા ખાનામાં શું આવે?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'સહાયકો અને ઇનામો';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'દરેક લેવલમાં મફત: સંકેત $hints, પાછું $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'દર $every લેવલે પહેલી વાર ઉકેલતાં સંકેત +$hints અને પાછું +$undos મળે છે.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'મફત ઉપયોગ અને ટોકન પૂરા થાય ત્યારે સહાયકો માટે તારાની ધૂળ લાગે છે: સંકેત $hint, પાછું $undo, ભૂલ વગર $rewind. દુકાનના સહાયકો ટૅબમાંથી અગાઉથી પણ ખરીદી શકો છો.';
  }

  @override
  String get helperRuleCheck =>
      'ભૂલ વગર એક જ બોર્ડ બે વાર તપાસતું નથી; ફરી વાપરતાં પહેલાં નવી ચાલ કરો.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'નવું લેવલ પહેલી વાર ઉકેલતાં તારાની ધૂળ: $reward, સંકેત વગર ઉકેલો તો વધુ +$bonus. પડકાર લેવલમાં ઇનામ $multiplier ગણું.';
  }

  @override
  String get statsTitle => 'આંકડા';

  @override
  String get statSolved => 'ઉકેલેલા';

  @override
  String get statBest => 'શ્રેષ્ઠ સમય';

  @override
  String get statAverage => 'સરેરાશ';

  @override
  String get statNoHints => 'સંકેત વગર ઉકેલેલા';

  @override
  String get statLevel => 'હાલનું લેવલ';

  @override
  String get statTotal => 'કુલ સમય';

  @override
  String get statHintsUsed => 'વપરાયેલા સંકેત';

  @override
  String get statFewestMoves => 'સૌથી ઓછી ચાલ';

  @override
  String get statAverageMoves => 'સરેરાશ ચાલ';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'નવો રેકોર્ડ!';

  @override
  String get record => 'રેકોર્ડ';

  @override
  String get statsEmpty =>
      'હજુ કોઈ લેવલ ઉકેલાયું નથી. પહેલા લેવલ પછી તમારા આંકડા અહીં દેખાશે.';

  @override
  String get rule1 =>
      'દરેક ખાનામાં તારો કે ચંદ્ર મૂકો. દરેક ટૅપે બદલાય છે: ખાલી → તારો → ચંદ્ર → ખાલી.';

  @override
  String get rule2 =>
      'હરોળ કે સ્તંભમાં વધુમાં વધુ બે સરખા ચિહ્નો બાજુબાજુમાં હોઈ શકે.';

  @override
  String get rule3 => 'દરેક હરોળ અને સ્તંભમાં 3 તારા અને 3 ચંદ્ર હોય છે.';

  @override
  String get rule4 =>
      '= થી જોડાયેલાં ખાનાં સરખાં અને × થી જોડાયેલાં અલગ હોવાં જોઈએ.';

  @override
  String get rule5 =>
      'દરેક કોયડો અનુમાન વગર માત્ર તર્કથી ઉકેલી શકાય છે. અટકો તો સંકેત આગળનું પગલું અને કારણ બતાવે છે.';

  @override
  String get hintThreeInARow =>
      'ત્રણ સરખા ચિહ્નો બાજુબાજુમાં ન હોઈ શકે. ચિહ્નિત ખાનામાંથી એક બદલો.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'હરોળમાં',
      'other': 'સ્તંભમાં',
    });
    return 'દરેક હરોળ અને સ્તંભમાં 3 તારા અને 3 ચંદ્ર હોવા જોઈએ. ચિહ્નિત $_temp0 આ ચિહ્ન વધુ છે.';
  }

  @override
  String get hintSameBroken => '= થી જોડાયેલાં ખાનાંમાં એક જ ચિહ્ન હોવું જોઈએ.';

  @override
  String get hintDifferentBroken =>
      '× થી જોડાયેલાં ખાનાંમાં અલગ ચિહ્નો હોવાં જોઈએ.';

  @override
  String get hintWrongCell =>
      'ચિહ્નિત ખાનું ખોટું છે. હમણાં કોઈ નિયમ તૂટતો નથી, પણ આ ચિહ્નથી કોયડો ઉકેલાશે નહીં. ખાનું ભૂંસો.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'તારો',
      'other': 'ચંદ્ર',
    });
    return 'ચિહ્નિત ખાનામાં $_temp0 હોવો જોઈએ.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'તારા',
      'other': 'ચંદ્ર',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'તારો',
      'other': 'ચંદ્ર',
    });
    return 'બે $_temp0 બાજુબાજુમાં છે. સળંગ ત્રણ ન હોઈ શકે, તેથી ચિહ્નિત ખાનામાં $_temp1 હોવો જોઈએ.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'તારા',
      'other': 'ચંદ્ર',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'તારો',
      'other': 'ચંદ્ર',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'તારો',
      'other': 'ચંદ્ર',
    });
    return 'બે $_temp0 વચ્ચે માત્ર એક ખાલી ખાનું છે. ત્યાં $_temp1 મૂકવાથી સળંગ ત્રણ થાય, તેથી ચિહ્નિત ખાનામાં $_temp2 હોવો જોઈએ.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'તારો',
      'other': 'ચંદ્ર',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'તારો',
      'other': 'ચંદ્ર',
    });
    return '= એટલે બંને ખાનાં સરખાં છે. બાજુના ખાનામાં $_temp0 છે, તેથી ચિહ્નિત ખાનામાં પણ $_temp1 હોવો જોઈએ.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'તારો',
      'other': 'ચંદ્ર',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'તારો',
      'other': 'ચંદ્ર',
    });
    return '× એટલે બંને ખાનાં અલગ છે. બાજુના ખાનામાં $_temp0 છે, તેથી ચિહ્નિત ખાનામાં $_temp1 હોવો જોઈએ.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'હરોળમાં',
      'other': 'સ્તંભમાં',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'તારા',
      'other': 'ચંદ્ર',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'તારા',
      'other': 'ચંદ્ર',
    });
    return 'આ $_temp0 પહેલેથી 3 $_temp1 છે. બાકીનાં ખાનાંમાં $_temp2 હોવા જોઈએ.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'હરોળ',
      'other': 'સ્તંભ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'તારો',
      'other': 'ચંદ્ર',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'હરોળનાં',
      'other': 'સ્તંભનાં',
    });
    return 'આ $_temp0ને નિયમ મુજબ ભરવાની દરેક રીતમાં ચિહ્નિત ખાનામાં $_temp1 આવે છે. $_temp2 ખાલી ખાનાં અને ચિહ્નો વિશે સાથે વિચારો.';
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
