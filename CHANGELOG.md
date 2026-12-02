# Changelog

Player-facing changes of Celestial Grid, newest first. Versions follow
`MAJOR.MINOR.PATCH`: a new **patch** for builds that only fix bugs, a new
**minor** for builds that add or change features. The build number after
`+` in `pubspec.yaml` goes up by one for every APK/AAB that leaves the
computer. Work that is not in a shared build yet goes under *Unreleased*.

## Unreleased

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
