// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get subtitle => 'Yulduz va oylardan iborat mantiqiy jumboq';

  @override
  String get play => 'O\'ynash';

  @override
  String get continueGame => 'Davom etish';

  @override
  String get howToPlay => 'Qanday o\'ynaladi';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Orqaga';

  @override
  String level(int n) {
    return '$n-bosqich';
  }

  @override
  String playLevel(int n) {
    return 'O\'ynash · $n-bosqich';
  }

  @override
  String continueLevel(int n) {
    return 'Davom etish · $n-bosqich';
  }

  @override
  String get levels => 'Bosqichlar';

  @override
  String get levelNotSolved => 'Hali yechilmagan';

  @override
  String get levelNoRecord =>
      'Bu bosqichda hali rekord yo\'q. Uni yana yeching va rekordni shu yerda ko\'rasiz.';

  @override
  String get recordTime => 'Eng yaxshi vaqt';

  @override
  String get recordMoves => 'Eng kam yurish';

  @override
  String get recordNoHints => 'Maslahatsiz';

  @override
  String get yes => 'Ha';

  @override
  String get no => 'Yo\'q';

  @override
  String get cancel => 'Bekor qilish';

  @override
  String get abandonTitle => 'Tugallanmagan bosqich';

  @override
  String abandonBody(int unfinished, int next) {
    return '$unfinished-bosqich tugallanmagan. Uni qoldirib, $next-bosqichni ochasizmi? Tugallanmagan bosqichdagi natija yo\'qoladi.';
  }

  @override
  String get challenge => 'Sinov ✦';

  @override
  String get challengeBody =>
      'Bu bosqich biroz ko\'proq o\'ylashni talab qiladi: butun qator yoki ustunga birdaniga qarashga to\'g\'ri kelishi mumkin.';

  @override
  String get time => 'Vaqt';

  @override
  String get moves => 'Yurishlar';

  @override
  String get levelLabel => 'Bosqich';

  @override
  String get hints => 'Maslahatlar';

  @override
  String get winTitle => 'Jumboq yechildi';

  @override
  String get nextLevel => 'Keyingi bosqich';

  @override
  String get mainMenu => 'Bosh menyu';

  @override
  String get hint => 'Maslahat';

  @override
  String get hintTitle => 'Maslahat';

  @override
  String get hintMistakeTitle => 'Xato bor';

  @override
  String get applyHint => 'Qo\'yish';

  @override
  String get clearCell => 'Tozalash';

  @override
  String get close => 'Yopish';

  @override
  String get undo => 'Ortga qaytarish';

  @override
  String get restart => 'Qaytadan';

  @override
  String get rewind => 'Xatosiz';

  @override
  String get dust => 'Yulduz changi';

  @override
  String get token => 'Jeton';

  @override
  String get free => 'Bepul';

  @override
  String get shop => 'Do\'kon';

  @override
  String get shopThemes => 'Mavzular';

  @override
  String get shopStars => 'Yulduzlar';

  @override
  String get shopMoons => 'Oylar';

  @override
  String get shopColors => 'Ranglar';

  @override
  String get helpers => 'Yordamchilar';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Maslahat',
      'undo': 'Ortga qaytarish',
      'other': 'Xatosiz',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Keyingi qadamni va sababini ko\'rsatadi; taxtada xato bo\'lsa, avval uni.',
      'undo': 'Oxirgi yurishingizni bekor qiladi.',
      'other': 'Taxtani oxirgi marta to\'liq to\'g\'ri bo\'lgan holatga qaytaradi va undan keyingi yurishlarni bekor qiladi.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Sizda: $n';
  }

  @override
  String get all => 'Hammasi';

  @override
  String get confirmPurchase => 'Xarid';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Sotib olish · $count × $name · chang: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name, narxi yulduz changi: $price. Tasdiqlaysizmi?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Qo\'shildi: $count × $name.';
  }

  @override
  String get colorFor => 'Rang:';

  @override
  String get forStars => 'Yulduzlar';

  @override
  String get forMoons => 'Oylar';

  @override
  String get usedOnStars => 'yulduzlarda';

  @override
  String get usedOnMoons => 'oylarda';

  @override
  String usedOn(String where) {
    return 'Ishlatilmoqda: $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'oylarda',
      'other': 'yulduzlarda',
    });
    return 'Bu rang $_temp0 ishlatilmoqda. Yulduz va oylar bir xil rangda bo\'la olmaydi.';
  }

  @override
  String get inventory => 'Inventar';

  @override
  String get inUse => 'Ishlatilmoqda';

  @override
  String get owned => 'Sizniki';

  @override
  String get use => 'Ishlatish';

  @override
  String buyFor(int price) {
    return 'Sotib olish · yulduz changi: $price';
  }

  @override
  String get bought => 'Sotib olindi va ishlatilmoqda.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Ko\'rinish: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Tun',
      'sunset': 'Quyosh botishi',
      'ocean': 'Okean',
      'forest': 'O\'rmon',
      'lavender': 'Lavanda',
      'aurora': 'Qutb shafag\'i',
      'desert': 'Cho\'l',
      'glacier': 'Muzlik',
      'nebula': 'Galaktika',
      'coral': 'Rif',
      'midnight': 'Yarim tun',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Quyosh',
      'nova': 'Uchqun',
      'polar': 'Qutb yulduzi',
      'vega': 'Vega',
      'halo': 'Nur halqasi',
      'aurora': 'Tong shafag\'i',
      'comet': 'Kometa',
      'zenith': 'Zenit',
      'ember': 'Cho\'g\'',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirius',
      'dawn': 'Tong',
      'pulse': 'Puls',
      'prism': 'Prizma',
      'cosmos': 'Koinot',
      'flare': 'Alanga',
      'arctic': 'Ayoz',
      'lotus': 'Lotus',
      'ion': 'Ion',
      'crown': 'Toj',
      'echo': 'Aks-sado',
      'orbit': 'Orbita',
      'radiant': 'Yorqinlik',
      'solstice': 'Quyosh turishi',
      'mirage': 'Sarob',
      'nebula': 'Tumanlik',
      'photon': 'Foton',
      'celeste': 'Osmon',
      'equinox': 'Tengkunlik',
      'lumen': 'Nur',
      'quasar': 'Kvazar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Yangi oy',
      'dusk': 'G\'ira-shira',
      'eclipse': 'Tutilish',
      'tide': 'Suv ko\'tarilishi',
      'selene': 'To\'lin oy',
      'noctis': 'Zulmat',
      'crescent': 'Krater',
      'velvet': 'Baxmal',
      'indigo': 'Tun ko\'ki',
      'twilight': 'Oqshom',
      'dream': 'Tush',
      'misty': 'Tumanli',
      'opal': 'Opal',
      'bluehour': 'Moviy soat',
      'iris': 'Gulsapsar',
      'astral': 'Yulduzli',
      'rosemoon': 'Pushti oy',
      'coral': 'Marjon',
      'blush': 'Qizillik',
      'amethyst': 'Ametist',
      'lavender': 'Marmar',
      'marine': 'Dengiz',
      'lagoon': 'Qo\'ltiq',
      'mint': 'Shabada',
      'jade': 'Nefrit',
      'pearl': 'Dur',
      'frost': 'Qirov',
      'silver': 'Kumush',
      'cloud': 'Paxta',
      'moonstone': 'Oy toshi',
      'horizon': 'Ufq',
      'aether': 'Efir',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Oltin',
      'cb692f6': 'Binafsha',
      'cfde047': 'Limon',
      'cfbbf24': 'Kungaboqar',
      'cf59e0b': 'Qahrabo',
      'cd97706': 'Asal',
      'cfdba74': 'Shaftoli',
      'cfb923c': 'Mandarin',
      'cf97316': 'To\'q sariq',
      'cff8a5b': 'Losos',
      'cfb7185': 'Atirgul',
      'cfda4af': 'Och pushti',
      'cf472b6': 'Pushti',
      'cf0abfc': 'Orxideya',
      'ce879f9': 'Fuksiya',
      'cd8b4fe': 'Nastarin',
      'cc084fc': 'Ametist',
      'ca78bfa': 'Gunafsha',
      'c8b5cf6': 'Uzum',
      'ca5b4fc': 'Bulut',
      'c818cf8': 'Barvinka',
      'c7c83fd': 'Gulsapsar',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Muz ko\'ki',
      'c60a5fa': 'Osmon ko\'ki',
      'c38bdf8': 'Dengiz',
      'c0ea5e9': 'Sapfir',
      'c67e8f9': 'Akvamarin',
      'c22d3ee': 'Feruza',
      'c5eead4': 'Suv yashili',
      'c2dd4bf': 'Laguna',
      'c14b8a6': 'Ko\'kish yashil',
      'c6ee7b7': 'Yalpiz',
      'c86efac': 'Kurtak',
      'ca3e635': 'Laym',
      'cbef264': 'Pista',
      'cd9f99d': 'Choy yashili',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x yulduz changi · Reklama ko\'rish';

  @override
  String dustAdOffer(int dust) {
    return 'Reklama ko\'rish +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Yulduz changi oldingiz: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Mukofot ikki baravar: yulduz changi +$dust.';
  }

  @override
  String get adUnavailable =>
      'Reklamani hozir yuklab bo\'lmadi. Birozdan keyin qayta urinib ko\'ring.';

  @override
  String get privacyOptions => 'Maxfiylik sozlamalari';

  @override
  String get notEnoughDust =>
      'Yulduz changi yetarli emas. Ko\'proq olish uchun bosqichlarni yeching.';

  @override
  String get noMistakes => 'Xato yo\'q, taxtangiz to\'g\'ri yo\'lda.';

  @override
  String get alreadyChecked =>
      'Bu taxtani allaqachon tekshirgansiz. Avval yangi yurish qiling.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Yulduz changi: $dust · Maslahatlar: $hintTokens · Qaytarishlar: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Maslahatlar +$hints, Qaytarishlar +$undos';
  }

  @override
  String get settings => 'Sozlamalar';

  @override
  String get sfxVolume => 'Ovoz effektlari';

  @override
  String get darkTheme => 'Qorong\'i mavzu';

  @override
  String get vibration => 'Tebranish';

  @override
  String get language => 'Til';

  @override
  String get languageSoon => 'Tez orada';

  @override
  String get backToMenu => 'Bosh menyuga qaytish';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versiya $version';
  }

  @override
  String get tutorial => 'Qo\'llanma';

  @override
  String get openTutorial => 'Qo\'llanmani ochish';

  @override
  String get skip => 'O\'tkazib yuborish';

  @override
  String get start => 'Boshlash';

  @override
  String get tutorialWrong => 'Hali emas, yana bir marta bosing.';

  @override
  String get tutorialWell => 'Ajoyib!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Bosib qo\'ying',
      'pair': 'Yonma-yon ko\'pi bilan ikkita',
      'lineFull': 'Yarmi yulduz, yarmi oy',
      'constraint': '= va × belgilari',
      'other': 'Siz tayyorsiz!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Katakka har bosish uni o\'zgartiradi: bo\'sh → yulduz → oy. Yonib turgan katakka yulduz qo\'ying.',
      'pair': 'Qator yoki ustunda uchta bir xil belgi yonma-yon tura olmaydi. Qiynalsangiz, Maslahat yordam beradi: pastdagi Maslahat tugmasini bosing.',
      'lineFull': 'Har bir qator va ustunda 3 yulduz va 3 oy bor. Bu qatorga xato bilan to\'rtinchi oy qo\'yilgan. Ortga qaytarish oxirgi yurishingizni bekor qiladi: Ortga qaytarish tugmasini bosing.',
      'constraint': '= bilan bog\'langan kataklar bir xil, × bilan bog\'langanlar har xil. Oxirgi ikki yurishingizda xato bor. Xatosiz taxtani oxirgi marta to\'liq to\'g\'ri bo\'lgan holatga qaytaradi: Xatosiz tugmasini bosing.',
      'other': 'Har bir jumboq faqat mantiq bilan, taxminsiz yechiladi. Maslahat, Ortga qaytarish va Xatosiz har bir bosqichda siz bilan. Yoqimli o\'yin!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Maslahat keyingi qadamni va sababini ko\'rsatadi: belgilangan ikki oy yoniga uchinchi oy qo\'yib bo\'lmaydi. Yonib turgan katakka yulduz qo\'ying.',
      'lineFull': 'Oy bekor qilindi. Qatorda allaqachon 3 ta oy bor; oxirgi katakka nima qo\'yiladi?',
      'constraint': 'Noto\'g\'ri yurishlar bekor qilindi. Qo\'shni katak oy va ular orasida = bor; yonib turgan katakka nima qo\'yiladi?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Yordamchilar va mukofotlar';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Har bir bosqichda bepul: maslahatlar $hints, qaytarishlar $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Har $every bosqichda birinchi yechim maslahatlar +$hints va qaytarishlar +$undos beradi.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Bepul foydalanishlar va jetonlar tugagach, yordamchilar yulduz changiga sotiladi: maslahat $hint, qaytarish $undo, Xatosiz $rewind. Ularni do\'kondagi Yordamchilar bo\'limidan oldindan ham olish mumkin.';
  }

  @override
  String get helperRuleCheck =>
      'Xatosiz bir xil taxtani ikki marta tekshirmaydi; qayta ishlatishdan oldin yangi yurish qiling.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Yangi bosqichni birinchi marta yechish yulduz changi beradi: $reward, maslahatsiz esa yana +$bonus. Sinovlar $multiplier baravar ko\'p beradi.';
  }

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statSolved => 'Yechilgan';

  @override
  String get statBest => 'Eng yaxshi vaqt';

  @override
  String get statAverage => 'O\'rtacha';

  @override
  String get statNoHints => 'Maslahatsiz yechilgan';

  @override
  String get statLevel => 'Joriy bosqich';

  @override
  String get statTotal => 'Umumiy vaqt';

  @override
  String get statHintsUsed => 'Ishlatilgan maslahatlar';

  @override
  String get statFewestMoves => 'Eng kam yurish';

  @override
  String get statAverageMoves => 'O\'rtacha yurish';

  @override
  String valueWithLevel(String value, int level) {
    return '$value ($level-b.)';
  }

  @override
  String get newRecord => 'Yangi rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Hali yechilgan bosqich yo\'q. Statistikangiz birinchi bosqichdan keyin shu yerda paydo bo\'ladi.';

  @override
  String get rule1 =>
      'Har bir katakka yulduz yoki oy qo\'ying. Har bosish uni o\'zgartiradi: bo\'sh → yulduz → oy → bo\'sh.';

  @override
  String get rule2 =>
      'Qator yoki ustunda ko\'pi bilan ikkita bir xil belgi yonma-yon turishi mumkin.';

  @override
  String get rule3 => 'Har bir qator va ustunda 3 yulduz va 3 oy bor.';

  @override
  String get rule4 =>
      '= bilan bog\'langan kataklar bir xil, × bilan bog\'langanlar har xil bo\'lishi kerak.';

  @override
  String get rule5 =>
      'Har bir jumboqni faqat mantiq bilan, taxminsiz yechish mumkin. Qiynalsangiz, Maslahat keyingi qadamni va sababini ko\'rsatadi.';

  @override
  String get hintThreeInARow =>
      'Uchta bir xil belgi yonma-yon tura olmaydi. Belgilangan kataklardan birini o\'zgartiring.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'qatorda',
      'other': 'ustunda',
    });
    return 'Har bir qator va ustunda 3 yulduz va 3 oy bo\'lishi kerak. Belgilangan $_temp0 bu belgi juda ko\'p.';
  }

  @override
  String get hintSameBroken =>
      '= bilan bog\'langan kataklarda bir xil belgi bo\'lishi kerak.';

  @override
  String get hintDifferentBroken =>
      '× bilan bog\'langan kataklarda har xil belgi bo\'lishi kerak.';

  @override
  String get hintWrongCell =>
      'Belgilangan katak noto\'g\'ri. Hozir hech bir qoida buzilmagan, lekin bu belgi bilan jumboqni yechib bo\'lmaydi. Katakni tozalang.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'yulduz',
      'other': 'oy',
    });
    return 'Belgilangan katakda $_temp0 bo\'lishi kerak.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yulduz',
      'other': 'oy',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yulduz',
      'other': 'oy',
    });
    return 'Yonma-yon ikkita $_temp0 turibdi. Ketma-ket uchtasi mumkin emas, shuning uchun belgilangan katakda $_temp1 bo\'lishi kerak.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yulduz',
      'other': 'oy',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'yulduz',
      'other': 'oy',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'yulduz',
      'other': 'oy',
    });
    return 'Ikkita $_temp0 orasida bitta bo\'sh katak bor. U yerga ham $_temp1 qo\'yilsa, ketma-ket uchta bo\'ladi, shuning uchun belgilangan katakda $_temp2 bo\'lishi kerak.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'yulduz',
      'other': 'oy',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yulduz',
      'other': 'oy',
    });
    return '= belgisi ikki katak bir xil ekanini bildiradi. Qo\'shni katakda $_temp0 bor, shuning uchun belgilangan katakda ham $_temp1 bo\'lishi kerak.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yulduz',
      'other': 'oy',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yulduz',
      'other': 'oy',
    });
    return '× belgisi ikki katak har xil ekanini bildiradi. Qo\'shni katakda $_temp0 bor, shuning uchun belgilangan katakda $_temp1 bo\'lishi kerak.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'qatorda',
      'other': 'ustunda',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'yulduz',
      'other': 'oy',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'yulduz',
      'other': 'oy',
    });
    return 'Bu $_temp0 allaqachon 3 ta $_temp1 bor. Qolgan kataklarda $_temp2 bo\'lishi kerak.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'qatorni',
      'other': 'ustunni',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yulduz',
      'other': 'oy',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'Qatordagi',
      'other': 'Ustundagi',
    });
    return 'Bu $_temp0 qoidalarga ko\'ra to\'ldirishning har bir usulida belgilangan katakka $_temp1 tushadi. $_temp2 bo\'sh kataklar va belgilarni birga o\'ylab ko\'ring.';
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
