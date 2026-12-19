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
    return '$value (લેવલ $level)';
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
  String get daily => 'દૈનિક કોયડો';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'દૈનિક કોયડો · $difficulty';
  }

  @override
  String get continueDaily => 'દૈનિક કોયડો ચાલુ રાખો';

  @override
  String todaysRanking(int rank) {
    return 'આજનું રેન્કિંગ · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'નવો કોયડો $time માં';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ક $minutes મિ';
  }

  @override
  String get difficultyEasy => 'સરળ';

  @override
  String get difficultyMedium => 'મધ્યમ';

  @override
  String get difficultyHard => 'અઘરો';

  @override
  String get dailyLabel => 'દૈનિક';

  @override
  String get dailyStartBody =>
      'ફક્ત તમારો પહેલો પ્રયાસ ગણાય છે. તમે કોયડાથી દૂર હો ત્યારે ઘડિયાળ અટકી જાય છે.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'આ કોયડામાં સહાયકો: સંકેત ×$hints, પાછું લો ×$undos. ભૂલ વગર નથી.';
  }

  @override
  String get dailyStart => 'શરૂ કરો';

  @override
  String get dailyOfflineTitle => 'ઇન્ટરનેટ નથી';

  @override
  String get dailyOfflineBody =>
      'દૈનિક કોયડા માટે ઇન્ટરનેટ કનેક્શન જોઈએ. ઓનલાઇન થાઓ પછી ફરી પ્રયાસ કરો.';

  @override
  String get dailyNotReady =>
      'આજનો કોયડો હજી તૈયાર નથી. થોડી વાર પછી ફરી પ્રયાસ કરો.';

  @override
  String get dailyClosed =>
      'આ દિવસનો કોયડો બંધ થઈ ગયો છે. આગલો 00:00 UTC એ શરૂ થશે.';

  @override
  String get dailyFailed => 'કંઈક ખોટું થયું. થોડી વાર પછી ફરી પ્રયાસ કરો.';

  @override
  String get dailyHelperUsedUp => 'આજના કોયડા માટે આ સહાયક પૂરો થઈ ગયો છે.';

  @override
  String get profileNameTitle => 'પ્રોફાઇલ નામ';

  @override
  String profileNameBody(int min, int max) {
    return 'બીજા લોકો આ નામ લીડરબોર્ડ પર જુએ છે. $min–$max અક્ષરો કે અંકો, શબ્દો વચ્ચે એક જ સ્પેસ.';
  }

  @override
  String get profileNameHint => 'તમારું નામ';

  @override
  String get profileNameInvalid => 'આ નામ નિયમોમાં બેસતું નથી.';

  @override
  String get save => 'સાચવો';

  @override
  String get dailySending => 'તમારું પરિણામ મોકલાઈ રહ્યું છે…';

  @override
  String get dailySendFailed =>
      'તમારું પરિણામ મોકલી શકાયું નહીં. ઓનલાઇન થતાં જ મોકલાશે.';

  @override
  String get retry => 'ફરી પ્રયાસ કરો';

  @override
  String dailyYourRank(int rank, int players) {
    return 'તમારું સ્થાન: $players માંથી $rank';
  }

  @override
  String get leaderboard => 'લીડરબોર્ડ';

  @override
  String get leaderboardToday => 'આજે';

  @override
  String get leaderboardYesterday => 'ગઈકાલે';

  @override
  String get leaderboardNote => 'દિવસ 00:00 UTC એ બદલાય છે';

  @override
  String get leaderboardEmpty => 'હજી કોઈએ તે ઉકેલ્યો નથી.';

  @override
  String get leaderboardNotPlayed => 'તમે આ દિવસનો કોયડો ઉકેલ્યો નથી.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'ટોચના 3 માટે ઇનામ: $first / $second / $third તારાની ધૂળ';
  }

  @override
  String get streakTitle => 'દૈનિક સિલસિલો';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n દિવસ',
      one: '1 દિવસ',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'ફ્રીઝ: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'તમારો સિલસિલો વધારવા દરરોજ દૈનિક કોયડો ઉકેલો. ફ્રીઝ ચૂકી ગયેલો એક દિવસ બચાવે છે, પણ સિલસિલામાં ઉમેરાતો નથી. દર $week દિવસે તમને +$bonus તારાની ધૂળ મળે છે.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'એક ફ્રીઝ મેળવવા હજી $solves દૈનિક કોયડા ઉકેલો.';
  }

  @override
  String get streakFreezeFull =>
      'તમારા ફ્રીઝ ભરેલા છે. એક વાપરશો એટલે નવો જમા થવા લાગશે.';

  @override
  String get prizeTitle => 'અભિનંદન!';

  @override
  String prizeBody(int rank, int dust) {
    return 'ગઈકાલના દૈનિક કોયડામાં તમે #$rank આવ્યા! +$dust તારાની ધૂળ';
  }

  @override
  String get freezeName => 'સિલસિલા ફ્રીઝ';

  @override
  String freezeInfo(int max) {
    return 'કોઈ દિવસ ચૂકી જાઓ ત્યારે તમારો દૈનિક સિલસિલો બચાવે છે. વધુમાં વધુ $max રાખી શકો.';
  }

  @override
  String get freezeBuy => 'ખરીદો';

  @override
  String freezeConfirm(int price) {
    return '$price તારાની ધૂળમાં 1 સિલસિલા ફ્રીઝ ખરીદવો છે?';
  }

  @override
  String get freezeBought => 'સિલસિલા ફ્રીઝ ખરીદ્યો.';

  @override
  String get profileName => 'પ્રોફાઇલ નામ';

  @override
  String get change => 'બદલો';

  @override
  String freezeFull(int max) {
    return 'તમે વધુમાં વધુ $max ફ્રીઝ રાખી શકો.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'જોડો';

  @override
  String get linkedGooglePlay => 'જોડાયેલું';

  @override
  String get linkedGooglePlayDone =>
      'તમારી પ્રોફાઇલ Google Play સાથે જોડાઈ ગઈ છે. નવા ફોન પર પણ જોડો, તમારું નામ, સિલસિલો અને પ્રગતિ સાથે આવશે.';

  @override
  String get linkedGooglePlaySwitched =>
      'આ Google Play એકાઉન્ટની પ્રોફાઇલ પર બદલાયું.';

  @override
  String get linkFailed => 'Google Play સાથે જોડી શકાયું નહીં. ફરી પ્રયાસ કરો.';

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
  String get unlinkTitle => 'Google Play અલગ કરવું છે?';

  @override
  String get unlinkBody =>
      'તમારી પ્રગતિ આ ફોન પર રહેશે; ક્લાઉડ સેવ, નામ અને સિલસિલો Google Play એકાઉન્ટ સાથે રહેશે. એકાઉન્ટ બદલવા પહેલાં Play Games ઍપમાં એકાઉન્ટ બદલો, પછી અહીં ફરી જોડો પર ટૅપ કરો.';

  @override
  String get unlink => 'અલગ કરો';

  @override
  String get unlinkDone => 'Google Play અલગ કર્યું.';

  @override
  String get adFreeActive => 'જાહેરાત વગર';

  @override
  String get redeemCode => 'કોડ વાપરો';

  @override
  String get redeemCodeBody =>
      'તમને મળેલો કોડ લખો. દરેક કોડ એક એકાઉન્ટ પર એક જ વાર ચાલે છે.';

  @override
  String get redeem => 'વાપરો';

  @override
  String get codeInvalid => 'આ કોડ માન્ય નથી. અક્ષરો તપાસો.';

  @override
  String get codeAlreadyUsed => 'તમે આ કોડ પહેલેથી વાપર્યો છે.';

  @override
  String get codeUsedUp => 'આ કોડ પૂરો વપરાઈ ગયો છે.';

  @override
  String get codeExpired => 'આ કોડની મુદત પૂરી થઈ ગઈ છે.';

  @override
  String get codeOffline => 'કોડ વાપરવા ઇન્ટરનેટ કનેક્શન જોઈએ.';

  @override
  String get codeRedeemed => 'કોડ વપરાયો';

  @override
  String codeRewardDust(int dust) {
    return '+$dust તારાની ધૂળ';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'જાહેરાતો દૂર કરી';

  @override
  String codeRewardItem(String name) {
    return 'નવું: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'આ કોડ જે આપે છે તે બધું તમારી પાસે પહેલેથી છે.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play જોડો (સેટિંગ્સ), તો જાહેરાત વગરની રમત નવા ફોન પર પણ આવશે.';

  @override
  String get shopDust => 'ધૂળ';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString તારાની ધૂળ';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% વધુ';
  }

  @override
  String get removeAds => 'જાહેરાતો દૂર કરો';

  @override
  String get removeAdsBody =>
      'લેવલ વચ્ચે હવે જાહેરાતો નહીં. તમારા Google એકાઉન્ટ સાથે રહે છે, નવા ફોન પર પણ.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString તારાની ધૂળ ઉમેરાઈ.';
  }

  @override
  String get storePending => 'ચુકવણી બાકી છે. પૂરી થતાં જ ઉમેરાશે.';

  @override
  String get storeFailed => 'ખરીદી પૂરી ન થઈ. ફરી પ્રયાસ કરો.';

  @override
  String get storeUnavailable =>
      'હમણાં ખરીદી ઉપલબ્ધ નથી. Google Play Store ઇન્સ્ટોલ અને અપડેટ છે કે નહીં તે તપાસો.';

  @override
  String get dailyReminder => 'દૈનિક રિમાઇન્ડર';

  @override
  String get reminderTitle => 'નવો દૈનિક કોયડો તૈયાર છે';

  @override
  String get reminderBody => 'આજનો કોયડો તમારી રાહ જુએ છે.';

  @override
  String reminderBodyStreak(int count) {
    return 'તમારો $count દિવસનો સિલસિલો ચાલુ રાખો!';
  }

  @override
  String get reminderAskTitle => 'કાલે યાદ કરાવીએ?';

  @override
  String get reminderAskBody =>
      'આગલો દૈનિક કોયડો તૈયાર થાય ત્યારે અમે સૂચના મોકલી શકીએ. સેટિંગ્સમાં ગમે ત્યારે બંધ કરી શકો.';

  @override
  String get reminderAskYes => 'હા, યાદ કરાવો';

  @override
  String get reminderAskNo => 'હમણાં નહીં';

  @override
  String get reminderDenied =>
      'આ ઍપની સૂચનાઓ બંધ છે. ફોનના સેટિંગ્સમાં મંજૂરી આપી શકો.';

  @override
  String get cloudSaveTitle => 'ક્લાઉડ સેવ મળ્યું';

  @override
  String get cloudSaveBody =>
      'આ Google Play એકાઉન્ટમાં બીજી પ્રગતિ સાચવેલી છે. કઈ રાખવી છે? બીજી બદલાઈ જશે.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'ક્લાઉડ: લેવલ $level · $dust તારાની ધૂળ';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'આ ફોન: લેવલ $level · $dust તારાની ધૂળ';
  }

  @override
  String get cloudSaveUseCloud => 'ક્લાઉડ';

  @override
  String get cloudSaveUsePhone => 'આ ફોન';

  @override
  String cloudSaveRestored(int level) {
    return 'ક્લાઉડ સેવ લોડ થયું: લેવલ $level.';
  }

  @override
  String get deleteAccount => 'મારું એકાઉન્ટ કાઢી નાખો';

  @override
  String get deleteAccountTitle => 'તમારું એકાઉન્ટ કાઢી નાખવું છે?';

  @override
  String get deleteAccountBody =>
      'તમારું પ્રોફાઇલ નામ, સિલસિલો, ક્લાઉડ સેવ અને લીડરબોર્ડની હરોળો કાઢી નખાશે. તમારી લેવલ પ્રગતિ અને તારાની ધૂળ આ ફોન પર રહેશે. આ પાછું ફેરવી શકાશે નહીં.';

  @override
  String get deleteAccountDone => 'તમારું એકાઉન્ટ કાઢી નખાયું.';

  @override
  String get delete => 'કાઢી નાખો';

  @override
  String dailyServerError(String code) {
    return 'સર્વર પર કંઈક ખોટું થયું ($code). થોડી વાર પછી ફરી પ્રયાસ કરો.';
  }
}
