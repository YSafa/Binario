import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/game_storage.dart';
import 'economy.dart';
import 'wallet.dart';

export '../storage/game_storage.dart' show Cosmetics;

/// The kinds of things the shop sells.
enum CosmeticKind { theme, star, moon, color }

/// The places an item can be put in use. A colour can colour the stars or
/// the moons (or both); every other kind has one slot of its own.
enum CosmeticSlot {
  theme,
  star,
  moon,
  starColor,
  moonColor;

  /// The kind of item this slot holds.
  CosmeticKind get kind => switch (this) {
    theme => CosmeticKind.theme,
    star => CosmeticKind.star,
    moon => CosmeticKind.moon,
    starColor || moonColor => CosmeticKind.color,
  };
}

/// One shop item: a background theme, a star shape, a moon shape or a
/// symbol colour.
///
/// Only ids, kinds and prices live here; names are in `ui/strings.dart` and
/// the look (backgrounds, shapes) in the UI layer. A colour's id carries
/// its value: `color.f2c94c`.
class CosmeticItem {
  const CosmeticItem(this.id, this.kind, this.price);

  /// Stable id, saved in the player's inventory. Never rename.
  final String id;
  final CosmeticKind kind;

  /// Price in star dust; 0 for the default items everybody owns.
  final int price;

  bool get isFree => price == 0;

  /// Position among the items of its kind: the shape number for stars and
  /// moons (see `ui/widgets/glyphs.dart`).
  int get index => CosmeticCatalog.ofKind(kind).indexOf(this);

  @override
  String toString() => 'CosmeticItem($id)';
}

/// Everything the shop offers, in display order.
abstract final class CosmeticCatalog {
  static const themePrice = 100;
  static const shapePrice = 150;
  static const colorPrice = 75;

  /// Star shapes, in the order of the design (shape number = position).
  static const starIds = [
    'solar', 'nova', 'polar', 'vega', 'halo', 'aurora', 'comet', 'zenith', //
    'ember', 'astra', 'lyra', 'sirius', 'dawn', 'pulse', 'prism', 'cosmos',
    'flare', 'arctic', 'lotus', 'ion', 'crown', 'echo', 'orbit', 'radiant',
    'solstice', 'mirage', 'nebula', 'photon', 'celeste', 'equinox', 'lumen',
    'quasar',
  ];

  /// Moon shapes, in the order of the design.
  static const moonIds = [
    'luna', 'dusk', 'eclipse', 'tide', 'selene', 'noctis', 'crescent', //
    'velvet', 'indigo', 'twilight', 'dream', 'misty', 'opal', 'bluehour',
    'iris', 'astral', 'rosemoon', 'coral', 'blush', 'amethyst', 'lavender',
    'marine', 'lagoon', 'mint', 'jade', 'pearl', 'frost', 'silver', 'cloud',
    'moonstone', 'horizon', 'aether',
  ];

  /// Symbol colours (RGB hex), the two defaults first, then by hue.
  static const colorHexes = [
    'f2c94c', 'b692f6', //
    'fde047', 'fbbf24', 'f59e0b', 'd97706', 'fdba74', 'fb923c', 'f97316',
    'ff8a5b', 'fb7185', 'fda4af', 'f472b6', 'f0abfc', 'e879f9', 'd8b4fe',
    'c084fc', 'a78bfa', '8b5cf6', 'a5b4fc', '818cf8', '7c83fd', '6366f1',
    '93c5fd', '60a5fa', '38bdf8', '0ea5e9', '67e8f9', '22d3ee', '5eead4',
    '2dd4bf', '14b8a6', '6ee7b7', '86efac', 'a3e635', 'bef264', 'd9f99d',
  ];

  static final List<CosmeticItem> items = [
    const CosmeticItem('night', CosmeticKind.theme, 0),
    for (final id in [
      'sunset', 'ocean', 'forest', 'lavender', //
      'aurora', 'desert', 'glacier', 'nebula', 'coral', 'midnight',
    ])
      CosmeticItem(id, CosmeticKind.theme, themePrice),
    for (final (i, id) in starIds.indexed)
      CosmeticItem('star.$id', CosmeticKind.star, i == 0 ? 0 : shapePrice),
    for (final (i, id) in moonIds.indexed)
      CosmeticItem('moon.$id', CosmeticKind.moon, i == 0 ? 0 : shapePrice),
    for (final (i, hex) in colorHexes.indexed)
      CosmeticItem('color.$hex', CosmeticKind.color, i < 2 ? 0 : colorPrice),
  ];

  static final Map<String, CosmeticItem> _byId = {
    for (final i in items) i.id: i,
  };

  static final Map<CosmeticKind, List<CosmeticItem>> _byKind = {
    for (final kind in CosmeticKind.values)
      kind: [
        for (final i in items)
          if (i.kind == kind) i,
      ],
  };

  /// The items of [kind], in display order.
  static List<CosmeticItem> ofKind(CosmeticKind kind) => _byKind[kind]!;

  /// The item with [id], or `null` for an unknown id (e.g. an item of an
  /// older version that is no longer sold).
  static CosmeticItem? byId(String id) => _byId[id];

  /// The free item in [slot] when the player chose nothing else: the night
  /// background, the Solar star, the Luna moon, yellow stars and purple
  /// moons.
  static CosmeticItem defaultFor(CosmeticSlot slot) => switch (slot) {
    CosmeticSlot.theme => _byId['night']!,
    CosmeticSlot.star => _byId['star.solar']!,
    CosmeticSlot.moon => _byId['moon.luna']!,
    CosmeticSlot.starColor => _byId['color.f2c94c']!,
    CosmeticSlot.moonColor => _byId['color.b692f6']!,
  };
}

/// Whether [cosmetics] includes [item] (default items are always owned).
bool ownsItem(Cosmetics cosmetics, CosmeticItem item) =>
    item.isFree || cosmetics.owned.contains(item.id);

/// The item in use in [slot]; falls back to the default when the saved id
/// is unknown, of another kind or not owned.
CosmeticItem equippedItem(Cosmetics cosmetics, CosmeticSlot slot) {
  final id = switch (slot) {
    CosmeticSlot.theme => cosmetics.theme,
    CosmeticSlot.star => cosmetics.star,
    CosmeticSlot.moon => cosmetics.moon,
    CosmeticSlot.starColor => cosmetics.starColor,
    CosmeticSlot.moonColor => cosmetics.moonColor,
  };
  final item = id == null ? null : CosmeticCatalog.byId(id);
  if (item == null || item.kind != slot.kind || !ownsItem(cosmetics, item)) {
    return CosmeticCatalog.defaultFor(slot);
  }
  return item;
}

/// The other colour slot: the moons for the stars and the other way round.
CosmeticSlot otherColorSlot(CosmeticSlot slot) => slot == CosmeticSlot.starColor
    ? CosmeticSlot.moonColor
    : CosmeticSlot.starColor;

/// Whether colour [item] cannot go into [slot] because the other symbol
/// wears it: stars and moons never share a colour, so they stay easy to
/// tell apart.
bool colorTakenByOther(
  Cosmetics cosmetics,
  CosmeticItem item,
  CosmeticSlot slot,
) =>
    item.kind == CosmeticKind.color &&
    slot.kind == CosmeticKind.color &&
    equippedItem(cosmetics, otherColorSlot(slot)) == item;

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
  /// use in [slot] (for a colour: the stars or the moons; other kinds have
  /// one slot and may leave it out).
  PurchaseResult buy(String id, {CosmeticSlot? slot}) {
    final item = CosmeticCatalog.byId(id);
    if (item == null) return PurchaseResult.unknownItem;
    if (owns(item)) return PurchaseResult.alreadyOwned;
    final paid = ref.read(walletProvider.notifier).pay(Cost.dust(item.price));
    if (!paid) return PurchaseResult.notEnoughDust;
    _save(state.copyWith(owned: {...state.owned, item.id}));
    equip(item.id, slot: slot);
    return PurchaseResult.bought;
  }

  /// Adds the items [ids] to the inventory for free (a redeem code), without
  /// putting them in use. Unknown, free and already owned ids are skipped;
  /// returns the items that were added.
  List<CosmeticItem> grant(Iterable<String> ids) {
    final added = <CosmeticItem>[];
    for (final id in ids) {
      final item = CosmeticCatalog.byId(id);
      if (item == null || owns(item) || added.contains(item)) continue;
      added.add(item);
    }
    if (added.isNotEmpty) {
      _save(
        state.copyWith(owned: {...state.owned, for (final i in added) i.id}),
      );
    }
    return added;
  }

  /// Puts an owned item [id] in use in [slot] (see [buy]). Returns `false`
  /// for items the player does not own, a slot of another kind, or a colour
  /// the other symbol already wears (see [colorTakenByOther]).
  bool equip(String id, {CosmeticSlot? slot}) {
    final item = CosmeticCatalog.byId(id);
    if (item == null || !owns(item)) return false;
    final target =
        slot ?? CosmeticSlot.values.firstWhere((s) => s.kind == item.kind);
    if (target.kind != item.kind) return false;
    if (colorTakenByOther(state, item, target)) return false;
    _save(switch (target) {
      CosmeticSlot.theme => state.copyWith(theme: id),
      CosmeticSlot.star => state.copyWith(star: id),
      CosmeticSlot.moon => state.copyWith(moon: id),
      CosmeticSlot.starColor => state.copyWith(starColor: id),
      CosmeticSlot.moonColor => state.copyWith(moonColor: id),
    });
    return true;
  }

  void _save(Cosmetics cosmetics) {
    state = cosmetics;
    ref.read(storageProvider).saveCosmetics(cosmetics);
  }
}
