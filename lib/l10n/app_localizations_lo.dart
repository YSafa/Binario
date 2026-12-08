// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lao (`lo`).
class AppLocalizationsLo extends AppLocalizations {
  AppLocalizationsLo([String locale = 'lo']) : super(locale);

  @override
  String get subtitle => 'ປິດສະໜາເຫດຜົນຂອງດາວ ແລະ ດວງເດືອນ';

  @override
  String get play => 'ຫຼິ້ນ';

  @override
  String get continueGame => 'ສືບຕໍ່';

  @override
  String get howToPlay => 'ວິທີຫຼິ້ນ';

  @override
  String get ok => 'ຕົກລົງ';

  @override
  String get back => 'ກັບຄືນ';

  @override
  String level(int n) {
    return 'ດ່ານ $n';
  }

  @override
  String playLevel(int n) {
    return 'ຫຼິ້ນ · ດ່ານ $n';
  }

  @override
  String continueLevel(int n) {
    return 'ສືບຕໍ່ · ດ່ານ $n';
  }

  @override
  String get levels => 'ດ່ານທັງໝົດ';

  @override
  String get levelNotSolved => 'ຍັງບໍ່ທັນແກ້';

  @override
  String get levelNoRecord =>
      'ດ່ານນີ້ຍັງບໍ່ມີສະຖິຕິ. ແກ້ອີກຄັ້ງເພື່ອເບິ່ງສະຖິຕິຢູ່ນີ້.';

  @override
  String get recordTime => 'ເວລາດີທີ່ສຸດ';

  @override
  String get recordMoves => 'ຍ້າຍໜ້ອຍທີ່ສຸດ';

  @override
  String get recordNoHints => 'ບໍ່ໃຊ້ຄຳໃບ້';

  @override
  String get yes => 'ແມ່ນ';

  @override
  String get no => 'ບໍ່';

  @override
  String get cancel => 'ຍົກເລີກ';

  @override
  String get abandonTitle => 'ດ່ານທີ່ຍັງບໍ່ຈົບ';

  @override
  String abandonBody(int unfinished, int next) {
    return 'ດ່ານ $unfinished ຍັງບໍ່ຈົບ. ປະໄວ້ແລ້ວເປີດດ່ານ $next ບໍ? ຄວາມຄືບໜ້າໃນດ່ານທີ່ຍັງບໍ່ຈົບຈະຫາຍໄປ.';
  }

  @override
  String get challenge => 'ທ້າທາຍ ✦';

  @override
  String get challengeBody =>
      'ດ່ານນີ້ຕ້ອງຄິດຫຼາຍຂຶ້ນໜ້ອຍໜຶ່ງ: ອາດຕ້ອງເບິ່ງທັງແຖວ ຫຼື ທັງຖັນພ້ອມກັນ.';

  @override
  String get time => 'ເວລາ';

  @override
  String get moves => 'ການຍ້າຍ';

  @override
  String get levelLabel => 'ດ່ານ';

  @override
  String get hints => 'ຄຳໃບ້';

  @override
  String get winTitle => 'ແກ້ປິດສະໜາສຳເລັດ';

  @override
  String get nextLevel => 'ດ່ານຕໍ່ໄປ';

  @override
  String get mainMenu => 'ເມນູຫຼັກ';

  @override
  String get hint => 'ຄຳໃບ້';

  @override
  String get hintTitle => 'ຄຳໃບ້';

  @override
  String get hintMistakeTitle => 'ມີຈຸດຜິດ';

  @override
  String get applyHint => 'ວາງ';

  @override
  String get clearCell => 'ລຶບ';

  @override
  String get close => 'ປິດ';

  @override
  String get undo => 'ຍ້ອນກັບ';

  @override
  String get restart => 'ເລີ່ມໃໝ່';

  @override
  String get rewind => 'ບໍ່ມີຜິດ';

  @override
  String get dust => 'ຝຸ່ນດາວ';

  @override
  String get token => 'ສິດ';

  @override
  String get free => 'ຟຣີ';

  @override
  String get shop => 'ຮ້ານ';

  @override
  String get shopThemes => 'ທີມ';

  @override
  String get shopStars => 'ດາວ';

  @override
  String get shopMoons => 'ດວງເດືອນ';

  @override
  String get shopColors => 'ສີ';

  @override
  String get helpers => 'ຕົວຊ່ວຍ';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'ຄຳໃບ້',
      'undo': 'ຍ້ອນກັບ',
      'other': 'ບໍ່ມີຜິດ',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint':
          'ສະແດງຂັ້ນຕອນຕໍ່ໄປ ແລະ ເຫດຜົນ; ຖ້າກະດານມີຈຸດຜິດ ຈະສະແດງຈຸດນັ້ນກ່ອນ.',
      'undo': 'ຍ້ອນການຍ້າຍສຸດທ້າຍຂອງທ່ານ.',
      'other': 'ພາກະດານກັບໄປຫາຕອນທີ່ຖືກຕ້ອງທັງໝົດຄັ້ງສຸດທ້າຍ ແລະ ຍ້ອນການຍ້າຍຫຼັງຈາກນັ້ນ.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'ທ່ານມີ: $n';
  }

  @override
  String get all => 'ທັງໝົດ';

  @override
  String get confirmPurchase => 'ການຊື້';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'ຊື້ · $name ×$count · ຝຸ່ນ: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return 'ຊື້ $name ×$count ດ້ວຍຝຸ່ນດາວ $price. ຢືນຢັນບໍ?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'ເພີ່ມແລ້ວ: $name ×$count.';
  }

  @override
  String get colorFor => 'ສີ:';

  @override
  String get forStars => 'ດາວ';

  @override
  String get forMoons => 'ດວງເດືອນ';

  @override
  String get usedOnStars => 'ກັບດາວ';

  @override
  String get usedOnMoons => 'ກັບດວງເດືອນ';

  @override
  String usedOn(String where) {
    return 'ກຳລັງໃຊ້$where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ດວງເດືອນ',
      'other': 'ດາວ',
    });
    return 'ສີນີ້ກຳລັງໃຊ້ກັບ$_temp0. ດາວ ແລະ ດວງເດືອນໃຊ້ສີດຽວກັນບໍ່ໄດ້.';
  }

  @override
  String get inventory => 'ຄັງເຄື່ອງ';

  @override
  String get inUse => 'ກຳລັງໃຊ້';

  @override
  String get owned => 'ຂອງທ່ານ';

  @override
  String get use => 'ໃຊ້';

  @override
  String buyFor(int price) {
    return 'ຊື້ · ຝຸ່ນດາວ: $price';
  }

  @override
  String get bought => 'ຊື້ແລ້ວ ແລະ ກຳລັງໃຊ້.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'ຮູບລັກ: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'ກາງຄືນ',
      'sunset': 'ຕາເວັນຕົກ',
      'ocean': 'ມະຫາສະໝຸດ',
      'forest': 'ປ່າ',
      'lavender': 'ລາເວັນເດີ',
      'aurora': 'ແສງເໜືອ',
      'desert': 'ທະເລຊາຍ',
      'glacier': 'ທາດນ້ຳກ້ອນ',
      'nebula': 'ກາລັກຊີ',
      'coral': 'ແນວປະກາລັງ',
      'midnight': 'ທ່ຽງຄືນ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'ຕາເວັນ',
      'nova': 'ປະກາຍ',
      'polar': 'ດາວເໜືອ',
      'vega': 'ເວກາ',
      'halo': 'ວົງແສງ',
      'aurora': 'ຮຸ່ງອາລຸນ',
      'comet': 'ດາວຫາງ',
      'zenith': 'ຈຸດສູງສຸດ',
      'ember': 'ຖ່ານໄຟ',
      'astra': 'ອັດສະຕຣາ',
      'lyra': 'ພິນ',
      'sirius': 'ຊີຣິອຸດ',
      'dawn': 'ໂມງເຊົ້າ',
      'pulse': 'ຊີບພະຈອນ',
      'prism': 'ປຣິຊຶມ',
      'cosmos': 'ຈັກກະວານ',
      'flare': 'ແປວໄຟ',
      'arctic': 'ນ້ຳຄ້າງແຂງ',
      'lotus': 'ດອກບົວ',
      'ion': 'ໄອອອນ',
      'crown': 'ມົງກຸດ',
      'echo': 'ສຽງສະທ້ອນ',
      'orbit': 'ວົງໂຄຈອນ',
      'radiant': 'ແສງເຈີດຈ້າ',
      'solstice': 'ອາຍັນ',
      'mirage': 'ພາບລວງຕາ',
      'nebula': 'ເນບິວລາ',
      'photon': 'ໂຟຕອນ',
      'celeste': 'ທ້ອງຟ້າ',
      'equinox': 'ວິສຸວັດ',
      'lumen': 'ແສງ',
      'quasar': 'ຄວາຊາ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'ເດືອນເຄິ່ງ',
      'dusk': 'ແລງມືດ',
      'eclipse': 'ຈັນທະຄາດ',
      'tide': 'ນ້ຳຂຶ້ນ',
      'selene': 'ເດືອນເພັງ',
      'noctis': 'ຄວາມມືດ',
      'crescent': 'ຂຸມ',
      'velvet': 'ຜ້າກຳມະຫຍີ່',
      'indigo': 'ສີຟ້າກາງຄືນ',
      'twilight': 'ຕອນແລງ',
      'dream': 'ຄວາມຝັນ',
      'misty': 'ໝອກ',
      'opal': 'ໂອປອນ',
      'bluehour': 'ຊົ່ວໂມງສີຟ້າ',
      'iris': 'ໄອຣິດ',
      'astral': 'ຄືນດາວ',
      'rosemoon': 'ເດືອນກຸຫຼາບ',
      'coral': 'ປະກາລັງ',
      'blush': 'ແກ້ມແດງ',
      'amethyst': 'ແກ້ວສີມ່ວງ',
      'lavender': 'ຫີນອ່ອນ',
      'marine': 'ທະເລ',
      'lagoon': 'ອ່າວ',
      'mint': 'ລົມອ່ອນ',
      'jade': 'ຢົກ',
      'pearl': 'ໄຂ່ມຸກ',
      'frost': 'ນ້ຳໝອກແຂງ',
      'silver': 'ເງິນ',
      'cloud': 'ຝ້າຍ',
      'moonstone': 'ຫີນເດືອນ',
      'horizon': 'ຂອບຟ້າ',
      'aether': 'ອີເທີ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'ຄຳ',
      'cb692f6': 'ມ່ວງ',
      'cfde047': 'ໝາກນາວ',
      'cfbbf24': 'ດອກທານຕະວັນ',
      'cf59e0b': 'ອຳພັນ',
      'cd97706': 'ນ້ຳເຜິ້ງ',
      'cfdba74': 'ພີດ',
      'cfb923c': 'ໝາກກ້ຽງ',
      'cf97316': 'ສົ້ມ',
      'cff8a5b': 'ແຊລມອນ',
      'cfb7185': 'ກຸຫຼາບ',
      'cfda4af': 'ບົວອ່ອນ',
      'cf472b6': 'ບົວ',
      'cf0abfc': 'ກ້ວຍໄມ້',
      'ce879f9': 'ບານເຢັນ',
      'cd8b4fe': 'ໄລແລັກ',
      'cc084fc': 'ແກ້ວມ່ວງ',
      'ca78bfa': 'ມ່ວງອ່ອນ',
      'c8b5cf6': 'ໝາກອະງຸ່ນ',
      'ca5b4fc': 'ເມກ',
      'c818cf8': 'ດອກພວງຄາມ',
      'c7c83fd': 'ໄອຣິດ',
      'c6366f1': 'ຄາມ',
      'c93c5fd': 'ຟ້ານ້ຳກ້ອນ',
      'c60a5fa': 'ຟ້າ',
      'c38bdf8': 'ສີທະເລ',
      'c0ea5e9': 'ໄພລິນ',
      'c67e8f9': 'ອະຄວາມາຣີນ',
      'c22d3ee': 'ເທີຄວອຍ',
      'c5eead4': 'ຂຽວນ້ຳ',
      'c2dd4bf': 'ໜອງນ້ຳ',
      'c14b8a6': 'ຂຽວຟ້າ',
      'c6ee7b7': 'ມິ້ນ',
      'c86efac': 'ຍອດອ່ອນ',
      'ca3e635': 'ໝາກນາວຂຽວ',
      'cbef264': 'ພິດສະຕາຊິໂອ',
      'cd9f99d': 'ຂຽວຊາ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => 'ຝຸ່ນດາວ 2 ເທົ່າ · ເບິ່ງໂຄສະນາ';

  @override
  String dustAdOffer(int dust) {
    return 'ເບິ່ງໂຄສະນາ +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'ທ່ານໄດ້ຮັບຝຸ່ນດາວ: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'ລາງວັນເພີ່ມເປັນ 2 ເທົ່າ: ຝຸ່ນດາວ +$dust.';
  }

  @override
  String get adUnavailable =>
      'ບໍ່ສາມາດໂຫຼດໂຄສະນາໄດ້ໃນຕອນນີ້. ລອງໃໝ່ອີກຈັກໜ່ອຍ.';

  @override
  String get privacyOptions => 'ຕົວເລືອກຄວາມເປັນສ່ວນຕົວ';

  @override
  String get notEnoughDust => 'ຝຸ່ນດາວບໍ່ພໍ. ແກ້ດ່ານເພື່ອຮັບເພີ່ມ.';

  @override
  String get noMistakes => 'ບໍ່ມີຈຸດຜິດ, ກະດານຂອງທ່ານມາຖືກທາງແລ້ວ.';

  @override
  String get alreadyChecked => 'ທ່ານກວດກະດານນີ້ແລ້ວ. ກະລຸນາຍ້າຍໃໝ່ກ່ອນ.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'ຝຸ່ນດາວ: $dust · ຄຳໃບ້: $hintTokens · ຍ້ອນກັບ: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'ຄຳໃບ້ +$hints, ຍ້ອນກັບ +$undos';
  }

  @override
  String get settings => 'ການຕັ້ງຄ່າ';

  @override
  String get sfxVolume => 'ສຽງເອັບເຟັກ';

  @override
  String get darkTheme => 'ທີມມືດ';

  @override
  String get vibration => 'ການສັ່ນ';

  @override
  String get language => 'ພາສາ';

  @override
  String get languageSoon => 'ໄວໆນີ້';

  @override
  String get backToMenu => 'ກັບໄປເມນູຫຼັກ';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · ເວີຊັນ $version';
  }

  @override
  String get tutorial => 'ບົດແນະນຳ';

  @override
  String get openTutorial => 'ເປີດບົດແນະນຳ';

  @override
  String get skip => 'ຂ້າມ';

  @override
  String get start => 'ເລີ່ມ';

  @override
  String get tutorialWrong => 'ຍັງບໍ່ແມ່ນ, ແຕະອີກຄັ້ງ.';

  @override
  String get tutorialWell => 'ເກັ່ງຫຼາຍ!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ແຕະເພື່ອວາງ',
      'pair': 'ຕິດກັນບໍ່ເກີນສອງ',
      'lineFull': 'ດາວເຄິ່ງໜຶ່ງ ເດືອນເຄິ່ງໜຶ່ງ',
      'constraint': 'ເຄື່ອງໝາຍ = ແລະ ×',
      'other': 'ທ່ານພ້ອມແລ້ວ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ແຕະຊ່ອງແຕ່ລະຄັ້ງຈະປ່ຽນ: ວ່າງ → ດາວ → ດວງເດືອນ. ວາງດາວໃນຊ່ອງທີ່ເຫຼື້ອມແສງ.',
      'pair': 'ໃນແຖວ ຫຼື ຖັນ ຫ້າມມີສັນຍາລັກດຽວກັນສາມອັນຕິດກັນ. ຖ້າຕິດຂັດ ຄຳໃບ້ຈະຊ່ວຍ: ກົດປຸ່ມຄຳໃບ້ຂ້າງລຸ່ມ.',
      'lineFull': 'ທຸກແຖວ ແລະ ຖັນມີດາວ 3 ແລະ ດວງເດືອນ 3. ແຖວນີ້ມີດວງເດືອນທີສີ່ວາງຜິດໄວ້. ຍ້ອນກັບຈະຍ້ອນການຍ້າຍສຸດທ້າຍ: ກົດປຸ່ມຍ້ອນກັບ.',
      'constraint': 'ຊ່ອງທີ່ເຊື່ອມດ້ວຍ = ເໝືອນກັນ, ຊ່ອງທີ່ເຊື່ອມດ້ວຍ × ຕ່າງກັນ. ການຍ້າຍສອງຄັ້ງສຸດທ້າຍຂອງທ່ານມີຈຸດຜິດ. ບໍ່ມີຜິດຈະພາກະດານກັບໄປຕອນທີ່ຖືກຕ້ອງທັງໝົດຄັ້ງສຸດທ້າຍ: ກົດປຸ່ມບໍ່ມີຜິດ.',
      'other': 'ທຸກປິດສະໜາແກ້ໄດ້ດ້ວຍເຫດຜົນເທົ່ານັ້ນ ບໍ່ຕ້ອງເດົາ. ຄຳໃບ້, ຍ້ອນກັບ ແລະ ບໍ່ມີຜິດຢູ່ກັບທ່ານທຸກດ່ານ. ຂໍໃຫ້ມ່ວນ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'ຄຳໃບ້ສະແດງຂັ້ນຕອນຕໍ່ໄປ ແລະ ເຫດຜົນ: ດວງເດືອນທີສາມວາງຂ້າງດວງເດືອນສອງດວງທີ່ໝາຍໄວ້ບໍ່ໄດ້. ວາງດາວໃນຊ່ອງທີ່ເຫຼື້ອມແສງ.',
      'lineFull':
          'ຍ້ອນດວງເດືອນແລ້ວ. ແຖວນີ້ມີດວງເດືອນ 3 ແລ້ວ; ຊ່ອງສຸດທ້າຍຄວນເປັນຫຍັງ?',
      'constraint': 'ຍ້ອນການຍ້າຍທີ່ຜິດແລ້ວ. ຊ່ອງຂ້າງໆເປັນດວງເດືອນ ແລະ ມີ = ຢູ່ລະຫວ່າງ; ຊ່ອງທີ່ເຫຼື້ອມແສງຄວນເປັນຫຍັງ?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'ຕົວຊ່ວຍ ແລະ ລາງວັນ';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'ທຸກດ່ານມີຟຣີ: ຄຳໃບ້ $hints, ຍ້ອນກັບ $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'ທຸກ $every ດ່ານ ການແກ້ຄັ້ງທຳອິດຈະໄດ້ຄຳໃບ້ +$hints ແລະ ຍ້ອນກັບ +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'ເມື່ອສິດຟຣີ ແລະ ສິດສະສົມໝົດ ຕົວຊ່ວຍຈະໃຊ້ຝຸ່ນດາວ: ຄຳໃບ້ $hint, ຍ້ອນກັບ $undo, ບໍ່ມີຜິດ $rewind. ທ່ານຍັງຊື້ລ່ວງໜ້າໄດ້ໃນແຖບຕົວຊ່ວຍຂອງຮ້ານ.';
  }

  @override
  String get helperRuleCheck =>
      'ບໍ່ມີຜິດຈະບໍ່ກວດກະດານເກົ່າຊ້ຳ; ຍ້າຍໃໝ່ກ່ອນໃຊ້ອີກຄັ້ງ.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'ແກ້ດ່ານໃໝ່ຄັ້ງທຳອິດໄດ້ຝຸ່ນດາວ: $reward, ຖ້າບໍ່ໃຊ້ຄຳໃບ້ໄດ້ເພີ່ມອີກ +$bonus. ດ່ານທ້າທາຍໃຫ້ລາງວັນ $multiplier ເທົ່າ.';
  }

  @override
  String get statsTitle => 'ສະຖິຕິ';

  @override
  String get statSolved => 'ແກ້ແລ້ວ';

  @override
  String get statBest => 'ເວລາດີທີ່ສຸດ';

  @override
  String get statAverage => 'ສະເລ່ຍ';

  @override
  String get statNoHints => 'ແກ້ໂດຍບໍ່ໃຊ້ຄຳໃບ້';

  @override
  String get statLevel => 'ດ່ານປັດຈຸບັນ';

  @override
  String get statTotal => 'ເວລາລວມ';

  @override
  String get statHintsUsed => 'ຄຳໃບ້ທີ່ໃຊ້';

  @override
  String get statFewestMoves => 'ຍ້າຍໜ້ອຍທີ່ສຸດ';

  @override
  String get statAverageMoves => 'ການຍ້າຍສະເລ່ຍ';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (ດ່ານ $level)';
  }

  @override
  String get newRecord => 'ສະຖິຕິໃໝ່!';

  @override
  String get record => 'ສະຖິຕິ';

  @override
  String get statsEmpty =>
      'ຍັງບໍ່ມີດ່ານທີ່ແກ້ແລ້ວ. ສະຖິຕິຈະສະແດງຢູ່ນີ້ຫຼັງຈາກດ່ານທຳອິດ.';

  @override
  String get rule1 =>
      'ວາງດາວ ຫຼື ດວງເດືອນໃນທຸກຊ່ອງ. ແຕະແຕ່ລະຄັ້ງຈະປ່ຽນ: ວ່າງ → ດາວ → ດວງເດືອນ → ວ່າງ.';

  @override
  String get rule2 => 'ໃນແຖວ ຫຼື ຖັນ ສັນຍາລັກດຽວກັນຕິດກັນໄດ້ບໍ່ເກີນສອງອັນ.';

  @override
  String get rule3 => 'ທຸກແຖວ ແລະ ຖັນມີດາວ 3 ແລະ ດວງເດືອນ 3.';

  @override
  String get rule4 =>
      'ຊ່ອງທີ່ເຊື່ອມດ້ວຍ = ຕ້ອງເໝືອນກັນ, ຊ່ອງທີ່ເຊື່ອມດ້ວຍ × ຕ້ອງຕ່າງກັນ.';

  @override
  String get rule5 =>
      'ທຸກປິດສະໜາແກ້ໄດ້ດ້ວຍເຫດຜົນເທົ່ານັ້ນ ບໍ່ຕ້ອງເດົາ. ຖ້າຕິດຂັດ ຄຳໃບ້ຈະບອກຂັ້ນຕອນຕໍ່ໄປ ແລະ ເຫດຜົນ.';

  @override
  String get hintThreeInARow =>
      'ສັນຍາລັກດຽວກັນສາມອັນຕິດກັນບໍ່ໄດ້. ປ່ຽນຊ່ອງທີ່ໝາຍໄວ້ຈັກຊ່ອງ.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': 'ແຖວ', 'other': 'ຖັນ'});
    return 'ທຸກແຖວ ແລະ ຖັນຕ້ອງມີດາວ 3 ແລະ ດວງເດືອນ 3. $_temp0ທີ່ໝາຍໄວ້ມີສັນຍາລັກນີ້ຫຼາຍເກີນໄປ.';
  }

  @override
  String get hintSameBroken => 'ຊ່ອງທີ່ເຊື່ອມດ້ວຍ = ຕ້ອງມີສັນຍາລັກດຽວກັນ.';

  @override
  String get hintDifferentBroken =>
      'ຊ່ອງທີ່ເຊື່ອມດ້ວຍ × ຕ້ອງມີສັນຍາລັກຕ່າງກັນ.';

  @override
  String get hintWrongCell =>
      'ຊ່ອງທີ່ໝາຍໄວ້ຜິດ. ຕອນນີ້ຍັງບໍ່ຜິດກົດໃດ ແຕ່ສັນຍາລັກນີ້ເຮັດໃຫ້ແກ້ປິດສະໜາບໍ່ໄດ້. ລຶບຊ່ອງນັ້ນ.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    return 'ຊ່ອງທີ່ໝາຍໄວ້ຕ້ອງເປັນ$_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    return 'ມີ$_temp0ສອງອັນຕິດກັນ. ສາມອັນຕິດກັນບໍ່ໄດ້ ຊ່ອງທີ່ໝາຍໄວ້ຈຶ່ງຕ້ອງເປັນ$_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    return 'ລະຫວ່າງ$_temp0ສອງອັນມີຊ່ອງວ່າງດຽວ. ຖ້າວາງ$_temp1ຢູ່ນັ້ນຈະຕິດກັນສາມອັນ ຊ່ອງທີ່ໝາຍໄວ້ຈຶ່ງຕ້ອງເປັນ$_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    return 'ເຄື່ອງໝາຍ = ໝາຍຄວາມວ່າສອງຊ່ອງເໝືອນກັນ. ຊ່ອງຂ້າງໆເປັນ$_temp0 ຊ່ອງທີ່ໝາຍໄວ້ຈຶ່ງຕ້ອງເປັນ$_temp1ຄືກັນ.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    return 'ເຄື່ອງໝາຍ × ໝາຍຄວາມວ່າສອງຊ່ອງຕ່າງກັນ. ຊ່ອງຂ້າງໆເປັນ$_temp0 ຊ່ອງທີ່ໝາຍໄວ້ຈຶ່ງຕ້ອງເປັນ$_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': 'ແຖວ', 'other': 'ຖັນ'});
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    return '$_temp0ນີ້ມີ$_temp1 3 ແລ້ວ. ຊ່ອງທີ່ເຫຼືອຕ້ອງເປັນ$_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': 'ແຖວ', 'other': 'ຖັນ'});
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ດາວ',
      'other': 'ດວງເດືອນ',
    });
    String _temp2 = intl.Intl.selectLogic(line, {'row': 'ແຖວ', 'other': 'ຖັນ'});
    return 'ທຸກວິທີເຕີມ$_temp0ນີ້ຕາມກົດ ຊ່ອງທີ່ໝາຍໄວ້ຈະເປັນ$_temp1. ລອງຄິດເຖິງຊ່ອງວ່າງ ແລະ ເຄື່ອງໝາຍໃນ$_temp2ນັ້ນພ້ອມກັນ.';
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
