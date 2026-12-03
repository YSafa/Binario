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

  test('the catalog has a free default first for every kind', () {
    for (final kind in CosmeticKind.values) {
      final items = CosmeticCatalog.ofKind(kind);
      expect(items.first.isFree, isTrue);
      expect(items.skip(1).every((i) => !i.isFree), isTrue);
    }
    final ids = CosmeticCatalog.items.map((i) => i.id).toList();
    expect(ids.toSet(), hasLength(ids.length), reason: 'ids are unique');
  });

  test('defaults are in use and owned from the start', () {
    open();
    for (final kind in CosmeticKind.values) {
      final item = equippedItem(state(), kind);
      expect(item, CosmeticCatalog.defaultOf(kind));
      expect(ownsItem(state(), item), isTrue);
    }
  });

  test('buying pays dust, adds the item and puts it in use', () {
    open(dust: 120);
    expect(shop().buy('ocean'), PurchaseResult.bought);
    expect(container.read(walletProvider).dust, 20);
    expect(state().owned, contains('ocean'));
    expect(equippedItem(state(), CosmeticKind.theme).id, 'ocean');
    expect(storage.loadCosmetics().theme, 'ocean');
    expect(shop().buy('ocean'), PurchaseResult.alreadyOwned);
    expect(container.read(walletProvider).dust, 20);
  });

  test('without enough dust nothing is bought', () {
    open(dust: 149);
    expect(shop().buy('star.sparkle'), PurchaseResult.notEnoughDust);
    expect(state().owned, isEmpty);
    expect(container.read(walletProvider).dust, 149);
  });

  test('star and moon styles mix freely; owned items can be switched', () {
    open();
    shop()
      ..buy('star.sparkle')
      ..buy('moon.thin');
    expect(equippedItem(state(), CosmeticKind.star).id, 'star.sparkle');
    expect(equippedItem(state(), CosmeticKind.moon).id, 'moon.thin');

    expect(shop().equip('moon.classic'), isTrue);
    expect(equippedItem(state(), CosmeticKind.moon).id, 'moon.classic');
    expect(equippedItem(state(), CosmeticKind.star).id, 'star.sparkle');

    expect(shop().equip('moon.neon'), isFalse, reason: 'not owned');
    expect(equippedItem(state(), CosmeticKind.moon).id, 'moon.classic');
  });

  test('an unknown or not owned saved item falls back to the default', () {
    open(
      cosmetics: const Cosmetics(theme: 'galaxy', star: 'star.neon'),
    );
    expect(equippedItem(state(), CosmeticKind.theme).id, 'night');
    expect(equippedItem(state(), CosmeticKind.star).id, 'star.classic');
  });

  test('the inventory is persisted', () async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    final prefs = await SharedPreferencesStorage.open();
    expect(prefs.loadCosmetics().owned, isEmpty);
    await prefs.saveCosmetics(
      const Cosmetics(owned: {'forest', 'moon.full'}, theme: 'forest'),
    );
    final c = (await SharedPreferencesStorage.open()).loadCosmetics();
    expect(c.owned, {'forest', 'moon.full'});
    expect(c.theme, 'forest');
    expect(c.moon, isNull);
  });
}
