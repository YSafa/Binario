import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/codes.dart';
import 'ads.dart';
import 'cosmetics.dart';
import 'daily_controller.dart';
import 'level_board.dart';
import 'progress.dart';
import 'wallet.dart';

export '../core/codes.dart';

/// Uses redeem codes typed in the shop (see [CodeRedeemer]).
final codeRedeemerProvider = Provider<CodeRedeemer>(CodeRedeemer.new);

/// What using a code gave the player: its [reward], and of its shop items
/// the ones that were new ([newItems]; owned ones are not given twice).
class RedeemedCode {
  const RedeemedCode(this.reward, this.newItems, {this.restoredLevel});

  final CodeReward reward;
  final List<CosmeticItem> newItems;

  /// The level the player now goes on with, when the code gave progress
  /// back; `null` when it gave none or the player was already further.
  final int? restoredLevel;
}

/// Checks a code with the server (once per account) and hands out what it
/// gives: dust and tokens into the wallet, items into the inventory,
/// ad-free play and lost levels. For a profile linked to Google Play the cloud save then
/// carries it to other phones.
class CodeRedeemer {
  CodeRedeemer(this._ref);

  final Ref _ref;

  /// Uses the code in [input] (case, spaces and dashes do not matter).
  /// Throws [CodeException].
  Future<RedeemedCode> redeem(String input) async {
    final code = RedeemCodes.normalize(input);
    if (code == null) throw const CodeException(CodeProblem.invalid);
    final reward = await _ref.read(dailyServiceProvider).redeemCode(code);
    return give(reward);
  }

  /// Hands out [reward].
  RedeemedCode give(CodeReward reward) {
    _ref.read(walletProvider.notifier).addCodeReward(reward);
    final items = _ref.read(cosmeticsProvider.notifier).grant(reward.items);
    if (reward.adFree) _ref.read(adsProvider.notifier).setAdFree(true);
    final restored =
        reward.solvedLevel > 0 &&
        _ref.read(progressProvider.notifier).restoreUpTo(reward.solvedLevel);
    final progress = _ref.read(progressProvider);
    if (restored) {
      unawaited(
        submitBestLevel(_ref.read(levelBoardServiceProvider), progress),
      );
    }
    return RedeemedCode(
      reward,
      items,
      restoredLevel: restored ? progress.currentLevel : null,
    );
  }
}
