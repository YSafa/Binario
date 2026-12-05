// Uploads daily puzzles made by tool/make_daily.dart to Firestore, and shows
// how many days are left.
//
//   node upload_daily.mjs ../build/daily/daily-2026-12-07-365.json
//   node upload_daily.mjs --check
//
// Each day gets two documents: dailyPuzzles/{day} (readable by the app from
// 00:00 UTC of that day, see firestore.rules) and dailySolutions/{day}
// (never readable by the app). Days that already exist are left alone, so a
// released puzzle never changes; pass --replace-future to overwrite days
// that are not released yet.
//
// Needs the service account key (docs/firebase-setup.md): by default
// %USERPROFILE%\binario-firebase-admin.json, or the path in
// GOOGLE_APPLICATION_CREDENTIALS. The key gives full access to the database:
// never put it in the repository or share it.

import { readFileSync, existsSync } from 'node:fs';
import { homedir } from 'node:os';
import { join } from 'node:path';
import { initializeApp, cert } from 'firebase-admin/app';
import { getFirestore, Timestamp } from 'firebase-admin/firestore';

/** Days before the last puzzle when --check starts warning. */
const WARN_DAYS = 30;

/** Results are accepted until this long after the day ends (DailyRules.lateWindow). */
const LATE_WINDOW_MS = 60 * 60 * 1000;

const DAY_MS = 24 * 60 * 60 * 1000;

function keyPath() {
  const path =
    process.env.GOOGLE_APPLICATION_CREDENTIALS ??
    join(homedir(), 'binario-firebase-admin.json');
  if (!existsSync(path)) {
    console.error(`Service account key not found: ${path}`);
    console.error('See "Bulmaca yükleme anahtarı" in docs/firebase-setup.md.');
    process.exit(1);
  }
  return path;
}

function openDb() {
  const key = JSON.parse(readFileSync(keyPath(), 'utf8'));
  initializeApp({ credential: cert(key) });
  return getFirestore();
}

/** Midnight UTC at the start of a day key such as "2026-12-06". */
function dayStart(day) {
  const [y, m, d] = day.split('-').map(Number);
  return new Date(Date.UTC(y, m - 1, d));
}

/** Prints the last uploaded day and warns when few days are left. */
async function check(db) {
  const last = await db
    .collection('dailyPuzzles')
    .orderBy('releaseAt', 'desc')
    .limit(1)
    .get();
  if (last.empty) {
    console.log('No daily puzzles uploaded yet.');
    return;
  }
  const day = last.docs[0].id;
  const left = Math.floor((dayStart(day) - Date.now()) / DAY_MS) + 1;
  console.log(`Last daily puzzle: ${day} (${left} days left).`);
  if (left < WARN_DAYS) {
    console.log(
      `Fewer than ${WARN_DAYS} days left: run tool/make_daily.dart ` +
        `--from the day after ${day}, then upload the file.`,
    );
    process.exitCode = 2;
  }
}

async function upload(db, file, replaceFuture) {
  const { puzzles } = JSON.parse(readFileSync(file, 'utf8'));
  const now = Date.now();
  let written = 0;
  let skipped = 0;
  let batch = db.batch();
  let ops = 0;
  for (const p of puzzles) {
    const start = dayStart(p.day);
    const puzzleRef = db.collection('dailyPuzzles').doc(p.day);
    const existing = await puzzleRef.get();
    const released = start.getTime() <= now;
    if (existing.exists && (released || !replaceFuture)) {
      skipped++;
      continue;
    }
    if (released) {
      // A day that has started but has no puzzle: upload it anyway.
      console.warn(`Warning: ${p.day} has already started.`);
    }
    batch.set(puzzleRef, {
      day: p.day,
      difficulty: p.difficulty,
      givens: p.givens,
      constraints: p.constraints,
      empty: [...p.givens].filter((c) => c === '.').length,
      releaseAt: Timestamp.fromDate(start),
      closesAt: Timestamp.fromMillis(start.getTime() + DAY_MS + LATE_WINDOW_MS),
    });
    batch.set(db.collection('dailySolutions').doc(p.day), {
      solution: p.solution,
    });
    ops += 2;
    written++;
    if (ops >= 400) {
      await batch.commit();
      batch = db.batch();
      ops = 0;
    }
  }
  if (ops > 0) await batch.commit();
  console.log(`Uploaded ${written} days, skipped ${skipped} existing.`);
}

const args = process.argv.slice(2);
const db = openDb();
if (args.includes('--check')) {
  await check(db);
} else {
  const file = args.find((a) => !a.startsWith('--'));
  if (!file) {
    console.error(
      'Usage: node upload_daily.mjs <file.json> [--replace-future] | --check',
    );
    process.exit(64);
  }
  await upload(db, file, args.includes('--replace-future'));
  await check(db);
}
