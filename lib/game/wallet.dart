import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/codes.dart';
import '../storage/game_storage.dart';
import 'economy.dart';

export '../storage/game_storage.dart' show Wallet;

/// The player's star dust and tokens, loaded from and saved to storage.
final walletProvider = NotifierProvider<WalletController, Wallet>(
  WalletController.new,
);

/// Keeps the [Wallet] up to date and persisted.
class WalletController extends Notifier<Wallet> {
  @override
  Wallet build() => ref.read(storageProvider).loadWallet();

  /// Adds what a solve earned.
  void add(Reward reward) {
    if (reward.isEmpty) return;
    _save(
      state.copyWith(
        dust: state.dust + reward.dust,
        hintTokens: state.hintTokens + reward.hintTokens,
        undoTokens: state.undoTokens + reward.undoTokens,
      ),
    );
  }

  /// Adds the dust and tokens of a redeem code.
  void addCodeReward(CodeReward reward) {
    if (reward.dust == 0 &&
        reward.hintTokens == 0 &&
        reward.undoTokens == 0 &&
        reward.rewindTokens == 0) {
      return;
    }
    _save(
      state.copyWith(
        dust: state.dust + reward.dust,
        hintTokens: state.hintTokens + reward.hintTokens,
        undoTokens: state.undoTokens + reward.undoTokens,
        rewindTokens: state.rewindTokens + reward.rewindTokens,
      ),
    );
  }

  /// Pays [cost]; a token cost uses one token of [helper]. Returns `false`
  /// (and changes nothing) when the player cannot afford it.
  bool pay(Cost cost, {Helper? helper}) {
    if (!cost.affordableWith(state)) return false;
    switch (cost.kind) {
      case CostKind.free:
        return true;
      case CostKind.token:
        _save(switch (helper) {
          Helper.hint => state.copyWith(hintTokens: state.hintTokens - 1),
          Helper.undo => state.copyWith(undoTokens: state.undoTokens - 1),
          Helper.rewind => state.copyWith(rewindTokens: state.rewindTokens - 1),
          null => throw ArgumentError('a token cost needs a helper'),
        });
      case CostKind.dust:
        _save(state.copyWith(dust: state.dust - cost.amount));
    }
    return true;
  }

  /// Buys [count] tokens of [helper] for dust (shop). Returns `false` and
  /// changes nothing when [count] is below 1 or the dust is not enough.
  bool buy(Helper helper, int count) {
    final price = helper.price * count;
    if (count < 1 || state.dust < price) return false;
    _save(switch (helper) {
      Helper.hint => state.copyWith(
        dust: state.dust - price,
        hintTokens: state.hintTokens + count,
      ),
      Helper.undo => state.copyWith(
        dust: state.dust - price,
        undoTokens: state.undoTokens + count,
      ),
      Helper.rewind => state.copyWith(
        dust: state.dust - price,
        rewindTokens: state.rewindTokens + count,
      ),
    });
    return true;
  }

  void _save(Wallet wallet) {
    state = wallet;
    ref.read(storageProvider).saveWallet(wallet);
  }
}
