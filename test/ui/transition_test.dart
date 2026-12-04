import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Pages have no background of their own, so during a page change the old
/// page must be gone before the new one shows; otherwise the menu's text
/// is seen through the shop (reported from a phone).
void main() {
  /// How visible [finder]'s widget is: the product of the fades above it.
  double opacityOf(WidgetTester tester, Finder finder) {
    var opacity = 1.0;
    tester.element(finder).visitAncestorElements((e) {
      final w = e.widget;
      if (w is FadeTransition) opacity *= w.opacity.value;
      if (w is Opacity) opacity *= w.opacity;
      return true;
    });
    return opacity;
  }

  testWidgets('the menu fades out before the shop fades in, and back', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 860);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(
          MemoryStorage(settings: const AppSettings(tutorialDone: true)),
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
    final menu = find.byKey(const ValueKey('play-button'));
    final shop = find.byKey(const ValueKey('shop-back'));

    await tester.tap(find.byKey(const ValueKey('shop-button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));
    expect(opacityOf(tester, shop), 0, reason: 'shop waits');
    expect(opacityOf(tester, menu), lessThan(0.6), reason: 'menu leaving');

    await tester.pump(const Duration(milliseconds: 100));
    expect(opacityOf(tester, menu), 0, reason: 'menu gone first');

    await tester.pumpAndSettle();
    expect(opacityOf(tester, shop), 1);

    // Going back works the same way round.
    await tester.tap(shop);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 90));
    expect(opacityOf(tester, menu), 0, reason: 'menu waits');
    await tester.pumpAndSettle();
    expect(opacityOf(tester, menu), 1);
  });
}
