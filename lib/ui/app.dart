import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../game/game_controller.dart';
import 'game_screen.dart';
import 'palette.dart';
import 'strings.dart';

/// Root widget of the Binario application.
///
/// Holds the app-wide theme and the initial route. For now it only shows a
/// placeholder home screen; the real main menu and game screen will be added
/// in later steps of the work plan.
class BinarioApp extends StatelessWidget {
  const BinarioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Binario',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Palette.seed),
      ),
      home: const PlaceholderHomeScreen(),
    );
  }
}

/// Temporary start screen used until the real main menu exists.
///
/// Shows the title and a button that starts level 1.
class PlaceholderHomeScreen extends ConsumerWidget {
  const PlaceholderHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              Strings.appTitle,
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: () {
                ref.read(gameControllerProvider.notifier).startLevel(1);
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const GameScreen()),
                );
              },
              child: const Text(Strings.play),
            ),
          ],
        ),
      ),
    );
  }
}
