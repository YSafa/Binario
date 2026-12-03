import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

void main() {
  final a = CellPosition(0, 0), b = CellPosition(0, 1);

  Future<ProviderContainer> pumpGame(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(
          MemoryStorage(settings: const AppSettings(tutorialDone: true)),
        ),
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {a, b}),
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
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await tester.pumpAndSettle();
    return container;
  }

  testWidgets('the buttons show the free hints and undos left', (tester) async {
    final container = await pumpGame(tester);
    expect(find.text('1 ÜCRETSİZ'), findsOneWidget);
    expect(find.text('10 ÜCRETSİZ'), findsOneWidget);

    final controller = container.read(gameControllerProvider.notifier);
    controller
      ..tapCell(a)
      ..undo();
    await tester.pump();
    expect(find.text('9 ÜCRETSİZ'), findsOneWidget);
  });

  testWidgets('the win screen offers 2x dust for an ad, which does nothing '
      'yet', (tester) async {
    final container = await pumpGame(tester);
    final controller = container.read(gameControllerProvider.notifier);
    for (final p in [a, b]) {
      while (container.read(gameControllerProvider)!.board[p] !=
          testSolution[p]) {
        controller.tapCell(p);
      }
    }
    await tester.pump();
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final dust = container.read(walletProvider).dust;
    expect(find.byKey(const ValueKey('next-level')), findsOneWidget);
    expect(find.byKey(const ValueKey('win-menu')), findsOneWidget);

    await tester.ensureVisible(find.byKey(const ValueKey('watch-ad')));
    await tester.tap(find.byKey(const ValueKey('watch-ad')));
    await tester.pump();
    expect(find.text('Reklamlar yakında geliyor.'), findsOneWidget);
    expect(container.read(walletProvider).dust, dust);
  });
}
