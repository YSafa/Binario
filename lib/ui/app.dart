import 'package:material_ui/material_ui.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
      ),
      home: const PlaceholderHomeScreen(),
    );
  }
}

/// Temporary start screen used until the real main menu exists.
///
/// It only proves that the app boots on every target platform.
class PlaceholderHomeScreen extends StatelessWidget {
  const PlaceholderHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Binario',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}
