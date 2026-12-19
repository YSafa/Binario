import 'package:binario/core/daily.dart';
import 'package:binario/core/daily_puzzles.dart';
import 'package:binario/core/model.dart';
import 'package:binario/game/daily_controller.dart';
import 'package:binario/game/daily_service.dart';
import 'package:binario/game/economy.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/progress.dart';
import 'package:binario/game/reminders.dart';
import 'package:binario/game/settings.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:binario/ui/daily_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

void main() {
  late DateTime now;
  late FakeDailyService service;

  Future<ProviderContainer> pumpApp(
    WidgetTester tester, {
    Progress progress = const Progress(),
    ReminderService? reminders,
    AppSettings settings = const AppSettings(tutorialDone: true),
  }) async {
    // A tall phone, so the game screen's buttons and win box are on screen.
    tester.view.physicalSize = const Size(1000, 3000);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => now),
        storageProvider.overrideWithValue(
          MemoryStorage(progress: progress, settings: settings),
        ),
        dailyServiceProvider.overrideWithValue(service),
        if (reminders != null)
          reminderServiceProvider.overrideWithValue(reminders),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const BinarioApp(),
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  setUp(() {
    now = DateTime.utc(2026, 12, 6, 9);
    service = FakeDailyService(clock: () => now);
  });

  /// Fills the daily board with its solution.
  void solveDaily(ProviderContainer container) {
    final controller = container.read(dailyGameControllerProvider.notifier);
    final game = container.read(dailyGameControllerProvider)!;
    for (final p in game.board.positions) {
      if (game.board[p] != CellSymbol.empty) continue;
      controller.tapCell(p);
      if (game.generated.solution[p] == CellSymbol.moon) controller.tapCell(p);
    }
  }

  Finder daily() => find.byKey(const ValueKey('daily-button'));

  testWidgets('the menu shows the daily button with the difficulty', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(daily(), findsOneWidget);
    expect(find.textContaining('GÜNLÜK BULMACA · '), findsOneWidget);
  });

  test('a sun by day and a moon by night, in UTC', () {
    expect(
      dailyTimeIcon(DateTime.utc(2026, 12, 6, 6)),
      Icons.wb_sunny_outlined,
    );
    expect(
      dailyTimeIcon(DateTime.utc(2026, 12, 6, 17, 59)),
      Icons.wb_sunny_outlined,
    );
    expect(
      dailyTimeIcon(DateTime.utc(2026, 12, 6, 18)),
      Icons.nightlight_outlined,
    );
    expect(
      dailyTimeIcon(DateTime.utc(2026, 12, 6, 5, 59)),
      Icons.nightlight_outlined,
    );
    // 22:00 in Turkey (UTC+3) is 19:00 UTC: night.
    expect(
      dailyTimeIcon(DateTime.parse('2026-12-06T22:00:00+03:00')),
      Icons.nightlight_outlined,
    );
  });

  testWidgets('the daily button shows the moon at night', (tester) async {
    now = DateTime.utc(2026, 12, 6, 21);
    await pumpApp(tester);
    expect(
      find.descendant(
        of: daily(),
        matching: find.byIcon(Icons.nightlight_outlined),
      ),
      findsOneWidget,
    );
  });

  testWidgets('first daily: name, rules, then the daily game', (tester) async {
    await pumpApp(tester);
    await tester.tap(daily());
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('profile-name-dialog')), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('profile-name-field')),
      'a!',
    );
    await tester.tap(find.byKey(const ValueKey('profile-name-save')));
    await tester.pumpAndSettle();
    expect(find.text('Bu ad kurallara uymuyor.'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('profile-name-field')),
      'Yıldız Avcısı',
    );
    await tester.tap(find.byKey(const ValueKey('profile-name-save')));
    await tester.pumpAndSettle();
    expect(await service.profileName(), 'Yıldız Avcısı');
    expect(find.byKey(const ValueKey('daily-start-dialog')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('daily-start')));
    await tester.pumpAndSettle();
    expect(find.text('GÜNLÜK'), findsOneWidget);
    expect(find.byKey(const ValueKey('daily-difficulty')), findsOneWidget);
    expect(find.byKey(const ValueKey('rewind-button')), findsNothing);
    expect(find.text('1 ÜCRETSİZ'), findsOneWidget);
    expect(find.text('10 ÜCRETSİZ'), findsOneWidget);

    // Back in the menu the button continues the daily.
    await tester.tap(find.byKey(const ValueKey('game-back')));
    await tester.pumpAndSettle();
    expect(find.text('GÜNLÜĞE DEVAM ET'), findsOneWidget);
  });

  testWidgets('without internet a dialog explains it', (tester) async {
    service.offline = true;
    await pumpApp(tester);
    expect(find.text('GÜNLÜK BULMACA'), findsOneWidget);
    await tester.tap(daily());
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('daily-problem-offline')), findsOneWidget);
    expect(find.text('İnternet yok'), findsOneWidget);
  });

  testWidgets('cancelling the rules does not start the clock', (tester) async {
    await service.setProfileName('Tester');
    final container = await pumpApp(tester);
    await tester.tap(daily());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Vazgeç'));
    await tester.pumpAndSettle();
    expect(container.read(dailyGameControllerProvider), isNull);
    expect(container.read(dailyProvider).data.game, isNull);
  });

  testWidgets('the streak pill explains the streak and freezes', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('streak-count'))).data,
      '0',
    );
    await tester.tap(find.byKey(const ValueKey('streak-counter')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('streak-dialog')), findsOneWidget);
    expect(find.text('Dondurma: 1 / 2'), findsOneWidget);
    expect(
      find.text('14 günlük bulmaca daha çözünce 1 dondurma kazanırsın.'),
      findsOneWidget,
    );
  });

  testWidgets('the trophy opens the leaderboard', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('home-leaderboard')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('leaderboard-note')), findsOneWidget);
  });

  testWidgets('yesterday\'s first place is announced and paid', (tester) async {
    await service.setProfileName('Tester');
    final yesterday = DailyDay(2026, 12, 5);
    now = DateTime.utc(2026, 12, 5, 12);
    await service.start(yesterday);
    await service.submit(
      yesterday,
      board: generateDaily(yesterday, service.secret).solution,
      seconds: 0,
      moves: 20,
      helpers: 0,
    );
    now = DateTime.utc(2026, 12, 6, 9);

    final container = await pumpApp(tester);
    expect(find.byKey(const ValueKey('prize-dialog')), findsOneWidget);
    expect(
      find.text('Dünkü günlük bulmacada 1. oldun! +75 yıldız tozu'),
      findsOneWidget,
    );
    expect(container.read(walletProvider).dust, Wallet.initial.dust + 75);
  });

  testWidgets('a freeze is bought in the shop after confirming', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('shop-button')));
    await tester.pumpAndSettle();
    await tapShopTab(tester, 'helpers');
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('freeze-buy')),
      100,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('helper-list')),
        matching: find.byType(Scrollable),
      ),
    );
    expect(find.text('1 / 2'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('freeze-buy')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('freeze-confirm-yes')));
    await tester.pumpAndSettle();
    expect(find.text('2 / 2'), findsOneWidget);
    expect(
      container.read(walletProvider).dust,
      Wallet.initial.dust - Economy.freezePrice,
    );
    // At the most freezes the dialog still opens but says why and cannot
    // buy.
    await tester.tap(find.byKey(const ValueKey('freeze-buy')));
    await tester.pumpAndSettle();
    expect(find.text('En fazla 2 dondurma tutabilirsin.'), findsOneWidget);
    final yes = tester.widget<TextButton>(
      find.byKey(const ValueKey('freeze-confirm-yes')),
    );
    expect(yes.onPressed, isNull);
  });

  testWidgets('without enough dust the freeze dialog cannot buy', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    container.read(walletProvider.notifier).pay(const Cost.dust(100));
    await tester.tap(find.byKey(const ValueKey('shop-button')));
    await tester.pumpAndSettle();
    await tapShopTab(tester, 'helpers');
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('freeze-buy')),
      100,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('helper-list')),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('freeze-buy')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('freeze-why')), findsOneWidget);
    final yes = tester.widget<TextButton>(
      find.byKey(const ValueKey('freeze-confirm-yes')),
    );
    expect(yes.onPressed, isNull);
  });

  testWidgets('the daily game shows no star dust', (tester) async {
    await service.setProfileName('Tester');
    await pumpApp(tester);
    await tester.tap(daily());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('daily-start')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('dust-counter')), findsNothing);
  });

  testWidgets('the settings link the profile to Google Play', (tester) async {
    await service.setProfileName('Tester');
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('home-settings')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('google-play-linked')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('google-play-link')));
    await tester.pumpAndSettle();
    expect(service.linked, isTrue);
    expect(find.byKey(const ValueKey('google-play-linked')), findsOneWidget);
    expect(find.textContaining('Google Play\'e bağlandı'), findsOneWidget);
  });

  group('cloud save after linking', () {
    final cloud = CloudSave(
      progress: const Progress(currentLevel: 120, solvedCount: 130),
      levelRecords: const {},
      wallet: const Wallet(dust: 900),
      cosmetics: const Cosmetics(),
      tutorialDone: true,
    );

    Future<ProviderContainer> link(
      WidgetTester tester, {
      Progress progress = const Progress(currentLevel: 7, solvedCount: 6),
    }) async {
      await service.setProfileName('Tester');
      service.linkSwitchesTo = (name: 'Tester', streak: DailyStreak.initial);
      service.linkSwitchCloud = cloud;
      final container = await pumpApp(tester, progress: progress);
      await tester.tap(find.byKey(const ValueKey('home-settings')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('google-play-link')));
      await tester.pumpAndSettle();
      return container;
    }

    testWidgets('the player picks the cloud save', (tester) async {
      final container = await link(tester);
      expect(find.byKey(const ValueKey('cloud-save-dialog')), findsOneWidget);
      expect(find.text('Bulutta: Bölüm 120 · 900 yıldız tozu'), findsOneWidget);
      expect(
        find.text('Bu telefonda: Bölüm 7 · 150 yıldız tozu'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('cloud-save-cloud')));
      await tester.pumpAndSettle();
      expect(container.read(progressProvider).currentLevel, 120);
      expect(container.read(walletProvider).dust, 900);
      expect(find.text('Bulut kaydı yüklendi: Bölüm 120.'), findsOneWidget);
      expect(find.byKey(const ValueKey('cloud-save-dialog')), findsNothing);
    });

    testWidgets("the player keeps this phone's progress", (tester) async {
      final container = await link(tester);
      await tester.tap(find.byKey(const ValueKey('cloud-save-phone')));
      await tester.pumpAndSettle();
      expect(container.read(progressProvider).currentLevel, 7);
      expect(service.cloud!.level, 7, reason: "the phone's data is uploaded");
    });

    testWidgets('a new phone takes the cloud save without asking', (
      tester,
    ) async {
      final container = await link(tester, progress: const Progress());
      expect(find.byKey(const ValueKey('cloud-save-dialog')), findsNothing);
      expect(container.read(progressProvider).currentLevel, 120);
    });
  });

  testWidgets('tapping Linked offers to unlink, after confirming', (
    tester,
  ) async {
    await service.setProfileName('Tester');
    service.linked = true;
    final container = await pumpApp(
      tester,
      progress: const Progress(currentLevel: 9, solvedCount: 8),
    );
    await tester.tap(find.byKey(const ValueKey('home-settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('google-play-linked-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('unlink-dialog')), findsOneWidget);
    await tester.tap(find.text('Vazgeç'));
    await tester.pumpAndSettle();
    expect(service.linked, isTrue, reason: 'cancelled');

    await tester.tap(find.byKey(const ValueKey('google-play-linked-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('unlink-yes')));
    await tester.pumpAndSettle();
    expect(service.linked, isFalse);
    expect(find.text('Google Play bağlantısı kesildi.'), findsOneWidget);
    expect(find.byKey(const ValueKey('google-play-link')), findsOneWidget);
    expect(
      container.read(progressProvider).currentLevel,
      9,
      reason: 'progress stays on the phone',
    );
  });

  testWidgets('a failed link is explained', (tester) async {
    service.linkFails = true;
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('home-settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('google-play-link')));
    await tester.pumpAndSettle();
    expect(
      find.text('Google Play\'e bağlanılamadı. Tekrar dene.'),
      findsOneWidget,
    );
  });

  testWidgets('the account is deleted only after confirming', (tester) async {
    await service.setProfileName('Tester');
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('home-settings')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('delete-account')));
    await tester.tap(find.byKey(const ValueKey('delete-account')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('delete-account-confirm')),
      findsOneWidget,
    );
    await tester.tap(find.text('Vazgeç'));
    await tester.pumpAndSettle();
    expect(await service.profileName(), 'Tester');

    await tester.tap(find.byKey(const ValueKey('delete-account')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('delete-account-yes')));
    await tester.pumpAndSettle();
    expect(await service.profileName(), isNull);
    expect(find.text('Hesabın silindi.'), findsOneWidget);
  });

  testWidgets('the profile name can be changed in the settings', (
    tester,
  ) async {
    await service.setProfileName('Eski Ad');
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('home-settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('profile-name-change')));
    await tester.pumpAndSettle();
    expect(find.text('Eski Ad'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('profile-name-field')),
      'Yeni Ad',
    );
    await tester.tap(find.byKey(const ValueKey('profile-name-save')));
    await tester.pumpAndSettle();
    expect(await service.profileName(), 'Yeni Ad');
  });

  group('daily reminder', () {
    /// Starts today's daily and solves it at [now].
    Future<ProviderContainer> winDaily(
      WidgetTester tester,
      FakeReminderService reminders, {
      AppSettings settings = const AppSettings(tutorialDone: true),
    }) async {
      await service.setProfileName('Tester');
      final container = await pumpApp(
        tester,
        reminders: reminders,
        settings: settings,
      );
      await tester.tap(daily());
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('daily-start')));
      await tester.pumpAndSettle();
      solveDaily(container);
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      return container;
    }

    testWidgets('the first win asks, then sets it one day later', (
      tester,
    ) async {
      final reminders = FakeReminderService();
      final container = await winDaily(tester, reminders);
      expect(find.byKey(const ValueKey('reminder-ask')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('reminder-yes')));
      await tester.pumpAndSettle();
      expect(reminders.permissionRequests, 1);
      expect(container.read(settingsProvider).dailyReminder, isTrue);
      // Solved at 09:00 UTC; the reminder is 24 hours later, local time.
      expect(
        reminders.scheduled!.at,
        now.toLocal().add(const Duration(days: 1)),
      );
      expect(reminders.scheduled!.title, 'Yeni günlük bulmaca hazır');
    });

    testWidgets('"not now" turns it off and sets nothing', (tester) async {
      final reminders = FakeReminderService();
      final container = await winDaily(tester, reminders);
      await tester.tap(find.byKey(const ValueKey('reminder-no')));
      await tester.pumpAndSettle();
      expect(reminders.permissionRequests, 0);
      expect(reminders.scheduled, isNull);
      expect(container.read(settingsProvider).dailyReminder, isFalse);
    });

    testWidgets('once allowed, later wins set it without asking', (
      tester,
    ) async {
      final reminders = FakeReminderService();
      await winDaily(
        tester,
        reminders,
        settings: const AppSettings(tutorialDone: true, dailyReminder: true),
      );
      expect(find.byKey(const ValueKey('reminder-ask')), findsNothing);
      expect(reminders.scheduled, isNotNull);
    });

    testWidgets('the settings switch turns it on and off', (tester) async {
      final reminders = FakeReminderService(allowed: false);
      final container = await pumpApp(tester, reminders: reminders);
      await tester.tap(find.byKey(const ValueKey('home-settings')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('reminder-switch')));
      await tester.pumpAndSettle();
      expect(
        container.read(settingsProvider).dailyReminder,
        isFalse,
        reason: 'the phone refused the permission',
      );
      expect(find.textContaining('Bildirim izni kapalı'), findsOneWidget);

      reminders.allowed = true;
      await tester.tap(find.byKey(const ValueKey('reminder-switch')));
      await tester.pumpAndSettle();
      expect(container.read(settingsProvider).dailyReminder, isTrue);
      reminders.scheduled = (at: now, title: 't', body: 'b');
      await tester.tap(find.byKey(const ValueKey('reminder-switch')));
      await tester.pumpAndSettle();
      expect(container.read(settingsProvider).dailyReminder, isFalse);
      expect(reminders.scheduled, isNull, reason: 'cancelled');
    });

    testWidgets('no switch where reminders do not work', (tester) async {
      await pumpApp(tester);
      await tester.tap(find.byKey(const ValueKey('home-settings')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('reminder-switch')), findsNothing);
    });
  });

  testWidgets('tapping daily before the menu heard from the server', (
    tester,
  ) async {
    // Today is already solved, but the menu's first look-up failed (slow or
    // no internet when it opened): the button must not show the rules.
    await service.setProfileName('Tester');
    final day = DailyDay.of(now);
    await service.start(day);
    final solution = generateDaily(day, service.secret).solution;
    now = now.add(const Duration(minutes: 1));
    await service.submit(
      day,
      board: solution,
      seconds: 40,
      moves: 30,
      helpers: 0,
    );
    service.offline = true;
    await pumpApp(tester);
    expect(find.text('GÜNLÜK BULMACA'), findsOneWidget);
    service.offline = false;
    await tester.tap(daily());
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('daily-start-dialog')), findsNothing);
    expect(find.byKey(const ValueKey('leaderboard-note')), findsOneWidget);
    expect(find.byKey(const ValueKey('leaderboard-me')), findsOneWidget);
    // Solved without a hint or an undo.
    expect(find.text('Yardımcısız'), findsWidgets);
  });

  testWidgets('a profile switched to after playing cannot play today', (
    tester,
  ) async {
    await service.setProfileName('Tester');
    final container = await pumpApp(tester);
    await tester.tap(daily());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('daily-start')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('game-back')));
    await tester.pumpAndSettle();
    service.linkSwitchesTo = (name: 'Eski', streak: DailyStreak.initial);
    await container.read(dailyProvider.notifier).linkGooglePlay();
    await tester.pumpAndSettle();
    await tester.tap(daily());
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('daily-problem-playedOnDevice')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('daily-start-dialog')), findsNothing);
  });

  testWidgets('a daily win shows the place, the top and the leaderboard', (
    tester,
  ) async {
    await service.setProfileName('Tester');
    final container = await pumpApp(tester);
    await tester.tap(daily());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('daily-start')));
    await tester.pumpAndSettle();

    now = now.add(const Duration(seconds: 30));
    solveDaily(container);
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const ValueKey('win-panel')), findsOneWidget);
    expect(find.byKey(const ValueKey('daily-rank')), findsOneWidget);
    expect(find.text('BUGÜNÜN SIRALAMASI · #1'), findsOneWidget);
    expect(find.byKey(const ValueKey('watch-ad')), findsNothing);
    await tester.pump();
    expect(find.byKey(const ValueKey('leaderboard-me')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('next-level')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('leaderboard-note')), findsOneWidget);
    expect(find.text("Gün 00:00 UTC'de değişir"), findsOneWidget);
    expect(find.byKey(const ValueKey('leaderboard-me')), findsOneWidget);
    expect(find.byKey(const ValueKey('leaderboard-5')), findsOneWidget);

    await tester.tap(find.text('Dün'));
    await tester.pumpAndSettle();
    expect(find.text('Bu günün bulmacasını çözmedin.'), findsOneWidget);

    // The menu now shows today's place and when the next puzzle comes.
    await tester.tap(find.byKey(const ValueKey('leaderboard-back')));
    await tester.pumpAndSettle();
    expect(find.text('BUGÜNÜN SIRALAMASI · #1'), findsOneWidget);
    expect(find.text('Yeni bulmaca: 14 sa 59 dk'), findsOneWidget);
  });
}
