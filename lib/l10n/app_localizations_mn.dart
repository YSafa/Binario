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
