# core/

Pure Dart puzzle engine. **Must not import Flutter.** Every change here ships with unit tests.

- model: Board, Cell, Symbol, Constraint
- rules: rule-violation detection and win check
- logic_solver: produces one human-style deduction step with an explanation
- generator: seed -> solution -> clues; rejects puzzles that need guessing
- difficulty: scores a puzzle by required rules and step count
- levels: level number -> seed + target difficulty curve
- daily: UTC day, daily difficulty mix, streak + freezes, result ranking
- daily_puzzles: day + secret -> daily puzzle; compact JSON for upload (tool/make_daily.dart)
- codes: redeem code shape (normalize/format) and what a code gives (CodeReward)
- daily_reminder: when the daily puzzle reminder goes off (24 h after a solve, never at night)
