import 'package:binario/game/cosmetics.dart';
import 'package:binario/game/progress.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:binario/ui/theme/app_colors.dart';
import 'package:binario/ui/widgets/symbol_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

void main() {
  Future<ProviderContainer> openShop(
    WidgetTester tester, {
    int dust = 300,
    String button = 'shop-button',
    Cosmetics cosmetics = const Cosmetics(),
    AdState ads = const AdState(),
  }) async {
    tester.view.physicalSize = const Size(400, 860);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(
          MemoryStorage(
            settings: const AppSettings(tutorialDone: true),
            wallet: Wallet(dust: dust),
            cosmetics: cosmetics,
            ads: ads,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const BinarioApp(),
      ),
    );
    await tester.tap(find.byKey(ValueKey(button)));
    await tester.pumpAndSettle();
    return container;
  }

  testWidgets('an account with ads sees no ad-free mark', (tester) async {
    await openShop(tester);
    expect(find.byKey(const ValueKey('shop-ad-free')), findsNothing);
  });

  testWidgets('an ad-free account sees it in the shop', (tester) async {
    await openShop(tester, ads: const AdState(adFree: true));
    expect(find.byKey(const ValueKey('shop-ad-free')), findsOneWidget);
    expect(find.text('Reklamsız'), findsOneWidget);
  });

  testWidgets('a code is redeemed in the shop and its reward listed', (
    tester,
  ) async {
    final container = await openShop(tester);
    await tester.tap(find.byKey(const ValueKey('shop-redeem-code')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('code-dialog')), findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('code-field')), 'nope');
    await tester.tap(find.byKey(const ValueKey('code-redeem')));
    await tester.pumpAndSettle();
    expect(find.text('Bu kod geçersiz. Harfleri kontrol et.'), findsOneWidget);

    // The Windows test code of FakeDailyService.
    await tester.enterText(
      find.byKey(const ValueKey('code-field')),
      'test-2345',
    );
    await tester.tap(find.byKey(const ValueKey('code-redeem')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('code-reward-dialog')), findsOneWidget);
    expect(find.text('+500 yıldız tozu'), findsOneWidget);
    expect(find.text('+3 İpucu hakkı'), findsOneWidget);
    expect(find.text('Reklamlar kaldırıldı'), findsOneWidget);
    expect(find.textContaining('Yeni: '), findsOneWidget);
    expect(find.textContaining("Google Play'e bağlarsan"), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('code-reward-ok')));
    await tester.pumpAndSettle();
    expect(container.read(walletProvider).dust, 800);
    expect(find.byKey(const ValueKey('shop-ad-free')), findsOneWidget);
  });

  testWidgets('a code that gives lost levels back says where to go on', (
    tester,
  ) async {
    final container = await openShop(tester);
    await tester.tap(find.byKey(const ValueKey('shop-redeem-code')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('code-field')),
      'BACK-2345',
    );
    await tester.tap(find.byKey(const ValueKey('code-redeem')));
    await tester.pumpAndSettle();
    expect(find.text('Devam et · Bölüm 178'), findsOneWidget);
    expect(find.text('+2500 yıldız tozu'), findsOneWidget);
    expect(container.read(progressProvider).currentLevel, 178);
  });

  testWidgets('dust packs are bought in the dust tab', (tester) async {
    final container = await openShop(tester);
    // Tapping the dust counter opens the tab.
    await tester.tap(find.byKey(const ValueKey('shop-dust-counter')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('dust-shop')), findsOneWidget);
    expect(find.text('1.500 yıldız tozu'), findsOneWidget);
    expect(find.text('%30 avantajlı'), findsOneWidget);
    expect(find.text('₺69,90'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('store-buy-dust_1500')));
    await tester.pumpAndSettle();
    expect(container.read(walletProvider).dust, 1800);
    expect(find.text('1.500 yıldız tozu eklendi.'), findsOneWidget);

    await tester.ensureVisible(
      find.byKey(const ValueKey('store-buy-remove_ads')),
    );
    await tester.tap(find.byKey(const ValueKey('store-buy-remove_ads')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('store-ads-removed')), findsOneWidget);
  });

  testWidgets('tabs keep their size and scroll when they do not fit', (
    tester,
  ) async {
    await openShop(tester);
    // Six tabs do not fit 400 px at full size: the row scrolls.
    expect(find.byKey(const ValueKey('shop-tabs-scroll')), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('shop-tabs-scroll')),
        matching: find.byType(FittedBox),
      ),
      findsNothing,
      reason: 'labels are not shrunk',
    );
    // Opening the dust tab from the counter brings its chip into view.
    await tester.tap(find.byKey(const ValueKey('shop-dust-counter')));
    await tester.pumpAndSettle();
    final chip = tester.getRect(find.byKey(const ValueKey('shop-tab-dust')));
    expect(chip.left, greaterThanOrEqualTo(0));
    expect(chip.right, lessThanOrEqualTo(400));
  });

  testWidgets('the inventory has no dust tab', (tester) async {
    await openShop(tester, button: 'inventory-button');
    expect(find.byKey(const ValueKey('shop-tab-dust')), findsNothing);
  });

  List<Color> previewBackground(WidgetTester tester) =>
      Theme.of(tester.element(find.byKey(const ValueKey('shop-preview'))))
          .extension<AppColors>()!
          .backgroundGradient;

  testWidgets('tapping a theme previews it; buying puts it in use', (
    tester,
  ) async {
    final container = await openShop(tester);
    final before = previewBackground(tester);

    await tester.tap(find.byKey(const ValueKey('shop-item-ocean')));
    await tester.pump();
    expect(previewBackground(tester), isNot(before));
    expect(
      equippedItem(container.read(cosmeticsProvider), CosmeticSlot.theme).id,
      'night',
      reason: 'a preview does not change the game',
    );

    await tester.tap(find.byKey(const ValueKey('shop-buy')));
    await tester.pump();
    expect(
      equippedItem(container.read(cosmeticsProvider), CosmeticSlot.theme).id,
      'ocean',
    );
    expect(container.read(walletProvider).dust, 200);
    expect(find.text('Satın alındı ve kullanılıyor.'), findsOneWidget);
  });

  testWidgets('the buy button is disabled without enough dust', (tester) async {
    await openShop(tester, dust: 40);
    await tester.tap(find.byKey(const ValueKey('shop-item-sunset')));
    await tester.pump();
    final detector = tester.widget<GestureDetector>(
      find.descendant(
        of: find.byKey(const ValueKey('shop-buy')),
        matching: find.byType(GestureDetector),
      ),
    );
    expect(detector.onTap, isNull);
  });

  testWidgets('a bought star shape is used by the whole app', (tester) async {
    final container = await openShop(tester);
    await tapShopTab(tester, 'stars');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('shop-item-star.nova')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('shop-buy')));
    await tester.pumpAndSettle();

    final appStyles = Theme.of(
      tester.element(find.byKey(const ValueKey('shop-back'))),
    ).extension<SymbolStyles>()!;
    expect(appStyles.star, 1);
    expect(
      equippedItem(container.read(cosmeticsProvider), CosmeticSlot.star).id,
      'star.nova',
    );
  });

  testWidgets('a colour bought for the moons colours only the moons', (
    tester,
  ) async {
    final container = await openShop(tester);
    Color appMoon() =>
        Theme.of(tester.element(find.byKey(const ValueKey('shop-back'))))
            .extension<AppColors>()!
            .moon;
    final star = Theme.of(
      tester.element(find.byKey(const ValueKey('shop-back'))),
    ).extension<AppColors>()!.star;

    await tapShopTab(tester, 'colors');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('color-slot-moon')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('shop-item-color.fde047')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('shop-buy')));
    await tester.pumpAndSettle();

    expect(appMoon(), const Color(0xFFFDE047));
    expect(
      Theme.of(tester.element(find.byKey(const ValueKey('shop-back'))))
          .extension<AppColors>()!
          .star,
      star,
    );
    expect(container.read(walletProvider).dust, 225);
  });

  testWidgets('the inventory lists owned items and switches them at once', (
    tester,
  ) async {
    final container = await openShop(
      tester,
      button: 'inventory-button',
      cosmetics: const Cosmetics(owned: {'ocean', 'color.fde047'}),
    );
    expect(find.byKey(const ValueKey('shop-item-ocean')), findsOneWidget);
    expect(find.byKey(const ValueKey('shop-item-sunset')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('shop-item-ocean')));
    await tester.pump();
    expect(
      equippedItem(container.read(cosmeticsProvider), CosmeticSlot.theme).id,
      'ocean',
    );
    expect(find.byKey(const ValueKey('shop-buy')), findsNothing);

    // Recolour the stars with an owned colour.
    await tapShopTab(tester, 'colors');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('shop-item-color.fde047')));
    await tester.pump();
    expect(
      equippedItem(
        container.read(cosmeticsProvider),
        CosmeticSlot.starColor,
      ).id,
      'color.fde047',
    );
  });

  testWidgets('a colour the stars wear is marked and blocked for the moons', (
    tester,
  ) async {
    final container = await openShop(tester, button: 'inventory-button');
    await tapShopTab(tester, 'colors');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('color-slot-moon')));
    await tester.pump();
    expect(find.text('YILDIZLARDA'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('shop-item-color.f2c94c')));
    await tester.pump();
    expect(
      equippedItem(
        container.read(cosmeticsProvider),
        CosmeticSlot.moonColor,
      ).id,
      'color.b692f6',
    );
    expect(find.textContaining('aynı renkte olamaz'), findsOneWidget);
  });

  testWidgets('helpers: pick an amount, confirm, buy', (tester) async {
    final container = await openShop(tester, dust: 32);
    await tapShopTab(tester, 'helpers');
    await tester.pump();
    String amount(String helper) => tester
        .widget<Text>(find.byKey(ValueKey('helper-$helper-amount')))
        .data!;

    expect(amount('hint'), '1');
    await tester.tap(find.byKey(const ValueKey('helper-hint-plus')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('helper-hint-plus')));
    await tester.pump();
    expect(amount('hint'), '3');
    await tester.tap(find.byKey(const ValueKey('helper-hint-all')));
    await tester.pump();
    expect(amount('hint'), '6', reason: '32 dust buy six hints at 5');
    await tester.tap(find.byKey(const ValueKey('helper-hint-plus')));
    await tester.pump();
    expect(amount('hint'), '6', reason: 'never more than the dust pays');
    await tester.tap(find.byKey(const ValueKey('helper-hint-minus')));
    await tester.pump();
    expect(amount('hint'), '5');

    // The button shows the total; buying asks first.
    expect(find.textContaining('25 TOZ'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('helper-buy')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('helper-confirm')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('helper-confirm-no')));
    await tester.pumpAndSettle();
    expect(container.read(walletProvider).dust, 32, reason: 'cancelled');

    await tester.tap(find.byKey(const ValueKey('helper-buy')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('helper-confirm-yes')));
    await tester.pumpAndSettle();
    expect(container.read(walletProvider).hintTokens, 5);
    expect(container.read(walletProvider).dust, 7);
    expect(amount('hint'), '1');
  });

  testWidgets('the inventory shows the helper tokens owned', (tester) async {
    await openShop(tester, button: 'inventory-button');
    expect(find.byKey(const ValueKey('inventory-helpers')), findsOneWidget);
    expect(find.byKey(const ValueKey('shop-tab-helpers')), findsNothing);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('inventory-hint'))).data,
      '0',
    );
  });
}
