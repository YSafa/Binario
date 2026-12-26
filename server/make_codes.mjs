// Makes redeem codes for the shop's "Kod kullan" window, and lists them.
//
//   node make_codes.mjs --dust 500 --count 5
//   node make_codes.mjs --adfree --uses 1 --note "Ayşe için"
//   node make_codes.mjs --hints 3 --undos 5 --rewinds 1 --items ocean,star.nova \
//                       --uses 100 --expires 2027-01-31 --note "Yılbaşı"
//   node make_codes.mjs --list
//
// Rewards (any mix, at least one):
//   --dust N       star dust          --hints N    İpucu tokens
//   --undos N      Geri al tokens     --rewinds N  Hatasız tokens
//   --level N      counts levels 1..N as solved, for a player who lost their
//                  progress (app 2.1.1 or newer: an older app uses the code
//                  up without giving the levels)
//   --adfree       no full-screen ads for the account (moves with the cloud save)
//   --items a,b    shop item ids from lib/game/cosmetics.dart (e.g. ocean,
//                  star.nova, moon.dusk, color.fb7185)
// Options:
//   --uses N       how many accounts may use each code (default 1)
//   --count N      how many codes to make (default 1)
//   --expires DAY  last day the code works, UTC (e.g. 2027-01-31)
//   --note TEXT    a reminder for you (never shown to players)
//
// Every account can use a code once; firestore.rules enforce it (codes/...).
// New codes are printed and appended to server/codes/codes.txt, which is
// outside git. Anyone who has a code can use it: share them privately.
//
// Needs the service account key (see upload_daily.mjs and
// docs/firebase-setup.md).

import { appendFileSync, existsSync, mkdirSync, readFileSync } from 'node:fs';
import { randomInt } from 'node:crypto';
import { homedir } from 'node:os';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { initializeApp, cert } from 'firebase-admin/app';
import { getFirestore, Timestamp } from 'firebase-admin/firestore';

/** Keep in sync with RedeemCodes in lib/core/codes.dart. */
const ALPHABET = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
const LENGTH = 8;

const here = dirname(fileURLToPath(import.meta.url));
const DAY_MS = 24 * 60 * 60 * 1000;

function fail(message) {
  console.error(message);
  process.exit(1);
}

function keyPath() {
  const path =
    process.env.GOOGLE_APPLICATION_CREDENTIALS ??
    join(homedir(), 'binario-firebase-admin.json');
  if (!existsSync(path)) {
    fail(`Service account key not found: ${path}\nSee docs/firebase-setup.md.`);
  }
  return path;
}

function openDb() {
  initializeApp({ credential: cert(JSON.parse(readFileSync(keyPath(), 'utf8'))) });
  return getFirestore();
}

/** Shop item ids, read from the catalog in lib/game/cosmetics.dart. */
function shopItemIds() {
  const dart = readFileSync(join(here, '../lib/game/cosmetics.dart'), 'utf8');
  const listOf = (start) => {
    const from = dart.indexOf(start);
    const body = dart.slice(from, dart.indexOf('];', from));
    return [...body.matchAll(/'([a-z0-9]+)'/g)].map((m) => m[1]);
  };
  return new Set([
    ...listOf('for (final id in ['), // themes
    ...listOf('starIds = [').map((id) => `star.${id}`),
    ...listOf('moonIds = [').map((id) => `moon.${id}`),
    ...listOf('colorHexes = [').map((hex) => `color.${hex}`),
  ]);
}

/** A random code, `ABCD2345` (shown to players as ABCD-2345). */
function newCode() {
  let code = '';
  for (let i = 0; i < LENGTH; i++) code += ALPHABET[randomInt(ALPHABET.length)];
  return code;
}

const show = (code) => `${code.slice(0, 4)}-${code.slice(4)}`;

function describe(rewards) {
  const parts = [];
  if (rewards.solvedLevel) parts.push(`${rewards.solvedLevel}. bölüme kadar çözülmüş`);
  if (rewards.dust) parts.push(`${rewards.dust} toz`);
  if (rewards.hintTokens) parts.push(`${rewards.hintTokens} ipucu`);
  if (rewards.undoTokens) parts.push(`${rewards.undoTokens} geri al`);
  if (rewards.rewindTokens) parts.push(`${rewards.rewindTokens} hatasız`);
  if (rewards.adFree) parts.push('reklamsız');
  if (rewards.items?.length) parts.push(`eşya: ${rewards.items.join(', ')}`);
  return parts.join(' + ');
}

function parseArgs(argv) {
  const opts = {};
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (!arg.startsWith('--')) fail(`Unexpected argument: ${arg}`);
    const name = arg.slice(2);
    if (name === 'adfree' || name === 'list') {
      opts[name] = true;
    } else {
      if (i + 1 >= argv.length) fail(`${arg} needs a value`);
      opts[name] = argv[++i];
    }
  }
  return opts;
}

function count(opts, name) {
  if (opts[name] === undefined) return 0;
  const n = Number(opts[name]);
  if (!Number.isInteger(n) || n < 1) fail(`--${name} must be a whole number above 0`);
  return n;
}

async function make(db, opts) {
  const known = new Set([
    'level', 'dust', 'hints', 'undos', 'rewinds', 'adfree', 'items',
    'uses', 'count', 'expires', 'note',
  ]);
  for (const name of Object.keys(opts)) {
    if (!known.has(name)) fail(`Unknown option --${name}`);
  }
  const rewards = {};
  const add = (key, value) => { if (value) rewards[key] = value; };
  add('solvedLevel', count(opts, 'level'));
  add('dust', count(opts, 'dust'));
  add('hintTokens', count(opts, 'hints'));
  add('undoTokens', count(opts, 'undos'));
  add('rewindTokens', count(opts, 'rewinds'));
  if (opts.adfree) rewards.adFree = true;
  if (opts.items) {
    const ids = shopItemIds();
    const items = opts.items.split(',').map((s) => s.trim()).filter(Boolean);
    for (const id of items) {
      if (!ids.has(id)) fail(`Unknown shop item: ${id} (see lib/game/cosmetics.dart)`);
    }
    rewards.items = items;
  }
  if (Object.keys(rewards).length === 0) fail('Give at least one reward (see the top of this file).');

  const maxUses = count(opts, 'uses') || 1;
  const howMany = count(opts, 'count') || 1;
  let expiresAt;
  if (opts.expires) {
    if (!/^\d{4}-\d{2}-\d{2}$/.test(opts.expires)) fail('--expires must look like 2027-01-31');
    // Works until the end of that UTC day.
    expiresAt = Timestamp.fromMillis(Date.parse(`${opts.expires}T00:00:00Z`) + DAY_MS);
  }

  const made = [];
  while (made.length < howMany) {
    const code = newCode();
    const doc = {
      rewards,
      maxUses,
      uses: 0,
      createdAt: Timestamp.now(),
      ...(expiresAt && { expiresAt }),
      ...(opts.note && { note: opts.note }),
    };
    try {
      await db.collection('codes').doc(code).create(doc); // fails if it exists
      made.push(code);
    } catch (e) {
      if (e.code !== 6) throw e; // 6 = ALREADY_EXISTS: draw another
    }
  }

  const summary =
    `${describe(rewards)} · ${maxUses} kişilik` +
    (opts.expires ? ` · son gün ${opts.expires}` : '') +
    (opts.note ? ` · ${opts.note}` : '');
  const lines = made.map((code) => `${show(code)}  ${summary}`);
  console.log(lines.join('\n'));
  const dir = join(here, 'codes');
  mkdirSync(dir, { recursive: true });
  const stamp = new Date().toISOString().slice(0, 16).replace('T', ' ');
  appendFileSync(join(dir, 'codes.txt'), `# ${stamp}\n${lines.join('\n')}\n`);
  console.log(`\n${made.length} code(s) saved to server/codes/codes.txt`);
}

async function list(db) {
  const snap = await db.collection('codes').orderBy('createdAt', 'desc').get();
  if (snap.empty) {
    console.log('No codes yet.');
    return;
  }
  const now = Date.now();
  for (const doc of snap.docs) {
    const d = doc.data();
    const expired = d.expiresAt && d.expiresAt.toMillis() <= now;
    const state = expired ? 'süresi doldu' : d.uses >= d.maxUses ? 'doldu' : 'açık';
    console.log(
      `${show(doc.id)}  ${d.uses}/${d.maxUses} kullanıldı (${state})  ` +
        `${describe(d.rewards ?? {})}${d.note ? `  · ${d.note}` : ''}`,
    );
  }
}

const opts = parseArgs(process.argv.slice(2));
const db = openDb();
if (opts.list) {
  await list(db);
} else {
  await make(db, opts);
}
