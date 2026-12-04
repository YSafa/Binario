// Renders phone-sized screenshots (1080x2160: Play accepts at most 2:1) of
// the real app with the real fonts into docs/screenshots/, for the README
// and the store listing.
// Run with: flutter test tool/screenshots_test.dart
// ignore_for_file: avoid_print
import 'dart:io';
import 'dart:ui' as ui;

import 'package:binario/core/levels.dart';
import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _out = 'docs/screenshots';

Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final p in paths) {
    loader.addFont(
      Future.value(ByteData.sublistView(File(p).readAsBytesSync())),
    );
  }
  await loader.load();
}

/// Lets animations settle (some repeat forever, so no pumpAndSettle), then
/// writes the frame to [name].png.
Future<void> _shot(WidgetTester tester, GlobalKey key, String name) async {
  await tester.pump();
  for (var i = 0; i < 15; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$_out/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
  print('wrote $_out/$name.png');
}

Future<void> _capture(WidgetTester tester, {required bool dark}) async {
  tester.view.physicalSize = const Size(1080, 2160);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  var now = DateTime(2026, 1, 1, 12);
  final container = ProviderContainer(
    overrides: [
      // Generate in the test zone: a background isolate does not finish
      // under the test's fake clock.
      levelGeneratorProvider.overrideWithValue((n) => generateLevel(n)),
      clockProvider.overrideWithValue(() => now),
      storageProvider.overrideWithValue(
        MemoryStorage(
          settings: AppSettings(darkMode: dark, tutorialDone: true),
          // A realistic balance (new players start with a test amount).
          wallet: const Wallet(dust: 135),
          progress: const Progress(
            currentLevel: 14,
            solvedCount: 13,
            totalTime: Duration(minutes: 31),
            bestTime: Duration(minutes: 1, seconds: 48),
            solvedWithoutHints: 9,
            hintsUsed: 6,
            fewestMoves: 24,
            fewestMovesLevel: 3,
            totalMoves: 377,
            movesRecorded: 13,
          ),
        ),
      ),
    ],
  );
  final key = GlobalKey();
  final theme = dark ? 'dark' : 'light';
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: RepaintBoundary(key: key, child: const BinarioApp()),
    ),
  );
  await _shot(tester, key, 'home_$theme');

  await tester.tap(find.byKey(const ValueKey('play-button')));
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));
  final controller = container.read(gameControllerProvider.notifier);
  final level = container.read(gameControllerProvider)!;

  // Fill about half of the free cells correctly, then ask for a hint.
  var filled = 0;
  for (final p in level.board.positions) {
    if (level.puzzle.isLocked(p) || filled++ > 13) continue;
    final s = level.generated.solution[p];
    controller.tapCell(p);
    if (s == CellSymbol.moon) controller.tapCell(p);
  }
  now = now.add(const Duration(minutes: 1, seconds: 12));
  controller.showHint();
  await _shot(tester, key, 'game_$theme');

  // Finish the level for the win screen.
  controller.dismissHint();
  final current = container.read(gameControllerProvider)!;
  now = now.add(const Duration(seconds: 23));
  for (final p in current.board.positions) {
    final s = current.generated.solution[p];
    while (container.read(gameControllerProvider)!.board[p] != s) {
      controller.tapCell(p);
    }
  }
  await _shot(tester, key, 'win_$theme');

  await tester.pumpWidget(const SizedBox());
  container.dispose();
}

void main() {
  setUpAll(() async {
    Directory(_out).createSync(recursive: true);
    await _loadFont('Outfit', ['assets/fonts/Outfit-Variable.ttf']);
    await _loadFont('SpaceMono', [
      'assets/fonts/SpaceMono-Regular.ttf',
      'assets/fonts/SpaceMono-Bold.ttf',
    ]);
    final flutterRoot = Platform.environment['FLUTTER_ROOT'] ?? r'C:\src\flutter';
    await _loadFont('MaterialIcons', [
      '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    ]);
  });

  testWidgets('tutorial', (tester) async {
    tester.view.physicalSize = const Size(1080, 2160);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    final container = ProviderContainer();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: RepaintBoundary(key: key, child: const BinarioApp()),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('play-button')));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    // Finish the first lesson so the pair lesson is on screen.
    await tester.tap(find.byKey(ValueKey(CellPosition(3, 0))));
    await tester.pump(const Duration(seconds: 1));
    await _shot(tester, key, 'tutorial_dark');
    await tester.pumpWidget(const SizedBox());
    container.dispose();
  });

  testWidgets('dark theme', (tester) => _capture(tester, dark: true));
  testWidgets('light theme', (tester) => _capture(tester, dark: false));
}
