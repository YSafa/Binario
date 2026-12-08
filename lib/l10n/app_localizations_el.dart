// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get subtitle => 'Ένας γρίφος λογικής με αστέρια και φεγγάρια';

  @override
  String get play => 'Παίξε';

  @override
  String get continueGame => 'Συνέχεια';

  @override
  String get howToPlay => 'Πώς παίζεται';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Πίσω';

  @override
  String level(int n) {
    return 'Επίπεδο $n';
  }

  @override
  String playLevel(int n) {
    return 'Παίξε · Επίπεδο $n';
  }

  @override
  String continueLevel(int n) {
    return 'Συνέχεια · Επίπεδο $n';
  }

  @override
  String get levels => 'Επίπεδα';

  @override
  String get levelNotSolved => 'Δεν έχει λυθεί ακόμα';

  @override
  String get levelNoRecord =>
      'Αυτό το επίπεδο δεν έχει ακόμα ρεκόρ. Λύσ\' το ξανά για να το δεις εδώ.';

  @override
  String get recordTime => 'Καλύτερος χρόνος';

  @override
  String get recordMoves => 'Λιγότερες κινήσεις';

  @override
  String get recordNoHints => 'Χωρίς βοήθειες';

  @override
  String get yes => 'Ναι';

  @override
  String get no => 'Όχι';

  @override
  String get cancel => 'Άκυρο';

  @override
  String get abandonTitle => 'Μισοτελειωμένο επίπεδο';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Το επίπεδο $unfinished δεν έχει ολοκληρωθεί. Να το αφήσεις και να ανοίξεις το επίπεδο $next; Η πρόοδος στο μισοτελειωμένο επίπεδο θα χαθεί.';
  }

  @override
  String get challenge => 'Πρόκληση ✦';

  @override
  String get challengeBody =>
      'Αυτό το επίπεδο θέλει λίγο περισσότερη σκέψη: ίσως χρειαστεί να κοιτάξεις μια ολόκληρη γραμμή ή στήλη μαζί.';

  @override
  String get time => 'Χρόνος';

  @override
  String get moves => 'Κινήσεις';

  @override
  String get levelLabel => 'Επίπεδο';

  @override
  String get hints => 'Βοήθειες';

  @override
  String get winTitle => 'Ο γρίφος λύθηκε';

  @override
  String get nextLevel => 'Επόμενο επίπεδο';

  @override
  String get mainMenu => 'Κύριο μενού';

  @override
  String get hint => 'Βοήθεια';

  @override
  String get hintTitle => 'Βοήθεια';

  @override
  String get hintMistakeTitle => 'Υπάρχει λάθος';

  @override
  String get applyHint => 'Τοποθέτηση';

  @override
  String get clearCell => 'Καθαρισμός';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get undo => 'Αναίρεση';

  @override
  String get restart => 'Από την αρχή';

  @override
  String get rewind => 'Χωρίς λάθη';

  @override
  String get dust => 'Αστερόσκονη';

  @override
  String get token => 'Μάρκα';

  @override
  String get free => 'Δωρεάν';

  @override
  String get shop => 'Κατάστημα';

  @override
  String get shopThemes => 'Θέματα';

  @override
  String get shopStars => 'Αστέρια';

  @override
  String get shopMoons => 'Φεγγάρια';

  @override
  String get shopColors => 'Χρώματα';

  @override
  String get helpers => 'Βοηθήματα';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Βοήθεια',
      'undo': 'Αναίρεση',
      'other': 'Χωρίς λάθη',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Δείχνει το επόμενο βήμα και γιατί· αν υπάρχει λάθος στον πίνακα, πρώτα αυτό.',
      'undo': 'Αναιρεί την τελευταία σου κίνηση.',
      'other': 'Επαναφέρει τον πίνακα στην τελευταία φορά που ήταν εντελώς σωστός και αναιρεί τις κινήσεις μετά.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Έχεις: $n';
  }

  @override
  String get all => 'Όλα';

  @override
  String get confirmPurchase => 'Αγορά';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Αγορά · $count × $name · σκόνη: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name για αστερόσκονη: $price. Επιβεβαίωση;';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Προστέθηκαν: $count × $name.';
  }

  @override
  String get colorFor => 'Χρώμα:';

  @override
  String get forStars => 'Αστέρια';

  @override
  String get forMoons => 'Φεγγάρια';

  @override
  String get usedOnStars => 'στα αστέρια';

  @override
  String get usedOnMoons => 'στα φεγγάρια';

  @override
  String usedOn(String where) {
    return 'Σε χρήση $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'φεγγάρια',
      'other': 'αστέρια',
    });
    return 'Αυτό το χρώμα χρησιμοποιείται στα $_temp0. Τα αστέρια και τα φεγγάρια δεν μπορούν να έχουν το ίδιο χρώμα.';
  }

  @override
  String get inventory => 'Συλλογή';

  @override
  String get inUse => 'Σε χρήση';

  @override
  String get owned => 'Δικό σου';

  @override
  String get use => 'Χρήση';

  @override
  String buyFor(int price) {
    return 'Αγορά · αστερόσκονη: $price';
  }

  @override
  String get bought => 'Αγοράστηκε και είναι σε χρήση.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Εμφάνιση: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Νύχτα',
      'sunset': 'Ηλιοβασίλεμα',
      'ocean': 'Ωκεανός',
      'forest': 'Δάσος',
      'lavender': 'Λεβάντα',
      'aurora': 'Βόρειο σέλας',
      'desert': 'Έρημος',
      'glacier': 'Παγετώνας',
      'nebula': 'Γαλαξίας',
      'coral': 'Ύφαλος',
      'midnight': 'Μεσάνυχτα',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Ήλιος',
      'nova': 'Σπίθα',
      'polar': 'Πολικός',
      'vega': 'Βέγας',
      'halo': 'Φωτοστέφανο',
      'aurora': 'Χαραυγή',
      'comet': 'Κομήτης',
      'zenith': 'Ζενίθ',
      'ember': 'Θράκα',
      'astra': 'Άστρα',
      'lyra': 'Λύρα',
      'sirius': 'Σείριος',
      'dawn': 'Αυγή',
      'pulse': 'Παλμός',
      'prism': 'Πρίσμα',
      'cosmos': 'Κόσμος',
      'flare': 'Φλόγα',
      'arctic': 'Παγωνιά',
      'lotus': 'Λωτός',
      'ion': 'Ιόν',
      'crown': 'Στέμμα',
      'echo': 'Ηχώ',
      'orbit': 'Τροχιά',
      'radiant': 'Λάμψη',
      'solstice': 'Ηλιοστάσιο',
      'mirage': 'Αντικατοπτρισμός',
      'nebula': 'Νεφέλωμα',
      'photon': 'Φωτόνιο',
      'celeste': 'Ουρανός',
      'equinox': 'Ισημερία',
      'lumen': 'Φως',
      'quasar': 'Κβάζαρ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Μισοφέγγαρο',
      'dusk': 'Σούρουπο',
      'eclipse': 'Έκλειψη',
      'tide': 'Παλίρροια',
      'selene': 'Πανσέληνος',
      'noctis': 'Σκοτάδι',
      'crescent': 'Κρατήρας',
      'velvet': 'Βελούδο',
      'indigo': 'Νυχτερινό μπλε',
      'twilight': 'Βράδυ',
      'dream': 'Όνειρο',
      'misty': 'Ομιχλώδες',
      'opal': 'Οπάλιο',
      'bluehour': 'Μπλε ώρα',
      'iris': 'Ίρις',
      'astral': 'Έναστρο',
      'rosemoon': 'Ροζ φεγγάρι',
      'coral': 'Κοράλλι',
      'blush': 'Κοκκίνισμα',
      'amethyst': 'Αμέθυστος',
      'lavender': 'Μάρμαρο',
      'marine': 'Θάλασσα',
      'lagoon': 'Όρμος',
      'mint': 'Αύρα',
      'jade': 'Νεφρίτης',
      'pearl': 'Μαργαριτάρι',
      'frost': 'Πάχνη',
      'silver': 'Ασήμι',
      'cloud': 'Βαμβάκι',
      'moonstone': 'Φεγγαρόπετρα',
      'horizon': 'Ορίζοντας',
      'aether': 'Αιθέρας',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Χρυσό',
      'cb692f6': 'Μωβ',
      'cfde047': 'Λεμονί',
      'cfbbf24': 'Ηλιοτρόπιο',
      'cf59e0b': 'Κεχριμπάρι',
      'cd97706': 'Μέλι',
      'cfdba74': 'Ροδακινί',
      'cfb923c': 'Μανταρινί',
      'cf97316': 'Πορτοκαλί',
      'cff8a5b': 'Σομόν',
      'cfb7185': 'Τριανταφυλλί',
      'cfda4af': 'Πουδρέ',
      'cf472b6': 'Ροζ',
      'cf0abfc': 'Ορχιδέα',
      'ce879f9': 'Φούξια',
      'cd8b4fe': 'Λιλά',
      'cc084fc': 'Αμέθυστος',
      'ca78bfa': 'Βιολετί',
      'c8b5cf6': 'Σταφύλι',
      'ca5b4fc': 'Σύννεφο',
      'c818cf8': 'Βίνκα',
      'c7c83fd': 'Ίρις',
      'c6366f1': 'Λουλακί',
      'c93c5fd': 'Παγωμένο μπλε',
      'c60a5fa': 'Γαλάζιο',
      'c38bdf8': 'Θαλασσί',
      'c0ea5e9': 'Ζαφείρι',
      'c67e8f9': 'Ακουαμαρίνα',
      'c22d3ee': 'Τιρκουάζ',
      'c5eead4': 'Πράσινο του νερού',
      'c2dd4bf': 'Λιμνοθάλασσα',
      'c14b8a6': 'Πετρόλ',
      'c6ee7b7': 'Μέντα',
      'c86efac': 'Βλαστάρι',
      'ca3e635': 'Λάιμ',
      'cbef264': 'Φιστικί',
      'cd9f99d': 'Πράσινο τσαγιού',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x αστερόσκονη · Δες διαφήμιση';

  @override
  String dustAdOffer(int dust) {
    return 'Δες διαφήμιση +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Κέρδισες αστερόσκονη: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Η ανταμοιβή διπλασιάστηκε: αστερόσκονη +$dust.';
  }

  @override
  String get adUnavailable =>
      'Η διαφήμιση δεν φόρτωσε τώρα. Δοκίμασε ξανά σε λίγο.';

  @override
  String get privacyOptions => 'Επιλογές απορρήτου';

  @override
  String get notEnoughDust =>
      'Δεν έχεις αρκετή αστερόσκονη. Λύσε επίπεδα για να κερδίσεις περισσότερη.';

  @override
  String get noMistakes => 'Κανένα λάθος, ο πίνακάς σου πάει σωστά.';

  @override
  String get alreadyChecked =>
      'Έχεις ήδη ελέγξει αυτόν τον πίνακα. Κάνε πρώτα μια νέα κίνηση.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Αστερόσκονη: $dust · Βοήθειες: $hintTokens · Αναιρέσεις: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Βοήθειες +$hints, Αναιρέσεις +$undos';
  }

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get sfxVolume => 'Ηχητικά εφέ';

  @override
  String get darkTheme => 'Σκοτεινό θέμα';

  @override
  String get vibration => 'Δόνηση';

  @override
  String get language => 'Γλώσσα';

  @override
  String get languageSoon => 'Σύντομα';

  @override
  String get backToMenu => 'Πίσω στο κύριο μενού';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Έκδοση $version';
  }

  @override
  String get tutorial => 'Οδηγός';

  @override
  String get openTutorial => 'Άνοιγμα οδηγού';

  @override
  String get skip => 'Παράλειψη';

  @override
  String get start => 'Έναρξη';

  @override
  String get tutorialWrong => 'Όχι ακόμα, πάτα άλλη μία φορά.';

  @override
  String get tutorialWell => 'Τέλεια!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Πάτα για τοποθέτηση',
      'pair': 'Το πολύ δύο δίπλα δίπλα',
      'lineFull': 'Μισά αστέρια, μισά φεγγάρια',
      'constraint': 'Τα σύμβολα = και ×',
      'other': 'Είσαι έτοιμος!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Κάθε πάτημα σε ένα κελί το αλλάζει: κενό → αστέρι → φεγγάρι. Βάλε ένα αστέρι στο κελί που λάμπει.',
      'pair': 'Σε μια γραμμή ή στήλη δεν μπορούν να είναι τρία ίδια σύμβολα δίπλα δίπλα. Αν κολλήσεις, η Βοήθεια βοηθά: πάτα το κουμπί Βοήθεια παρακάτω.',
      'lineFull': 'Κάθε γραμμή και στήλη έχει 3 αστέρια και 3 φεγγάρια. Σε αυτή τη γραμμή μπήκε κατά λάθος ένα τέταρτο φεγγάρι. Η Αναίρεση αναιρεί την τελευταία σου κίνηση: πάτα το κουμπί Αναίρεση.',
      'constraint': 'Τα κελιά που ενώνονται με = είναι ίδια, με × διαφορετικά. Οι δύο τελευταίες σου κινήσεις έχουν λάθος. Το Χωρίς λάθη επαναφέρει τον πίνακα στην τελευταία φορά που ήταν εντελώς σωστός: πάτα το κουμπί Χωρίς λάθη.',
      'other': 'Κάθε γρίφος λύνεται μόνο με λογική, χωρίς μαντεψιές. Η Βοήθεια, η Αναίρεση και το Χωρίς λάθη είναι μαζί σου σε κάθε επίπεδο. Καλή διασκέδαση!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Η Βοήθεια δείχνει το επόμενο βήμα και γιατί: δίπλα στα δύο σημειωμένα φεγγάρια δεν μπορεί να μπει τρίτο. Βάλε ένα αστέρι στο κελί που λάμπει.',
      'lineFull': 'Το φεγγάρι αναιρέθηκε. Η γραμμή έχει ήδη 3 φεγγάρια· τι μπαίνει στο τελευταίο κελί;',
      'constraint': 'Οι λάθος κινήσεις αναιρέθηκαν. Το γειτονικό κελί είναι φεγγάρι και ανάμεσά τους υπάρχει =· τι μπαίνει στο κελί που λάμπει;',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Βοηθήματα και ανταμοιβές';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Σε κάθε επίπεδο έχεις δωρεάν: βοήθειες $hints, αναιρέσεις $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Κάθε $every επίπεδα, η πρώτη λύση δίνει βοήθειες +$hints και αναιρέσεις +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Όταν τελειώσουν οι δωρεάν χρήσεις και οι μάρκες, τα βοηθήματα κοστίζουν αστερόσκονη: βοήθεια $hint, αναίρεση $undo, Χωρίς λάθη $rewind. Μπορείς επίσης να τα αγοράσεις από πριν στην καρτέλα Βοηθήματα του καταστήματος.';
  }

  @override
  String get helperRuleCheck =>
      'Το Χωρίς λάθη δεν ελέγχει τον ίδιο πίνακα δύο φορές· κάνε μια νέα κίνηση πριν το ξαναχρησιμοποιήσεις.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Η πρώτη λύση ενός νέου επιπέδου δίνει αστερόσκονη: $reward, και +$bonus ακόμα χωρίς βοήθειες. Οι προκλήσεις δίνουν $multiplier φορές περισσότερα.';
  }

  @override
  String get statsTitle => 'Στατιστικά';

  @override
  String get statSolved => 'Λυμένα';

  @override
  String get statBest => 'Καλύτερος χρόνος';

  @override
  String get statAverage => 'Μέσος όρος';

  @override
  String get statNoHints => 'Λυμένα χωρίς βοήθειες';

  @override
  String get statLevel => 'Τρέχον επίπεδο';

  @override
  String get statTotal => 'Συνολικός χρόνος';

  @override
  String get statHintsUsed => 'Βοήθειες που χρησιμοποιήθηκαν';

  @override
  String get statFewestMoves => 'Λιγότερες κινήσεις';

  @override
  String get statAverageMoves => 'Μέσες κινήσεις';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (Ε$level)';
  }

  @override
  String get newRecord => 'Νέο ρεκόρ!';

  @override
  String get record => 'Ρεκόρ';

  @override
  String get statsEmpty =>
      'Δεν υπάρχουν ακόμα λυμένα επίπεδα. Τα στατιστικά σου θα εμφανιστούν εδώ μετά το πρώτο επίπεδο.';

  @override
  String get rule1 =>
      'Βάλε ένα αστέρι ή ένα φεγγάρι σε κάθε κελί. Κάθε πάτημα το αλλάζει: κενό → αστέρι → φεγγάρι → κενό.';

  @override
  String get rule2 =>
      'Σε μια γραμμή ή στήλη μπορούν να είναι δίπλα δίπλα το πολύ δύο ίδια σύμβολα.';

  @override
  String get rule3 => 'Κάθε γραμμή και στήλη έχει 3 αστέρια και 3 φεγγάρια.';

  @override
  String get rule4 =>
      'Τα κελιά που ενώνονται με = πρέπει να είναι ίδια, με × διαφορετικά.';

  @override
  String get rule5 =>
      'Κάθε γρίφος λύνεται μόνο με λογική, χωρίς μαντεψιές. Αν κολλήσεις, η Βοήθεια δείχνει το επόμενο βήμα και γιατί.';

  @override
  String get hintThreeInARow =>
      'Τρία ίδια σύμβολα δεν μπορούν να είναι δίπλα δίπλα. Άλλαξε ένα από τα σημειωμένα κελιά.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'γραμμή',
      'other': 'στήλη',
    });
    return 'Κάθε γραμμή και στήλη πρέπει να έχει 3 αστέρια και 3 φεγγάρια. Η σημειωμένη $_temp0 έχει πάρα πολλά από αυτό το σύμβολο.';
  }

  @override
  String get hintSameBroken =>
      'Τα κελιά που ενώνονται με = πρέπει να έχουν το ίδιο σύμβολο.';

  @override
  String get hintDifferentBroken =>
      'Τα κελιά που ενώνονται με × πρέπει να έχουν διαφορετικά σύμβολα.';

  @override
  String get hintWrongCell =>
      'Το σημειωμένο κελί είναι λάθος. Τώρα δεν παραβιάζεται κανένας κανόνας, αλλά με αυτό το σύμβολο ο γρίφος δεν λύνεται. Καθάρισε το κελί.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'αστέρι',
      'other': 'φεγγάρι',
    });
    return 'Το σημειωμένο κελί πρέπει να είναι $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'αστέρια',
      'other': 'φεγγάρια',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'αστέρι',
      'other': 'φεγγάρι',
    });
    return 'Υπάρχουν δύο $_temp0 δίπλα δίπλα. Τρία στη σειρά δεν επιτρέπονται, οπότε το σημειωμένο κελί πρέπει να είναι $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'αστέρια',
      'other': 'φεγγάρια',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'αστέρι',
      'other': 'φεγγάρι',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'αστέρι',
      'other': 'φεγγάρι',
    });
    return 'Ανάμεσα σε δύο $_temp0 υπάρχει μόνο ένα κενό. Ένα ακόμα $_temp1 εκεί θα έκανε τρία στη σειρά, οπότε το σημειωμένο κελί πρέπει να είναι $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'αστέρι',
      'other': 'φεγγάρι',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'αστέρι',
      'other': 'φεγγάρι',
    });
    return 'Το σύμβολο = σημαίνει ότι τα δύο κελιά είναι ίδια. Το γειτονικό είναι $_temp0, οπότε και το σημειωμένο κελί πρέπει να είναι $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'αστέρι',
      'other': 'φεγγάρι',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'αστέρι',
      'other': 'φεγγάρι',
    });
    return 'Το σύμβολο × σημαίνει ότι τα δύο κελιά είναι διαφορετικά. Το γειτονικό είναι $_temp0, οπότε το σημειωμένο κελί πρέπει να είναι $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'γραμμή',
      'other': 'στήλη',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'αστέρια',
      'other': 'φεγγάρια',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'αστέρια',
      'other': 'φεγγάρια',
    });
    return 'Αυτή η $_temp0 έχει ήδη 3 $_temp1. Τα υπόλοιπα κελιά πρέπει να είναι $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'γραμμή',
      'other': 'στήλη',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'αστέρι',
      'other': 'φεγγάρι',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'γραμμής',
      'other': 'στήλης',
    });
    return 'Κάθε τρόπος να συμπληρωθεί αυτή η $_temp0 με βάση τους κανόνες βάζει $_temp1 στο σημειωμένο κελί. Σκέψου μαζί τα κενά και τα σύμβολα της $_temp2.';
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
