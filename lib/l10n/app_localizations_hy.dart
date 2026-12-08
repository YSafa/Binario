// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Armenian (`hy`).
class AppLocalizationsHy extends AppLocalizations {
  AppLocalizationsHy([String locale = 'hy']) : super(locale);

  @override
  String get subtitle => 'Աստղերի և լուսինների տրամաբանական գլուխկոտրուկ';

  @override
  String get play => 'Խաղալ';

  @override
  String get continueGame => 'Շարունակել';

  @override
  String get howToPlay => 'Ինչպես խաղալ';

  @override
  String get ok => 'Լավ';

  @override
  String get back => 'Հետ';

  @override
  String level(int n) {
    return 'Մակարդակ $n';
  }

  @override
  String playLevel(int n) {
    return 'Խաղալ · Մակարդակ $n';
  }

  @override
  String continueLevel(int n) {
    return 'Շարունակել · Մակարդակ $n';
  }

  @override
  String get levels => 'Մակարդակներ';

  @override
  String get levelNotSolved => 'Դեռ լուծված չէ';

  @override
  String get levelNoRecord =>
      'Այս մակարդակը դեռ ռեկորդ չունի։ Կրկին լուծեք, և այն կհայտնվի այստեղ։';

  @override
  String get recordTime => 'Լավագույն ժամանակ';

  @override
  String get recordMoves => 'Ամենաքիչ քայլեր';

  @override
  String get recordNoHints => 'Առանց հուշումների';

  @override
  String get yes => 'Այո';

  @override
  String get no => 'Ոչ';

  @override
  String get cancel => 'Չեղարկել';

  @override
  String get abandonTitle => 'Անավարտ մակարդակ';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Մակարդակ $unfinished-ը ավարտված չէ։ Թողնե՞լ այն և բացել մակարդակ $next-ը։ Անավարտ մակարդակի առաջընթացը կկորի։';
  }

  @override
  String get challenge => 'Մարտահրավեր ✦';

  @override
  String get challengeBody =>
      'Այս մակարդակը մի քիչ ավելի շատ մտածել է պահանջում. գուցե պետք լինի միանգամից դիտել ամբողջ տողը կամ սյունը։';

  @override
  String get time => 'Ժամանակ';

  @override
  String get moves => 'Քայլեր';

  @override
  String get levelLabel => 'Մակարդակ';

  @override
  String get hints => 'Հուշումներ';

  @override
  String get winTitle => 'Գլուխկոտրուկը լուծված է';

  @override
  String get nextLevel => 'Հաջորդ մակարդակ';

  @override
  String get mainMenu => 'Գլխավոր ընտրացանկ';

  @override
  String get hint => 'Հուշում';

  @override
  String get hintTitle => 'Հուշում';

  @override
  String get hintMistakeTitle => 'Սխալ կա';

  @override
  String get applyHint => 'Տեղադրել';

  @override
  String get clearCell => 'Ջնջել';

  @override
  String get close => 'Փակել';

  @override
  String get undo => 'Հետարկել';

  @override
  String get restart => 'Սկզբից';

  @override
  String get rewind => 'Անսխալ';

  @override
  String get dust => 'Աստղափոշի';

  @override
  String get token => 'Ժետոն';

  @override
  String get free => 'Անվճար';

  @override
  String get shop => 'Խանութ';

  @override
  String get shopThemes => 'Թեմաներ';

  @override
  String get shopStars => 'Աստղեր';

  @override
  String get shopMoons => 'Լուսիններ';

  @override
  String get shopColors => 'Գույներ';

  @override
  String get helpers => 'Օգնականներ';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Հուշում',
      'undo': 'Հետարկել',
      'other': 'Անսխալ',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ցույց է տալիս հաջորդ քայլը և պատճառը. եթե տախտակին սխալ կա, նախ այն։',
      'undo': 'Հետարկում է ձեր վերջին քայլը։',
      'other': 'Տախտակը վերադարձնում է վերջին լիովին ճիշտ վիճակին և հետարկում հետագա քայլերը։',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Ունեք՝ $n';
  }

  @override
  String get all => 'Բոլորը';

  @override
  String get confirmPurchase => 'Գնում';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Գնել · $count × $name · փոշի՝ $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name աստղափոշով՝ $price։ Հաստատե՞լ։';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Ավելացվեց՝ $count × $name։';
  }

  @override
  String get colorFor => 'Գույն՝';

  @override
  String get forStars => 'Աստղեր';

  @override
  String get forMoons => 'Լուսիններ';

  @override
  String get usedOnStars => 'աստղերին';

  @override
  String get usedOnMoons => 'լուսիններին';

  @override
  String usedOn(String where) {
    return 'Օգտագործվում է $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'լուսիններին',
      'other': 'աստղերին',
    });
    return 'Այս գույնը օգտագործվում է $_temp0։ Աստղերն ու լուսինները չեն կարող նույն գույնն ունենալ։';
  }

  @override
  String get inventory => 'Գույքացուցակ';

  @override
  String get inUse => 'Օգտագործվում է';

  @override
  String get owned => 'Ձերն է';

  @override
  String get use => 'Օգտագործել';

  @override
  String buyFor(int price) {
    return 'Գնել · աստղափոշի՝ $price';
  }

  @override
  String get bought => 'Գնված է և օգտագործվում է։';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Տեսք՝ $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Գիշեր',
      'sunset': 'Մայրամուտ',
      'ocean': 'Օվկիանոս',
      'forest': 'Անտառ',
      'lavender': 'Նարդոս',
      'aurora': 'Բևեռափայլ',
      'desert': 'Անապատ',
      'glacier': 'Սառցադաշտ',
      'nebula': 'Գալակտիկա',
      'coral': 'Խութ',
      'midnight': 'Կեսգիշեր',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Արև',
      'nova': 'Կայծ',
      'polar': 'Բևեռային',
      'vega': 'Վեգա',
      'halo': 'Լուսապսակ',
      'aurora': 'Արշալույս',
      'comet': 'Գիսաստղ',
      'zenith': 'Զենիթ',
      'ember': 'Կայծոց',
      'astra': 'Աստրա',
      'lyra': 'Քնար',
      'sirius': 'Սիրիուս',
      'dawn': 'Այգաբաց',
      'pulse': 'Զարկերակ',
      'prism': 'Պրիզմա',
      'cosmos': 'Տիեզերք',
      'flare': 'Բոց',
      'arctic': 'Սառնամանիք',
      'lotus': 'Լոտոս',
      'ion': 'Իոն',
      'crown': 'Թագ',
      'echo': 'Արձագանք',
      'orbit': 'Ուղեծիր',
      'radiant': 'Շողք',
      'solstice': 'Արևադարձ',
      'mirage': 'Միրաժ',
      'nebula': 'Միգամածություն',
      'photon': 'Ֆոտոն',
      'celeste': 'Երկինք',
      'equinox': 'Գիշերահավասար',
      'lumen': 'Լույս',
      'quasar': 'Քվազար',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Մահիկ',
      'dusk': 'Մթնշաղ',
      'eclipse': 'Խավարում',
      'tide': 'Մակընթացություն',
      'selene': 'Լիալուսին',
      'noctis': 'Խավար',
      'crescent': 'Խառնարան',
      'velvet': 'Թավիշ',
      'indigo': 'Գիշերային կապույտ',
      'twilight': 'Երեկո',
      'dream': 'Երազ',
      'misty': 'Մառախլապատ',
      'opal': 'Օպալ',
      'bluehour': 'Կապույտ ժամ',
      'iris': 'Հիրիկ',
      'astral': 'Աստղազարդ',
      'rosemoon': 'Վարդագույն լուսին',
      'coral': 'Մարջան',
      'blush': 'Շառագունում',
      'amethyst': 'Մեղեսիկ',
      'lavender': 'Մարմար',
      'marine': 'Ծով',
      'lagoon': 'Ծովածոց',
      'mint': 'Զեփյուռ',
      'jade': 'Նեֆրիտ',
      'pearl': 'Մարգարիտ',
      'frost': 'Եղյամ',
      'silver': 'Արծաթ',
      'cloud': 'Բամբակ',
      'moonstone': 'Լուսնաքար',
      'horizon': 'Հորիզոն',
      'aether': 'Եթեր',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Ոսկեգույն',
      'cb692f6': 'Մանուշակագույն',
      'cfde047': 'Կիտրոն',
      'cfbbf24': 'Արևածաղիկ',
      'cf59e0b': 'Սաթ',
      'cd97706': 'Մեղր',
      'cfdba74': 'Դեղձ',
      'cfb923c': 'Մանդարին',
      'cf97316': 'Նարնջագույն',
      'cff8a5b': 'Սաղմոն',
      'cfb7185': 'Վարդ',
      'cfda4af': 'Բաց վարդագույն',
      'cf472b6': 'Վարդագույն',
      'cf0abfc': 'Խոլորձ',
      'ce879f9': 'Ֆուքսիա',
      'cd8b4fe': 'Յասաման',
      'cc084fc': 'Ամեթիստ',
      'ca78bfa': 'Մանուշակ',
      'c8b5cf6': 'Խաղող',
      'ca5b4fc': 'Ամպ',
      'c818cf8': 'Պարվանկ',
      'c7c83fd': 'Հիրիկ',
      'c6366f1': 'Լեղակ',
      'c93c5fd': 'Սառցե կապույտ',
      'c60a5fa': 'Երկնագույն',
      'c38bdf8': 'Ծովագույն',
      'c0ea5e9': 'Շափյուղա',
      'c67e8f9': 'Ակվամարին',
      'c22d3ee': 'Փիրուզ',
      'c5eead4': 'Ջրականաչ',
      'c2dd4bf': 'Լագունա',
      'c14b8a6': 'Կապտականաչ',
      'c6ee7b7': 'Անանուխ',
      'c86efac': 'Ծիլ',
      'ca3e635': 'Լայմ',
      'cbef264': 'Պիստակ',
      'cd9f99d': 'Թեյականաչ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x աստղափոշի · Դիտել գովազդ';

  @override
  String dustAdOffer(int dust) {
    return 'Դիտել գովազդ +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Ստացաք աստղափոշի՝ +$dust։';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Պարգևը կրկնապատկվեց՝ աստղափոշի +$dust։';
  }

  @override
  String get adUnavailable =>
      'Գովազդն այժմ չհաջողվեց բեռնել։ Փորձեք մի փոքր ուշ։';

  @override
  String get privacyOptions => 'Գաղտնիության կարգավորումներ';

  @override
  String get notEnoughDust =>
      'Աստղափոշին բավարար չէ։ Լուծեք մակարդակներ՝ ավելին ստանալու համար։';

  @override
  String get noMistakes => 'Սխալներ չկան, ձեր տախտակը ճիշտ ճանապարհին է։';

  @override
  String get alreadyChecked =>
      'Այս տախտակն արդեն ստուգել եք։ Նախ նոր քայլ արեք։';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Աստղափոշի՝ $dust · Հուշումներ՝ $hintTokens · Հետարկումներ՝ $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Հուշումներ +$hints, Հետարկումներ +$undos';
  }

  @override
  String get settings => 'Կարգավորումներ';

  @override
  String get sfxVolume => 'Ձայնային էֆեկտներ';

  @override
  String get darkTheme => 'Մուգ թեմա';

  @override
  String get vibration => 'Թրթռոց';

  @override
  String get language => 'Լեզու';

  @override
  String get languageSoon => 'Շուտով';

  @override
  String get backToMenu => 'Վերադառնալ գլխավոր ընտրացանկ';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Տարբերակ $version';
  }

  @override
  String get tutorial => 'Ուսուցում';

  @override
  String get openTutorial => 'Բացել ուսուցումը';

  @override
  String get skip => 'Բաց թողնել';

  @override
  String get start => 'Սկսել';

  @override
  String get tutorialWrong => 'Դեռ ոչ, մեկ անգամ էլ հպեք։';

  @override
  String get tutorialWell => 'Հիանալի է։';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Հպեք և տեղադրեք',
      'pair': 'Կողք կողքի առավելագույնը երկու',
      'lineFull': 'Կեսը աստղ, կեսը լուսին',
      'constraint': '= և × նշանները',
      'other': 'Պատրաստ եք։',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Վանդակին յուրաքանչյուր հպում փոխում է այն՝ դատարկ → աստղ → լուսին։ Լուսավորվող վանդակում աստղ դրեք։',
      'pair': 'Տողում կամ սյունում երեք միանման նշան չի կարող կողք կողքի լինել։ Եթե խճճվեք, Հուշումը կօգնի. սեղմեք ներքևի Հուշում կոճակը։',
      'lineFull': 'Յուրաքանչյուր տողում և սյունում կա 3 աստղ և 3 լուսին։ Այս տողում սխալմամբ չորրորդ լուսին է դրվել։ Հետարկելը հետարկում է ձեր վերջին քայլը. սեղմեք Հետարկել կոճակը։',
      'constraint': '= նշանով կապված վանդակները միանման են, × նշանով կապվածները՝ տարբեր։ Ձեր վերջին երկու քայլում սխալ կա։ Անսխալը տախտակը վերադարձնում է վերջին լիովին ճիշտ վիճակին. սեղմեք Անսխալ կոճակը։',
      'other': 'Յուրաքանչյուր գլուխկոտրուկ լուծվում է միայն տրամաբանությամբ, առանց գուշակելու։ Հուշումը, Հետարկելը և Անսխալը ձեզ հետ են ամեն մակարդակում։ Վայելե՛ք։',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Հուշումը ցույց է տալիս հաջորդ քայլը և պատճառը. նշված երկու լուսնի կողքին երրորդը չի կարող լինել։ Լուսավորվող վանդակում աստղ դրեք։',
      'lineFull': 'Լուսինը հետարկվեց։ Այս տողում արդեն 3 լուսին կա. ի՞նչ պետք է լինի վերջին վանդակում։',
      'constraint': 'Սխալ քայլերը հետարկվեցին։ Հարևան վանդակը լուսին է, և նրանց միջև = է. ի՞նչ պետք է լինի լուսավորվող վանդակում։',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Օգնականներ և պարգևներ';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Յուրաքանչյուր մակարդակում անվճար՝ հուշումներ $hints, հետարկումներ $undos։';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Յուրաքանչյուր $every մակարդակը մեկ առաջին լուծումը տալիս է հուշումներ +$hints և հետարկումներ +$undos։';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Երբ անվճար օգտագործումները և ժետոնները վերջանում են, օգնականներն արժեն աստղափոշի՝ հուշում $hint, հետարկում $undo, Անսխալ $rewind։ Կարող եք նաև նախապես գնել խանութի Օգնականներ ներդիրից։';
  }

  @override
  String get helperRuleCheck =>
      'Անսխալը նույն տախտակը երկու անգամ չի ստուգում. նորից օգտագործելուց առաջ նոր քայլ արեք։';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Նոր մակարդակի առաջին լուծումը տալիս է աստղափոշի՝ $reward, իսկ առանց հուշումների ևս +$bonus։ Մարտահրավերի մակարդակներում պարգևը $multiplier անգամ ավելի է։';
  }

  @override
  String get statsTitle => 'Վիճակագրություն';

  @override
  String get statSolved => 'Լուծված';

  @override
  String get statBest => 'Լավագույն ժամանակ';

  @override
  String get statAverage => 'Միջին';

  @override
  String get statNoHints => 'Լուծված առանց հուշումների';

  @override
  String get statLevel => 'Ընթացիկ մակարդակ';

  @override
  String get statTotal => 'Ընդհանուր ժամանակ';

  @override
  String get statHintsUsed => 'Օգտագործված հուշումներ';

  @override
  String get statFewestMoves => 'Ամենաքիչ քայլեր';

  @override
  String get statAverageMoves => 'Միջին քայլեր';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Նոր ռեկորդ։';

  @override
  String get record => 'Ռեկորդ';

  @override
  String get statsEmpty =>
      'Դեռ լուծված մակարդակ չկա։ Վիճակագրությունը կհայտնվի այստեղ առաջին մակարդակից հետո։';

  @override
  String get rule1 =>
      'Յուրաքանչյուր վանդակում դրեք աստղ կամ լուսին։ Յուրաքանչյուր հպում փոխում է այն՝ դատարկ → աստղ → լուսին → դատարկ։';

  @override
  String get rule2 =>
      'Տողում կամ սյունում կողք կողքի կարող են լինել առավելագույնը երկու միանման նշան։';

  @override
  String get rule3 => 'Յուրաքանչյուր տողում և սյունում կա 3 աստղ և 3 լուսին։';

  @override
  String get rule4 =>
      '= նշանով կապված վանդակները պետք է միանման լինեն, × նշանով կապվածները՝ տարբեր։';

  @override
  String get rule5 =>
      'Յուրաքանչյուր գլուխկոտրուկ կարելի է լուծել միայն տրամաբանությամբ, առանց գուշակելու։ Եթե խճճվեք, Հուշումը ցույց կտա հաջորդ քայլը և պատճառը։';

  @override
  String get hintThreeInARow =>
      'Երեք միանման նշան չի կարող կողք կողքի լինել։ Փոխեք նշված վանդակներից մեկը։';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'տողում',
      'other': 'սյունում',
    });
    return 'Յուրաքանչյուր տողում և սյունում պետք է լինի 3 աստղ և 3 լուսին։ Նշված $_temp0 այս նշանը շատ է։';
  }

  @override
  String get hintSameBroken =>
      '= նշանով կապված վանդակներում պետք է լինի նույն նշանը։';

  @override
  String get hintDifferentBroken =>
      '× նշանով կապված վանդակներում պետք է լինեն տարբեր նշաններ։';

  @override
  String get hintWrongCell =>
      'Նշված վանդակը սխալ է։ Այժմ ոչ մի կանոն չի խախտվում, բայց այս նշանով գլուխկոտրուկը չի լուծվի։ Ջնջեք վանդակը։';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return 'Նշված վանդակում պետք է լինի $_temp0։';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return 'Կողք կողքի երկու $_temp0 կա։ Անընդմեջ երեքը չի թույլատրվում, ուստի նշված վանդակում պետք է լինի $_temp1։';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'աստղի',
      'other': 'լուսնի',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return 'Երկու $_temp0 միջև միայն մեկ դատարկ վանդակ կա։ Այնտեղ $_temp1 դնելը անընդմեջ երեք կտա, ուստի նշված վանդակում պետք է լինի $_temp2։';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return '= նշանը նշանակում է, որ վանդակները միանման են։ Հարևան վանդակում $_temp0 է, ուստի նշված վանդակում էլ պետք է լինի $_temp1։';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return '× նշանը նշանակում է, որ վանդակները տարբեր են։ Հարևան վանդակում $_temp0 է, ուստի նշված վանդակում պետք է լինի $_temp1։';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'տողում',
      'other': 'սյունում',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return 'Այս $_temp0 արդեն 3 $_temp1 կա։ Մնացած վանդակներում պետք է լինի $_temp2։';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'տողը',
      'other': 'սյունը',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'տողի',
      'other': 'սյան',
    });
    return 'Այս $_temp0 կանոններով լրացնելու ցանկացած եղանակով նշված վանդակում հայտնվում է $_temp1։ Միասին մտածեք $_temp2 դատարկ վանդակների և նշանների մասին։';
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
