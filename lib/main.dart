import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'ads/ad_service.dart';
import 'ads/admob_service.dart';
import 'firebase_options.dart';
import 'game/daily_controller.dart';
import 'game/firebase_daily_service.dart';
import 'game/firebase_level_board_service.dart';
import 'game/level_board.dart';
import 'game/local_reminder_service.dart';
import 'game/play_purchase_service.dart';
import 'game/purchases.dart';
import 'game/reminders.dart';
import 'storage/game_storage.dart';
import 'ui/app.dart';
import 'ui/haptics.dart';
import 'ui/sound.dart';

/// Entry point of Celestial Grid.
///
/// Opens local storage first so progress, settings and the unfinished level
/// can be read synchronously, then runs the app inside a Riverpod
/// [ProviderScope] with real storage and sound.
///
/// On Android it also starts Firebase for the daily puzzle (with App Check:
/// Play Integrity in release builds, the debug provider otherwise) and the
/// AdMob service after the first frame (the consent form needs a visible
/// app). Windows is for development only: no ads, the daily puzzle runs
/// on [FakeDailyService] and the shop's real-money items on
/// [FakePurchaseService] (they are given at once). The daily puzzle
/// reminder is a local notification on Android only.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await SharedPreferencesStorage.open();
  final android = Platform.isAndroid;
  if (android) await _startFirebase();
  final reminders = android ? LocalReminderService() : null;
  await reminders?.init();
  final AdService ads = android ? AdMobService() : const NoAdService();
  runApp(
    ProviderScope(
      overrides: [
        storageProvider.overrideWithValue(storage),
        soundPlayerProvider.overrideWithValue(AudioPlayersSound()),
        adServiceProvider.overrideWithValue(ads),
        hapticsProvider.overrideWithValue(const SystemHaptics()),
        if (android) ...[
          dailyServiceProvider.overrideWithValue(FirebaseDailyService()),
          purchaseServiceProvider.overrideWithValue(PlayPurchaseService()),
          reminderServiceProvider.overrideWithValue(reminders!),
          levelBoardServiceProvider.overrideWithValue(
            FirebaseLevelBoardService(),
          ),
        ],
      ],
      child: const BinarioApp(),
    ),
  );
  WidgetsBinding.instance.addPostFrameCallback((_) => ads.init());
}

/// Starts Firebase and App Check, and turns off Firestore's offline cache
/// (the daily puzzle must come from the server).
Future<void> _startFirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseAppCheck.instance.activate(
    providerAndroid: kReleaseMode
        ? const AndroidPlayIntegrityProvider()
        : const AndroidDebugProvider(),
  );
  FirebaseDailyService.configure(FirebaseFirestore.instance);
}
