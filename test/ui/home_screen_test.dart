import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:binario/ui/widgets/glass.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

void main() {
  Future<ProviderContainer> pumpApp(
    WidgetTester tester, {
    MemoryStorage? storage,
  }) async {
    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(
          storage ??
              MemoryStorage(settings: const AppSettings(tutorialDone: true)),
        ),
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {CellPosition(0, 0), CellPosition(0, 1)}),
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
    return container;
  }

  testWidgets('play opens level 1, back offers to continue it', (tester) async {
    await pumpApp(tester);
    expect(find.text('OYNA · BÖLÜM 1'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('play-button')));
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(find.byKey(const ValueKey('level'))).data, '1');
    expect(find.byKey(const ValueKey('challenge-icon')), findsNothing);
    expect(find.byKey(const ValueKey('challenge-info')), findsNothing);

    await tester.tap(find.byKey(ValueKey(CellPosition(0, 0))));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('game-back')));
    await tester.pumpAndSettle();
    expect(find.text('DEVAM ET · BÖLÜM 1'), findsOneWidget);
  });

  testWidgets('a challenge is explained once, then only marked by an icon', (
    tester,
  ) async {
    final storage = MemoryStorage(
      settings: const AppSettings(tutorialDone: true),
      progress: const Progress(currentLevel: 25, solvedCount: 24),
    );
    await pumpApp(tester, storage: storage);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('challenge-info')), findsOneWidget);
    expect(storage.loadSettings().challengeSeen, isTrue);
    // A small window, not a card stretched over the screen.
    final card = find.descendant(
      of: find.byKey(const ValueKey('challenge-info')),
      matching: find.byType(GlassCard),
    );
    expect(tester.getSize(card).height, lessThan(200));
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('challenge-info')), findsNothing);

    // The icon by the level number explains it again.
    await tester.tap(find.byKey(const ValueKey('challenge-icon')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('challenge-info')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('challenge-info')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('challenge-info')), findsNothing);

    // Back and in again: no dialog of its own any more.
    await tester.tap(find.byKey(const ValueKey('game-back')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('challenge-info')), findsNothing);
    expect(find.byKey(const ValueKey('challenge-icon')), findsOneWidget);
  });

  testWidgets('winning moves the menu to the next level', (tester) async {
    final container = await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await tester.pumpAndSettle();
    final controller = container.read(gameControllerProvider.notifier);
    controller.tapCell(CellPosition(0, 0));
    controller.tapCell(CellPosition(0, 1));
    await tester.pump();
    expect(find.byKey(const ValueKey('win-panel')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('game-back')));
    await tester.pumpAndSettle();
    expect(find.text('OYNA · BÖLÜM 2'), findsOneWidget);
  });

  testWidgets('challenge levels show a banner', (tester) async {
    final container = await pumpApp(tester);
    container.read(gameControllerProvider.notifier).startLevel(25);
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await tester.pumpAndSettle();
    expect(find.text('Meydan okuma ✦'), findsOneWidget);
  });

  testWidgets('rules dialog opens', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Nasıl oynanır?'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
  });
}
