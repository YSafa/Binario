import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/settings.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:binario/ui/haptics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

/// Records vibrations instead of making them.
class _RecordingHaptics implements Haptics {
  final buzzes = <Buzz>[];

  @override
  void buzz(Buzz buzz) => buzzes.add(buzz);
}

void main() {
  final a = CellPosition(0, 0), b = CellPosition(0, 1);

  Future<(ProviderContainer, _RecordingHaptics)> openLevel(
    WidgetTester tester, {
    bool vibration = true,
  }) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final haptics = _RecordingHaptics();
    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(
          MemoryStorage(
            settings: AppSettings(tutorialDone: true, vibration: vibration),
          ),
        ),
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {a, b}),
        ),
        hapticsProvider.overrideWithValue(haptics),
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
    return (container, haptics);
  }

  testWidgets('vibrates when a mistake is shown and when the level is won, '
      'not on ordinary taps', (tester) async {
    final (container, haptics) = await openLevel(tester);
    final controller = container.read(gameControllerProvider.notifier);

    // Moons in a and b make three moons in a row with the given moon at
    // (0, 2): a broken rule, shown after the usual delay.
    controller
      ..tapCell(a)
      ..tapCell(a)
      ..tapCell(b)
      ..tapCell(b);
    await tester.pump();
    expect(haptics.buzzes, isEmpty, reason: 'nothing before the delay');
    await tester.pump(const Duration(seconds: 2));
    expect(haptics.buzzes, [Buzz.mistake]);

    // Fix both cells: the level is won.
    for (final p in [a, b]) {
      while (container.read(gameControllerProvider)!.board[p] !=
          testSolution[p]) {
        controller.tapCell(p);
      }
    }
    await tester.pump();
    expect(haptics.buzzes, [Buzz.mistake, Buzz.win]);
  });

  testWidgets('the settings switch turns vibration off', (tester) async {
    final (container, haptics) = await openLevel(tester, vibration: false);
    expect(container.read(settingsProvider).vibration, isFalse);
    final controller = container.read(gameControllerProvider.notifier);
    for (final p in [a, b]) {
      while (container.read(gameControllerProvider)!.board[p] !=
          testSolution[p]) {
        controller.tapCell(p);
      }
    }
    await tester.pump();
    expect(haptics.buzzes, isEmpty);

    // The switch in the settings window turns it back on.
    await tester.tap(find.byKey(const ValueKey('game-settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('vibration-switch')));
    await tester.pump();
    expect(container.read(settingsProvider).vibration, isTrue);
  });
}
