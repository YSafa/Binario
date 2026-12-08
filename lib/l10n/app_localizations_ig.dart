// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Igbo (`ig`).
class AppLocalizationsIg extends AppLocalizations {
  AppLocalizationsIg([String locale = 'ig']) : super(locale);

  @override
  String get subtitle => 'Egwuregwu ịtụ uche nke kpakpando na ọnwa';

  @override
  String get play => 'Kpọọ';

  @override
  String get continueGame => 'Gaa n\'ihu';

  @override
  String get howToPlay => 'Otu esi akpọ';

  @override
  String get ok => 'Ọ dị mma';

  @override
  String get back => 'Laghachi';

  @override
  String level(int n) {
    return 'Ọkwa $n';
  }

  @override
  String playLevel(int n) {
    return 'Kpọọ · Ọkwa $n';
  }

  @override
  String continueLevel(int n) {
    return 'Gaa n\'ihu · Ọkwa $n';
  }

  @override
  String get levels => 'Ọkwa niile';

  @override
  String get levelNotSolved => 'Edozibeghị ya';

  @override
  String get levelNoRecord =>
      'Ọkwa a enweghị ndekọ ugbu a. Dozie ya ọzọ ka ị hụ otu ebe a.';

  @override
  String get recordTime => 'Oge kacha mma';

  @override
  String get recordMoves => 'Mmegharị kacha nta';

  @override
  String get recordNoHints => 'Na-enweghị ntụaka';

  @override
  String get yes => 'Ee';

  @override
  String get no => 'Mba';

  @override
  String get cancel => 'Kagbuo';

  @override
  String get abandonTitle => 'Ọkwa na-ezughị ezu';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Ọkwa $unfinished agwụbeghị. Hapụ ya ma mepee ọkwa $next? Ọganihu dị n\'ọkwa na-agwụbeghị ga-efu.';
  }

  @override
  String get challenge => 'Ihe ịma aka ✦';

  @override
  String get challengeBody =>
      'Ọkwa a chọrọ ntakịrị echiche karịa: ikekwe ị ga-ele ahịrị ma ọ bụ kọlụm dum otu oge.';

  @override
  String get time => 'Oge';

  @override
  String get moves => 'Mmegharị';

  @override
  String get levelLabel => 'Ọkwa';

  @override
  String get hints => 'Ntụaka';

  @override
  String get winTitle => 'Edoziela egwuregwu ahụ';

  @override
  String get nextLevel => 'Ọkwa ọzọ';

  @override
  String get mainMenu => 'Isi menu';

  @override
  String get hint => 'Ntụaka';

  @override
  String get hintTitle => 'Ntụaka';

  @override
  String get hintMistakeTitle => 'Enwere njehie';

  @override
  String get applyHint => 'Tinye';

  @override
  String get clearCell => 'Hichapụ';

  @override
  String get close => 'Mechie';

  @override
  String get undo => 'Weghachi';

  @override
  String get restart => 'Malite ọzọ';

  @override
  String get rewind => 'Enweghị njehie';

  @override
  String get dust => 'Ájá kpakpando';

  @override
  String get token => 'Tiketi';

  @override
  String get free => 'N\'efu';

  @override
  String get shop => 'Ụlọ ahịa';

  @override
  String get shopThemes => 'Isiokwu';

  @override
  String get shopStars => 'Kpakpando';

  @override
  String get shopMoons => 'Ọnwa';

  @override
  String get shopColors => 'Agba';

  @override
  String get helpers => 'Ndị inyeaka';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ntụaka',
      'undo': 'Weghachi',
      'other': 'Enweghị njehie',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ọ na-egosi nzọụkwụ na-esote na ihe kpatara ya; ọ bụrụ na e nwere njehie na bọọdụ, nke ahụ mbụ.',
      'undo': 'Ọ na-eweghachi mmegharị ikpeazụ gị.',
      'other': 'Ọ na-eweghachi bọọdụ n\'oge ikpeazụ ọ dị mma kpamkpam ma weghachi mmegharị ndị sochiri ya.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Ị nwere: $n';
  }

  @override
  String get all => 'Ha niile';

  @override
  String get confirmPurchase => 'Ịzụta';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Zụta · $count × $name · ájá: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name maka ájá kpakpando: $price. Ị kwenyere?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Agbakwunyere: $count × $name.';
  }

  @override
  String get colorFor => 'Agba:';

  @override
  String get forStars => 'Kpakpando';

  @override
  String get forMoons => 'Ọnwa';

  @override
  String get usedOnStars => 'na kpakpando';

  @override
  String get usedOnMoons => 'na ọnwa';

  @override
  String usedOn(String where) {
    return 'A na-eji ya $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ọnwa',
      'other': 'kpakpando',
    });
    return 'A na-eji agba a na $_temp0. Kpakpando na ọnwa enweghị ike inwe otu agba.';
  }

  @override
  String get inventory => 'Ngwongwo';

  @override
  String get inUse => 'A na-eji ya';

  @override
  String get owned => 'Nke gị';

  @override
  String get use => 'Jiri ya';

  @override
  String buyFor(int price) {
    return 'Zụta · ájá kpakpando: $price';
  }

  @override
  String get bought => 'Azụtala ya, a na-ejikwa ya.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Ọdịdị: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Abalị',
      'sunset': 'Anyanwụ ịda',
      'ocean': 'Oké osimiri',
      'forest': 'Ọhịa',
      'lavender': 'Lavender',
      'aurora': 'Ìhè ugwu',
      'desert': 'Ọzara',
      'glacier': 'Ice ukwu',
      'nebula': 'Ụyọkọ kpakpando',
      'coral': 'Nkume mmiri',
      'midnight': 'Etiti abalị',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Anyanwụ',
      'nova': 'Ọkụ nta',
      'polar': 'Kpakpando ugwu',
      'vega': 'Vega',
      'halo': 'Okirikiri ìhè',
      'aurora': 'Chi ọbụbọ',
      'comet': 'Kpakpando nwere ọdụ',
      'zenith': 'Elu elu',
      'ember': 'Icheku ọkụ',
      'astra': 'Astra',
      'lyra': 'Ụbọ akwara',
      'sirius': 'Sirius',
      'dawn': 'Ụtụtụ',
      'pulse': 'Mkpụrụ obi',
      'prism': 'Prizim',
      'cosmos': 'Ụwa niile',
      'flare': 'Ire ọkụ',
      'arctic': 'Oyi',
      'lotus': 'Ifuru lotus',
      'ion': 'Ayọn',
      'crown': 'Okpu eze',
      'echo': 'Olu nlọghachi',
      'orbit': 'Ụzọ okirikiri',
      'radiant': 'Nchapụta',
      'solstice': 'Nkwụsị anyanwụ',
      'mirage': 'Aghụghọ anya',
      'nebula': 'Igwe ojii kpakpando',
      'photon': 'Fotọn',
      'celeste': 'Elu igwe',
      'equinox': 'Nha anya ehihie na abalị',
      'lumen': 'Ìhè',
      'quasar': 'Kwasa',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Ọnwa ọhụrụ',
      'dusk': 'Uchichi',
      'eclipse': 'Ọnwa ojii',
      'tide': 'Ebili mmiri',
      'selene': 'Ọnwa zuru oke',
      'noctis': 'Ọchịchịrị',
      'crescent': 'Olulu',
      'velvet': 'Akwa velvet',
      'indigo': 'Acha anụnụ abalị',
      'twilight': 'Mgbede',
      'dream': 'Nrọ',
      'misty': 'Alụlụ',
      'opal': 'Opal',
      'bluehour': 'Oge acha anụnụ',
      'iris': 'Iris',
      'astral': 'Jupụtara na kpakpando',
      'rosemoon': 'Ọnwa rose',
      'coral': 'Nkume coral',
      'blush': 'Ọbara ọbara',
      'amethyst': 'Amethyst',
      'lavender': 'Nkume marble',
      'marine': 'Osimiri',
      'lagoon': 'Ọdụ mmiri',
      'mint': 'Ikuku dị nro',
      'jade': 'Jade',
      'pearl': 'Pearl',
      'frost': 'Igirigi oyi',
      'silver': 'Ọlaọcha',
      'cloud': 'Owu',
      'moonstone': 'Nkume ọnwa',
      'horizon': 'Ọnụ igwe',
      'aether': 'Ether',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Ọlaedo',
      'cb692f6': 'Odo odo',
      'cfde047': 'Lemon',
      'cfbbf24': 'Ifuru anyanwụ',
      'cf59e0b': 'Amber',
      'cd97706': 'Mmanụ aṅụ',
      'cfdba74': 'Peach',
      'cfb923c': 'Tanjarin',
      'cf97316': 'Oroma',
      'cff8a5b': 'Azụ salmon',
      'cfb7185': 'Rose',
      'cfda4af': 'Pink dị nro',
      'cf472b6': 'Pink',
      'cf0abfc': 'Orchid',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Lilac',
      'cc084fc': 'Agba amethyst',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Mkpụrụ vaịn',
      'ca5b4fc': 'Igwe ojii',
      'c818cf8': 'Periwinkle',
      'c7c83fd': 'Agba iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Acha anụnụ ice',
      'c60a5fa': 'Acha anụnụ igwe',
      'c38bdf8': 'Oké mmiri',
      'c0ea5e9': 'Sapphire',
      'c67e8f9': 'Aquamarine',
      'c22d3ee': 'Turquoise',
      'c5eead4': 'Akwụkwọ ndụ mmiri',
      'c2dd4bf': 'Ọdọ mmiri',
      'c14b8a6': 'Acha anụnụ na akwụkwọ ndụ',
      'c6ee7b7': 'Mint',
      'c86efac': 'Mkpụrụ ome',
      'ca3e635': 'Oroma nkịrịsị',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Akwụkwọ ndụ tii',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x ájá kpakpando · Lee mgbasa ozi';

  @override
  String dustAdOffer(int dust) {
    return 'Lee mgbasa ozi +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Ị nwetara ájá kpakpando: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Ụgwọ ọrụ okpukpu abụọ: ájá kpakpando +$dust.';
  }

  @override
  String get adUnavailable =>
      'Enweghị ike ibudata mgbasa ozi ugbu a. Nwaa ọzọ n\'oge na-adịghị anya.';

  @override
  String get privacyOptions => 'Nhọrọ nzuzo';

  @override
  String get notEnoughDust =>
      'Ị nweghị ájá kpakpando zuru ezu. Dozie ọkwa iji nweta karịa.';

  @override
  String get noMistakes => 'Enweghị njehie, bọọdụ gị nọ n\'ụzọ ziri ezi.';

  @override
  String get alreadyChecked =>
      'Ị leela bọọdụ a anya. Buru ụzọ mee mmegharị ọhụrụ.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Ájá kpakpando: $dust · Ntụaka: $hintTokens · Nweghachi: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Ntụaka +$hints, Nweghachi +$undos';
  }

  @override
  String get settings => 'Ntọala';

  @override
  String get sfxVolume => 'Mmetụta ụda';

  @override
  String get darkTheme => 'Isiokwu gbara ọchịchịrị';

  @override
  String get vibration => 'Ịma jijiji';

  @override
  String get language => 'Asụsụ';

  @override
  String get languageSoon => 'N\'oge na-adịghị anya';

  @override
  String get backToMenu => 'Laghachi na isi menu';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Ụdị $version';
  }

  @override
  String get tutorial => 'Nkuzi';

  @override
  String get openTutorial => 'Mepee nkuzi';

  @override
  String get skip => 'Wụfee';

  @override
  String get start => 'Malite';

  @override
  String get tutorialWrong => 'Ọ bụbeghị, pịa otu ugboro ọzọ.';

  @override
  String get tutorialWell => 'Ọ dị mma nke ukwuu!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Pịa ka itinye',
      'pair': 'Naanị abụọ n\'akụkụ',
      'lineFull': 'Ọkara kpakpando, ọkara ọnwa',
      'constraint': 'Akara = na ×',
      'other': 'Ị dịla njikere!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Oge ọ bụla ị pịrị igbe, ọ na-agbanwe: efu → kpakpando → ọnwa. Tinye kpakpando n\'igbe na-enwu.',
      'pair': 'N\'ahịrị ma ọ bụ kọlụm, akara atọ yiri onwe ha enweghị ike ịnọ n\'akụkụ. Ọ bụrụ na ị kpọchie, Ntụaka na-enyere aka: pịa bọtịnụ Ntụaka n\'okpuru.',
      'lineFull': 'Ahịrị na kọlụm ọ bụla nwere kpakpando 3 na ọnwa 3. E tinyere ọnwa nke anọ n\'ahịrị a n\'amaghị ama. Weghachi na-eweghachi mmegharị ikpeazụ gị: pịa bọtịnụ Weghachi.',
      'constraint': 'Igbe ndị = jikọrọ yiri onwe ha, ndị × jikọrọ dị iche. E nwere njehie na mmegharị abụọ ikpeazụ gị. Enweghị njehie na-eweghachi bọọdụ n\'oge ikpeazụ ọ dị mma kpamkpam: pịa bọtịnụ Enweghị njehie.',
      'other': 'A na-edozi egwuregwu ọ bụla naanị site n\'iche echiche, na-enweghị ịkọ nkọ. Ntụaka, Weghachi na Enweghị njehie nọnyeere gị n\'ọkwa ọ bụla. Kpọọ nke ọma!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Ntụaka na-egosi nzọụkwụ na-esote na ihe kpatara ya: ọnwa nke atọ enweghị ike ịnọ n\'akụkụ ọnwa abụọ a kara akara. Tinye kpakpando n\'igbe na-enwu.',
      'lineFull': 'Eweghachiri ọnwa ahụ. Ahịrị ahụ enweelarị ọnwa 3; gịnị kwesịrị ịbanye n\'igbe ikpeazụ?',
      'constraint': 'Eweghachiri mmegharị ndị na-ezighị ezi. Igbe dị n\'akụkụ bụ ọnwa, e nwekwara = n\'etiti ha; gịnị kwesịrị ịbanye n\'igbe na-enwu?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Ndị inyeaka na ụgwọ ọrụ';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'N\'ọkwa ọ bụla ị nwere n\'efu: ntụaka $hints, nweghachi $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Kwa ọkwa $every, idozi mbụ na-enye gị ntụaka +$hints na nweghachi +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Mgbe ojiji n\'efu na tiketi gwụrụ, ndị inyeaka na-efu ájá kpakpando: ntụaka $hint, nweghachi $undo, Enweghị njehie $rewind. Ị nwekwara ike ịzụta ha tupu oge n\'akụkụ Ndị inyeaka n\'ụlọ ahịa.';
  }

  @override
  String get helperRuleCheck =>
      'Enweghị njehie anaghị enyocha otu bọọdụ ugboro abụọ; mee mmegharị ọhụrụ tupu i jiri ya ọzọ.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Idozi ọkwa ọhụrụ na nke mbụ na-enye ájá kpakpando: $reward, na +$bonus ọzọ na-enweghị ntụaka. Ihe ịma aka na-enye okpukpu $multiplier.';
  }

  @override
  String get statsTitle => 'Ọnụọgụgụ';

  @override
  String get statSolved => 'Edoziri';

  @override
  String get statBest => 'Oge kacha mma';

  @override
  String get statAverage => 'Nkezi';

  @override
  String get statNoHints => 'Edoziri na-enweghị ntụaka';

  @override
  String get statLevel => 'Ọkwa ugbu a';

  @override
  String get statTotal => 'Oge niile';

  @override
  String get statHintsUsed => 'Ntụaka ejiri';

  @override
  String get statFewestMoves => 'Mmegharị kacha nta';

  @override
  String get statAverageMoves => 'Nkezi mmegharị';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (Ọ$level)';
  }

  @override
  String get newRecord => 'Ndekọ ọhụrụ!';

  @override
  String get record => 'Ndekọ';

  @override
  String get statsEmpty =>
      'Enwebeghị ọkwa edoziri. Ọnụọgụgụ gị ga-apụta ebe a mgbe ọkwa mbụ gasịrị.';

  @override
  String get rule1 =>
      'Tinye kpakpando ma ọ bụ ọnwa n\'igbe ọ bụla. Oge ọ bụla ị pịrị ya, ọ na-agbanwe: efu → kpakpando → ọnwa → efu.';

  @override
  String get rule2 =>
      'N\'ahịrị ma ọ bụ kọlụm, naanị akara abụọ yiri onwe ha nwere ike ịnọ n\'akụkụ.';

  @override
  String get rule3 => 'Ahịrị na kọlụm ọ bụla nwere kpakpando 3 na ọnwa 3.';

  @override
  String get rule4 =>
      'Igbe ndị = jikọrọ ga-eyi onwe ha, ndị × jikọrọ ga-adị iche.';

  @override
  String get rule5 =>
      'Enwere ike idozi egwuregwu ọ bụla naanị site n\'iche echiche, na-enweghị ịkọ nkọ. Ọ bụrụ na ị kpọchie, Ntụaka na-egosi gị nzọụkwụ na-esote na ihe kpatara ya.';

  @override
  String get hintThreeInARow =>
      'Akara atọ yiri onwe ha enweghị ike ịnọ n\'akụkụ. Gbanwee otu n\'ime igbe ndị a kara akara.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Ahịrị',
      'other': 'Kọlụm',
    });
    return 'Ahịrị na kọlụm ọ bụla ga-enwe kpakpando 3 na ọnwa 3. $_temp0 a kara akara nwere akara a karịrị akarị.';
  }

  @override
  String get hintSameBroken => 'Igbe ndị = jikọrọ ga-enwe otu akara.';

  @override
  String get hintDifferentBroken => 'Igbe ndị × jikọrọ ga-enwe akara dị iche.';

  @override
  String get hintWrongCell =>
      'Igbe a kara akara ezighị ezi. Ọ dịghị iwu a na-emebi ugbu a, mana site n\'akara a, enweghị ike idozi egwuregwu ahụ. Hichapụ igbe ahụ.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    return 'Igbe a kara akara ga-abụ $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    return 'E nwere $_temp0 abụọ n\'akụkụ. Atọ n\'usoro anaghị ekwe, ya mere igbe a kara akara ga-abụ $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'Kpakpando',
      'other': 'Ọnwa',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    return 'Naanị otu oghere dị n\'etiti $_temp0 abụọ. $_temp1 n\'ebe ahụ ga-eme atọ n\'usoro, ya mere igbe a kara akara ga-abụ $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    return 'Akara = pụtara na igbe abụọ ahụ yiri onwe ha. Igbe dị n\'akụkụ ya bụ $_temp0, ya mere igbe a kara akara ga-abụkwa $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    return 'Akara × pụtara na igbe abụọ ahụ dị iche. Igbe dị n\'akụkụ ya bụ $_temp0, ya mere igbe a kara akara ga-abụ $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Ahịrị',
      'other': 'Kọlụm',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    return '$_temp0 a enweelarị $_temp1 3. Igbe ndị fọdụrụ ga-abụ $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ahịrị',
      'other': 'kọlụm',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'kpakpando',
      'other': 'ọnwa',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'ahịrị',
      'other': 'kọlụm',
    });
    return 'Ụzọ ọ bụla e si dejupụta $_temp0 a dịka iwu si dị na-etinye $_temp1 n\'igbe a kara akara. Chee echiche banyere oghere na akara dị n\'$_temp2 ahụ ọnụ.';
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
