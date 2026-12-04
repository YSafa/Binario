import 'package:binario/game/cosmetics.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  late MemoryStorage storage;
  late ProviderContainer container;

  void open({int dust = 500, Cosmetics cosmetics = const Cosmetics()}) {
    storage = MemoryStorage(
      wallet: Wallet(dust: dust),
      cosmetics: cosmetics,
    );
    container = ProviderContainer(
      overrides: [storageProvider.overrideWithValue(storage)],
    );
    addTearDown(container.dispose);
  }

  CosmeticsController shop() => container.read(cosmeticsProvider.notifier);
  Cosmetics state() => container.read(cosmeticsProvider);

  test('the catalog: 11 themes, 32 star and moon shapes, colours', () {
    expect(CosmeticCatalog.ofKind(CosmeticKind.theme), hasLength(11));
    expect(CosmeticCatalog.ofKind(CosmeticKind.star), hasLength(32));
    expect(CosmeticCatalog.ofKind(CosmeticKind.moon), hasLength(32));
    expect(CosmeticCatalog.ofKind(CosmeticKind.color), hasLength(37));
    final ids = CosmeticCatalog.items.map((i) => i.id).toList();
    expect(ids.toSet(), hasLength(ids.length), reason: 'ids are unique');
    final free = [
      for (final i in CosmeticCatalog.items)
        if (i.isFree) i.id,
    ];
    expect(free, [
      'night',
      'star.solar',
      'moon.luna',
      'color.f2c94c',
      'color.b692f6',
    ]);
    expect(CosmeticCatalog.byId('star.quasar')!.index, 31);
  });

  test('defaults are in use and owned from the start', () {
    open();
    for (final slot in CosmeticSlot.values) {
      final item = equippedItem(state(), slot);
      expect(item, CosmeticCatalog.defaultFor(slot));
      expect(ownsItem(state(), item), isTrue);
    }
    expect(equippedItem(state(), CosmeticSlot.starColor).id, 'color.f2c94c');
    expect(equippedItem(state(), CosmeticSlot.moonColor).id, 'color.b692f6');
  });

  test('buying pays dust, adds the item and puts it in use', () {
    open(dust: 120);
    expect(shop().buy('ocean'), PurchaseResult.bought);
    expect(container.read(walletProvider).dust, 20);
    expect(state().owned, contains('ocean'));
    expect(equippedItem(state(), CosmeticSlot.theme).id, 'ocean');
    expect(storage.loadCosmetics().theme, 'ocean');
    expect(shop().buy('ocean'), PurchaseResult.alreadyOwned);
    expect(container.read(walletProvider).dust, 20);
  });

  test('without enough dust nothing is bought', () {
    open(dust: 149);
    expect(shop().buy('star.nova'), PurchaseResult.notEnoughDust);
    expect(state().owned, isEmpty);
    expect(container.read(walletProvider).dust, 149);
  });

  test('star and moon styles mix freely; owned items can be switched', () {
    open();
    shop()
      ..buy('star.nova')
      ..buy('moon.dusk');
    expect(equippedItem(state(), CosmeticSlot.star).id, 'star.nova');
    expect(equippedItem(state(), CosmeticSlot.moon).id, 'moon.dusk');

    expect(shop().equip('moon.luna'), isTrue);
    expect(equippedItem(state(), CosmeticSlot.moon).id, 'moon.luna');
    expect(equippedItem(state(), CosmeticSlot.star).id, 'star.nova');

    expect(shop().equip('moon.aether'), isFalse, reason: 'not owned');
    expect(equippedItem(state(), CosmeticSlot.moon).id, 'moon.luna');
  });

  test('a colour goes on the stars or the moons, never on both', () {
    open(dust: 100);
    expect(
      shop().buy('color.22d3ee', slot: CosmeticSlot.moonColor),
      PurchaseResult.bought,
    );
    expect(container.read(walletProvider).dust, 25);
    expect(equippedItem(state(), CosmeticSlot.moonColor).id, 'color.22d3ee');
    expect(equippedItem(state(), CosmeticSlot.starColor).id, 'color.f2c94c');

    // The moons wear it, so the stars cannot.
    final cyan = CosmeticCatalog.byId('color.22d3ee')!;
    expect(colorTakenByOther(state(), cyan, CosmeticSlot.starColor), isTrue);
    expect(shop().equip('color.22d3ee', slot: CosmeticSlot.starColor), isFalse);
    expect(equippedItem(state(), CosmeticSlot.starColor).id, 'color.f2c94c');
    expect(
      shop().equip('color.f2c94c', slot: CosmeticSlot.moonColor),
      isFalse,
      reason: 'the default yellow is on the stars',
    );

    // Once the moons change colour, the stars may take it, for free.
    expect(shop().equip('color.b692f6', slot: CosmeticSlot.moonColor), isTrue);
    expect(shop().equip('color.22d3ee', slot: CosmeticSlot.starColor), isTrue);
    expect(container.read(walletProvider).dust, 25, reason: 'no second price');
    expect(
      shop().equip('color.22d3ee', slot: CosmeticSlot.star),
      isFalse,
      reason: 'a colour is not a shape',
    );
    expect(storage.loadCosmetics().starColor, 'color.22d3ee');
  });

  test('an unknown or not owned saved item falls back to the default', () {
    open(
      cosmetics: const Cosmetics(theme: 'galaxy', star: 'star.sparkle'),
    );
    expect(equippedItem(state(), CosmeticSlot.theme).id, 'night');
    expect(equippedItem(state(), CosmeticSlot.star).id, 'star.solar');
  });

  test('the inventory is persisted', () async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    final prefs = await SharedPreferencesStorage.open();
    expect(prefs.loadCosmetics().owned, isEmpty);
    await prefs.saveCosmetics(
      const Cosmetics(owned: {'forest', 'moon.eclipse'}, theme: 'forest'),
    );
    final c = (await SharedPreferencesStorage.open()).loadCosmetics();
    expect(c.owned, {'forest', 'moon.eclipse'});
    expect(c.theme, 'forest');
    expect(c.moon, isNull);
  });
}
