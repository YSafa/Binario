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
    await tester.tap(find.byKey(const ValueKey('shop-button')));
    await tester.pumpAndSettle();
    return container;
  }

  Color previewStar(WidgetTester tester) =>
      Theme.of(tester.element(find.byKey(const ValueKey('shop-preview'))))
          .extension<AppColors>()!
          .star;

  testWidgets('tapping a theme previews it; buying puts it in use', (
    tester,
  ) async {
    final container = await openShop(tester);
    final before = previewStar(tester);

    await tester.tap(find.byKey(const ValueKey('shop-item-ocean')));
    await tester.pump();
    expect(previewStar(tester), isNot(before));
    expect(
      equippedItem(container.read(cosmeticsProvider), CosmeticKind.theme).id,
      'night',
      reason: 'a preview does not change the game',
    );

    await tester.tap(find.byKey(const ValueKey('shop-buy')));
    await tester.pump();
    expect(
      equippedItem(container.read(cosmeticsProvider), CosmeticKind.theme).id,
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

  testWidgets('a bought star style is used by the whole app and can be '
      'switched back in the inventory', (tester) async {
    final container = await openShop(tester);
    await tester.tap(find.byKey(const ValueKey('shop-tab-stars')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('shop-item-star.sparkle')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('shop-buy')));
    await tester.pumpAndSettle();

    final appStyles = Theme.of(
      tester.element(find.byKey(const ValueKey('shop-back'))),
    ).extension<SymbolStyles>()!;
    expect(appStyles.star, 'star.sparkle');

    await tester.tap(find.byKey(const ValueKey('shop-tab-inventory')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('shop-item-star.classic')));
    await tester.pumpAndSettle();
    expect(
      equippedItem(container.read(cosmeticsProvider), CosmeticKind.star).id,
      'star.classic',
    );
  });
}
