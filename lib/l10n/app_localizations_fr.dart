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
  String get daily => 'Défi du jour';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Défi du jour · $difficulty';
  }

  @override
  String get continueDaily => 'Reprendre le défi du jour';

  @override
  String todaysRanking(int rank) {
    return 'Classement du jour · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Nouveau défi dans $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyMedium => 'Moyen';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String get dailyLabel => 'Du jour';

  @override
  String get dailyStartBody =>
      'Seul ton premier essai compte. Le chrono s\'arrête quand tu quittes la grille.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Aides de ce défi : Indice ×$hints, Annuler ×$undos. Pas de Sans faute.';
  }

  @override
  String get dailyStart => 'Commencer';

  @override
  String get dailyOfflineTitle => 'Pas d\'internet';

  @override
  String get dailyOfflineBody =>
      'Le défi du jour nécessite une connexion internet. Réessaie une fois en ligne.';

  @override
  String get dailyNotReady =>
      'Le défi du jour n\'est pas encore prêt. Réessaie un peu plus tard.';

  @override
  String get dailyClosed =>
      'Le défi de ce jour est terminé. Le suivant commence à 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Un problème est survenu. Réessaie un peu plus tard.';

  @override
  String get dailyHelperUsedUp =>
      'Cette aide est épuisée pour le défi du jour.';

  @override
  String get profileNameTitle => 'Nom de profil';

  @override
  String profileNameBody(int min, int max) {
    return 'Les autres verront ce nom dans le classement. $min à $max lettres ou chiffres, avec une seule espace entre les mots.';
  }

  @override
  String get profileNameHint => 'Ton nom';

  @override
  String get profileNameInvalid => 'Ce nom ne respecte pas les règles.';

  @override
  String get save => 'Enregistrer';

  @override
  String get dailySending => 'Envoi de ton résultat…';

  @override
  String get dailySendFailed =>
      'Ton résultat n\'a pas pu être envoyé. Il le sera dès que tu seras en ligne.';

  @override
  String get retry => 'Réessayer';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Ta place : $rank sur $players';
  }

  @override
  String get leaderboard => 'Classement';

  @override
  String get leaderboardToday => 'Aujourd\'hui';

  @override
  String get leaderboardYesterday => 'Hier';

  @override
  String get leaderboardNote => 'Le jour change à 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Personne ne l\'a encore résolu.';

  @override
  String get leaderboardNotPlayed => 'Tu n\'as pas résolu le défi de ce jour.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Prix pour le top 3 : $first / $second / $third poussière d\'étoiles';
  }

  @override
  String get streakTitle => 'Série quotidienne';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours',
      one: '$n jour',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Gels : $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Résous le défi du jour chaque jour pour faire grandir ta série. Un gel sauve un jour manqué mais ne s\'ajoute pas à la série. Tous les $week jours, tu gagnes +$bonus poussière d\'étoiles.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Résous encore $solves défis du jour pour gagner un gel.';
  }

  @override
  String get streakFreezeFull =>
      'Tes gels sont au maximum. Un nouveau commence à se recharger dès que tu en utilises un.';

  @override
  String get prizeTitle => 'Félicitations !';

  @override
  String prizeBody(int rank, int dust) {
    return 'Tu as fini #$rank au défi d\'hier ! +$dust poussière d\'étoiles';
  }

  @override
  String get freezeName => 'Gel de série';

  @override
  String freezeInfo(int max) {
    return 'Protège ta série quand tu manques un jour. Tu peux en avoir jusqu\'à $max.';
  }

  @override
  String get freezeBuy => 'Acheter';

  @override
  String freezeConfirm(int price) {
    return 'Acheter 1 gel de série pour $price poussière d\'étoiles ?';
  }

  @override
  String get freezeBought => 'Gel de série acheté.';

  @override
  String get profileName => 'Nom de profil';

  @override
  String get change => 'Modifier';

  @override
  String freezeFull(int max) {
    return 'Tu peux avoir au maximum $max gels.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Associer';

  @override
  String get linkedGooglePlay => 'Associé';

  @override
  String get linkedGooglePlayDone =>
      'Ton profil est associé à Google Play. Associe-le aussi sur un nouveau téléphone et ton nom, ta série et ta progression suivront.';

  @override
  String get linkedGooglePlaySwitched =>
      'Passage au profil de ce compte Google Play.';

  @override
  String get linkFailed => 'Impossible d\'associer Google Play. Réessaie.';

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
  String get unlinkTitle => 'Dissocier Google Play ?';

  @override
  String get unlinkBody =>
      'Ta progression reste sur ce téléphone ; ta sauvegarde cloud, ton nom et ta série restent sur le compte Google Play. Pour changer de compte, change d\'abord de compte dans l\'appli Play Games, puis appuie à nouveau sur Associer ici.';

  @override
  String get unlink => 'Dissocier';

  @override
  String get unlinkDone => 'Google Play est dissocié.';

  @override
  String get adFreeActive => 'Sans pub';

  @override
  String get redeemCode => 'Utiliser un code';

  @override
  String get redeemCodeBody =>
      'Saisis le code que tu as reçu. Chaque code fonctionne une fois par compte.';

  @override
  String get redeem => 'Valider';

  @override
  String get codeInvalid => 'Ce code n\'est pas valide. Vérifie les lettres.';

  @override
  String get codeAlreadyUsed => 'Tu as déjà utilisé ce code.';

  @override
  String get codeUsedUp => 'Ce code a atteint sa limite d\'utilisation.';

  @override
  String get codeExpired => 'Ce code a expiré.';

  @override
  String get codeOffline =>
      'Utiliser un code nécessite une connexion internet.';

  @override
  String get codeRedeemed => 'Code utilisé';

  @override
  String codeRewardDust(int dust) {
    return '+$dust poussière d\'étoiles';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Pubs supprimées';

  @override
  String codeRewardItem(String name) {
    return 'Nouveau : $name';
  }

  @override
  String get codeRewardNothingNew => 'Tu as déjà tout ce que donne ce code.';

  @override
  String get codeAdFreeLinkTip =>
      'Associe Google Play (Réglages) et le jeu sans pub te suivra sur un nouveau téléphone.';

  @override
  String get shopDust => 'Poussière';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString poussière d\'étoiles';
  }

  @override
  String dustBonus(int percent) {
    return '$percent % en plus';
  }

  @override
  String get removeAds => 'Supprimer les pubs';

  @override
  String get removeAdsBody =>
      'Plus de pubs entre les niveaux. Lié à ton compte Google, même sur un nouveau téléphone.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString poussière d\'étoiles ajoutée.';
  }

  @override
  String get storePending =>
      'Paiement en attente. Il sera ajouté dès qu\'il sera validé.';

  @override
  String get storeFailed => 'L\'achat n\'a pas abouti. Réessaie.';

  @override
  String get storeUnavailable =>
      'Les achats ne sont pas disponibles pour l\'instant. Vérifie que le Google Play Store est installé et à jour.';

  @override
  String get dailyReminder => 'Rappel quotidien';

  @override
  String get reminderTitle => 'Un nouveau défi du jour est prêt';

  @override
  String get reminderBody => 'Le défi du jour t\'attend.';

  @override
  String reminderBodyStreak(int count) {
    return 'Continue ta série de $count jours !';
  }

  @override
  String get reminderAskTitle => 'Te le rappeler demain ?';

  @override
  String get reminderAskBody =>
      'On peut t\'envoyer une notification quand le prochain défi du jour est prêt. Tu peux la désactiver à tout moment dans les Réglages.';

  @override
  String get reminderAskYes => 'Oui, rappelle-moi';

  @override
  String get reminderAskNo => 'Pas maintenant';

  @override
  String get reminderDenied =>
      'Les notifications sont désactivées pour cette appli. Tu peux les autoriser dans les réglages du téléphone.';

  @override
  String get cloudSaveTitle => 'Sauvegarde cloud trouvée';

  @override
  String get cloudSaveBody =>
      'Ce compte Google Play a une autre progression enregistrée. Laquelle veux-tu garder ? L\'autre sera remplacée.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud : niveau $level · $dust poussière d\'étoiles';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Ce téléphone : niveau $level · $dust poussière d\'étoiles';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'Ce téléphone';

  @override
  String cloudSaveRestored(int level) {
    return 'Sauvegarde cloud chargée : niveau $level.';
  }

  @override
  String get deleteAccount => 'Supprimer mon compte';

  @override
  String get deleteAccountTitle => 'Supprimer ton compte ?';

  @override
  String get deleteAccountBody =>
      'Ton nom de profil, ta série, ta sauvegarde cloud et tes lignes du classement seront supprimés. Ta progression dans les niveaux et ta poussière d\'étoiles restent sur ce téléphone. C\'est irréversible.';

  @override
  String get deleteAccountDone => 'Ton compte a été supprimé.';

  @override
  String get delete => 'Supprimer';

  @override
  String dailyServerError(String code) {
    return 'Un problème est survenu sur le serveur ($code). Réessaie un peu plus tard.';
  }
}
