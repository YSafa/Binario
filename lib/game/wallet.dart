import 'package:flutter_riverpod/flutter_riverpod.dart';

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

  /// Pays [cost], using a hint token when [hint] is true and an undo token
  /// otherwise. Returns `false` (and changes nothing) when the player
  /// cannot afford it.
  bool pay(Cost cost, {required bool hint}) {
    if (!cost.affordableWith(state)) return false;
    switch (cost.kind) {
      case CostKind.free:
        return true;
      case CostKind.token:
        _save(
          hint
              ? state.copyWith(hintTokens: state.hintTokens - 1)
              : state.copyWith(undoTokens: state.undoTokens - 1),
        );
      case CostKind.dust:
        _save(state.copyWith(dust: state.dust - cost.amount));
    }
    return true;
  }

  void _save(Wallet wallet) {
    state = wallet;
    ref.read(storageProvider).saveWallet(wallet);
  }
}
