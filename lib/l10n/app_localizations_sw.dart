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
  String get daily => 'Fumbo la kila siku';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Fumbo la kila siku · $difficulty';
  }

  @override
  String get continueDaily => 'Endelea na fumbo la kila siku';

  @override
  String todaysRanking(int rank) {
    return 'Nafasi ya leo · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Fumbo jipya baada ya $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return 'saa $hours dak $minutes';
  }

  @override
  String get difficultyEasy => 'Rahisi';

  @override
  String get difficultyMedium => 'Wastani';

  @override
  String get difficultyHard => 'Ngumu';

  @override
  String get dailyLabel => 'Kila siku';

  @override
  String get dailyStartBody =>
      'Jaribio lako la kwanza tu ndilo linalohesabiwa. Saa husimama ukiwa mbali na fumbo.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Misaada katika fumbo hili: Kidokezo ×$hints, Tendua ×$undos. Hakuna Bila kosa.';
  }

  @override
  String get dailyStart => 'Anza';

  @override
  String get dailyOfflineTitle => 'Hakuna intaneti';

  @override
  String get dailyOfflineBody =>
      'Fumbo la kila siku linahitaji muunganisho wa intaneti. Jaribu tena ukiwa mtandaoni.';

  @override
  String get dailyNotReady =>
      'Fumbo la leo bado halijawa tayari. Jaribu tena baadaye kidogo.';

  @override
  String get dailyClosed =>
      'Fumbo la siku hii limefungwa. Linalofuata linaanza saa 00:00 UTC.';

  @override
  String get dailyFailed => 'Kuna hitilafu. Jaribu tena baadaye kidogo.';

  @override
  String get dailyHelperUsedUp => 'Msaada huu umekwisha kwa fumbo la leo.';

  @override
  String get profileNameTitle => 'Jina la wasifu';

  @override
  String profileNameBody(int min, int max) {
    return 'Wengine wanaona jina hili kwenye ubao wa washindi. Herufi au tarakimu $min–$max, na nafasi moja kati ya maneno.';
  }

  @override
  String get profileNameHint => 'Jina lako';

  @override
  String get profileNameInvalid => 'Jina hili halifuati sheria.';

  @override
  String get save => 'Hifadhi';

  @override
  String get dailySending => 'Inatuma matokeo yako…';

  @override
  String get dailySendFailed =>
      'Matokeo yako hayakuweza kutumwa. Yatatumwa ukiwa mtandaoni.';

  @override
  String get retry => 'Jaribu tena';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Nafasi yako: $rank kati ya $players';
  }

  @override
  String get leaderboard => 'Ubao wa washindi';

  @override
  String get leaderboardToday => 'Leo';

  @override
  String get leaderboardYesterday => 'Jana';

  @override
  String get leaderboardNote => 'Siku hubadilika saa 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Hakuna aliyelitatua bado.';

  @override
  String get leaderboardNotPlayed => 'Hukutatua fumbo la siku hii.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Zawadi kwa 3 bora: $first / $second / $third vumbi la nyota';
  }

  @override
  String get streakTitle => 'Mfululizo wa kila siku';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'siku $n',
      one: 'siku 1',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Vigandisho: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Tatua fumbo la kila siku kila siku ili mfululizo wako ukue. Kigandisho huokoa siku uliyokosa lakini hakiongezi mfululizo. Kila baada ya siku $week unapata +$bonus vumbi la nyota.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Tatua mafumbo $solves zaidi ya kila siku ili upate kigandisho.';
  }

  @override
  String get streakFreezeFull =>
      'Vigandisho vyako vimejaa. Kipya kinaanza kujengwa ukitumia kimoja.';

  @override
  String get prizeTitle => 'Hongera!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Ulishika nafasi #$rank katika fumbo la jana! +$dust vumbi la nyota';
  }

  @override
  String get freezeName => 'Kigandisho cha mfululizo';

  @override
  String freezeInfo(int max) {
    return 'Hulinda mfululizo wako wa kila siku ukikosa siku moja. Unaweza kuwa na hadi $max.';
  }

  @override
  String get freezeBuy => 'Nunua';

  @override
  String freezeConfirm(int price) {
    return 'Ununue kigandisho 1 cha mfululizo kwa $price vumbi la nyota?';
  }

  @override
  String get freezeBought => 'Kigandisho cha mfululizo kimenunuliwa.';

  @override
  String get profileName => 'Jina la wasifu';

  @override
  String get change => 'Badilisha';

  @override
  String freezeFull(int max) {
    return 'Unaweza kuwa na vigandisho $max tu kwa juu kabisa.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Unganisha';

  @override
  String get linkedGooglePlay => 'Imeunganishwa';

  @override
  String get linkedGooglePlayDone =>
      'Wasifu wako umeunganishwa na Google Play. Uunganishe pia kwenye simu mpya na jina, mfululizo na maendeleo yako yatakuja nawe.';

  @override
  String get linkedGooglePlaySwitched =>
      'Umehamia kwenye wasifu wa akaunti hii ya Google Play.';

  @override
  String get linkFailed =>
      'Imeshindwa kuunganisha na Google Play. Jaribu tena.';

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
  String get unlinkTitle => 'Ondoa muunganisho wa Google Play?';

  @override
  String get unlinkBody =>
      'Maendeleo yako yanabaki kwenye simu hii; hifadhi ya wingu, jina na mfululizo wako vinabaki kwenye akaunti ya Google Play. Ili kubadilisha akaunti, kwanza badilisha akaunti katika programu ya Play Games, kisha gusa Unganisha hapa tena.';

  @override
  String get unlink => 'Ondoa muunganisho';

  @override
  String get unlinkDone => 'Muunganisho wa Google Play umeondolewa.';

  @override
  String get adFreeActive => 'Bila matangazo';

  @override
  String get redeemCode => 'Tumia msimbo';

  @override
  String get redeemCodeBody =>
      'Andika msimbo uliopewa. Kila msimbo unafanya kazi mara moja kwa kila akaunti.';

  @override
  String get redeem => 'Tumia';

  @override
  String get codeInvalid => 'Msimbo huu si halali. Kagua herufi.';

  @override
  String get codeAlreadyUsed => 'Tayari umetumia msimbo huu.';

  @override
  String get codeUsedUp => 'Msimbo huu umekwisha.';

  @override
  String get codeExpired => 'Msimbo huu umeisha muda wake.';

  @override
  String get codeOffline =>
      'Kutumia msimbo kunahitaji muunganisho wa intaneti.';

  @override
  String get codeRedeemed => 'Msimbo umetumika';

  @override
  String codeRewardDust(int dust) {
    return '+$dust vumbi la nyota';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Matangazo yameondolewa';

  @override
  String codeRewardItem(String name) {
    return 'Mpya: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Tayari una kila kitu ambacho msimbo huu unatoa.';

  @override
  String get codeAdFreeLinkTip =>
      'Unganisha Google Play (Mipangilio) na kucheza bila matangazo kutakuja nawe kwenye simu mpya.';

  @override
  String get shopDust => 'Vumbi';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString vumbi la nyota';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% zaidi';
  }

  @override
  String get removeAds => 'Ondoa matangazo';

  @override
  String get removeAdsBody =>
      'Hakuna tena matangazo kati ya viwango. Inabaki na akaunti yako ya Google, hata kwenye simu mpya.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString vumbi la nyota limeongezwa.';
  }

  @override
  String get storePending =>
      'Malipo yanasubiri. Yataongezwa mara tu yatakapokamilika.';

  @override
  String get storeFailed => 'Ununuzi haukufaulu. Jaribu tena.';

  @override
  String get storeUnavailable =>
      'Ununuzi haupatikani kwa sasa. Hakikisha Google Play Store imesakinishwa na imesasishwa.';

  @override
  String get dailyReminder => 'Kikumbusho cha kila siku';

  @override
  String get reminderTitle => 'Fumbo jipya la kila siku liko tayari';

  @override
  String get reminderBody => 'Fumbo la leo linakusubiri.';

  @override
  String reminderBodyStreak(int count) {
    return 'Endeleza mfululizo wako wa siku $count!';
  }

  @override
  String get reminderAskTitle => 'Tukukumbushe kesho?';

  @override
  String get reminderAskBody =>
      'Tunaweza kutuma arifa fumbo linalofuata la kila siku likiwa tayari. Unaweza kuizima kwenye Mipangilio wakati wowote.';

  @override
  String get reminderAskYes => 'Ndiyo, nikumbushe';

  @override
  String get reminderAskNo => 'Si sasa';

  @override
  String get reminderDenied =>
      'Arifa zimezimwa kwa programu hii. Unaweza kuziruhusu kwenye mipangilio ya simu.';

  @override
  String get cloudSaveTitle => 'Hifadhi ya wingu imepatikana';

  @override
  String get cloudSaveBody =>
      'Akaunti hii ya Google Play ina maendeleo mengine yaliyohifadhiwa. Unataka kubaki na yapi? Mengine yatafutwa.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Wingu: Kiwango $level · $dust vumbi la nyota';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Simu hii: Kiwango $level · $dust vumbi la nyota';
  }

  @override
  String get cloudSaveUseCloud => 'Wingu';

  @override
  String get cloudSaveUsePhone => 'Simu hii';

  @override
  String cloudSaveRestored(int level) {
    return 'Hifadhi ya wingu imepakiwa: Kiwango $level.';
  }

  @override
  String get deleteAccount => 'Futa akaunti yangu';

  @override
  String get deleteAccountTitle => 'Futa akaunti yako?';

  @override
  String get deleteAccountBody =>
      'Jina lako la wasifu, mfululizo, hifadhi ya wingu na safu zako kwenye ubao wa washindi zitafutwa. Maendeleo ya viwango na vumbi la nyota vinabaki kwenye simu hii. Hili haliwezi kutenduliwa.';

  @override
  String get deleteAccountDone => 'Akaunti yako imefutwa.';

  @override
  String get delete => 'Futa';

  @override
  String dailyServerError(String code) {
    return 'Kuna hitilafu kwenye seva ($code). Jaribu tena baadaye kidogo.';
  }
}
