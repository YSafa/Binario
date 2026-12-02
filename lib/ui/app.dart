import 'package:material_ui/material_ui.dart';

import 'home_screen.dart';
import 'palette.dart';
import 'strings.dart';

/// Root widget of the Binario application: theme and the main menu.
class BinarioApp extends StatelessWidget {
  const BinarioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: Strings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Palette.seed,
          surface: Palette.background,
        ),
        scaffoldBackgroundColor: Palette.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: Palette.background,
          centerTitle: true,
          scrolledUnderElevation: 0,
        ),
        cardTheme: const CardThemeData(color: Colors.white),
      ),
      home: const HomeScreen(),
    );
  }
}
