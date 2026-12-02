# Binario — Celestial Grid

An endless, mobile-first logic puzzle game built with Flutter, played with
Tango-style rules: fill a grid with stars and moons, respecting `=` / `×`
constraints between cells.

- Endless levels, each generated deterministically from its level number
- Every puzzle is solvable by pure logic — no guessing required
- Step-by-step hints that explain *why* a cell must be a star or a moon

> A rewrite of an earlier [Java version](https://github.com/YSafa/Java-Binario-clone).

## Tech
Flutter (Android + Windows), Riverpod, shared_preferences.
The puzzle engine in `lib/core/` is pure Dart and fully unit-tested.

## Run
```
flutter pub get
flutter run -d windows
flutter test
```
