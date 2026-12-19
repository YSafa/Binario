import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show debugPrint;

import 'level_board.dart';

/// The level leaderboard on Firestore: one row per named player,
/// `levelBoard/{uid}` = name, highest solved level and when it was reached
/// (checked by server/firestore.rules). Ranked by level, then by who
/// reached it first.
///
/// Uses the same anonymous (or Google Play linked) account as the daily
/// puzzle and never signs in itself (two sign-ins at once would make two
/// anonymous accounts): without a user nothing is sent, and [load] treats
/// the player as unnamed.
class FirebaseLevelBoardService implements LevelBoardService {
  FirebaseLevelBoardService({FirebaseAuth? auth, FirebaseFirestore? db})
    : _auth = auth ?? FirebaseAuth.instance,
      _db = db ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _db;

  static const _server = GetOptions(source: Source.server);
  static const _timeout = Duration(seconds: 12);

  CollectionReference<Map<String, dynamic>> get _rows =>
      _db.collection('levelBoard');

  /// The signed-in user's id and profile name (`null` name: not on the
  /// board).
  Future<(String, String?)> _me() async {
    final user = _auth.currentUser;
    if (user == null) throw const LevelBoardNeedsName();
    final profile = await _db.collection('profiles').doc(user.uid).get(_server);
    return (user.uid, profile.data()?['name'] as String?);
  }

  @override
  Future<void> submit(int level) async {
    if (_auth.currentUser == null) return;
    try {
      final (uid, name) = await _me().timeout(_timeout);
      if (name == null) return;
      final doc = _rows.doc(uid);
      final old = (await doc.get(_server).timeout(_timeout)).data();
      final oldLevel = old?['level'] as int? ?? 0;
      if (oldLevel > level) return;
      if (oldLevel == level) {
        // Same level: only a renamed profile needs a write (keeping the
        // time it was reached, so the place does not change).
        if (old?['name'] == name) return;
        await doc
            .set({'name': name, 'level': level, 'reachedAt': old!['reachedAt']})
            .timeout(_timeout);
        return;
      }
      await doc
          .set({
            'name': name,
            'level': level,
            'reachedAt': FieldValue.serverTimestamp(),
          })
          .timeout(_timeout);
    } on Object catch (e) {
      debugPrint('Level board: submit failed: $e');
    }
  }

  @override
  Future<LevelBoard> load({int top = LevelBoardService.defaultTop}) async {
    final (uid, name) = await _me().timeout(_timeout);
    if (name == null) throw const LevelBoardNeedsName();
    final rows = await _rows
        .orderBy('level', descending: true)
        .orderBy('reachedAt')
        .limit(top)
        .get(_server)
        .timeout(_timeout);
    final topRows = [
      for (var i = 0; i < rows.docs.length; i++)
        _entry(rows.docs[i].data(), rank: i + 1, isMe: rows.docs[i].id == uid),
    ];
    LevelBoardEntry? me = topRows.where((e) => e.isMe).firstOrNull;
    if (me == null) {
      final mine = (await _rows.doc(uid).get(_server).timeout(_timeout)).data();
      if (mine != null) me = await _ranked(mine);
    }
    return LevelBoard(top: topRows, me: me);
  }

  /// The player's own row with its place: one plus the players with a
  /// higher level, or the same level reached earlier (counted on the
  /// server).
  Future<LevelBoardEntry> _ranked(Map<String, dynamic> mine) async {
    Future<int> count(Query<Map<String, dynamic>> q) async =>
        (await q.count().get().timeout(_timeout)).count ?? 0;
    final level = mine['level'] as int;
    final better = await Future.wait([
      count(_rows.where('level', isGreaterThan: level)),
      count(
        _rows
            .where('level', isEqualTo: level)
            .where('reachedAt', isLessThan: mine['reachedAt']),
      ),
    ]);
    return _entry(mine, rank: better.fold(1, (a, b) => a + b), isMe: true);
  }

  static LevelBoardEntry _entry(
    Map<String, dynamic> data, {
    required int rank,
    required bool isMe,
  }) => LevelBoardEntry(
    rank: rank,
    name: data['name'] as String,
    level: data['level'] as int,
    isMe: isMe,
  );
}
