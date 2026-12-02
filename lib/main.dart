import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'storage/game_storage.dart';
import 'ui/app.dart';

/// Entry point of Binario.
///
/// Opens local storage first so progress and the unfinished level can be
/// read synchronously, then runs the app inside a Riverpod [ProviderScope].
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await SharedPreferencesStorage.open();
  runApp(ProviderScope(
    overrides: [storageProvider.overrideWithValue(storage)],
    child: const BinarioApp(),
  ));
}
