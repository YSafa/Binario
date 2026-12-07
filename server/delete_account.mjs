// Deletes a player's account on request (docs/delete-account.md: "without
// the app"). Finds the profile by its name, shows what is stored and, with
// --yes, deletes all of it: profile (name, streak, cloud save), leaderboard
// rows, daily attempts and boards, code uses and the Firebase Auth account
// (with its Play Games link).
//
//   node delete_account.mjs --name "Yıldız Avcısı"        # look, change nothing
//   node delete_account.mjs --name "Yıldız Avcısı" --yes  # delete
//   node delete_account.mjs --uid <uid> [--yes]           # by account id
//
// Needs the service account key (see upload_daily.mjs and
// docs/firebase-setup.md).

import { existsSync, readFileSync } from 'node:fs';
import { homedir } from 'node:os';
import { join } from 'node:path';
import { initializeApp, cert } from 'firebase-admin/app';
import { getAuth } from 'firebase-admin/auth';
import { getFirestore } from 'firebase-admin/firestore';

function fail(message) {
  console.error(message);
  process.exit(1);
}

function parseArgs(argv) {
  const opts = {};
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (arg === '--yes') opts.yes = true;
    else if (arg === '--name' || arg === '--uid') opts[arg.slice(2)] = argv[++i];
    else fail(`Unexpected argument: ${arg}`);
  }
  if (!opts.name === !opts.uid) fail('Give --name "profile name" or --uid <uid>.');
  return opts;
}

const keyFile =
  process.env.GOOGLE_APPLICATION_CREDENTIALS ??
  join(homedir(), 'binario-firebase-admin.json');
if (!existsSync(keyFile)) fail(`Service account key not found: ${keyFile}`);
initializeApp({ credential: cert(JSON.parse(readFileSync(keyFile, 'utf8'))) });
const db = getFirestore();
const auth = getAuth();
const opts = parseArgs(process.argv.slice(2));

/** The account ids to delete: by --uid, or every profile with --name. */
async function findUids() {
  if (opts.uid) return [opts.uid];
  const snap = await db.collection('profiles').where('name', '==', opts.name.trim()).get();
  return snap.docs.map((d) => d.id);
}

/** Every document stored for [uid]. */
async function documentsOf(uid) {
  const refs = [];
  const profile = db.collection('profiles').doc(uid);
  if ((await profile.get()).exists) refs.push(profile);
  const rows = await db.collectionGroup('entries').where('uid', '==', uid).get();
  refs.push(...rows.docs.map((d) => d.ref));
  // Attempts and boards are keyed by uid under each day, code uses under
  // each code: read them in batches.
  const days = await db.collection('dailyPuzzles').listDocuments();
  const codes = await db.collection('codes').listDocuments();
  const candidates = [
    ...days.flatMap((day) =>
      ['dailyAttempts', 'dailyBoards'].map((top) =>
        db.collection(top).doc(day.id).collection('players').doc(uid),
      ),
    ),
    ...codes.map((code) => code.collection('uses').doc(uid)),
  ];
  for (let i = 0; i < candidates.length; i += 200) {
    const snaps = await db.getAll(...candidates.slice(i, i + 200));
    refs.push(...snaps.filter((s) => s.exists).map((s) => s.ref));
  }
  return refs;
}

async function describeAccount(uid) {
  const profile = (await db.collection('profiles').doc(uid).get()).data() ?? {};
  let providers = 'no auth account';
  try {
    const user = await auth.getUser(uid);
    providers = user.providerData.map((p) => p.providerId).join(', ') || 'anonymous';
  } catch {
    // Already deleted.
  }
  const save = profile.save
    ? `cloud save: level ${profile.save.progress?.currentLevel}`
    : 'no cloud save';
  console.log(`\n${uid}  name: ${profile.name ?? '-'}  (${providers}; ${save})`);
}

const uids = await findUids();
if (uids.length === 0) fail('No profile with that name.');
for (const uid of uids) {
  await describeAccount(uid);
  const refs = await documentsOf(uid);
  for (const ref of refs) console.log(`  ${ref.path}`);
  if (!opts.yes) continue;
  if (uids.length > 1) fail('\nMore than one profile has this name: delete with --uid.');
  for (const ref of refs) await ref.delete();
  try {
    await auth.deleteUser(uid);
  } catch (e) {
    if (e.code !== 'auth/user-not-found') throw e;
  }
  console.log(`  deleted ${refs.length} document(s) and the account.`);
}
if (!opts.yes) console.log('\nNothing changed. Add --yes to delete.');
