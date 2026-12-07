import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../game/cloud_save.dart';
import '../game/cosmetics.dart';
import '../game/purchases.dart';
import '../game/settings.dart';
import 'home_screen.dart';
import 'l10n.dart';
import 'theme/app_theme.dart';
import 'widgets/celestial_background.dart';

/// Root widget of Celestial Grid: theme (dark or light, from the settings),
/// language (picked in the settings, else the phone's), the shared starry
/// background and the main menu. It also starts the cloud save sync and
/// the store.
class BinarioApp extends ConsumerWidget {
  const BinarioApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Starts keeping the cloud save up to date (linked profiles only).
    ref.watch(cloudSyncProvider);
    // Delivers purchases that finished while the app was closed and
    // restores "remove ads" (without rebuilding the app on store changes).
    ref.listen(storeProvider, (_, _) {});
    final dark = ref.watch(settingsProvider.select((s) => s.darkMode));
    final cosmetics = ref.watch(cosmeticsProvider);
    final language = ref.watch(settingsProvider.select((s) => s.language));
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      locale: language == null ? null : localeOfCode(language),
      localizationsDelegates: gameLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, _) =>
          resolveGameLocale(language, locales),
      theme: AppTheme.build(
        dark: dark,
        colorTheme: equippedItem(cosmetics, CosmeticSlot.theme).id,
        starShape: equippedItem(cosmetics, CosmeticSlot.star).index,
        moonShape: equippedItem(cosmetics, CosmeticSlot.moon).index,
        starColor: equippedItem(cosmetics, CosmeticSlot.starColor).id,
        moonColor: equippedItem(cosmetics, CosmeticSlot.moonColor).id,
      ),
      builder: (context, child) {
        // The body font depends on the language (Noto Sans for Cyrillic,
        // Greek, Vietnamese...): set it before the screens build.
        AppTheme.useFontFor(Localizations.localeOf(context).languageCode);
        final theme = Theme.of(context);
        return Theme(
          data: theme.copyWith(
            textTheme: theme.textTheme.apply(
              fontFamily: AppTheme.body,
              fontFamilyFallback: const [AppTheme.outfit, AppTheme.noto],
            ),
          ),
          child: CelestialBackground(child: child ?? const SizedBox()),
        );
      },
      home: const HomeScreen(),
    );
  }
}

/// A page change: the theme's [CalmPageTransitionsBuilder] (the old page
/// fades out, then the new one fades in).
Route<T> fadeRoute<T>(Widget page) =>
    MaterialPageRoute<T>(builder: (_) => page);
