import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../game/cosmetics.dart';
import '../game/settings.dart';
import 'home_screen.dart';
import 'strings.dart';
import 'theme/app_theme.dart';
import 'widgets/celestial_background.dart';

/// Root widget of Celestial Grid: theme (dark or light, from the settings),
/// the shared starry background and the main menu.
class BinarioApp extends ConsumerWidget {
  const BinarioApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = ref.watch(settingsProvider.select((s) => s.darkMode));
    final cosmetics = ref.watch(cosmeticsProvider);
    return MaterialApp(
      title: Strings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(
        dark: dark,
        colorTheme: equippedItem(cosmetics, CosmeticSlot.theme).id,
        starShape: equippedItem(cosmetics, CosmeticSlot.star).index,
        moonShape: equippedItem(cosmetics, CosmeticSlot.moon).index,
        starColor: equippedItem(cosmetics, CosmeticSlot.starColor).id,
        moonColor: equippedItem(cosmetics, CosmeticSlot.moonColor).id,
      ),
      builder: (context, child) =>
          CelestialBackground(child: child ?? const SizedBox()),
      home: const HomeScreen(),
    );
  }
}

/// Page transition: a short fade. (The design also zoomed slightly, but a
/// changing scale makes the board's glowing symbols be redrawn every
/// frame, which stuttered on phones.)
Route<T> fadeRoute<T>(Widget page) => PageRouteBuilder<T>(
  transitionDuration: const Duration(milliseconds: 450),
  reverseTransitionDuration: const Duration(milliseconds: 300),
  pageBuilder: (_, _, _) => page,
  transitionsBuilder: (_, animation, _, child) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
    );
    return FadeTransition(opacity: curved, child: child);
  },
);
