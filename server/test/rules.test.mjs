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
  collection,
  collectionGroup,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  increment,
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
    await setDoc(doc(db, 'codes', 'GZFT2345'), {
      rewards: { dust: 500 },
      maxUses: 1,
      uses: 0,
    });
    await setDoc(doc(db, 'codes', 'MANY2345'), {
      rewards: { adFree: true },
      maxUses: 2,
      uses: 0,
    });
    await setDoc(doc(db, 'codes', 'XPRD2345'), {
      rewards: { dust: 5 },
      maxUses: 10,
      uses: 0,
      expiresAt: Timestamp.fromMillis(Date.now() - DAY_MS),
    });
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

  test('a profile without a name can keep a streak and a cloud save', async () => {
    await assertSucceeds(
      setDoc(doc(alice(), 'profiles', 'alice'), { streak: { count: 1 } }),
    );
    await assertSucceeds(
      setDoc(doc(alice(), 'profiles', 'alice'), { save: validSave() }, { merge: true }),
    );
  });

  test('a cloud save must have the expected shape', async () => {
    const db = alice();
    await assertSucceeds(setDoc(doc(db, 'profiles', 'alice'), { save: validSave() }));
    await assertFails(
      setDoc(doc(db, 'profiles', 'alice'), { save: { ...validSave(), extra: 1 } }),
    );
    await assertFails(
      setDoc(doc(db, 'profiles', 'alice'), { save: { ...validSave(), progress: 5 } }),
    );
    await assertFails(setDoc(doc(db, 'profiles', 'alice'), { save: 'all levels' }));
    await assertFails(setDoc(doc(bob(), 'profiles', 'alice'), { save: validSave() }));
  });

  test('a row still needs a profile name', async () => {
    const db = alice();
    await setDoc(doc(db, 'profiles', 'alice'), { save: validSave() });
    await startToday(db);
    await assertFails(sendResult(db));
    await setDoc(doc(db, 'profiles', 'alice'), { name: 'Alice' }, { merge: true });
    await assertSucceeds(sendResult(db));
  });
});

/** A cloud save as the app writes it (lib/game/cloud_save.dart). */
function validSave() {
  return {
    version: 1,
    savedAt: Timestamp.now(),
    progress: { currentLevel: 12, solvedCount: 11 },
    levelRecords: { 3: { bestSeconds: 40, fewestMoves: 20, noHints: true } },
    wallet: { dust: 300, hintTokens: 1, undoTokens: 0, rewindTokens: 0 },
    cosmetics: { owned: ['theme.aurora'], theme: 'theme.aurora' },
    tutorialDone: true,
    adFree: false,
  };
}

/** Uses [code] for [uid] (the signed-in player of [db] unless a test
 * cheats), the way the app does: one batch. */
function redeem(db, code, uid = 'alice', count = increment(1)) {
  const batch = writeBatch(db);
  batch.set(doc(db, 'codes', code, 'uses', uid), { usedAt: serverTimestamp() });
  batch.update(doc(db, 'codes', code), { uses: count });
  return batch.commit();
}

const carol = () => env.authenticatedContext('carol').firestore();

describe('codes', () => {
  test('a code can be read by id but never listed', async () => {
    await assertSucceeds(getDoc(doc(alice(), 'codes', 'GZFT2345')));
    await assertSucceeds(getDoc(doc(alice(), 'codes', 'NXNE2345')));
    await assertFails(getDocs(collection(alice(), 'codes')));
    await assertFails(getDoc(doc(nobody(), 'codes', 'GZFT2345')));
  });

  test('a code is used once per account', async () => {
    await assertSucceeds(redeem(alice(), 'MANY2345'));
    await assertFails(redeem(alice(), 'MANY2345'));
    await assertSucceeds(getDoc(doc(alice(), 'codes', 'MANY2345', 'uses', 'alice')));
    await assertFails(getDoc(doc(bob(), 'codes', 'MANY2345', 'uses', 'alice')));
  });

  test('no more uses than maxUses', async () => {
    await assertSucceeds(redeem(alice(), 'GZFT2345'));
    await assertFails(redeem(bob(), 'GZFT2345', 'bob'));
    await assertSucceeds(redeem(alice(), 'MANY2345'));
    await assertSucceeds(redeem(bob(), 'MANY2345', 'bob'));
    await assertFails(redeem(carol(), 'MANY2345', 'carol'));
  });

  test('an expired code is refused', async () => {
    await assertFails(redeem(alice(), 'XPRD2345'));
  });

  test('the count and the use go together, nothing else changes', async () => {
    const db = alice();
    // A use without counting, or counting without a use.
    await assertFails(
      setDoc(doc(db, 'codes', 'MANY2345', 'uses', 'alice'), { usedAt: serverTimestamp() }),
    );
    await assertFails(updateDoc(doc(db, 'codes', 'MANY2345'), { uses: increment(1) }));
    // Resetting the count, or using it for someone else.
    await assertFails(redeem(db, 'MANY2345', 'alice', 0));
    await assertFails(redeem(db, 'MANY2345', 'bob'));
    // Changing the rewards.
    await assertFails(
      updateDoc(doc(db, 'codes', 'MANY2345'), { rewards: { dust: 99999 } }),
    );
    // A use cannot be deleted to use the code again.
    await assertSucceeds(redeem(db, 'MANY2345'));
    await assertFails(deleteDoc(doc(db, 'codes', 'MANY2345', 'uses', 'alice')));
    // Players cannot make codes.
    await assertFails(
      setDoc(doc(db, 'codes', 'MXNE2345'), { rewards: { dust: 9 }, maxUses: 9, uses: 0 }),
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

describe('level leaderboard', () => {
  const row = (overrides = {}) => ({
    name: 'Alice',
    level: 12,
    reachedAt: serverTimestamp(),
    ...overrides,
  });

  test('a named player sends their level; everyone signed in reads it', async () => {
    const db = alice();
    await makeProfile(db);
    await assertSucceeds(setDoc(doc(db, 'levelBoard', 'alice'), row()));
    await assertSucceeds(getDoc(doc(bob(), 'levelBoard', 'alice')));
    await assertSucceeds(getDocs(collection(bob(), 'levelBoard')));
    await assertFails(getDoc(doc(nobody(), 'levelBoard', 'alice')));
  });

  test('no name, another name or someone else\'s row is refused', async () => {
    const db = alice();
    await assertFails(setDoc(doc(db, 'levelBoard', 'alice'), row()));
    await makeProfile(db);
    await assertFails(setDoc(doc(db, 'levelBoard', 'alice'), row({ name: 'Bob' })));
    await assertFails(setDoc(doc(db, 'levelBoard', 'bob'), row({ name: 'Bob' })));
  });

  test('bad shapes and phone times are refused', async () => {
    const db = alice();
    await makeProfile(db);
    const ref = doc(db, 'levelBoard', 'alice');
    await assertFails(setDoc(ref, row({ level: 0 })));
    await assertFails(setDoc(ref, row({ level: '12' })));
    await assertFails(setDoc(ref, row({ extra: 1 })));
    await assertFails(setDoc(ref, row({ reachedAt: Timestamp.now() })));
  });

  test('the level only goes up; a rename keeps the time', async () => {
    const db = alice();
    await makeProfile(db);
    const ref = doc(db, 'levelBoard', 'alice');
    await assertSucceeds(setDoc(ref, row({ level: 12 })));
    await assertFails(setDoc(ref, row({ level: 11 })));
    await assertSucceeds(setDoc(ref, row({ level: 40 })));
    const reachedAt = (await getDoc(ref)).data().reachedAt;
    await makeProfile(db, 'Alice Yeni');
    await assertFails(setDoc(ref, row({ name: 'Alice Yeni', level: 40 })));
    await assertSucceeds(
      setDoc(ref, { name: 'Alice Yeni', level: 40, reachedAt }),
    );
  });

  test('the own row can be deleted, others\' cannot', async () => {
    const db = alice();
    await makeProfile(db);
    await setDoc(doc(db, 'levelBoard', 'alice'), row());
    await assertFails(deleteDoc(doc(bob(), 'levelBoard', 'alice')));
    await assertSucceeds(deleteDoc(doc(db, 'levelBoard', 'alice')));
  });
});
