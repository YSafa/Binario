# server/

The daily puzzle's "server" on the Firebase Spark plan (no Cloud Functions):

- `firestore.rules`: security rules that check everything the app writes
  (one attempt per day with the server's start time, the solved board, a
  play time no longer than the time since the start, profile names).
- `firestore.indexes.json`: the leaderboard index (seconds, moves, helpers,
  submittedAt).
- `upload_daily.mjs`: uploads puzzles made by `tool/make_daily.dart`;
  `--check` tells how many days are left.
- `test/rules.test.mjs`: rule tests against the Firestore emulator.

The Firebase project id lives only in `.firebaserc` (git-ignored). Steps are
in `docs/firebase-setup.md`, section 8.
