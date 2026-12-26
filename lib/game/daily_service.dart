import '../core/codes.dart';
import '../core/daily.dart';
import '../core/daily_puzzles.dart';
import '../core/model.dart';
import '../core/seeded_random.dart';
import '../storage/game_storage.dart' show CloudSave;

/// Why a daily-puzzle request did not work.
enum DailyProblem {
  /// No internet connection (the daily puzzle needs one).
  offline,

  /// The day's puzzle is not released yet.
  notReady,

  /// The day is over: no new attempt and no result is accepted any more.
  closed,

  /// The server refused the result (the board is not the solution).
  rejected,

  /// The player has no profile name yet.
  noName,

  /// Linking to Google Play did not work (cancelled, or Play Games is
  /// missing or failed).
  linkFailed,

  /// Today's daily was already played on this phone with another profile
  /// (see `DailyData.lockedDay`).
  playedOnDevice,

  /// The server (Firebase) answered with an error other than the ones
  /// above; [DailyException.detail] holds its code.
  server,
}

/// Thrown by [DailyService] calls that fail for a reason the app can tell the
/// player about.
class DailyException implements Exception {
  const DailyException(this.problem, [this.detail]);

  final DailyProblem problem;

  /// The server's error code for [DailyProblem.server], shown to the player
  /// so a report can name it.
  final String? detail;

  @override
  String toString() =>
      'DailyException(${problem.name}${detail == null ? '' : ', $detail'})';
}

/// The player's attempt at one day's puzzle, as the server sees it.
class DailyAttempt {
  const DailyAttempt({
    required this.puzzle,
    required this.startedAt,
    this.result,
  });

  /// The puzzle, without its solution.
  final DailyPuzzle puzzle;

  /// When the server recorded the start; the daily clock runs from here.
  final DateTime startedAt;

  /// The result, if the player already solved this day (only the first
  /// attempt counts, so the puzzle cannot be played again).
  final DailyEntry? result;
}

/// One row of a leaderboard.
class DailyEntry {
  const DailyEntry({
    required this.rank,
    required this.name,
    required this.result,
    this.isMe = false,
  });

  /// 1-based place.
  final int rank;

  /// Profile name.
  final String name;

  final DailyResult result;

  /// Whether this row is the player's own.
  final bool isMe;
}

/// The top of one day's leaderboard and the player's own row.
class DailyLeaderboard {
  const DailyLeaderboard({
    required this.day,
    required this.top,
    required this.players,
    this.me,
  });

  final DailyDay day;

  /// The best results (as many as asked for), best first.
  final List<DailyEntry> top;

  /// The player's row, or `null` if they did not solve that day.
  final DailyEntry? me;

  /// How many players solved that day.
  final int players;
}

/// Everything the daily puzzle needs from the server. The app only talks to
/// this interface: Firebase on Android, [FakeDailyService] on Windows and in
/// tests. Every call may throw [DailyException].
abstract interface class DailyService {
  /// The puzzle of [day] without its solution (for its difficulty before
  /// playing). [DailyProblem.notReady] before the day starts.
  Future<DailyPuzzle> puzzle(DailyDay day);

  /// Starts (or looks up) the player's only attempt at [day]: the first call
  /// records the start time, later calls return the same attempt.
  Future<DailyAttempt> start(DailyDay day);

  /// Sends the solved [board] of [day] with its play time in [seconds] and
  /// returns the player's row. The server refuses a time longer than the
  /// time since the start ([DailyProblem.rejected]). Sending again returns
  /// the row of the first result.
  Future<DailyEntry> submit(
    DailyDay day, {
    required Board board,
    required int seconds,
    required int moves,
    required int helpers,
  });

  /// The leaderboard of [day].
  Future<DailyLeaderboard> leaderboard(
    DailyDay day, {
    int top = DailyRules.leaderboardTop,
  });

  /// The player's own row of [day], or `null` if they did not solve it.
  /// Cheaper than [leaderboard] (no top rows): for the menu and prizes.
  Future<DailyEntry?> myEntry(DailyDay day);

  /// The player's profile name, or `null` before one was chosen.
  Future<String?> profileName();

  /// Sets the profile name (trimmed; see [DailyRules.isValidName]).
  Future<void> setProfileName(String name);

  /// Whether the profile is linked to Google Play (so it survives a new
  /// phone).
  Future<bool> isLinkedToGooglePlay();

  /// Links the profile to the player's Google Play account. Returns `true`
  /// when that account already had a profile (from another phone) and the
  /// app switched to it: its name and saved streak apply from now on.
  /// [DailyProblem.linkFailed] when the player cancels or Play Games fails.
  Future<bool> linkGooglePlay();

  /// Deletes the profile, the player's leaderboard rows and the account
  /// itself. A row of a day that is still open cannot be deleted before the
  /// day closes (see firestore.rules), so it remains on that one
  /// leaderboard.
  Future<void> deleteAccount();

  /// Unlinks this phone from the Google Play account: signs out, so the
  /// next request starts a new anonymous profile. Everything stays on the
  /// server with the Google Play account and comes back when it is linked
  /// again (possibly after switching accounts in the Play Games app).
  Future<void> unlinkGooglePlay();

  /// Keeps a copy of [streak] with the profile, for a new phone.
  Future<void> saveStreak(DailyStreak streak);

  /// The streak kept with the profile, or `null` if there is none.
  Future<DailyStreak?> loadStreak();

  /// Replaces the profile's cloud save with [save] (see [CloudSave]).
  Future<void> saveCloud(CloudSave save);

  /// The profile's cloud save, or `null` if there is none.
  Future<CloudSave?> loadCloud();

  /// Uses the redeem [code] (normalized, see [RedeemCodes.normalize]) for
  /// this account and returns what it gives; the caller hands that out.
  /// Throws [CodeException].
  Future<CodeReward> redeemCode(String code);
}

/// A code of [FakeDailyService].
class FakeCode {
  FakeCode(this.reward, {this.maxUses = 1, this.expiresAt});

  final CodeReward reward;
  final int maxUses;
  final DateTime? expiresAt;
  int uses = 0;
}

/// A [DailyService] that runs on the phone itself, for Windows (development)
/// and tests: puzzles come from [generateDaily] with a fixed development
/// secret and the leaderboard has made-up players.
class FakeDailyService implements DailyService {
  FakeDailyService({
    required DateTime Function() clock,
    this.secret = 0xDE7E10,
    this.otherPlayers = 12,
    this.offline = false,
    String? name,
  }) // Private fields cannot be named parameters.
    // ignore: prefer_initializing_formals
    : _clock = clock,
       // ignore: prefer_initializing_formals
       _name = name;

  final DateTime Function() _clock;

  /// Seed source of the puzzles (not the real, secret one).
  final int secret;

  /// How many made-up players solve each day.
  final int otherPlayers;

  /// Set to make every call fail with [DailyProblem.offline].
  bool offline;

  String? _name;
  final _starts = <DailyDay, DateTime>{};
  final _results = <DailyDay, DailyResult>{};

  static const _names = [
    'Nova', 'Orion', 'Luna', 'Vega', 'Atlas', 'Lyra', 'Sirius', 'Altair', //
    'Mira', 'Rigel', 'Cassie', 'Deneb', 'Elara', 'Pollux', 'Talia', 'Juno',
  ];

  DailyDay get _today => DailyDay.of(_clock());

  void _checkOnline() {
    if (offline) throw const DailyException(DailyProblem.offline);
  }

  DailyPuzzle _solved(DailyDay day) => generateDaily(day, secret);

  @override
  Future<DailyPuzzle> puzzle(DailyDay day) async {
    _checkOnline();
    if (day.compareTo(_today) > 0) {
      throw const DailyException(DailyProblem.notReady);
    }
    // Drop the solution, as the real server does.
    return DailyPuzzle.fromJson(_solved(day).toPublicJson());
  }

  @override
  Future<DailyAttempt> start(DailyDay day) async {
    _checkOnline();
    if (_name == null) throw const DailyException(DailyProblem.noName);
    final result = _results[day];
    if (result == null && day != _today) {
      throw DailyException(
        day.compareTo(_today) > 0 ? DailyProblem.notReady : DailyProblem.closed,
      );
    }
    final startedAt = _starts.putIfAbsent(day, _clock);
    return DailyAttempt(
      puzzle: await puzzle(day),
      startedAt: startedAt,
      result: result == null ? null : _rowOf(day, result),
    );
  }

  @override
  Future<DailyEntry> submit(
    DailyDay day, {
    required Board board,
    required int seconds,
    required int moves,
    required int helpers,
  }) async {
    _checkOnline();
    final earlier = _results[day];
    if (earlier != null) return _rowOf(day, earlier);
    final startedAt = _starts[day];
    final now = _clock();
    if (startedAt == null || !day.acceptsResultAt(now)) {
      throw const DailyException(DailyProblem.closed);
    }
    final sinceStart = now.difference(startedAt).inSeconds;
    if (board != _solved(day).solution ||
        seconds < 0 ||
        seconds > sinceStart + DailyRules.clockSlack.inSeconds) {
      throw const DailyException(DailyProblem.rejected);
    }
    final result = DailyResult(
      seconds: seconds,
      moves: moves,
      helpers: helpers,
      submittedAt: now,
    );
    _results[day] = result;
    return _rowOf(day, result);
  }

  @override
  Future<DailyLeaderboard> leaderboard(
    DailyDay day, {
    int top = DailyRules.leaderboardTop,
  }) async {
    _checkOnline();
    final rows = _ranked(day);
    return DailyLeaderboard(
      day: day,
      top: rows.take(top).toList(),
      players: rows.length,
      me: rows.where((r) => r.isMe).firstOrNull,
    );
  }

  @override
  Future<DailyEntry?> myEntry(DailyDay day) async {
    _checkOnline();
    return _ranked(day).where((r) => r.isMe).firstOrNull;
  }

  @override
  Future<String?> profileName() async {
    _checkOnline();
    return _name;
  }

  @override
  Future<void> setProfileName(String name) async {
    _checkOnline();
    final trimmed = name.trim();
    if (!DailyRules.isValidName(trimmed)) {
      throw ArgumentError.value(name, 'name', 'not a valid profile name');
    }
    _name = trimmed;
  }

  /// Whether [linkGooglePlay] was called (and not undone by deletion).
  bool linked = false;

  /// What [linkGooglePlay] does: link (false), switch to an older profile
  /// with this name and streak (a pair), or fail (throws).
  ({String name, DailyStreak streak})? linkSwitchesTo;

  /// The cloud save of the profile [linkSwitchesTo] switches to.
  CloudSave? linkSwitchCloud;

  /// Set to make [linkGooglePlay] fail as if the player cancelled.
  bool linkFails = false;

  DailyStreak? _streak;

  @override
  Future<bool> isLinkedToGooglePlay() async => linked;

  @override
  Future<bool> linkGooglePlay() async {
    _checkOnline();
    if (linkFails) throw const DailyException(DailyProblem.linkFailed);
    linked = true;
    final other = linkSwitchesTo;
    if (other == null) return false;
    _name = other.name;
    _streak = other.streak;
    cloud = linkSwitchCloud;
    _starts.clear();
    _results.clear();
    return true;
  }

  @override
  Future<void> unlinkGooglePlay() async {
    _checkOnline();
    // A fresh anonymous profile: no name, not linked.
    linked = false;
    _name = null;
  }

  @override
  Future<void> deleteAccount() async {
    _checkOnline();
    _name = null;
    _streak = null;
    cloud = null;
    linked = false;
    final today = _today;
    // Like the real rules: an open day's row cannot be deleted yet.
    _results.removeWhere((day, _) => day != today);
  }

  @override
  Future<void> saveStreak(DailyStreak streak) async {
    _checkOnline();
    _streak = streak;
  }

  @override
  Future<DailyStreak?> loadStreak() async {
    _checkOnline();
    return _streak;
  }

  /// Redeem codes "on the server", by code.
  final codes = <String, FakeCode>{
    // A code to try the shop's code window on Windows.
    // Gives lost progress back, as for a player who reinstalled the game.
    'BACK2345': FakeCode(
      const CodeReward(solvedLevel: 177, dust: 2500),
      maxUses: 1000,
    ),
    'TEST2345': FakeCode(
      const CodeReward(
        dust: 500,
        hintTokens: 3,
        adFree: true,
        items: ['ocean'],
      ),
      maxUses: 1000,
    ),
  };
  final _usedCodes = <String>{};

  @override
  Future<CodeReward> redeemCode(String code) async {
    if (offline) throw const CodeException(CodeProblem.offline);
    final entry = codes[code];
    if (entry == null) throw const CodeException(CodeProblem.invalid);
    if (_usedCodes.contains(code)) {
      throw const CodeException(CodeProblem.alreadyUsed);
    }
    final expires = entry.expiresAt;
    if (expires != null && !_clock().isBefore(expires)) {
      throw const CodeException(CodeProblem.expired);
    }
    if (entry.uses >= entry.maxUses) {
      throw const CodeException(CodeProblem.usedUp);
    }
    entry.uses++;
    _usedCodes.add(code);
    return entry.reward;
  }

  /// The cloud save kept "on the server" (tests may set it).
  CloudSave? cloud;

  /// How many times [saveCloud] stored a save.
  int cloudSaves = 0;

  @override
  Future<void> saveCloud(CloudSave save) async {
    _checkOnline();
    cloud = CloudSave.fromJson(save.toJson(), savedAt: _clock());
    cloudSaves++;
  }

  @override
  Future<CloudSave?> loadCloud() async {
    _checkOnline();
    return cloud;
  }

  DailyEntry _rowOf(DailyDay day, DailyResult result) =>
      _ranked(day).firstWhere((r) => r.isMe);

  /// Made-up players of [day] plus the player, ranked.
  List<DailyEntry> _ranked(DailyDay day) {
    final random = SeededRandom(
      SeededRandom.deriveSeed(secret, DailyDay(2026, 1, 1).daysUntil(day)),
    );
    final results = <(String, DailyResult, bool)>[
      for (var i = 0; i < otherPlayers; i++)
        (
          _names[i % _names.length],
          DailyResult(
            seconds: 70 + random.nextInt(500),
            moves: 22 + random.nextInt(20),
            helpers: random.nextInt(6),
            submittedAt: day.start.add(Duration(minutes: random.nextInt(1400))),
          ),
          false,
        ),
      if (_results[day] case final mine?) (_name ?? '?', mine, true),
    ]..sort((a, b) => a.$2.compareTo(b.$2));
    return [
      for (var i = 0; i < results.length; i++)
        DailyEntry(
          rank: i + 1,
          name: results[i].$1,
          result: results[i].$2,
          isMe: results[i].$3,
        ),
    ];
  }
}
