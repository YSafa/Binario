import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/game_storage.dart' show Progress;

/// One row of the global level leaderboard.
class LevelBoardEntry {
  const LevelBoardEntry({
    required this.rank,
    required this.name,
    required this.level,
    this.isMe = false,
  });

  /// 1-based place.
  final int rank;

  /// The player's profile name (the same as on the daily leaderboard).
  final String name;

  /// The highest level the player solved.
  final int level;

  /// Whether this row is the player's own.
  final bool isMe;
}

/// The top of the global level leaderboard and the player's own row.
class LevelBoard {
  const LevelBoard({required this.top, this.me});

  final List<LevelBoardEntry> top;

  /// The player's row; `null` before their first level reached the board.
  final LevelBoardEntry? me;
}

/// Thrown by [LevelBoardService.load] when the player has no profile name
/// yet: only named players are on the board, and only they see it.
class LevelBoardNeedsName implements Exception {
  const LevelBoardNeedsName();
}

/// The global "highest level solved" leaderboard, next to the daily one on
/// Firebase (`levelBoard/{uid}`, see server/firestore.rules):
/// `FirebaseLevelBoardService` on Android, [FakeLevelBoardService] on
/// Windows and in tests. Levels are solved on the phone, so the server
/// cannot check them; an absurd row is fixed by hand.
abstract interface class LevelBoardService {
  /// Sends the highest solved [level] under the player's profile name.
  /// Best effort: without a name or offline it does nothing.
  Future<void> submit(int level);

  /// The best [top] players and the player's own row. Throws
  /// [LevelBoardNeedsName], or anything else when offline.
  Future<LevelBoard> load({int top = defaultTop});

  /// How many players the board lists above the player's own row.
  static const defaultTop = 25;
}

/// The level leaderboard service; [FakeLevelBoardService] until the
/// Firebase one is plugged in on Android.
final levelBoardServiceProvider = Provider<LevelBoardService>(
  (ref) => FakeLevelBoardService(),
);

/// Sends the player's highest solved level (one below [progress]'s current
/// level) to the level leaderboard. Call after a win, at start, after
/// choosing a profile name and after linking.
Future<void> submitBestLevel(LevelBoardService service, Progress progress) {
  final best = progress.currentLevel - 1;
  return best >= 1 ? service.submit(best) : Future.value();
}

/// A made-up level leaderboard for Windows and tests.
class FakeLevelBoardService implements LevelBoardService {
  FakeLevelBoardService({this.name = 'Me'});

  /// The player's profile name; `null` before one was chosen.
  String? name;

  /// Set to make [load] fail as if offline.
  bool offline = false;

  /// The levels sent so far, in order.
  final submitted = <int>[];

  static const _others = [
    ('Nova', 240), ('Orion', 188), ('Luna', 151), ('Vega', 97), //
    ('Atlas', 63), ('Lyra', 41), ('Sirius', 22), ('Mira', 9),
  ];

  @override
  Future<void> submit(int level) async {
    if (name != null) submitted.add(level);
  }

  @override
  Future<LevelBoard> load({int top = LevelBoardService.defaultTop}) async {
    // Yield first, like a real request.
    await Future<void>.delayed(Duration.zero);
    final me = name;
    if (me == null) throw const LevelBoardNeedsName();
    if (offline) throw Exception('offline');
    final best = submitted.isEmpty ? null : submitted.reduce(_max);
    final rows = [
      for (final (name, level) in _others)
        (name: name, level: level, me: false),
      if (best != null) (name: me, level: best, me: true),
    ]..sort((a, b) => b.level.compareTo(a.level));
    final entries = [
      for (var i = 0; i < rows.length; i++)
        LevelBoardEntry(
          rank: i + 1,
          name: rows[i].name,
          level: rows[i].level,
          isMe: rows[i].me,
        ),
    ];
    return LevelBoard(
      top: entries.take(top).toList(),
      me: entries.where((e) => e.isMe).firstOrNull,
    );
  }

  static int _max(int a, int b) => a > b ? a : b;
}
