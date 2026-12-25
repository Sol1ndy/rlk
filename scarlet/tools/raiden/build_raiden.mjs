// node tools/raiden/build_raiden.mjs [--resourcepack <rp>] [--datapack <pack root>] [--bundle <file without suffix>] [--phase 2|3] [--skin <png>]
// The models of 라이덴. --resourcepack: the item models, their texture, the entry in the item atlas, the shader include (the item shader itself: tools/scarlet_item.fsh, written by
// build_scarlet_rig.mjs). --datapack: data/rlk/function/raiden/** (rlk:raiden/show, rlk:raiden/hide: the models alone, no fight). --bundle: the same models for the viewer. --phase: only this phase; the
// functions stay as they are, since they are written for both together.
// Her body is the skin skin.png (64 x 64); --skin: another one, for a trial.
import fs from 'node:fs';
import path from 'node:path';
import {mesh, bakeParts, png} from './raiden_kit.mjs';
import {skinBody} from './raiden_skin.mjs';
import * as RIG from './raiden_rig.mjs';
import {writeShow} from './raiden_show.mjs';
const arg = n => { const i = process.argv.indexOf(n); return i < 0 ? null : process.argv[i + 1]; }, here = path.dirname(new URL(import.meta.url).pathname);
const TMP = arg('--resourcepack') ? null : fs.mkdtempSync(path.join(process.env.TMPDIR || '/tmp', 'raiden_')), rp = path.resolve(arg('--resourcepack') || TMP), only = arg('--phase'), assets = path.join(rp, 'assets/rlk');
const FILES = {2: ['raiden_p2_arm.mjs', 'raiden_p2_glaive.mjs', 'raiden_p2_arms.mjs', 'raiden_p2_hands.mjs', 'raiden_p2_halo.mjs', 'raiden_p2_body.mjs'], 3: ['raiden_p3_body.mjs', 'raiden_p3_disc.mjs', 'raiden_p3_arms.mjs', 'raiden_p3_blade.mjs']};
const report = [], done = {}, KEYS = 24, LOOK = {2: {shadow: 1.6, rounds: 3}, 3: {shadow: .7}};
for (const ph of [2, 3]) {
  if (only && +only !== ph) continue; if (!RIG['solve' + ph]) continue;
  const skin = arg('--skin') ? path.resolve(arg('--skin')) : 'skin.png', parts = skinBody(skin), scale = {}, got = {};
  // a module gives {parts: {name: mesh}, scale: {name: k}}; a mesh for a part of the body is laid over it
  for (const f of FILES[ph]) { const r = (await import(path.join(here, f))).models(ph, skin); for (const [n, q] of Object.entries(r.parts)) got[n] = got[n] ? mesh().add(got[n], q) : q; Object.assign(scale, r.scale || {}); }
  for (const [n, q] of Object.entries(got)) parts[n] = parts[n] ? mesh().add(parts[n], q) : q;
  const rest = RIG['solve' + ph](RIG['pose' + ph](0)), P = {};
  for (const [n, m] of Object.entries(parts)) { if (!rest[n]) { console.log(`!! part ${n} has no place in solve${ph}`); continue; } let k = scale[n]; if (!k) { const R = Math.max(...m.f.flatMap(f => f.P.flat().map(Math.abs))); k = R <= 1.35 ? 1 : R <= 2 ? 1.5 : R <= 2.7 ? 2 : 3; } P[n] = {mesh: m, scale: k}; }
  const tex = `rlk:raiden/p${ph}`, r = bakeParts(P, tex, {width: 768});
  fs.mkdirSync(path.join(assets, 'textures/raiden'), {recursive: true}); fs.writeFileSync(path.join(assets, `textures/raiden/p${ph}.png`), png(r.sheet.w, r.sheet.h, r.sheet.px));
  for (const d of ['models/item/raiden', 'items/raiden']) fs.rmSync(path.join(assets, d, `p${ph}`), {recursive: true, force: true});      // (a part that is no longer there leaves the pack too)
  for (const [n, m] of Object.entries(r.models)) for (const [d, j] of [['models/item/raiden', m], ['items/raiden', {model: {type: 'minecraft:model', model: `rlk:item/raiden/p${ph}/${n}`, tints: [{type: 'minecraft:constant', value: 0xF8FDFE}]}}]]) { const p = path.join(assets, d, `p${ph}`, n + '.json'); fs.mkdirSync(path.dirname(p), {recursive: true}); fs.writeFileSync(p, JSON.stringify(j)); }
  done[ph] = {models: r.models, scale: Object.fromEntries(Object.entries(P).map(([n, v]) => [n, v.scale]))};
  report.push(`phase ${ph}: ${Object.keys(P).length} parts, ${r.faces} faces, sheet ${r.sheet.w}x${r.sheet.h}, not flat by at most ${r.worst.toFixed(4)} b` + `\n  ` + Object.entries(r.models).map(([n, m]) => `${n} ${m.elements.length}`).join(', '));
}
if (!TMP) {
  // the entries in the list of item sprites (removed and pushed back, so that a second run changes nothing), and the include of the item shader
  const f = path.join(rp, 'assets/minecraft/atlases/items.json'), ids = Object.keys(done).map(ph => `rlk:raiden/p${ph}`);
  if (fs.existsSync(f)) { const a = JSON.parse(fs.readFileSync(f, 'utf8')); a.sources = a.sources.filter(s => !ids.includes(s.resource)); a.sources.push(...ids.map(resource => ({type: 'minecraft:single', resource}))); fs.writeFileSync(f, JSON.stringify(a, null, 2) + '\n'); }
  const g = path.join(assets, 'shaders/include/raiden.glsl'); fs.mkdirSync(path.dirname(g), {recursive: true}); fs.copyFileSync(path.join(here, 'raiden.glsl'), g);
}
if (arg('--datapack') && !only) report.push(writeShow(path.resolve(arg('--datapack')), Object.fromEntries(Object.entries(done).map(([ph, {models, scale}]) => [ph, {parts: Object.keys(models), scale, solve: f => RIG['solve' + ph](RIG['pose' + ph](f)), keys: KEYS, item: n => `rlk:raiden/p${ph}/${n}`, ...LOOK[ph]}]))) + ' functions');
console.log(report.join('\n'));
if (arg('--bundle')) {
  const V = path.join(here, 'viewer'), {bakeElements} = await import(path.join(V, 'bake.mjs')), {pack} = await import(path.join(V, 'pack.mjs')), out = [];
  for (const [ph, {models, scale}] of Object.entries(done)) { const S = Array.from({length: KEYS * (LOOK[ph].rounds || 1)}, (_, i) => RIG['solve' + ph](RIG['pose' + ph](i / KEYS))); out.push({id: 'p' + ph, rp, parts: Object.entries(models).map(([n, m]) => { const v = S[0][n], k = scale[n]; return {name: n, t: v.t, q: v.q, s: v.s.map(x => x * k), mark: true, quads: bakeElements(m.elements, () => m.textures[0]), keys: S.map(s => [...s[n].t, ...s[n].q, ...s[n].s.map(x => x * k)])}; })}); }
  pack(out, arg('--bundle'));
}
if (TMP) fs.rmSync(TMP, {recursive: true, force: true});
