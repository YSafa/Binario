import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'storage/game_storage.dart';
import 'ui/app.dart';
import 'ui/sound.dart';

/// Entry point of Celestial Grid.
///
/// Opens local storage first so progress, settings and the unfinished level
/// can be read synchronously, then runs the app inside a Riverpod
/// [ProviderScope] with real storage and sound.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await SharedPreferencesStorage.open();
  runApp(
    ProviderScope(
      overrides: [
        storageProvider.overrideWithValue(storage),
        soundPlayerProvider.overrideWithValue(AudioPlayersSound()),
      ],
      child: const BinarioApp(),
    ),
  );
}
