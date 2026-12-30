// The clips of the story scenes for the actor (the player's figure).
// tools/story/clips/<file>.json says how long each one is; op_<file>.mjs moves the figure:
//   export default (KIT, LEN) => ({op_x: {build: tr => {…}, start, back, cuts, slides, steps, handback, far, …}, …})
// KIT = the helpers of clips.mjs and lib.mjs. `far: true` lifts the limits on how far the figure may go from its place (falls, long walks). A clip nobody
// has written, or whose file does not load, stands in the stance of play with the sword on the back.
import fs from 'node:fs';
import {KIT as CLIPKIT, IDLE_CHANNELS} from './clips.mjs';
import * as LIB from './lib.mjs';
export const FILES = ['a', 'b1', 'b2', 'de', 'e', 'c1', 'c2', 'c4', 'f1', 'f2', 'h1', 'h2', 'i', 'j'];
export const CONTRACT = {};
for (const f of FILES) Object.assign(CONTRACT, JSON.parse(fs.readFileSync(new URL(`../../story/clips/${f}.json`, import.meta.url), 'utf8')).av || {});
const LEN = Object.fromEntries(Object.entries(CONTRACT).map(([n, c]) => [n, c[0]]));
export const KIT = {...LIB, ...CLIPKIT, IDLE_CHANNELS};
const defs = {};
for (const f of FILES) {
  if (!fs.existsSync(new URL(`./op_${f}.mjs`, import.meta.url))) continue;
  try { for (const [n, d] of Object.entries((await import(`./op_${f}.mjs`)).default(KIT, LEN))) { if (!LEN[n]) throw new Error(`no clip ${n} in tools/story/clips`); defs[n] = d; } }
  catch (e) { if (process.env.RLK_STRICT) throw e; console.log(`note: op_${f}.mjs does not load: ${e.message}`); }
}
const still = {build: tr => tr.at(0, CLIPKIT.PLAY_EASY, 'l'), back: 0, slow: null, placeholder: true};
export const OP = Object.keys(CONTRACT).map(n => ({id: n, len: LEN[n], handback: [], ...(defs[n] || still)}));
