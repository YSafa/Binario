// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get subtitle => 'Ulduzlar və aylarla məntiq tapmacası';

  @override
  String get play => 'Oyna';

  @override
  String get continueGame => 'Davam et';

  @override
  String get howToPlay => 'Necə oynanılır';

  @override
  String get ok => 'Oldu';

  @override
  String get back => 'Geri';

  @override
  String level(int n) {
    return '$n-ci mərhələ';
  }

  @override
  String playLevel(int n) {
    return 'Oyna · $n-ci mərhələ';
  }

  @override
  String continueLevel(int n) {
    return 'Davam et · $n-ci mərhələ';
  }

  @override
  String get levels => 'Mərhələlər';

  @override
  String get levelNotSolved => 'Hələ həll olunmayıb';

  @override
  String get levelNoRecord =>
      'Bu mərhələnin hələ rekordu yoxdur. Onu yenidən həll et, rekord burada görünəcək.';

  @override
  String get recordTime => 'Ən yaxşı vaxt';

  @override
  String get recordMoves => 'Ən az gediş';

  @override
  String get recordNoHints => 'İpucusuz';

  @override
  String get yes => 'Bəli';

  @override
  String get no => 'Xeyr';

  @override
  String get cancel => 'İmtina';

  @override
  String get abandonTitle => 'Yarımçıq mərhələ';

  @override
  String abandonBody(int unfinished, int next) {
    return '$unfinished-ci mərhələ yarımçıq qalıb. Onu buraxıb $next-ci mərhələni açaq? Yarımçıq mərhələdəki irəliləyiş silinəcək.';
  }

  @override
  String get challenge => 'Sınaq ✦';

  @override
  String get challengeBody =>
      'Bu mərhələ bir az daha çox düşünmək tələb edir: bütöv sətirə və ya sütuna birdən baxmalı ola bilərsən.';

  @override
  String get time => 'Vaxt';

  @override
  String get moves => 'Gedişlər';

  @override
  String get levelLabel => 'Mərhələ';

  @override
  String get hints => 'İpucları';

  @override
  String get winTitle => 'Tapmaca həll olundu';

  @override
  String get nextLevel => 'Növbəti mərhələ';

  @override
  String get mainMenu => 'Əsas menyu';

  @override
  String get hint => 'İpucu';

  @override
  String get hintTitle => 'İpucu';

  @override
  String get hintMistakeTitle => 'Səhv var';

  @override
  String get applyHint => 'Yerləşdir';

  @override
  String get clearCell => 'Təmizlə';

  @override
  String get close => 'Bağla';

  @override
  String get undo => 'Geri al';

  @override
  String get restart => 'Yenidən';

  @override
  String get rewind => 'Səhvsiz';

  @override
  String get dust => 'Ulduz tozu';

  @override
  String get token => 'Haqq';

  @override
  String get free => 'Pulsuz';

  @override
  String get shop => 'Mağaza';

  @override
  String get shopThemes => 'Mövzular';

  @override
  String get shopStars => 'Ulduzlar';

  @override
  String get shopMoons => 'Aylar';

  @override
  String get shopColors => 'Rənglər';

  @override
  String get helpers => 'Köməkçilər';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'İpucu',
      'undo': 'Geri al',
      'other': 'Səhvsiz',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Növbəti addımı və səbəbini göstərir; lövhədə səhv varsa, əvvəlcə onu.',
      'undo': 'Son gedişini geri alır.',
      'other': 'Lövhəni son dəfə tam düzgün olduğu vəziyyətə qaytarır və sonrakı gedişləri geri alır.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Səndə: $n';
  }

  @override
  String get all => 'Hamısı';

  @override
  String get confirmPurchase => 'Alış';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Al · $count $name · $price toz';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count $name haqqı üçün $price ulduz tozu ödəniləcək. Təsdiqləyirsən?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count $name haqqı əlavə olundu.';
  }

  @override
  String get colorFor => 'Rəng:';

  @override
  String get forStars => 'Ulduzlar';

  @override
  String get forMoons => 'Aylar';

  @override
  String get usedOnStars => 'Ulduzlarda';

  @override
  String get usedOnMoons => 'Aylarda';

  @override
  String usedOn(String where) {
    return '$where istifadə olunur';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'aylarda',
      'other': 'ulduzlarda',
    });
    return 'Bu rəng $_temp0 istifadə olunur. Ulduzlar və aylar eyni rəngdə ola bilməz.';
  }

  @override
  String get inventory => 'İnventar';

  @override
  String get inUse => 'İstifadədə';

  @override
  String get owned => 'Səndə var';

  @override
  String get use => 'İstifadə et';

  @override
  String buyFor(int price) {
    return 'Al · $price ulduz tozu';
  }

  @override
  String get bought => 'Alındı və istifadədədir.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Görünüş: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Gecə',
      'sunset': 'Gün batımı',
      'ocean': 'Okean',
      'forest': 'Meşə',
      'lavender': 'Lavanda',
      'aurora': 'Şimal parıltısı',
      'desert': 'Səhra',
      'glacier': 'Buzlaq',
      'nebula': 'Qalaktika',
      'coral': 'Rif',
      'midnight': 'Gecəyarısı',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Günəş',
      'nova': 'Qığılcım',
      'polar': 'Qütb ulduzu',
      'vega': 'Veqa',
      'halo': 'Nur halqası',
      'aurora': 'Dan yeri',
      'comet': 'Quyruqlu ulduz',
      'zenith': 'Zirvə',
      'ember': 'Köz',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirius',
      'dawn': 'Şəfəq',
      'pulse': 'Nəbz',
      'prism': 'Prizma',
      'cosmos': 'Kainat',
      'flare': 'Alov',
      'arctic': 'Şaxta',
      'lotus': 'Lotus',
      'ion': 'İon',
      'crown': 'Tac',
      'echo': 'Əks-səda',
      'orbit': 'Orbit',
      'radiant': 'Parıltı',
      'solstice': 'Gündönümü',
      'mirage': 'İlğım',
      'nebula': 'Dumanlıq',
      'photon': 'Foton',
      'celeste': 'Səma',
      'equinox': 'Gecə-gündüz bərabərliyi',
      'lumen': 'İşıq',
      'quasar': 'Kvazar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Hilal',
      'dusk': 'Alaqaranlıq',
      'eclipse': 'Tutulma',
      'tide': 'Qabarma',
      'selene': 'Bədirlənmiş ay',
      'noctis': 'Qaranlıq',
      'crescent': 'Krater',
      'velvet': 'Məxmər',
      'indigo': 'Gecə mavisi',
      'twilight': 'Axşam',
      'dream': 'Röya',
      'misty': 'Dumanlı',
      'opal': 'Opal',
      'bluehour': 'Mavi saat',
      'iris': 'Süsən',
      'astral': 'Ulduzlu',
      'rosemoon': 'Qızılgül ayı',
      'coral': 'Mərcan',
      'blush': 'Qızartı',
      'amethyst': 'Ametist',
      'lavender': 'Mərmər',
      'marine': 'Dəniz',
      'lagoon': 'Körfəz',
      'mint': 'Meh',
      'jade': 'Nefrit',
      'pearl': 'İnci',
      'frost': 'Qırov',
      'silver': 'Gümüş',
      'cloud': 'Pambıq',
      'moonstone': 'Ay daşı',
      'horizon': 'Üfüq',
      'aether': 'Efir',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Qızılı',
      'cb692f6': 'Bənövşəyi',
      'cfde047': 'Limon',
      'cfbbf24': 'Günəbaxan',
      'cf59e0b': 'Kəhrəba',
      'cd97706': 'Bal',
      'cfdba74': 'Şaftalı',
      'cfb923c': 'Mandarin',
      'cf97316': 'Narıncı',
      'cff8a5b': 'Qızılbalıq',
      'cfb7185': 'Qızılgül',
      'cfda4af': 'Pudra çəhrayı',
      'cf472b6': 'Çəhrayı',
      'cf0abfc': 'Səhləb',
      'ce879f9': 'Fuksiya',
      'cd8b4fe': 'Yasəmən',
      'cc084fc': 'Ametist',
      'ca78bfa': 'Bənövşə',
      'c8b5cf6': 'Üzüm',
      'ca5b4fc': 'Bulud',
      'c818cf8': 'Barvinok',
      'c7c83fd': 'Süsən',
      'c6366f1': 'İndiqo',
      'c93c5fd': 'Buz mavisi',
      'c60a5fa': 'Göy mavisi',
      'c38bdf8': 'Dəniz',
      'c0ea5e9': 'Sapfir',
      'c67e8f9': 'Akvamarin',
      'c22d3ee': 'Firuzəyi',
      'c5eead4': 'Su yaşılı',
      'c2dd4bf': 'Laquna',
      'c14b8a6': 'Mavi-yaşıl',
      'c6ee7b7': 'Nanə',
      'c86efac': 'Tumurcuq',
      'ca3e635': 'Laym',
      'cbef264': 'Püstə',
      'cd9f99d': 'Çay yaşılı',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x ulduz tozu · Reklama bax';

  @override
  String dustAdOffer(int dust) {
    return 'Reklama bax +$dust';
  }

  @override
  String dustEarned(int dust) {
    return '+$dust ulduz tozu qazandın.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Mükafat ikiqat oldu: +$dust ulduz tozu.';
  }

  @override
  String get adUnavailable =>
      'Hazırda reklam yüklənmədi. Bir az sonra yenidən yoxla.';

  @override
  String get privacyOptions => 'Məxfilik seçimləri';

  @override
  String get notEnoughDust =>
      'Kifayət qədər ulduz tozun yoxdur. Mərhələ həll edərək qazana bilərsən.';

  @override
  String get noMistakes => 'Səhv yoxdur, lövhən düzgün gedir.';

  @override
  String get alreadyChecked =>
      'Bu lövhəni artıq yoxlamısan. Əvvəlcə yeni gediş et.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust ulduz tozu · İpucu: $hintTokens · Geri al: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'İpucu +$hints, Geri al +$undos';
  }

  @override
  String get settings => 'Ayarlar';

  @override
  String get sfxVolume => 'Səs effektləri';

  @override
  String get darkTheme => 'Qaranlıq mövzu';

  @override
  String get vibration => 'Vibrasiya';

  @override
  String get language => 'Dil';

  @override
  String get languageSoon => 'Tezliklə';

  @override
  String get backToMenu => 'Əsas menyuya qayıt';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versiya $version';
  }

  @override
  String get tutorial => 'Təlimat';

  @override
  String get openTutorial => 'Təlimatı aç';

  @override
  String get skip => 'Keç';

  @override
  String get start => 'Başla';

  @override
  String get tutorialWrong => 'Hələ yox, bir dəfə də toxun.';

  @override
  String get tutorialWell => 'Əla!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Toxun və yerləşdir',
      'pair': 'Yan-yana ən çox iki',
      'lineFull': 'Yarısı ulduz, yarısı ay',
      'constraint': '= və × işarələri',
      'other': 'Hazırsan!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Xanaya hər toxunuş onu dəyişir: boş → ulduz → ay. Parlayan xanaya ulduz qoy.',
      'pair': 'Sətirdə və ya sütunda üç eyni işarə yan-yana ola bilməz. Çətinlik çəksən, İpucu kömək edir: aşağıdakı İpucu düyməsinə bas.',
      'lineFull': 'Hər sətir və sütunda 3 ulduz və 3 ay var. Bu sətirə səhvən dördüncü ay qoyulub. Geri al son gedişini geri alır: Geri al düyməsinə bas.',
      'constraint': '= ilə bağlı xanalar eyni, × ilə bağlı xanalar fərqlidir. Son iki gedişində səhv var. Səhvsiz lövhəni son dəfə tam düzgün olduğu vəziyyətə qaytarır: Səhvsiz düyməsinə bas.',
      'other': 'Hər tapmaca yalnız məntiqlə, təxminsiz həll olunur. İpucu, Geri al və Səhvsiz hər mərhələdə səninlədir. Xoş oyunlar!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'İpucu növbəti addımı və səbəbini göstərir: işarələnmiş iki ayın yanına üçüncü ay gələ bilməz. Parlayan xanaya ulduz qoy.',
      'lineFull':
          'Ay geri alındı. Sətirdə artıq 3 ay var; son xanaya nə gəlməlidir?',
      'constraint': 'Səhv gedişlər geri alındı. Qonşu xana aydır və aralarında = var; parlayan xanaya nə gəlməlidir?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Köməkçilər və mükafatlar';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Hər mərhələdə $hints pulsuz ipucu və $undos pulsuz geri al haqqın var.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Hər $every mərhələdən bir, ilk həlldə +$hints ipucu və +$undos geri al haqqı qazanırsan.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Pulsuz və qazandığın haqlar bitəndə köməkçilər ulduz tozu ilə ödənilir: ipucu $hint, geri al $undo, Səhvsiz $rewind toz. Mağazanın Köməkçilər bölməsindən əvvəlcədən də ala bilərsən.';
  }

  @override
  String get helperRuleCheck =>
      'Səhvsiz eyni lövhəni iki dəfə yoxlamır; yenidən istifadə etmək üçün əvvəlcə yeni gediş et.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Yeni mərhələni ilk dəfə həll edəndə $reward ulduz tozu, ipucusuz həll etsən +$bonus daha qazanırsan. Sınaq mərhələlərində mükafat $multiplier qatdır.';
  }

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statSolved => 'Həll olunan';

  @override
  String get statBest => 'Ən yaxşı vaxt';

  @override
  String get statAverage => 'Orta';

  @override
  String get statNoHints => 'İpucusuz həll olunan';

  @override
  String get statLevel => 'Cari mərhələ';

  @override
  String get statTotal => 'Ümumi vaxt';

  @override
  String get statHintsUsed => 'İstifadə olunan ipucu';

  @override
  String get statFewestMoves => 'Ən az gediş';

  @override
  String get statAverageMoves => 'Orta gediş';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (M$level)';
  }

  @override
  String get newRecord => 'Yeni rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Hələ həll olunmuş mərhələ yoxdur. İlk mərhələni bitirəndə statistikan burada görünəcək.';

  @override
  String get rule1 =>
      'Hər xanaya bir ulduz və ya ay qoy. Toxunduqca boş → ulduz → ay → boş kimi dəyişir.';

  @override
  String get rule2 =>
      'Sətirdə və ya sütunda yan-yana ən çox iki eyni işarə ola bilər.';

  @override
  String get rule3 => 'Hər sətir və sütunda 3 ulduz və 3 ay var.';

  @override
  String get rule4 =>
      '= ilə bağlı xanalar eyni, × ilə bağlı xanalar fərqli olmalıdır.';

  @override
  String get rule5 =>
      'Hər tapmaca təxminsiz, yalnız məntiqlə həll oluna bilər. Çətinlik çəksən, İpucu sənə növbəti addımı və səbəbini göstərir.';

  @override
  String get hintThreeInARow =>
      'Yan-yana üç eyni işarə ola bilməz. İşarələnmiş xanalardan birini dəyiş.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'sətirdə',
      'other': 'sütunda',
    });
    return 'Hər sətir və sütunda 3 ulduz və 3 ay olmalıdır. İşarələnmiş $_temp0 bu işarədən çoxdur.';
  }

  @override
  String get hintSameBroken => '= ilə bağlı xanalarda eyni işarə olmalıdır.';

  @override
  String get hintDifferentBroken =>
      '× ilə bağlı xanalarda fərqli işarə olmalıdır.';

  @override
  String get hintWrongCell =>
      'İşarələnmiş xana səhvdir. Hazırda heç bir qayda pozulmur, amma bu işarə ilə tapmaca həll olunmur. Xananı təmizlə.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ulduz',
      'other': 'ay',
    });
    return 'İşarələnmiş xana $_temp0 olmalıdır.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ulduz',
      'other': 'ay',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ulduz',
      'other': 'ay',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ulduz',
      'other': 'ay',
    });
    return 'Yan-yana iki $_temp0 var. Üç $_temp1 yan-yana gələ bilmədiyi üçün işarələnmiş xana $_temp2 olmalıdır.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ulduz',
      'other': 'ay',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ulduz',
      'other': 'ay',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'ulduz',
      'other': 'ay',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'ulduz',
      'other': 'ay',
    });
    return 'İki $_temp0 arasında bir boşluq var. Ora $_temp1 gəlsə üç $_temp2 yan-yana olar, buna görə işarələnmiş xana $_temp3 olmalıdır.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ulduz',
      'other': 'ay',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ulduz',
      'other': 'ay',
    });
    return '= işarəsi iki xananın eyni olmasını tələb edir. Qonşusu $_temp0 olduğu üçün işarələnmiş xana da $_temp1 olmalıdır.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ulduz',
      'other': 'ay',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ulduz',
      'other': 'ay',
    });
    return '× işarəsi iki xananın fərqli olmasını tələb edir. Qonşusu $_temp0 olduğu üçün işarələnmiş xana $_temp1 olmalıdır.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'sətirdə',
      'other': 'sütunda',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ulduz',
      'other': 'ay',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ulduz',
      'other': 'ay',
    });
    return 'Bu $_temp0 artıq 3 $_temp1 var. Qalan xanalar $_temp2 olmalıdır.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'sətiri',
      'other': 'sütunu',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ulduz',
      'other': 'ay',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'Sətirdəki',
      'other': 'Sütundakı',
    });
    return 'Bu $_temp0 qaydalara uyğun doldurmağın hər yolunda işarələnmiş xana $_temp1 çıxır. $_temp2 boşluqları və işarələri birlikdə düşün.';
  }

  @override
  String get daily => 'Günlük tapmaca';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Günlük tapmaca · $difficulty';
  }

  @override
  String get continueDaily => 'Günlük tapmacaya davam et';

  @override
  String todaysRanking(int rank) {
    return 'Bugünkü sıralama · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Yeni tapmaca $time sonra';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours saat $minutes dəq';
  }

  @override
  String get difficultyEasy => 'Asan';

  @override
  String get difficultyMedium => 'Orta';

  @override
  String get difficultyHard => 'Çətin';

  @override
  String get dailyLabel => 'Günlük';

  @override
  String get dailyStartBody =>
      'Yalnız ilk cəhdin sayılır. Tapmacadan uzaqda olanda saat dayanır.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Bu tapmacada köməkçilər: İpucu ×$hints, Geri al ×$undos. Səhvsiz yoxdur.';
  }

  @override
  String get dailyStart => 'Başla';

  @override
  String get dailyOfflineTitle => 'İnternet yoxdur';

  @override
  String get dailyOfflineBody =>
      'Günlük tapmaca üçün internet lazımdır. Onlayn olanda yenidən cəhd et.';

  @override
  String get dailyNotReady =>
      'Bugünkü tapmaca hələ hazır deyil. Bir az sonra yenidən cəhd et.';

  @override
  String get dailyClosed =>
      'Bu günün tapmacası bağlanıb. Növbəti 00:00 UTC-də başlayır.';

  @override
  String get dailyFailed => 'Nəsə alınmadı. Bir az sonra yenidən cəhd et.';

  @override
  String get dailyHelperUsedUp => 'Bu köməkçi bugünkü tapmaca üçün bitib.';

  @override
  String get profileNameTitle => 'Profil adı';

  @override
  String profileNameBody(int min, int max) {
    return 'Bu adı başqaları liderlər cədvəlində görür. $min–$max hərf və ya rəqəm, sözlər arasında tək boşluq.';
  }

  @override
  String get profileNameHint => 'Adın';

  @override
  String get profileNameInvalid => 'Bu ad qaydalara uyğun deyil.';

  @override
  String get save => 'Saxla';

  @override
  String get dailySending => 'Nəticən göndərilir…';

  @override
  String get dailySendFailed =>
      'Nəticən göndərilə bilmədi. Onlayn olanda göndəriləcək.';

  @override
  String get retry => 'Yenidən cəhd et';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Yerin: $players nəfərdən $rank';
  }

  @override
  String get leaderboard => 'Liderlər cədvəli';

  @override
  String get leaderboardToday => 'Bu gün';

  @override
  String get leaderboardYesterday => 'Dünən';

  @override
  String get leaderboardNote => 'Gün 00:00 UTC-də dəyişir';

  @override
  String get leaderboardEmpty => 'Hələ heç kim həll etməyib.';

  @override
  String get leaderboardNotPlayed => 'Bu günün tapmacasını həll etməmisən.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'İlk 3 üçün mükafatlar: $first / $second / $third ulduz tozu';
  }

  @override
  String get streakTitle => 'Günlük seriya';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Dondurmalar: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Seriyanı böyütmək üçün hər gün günlük tapmacanı həll et. Dondurma buraxılmış günü xilas edir, amma seriyaya əlavə olunmur. Hər $week gündən bir +$bonus ulduz tozu qazanırsan.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Dondurma qazanmaq üçün daha $solves günlük tapmaca həll et.';
  }

  @override
  String get streakFreezeFull =>
      'Dondurmaların doludur. Birini istifadə edəndə yenisi yığılmağa başlayır.';

  @override
  String get prizeTitle => 'Təbriklər!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Dünənki günlük tapmacada #$rank oldun! +$dust ulduz tozu';
  }

  @override
  String get freezeName => 'Seriya dondurması';

  @override
  String freezeInfo(int max) {
    return 'Bir gün buraxanda günlük seriyanı qoruyur. Ən çox $max ədəd saxlaya bilərsən.';
  }

  @override
  String get freezeBuy => 'Al';

  @override
  String freezeConfirm(int price) {
    return '1 seriya dondurmasını $price ulduz tozuna alırsan?';
  }

  @override
  String get freezeBought => 'Seriya dondurması alındı.';

  @override
  String get profileName => 'Profil adı';

  @override
  String get change => 'Dəyiş';

  @override
  String freezeFull(int max) {
    return 'Ən çox $max dondurma saxlaya bilərsən.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Bağla';

  @override
  String get linkedGooglePlay => 'Bağlıdır';

  @override
  String get linkedGooglePlayDone =>
      'Profilin Google Play-ə bağlandı. Yeni telefonda da bağlasan, adın, seriyan və irəliləyişin də gələcək.';

  @override
  String get linkedGooglePlaySwitched =>
      'Bu Google Play hesabının profilinə keçildi.';

  @override
  String get linkFailed => 'Google Play-ə bağlanmaq alınmadı. Yenidən cəhd et.';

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
  String get unlinkTitle => 'Google Play əlaqəsi kəsilsin?';

  @override
  String get unlinkBody =>
      'İrəliləyişin bu telefonda qalır; bulud yaddaşın, adın və seriyan Google Play hesabında qalır. Hesabı dəyişmək üçün əvvəlcə Play Games tətbiqində hesabı dəyiş, sonra burada yenidən Bağla-ya toxun.';

  @override
  String get unlink => 'Əlaqəni kəs';

  @override
  String get unlinkDone => 'Google Play əlaqəsi kəsildi.';

  @override
  String get adFreeActive => 'Reklamsız';

  @override
  String get redeemCode => 'Kod istifadə et';

  @override
  String get redeemCodeBody =>
      'Sənə verilən kodu yaz. Hər kod hər hesabda bir dəfə işləyir.';

  @override
  String get redeem => 'İstifadə et';

  @override
  String get codeInvalid => 'Bu kod etibarlı deyil. Hərfləri yoxla.';

  @override
  String get codeAlreadyUsed => 'Bu kodu artıq istifadə etmisən.';

  @override
  String get codeUsedUp => 'Bu kodun istifadə limiti bitib.';

  @override
  String get codeExpired => 'Bu kodun müddəti bitib.';

  @override
  String get codeOffline => 'Kod istifadə etmək üçün internet lazımdır.';

  @override
  String get codeRedeemed => 'Kod istifadə olundu';

  @override
  String codeRewardDust(int dust) {
    return '+$dust ulduz tozu';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklamlar silindi';

  @override
  String codeRewardItem(String name) {
    return 'Yeni: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Bu kodun verdiyi hər şey artıq səndə var.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play-i bağla (Ayarlar), reklamsız oyun yeni telefona da gəlsin.';

  @override
  String get shopDust => 'Toz';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ulduz tozu';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% çox';
  }

  @override
  String get removeAds => 'Reklamları sil';

  @override
  String get removeAdsBody =>
      'Mərhələlər arasında reklam yoxdur. Google hesabında qalır, yeni telefonda da.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ulduz tozu əlavə edildi.';
  }

  @override
  String get storePending =>
      'Ödəniş gözləyir. Təsdiqlənən kimi əlavə olunacaq.';

  @override
  String get storeFailed => 'Alış baş tutmadı. Yenidən cəhd et.';

  @override
  String get storeUnavailable =>
      'Alışlar hazırda mümkün deyil. Google Play Store-un quraşdırılıb yeniləndiyinə əmin ol.';

  @override
  String get dailyReminder => 'Günlük xatırlatma';

  @override
  String get reminderTitle => 'Yeni günlük tapmaca hazırdır';

  @override
  String get reminderBody => 'Bugünkü tapmaca səni gözləyir.';

  @override
  String reminderBodyStreak(int count) {
    return '$count günlük seriyanı davam etdir!';
  }

  @override
  String get reminderAskTitle => 'Sabah xatırladaq?';

  @override
  String get reminderAskBody =>
      'Növbəti günlük tapmaca hazır olanda bildiriş göndərə bilərik. İstədiyin vaxt Ayarlardan söndürə bilərsən.';

  @override
  String get reminderAskYes => 'Bəli, xatırlat';

  @override
  String get reminderAskNo => 'İndi yox';

  @override
  String get reminderDenied =>
      'Bu tətbiq üçün bildirişlər söndürülüb. Onlara telefonun ayarlarından icazə verə bilərsən.';

  @override
  String get cloudSaveTitle => 'Bulud yaddaşı tapıldı';

  @override
  String get cloudSaveBody =>
      'Bu Google Play hesabında başqa irəliləyiş saxlanıb. Hansını saxlamaq istəyirsən? Digəri əvəz olunacaq.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Bulud: $level-ci mərhələ · $dust ulduz tozu';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Bu telefon: $level-ci mərhələ · $dust ulduz tozu';
  }

  @override
  String get cloudSaveUseCloud => 'Bulud';

  @override
  String get cloudSaveUsePhone => 'Bu telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Bulud yaddaşı yükləndi: $level-ci mərhələ.';
  }

  @override
  String get deleteAccount => 'Hesabımı sil';

  @override
  String get deleteAccountTitle => 'Hesabın silinsin?';

  @override
  String get deleteAccountBody =>
      'Profil adın, seriyan, bulud yaddaşın və liderlər cədvəlindəki sətirlərin silinəcək. Mərhələ irəliləyişin və ulduz tozun bu telefonda qalır. Bu geri qaytarıla bilməz.';

  @override
  String get deleteAccountDone => 'Hesabın silindi.';

  @override
  String get delete => 'Sil';

  @override
  String dailyServerError(String code) {
    return 'Serverdə nəsə alınmadı ($code). Bir az sonra yenidən cəhd et.';
  }
}
