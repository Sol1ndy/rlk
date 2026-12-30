// The clips of the story scenes for 홍련's rig (tools/story/story.md), and the loops op_stand op_smile op_walk op_run.
// tools/story/clips/<file>.json says how long each one is, whether it loops and at which ticks its events are; tools/scarlet_op_<file>.mjs
// moves her:   export default (KIT, LEN) => [{name, keys, …}, …]     KIT = the helpers of tools/scarlet_cine.mjs and clip(), LEN = {name: length}.
// Root motion is never in a clip: the scene moves her body (tools/story/scene_*.py, sc.hr.move). A clip that needs the way of her body here
// (the floor under a fall, a hand that stays where it is) names it itself:  root: t => ({p: [r, u, f], yaw})   (stage frame: r right, u up, f ahead; yaw 0 = ahead, + = to her right).
// A clip nobody has written, or whose file does not load, stands still with the sword at her hip and is marked as a placeholder.
import fs from 'node:fs';
import {KIT as CINE} from './scarlet_cine.mjs';
export const FILES = ['a', 'b1', 'b2', 'de', 'e', 'walk', 'c2', 'c4', 'h1', 'h2', 'i', 'j', 'al'];
export const CONTRACT = {};
for (const f of FILES) Object.assign(CONTRACT, JSON.parse(fs.readFileSync(new URL(`./story/clips/${f}.json`, import.meta.url), 'utf8')).hr || {});
const LEN = Object.fromEntries(Object.entries(CONTRACT).map(([n, c]) => [n, c[0]]));
const {Keys, FULL, BASE, ST, SHEATHED, K} = CINE;
// a finished clip from a list of keys (Keys()): the length is the contract's
const clip = (name, keys, extra = {}) => ({name, keys: keys.done(LEN[name]), base: BASE, ...extra});
export const KIT = {...CINE, clip};
const byName = {};
for (const f of FILES) {
  if (!fs.existsSync(new URL(`./scarlet_op_${f}.mjs`, import.meta.url))) continue;
  try { for (const c of (await import(`./scarlet_op_${f}.mjs`)).default(KIT, LEN)) { if (!LEN[c.name]) throw new Error(`no clip ${c.name} in tools/story/clips`); byName[c.name] = c; } }
  catch (e) { if (process.env.RLK_STRICT) throw e; console.log(`note: scarlet_op_${f}.mjs does not load: ${e.message}`); }
}
export const CLIPS = Object.keys(CONTRACT).map(n => byName[n] || {name: n, keys: [K(0, FULL({...ST, ...SHEATHED})), K(1, FULL({...ST, ...SHEATHED}))], base: BASE, placeholder: true, note: 'not written yet'});
export const has = n => n in CONTRACT;
export const rootAt = (n, t) => byName[n]?.root?.(t) || {p: [0, 0, 0], yaw: 0};
