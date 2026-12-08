// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kirghiz Kyrgyz (`ky`).
class AppLocalizationsKy extends AppLocalizations {
  AppLocalizationsKy([String locale = 'ky']) : super(locale);

  @override
  String get subtitle => 'Жылдыздар жана айлар менен логикалык табышмак';

  @override
  String get play => 'Ойноо';

  @override
  String get continueGame => 'Улантуу';

  @override
  String get howToPlay => 'Кантип ойнойт';

  @override
  String get ok => 'Макул';

  @override
  String get back => 'Артка';

  @override
  String level(int n) {
    return '$n-деңгээл';
  }

  @override
  String playLevel(int n) {
    return 'Ойноо · $n-деңгээл';
  }

  @override
  String continueLevel(int n) {
    return 'Улантуу · $n-деңгээл';
  }

  @override
  String get levels => 'Деңгээлдер';

  @override
  String get levelNotSolved => 'Азырынча чечиле элек';

  @override
  String get levelNoRecord =>
      'Бул деңгээлде азырынча рекорд жок. Аны кайра чечсеңиз, рекорд ушул жерде көрүнөт.';

  @override
  String get recordTime => 'Эң жакшы убакыт';

  @override
  String get recordMoves => 'Эң аз жүрүш';

  @override
  String get recordNoHints => 'Кеңешсиз';

  @override
  String get yes => 'Ооба';

  @override
  String get no => 'Жок';

  @override
  String get cancel => 'Жокко чыгаруу';

  @override
  String get abandonTitle => 'Бүтпөгөн деңгээл';

  @override
  String abandonBody(int unfinished, int next) {
    return '$unfinished-деңгээл бүткөн жок. Аны таштап, $next-деңгээлди ачасызбы? Бүтпөгөн деңгээлдеги жыйынтык жоголот.';
  }

  @override
  String get challenge => 'Сыноо ✦';

  @override
  String get challengeBody =>
      'Бул деңгээл бир аз көбүрөөк ойлонууну талап кылат: бүт катарды же мамычаны бир убакта кароого туура келиши мүмкүн.';

  @override
  String get time => 'Убакыт';

  @override
  String get moves => 'Жүрүштөр';

  @override
  String get levelLabel => 'Деңгээл';

  @override
  String get hints => 'Кеңештер';

  @override
  String get winTitle => 'Табышмак чечилди';

  @override
  String get nextLevel => 'Кийинки деңгээл';

  @override
  String get mainMenu => 'Башкы меню';

  @override
  String get hint => 'Кеңеш';

  @override
  String get hintTitle => 'Кеңеш';

  @override
  String get hintMistakeTitle => 'Ката бар';

  @override
  String get applyHint => 'Коюу';

  @override
  String get clearCell => 'Тазалоо';

  @override
  String get close => 'Жабуу';

  @override
  String get undo => 'Артка кайтаруу';

  @override
  String get restart => 'Кайрадан';

  @override
  String get rewind => 'Катасыз';

  @override
  String get dust => 'Жылдыз чаңы';

  @override
  String get token => 'Жетон';

  @override
  String get free => 'Акысыз';

  @override
  String get shop => 'Дүкөн';

  @override
  String get shopThemes => 'Темалар';

  @override
  String get shopStars => 'Жылдыздар';

  @override
  String get shopMoons => 'Айлар';

  @override
  String get shopColors => 'Түстөр';

  @override
  String get helpers => 'Жардамчылар';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Кеңеш',
      'undo': 'Артка кайтаруу',
      'other': 'Катасыз',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Кийинки кадамды жана себебин көрсөтөт; тактада ката болсо, адегенде аны.',
      'undo': 'Акыркы жүрүшүңүздү жокко чыгарат.',
      'other': 'Тактаны акыркы жолу толук туура болгон абалына кайтарып, андан кийинки жүрүштөрдү жокко чыгарат.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Сизде: $n';
  }

  @override
  String get all => 'Баары';

  @override
  String get confirmPurchase => 'Сатып алуу';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Сатып алуу · $count × $name · чаң: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name, баасы жылдыз чаңы: $price. Ырастайсызбы?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Кошулду: $count × $name.';
  }

  @override
  String get colorFor => 'Түс:';

  @override
  String get forStars => 'Жылдыздар';

  @override
  String get forMoons => 'Айлар';

  @override
  String get usedOnStars => 'жылдыздарда';

  @override
  String get usedOnMoons => 'айларда';

  @override
  String usedOn(String where) {
    return 'Колдонулууда: $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'айларда',
      'other': 'жылдыздарда',
    });
    return 'Бул түс $_temp0 колдонулууда. Жылдыздар менен айлар бир түстө боло албайт.';
  }

  @override
  String get inventory => 'Кампа';

  @override
  String get inUse => 'Колдонулууда';

  @override
  String get owned => 'Сиздики';

  @override
  String get use => 'Колдонуу';

  @override
  String buyFor(int price) {
    return 'Сатып алуу · жылдыз чаңы: $price';
  }

  @override
  String get bought => 'Сатып алынды жана колдонулууда.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Көрүнүш: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Түн',
      'sunset': 'Күн батыш',
      'ocean': 'Океан',
      'forest': 'Токой',
      'lavender': 'Лаванда',
      'aurora': 'Түндүк жаркылы',
      'desert': 'Чөл',
      'glacier': 'Мөңгү',
      'nebula': 'Галактика',
      'coral': 'Риф',
      'midnight': 'Түн ортосу',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Күн',
      'nova': 'Учкун',
      'polar': 'Темир казык',
      'vega': 'Вега',
      'halo': 'Нур алкагы',
      'aurora': 'Таң шапагы',
      'comet': 'Куйруктуу жылдыз',
      'zenith': 'Зенит',
      'ember': 'Чок',
      'astra': 'Астра',
      'lyra': 'Лира',
      'sirius': 'Сириус',
      'dawn': 'Таң',
      'pulse': 'Пульс',
      'prism': 'Призма',
      'cosmos': 'Космос',
      'flare': 'Жалын',
      'arctic': 'Аяз',
      'lotus': 'Лотос',
      'ion': 'Ион',
      'crown': 'Таажы',
      'echo': 'Жаңырык',
      'orbit': 'Орбита',
      'radiant': 'Нур',
      'solstice': 'Күн токтоосу',
      'mirage': 'Сагым',
      'nebula': 'Тумандуулук',
      'photon': 'Фотон',
      'celeste': 'Асман',
      'equinox': 'Күн-түн теңелүүсү',
      'lumen': 'Жарык',
      'quasar': 'Квазар',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Жаңы ай',
      'dusk': 'Иңир',
      'eclipse': 'Тутулуу',
      'tide': 'Суу көтөрүлүшү',
      'selene': 'Толгон ай',
      'noctis': 'Караңгылык',
      'crescent': 'Кратер',
      'velvet': 'Баркыт',
      'indigo': 'Түнкү көк',
      'twilight': 'Кеч',
      'dream': 'Түш',
      'misty': 'Тумандуу',
      'opal': 'Опал',
      'bluehour': 'Көк саат',
      'iris': 'Ирис',
      'astral': 'Жылдыздуу',
      'rosemoon': 'Кызгылт ай',
      'coral': 'Маржан',
      'blush': 'Кызаруу',
      'amethyst': 'Аметист',
      'lavender': 'Мрамор',
      'marine': 'Деңиз',
      'lagoon': 'Булуң',
      'mint': 'Жел',
      'jade': 'Нефрит',
      'pearl': 'Бермет',
      'frost': 'Кыроо',
      'silver': 'Күмүш',
      'cloud': 'Пахта',
      'moonstone': 'Ай ташы',
      'horizon': 'Горизонт',
      'aether': 'Эфир',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Алтын',
      'cb692f6': 'Кызгылт көк',
      'cfde047': 'Лимон',
      'cfbbf24': 'Күн карама',
      'cf59e0b': 'Янтарь',
      'cd97706': 'Бал',
      'cfdba74': 'Шабдалы',
      'cfb923c': 'Мандарин',
      'cf97316': 'Кызгылт сары',
      'cff8a5b': 'Лосось',
      'cfb7185': 'Роза',
      'cfda4af': 'Ачык кызгылт',
      'cf472b6': 'Кызгылт',
      'cf0abfc': 'Орхидея',
      'ce879f9': 'Фуксия',
      'cd8b4fe': 'Сирень',
      'cc084fc': 'Аметист',
      'ca78bfa': 'Фиалка',
      'c8b5cf6': 'Жүзүм',
      'ca5b4fc': 'Булут',
      'c818cf8': 'Барвинок',
      'c7c83fd': 'Ирис',
      'c6366f1': 'Индиго',
      'c93c5fd': 'Муз көк',
      'c60a5fa': 'Асман көк',
      'c38bdf8': 'Деңиз',
      'c0ea5e9': 'Сапфир',
      'c67e8f9': 'Аквамарин',
      'c22d3ee': 'Бирюза',
      'c5eead4': 'Суу жашыл',
      'c2dd4bf': 'Лагуна',
      'c14b8a6': 'Көгүлтүр жашыл',
      'c6ee7b7': 'Жалбыз',
      'c86efac': 'Өсүмдүк',
      'ca3e635': 'Лайм',
      'cbef264': 'Мисте',
      'cd9f99d': 'Чай жашыл',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x жылдыз чаңы · Жарнама көрүү';

  @override
  String dustAdOffer(int dust) {
    return 'Жарнама көрүү +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Жылдыз чаңын алдыңыз: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Сыйлык эки эселенди: жылдыз чаңы +$dust.';
  }

  @override
  String get adUnavailable =>
      'Жарнаманы азыр жүктөө мүмкүн болбоду. Бир аздан кийин кайра аракет кылыңыз.';

  @override
  String get privacyOptions => 'Купуялык жөндөөлөрү';

  @override
  String get notEnoughDust =>
      'Жылдыз чаңы жетишсиз. Көбүрөөк алуу үчүн деңгээлдерди чечиңиз.';

  @override
  String get noMistakes => 'Ката жок, тактаңыз туура жолдо.';

  @override
  String get alreadyChecked =>
      'Бул тактаны текшерип койдуңуз. Адегенде жаңы жүрүш жасаңыз.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Жылдыз чаңы: $dust · Кеңештер: $hintTokens · Кайтаруулар: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Кеңештер +$hints, Кайтаруулар +$undos';
  }

  @override
  String get settings => 'Жөндөөлөр';

  @override
  String get sfxVolume => 'Үн эффекттери';

  @override
  String get darkTheme => 'Караңгы тема';

  @override
  String get vibration => 'Титирөө';

  @override
  String get language => 'Тил';

  @override
  String get languageSoon => 'Жакында';

  @override
  String get backToMenu => 'Башкы менюга кайтуу';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Версия $version';
  }

  @override
  String get tutorial => 'Окутуу';

  @override
  String get openTutorial => 'Окутууну ачуу';

  @override
  String get skip => 'Өткөрүп жиберүү';

  @override
  String get start => 'Баштоо';

  @override
  String get tutorialWrong => 'Азырынча эмес, дагы бир жолу басыңыз.';

  @override
  String get tutorialWell => 'Сонун!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Басып коюңуз',
      'pair': 'Катар эң көп экөө',
      'lineFull': 'Жарымы жылдыз, жарымы ай',
      'constraint': '= жана × белгилери',
      'other': 'Сиз даярсыз!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Уячаны ар бир басуу аны өзгөртөт: бош → жылдыз → ай. Жаркыраган уячага жылдыз коюңуз.',
      'pair': 'Катарда же мамычада үч бирдей белги жанаша тура албайт. Кыйналсаңыз, Кеңеш жардам берет: төмөнкү Кеңеш баскычын басыңыз.',
      'lineFull': 'Ар бир катар жана мамычада 3 жылдыз жана 3 ай бар. Бул катарга жаңылыштык менен төртүнчү ай коюлган. Артка кайтаруу акыркы жүрүшүңүздү жокко чыгарат: Артка кайтаруу баскычын басыңыз.',
      'constraint': '= менен туташкан уячалар бирдей, × менен туташкандар ар башка. Акыркы эки жүрүшүңүздө ката бар. Катасыз тактаны акыркы жолу толук туура болгон абалына кайтарат: Катасыз баскычын басыңыз.',
      'other': 'Ар бир табышмак логика менен гана, болжолсуз чечилет. Кеңеш, Артка кайтаруу жана Катасыз ар бир деңгээлде сиз менен. Ийгиликтүү оюн!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Кеңеш кийинки кадамды жана себебин көрсөтөт: белгиленген эки айдын жанына үчүнчү ай тура албайт. Жаркыраган уячага жылдыз коюңуз.',
      'lineFull': 'Ай кайтарылды. Катарда 3 ай бар; акыркы уячага эмне коюлат?',
      'constraint': 'Туура эмес жүрүштөр кайтарылды. Коңшу уяча — ай, алардын ортосунда = бар; жаркыраган уячага эмне коюлат?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Жардамчылар жана сыйлыктар';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Ар бир деңгээлде акысыз: кеңештер $hints, кайтаруулар $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Ар $every деңгээл сайын биринчи чечим кеңештер +$hints жана кайтаруулар +$undos берет.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Акысыз колдонуулар жана жетондор түгөнгөндө, жардамчылар жылдыз чаңы менен төлөнөт: кеңеш $hint, кайтаруу $undo, Катасыз $rewind. Аларды дүкөндүн Жардамчылар бөлүмүнөн алдын ала да сатып алса болот.';
  }

  @override
  String get helperRuleCheck =>
      'Катасыз бир эле тактаны эки жолу текшербейт; кайра колдонуудан мурун жаңы жүрүш жасаңыз.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Жаңы деңгээлди биринчи жолу чечүү жылдыз чаңын берет: $reward, кеңешсиз дагы +$bonus. Сыноолор $multiplier эсе көп берет.';
  }

  @override
  String get statsTitle => 'Статистика';

  @override
  String get statSolved => 'Чечилген';

  @override
  String get statBest => 'Эң жакшы убакыт';

  @override
  String get statAverage => 'Орточо';

  @override
  String get statNoHints => 'Кеңешсиз чечилген';

  @override
  String get statLevel => 'Учурдагы деңгээл';

  @override
  String get statTotal => 'Жалпы убакыт';

  @override
  String get statHintsUsed => 'Колдонулган кеңештер';

  @override
  String get statFewestMoves => 'Эң аз жүрүш';

  @override
  String get statAverageMoves => 'Орточо жүрүш';

  @override
  String valueWithLevel(String value, int level) {
    return '$value ($level-д.)';
  }

  @override
  String get newRecord => 'Жаңы рекорд!';

  @override
  String get record => 'Рекорд';

  @override
  String get statsEmpty =>
      'Азырынча чечилген деңгээл жок. Статистикаңыз биринчи деңгээлден кийин ушул жерде чыгат.';

  @override
  String get rule1 =>
      'Ар бир уячага жылдыз же ай коюңуз. Ар бир басуу аны өзгөртөт: бош → жылдыз → ай → бош.';

  @override
  String get rule2 =>
      'Катарда же мамычада эң көп эки бирдей белги жанаша тура алат.';

  @override
  String get rule3 => 'Ар бир катар жана мамычада 3 жылдыз жана 3 ай бар.';

  @override
  String get rule4 =>
      '= менен туташкан уячалар бирдей, × менен туташкандар ар башка болушу керек.';

  @override
  String get rule5 =>
      'Ар бир табышмакты логика менен гана, болжолсуз чечүүгө болот. Кыйналсаңыз, Кеңеш кийинки кадамды жана себебин көрсөтөт.';

  @override
  String get hintThreeInARow =>
      'Үч бирдей белги жанаша тура албайт. Белгиленген уячалардын бирин өзгөртүңүз.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'катарда',
      'other': 'мамычада',
    });
    return 'Ар бир катар жана мамычада 3 жылдыз жана 3 ай болушу керек. Белгиленген $_temp0 бул белги өтө көп.';
  }

  @override
  String get hintSameBroken =>
      '= менен туташкан уячаларда бирдей белги болушу керек.';

  @override
  String get hintDifferentBroken =>
      '× менен туташкан уячаларда ар башка белги болушу керек.';

  @override
  String get hintWrongCell =>
      'Белгиленген уяча туура эмес. Азыр эч бир эреже бузулган жок, бирок бул белги менен табышмак чечилбейт. Уячаны тазалаңыз.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    return 'Белгиленген уячада $_temp0 болушу керек.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    return 'Жанаша эки $_temp0 турат. Үчөө катары менен болбойт, ошондуктан белгиленген уячада $_temp1 болушу керек.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'жылдыздын',
      'other': 'айдын',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    return 'Эки $_temp0 ортосунда бир гана бош уяча бар. Ал жерге да $_temp1 коюлса, үчөө катар болот, ошондуктан белгиленген уячада $_temp2 болушу керек.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    return '= белгиси эки уячанын бирдей экенин билдирет. Коңшу уячада $_temp0 турат, ошондуктан белгиленген уячада да $_temp1 болушу керек.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    return '× белгиси эки уячанын ар башка экенин билдирет. Коңшу уячада $_temp0 турат, ошондуктан белгиленген уячада $_temp1 болушу керек.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'катарда',
      'other': 'мамычада',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    return 'Бул $_temp0 3 $_temp1 бар. Калган уячаларда $_temp2 болушу керек.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'катарды',
      'other': 'мамычаны',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'жылдыз',
      'other': 'ай',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'Катардагы',
      'other': 'Мамычадагы',
    });
    return 'Бул $_temp0 эрежеге ылайык толтуруунун ар бир жолунда белгиленген уячага $_temp1 түшөт. $_temp2 бош уячаларды жана белгилерди бирге ойлонуңуз.';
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
