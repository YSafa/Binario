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
  String get daily => 'Kunlik jumboq';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Kunlik jumboq · $difficulty';
  }

  @override
  String get continueDaily => 'Kunlik jumboqni davom ettirish';

  @override
  String todaysRanking(int rank) {
    return 'Bugungi reyting · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Yangi jumboq $time dan keyin';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours soat $minutes daq';
  }

  @override
  String get difficultyEasy => 'Oson';

  @override
  String get difficultyMedium => 'O\'rtacha';

  @override
  String get difficultyHard => 'Qiyin';

  @override
  String get dailyLabel => 'Kunlik';

  @override
  String get dailyStartBody =>
      'Faqat birinchi urinishingiz hisoblanadi. Jumboqdan uzoqda bo\'lganingizda soat to\'xtaydi.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Bu jumboqdagi yordamchilar: Maslahat ×$hints, Ortga qaytarish ×$undos. Xatosiz yo\'q.';
  }

  @override
  String get dailyStart => 'Boshlash';

  @override
  String get dailyOfflineTitle => 'Internet yo\'q';

  @override
  String get dailyOfflineBody =>
      'Kunlik jumboq uchun internet kerak. Onlayn bo\'lganingizda qayta urinib ko\'ring.';

  @override
  String get dailyNotReady =>
      'Bugungi jumboq hali tayyor emas. Birozdan keyin qayta urinib ko\'ring.';

  @override
  String get dailyClosed =>
      'Bu kunning jumbog\'i yopildi. Keyingisi 00:00 UTC da boshlanadi.';

  @override
  String get dailyFailed =>
      'Nimadir xato ketdi. Birozdan keyin qayta urinib ko\'ring.';

  @override
  String get dailyHelperUsedUp => 'Bu yordamchi bugungi jumboq uchun tugadi.';

  @override
  String get profileNameTitle => 'Profil nomi';

  @override
  String profileNameBody(int min, int max) {
    return 'Bu nomni boshqalar reytingda ko\'radi. $min–$max ta harf yoki raqam, so\'zlar orasida bitta bo\'sh joy.';
  }

  @override
  String get profileNameHint => 'Ismingiz';

  @override
  String get profileNameInvalid => 'Bu nom qoidalarga mos emas.';

  @override
  String get save => 'Saqlash';

  @override
  String get dailySending => 'Natijangiz yuborilmoqda…';

  @override
  String get dailySendFailed =>
      'Natijangiz yuborilmadi. Onlayn bo\'lganingizda yuboriladi.';

  @override
  String get retry => 'Qayta urinish';

  @override
  String dailyYourRank(int rank, int players) {
    return 'O\'rningiz: $players tadan $rank';
  }

  @override
  String get leaderboard => 'Reyting';

  @override
  String get leaderboardToday => 'Bugun';

  @override
  String get leaderboardYesterday => 'Kecha';

  @override
  String get leaderboardNote => 'Kun 00:00 UTC da almashadi';

  @override
  String get leaderboardEmpty => 'Hali hech kim yechmadi.';

  @override
  String get leaderboardNotPlayed => 'Siz bu kunning jumbog\'ini yechmadingiz.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Eng yaxshi 3 talik uchun sovrinlar: $first / $second / $third yulduz changi';
  }

  @override
  String get streakTitle => 'Kunlik seriya';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kun',
      one: '1 kun',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Muzlatishlar: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Seriyangizni o\'stirish uchun har kuni kunlik jumboqni yeching. Muzlatish o\'tkazib yuborilgan kunni saqlab qoladi, lekin seriyaga qo\'shilmaydi. Har $week kunda +$bonus yulduz changi olasiz.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Muzlatish olish uchun yana $solves ta kunlik jumboqni yeching.';
  }

  @override
  String get streakFreezeFull =>
      'Muzlatishlaringiz to\'la. Bittasini ishlatganingizda yangisi to\'plana boshlaydi.';

  @override
  String get prizeTitle => 'Tabriklaymiz!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Kechagi kunlik jumboqda #$rank o\'rinni oldingiz! +$dust yulduz changi';
  }

  @override
  String get freezeName => 'Seriya muzlatish';

  @override
  String freezeInfo(int max) {
    return 'Bir kunni o\'tkazib yuborsangiz, kunlik seriyangizni saqlaydi. Ko\'pi bilan $max ta saqlashingiz mumkin.';
  }

  @override
  String get freezeBuy => 'Sotib olish';

  @override
  String freezeConfirm(int price) {
    return '1 ta seriya muzlatishni $price yulduz changiga sotib olasizmi?';
  }

  @override
  String get freezeBought => 'Seriya muzlatish sotib olindi.';

  @override
  String get profileName => 'Profil nomi';

  @override
  String get change => 'O\'zgartirish';

  @override
  String freezeFull(int max) {
    return 'Ko\'pi bilan $max ta muzlatish saqlashingiz mumkin.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Bog\'lash';

  @override
  String get linkedGooglePlay => 'Bog\'langan';

  @override
  String get linkedGooglePlayDone =>
      'Profilingiz Google Play ga bog\'landi. Yangi telefonda ham bog\'lasangiz, ismingiz, seriyangiz va yutuqlaringiz ham o\'tadi.';

  @override
  String get linkedGooglePlaySwitched =>
      'Bu Google Play hisobining profiliga o\'tildi.';

  @override
  String get linkFailed =>
      'Google Play ga bog\'lab bo\'lmadi. Qayta urinib ko\'ring.';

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
  String get unlinkTitle => 'Google Play uzilsinmi?';

  @override
  String get unlinkBody =>
      'Yutuqlaringiz bu telefonda qoladi; bulutdagi saqlash, ismingiz va seriyangiz Google Play hisobida qoladi. Hisobni almashtirish uchun avval Play Games ilovasida hisobni almashtiring, so\'ng bu yerda yana Bog\'lash tugmasini bosing.';

  @override
  String get unlink => 'Uzish';

  @override
  String get unlinkDone => 'Google Play uzildi.';

  @override
  String get adFreeActive => 'Reklamasiz';

  @override
  String get redeemCode => 'Kodni ishlatish';

  @override
  String get redeemCodeBody =>
      'Sizga berilgan kodni yozing. Har bir kod har bir hisobda bir marta ishlaydi.';

  @override
  String get redeem => 'Ishlatish';

  @override
  String get codeInvalid => 'Bu kod yaroqsiz. Harflarni tekshiring.';

  @override
  String get codeAlreadyUsed => 'Siz bu kodni allaqachon ishlatgansiz.';

  @override
  String get codeUsedUp => 'Bu kod to\'liq ishlatib bo\'lingan.';

  @override
  String get codeExpired => 'Bu kodning muddati tugagan.';

  @override
  String get codeOffline => 'Kodni ishlatish uchun internet kerak.';

  @override
  String get codeRedeemed => 'Kod ishlatildi';

  @override
  String codeRewardDust(int dust) {
    return '+$dust yulduz changi';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklamalar olib tashlandi';

  @override
  String codeRewardItem(String name) {
    return 'Yangi: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Bu kod beradigan hamma narsa sizda allaqachon bor.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play ni bog\'lang (Sozlamalar), reklamasiz o\'yin yangi telefonga ham o\'tadi.';

  @override
  String get shopDust => 'Chang';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString yulduz changi';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ko\'proq';
  }

  @override
  String get removeAds => 'Reklamani olib tashlash';

  @override
  String get removeAdsBody =>
      'Bosqichlar orasida reklama yo\'q. Google hisobingizda qoladi, yangi telefonda ham.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString yulduz changi qo\'shildi.';
  }

  @override
  String get storePending => 'To\'lov kutilmoqda. O\'tishi bilan qo\'shiladi.';

  @override
  String get storeFailed => 'Xarid amalga oshmadi. Qayta urinib ko\'ring.';

  @override
  String get storeUnavailable =>
      'Hozir xaridlar mavjud emas. Google Play Store o\'rnatilgan va yangilangan ekanini tekshiring.';

  @override
  String get dailyReminder => 'Kunlik eslatma';

  @override
  String get reminderTitle => 'Yangi kunlik jumboq tayyor';

  @override
  String get reminderBody => 'Bugungi jumboq sizni kutmoqda.';

  @override
  String reminderBodyStreak(int count) {
    return '$count kunlik seriyangizni davom ettiring!';
  }

  @override
  String get reminderAskTitle => 'Ertaga eslataylikmi?';

  @override
  String get reminderAskBody =>
      'Keyingi kunlik jumboq tayyor bo\'lganda bildirishnoma yuborishimiz mumkin. Istalgan vaqtda Sozlamalarda o\'chirib qo\'yishingiz mumkin.';

  @override
  String get reminderAskYes => 'Ha, eslating';

  @override
  String get reminderAskNo => 'Hozir emas';

  @override
  String get reminderDenied =>
      'Bu ilova uchun bildirishnomalar o\'chirilgan. Ularga telefon sozlamalarida ruxsat berishingiz mumkin.';

  @override
  String get cloudSaveTitle => 'Bulutda saqlash topildi';

  @override
  String get cloudSaveBody =>
      'Bu Google Play hisobida boshqa yutuqlar saqlangan. Qaysi birini qoldirmoqchisiz? Ikkinchisi almashtiriladi.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Bulut: $level-bosqich · $dust yulduz changi';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Bu telefon: $level-bosqich · $dust yulduz changi';
  }

  @override
  String get cloudSaveUseCloud => 'Bulut';

  @override
  String get cloudSaveUsePhone => 'Bu telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Bulutdagi saqlash yuklandi: $level-bosqich.';
  }

  @override
  String get deleteAccount => 'Hisobimni o\'chirish';

  @override
  String get deleteAccountTitle => 'Hisobingiz o\'chirilsinmi?';

  @override
  String get deleteAccountBody =>
      'Profil nomingiz, seriyangiz, bulutdagi saqlash va reytingdagi qatorlaringiz o\'chiriladi. Bosqichlardagi yutuqlaringiz va yulduz changingiz bu telefonda qoladi. Buni qaytarib bo\'lmaydi.';

  @override
  String get deleteAccountDone => 'Hisobingiz o\'chirildi.';

  @override
  String get delete => 'O\'chirish';

  @override
  String dailyServerError(String code) {
    return 'Serverda nimadir xato ketdi ($code). Birozdan keyin qayta urinib ko\'ring.';
  }
}
