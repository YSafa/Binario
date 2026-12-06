import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:games_services/games_services.dart';

import '../core/daily.dart';
import '../core/daily_puzzles.dart';
import '../core/model.dart';
import '../game_services_ids.dart';
import 'daily_service.dart';

/// The real [DailyService] on Firebase (Android): anonymous sign-in, the
/// daily data in Firestore (layout and checks in server/firestore.rules),
/// and linking to Google Play through Play Games.
///
/// Reads always go to the server (the offline cache is off), so a missing
/// connection shows as [DailyProblem.offline] instead of stale data.
class FirebaseDailyService implements DailyService {
  FirebaseDailyService({
    FirebaseAuth? auth,
    FirebaseFirestore? db,
    DateTime Function()? clock,
  }) : _auth = auth ?? FirebaseAuth.instance,
       _db = db ?? FirebaseFirestore.instance,
       _clock = clock ?? DateTime.now;

  final FirebaseAuth _auth;
  final FirebaseFirestore _db;
  final DateTime Function() _clock;

  /// How long a request may take before it counts as offline.
  static const _timeout = Duration(seconds: 12);

  static const _server = GetOptions(source: Source.server);

  /// Turns off the offline cache; call once after Firebase starts.
  static void configure(FirebaseFirestore db) =>
      db.settings = const Settings(persistenceEnabled: false);

  // --- paths (see server/firestore.rules) ---

  DocumentReference<Map<String, dynamic>> _puzzleDoc(DailyDay day) =>
      _db.collection('dailyPuzzles').doc(day.key);

  DocumentReference<Map<String, dynamic>> _attemptDoc(DailyDay d, String uid) =>
      _db.collection('dailyAttempts').doc(d.key).collection('players').doc(uid);

  DocumentReference<Map<String, dynamic>> _boardDoc(DailyDay d, String uid) =>
      _db.collection('dailyBoards').doc(d.key).collection('players').doc(uid);

  CollectionReference<Map<String, dynamic>> _entries(DailyDay day) =>
      _db.collection('dailyResults').doc(day.key).collection('entries');

  DocumentReference<Map<String, dynamic>> _profileDoc(String uid) =>
      _db.collection('profiles').doc(uid);

  /// The signed-in user's id, signing in anonymously the first time.
  Future<String> _uid() async {
    final user = _auth.currentUser ?? (await _auth.signInAnonymously()).user;
    if (user == null) throw const DailyException(DailyProblem.offline);
    return user.uid;
  }

  /// Runs [request], turning network failures into [DailyProblem.offline]
  /// and a refusal by the rules into [denied].
  Future<T> _call<T>(
    Future<T> Function() request, {
    DailyProblem denied = DailyProblem.rejected,
  }) async {
    try {
      return await request().timeout(_timeout);
    } on DailyException {
      rethrow;
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') throw DailyException(denied);
      throw const DailyException(DailyProblem.offline);
    } on TimeoutException {
      throw const DailyException(DailyProblem.offline);
    } on SocketException {
      throw const DailyException(DailyProblem.offline);
    }
  }

  DailyDay get _today => DailyDay.of(_clock());

  @override
  Future<DailyPuzzle> puzzle(DailyDay day) => _call(() async {
    await _uid();
    final snap = await _puzzleDoc(day).get(_server);
    final data = snap.data();
    if (data == null) throw const DailyException(DailyProblem.notReady);
    return DailyPuzzle.fromJson({
      'day': data['day'],
      'difficulty': data['difficulty'],
      'givens': data['givens'],
      'constraints': data['constraints'],
    });
  }, denied: DailyProblem.notReady);

  @override
  Future<DailyAttempt> start(DailyDay day) => _call(() async {
    final uid = await _uid();
    final profile = await _profileDoc(uid).get(_server);
    if (profile.data()?['name'] == null) {
      throw const DailyException(DailyProblem.noName);
    }
    final dailyPuzzle = await puzzle(day);
    final attemptRef = _attemptDoc(day, uid);
    var attempt = await attemptRef.get(_server);
    if (!attempt.exists) {
      try {
        await attemptRef.set({'startedAt': FieldValue.serverTimestamp()});
      } on FirebaseException catch (e) {
        if (e.code != 'permission-denied') rethrow;
        throw DailyException(
          day.compareTo(_today) > 0
              ? DailyProblem.notReady
              : DailyProblem.closed,
        );
      }
      attempt = await attemptRef.get(_server);
    }
    final startedAt = (attempt.data()!['startedAt'] as Timestamp).toDate();
    final row = await _entries(day).doc(uid).get(_server);
    return DailyAttempt(
      puzzle: dailyPuzzle,
      startedAt: startedAt,
      result: row.exists ? await _entryOf(day, row, uid) : null,
    );
  });

  @override
  Future<DailyEntry> submit(
    DailyDay day, {
    required Board board,
    required int seconds,
    required int moves,
    required int helpers,
  }) => _call(() async {
    final uid = await _uid();
    final rowRef = _entries(day).doc(uid);
    final earlier = await rowRef.get(_server);
    if (earlier.exists) return _entryOf(day, earlier, uid);
    if (!day.acceptsResultAt(_clock())) {
      throw const DailyException(DailyProblem.closed);
    }
    final name = (await _profileDoc(uid).get(_server)).data()?['name'];
    if (name is! String) throw const DailyException(DailyProblem.noName);
    final batch = _db.batch()
      ..set(_boardDoc(day, uid), {'board': DailyPuzzle.boardCode(board)})
      ..set(rowRef, {
        'uid': uid,
        'name': name,
        'seconds': seconds,
        'moves': moves,
        'helpers': helpers,
        'submittedAt': FieldValue.serverTimestamp(),
      });
    await batch.commit();
    return _entryOf(day, await rowRef.get(_server), uid);
  });

  @override
  Future<DailyLeaderboard> leaderboard(DailyDay day) => _call(() async {
    final uid = await _uid();
    final entries = _entries(day);
    final top = await entries
        .orderBy('seconds')
        .orderBy('moves')
        .orderBy('helpers')
        .orderBy('submittedAt')
        .limit(DailyRules.leaderboardTop)
        .get(_server);
    final players = (await entries.count().get()).count ?? 0;
    final mine = await entries.doc(uid).get(_server);
    return DailyLeaderboard(
      day: day,
      top: [
        for (var i = 0; i < top.docs.length; i++)
          _entry(top.docs[i].data(), rank: i + 1, isMe: top.docs[i].id == uid),
      ],
      players: players,
      me: mine.exists ? await _entryOf(day, mine, uid) : null,
    );
  });

  /// The player's row with its place: one plus the number of better
  /// results, counted on the server in four steps (seconds, then moves,
  /// then helpers, then who sent first).
  Future<DailyEntry> _entryOf(
    DailyDay day,
    DocumentSnapshot<Map<String, dynamic>> row,
    String uid,
  ) async {
    final data = row.data()!;
    final r = _result(data);
    final entries = _entries(day);
    Future<int> count(Query<Map<String, dynamic>> q) async =>
        (await q.count().get()).count ?? 0;
    final sameTime = entries.where('seconds', isEqualTo: r.seconds);
    final sameMoves = sameTime.where('moves', isEqualTo: r.moves);
    final better = await Future.wait([
      count(entries.where('seconds', isLessThan: r.seconds)),
      count(sameTime.where('moves', isLessThan: r.moves)),
      count(sameMoves.where('helpers', isLessThan: r.helpers)),
      count(
        sameMoves
            .where('helpers', isEqualTo: r.helpers)
            .where('submittedAt', isLessThan: data['submittedAt']),
      ),
    ]);
    return _entry(
      data,
      rank: better.fold(1, (a, b) => a + b),
      isMe: row.id == uid,
    );
  }

  static DailyResult _result(Map<String, dynamic> data) => DailyResult(
    seconds: data['seconds'] as int,
    moves: data['moves'] as int,
    helpers: data['helpers'] as int,
    submittedAt: (data['submittedAt'] as Timestamp).toDate(),
  );

  static DailyEntry _entry(
    Map<String, dynamic> data, {
    required int rank,
    required bool isMe,
  }) => DailyEntry(
    rank: rank,
    name: data['name'] as String? ?? '?',
    result: _result(data),
    isMe: isMe,
  );

  @override
  Future<String?> profileName() => _call(() async {
    final uid = await _uid();
    return (await _profileDoc(uid).get(_server)).data()?['name'] as String?;
  });

  @override
  Future<void> setProfileName(String name) => _call(() async {
    final trimmed = name.trim();
    if (!DailyRules.isValidName(trimmed)) {
      throw ArgumentError.value(name, 'name', 'not a valid profile name');
    }
    final uid = await _uid();
    await _profileDoc(uid).set({'name': trimmed}, SetOptions(merge: true));
  });

  @override
  Future<bool> isLinkedToGooglePlay() async =>
      _auth.currentUser?.providerData.any(
        (p) => p.providerId == PlayGamesAuthProvider.PROVIDER_ID,
      ) ??
      false;

  /// A Firebase credential for the player's Play Games account.
  Future<AuthCredential> _playGamesCredential() async {
    try {
      await GameAuth.signIn();
      final code = await GameAuth.getAuthCode(playGamesWebClientId);
      if (code == null) throw const DailyException(DailyProblem.linkFailed);
      return PlayGamesAuthProvider.credential(serverAuthCode: code);
    } on DailyException {
      rethrow;
    } on Object {
      throw const DailyException(DailyProblem.linkFailed);
    }
  }

  @override
  Future<bool> linkGooglePlay() => _call(() async {
    await _uid();
    final user = _auth.currentUser!;
    try {
      await user.linkWithCredential(await _playGamesCredential());
      return false;
    } on FirebaseAuthException catch (e) {
      if (e.code != 'credential-already-in-use') {
        throw const DailyException(DailyProblem.linkFailed);
      }
      // This Google Play account has a profile from another phone: switch
      // to it (the code above was used up, so ask for a new one).
      await _auth.signInWithCredential(await _playGamesCredential());
      return true;
    }
  });

  @override
  Future<void> deleteAccount() => _call(() async {
    final uid = await _uid();
    final rows = await _db
        .collectionGroup('entries')
        .where('uid', isEqualTo: uid)
        .get(_server);
    for (final row in rows.docs) {
      try {
        await row.reference.delete();
      } on FirebaseException {
        // A day still open: the rules keep its row until it closes.
      }
    }
    await _profileDoc(uid).delete();
    final user = _auth.currentUser!;
    try {
      await user.delete();
    } on FirebaseAuthException catch (e) {
      if (e.code != 'requires-recent-login') rethrow;
      await user.reauthenticateWithCredential(await _playGamesCredential());
      await user.delete();
    }
  });

  @override
  Future<void> saveStreak(DailyStreak streak) => _call(() async {
    final uid = await _uid();
    await _profileDoc(uid)
        .set({'streak': streak.toJson()}, SetOptions(merge: true));
  });

  @override
  Future<DailyStreak?> loadStreak() => _call(() async {
    final uid = await _uid();
    final data = (await _profileDoc(uid).get(_server)).data()?['streak'];
    return data is Map ? DailyStreak.fromJson(data.cast()) : null;
  });
}
