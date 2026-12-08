// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get subtitle => 'Un casse-tête logique d\'étoiles et de lunes';

  @override
  String get play => 'Jouer';

  @override
  String get continueGame => 'Continuer';

  @override
  String get howToPlay => 'Comment jouer';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Retour';

  @override
  String level(int n) {
    return 'Niveau $n';
  }

  @override
  String playLevel(int n) {
    return 'Jouer · Niveau $n';
  }

  @override
  String continueLevel(int n) {
    return 'Continuer · Niveau $n';
  }

  @override
  String get levels => 'Niveaux';

  @override
  String get levelNotSolved => 'Pas encore résolu';

  @override
  String get levelNoRecord =>
      'Pas encore de record pour ce niveau. Résous-le à nouveau pour en voir un ici.';

  @override
  String get recordTime => 'Meilleur temps';

  @override
  String get recordMoves => 'Moins de coups';

  @override
  String get recordNoHints => 'Sans indice';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get cancel => 'Annuler';

  @override
  String get abandonTitle => 'Niveau en cours';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Le niveau $unfinished n\'est pas terminé. Le quitter et ouvrir le niveau $next ? Ta progression dans le niveau en cours sera perdue.';
  }

  @override
  String get challenge => 'Défi ✦';

  @override
  String get challengeBody =>
      'Ce niveau demande un peu plus de réflexion : il faudra peut-être regarder une ligne ou une colonne entière d\'un coup.';

  @override
  String get time => 'Temps';

  @override
  String get moves => 'Coups';

  @override
  String get levelLabel => 'Niveau';

  @override
  String get hints => 'Indices';

  @override
  String get winTitle => 'Casse-tête résolu';

  @override
  String get nextLevel => 'Niveau suivant';

  @override
  String get mainMenu => 'Menu principal';

  @override
  String get hint => 'Indice';

  @override
  String get hintTitle => 'Indice';

  @override
  String get hintMistakeTitle => 'Il y a une erreur';

  @override
  String get applyHint => 'Placer';

  @override
  String get clearCell => 'Effacer';

  @override
  String get close => 'Fermer';

  @override
  String get undo => 'Annuler';

  @override
  String get restart => 'Recommencer';

  @override
  String get rewind => 'Sans faute';

  @override
  String get dust => 'Poussière d\'étoiles';

  @override
  String get token => 'Jeton';

  @override
  String get free => 'Gratuit';

  @override
  String get shop => 'Boutique';

  @override
  String get shopThemes => 'Thèmes';

  @override
  String get shopStars => 'Étoiles';

  @override
  String get shopMoons => 'Lunes';

  @override
  String get shopColors => 'Couleurs';

  @override
  String get helpers => 'Aides';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Indice',
      'undo': 'Annuler',
      'other': 'Sans faute',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Montre l\'étape suivante et pourquoi ; s\'il y a une erreur sur la grille, d\'abord celle-ci.',
      'undo': 'Annule ton dernier coup.',
      'other': 'Ramène la grille au dernier moment où elle était entièrement juste et annule les coups suivants.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'En stock : $n';
  }

  @override
  String get all => 'Tout';

  @override
  String get confirmPurchase => 'Achat';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Acheter · $count × $name · $price poussière';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name pour $price poussière d\'étoiles. Confirmer ?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name ajouté(s).';
  }

  @override
  String get colorFor => 'Couleur :';

  @override
  String get forStars => 'Étoiles';

  @override
  String get forMoons => 'Lunes';

  @override
  String get usedOnStars => 'sur les étoiles';

  @override
  String get usedOnMoons => 'sur les lunes';

  @override
  String usedOn(String where) {
    return 'Utilisée $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'lunes',
      'other': 'étoiles',
    });
    return 'Cette couleur est utilisée sur les $_temp0. Les étoiles et les lunes ne peuvent pas avoir la même couleur.';
  }

  @override
  String get inventory => 'Inventaire';

  @override
  String get inUse => 'Utilisé';

  @override
  String get owned => 'Acquis';

  @override
  String get use => 'Utiliser';

  @override
  String buyFor(int price) {
    return 'Acheter · $price poussière d\'étoiles';
  }

  @override
  String get bought => 'Acheté et utilisé.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Apparence : $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Nuit',
      'sunset': 'Coucher de soleil',
      'ocean': 'Océan',
      'forest': 'Forêt',
      'lavender': 'Lavande',
      'aurora': 'Aurore boréale',
      'desert': 'Désert',
      'glacier': 'Glacier',
      'nebula': 'Galaxie',
      'coral': 'Récif',
      'midnight': 'Minuit',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Soleil',
      'nova': 'Éclat',
      'polar': 'Polaire',
      'vega': 'Véga',
      'halo': 'Halo',
      'aurora': 'Point du jour',
      'comet': 'Comète',
      'zenith': 'Zénith',
      'ember': 'Braise',
      'astra': 'Astra',
      'lyra': 'Lyre',
      'sirius': 'Sirius',
      'dawn': 'Aube',
      'pulse': 'Pulsation',
      'prism': 'Prisme',
      'cosmos': 'Cosmos',
      'flare': 'Flamme',
      'arctic': 'Givre',
      'lotus': 'Lotus',
      'ion': 'Ion',
      'crown': 'Couronne',
      'echo': 'Écho',
      'orbit': 'Orbite',
      'radiant': 'Rayonnement',
      'solstice': 'Solstice',
      'mirage': 'Mirage',
      'nebula': 'Nébuleuse',
      'photon': 'Photon',
      'celeste': 'Ciel',
      'equinox': 'Équinoxe',
      'lumen': 'Lumière',
      'quasar': 'Quasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Croissant',
      'dusk': 'Crépuscule',
      'eclipse': 'Éclipse',
      'tide': 'Marée',
      'selene': 'Pleine lune',
      'noctis': 'Ténèbres',
      'crescent': 'Cratère',
      'velvet': 'Velours',
      'indigo': 'Bleu nuit',
      'twilight': 'Soir',
      'dream': 'Rêve',
      'misty': 'Brumeuse',
      'opal': 'Opale',
      'bluehour': 'Heure bleue',
      'iris': 'Iris',
      'astral': 'Étoilée',
      'rosemoon': 'Lune rose',
      'coral': 'Corail',
      'blush': 'Rougeur',
      'amethyst': 'Améthyste',
      'lavender': 'Marbre',
      'marine': 'Mer',
      'lagoon': 'Crique',
      'mint': 'Brise',
      'jade': 'Jade',
      'pearl': 'Perle',
      'frost': 'Gelée blanche',
      'silver': 'Argent',
      'cloud': 'Coton',
      'moonstone': 'Pierre de lune',
      'horizon': 'Horizon',
      'aether': 'Éther',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Or',
      'cb692f6': 'Pourpre',
      'cfde047': 'Citron',
      'cfbbf24': 'Tournesol',
      'cf59e0b': 'Ambre',
      'cd97706': 'Miel',
      'cfdba74': 'Pêche',
      'cfb923c': 'Mandarine',
      'cf97316': 'Orange',
      'cff8a5b': 'Saumon',
      'cfb7185': 'Rose',
      'cfda4af': 'Rose poudré',
      'cf472b6': 'Rose vif',
      'cf0abfc': 'Orchidée',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Lilas',
      'cc084fc': 'Améthyste',
      'ca78bfa': 'Violette',
      'c8b5cf6': 'Raisin',
      'ca5b4fc': 'Nuage',
      'c818cf8': 'Pervenche',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Bleu glacier',
      'c60a5fa': 'Bleu ciel',
      'c38bdf8': 'Mer',
      'c0ea5e9': 'Saphir',
      'c67e8f9': 'Aigue-marine',
      'c22d3ee': 'Turquoise',
      'c5eead4': 'Vert d\'eau',
      'c2dd4bf': 'Lagon',
      'c14b8a6': 'Bleu canard',
      'c6ee7b7': 'Menthe',
      'c86efac': 'Pousse',
      'ca3e635': 'Citron vert',
      'cbef264': 'Pistache',
      'cd9f99d': 'Vert thé',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x poussière d\'étoiles · Voir une pub';

  @override
  String dustAdOffer(int dust) {
    return 'Voir une pub +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Tu as gagné +$dust poussière d\'étoiles.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Récompense doublée : +$dust poussière d\'étoiles.';
  }

  @override
  String get adUnavailable =>
      'La pub n\'a pas pu se charger. Réessaie dans un moment.';

  @override
  String get privacyOptions => 'Options de confidentialité';

  @override
  String get notEnoughDust =>
      'Tu n\'as pas assez de poussière d\'étoiles. Résous des niveaux pour en gagner.';

  @override
  String get noMistakes => 'Aucune erreur, ta grille est sur la bonne voie.';

  @override
  String get alreadyChecked =>
      'Tu as déjà vérifié cette grille. Joue d\'abord un nouveau coup.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust poussière d\'étoiles · Indices : $hintTokens · Annuler : $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Indices +$hints, Annuler +$undos';
  }

  @override
  String get settings => 'Réglages';

  @override
  String get sfxVolume => 'Effets sonores';

  @override
  String get darkTheme => 'Thème sombre';

  @override
  String get vibration => 'Vibration';

  @override
  String get language => 'Langue';

  @override
  String get languageSoon => 'Bientôt';

  @override
  String get backToMenu => 'Retour au menu principal';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Version $version';
  }

  @override
  String get tutorial => 'Tutoriel';

  @override
  String get openTutorial => 'Ouvrir le tutoriel';

  @override
  String get skip => 'Passer';

  @override
  String get start => 'Commencer';

  @override
  String get tutorialWrong => 'Pas encore, touche une fois de plus.';

  @override
  String get tutorialWell => 'Bravo !';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Toucher pour placer',
      'pair': 'Pas plus de deux côte à côte',
      'lineFull': 'Moitié étoiles, moitié lunes',
      'constraint': 'Les signes = et ×',
      'other': 'Tu es prêt !',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Chaque toucher sur une case la change : vide → étoile → lune. Place une étoile dans la case qui brille.',
      'pair': 'Dans une ligne ou une colonne, trois symboles identiques ne peuvent pas se suivre. Si tu bloques, Indice t\'aide : appuie sur le bouton Indice en bas.',
      'lineFull': 'Chaque ligne et chaque colonne a 3 étoiles et 3 lunes. Une quatrième lune a été placée par erreur dans cette ligne. Annuler annule ton dernier coup : appuie sur le bouton Annuler.',
      'constraint': 'Les cases reliées par = sont identiques, celles reliées par × sont différentes. Tes deux derniers coups contiennent une erreur. Sans faute ramène la grille au dernier moment où elle était entièrement juste : appuie sur le bouton Sans faute.',
      'other': 'Chaque casse-tête se résout par la seule logique, sans deviner. Indice, Annuler et Sans faute t\'accompagnent à chaque niveau. Amuse-toi bien !',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Indice montre l\'étape suivante et pourquoi : une troisième lune ne peut pas aller à côté des deux lunes marquées. Place une étoile dans la case qui brille.',
      'lineFull': 'La lune a été annulée. La ligne a déjà 3 lunes ; que faut-il dans la dernière case ?',
      'constraint': 'Les mauvais coups ont été annulés. La case voisine est une lune et il y a un = entre elles ; que faut-il dans la case qui brille ?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Aides et récompenses';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'À chaque niveau, tu as gratuitement : indices $hints, annuler $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Tous les $every niveaux, la première résolution te rapporte indices +$hints et annuler +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Quand tes aides gratuites et tes jetons sont épuisés, les aides coûtent de la poussière d\'étoiles : indice $hint, annuler $undo, Sans faute $rewind. Tu peux aussi les acheter à l\'avance dans l\'onglet Aides de la boutique.';
  }

  @override
  String get helperRuleCheck =>
      'Sans faute ne vérifie pas deux fois la même grille ; joue un nouveau coup avant de l\'utiliser à nouveau.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Résoudre un nouveau niveau pour la première fois rapporte $reward poussière d\'étoiles, et +$bonus de plus sans indice. Les défis rapportent $multiplier fois plus.';
  }

  @override
  String get statsTitle => 'Statistiques';

  @override
  String get statSolved => 'Résolus';

  @override
  String get statBest => 'Meilleur temps';

  @override
  String get statAverage => 'Moyenne';

  @override
  String get statNoHints => 'Résolus sans indice';

  @override
  String get statLevel => 'Niveau actuel';

  @override
  String get statTotal => 'Temps total';

  @override
  String get statHintsUsed => 'Indices utilisés';

  @override
  String get statFewestMoves => 'Moins de coups';

  @override
  String get statAverageMoves => 'Coups en moyenne';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (N$level)';
  }

  @override
  String get newRecord => 'Nouveau record !';

  @override
  String get record => 'Record';

  @override
  String get statsEmpty =>
      'Aucun niveau résolu pour l\'instant. Tes statistiques apparaîtront ici après le premier niveau.';

  @override
  String get rule1 =>
      'Place une étoile ou une lune dans chaque case. Chaque toucher la change : vide → étoile → lune → vide.';

  @override
  String get rule2 =>
      'Dans une ligne ou une colonne, deux symboles identiques au plus peuvent se suivre.';

  @override
  String get rule3 => 'Chaque ligne et chaque colonne a 3 étoiles et 3 lunes.';

  @override
  String get rule4 =>
      'Les cases reliées par = doivent être identiques, celles reliées par × différentes.';

  @override
  String get rule5 =>
      'Chaque casse-tête peut se résoudre par la seule logique, sans deviner. Si tu bloques, Indice te montre l\'étape suivante et pourquoi.';

  @override
  String get hintThreeInARow =>
      'Trois symboles identiques ne peuvent pas se suivre. Change une des cases marquées.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ligne',
      'other': 'colonne',
    });
    return 'Chaque ligne et chaque colonne doit avoir 3 étoiles et 3 lunes. La $_temp0 marquée a trop de ce symbole.';
  }

  @override
  String get hintSameBroken =>
      'Les cases reliées par = doivent avoir le même symbole.';

  @override
  String get hintDifferentBroken =>
      'Les cases reliées par × doivent avoir des symboles différents.';

  @override
  String get hintWrongCell =>
      'La case marquée est fausse. Aucune règle n\'est enfreinte pour l\'instant, mais avec ce symbole le casse-tête n\'a pas de solution. Efface la case.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'étoile',
      'other': 'lune',
    });
    return 'La case marquée doit être une $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'étoiles',
      'other': 'lunes',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'étoiles',
      'other': 'lunes',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'étoile',
      'other': 'lune',
    });
    return 'Il y a deux $_temp0 côte à côte. Trois $_temp1 ne peuvent pas se suivre, donc la case marquée doit être une $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'étoiles',
      'other': 'lunes',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'étoile',
      'other': 'lune',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'étoiles',
      'other': 'lunes',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'étoile',
      'other': 'lune',
    });
    return 'Il n\'y a qu\'une case libre entre deux $_temp0. Une $_temp1 à cet endroit donnerait trois $_temp2 à la suite, donc la case marquée doit être une $_temp3.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'étoile',
      'other': 'lune',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'étoile',
      'other': 'lune',
    });
    return 'Le signe = veut dire que les deux cases sont identiques. Sa voisine est une $_temp0, donc la case marquée doit aussi être une $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'étoile',
      'other': 'lune',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'étoile',
      'other': 'lune',
    });
    return 'Le signe × veut dire que les deux cases sont différentes. Sa voisine est une $_temp0, donc la case marquée doit être une $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ligne',
      'other': 'colonne',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'étoiles',
      'other': 'lunes',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'étoiles',
      'other': 'lunes',
    });
    return 'Cette $_temp0 a déjà 3 $_temp1. Les cases restantes doivent être des $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ligne',
      'other': 'colonne',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'étoile',
      'other': 'lune',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'ligne',
      'other': 'colonne',
    });
    return 'Toutes les façons de remplir cette $_temp0 selon les règles mettent une $_temp1 dans la case marquée. Regarde ensemble les cases libres et les signes de la $_temp2.';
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
