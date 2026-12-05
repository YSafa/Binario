import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:binario/ui/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

/// Every screen must fit small and old phones without overflowing: the
/// smallest common Android screens are 320 x 568 and 360 x 640 logical
/// pixels, also with a larger system font.
void main() {
  final a = CellPosition(0, 0), b = CellPosition(0, 1);

  for (final language in languageNames.keys) {
    for (final (w, h, textScale) in [
      (320.0, 568.0, 1.0),
      (360.0, 640.0, 1.0),
      (360.0, 640.0, 1.3),
    ]) {
      testWidgets('all screens fit ${w.toInt()}x${h.toInt()} '
          '(text x$textScale, $language)', (tester) async {
        tester.view.physicalSize = Size(w, h);
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = textScale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final container = ProviderContainer(
          overrides: [
            storageProvider.overrideWithValue(
              MemoryStorage(
                settings: AppSettings(tutorialDone: true, language: language),
                progress: const Progress(currentLevel: 25, solvedCount: 24),
                wallet: const Wallet(dust: 999),
              ),
            ),
            levelGeneratorProvider.overrideWithValue(
              (_) => testLevel(
                empty: {a, b},
                constraints: [Constraint(a, b, ConstraintType.same)],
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
        await tester.pump(const Duration(milliseconds: 500));

        Future<void> visit(String key, {String back = 'shop-back'}) async {
          await tester.tap(find.byKey(ValueKey(key)));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 600));
          if (find.byKey(ValueKey(back)).evaluate().isNotEmpty) {
            await tester.tap(find.byKey(ValueKey(back)));
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 600));
          }
        }

        Future<void> openAndClose(Finder opener, Finder dialog) async {
          await tester.tap(opener);
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 600));
          expect(dialog, findsOneWidget);
          Navigator.of(tester.element(dialog)).pop();
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 600));
        }

        final s = lookupAppLocalizations(localeOfCode(language));
        await openAndClose(
          find.byKey(const ValueKey('home-settings')),
          find.byKey(const ValueKey('settings-dialog')),
        );
        await openAndClose(find.text(s.howToPlay), find.byType(AlertDialog));
        await visit('shop-button');
        await visit('inventory-button');
        await visit('levels-button', back: 'levels-back');
        await tester.tap(find.byKey(const ValueKey('play-button')));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 600));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 600));
        final controller = container.read(gameControllerProvider.notifier);
        controller.showHint();
        await tester.pump(const Duration(milliseconds: 600));
        controller.dismissHint();
        for (final p in [a, b]) {
          while (container.read(gameControllerProvider)!.board[p] !=
              testSolution[p]) {
            controller.tapCell(p);
          }
        }
        await tester.pump(const Duration(seconds: 2));
        expect(find.byKey(const ValueKey('win-panel')), findsOneWidget);
      });
    }
  }
}
