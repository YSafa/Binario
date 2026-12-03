import 'package:binario/game/cosmetics.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:binario/ui/theme/app_colors.dart';
import 'package:binario/ui/widgets/symbol_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<ProviderContainer> openShop(
    WidgetTester tester, {
    int dust = 300,
    String button = 'shop-button',
    Cosmetics cosmetics = const Cosmetics(),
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
    await tester.tap(find.byKey(const ValueKey('shop-tab-stars')));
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

    await tester.tap(find.byKey(const ValueKey('shop-tab-colors')));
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
    await tester.tap(find.byKey(const ValueKey('shop-tab-colors')));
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
    await tester.tap(find.byKey(const ValueKey('shop-tab-colors')));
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
}
