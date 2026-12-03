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
        colorTheme: equippedItem(cosmetics, CosmeticKind.theme).id,
        starStyle: equippedItem(cosmetics, CosmeticKind.star).id,
        moonStyle: equippedItem(cosmetics, CosmeticKind.moon).id,
      ),
      builder: (context, child) =>
          CelestialBackground(child: child ?? const SizedBox()),
      home: const HomeScreen(),
    );
  }
}

/// Page transition of the design: a short fade with a slight zoom.
Route<T> fadeRoute<T>(Widget page) => PageRouteBuilder<T>(
  transitionDuration: const Duration(milliseconds: 450),
  reverseTransitionDuration: const Duration(milliseconds: 300),
  pageBuilder: (_, _, _) => page,
  transitionsBuilder: (_, animation, _, child) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
    );
    return FadeTransition(
      opacity: curved,
      child: ScaleTransition(
        scale: Tween(begin: 0.98, end: 1.0).animate(curved),
        child: child,
      ),
    );
  },
);
