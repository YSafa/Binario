# Changelog

Player-facing changes of Celestial Grid, newest first. Versions follow
`MAJOR.MINOR.PATCH`: a new **patch** for builds that only fix bugs, a new
**minor** for builds that add or change features. The build number after
`+` in `pubspec.yaml` goes up by one for every APK/AAB that leaves the
computer. Work that is not in a shared build yet goes under *Unreleased*.

## 2.1.1 — 2026-12-26

### Added
- Redeem codes can give lost levels back: a player who lost their progress
  (for example on a phone without Google Play) goes on from where they were.

### Changed
- The daily button shows the sun or the moon by the phone's own clock
  instead of UTC.

### Fixed
- The window that explains challenge levels filled the whole screen; it is
  now as small as its text.

## 2.1.0 — 2026-12-19

### Added
- Level leaderboard: a "Levels" tab next to today and yesterday lists the
  players with the highest solved level (top 25). It needs a profile name.
- Real ads (AdMob) instead of test ads.

### Changed
- The daily leaderboard shows the top 100, with a "No helpers" badge for
  solves without a hint or an undo.
- Challenge levels no longer push the board down: the first one explains
  itself once, later ones show an icon by the level number (tap it to read
  what a challenge is).

### Fixed
- Tapping the daily button right after opening the game (before it heard
  from the server) showed the rules even when today was already solved.
- Today's daily could be played again by switching to another profile
  (linking to Google Play, unlinking or deleting the account); now one
  phone plays a day's daily once.

## 2.0.0 — 2026-12-08

Celestial Grid 2.0: everything from the 1.10–1.13 test builds, now for
everyone.

### Added
- Daily puzzle with a leaderboard, streak, freezes and prizes.
- Profile name with an optional Google Play link, cloud save and account
  deletion.
- Star dust packs and "Remove ads" through Google Play; redeem codes.
- Daily puzzle reminder.
- Settings: unlink Google Play.

### Changed
- All new texts are translated into every language.

## 1.13.0 — 2026-12-08

Test build.

### Added
- Daily puzzle reminder: one day after you solve the daily puzzle, a
  notification says the next one is ready (with your streak). At night it
  waits until 9:00. Asked after your first daily; on/off in Settings.

### Changed
- The shop's tabs keep their size and scroll sideways instead of shrinking.
- Ads are requested only when they are about to be shown (a full-screen ad
  when its win screen opens, a rewarded ad when you tap "watch"), never in
  advance; none at all for ad-free players.

## 1.12.0 — 2026-12-07

Test build (Google Play testing).

### Added
- Shop → "Toz": star dust packs (500, 1,500, 4,000 and 10,000) and
  "Reklamları kaldır", bought through Google Play. Removing ads stays with
  the Google account, also on a new phone.

## 1.11.0 — 2026-12-07

Test build (phone only).

### Added
- Cloud save: with Google Play linked, levels, star dust, helper tokens,
  shop items and ad-free play move to a new phone. When the account
  already has other progress, you choose which one to keep.
- Redeem codes: Shop → "Kod kullan" gives star dust, helper tokens, shop
  items or ad-free play. Each code works once per account.
- Ad-free play: no full-screen ads; the shop shows it.

## 1.10.0 — 2026-12-07

Internal test build (Google Play internal testing only).

### Added
- Daily puzzle: one new puzzle for everyone each day (00:00 UTC), one try,
  1 hint and 10 undos, and a leaderboard for today and yesterday.
- Daily streak with freezes, a weekly bonus and prizes for yesterday's top 3.
- Profile name, an optional Google Play link and account deletion.
- The daily button shows a sun by day and a moon by night.

## 1.9.0 — 2026-12-05

### Added
- The game speaks 84 languages: Turkish, English, German, Spanish, French,
  Italian, Portuguese, Russian, Ukrainian, Greek, Vietnamese, Japanese,
  Chinese (simplified and traditional), Korean, Thai, Hindi, Bengali, Tamil
  and other South Asian languages, Arabic, Persian, Hebrew, Urdu, Pashto,
  Indonesian, Swahili and many more: every screen,
  hint, tutorial lesson and shop item name. It starts in the phone's
  language (English when the phone's language has no translation yet;
  Chinese in Taiwan, Hong Kong and Macau starts in traditional script), and
  Settings → language lists every language by its own name.
- Cyrillic, Greek, Vietnamese and some African languages use the Noto Sans
  font, so every letter matches; Asian, Indian, Arabic and Hebrew scripts
  use the phone's own fonts.
- In Arabic, Persian, Hebrew, Urdu and Pashto the screens read from right to
  left; the board itself stays the same.
- The main menu's buttons keep the same 2 + 2 + 1 layout in every language.

### Fixed
- A row-analysis hint about a column no longer says "satırdaki" (row).

## 1.8.0 — 2026-12-05

### Changed
- New players start with 150 star dust (5000 while testing, 50 before).
- "Hatasız" cannot check the same board twice: pressed again before a new
  move it says so and costs nothing.

### Added
- Helpers ("Yardımcılar"): hint, undo and "Hatasız" tokens can be bought
  in a new shop tab at the price of one use (5 / 1 / 5 dust), with a
  `[ − ] [ 1 ] [ + ] [ Tümü ]` amount picker and a confirmation. Hatasız
  tokens are new; a token is used before dust.
- The inventory shows the helper tokens owned.
- Six new background themes: Kuzey ışıkları, Çöl, Buzul, Galaksi, Resif,
  Gece yarısı.
- The tutorial teaches one helper per lesson (İpucu, Geri al, Hatasız, each
  pressed by the player), and ends with a window explaining the free
  helpers per level, the rewards every tenth level and the prices. The
  rules window ("Nasıl oynanır?") has the same section.
- Vibration when a mistake is shown and when a level is solved (never on
  ordinary taps), with a "Titreşim" switch in the settings.
- Store assets: a 1024 x 500 feature graphic (`store/feature-graphic.png`,
  drawn by `tool/feature_graphic_test.dart`), and the screenshots are now
  1080 x 2160, which Play accepts (at most 2:1).

## 1.7.4 — 2026-12-04

### Fixed
- Page changes no longer show the old page's text through the new one
  (e.g. the menu title over the shop): the old page now fades out first,
  then the new one fades in.

## 1.7.3 — 2026-12-04

### Fixed
- Sound effects no longer stop music from another app (Spotify, YouTube…):
  they now mix with it instead of taking the audio focus.

## 1.7.2 — 2026-12-04

### Fixed
- The Android app closed at once on start since 1.7.0: the release build's
  shrinker removed a class the ads SDK creates when the app starts
  (WorkManager's database). It is now kept (`android/app/proguard-rules.pro`).

### Changed
- While testing, new players start with 5000 star dust instead of 50 (to be
  set back before the store release). Existing saves keep their balance.

## 1.7.1 — 2026-12-04

### Fixed
- Smoother play on weak phones: the win screen's star turns once instead
  of spinning forever, and the hint and broken-mark pulses stop after a few
  beats, so the screen no longer redraws 60 times a second while you
  think. Stars and moons are drawn once and reused as images, and each
  cell redraws on its own.
- The level title in the game header shrinks on very narrow phones instead
  of overflowing.

## 1.7.0 — 2026-12-03

### Added
- Ads (Android, Google AdMob test ads for now), kept calm:
  - "2x yıldız tozu · Reklam izle" on the win screen now works: watching
    the ad to the end doubles the dust of that solve.
  - Short of dust, the message offers "Reklam izle +10" (5 times a day).
  - A full-screen ad every third solved level from level 11 on, only when
    leaving the win screen, never during a level and not right after a
    chosen ad.
  - Google's consent form for players in the EEA / UK, and "Gizlilik
    seçenekleri" in the settings to change the choice.
  - Windows has no ads and shows no ad buttons.

### Changed
- Levels are about 10 % easier: more given symbols (at least 11 on levels
  11-15, 9 up to level 50, 8 after), whole-line analysis only from level
  51 and at most in half of the normal levels, and challenges pick the
  hardest of three puzzles instead of four. All levels from 11 on change;
  an unfinished one starts over.
- Privacy policy and store text describe the ads.

## 1.6.0 — 2026-12-03

### Added
- A short loading screen (a star and a moon circling with the level number)
  before every level, while the level is built in the background.
- 32 star shapes and 32 moon shapes from the new design, with Turkish
  names, 150 star dust each (Güneş and Hilal are free and in use by
  default).
- 37 colours for the symbols, 75 each. A bought colour can go on the stars
  or on the moons, but never on both at once, so they stay easy to tell
  apart; yellow stars and purple moons stay the default.
- Inventory ("Envanter") as its own button on the main menu: switch
  backgrounds, shapes and colours you own, with a "Renk: Yıldızlar / Aylar"
  switch to recolour stars and moons separately.

### Changed
- Opening a level, the next level and the menu no longer stutter: levels
  are generated off the UI thread and page changes are a plain fade.
- Shop themes now change only the background and the title, no longer the
  symbol colours. The shop has Temalar / Yıldızlar / Aylar / Renkler tabs.

### Removed
- The earlier star and moon styles (Parıltı, Kristal, Neon, İnce hilal,
  Dolunay, Neon ay), replaced by the new shapes.
- The left / right click help under the board on wide desktop windows, and
  the right-click note in the rules. Right click still cycles backwards.

## 1.5.0 — 2026-12-03

### Added
- Shop ("Mağaza") on the main menu, paid with star dust:
  - Colour themes (100): Gün batımı, Okyanus, Orman, Lavanta. A theme
    changes the background, the title and the star / moon colours, in both
    dark and light mode. Gece is the free default.
  - Star styles (150): Parıltı (four points), Kristal, Neon.
  - Moon styles (150): İnce hilal, Dolunay, Neon.
  Stars and moons are separate items, so any star can be played with any
  moon.
- Tapping an item previews it on a small board before buying; a bought item
  is put in use at once.
- Inventory tab: switch between owned items with one tap. The settings
  window shows the theme and styles in use.

## 1.4.0 — 2026-12-03

### Added
- Star dust ("yıldız tozu"), the in-game currency, shown on the main menu
  and in the game. Every player gets 50 to start. Solving a level for the
  first time earns 10, plus 5 without hints; challenge levels earn double.
  Replays earn nothing.
- Every 10th level (first solve) also gives 1 hint token and 2 undo tokens.
- Prices, shown as small tags on the buttons: 10 free undos per level, then
  an undo token or 1 dust; 1 free hint per level, then a hint token or
  5 dust; "Hatasız" 5 dust per press. Restart stays free. The hint and
  undo buttons show the free uses left ("10 ÜCRETSİZ") or tokens left.
- Win screen: a "2x yıldız tozu · Reklam izle" button under "next level"
  (ads are not in the game yet; it only says they are coming).

### Changed
- Bigger hint and undo buttons; "Hatasız" and restart moved to a second
  row below them. The win screen buttons are stacked, one per row.
- "Hatasız" is now available whenever there is a move to take back, not
  only when the board has a mistake, so it no longer tells you for free
  whether you are right. Pressed on a correct board it says so and still
  costs 5 dust.

## 1.3.0 — 2026-12-03

### Added
- Level list ("Bölümler") on the main menu: every unlocked level as a tile
  (solved ✓, challenges ✦, the current one outlined, the next few faded),
  opened at the current level. Tapping a level shows its records and lets
  you play it again; replaying never moves your progress back. If another
  level is unfinished, the game asks before dropping it.
- Records per level: best time, fewest moves and whether it was solved
  without hints. The win screen's "REKOR" tag now means you beat your
  earlier solve of the same level.
- "Hatasız" button: goes back to the last board whose symbols are all
  correct, undoing the moves since then. Only active while there is a
  wrong symbol on the board.

### Changed
- The tutorial now comes once before the next level for every player who
  has not finished or skipped it, not only for brand-new players.

## 1.2.0 — 2026-12-03

### Added
- Interactive tutorial for new players: five short lessons, skippable, and
  reopenable from "Nasıl oynanır?".
- The statistics show the level of the best time, e.g. `01:48 (B12)`.

### Changed
- A calmer difficulty curve: levels 1-10 start with many symbols already
  placed (and keep their `=` / `×` marks), levels 11-15 stay fuller too, and
  whole-line analysis only appears from level 41, slowly becoming more
  common (10 % → 70 %).
- "Hard levels" are now **challenges** ("Meydan okuma ✦"): levels 25, 35,
  45, then every 5th level up to 100, every 4th up to 200 and every 3rd
  after. All levels change with this version; an unfinished level starts
  over.

### Fixed
- The play button and the time / moves pills no longer overflow on very
  narrow phones.

## 1.1.0 — 2026-12-02

### Added
- Time record: beating your fastest solve marks the time with a "REKOR" tag
  on the win screen (the moves record is shown the same way).
- The app version is shown in the settings window.

### Changed
- Win screen: bigger text; "Next level" and "Main menu" sit under the board.
- Difficulty curve: from level 21 the hardest technique (whole-line
  analysis) becomes gradually more common instead of appearing in almost
  every level, and hard levels are chosen to be clearly harder. Levels 10,
  15, 20 and from 21 on are new puzzles; an unfinished one of those starts
  over.
- Starting the next level scrolls the screen back to the top.

### Fixed
- Button labels ("Geri al", "Baştan") were cut off on narrow phones.

## 1.0.0 — 2026-12-02

First test build, shared with friends as `CelestialGrid-1.0.0.apk`.

- Endless levels generated from the level number, always solvable by logic.
- Explained hints (mistakes first), live rule checking with a one-second
  delay, undo, restart, timer, move counter (taps on one cell count once),
  fewest-moves record, statistics window.
- Celestial Grid look from the Figma design: dark and light themes, glass
  cards, animated stars and moons, sound effects, app icon.
- Local saves: progress, statistics, settings and the unfinished level.
