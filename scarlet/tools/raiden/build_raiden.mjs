// node tools/raiden/build_raiden.mjs [--resourcepack <rp>] [--datapack <pack root>] [--bundle <file without suffix>] [--phase 1|2|3] [--skin <png>]
// The models of 라이덴. --resourcepack: the item models, their texture, the entry in the item atlas, the shader include (the item shader itself: tools/scarlet_item.fsh, written by
// build_scarlet_rig.mjs). --datapack: data/rlk/function/raiden/** (rlk:raiden/show, rlk:raiden/hide: the models alone, no fight). --bundle: the same models for the viewer (phase 1 only with --phase 1: the page shows the armour). --phase: only this phase; the
// functions stay as they are, since they are written for all of them together. Phase 1 stands in the guard of her clips (raiden_clips.mjs): as long as there are none, it has models but no functions.
// Phases 2 and 3 have parts with several models (drum_s0 .. gh_r_plant, pa1_ha_rest .. pa3_ha_palm): all are written, the show and the bundle use those of the stance; the parts of the same look without a state get no model, nor does a state that is the part as it is (…_whole).
// Her body is the skin skin.png (64 x 64); --skin: another one, for a trial.
import fs from 'node:fs';
import path from 'node:path';
import {bakeParts, png} from './raiden_kit.mjs';
import {assemble, STATES, AT_REST, MORE} from './raiden_parts.mjs';
import {FACES} from './raiden_skin.mjs';
import * as RIG from './raiden_rig.mjs';
import {writeShow} from './raiden_show.mjs';
import {POINT} from './raiden_rift3.mjs';
import {bakeElements} from './viewer/bake.mjs';
const arg = n => { const i = process.argv.indexOf(n); return i < 0 ? null : process.argv[i + 1]; }, here = path.dirname(new URL(import.meta.url).pathname);
const TMP = arg('--resourcepack') ? null : fs.mkdtempSync(path.join(process.env.TMPDIR || '/tmp', 'raiden_')), rp = path.resolve(arg('--resourcepack') || TMP), only = arg('--phase'), assets = path.join(rp, 'assets/rlk');
const report = [], done = {}, KEYS = 24, LOOK = {1: {shadow: .5, keys: 11}, 2: {shadow: 1.6, rounds: 3}, 3: {shadow: .7}}, keysOf = ph => LOOK[ph].keys || KEYS;
// where the parts stand at the place f of the loop (0..1). Phase 1: one breath of her guard (56 ticks: 11 keys)
const CLIP = fs.existsSync(path.join(here, 'raiden_clips.mjs')) ? await import('./raiden_clips.mjs').then(m => m.CLIPS, e => (console.log(`!! raiden_clips.mjs does not load (${e.message}): phase 1 without functions`), null)) : null;
const SOLVE = {1: CLIP && (f => { const c = CLIP.idle; return c.sample(f * c.len % c.len); }), 2: f => RIG.solve2(RIG.pose2(f)), 3: f => RIG.solve3(RIG.pose3(f))};
// a part with several models (raiden_parts.mjs STATES): its state of the stance stands where the part stands, and the show and the viewer draw that one instead of the part
for (const [ph, at] of Object.entries(AT_REST)) { const f0 = SOLVE[ph]; SOLVE[ph] = f => { const o = f0(f); for (const [n, from] of Object.entries(at)) o[n] = o[from.find(p => o[p])]; return o; }; }
const isState = (ph, n) => !!MORE[ph]?.[n] || Object.entries(STATES[ph] || {}).some(([p, L]) => L.some(s => n === `${p}_${s}`)), bare = (ph, n) => !!(STATES[ph] || {})[n], shown = (ph, n) => (isState(ph, n) ? !!AT_REST[ph]?.[n] : !bare(ph, n));
for (const ph of [1, 2, 3]) {
  if (only && +only !== ph) continue;
  const skin = arg('--skin') ? path.resolve(arg('--skin')) : 'skin.png', rest = SOLVE[ph] && SOLVE[ph](0), P = await assemble(ph, skin);
  for (const n of Object.keys(P)) if (bare(ph, n) || n.endsWith('_whole')) delete P[n]; else if (rest && !rest[n] && !isState(ph, n)) { console.log(`!! part ${n} has no place in phase ${ph}`); delete P[n]; }
  const parts = Object.keys(P);
  if (ph === 1) for (const f of Object.keys(FACES)) P['head_' + f] = (await assemble(ph, skin, f)).head;      // (her other faces: the head's display changes its item to one of them, build_raiden_rig.mjs face/*)
  const tex = `rlk:raiden/p${ph}`, r = bakeParts(P, tex, {width: ph === 2 ? 1536 : 768});      // (the widths with which all item pictures of the pack fit into one of 4096 x 4096: tools/dev/atlas_px.py)
  if (ph === 3) r.models.blade_point = {...r.models.blade, elements: r.models.blade.elements.filter(e => bakeElements([e], () => null)[0].pos.every(p => p[1] * P.blade.scale * RIG.P3.k > POINT - .13))};      // (the point of the sword alone, with the same picture: it hangs out of a vortex, raiden_rift3.mjs)
  fs.mkdirSync(path.join(assets, 'textures/raiden'), {recursive: true}); fs.writeFileSync(path.join(assets, `textures/raiden/p${ph}.png`), png(r.sheet.w, r.sheet.h, r.sheet.px));
  for (const d of ['models/item/raiden', 'items/raiden']) fs.rmSync(path.join(assets, d, `p${ph}`), {recursive: true, force: true});      // (a part that is no longer there leaves the pack too)
  for (const [n, m] of Object.entries(r.models)) for (const [d, j] of [['models/item/raiden', m], ['items/raiden', {model: {type: 'minecraft:model', model: `rlk:item/raiden/p${ph}/${n}`, tints: [{type: 'minecraft:constant', value: 0xF8FDFE}]}}]]) { const p = path.join(assets, d, `p${ph}`, n + '.json'); fs.mkdirSync(path.dirname(p), {recursive: true}); fs.writeFileSync(p, JSON.stringify(j)); }
  done[ph] = {models: Object.fromEntries(parts.map(n => [n, r.models[n]])), scale: Object.fromEntries(Object.entries(P).map(([n, v]) => [n, v.scale]))};
  report.push(`phase ${ph}: ${Object.keys(P).length} parts, ${r.faces} faces, sheet ${r.sheet.w}x${r.sheet.h}, not flat by at most ${r.worst.toFixed(4)} b` + `\n  ` + Object.entries(r.models).map(([n, m]) => `${n} ${m.elements.length}`).join(', '));
}
if (!TMP) {
  // the entries in the list of item sprites (only those that are not there yet, so that a second run changes nothing), and the include of the item shader
  const f = path.join(rp, 'assets/minecraft/atlases/items.json'), ids = Object.keys(done).map(ph => `rlk:raiden/p${ph}`);
  if (fs.existsSync(f)) { const a = JSON.parse(fs.readFileSync(f, 'utf8')); const add = ids.filter(id => !a.sources.some(s => s.resource === id)); if (add.length) { a.sources.push(...add.map(resource => ({type: 'minecraft:single', resource}))); fs.writeFileSync(f, JSON.stringify(a, null, 2) + '\n'); } }
  const g = path.join(assets, 'shaders/include/raiden.glsl'); fs.mkdirSync(path.dirname(g), {recursive: true}); fs.copyFileSync(path.join(here, 'raiden.glsl'), g);
}
if (arg('--datapack') && !only) report.push(writeShow(path.resolve(arg('--datapack')), Object.fromEntries(Object.entries(done).filter(([ph]) => SOLVE[ph]).map(([ph, {models, scale}]) => [ph, {parts: Object.keys(models).filter(n => shown(ph, n)), scale, solve: SOLVE[ph], keys: keysOf(ph), item: n => `rlk:raiden/p${ph}/${n}`, ...LOOK[ph]}]))) + ' functions');
console.log(report.join('\n'));
if (arg('--bundle')) {
  const V = path.join(here, 'viewer'), {pack} = await import(path.join(V, 'pack.mjs')), out = [];
  for (const [ph, {models, scale}] of Object.entries(done)) { if (!SOLVE[ph] || (+ph === 1 && !only)) continue; const S = Array.from({length: keysOf(ph) * (LOOK[ph].rounds || 1)}, (_, i) => SOLVE[ph](i / keysOf(ph))); out.push({id: 'p' + ph, rp, parts: Object.entries(models).filter(([n]) => shown(ph, n)).map(([n, m]) => { const v = S[0][n], k = scale[n]; return {name: n, t: v.t, q: v.q, s: v.s.map(x => x * k), mark: true, quads: bakeElements(m.elements, () => m.textures[0]), keys: S.map(s => [...s[n].t, ...s[n].q, ...s[n].s.map(x => x * k)])}; })}); }
  pack(out, arg('--bundle'));
}
if (TMP) fs.rmSync(TMP, {recursive: true, force: true});
