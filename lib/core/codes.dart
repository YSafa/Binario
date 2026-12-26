/// Redeem codes: the codes the developer makes with `server/make_codes.mjs`
/// and players type in the shop to get star dust, helper tokens, ad-free
/// play or shop items.
library;

/// The shape of a code: [length] characters from [alphabet], shown as
/// `ABCD-EFGH`. The alphabet leaves out letters that look alike (0/O, 1/I).
/// Keep in sync with `ALPHABET` in server/make_codes.mjs.
abstract final class RedeemCodes {
  static const alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static const length = 8;

  /// The code in [input] as stored on the server (upper case, no spaces or
  /// dashes), or `null` when it cannot be a code. Case, spaces and dashes
  /// do not matter.
  static String? normalize(String input) {
    final code = input.toUpperCase().replaceAll(RegExp(r'[\s\-]'), '');
    if (code.length != length) return null;
    for (final char in code.split('')) {
      if (!alphabet.contains(char)) return null;
    }
    return code;
  }

  /// [code] (normalized) the way it is shown: `ABCD-EFGH`.
  static String format(String code) =>
      '${code.substring(0, length ~/ 2)}-${code.substring(length ~/ 2)}';
}

/// What a code gives. Its server form is the `rewards` map of a code
/// document (see server/firestore.rules and server/make_codes.mjs).
class CodeReward {
  const CodeReward({
    this.dust = 0,
    this.hintTokens = 0,
    this.undoTokens = 0,
    this.rewindTokens = 0,
    this.adFree = false,
    this.items = const [],
    this.solvedLevel = 0,
  });

  final int dust;
  final int hintTokens;
  final int undoTokens;

  /// "Hatasız" tokens.
  final int rewindTokens;

  /// Switches full-screen ads off for the account.
  final bool adFree;

  /// Shop item ids (see `game/cosmetics.dart`); unknown ids are skipped
  /// when the reward is given.
  final List<String> items;

  /// Counts every level up to this one as solved (0 = none), so a player
  /// who lost their progress goes on from the next level. Never takes
  /// progress away.
  final int solvedLevel;

  bool get isEmpty =>
      dust == 0 &&
      hintTokens == 0 &&
      undoTokens == 0 &&
      rewindTokens == 0 &&
      !adFree &&
      items.isEmpty &&
      solvedLevel == 0;

  /// Reads the server form; missing, negative or mistyped values count as
  /// nothing.
  factory CodeReward.fromJson(Map<String, Object?> json) {
    int count(String key) {
      final value = json[key];
      return value is int && value > 0 ? value : 0;
    }

    return CodeReward(
      dust: count('dust'),
      hintTokens: count('hintTokens'),
      undoTokens: count('undoTokens'),
      rewindTokens: count('rewindTokens'),
      adFree: json['adFree'] == true,
      items: [
        for (final id in json['items'] as List<Object?>? ?? const [])
          if (id is String) id,
      ],
      solvedLevel: count('solvedLevel'),
    );
  }

  Map<String, Object?> toJson() => {
    if (dust > 0) 'dust': dust,
    if (hintTokens > 0) 'hintTokens': hintTokens,
    if (undoTokens > 0) 'undoTokens': undoTokens,
    if (rewindTokens > 0) 'rewindTokens': rewindTokens,
    if (adFree) 'adFree': true,
    if (items.isNotEmpty) 'items': items,
    if (solvedLevel > 0) 'solvedLevel': solvedLevel,
  };
}

/// Why a code could not be used.
enum CodeProblem {
  /// No such code (or a typo).
  invalid,

  /// This account already used the code.
  alreadyUsed,

  /// Every use of the code is taken.
  usedUp,

  /// The code's last day has passed.
  expired,

  /// No internet connection.
  offline,

  /// Another server error; [CodeException.detail] holds its code.
  server,
}

/// Thrown when a code cannot be used, with the reason to show the player.
class CodeException implements Exception {
  const CodeException(this.problem, [this.detail]);

  final CodeProblem problem;
  final String? detail;

  @override
  String toString() =>
      'CodeException($problem${detail == null ? '' : ', $detail'})';
}
