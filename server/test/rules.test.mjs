// Tests of firestore.rules against the Firestore emulator. Run from server/:
//   npm test
// (needs Node and Java; see docs/firebase-setup.md).

import { readFileSync } from 'node:fs';
import { after, before, beforeEach, describe, test } from 'node:test';
import {
  assertFails,
  assertSucceeds,
  initializeTestEnvironment,
} from '@firebase/rules-unit-testing';
import {
  Timestamp,
  collectionGroup,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  query,
  where,
  serverTimestamp,
  setDoc,
  updateDoc,
  writeBatch,
} from 'firebase/firestore';

const DAY_MS = 24 * 60 * 60 * 1000;
const HOUR_MS = 60 * 60 * 1000;

/** "2026-12-06" for the UTC day `offset` days from today. */
function dayKey(offset) {
  return new Date(Date.now() + offset * DAY_MS).toISOString().slice(0, 10);
}

function dayStart(key) {
  return Date.parse(`${key}T00:00:00Z`);
}

const today = dayKey(0);
const tomorrow = dayKey(1);
const lastWeek = dayKey(-7);
const SOLUTION = 'SSMSMMMMSMSSMSMSSMSMSMMSSMMSSMMSMSSM';
const GIVENS = 'SS..MMMMSMSSMSMSSMSMSMMSSMMSSMMSMSSM'; // 2 empty cells

let env;

before(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-binario',
    firestore: {
      rules: readFileSync(new URL('../firestore.rules', import.meta.url), 'utf8'),
      host: '127.0.0.1',
      port: 8080,
    },
  });
});

after(async () => {
  await env?.cleanup();
});

beforeEach(async () => {
  await env.clearFirestore();
  await env.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    for (const day of [today, tomorrow, lastWeek]) {
      const start = dayStart(day);
      await setDoc(doc(db, 'dailyPuzzles', day), {
        day,
        difficulty: 'medium',
        givens: GIVENS,
        constraints: [],
        empty: 2,
        releaseAt: Timestamp.fromMillis(start),
        closesAt: Timestamp.fromMillis(start + DAY_MS + HOUR_MS),
      });
      await setDoc(doc(db, 'dailySolutions', day), { solution: SOLUTION });
    }
    await setDoc(doc(db, 'profiles', 'bob'), { name: 'Bob' });
  });
});

const alice = () => env.authenticatedContext('alice').firestore();
const bob = () => env.authenticatedContext('bob').firestore();
const nobody = () => env.unauthenticatedContext().firestore();

async function makeProfile(db, name = 'Alice') {
  await setDoc(doc(db, 'profiles', 'alice'), { name });
}

async function startToday(db) {
  await setDoc(doc(db, 'dailyAttempts', today, 'players', 'alice'), {
    startedAt: serverTimestamp(),
  });
}

/** "000002-0002-000", like DailyResult.scoreKeyOf in lib/core/daily.dart. */
function scoreKey(seconds, moves, helpers) {
  const pad = (n, w) => String(n).padStart(w, '0');
  return `${pad(seconds, 6)}-${pad(moves, 4)}-${pad(helpers, 3)}`;
}

/** Sends a result for today in one batch (board + row). The key follows the
 * row's numbers unless [overrides] sets one. */
function sendResult(db, overrides = {}, board = SOLUTION) {
  const row = {
    uid: 'alice',
    name: 'Alice',
    seconds: 2,
    moves: 2,
    helpers: 0,
    submittedAt: serverTimestamp(),
    ...overrides,
  };
  if (!('key' in overrides)) {
    row.key = scoreKey(row.seconds, row.moves, row.helpers);
  }
  const batch = writeBatch(db);
  batch.set(doc(db, 'dailyBoards', today, 'players', 'alice'), { board });
  batch.set(doc(db, 'dailyResults', today, 'entries', 'alice'), row);
  return batch.commit();
}

describe('puzzles and solutions', () => {
  test('a released puzzle can be read when signed in', async () => {
    await assertSucceeds(getDoc(doc(alice(), 'dailyPuzzles', today)));
  });

  test('tomorrow cannot be read yet', async () => {
    await assertFails(getDoc(doc(alice(), 'dailyPuzzles', tomorrow)));
  });

  test('not without signing in', async () => {
    await assertFails(getDoc(doc(nobody(), 'dailyPuzzles', today)));
  });

  test('solutions are never readable, puzzles never writable', async () => {
    await assertFails(getDoc(doc(alice(), 'dailySolutions', today)));
    await assertFails(
      setDoc(doc(alice(), 'dailyPuzzles', today), { givens: SOLUTION }),
    );
  });
});

describe('profiles', () => {
  test('a valid name can be set and read back by its owner', async () => {
    const db = alice();
    await assertSucceeds(makeProfile(db, 'Yıldız Avcısı 7'));
    await assertSucceeds(getDoc(doc(db, 'profiles', 'alice')));
  });

  test('bad names are refused', async () => {
    for (const name of ['Al', 'a_b_c', 'Ada  L', ' Ada', '12345678901234567']) {
      await assertFails(makeProfile(alice(), name));
    }
  });

  test('another player\'s profile is private', async () => {
    await assertFails(getDoc(doc(alice(), 'profiles', 'bob')));
    await assertFails(setDoc(doc(alice(), 'profiles', 'bob'), { name: 'Hacked' }));
  });

  test('extra fields are refused, a streak map is allowed', async () => {
    await assertFails(
      setDoc(doc(alice(), 'profiles', 'alice'), { name: 'Alice', admin: true }),
    );
    await assertSucceeds(
      setDoc(doc(alice(), 'profiles', 'alice'), {
        name: 'Alice',
        streak: { count: 3 },
      }),
    );
  });
});

describe('attempts', () => {
  test('today can be started once, with the server time', async () => {
    const db = alice();
    await assertSucceeds(startToday(db));
    await assertFails(
      updateDoc(doc(db, 'dailyAttempts', today, 'players', 'alice'), {
        startedAt: serverTimestamp(),
      }),
    );
    await assertFails(
      deleteDoc(doc(db, 'dailyAttempts', today, 'players', 'alice')),
    );
  });

  test('a start time from the phone is refused', async () => {
    await assertFails(
      setDoc(doc(alice(), 'dailyAttempts', today, 'players', 'alice'), {
        startedAt: Timestamp.fromMillis(Date.now() - HOUR_MS),
      }),
    );
  });

  test('tomorrow and a closed day cannot be started', async () => {
    for (const day of [tomorrow, lastWeek]) {
      await assertFails(
        setDoc(doc(alice(), 'dailyAttempts', day, 'players', 'alice'), {
          startedAt: serverTimestamp(),
        }),
      );
    }
  });

  test('nobody can start for someone else', async () => {
    await assertFails(
      setDoc(doc(bob(), 'dailyAttempts', today, 'players', 'alice'), {
        startedAt: serverTimestamp(),
      }),
    );
  });
});

describe('results', () => {
  test('a solved board with a fair time is accepted and public', async () => {
    const db = alice();
    await makeProfile(db);
    await startToday(db);
    await assertSucceeds(sendResult(db));
    await assertSucceeds(getDoc(doc(bob(), 'dailyResults', today, 'entries', 'alice')));
    // The board stays private.
    await assertFails(getDoc(doc(bob(), 'dailyBoards', today, 'players', 'alice')));
  });

  test('only once: no update', async () => {
    const db = alice();
    await makeProfile(db);
    await startToday(db);
    await sendResult(db);
    await assertFails(
      updateDoc(doc(db, 'dailyResults', today, 'entries', 'alice'), { seconds: 1 }),
    );
  });

  test('a wrong board is refused', async () => {
    const db = alice();
    await makeProfile(db);
    await startToday(db);
    await assertFails(sendResult(db, {}, GIVENS));
  });

  test('a row without the board is refused', async () => {
    const db = alice();
    await makeProfile(db);
    await startToday(db);
    await assertFails(
      setDoc(doc(db, 'dailyResults', today, 'entries', 'alice'), {
        uid: 'alice',
        name: 'Alice',
        seconds: 2,
        moves: 2,
        helpers: 0,
        submittedAt: serverTimestamp(),
      }),
    );
  });

  test('without an attempt it is refused', async () => {
    const db = alice();
    await makeProfile(db);
    await assertFails(sendResult(db));
  });

  test('a time longer than the time since the start is refused', async () => {
    const db = alice();
    await makeProfile(db);
    await startToday(db);
    await assertFails(sendResult(db, { seconds: 600 }));
    await assertFails(sendResult(db, { seconds: -1 }));
  });

  test('too few moves, too many helpers or a wrong name are refused', async () => {
    const db = alice();
    await makeProfile(db);
    await startToday(db);
    await assertFails(sendResult(db, { moves: 1 }));
    await assertFails(sendResult(db, { helpers: 12 }));
    await assertFails(sendResult(db, { name: 'Bob' }));
    await assertFails(sendResult(db, { submittedAt: Timestamp.now() }));
    await assertFails(sendResult(db, { extra: 1 }));
  });

  test('nobody can send for someone else', async () => {
    const db = bob();
    await assertFails(
      setDoc(doc(db, 'dailyResults', today, 'entries', 'alice'), {
        uid: 'alice',
        name: 'Bob',
        seconds: 2,
        moves: 2,
        helpers: 0,
        submittedAt: serverTimestamp(),
      }),
    );
  });

  test('the leaderboard is not readable without signing in', async () => {
    await assertFails(getDoc(doc(nobody(), 'dailyResults', today, 'entries', 'bob')));
  });

  test('a score key that does not match the numbers is refused', async () => {
    const db = alice();
    await makeProfile(db);
    await startToday(db);
    await assertFails(sendResult(db, { key: '000001-0002-000' }));
    await assertFails(sendResult(db, { key: '2-2-0' }));
    await assertFails(sendResult(db, { key: 5 }));
    await assertSucceeds(sendResult(db, { seconds: 3, moves: 2, helpers: 1 }));
  });

  test('a row whose uid is not the player is refused', async () => {
    const db = alice();
    await makeProfile(db);
    await startToday(db);
    await assertFails(sendResult(db, { uid: 'bob' }));
  });
});

describe('account deletion', () => {
  test('own rows of all days can be listed, others cannot', async () => {
    await env.withSecurityRulesDisabled(async (ctx) => {
      const db = ctx.firestore();
      for (const [day, uid] of [
        [lastWeek, 'alice'],
        [today, 'alice'],
        [today, 'bob'],
      ]) {
        await setDoc(doc(db, 'dailyResults', day, 'entries', uid), {
          uid,
          name: uid,
          seconds: 9,
          moves: 9,
          helpers: 0,
          submittedAt: Timestamp.now(),
        });
      }
    });
    const db = alice();
    const mine = await assertSucceeds(
      getDocs(query(collectionGroup(db, 'entries'), where('uid', '==', 'alice'))),
    );
    if (mine.size !== 2) throw new Error(`expected 2 rows, got ${mine.size}`);
    await assertFails(
      getDocs(query(collectionGroup(db, 'entries'), where('uid', '==', 'bob'))),
    );
  });

  test('own rows can be deleted any day, others\' never', async () => {
    await env.withSecurityRulesDisabled(async (ctx) => {
      const db = ctx.firestore();
      for (const day of [lastWeek, today]) {
        await setDoc(doc(db, 'dailyResults', day, 'entries', 'alice'), {
          uid: 'alice',
          name: 'Alice',
          seconds: 9,
          moves: 9,
          helpers: 0,
          submittedAt: Timestamp.now(),
        });
      }
    });
    await assertFails(deleteDoc(doc(bob(), 'dailyResults', lastWeek, 'entries', 'alice')));
    const db = alice();
    await assertSucceeds(deleteDoc(doc(db, 'dailyResults', lastWeek, 'entries', 'alice')));
    await assertSucceeds(deleteDoc(doc(db, 'dailyResults', today, 'entries', 'alice')));
  });

  test('deleting the own row does not allow sending again', async () => {
    const db = alice();
    await makeProfile(db);
    await startToday(db);
    await sendResult(db, { seconds: 4 });
    await assertSucceeds(deleteDoc(doc(db, 'dailyResults', today, 'entries', 'alice')));
    // The private board document stays, so the batch is refused.
    await assertFails(sendResult(db, { seconds: 1 }));
    await assertFails(
      deleteDoc(doc(db, 'dailyBoards', today, 'players', 'alice')),
    );
  });

  test('the profile can be deleted by its owner only', async () => {
    await makeProfile(alice());
    await assertFails(deleteDoc(doc(bob(), 'profiles', 'alice')));
    await assertSucceeds(deleteDoc(doc(alice(), 'profiles', 'alice')));
  });
});
