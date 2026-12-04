import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'ads/ad_service.dart';
import 'ads/admob_service.dart';
import 'storage/game_storage.dart';
import 'ui/app.dart';
import 'ui/haptics.dart';
import 'ui/sound.dart';

/// Entry point of Celestial Grid.
///
/// Opens local storage first so progress, settings and the unfinished level
/// can be read synchronously, then runs the app inside a Riverpod
/// [ProviderScope] with real storage and sound. On Android the AdMob
/// service starts after the first frame (the consent form needs a visible
/// app); other platforms run without ads.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await SharedPreferencesStorage.open();
  final AdService ads = Platform.isAndroid
      ? AdMobService()
      : const NoAdService();
  runApp(
    ProviderScope(
      overrides: [
        storageProvider.overrideWithValue(storage),
        soundPlayerProvider.overrideWithValue(AudioPlayersSound()),
        adServiceProvider.overrideWithValue(ads),
        hapticsProvider.overrideWithValue(const SystemHaptics()),
      ],
      child: const BinarioApp(),
    ),
  );
  WidgetsBinding.instance.addPostFrameCallback((_) => ads.init());
}
