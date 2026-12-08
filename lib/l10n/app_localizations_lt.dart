// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get subtitle => 'Loginis galvosūkis su žvaigždėmis ir mėnuliais';

  @override
  String get play => 'Žaisti';

  @override
  String get continueGame => 'Tęsti';

  @override
  String get howToPlay => 'Kaip žaisti';

  @override
  String get ok => 'Gerai';

  @override
  String get back => 'Atgal';

  @override
  String level(int n) {
    return 'Lygis $n';
  }

  @override
  String playLevel(int n) {
    return 'Žaisti · Lygis $n';
  }

  @override
  String continueLevel(int n) {
    return 'Tęsti · Lygis $n';
  }

  @override
  String get levels => 'Lygiai';

  @override
  String get levelNotSolved => 'Dar neišspręsta';

  @override
  String get levelNoRecord =>
      'Šis lygis dar neturi rekordo. Išspręskite jį dar kartą ir pamatysite jį čia.';

  @override
  String get recordTime => 'Geriausias laikas';

  @override
  String get recordMoves => 'Mažiausiai ėjimų';

  @override
  String get recordNoHints => 'Be užuominų';

  @override
  String get yes => 'Taip';

  @override
  String get no => 'Ne';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get abandonTitle => 'Nebaigtas lygis';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Lygis $unfinished nebaigtas. Palikti jį ir atidaryti lygį $next? Nebaigto lygio pažanga bus prarasta.';
  }

  @override
  String get challenge => 'Iššūkis ✦';

  @override
  String get challengeBody =>
      'Šis lygis reikalauja šiek tiek daugiau mąstymo: gali tekti žiūrėti į visą eilutę ar stulpelį iš karto.';

  @override
  String get time => 'Laikas';

  @override
  String get moves => 'Ėjimai';

  @override
  String get levelLabel => 'Lygis';

  @override
  String get hints => 'Užuominos';

  @override
  String get winTitle => 'Galvosūkis išspręstas';

  @override
  String get nextLevel => 'Kitas lygis';

  @override
  String get mainMenu => 'Pagrindinis meniu';

  @override
  String get hint => 'Užuomina';

  @override
  String get hintTitle => 'Užuomina';

  @override
  String get hintMistakeTitle => 'Yra klaida';

  @override
  String get applyHint => 'Padėti';

  @override
  String get clearCell => 'Išvalyti';

  @override
  String get close => 'Uždaryti';

  @override
  String get undo => 'Atšaukti';

  @override
  String get restart => 'Iš naujo';

  @override
  String get rewind => 'Be klaidų';

  @override
  String get dust => 'Žvaigždžių dulkės';

  @override
  String get token => 'Žetonas';

  @override
  String get free => 'Nemokamai';

  @override
  String get shop => 'Parduotuvė';

  @override
  String get shopThemes => 'Temos';

  @override
  String get shopStars => 'Žvaigždės';

  @override
  String get shopMoons => 'Mėnuliai';

  @override
  String get shopColors => 'Spalvos';

  @override
  String get helpers => 'Pagalbininkai';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Užuomina',
      'undo': 'Atšaukti',
      'other': 'Be klaidų',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Parodo kitą žingsnį ir kodėl; jei lentoje yra klaida, pirmiausia ją.',
      'undo': 'Atšaukia paskutinį jūsų ėjimą.',
      'other': 'Grąžina lentą į paskutinę visiškai teisingą būseną ir atšaukia vėlesnius ėjimus.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Turite: $n';
  }

  @override
  String get all => 'Visi';

  @override
  String get confirmPurchase => 'Pirkimas';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Pirkti · $count × $name · dulkių: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name už žvaigždžių dulkes: $price. Patvirtinti?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Pridėta: $count × $name.';
  }

  @override
  String get colorFor => 'Spalva:';

  @override
  String get forStars => 'Žvaigždės';

  @override
  String get forMoons => 'Mėnuliai';

  @override
  String get usedOnStars => 'žvaigždėms';

  @override
  String get usedOnMoons => 'mėnuliams';

  @override
  String usedOn(String where) {
    return 'Naudojama $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'mėnuliams',
      'other': 'žvaigždėms',
    });
    return 'Ši spalva naudojama $_temp0. Žvaigždės ir mėnuliai negali būti tos pačios spalvos.';
  }

  @override
  String get inventory => 'Inventorius';

  @override
  String get inUse => 'Naudojama';

  @override
  String get owned => 'Jūsų';

  @override
  String get use => 'Naudoti';

  @override
  String buyFor(int price) {
    return 'Pirkti · žvaigždžių dulkių: $price';
  }

  @override
  String get bought => 'Nupirkta ir naudojama.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Išvaizda: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Naktis',
      'sunset': 'Saulėlydis',
      'ocean': 'Vandenynas',
      'forest': 'Miškas',
      'lavender': 'Levanda',
      'aurora': 'Šiaurės pašvaistė',
      'desert': 'Dykuma',
      'glacier': 'Ledynas',
      'nebula': 'Galaktika',
      'coral': 'Rifas',
      'midnight': 'Vidurnaktis',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Saulė',
      'nova': 'Kibirkštis',
      'polar': 'Šiaurinė',
      'vega': 'Vega',
      'halo': 'Aureolė',
      'aurora': 'Aušra',
      'comet': 'Kometa',
      'zenith': 'Zenitas',
      'ember': 'Žarija',
      'astra': 'Astra',
      'lyra': 'Lyra',
      'sirius': 'Sirijus',
      'dawn': 'Rytmetys',
      'pulse': 'Pulsas',
      'prism': 'Prizmė',
      'cosmos': 'Kosmosas',
      'flare': 'Liepsna',
      'arctic': 'Šaltis',
      'lotus': 'Lotosas',
      'ion': 'Jonas',
      'crown': 'Karūna',
      'echo': 'Aidas',
      'orbit': 'Orbita',
      'radiant': 'Spindesys',
      'solstice': 'Saulėgrįža',
      'mirage': 'Miražas',
      'nebula': 'Ūkas',
      'photon': 'Fotonas',
      'celeste': 'Dangus',
      'equinox': 'Lygiadienis',
      'lumen': 'Šviesa',
      'quasar': 'Kvazaras',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Pjautuvas',
      'dusk': 'Sutemos',
      'eclipse': 'Užtemimas',
      'tide': 'Potvynis',
      'selene': 'Pilnatis',
      'noctis': 'Tamsa',
      'crescent': 'Krateris',
      'velvet': 'Aksomas',
      'indigo': 'Nakties mėlis',
      'twilight': 'Vakaras',
      'dream': 'Sapnas',
      'misty': 'Ūkanotas',
      'opal': 'Opalas',
      'bluehour': 'Mėlynoji valanda',
      'iris': 'Vilkdalgis',
      'astral': 'Žvaigždėtas',
      'rosemoon': 'Rožinis mėnulis',
      'coral': 'Koralas',
      'blush': 'Raudonis',
      'amethyst': 'Ametistas',
      'lavender': 'Marmuras',
      'marine': 'Jūra',
      'lagoon': 'Įlanka',
      'mint': 'Vėjelis',
      'jade': 'Nefritas',
      'pearl': 'Perlas',
      'frost': 'Šerkšnas',
      'silver': 'Sidabras',
      'cloud': 'Medvilnė',
      'moonstone': 'Mėnulio akmuo',
      'horizon': 'Horizontas',
      'aether': 'Eteris',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Auksinė',
      'cb692f6': 'Purpurinė',
      'cfde047': 'Citrininė',
      'cfbbf24': 'Saulėgrąžų',
      'cf59e0b': 'Gintarinė',
      'cd97706': 'Medaus',
      'cfdba74': 'Persikų',
      'cfb923c': 'Mandarinų',
      'cf97316': 'Oranžinė',
      'cff8a5b': 'Lašišų',
      'cfb7185': 'Rožių',
      'cfda4af': 'Pudros rožinė',
      'cf472b6': 'Rožinė',
      'cf0abfc': 'Orchidėjų',
      'ce879f9': 'Fuksija',
      'cd8b4fe': 'Alyvinė',
      'cc084fc': 'Ametisto',
      'ca78bfa': 'Žibuoklių',
      'c8b5cf6': 'Vynuogių',
      'ca5b4fc': 'Debesų',
      'c818cf8': 'Žiemės',
      'c7c83fd': 'Vilkdalgių',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Ledo mėlyna',
      'c60a5fa': 'Dangaus mėlyna',
      'c38bdf8': 'Jūros',
      'c0ea5e9': 'Safyro',
      'c67e8f9': 'Akvamarino',
      'c22d3ee': 'Turkio',
      'c5eead4': 'Vandens žalia',
      'c2dd4bf': 'Lagūnos',
      'c14b8a6': 'Melsvai žalia',
      'c6ee7b7': 'Mėtų',
      'c86efac': 'Daigų',
      'ca3e635': 'Žaliųjų citrinų',
      'cbef264': 'Pistacijų',
      'cd9f99d': 'Arbatos žalia',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x žvaigždžių dulkės · Žiūrėti reklamą';

  @override
  String dustAdOffer(int dust) {
    return 'Žiūrėti reklamą +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Gavote žvaigždžių dulkių: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Atlygis padvigubintas: žvaigždžių dulkių +$dust.';
  }

  @override
  String get adUnavailable =>
      'Reklamos dabar nepavyko įkelti. Bandykite vėl po kurio laiko.';

  @override
  String get privacyOptions => 'Privatumo parinktys';

  @override
  String get notEnoughDust =>
      'Neturite pakankamai žvaigždžių dulkių. Spręskite lygius, kad gautumėte daugiau.';

  @override
  String get noMistakes => 'Klaidų nėra, jūsų lenta teisingame kelyje.';

  @override
  String get alreadyChecked =>
      'Šią lentą jau patikrinote. Pirmiausia atlikite naują ėjimą.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Žvaigždžių dulkių: $dust · Užuominos: $hintTokens · Atšaukimai: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Užuominos +$hints, Atšaukimai +$undos';
  }

  @override
  String get settings => 'Nustatymai';

  @override
  String get sfxVolume => 'Garso efektai';

  @override
  String get darkTheme => 'Tamsi tema';

  @override
  String get vibration => 'Vibracija';

  @override
  String get language => 'Kalba';

  @override
  String get languageSoon => 'Netrukus';

  @override
  String get backToMenu => 'Grįžti į pagrindinį meniu';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versija $version';
  }

  @override
  String get tutorial => 'Mokymas';

  @override
  String get openTutorial => 'Atidaryti mokymą';

  @override
  String get skip => 'Praleisti';

  @override
  String get start => 'Pradėti';

  @override
  String get tutorialWrong => 'Dar ne, palieskite dar kartą.';

  @override
  String get tutorialWell => 'Puiku!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Palieskite ir padėkite',
      'pair': 'Daugiausia du greta',
      'lineFull': 'Pusė žvaigždžių, pusė mėnulių',
      'constraint': 'Ženklai = ir ×',
      'other': 'Jūs pasiruošę!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Kiekvienas palietimas keičia langelį: tuščias → žvaigždė → mėnulis. Padėkite žvaigždę į šviečiantį langelį.',
      'pair': 'Eilutėje ar stulpelyje negali būti trijų vienodų simbolių greta. Jei įstrigote, padės Užuomina: paspauskite mygtuką Užuomina apačioje.',
      'lineFull': 'Kiekvienoje eilutėje ir stulpelyje yra 3 žvaigždės ir 3 mėnuliai. Į šią eilutę per klaidą pateko ketvirtas mėnulis. Atšaukti atšaukia paskutinį jūsų ėjimą: paspauskite mygtuką Atšaukti.',
      'constraint': 'Ženklu = sujungti langeliai yra vienodi, ženklu × sujungti skirtingi. Dviejuose paskutiniuose jūsų ėjimuose yra klaida. Be klaidų grąžina lentą į paskutinę visiškai teisingą būseną: paspauskite mygtuką Be klaidų.',
      'other': 'Kiekvieną galvosūkį galima išspręsti vien logika, be spėliojimo. Užuomina, Atšaukti ir Be klaidų yra su jumis kiekviename lygyje. Smagaus žaidimo!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Užuomina rodo kitą žingsnį ir kodėl: šalia dviejų pažymėtų mėnulių negali būti trečio. Padėkite žvaigždę į šviečiantį langelį.',
      'lineFull': 'Mėnulis atšauktas. Eilutėje jau yra 3 mėnuliai; kas turi būti paskutiniame langelyje?',
      'constraint': 'Klaidingi ėjimai atšaukti. Gretimas langelis yra mėnulis, o tarp jų yra =; kas turi būti šviečiančiame langelyje?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Pagalbininkai ir atlygiai';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Kiekviename lygyje nemokamai turite: užuominos $hints, atšaukimai $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Kas $every lygių pirmas išsprendimas duoda užuominų +$hints ir atšaukimų +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Kai baigiasi nemokami panaudojimai ir žetonai, pagalbininkai kainuoja žvaigždžių dulkes: užuomina $hint, atšaukimas $undo, Be klaidų $rewind. Galite juos įsigyti ir iš anksto parduotuvės skirtuke Pagalbininkai.';
  }

  @override
  String get helperRuleCheck =>
      'Be klaidų netikrina tos pačios lentos du kartus; prieš naudodami vėl atlikite naują ėjimą.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Pirmas naujo lygio išsprendimas duoda žvaigždžių dulkių: $reward, o be užuominų dar +$bonus. Iššūkiai duoda $multiplier× daugiau.';
  }

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statSolved => 'Išspręsta';

  @override
  String get statBest => 'Geriausias laikas';

  @override
  String get statAverage => 'Vidurkis';

  @override
  String get statNoHints => 'Išspręsta be užuominų';

  @override
  String get statLevel => 'Dabartinis lygis';

  @override
  String get statTotal => 'Bendras laikas';

  @override
  String get statHintsUsed => 'Panaudotos užuominos';

  @override
  String get statFewestMoves => 'Mažiausiai ėjimų';

  @override
  String get statAverageMoves => 'Vidutiniškai ėjimų';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Naujas rekordas!';

  @override
  String get record => 'Rekordas';

  @override
  String get statsEmpty =>
      'Dar nėra išspręstų lygių. Statistika pasirodys čia po pirmojo lygio.';

  @override
  String get rule1 =>
      'Į kiekvieną langelį padėkite žvaigždę arba mėnulį. Kiekvienas palietimas jį keičia: tuščias → žvaigždė → mėnulis → tuščias.';

  @override
  String get rule2 =>
      'Eilutėje ar stulpelyje greta gali būti daugiausia du vienodi simboliai.';

  @override
  String get rule3 =>
      'Kiekvienoje eilutėje ir stulpelyje yra 3 žvaigždės ir 3 mėnuliai.';

  @override
  String get rule4 =>
      'Ženklu = sujungti langeliai turi būti vienodi, ženklu × sujungti skirtingi.';

  @override
  String get rule5 =>
      'Kiekvieną galvosūkį galima išspręsti vien logika, be spėliojimo. Jei įstrigote, Užuomina parodys kitą žingsnį ir kodėl.';

  @override
  String get hintThreeInARow =>
      'Trys vienodi simboliai negali būti greta. Pakeiskite vieną iš pažymėtų langelių.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'oje eilutėje',
      'other': 'ame stulpelyje',
    });
    return 'Kiekvienoje eilutėje ir stulpelyje turi būti 3 žvaigždės ir 3 mėnuliai. Pažymėt$_temp0 šio simbolio per daug.';
  }

  @override
  String get hintSameBroken =>
      'Ženklu = sujungtuose langeliuose turi būti tas pats simbolis.';

  @override
  String get hintDifferentBroken =>
      'Ženklu × sujungtuose langeliuose turi būti skirtingi simboliai.';

  @override
  String get hintWrongCell =>
      'Pažymėtas langelis neteisingas. Dabar jokia taisyklė nepažeista, bet su šiuo simboliu galvosūkio išspręsti neįmanoma. Išvalykite langelį.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    return 'Pažymėtame langelyje turi būti $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'žvaigždės',
      'other': 'mėnuliai',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    return 'Greta yra du simboliai: $_temp0. Trys vienodi iš eilės negalimi, todėl pažymėtame langelyje turi būti $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'žvaigždės',
      'other': 'mėnuliai',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    return 'Tarp dviejų vienodų simbolių ($_temp0) yra vienas tuščias langelis. Toks pat simbolis ten duotų tris iš eilės, todėl pažymėtame langelyje turi būti $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    return 'Ženklas = reiškia, kad abu langeliai vienodi. Gretimame langelyje yra $_temp0, todėl ir pažymėtame langelyje turi būti $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    return 'Ženklas × reiškia, kad langeliai skirtingi. Gretimame langelyje yra $_temp0, todėl pažymėtame langelyje turi būti $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Šioje eilutėje',
      'other': 'Šiame stulpelyje',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'žvaigždės',
      'other': 'mėnuliai',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždės',
      'other': 'mėnuliai',
    });
    return '$_temp0 jau yra 3 simboliai: $_temp1. Likusiuose langeliuose turi būti $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'šios eilutės',
      'other': 'šio stulpelio',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'eilutės',
      'other': 'stulpelio',
    });
    return 'Kiekvienas taisyklingas $_temp0 užpildymo būdas į pažymėtą langelį įdeda: $_temp1. Apgalvokite $_temp2 tuščius langelius ir ženklus kartu.';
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
