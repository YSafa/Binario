// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get subtitle => 'ปริศนาตรรกะของดาวและดวงจันทร์';

  @override
  String get play => 'เล่น';

  @override
  String get continueGame => 'เล่นต่อ';

  @override
  String get howToPlay => 'วิธีเล่น';

  @override
  String get ok => 'ตกลง';

  @override
  String get back => 'กลับ';

  @override
  String level(int n) {
    return 'ด่าน $n';
  }

  @override
  String playLevel(int n) {
    return 'เล่น · ด่าน $n';
  }

  @override
  String continueLevel(int n) {
    return 'เล่นต่อ · ด่าน $n';
  }

  @override
  String get levels => 'ด่านทั้งหมด';

  @override
  String get levelNotSolved => 'ยังไม่ผ่าน';

  @override
  String get levelNoRecord =>
      'ด่านนี้ยังไม่มีสถิติ แก้อีกครั้งเพื่อดูสถิติที่นี่';

  @override
  String get recordTime => 'เวลาดีที่สุด';

  @override
  String get recordMoves => 'จำนวนครั้งน้อยที่สุด';

  @override
  String get recordNoHints => 'ไม่ใช้คำใบ้';

  @override
  String get yes => 'ใช่';

  @override
  String get no => 'ไม่';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get abandonTitle => 'ด่านที่ยังเล่นไม่จบ';

  @override
  String abandonBody(int unfinished, int next) {
    return 'ด่าน $unfinished ยังเล่นไม่จบ ต้องการทิ้งไว้แล้วเปิดด่าน $next หรือไม่ ความคืบหน้าในด่านที่ยังไม่จบจะหายไป';
  }

  @override
  String get challenge => 'ท้าทาย ✦';

  @override
  String get challengeBody =>
      'ด่านนี้ต้องคิดมากขึ้นอีกนิด คุณอาจต้องมองทั้งแถวหรือทั้งคอลัมน์พร้อมกัน';

  @override
  String get time => 'เวลา';

  @override
  String get moves => 'จำนวนครั้ง';

  @override
  String get levelLabel => 'ด่าน';

  @override
  String get hints => 'คำใบ้';

  @override
  String get winTitle => 'แก้ปริศนาสำเร็จ';

  @override
  String get nextLevel => 'ด่านถัดไป';

  @override
  String get mainMenu => 'เมนูหลัก';

  @override
  String get hint => 'คำใบ้';

  @override
  String get hintTitle => 'คำใบ้';

  @override
  String get hintMistakeTitle => 'มีจุดผิด';

  @override
  String get applyHint => 'วาง';

  @override
  String get clearCell => 'ล้าง';

  @override
  String get close => 'ปิด';

  @override
  String get undo => 'ย้อนกลับ';

  @override
  String get restart => 'เริ่มใหม่';

  @override
  String get rewind => 'ไร้ที่ผิด';

  @override
  String get dust => 'ละอองดาว';

  @override
  String get token => 'สิทธิ์';

  @override
  String get free => 'ฟรี';

  @override
  String get shop => 'ร้านค้า';

  @override
  String get shopThemes => 'ธีม';

  @override
  String get shopStars => 'ดาว';

  @override
  String get shopMoons => 'ดวงจันทร์';

  @override
  String get shopColors => 'สี';

  @override
  String get helpers => 'ตัวช่วย';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'คำใบ้',
      'undo': 'ย้อนกลับ',
      'other': 'ไร้ที่ผิด',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'แสดงขั้นตอนถัดไปและเหตุผล หากกระดานมีจุดผิดจะแสดงจุดนั้นก่อน',
      'undo': 'ย้อนการเดินครั้งล่าสุดของคุณ',
      'other': 'พากระดานกลับไปยังตอนที่ถูกต้องทั้งหมดครั้งล่าสุด และย้อนการเดินหลังจากนั้น',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'มี: $n';
  }

  @override
  String get all => 'ทั้งหมด';

  @override
  String get confirmPurchase => 'การซื้อ';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'ซื้อ · $name ×$count · ละอองดาว $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return 'ซื้อ $name ×$count ด้วยละอองดาว $price ยืนยันหรือไม่';
  }

  @override
  String helpersBought(int count, String name) {
    return 'เพิ่ม $name ×$count แล้ว';
  }

  @override
  String get colorFor => 'สี:';

  @override
  String get forStars => 'ดาว';

  @override
  String get forMoons => 'ดวงจันทร์';

  @override
  String get usedOnStars => 'กับดาว';

  @override
  String get usedOnMoons => 'กับดวงจันทร์';

  @override
  String usedOn(String where) {
    return 'ใช้อยู่$where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ดวงจันทร์',
      'other': 'ดาว',
    });
    return 'สีนี้ใช้อยู่กับ$_temp0 ดาวและดวงจันทร์ใช้สีเดียวกันไม่ได้';
  }

  @override
  String get inventory => 'คลังของ';

  @override
  String get inUse => 'ใช้อยู่';

  @override
  String get owned => 'มีแล้ว';

  @override
  String get use => 'ใช้';

  @override
  String buyFor(int price) {
    return 'ซื้อ · ละอองดาว $price';
  }

  @override
  String get bought => 'ซื้อและใช้งานแล้ว';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'รูปลักษณ์: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'ราตรี',
      'sunset': 'พระอาทิตย์ตก',
      'ocean': 'มหาสมุทร',
      'forest': 'ป่า',
      'lavender': 'ลาเวนเดอร์',
      'aurora': 'แสงเหนือ',
      'desert': 'ทะเลทราย',
      'glacier': 'ธารน้ำแข็ง',
      'nebula': 'กาแล็กซี',
      'coral': 'แนวปะการัง',
      'midnight': 'เที่ยงคืน',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'ดวงอาทิตย์',
      'nova': 'ประกาย',
      'polar': 'ดาวเหนือ',
      'vega': 'เวกา',
      'halo': 'รัศมี',
      'aurora': 'รุ่งอรุณ',
      'comet': 'ดาวหาง',
      'zenith': 'จุดเหนือศีรษะ',
      'ember': 'ถ่านไฟ',
      'astra': 'แอสตรา',
      'lyra': 'พิณ',
      'sirius': 'ซิริอุส',
      'dawn': 'ฟ้าสาง',
      'pulse': 'ชีพจร',
      'prism': 'ปริซึม',
      'cosmos': 'จักรวาล',
      'flare': 'เปลวไฟ',
      'arctic': 'น้ำค้างแข็ง',
      'lotus': 'ดอกบัว',
      'ion': 'ไอออน',
      'crown': 'มงกุฎ',
      'echo': 'เสียงสะท้อน',
      'orbit': 'วงโคจร',
      'radiant': 'เจิดจ้า',
      'solstice': 'อายัน',
      'mirage': 'ภาพลวงตา',
      'nebula': 'เนบิวลา',
      'photon': 'โฟตอน',
      'celeste': 'ท้องฟ้า',
      'equinox': 'วิษุวัต',
      'lumen': 'แสง',
      'quasar': 'ควอซาร์',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'จันทร์เสี้ยว',
      'dusk': 'โพล้เพล้',
      'eclipse': 'จันทรุปราคา',
      'tide': 'น้ำขึ้น',
      'selene': 'จันทร์เต็มดวง',
      'noctis': 'ความมืด',
      'crescent': 'หลุมอุกกาบาต',
      'velvet': 'กำมะหยี่',
      'indigo': 'น้ำเงินยามค่ำ',
      'twilight': 'ยามเย็น',
      'dream': 'ความฝัน',
      'misty': 'หมอก',
      'opal': 'โอปอล',
      'bluehour': 'ชั่วโมงสีน้ำเงิน',
      'iris': 'ไอริส',
      'astral': 'คืนดาว',
      'rosemoon': 'จันทร์กุหลาบ',
      'coral': 'ปะการัง',
      'blush': 'แก้มแดง',
      'amethyst': 'อเมทิสต์',
      'lavender': 'หินอ่อน',
      'marine': 'ทะเล',
      'lagoon': 'อ่าวเล็ก',
      'mint': 'สายลม',
      'jade': 'หยก',
      'pearl': 'ไข่มุก',
      'frost': 'เกล็ดน้ำแข็ง',
      'silver': 'เงิน',
      'cloud': 'ปุยฝ้าย',
      'moonstone': 'มูนสโตน',
      'horizon': 'ขอบฟ้า',
      'aether': 'อีเธอร์',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'ทอง',
      'cb692f6': 'ม่วง',
      'cfde047': 'มะนาว',
      'cfbbf24': 'ทานตะวัน',
      'cf59e0b': 'อำพัน',
      'cd97706': 'น้ำผึ้ง',
      'cfdba74': 'พีช',
      'cfb923c': 'ส้มเขียวหวาน',
      'cf97316': 'ส้ม',
      'cff8a5b': 'แซลมอน',
      'cfb7185': 'กุหลาบ',
      'cfda4af': 'ชมพูอ่อน',
      'cf472b6': 'ชมพู',
      'cf0abfc': 'กล้วยไม้',
      'ce879f9': 'บานเย็น',
      'cd8b4fe': 'ไลแลค',
      'cc084fc': 'อเมทิสต์',
      'ca78bfa': 'ม่วงไวโอเล็ต',
      'c8b5cf6': 'องุ่น',
      'ca5b4fc': 'เมฆ',
      'c818cf8': 'พวงคราม',
      'c7c83fd': 'ไอริส',
      'c6366f1': 'คราม',
      'c93c5fd': 'ฟ้าน้ำแข็ง',
      'c60a5fa': 'ฟ้า',
      'c38bdf8': 'ทะเล',
      'c0ea5e9': 'ไพลิน',
      'c67e8f9': 'อความารีน',
      'c22d3ee': 'เทอร์ควอยซ์',
      'c5eead4': 'เขียวน้ำทะเล',
      'c2dd4bf': 'ลากูน',
      'c14b8a6': 'เขียวหัวเป็ด',
      'c6ee7b7': 'มินต์',
      'c86efac': 'ยอดอ่อน',
      'ca3e635': 'มะนาวเขียว',
      'cbef264': 'พิสตาชิโอ',
      'cd9f99d': 'ชาเขียว',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => 'ละอองดาว 2 เท่า · ดูโฆษณา';

  @override
  String dustAdOffer(int dust) {
    return 'ดูโฆษณา +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'ได้รับละอองดาว +$dust';
  }

  @override
  String rewardDoubled(int dust) {
    return 'รางวัลเพิ่มเป็น 2 เท่า: ละอองดาว +$dust';
  }

  @override
  String get adUnavailable =>
      'ไม่สามารถโหลดโฆษณาได้ในตอนนี้ ลองอีกครั้งในอีกสักครู่';

  @override
  String get privacyOptions => 'ตัวเลือกความเป็นส่วนตัว';

  @override
  String get notEnoughDust => 'ละอองดาวไม่พอ แก้ปริศนาด่านต่างๆ เพื่อรับเพิ่ม';

  @override
  String get noMistakes => 'ไม่มีจุดผิด กระดานของคุณมาถูกทางแล้ว';

  @override
  String get alreadyChecked => 'คุณตรวจกระดานนี้แล้ว ลองเดินใหม่ก่อน';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'ละอองดาว $dust · คำใบ้: $hintTokens · ย้อนกลับ: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'คำใบ้ +$hints, ย้อนกลับ +$undos';
  }

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get sfxVolume => 'เสียงเอฟเฟกต์';

  @override
  String get darkTheme => 'ธีมมืด';

  @override
  String get vibration => 'การสั่น';

  @override
  String get language => 'ภาษา';

  @override
  String get languageSoon => 'เร็วๆ นี้';

  @override
  String get backToMenu => 'กลับไปเมนูหลัก';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · เวอร์ชัน $version';
  }

  @override
  String get tutorial => 'บทแนะนำ';

  @override
  String get openTutorial => 'เปิดบทแนะนำ';

  @override
  String get skip => 'ข้าม';

  @override
  String get start => 'เริ่ม';

  @override
  String get tutorialWrong => 'ยังไม่ใช่ แตะอีกครั้ง';

  @override
  String get tutorialWell => 'เยี่ยมมาก!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'แตะเพื่อวาง',
      'pair': 'ติดกันได้ไม่เกินสอง',
      'lineFull': 'ดาวครึ่งหนึ่ง จันทร์ครึ่งหนึ่ง',
      'constraint': 'เครื่องหมาย = และ ×',
      'other': 'พร้อมแล้ว!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'แตะช่องแต่ละครั้งจะเปลี่ยนไป: ว่าง → ดาว → ดวงจันทร์ วางดาวในช่องที่เรืองแสง',
      'pair': 'ในแถวหรือคอลัมน์ ห้ามมีสัญลักษณ์เหมือนกันสามตัวติดกัน ถ้าติดขัด คำใบ้ช่วยได้: กดปุ่มคำใบ้ด้านล่าง',
      'lineFull': 'ทุกแถวและคอลัมน์มีดาว 3 ดวงและดวงจันทร์ 3 ดวง แถวนี้มีดวงจันทร์ดวงที่สี่วางผิดไว้ ย้อนกลับจะย้อนการเดินครั้งล่าสุด: กดปุ่มย้อนกลับ',
      'constraint': 'ช่องที่เชื่อมด้วย = เหมือนกัน ช่องที่เชื่อมด้วย × ต่างกัน การเดินสองครั้งล่าสุดของคุณมีจุดผิด ไร้ที่ผิดจะพากระดานกลับไปตอนที่ถูกต้องทั้งหมดครั้งล่าสุด: กดปุ่มไร้ที่ผิด',
      'other': 'ทุกปริศนาแก้ได้ด้วยตรรกะเท่านั้น ไม่ต้องเดา คำใบ้ ย้อนกลับ และไร้ที่ผิดอยู่กับคุณทุกด่าน ขอให้สนุก!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'คำใบ้แสดงขั้นตอนถัดไปและเหตุผล: ข้างดวงจันทร์สองดวงที่ทำเครื่องหมายไว้วางดวงจันทร์ดวงที่สามไม่ได้ วางดาวในช่องที่เรืองแสง',
      'lineFull': 'ย้อนดวงจันทร์แล้ว แถวนี้มีดวงจันทร์ 3 ดวงแล้ว ช่องสุดท้ายควรเป็นอะไร',
      'constraint': 'ย้อนการเดินที่ผิดแล้ว ช่องข้างๆ เป็นดวงจันทร์และมี = อยู่ระหว่างกัน ช่องที่เรืองแสงควรเป็นอะไร',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'ตัวช่วยและรางวัล';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'ทุกด่านมีฟรี: คำใบ้ $hints ครั้ง ย้อนกลับ $undos ครั้ง';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'ทุก $every ด่าน การผ่านครั้งแรกจะได้คำใบ้ +$hints และย้อนกลับ +$undos';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'เมื่อสิทธิ์ฟรีและสิทธิ์สะสมหมด ตัวช่วยจะใช้ละอองดาว: คำใบ้ $hint ย้อนกลับ $undo ไร้ที่ผิด $rewind คุณยังซื้อล่วงหน้าได้ในแท็บตัวช่วยของร้านค้า';
  }

  @override
  String get helperRuleCheck =>
      'ไร้ที่ผิดจะไม่ตรวจกระดานเดิมซ้ำ เดินใหม่ก่อนใช้อีกครั้ง';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'ผ่านด่านใหม่ครั้งแรกได้ละอองดาว $reward ถ้าไม่ใช้คำใบ้ได้เพิ่มอีก +$bonus ด่านท้าทายให้รางวัล $multiplier เท่า';
  }

  @override
  String get statsTitle => 'สถิติ';

  @override
  String get statSolved => 'ผ่านแล้ว';

  @override
  String get statBest => 'เวลาดีที่สุด';

  @override
  String get statAverage => 'เฉลี่ย';

  @override
  String get statNoHints => 'ผ่านโดยไม่ใช้คำใบ้';

  @override
  String get statLevel => 'ด่านปัจจุบัน';

  @override
  String get statTotal => 'เวลารวม';

  @override
  String get statHintsUsed => 'คำใบ้ที่ใช้';

  @override
  String get statFewestMoves => 'จำนวนครั้งน้อยที่สุด';

  @override
  String get statAverageMoves => 'จำนวนครั้งเฉลี่ย';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (ด่าน $level)';
  }

  @override
  String get newRecord => 'สถิติใหม่!';

  @override
  String get record => 'สถิติ';

  @override
  String get statsEmpty =>
      'ยังไม่มีด่านที่ผ่าน สถิติจะแสดงที่นี่หลังจากผ่านด่านแรก';

  @override
  String get rule1 =>
      'วางดาวหรือดวงจันทร์ในทุกช่อง แตะแต่ละครั้งจะเปลี่ยน: ว่าง → ดาว → ดวงจันทร์ → ว่าง';

  @override
  String get rule2 =>
      'ในแถวหรือคอลัมน์ สัญลักษณ์เหมือนกันติดกันได้ไม่เกินสองตัว';

  @override
  String get rule3 => 'ทุกแถวและคอลัมน์มีดาว 3 ดวงและดวงจันทร์ 3 ดวง';

  @override
  String get rule4 =>
      'ช่องที่เชื่อมด้วย = ต้องเหมือนกัน ช่องที่เชื่อมด้วย × ต้องต่างกัน';

  @override
  String get rule5 =>
      'ทุกปริศนาแก้ได้ด้วยตรรกะเท่านั้น ไม่ต้องเดา ถ้าติดขัด คำใบ้จะบอกขั้นตอนถัดไปและเหตุผล';

  @override
  String get hintThreeInARow =>
      'สัญลักษณ์เหมือนกันสามตัวติดกันไม่ได้ เปลี่ยนช่องที่ทำเครื่องหมายไว้สักช่อง';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'แถว',
      'other': 'คอลัมน์',
    });
    return 'ทุกแถวและคอลัมน์ต้องมีดาว 3 ดวงและดวงจันทร์ 3 ดวง $_temp0ที่ทำเครื่องหมายมีสัญลักษณ์นี้มากเกินไป';
  }

  @override
  String get hintSameBroken => 'ช่องที่เชื่อมด้วย = ต้องมีสัญลักษณ์เดียวกัน';

  @override
  String get hintDifferentBroken =>
      'ช่องที่เชื่อมด้วย × ต้องมีสัญลักษณ์ต่างกัน';

  @override
  String get hintWrongCell =>
      'ช่องที่ทำเครื่องหมายไว้ผิด ตอนนี้ยังไม่ผิดกฎข้อใด แต่สัญลักษณ์นี้ทำให้แก้ปริศนาไม่ได้ ล้างช่องนั้น';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    return 'ช่องที่ทำเครื่องหมายต้องเป็น$_temp0';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    return 'มี$_temp0สองดวงติดกัน สามดวงติดกันไม่ได้ ช่องที่ทำเครื่องหมายจึงต้องเป็น$_temp1';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    return 'ระหว่าง$_temp0สองดวงมีช่องว่างเพียงช่องเดียว ถ้าวาง$_temp1ตรงนั้นจะติดกันสามดวง ช่องที่ทำเครื่องหมายจึงต้องเป็น$_temp2';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    return 'เครื่องหมาย = หมายความว่าสองช่องเหมือนกัน ช่องข้างๆ เป็น$_temp0 ช่องที่ทำเครื่องหมายจึงต้องเป็น$_temp1ด้วย';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    return 'เครื่องหมาย × หมายความว่าสองช่องต่างกัน ช่องข้างๆ เป็น$_temp0 ช่องที่ทำเครื่องหมายจึงต้องเป็น$_temp1';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'แถว',
      'other': 'คอลัมน์',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    return '$_temp0นี้มี$_temp1 3 ดวงแล้ว ช่องที่เหลือต้องเป็น$_temp2';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'แถว',
      'other': 'คอลัมน์',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ดาว',
      'other': 'ดวงจันทร์',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'แถว',
      'other': 'คอลัมน์',
    });
    return 'ทุกวิธีที่เติม$_temp0นี้ตามกฎ ช่องที่ทำเครื่องหมายจะเป็น$_temp1 ลองคิดถึงช่องว่างและเครื่องหมายใน$_temp2นั้นไปพร้อมกัน';
  }

  @override
  String get daily => 'ปริศนาประจำวัน';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'ปริศนาประจำวัน · $difficulty';
  }

  @override
  String get continueDaily => 'เล่นปริศนาประจำวันต่อ';

  @override
  String todaysRanking(int rank) {
    return 'อันดับวันนี้ · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'ปริศนาใหม่ในอีก $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ชม. $minutes นาที';
  }

  @override
  String get difficultyEasy => 'ง่าย';

  @override
  String get difficultyMedium => 'ปานกลาง';

  @override
  String get difficultyHard => 'ยาก';

  @override
  String get dailyLabel => 'ประจำวัน';

  @override
  String get dailyStartBody =>
      'นับเฉพาะการเล่นครั้งแรกเท่านั้น นาฬิกาจะหยุดเมื่อคุณออกจากปริศนา';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'ตัวช่วยในปริศนานี้: คำใบ้ ×$hints, ย้อนกลับ ×$undos ไม่มีไร้ที่ผิด';
  }

  @override
  String get dailyStart => 'เริ่ม';

  @override
  String get dailyOfflineTitle => 'ไม่มีอินเทอร์เน็ต';

  @override
  String get dailyOfflineBody =>
      'ปริศนาประจำวันต้องใช้อินเทอร์เน็ต ลองอีกครั้งเมื่อคุณออนไลน์';

  @override
  String get dailyNotReady =>
      'ปริศนาของวันนี้ยังไม่พร้อม ลองอีกครั้งในอีกสักครู่';

  @override
  String get dailyClosed =>
      'ปริศนาของวันนั้นปิดแล้ว ปริศนาถัดไปเริ่มเวลา 00:00 UTC';

  @override
  String get dailyFailed => 'เกิดข้อผิดพลาด ลองอีกครั้งในอีกสักครู่';

  @override
  String get dailyHelperUsedUp => 'ตัวช่วยนี้ใช้หมดแล้วสำหรับปริศนาวันนี้';

  @override
  String get profileNameTitle => 'ชื่อโปรไฟล์';

  @override
  String profileNameBody(int min, int max) {
    return 'ผู้เล่นคนอื่นจะเห็นชื่อนี้ในกระดานอันดับ ใช้ตัวอักษรหรือตัวเลข $min–$max ตัว เว้นวรรคระหว่างคำได้ครั้งละหนึ่งช่อง';
  }

  @override
  String get profileNameHint => 'ชื่อของคุณ';

  @override
  String get profileNameInvalid => 'ชื่อนี้ไม่ตรงตามกฎ';

  @override
  String get save => 'บันทึก';

  @override
  String get dailySending => 'กำลังส่งผลลัพธ์…';

  @override
  String get dailySendFailed => 'ส่งผลลัพธ์ไม่สำเร็จ จะส่งให้เมื่อคุณออนไลน์';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String dailyYourRank(int rank, int players) {
    return 'อันดับของคุณ: $rank จาก $players';
  }

  @override
  String get leaderboard => 'กระดานอันดับ';

  @override
  String get leaderboardToday => 'วันนี้';

  @override
  String get leaderboardYesterday => 'เมื่อวาน';

  @override
  String get leaderboardNote => 'วันใหม่เริ่มเวลา 00:00 UTC';

  @override
  String get leaderboardEmpty => 'ยังไม่มีใครแก้ได้';

  @override
  String get leaderboardNotPlayed => 'คุณไม่ได้แก้ปริศนาของวันนั้น';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'รางวัลสำหรับ 3 อันดับแรก: $first / $second / $third ละอองดาว';
  }

  @override
  String get streakTitle => 'สตรีครายวัน';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n วัน',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'ตัวแช่แข็ง: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'แก้ปริศนาประจำวันทุกวันเพื่อเพิ่มสตรีค ตัวแช่แข็งช่วยรักษาวันที่พลาดไว้แต่ไม่นับเพิ่มในสตรีค ทุก $week วันคุณจะได้รับ +$bonus ละอองดาว';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'แก้ปริศนาประจำวันอีก $solves ข้อเพื่อรับตัวแช่แข็ง';
  }

  @override
  String get streakFreezeFull =>
      'ตัวแช่แข็งของคุณเต็มแล้ว เมื่อใช้ไปหนึ่งอัน อันใหม่จะเริ่มสะสม';

  @override
  String get prizeTitle => 'ยินดีด้วย!';

  @override
  String prizeBody(int rank, int dust) {
    return 'คุณได้อันดับ $rank ในปริศนาประจำวันเมื่อวาน! +$dust ละอองดาว';
  }

  @override
  String get freezeName => 'ตัวแช่แข็งสตรีค';

  @override
  String freezeInfo(int max) {
    return 'รักษาสตรีครายวันไว้เมื่อคุณพลาดไปหนึ่งวัน มีได้สูงสุด $max อัน';
  }

  @override
  String get freezeBuy => 'ซื้อ';

  @override
  String freezeConfirm(int price) {
    return 'ซื้อตัวแช่แข็งสตรีค 1 อันด้วย $price ละอองดาวไหม';
  }

  @override
  String get freezeBought => 'ซื้อตัวแช่แข็งสตรีคแล้ว';

  @override
  String get profileName => 'ชื่อโปรไฟล์';

  @override
  String get change => 'เปลี่ยน';

  @override
  String freezeFull(int max) {
    return 'คุณมีตัวแช่แข็งได้สูงสุด $max อัน';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'เชื่อมต่อ';

  @override
  String get linkedGooglePlay => 'เชื่อมต่อแล้ว';

  @override
  String get linkedGooglePlayDone =>
      'โปรไฟล์ของคุณเชื่อมต่อกับ Google Play แล้ว เชื่อมต่อบนโทรศัพท์เครื่องใหม่ด้วย แล้วชื่อ สตรีค และความคืบหน้าจะตามไปด้วย';

  @override
  String get linkedGooglePlaySwitched =>
      'สลับไปใช้โปรไฟล์ของบัญชี Google Play นี้แล้ว';

  @override
  String get linkFailed => 'เชื่อมต่อกับ Google Play ไม่ได้ ลองอีกครั้ง';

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
  String get unlinkTitle => 'ยกเลิกการเชื่อมต่อ Google Play ไหม';

  @override
  String get unlinkBody =>
      'ความคืบหน้าของคุณยังอยู่ในโทรศัพท์เครื่องนี้ ส่วนข้อมูลบันทึกบนคลาวด์ ชื่อ และสตรีคยังอยู่กับบัญชี Google Play หากต้องการเปลี่ยนบัญชี ให้เปลี่ยนบัญชีในแอป Play Games ก่อน แล้วแตะเชื่อมต่อที่นี่อีกครั้ง';

  @override
  String get unlink => 'ยกเลิกการเชื่อมต่อ';

  @override
  String get unlinkDone => 'ยกเลิกการเชื่อมต่อ Google Play แล้ว';

  @override
  String get adFreeActive => 'ไม่มีโฆษณา';

  @override
  String get redeemCode => 'ใช้โค้ด';

  @override
  String get redeemCodeBody =>
      'พิมพ์โค้ดที่คุณได้รับ แต่ละโค้ดใช้ได้ครั้งเดียวต่อบัญชี';

  @override
  String get redeem => 'ใช้';

  @override
  String get codeInvalid => 'โค้ดนี้ไม่ถูกต้อง ตรวจสอบตัวอักษรอีกครั้ง';

  @override
  String get codeAlreadyUsed => 'คุณใช้โค้ดนี้ไปแล้ว';

  @override
  String get codeUsedUp => 'โค้ดนี้ถูกใช้ครบแล้ว';

  @override
  String get codeExpired => 'โค้ดนี้หมดอายุแล้ว';

  @override
  String get codeOffline => 'การใช้โค้ดต้องเชื่อมต่ออินเทอร์เน็ต';

  @override
  String get codeRedeemed => 'ใช้โค้ดแล้ว';

  @override
  String codeRewardDust(int dust) {
    return '+$dust ละอองดาว';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'ลบโฆษณาแล้ว';

  @override
  String codeRewardItem(String name) {
    return 'ใหม่: $name';
  }

  @override
  String get codeRewardNothingNew => 'คุณมีทุกอย่างที่โค้ดนี้ให้อยู่แล้ว';

  @override
  String get codeAdFreeLinkTip =>
      'เชื่อมต่อ Google Play (การตั้งค่า) แล้วการเล่นแบบไม่มีโฆษณาจะตามไปยังโทรศัพท์เครื่องใหม่ด้วย';

  @override
  String get shopDust => 'ละอองดาว';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ละอองดาว';
  }

  @override
  String dustBonus(int percent) {
    return 'เพิ่ม $percent%';
  }

  @override
  String get removeAds => 'ลบโฆษณา';

  @override
  String get removeAdsBody =>
      'ไม่มีโฆษณาระหว่างด่านอีกต่อไป ผูกกับบัญชี Google ของคุณ ใช้ได้บนโทรศัพท์เครื่องใหม่ด้วย';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'เพิ่ม $dustString ละอองดาวแล้ว';
  }

  @override
  String get storePending => 'รอการชำระเงิน จะเพิ่มให้ทันทีที่ชำระสำเร็จ';

  @override
  String get storeFailed => 'การซื้อไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get storeUnavailable =>
      'ไม่สามารถซื้อได้ในขณะนี้ ตรวจสอบว่าติดตั้ง Google Play Store และอัปเดตเป็นเวอร์ชันล่าสุดแล้ว';

  @override
  String get dailyReminder => 'แจ้งเตือนรายวัน';

  @override
  String get reminderTitle => 'ปริศนาประจำวันใหม่พร้อมแล้ว';

  @override
  String get reminderBody => 'ปริศนาของวันนี้รอคุณอยู่';

  @override
  String reminderBodyStreak(int count) {
    return 'รักษาสตรีค $count วันของคุณไว้!';
  }

  @override
  String get reminderAskTitle => 'ให้เตือนพรุ่งนี้ไหม';

  @override
  String get reminderAskBody =>
      'เราส่งการแจ้งเตือนได้เมื่อปริศนาประจำวันถัดไปพร้อม คุณปิดได้ทุกเมื่อในการตั้งค่า';

  @override
  String get reminderAskYes => 'ได้ เตือนด้วย';

  @override
  String get reminderAskNo => 'ไว้ทีหลัง';

  @override
  String get reminderDenied =>
      'การแจ้งเตือนของแอปนี้ปิดอยู่ คุณเปิดได้ในการตั้งค่าโทรศัพท์';

  @override
  String get cloudSaveTitle => 'พบข้อมูลบันทึกบนคลาวด์';

  @override
  String get cloudSaveBody =>
      'บัญชี Google Play นี้มีความคืบหน้าอื่นบันทึกไว้ คุณต้องการเก็บอันไหน อีกอันจะถูกแทนที่';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'คลาวด์: ด่าน $level · $dust ละอองดาว';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'โทรศัพท์นี้: ด่าน $level · $dust ละอองดาว';
  }

  @override
  String get cloudSaveUseCloud => 'คลาวด์';

  @override
  String get cloudSaveUsePhone => 'โทรศัพท์นี้';

  @override
  String cloudSaveRestored(int level) {
    return 'โหลดข้อมูลบันทึกบนคลาวด์แล้ว: ด่าน $level';
  }

  @override
  String get deleteAccount => 'ลบบัญชีของฉัน';

  @override
  String get deleteAccountTitle => 'ลบบัญชีของคุณไหม';

  @override
  String get deleteAccountBody =>
      'ชื่อโปรไฟล์ สตรีค ข้อมูลบันทึกบนคลาวด์ และแถวในกระดานอันดับของคุณจะถูกลบ ความคืบหน้าของด่านและละอองดาวยังอยู่ในโทรศัพท์เครื่องนี้ การกระทำนี้ย้อนกลับไม่ได้';

  @override
  String get deleteAccountDone => 'ลบบัญชีของคุณแล้ว';

  @override
  String get delete => 'ลบ';

  @override
  String dailyServerError(String code) {
    return 'เซิร์ฟเวอร์มีปัญหา ($code) ลองอีกครั้งในอีกสักครู่';
  }
}
