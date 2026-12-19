// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Mongolian (`mn`).
class AppLocalizationsMn extends AppLocalizations {
  AppLocalizationsMn([String locale = 'mn']) : super(locale);

  @override
  String get subtitle => 'Од, сарнаас бүрдсэн логик оньсого';

  @override
  String get play => 'Тоглох';

  @override
  String get continueGame => 'Үргэлжлүүлэх';

  @override
  String get howToPlay => 'Хэрхэн тоглох';

  @override
  String get ok => 'За';

  @override
  String get back => 'Буцах';

  @override
  String level(int n) {
    return '$n-р түвшин';
  }

  @override
  String playLevel(int n) {
    return 'Тоглох · $n-р түвшин';
  }

  @override
  String continueLevel(int n) {
    return 'Үргэлжлүүлэх · $n-р түвшин';
  }

  @override
  String get levels => 'Түвшингүүд';

  @override
  String get levelNotSolved => 'Хараахан шийдээгүй';

  @override
  String get levelNoRecord =>
      'Энэ түвшинд одоохондоо рекорд алга. Дахин шийдвэл энд харагдана.';

  @override
  String get recordTime => 'Шилдэг хугацаа';

  @override
  String get recordMoves => 'Хамгийн цөөн нүүдэл';

  @override
  String get recordNoHints => 'Зөвлөгөөгүй';

  @override
  String get yes => 'Тийм';

  @override
  String get no => 'Үгүй';

  @override
  String get cancel => 'Цуцлах';

  @override
  String get abandonTitle => 'Дуусаагүй түвшин';

  @override
  String abandonBody(int unfinished, int next) {
    return '$unfinished-р түвшин дуусаагүй байна. Түүнийг орхиж $next-р түвшинг нээх үү? Дуусаагүй түвшний ахиц устана.';
  }

  @override
  String get challenge => 'Сорилт ✦';

  @override
  String get challengeBody =>
      'Энэ түвшин арай илүү бодохыг шаардана: бүхэл мөр эсвэл баганыг нэг дор харах хэрэг гарч магадгүй.';

  @override
  String get time => 'Хугацаа';

  @override
  String get moves => 'Нүүдэл';

  @override
  String get levelLabel => 'Түвшин';

  @override
  String get hints => 'Зөвлөгөө';

  @override
  String get winTitle => 'Оньсого шийдэгдлээ';

  @override
  String get nextLevel => 'Дараагийн түвшин';

  @override
  String get mainMenu => 'Үндсэн цэс';

  @override
  String get hint => 'Зөвлөгөө';

  @override
  String get hintTitle => 'Зөвлөгөө';

  @override
  String get hintMistakeTitle => 'Алдаа байна';

  @override
  String get applyHint => 'Байрлуулах';

  @override
  String get clearCell => 'Арилгах';

  @override
  String get close => 'Хаах';

  @override
  String get undo => 'Буцаах';

  @override
  String get restart => 'Дахин эхлэх';

  @override
  String get rewind => 'Алдаагүй';

  @override
  String get dust => 'Одны тоос';

  @override
  String get token => 'Жетон';

  @override
  String get free => 'Үнэгүй';

  @override
  String get shop => 'Дэлгүүр';

  @override
  String get shopThemes => 'Загварууд';

  @override
  String get shopStars => 'Одод';

  @override
  String get shopMoons => 'Сарнууд';

  @override
  String get shopColors => 'Өнгөнүүд';

  @override
  String get helpers => 'Туслахууд';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Зөвлөгөө',
      'undo': 'Буцаах',
      'other': 'Алдаагүй',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Дараагийн алхам ба шалтгааныг харуулна; самбарт алдаа байвал эхлээд түүнийг.',
      'undo': 'Сүүлийн нүүдлийг тань буцаана.',
      'other': 'Самбарыг хамгийн сүүлд бүрэн зөв байсан төлөвт нь буцааж, түүнээс хойших нүүдлийг цуцална.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Танд: $n';
  }

  @override
  String get all => 'Бүгд';

  @override
  String get confirmPurchase => 'Худалдан авалт';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Авах · $count × $name · тоос: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name, үнэ нь одны тоос: $price. Баталгаажуулах уу?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Нэмэгдлээ: $count × $name.';
  }

  @override
  String get colorFor => 'Өнгө:';

  @override
  String get forStars => 'Одод';

  @override
  String get forMoons => 'Сарнууд';

  @override
  String get usedOnStars => 'одод дээр';

  @override
  String get usedOnMoons => 'сарнууд дээр';

  @override
  String usedOn(String where) {
    return 'Ашиглагдаж байна: $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'сарнууд',
      'other': 'одод',
    });
    return 'Энэ өнгө $_temp0 дээр ашиглагдаж байна. Од, сар хоёр ижил өнгөтэй байж болохгүй.';
  }

  @override
  String get inventory => 'Агуулах';

  @override
  String get inUse => 'Ашиглагдаж байна';

  @override
  String get owned => 'Таных';

  @override
  String get use => 'Ашиглах';

  @override
  String buyFor(int price) {
    return 'Авах · одны тоос: $price';
  }

  @override
  String get bought => 'Худалдаж аваад ашиглаж байна.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Харагдах байдал: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Шөнө',
      'sunset': 'Нар жаргах',
      'ocean': 'Далай',
      'forest': 'Ой',
      'lavender': 'Лаванда',
      'aurora': 'Хойд туйлын туяа',
      'desert': 'Цөл',
      'glacier': 'Мөсөн гол',
      'nebula': 'Галактик',
      'coral': 'Хад',
      'midnight': 'Шөнө дунд',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Нар',
      'nova': 'Оч',
      'polar': 'Алтан гадас',
      'vega': 'Вега',
      'halo': 'Гэрлийн хүрээ',
      'aurora': 'Үүрийн туяа',
      'comet': 'Сүүлт од',
      'zenith': 'Оргил',
      'ember': 'Цог',
      'astra': 'Астра',
      'lyra': 'Ятга',
      'sirius': 'Сириус',
      'dawn': 'Үүр',
      'pulse': 'Судасны цохилт',
      'prism': 'Призм',
      'cosmos': 'Сансар',
      'flare': 'Дөл',
      'arctic': 'Хүйтэн',
      'lotus': 'Бадам',
      'ion': 'Ион',
      'crown': 'Титэм',
      'echo': 'Цуурай',
      'orbit': 'Тойрог зам',
      'radiant': 'Гэрэлтэлт',
      'solstice': 'Туйл',
      'mirage': 'Зэрэглээ',
      'nebula': 'Мананцар',
      'photon': 'Фотон',
      'celeste': 'Тэнгэр',
      'equinox': 'Өдөр шөнийн тэгшитгэл',
      'lumen': 'Гэрэл',
      'quasar': 'Квазар',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Хавирган сар',
      'dusk': 'Бүрэнхий',
      'eclipse': 'Хиртэлт',
      'tide': 'Далайн түрлэг',
      'selene': 'Тэргэл сар',
      'noctis': 'Харанхуй',
      'crescent': 'Тогоо',
      'velvet': 'Хилэн',
      'indigo': 'Шөнийн хөх',
      'twilight': 'Орой',
      'dream': 'Зүүд',
      'misty': 'Манантай',
      'opal': 'Опал',
      'bluehour': 'Хөх цаг',
      'iris': 'Цахилдаг',
      'astral': 'Одтой',
      'rosemoon': 'Ягаан сар',
      'coral': 'Шүр',
      'blush': 'Улайлт',
      'amethyst': 'Аметист',
      'lavender': 'Гантиг',
      'marine': 'Тэнгис',
      'lagoon': 'Булан',
      'mint': 'Сэвшээ',
      'jade': 'Хаш',
      'pearl': 'Сувд',
      'frost': 'Цан',
      'silver': 'Мөнгө',
      'cloud': 'Хөвөн',
      'moonstone': 'Сарны чулуу',
      'horizon': 'Тэнгэрийн хаяа',
      'aether': 'Эфир',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Алтан',
      'cb692f6': 'Нил ягаан',
      'cfde047': 'Нимбэг',
      'cfbbf24': 'Наран цэцэг',
      'cf59e0b': 'Хув',
      'cd97706': 'Зөгийн бал',
      'cfdba74': 'Тоор',
      'cfb923c': 'Мандарин',
      'cf97316': 'Улбар шар',
      'cff8a5b': 'Хулд',
      'cfb7185': 'Сарнай',
      'cfda4af': 'Цайвар ягаан',
      'cf472b6': 'Ягаан',
      'cf0abfc': 'Цахирмаа',
      'ce879f9': 'Фукси',
      'cd8b4fe': 'Голт бор',
      'cc084fc': 'Аметист',
      'ca78bfa': 'Ягаан нил',
      'c8b5cf6': 'Усан үзэм',
      'ca5b4fc': 'Үүл',
      'c818cf8': 'Барвинок',
      'c7c83fd': 'Цахилдаг',
      'c6366f1': 'Индиго',
      'c93c5fd': 'Мөсөн цэнхэр',
      'c60a5fa': 'Тэнгэр цэнхэр',
      'c38bdf8': 'Тэнгис',
      'c0ea5e9': 'Индранил',
      'c67e8f9': 'Аквамарин',
      'c22d3ee': 'Оюу',
      'c5eead4': 'Усан ногоон',
      'c2dd4bf': 'Нуур',
      'c14b8a6': 'Хөх ногоон',
      'c6ee7b7': 'Гаа',
      'c86efac': 'Нахиа',
      'ca3e635': 'Шохой',
      'cbef264': 'Пистачио',
      'cd9f99d': 'Цайн ногоон',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x одны тоос · Зар үзэх';

  @override
  String dustAdOffer(int dust) {
    return 'Зар үзэх +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Та одны тоос авлаа: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Шагнал хоёр дахин нэмэгдлээ: одны тоос +$dust.';
  }

  @override
  String get adUnavailable =>
      'Зарыг одоо ачаалж чадсангүй. Түр хүлээгээд дахин оролдоно уу.';

  @override
  String get privacyOptions => 'Нууцлалын тохиргоо';

  @override
  String get notEnoughDust =>
      'Одны тоос хүрэлцэхгүй байна. Илүүг авахын тулд түвшин шийдээрэй.';

  @override
  String get noMistakes => 'Алдаа алга, таны самбар зөв замдаа байна.';

  @override
  String get alreadyChecked =>
      'Та энэ самбарыг шалгасан. Эхлээд шинэ нүүдэл хийнэ үү.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Одны тоос: $dust · Зөвлөгөө: $hintTokens · Буцаалт: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Зөвлөгөө +$hints, Буцаалт +$undos';
  }

  @override
  String get settings => 'Тохиргоо';

  @override
  String get sfxVolume => 'Дууны эффект';

  @override
  String get darkTheme => 'Бараан загвар';

  @override
  String get vibration => 'Чичиргээ';

  @override
  String get language => 'Хэл';

  @override
  String get languageSoon => 'Тун удахгүй';

  @override
  String get backToMenu => 'Үндсэн цэс рүү буцах';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Хувилбар $version';
  }

  @override
  String get tutorial => 'Заавар';

  @override
  String get openTutorial => 'Зааврыг нээх';

  @override
  String get skip => 'Алгасах';

  @override
  String get start => 'Эхлэх';

  @override
  String get tutorialWrong => 'Одоохондоо биш, дахин нэг дарна уу.';

  @override
  String get tutorialWell => 'Гайхалтай!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Дарж байрлуулах',
      'pair': 'Зэрэгцээд хамгийн ихдээ хоёр',
      'lineFull': 'Тал нь од, тал нь сар',
      'constraint': '= ба × тэмдэг',
      'other': 'Та бэлэн боллоо!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Нүдийг дарах бүрт өөрчлөгдөнө: хоосон → од → сар. Гэрэлтэж буй нүдэнд од тавь.',
      'pair': 'Мөр эсвэл баганад гурван ижил тэмдэг зэрэгцэж болохгүй. Гацвал Зөвлөгөө тусална: доорх Зөвлөгөө товчийг дар.',
      'lineFull': 'Мөр, багана бүрт 3 од, 3 сар байна. Энэ мөрөнд андуурч дөрөв дэх сар тавьсан байна. Буцаах нь сүүлийн нүүдлийг буцаана: Буцаах товчийг дар.',
      'constraint': '= тэмдгээр холбогдсон нүднүүд ижил, × тэмдгээр холбогдсон нь өөр байна. Сүүлийн хоёр нүүдэлд тань алдаа байна. Алдаагүй нь самбарыг хамгийн сүүлд бүрэн зөв байсан төлөвт буцаана: Алдаагүй товчийг дар.',
      'other': 'Оньсого бүр зөвхөн логикоор, таахгүйгээр шийдэгдэнэ. Зөвлөгөө, Буцаах, Алдаагүй бүх түвшинд тантай хамт. Сайхан тоглоорой!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Зөвлөгөө дараагийн алхам ба шалтгааныг харуулна: тэмдэглэсэн хоёр сарны хажууд гурав дахь сар байж болохгүй. Гэрэлтэж буй нүдэнд од тавь.',
      'lineFull': 'Сарыг буцаалаа. Мөрөнд аль хэдийн 3 сар байна; сүүлийн нүдэнд юу орох вэ?',
      'constraint': 'Буруу нүүдлүүдийг буцаалаа. Хөрш нүд нь сар бөгөөд дунд нь = байна; гэрэлтэж буй нүдэнд юу орох вэ?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Туслахууд ба шагнал';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Түвшин бүрт үнэгүй: зөвлөгөө $hints, буцаалт $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return '$every түвшин тутамд анхны шийдэл зөвлөгөө +$hints, буцаалт +$undos өгнө.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Үнэгүй хэрэглээ, жетон дуусахад туслахууд одны тоосоор төлөгдөнө: зөвлөгөө $hint, буцаалт $undo, Алдаагүй $rewind. Тэдгээрийг дэлгүүрийн Туслахууд хэсгээс урьдчилан ч авч болно.';
  }

  @override
  String get helperRuleCheck =>
      'Алдаагүй нэг самбарыг хоёр удаа шалгахгүй; дахин ашиглахаасаа өмнө шинэ нүүдэл хий.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Шинэ түвшинг анх шийдэхэд одны тоос өгнө: $reward, зөвлөгөөгүй бол дахин +$bonus. Сорилтууд $multiplier дахин их өгнө.';
  }

  @override
  String get statsTitle => 'Статистик';

  @override
  String get statSolved => 'Шийдсэн';

  @override
  String get statBest => 'Шилдэг хугацаа';

  @override
  String get statAverage => 'Дундаж';

  @override
  String get statNoHints => 'Зөвлөгөөгүй шийдсэн';

  @override
  String get statLevel => 'Одоогийн түвшин';

  @override
  String get statTotal => 'Нийт хугацаа';

  @override
  String get statHintsUsed => 'Ашигласан зөвлөгөө';

  @override
  String get statFewestMoves => 'Хамгийн цөөн нүүдэл';

  @override
  String get statAverageMoves => 'Дундаж нүүдэл';

  @override
  String valueWithLevel(String value, int level) {
    return '$value ($level-р т.)';
  }

  @override
  String get newRecord => 'Шинэ рекорд!';

  @override
  String get record => 'Рекорд';

  @override
  String get statsEmpty =>
      'Шийдсэн түвшин хараахан алга. Таны статистик эхний түвшний дараа энд гарна.';

  @override
  String get rule1 =>
      'Нүд бүрт од эсвэл сар тавь. Дарах бүрт өөрчлөгдөнө: хоосон → од → сар → хоосон.';

  @override
  String get rule2 =>
      'Мөр эсвэл баганад хамгийн ихдээ хоёр ижил тэмдэг зэрэгцэж болно.';

  @override
  String get rule3 => 'Мөр, багана бүрт 3 од, 3 сар байна.';

  @override
  String get rule4 =>
      '= тэмдгээр холбогдсон нүднүүд ижил, × тэмдгээр холбогдсон нь өөр байх ёстой.';

  @override
  String get rule5 =>
      'Оньсого бүрийг зөвхөн логикоор, таахгүйгээр шийдэж болно. Гацвал Зөвлөгөө дараагийн алхам ба шалтгааныг харуулна.';

  @override
  String get hintThreeInARow =>
      'Гурван ижил тэмдэг зэрэгцэж болохгүй. Тэмдэглэсэн нүднүүдийн нэгийг өөрчил.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'мөрөнд',
      'other': 'баганад',
    });
    return 'Мөр, багана бүрт 3 од, 3 сар байх ёстой. Тэмдэглэсэн $_temp0 энэ тэмдэг хэт олон байна.';
  }

  @override
  String get hintSameBroken =>
      '= тэмдгээр холбогдсон нүднүүдэд ижил тэмдэг байх ёстой.';

  @override
  String get hintDifferentBroken =>
      '× тэмдгээр холбогдсон нүднүүдэд өөр тэмдэг байх ёстой.';

  @override
  String get hintWrongCell =>
      'Тэмдэглэсэн нүд буруу байна. Одоогоор ямар ч дүрэм зөрчигдөөгүй ч энэ тэмдгээр оньсого шийдэгдэхгүй. Нүдийг арилга.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'од',
      'other': 'сар',
    });
    return 'Тэмдэглэсэн нүдэнд $_temp0 байх ёстой.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'од',
      'other': 'сар',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'од',
      'other': 'сар',
    });
    return 'Хоёр $_temp0 зэрэгцэн байна. Гурав дараалж болохгүй тул тэмдэглэсэн нүдэнд $_temp1 байх ёстой.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'одны',
      'other': 'сарны',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'од',
      'other': 'сар',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'од',
      'other': 'сар',
    });
    return 'Хоёр $_temp0 хооронд ганц хоосон нүд байна. Тэнд бас $_temp1 тавивал гурав дараална, тиймээс тэмдэглэсэн нүдэнд $_temp2 байх ёстой.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'од',
      'other': 'сар',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'од',
      'other': 'сар',
    });
    return '= тэмдэг нь хоёр нүд ижил гэсэн утгатай. Хөрш нүдэнд $_temp0 байгаа тул тэмдэглэсэн нүдэнд ч $_temp1 байх ёстой.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'од',
      'other': 'сар',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'од',
      'other': 'сар',
    });
    return '× тэмдэг нь хоёр нүд өөр гэсэн утгатай. Хөрш нүдэнд $_temp0 байгаа тул тэмдэглэсэн нүдэнд $_temp1 байх ёстой.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'мөрөнд',
      'other': 'баганад',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'од',
      'other': 'сар',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'од',
      'other': 'сар',
    });
    return 'Энэ $_temp0 аль хэдийн 3 $_temp1 байна. Үлдсэн нүднүүдэд $_temp2 байх ёстой.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'мөрийг',
      'other': 'баганыг',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'од',
      'other': 'сар',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'Мөрийн',
      'other': 'Баганын',
    });
    return 'Энэ $_temp0 дүрмийн дагуу бөглөх бүх аргад тэмдэглэсэн нүдэнд $_temp1 орно. $_temp2 хоосон нүд, тэмдгүүдийг хамтад нь бод.';
  }

  @override
  String get daily => 'Өдрийн оньсого';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Өдрийн оньсого · $difficulty';
  }

  @override
  String get continueDaily => 'Өдрийн оньсогыг үргэлжлүүлэх';

  @override
  String todaysRanking(int rank) {
    return 'Өнөөдрийн байр · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Шинэ оньсого $time-ийн дараа';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours цаг $minutes мин';
  }

  @override
  String get difficultyEasy => 'Хялбар';

  @override
  String get difficultyMedium => 'Дунд';

  @override
  String get difficultyHard => 'Хэцүү';

  @override
  String get dailyLabel => 'Өдрийн';

  @override
  String get dailyStartBody =>
      'Зөвхөн эхний оролдлого тань тооцогдоно. Оньсогоноос холдсон үед цаг зогсоно.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Энэ оньсогын туслахууд: Зөвлөгөө ×$hints, Буцаах ×$undos. Алдаагүй байхгүй.';
  }

  @override
  String get dailyStart => 'Эхлэх';

  @override
  String get dailyOfflineTitle => 'Интернэт алга';

  @override
  String get dailyOfflineBody =>
      'Өдрийн оньсогод интернэт холболт хэрэгтэй. Онлайн болсны дараа дахин оролдоорой.';

  @override
  String get dailyNotReady =>
      'Өнөөдрийн оньсого хараахан бэлэн болоогүй. Жаахан хойно дахин оролдоорой.';

  @override
  String get dailyClosed =>
      'Энэ өдрийн оньсого хаагдсан. Дараагийнх нь 00:00 UTC-д эхэлнэ.';

  @override
  String get dailyFailed =>
      'Ямар нэг зүйл буруу боллоо. Жаахан хойно дахин оролдоорой.';

  @override
  String get dailyHelperUsedUp => 'Энэ туслах өнөөдрийн оньсогод дууссан.';

  @override
  String get profileNameTitle => 'Профайлын нэр';

  @override
  String profileNameBody(int min, int max) {
    return 'Энэ нэрийг бусад нь тэргүүлэгчдийн жагсаалтад харна. $min–$max үсэг эсвэл тоо, үгсийн хооронд нэг зай.';
  }

  @override
  String get profileNameHint => 'Таны нэр';

  @override
  String get profileNameInvalid => 'Энэ нэр дүрэмд нийцэхгүй байна.';

  @override
  String get save => 'Хадгалах';

  @override
  String get dailySending => 'Таны үр дүнг илгээж байна…';

  @override
  String get dailySendFailed =>
      'Таны үр дүнг илгээж чадсангүй. Онлайн болоход илгээгдэнэ.';

  @override
  String get retry => 'Дахин оролдох';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Таны байр: $players-аас $rank';
  }

  @override
  String get leaderboard => 'Тэргүүлэгчид';

  @override
  String get leaderboardToday => 'Өнөөдөр';

  @override
  String get leaderboardYesterday => 'Өчигдөр';

  @override
  String get leaderboardNote => 'Өдөр 00:00 UTC-д солигдоно';

  @override
  String get leaderboardEmpty => 'Одоогоор хэн ч шийдээгүй байна.';

  @override
  String get leaderboardNotPlayed => 'Та энэ өдрийн оньсогыг шийдээгүй.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Эхний 3-т шагнал: $first / $second / $third одны тоос';
  }

  @override
  String get streakTitle => 'Өдөр тутмын цуваа';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n өдөр',
      one: '1 өдөр',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Хөлдөөлт: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Цуваагаа уртасгахын тулд өдрийн оньсогыг өдөр бүр шийдээрэй. Хөлдөөлт алгассан өдрийг аварна, гэхдээ цуваанд нэмэгдэхгүй. $week өдөр тутам +$bonus одны тоос авна.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Хөлдөөлт авахын тулд дахиад $solves өдрийн оньсого шийдээрэй.';
  }

  @override
  String get streakFreezeFull =>
      'Таны хөлдөөлт дүүрэн байна. Нэгийг ашиглахад шинэ нь хуримтлагдаж эхэлнэ.';

  @override
  String get prizeTitle => 'Баяр хүргэе!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Та өчигдрийн өдрийн оньсогод #$rank-р байр эзэллээ! +$dust одны тоос';
  }

  @override
  String get freezeName => 'Цуваа хөлдөөлт';

  @override
  String freezeInfo(int max) {
    return 'Нэг өдөр алгасахад өдөр тутмын цувааг тань хадгална. Хамгийн ихдээ $max хадгалж болно.';
  }

  @override
  String get freezeBuy => 'Худалдаж авах';

  @override
  String freezeConfirm(int price) {
    return '1 цуваа хөлдөөлтийг $price одны тоосоор авах уу?';
  }

  @override
  String get freezeBought => 'Цуваа хөлдөөлт худалдаж авлаа.';

  @override
  String get profileName => 'Профайлын нэр';

  @override
  String get change => 'Өөрчлөх';

  @override
  String freezeFull(int max) {
    return 'Хамгийн ихдээ $max хөлдөөлт хадгалж болно.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Холбох';

  @override
  String get linkedGooglePlay => 'Холбогдсон';

  @override
  String get linkedGooglePlayDone =>
      'Таны профайл Google Play-д холбогдлоо. Шинэ утсан дээр ч холбовол нэр, цуваа, ахиц тань хамт ирнэ.';

  @override
  String get linkedGooglePlaySwitched =>
      'Энэ Google Play бүртгэлийн профайл руу шилжлээ.';

  @override
  String get linkFailed => 'Google Play-д холбож чадсангүй. Дахин оролдоорой.';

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
  String get unlinkTitle => 'Google Play-г салгах уу?';

  @override
  String get unlinkBody =>
      'Таны ахиц энэ утсанд үлдэнэ; үүлэн хадгалалт, нэр, цуваа тань Google Play бүртгэлд үлдэнэ. Бүртгэл солихын тулд эхлээд Play Games апп дээр бүртгэлээ сольж, дараа нь энд дахин Холбох дээр дарна уу.';

  @override
  String get unlink => 'Салгах';

  @override
  String get unlinkDone => 'Google Play салгагдлаа.';

  @override
  String get adFreeActive => 'Зар сурталчилгаагүй';

  @override
  String get redeemCode => 'Код ашиглах';

  @override
  String get redeemCodeBody =>
      'Танд өгсөн кодыг бичнэ үү. Код бүр нэг бүртгэлд нэг удаа ажиллана.';

  @override
  String get redeem => 'Ашиглах';

  @override
  String get codeInvalid => 'Энэ код хүчингүй. Үсгүүдийг шалгана уу.';

  @override
  String get codeAlreadyUsed => 'Та энэ кодыг аль хэдийн ашигласан.';

  @override
  String get codeUsedUp => 'Энэ кодыг ашиглаж дууссан.';

  @override
  String get codeExpired => 'Энэ кодын хугацаа дууссан.';

  @override
  String get codeOffline => 'Код ашиглахад интернэт холболт хэрэгтэй.';

  @override
  String get codeRedeemed => 'Код ашиглагдлаа';

  @override
  String codeRewardDust(int dust) {
    return '+$dust одны тоос';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Зар сурталчилгаа арилсан';

  @override
  String codeRewardItem(String name) {
    return 'Шинэ: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Энэ кодын өгөх бүх зүйл танд аль хэдийн байна.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play-г холбовол (Тохиргоо) зар сурталчилгаагүй тоглоом шинэ утсанд хамт ирнэ.';

  @override
  String get shopDust => 'Тоос';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString одны тоос';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% илүү';
  }

  @override
  String get removeAds => 'Зар сурталчилгааг арилгах';

  @override
  String get removeAdsBody =>
      'Түвшин хооронд зар сурталчилгаа гарахгүй. Google бүртгэлд тань үлдэх тул шинэ утсанд ч хадгалагдана.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString одны тоос нэмэгдлээ.';
  }

  @override
  String get storePending => 'Төлбөр хүлээгдэж байна. Төлөгдмөгц нэмэгдэнэ.';

  @override
  String get storeFailed =>
      'Худалдан авалт амжилтгүй боллоо. Дахин оролдоорой.';

  @override
  String get storeUnavailable =>
      'Одоогоор худалдан авалт боломжгүй. Google Play Store суусан, шинэчлэгдсэн эсэхийг шалгаарай.';

  @override
  String get dailyReminder => 'Өдрийн сануулга';

  @override
  String get reminderTitle => 'Шинэ өдрийн оньсого бэлэн боллоо';

  @override
  String get reminderBody => 'Өнөөдрийн оньсого таныг хүлээж байна.';

  @override
  String reminderBodyStreak(int count) {
    return '$count өдрийн цуваагаа үргэлжлүүлээрэй!';
  }

  @override
  String get reminderAskTitle => 'Маргааш сануулах уу?';

  @override
  String get reminderAskBody =>
      'Дараагийн өдрийн оньсого бэлэн болоход мэдэгдэл илгээж болно. Тохиргооноос хүссэн үедээ унтрааж болно.';

  @override
  String get reminderAskYes => 'Тийм, сануулаарай';

  @override
  String get reminderAskNo => 'Одоо биш';

  @override
  String get reminderDenied =>
      'Энэ аппын мэдэгдэл унтраатай байна. Утасныхаа тохиргооноос зөвшөөрч болно.';

  @override
  String get cloudSaveTitle => 'Үүлэн хадгалалт олдлоо';

  @override
  String get cloudSaveBody =>
      'Энэ Google Play бүртгэлд өөр ахиц хадгалагдсан байна. Алийг нь үлдээх вэ? Нөгөө нь солигдоно.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Үүл: $level-р түвшин · $dust одны тоос';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Энэ утас: $level-р түвшин · $dust одны тоос';
  }

  @override
  String get cloudSaveUseCloud => 'Үүл';

  @override
  String get cloudSaveUsePhone => 'Энэ утас';

  @override
  String cloudSaveRestored(int level) {
    return 'Үүлэн хадгалалт ачааллаа: $level-р түвшин.';
  }

  @override
  String get deleteAccount => 'Бүртгэлээ устгах';

  @override
  String get deleteAccountTitle => 'Бүртгэлээ устгах уу?';

  @override
  String get deleteAccountBody =>
      'Профайлын нэр, цуваа, үүлэн хадгалалт болон тэргүүлэгчдийн жагсаалт дахь мөрүүд тань устгагдана. Түвшний ахиц, одны тоос тань энэ утсанд үлдэнэ. Үүнийг буцаах боломжгүй.';

  @override
  String get deleteAccountDone => 'Таны бүртгэл устгагдлаа.';

  @override
  String get delete => 'Устгах';

  @override
  String dailyServerError(String code) {
    return 'Сервер дээр ямар нэг зүйл буруу боллоо ($code). Жаахан хойно дахин оролдоорой.';
  }
}
