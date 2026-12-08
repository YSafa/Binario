// Renders phone-sized screenshots (1080x2160: Play accepts at most 2:1) of
// the real app with the real fonts, for the README and the store listing:
// Turkish into docs/screenshots/, English into docs/screenshots/en/.
// Run with: flutter test tool/screenshots_test.dart
// ignore_for_file: avoid_print
import 'dart:io';
import 'dart:ui' as ui;

import 'package:binario/core/levels.dart';
import 'package:binario/core/model.dart';
import 'package:binario/game/daily_controller.dart';
import 'package:binario/game/daily_service.dart';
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
Future<void> _shot(
  WidgetTester tester,
  GlobalKey key,
  String name, {
  String lang = 'tr',
}) async {
  await tester.pump();
  for (var i = 0; i < 15; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    final dir = lang == 'tr' ? _out : '$_out/$lang';
    Directory(dir).createSync(recursive: true);
    File('$dir/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
  print('wrote $lang/$name.png');
}

/// A container with a mid-game player: level 14, some dust and a profile
/// name for the daily puzzle. [now] is read through [clock].
ProviderContainer _container({
  required bool dark,
  required String lang,
  required DateTime Function() clock,
}) {
  return ProviderContainer(
    overrides: [
      // Generate in the test zone: a background isolate does not finish
      // under the test's fake clock.
      levelGeneratorProvider.overrideWithValue((n) => generateLevel(n)),
      clockProvider.overrideWithValue(clock),
      dailyServiceProvider.overrideWithValue(
        FakeDailyService(clock: clock, name: 'Stargazer'),
      ),
      storageProvider.overrideWithValue(
        MemoryStorage(
          settings: AppSettings(
            darkMode: dark,
            tutorialDone: true,
            language: lang,
            dailyReminder: true,
          ),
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
}

Future<void> _pumpApp(
  WidgetTester tester,
  ProviderContainer container,
  GlobalKey key,
) async {
  tester.view.physicalSize = const Size(1080, 2160);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: RepaintBoundary(key: key, child: const BinarioApp()),
    ),
  );
}

/// Menu, a level with a hint and its win screen.
Future<void> _capture(
  WidgetTester tester, {
  required bool dark,
  String lang = 'tr',
}) async {
  // Midday UTC: the daily button shows the sun.
  var now = DateTime.utc(2026, 12, 10, 12);
  final container = _container(dark: dark, lang: lang, clock: () => now);
  final key = GlobalKey();
  final theme = dark ? 'dark' : 'light';
  await _pumpApp(tester, container, key);
  await _shot(tester, key, 'home_$theme', lang: lang);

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
  await _shot(tester, key, 'game_$theme', lang: lang);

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
  await _shot(tester, key, 'win_$theme', lang: lang);

  await tester.pumpWidget(const SizedBox());
  container.dispose();
}

/// The daily puzzle's win screen and its leaderboard, then the shop.
Future<void> _captureDaily(WidgetTester tester, {String lang = 'tr'}) async {
  var now = DateTime.utc(2026, 12, 10, 12);
  final container = _container(dark: true, lang: lang, clock: () => now);
  final key = GlobalKey();
  await _pumpApp(tester, container, key);
  await _shot(tester, key, 'home_daily', lang: lang);

  await tester.tap(find.byKey(const ValueKey('daily-button')));
  await tester.pump(const Duration(seconds: 1));
  await tester.tap(find.byKey(const ValueKey('daily-start')));
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));

  // Solve it in about two minutes.
  now = now.add(const Duration(minutes: 2, seconds: 4));
  final controller = container.read(dailyGameControllerProvider.notifier);
  final game = container.read(dailyGameControllerProvider)!;
  for (final p in game.board.positions) {
    if (game.board[p] != CellSymbol.empty) continue;
    controller.tapCell(p);
    if (game.generated.solution[p] == CellSymbol.moon) controller.tapCell(p);
  }
  await _shot(tester, key, 'daily_win', lang: lang);

  // The win panel's button is below the fold: open the board from the menu.
  await tester.tap(find.byKey(const ValueKey('game-back')));
  await tester.pump(const Duration(seconds: 1));
  await tester.tap(find.byKey(const ValueKey('home-leaderboard')));
  await _shot(tester, key, 'leaderboard', lang: lang);

  await tester.tap(find.byKey(const ValueKey('leaderboard-back')));
  await tester.pump(const Duration(seconds: 1));
  await tester.tap(find.byKey(const ValueKey('shop-button')));
  await _shot(tester, key, 'shop', lang: lang);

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
    final flutterRoot =
        Platform.environment['FLUTTER_ROOT'] ?? r'C:\src\flutter';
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

  for (final lang in ['tr', 'en']) {
    testWidgets(
      '$lang dark theme',
      (tester) => _capture(tester, dark: true, lang: lang),
    );
    testWidgets(
      '$lang light theme',
      (tester) => _capture(tester, dark: false, lang: lang),
    );
    testWidgets(
      '$lang daily and shop',
      (tester) => _captureDaily(tester, lang: lang),
    );
  }
}
