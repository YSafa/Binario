import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/game_storage.dart';
import 'economy.dart';
import 'wallet.dart';

export '../storage/game_storage.dart' show Cosmetics;

/// The kinds of things the shop sells. One item of each kind is in use.
enum CosmeticKind { theme, star, moon }

/// One shop item: a colour theme, a star style or a moon style.
///
/// Only ids, kinds and prices live here; names are in `ui/strings.dart` and
/// the look (colours, shapes) in the UI layer.
class CosmeticItem {
  const CosmeticItem(this.id, this.kind, this.price);

  /// Stable id, saved in the player's inventory. Never rename.
  final String id;
  final CosmeticKind kind;

  /// Price in star dust; 0 for the default items everybody owns.
  final int price;

  bool get isFree => price == 0;
}

/// Everything the shop offers, in display order. The first item of each kind
/// is the free default.
abstract final class CosmeticCatalog {
  static const themePrice = 100;
  static const symbolPrice = 150;

  static const items = [
    CosmeticItem('night', CosmeticKind.theme, 0),
    CosmeticItem('sunset', CosmeticKind.theme, themePrice),
    CosmeticItem('ocean', CosmeticKind.theme, themePrice),
    CosmeticItem('forest', CosmeticKind.theme, themePrice),
    CosmeticItem('lavender', CosmeticKind.theme, themePrice),
    CosmeticItem('star.classic', CosmeticKind.star, 0),
    CosmeticItem('star.sparkle', CosmeticKind.star, symbolPrice),
    CosmeticItem('star.crystal', CosmeticKind.star, symbolPrice),
    CosmeticItem('star.neon', CosmeticKind.star, symbolPrice),
    CosmeticItem('moon.classic', CosmeticKind.moon, 0),
    CosmeticItem('moon.thin', CosmeticKind.moon, symbolPrice),
    CosmeticItem('moon.full', CosmeticKind.moon, symbolPrice),
    CosmeticItem('moon.neon', CosmeticKind.moon, symbolPrice),
  ];

  /// The items of [kind], default first.
  static List<CosmeticItem> ofKind(CosmeticKind kind) => [
    for (final i in items)
      if (i.kind == kind) i,
  ];

  /// The item with [id], or `null` for an unknown id (e.g. from a newer
  /// version's save).
  static CosmeticItem? byId(String id) {
    for (final i in items) {
      if (i.id == id) return i;
    }
    return null;
  }

  /// The free default of [kind].
  static CosmeticItem defaultOf(CosmeticKind kind) => ofKind(kind).first;
}

/// Whether [cosmetics] includes [item] (default items are always owned).
bool ownsItem(Cosmetics cosmetics, CosmeticItem item) =>
    item.isFree || cosmetics.owned.contains(item.id);

/// The item of [kind] in use; falls back to the default when the saved id
/// is unknown or not owned.
CosmeticItem equippedItem(Cosmetics cosmetics, CosmeticKind kind) {
  final id = switch (kind) {
    CosmeticKind.theme => cosmetics.theme,
    CosmeticKind.star => cosmetics.star,
    CosmeticKind.moon => cosmetics.moon,
  };
  final item = id == null ? null : CosmeticCatalog.byId(id);
  if (item == null || item.kind != kind || !ownsItem(cosmetics, item)) {
    return CosmeticCatalog.defaultOf(kind);
  }
  return item;
}

/// The player's cosmetics: what they own and what is in use.
final cosmeticsProvider = NotifierProvider<CosmeticsController, Cosmetics>(
  CosmeticsController.new,
);

/// What buying an item did.
enum PurchaseResult { bought, alreadyOwned, notEnoughDust, unknownItem }

/// Buys and equips shop items and saves the inventory.
class CosmeticsController extends Notifier<Cosmetics> {
  @override
  Cosmetics build() => ref.read(storageProvider).loadCosmetics();

  bool owns(CosmeticItem item) => ownsItem(state, item);

  /// Pays for [id] with star dust, adds it to the inventory and puts it in
  /// use.
  PurchaseResult buy(String id) {
    final item = CosmeticCatalog.byId(id);
    if (item == null) return PurchaseResult.unknownItem;
    if (owns(item)) return PurchaseResult.alreadyOwned;
    final paid = ref
        .read(walletProvider.notifier)
        .pay(Cost.dust(item.price), hint: false);
    if (!paid) return PurchaseResult.notEnoughDust;
    _save(state.copyWith(owned: {...state.owned, item.id}));
    equip(item.id);
    return PurchaseResult.bought;
  }

  /// Puts an owned item [id] in use. Returns `false` for items the player
  /// does not own.
  bool equip(String id) {
    final item = CosmeticCatalog.byId(id);
    if (item == null || !owns(item)) return false;
    _save(switch (item.kind) {
      CosmeticKind.theme => state.copyWith(theme: id),
      CosmeticKind.star => state.copyWith(star: id),
      CosmeticKind.moon => state.copyWith(moon: id),
    });
    return true;
  }

  void _save(Cosmetics cosmetics) {
    state = cosmetics;
    ref.read(storageProvider).saveCosmetics(cosmetics);
  }
}
