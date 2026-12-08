// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get subtitle => 'Fumbo la mantiki la nyota na miezi';

  @override
  String get play => 'Cheza';

  @override
  String get continueGame => 'Endelea';

  @override
  String get howToPlay => 'Jinsi ya kucheza';

  @override
  String get ok => 'Sawa';

  @override
  String get back => 'Rudi';

  @override
  String level(int n) {
    return 'Kiwango $n';
  }

  @override
  String playLevel(int n) {
    return 'Cheza · Kiwango $n';
  }

  @override
  String continueLevel(int n) {
    return 'Endelea · Kiwango $n';
  }

  @override
  String get levels => 'Viwango';

  @override
  String get levelNotSolved => 'Bado halijatatuliwa';

  @override
  String get levelNoRecord =>
      'Kiwango hiki bado hakina rekodi. Kitatue tena ili uone moja hapa.';

  @override
  String get recordTime => 'Muda bora';

  @override
  String get recordMoves => 'Hatua chache zaidi';

  @override
  String get recordNoHints => 'Bila vidokezo';

  @override
  String get yes => 'Ndiyo';

  @override
  String get no => 'Hapana';

  @override
  String get cancel => 'Ghairi';

  @override
  String get abandonTitle => 'Kiwango ambacho hakijakamilika';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Kiwango $unfinished hakijakamilika. Ukiache na ufungue kiwango $next? Maendeleo ya kiwango ambacho hakijakamilika yatapotea.';
  }

  @override
  String get challenge => 'Changamoto ✦';

  @override
  String get challengeBody =>
      'Kiwango hiki kinahitaji kufikiri zaidi kidogo: huenda ukahitaji kuangalia safu nzima au safu wima nzima kwa wakati mmoja.';

  @override
  String get time => 'Muda';

  @override
  String get moves => 'Hatua';

  @override
  String get levelLabel => 'Kiwango';

  @override
  String get hints => 'Vidokezo';

  @override
  String get winTitle => 'Fumbo limetatuliwa';

  @override
  String get nextLevel => 'Kiwango kinachofuata';

  @override
  String get mainMenu => 'Menyu kuu';

  @override
  String get hint => 'Kidokezo';

  @override
  String get hintTitle => 'Kidokezo';

  @override
  String get hintMistakeTitle => 'Kuna kosa';

  @override
  String get applyHint => 'Weka';

  @override
  String get clearCell => 'Futa';

  @override
  String get close => 'Funga';

  @override
  String get undo => 'Tendua';

  @override
  String get restart => 'Anza upya';

  @override
  String get rewind => 'Bila kosa';

  @override
  String get dust => 'Vumbi la nyota';

  @override
  String get token => 'Tokeni';

  @override
  String get free => 'Bure';

  @override
  String get shop => 'Duka';

  @override
  String get shopThemes => 'Mandhari';

  @override
  String get shopStars => 'Nyota';

  @override
  String get shopMoons => 'Miezi';

  @override
  String get shopColors => 'Rangi';

  @override
  String get helpers => 'Misaada';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Kidokezo',
      'undo': 'Tendua',
      'other': 'Bila kosa',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Huonyesha hatua inayofuata na sababu; kama kuna kosa ubaoni, hilo kwanza.',
      'undo': 'Hutendua hatua yako ya mwisho.',
      'other': 'Hurudisha ubao hadi mara ya mwisho ulipokuwa sahihi kabisa na kutendua hatua zilizofuata.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Unazo: $n';
  }

  @override
  String get all => 'Zote';

  @override
  String get confirmPurchase => 'Ununuzi';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Nunua · $count × $name · vumbi: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name kwa vumbi la nyota: $price. Thibitisha?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Imeongezwa: $count × $name.';
  }

  @override
  String get colorFor => 'Rangi:';

  @override
  String get forStars => 'Nyota';

  @override
  String get forMoons => 'Miezi';

  @override
  String get usedOnStars => 'kwenye nyota';

  @override
  String get usedOnMoons => 'kwenye miezi';

  @override
  String usedOn(String where) {
    return 'Inatumika $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'miezi',
      'other': 'nyota',
    });
    return 'Rangi hii inatumika kwenye $_temp0. Nyota na miezi haziwezi kuwa na rangi moja.';
  }

  @override
  String get inventory => 'Hifadhi';

  @override
  String get inUse => 'Inatumika';

  @override
  String get owned => 'Yako';

  @override
  String get use => 'Tumia';

  @override
  String buyFor(int price) {
    return 'Nunua · vumbi la nyota: $price';
  }

  @override
  String get bought => 'Imenunuliwa na inatumika.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Mwonekano: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Usiku',
      'sunset': 'Machweo',
      'ocean': 'Bahari kuu',
      'forest': 'Msitu',
      'lavender': 'Lavenda',
      'aurora': 'Mwanga wa kaskazini',
      'desert': 'Jangwa',
      'glacier': 'Barafuto',
      'nebula': 'Galaksi',
      'coral': 'Mwamba',
      'midnight': 'Usiku wa manane',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Jua',
      'nova': 'Cheche',
      'polar': 'Nyota ya kaskazini',
      'vega': 'Vega',
      'halo': 'Duara la nuru',
      'aurora': 'Mapambazuko',
      'comet': 'Kimondo',
      'zenith': 'Kilele',
      'ember': 'Kaa la moto',
      'astra': 'Astra',
      'lyra': 'Kinubi',
      'sirius': 'Sirius',
      'dawn': 'Alfajiri',
      'pulse': 'Mapigo',
      'prism': 'Mche',
      'cosmos': 'Ulimwengu',
      'flare': 'Mwali',
      'arctic': 'Baridi kali',
      'lotus': 'Yungiyungi',
      'ion': 'Ioni',
      'crown': 'Taji',
      'echo': 'Mwangwi',
      'orbit': 'Obiti',
      'radiant': 'Mng\'ao',
      'solstice': 'Kipeo cha jua',
      'mirage': 'Mazigazi',
      'nebula': 'Nebula',
      'photon': 'Fotoni',
      'celeste': 'Anga',
      'equinox': 'Ikwinoksi',
      'lumen': 'Nuru',
      'quasar': 'Kwasari',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Mwezi mchanga',
      'dusk': 'Magharibi',
      'eclipse': 'Kupatwa',
      'tide': 'Maji kujaa',
      'selene': 'Mwezi mpevu',
      'noctis': 'Giza',
      'crescent': 'Kreta',
      'velvet': 'Mahameli',
      'indigo': 'Bluu ya usiku',
      'twilight': 'Jioni',
      'dream': 'Ndoto',
      'misty': 'Ukungu',
      'opal': 'Opali',
      'bluehour': 'Saa ya bluu',
      'iris': 'Irisi',
      'astral': 'Yenye nyota',
      'rosemoon': 'Mwezi waridi',
      'coral': 'Matumbawe',
      'blush': 'Haya',
      'amethyst': 'Amethisti',
      'lavender': 'Marumaru',
      'marine': 'Bahari',
      'lagoon': 'Ghuba',
      'mint': 'Upepo mwanana',
      'jade': 'Jedi',
      'pearl': 'Lulu',
      'frost': 'Umande baridi',
      'silver': 'Fedha',
      'cloud': 'Pamba',
      'moonstone': 'Jiwe la mwezi',
      'horizon': 'Upeo wa macho',
      'aether': 'Etha',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Dhahabu',
      'cb692f6': 'Zambarau',
      'cfde047': 'Limau',
      'cfbbf24': 'Alizeti',
      'cf59e0b': 'Kaharabu',
      'cd97706': 'Asali',
      'cfdba74': 'Pichi',
      'cfb923c': 'Chenza',
      'cf97316': 'Machungwa',
      'cff8a5b': 'Samoni',
      'cfb7185': 'Waridi',
      'cfda4af': 'Waridi hafifu',
      'cf472b6': 'Pinki',
      'cf0abfc': 'Okidi',
      'ce879f9': 'Fuksia',
      'cd8b4fe': 'Lilaki',
      'cc084fc': 'Amethisti',
      'ca78bfa': 'Urujuani',
      'c8b5cf6': 'Zabibu',
      'ca5b4fc': 'Wingu',
      'c818cf8': 'Pervinka',
      'c7c83fd': 'Irisi',
      'c6366f1': 'Nili',
      'c93c5fd': 'Bluu ya barafu',
      'c60a5fa': 'Bluu ya anga',
      'c38bdf8': 'Bahari',
      'c0ea5e9': 'Yakuti',
      'c67e8f9': 'Akwamarini',
      'c22d3ee': 'Feruzi',
      'c5eead4': 'Kijani maji',
      'c2dd4bf': 'Wangwa',
      'c14b8a6': 'Kijani bluu',
      'c6ee7b7': 'Nanaa',
      'c86efac': 'Chipukizi',
      'ca3e635': 'Ndimu',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Kijani chai',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x vumbi la nyota · Tazama tangazo';

  @override
  String dustAdOffer(int dust) {
    return 'Tazama tangazo +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Umepata vumbi la nyota: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Zawadi imeongezwa mara mbili: vumbi la nyota +$dust.';
  }

  @override
  String get adUnavailable =>
      'Tangazo halikuweza kupakiwa sasa. Jaribu tena baadaye kidogo.';

  @override
  String get privacyOptions => 'Chaguo za faragha';

  @override
  String get notEnoughDust =>
      'Huna vumbi la nyota la kutosha. Tatua viwango ili upate zaidi.';

  @override
  String get noMistakes => 'Hakuna makosa, ubao wako uko kwenye njia sahihi.';

  @override
  String get alreadyChecked =>
      'Tayari umekagua ubao huu. Fanya hatua mpya kwanza.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Vumbi la nyota: $dust · Vidokezo: $hintTokens · Kutendua: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Vidokezo +$hints, Kutendua +$undos';
  }

  @override
  String get settings => 'Mipangilio';

  @override
  String get sfxVolume => 'Madoido ya sauti';

  @override
  String get darkTheme => 'Mandhari meusi';

  @override
  String get vibration => 'Mtetemo';

  @override
  String get language => 'Lugha';

  @override
  String get languageSoon => 'Inakuja hivi karibuni';

  @override
  String get backToMenu => 'Rudi kwenye menyu kuu';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Toleo $version';
  }

  @override
  String get tutorial => 'Mafunzo';

  @override
  String get openTutorial => 'Fungua mafunzo';

  @override
  String get skip => 'Ruka';

  @override
  String get start => 'Anza';

  @override
  String get tutorialWrong => 'Bado, gusa mara moja zaidi.';

  @override
  String get tutorialWell => 'Vizuri sana!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Gusa ili kuweka',
      'pair': 'Zisizidi mbili kando kwa kando',
      'lineFull': 'Nusu nyota, nusu miezi',
      'constraint': 'Alama = na ×',
      'other': 'Uko tayari!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Kila mguso kwenye kisanduku hukibadilisha: tupu → nyota → mwezi. Weka nyota kwenye kisanduku kinachong\'aa.',
      'pair': 'Katika safu au safu wima, alama tatu zinazofanana haziwezi kuwa kando kwa kando. Ukikwama, Kidokezo kinasaidia: bonyeza kitufe cha Kidokezo hapa chini.',
      'lineFull': 'Kila safu na safu wima ina nyota 3 na miezi 3. Mwezi wa nne uliwekwa kwenye safu hii kwa makosa. Tendua hutendua hatua yako ya mwisho: bonyeza kitufe cha Tendua.',
      'constraint': 'Visanduku vilivyounganishwa na = vinafanana, vilivyo na × vinatofautiana. Hatua zako mbili za mwisho zina kosa. Bila kosa hurudisha ubao hadi mara ya mwisho ulipokuwa sahihi kabisa: bonyeza kitufe cha Bila kosa.',
      'other': 'Kila fumbo hutatuliwa kwa mantiki tu, bila kubahatisha. Kidokezo, Tendua na Bila kosa wako nawe katika kila kiwango. Furahia!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Kidokezo kinaonyesha hatua inayofuata na sababu: mwezi wa tatu hauwezi kuwa kando ya miezi miwili iliyowekwa alama. Weka nyota kwenye kisanduku kinachong\'aa.',
      'lineFull': 'Mwezi umetenduliwa. Safu tayari ina miezi 3; nini kinaingia kwenye kisanduku cha mwisho?',
      'constraint': 'Hatua zisizo sahihi zimetenduliwa. Kisanduku jirani ni mwezi na kati yao kuna =; nini kinaingia kwenye kisanduku kinachong\'aa?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Misaada na zawadi';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Katika kila kiwango una bure: vidokezo $hints, kutendua $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Kila baada ya viwango $every, utatuzi wa kwanza hukupa vidokezo +$hints na kutendua +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Matumizi ya bure na tokeni zikiisha, misaada hugharimu vumbi la nyota: kidokezo $hint, kutendua $undo, Bila kosa $rewind. Unaweza pia kuinunua mapema kwenye kichupo cha Misaada dukani.';
  }

  @override
  String get helperRuleCheck =>
      'Bila kosa haikagui ubao uleule mara mbili; fanya hatua mpya kabla ya kuitumia tena.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Kutatua kiwango kipya kwa mara ya kwanza hutoa vumbi la nyota: $reward, na +$bonus zaidi bila vidokezo. Changamoto hutoa mara $multiplier zaidi.';
  }

  @override
  String get statsTitle => 'Takwimu';

  @override
  String get statSolved => 'Vilivyotatuliwa';

  @override
  String get statBest => 'Muda bora';

  @override
  String get statAverage => 'Wastani';

  @override
  String get statNoHints => 'Vilivyotatuliwa bila vidokezo';

  @override
  String get statLevel => 'Kiwango cha sasa';

  @override
  String get statTotal => 'Jumla ya muda';

  @override
  String get statHintsUsed => 'Vidokezo vilivyotumika';

  @override
  String get statFewestMoves => 'Hatua chache zaidi';

  @override
  String get statAverageMoves => 'Wastani wa hatua';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (K$level)';
  }

  @override
  String get newRecord => 'Rekodi mpya!';

  @override
  String get record => 'Rekodi';

  @override
  String get statsEmpty =>
      'Bado hakuna kiwango kilichotatuliwa. Takwimu zako zitaonekana hapa baada ya kiwango cha kwanza.';

  @override
  String get rule1 =>
      'Weka nyota au mwezi kwenye kila kisanduku. Kila mguso hukibadilisha: tupu → nyota → mwezi → tupu.';

  @override
  String get rule2 =>
      'Katika safu au safu wima, alama mbili tu zinazofanana zinaweza kuwa kando kwa kando.';

  @override
  String get rule3 => 'Kila safu na safu wima ina nyota 3 na miezi 3.';

  @override
  String get rule4 =>
      'Visanduku vilivyounganishwa na = lazima vifanane, vilivyo na × lazima vitofautiane.';

  @override
  String get rule5 =>
      'Kila fumbo linaweza kutatuliwa kwa mantiki tu, bila kubahatisha. Ukikwama, Kidokezo kinakuonyesha hatua inayofuata na sababu.';

  @override
  String get hintThreeInARow =>
      'Alama tatu zinazofanana haziwezi kuwa kando kwa kando. Badilisha mojawapo ya visanduku vilivyowekwa alama.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Safu',
      'other': 'Safu wima',
    });
    return 'Kila safu na safu wima lazima iwe na nyota 3 na miezi 3. $_temp0 iliyowekwa alama ina alama hii nyingi mno.';
  }

  @override
  String get hintSameBroken =>
      'Visanduku vilivyounganishwa na = lazima viwe na alama ileile.';

  @override
  String get hintDifferentBroken =>
      'Visanduku vilivyounganishwa na × lazima viwe na alama tofauti.';

  @override
  String get hintWrongCell =>
      'Kisanduku kilichowekwa alama si sahihi. Hakuna sheria inayovunjwa sasa, lakini kwa alama hii fumbo haliwezi kutatuliwa. Futa kisanduku.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'nyota',
      'other': 'mwezi',
    });
    return 'Kisanduku kilichowekwa alama lazima kiwe $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'nyota',
      'other': 'miezi',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'nyota',
      'other': 'mwezi',
    });
    return 'Kuna alama mbili kando kwa kando: $_temp0. Tatu mfululizo haziruhusiwi, kwa hiyo kisanduku kilichowekwa alama lazima kiwe $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'nyota',
      'other': 'miezi',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'nyota',
      'other': 'mwezi',
    });
    return 'Kuna nafasi moja tu kati ya alama mbili zinazofanana ($_temp0). Alama ileile hapo ingefanya tatu mfululizo, kwa hiyo kisanduku kilichowekwa alama lazima kiwe $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'nyota',
      'other': 'mwezi',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'nyota',
      'other': 'mwezi',
    });
    return 'Alama = inamaanisha visanduku viwili vinafanana. Jirani yake ni $_temp0, kwa hiyo kisanduku kilichowekwa alama pia lazima kiwe $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'nyota',
      'other': 'mwezi',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'nyota',
      'other': 'mwezi',
    });
    return 'Alama × inamaanisha visanduku viwili vinatofautiana. Jirani yake ni $_temp0, kwa hiyo kisanduku kilichowekwa alama lazima kiwe $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Safu',
      'other': 'Safu wima',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'nyota',
      'other': 'miezi',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'nyota',
      'other': 'miezi',
    });
    return '$_temp0 hii tayari ina alama 3: $_temp1. Visanduku vilivyobaki lazima viwe $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'safu',
      'other': 'safu wima',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'nyota',
      'other': 'mwezi',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'safu',
      'other': 'safu wima',
    });
    return 'Kila njia ya kujaza $_temp0 hii kwa kufuata sheria huweka kwenye kisanduku kilichowekwa alama: $_temp1. Fikiria pamoja nafasi na alama za $_temp2 hiyo.';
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
