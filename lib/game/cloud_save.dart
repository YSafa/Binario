import 'dart:async';

import 'package:flutter/widgets.dart' show AppLifecycleListener, WidgetsBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/game_storage.dart';
import 'ads.dart';
import 'cosmetics.dart';
import 'daily_controller.dart';
import 'game_controller.dart';
import 'level_records.dart';
import 'progress.dart';
import 'settings.dart';
import 'wallet.dart';

export '../storage/game_storage.dart' show CloudSave;

/// How long [CloudSync] waits after a change before uploading, so a burst
/// of changes (a win: progress, records, wallet) becomes one upload.
final cloudSyncDelayProvider = Provider<Duration>(
  (ref) => const Duration(seconds: 5),
);

/// Keeps the cloud save of a player linked to Google Play up to date.
/// Created by the app's root widget; it watches the saved data from then on.
final cloudSyncProvider = Provider<CloudSync>((ref) {
  final sync = CloudSync(ref);
  void changed(Object? _, Object? _) => sync.changed();
  ref.listen(progressProvider, changed);
  ref.listen(levelRecordsProvider, changed);
  ref.listen(walletProvider, changed);
  ref.listen(cosmeticsProvider, changed);
  ref.listen(settingsProvider.select((s) => s.tutorialDone), changed);
  ref.listen(adsProvider.select((a) => a.adFree), changed);
  ref.onDispose(sync.dispose);
  return sync;
});

/// Uploads the [CloudSave] a few seconds after the saved data changes and
/// when the app goes to the background; only for a profile linked to Google
/// Play (an anonymous profile cannot be found again on another phone).
/// Failures (offline) are retried with the next change or background.
///
/// After linking, [afterLink] finds out whether the account's cloud save
/// should replace this phone's data ([restore]).
class CloudSync {
  CloudSync(this._ref) {
    // Absent in plain unit tests, which have no Flutter binding.
    if (_hasBinding) _lifecycle = AppLifecycleListener(onHide: flush);
    unawaited(_checkLinked());
  }

  final Ref _ref;
  AppLifecycleListener? _lifecycle;
  Timer? _timer;

  /// Whether a change has not been uploaded yet.
  bool _pending = false;

  /// Set while [restore] reloads the data, so that is not seen as a change.
  bool _restoring = false;

  /// Whether the profile is linked to Google Play (only then changes are
  /// uploaded). Checked at start and set by [afterLink].
  bool _linked = false;

  Future<void> _checkLinked() async {
    try {
      _linked = await _ref.read(dailyServiceProvider).isLinkedToGooglePlay();
    } on Object {
      // Stays unlinked until the player links.
    }
  }

  static bool get _hasBinding {
    try {
      WidgetsBinding.instance;
      return true;
    } on Object {
      return false;
    }
  }

  /// This phone's data as a cloud save.
  CloudSave collect() => CloudSave(
    progress: _ref.read(progressProvider),
    levelRecords: _ref.read(levelRecordsProvider),
    wallet: _ref.read(walletProvider),
    cosmetics: _ref.read(cosmeticsProvider),
    tutorialDone: _ref.read(settingsProvider).tutorialDone,
    adFree: _ref.read(adsProvider).adFree,
  );

  /// Notes a change and (re)starts the upload countdown.
  void changed() {
    if (_restoring || !_linked) return;
    _pending = true;
    _timer?.cancel();
    _timer = Timer(_ref.read(cloudSyncDelayProvider), flush);
  }

  /// Uploads a pending change now.
  Future<void> flush() async {
    _timer?.cancel();
    _timer = null;
    if (!_pending) return;
    _pending = false;
    if (!await upload()) _pending = true;
  }

  /// Uploads this phone's data if the profile is linked to Google Play.
  /// Returns whether it was stored; never throws.
  Future<bool> upload() async {
    final service = _ref.read(dailyServiceProvider);
    try {
      if (!await service.isLinkedToGooglePlay()) return false;
      await service.saveCloud(collect());
      return true;
    } on Object {
      return false;
    }
  }

  /// Right after linking to Google Play: when the account has a cloud save
  /// with other data than this phone, returns it so the player can choose
  /// ([restore] it, or keep this phone's with [upload]). Otherwise this
  /// phone's data becomes the cloud save and it returns `null`.
  ///
  /// Never throws. If the cloud save cannot be read (the connection dropped
  /// right after linking), nothing is uploaded in this session, so a save
  /// from another phone is not overwritten unseen.
  Future<CloudSave?> afterLink() async {
    final CloudSave? cloud;
    try {
      cloud = await _ref.read(dailyServiceProvider).loadCloud();
    } on Object {
      _linked = false;
      return null;
    }
    _linked = true;
    // Ad-free is never lost, whichever progress the player keeps.
    // Not a change to upload: the player has not chosen yet.
    if (cloud?.adFree ?? false) {
      _restoring = true;
      try {
        _ref.read(adsProvider.notifier).setAdFree(true);
      } finally {
        _restoring = false;
      }
    }
    if (cloud == null) {
      await upload();
      return null;
    }
    return cloud.sameDataAs(collect()) ? null : cloud;
  }

  /// Whether this phone has nothing worth keeping over a cloud save (no
  /// level solved or given back by a code yet), so the cloud save can be
  /// taken without asking.
  bool get phoneIsNew {
    final progress = _ref.read(progressProvider);
    return progress.solvedCount == 0 && progress.currentLevel == 1;
  }

  /// Replaces this phone's data with [save]. The unfinished level is
  /// dropped (it may belong to the other progress). Call it away from the
  /// game screen.
  Future<void> restore(CloudSave save) async {
    _timer?.cancel();
    _pending = false;
    _restoring = true;
    try {
      final storage = _ref.read(storageProvider);
      final settings = _ref.read(settingsProvider);
      await Future.wait([
        storage.saveProgress(save.progress),
        storage.saveLevelRecords(save.levelRecords),
        storage.saveWallet(save.wallet),
        storage.saveCosmetics(save.cosmetics),
        storage.saveSettings(
          settings.copyWith(
            tutorialDone: settings.tutorialDone || save.tutorialDone,
          ),
        ),
        storage.clearGame(),
      ]);
      if (save.adFree) _ref.read(adsProvider.notifier).setAdFree(true);
      _ref
        ..invalidate(progressProvider)
        ..invalidate(levelRecordsProvider)
        ..invalidate(walletProvider)
        ..invalidate(cosmeticsProvider)
        ..invalidate(settingsProvider)
        ..invalidate(gameControllerProvider);
      // Rebuild them now, while changes are ignored.
      _ref
        ..read(progressProvider)
        ..read(levelRecordsProvider)
        ..read(walletProvider)
        ..read(cosmeticsProvider)
        ..read(settingsProvider);
    } finally {
      _restoring = false;
    }
  }

  /// The phone was unlinked from Google Play: stop uploading (the cloud
  /// save stays with the Google Play account).
  void forget() {
    _timer?.cancel();
    _pending = false;
    _linked = false;
  }

  void dispose() {
    _timer?.cancel();
    _lifecycle?.dispose();
  }
}
