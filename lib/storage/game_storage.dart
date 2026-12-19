import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/daily.dart';

/// Long-term player data: level progress and statistics.
class Progress {
  const Progress({
    this.currentLevel = 1,
    this.solvedCount = 0,
    this.totalTime = Duration.zero,
    this.bestTime,
    this.bestTimeLevel,
    this.hintsUsed = 0,
    this.solvedWithoutHints = 0,
    this.fewestMoves,
    this.fewestMovesLevel,
    this.totalMoves = 0,
    this.movesRecorded = 0,
  });

  /// The level the main menu offers next (highest unlocked level).
  final int currentLevel;

  /// How many levels have been solved (replays included).
  final int solvedCount;

  /// Total play time of all solved levels.
  final Duration totalTime;

  /// Fastest solve, or `null` before the first one.
  final Duration? bestTime;

  /// The level of the [bestTime] record (unknown for records made before
  /// it was tracked).
  final int? bestTimeLevel;

  /// Hints requested across all solved levels.
  final int hintsUsed;

  /// Levels solved without asking for a hint.
  final int solvedWithoutHints;

  /// Fewest moves any level was solved in, or `null` before the first one.
  final int? fewestMoves;

  /// The level of the [fewestMoves] record.
  final int? fewestMovesLevel;

  /// Moves summed over the solves in [movesRecorded].
  final int totalMoves;

  /// Solves whose moves were counted (solves before move tracking are not).
  final int movesRecorded;

  /// Average solve time, or `null` before the first solve.
  Duration? get averageTime =>
      solvedCount == 0 ? null : totalTime ~/ solvedCount;

  /// Average moves per solve, or `null` before the first counted solve.
  double? get averageMoves =>
      movesRecorded == 0 ? null : totalMoves / movesRecorded;

  Map<String, Object?> toJson() => {
    'currentLevel': currentLevel,
    'solvedCount': solvedCount,
    'totalSeconds': totalTime.inSeconds,
    'bestSeconds': bestTime?.inSeconds,
    'bestTimeLevel': bestTimeLevel,
    'hintsUsed': hintsUsed,
    'solvedWithoutHints': solvedWithoutHints,
    'fewestMoves': fewestMoves,
    'fewestMovesLevel': fewestMovesLevel,
    'totalMoves': totalMoves,
    'movesRecorded': movesRecorded,
  };

  factory Progress.fromJson(Map<String, Object?> json) {
    final best = json['bestSeconds'] as int?;
    return Progress(
      currentLevel: json['currentLevel'] as int? ?? 1,
      solvedCount: json['solvedCount'] as int? ?? 0,
      totalTime: Duration(seconds: json['totalSeconds'] as int? ?? 0),
      bestTime: best == null ? null : Duration(seconds: best),
      bestTimeLevel: json['bestTimeLevel'] as int?,
      hintsUsed: json['hintsUsed'] as int? ?? 0,
      solvedWithoutHints: json['solvedWithoutHints'] as int? ?? 0,
      fewestMoves: json['fewestMoves'] as int?,
      fewestMovesLevel: json['fewestMovesLevel'] as int?,
      totalMoves: json['totalMoves'] as int? ?? 0,
      movesRecorded: json['movesRecorded'] as int? ?? 0,
    );
  }
}

/// The player's best results in one level.
///
/// Only levels solved since per-level records exist have one, so a solved
/// level may have no record.
class LevelRecord {
  const LevelRecord({
    required this.bestTime,
    required this.fewestMoves,
    this.solvedWithoutHints = false,
  });

  /// Fastest solve of the level (whole seconds).
  final Duration bestTime;

  /// Fewest moves the level was solved in.
  final int fewestMoves;

  /// Whether the level was ever solved without asking for a hint.
  final bool solvedWithoutHints;

  /// This record merged with a new solve: each part keeps the better value.
  LevelRecord improvedBy({
    required Duration time,
    required int moves,
    required int hints,
  }) => LevelRecord(
    bestTime: time.inSeconds < bestTime.inSeconds ? time : bestTime,
    fewestMoves: moves < fewestMoves ? moves : fewestMoves,
    solvedWithoutHints: solvedWithoutHints || hints == 0,
  );

  Map<String, Object?> toJson() => {
    'bestSeconds': bestTime.inSeconds,
    'fewestMoves': fewestMoves,
    'noHints': solvedWithoutHints,
  };

  factory LevelRecord.fromJson(Map<String, Object?> json) => LevelRecord(
    bestTime: Duration(seconds: json['bestSeconds']! as int),
    fewestMoves: json['fewestMoves']! as int,
    solvedWithoutHints: json['noHints'] as bool? ?? false,
  );

  /// Encodes a level -> record map (JSON object keys must be strings).
  static Map<String, Object?> mapToJson(Map<int, LevelRecord> records) => {
    for (final e in records.entries) '${e.key}': e.value.toJson(),
  };

  /// Decodes [mapToJson]'s output, skipping entries that do not parse.
  static Map<int, LevelRecord> mapFromJson(Map<String, Object?> json) {
    final records = <int, LevelRecord>{};
    for (final e in json.entries) {
      final level = int.tryParse(e.key);
      if (level == null) continue;
      try {
        records[level] = LevelRecord.fromJson(e.value! as Map<String, Object?>);
      } on Object {
        // A single damaged entry should not lose the others.
      }
    }
    return records;
  }
}

/// The player's in-game currency ("yıldız tozu", star dust) and the free
/// hint / undo tokens won every tenth level.
class Wallet {
  const Wallet({
    this.dust = 0,
    this.hintTokens = 0,
    this.undoTokens = 0,
    this.rewindTokens = 0,
  });

  /// What a player starts with (also given once to players who updated):
  /// enough for a theme, or a few hints, right away.
  static const initial = Wallet(dust: 150);

  final int dust;
  final int hintTokens;
  final int undoTokens;

  /// "Hatasız" tokens (bought in the shop).
  final int rewindTokens;

  Wallet copyWith({
    int? dust,
    int? hintTokens,
    int? undoTokens,
    int? rewindTokens,
  }) => Wallet(
    dust: dust ?? this.dust,
    hintTokens: hintTokens ?? this.hintTokens,
    undoTokens: undoTokens ?? this.undoTokens,
    rewindTokens: rewindTokens ?? this.rewindTokens,
  );

  Map<String, Object?> toJson() => {
    'dust': dust,
    'hintTokens': hintTokens,
    'undoTokens': undoTokens,
    'rewindTokens': rewindTokens,
  };

  factory Wallet.fromJson(Map<String, Object?> json) => Wallet(
    dust: json['dust'] as int? ?? 0,
    hintTokens: json['hintTokens'] as int? ?? 0,
    undoTokens: json['undoTokens'] as int? ?? 0,
    rewindTokens: json['rewindTokens'] as int? ?? 0,
  );
}

/// The player's shop inventory: bought item ids and the item in use of
/// each kind (`null` = the free default). Ids are defined in
/// `game/cosmetics.dart`.
class Cosmetics {
  const Cosmetics({
    this.owned = const {},
    this.theme,
    this.star,
    this.moon,
    this.starColor,
    this.moonColor,
  });

  final Set<String> owned;
  final String? theme;

  /// Star and moon shapes in use.
  final String? star;
  final String? moon;

  /// Colours of the stars and the moons.
  final String? starColor;
  final String? moonColor;

  Cosmetics copyWith({
    Set<String>? owned,
    String? theme,
    String? star,
    String? moon,
    String? starColor,
    String? moonColor,
  }) => Cosmetics(
    owned: owned ?? this.owned,
    theme: theme ?? this.theme,
    star: star ?? this.star,
    moon: moon ?? this.moon,
    starColor: starColor ?? this.starColor,
    moonColor: moonColor ?? this.moonColor,
  );

  Map<String, Object?> toJson() => {
    'owned': owned.toList()..sort(),
    'theme': theme,
    'star': star,
    'moon': moon,
    'starColor': starColor,
    'moonColor': moonColor,
  };

  factory Cosmetics.fromJson(Map<String, Object?> json) => Cosmetics(
    owned: {
      for (final id in json['owned'] as List<Object?>? ?? const [])
        if (id is String) id,
    },
    theme: json['theme'] as String?,
    star: json['star'] as String?,
    moon: json['moon'] as String?,
    starColor: json['starColor'] as String?,
    moonColor: json['moonColor'] as String?,
  );
}

/// Bookkeeping of the ads (see `game/ads.dart`): solves since the last
/// full-screen ad, how many "watch an ad for dust" rewards were taken on
/// which day, and whether full-screen ads are switched off.
class AdState {
  const AdState({
    this.solvesSinceInterstitial = 0,
    this.dustAdsDay = 0,
    this.dustAdsToday = 0,
    this.adFree = false,
  });

  final int solvesSinceInterstitial;

  /// No full-screen ads any more (from a code; later also a purchase).
  /// Kept with the cloud save, so it moves to a new phone.
  final bool adFree;

  /// The day [dustAdsToday] counts, as `yyyymmdd` (0 = never).
  final int dustAdsDay;
  final int dustAdsToday;

  AdState copyWith({
    int? solvesSinceInterstitial,
    int? dustAdsDay,
    int? dustAdsToday,
    bool? adFree,
  }) => AdState(
    solvesSinceInterstitial:
        solvesSinceInterstitial ?? this.solvesSinceInterstitial,
    dustAdsDay: dustAdsDay ?? this.dustAdsDay,
    dustAdsToday: dustAdsToday ?? this.dustAdsToday,
    adFree: adFree ?? this.adFree,
  );

  Map<String, Object?> toJson() => {
    'solvesSinceInterstitial': solvesSinceInterstitial,
    'dustAdsDay': dustAdsDay,
    'dustAdsToday': dustAdsToday,
    if (adFree) 'adFree': true,
  };

  factory AdState.fromJson(Map<String, Object?> json) => AdState(
    solvesSinceInterstitial: json['solvesSinceInterstitial'] as int? ?? 0,
    dustAdsDay: json['dustAdsDay'] as int? ?? 0,
    dustAdsToday: json['dustAdsToday'] as int? ?? 0,
    adFree: json['adFree'] as bool? ?? false,
  );
}

/// Player preferences.
class AppSettings {
  const AppSettings({
    this.darkMode = true,
    this.sfxVolume = 55,
    this.tutorialDone = false,
    this.vibration = true,
    this.language,
    this.dailyReminder,
    this.challengeSeen = false,
  });

  /// Dark theme (the design's default) or light theme.
  final bool darkMode;

  /// Sound effect volume, 0-100.
  final int sfxVolume;

  /// Whether the player finished or skipped the tutorial.
  final bool tutorialDone;

  /// Vibrate on a shown mistake and on a win.
  final bool vibration;

  /// The language code the player picked (e.g. `en`), or `null` to follow
  /// the phone's language.
  final String? language;

  /// Whether the daily puzzle reminder is on; `null` until the player was
  /// asked (after their first daily).
  final bool? dailyReminder;

  /// Whether the challenge level ("Meydan okuma") was explained once; later
  /// challenges only show an icon by the level number.
  final bool challengeSeen;

  AppSettings copyWith({
    bool? darkMode,
    int? sfxVolume,
    bool? tutorialDone,
    bool? vibration,
    bool? challengeSeen,
  }) => AppSettings(
    darkMode: darkMode ?? this.darkMode,
    sfxVolume: sfxVolume ?? this.sfxVolume,
    tutorialDone: tutorialDone ?? this.tutorialDone,
    vibration: vibration ?? this.vibration,
    language: language,
    dailyReminder: dailyReminder,
    challengeSeen: challengeSeen ?? this.challengeSeen,
  );

  /// The same settings with [language] (`null`: the phone's language).
  AppSettings withLanguage(String? language) => AppSettings(
    darkMode: darkMode,
    sfxVolume: sfxVolume,
    tutorialDone: tutorialDone,
    vibration: vibration,
    language: language,
    dailyReminder: dailyReminder,
    challengeSeen: challengeSeen,
  );

  /// The same settings with the daily reminder turned [on] (or off).
  AppSettings withDailyReminder(bool on) => AppSettings(
    darkMode: darkMode,
    sfxVolume: sfxVolume,
    tutorialDone: tutorialDone,
    vibration: vibration,
    language: language,
    dailyReminder: on,
    challengeSeen: challengeSeen,
  );

  Map<String, Object?> toJson() => {
    'darkMode': darkMode,
    'sfxVolume': sfxVolume,
    'tutorialDone': tutorialDone,
    'vibration': vibration,
    if (language != null) 'language': language,
    if (dailyReminder != null) 'dailyReminder': dailyReminder,
    if (challengeSeen) 'challengeSeen': true,
  };

  factory AppSettings.fromJson(Map<String, Object?> json) => AppSettings(
    darkMode: json['darkMode'] as bool? ?? true,
    sfxVolume: (json['sfxVolume'] as int? ?? 55).clamp(0, 100),
    tutorialDone: json['tutorialDone'] as bool? ?? false,
    vibration: json['vibration'] as bool? ?? true,
    language: json['language'] as String?,
    dailyReminder: json['dailyReminder'] as bool?,
    challengeSeen: json['challengeSeen'] as bool? ?? false,
  );
}

/// An unfinished level, saved so it can be resumed after the app restarts.
///
/// Only the level number is stored for the puzzle itself: levels are
/// deterministic, so the puzzle is regenerated from it.
class SavedGame {
  const SavedGame({
    required this.level,
    required this.board,
    this.history = const [],
    this.elapsed = Duration.zero,
    this.hintsUsed = 0,
    this.moves = 0,
    this.undosUsed = 0,
  });

  final int level;

  /// The board as text rows (see `Board.toString`).
  final String board;

  /// Undo history, oldest first, in the same text format.
  final List<String> history;

  final Duration elapsed;
  final int hintsUsed;

  /// Moves made so far (taps and applied hints).
  final int moves;

  /// Undos pressed in this level (the first ones are free).
  final int undosUsed;

  Map<String, Object?> toJson() => {
    'level': level,
    'board': board,
    'history': history,
    'elapsedSeconds': elapsed.inSeconds,
    'hintsUsed': hintsUsed,
    'moves': moves,
    'undosUsed': undosUsed,
  };

  factory SavedGame.fromJson(Map<String, Object?> json) => SavedGame(
    level: json['level']! as int,
    board: json['board']! as String,
    history: [
      for (final b in json['history'] as List<Object?>? ?? const [])
        b! as String,
    ],
    elapsed: Duration(seconds: json['elapsedSeconds'] as int? ?? 0),
    hintsUsed: json['hintsUsed'] as int? ?? 0,
    moves: json['moves'] as int? ?? 0,
    undosUsed: json['undosUsed'] as int? ?? 0,
  );
}

/// An unfinished daily puzzle. Unlike [SavedGame] it keeps the puzzle
/// itself (daily puzzles come from the server) and when the server started
/// the attempt.
class SavedDaily {
  const SavedDaily({
    required this.puzzle,
    required this.startedAt,
    required this.board,
    this.history = const [],
    this.elapsed = Duration.zero,
    this.hintsUsed = 0,
    this.moves = 0,
    this.undosUsed = 0,
  });

  /// Play time so far (the clock stops while the player is away).
  final Duration elapsed;

  /// The puzzle in its public JSON form (see `DailyPuzzle.toPublicJson`).
  final Map<String, Object?> puzzle;

  /// When the server recorded the start of the attempt.
  final DateTime startedAt;

  /// The board as text rows (see `Board.toString`).
  final String board;

  /// Undo history, oldest first, in the same text format.
  final List<String> history;

  final int hintsUsed;
  final int moves;
  final int undosUsed;

  Map<String, Object?> toJson() => {
    'puzzle': puzzle,
    'startedAt': startedAt.toUtc().toIso8601String(),
    'board': board,
    'history': history,
    'hintsUsed': hintsUsed,
    'moves': moves,
    'undosUsed': undosUsed,
    'elapsedSeconds': elapsed.inSeconds,
  };

  factory SavedDaily.fromJson(Map<String, Object?> json) => SavedDaily(
    puzzle: (json['puzzle']! as Map).cast<String, Object?>(),
    startedAt: DateTime.parse(json['startedAt']! as String),
    board: json['board']! as String,
    history: [
      for (final b in json['history'] as List<Object?>? ?? const [])
        b! as String,
    ],
    hintsUsed: json['hintsUsed'] as int? ?? 0,
    moves: json['moves'] as int? ?? 0,
    undosUsed: json['undosUsed'] as int? ?? 0,
    elapsed: Duration(seconds: json['elapsedSeconds'] as int? ?? 0),
  );
}

/// Everything the daily puzzle keeps on the phone: the streak with its
/// freezes, the unfinished (or solved but not yet sent) daily game, and the
/// last day whose prizes were already looked up.
class DailyData {
  const DailyData({
    this.streak = DailyStreak.initial,
    this.game,
    this.prizesCheckedDay,
    this.playedDay,
    this.lockedDay,
  });

  final DailyStreak streak;

  /// The daily in progress; stays saved after the win until the result
  /// reached the server.
  final SavedDaily? game;

  /// The last day (`DailyDay.key`) whose leaderboard was checked for a
  /// prize, so a prize is never given twice.
  final String? prizesCheckedDay;

  /// The last day (`DailyDay.key`) whose daily was opened on this phone,
  /// with whichever profile.
  final String? playedDay;

  /// A day (`DailyDay.key`) on which this phone switched profiles after
  /// opening that day's daily (linking to Google Play, unlinking, deleting
  /// the account): no new attempt of that day may start on this phone, so a
  /// day cannot be played twice by switching accounts.
  final String? lockedDay;

  DailyData copyWith({
    DailyStreak? streak,
    SavedDaily? game,
    bool clearGame = false,
    String? prizesCheckedDay,
    String? playedDay,
    String? lockedDay,
  }) => DailyData(
    streak: streak ?? this.streak,
    game: clearGame ? null : (game ?? this.game),
    prizesCheckedDay: prizesCheckedDay ?? this.prizesCheckedDay,
    playedDay: playedDay ?? this.playedDay,
    lockedDay: lockedDay ?? this.lockedDay,
  );

  Map<String, Object?> toJson() => {
    'streak': streak.toJson(),
    if (game != null) 'game': game!.toJson(),
    if (prizesCheckedDay != null) 'prizesCheckedDay': prizesCheckedDay,
    if (playedDay != null) 'playedDay': playedDay,
    if (lockedDay != null) 'lockedDay': lockedDay,
  };

  factory DailyData.fromJson(Map<String, Object?> json) {
    final streak = json['streak'] as Map?;
    final game = json['game'] as Map?;
    return DailyData(
      streak: streak == null
          ? DailyStreak.initial
          : DailyStreak.fromJson(streak.cast<String, Object?>()),
      game: game == null ? null : SavedDaily.fromJson(game.cast()),
      prizesCheckedDay: json['prizesCheckedDay'] as String?,
      playedDay: json['playedDay'] as String?,
      lockedDay: json['lockedDay'] as String?,
    );
  }
}

/// The copy of the player's data kept with the profile on the server for a
/// player linked to Google Play, so it moves to a new phone: progress,
/// per-level records, wallet, shop inventory, the tutorial and ad-free
/// state. Settings (sound, language, theme) and the unfinished level stay on
/// the phone; the daily streak is saved separately.
///
/// Its server shape is checked by `validSave` in server/firestore.rules.
class CloudSave {
  const CloudSave({
    required this.progress,
    required this.levelRecords,
    required this.wallet,
    required this.cosmetics,
    required this.tutorialDone,
    this.adFree = false,
    this.savedAt,
  });

  /// Format version, for changes to this layout.
  static const version = 1;

  final Progress progress;
  final Map<int, LevelRecord> levelRecords;
  final Wallet wallet;
  final Cosmetics cosmetics;
  final bool tutorialDone;

  /// Whether full-screen ads are switched off for this account.
  final bool adFree;

  /// When the server stored it (`null` for a save made on the phone).
  final DateTime? savedAt;

  /// The level the player would continue with.
  int get level => progress.currentLevel;

  /// The saved data without [savedAt] (the server adds its own time).
  Map<String, Object?> toJson() => {
    'version': version,
    'progress': progress.toJson(),
    'levelRecords': LevelRecord.mapToJson(levelRecords),
    'wallet': wallet.toJson(),
    'cosmetics': cosmetics.toJson(),
    'tutorialDone': tutorialDone,
    'adFree': adFree,
  };

  /// Reads [toJson]'s output as it comes back from the server (nested maps
  /// may have any key and value types).
  factory CloudSave.fromJson(Map<String, Object?> json, {DateTime? savedAt}) {
    Map<String, Object?> map(Object? value) =>
        value is Map ? value.cast<String, Object?>() : const {};
    return CloudSave(
      progress: Progress.fromJson(map(json['progress'])),
      levelRecords: LevelRecord.mapFromJson(map(json['levelRecords'])),
      wallet: Wallet.fromJson(map(json['wallet'])),
      cosmetics: Cosmetics.fromJson(map(json['cosmetics'])),
      tutorialDone: json['tutorialDone'] as bool? ?? false,
      adFree: json['adFree'] as bool? ?? false,
      savedAt: savedAt,
    );
  }

  /// Whether [other] holds the same data (ignoring [savedAt]).
  bool sameDataAs(CloudSave other) =>
      jsonEncode(toJson()) == jsonEncode(other.toJson());
}

/// Where progress and the unfinished game are kept.
///
/// Reads are synchronous (data is loaded once at start-up); writes are
/// fire-and-forget.
abstract interface class GameStorage {
  Progress loadProgress();
  Future<void> saveProgress(Progress progress);

  AppSettings loadSettings();
  Future<void> saveSettings(AppSettings settings);

  SavedGame? loadGame();
  Future<void> saveGame(SavedGame game);
  Future<void> clearGame();

  /// Best results per level number.
  Map<int, LevelRecord> loadLevelRecords();
  Future<void> saveLevelRecords(Map<int, LevelRecord> records);

  /// The currency and tokens; [Wallet.initial] before anything was saved.
  Wallet loadWallet();
  Future<void> saveWallet(Wallet wallet);

  /// Bought shop items and the ones in use.
  Cosmetics loadCosmetics();
  Future<void> saveCosmetics(Cosmetics cosmetics);

  /// Ad bookkeeping.
  AdState loadAds();
  Future<void> saveAds(AdState ads);

  /// Daily puzzle streak and unfinished daily game.
  DailyData loadDaily();
  Future<void> saveDaily(DailyData daily);

  /// Ids of the store purchases already delivered (so a purchase that Play
  /// reports again is not given twice).
  Set<String> loadDeliveredPurchases();
  Future<void> saveDeliveredPurchases(Set<String> ids);
}

/// The storage used by the app. Defaults to an in-memory store; `main`
/// overrides it with [SharedPreferencesStorage].
final storageProvider = Provider<GameStorage>((ref) => MemoryStorage());

/// Keeps everything in memory; used by tests and as a safe default.
class MemoryStorage implements GameStorage {
  // Private fields cannot be named parameters, so no initializing formals.
  MemoryStorage({
    Progress progress = const Progress(),
    SavedGame? game,
    AppSettings settings = const AppSettings(),
    Map<int, LevelRecord> levelRecords = const {},
    Wallet wallet = Wallet.initial,
    Cosmetics cosmetics = const Cosmetics(),
    AdState ads = const AdState(),
    DailyData daily = const DailyData(),
    Set<String> deliveredPurchases = const {},
  })
    // ignore: prefer_initializing_formals
    : _progress = progress,
       // ignore: prefer_initializing_formals
       _game = game,
       // ignore: prefer_initializing_formals
       _settings = settings,
       // ignore: prefer_initializing_formals
       _levelRecords = levelRecords,
       // ignore: prefer_initializing_formals
       _wallet = wallet,
       // ignore: prefer_initializing_formals
       _cosmetics = cosmetics,
       // ignore: prefer_initializing_formals
       _ads = ads,
       // ignore: prefer_initializing_formals
       _daily = daily,
       // ignore: prefer_initializing_formals
       _deliveredPurchases = deliveredPurchases;

  Progress _progress;
  SavedGame? _game;
  AppSettings _settings;
  Map<int, LevelRecord> _levelRecords;
  Wallet _wallet;
  Cosmetics _cosmetics;
  AdState _ads;
  DailyData _daily;
  Set<String> _deliveredPurchases;

  @override
  Set<String> loadDeliveredPurchases() => _deliveredPurchases;

  @override
  Future<void> saveDeliveredPurchases(Set<String> ids) async =>
      _deliveredPurchases = Set.unmodifiable(ids);

  @override
  DailyData loadDaily() => _daily;

  @override
  Future<void> saveDaily(DailyData daily) async => _daily = daily;

  @override
  AdState loadAds() => _ads;

  @override
  Future<void> saveAds(AdState ads) async => _ads = ads;

  @override
  Cosmetics loadCosmetics() => _cosmetics;

  @override
  Future<void> saveCosmetics(Cosmetics cosmetics) async =>
      _cosmetics = cosmetics;

  @override
  Wallet loadWallet() => _wallet;

  @override
  Future<void> saveWallet(Wallet wallet) async => _wallet = wallet;

  @override
  Progress loadProgress() => _progress;

  @override
  Future<void> saveProgress(Progress progress) async => _progress = progress;

  @override
  AppSettings loadSettings() => _settings;

  @override
  Future<void> saveSettings(AppSettings settings) async => _settings = settings;

  @override
  SavedGame? loadGame() => _game;

  @override
  Future<void> saveGame(SavedGame game) async => _game = game;

  @override
  Future<void> clearGame() async => _game = null;

  @override
  Map<int, LevelRecord> loadLevelRecords() => _levelRecords;

  @override
  Future<void> saveLevelRecords(Map<int, LevelRecord> records) async =>
      _levelRecords = Map.unmodifiable(records);
}

/// Persists data as JSON strings in shared_preferences.
class SharedPreferencesStorage implements GameStorage {
  SharedPreferencesStorage(this._prefs);

  static const _progressKey = 'progress.v1';
  static const _gameKey = 'savedGame.v1';
  static const _settingsKey = 'settings.v1';
  static const _levelRecordsKey = 'levelRecords.v1';
  static const _walletKey = 'wallet.v1';
  static const _cosmeticsKey = 'cosmetics.v1';
  static const _adsKey = 'ads.v1';
  static const _dailyKey = 'daily.v1';
  static const _purchasesKey = 'purchases.v1';

  final SharedPreferencesWithCache _prefs;

  /// Opens the store and loads its keys into memory.
  static Future<SharedPreferencesStorage> open() async =>
      SharedPreferencesStorage(
        await SharedPreferencesWithCache.create(
          cacheOptions: const SharedPreferencesWithCacheOptions(
            allowList: {
              _progressKey,
              _gameKey,
              _settingsKey,
              _levelRecordsKey,
              _walletKey,
              _cosmeticsKey,
              _adsKey,
              _dailyKey,
              _purchasesKey,
            },
          ),
        ),
      );

  @override
  AppSettings loadSettings() =>
      _decode(_prefs.getString(_settingsKey), AppSettings.fromJson) ??
      const AppSettings();

  @override
  Future<void> saveSettings(AppSettings settings) =>
      _prefs.setString(_settingsKey, jsonEncode(settings.toJson()));

  @override
  Progress loadProgress() =>
      _decode(_prefs.getString(_progressKey), Progress.fromJson) ??
      const Progress();

  @override
  Future<void> saveProgress(Progress progress) =>
      _prefs.setString(_progressKey, jsonEncode(progress.toJson()));

  @override
  SavedGame? loadGame() =>
      _decode(_prefs.getString(_gameKey), SavedGame.fromJson);

  @override
  Future<void> saveGame(SavedGame game) =>
      _prefs.setString(_gameKey, jsonEncode(game.toJson()));

  @override
  Future<void> clearGame() => _prefs.remove(_gameKey);

  @override
  Wallet loadWallet() =>
      _decode(_prefs.getString(_walletKey), Wallet.fromJson) ?? Wallet.initial;

  @override
  Future<void> saveWallet(Wallet wallet) =>
      _prefs.setString(_walletKey, jsonEncode(wallet.toJson()));

  @override
  AdState loadAds() =>
      _decode(_prefs.getString(_adsKey), AdState.fromJson) ?? const AdState();

  @override
  Future<void> saveAds(AdState ads) =>
      _prefs.setString(_adsKey, jsonEncode(ads.toJson()));

  @override
  DailyData loadDaily() =>
      _decode(_prefs.getString(_dailyKey), DailyData.fromJson) ??
      const DailyData();

  @override
  Future<void> saveDaily(DailyData daily) =>
      _prefs.setString(_dailyKey, jsonEncode(daily.toJson()));

  @override
  Set<String> loadDeliveredPurchases() =>
      _decode(
        _prefs.getString(_purchasesKey),
        (json) => {
          for (final id in json['delivered'] as List<Object?>? ?? const [])
            if (id is String) id,
        },
      ) ??
      const {};

  @override
  Future<void> saveDeliveredPurchases(Set<String> ids) => _prefs.setString(
    _purchasesKey,
    jsonEncode({'delivered': ids.toList()..sort()}),
  );

  @override
  Cosmetics loadCosmetics() =>
      _decode(_prefs.getString(_cosmeticsKey), Cosmetics.fromJson) ??
      const Cosmetics();

  @override
  Future<void> saveCosmetics(Cosmetics cosmetics) =>
      _prefs.setString(_cosmeticsKey, jsonEncode(cosmetics.toJson()));

  @override
  Map<int, LevelRecord> loadLevelRecords() =>
      _decode(_prefs.getString(_levelRecordsKey), LevelRecord.mapFromJson) ??
      const {};

  @override
  Future<void> saveLevelRecords(Map<int, LevelRecord> records) => _prefs
      .setString(_levelRecordsKey, jsonEncode(LevelRecord.mapToJson(records)));

  /// Decodes [raw], returning `null` for missing or corrupt data.
  static T? _decode<T>(String? raw, T Function(Map<String, Object?>) fromJson) {
    if (raw == null) return null;
    try {
      return fromJson(jsonDecode(raw) as Map<String, Object?>);
    } on Object {
      return null;
    }
  }
}
