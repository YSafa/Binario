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
  String get daily => 'Күнүмдүк табышмак';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Күнүмдүк табышмак · $difficulty';
  }

  @override
  String get continueDaily => 'Күнүмдүк табышмакты улантуу';

  @override
  String todaysRanking(int rank) {
    return 'Бүгүнкү рейтинг · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Жаңы табышмакка чейин $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours саат $minutes мүн';
  }

  @override
  String get difficultyEasy => 'Оңой';

  @override
  String get difficultyMedium => 'Орточо';

  @override
  String get difficultyHard => 'Кыйын';

  @override
  String get dailyLabel => 'Күнүмдүк';

  @override
  String get dailyStartBody =>
      'Биринчи аракетиңиз гана эсептелет. Табышмактан алыс болгонуңузда саат токтойт.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Бул табышмактагы жардамчылар: Кеңеш ×$hints, Артка кайтаруу ×$undos. Катасыз жок.';
  }

  @override
  String get dailyStart => 'Баштоо';

  @override
  String get dailyOfflineTitle => 'Интернет жок';

  @override
  String get dailyOfflineBody =>
      'Күнүмдүк табышмак үчүн интернет керек. Тармакка туташкандан кийин кайра аракет кылыңыз.';

  @override
  String get dailyNotReady =>
      'Бүгүнкү табышмак азырынча даяр эмес. Бир аздан кийин кайра аракет кылыңыз.';

  @override
  String get dailyClosed =>
      'Бул күндүн табышмагы жабылды. Кийинкиси 00:00 UTC\'де башталат.';

  @override
  String get dailyFailed =>
      'Бир нерсе туура эмес болду. Бир аздан кийин кайра аракет кылыңыз.';

  @override
  String get dailyHelperUsedUp => 'Бул жардамчы бүгүнкү табышмак үчүн түгөндү.';

  @override
  String get profileNameTitle => 'Профиль аты';

  @override
  String profileNameBody(int min, int max) {
    return 'Бул атты башкалар лидерлер тизмесинде көрөт. $min–$max тамга же сан, сөздөрдүн ортосунда бир боштук.';
  }

  @override
  String get profileNameHint => 'Атыңыз';

  @override
  String get profileNameInvalid => 'Бул ат эрежелерге туура келбейт.';

  @override
  String get save => 'Сактоо';

  @override
  String get dailySending => 'Жыйынтыгыңыз жөнөтүлүүдө…';

  @override
  String get dailySendFailed =>
      'Жыйынтыгыңыз жөнөтүлгөн жок. Тармакка туташканда жөнөтүлөт.';

  @override
  String get retry => 'Кайра аракет кылуу';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Ордуңуз: $players ичинен $rank';
  }

  @override
  String get leaderboard => 'Лидерлер тизмеси';

  @override
  String get leaderboardToday => 'Бүгүн';

  @override
  String get leaderboardYesterday => 'Кечээ';

  @override
  String get leaderboardNote => 'Күн 00:00 UTC\'де алмашат';

  @override
  String get leaderboardEmpty => 'Азырынча эч ким чечкен жок.';

  @override
  String get leaderboardNotPlayed => 'Сиз бул күндүн табышмагын чечкен жоксуз.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Алгачкы 3 орунга сыйлыктар: $first / $second / $third жылдыз чаңы';
  }

  @override
  String get streakTitle => 'Күнүмдүк серия';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n күн',
      one: '1 күн',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Тоңдуруулар: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Серияңызды өстүрүү үчүн күнүмдүк табышмакты күн сайын чечиңиз. Тоңдуруу өткөрүп жиберилген күндү сактайт, бирок серияга кошулбайт. Ар $week күн сайын +$bonus жылдыз чаңын аласыз.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Тоңдуруу алуу үчүн дагы $solves күнүмдүк табышмак чечиңиз.';
  }

  @override
  String get streakFreezeFull =>
      'Тоңдурууларыңыз толук. Бирөөнү колдонгонуңузда жаңысы топтоло баштайт.';

  @override
  String get prizeTitle => 'Куттуктайбыз!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Кечээки күнүмдүк табышмакта #$rank орунду алдыңыз! +$dust жылдыз чаңы';
  }

  @override
  String get freezeName => 'Серия тоңдуруусу';

  @override
  String freezeInfo(int max) {
    return 'Бир күндү өткөрүп жиберсеңиз, күнүмдүк серияңызды сактайт. Эң көп $max даана сактай аласыз.';
  }

  @override
  String get freezeBuy => 'Сатып алуу';

  @override
  String freezeConfirm(int price) {
    return '1 серия тоңдуруусун $price жылдыз чаңына сатып аласызбы?';
  }

  @override
  String get freezeBought => 'Серия тоңдуруусу сатып алынды.';

  @override
  String get profileName => 'Профиль аты';

  @override
  String get change => 'Өзгөртүү';

  @override
  String freezeFull(int max) {
    return 'Эң көп $max тоңдуруу сактай аласыз.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Байланыштыруу';

  @override
  String get linkedGooglePlay => 'Байланышкан';

  @override
  String get linkedGooglePlayDone =>
      'Профилиңиз Google Play\'ге байланышты. Жаңы телефондо да байланыштырсаңыз, атыңыз, серияңыз жана прогрессиңиз кошо келет.';

  @override
  String get linkedGooglePlaySwitched =>
      'Бул Google Play аккаунтунун профилине которулду.';

  @override
  String get linkFailed =>
      'Google Play\'ге байланыштыруу мүмкүн болгон жок. Кайра аракет кылыңыз.';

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
  String get unlinkTitle => 'Google Play байланышын үзөбүзбү?';

  @override
  String get unlinkBody =>
      'Прогрессиңиз бул телефондо калат; булуттагы сактоо, атыңыз жана серияңыз Google Play аккаунтунда калат. Аккаунтту алмаштыруу үчүн адегенде Play Games колдонмосунда аккаунтту алмаштырып, анан бул жерден кайра Байланыштырууну басыңыз.';

  @override
  String get unlink => 'Байланышты үзүү';

  @override
  String get unlinkDone => 'Google Play байланышы үзүлдү.';

  @override
  String get adFreeActive => 'Жарнамасыз';

  @override
  String get redeemCode => 'Кодду колдонуу';

  @override
  String get redeemCodeBody =>
      'Сизге берилген кодду жазыңыз. Ар бир код бир аккаунтта бир жолу иштейт.';

  @override
  String get redeem => 'Колдонуу';

  @override
  String get codeInvalid => 'Бул код жараксыз. Тамгаларды текшериңиз.';

  @override
  String get codeAlreadyUsed => 'Сиз бул кодду мурун колдонгонсуз.';

  @override
  String get codeUsedUp => 'Бул код толук колдонулуп бүткөн.';

  @override
  String get codeExpired => 'Бул коддун мөөнөтү бүткөн.';

  @override
  String get codeOffline => 'Кодду колдонуу үчүн интернет керек.';

  @override
  String get codeRedeemed => 'Код колдонулду';

  @override
  String codeRewardDust(int dust) {
    return '+$dust жылдыз чаңы';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Жарнама алынып салынды';

  @override
  String codeRewardItem(String name) {
    return 'Жаңы: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Бул код берген нерселердин баары сизде бар.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play\'ди байланыштырыңыз (Жөндөөлөр), жарнамасыз оюн жаңы телефонго да өтөт.';

  @override
  String get shopDust => 'Чаң';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString жылдыз чаңы';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% көбүрөөк';
  }

  @override
  String get removeAds => 'Жарнаманы алып салуу';

  @override
  String get removeAdsBody =>
      'Деңгээлдердин ортосунда жарнама жок. Google аккаунтуңузда калат, жаңы телефондо да.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString жылдыз чаңы кошулду.';
  }

  @override
  String get storePending => 'Төлөм күтүлүүдө. Өтөөр замат кошулат.';

  @override
  String get storeFailed => 'Сатып алуу ишке ашкан жок. Кайра аракет кылыңыз.';

  @override
  String get storeUnavailable =>
      'Азыр сатып алуу мүмкүн эмес. Google Play Store орнотулуп, жаңыртылганын текшериңиз.';

  @override
  String get dailyReminder => 'Күнүмдүк эскертме';

  @override
  String get reminderTitle => 'Жаңы күнүмдүк табышмак даяр';

  @override
  String get reminderBody => 'Бүгүнкү табышмак сизди күтүп турат.';

  @override
  String reminderBodyStreak(int count) {
    return '$count күндүк серияңызды улантыңыз!';
  }

  @override
  String get reminderAskTitle => 'Эртең эскертелиби?';

  @override
  String get reminderAskBody =>
      'Кийинки күнүмдүк табышмак даяр болгондо билдирме жөнөтө алабыз. Аны каалаган убакта Жөндөөлөрдөн өчүрө аласыз.';

  @override
  String get reminderAskYes => 'Ооба, эскерт';

  @override
  String get reminderAskNo => 'Азыр эмес';

  @override
  String get reminderDenied =>
      'Бул колдонмонун билдирмелери өчүк. Аларга телефондун жөндөөлөрүнөн уруксат бере аласыз.';

  @override
  String get cloudSaveTitle => 'Булуттагы сактоо табылды';

  @override
  String get cloudSaveBody =>
      'Бул Google Play аккаунтунда башка прогресс сакталган. Кайсынысын калтыргыңыз келет? Экинчиси алмаштырылат.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Булут: $level-деңгээл · $dust жылдыз чаңы';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Бул телефон: $level-деңгээл · $dust жылдыз чаңы';
  }

  @override
  String get cloudSaveUseCloud => 'Булут';

  @override
  String get cloudSaveUsePhone => 'Бул телефон';

  @override
  String cloudSaveRestored(int level) {
    return 'Булуттагы сактоо жүктөлдү: $level-деңгээл.';
  }

  @override
  String get deleteAccount => 'Аккаунтумду өчүрүү';

  @override
  String get deleteAccountTitle => 'Аккаунтуңузду өчүрөсүзбү?';

  @override
  String get deleteAccountBody =>
      'Профиль атыңыз, серияңыз, булуттагы сактоо жана лидерлер тизмесиндеги саптарыңыз өчүрүлөт. Деңгээл прогрессиңиз жана жылдыз чаңыңыз бул телефондо калат. Муну кайтаруу мүмкүн эмес.';

  @override
  String get deleteAccountDone => 'Аккаунтуңуз өчүрүлдү.';

  @override
  String get delete => 'Өчүрүү';

  @override
  String dailyServerError(String code) {
    return 'Серверде бир нерсе туура эмес болду ($code). Бир аздан кийин кайра аракет кылыңыз.';
  }
}
