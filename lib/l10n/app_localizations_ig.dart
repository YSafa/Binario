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
  String get daily => 'Egwuregwu ụbọchị';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Egwuregwu ụbọchị · $difficulty';
  }

  @override
  String get continueDaily => 'Gaa n\'ihu na egwuregwu ụbọchị';

  @override
  String todaysRanking(int rank) {
    return 'Ọnọdụ taa · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Egwuregwu ọhụrụ n\'ime $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours awa $minutes nkeji';
  }

  @override
  String get difficultyEasy => 'Dị mfe';

  @override
  String get difficultyMedium => 'Nkịtị';

  @override
  String get difficultyHard => 'Siri ike';

  @override
  String get dailyLabel => 'Kwa ụbọchị';

  @override
  String get dailyStartBody =>
      'Ọ bụ naanị mbọ mbụ gị ka a na-agụ. Elekere na-akwụsị mgbe ị nọghị n\'egwuregwu ahụ.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Ndị inyeaka n\'egwuregwu a: Ntụaka ×$hints, Weghachi ×$undos. Enweghị njehie adịghị.';
  }

  @override
  String get dailyStart => 'Malite';

  @override
  String get dailyOfflineTitle => 'Enweghị ịntanetị';

  @override
  String get dailyOfflineBody =>
      'Egwuregwu ụbọchị chọrọ njikọ ịntanetị. Nwaa ọzọ mgbe ị nọ n\'ịntanetị.';

  @override
  String get dailyNotReady =>
      'Egwuregwu taa adịbeghị njikere. Nwaa ọzọ obere oge.';

  @override
  String get dailyClosed =>
      'Egwuregwu ụbọchị a emechiela. Nke na-esote na-amalite na 00:00 UTC.';

  @override
  String get dailyFailed => 'Ihe adịghị mma mere. Nwaa ọzọ obere oge.';

  @override
  String get dailyHelperUsedUp => 'Onye inyeaka a agwụla maka egwuregwu taa.';

  @override
  String get profileNameTitle => 'Aha profaịlụ';

  @override
  String profileNameBody(int min, int max) {
    return 'Ndị ọzọ na-ahụ aha a na bọọdụ ndị ndu. Mkpụrụedemede ma ọ bụ ọnụọgụ $min–$max, nwere otu oghere n\'etiti okwu.';
  }

  @override
  String get profileNameHint => 'Aha gị';

  @override
  String get profileNameInvalid => 'Aha a adabaghị n\'iwu.';

  @override
  String get save => 'Chekwaa';

  @override
  String get dailySending => 'A na-eziga nsonaazụ gị…';

  @override
  String get dailySendFailed =>
      'Enweghị ike iziga nsonaazụ gị. A ga-eziga ya ozugbo ị nọ n\'ịntanetị.';

  @override
  String get retry => 'Nwaa ọzọ';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Ọnọdụ gị: $rank n\'ime $players';
  }

  @override
  String get leaderboard => 'Bọọdụ ndị ndu';

  @override
  String get leaderboardToday => 'Taa';

  @override
  String get leaderboardYesterday => 'Ụnyaahụ';

  @override
  String get leaderboardNote => 'Ụbọchị na-agbanwe na 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Ọ dịbeghị onye doziri ya.';

  @override
  String get leaderboardNotPlayed => 'I dozighị egwuregwu ụbọchị a.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Onyinye maka ndị 3 kachasị: $first / $second / $third ájá kpakpando';
  }

  @override
  String get streakTitle => 'Usoro kwa ụbọchị';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ụbọchị $n',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Nkwụsị: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Dozie egwuregwu ụbọchị kwa ụbọchị ka usoro gị too. Nkwụsị na-azọpụta ụbọchị ị tụfuru mana ọ naghị agbakwunye n\'usoro. Kwa ụbọchị $week ị na-enweta +$bonus ájá kpakpando.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Dozie egwuregwu ụbọchị $solves ọzọ ka ị nweta nkwụsị.';
  }

  @override
  String get streakFreezeFull =>
      'Nkwụsị gị juru. Nke ọhụrụ na-amalite ịchịkọta ozugbo ị jiri otu.';

  @override
  String get prizeTitle => 'Ekele!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Ị nọ n\'ọnọdụ #$rank n\'egwuregwu ụbọchị ụnyaahụ! +$dust ájá kpakpando';
  }

  @override
  String get freezeName => 'Nkwụsị usoro';

  @override
  String freezeInfo(int max) {
    return 'Ọ na-echekwa usoro ụbọchị gị mgbe ị tụfuru otu ụbọchị. Ị nwere ike inwe ruo $max.';
  }

  @override
  String get freezeBuy => 'Zụta';

  @override
  String freezeConfirm(int price) {
    return 'Zụta nkwụsị usoro 1 maka $price ájá kpakpando?';
  }

  @override
  String get freezeBought => 'Azụtala nkwụsị usoro.';

  @override
  String get profileName => 'Aha profaịlụ';

  @override
  String get change => 'Gbanwee';

  @override
  String freezeFull(int max) {
    return 'Ị nwere ike inwe naanị nkwụsị $max.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Jikọọ';

  @override
  String get linkedGooglePlay => 'Ejikọọla';

  @override
  String get linkedGooglePlayDone =>
      'Ejikọọla profaịlụ gị na Google Play. Jikọọ ya na ekwentị ọhụrụ kwa, aha gị, usoro na ọganihu gị ga-eso gị.';

  @override
  String get linkedGooglePlaySwitched =>
      'Agbanweela gaa na profaịlụ akaụntụ Google Play a.';

  @override
  String get linkFailed => 'Enweghị ike ijikọ na Google Play. Nwaa ọzọ.';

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
  String get unlinkTitle => 'Kwụpụ Google Play?';

  @override
  String get unlinkBody =>
      'Ọganihu gị na-anọ na ekwentị a; nchekwa igwe ojii, aha na usoro gị na-anọ na akaụntụ Google Play. Iji gbanwee akaụntụ, buru ụzọ gbanwee akaụntụ n\'ime ngwa Play Games, wee pịa Jikọọ ebe a ọzọ.';

  @override
  String get unlink => 'Kwụpụ';

  @override
  String get unlinkDone => 'Akwụpụla Google Play.';

  @override
  String get adFreeActive => 'Enweghị mgbasa ozi';

  @override
  String get redeemCode => 'Jiri koodu';

  @override
  String get redeemCodeBody =>
      'Pịnye koodu e nyere gị. Koodu ọ bụla na-arụ ọrụ otu ugboro maka akaụntụ ọ bụla.';

  @override
  String get redeem => 'Jiri ya';

  @override
  String get codeInvalid => 'Koodu a abaghị uru. Lelee mkpụrụedemede ndị ahụ.';

  @override
  String get codeAlreadyUsed => 'Ị jirila koodu a.';

  @override
  String get codeUsedUp => 'Ejirila koodu a gwụchaa.';

  @override
  String get codeExpired => 'Oge koodu a agafeela.';

  @override
  String get codeOffline => 'Iji koodu chọrọ njikọ ịntanetị.';

  @override
  String get codeRedeemed => 'Ejirila koodu';

  @override
  String codeRewardDust(int dust) {
    return '+$dust ájá kpakpando';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Ewepụla mgbasa ozi';

  @override
  String codeRewardItem(String name) {
    return 'Ọhụrụ: $name';
  }

  @override
  String get codeRewardNothingNew => 'Ị nweelarị ihe niile koodu a na-enye.';

  @override
  String get codeAdFreeLinkTip =>
      'Jikọọ Google Play (Ntọala), egwuregwu na-enweghị mgbasa ozi ga-eso gị gaa na ekwentị ọhụrụ.';

  @override
  String get shopDust => 'Ájá';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ájá kpakpando';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% karịa';
  }

  @override
  String get removeAds => 'Wepụ mgbasa ozi';

  @override
  String get removeAdsBody =>
      'Enweghịzi mgbasa ozi n\'etiti ọkwa. Ọ na-anọ na akaụntụ Google gị, ọbụna na ekwentị ọhụrụ.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Agbakwunyela $dustString ájá kpakpando.';
  }

  @override
  String get storePending =>
      'Ịkwụ ụgwọ ka na-eche. A ga-agbakwunye ya ozugbo ọ gafere.';

  @override
  String get storeFailed => 'Ịzụta agaghị. Nwaa ọzọ.';

  @override
  String get storeUnavailable =>
      'Ịzụta adịghị ugbu a. Jide n\'aka na etinyere Google Play Store ma melite ya.';

  @override
  String get dailyReminder => 'Ncheta kwa ụbọchị';

  @override
  String get reminderTitle => 'Egwuregwu ụbọchị ọhụrụ dị njikere';

  @override
  String get reminderBody => 'Egwuregwu taa na-eche gị.';

  @override
  String reminderBodyStreak(int count) {
    return 'Mee ka usoro ụbọchị $count gị gaa n\'ihu!';
  }

  @override
  String get reminderAskTitle => 'Ka anyị chetara gị echi?';

  @override
  String get reminderAskBody =>
      'Anyị nwere ike iziga ọkwa mgbe egwuregwu ụbọchị na-esote dị njikere. Ị nwere ike ịgbanyụ ya na Ntọala oge ọ bụla.';

  @override
  String get reminderAskYes => 'Ee, chetara m';

  @override
  String get reminderAskNo => 'Ọ bụghị ugbu a';

  @override
  String get reminderDenied =>
      'Agbanyụrụ ọkwa maka ngwa a. Ị nwere ike ikwe ha na ntọala ekwentị.';

  @override
  String get cloudSaveTitle => 'Ahụrụ nchekwa igwe ojii';

  @override
  String get cloudSaveBody =>
      'Akaụntụ Google Play a nwere ọganihu ọzọ echekwara. Kedu nke ị chọrọ idobe? A ga-edochi nke ọzọ.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Igwe ojii: Ọkwa $level · $dust ájá kpakpando';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Ekwentị a: Ọkwa $level · $dust ájá kpakpando';
  }

  @override
  String get cloudSaveUseCloud => 'Igwe ojii';

  @override
  String get cloudSaveUsePhone => 'Ekwentị a';

  @override
  String cloudSaveRestored(int level) {
    return 'Ebugoro nchekwa igwe ojii: Ọkwa $level.';
  }

  @override
  String get deleteAccount => 'Hichapụ akaụntụ m';

  @override
  String get deleteAccountTitle => 'Hichapụ akaụntụ gị?';

  @override
  String get deleteAccountBody =>
      'A ga-ehichapụ aha profaịlụ gị, usoro, nchekwa igwe ojii na ahịrị gị na bọọdụ ndị ndu. Ọganihu ọkwa gị na ájá kpakpando ga-anọ na ekwentị a. Enweghị ike ịgbanwe nke a.';

  @override
  String get deleteAccountDone => 'Ehichapụla akaụntụ gị.';

  @override
  String get delete => 'Hichapụ';

  @override
  String dailyServerError(String code) {
    return 'Ihe adịghị mma mere na sava ($code). Nwaa ọzọ obere oge.';
  }
}
