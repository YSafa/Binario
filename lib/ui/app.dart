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
        colorScheme: ColorScheme.fromSeed(seedColor: Palette.seed),
      ),
      home: const HomeScreen(),
    );
  }
}
