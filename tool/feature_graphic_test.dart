// Renders the Play Store feature graphic (1024 x 500) from the real theme,
// fonts and star / moon shapes into store/feature-graphic.png.
// Run with: flutter test tool/feature_graphic_test.dart
// ignore_for_file: avoid_print
import 'dart:io';
import 'dart:ui' as ui;

import 'package:binario/core/model.dart';
import 'package:binario/ui/strings.dart';
import 'package:binario/ui/theme/app_colors.dart';
import 'package:binario/ui/theme/app_theme.dart';
import 'package:binario/ui/widgets/celestial_background.dart';
import 'package:binario/ui/widgets/glass.dart';
import 'package:binario/ui/widgets/symbol_view.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _out = 'store/feature-graphic.png';

Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final p in paths) {
    loader.addFont(
      Future.value(ByteData.sublistView(File(p).readAsBytesSync())),
    );
  }
  await loader.load();
}

/// A small solved-looking 6 x 6 board: player symbols with a few outlined
/// given cells, as on the game screen.
class _Board extends StatelessWidget {
  const _Board();

  static const _rows = [
    'SsMSmM',
    'MMSmSS',
    'mSMSsM',
    'SMsMMS',
    'SmMSSm',
    'MSSmMS',
  ];

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      decoration: BoxDecoration(
        color: c.boardFill,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: c.boardBorder),
        boxShadow: c.boardShadows,
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          for (final row in _rows)
            Expanded(
              child: Row(
                children: [
                  for (final ch in row.split(''))
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: c.gridLine, width: 0.5),
                          color: ch.toLowerCase() == ch
                              ? c.lockedCell
                              : c.filledCellShade,
                        ),
                        child: SymbolView(
                          ch.toUpperCase() == 'S'
                              ? CellSymbol.star
                              : CellSymbol.moon,
                          outlined: ch.toLowerCase() == ch,
                          scale: ch.toLowerCase() == ch ? 0.4 : 0.52,
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

void main() {
  setUpAll(() async {
    await _loadFont('Outfit', ['assets/fonts/Outfit-Variable.ttf']);
    await _loadFont('SpaceMono', [
      'assets/fonts/SpaceMono-Regular.ttf',
      'assets/fonts/SpaceMono-Bold.ttf',
    ]);
  });

  testWidgets('feature graphic', (tester) async {
    tester.view.physicalSize = const Size(1024, 500);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.build(dark: true),
        home: RepaintBoundary(
          key: key,
          child: CelestialBackground(
            child: Builder(
              builder: (context) {
                final c = context.colors;
                return Material(
                  type: MaterialType.transparency,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(64, 48, 72, 48),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  SizedBox.square(
                                    dimension: 56,
                                    child: SymbolView(
                                      CellSymbol.star,
                                      scale: 0.9,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  SizedBox.square(
                                    dimension: 56,
                                    child: SymbolView(
                                      CellSymbol.moon,
                                      scale: 0.9,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              const FittedBox(
                                fit: BoxFit.scaleDown,
                                child: GradientTitle(
                                  Strings.appTitle,
                                  size: 50,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                Strings.subtitle,
                                style: AppTheme.text(
                                  size: 22,
                                  weight: 300,
                                  color: c.subtitle,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Tahmin yok, sadece mantık.',
                                style: AppTheme.text(
                                  size: 18,
                                  weight: 300,
                                  color: c.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 40),
                        const SizedBox.square(dimension: 404, child: _Board()),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 800));
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    await tester.runAsync(() async {
      final image = await boundary.toImage();
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      File(_out).writeAsBytesSync(data!.buffer.asUint8List());
    });
    print('wrote $_out');
  });
}
