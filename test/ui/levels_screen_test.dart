import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

void main() {
  final a = CellPosition(0, 0), b = CellPosition(0, 1);

  Future<ProviderContainer> pumpApp(
    WidgetTester tester, {
    int currentLevel = 6,
    Map<int, LevelRecord> records = const {},
  }) async {
    tester.view.physicalSize = const Size(400, 860);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(
          MemoryStorage(
            settings: const AppSettings(tutorialDone: true),
            progress: Progress(currentLevel: currentLevel),
            levelRecords: records,
          ),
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
    return container;
  }

  Future<void> openLevels(WidgetTester tester) async {
    await tester.tap(find.byKey(const ValueKey('levels-button')));
    await tester.pumpAndSettle();
  }

  int shownLevel(WidgetTester tester) =>
      int.parse(tester.widget<Text>(find.byKey(const ValueKey('level'))).data!);

  testWidgets('lists unlocked levels plus a few locked ones', (tester) async {
    await pumpApp(tester);
    await openLevels(tester);
    expect(find.byKey(const ValueKey('level-tile-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('level-tile-9')), findsOneWidget);
    expect(find.byKey(const ValueKey('level-tile-10')), findsNothing);

    // Locked tiles do nothing.
    await tester.tap(find.byKey(const ValueKey('level-tile-8')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('level-dialog')), findsNothing);
  });

  testWidgets('a level shows its records and can be replayed', (tester) async {
    await pumpApp(
      tester,
      records: {
        3: const LevelRecord(
          bestTime: Duration(seconds: 95),
          fewestMoves: 17,
          solvedWithoutHints: true,
        ),
      },
    );
    await openLevels(tester);
    await tester.tap(find.byKey(const ValueKey('level-tile-3')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('level-dialog')), findsOneWidget);
    expect(find.text('01:35'), findsOneWidget);
    expect(find.text('17'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('level-play')));
    await tester.pumpAndSettle();
    expect(shownLevel(tester), 3);
  });

  testWidgets('a solved level without a record says so', (tester) async {
    await pumpApp(tester);
    await openLevels(tester);
    await tester.tap(find.byKey(const ValueKey('level-tile-2')));
    await tester.pumpAndSettle();
    expect(find.textContaining('rekoru yok'), findsOneWidget);
  });

  testWidgets('opening another level asks before dropping the unfinished one', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    container.read(gameControllerProvider.notifier)
      ..startLevel(4)
      ..tapCell(a);
    await tester.pump();
    await openLevels(tester);

    await tester.tap(find.byKey(const ValueKey('level-tile-2')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('level-play')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('abandon-dialog')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('abandon-no')));
    await tester.pumpAndSettle();
    expect(container.read(gameControllerProvider)!.level, 4);
    expect(find.byKey(const ValueKey('levels-grid')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('level-tile-2')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('level-play')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('abandon-yes')));
    await tester.pumpAndSettle();
    expect(shownLevel(tester), 2);
  });

  testWidgets('the unfinished level continues without asking', (tester) async {
    final container = await pumpApp(tester);
    container.read(gameControllerProvider.notifier)
      ..startLevel(4)
      ..tapCell(a);
    await tester.pump();
    await openLevels(tester);
    await tester.tap(find.byKey(const ValueKey('level-tile-4')));
    await tester.pumpAndSettle();
    expect(find.text('Devam et'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('level-play')));
    await tester.pumpAndSettle();
    expect(shownLevel(tester), 4);
    expect(container.read(gameControllerProvider)!.board[a], CellSymbol.star);
  });

  testWidgets('"Hatasız" does not give away whether the board is correct', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await tester.pumpAndSettle();
    bool enabled() =>
        tester
            .widget<GestureDetector>(
              find.descendant(
                of: find.byKey(const ValueKey('rewind-button')),
                matching: find.byType(GestureDetector),
              ),
            )
            .onTap !=
        null;
    expect(enabled(), isFalse, reason: 'nothing to take back yet');

    final solution = container.read(gameControllerProvider)!.generated.solution;
    final controller = container.read(gameControllerProvider.notifier);
    // Right click puts a moon first; one more gives a star.
    void place(CellSymbol s) {
      controller.tapCell(a, reverse: true);
      if (s == CellSymbol.star) controller.tapCell(a, reverse: true);
    }

    // A correct move enables the button just like a wrong one would.
    place(solution[a]);
    await tester.pump();
    expect(enabled(), isTrue);

    // Pressing it with a correct board costs dust and says so.
    await tester.tap(find.byKey(const ValueKey('rewind-button')));
    await tester.pump();
    expect(find.text('Hata yok, tahtan doğru gidiyor.'), findsOneWidget);
    expect(container.read(gameControllerProvider)!.board[a], solution[a]);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('dust-amount'))).data,
      '${Wallet.initial.dust - 5}',
    );
  });
}
