import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/ui/game_screen.dart';
import 'package:binario/ui/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

void main() {
  testWidgets('shows marks and cycles a cell on tap', (tester) async {
    final container = ProviderContainer(
      overrides: [
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(
            empty: {CellPosition(0, 0), CellPosition(0, 1)},
            constraints: [
              Constraint(
                CellPosition(0, 0),
                CellPosition(0, 1),
                ConstraintType.same,
              ),
            ],
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.read(gameControllerProvider.notifier).startLevel(1);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          localizationsDelegates: gameLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: GameScreen(),
        ),
      ),
    );

    expect(tester.widget<Text>(find.byKey(const ValueKey('level'))).data, '1');
    expect(find.text('='), findsOneWidget);

    await tester.tap(find.byKey(ValueKey(CellPosition(0, 0))));
    await tester.pump();
    expect(
      container.read(gameControllerProvider)!.board[CellPosition(0, 0)],
      CellSymbol.star,
    );
  });

  testWidgets('solving shows the win panel and next level starts', (
    tester,
  ) async {
    final container = ProviderContainer(
      overrides: [
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {CellPosition(0, 0)}),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.read(gameControllerProvider.notifier).startLevel(1);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          localizationsDelegates: gameLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: GameScreen(),
        ),
      ),
    );
    expect(find.byKey(const ValueKey('win-panel')), findsNothing);

    await tester.tap(find.byKey(ValueKey(CellPosition(0, 0))));
    await tester.pump();
    expect(find.byKey(const ValueKey('win-panel')), findsOneWidget);

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('next-level')),
      200,
    );
    await tester.tap(find.byKey(const ValueKey('next-level')));
    // The loading screen comes first, then the new level.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byKey(const ValueKey('loading-screen')), findsOneWidget);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byKey(const ValueKey('loading-screen')), findsNothing);
    expect(tester.widget<Text>(find.byKey(const ValueKey('level'))).data, '2');
    expect(find.byKey(const ValueKey('win-panel')), findsNothing);
  });
}
