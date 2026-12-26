# server/

The daily puzzle's "server" on the Firebase Spark plan (no Cloud Functions):

- `firestore.rules`: security rules that check everything the app writes
  (one attempt per day with the server's start time, the solved board, a
  play time no longer than the time since the start, profile names, the
  cloud save's shape, redeem codes used once per account within their limit).
- `firestore.indexes.json`: the leaderboard index (seconds, moves, helpers,
  submittedAt).
- `upload_daily.mjs`: uploads puzzles made by `tool/make_daily.dart`;
  `--check` tells how many days are left.
- `make_codes.mjs`: makes redeem codes for the shop (lost levels, dust, helper tokens,
  ad-free, shop items; how many accounts, last day); `--list` shows how often
  each was used. New codes go to `codes/codes.txt` (git-ignored). Example:
  `npm.cmd run codes -- --dust 500 --adfree --uses 1`
- `delete_account.mjs`: deletes an account on e-mail request
  (`docs/delete-account.md`): `--name "Profil Adı"` lists what is stored,
  `--yes` deletes it (profile, rows, attempts, boards, code uses, auth).
- `test/rules.test.mjs`: rule tests against the Firestore emulator.

The Firebase project id lives only in `.firebaserc` (git-ignored). Steps are
in `docs/firebase-setup.md`, section 8.
