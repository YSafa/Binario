// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Somali (`so`).
class AppLocalizationsSo extends AppLocalizations {
  AppLocalizationsSo([String locale = 'so']) : super(locale);

  @override
  String get subtitle => 'Halxidaal macquul ah oo xiddigo iyo dayaxyo leh';

  @override
  String get play => 'Ciyaar';

  @override
  String get continueGame => 'Sii wad';

  @override
  String get howToPlay => 'Sida loo ciyaaro';

  @override
  String get ok => 'Haye';

  @override
  String get back => 'Dib u noqo';

  @override
  String level(int n) {
    return 'Heerka $n';
  }

  @override
  String playLevel(int n) {
    return 'Ciyaar · Heerka $n';
  }

  @override
  String continueLevel(int n) {
    return 'Sii wad · Heerka $n';
  }

  @override
  String get levels => 'Heerarka';

  @override
  String get levelNotSolved => 'Weli lama xallin';

  @override
  String get levelNoRecord =>
      'Heerkan weli rikoor ma laha. Mar kale xalli si aad halkan ugu aragto.';

  @override
  String get recordTime => 'Waqtiga ugu fiican';

  @override
  String get recordMoves => 'Tallaabooyinka ugu yar';

  @override
  String get recordNoHints => 'Tilmaan la\'aan';

  @override
  String get yes => 'Haa';

  @override
  String get no => 'Maya';

  @override
  String get cancel => 'Jooji';

  @override
  String get abandonTitle => 'Heer aan dhammaan';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Heerka $unfinished ma dhammaan. Ma ka tagaysaa oo ma furaysaa heerka $next? Horumarka heerka aan dhammaan wuu lumi doonaa.';
  }

  @override
  String get challenge => 'Tartan ✦';

  @override
  String get challengeBody =>
      'Heerkan wuxuu u baahan yahay feker yar oo dheeraad ah: waxaa laga yaabaa inaad mar wada eegto saf ama tiir dhan.';

  @override
  String get time => 'Waqti';

  @override
  String get moves => 'Tallaabooyin';

  @override
  String get levelLabel => 'Heer';

  @override
  String get hints => 'Tilmaamo';

  @override
  String get winTitle => 'Halxidaalka waa la xalliyay';

  @override
  String get nextLevel => 'Heerka xiga';

  @override
  String get mainMenu => 'Liiska ugu weyn';

  @override
  String get hint => 'Tilmaan';

  @override
  String get hintTitle => 'Tilmaan';

  @override
  String get hintMistakeTitle => 'Khalad baa jira';

  @override
  String get applyHint => 'Dhig';

  @override
  String get clearCell => 'Tirtir';

  @override
  String get close => 'Xir';

  @override
  String get undo => 'Ka noqo';

  @override
  String get restart => 'Dib u bilow';

  @override
  String get rewind => 'Khalad la\'aan';

  @override
  String get dust => 'Boodhka xiddigaha';

  @override
  String get token => 'Calaamad';

  @override
  String get free => 'Bilaash';

  @override
  String get shop => 'Dukaan';

  @override
  String get shopThemes => 'Mawduucyo';

  @override
  String get shopStars => 'Xiddigo';

  @override
  String get shopMoons => 'Dayaxyo';

  @override
  String get shopColors => 'Midabyo';

  @override
  String get helpers => 'Caawiyeyaal';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Tilmaan',
      'undo': 'Ka noqo',
      'other': 'Khalad la\'aan',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Wuxuu tusaa tallaabada xigta iyo sababta; haddii looxa khalad ku jiro, kaas marka hore.',
      'undo': 'Wuxuu ka noqdaa tallaabadaadii ugu dambeysay.',
      'other': 'Wuxuu looxa ku celiyaa markii ugu dambeysay ee uu gebi ahaanba saxsanaa, wuxuuna ka noqdaa tallaabooyinkii ka dambeeyay.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Waxaad haysataa: $n';
  }

  @override
  String get all => 'Dhammaan';

  @override
  String get confirmPurchase => 'Iibsasho';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Iibso · $count × $name · boodh: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name oo lagu iibsanayo boodhka xiddigaha: $price. Ma xaqiijinaysaa?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Waa lagu daray: $count × $name.';
  }

  @override
  String get colorFor => 'Midab:';

  @override
  String get forStars => 'Xiddigo';

  @override
  String get forMoons => 'Dayaxyo';

  @override
  String get usedOnStars => 'xiddigaha';

  @override
  String get usedOnMoons => 'dayaxyada';

  @override
  String usedOn(String where) {
    return 'Waxaa loo isticmaalaa $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'dayaxyada',
      'other': 'xiddigaha',
    });
    return 'Midabkan waxaa loo isticmaalaa $_temp0. Xiddigaha iyo dayaxyada ma yeelan karaan isku midab.';
  }

  @override
  String get inventory => 'Kayd';

  @override
  String get inUse => 'La isticmaalayo';

  @override
  String get owned => 'Adigaa leh';

  @override
  String get use => 'Isticmaal';

  @override
  String buyFor(int price) {
    return 'Iibso · boodhka xiddigaha: $price';
  }

  @override
  String get bought => 'Waa la iibsaday waana la isticmaalayaa.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Muuqaal: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Habeen',
      'sunset': 'Qorrax dhac',
      'ocean': 'Badweyn',
      'forest': 'Kayn',
      'lavender': 'Lavender',
      'aurora': 'Iftiinka waqooyi',
      'desert': 'Lama degaan',
      'glacier': 'Baraf weyn',
      'nebula': 'Galaxy',
      'coral': 'Shacab badeed',
      'midnight': 'Saqdhexe',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Qorrax',
      'nova': 'Dhimbiil',
      'polar': 'Xiddigta waqooyi',
      'vega': 'Vega',
      'halo': 'Goobo iftiin',
      'aurora': 'Waaberi',
      'comet': 'Xiddig dabo leh',
      'zenith': 'Sare',
      'ember': 'Dhuxul',
      'astra': 'Astra',
      'lyra': 'Kaban',
      'sirius': 'Sirius',
      'dawn': 'Arooryo',
      'pulse': 'Garaac',
      'prism': 'Prism',
      'cosmos': 'Koon',
      'flare': 'Olol',
      'arctic': 'Qabow',
      'lotus': 'Lotus',
      'ion': 'Ion',
      'crown': 'Taaj',
      'echo': 'Dhawaaq',
      'orbit': 'Wareeg',
      'radiant': 'Dhalaal',
      'solstice': 'Qorrax joogsi',
      'mirage': 'Dhalanteed',
      'nebula': 'Ciir',
      'photon': 'Foton',
      'celeste': 'Cir',
      'equinox': 'Sinnaanta',
      'lumen': 'Iftiin',
      'quasar': 'Quasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Bil cusub',
      'dusk': 'Fiid',
      'eclipse': 'Qabsasho',
      'tide': 'Mawjad',
      'selene': 'Dayax buuxa',
      'noctis': 'Mugdi',
      'crescent': 'Godka',
      'velvet': 'Maqmal',
      'indigo': 'Buluug habeen',
      'twilight': 'Galab',
      'dream': 'Riyo',
      'misty': 'Ceeryaamo',
      'opal': 'Opal',
      'bluehour': 'Saacadda buluugga',
      'iris': 'Iris',
      'astral': 'Xiddigle',
      'rosemoon': 'Dayax ubax',
      'coral': 'Shacab',
      'blush': 'Casaan',
      'amethyst': 'Amethyst',
      'lavender': 'Marmar',
      'marine': 'Bad',
      'lagoon': 'Gacan',
      'mint': 'Neecaw',
      'jade': 'Jade',
      'pearl': 'Luul',
      'frost': 'Dhedo baraf',
      'silver': 'Lacag',
      'cloud': 'Suuf',
      'moonstone': 'Dhagaxa dayaxa',
      'horizon': 'Jiifka',
      'aether': 'Ether',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Dahab',
      'cb692f6': 'Guduud',
      'cfde047': 'Liin dhanaan',
      'cfbbf24': 'Gabbal-raac',
      'cf59e0b': 'Cambar',
      'cd97706': 'Malab',
      'cfdba74': 'Khoukh',
      'cfb923c': 'Mandariin',
      'cf97316': 'Oranji',
      'cff8a5b': 'Salmon',
      'cfb7185': 'Ubax',
      'cfda4af': 'Casaan khafiif',
      'cf472b6': 'Basali',
      'cf0abfc': 'Orkiid',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Lilac',
      'cc084fc': 'Amethyst',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Canab',
      'ca5b4fc': 'Daruur',
      'c818cf8': 'Periwinkle',
      'c7c83fd': 'Iris',
      'c6366f1': 'Nili',
      'c93c5fd': 'Buluug baraf',
      'c60a5fa': 'Buluug cir',
      'c38bdf8': 'Bad',
      'c0ea5e9': 'Sapphire',
      'c67e8f9': 'Aquamarine',
      'c22d3ee': 'Firuus',
      'c5eead4': 'Cagaar biyood',
      'c2dd4bf': 'Laguun',
      'c14b8a6': 'Cagaar buluug',
      'c6ee7b7': 'Naanac',
      'c86efac': 'Biqil',
      'ca3e635': 'Liin',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Cagaar shaah',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x boodhka xiddigaha · Daawo xayeysiis';

  @override
  String dustAdOffer(int dust) {
    return 'Daawo xayeysiis +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Waxaad heshay boodhka xiddigaha: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Abaalmarinta waa la labanlaabay: boodhka xiddigaha +$dust.';
  }

  @override
  String get adUnavailable =>
      'Xayeysiiska hadda lama soo dejin karo. Mar kale isku day wax yar kadib.';

  @override
  String get privacyOptions => 'Doorashooyinka qarsoodiga';

  @override
  String get notEnoughDust =>
      'Boodhka xiddigaha kuguma filna. Xalli heerar si aad u hesho wax badan.';

  @override
  String get noMistakes =>
      'Khalad ma jiro, looxaagu waddo sax ah buu ku socdaa.';

  @override
  String get alreadyChecked =>
      'Looxan horay ayaad u hubisay. Marka hore samee tallaabo cusub.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Boodhka xiddigaha: $dust · Tilmaamo: $hintTokens · Ka noqosho: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Tilmaamo +$hints, Ka noqosho +$undos';
  }

  @override
  String get settings => 'Dejinta';

  @override
  String get sfxVolume => 'Saameynta codka';

  @override
  String get darkTheme => 'Mawduuc madow';

  @override
  String get vibration => 'Gariir';

  @override
  String get language => 'Luqad';

  @override
  String get languageSoon => 'Dhowaan';

  @override
  String get backToMenu => 'Ku noqo liiska ugu weyn';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Nooca $version';
  }

  @override
  String get tutorial => 'Hage';

  @override
  String get openTutorial => 'Fur hagaha';

  @override
  String get skip => 'Ka bood';

  @override
  String get start => 'Bilow';

  @override
  String get tutorialWrong => 'Weli maya, mar kale taabo.';

  @override
  String get tutorialWell => 'Aad u fiican!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Taabo si aad u dhigto',
      'pair': 'Ugu badnaan laba is ag taal',
      'lineFull': 'Kala bar xiddigo, kala bar dayaxyo',
      'constraint': 'Calaamadaha = iyo ×',
      'other': 'Diyaar baad tahay!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Taabasho kasta oo sanduuq ah way beddeshaa: madhan → xiddig → dayax. Xiddig dhig sanduuqa dhalaalaya.',
      'pair': 'Saf ama tiir gudihiisa saddex calaamadood oo isku mid ah isma agi karaan. Haddii aad xayirantahay, Tilmaan ayaa ku caawinaysa: riix badhanka Tilmaan ee hoose.',
      'lineFull': 'Saf kasta iyo tiir kasta waxay leeyihiin 3 xiddig iyo 3 dayax. Safkan waxaa si khalad ah loogu daray dayax afraad. Ka noqo wuxuu ka noqdaa tallaabadaadii ugu dambeysay: riix badhanka Ka noqo.',
      'constraint': 'Sanduuqyada lagu xiray = waa isku mid, kuwa lagu xiray × way kala duwan yihiin. Labadaada tallaabo ee ugu dambeeyay khalad baa ku jira. Khalad la\'aan wuxuu looxa ku celiyaa markii ugu dambeysay ee uu gebi ahaanba saxsanaa: riix badhanka Khalad la\'aan.',
      'other': 'Halxidaal kasta waxaa lagu xalliyaa caqli kaliya, mala-awaal la\'aan. Tilmaan, Ka noqo iyo Khalad la\'aan heer kasta way kula jiraan. Ku raaxayso!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Tilmaan wuxuu tusaa tallaabada xigta iyo sababta: dayax saddexaad ma dhinac istaagi karo labada dayax ee la calaamadeeyay. Xiddig dhig sanduuqa dhalaalaya.',
      'lineFull': 'Dayaxa waa laga noqday. Safku horey ayuu u leeyahay 3 dayax; maxaa gala sanduuqa ugu dambeeya?',
      'constraint': 'Tallaabooyinkii khaldanaa waa laga noqday. Sanduuqa dariska ah waa dayax, dhexdoodana waxaa ah =; maxaa gala sanduuqa dhalaalaya?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Caawiyeyaal iyo abaalmarinno';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Heer kasta waxaad bilaash ku haysataa: tilmaamo $hints, ka noqosho $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return '$every heer kasta, xalka koowaad wuxuu ku siiyaa tilmaamo +$hints iyo ka noqosho +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Marka isticmaalka bilaashka ah iyo calaamadaha dhammaadaan, caawiyeyaashu waxay ku kacaan boodhka xiddigaha: tilmaan $hint, ka noqosho $undo, Khalad la\'aan $rewind. Sidoo kale waad iibsan kartaa horay qaybta Caawiyeyaal ee dukaanka.';
  }

  @override
  String get helperRuleCheck =>
      'Khalad la\'aan ma hubiyo isla looxa laba jeer; samee tallaabo cusub ka hor intaadan mar kale isticmaalin.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Xallinta koowaad ee heer cusub waxay bixisaa boodhka xiddigaha: $reward, iyo +$bonus dheeraad ah tilmaan la\'aan. Tartamadu waxay bixiyaan $multiplier jeer in ka badan.';
  }

  @override
  String get statsTitle => 'Tirakoob';

  @override
  String get statSolved => 'La xalliyay';

  @override
  String get statBest => 'Waqtiga ugu fiican';

  @override
  String get statAverage => 'Celcelis';

  @override
  String get statNoHints => 'Lagu xalliyay tilmaan la\'aan';

  @override
  String get statLevel => 'Heerka hadda';

  @override
  String get statTotal => 'Waqtiga guud';

  @override
  String get statHintsUsed => 'Tilmaamaha la isticmaalay';

  @override
  String get statFewestMoves => 'Tallaabooyinka ugu yar';

  @override
  String get statAverageMoves => 'Celceliska tallaabooyinka';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (H$level)';
  }

  @override
  String get newRecord => 'Rikoor cusub!';

  @override
  String get record => 'Rikoor';

  @override
  String get statsEmpty =>
      'Weli heer lama xallin. Tirakoobkaagu halkan ayuu ka muuqan doonaa heerka koowaad kadib.';

  @override
  String get rule1 =>
      'Sanduuq kasta ku dhig xiddig ama dayax. Taabasho kasta way beddeshaa: madhan → xiddig → dayax → madhan.';

  @override
  String get rule2 =>
      'Saf ama tiir gudihiisa ugu badnaan laba calaamadood oo isku mid ah ayaa is ag istaagi kara.';

  @override
  String get rule3 =>
      'Saf kasta iyo tiir kasta waxay leeyihiin 3 xiddig iyo 3 dayax.';

  @override
  String get rule4 =>
      'Sanduuqyada lagu xiray = waa inay isku mid noqdaan, kuwa lagu xiray × waa inay kala duwanaadaan.';

  @override
  String get rule5 =>
      'Halxidaal kasta waxaa lagu xallin karaa caqli kaliya, mala-awaal la\'aan. Haddii aad xayirantahay, Tilmaan ayaa ku tusaya tallaabada xigta iyo sababta.';

  @override
  String get hintThreeInARow =>
      'Saddex calaamadood oo isku mid ah isma agi karaan. Beddel mid ka mid ah sanduuqyada la calaamadeeyay.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Safka',
      'other': 'Tiirka',
    });
    return 'Saf kasta iyo tiir kasta waa inay lahaadaan 3 xiddig iyo 3 dayax. $_temp0 la calaamadeeyay calaamaddan aad buu uga badan yahay.';
  }

  @override
  String get hintSameBroken =>
      'Sanduuqyada lagu xiray = waa inay lahaadaan isku calaamad.';

  @override
  String get hintDifferentBroken =>
      'Sanduuqyada lagu xiray × waa inay lahaadaan calaamado kala duwan.';

  @override
  String get hintWrongCell =>
      'Sanduuqa la calaamadeeyay waa khalad. Hadda xeer lama jebinayo, laakiin calaamaddan halxidaalka lama xallin karo. Tirtir sanduuqa.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    return 'Sanduuqa la calaamadeeyay waa inuu noqdaa $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'xiddigo',
      'other': 'dayaxyo',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    return 'Laba calaamadood ayaa is ag taagan: $_temp0. Saddex isku xigta lama oggola, sidaa darteed sanduuqa la calaamadeeyay waa inuu noqdaa $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'xiddigo',
      'other': 'dayaxyo',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    return 'Laba calaamadood oo isku mid ah ($_temp0) dhexdooda waxaa ku yaal hal meel bannaan oo keliya. Isla calaamaddaas halkaas waxay samayn lahayd saddex isku xigta, sidaa darteed sanduuqa la calaamadeeyay waa inuu noqdaa $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    return 'Calaamadda = waxay ka dhigan tahay in labada sanduuq ay isku mid yihiin. Dariskiisu waa $_temp0, sidaa darteed sanduuqa la calaamadeeyay sidoo kale waa inuu noqdaa $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    return 'Calaamadda × waxay ka dhigan tahay in labada sanduuq ay kala duwan yihiin. Dariskiisu waa $_temp0, sidaa darteed sanduuqa la calaamadeeyay waa inuu noqdaa $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Safkan',
      'other': 'Tiirkan',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'xiddigo',
      'other': 'dayaxyo',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddigo',
      'other': 'dayaxyo',
    });
    return '$_temp0 horey ayuu u leeyahay 3 calaamadood: $_temp1. Sanduuqyada haray waa inay noqdaan $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'safkan',
      'other': 'tiirkan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'safka',
      'other': 'tiirka',
    });
    return 'Hab kasta oo $_temp0 loogu buuxiyo xeerarka wuxuu sanduuqa la calaamadeeyay ku ridaa: $_temp1. Ka fikir meelaha bannaan iyo calaamadaha $_temp2 si wadajir ah.';
  }

  @override
  String get daily => 'Halxidaalka maalinta';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Halxidaalka maalinta · $difficulty';
  }

  @override
  String get continueDaily => 'Sii wad halxidaalka maalinta';

  @override
  String todaysRanking(int rank) {
    return 'Kaalinta maanta · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Halxidaal cusub $time kadib';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours saac $minutes daq';
  }

  @override
  String get difficultyEasy => 'Fudud';

  @override
  String get difficultyMedium => 'Dhexdhexaad';

  @override
  String get difficultyHard => 'Adag';

  @override
  String get dailyLabel => 'Maalinle';

  @override
  String get dailyStartBody =>
      'Isku daygaaga koowaad oo keliya ayaa la xisaabiyaa. Saacaddu way istaagtaa marka aad ka maqan tahay halxidaalka.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Caawiyeyaasha halxidaalkan: Tilmaan ×$hints, Ka noqo ×$undos. Khalad la\'aan ma jiro.';
  }

  @override
  String get dailyStart => 'Bilow';

  @override
  String get dailyOfflineTitle => 'Internet ma jiro';

  @override
  String get dailyOfflineBody =>
      'Halxidaalka maalinta wuxuu u baahan yahay internet. Isku day mar kale marka aad khadka ku jirto.';

  @override
  String get dailyNotReady =>
      'Halxidaalka maanta wali diyaar ma aha. Isku day mar kale wax yar kadib.';

  @override
  String get dailyClosed =>
      'Halxidaalka maalintan waa xiran yahay. Kan xiga wuxuu bilaabmayaa 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Wax baa khaldamay. Isku day mar kale wax yar kadib.';

  @override
  String get dailyHelperUsedUp =>
      'Caawiyahan wuu dhammaaday halxidaalka maanta.';

  @override
  String get profileNameTitle => 'Magaca profile-ka';

  @override
  String profileNameBody(int min, int max) {
    return 'Dadka kale magacan ayay ku arkaan liiska hoggaamiyeyaasha. $min–$max xaraf ama tiro, hal meel bannaan erayada dhexdooda.';
  }

  @override
  String get profileNameHint => 'Magacaaga';

  @override
  String get profileNameInvalid => 'Magacani kuma habboona xeerarka.';

  @override
  String get save => 'Kaydi';

  @override
  String get dailySending => 'Natiijadaada waa la dirayaa…';

  @override
  String get dailySendFailed =>
      'Natiijadaada lama diri karin. Waa la diri doonaa marka aad khadka ku jirto.';

  @override
  String get retry => 'Isku day mar kale';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Kaalintaada: $rank ee $players';
  }

  @override
  String get leaderboard => 'Liiska hoggaamiyeyaasha';

  @override
  String get leaderboardToday => 'Maanta';

  @override
  String get leaderboardYesterday => 'Shalay';

  @override
  String get leaderboardNote => 'Maalintu waxay isbeddeshaa 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Cidna wali ma xallin.';

  @override
  String get leaderboardNotPlayed => 'Ma aadan xallin halxidaalka maalintan.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Abaalmarinta 3-da ugu sarreeya: $first / $second / $third boodhka xiddigaha';
  }

  @override
  String get streakTitle => 'Taxanaha maalinlaha';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n maalmood',
      one: '1 maalin',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Barafeyn: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Xalli halxidaalka maalinta maalin kasta si taxanahaagu u koro. Barafeyntu waxay badbaadisaa maalin aad seegtay, laakiin kuma darto taxanaha. $week maalmood kasta waxaad heleysaa +$bonus boodhka xiddigaha.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Xalli $solves halxidaal maalinle oo kale si aad u hesho barafeyn.';
  }

  @override
  String get streakFreezeFull =>
      'Barafeyntaadu waa buuxdaa. Mid cusub ayaa bilaabmaya marka aad mid isticmaasho.';

  @override
  String get prizeTitle => 'Hambalyo!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Waxaad gashay kaalinta #$rank halxidaalkii maalinta ee shalay! +$dust boodhka xiddigaha';
  }

  @override
  String get freezeName => 'Barafeynta taxanaha';

  @override
  String freezeInfo(int max) {
    return 'Waxay ilaalisaa taxanahaaga maalinlaha marka aad maalin seegto. Ugu badnaan $max ayaad haysan kartaa.';
  }

  @override
  String get freezeBuy => 'Iibso';

  @override
  String freezeConfirm(int price) {
    return 'Ma iibsanaysaa 1 barafeyn taxane $price boodhka xiddigaha?';
  }

  @override
  String get freezeBought => 'Barafeynta taxanaha waa la iibsaday.';

  @override
  String get profileName => 'Magaca profile-ka';

  @override
  String get change => 'Beddel';

  @override
  String freezeFull(int max) {
    return 'Ugu badnaan $max barafeyn ayaad haysan kartaa.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Ku xir';

  @override
  String get linkedGooglePlay => 'Waa ku xiran yahay';

  @override
  String get linkedGooglePlayDone =>
      'Profile-kaagu wuxuu ku xiran yahay Google Play. Ku xir telefoon cusub sidoo kale, magacaaga, taxanahaaga iyo horumarkaaguna way kula socon doonaan.';

  @override
  String get linkedGooglePlaySwitched =>
      'Waxaa loo beddelay profile-ka akoonkan Google Play.';

  @override
  String get linkFailed => 'Lagu xiri waayay Google Play. Isku day mar kale.';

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
  String get unlinkTitle => 'Ka furo Google Play?';

  @override
  String get unlinkBody =>
      'Horumarkaagu wuxuu ku harayaa telefoonkan; kaydka daruuraha, magacaaga iyo taxanahaagu waxay la joogayaan akoonka Google Play. Si aad akoon u beddesho, marka hore ku beddel akoonka app-ka Play Games, kadibna halkan mar kale taabo Ku xir.';

  @override
  String get unlink => 'Ka furo';

  @override
  String get unlinkDone => 'Google Play waa laga furay.';

  @override
  String get adFreeActive => 'Xayeysiis la\'aan';

  @override
  String get redeemCode => 'Isticmaal kood';

  @override
  String get redeemCodeBody =>
      'Qor koodka lagu siiyay. Kood kasta hal mar ayuu ku shaqeeyaa akoon kasta.';

  @override
  String get redeem => 'Isticmaal';

  @override
  String get codeInvalid => 'Koodkani sax ma aha. Hubi xarfaha.';

  @override
  String get codeAlreadyUsed => 'Horay ayaad u isticmaashay koodkan.';

  @override
  String get codeUsedUp => 'Koodkan waa la dhammeeyay.';

  @override
  String get codeExpired => 'Koodkan waqtigiisu wuu dhacay.';

  @override
  String get codeOffline => 'Isticmaalka kood wuxuu u baahan yahay internet.';

  @override
  String get codeRedeemed => 'Koodka waa la isticmaalay';

  @override
  String codeRewardDust(int dust) {
    return '+$dust boodhka xiddigaha';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Xayeysiisyada waa la saaray';

  @override
  String codeRewardItem(String name) {
    return 'Cusub: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Wax kasta oo koodkani bixiyo horay ayaad u haysataa.';

  @override
  String get codeAdFreeLinkTip =>
      'Ku xir Google Play (Dejinta), ciyaar xayeysiis la\'aan ah ayaa kula raacaysa telefoon cusub.';

  @override
  String get shopDust => 'Boodh';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString boodhka xiddigaha';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ka badan';
  }

  @override
  String get removeAds => 'Ka saar xayeysiisyada';

  @override
  String get removeAdsBody =>
      'Xayeysiis dambe ma jiro heerarka dhexdooda. Wuxuu la joogayaa akoonkaaga Google, xitaa telefoon cusub.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString boodhka xiddigaha ayaa lagu daray.';
  }

  @override
  String get storePending =>
      'Lacag bixintu way sugaysaa. Waa lagu dari doonaa isla marka ay dhammaato.';

  @override
  String get storeFailed => 'Iibsigu ma dhicin. Isku day mar kale.';

  @override
  String get storeUnavailable =>
      'Iibsashadu hadda lama heli karo. Hubi in Google Play Store la rakibay oo la cusbooneysiiyay.';

  @override
  String get dailyReminder => 'Xusuusin maalinle';

  @override
  String get reminderTitle => 'Halxidaal maalinle oo cusub ayaa diyaar ah';

  @override
  String get reminderBody => 'Halxidaalka maanta ayaa ku sugaya.';

  @override
  String reminderBodyStreak(int count) {
    return 'Sii wad taxanahaaga $count maalmood!';
  }

  @override
  String get reminderAskTitle => 'Berri ma ku xusuusinnaa?';

  @override
  String get reminderAskBody =>
      'Waxaan kuu diri karnaa ogeysiis marka halxidaalka maalinta xiga diyaar noqdo. Waad ka dami kartaa Dejinta wakhti kasta.';

  @override
  String get reminderAskYes => 'Haa, i xusuusi';

  @override
  String get reminderAskNo => 'Hadda maya';

  @override
  String get reminderDenied =>
      'Ogeysiisyada app-kan waa dansan yihiin. Waxaad ku oggolaan kartaa dejinta telefoonka.';

  @override
  String get cloudSaveTitle => 'Kayd daruur ah ayaa la helay';

  @override
  String get cloudSaveBody =>
      'Akoonkan Google Play wuxuu kaydsan yahay horumar kale. Kee baad rabtaa inaad haysato? Ka kale waa la beddelayaa.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Daruur: Heerka $level · $dust boodhka xiddigaha';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Telefoonkan: Heerka $level · $dust boodhka xiddigaha';
  }

  @override
  String get cloudSaveUseCloud => 'Daruur';

  @override
  String get cloudSaveUsePhone => 'Telefoonkan';

  @override
  String cloudSaveRestored(int level) {
    return 'Kaydka daruuraha waa la soo raray: Heerka $level.';
  }

  @override
  String get deleteAccount => 'Tirtir akoonkayga';

  @override
  String get deleteAccountTitle => 'Ma tirtiraysaa akoonkaaga?';

  @override
  String get deleteAccountBody =>
      'Magaca profile-kaaga, taxanahaaga, kaydka daruuraha iyo safafkaaga liiska hoggaamiyeyaasha waa la tirtirayaa. Horumarka heerarka iyo boodhka xiddigaha waxay ku harayaan telefoonkan. Tan dib looma celin karo.';

  @override
  String get deleteAccountDone => 'Akoonkaaga waa la tirtiray.';

  @override
  String get delete => 'Tirtir';

  @override
  String dailyServerError(String code) {
    return 'Wax baa ka khaldamay server-ka ($code). Isku day mar kale wax yar kadib.';
  }
}
