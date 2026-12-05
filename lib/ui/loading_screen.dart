import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/model.dart';
import '../game/game_controller.dart';
import 'app.dart';
import 'game_screen.dart';
import 'l10n.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/symbol_view.dart';

/// Opens [level]: shows the [LoadingScreen] while the level is built in the
/// background, then the game screen. With [replace] the loading screen
/// takes the place of the current page (next level from the win screen,
/// level after the tutorial).
void openLevel(NavigatorState navigator, int level, {bool replace = false}) {
  final route = fadeRoute<void>(LoadingScreen(level: level));
  replace ? navigator.pushReplacement(route) : navigator.push(route);
}

/// A short screen between the menu and a level: a star and a moon circling
/// with the level number, shown while the level is generated off the UI
/// thread, so the page transition never stutters.
///
/// It stays at least [minimumTime] so it reads as a calm pause rather than a
/// flicker, then starts the level and replaces itself with the game screen.
class LoadingScreen extends ConsumerStatefulWidget {
  const LoadingScreen({super.key, required this.level});

  final int level;

  static const minimumTime = Duration(milliseconds: 400);

  @override
  ConsumerState<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends ConsumerState<LoadingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final load = ref.read(levelLoaderProvider)(widget.level);
    await Future.wait([load, Future<void>.delayed(LoadingScreen.minimumTime)]);
    final generated = await load;
    if (!mounted) return;
    ref
        .read(gameControllerProvider.notifier)
        .startLevel(widget.level, generated: generated);
    Navigator.of(context).pushReplacement(fadeRoute<void>(const GameScreen()));
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      key: const ValueKey('loading-screen'),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.square(
              dimension: 96,
              child: AnimatedBuilder(
                animation: _spin,
                builder: (context, _) {
                  final a = _spin.value * 2 * math.pi;
                  Widget orbit(CellSymbol symbol, double angle) =>
                      Transform.translate(
                        offset: Offset(
                          26 * math.cos(angle),
                          26 * math.sin(angle),
                        ),
                        child: SizedBox.square(
                          dimension: 40,
                          child: SymbolView(symbol, scale: 0.8),
                        ),
                      );
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      orbit(CellSymbol.star, a),
                      orbit(CellSymbol.moon, a + math.pi),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Text(
              context.s.upper(context.s.level(widget.level)),
              style: AppTheme.text(
                size: 18,
                weight: 300,
                spacing: 0.2,
                color: c.textStrong,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
