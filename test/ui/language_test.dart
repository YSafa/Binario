import 'dart:convert';
import 'dart:io';

import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:binario/ui/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

/// The keys of a translation file, without the `@` metadata entries.
Set<String> _arbKeys(String code) {
  final json = jsonDecode(
    File('lib/l10n/app_$code.arb').readAsStringSync(),
  ) as Map<String, Object?>;
  return json.keys.where((k) => !k.startsWith('@')).toSet();
}

void main() {
  group('translations', () {
    test('every language has every text of the Turkish source', () {
      final source = _arbKeys('tr');
      for (final code in languageNames.keys) {
        final keys = _arbKeys(code);
        expect(source.difference(keys), isEmpty, reason: '$code is missing');
        expect(keys.difference(source), isEmpty, reason: '$code has extra');
      }
    });

    test('every listed language has a translation and the other way round', () {
      expect(
        AppLocalizations.supportedLocales.map(codeOfLocale).toSet(),
        languageNames.keys.toSet(),
      );
    });

    test('languages are listed alphabetically by their own names', () {
      final codes = sortedLanguageCodes();
      final names = [for (final c in codes) languageName(c)];
      expect(codes.toSet(), hasLength(codes.length));
      expect(
        languageNames.keys.where(upcomingLanguageNames.containsKey),
        isEmpty,
      );
      expect(names.first, 'Afrikaans');
      // Accented letters sort with their plain letter.
      expect(names.indexOf('Čeština'), names.indexOf('Català') + 1);
      expect(names.indexOf('English'), lessThan(names.indexOf('Español')));
      expect(names.indexOf('Türkçe'), lessThan(names.indexOf('Türkmençe')));
      // Other scripts come after the Latin ones.
      expect(names.indexOf('Русский'), greaterThan(names.indexOf('Yorùbá')));
    });

    test('upper case follows the language', () {
      expect(
        lookupAppLocalizations(const Locale('tr')).upper('ipucu'),
        'İPUCU',
      );
      expect(lookupAppLocalizations(const Locale('en')).upper('hint'), 'HINT');
    });
  });

  group('resolveGameLocale', () {
    test('the picked language wins', () {
      expect(
        resolveGameLocale('en', const [Locale('tr', 'TR')]),
        const Locale('en'),
      );
    });

    test('without a pick, the first translated phone language', () {
      expect(
        resolveGameLocale(null, const [Locale('zz'), Locale('tr', 'TR')]),
        const Locale('tr'),
      );
      expect(
        resolveGameLocale(null, const [Locale('en', 'GB')]),
        const Locale('en'),
      );
    });

    test('an untranslated phone language falls back to English', () {
      expect(resolveGameLocale(null, const [Locale('zz')]), const Locale('en'));
      expect(resolveGameLocale(null, null), const Locale('en'));
      expect(resolveGameLocale('xx', const [Locale('zz')]), const Locale('en'));
    });

    test('Chinese picks simplified or traditional script', () {
      final hant = localeOfCode('zh_Hant');
      final hans = localeOfCode('zh');
      expect(resolveGameLocale(null, const [Locale('zh', 'CN')]), hans);
      expect(resolveGameLocale(null, const [Locale('zh', 'TW')]), hant);
      expect(resolveGameLocale(null, const [Locale('zh', 'HK')]), hant);
      expect(
        resolveGameLocale(null, const [
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
        ]),
        hant,
      );
      expect(resolveGameLocale('zh_Hant', const [Locale('en')]), hant);
      expect(codeOfLocale(hant), 'zh_Hant');
      expect(codeOfLocale(hans), 'zh');
    });

    test('other codes for the same language are understood', () {
      expect(resolveGameLocale(null, const [Locale('no')]), const Locale('nb'));
      expect(resolveGameLocale(null, const [Locale('nn')]), const Locale('nb'));
      expect(
        resolveGameLocale(null, const [Locale('tl')]),
        const Locale('fil'),
      );
    });

    test('every translated language starts the app in its own language', () {
      for (final code in languageNames.keys) {
        expect(
          resolveGameLocale(null, [localeOfCode(code)]),
          localeOfCode(code),
          reason: code,
        );
      }
    });
  });

  test('the language setting is saved and loaded', () {
    const picked = AppSettings(language: 'en');
    expect(AppSettings.fromJson(picked.toJson()).language, 'en');
    expect(AppSettings.fromJson(const AppSettings().toJson()).language, isNull);
    expect(picked.copyWith(darkMode: false).language, 'en');
    expect(picked.withLanguage(null).language, isNull);
  });

  group('in the app', () {
    late MemoryStorage storage;

    Future<void> pumpApp(WidgetTester tester, {String? language}) async {
      storage = MemoryStorage(
        settings: AppSettings(tutorialDone: true, language: language),
      );
      final container = ProviderContainer(
        overrides: [
          storageProvider.overrideWithValue(storage),
          levelGeneratorProvider.overrideWithValue(
            (_) => testLevel(empty: {CellPosition(0, 0)}),
          ),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const BinarioApp(),
        ),
      );
      await tester.pump();
    }

    final en = lookupAppLocalizations(const Locale('en'));
    final tr = lookupAppLocalizations(const Locale('tr'));

    testWidgets('a phone in English shows English', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('en', 'US')];
      await pumpApp(tester);
      expect(find.text(en.upper(en.subtitle)), findsOneWidget);
      expect(find.text(en.upper(en.playLevel(1))), findsOneWidget);
    });

    testWidgets('a phone in an untranslated language shows English', (
      tester,
    ) async {
      tester.platformDispatcher.localesTestValue = const [Locale('zz', 'ZZ')];
      await pumpApp(tester);
      expect(find.text(en.upper(en.subtitle)), findsOneWidget);
    });

    testWidgets('a phone in Turkish shows Turkish', (tester) async {
      await pumpApp(tester);
      expect(find.text(tr.upper(tr.subtitle)), findsOneWidget);
    });

    testWidgets('the language picked in the settings wins and is saved', (
      tester,
    ) async {
      await pumpApp(tester);
      await tester.tap(find.byKey(const ValueKey('home-settings')));
      await tester.pumpAndSettle();
      expect(find.text('Türkçe'), findsOneWidget);

      final order = sortedLanguageCodes();
      var current = 'tr';
      Future<void> pick(String code) async {
        await tester.tap(find.byKey(const ValueKey('language-picker')));
        await tester.pumpAndSettle();
        final down = order.indexOf(code) > order.indexOf(current);
        await tester.scrollUntilVisible(
          find.byKey(ValueKey('language-$code')),
          down ? 100 : -100,
          scrollable: find.descendant(
            of: find.byKey(const ValueKey('language-list')),
            matching: find.byType(Scrollable),
          ),
        );
        await tester.ensureVisible(find.byKey(ValueKey('language-$code')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(ValueKey('language-$code')));
        await tester.pumpAndSettle();
        if (languageNames.containsKey(code)) current = code;
      }

      await pick('en');
      expect(storage.loadSettings().language, 'en');
      expect(find.text(en.upper(en.settings)), findsOneWidget);
      expect(find.text('English'), findsOneWidget);

      // A language that is not translated yet cannot be picked.
      final upcoming = upcomingLanguageNames.keys.firstOrNull;
      if (upcoming != null) {
        await pick(upcoming);
        expect(find.byKey(const ValueKey('language-list')), findsOneWidget);
        expect(find.text(en.languageSoon), findsWidgets);
        await tester.tap(find.text(en.close).last);
        await tester.pumpAndSettle();
        expect(storage.loadSettings().language, 'en');
      }

      await pick('tr');
      expect(storage.loadSettings().language, 'tr');
      expect(find.text(tr.upper(tr.settings)), findsOneWidget);
    });

    testWidgets('the language button lines up with the switches', (
      tester,
    ) async {
      for (final code in ['tr', 'en', 'id', 'ar', 'he']) {
        await pumpApp(tester, language: code);
        await tester.tap(find.byKey(const ValueKey('home-settings')));
        await tester.pumpAndSettle();
        final picker = tester.getRect(
          find.byKey(const ValueKey('language-picker')),
        );
        final toggle = tester.getRect(
          find.byKey(const ValueKey('vibration-switch')),
        );
        // Right-to-left languages mirror the row: both end on the left.
        final rtl = code == 'ar' || code == 'he';
        expect(
          rtl ? picker.left : picker.right,
          rtl ? toggle.left : toggle.right,
          reason: code,
        );
        await tester.tap(
          find
              .byTooltip(lookupAppLocalizations(localeOfCode(code)).close)
              .first,
        );
        await tester.pumpAndSettle();
      }
    });

    testWidgets('a picked language is used at the next start', (tester) async {
      await pumpApp(tester, language: 'en');
      expect(find.text(en.upper(en.subtitle)), findsOneWidget);
    });
  });
}
