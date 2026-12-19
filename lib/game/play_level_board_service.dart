import 'package:flutter/foundation.dart' show debugPrint;
import 'package:games_services/games_services.dart';

import '../game_services_ids.dart';
import 'level_board.dart';

/// The level leaderboard as a Google Play Games leaderboard
/// ([levelLeaderboardId], created in Play Console with score limits).
class PlayLevelBoardService implements LevelBoardService {
  @override
  Future<void> submit(int level) async {
    try {
      if (!await GameAuth.isSignedIn) return;
      await Leaderboards.submitScore(
        score: Score(androidLeaderboardID: levelLeaderboardId, value: level),
      );
    } on Object catch (e) {
      debugPrint('Level board: submit failed: $e');
    }
  }

  @override
  Future<LevelBoard> load({int top = LevelBoardService.maxTop}) async {
    if (!await GameAuth.isSignedIn) throw const LevelBoardSignedOut();
    final rows = await Leaderboards.loadLeaderboardScores(
      androidLeaderboardID: levelLeaderboardId,
      scope: PlayerScope.global,
      timeScope: TimeScope.allTime,
      ignoreImages: true,
      maxResults: top,
    );
    final mine = await Leaderboards.getPlayerScoreObject(
      androidLeaderboardID: levelLeaderboardId,
      scope: PlayerScope.global,
      timeScope: TimeScope.allTime,
    );
    final myId = mine?.scoreHolder.playerID;
    LevelBoardEntry entry(LeaderboardScoreData d) => LevelBoardEntry(
      rank: d.rank,
      name: d.scoreHolder.displayName,
      level: d.rawScore,
      isMe: myId != null && d.scoreHolder.playerID == myId,
    );
    return LevelBoard(
      top: [for (final d in rows ?? const <LeaderboardScoreData>[]) entry(d)],
      me: mine == null ? null : entry(mine),
    );
  }
}
