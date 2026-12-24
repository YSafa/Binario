# Celestial Grid

An endless, mobile-first logic puzzle built with Flutter. Fill a 6×6 grid
with stars and moons — the classic binary puzzle (Takuzu / Binairo) with = and
× clues between cells — and never guess: every
level is generated so that pure logic solves it, and the hint button explains
*why* the next cell must be what it is.

<p align="center">
  <a href="https://play.google.com/store/apps/details?id=com.ysafa.binario">
    <img src="https://play.google.com/intl/en_us/badges/static/images/badges/en_badge_web_generic.png" width="220" alt="Get it on Google Play">
  </a>
</p>
<p align="center">Free on Google Play for Android.</p>

<p align="center">
  <img src="docs/screenshots/en/home_dark.png" width="180" alt="Main menu">
  <img src="docs/screenshots/en/game_dark.png" width="180" alt="Playing with a hint">
  <img src="docs/screenshots/en/daily_win.png" width="180" alt="Daily puzzle solved">
  <img src="docs/screenshots/en/leaderboard.png" width="180" alt="Daily leaderboard">
</p>
<p align="center">
  <img src="docs/screenshots/en/shop.png" width="180" alt="Shop">
  <img src="docs/screenshots/en/win_dark.png" width="180" alt="Win screen">
  <img src="docs/screenshots/en/game_light.png" width="180" alt="Light theme">
</p>

## Rules

- Every cell holds a star or a moon.
- No more than two equal symbols next to each other in a row or column.
- Each row and column holds three stars and three moons.
- Cells joined by `=` are equal; cells joined by `×` are different.

## Features

- **Endless levels** — level *N* is always the same puzzle (seeded
  generation), with a gentle difficulty curve and challenge levels that
  become more frequent the further you get.
- **Interactive tutorial** — five short lessons on a real board before the
  first level.
- **No guessing** — the generator only accepts puzzles its human-style
  solver can finish without trial and error.
- **Explained hints** — mistakes first (a broken rule, then a wrong cell),
  otherwise the easiest logical step with the cells it relies on highlighted.
- **Live rule checking** — broken rules appear a moment after a move, and
  `=` / `×` badges turn green when satisfied.
- **Level list** — every unlocked level in a grid with its own records
  (best time, fewest moves, solved without hints); any level can be replayed.
- Undo, "back to the last correct board", restart, timer, move counter (taps
  on one cell count as one move), statistics.
- **Star dust** — an in-game currency earned by solving new levels; undo
  and hints have a free allowance per level, then cost dust or reward
  tokens.
- **Shop** — backgrounds, 32 star and 32 moon shapes and 37 symbol colours
  bought with dust and previewed on a small board; an inventory switches
  them, colouring stars and moons separately.
- **Daily puzzle** (2.0, Android) — the same puzzle for everyone each UTC
  day (easy, medium or hard), one attempt, only the day's free hint and
  undos. A leaderboard ranks by time, then moves, then helpers; the top
  three of each day win star dust.
- **Streak** — solve the daily every day to grow it; freezes (earned or
  bought) save a missed day, and every completed week pays a bonus.
- **Profile** — a profile name for the leaderboard, optionally linked to
  Google Play so it moves to a new phone; the account can be deleted in
  the settings.
- **Cloud save** — with Google Play linked, progress, dust, shop items and
  ad-free play move to a new phone; when two saves differ, the player
  chooses which one to keep.
- **Daily reminder** — an optional local notification one day after
  solving the daily puzzle (moved to the morning if it falls at night).
- **In-app purchases** (Google Play Billing) — star dust packs and "Remove
  ads"; purchases are delivered before they are consumed, and redeem codes
  give dust, items or ad-free play once per account.
- **Calm ads** (Android, AdMob) — optional rewarded ads for double dust or
  extra dust, and an occasional full-screen ad between levels, never
  during one; ads are requested only when they are about to be shown;
  consent form for the EEA / UK.
- **84 languages**, picked in the settings or taken from the phone;
  right-to-left languages mirror the interface (the board stays as it is).
- Dark and light themes, sound effects, offline local saves; the unfinished
  level is restored after a restart.

## How it works

The engine in [`lib/core/`](lib/core) is pure Dart (no Flutter imports) and
fully unit-tested:

| File | Role |
|---|---|
| `model.dart` | Immutable `Board`, `Puzzle`, cells and `=` / `×` constraints |
| `rules.dart` | Finds every violation together with the cells causing it |
| `logic_solver.dart` | Finds one forced cell at a time, easiest technique first: pair, sandwich, constraint, full line, whole-line analysis |
| `generator.dart` | Builds a random solution, adds marks, then removes clues while the solver still finishes without guessing |
| `difficulty.dart` | Scores a puzzle from the techniques its solution needs |
| `levels.dart` | Level number → seed and generator settings (difficulty curve) |
| `seeded_random.dart` | mulberry32 PRNG, so levels stay identical across platforms and SDK versions |
| `daily.dart` | UTC days, the daily difficulty mix, streak and freezes, leaderboard order |
| `daily_puzzles.dart` | Day + secret seed → daily puzzle, and its compact upload format |

On top of it, [`lib/game/`](lib/game) holds the Riverpod game state (moves,
undo, hints, clock, progress, level records, settings, the daily puzzle and
its server interface), [`lib/storage/`](lib/storage) the `shared_preferences`
persistence, and [`lib/ui/`](lib/ui) the screens and widgets. A level is
generated in about 8 ms.

### Daily puzzle server

The daily puzzle runs on Firebase's free Spark plan, without Cloud
Functions: [`server/firestore.rules`](server/firestore.rules) checks
everything the app writes (one attempt per day timed by the server, the
solved board compared with a hidden solution, a play time no longer than
the time since the start). A year of puzzles is made by
`tool/make_daily.dart` with a fresh secret seed and uploaded by
[`server/upload_daily.mjs`](server/upload_daily.mjs); the rules are tested
on the Firestore emulator (`cd server && npm test`). Firebase and Play Games
ids are not in the repository; [docs/firebase-setup.md](docs/firebase-setup.md)
shows how to create them.

## Tech

Flutter (Android; Windows for development) · Riverpod · shared_preferences ·
audioplayers · google_mobile_ads · in_app_purchase · flutter_local_notifications ·
Firebase (Auth, Firestore, App Check) · games_services. About 600 unit and widget
tests (engine, game state, screens in all 84 languages, small screens, font
coverage), plus Firestore rule tests on the emulator.
Fonts: Outfit and Space Mono (SIL Open Font License). The visual design was
made in Figma Make ([`design/figma-make/`](design/figma-make)); the app icon,
sound effects and screenshots are generated by scripts in [`tool/`](tool).

## Run

The Android build needs the git-ignored Firebase and Play Games files first
(see [docs/firebase-setup.md](docs/firebase-setup.md), section 9).

```
flutter pub get
flutter run -d windows        # or: flutter run -d <android-device>
flutter run -d windows --dart-entrypoint-args=--phone   # phone-sized window
flutter test                  # unit and widget tests
flutter analyze
```

Other scripts:

```
dart run tool/measure_generation.dart     # level generation timing
dart run tool/make_daily.dart             # a year of daily puzzles (has solutions: never commit)
dart run tool/make_icon.dart              # app icons
dart run tool/make_sounds.dart            # sound effects
flutter test tool/screenshots_test.dart   # docs/screenshots/ (Turkish) and docs/screenshots/en/
```

## Background

See [CHANGELOG.md](CHANGELOG.md) for the release notes. A rewrite of an earlier [Java version](https://github.com/YSafa/Java-Binario-clone)
of the same puzzle. Turkish is the source language of the interface; code
and comments are in English.
