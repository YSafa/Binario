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
  String get daily => 'Ημερήσιος γρίφος';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Ημερήσιος γρίφος · $difficulty';
  }

  @override
  String get continueDaily => 'Συνέχεια ημερήσιου γρίφου';

  @override
  String todaysRanking(int rank) {
    return 'Σημερινή κατάταξη · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Νέος γρίφος σε $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ώ $minutes λ';
  }

  @override
  String get difficultyEasy => 'Εύκολο';

  @override
  String get difficultyMedium => 'Μέτριο';

  @override
  String get difficultyHard => 'Δύσκολο';

  @override
  String get dailyLabel => 'Ημερήσιος';

  @override
  String get dailyStartBody =>
      'Μετράει μόνο η πρώτη σου προσπάθεια. Το ρολόι σταματά όσο λείπεις από τον γρίφο.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Βοηθήματα σε αυτόν τον γρίφο: Βοήθεια ×$hints, Αναίρεση ×$undos. Δεν υπάρχει Χωρίς λάθη.';
  }

  @override
  String get dailyStart => 'Έναρξη';

  @override
  String get dailyOfflineTitle => 'Χωρίς ίντερνετ';

  @override
  String get dailyOfflineBody =>
      'Ο ημερήσιος γρίφος χρειάζεται σύνδεση στο ίντερνετ. Δοκίμασε ξανά όταν είσαι online.';

  @override
  String get dailyNotReady =>
      'Ο σημερινός γρίφος δεν είναι ακόμα έτοιμος. Δοκίμασε ξανά λίγο αργότερα.';

  @override
  String get dailyClosed =>
      'Ο γρίφος αυτής της ημέρας έκλεισε. Ο επόμενος ξεκινά στις 00:00 UTC.';

  @override
  String get dailyFailed => 'Κάτι πήγε στραβά. Δοκίμασε ξανά λίγο αργότερα.';

  @override
  String get dailyHelperUsedUp =>
      'Αυτό το βοήθημα εξαντλήθηκε για τον σημερινό γρίφο.';

  @override
  String get profileNameTitle => 'Όνομα προφίλ';

  @override
  String profileNameBody(int min, int max) {
    return 'Οι άλλοι βλέπουν αυτό το όνομα στην κατάταξη. $min–$max γράμματα ή ψηφία, με ένα κενό ανάμεσα στις λέξεις.';
  }

  @override
  String get profileNameHint => 'Το όνομά σου';

  @override
  String get profileNameInvalid => 'Αυτό το όνομα δεν ταιριάζει στους κανόνες.';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get dailySending => 'Αποστολή αποτελέσματος…';

  @override
  String get dailySendFailed =>
      'Το αποτέλεσμά σου δεν στάλθηκε. Θα σταλεί μόλις είσαι online.';

  @override
  String get retry => 'Ξανά';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Η θέση σου: $rank από $players';
  }

  @override
  String get leaderboard => 'Κατάταξη';

  @override
  String get leaderboardToday => 'Σήμερα';

  @override
  String get leaderboardYesterday => 'Χθες';

  @override
  String get leaderboardNote => 'Η μέρα αλλάζει στις 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Δεν το έχει λύσει κανείς ακόμα.';

  @override
  String get leaderboardNotPlayed => 'Δεν έλυσες τον γρίφο αυτής της ημέρας.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Βραβεία για τους 3 πρώτους: $first / $second / $third αστερόσκονη';
  }

  @override
  String get streakTitle => 'Ημερήσιο σερί';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ημέρες',
      one: '1 ημέρα',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Παγώματα: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Λύνε τον ημερήσιο γρίφο κάθε μέρα για να μεγαλώνει το σερί σου. Ένα πάγωμα σώζει μια χαμένη μέρα αλλά δεν προσθέτει στο σερί. Κάθε $week μέρες κερδίζεις +$bonus αστερόσκονη.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Λύσε ακόμα $solves ημερήσιους γρίφους για να κερδίσεις ένα πάγωμα.';
  }

  @override
  String get streakFreezeFull =>
      'Τα παγώματά σου είναι γεμάτα. Ένα νέο αρχίζει να μαζεύεται μόλις χρησιμοποιήσεις ένα.';

  @override
  String get prizeTitle => 'Συγχαρητήρια!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Βγήκες #$rank στον χθεσινό ημερήσιο γρίφο! +$dust αστερόσκονη';
  }

  @override
  String get freezeName => 'Πάγωμα σερί';

  @override
  String freezeInfo(int max) {
    return 'Κρατά το ημερήσιο σερί σου όταν χάνεις μια μέρα. Μπορείς να έχεις έως $max.';
  }

  @override
  String get freezeBuy => 'Αγορά';

  @override
  String freezeConfirm(int price) {
    return 'Να αγοράσεις 1 πάγωμα σερί για $price αστερόσκονη;';
  }

  @override
  String get freezeBought => 'Αγοράστηκε πάγωμα σερί.';

  @override
  String get profileName => 'Όνομα προφίλ';

  @override
  String get change => 'Αλλαγή';

  @override
  String freezeFull(int max) {
    return 'Μπορείς να έχεις το πολύ $max παγώματα.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Σύνδεση';

  @override
  String get linkedGooglePlay => 'Συνδέθηκε';

  @override
  String get linkedGooglePlayDone =>
      'Το προφίλ σου συνδέθηκε με το Google Play. Σύνδεσέ το και σε νέο κινητό και το όνομα, το σερί και η πρόοδός σου έρχονται μαζί.';

  @override
  String get linkedGooglePlaySwitched =>
      'Έγινε μετάβαση στο προφίλ αυτού του λογαριασμού Google Play.';

  @override
  String get linkFailed =>
      'Η σύνδεση με το Google Play απέτυχε. Δοκίμασε ξανά.';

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
  String get unlinkTitle => 'Αποσύνδεση από το Google Play;';

  @override
  String get unlinkBody =>
      'Η πρόοδός σου μένει σε αυτό το κινητό· η αποθήκευση στο cloud, το όνομα και το σερί μένουν στον λογαριασμό Google Play. Για αλλαγή λογαριασμού, άλλαξε πρώτα λογαριασμό στην εφαρμογή Play Games και μετά πάτα ξανά Σύνδεση εδώ.';

  @override
  String get unlink => 'Αποσύνδεση';

  @override
  String get unlinkDone => 'Το Google Play αποσυνδέθηκε.';

  @override
  String get adFreeActive => 'Χωρίς διαφημίσεις';

  @override
  String get redeemCode => 'Εξαργύρωση κωδικού';

  @override
  String get redeemCodeBody =>
      'Γράψε τον κωδικό που σου δόθηκε. Κάθε κωδικός ισχύει μία φορά ανά λογαριασμό.';

  @override
  String get redeem => 'Εξαργύρωση';

  @override
  String get codeInvalid =>
      'Αυτός ο κωδικός δεν είναι έγκυρος. Έλεγξε τα γράμματα.';

  @override
  String get codeAlreadyUsed => 'Έχεις ήδη χρησιμοποιήσει αυτόν τον κωδικό.';

  @override
  String get codeUsedUp => 'Αυτός ο κωδικός έχει εξαντληθεί.';

  @override
  String get codeExpired => 'Αυτός ο κωδικός έχει λήξει.';

  @override
  String get codeOffline =>
      'Η εξαργύρωση κωδικού χρειάζεται σύνδεση στο ίντερνετ.';

  @override
  String get codeRedeemed => 'Ο κωδικός εξαργυρώθηκε';

  @override
  String codeRewardDust(int dust) {
    return '+$dust αστερόσκονη';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Οι διαφημίσεις αφαιρέθηκαν';

  @override
  String codeRewardItem(String name) {
    return 'Νέο: $name';
  }

  @override
  String get codeRewardNothingNew => 'Έχεις ήδη όλα όσα δίνει αυτός ο κωδικός.';

  @override
  String get codeAdFreeLinkTip =>
      'Σύνδεσε το Google Play (Ρυθμίσεις) και το παιχνίδι χωρίς διαφημίσεις έρχεται μαζί σου σε νέο κινητό.';

  @override
  String get shopDust => 'Σκόνη';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString αστερόσκονη';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% περισσότερη';
  }

  @override
  String get removeAds => 'Αφαίρεση διαφημίσεων';

  @override
  String get removeAdsBody =>
      'Τέλος οι διαφημίσεις ανάμεσα στα επίπεδα. Μένει στον λογαριασμό σου Google, και σε νέο κινητό.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Προστέθηκαν $dustString αστερόσκονη.';
  }

  @override
  String get storePending =>
      'Η πληρωμή εκκρεμεί. Θα προστεθεί μόλις ολοκληρωθεί.';

  @override
  String get storeFailed => 'Η αγορά δεν ολοκληρώθηκε. Δοκίμασε ξανά.';

  @override
  String get storeUnavailable =>
      'Οι αγορές δεν είναι διαθέσιμες τώρα. Βεβαιώσου ότι το Google Play Store είναι εγκατεστημένο και ενημερωμένο.';

  @override
  String get dailyReminder => 'Ημερήσια υπενθύμιση';

  @override
  String get reminderTitle => 'Ένας νέος ημερήσιος γρίφος είναι έτοιμος';

  @override
  String get reminderBody => 'Ο σημερινός γρίφος σε περιμένει.';

  @override
  String reminderBodyStreak(int count) {
    return 'Κράτα ζωντανό το σερί $count ημερών!';
  }

  @override
  String get reminderAskTitle => 'Να σου το θυμίσουμε αύριο;';

  @override
  String get reminderAskBody =>
      'Μπορούμε να στείλουμε ειδοποίηση όταν ο επόμενος ημερήσιος γρίφος είναι έτοιμος. Μπορείς να την απενεργοποιήσεις στις Ρυθμίσεις όποτε θέλεις.';

  @override
  String get reminderAskYes => 'Ναι, θύμισέ μου';

  @override
  String get reminderAskNo => 'Όχι τώρα';

  @override
  String get reminderDenied =>
      'Οι ειδοποιήσεις είναι απενεργοποιημένες για αυτή την εφαρμογή. Μπορείς να τις επιτρέψεις στις ρυθμίσεις του κινητού.';

  @override
  String get cloudSaveTitle => 'Βρέθηκε αποθήκευση στο cloud';

  @override
  String get cloudSaveBody =>
      'Αυτός ο λογαριασμός Google Play έχει αποθηκευμένη άλλη πρόοδο. Ποια θέλεις να κρατήσεις; Η άλλη θα αντικατασταθεί.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: Επίπεδο $level · $dust αστερόσκονη';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Αυτό το κινητό: Επίπεδο $level · $dust αστερόσκονη';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'Αυτό το κινητό';

  @override
  String cloudSaveRestored(int level) {
    return 'Η αποθήκευση cloud φορτώθηκε: Επίπεδο $level.';
  }

  @override
  String get deleteAccount => 'Διαγραφή λογαριασμού';

  @override
  String get deleteAccountTitle => 'Διαγραφή του λογαριασμού σου;';

  @override
  String get deleteAccountBody =>
      'Το όνομα προφίλ, το σερί, η αποθήκευση στο cloud και οι γραμμές σου στην κατάταξη διαγράφονται. Η πρόοδος στα επίπεδα και η αστερόσκονη μένουν σε αυτό το κινητό. Δεν μπορεί να αναιρεθεί.';

  @override
  String get deleteAccountDone => 'Ο λογαριασμός σου διαγράφηκε.';

  @override
  String get delete => 'Διαγραφή';

  @override
  String dailyServerError(String code) {
    return 'Κάτι πήγε στραβά στον διακομιστή ($code). Δοκίμασε ξανά λίγο αργότερα.';
  }
}
