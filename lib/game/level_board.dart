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

  /// The player's Google Play Games name.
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

  /// The player's row; `null` before their first score reached the board.
  final LevelBoardEntry? me;
}

/// Thrown by [LevelBoardService.load] when the player is not signed in to
/// Google Play Games (the board needs it).
class LevelBoardSignedOut implements Exception {
  const LevelBoardSignedOut();
}

/// The global "highest level solved" leaderboard: a Google Play Games
/// leaderboard on Android ([PlayLevelBoardService]), [FakeLevelBoardService]
/// on Windows and in tests. Levels are solved on the phone, so the board
/// cannot be checked by a server; Play's own score limits keep impossible
/// values off it.
abstract interface class LevelBoardService {
  /// Sends the highest solved [level] (the board keeps each player's best).
  /// Best effort: without a Play Games sign-in or offline it does nothing.
  Future<void> submit(int level);

  /// The best [top] players and the player's own row. Throws
  /// [LevelBoardSignedOut], or anything else when offline.
  Future<LevelBoard> load({int top = maxTop});

  /// Most rows Play Games hands out in one page.
  static const maxTop = 25;
}

/// The level leaderboard service; [FakeLevelBoardService] until the Play
/// Games one is plugged in on Android.
final levelBoardServiceProvider = Provider<LevelBoardService>(
  (ref) => FakeLevelBoardService(),
);

/// Sends the player's highest solved level (one below [progress]'s current
/// level) to the level leaderboard. Call after a win, at start and after
/// linking.
void submitBestLevel(LevelBoardService service, Progress progress) {
  final best = progress.currentLevel - 1;
  if (best >= 1) service.submit(best);
}

/// A made-up level leaderboard for Windows and tests.
class FakeLevelBoardService implements LevelBoardService {
  FakeLevelBoardService({this.signedIn = true});

  /// Whether the "player" is signed in to Play Games.
  bool signedIn;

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
    if (signedIn) submitted.add(level);
  }

  @override
  Future<LevelBoard> load({int top = LevelBoardService.maxTop}) async {
    if (!signedIn) throw const LevelBoardSignedOut();
    if (offline) throw Exception('offline');
    final best = submitted.isEmpty ? null : submitted.reduce(_max);
    final rows = [
      for (final (name, level) in _others)
        (name: name, level: level, me: false),
      if (best != null) (name: 'Me', level: best, me: true),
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
