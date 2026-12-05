# game/

Game session state (moves, undo, timer, hints) built on top of `core/`, exposed via Riverpod.

Daily puzzle: `daily_service.dart` (server interface, `FakeDailyService` for Windows/tests),
`daily_controller.dart` (streak, sending results, prizes, and `DailyGameController`, which plays
the daily with its own rules on top of `GameController`).
