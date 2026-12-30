// Display-entity rig of 홍련 (Scarlet, the special boss; S:hr/PLAN.md §2, contract S:hr/contract.md §3.2, frozen table
// tools/mboss_scarlet/api.py §6-§7). S2c (11-05): the body wears the user's own Minecraft skin (tools/scarlet_skin.mjs, the
// user's request "마인크래프트 스킨을 이용해서 만들라고. 아를이나 라이덴처럼"). S2d (11-05, "팔다리가 너무 기괴하게 긴데 그냥
// 플레이어 크기랑 똑같게해"): her body is the player avatar's (scarlet_geometry.mjs: the avatar's boxes and skin faces, its slim
// arms, display scale 1; scarlet_pose.mjs: the avatar's skeleton, head top 2.00 b) and every clip is retargeted per sample
// (scarlet_retarget.mjs: angles kept, translations scaled, contacts kept: feet, knees, hands, the lying back, the seat). The
// hat, the strings, the sash tails, the sword, the scabbard, the cup and the bottle stay S2a's own shapes in S2c's colours,
// resized to the new body. Built on the shared RIGLIB (mboss_rig_compile.mjs, mboss_rig_clips.mjs, mboss_model_lib.mjs,
// mboss_shape_lib.mjs, mboss_paint_lib.mjs, mboss_rig_math.mjs, all unchanged). API note: tools/scarlet_rig_api.md.
//
// node tools/build_scarlet_rig.mjs --resourcepack <unpacked RP> [--datapack <dp>] [--no-paint] [--allow-steps] [--allow-missing]
//                                  [--debug-dp <scratch dir> [--debug-clips a,b | all] [--debug-step N]] [--mutual-allow]
//
// Writes (owned, rebuilt from scratch on every run)
//   DP  data/rlk/function/boss/scarlet/rig/**
//   RP  assets/rlk/textures/mboss/scarlet/*, assets/rlk/models/item/mboss/scarlet/*, assets/rlk/items/mboss/scarlet/* and the
//       items-atlas entries rlk:mboss/scarlet/* (filter-then-push by id); incl. the user's skin rlk:mboss/scarlet/skin (the
//       embedded PNG bytes, unchanged), the ghost texture rlk:mboss/scarlet/ghost and the item / thrown-sword model
//       rlk:mboss/scarlet/item_sword (api.ITEM_MODEL)
//   tools/scarlet_rig_manifest.json (the stub's schema + transforms, models, budgets, sprites; api.check_manifest passes)
// Clips: the 39 owned by S2a from tools/scarlet_clips.mjs; the 8 cinematic clips from S2b's tools/scarlet_cine.mjs when it
// exists (export CLIPS: the eight clip objects in the scarlet_clips format), else scarlet_clips.CINE_PLACEHOLDER.
// The build throws on: a part / blade tip / scabbard tip / brim below the floor at any compiled tick, a clip / event / loop
// that differs from the contract, a rotation above 120 degrees per tick or per key, the blade inside her body at a clip event,
// a correction guard planned at its bound, a contract dimension (api HEIGHT / HAT_TOP / BRIM_D / SWORD_LEN / SCABBARD_LEN /
// ITEM_SWORD_LEN / ITEM_SWORD_SCALE, the registry hit box) that differs from the built rig, the atlas over 0.15 M px, more than
// 6 500 elements at rest, a model outside -16..32, a damaged embedded skin (--allow-steps turns the motion checks into warnings
// while authoring; --allow-missing builds stand-ins for clips not authored yet).
import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import {execFileSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
import {PART_NAMES, PART_SCALE, PART_BRIGHT, DEFAULT_MODEL, HAND_MODELS, FACE_MODELS, PHASE_MODELS, BLADE_MODELS, ghostOf, TINTS, allModels,
  ITEM_SWORD, ICON, HIDDEN, SKIN, SKIN_REGIONS, SKIN_MAP, FACE_FX, SWORD, SCAB, HAT, STRINGS, SASH, CUP, BOTTLE, MODEL_SCALE, BODY_SPECS, stringPoints} from './scarlet_geometry.mjs';
const SWORD_BLADE = [SWORD.bladeLo, SWORD.tip];
import {scarletSprites, paintScarlet, spriteId, PAINT_ROLES, TEX_DIR} from './scarlet_paint.mjs';
import {SKIN_B64, SKIN_BYTES, SKIN_SHA1} from './scarlet_skin.mjs';
import {solve, toDisplay, fromDisplay, setModels, worldPoints, modelOn, boxDepth, HIP_Y, SK, GUARD_BOUND, GUARD_SLOPE, CORE, minY, hullOf, freeBlade, dirBE, bladeQ, HAT_FLOOR_HOLD,
  CLEAR_GUARDS, CLEAR_GATE, FIST_AXIS, HILT_AXIS, GUARD_RIM,
  BOX, ARM_REACH} from './scarlet_pose.mjs';
import {retarget, overlay, refCore, hatSwitches, bladeChannels, setHatFace, faceSpot, PATCHES, HAT_REST, HAT_FLIGHTS, SUPPORTS, S_LEG, S_ARM, S_SCAB, K_ARC,
  IAI_DELTA, ASIDE, hipDirChannels, SHEATHE} from './scarlet_retarget.mjs';
import {CLIPS as AUTHORED, CINE_PLACEHOLDER, accumulate, sampleClip, DEFAULT_POSE, H_POSE} from './scarlet_clips.mjs';
import {createRigCompiler, createRigFollow, nbt, written, interp, shown, summonPart, summonShadow, cullOverhang} from './mboss_rig_compile.mjs';
const FACE_BODY = '@e[tag=rlk_body,limit=1]';      // the RIGLIB look target of rig/face/player and rig/face/track
import {qAngle, len, sub, add, rot, mul, q, times, unit, cross, dot, perp, basisQ} from './mboss_rig_math.mjs';

const here = path.dirname(fileURLToPath(import.meta.url));
const arg = n => { const i = process.argv.indexOf(n); return i < 0 ? null : process.argv[i + 1]; };
const flag = n => process.argv.includes(n);
const dp = path.resolve(arg('--datapack') || path.join(here, '..'));
const rp = arg('--resourcepack') && path.resolve(arg('--resourcepack'));
if (!rp) throw new Error('--resourcepack <unpacked pack> is required');
const put = (p, s) => { fs.mkdirSync(path.dirname(p), {recursive: true}); fs.writeFileSync(p, s.endsWith('\n') ? s : s + '\n'); };
const json = (p, o) => put(p, JSON.stringify(o, null, 1));
const t0 = Date.now();
const NS = 'rlk:boss/scarlet/rig';
const rigDir = path.join(dp, 'data/rlk/function/boss/scarlet/rig');
// (the functions are written when all checks have passed: a build that fails leaves the rig as it was)
const files = new Map(), fn = (n, lines) => files.set(path.join(rigDir, n + '.mcfunction'), (Array.isArray(lines) ? lines : [lines]).join('\n'));
const OBJ = 'hrRig';

// ---- contract (api.py itself: api.stub_manifest(), the stub file's generator) -------------------------------------------------
const STUB = JSON.parse(execFileSync('python3', ['-c', 'import json, sys; sys.path.insert(0, "tools"); from mboss_scarlet import api; ' +
  'm = api.stub_manifest(); m["_api"] = {k: getattr(api, k, None) for k in ("HEIGHT", "HAT_TOP", "BRIM_D", "SWORD_LEN", "SCABBARD_LEN", "SHADOW_R", ' +
  '"ITEM_SWORD_LEN", "ITEM_SWORD_SCALE")}; m["_api"]["FORM"] = {k: [api.glow_tint(c, g), b] for k, (c, b, g) in api.FORM_TINT.items()}; m["_api"]["BOSS"] = {"scale": api.BOSS["scale"], "hit": api.BOSS["hit"]}; ' +
  'print(json.dumps(m, ensure_ascii=False))'], {cwd: path.join(here, '..'), encoding: 'utf8'}));
const API = STUB._api; delete STUB._api;
if (JSON.stringify(STUB.parts.map(p => p.name)) !== JSON.stringify(PART_NAMES)) throw new Error('parts differ from the contract');
// the cinematic clips (H2c's tools/scarlet_cine.mjs; the 11-11 rebuild, hr_design.md §4.1): the module states the contract it was
// authored to (CONTRACT: name -> {len, events}) and the builder cross-checks it against api.py's rows (H1's): a clip authored to
// another length or another event tick is an error here, not a silent placeholder
const CINE_FILE = path.join(here, 'scarlet_cine.mjs');
const cineMod = fs.existsSync(CINE_FILE) ? await import('./scarlet_cine.mjs') : null;
// the clips of the story scenes (tools/scarlet_op.mjs): their lengths come from the contract itself, so they need no second table to check against
const opMod = await import('./scarlet_op.mjs');
const rootAt = (n, t) => (opMod.has(n) ? opMod.rootAt(n, t) : cineMod?.rootAt?.(n, t) ?? null);
const FIGHT_OWNERS = ['S2a', 'H1'], CINE_OWNERS = ['S2b', 'H2'];
const CONTRACT = STUB.clips;                    // {name: {id, len, loop, events, owner}}
if (cineMod && cineMod.CONTRACT) {
  const evs = e => JSON.stringify(Object.entries(e).sort((x, y) => (x[0] < y[0] ? -1 : 1)));
  const bad = Object.entries(cineMod.CONTRACT).filter(([n, w]) => !CONTRACT[n] || CONTRACT[n].len !== w.len || evs(CONTRACT[n].events) !== evs(w.events) || !CINE_OWNERS.includes(CONTRACT[n].owner));
  if (bad.length) throw new Error(`scarlet_cine.mjs CONTRACT differs from api.py: ${bad.map(([n, w]) => `${n} (cine ${w.len} t ${JSON.stringify(w.events)} / api ${CONTRACT[n] ? `${CONTRACT[n].len} t ${JSON.stringify(CONTRACT[n].events)} owner ${CONTRACT[n].owner}` : 'no such clip'})`).join('; ')}`);
}
const CLIP_NAMES = Object.keys(CONTRACT).sort((a, b) => CONTRACT[a].id - CONTRACT[b].id);
const LOOKS = STUB.looks;
const ANCHORS = STUB.anchors;

// ---- ids, UUIDs, tags --------------------------------------------------------------------------------------------------------
const UUID_HI = [0x524c4b4d | 0, 0x48524400 | 0, 0x80000000 | 0];
const NN = n => (n === 'shadow' ? STUB.shadow.nn : PART_NAMES.indexOf(n));
const uuidOf = n => STUB.uuid.replace('{:02x}', NN(n).toString(16).padStart(2, '0'));
if (uuidOf('cup') !== STUB.parts[27].uuid || uuidOf('shadow') !== STUB.shadow.uuid) throw new Error('UUID scheme differs from the contract');
const uuidInts = n => [...UUID_HI, NN(n)];
const itemId = m => `rlk:mboss/scarlet/${m}`;
const TAGS = n => ['rlk_room', 'rlk_mb_aux', 'rlk_mb_part', 'rlk_hr_part', 'rlk_hr_' + n];
const SHADOW_TAGS = STUB.shadow.tags;
const CULL = {width: 8, height: 8}, VIEW_RANGE = 2;
// a part's other model (the face's blink, a hand that opens): through the item slot, not `data modify`: an NBT edit makes the client start the part's
// glide again from where it stands, so a blink during a turn of the head left the face behind the head for some ticks (12-22f)
const swap = (n, model) => `item modify entity ${uuidOf(n)} contents {type:"minecraft:set_components",components:{"minecraft:item_model":"${itemId(model)}"}}`;

// ---- resource pack: models, items, sprites, atlas ----------------------------------------------------------------------------
const models = allModels();
setModels(models);
const assets = path.join(rp, 'assets/rlk');
const modelDir = path.join(assets, 'models/item/mboss/scarlet'), itemDir = path.join(assets, 'items/mboss/scarlet');
for (const d of [modelDir, itemDir]) fs.rmSync(d, {recursive: true, force: true});
const sprites = scarletSprites();
if (!flag('--no-paint')) paintScarlet(rp, sprites);
// the user's skin: the embedded bytes unchanged (paintSpriteSet drops it with the stale files; written again here) and its
// items-atlas entry (filter-then-push by id: removed with the stale ids above, pushed back at the end)
const SKIN_ID = spriteId('skin');
{
  const bytes = Buffer.from(SKIN_B64, 'base64');
  if (bytes.length !== SKIN_BYTES || crypto.createHash('sha1').update(bytes).digest('hex') !== SKIN_SHA1) throw new Error('scarlet_skin.mjs: the embedded skin is damaged');
  if (bytes.readUInt32BE(16) !== 64 || bytes.readUInt32BE(20) !== 64) throw new Error('scarlet_skin.mjs: the skin is not 64 x 64');
  fs.mkdirSync(path.join(rp, TEX_DIR), {recursive: true});
  fs.writeFileSync(path.join(rp, TEX_DIR, 'skin.png'), bytes);
  const atlasPath = path.join(rp, 'assets/minecraft/atlases/items.json');
  const atlas = JSON.parse(fs.readFileSync(atlasPath, 'utf8'));
  atlas.sources = atlas.sources.filter(s => (s.sprite || s.resource) !== SKIN_ID);
  atlas.sources.push({type: 'minecraft:single', resource: SKIN_ID});
  fs.writeFileSync(atlasPath, JSON.stringify(atlas, null, 2) + '\n');
}
// item_sword: the vanilla handheld display transforms (the model lies on the diagonal like a vanilla sword), a gui icon, flat
// on the ground, upright in a frame; display scale 1.5 in an item_display (item_display "none") = the rig's size
const ITEM_DISPLAY = {
  thirdperson_righthand: {rotation: [0, -90, 55], translation: [0, 4, .5], scale: [.62, .62, .62]},
  thirdperson_lefthand: {rotation: [0, 90, -55], translation: [0, 4, .5], scale: [.62, .62, .62]},
  firstperson_righthand: {rotation: [0, -90, 25], translation: [1.13, 3.2, 1.13], scale: [.5, .5, .5]},
  firstperson_lefthand: {rotation: [0, 90, -25], translation: [1.13, 3.2, 1.13], scale: [.5, .5, .5]},
  gui: {rotation: [0, 0, 0], translation: [0, 0, 0], scale: [.9, .9, .9]},
  ground: {rotation: [90, 0, 0], translation: [0, 1.5, 0], scale: [.55, .55, .55]},
  fixed: {rotation: [0, 180, 0], translation: [0, 0, 0], scale: [.9, .9, .9]},
  head: {rotation: [0, 180, 0], translation: [0, 13, 7], scale: [1, 1, 1]},
};
// F-I (HR-03): the slot icon item_sword_icon (scarlet_geometry ICON, drawn in GUI px) and the contexts that show it instead of
// the rig model: the inventory / hotbar / codex screens (gui), an item frame (fixed) and the dropped item (ground) - the
// vanilla generated item's transforms (gui as drawn, upright in a frame, half size and bobbing on the ground); the hands
// and item_display "none" keep item_sword
const ICON_CONTEXTS = ['gui', 'fixed', 'ground'];
const ICON_DISPLAY = {
  gui: {rotation: [0, 0, 0], translation: [0, 0, 0], scale: [1, 1, 1]},
  fixed: {rotation: [0, 180, 0], translation: [0, 0, 0], scale: [1, 1, 1]},
  ground: {rotation: [0, 0, 0], translation: [0, 2, 0], scale: [.5, .5, .5]},
};
// the item shader with her glowing body in it (scarlet_item.vsh / .fsh: the game's own files and the lines marked rlk): the lamps' shade would
// turn the one-colour body into a grey box doll. Without it (an older pack, a shader mod) the forms keep their colours, shaded as items are
for (const x of ['vsh', 'fsh']) put(path.join(rp, 'assets/minecraft/shaders/core/item.' + x), fs.readFileSync(path.join(here, 'scarlet_item.' + x), 'utf8').trimEnd());
const usedSprites = new Set();
for (const [name, els] of Object.entries(models)) {
  const used = [...new Set(els.flatMap(e => Object.values(e.faces).map(f => f.texture.slice(1))))].sort();
  const tex = {};
  for (const u of used) { if (u !== 'skin' && !sprites[u]) throw new Error(`model ${name}: unknown sprite ${u}`); tex[u] = spriteId(u); usedSprites.add(u); }
  // a model with no faces (empty, the calm face and its twin) takes the particle of its kind (the ghost twin the ghost texture)
  const m = {ambientocclusion: false, textures: {...tex, particle: tex[used[0]] || spriteId(name.endsWith('_g') ? 'ghost' : 'lacquer')}, elements: els};
  if (name === 'item_sword') m.display = ITEM_DISPLAY;
  if (name === 'item_sword_icon') { m.display = ICON_DISPLAY; m.gui_light = 'front'; }     // lit flat in the slot like a vanilla item
  json(path.join(modelDir, name + '.json'), m);
  let def = {type: 'minecraft:model', model: 'rlk:item/mboss/scarlet/' + name};
  if (TINTS[name] !== undefined) def.tints = [{type: 'minecraft:constant', value: TINTS[name]}];
  // the glowing twins take the colour of the form she is in (look/form/<v> writes it on every part)
  if (name.endsWith('_g')) def.tints = [{type: 'minecraft:custom_model_data', index: 0, default: API.FORM.ghost[0]}];
  if (name === 'item_sword') def = {type: 'minecraft:select', property: 'minecraft:display_context',
    cases: [{when: ICON_CONTEXTS, model: {type: 'minecraft:model', model: 'rlk:item/mboss/scarlet/item_sword_icon'}}], fallback: def};
  json(path.join(itemDir, name + '.json'), {model: def});
}
const unused = [...Object.keys(sprites), 'skin'].filter(n => !usedSprites.has(n));
if (unused.length) throw new Error(`painted but unused sprites: ${unused.join(', ')}`);
const ledger = {skin: 64 * 64}; let atlasPx = 64 * 64;
for (const [n, [w, h]] of Object.entries(sprites)) {
  if (w > 512 || h > 1024 || w % 16 || h % 16) throw new Error(`sprite ${n} ${w}x${h}: sides multiples of 16`);
  ledger[n] = w * h; atlasPx += w * h;
}
const ATLAS_BUDGET = 150000;
if (atlasPx > ATLAS_BUDGET) throw new Error(`atlas ${atlasPx} px > ${ATLAS_BUDGET}`);
// the ghost twins use only the ghost texture
for (const [n, els] of Object.entries(models)) if (n.endsWith('_g') && els.some(e => Object.values(e.faces).some(f => f.texture !== '#ghost'))) throw new Error(`ghost model ${n}: a face not textured ghost`);
// elements shown at rest (every part's default model; normal form); the ghost form has the same geometry
const ecount = m => (models[m] || []).length;
const ELEMENTS = {normal: PART_NAMES.reduce((a, n) => a + ecount(DEFAULT_MODEL[n]), 0)};
ELEMENTS.ghost = PART_NAMES.reduce((a, n) => a + ecount(ghostOf(DEFAULT_MODEL[n])), 0);
const EL_BUDGET = 6500;
for (const [f, n] of Object.entries(ELEMENTS)) if (n > EL_BUDGET) throw new Error(`form ${f}: ${n} elements at rest > ${EL_BUDGET}`);

// ---- clips: contract + authored motion (S2a) + the cinematic clips (S2b's scarlet_cine.mjs, else the placeholder) -----------
// HR rebuild (11-11, hr_design §5.1 / §8.3): the contract's owners 'S2a' / 'H1' are the fight clips of scarlet_clips.mjs (lane
// H1c authors the 12 new ones), 'S2b' / 'H2' the cinematic clips of scarlet_cine.mjs (lane H2c). While a lane's clips have not
// landed, a cinematic clip the file does not author at the contract's length (a stale 11-06 clip, a missing one) is built
// from scarlet_clips.CINE_PLACEHOLDER (a static pose of the contract length) and a cinematic clip the contract no longer has
// is ignored; both are printed and the manifest marks every placeholder clip.
const cineNames = Object.keys(CONTRACT).filter(n => CINE_OWNERS.includes(CONTRACT[n].owner));
const lastKey = c => c.keys[c.keys.length - 1][0];
const cineAuthored = [...(cineMod ? cineMod.CLIPS : []), ...opMod.CLIPS].filter(c => c);
const CINE_STALE = cineAuthored.filter(c => !cineNames.includes(c.name) || (!c.placeholder && lastKey(c) !== CONTRACT[c.name].len)).map(c => c.name);
const cineOk = cineAuthored.filter(c => !CINE_STALE.includes(c.name));
const CINE_FALLBACK = CINE_PLACEHOLDER.filter(c => cineNames.includes(c.name) && !cineOk.some(a => a.name === c.name));
const CINE = [...cineOk, ...CINE_FALLBACK];
const CINE_SOURCE = cineMod ? 'tools/scarlet_cine.mjs' + (CINE_FALLBACK.length ? ` + ${CINE_FALLBACK.length} placeholder(s)` : '') : 'placeholder (scarlet_clips.CINE_PLACEHOLDER)';
if (CINE_STALE.length) console.log(`note: cinematic clips of scarlet_cine.mjs not used (not in the contract, or not its length): ${CINE_STALE.join(', ')}`);
if (JSON.stringify(CINE.map(c => c.name).sort()) !== JSON.stringify([...cineNames].sort())) throw new Error(`cinematic clips ${CINE.map(c => c.name)} != the contract's cinematic clips ${cineNames}`);
for (const c of AUTHORED) if (!FIGHT_OWNERS.includes(CONTRACT[c.name]?.owner)) throw new Error(`clip ${c.name}: not a fight clip of the contract (owner S2a / H1)`);
const byName = Object.fromEntries([...AUTHORED, ...CINE].map(c => [c.name, c]));
const missing = CLIP_NAMES.filter(n => !byName[n]);
if (missing.length && !flag('--allow-missing')) throw new Error(`clips not authored: ${missing.join(', ')}`);
const PLACEHOLDERS = CLIP_NAMES.filter(n => byName[n]?.placeholder);
if (PLACEHOLDERS.length) console.log(`note: placeholder clips (a static pose of the contract length): ${PLACEHOLDERS.join(', ')}`);
const CLIPS = CLIP_NAMES.map(n => {
  const k = CONTRACT[n], a = byName[n] || {keys: [[0, {}], [k.len, {}]], note: 'stand-in (not authored)'};
  const keys = a.placeholder ? [[0, a.keys[0][1], 'io'], [k.len, a.keys[0][1], 'io']] : a.keys;
  const c = {...a, keys, name: n, id: k.id, len: k.len, loop: k.loop, events: k.events, owner: k.owner};
  if (c.keys[0][0] !== 0 || c.keys[c.keys.length - 1][0] !== c.len) throw new Error(`clip ${n}: keys must run 0..${c.len} (got ${c.keys[0][0]}..${c.keys[c.keys.length - 1][0]})`);
  c.keys.forEach(([t], i) => { if (i && t <= c.keys[i - 1][0]) throw new Error(`clip ${n}: keys not increasing at ${t}`); });
  if (a.events && JSON.stringify(a.events) !== JSON.stringify(k.events)) throw new Error(`clip ${n}: authored events differ from the contract`);
  return c;
});

// ---- per-clip solve (S2d: sample -> refCore (S2a's contact truth) -> retarget -> overlay -> solve) ---------------------------------
// The correction guards (scarlet_pose.mjs GUARD_BOUND: the floor guards of the scabbard / hat / strings / sash, the planted-feet
// drop, the hip scabbard's closeY, the lying incline / chin tip / rock, the reach assists, the blade push / turn, the prop
// closure, the back hat's head clearance) are planned over the whole clip so no value changes faster than its GUARD_SLOPE per
// tick (a dilation of the measured values, circular for loops; the vector guards keep the direction of the tick that set the
// maximum); pass 2 applies the plan; a guard that needed more than planned re-plans from both passes (pass 3).
const baseOf = c => c.base || DEFAULT_POSE;
const gv = v => (v == null ? 0 : typeof v === 'number' ? v : v.v);
function planOf(passes, c) {
  const N = passes[0].length, loop = c.loop && c.loop[1] === c.len, period = c.len;
  const dist = (a, b) => { const d = Math.abs(a - b); return loop ? Math.min(d, period - d) : d; };
  const names = new Set(passes.flatMap(fr => fr.flatMap(f => Object.keys(f.o._guard))));
  const plan = Array.from({length: N}, () => ({}));
  for (const n of names) {
    const slope = GUARD_SLOPE[n.replace(/[+-]$/, '')] ?? 22;
    const vals = Array.from({length: N}, (_, t) => { let best = null; for (const fr of passes) { const v = fr[t].o._guard[n]; if (v != null && (!best || gv(v) > gv(best))) best = v; } return best; });
    const a = vals.map(gv);
    if (!a.some(x => x > 1e-6)) continue;
    const m = new Array(N).fill(0), arg = new Array(N).fill(-1);
    for (let t = 0; t < N; t++) {
      for (let k = 0; k < N; k++) { const v = a[k] - slope * dist(k, t); if (v > m[t] + 1e-12) { m[t] = v; arg[t] = k; } }
      if (m[t] > 1e-6) plan[t][n] = typeof vals[arg[t]] === 'object' ? {v: m[t], dir: vals[arg[t]].dir} : m[t];
    }
    // V1 (HR-47): the clear guards (scarlet_pose.mjs 9b) are planned as one direction per tick, chosen over the whole clip by least
    // cost (Viterbi): each tick's rigid move from none along each of 16 directions (the solver's table `tab`, b; -1 = none within
    // the bound), each direction's move dilated by the slope (so it grows and shrinks smoothly), its preference cost (the front
    // first, behind her head dearest), + 0.5 b + the bound where the direction cannot clear (its move not spread), +0.6 b where a pass's planned push along it failed
    // (`bad`), and 2 x the change of the push between ticks (cm in the torso frame): the hand takes one way round her head and keeps
    // it while it holds, and changes way only where it must (a jodan held behind the head, then the strike in front of it)
    if (CLEAR_GUARDS.includes(n)) {
      for (let t = 0; t < N; t++) delete plan[t][n];
      const rows = Array.from({length: N}, (_, t) => { for (let k = passes.length - 1; k >= 0; k--) { const v = passes[k][t].o._guard[n]; if (v && v.tab) return v.tab; } return null; });
      const ref = rows.find(r => r);
      if (!ref) continue;
      const K = ref.length, B = GUARD_BOUND[n.replace(/[+-]$/, '')], need = rows.map(r => (r ? r.map(x => (x[0] < 0 ? 0 : x[0] * 100)) : new Array(K).fill(0)));
      const bad = Array.from({length: N}, (_, t) => passes.slice(1).map(fr => fr[t].o._guard[n]?.bad).filter(Boolean));
      const MAG = Array.from({length: N}, () => new Array(K).fill(0));
      for (let i = 0; i < K; i++) for (let t = 0; t < N; t++) { let m = 0; for (let k = 0; k < N; k++) { const v = need[k][i] - slope * dist(k, t); if (v > m) m = v; } MAG[t][i] = m; }
      const dl = ref.map(x => [x[2], 0, x[3]]), pen = t => (rows[t] || ref).map(x => x[1] * 100);
      const unary = (t, i) => { const r = rows[t]; let c = MAG[t][i] + (MAG[t][i] > .5 ? pen(t)[i] : 0); if (r && r[i][0] < 0) c += 50 + B; for (const b of bad[t]) if (dot(b, dl[i]) > .86) c += 60; return c; };
      const PV = (t, i) => times(dl[i], MAG[t][i]);
      let cost = Array.from({length: K}, (_, i) => unary(0, i)), back = [];
      for (let t = 1; t < N; t++) {
        const nc = new Array(K), bk = new Array(K);
        for (let i = 0; i < K; i++) { let bv = Infinity, bj = 0; const Pi = PV(t, i); for (let j = 0; j < K; j++) { const v = cost[j] + 2 * len(sub(Pi, PV(t - 1, j))); if (v < bv) { bv = v; bj = j; } } nc[i] = bv + unary(t, i); bk[i] = bj; }
        cost = nc; back.push(bk);
      }
      let i = cost.indexOf(Math.min(...cost));
      for (let t = N - 1; t >= 0; t--) { if (MAG[t][i] > 1e-6) plan[t][n] = {v: Math.min(MAG[t][i], B - 1.2), dir: dl[i]}; if (t) i = back[t - 1][i]; }
    }
  }
  return plan;
}
// SH0': the sheathe entry's free blade on the new scabbard axis (probe: ending 304, the hand-held scabbard, sh at 304)
let SH0P = null, HAT_FACE = null;
const FLIGHT_SRC = {};
function solveClip(c, over = null) {      // (over(q, t): the pose channels of tick t as solved, changed: the way in from the glide below)
  const base = baseOf(c), ks = accumulate(c, base);
  const switches = hatSwitches(ks), cuts = c.cuts || [], loop = c.loop && c.loop[1] === c.len;
  const flight = over ? null : HAT_FLIGHTS[c.name];      // (the way in is solved for the sword arm only)
  const flightSrc = flight ? {A: sampleClip(c, flight.t0, ks, base).hwP, B: sampleClip(c, flight.t1, ks, base).hwP} : null;
  const evTicks = new Set(Object.values(c.events));   // (the solver turns no blade at a clip event: V1 clear guard)
  // (V1: a one-shot clip's blend-in ticks, before its first key ends at f0 (the compile below): never shown, the rig blends there from
  // the previous clip's pose; the clear guards leave them as they are)
  const evT2 = [...evTicks].filter(t => t >= 2 && t < c.len), pre0 = c.loop ? 0 : Math.min(c.blend ?? 3, ...evT2, c.len);
  const run = (plan, pass, fctx) => {
    const out = [];
    const warm = loop ? c.len : 0;   // loops settle their secondary motion over one silent cycle
    let settled = null, born = 0;    // (fresh: a cut to another pose: the pose has settled when the new shot opens, and nothing of the one before it is carried over)
    const hist = k => (settled && out.length - k < born ? settled : out[out.length - k]?.o || null);
    let refPrev = {};
    for (let i = 0; i <= warm + c.len; i++) {
      const t = i - warm, tt = t < 0 ? t + c.len : t;
      if ((c.fresh || []).includes(tt)) refPrev = {};
      const p = sampleClip(c, tt, ks, base);
      const ref = refCore(p, refPrev); refPrev = ref.prev;
      const q0 = overlay(retarget(p, c.name, tt), c.name, tt, {sh0: c.name === 'ending' ? SH0P : null, hatSwitches: switches, cuts, flight: fctx, flightSrc}), qq = over ? over(q0, tt) : q0;
      const how = {pass, clip: c.name, t: tt, ref, ev: evTicks.has(tt), pre: t >= 0 && tt < pre0};
      let o = solve(qq, hist, plan ? plan[tt] : {}, how);
      if ((c.fresh || []).includes(tt)) {
        for (let n = 0; n < 12; n++) { settled = o; o = solve(qq, () => settled, plan ? plan[tt] : {}, how); }
        settled = o; born = out.length;
      }
      out.push({o, p, q: qq, t: tt, ref});
    }
    return out.slice(warm);
  };
  const flightCtx = fr => {
    if (!flight) return null;
    const f = flight;
    const A = f.from.state ? fr[f.from.t].o.hat : HAT_REST[f.from.spot];
    const B = f.to.state ? fr[f.to.t].o.hat : HAT_REST[f.to.spot];
    return {A: A.t, Aq: A.q || null, B: B.t, Bq: B.q || null};
  };
  const p1 = run(null, 1, null);
  let fr = p1, plan = null, passes = 1;
  const big = f => Object.values(f.o._guard).some(v => gv(v) > .5);
  if (flight || p1.some(big)) {
    const fctx = flightCtx(p1);
    plan = planOf([p1], c);
    let p2 = run(plan, 2, fctx); passes = 2;
    // (V1: a clear guard that had to leave its planned direction re-plans too)
    const turned = (n, v, pv) => CLEAR_GUARDS.includes(n) && pv && pv.dir && v.dir && gv(v) > .5 && dot(v.dir, pv.dir) < .5;
    const over = p2.some((f, t) => Object.entries(f.o._guard).some(([n, v]) => gv(v) > gv(plan[t][n]) + .5 || turned(n, v, plan[t][n])));
    if (over) { plan = planOf([p1, p2], c); p2 = run(plan, 3, fctx); passes = 3; }
    fr = p2;
  }
  return fr.map(f => ({o: f.o, p: f.p, q: f.q, ref: f.ref, passes, d: Object.fromEntries(PART_NAMES.map(n => [n, toDisplay(n, f.o[n])]))}));
}
// the probes the clips need before they are solved: the world hat's face spot (LY = ending 0: the hat over her face, parallel to it,
// 0.012 off the face layer) and SH0' (ending 304)
function probe(name, t) {
  const c = CLIPS.find(x => x.name === name), base = baseOf(c), ks = accumulate(c, base);
  const p = sampleClip(c, t, ks, base);
  const qq = overlay(retarget(p, name, t), name, t, {});
  return {p, q: qq, o: solve(qq, () => null, {}, {pass: 1, clip: name, t, ref: refCore(p, {})})};
}
// ---- compile -----------------------------------------------------------------------------------------------------------------
// tolerances (display space): translation 0.012 b (0.025-0.03 on the long / soft parts), rotation by the part's reach
const TOL = {t: .012, s: .015, rDefault: 1.2,
  r: {sword: .5, sword_glow: .5, scabbard: .6, hilt_sheathed: .6, hat: .8, hat_strings: 2, hair_tail_1: 2, hair_tail_2: 2.5, skirt_fl: 1.5, skirt_fr: 1.5,
    skirt_bl: 1.5, skirt_br: 1.5, sash_tails: 2.5, thigh_l: 1, thigh_r: 1, shin_l: 1, shin_r: 1, arm_l: 1, arm_r: 1, forearm_l: 1, forearm_r: 1},
  tp: {sword: .02, sword_glow: .02, scabbard: .02, hilt_sheathed: .02, hair_tail_1: .025, hair_tail_2: .03, skirt_fl: .025, skirt_fr: .025, skirt_bl: .025, skirt_br: .025, sash_tails: .03}};
const compiler = createRigCompiler({ns: NS, obj: OBJ, fn, parts: PART_NAMES, uuidOf, tol: TOL});
const debugDp = arg('--debug-dp') && path.resolve(arg('--debug-dp'));
const debugClips = (arg('--debug-clips') || 'all').split(',');
const debugStep = +(arg('--debug-step') || 1);
if (debugDp) fs.rmSync(path.join(debugDp, 'data/rlk/function/hr_dbg'), {recursive: true, force: true});
const putDebug = (n, lines) => put(path.join(debugDp, 'data/rlk/function', n + '.mcfunction'), lines.join('\n'));
function segmentsCut(seq, n, cuts, minFirst) {
  const bounds = [...new Set([0, ...cuts.filter(t => t > 0 && t < seq.length - 1), seq.length - 1])].sort((a, b) => a - b), out = [];
  for (let i = 0; i < bounds.length - 1; i++) {
    const a = bounds[i], b = bounds[i + 1];
    let mf = i === 0 ? minFirst : 1;
    if (mf > 1 && shown(seq[a]) && shown(seq[Math.min(b, a + mf)]) && qAngle(seq[a].q, seq[Math.min(b, a + mf)].q) > 110) mf = 1;
    for (const [x, y] of compiler.segments(seq.slice(a, b + 1), n, mf)) out.push([x + a, y + a]);
  }
  return out;
}
// 12-22f: nothing is sent to a part while it is hidden (scale 0). A key that only moved it there came right after the one that hid it, and a
// display starts every new interpolation from what it drew last: the hide key is never drawn quite to its end, and not at all when the client
// reads two server ticks in one of its own. The part then stood there again and shrank over the whole length of the next key: her bare sword
// hung before her chest for five seconds after she had sheathed it (the ending). Before it shows again it is put where it will appear, still
// at scale 0 and two ticks ahead. keyList: [{at, dur, from, to, pose}] (the pose before it = seq[from]; pose = one that is no frame).
function quietHidden(keyList, seq) {
  const out = [];
  for (const k of keyList) {
    const hid = !shown(seq[k.from]);
    if (hid && !shown(seq[k.to]) && k.at > 0) continue;
    const last = out[out.length - 1];
    if (hid && last && shown(seq[k.to])) {
      const at = Math.max(last.at + Math.max(1, last.dur), k.at - 2);
      if (at < k.at) out.push({at, dur: 0, from: last.to, to: k.from, pose: {...seq[k.dur ? k.from : k.to], s: [0, 0, 0]}});
    }
    out.push(k);
  }
  keyList.splice(0, keyList.length, ...out);
}
// big swings keyed every tick (PLAN §2.5): the runs of >= 4 consecutive authored key ticks (the swings, spins, draws and flips
// the clips author tick by tick); every part that moves there keys at each of those ticks (S2c: the hidden skirt / lock parts
// no longer key, so the moving parts' own keys carry the run)
function denseTicks(c) {
  const ts = (c.flow ? c.denseKeys : c.keys).map(k => k[0]), out = new Set();   // (a flow clip: its blade layer)
  let s = 0;
  for (let i = 1; i <= ts.length; i++) {
    if (i < ts.length && ts[i] === ts[i - 1] + 1) continue;
    if (ts[i - 1] - ts[s] >= 3) for (let k = ts[s]; k <= ts[i - 1]; k++) out.add(k);
    s = i;
  }
  return out;
}
// no blade through her body at the clip events (S2c): the base boxes of the skin parts (part frame, blocks) the blade samples
// (guard -> tip) must stay out of, 1 cm in from every face; the hands (forearms) hold the hilt and the scabbard by design
const BODY_BOX_PARTS = ['torso', 'pelvis', 'head', 'arm_l', 'arm_r', 'thigh_l', 'thigh_r', 'shin_l', 'shin_r'];
// S2d: the right forearm too where the right hand is free (not on the scabbard, the throat, the grip or the hat)
const freeRight = q => (q.scab || 'hip') !== 'hand' && (q.hsR || 0) < .5 && (q.rh || 0) < .5 && (q.hat || 'worn') !== 'hand';
const BODY_BOX = Object.fromEntries([...BODY_BOX_PARTS, 'forearm_r'].map(n => {
  const e = models[DEFAULT_MODEL[n]][0], X = [(8 - e.from[0]) / 16, (8 - e.to[0]) / 16], Z = [(e.from[2] - 8) / 16, (e.to[2] - 8) / 16];
  return [n, [[Math.min(...X), (e.from[1] - 8) / 16, Math.min(...Z)], [Math.max(...X), (e.to[1] - 8) / 16, Math.max(...Z)]]];
}));
const conjQ = Q => [-Q[0], -Q[1], -Q[2], Q[3]];
// S2d round 3 (C3-1): what ships on a tick is near the solved frame: within TOL x 1.25 (the margin covers the 5-decimal rounding
// of the written keys, which leaves |q| a little off 1 so qAngle of such a quaternion with itself reads up to ~0.5 deg, and the
// boundary of the compiler's own fit); the quaternions are compared normalized
const unitQ = v => { const m = Math.hypot(...v.q); return {...v, q: v.q.map(x => x / m)}; };
const nearSolved = (x, y, n) => {
  const big = Math.max(...y.s.map(Math.abs), ...x.s.map(Math.abs));
  if (big < 1e-4) return true;
  return len(sub(x.t, y.t)) <= 1.25 * (TOL.tp[n] ?? TOL.t) && Math.max(...x.s.map((v, i) => Math.abs(v - y.s[i]))) <= 1.25 * TOL.s * Math.max(1, big) &&
    qAngle(unitQ(x).q, unitQ(y).q) <= 1.25 * (TOL.r[n] ?? TOL.rDefault);
};
// the parts riding a body part (S2d round 2): keyed with it where the event check re-keys it
const RIDERS = {head: ['face', 'hat', 'hat_strings']};
const bladeErrors = [], wornErrors = [], tolErrors = [], clearErrors = [];
// V1 (HR-47): no fist / hilt / guard sample (scarlet_pose.mjs FIST_AXIS on each forearm, HILT_AXIS + GUARD_RIM on the shown sword)
// CLEAR_GATE or more inside her head / torso base box on what ships (the depth at the parts' scale); the parts keyed at a tick where
// the interpolation brings one in. CLEAR_WORST: the deepest sample per clip and sample kind (the manifest's retarget table)
const CLEAR_PARTS = ['arm_l', 'forearm_l', 'sword', 'sword_glow', 'arm_r', 'forearm_r', 'head', 'face', 'hat', 'hat_strings', 'torso'];
const sDepth = (W, v, [lo, hi]) => { const L = rot(conjQ(v.q), sub(W, v.t)).map((x, i) => x / v.s[i]); return Math.min(L[0] - lo[0], hi[0] - L[0], L[1] - lo[1], hi[1] - L[1], L[2] - lo[2], hi[2] - L[2]) * Math.min(...v.s); };
function clearDepths(get) {
  const out = {}, hd = get('head'), to = get('torso');
  const at = (v, P) => add(v.t, rot(v.q, P.map((x, i) => x * v.s[i])));
  const deep = (pts, key) => { for (const [bn, bv, box] of [['head', hd, BOX.head], ['torso', to, BOX.torso]]) { if (!bv) continue; let d = -1; for (const W of pts) d = Math.max(d, sDepth(W, bv, box)); out[key + '.' + bn] = d; } };
  for (const k of ['l', 'r']) { const v = get('forearm_' + k); if (v) deep(FIST_AXIS.map(P => at(v, P)), 'hand_' + k); }
  const sw = get('sword');
  if (sw) { deep(HILT_AXIS.map(P => at(sw, P)), 'hilt'); deep(GUARD_RIM.map(P => at(sw, P)), 'guard'); }
  return out;
}
const CLEAR_WORST = {};
// discrete channels the clips key: model swaps through rig/m/<part>/<value> (form-aware), stored states (bookkeeping)
const HAND_PART = {hL: 'forearm_l', hR: 'forearm_r'};
const STATE_STORE = {hat: 'Hat', sword: 'Sw', scab: 'Sc', cup: 'Cu', bottle: 'Bo'};
const STATE_VALUES = {hat: LOOKS.hat, sword: LOOKS.sword, scab: LOOKS.scabbard, cup: STUB.prop_states, bottle: STUB.prop_states};
const fmtA = v => { const r = x => { const s = (Math.round(x * 100) / 100).toString(); return s === '-0' ? '0' : s.replace(/^(-?)0\./, '$1.'); }; return `^${r(v[0])} ^${r(v[1])} ^${r(-v[2])}`; };
const clipInfo = {}, motionErrors = [], floorErrors = [], cullWarn = [];
let keyFiles = 0, keyLines = 0;
const anchorTable = {};
// the points the floor gate names (PLAN §2.1: blade tip, scabbard tip, brim, hair, skirt; every other part by its hull)
const tipOf = (fr, n) => {
  const v = fr.o[n]; if (!v || v.s[0] < 1e-4) return null;
  if (n === 'sword') return add(v.t, rot(v.q, [0, SWORD.tip, 0]));
  if (n === 'scabbard') return add(v.t, rot(v.q, [0, SCAB.L, 0]));
  return null;
};
// ---- the probes (S2d): the world hat's face spot (LY), SH0' (the sheathe entry) -------------------------------------------------
{
  setHatFace({t: [0, .45, .5]});                         // provisional (the probe of ending 0 maps the face spot)
  // the hat parallel to the face, 0.012 off the face layer, its front toward the top of her head, the chest-side rim tilted up
  // over her forearms (scarlet_retarget.mjs faceSpot)
  const fs = faceSpot(t => probe('ending', t));
  HAT_FACE = {tilt: fs.tilt, lift: fs.lift};
  setHatFace({t: fs.t, q: fs.q});
}
{
  const {q: q304, o} = probe(SHEATHE.clip, SHEATHE.t1);
  const ax = rot(o.scabbard.q, [0, 1, 0]), Ryaw = q([0, q304.rot[1], 0]), R0 = o.pelvis.t;
  const SLp = add(o.torso.t, rot(o.torso.q, SK.shoulder));
  let sh = q304.sh || 0;
  const Gof = s => sub(o.scabbard.t, times(ax, SWORD.tip - s * (SWORD.tip - SWORD.guard)));
  let G = Gof(sh);
  const extra = {};
  if (len(sub(G, SLp)) > ARM_REACH) { sh = .30; G = Gof(sh); extra.sh = .30; }
  const SQ = bladeQ(ax, rot(o.scabbard.q, [0, 0, -1]));
  SH0P = {...bladeChannels(G, SQ, R0, Ryaw), ...extra};
  // the free blade of SH0' reproduces the on-axis frame
  const fb = freeBlade({...q304, ...SH0P}, R0, Ryaw, SLp, add(R0, rot(Ryaw, SK.swing)));
  const da = qAngle(fb.SQ, SQ), dg = len(sub(fb.G, G));
  if (da > 1 || dg > .01) throw new Error(`SH0': the free blade at ${SHEATHE.clip} ${SHEATHE.t1} is ${dg.toFixed(3)} b / ${da.toFixed(2)} deg off the scabbard axis`);
}
// her points of one solved frame (rig frame): the sword's grip and tip (null while it is not in her hand), the grips of both hands,
// the left elbow, the soles (the shin's end), the pelvis pivot, the head centre, the crown top, the brim (centre, normal)
const MOUTH = [0, .09, -.25];           // her mouth on the face (head frame, from the neck base)
function cinePoints(o, qq) {
  const A = o._anchors, held = o.sword.s[0] > 1e-4 && (qq.sword || 'hand') === 'hand' && (qq.shW || 0) < .5;
  const sole = n => add(o[n].t, rot(o[n].q, [0, -SK.shin, 0]));
  return {hilt: held ? o.sword.t : null, tip: held ? A.blade_tip : null, hand_l: A.hand_l, hand_r: A.hand_r, elbow_l: o.forearm_l.t,
    foot_l: sole('shin_l'), foot_r: sole('shin_r'), pelvis: o.pelvis.t, head: A.head, hat_crown: A.hat_crown,
    brim: o.hat.s[0] > 1e-4 ? {c: o.hat.t, n: rot(o.hat.q, [0, 1, 0])} : null,
    // (round W, lane WC: the drinks) her mouth on the face, the cup's / the bottle's rim centre and axis while in her hand
    mouth: add(o.head.t, rot(o.head.q, MOUTH)),
    cup: o.cup.s[0] > 1e-4 ? {rim: add(o.cup.t, rot(o.cup.q, [0, CUP.h, 0])), up: rot(o.cup.q, [0, 1, 0])} : null,
    bottle: o.bottle.s[0] > 1e-4 ? {rim: add(o.bottle.t, rot(o.bottle.q, [0, BOTTLE.h * o.bottle.s[0], 0])), up: rot(o.bottle.q, [0, 1, 0])} : null,
    boxes: ['pelvis', 'torso', 'thigh_l', 'thigh_r'].map(n => ({n, t: o[n].t, q: o[n].q}))};
}
const supportTable = {}, retargetTable = {}, boundErrors = [], KEEP_F = {};
const spansOf = flags => { const out = []; let a = -1; flags.forEach((f, t) => { if (f && a < 0) a = t; if (!f && a >= 0) { out.push([a, t - 1]); a = -1; } }); if (a >= 0) out.push([a, flags.length - 1]); return out; };
const clipTime = {};
// --only a,b (authoring, with --datapack <scratch dir>): solves / compiles / gates only these clips (+ idle, which the
// built dimensions read) and writes neither the manifest nor the cinematic tracks
const ONLY = arg('--only') ? new Set([...arg('--only').split(','), 'idle']) : null;
if (ONLY && dp === path.resolve(here, '..')) throw new Error('--only needs --datapack <scratch dir> (it writes a partial rig)');
// the cinematic tracks (H2c; hr_design.md §4.3 / §5.3): per cinematic clip tick her points in the rig frame, turned into the stage
// frame with scarlet_cine.mjs rootAt (the root track the clips are choreographed to)
const cineTracks = {};
// the blade track (round V, lane VB; v_brief.md §3 VB 2-3): per fight / gauntlet clip tick the blade's base and tip, her chest,
// head and hat crown in her own frame ([left, up, forward] blocks from her feet, the anchor table's frame at full precision),
// and whether the drawn sword shows (held, visible). tools/mboss_scarlet/blade.py reads the sidecar tools/scarlet_blade_track.json:
// the drawn blade path and every slash effect are generated from it, so a clip edit moves them with the blade.
const bladeTrack = {};
// round W (lane WB): f0 = the tick the sword's first key ends at (a one-shot clip blends in from the pose before it until then:
// the track's ticks before f0 are never shown as they stand)
const bladeF0 = {}, bladeGl = {}, bladeSw = {};
// 12-22f: the way in from the clip before. Every attack starts from the guard, the blade low across her front; in phase 2 most of them follow
// the glide, whose blade trails behind her left side: the clip's first keys then threw the blade forward into the guard within one tick (up
// to 160 deg) and back again. So these clips have a second set of first keys for the sword arm, used when the clip before was the glide:
// in n ticks from the trailing blade to the pose the clip holds at tick n, the bearing and the hand going the short way (round her front
// where that pose is at her right side). n = when the wind-up stands, at most 10 t before the first hit. CHAIN_IN: the same for a clip that
// follows another one's follow-through: the finisher starts api.ULT_AFTER t after the last ring cut (P1 the 4th, P2 the 5th: at = the
// last tick shown of rings, when = the ticks of hrRigT that mean it)
const GLIDE_IN = {a1: 4, a2: 4, a3: 4, a4: 4, a6: 4, a9: 6, a10: 5, d4: 4, tri: 4, ult: 7, hcut: 5, blue: 5, kcut: 5, mx: 5, nb: 7, rings: 4, q_grab: 5, backstep: 6, grog_in: 4, kd_fly: 4};
// a glide just begun (its tick 0 .. 2) has not taken the blade back yet: the guard's own first keys are the shorter way then, for the clips
// that wind up on her left up to its tick 1 (the sword's largest turn in one tick, both ways measured from every tick of the glide)
const glideFrom = n => ['a2', 'a3', 'hcut', 'blue', 'kcut', 'mx', 'grog_in', 'kd_fly'].includes(n) ? 2 : 3;
const SWORD_ARM = ['arm_l', 'forearm_l', 'sword', 'sword_glow'];
const CHAIN_IN = {ult: [{from: 'rings', at: 49, when: '..54'}, {from: 'rings', at: 59, when: '55..'}]};
const BLADE_CH = ['cB', 'cR', 'th', 'gF', 'gB', 'gE', 'gD'], rollOf = q_ => q_.tw + 90 * (1 - q_.ed);
const SOLVED = {}, solved = name => SOLVED[name] = SOLVED[name] || solveClip(CLIPS.find(x => x.name === name));
function wayIn(c, F, compiledD, keyLists, f0, from_, at_) {
  const n = GLIDE_IN[c.name], G = solved(from_)[at_], Z = F[n].q, cl = {...c, len: n, events: {}, cuts: []};
  // (bearings count from her hips; what the arm keeps from the pose before is its place against her chest)
  const A = {...G.q}, dTor = F[0].q.tor[1] - G.q.tor[1];
  A.cB += dTor; A.gB += dTor;
  const ease = t => { const x = t / n; return .5 * (x + x * x * (3 - 2 * x)); };
  const W = solveClip(cl, (q_, t) => {
    if (t >= n) return q_;
    const u = ease(t), out = {...q_, ed: 1, tw: rollOf(A) + (rollOf(Z) - rollOf(A)) * u};
    for (const k of BLADE_CH) out[k] = A[k] + (Z[k] - A[k]) * u;
    return out;
  });
  // the shoulder: until f0 her chest is on its own first key (from the glide to the clip's pose of f0), not where the clip has it: the arm goes with it
  const conj = a => [-a[0], -a[1], -a[2], a[3]], qm = (a, b) => [a[3] * b[0] + a[0] * b[3] + a[1] * b[2] - a[2] * b[1], a[3] * b[1] - a[0] * b[2] + a[1] * b[3] + a[2] * b[0],
    a[3] * b[2] + a[0] * b[1] - a[1] * b[0] + a[2] * b[3], a[3] * b[3] - a[0] * b[0] - a[1] * b[1] - a[2] * b[2]];
  // the turn of an arm about its own length depends on the way it came (a straight arm says nothing about it): what is left of it at tick n
  // against the clip's own pose is spread over the n ticks
  const axisQ = (a, deg) => { const h = deg * Math.PI / 360, s_ = Math.sin(h); return [a[0] * s_, a[1] * s_, a[2] * s_, Math.cos(h)]; };
  const twist = Object.fromEntries(['arm_l', 'forearm_l'].map(p => { const r = qm(conj(W[n].o[p].q), F[n].o[p].q), k = r[3] < 0 ? -1 : 1; return [p, 2 * Math.atan2(k * r[1], k * r[3]) * 180 / Math.PI]; }));
  if (flag('--debug-glide')) console.log(`${from_} ${at_} -> ${c.name}: left at tick ${n}`, ['arm_l', 'forearm_l', 'sword'].map(p => `${p} ${qAngle(W[n].o[p].q, F[n].o[p].q).toFixed(0)} deg (about its length ${(twist[p] || 0).toFixed(0)}) ${len(sub(W[n].o[p].t, F[n].o[p].t)).toFixed(3)} b`).join(', '));
  const to = written(F[f0].d.torso), from = written(G.d.torso), pose = (part, t) => {
    if (t >= n) return F[n].d[part];
    const o = W[t].o[part], T = fromDisplay('torso', t < f0 ? interp(from, to, t / f0) : compiledD.torso[t]), S = W[t].o.torso;
    const Q = qm(T.q, conj(S.q)), at = sub(T.t, rot(Q, S.t)), tw = twist[part] ? qm(o.q, qm(axisQ([0, 1, 0], twist[part] * t / n), conj(o.q))) : [0, 0, 0, 1];
    return toDisplay(part, {...o, t: add(at, rot(Q, o.t)), q: qm(Q, qm(tw, o.q))});
  };
  const out = [];         // [tick, part, duration, display pose]
  for (const part of SWORD_ARM) {
    if (HIDDEN.includes(part)) continue;
    for (let t = 0; t < n; t++) out.push([t, part, 1, pose(part, t + 1)]);
    const k = keyLists[part].keyList.find(x => x.at < n && x.at + x.dur > n);       // (a key of the clip runs through tick n: go on to its end)
    if (k) out.push([n, part, k.at + k.dur - n, keyLists[part].seq[k.to]]);
  }
  return {n, keys: out};
}
// ---- her shadows (scarlet_cine.mjs SHADOWS {name: [clip, tick]}): her whole figure in one pose as ONE item, items/mboss/scarlet/sh/<name> -------
// a composite of her ghost parts, each with the place its part has at that tick of the clip, so a single item display shows (and moves, turns, scales)
// a whole posed figure. The transformation of an item model lies in the item's own space: x and z point the other way than in the display that
// shows it, and it turns about the corner of the model's 1-b cube, not its middle. The colour is custom_model_data's first, the blade's its second (api.glow_tint).
const SHADOWS = (cineMod && cineMod.SHADOWS) || {}, SHADOW_LESS = ['sword_glow', 'cup', 'bottle', 'face'], shadowTable = {};
for (const [name, [clip, t]] of Object.entries(SHADOWS)) if (!CONTRACT[clip] || t > CONTRACT[clip].len) throw new Error(`shadow ${name}: no tick ${t} of a clip ${clip}`);
function writeShadow(name, clip, t, d, p) {
  const out = [], n5 = v => v.map(x => (Math.abs(x) < 5e-6 ? 0 : +x.toFixed(5)));
  for (const n of PART_NAMES) {
    if (SHADOW_LESS.includes(n) || HIDDEN.includes(n) || !shown(d[n])) continue;
    const m = ghostOf(HAND_MODELS[n] ? HAND_MODELS[n][p[Object.entries(HAND_PART).find(([, part]) => part === n)[0]]] : DEFAULT_MODEL[n]);
    if (!ecount(m)) continue;
    const v = d[n], Q = [-v.q[0], v.q[1], -v.q[2], v.q[3]], c = rot(Q, v.s.map(x => -.5 * x)), T = [-v.t[0], v.t[1], -v.t[2]];
    out.push({type: 'minecraft:model', model: 'rlk:item/mboss/scarlet/' + m,
      transformation: {translation: n5(T.map((x, i) => .5 + x + c[i])), left_rotation: n5(Q), scale: n5(v.s), right_rotation: [0, 0, 0, 1]},
      tints: [{type: 'minecraft:custom_model_data', index: n === 'sword' ? 1 : 0, default: API.FORM.ghost[0]}]});
  }
  if (out.length < 12) throw new Error(`shadow ${name} (${clip} ${t}): only ${out.length} parts show there`);
  put(path.join(itemDir, 'sh', name + '.json'), JSON.stringify({model: {type: 'minecraft:composite', models: out}}));
  shadowTable[name] = {clip, t, parts: out.length};
}
const trackPoint = v => [+v[0].toFixed(4), +v[1].toFixed(4), +(-v[2]).toFixed(4)];
const trackOf = F => F.map(fr => {
  const A = fr.o._anchors, q = fr.q;
  const on = fr.o.sword.s[0] > 1e-4 && (q.sword || 'hand') === 'hand' && (q.shW || 0) < .5 && (q.vis ?? 1) >= .5;
  return {b: trackPoint(sub(times(A.blade_mid, 2), A.blade_tip)), t: trackPoint(A.blade_tip), c: trackPoint(A.chest), h: trackPoint(A.head),
    k: trackPoint(A.hat_crown), on: on ? 1 : 0};
});
for (const c of CLIPS) {
  if (ONLY && !ONLY.has(c.name)) continue;
  const tc0 = Date.now();
  const F = solveClip(c);
  if (cineMod && cineMod.rootAt && cineNames.includes(c.name)) cineTracks[c.name] = F.map(fr => cinePoints(fr.o, fr.q));
  if (!cineNames.includes(c.name)) bladeTrack[c.name] = trackOf(F);
  if (ONLY) json(path.join(dp, `guards_${c.name}.json`), F.map(fr => ({...Object.fromEntries(Object.entries(fr.o._guard).map(([n, v]) => [n, +gv(v).toFixed(1)]).filter(([, v]) => v > .5)), ...(Math.abs(fr.o._support.dy) > .005 ? {_dy: +fr.o._support.dy.toFixed(3)} : {}), ...(fr.o._lift > .005 ? {_lift: +fr.o._lift.toFixed(3)} : {}), ...(fr.q.wLie > .01 ? {_wLie: +fr.q.wLie.toFixed(2)} : {}), _low: +fr.ref.low.toFixed(2)})));
  clipTime[c.name] = Date.now() - tc0;
  // the guards' bounds (hard: a value at its bound is an error; the scabbard's first axis may give way to the second)
  F.forEach((fr, t) => {
    for (const [n, v] of Object.entries(fr.o._guard)) {
      const base = n.replace(/[+-]$/, ''), b = GUARD_BOUND[base];
      if (b !== undefined && gv(v) >= b - 1e-6 && !(base === 'scab' && gv(fr.o._guard.scabY) > 0)) boundErrors.push(`${c.name} t${t} ${n} ${gv(v).toFixed(1)} at its bound ${b}`);
    }
  });
  // the support table (the tests' contact / air spans) and the retarget table (corrections, contacts, stretch)
  {
    const fl = (fn) => F.map((fr, t) => !!fn(fr, t));
    const vis1 = fr => (fr.q.vis ?? 1) >= .999;
    // planted: the source's foot on the floor where S2a's body touched it (refCore; an S2a foot short of its floor target
    // hovered with the body: those ticks are `air` or between)
    const planted = (fr, k) => vis1(fr) && (fr.q.lf || 0) < .5 && fr.q[k][1] <= .0066 && !fr.q[k === 'fL' ? 'fLiftL' : 'fLiftR'] && (fr.q.wSeat || 0) < .5 && (fr.q.wKnee || 0) < .5 && fr.ref.low < .012;
    supportTable[c.name] = {
      low_ref: F.map(fr => +fr.ref.low.toFixed(3)),
      // lie: every full lying root (the body rests on the floor whatever S2a's height: its LY sat 9 cm up, its kip roll-back
      // lifted off the arms); touch: S2a touched, no full root (a partial lying / kneeling root is finished by the support pass's
      // touch rule); air: S2a's body >= 0.05 up, no seat / kneel / full lying root (w_root: the root weight per tick, the float
      // test's share of the airborne height)
      seat: spansOf(fl(fr => (fr.q.wSeat || 0) >= .999)), lie: spansOf(fl(fr => (fr.q.wLie || 0) >= .999)),
      kneel: spansOf(fl(fr => (fr.q.wKnee || 0) >= .999)),
      feet_l: spansOf(fl(fr => planted(fr, 'fL'))), feet_r: spansOf(fl(fr => planted(fr, 'fR'))),
      touch: spansOf(fl(fr => vis1(fr) && fr.ref.low < .012 && (fr.q.wSeat || 0) < .001 && (fr.q.wLie || 0) < .999 && (fr.q.wKnee || 0) < .999)),
      air: spansOf(fl(fr => vis1(fr) && fr.ref.low >= .05 && (fr.q.wSeat || 0) < .001 && (fr.q.wKnee || 0) < .001 && (fr.q.wLie || 0) < .999)),
      w_root: F.map(fr => +Math.max(fr.q.wSeat || 0, fr.q.wLie || 0, fr.q.wKnee || 0).toFixed(3)),
      ghost: spansOf(fl(fr => !vis1(fr))),
      // held: the sword in the left hand outside a sheathe blend (its pivot = the left grip); cuts: the clip's cut ticks;
      // lift: the support pass's last-resort lift per tick (only the ticks that needed one)
      held: spansOf(fl(fr => (fr.q.sword || 'hand') === 'hand' && (fr.q.hold ?? 1) > .5 && (fr.q.shW || 0) < .5)),
      // free_r: the right hand free (not on the scabbard, the throat, the grip or the hat): the blade keeps out of its forearm
      free_r: spansOf(fl(fr => freeRight(fr.q))),
      cuts: [...(c.cuts || [])],
      lift: Object.fromEntries(F.map((fr, t) => [t, +fr.o._lift.toFixed(3)]).filter(([, v]) => v > 0)),
      // hat_push: the hat moved clear of her head / torso (scarlet_pose.mjs guard hatClear, cm) where it held / handed over
      hat_push: Object.fromEntries(F.map((fr, t) => [t, +gv(fr.o._guard.hatClear).toFixed(1)]).filter(([, v]) => v > .5)),
      contacts: F.flatMap((fr, t) => fr.o._support.cts.map(x => [t, x.kind, x.side, ...(x.az !== undefined ? [+x.az.toFixed(2)] : [])])),
    };
    const mx = {}, cts = {};
    let st = 1, res = 0, dyM = 0, liftM = 0;
    // (V1: the contacts of a one-shot clip's blend-in ticks, before its first key ends, are not shown in game: the rig blends there
    // from the previous clip's pose; the gates exempt them too)
    const evT0 = [...new Set(Object.values(c.events))].filter(t => t >= 2 && t < c.len), f0c = c.loop ? 0 : Math.min(c.blend ?? 3, ...evT0, c.len);
    for (const [t, fr] of F.entries()) {
      for (const [n, v] of Object.entries(fr.o._guard)) mx[n] = Math.max(mx[n] || 0, +gv(v).toFixed(2));
      if (t >= f0c) for (const [k, v] of Object.entries(fr.o._contacts)) cts[k] = Math.max(cts[k] || 0, +v.toFixed(3));
      st = Math.max(st, fr.o._stretch.arm, fr.o._stretch.leg); res = Math.max(res, fr.o._support.bladeResidue);
      dyM = Math.max(dyM, Math.abs(fr.o._support.dy)); liftM = Math.max(liftM, fr.o._lift);
    }
    if (ONLY) console.log(`contacts ${c.name} ${JSON.stringify(cts)} stretch ${st.toFixed(4)}`);      // (authoring aid: a partial build writes no manifest)
    retargetTable[c.name] = {passes: F[0].passes, corrections: Object.fromEntries(Object.entries(mx).filter(([, v]) => v > 0).sort()), contacts: cts,
      stretch: +st.toFixed(4), blade_residue: +res.toFixed(3), support_dy: +dyM.toFixed(3), lift: +liftM.toFixed(3)};
  }
  const cuts = [...(c.cuts || [])];
  const byTick = new Map(), add_ = (t, l) => { if (!byTick.has(t)) byTick.set(t, []); byTick.get(t).push(l); };
  let keys = 0;
  const compiledD = {}, dense = denseTicks(c);
  const keyLists = {}, extraSplit = Object.fromEntries(PART_NAMES.map(n => [n, new Set()]));
  // S2d round 2: the forced blend-in ends at the first clip event from tick 2 on, and EVERY part's first key ends exactly there
  // (f0): a one-shot clip blends the whole body in from the previous clip's pose over the same ticks, so no part (the sword at
  // its event key, the face / the worn hat on the head) leaves another during the blend-in
  const evT = [...new Set(Object.values(c.events))].filter(t => t >= 2 && t < c.len).sort((x, y) => x - y);
  const f0 = Math.min(c.blend ?? 3, ...evT, c.len);
  // no split falls inside a one-shot clip's blend-in: its ticks before f0 come from the previous clip's pose in game, so the solved
  // floor and foot of those ticks are never on the screen (12-22f: a floor or planted-foot split there made her shins end their first
  // key one tick after the pattern's start while the thighs took three: her knees opened and her feet jumped half a block)
  const free = t => c.loop || t >= f0;
  const syncFirst = Object.fromEntries(PART_NAMES.map(n => [n, new Set()])), firstEnd = {};
  const compilePart = n => {
    const seq = F.map(fr => fr.d[n]);
    // S2d round 3 (C3-1): a rider-group sync end m before f0 (syncFirst: a floor / planted-foot split of a part in the group) ends
    // the first key at m and starts a fitted segmentation there (the rest of [m, f0] is checked against TOL like any other span)
    const m0 = syncFirst[n].size ? Math.min(...syncFirst[n]) : null;
    let segs = m0 != null && m0 < f0
      ? [[0, m0], ...segmentsCut(seq.slice(m0), n, cuts.filter(t => t > m0).map(t => t - m0), 1).map(([x, y]) => [x + m0, y + m0])]
      : segmentsCut(seq, n, cuts, f0);
    if (dense.size) {
      const W0 = seq.map(v => JSON.stringify(written(v)));
      segs = segs.flatMap(([a, b]) => {
        const inner = [...dense].filter(k => k > a && k < b && free(k) && (W0[k] !== W0[k - 1] || W0[k] !== W0[k + 1])).sort((x, y) => x - y);
        const pts = [a, ...inner, b];
        return pts.slice(1).map((y, i) => [pts[i], y]);
      });
    }
    // the blade keys at the clip events (S2d: the hits, the clashes; the event check runs on what ships), and a body part the
    // shipped blade enters at an event keys there too (extraSplit, filled by the event check below)
    {
      const evs = n === 'sword' || n === 'sword_glow' ? evT : [];
      const xs = [...new Set([...[...evs, ...extraSplit[n]].filter(free), ...(f0 < c.len ? [f0] : [])])];
      if (xs.length) segs = segs.flatMap(([a, b]) => { const pts = [a, ...xs.filter(t => t > a && t < b).sort((x, y) => x - y), b]; return pts.slice(1).map((y, i) => [pts[i], y]); });
    }
    // a segment whose client interpolation dips below the floor is split at its lowest tick (until none dips)
    const lowAt = (t, v) => { const P = worldPoints(modelOn(n, F[t].p), n, fromDisplay(n, v)); return P.length ? Math.min(...P.map(x => x[1])) : 1; };
    for (let guard = 0; guard < 400; guard++) {
      const W = seq.map(written); let worst = null;
      for (const [a, b] of segs) for (let t = a + 1; t < b; t++) {
        if (!free(t)) continue;
        const y = lowAt(t, interp(W[a], W[b], (t - a) / (b - a)));
        if (y < -.005 && (!worst || y < worst.y)) worst = {a, b, t, y};
      }
      if (!worst) break;
      segs = segs.flatMap(([a, b]) => (a === worst.a && b === worst.b ? [[a, worst.t], [worst.t, b]] : [[a, b]]));
    }
    // S2d: a planted foot's shin (the support table's feet spans) whose interpolation moves its lowest point > 0.006 off the
    // solved one is split there too (a planted foot keeps its floor contact on what ships, not only at the keys)
    if (n === 'shin_l' || n === 'shin_r') {
      const plantedT = new Set(supportTable[c.name][n === 'shin_l' ? 'feet_l' : 'feet_r'].flatMap(([a, b]) => Array.from({length: b - a + 1}, (_, i) => a + i)));
      for (let guard = 0; plantedT.size && guard < 200; guard++) {
        const W = seq.map(written); let worst = null;
        for (const [a, b] of segs) for (let t = a + 1; t < b; t++) {
          if (!plantedT.has(t) || !free(t)) continue;
          const e = Math.abs(lowAt(t, interp(W[a], W[b], (t - a) / (b - a))) - lowAt(t, W[t]));
          if (e > .006 && (!worst || e > worst.e)) worst = {a, b, t, e};
        }
        if (!worst) break;
        segs = segs.flatMap(([a, b]) => (a === worst.a && b === worst.b ? [[a, worst.t], [worst.t, b]] : [[a, b]]));
      }
    }
    // S2d round 3 (C3-1): every span after the first key reproduces the solved frames within TOL: a split inside a forced or
    // fitted span (the forced first key's floor / planted-foot split, an event or a dense tick) can leave the rest of it unfitted,
    // and such a span is fitted again (subdivided by the compiler's own segmentation)
    {
      const W = seq.map(written);
      segs = segs.flatMap(([a, b], i) => {
        if (i === 0 || b - a < 2) return [[a, b]];
        let ok = true;
        for (let t = a + 1; t < b && ok; t++) ok = nearSolved(interp(W[a], W[b], (t - a) / (b - a)), W[t], n);
        return ok ? [[a, b]] : compiler.segments(seq.slice(a, b + 1), n, 1).map(([x, y]) => [x + a, y + a]);
      });
    }
    // 12-22g: where the sheathed hilt comes or goes on a cut the scabbard snaps with it: both then start their next key on the same tick
    // and stay one thing
    const withHilt = n === 'scabbard' ? cuts.filter(t => t > 0 && shown(F[t].d.hilt_sheathed) !== shown(F[t - 1].d.hilt_sheathed)) : [];
    if (withHilt.length) segs = segs.flatMap(([a, b]) => { const p = [a, ...withHilt.flatMap(t => [t - 1, t]).filter(t => t > a && t < b), b]; return p.slice(1).map((y, i) => [p[i], y]); });
    // the keys as shipped {at, dur, to}: a 1-tick segment ending on a cut tick and turning > 60 deg (or showing a hidden part)
    // snaps (a 0-tick key at b; the next segment starts one tick later)
    const snapAt = new Set(cuts), keyList = [], partMotion = [];
    const scabSnap = (a, b) => b - a === 1 && snapAt.has(b) && qAngle(F[a].d.scabbard.q, F[b].d.scabbard.q) > 60;
    let snapped = -1;
    const sent = seq.map(v => JSON.stringify(written(v)));
    for (const [i, [a, b]] of segs.entries()) {
      // 12-22g: a hold sends nothing. The transform it would send is the one the client has, and start_interpolation with an unchanged
      // transform makes the client play the move before it once more
      // (the last key sent must have brought it there: the tick after a snap has no key of its own)
      if (a > 0 && sent[a] === sent[b] && keyList.length && sent[keyList.at(-1).to] === sent[b] && !withHilt.includes(b)) continue;
      const turn = qAngle(seq[a].q, seq[b].q);
      // (12-22g: a part that goes away on a cut snaps too, and the arm that holds the scabbard with the scabbard: it went down a tick before it)
      const pop = shown(seq[a]) !== shown(seq[b]) || withHilt.includes(b) || ((n === 'arm_r' || n === 'forearm_r') && scabSnap(a, b));
      if (b - a === 1 && snapAt.has(b) && (turn > 60 || pop || len(sub(seq[a].t, seq[b].t)) > .25)) { keyList.push({at: b, dur: 0, from: a, to: b}); snapped = b; continue; }
      if (turn > 118 && shown(seq[a]) && shown(seq[b])) partMotion.push(`${c.name} ${n} t${a}-${b}: ${turn.toFixed(0)} degree key (ambiguous slerp)`);
      // (12-22f: a longer one waits two ticks: a client that reads the snap and the key after it in one of its own ticks never draws the snap,
      // and the part then slid from its place before the cut over the whole length of the key)
      if (a === snapped) { const w = b - a >= 4 ? 2 : 1; if (b - a > w) keyList.push({at: a + w, dur: b - a - w, from: a, to: b}); }
      else {
        // (12-22g: a long key right after a fast 1-2 tick one: the client starts a key from what it drew last, up to a tick behind, and
        // spread that lag over the whole long key (a blade hung short of its mark for half a second). Two short keys first take it up)
        const p = segs[i - 1], fast = p && p[1] - p[0] <= 2 && (qAngle(seq[p[0]].q, seq[p[1]].q) > 10 || len(sub(seq[p[0]].t, seq[p[1]].t)) > .05);
        if (fast && b - a >= 6) keyList.push({at: a, dur: 2, from: a, to: a + 2}, {at: a + 2, dur: 2, from: a + 2, to: a + 4}, {at: a + 4, dur: b - a - 4, from: a + 4, to: b});
        else keyList.push({at: a, dur: b - a, from: a, to: b});
      }
    }
    quietHidden(keyList, seq);
    // S2c: a hidden part (in the skin already: one fixed scale-0 transform from the solver) keys once, at tick 0
    if (HIDDEN.includes(n)) {
      if (seq.some(v => JSON.stringify(written(v)) !== JSON.stringify(written(seq[0])))) throw new Error(`hidden part ${n} moves in ${c.name}`);
      keyList.splice(0, keyList.length, {at: 0, dur: 0, from: 0, to: 0});
    }
    // what the client shows each tick (the first key starts from the clip's own tick-0 pose)
    const W = seq.map(written), cv = new Array(seq.length);
    {
      let from = W[0], k0 = 0, d = 0, tgt = W[0];
      const byAt = new Map(keyList.map(k => [k.at, k]));
      for (let t = 0; t < seq.length; t++) {
        const cur = d > 0 && t < k0 + d ? interp(from, tgt, (t - k0) / d) : tgt;
        const k = byAt.get(t);
        if (k) { from = t === 0 ? W[0] : cur; tgt = k.pose ? written(k.pose) : W[k.to]; k0 = t; d = k.dur; }
        cv[t] = d > 0 && t < k0 + d ? interp(from, tgt, (t - k0) / d) : tgt;
      }
    }
    compiledD[n] = cv; keyLists[n] = {keyList, seq, partMotion}; firstEnd[n] = segs[0][1];
  };
  for (const n of PART_NAMES) compilePart(n);
  // the riders' groups end their first keys together (the earliest of the group: a floor split of one splits all)
  const RIDE_GROUPS = [['head', 'face', 'hat', 'hat_strings'], ['arm_l', 'forearm_l', 'sword', 'sword_glow']];
  const syncRiders = () => {
    if (c.loop) return;
    for (const G of RIDE_GROUPS) for (let k = 0; k < 4; k++) {
      const m = Math.min(...G.map(n => firstEnd[n]));
      const late = G.filter(n => firstEnd[n] > m);
      if (!late.length) break;
      for (const n of late) { syncFirst[n].add(m); compilePart(n); }
    }
  };
  syncRiders();
  // S2d round 2 (VB3): while the hat is worn (no hand-over blend), the shipped brim (its lowest square, the hat's pivot plane)
  // stays >= 0.001 b above the head's top corners: a tick where the two interpolations drift closer keys head, face and hat
  // there (the solved frames hold it 0.002 above the base head's top; a cut tick and the tick after it, which holds the snap,
  // are exempt, and so is the blend-in before f0: in game it starts from the previous clip's pose, the three parts together)
  const wornT = F.map((fr, t) => t >= f0 && (fr.q.hat || 'worn') === 'worn' && !fr.q.hatX && !(fr.q.hatT || []).some(v => v) && (fr.q.vis ?? 1) >= .999 && !cuts.includes(t) && !cuts.includes(t - 1));
  const [hbLo, hbHi] = BOX.head;
  const wornGap = t => {
    const hv = compiledD.head[t], tv = compiledD.hat[t];
    if (!shown(hv) || !shown(tv)) return Infinity;
    const hd = fromDisplay('head', hv), ht = fromDisplay('hat', tv);
    let m = Infinity;
    for (const x of [hbLo[0], hbHi[0]]) for (const z of [hbLo[2], hbHi[2]]) m = Math.min(m, -rot(conjQ(ht.q), sub(add(hd.t, rot(hd.q, [x, hbHi[1], z])), ht.t))[1]);
    return m;
  };
  // a rider check on what ships: measure(t) >= 0 on every active tick, else the parts key together at the worst tick
  const riderSplit = (parts, active, measure) => {
    for (let guard = 0; guard < 200; guard++) {
      let worst = null;
      for (let t = 0; t <= c.len; t++) if (active[t]) { const g = measure(t); if (g < 0 && (!worst || g < worst.g)) worst = {t, g}; }
      if (!worst || parts.every(n => extraSplit[n].has(worst.t))) return worst;
      for (const n of parts) { extraSplit[n].add(worst.t); compilePart(n); }
    }
    return null;
  };
  // the cup in her right hand (S2d round 2): no cup point more than 0.03 inside the shipped right forearm's box
  const cupT = F.map((fr, t) => t >= f0 && fr.q.cup === 'hand' && (fr.q.vis ?? 1) >= .999 && !cuts.includes(t) && !cuts.includes(t - 1));
  const cupFit = t => {
    const fv = compiledD.forearm_r[t], cv = compiledD.cup[t];
    if (!shown(fv) || !shown(cv)) return 0;
    const fa = fromDisplay('forearm_r', fv);
    return .03 - Math.max(...worldPoints(modelOn('cup', F[t].p), 'cup', fromDisplay('cup', cv)).map(P => boxDepth(P, fa, BOX.forearm_r)));
  };
  const wornSplit = () => {
    const w = riderSplit(['head', 'face', 'hat'], wornT, t => wornGap(t) - .001);
    riderSplit(['forearm_r', 'cup'], cupT, cupFit);
    return w && {t: w.t, g: w.g + .001};
  };
  wornSplit(); syncRiders();
  // the blade at the clip events (as shipped): no sample inside a body box (1 cm in); a failing event keys the blade, the part it
  // enters (with the parts riding it: the face, the worn hat and its strings on the head) and the sword arm at that tick (up to
  // three rounds), then reports what is left
  const eventFails = () => {
    const out = [];
  for (const [ev, te] of Object.entries(c.events)) {
    const sw = fromDisplay('sword', compiledD.sword[te]);
    if (!shown(compiledD.sword[te])) continue;
    const ax = rot(sw.q, [0, 1, 0]);
    for (const n of freeRight(F[te].q) ? [...BODY_BOX_PARTS, 'forearm_r'] : BODY_BOX_PARTS) {
      const v = fromDisplay(n, compiledD[n][te]);
      if (Math.min(...v.s) < 1e-4) continue;
      const [lo, hi] = BODY_BOX[n];
      let deep = 0;
      for (let k = 0; k <= 40; k++) {
        const y = SWORD_BLADE[0] + (SWORD_BLADE[1] - SWORD_BLADE[0]) * k / 40, P = add(sw.t, ax.map(x => x * y * sw.s[1]));
        const L = rot(conjQ(v.q), sub(P, v.t)).map((x, i) => x / v.s[i]);
        deep = Math.max(deep, Math.min(...[0, 1, 2].flatMap(i => [L[i] - lo[i], hi[i] - L[i]])));
      }
      if (deep > .01) out.push({n, te, msg: `${c.name} ${ev}@${te} ${n}: the blade ${deep.toFixed(3)} b inside`});
    }
  }
    return out;
  };
  for (let round = 0; round < 3; round++) {
    const fails = eventFails();
    if (!fails.length) break;
    const redo = new Set();
    for (const f of fails) for (const n of [f.n, ...(RIDERS[f.n] || []), 'sword', 'sword_glow', 'arm_l', 'forearm_l']) if (!extraSplit[n].has(f.te)) { extraSplit[n].add(f.te); redo.add(n); }
    if (!redo.size) break;
    for (const n of redo) compilePart(n);
    wornSplit(); syncRiders();
  }
  // V1 (HR-47): the fists, the hilt and the guard out of her head / torso as shipped (after the blend-in; cut ticks and the tick
  // after them exempt): a tick where the interpolation brings a sample in keys the arms, the sword and the head / torso there
  {
    const clearT = F.map((fr, t) => free(t) && !cuts.includes(t) && !cuts.includes(t - 1));
    const shipped = t => n => { const v = compiledD[n][t]; return shown(v) ? fromDisplay(n, v) : null; };
    const worstAt = t => Math.max(-1, ...Object.values(clearDepths(shipped(t))));
    for (let k = 0; k < 2; k++) { riderSplit(CLEAR_PARTS, clearT, t => CLEAR_GATE - .002 - worstAt(t)); syncRiders(); }
    wornSplit();
    const W = {};
    F.forEach((fr, t) => {
      if (!clearT[t]) return;
      const d = clearDepths(shipped(t));
      for (const [k, v] of Object.entries(d)) { if (!(k in W) || v > W[k]) W[k] = v; if (v >= CLEAR_GATE) clearErrors.push(`${c.name} t${t} ${k} ${v.toFixed(3)} b inside`); }
    });
    CLEAR_WORST[c.name] = Object.fromEntries(Object.entries(W).map(([k, v]) => [k, +v.toFixed(3)]).sort());
    retargetTable[c.name].clear = CLEAR_WORST[c.name];
  }
  // V1: a part whose shipped frame drifts beyond TOL x 1.25 after its first key (a span starting the tick after a reveal snap holds
  // the snap's value one tick: the scabbard moved by scabFwd under the seated hilt's reveal, cs1 104) keys at that tick too
  for (const n of PART_NAMES) {
    if (HIDDEN.includes(n)) continue;
    for (let guard = 0; guard < 20; guard++) {
      const seq = keyLists[n].seq;
      let bad = -1;
      for (let t = firstEnd[n] + 1; t <= c.len && bad < 0; t++) if (free(t) && !cuts.includes(t) && !cuts.includes(t - 1) && !nearSolved(compiledD[n][t], written(seq[t]), n)) bad = t;
      if (bad < 0 || extraSplit[n].has(bad)) break;
      // (the scabbard and its seated hilt, the sword and its glow share one transform: they key together)
      for (const m of [n, ...({scabbard: ['hilt_sheathed'], hilt_sheathed: ['scabbard'], sword: ['sword_glow'], sword_glow: ['sword']}[n] || [])]) { extraSplit[m].add(bad); compilePart(m); }
    }
  }
  for (const f of eventFails()) bladeErrors.push(f.msg);
  { const w = wornSplit(); if (w) wornErrors.push(`${c.name} t${w.t}: the worn brim ${w.g.toFixed(4)} b over the head's top corners as shipped (< 0.001)`); }
  // S2d round 3 (C3-1): after each part's first key (before it: the blend-in from the previous clip's pose), what ships stays
  // near the solved frame (nearSolved: TOL x 1.25) on every tick; a cut tick and the tick after it (the snap) are exempt
  for (const n of PART_NAMES) {
    if (HIDDEN.includes(n)) continue;
    const seq = keyLists[n].seq;
    for (let t = firstEnd[n] + 1; t <= c.len; t++) {
      if (cuts.includes(t) || cuts.includes(t - 1) || nearSolved(compiledD[n][t], written(seq[t]), n)) continue;
      const x = compiledD[n][t], y = written(seq[t]);
      tolErrors.push(`${c.name} ${n} t${t}: ${qAngle(x.q, y.q).toFixed(1)} deg / ${len(sub(x.t, y.t)).toFixed(3)} b off the solved frame`);
    }
  }
  // per-tick checks on what ships: floor (every shown model point; the blade / scabbard tips), culling, 1-tick turns
  const rootU = t => rootAt(c.name, t)?.p[1] || 0;      // a scene that holds her root in the air: the floor is that far below it
  for (let t = 0; t <= c.len; t++) {
    for (const n of PART_NAMES) {
      const v = compiledD[n][t];
      if (!shown(v)) continue;
      const pts = worldPoints(modelOn(n, F[t].p), n, fromDisplay(n, v));
      if (!pts.length) continue;
      const y = Math.min(...pts.map(P => P[1]));
      if (y + rootU(t) < -.01 && free(t)) floorErrors.push(`${c.name} t${t} ${n}: lowest point ${y.toFixed(3)} b`);
      const over = Math.max(...pts.map(P => cullOverhang(P, CULL)));
      if (over > 0) cullWarn.push(`${c.name} t${t} ${n} ${over.toFixed(2)} b`);
      if (t && !cuts.includes(t) && shown(compiledD[n][t - 1])) { const a = qAngle(compiledD[n][t - 1].q, v.q); if (a > 120) motionErrors.push(`${c.name} ${n} t${t - 1}->${t}: ${a.toFixed(0)} degrees`); }
    }
    for (const n of ['sword', 'scabbard']) { const P = tipOf(F[t], n); if (P && P[1] < (n === 'sword' ? .0 : 0)) floorErrors.push(`${c.name} t${t} ${n} tip ${P[1].toFixed(3)} b`); }
  }
  // the keys as shipped and the 1-key turn errors of the final compile of every part
  // 12-22f: the lead-in of a loop. A walk keyed tick by tick has a first key of one tick: when an attack ended, her whole body was in the
  // walk within that tick. So a loop whose first keys are shorter than its blend has a start key of its own in the first cycle after
  // rig/play: at tick 0 every part goes to the pose of tick f0 in f0 ticks. The ticks 0 .. f0 - 1 of every later cycle are the runner's
  // ticks len .. len + f0 - 1; after them it goes on at f0
  const lead = c.loop && c.loop[0] === 0 && c.loop[1] === c.len && PART_NAMES.some(n => !HIDDEN.includes(n) && keyLists[n].keyList[0].to < f0) ? f0 : 0;
  // (ways[i]: used at #gl i + 1: 1 = after the glide)
  const ways = GLIDE_IN[c.name] ? [['glide', 4], ...(CHAIN_IN[c.name] || []).map(x => [x.from, x.at])].map(([a, t]) => wayIn(c, F, compiledD, keyLists, f0, a, t)) : [], way = ways[0] || null;
  // a key of two ticks and more also says when it is there, as a tick of the clip (hrRigT): PortalCooldown, a field a display neither counts
  // down nor sends to the client. The slow motion of a perfect dodge stretches what is left of a key from it (player/def/beat/st/left)
  const end = (t, dur) => (dur >= 2 ? `,PortalCooldown:${t + dur}` : '');
  for (const [i, w] of ways.entries()) for (const [t, n, dur, v] of w.keys) { add_(t, `execute if score #gl ${OBJ}T matches ${i + 1} run data merge entity ${uuidOf(n)} {start_interpolation:0,interpolation_duration:${dur},transformation:${nbt(v)}${end(t, dur)}}`); keys++; }
  const addC = (t, l) => { if (!lead) add_(t, l); else if (t < c.len) { add_(t, l); if (t < lead) add_(c.len + t, l); } };      // (a line of clip tick t, in every cycle)
  for (const n of PART_NAMES) {
    const {keyList, seq, partMotion} = keyLists[n];
    motionErrors.push(...partMotion);
    const put_ = (t, dur, to, pre = '', pose = null) => { add_(t, `${pre}data merge entity ${uuidOf(n)} {start_interpolation:0,interpolation_duration:${dur},transformation:${nbt(pose || seq[to])}${end(t, dur)}}`); keys++; };
    if (lead) put_(0, ...(HIDDEN.includes(n) ? [0, 0] : [lead, lead]));
    const own = way && SWORD_ARM.includes(n) && !HIDDEN.includes(n) ? `execute unless score #gl ${OBJ}T matches 1${ways.length > 1 ? '..' + ways.length : ''} run ` : '';
    for (const k of keyList) if (!lead || !HIDDEN.includes(n)) put_(k.at < lead ? c.len + k.at : k.at, k.dur, k.to, way && k.at < way.n ? own : '', k.pose);
    if (n === 'sword') {
      bladeF0[c.name] = Math.min(c.len, ...keyList.filter(k => k.at === 0).map(k => k.to));
      if (way) bladeGl[c.name] = way.n;      // (after the glide the blade is where the track has it from this tick on)
      // the sword part as the client shows it each tick (translation, left rotation): the blade between two ticks is the
      // interpolation of these (blade.py Shown), not of the blade's end points
      bladeSw[c.name] = compiledD[n].map(v => ({p: v.t.map(x => +x.toFixed(5)), q: v.q.map(x => +x.toFixed(5))}));
    }
  }
  for (const [name, [clip, t]] of Object.entries(SHADOWS)) if (clip === c.name) {
    if ((F[t].q.vis ?? 1) < .999) throw new Error(`shadow ${name}: at tick ${t} of ${clip} she is not whole`);
    writeShadow(name, clip, t, Object.fromEntries(PART_NAMES.map(n => [n, F[t].d[n]])), F[t].p);
  }
  // discrete channels: hands and face (model swaps through rig/m/*), the re-parent states (stored), at tick 0 and changes
  F.forEach((fr, t) => {
    const prv = t ? F[t - 1].p : null;
    for (const [ch, part] of Object.entries(HAND_PART)) if (!prv || fr.p[ch] !== prv[ch]) addC(t, `function ${NS}/m/${part}/${fr.p[ch]}`);
    if (!prv || fr.p.face !== prv.face) addC(t, `function ${NS}/m/face/${fr.p.face}`);
    for (const [ch, st] of Object.entries(STATE_STORE)) if (!prv || fr.p[ch] !== prv[ch]) {
      const i = STATE_VALUES[ch].indexOf(fr.p[ch]);
      if (i < 0) throw new Error(`clip ${c.name} t${t}: ${ch} = ${fr.p[ch]} is not a contract value`);
      addC(t, `scoreboard players set @s ${OBJ}${st} ${i}`);
    }
  });
  // tick 0: show a hidden rig
  const head0 = `execute if score @s ${OBJ}S matches 1 run scoreboard players set @s ${OBJ}S 0`;
  byTick.has(0) ? byTick.get(0).unshift(head0) : add_(0, head0);
  for (const [t, L] of Object.entries(c.lines || {})) for (const l of L) addC(+t, l);
  const ticks = [...byTick.keys()].sort((x, y) => x - y);
  for (const t of ticks) fn(`c/${c.name}/k/${t}`, byTick.get(t));
  keyFiles += ticks.length; keyLines += keys;
  // runner: loop (whole clip) / plays a hold span through then holds / holds the last pose
  const lp = c.loop;
  const head = [`# ${c.name}: ${c.len} t${lp ? (lp[1] === c.len ? `, loops ${lp[0]}-${lp[1]}` : ` (hold span ${lp[0]}-${lp[1]})`) : ', holds the last pose'}. @s = rig anchor.`];
  if (lead) head[0] = head[0].replace('. @s = rig anchor.', `; the first ${lead} t lead in from the pose before, ticks 0-${lead - 1} of a later cycle are ${c.len}-${c.len + lead - 1}. @s = rig anchor.`);
  if (lp && lp[1] === c.len) head.push(`execute if score @s ${OBJ}T matches ${c.len + lead}.. run scoreboard players set @s ${OBJ}T ${lead || lp[0]}`);
  else head.push(`execute if score @s ${OBJ}T matches ${c.len + 1}.. run return run scoreboard players set @s ${OBJ}T ${c.len + 1}`);
  const leaf = list => list.map(t => `execute if score @s ${OBJ}T matches ${t} run return run function ${NS}/c/${c.name}/k/${t}`);
  const tree = list => {
    if (list.length <= 8) return leaf(list);
    const g = Math.ceil(list.length / Math.ceil(list.length / 8)), out = [];
    for (let i = 0; i < list.length; i += g) {
      const part = list.slice(i, i + g), name = `c/${c.name}/b/${part[0]}_${part[part.length - 1]}`;
      fn(name, leaf(part));
      out.push(`execute if score @s ${OBJ}T matches ..${part[part.length - 1]} run return run function ${NS}/${name}`);
    }
    if (out.length > 12) {
      const out2 = [], g2 = Math.ceil(out.length / Math.ceil(out.length / 8));
      for (let i = 0; i < out.length; i += g2) {
        const part = out.slice(i, i + g2), last = /matches \.\.(\d+)/.exec(part[part.length - 1])[1], first = /b\/(\d+)_/.exec(part[0])[1];
        const name = `c/${c.name}/b2/${first}_${last}`;
        fn(name, part);
        out2.push(`execute if score @s ${OBJ}T matches ..${last} run return run function ${NS}/${name}`);
      }
      return out2;
    }
    return out;
  };
  fn(`c/${c.name}/run`, [...head, ...tree(ticks)]);
  // (#gl: what does she come from? asked before the clip id changes. A glide that has just begun or is only queued - a flinch ended
  // and the attack was picked at once, or she closed in on a player who came toward her - still has the blade before her: glideFrom)
  const glq = way ? [`scoreboard players set #gl ${OBJ}T 0`, `execute if score @s ${OBJ}C matches ${CLIPS.find(x => x.name === 'glide').id} if score @s ${OBJ}T matches ${glideFrom(c.name)}.. run scoreboard players set #gl ${OBJ}T 1`,
    ...ways.slice(1).map((_, i) => { const x = CHAIN_IN[c.name][i]; return `execute if score @s ${OBJ}C matches ${CLIPS.find(y => y.name === x.from).id} if score @s ${OBJ}T matches ${x.when} run scoreboard players set #gl ${OBJ}T ${i + 2}`; })] : [];
  fn(`play/${c.name}`, [`# Play clip ${c.name} (${c.len} t) from its tick 0 at the next rig/tick (event e lands on the e-th rig/tick after this call). @s = rig anchor.`,
    ...glq, `scoreboard players set @s ${OBJ}C ${c.id}`, `scoreboard players set @s ${OBJ}T -1`]);
  fn(`start/${c.name}`, [`# Start clip ${c.name} now (tick 0 applied immediately). @s = rig anchor.`, ...glq, `scoreboard players set @s ${OBJ}C ${c.id}`,
    `scoreboard players set @s ${OBJ}T 0`, `function ${NS}/c/${c.name}/k/0`]);
  anchorTable[c.name] = Object.fromEntries(ANCHORS.map(a => [a, [...F, ...F.slice(1, lead + 1), F[lead || c.len]].map(fr => fmtA(fr.o._anchors[a]))]));
  if (c.name === 'idle') KEEP_F[c.name] = F.map(fr => ({o: fr.o, p: fr.p, q: fr.q, d: fr.d}));
  clipInfo[c.name] = {id: c.id, len: c.len, loop: lp ? [...lp] : null, ...(lead ? {lead} : {}), ...(way ? {glide_in: way.n, glide_from: glideFrom(c.name)} : {}), ...(ways.length > 1 ? {chain_in: CHAIN_IN[c.name]} : {}), events: c.events, owner: c.owner, key_files: ticks.length, keys,
    keys_per_tick: +(keys / (c.len + 1)).toFixed(1), source: c.src || '', note: c.note || '', authored: !!byName[c.name] && !byName[c.name].placeholder, ...(byName[c.name]?.placeholder ? {placeholder: true} : {})};
  if (debugDp && (debugClips.includes('all') || debugClips.includes(c.name))) {
    for (let t = 0; t <= c.len; t += debugStep) {
      const p = F[t].p;
      putDebug(`hr_dbg/${c.name}/${t}`, [...PART_NAMES.map(n => `data merge entity ${uuidOf(n)} {start_interpolation:0,interpolation_duration:0,transformation:${nbt(written(compiledD[n][t]))}}`),
        swap('forearm_l', HAND_MODELS.forearm_l[p.hL]), swap('forearm_r', HAND_MODELS.forearm_r[p.hR]), swap('face', FACE_MODELS[p.face])]);
    }
  }
}
const fail = (title, list) => { if (list.length) { const m = `${title}:\n  ${list.slice(0, +(arg('--show') || 40)).join('\n  ')}${list.length > 40 ? `\n  ... ${list.length} in all` : ''}`; if (flag('--allow-steps')) console.warn(m); else throw new Error(m); } };
fail('floor (no shown element below the feet)', floorErrors);
fail('the blade through her body at a clip event', bladeErrors);
fail('the worn hat on the head as shipped', wornErrors);
fail('a fist / hilt / guard sample inside her head or torso as shipped (V1, HR-47)', clearErrors);
fail('what ships off the solved frame after the first key (beyond TOL x 1.25)', tolErrors);
fail('rotations above 120 degrees per tick or per key', motionErrors);
fail('a correction guard at its bound (scarlet_pose.mjs GUARD_BOUND)', boundErrors);
fail('culling box overhang', cullWarn);
// ---- the cinematic tracks and contacts (H2c; hr_design.md §4.3): stage frame ST(r, u, f) ------------------------------------------
// stage point of a rig-frame point P for a root {p: [r, u, f], yaw} (yaw 0 = facing +f, + = turning to her right; rig +X = her left,
// -Z = her front): r = p.r - x cos(yaw) - z sin(yaw), u = p.u + y, f = p.f + x sin(yaw) - z cos(yaw)
const toStage = (R, P) => { const a = R.yaw * Math.PI / 180, c = Math.cos(a), s_ = Math.sin(a); return [R.p[0] - P[0] * c - P[2] * s_, R.p[1] + P[1], R.p[2] + P[0] * s_ - P[2] * c]; };
const toStageDir = (R, P) => toStage({p: [0, 0, 0], yaw: R.yaw}, P);
const segDist = (P, A, B) => { const ab = sub(B, A), u = Math.max(0, Math.min(1, dot(sub(P, A), ab) / Math.max(1e-9, dot(ab, ab)))); return len(sub(P, add(A, times(ab, u)))); };
const contactErrors = [], contactReport = {}, mutualErrors = [];
if (cineMod && cineMod.rootAt) {
  const r3 = v => v.map(x => +x.toFixed(3));
  const out = {schema: 1, source: 'tools/build_scarlet_rig.mjs (clips tools/scarlet_cine.mjs)',
    _doc: 'Her side of the cutscene contacts (hr_design.md §4.3, §5.3): per cinematic clip, per clip tick, her points in the stage frame ST(r, u, f) (origin = the avatar\'s feet, f toward her, r to the actor\'s right, u up; blocks). root = [r, u, f, yaw] = the root track the clip is choreographed to (scarlet_cine.mjs ROOTS: her body as the sequence moves it; yaw 0 faces +f, 180 faces the actor); hilt / tip = the grip centre and the tip of her sword (null while it is not in her hand); hand_l / hand_r = the grips; elbow_l; foot_l / foot_r = the soles; pelvis = its pivot; head; hat_crown; brim = [centre, normal] of the hat brim (radius brim_r); mouth (on the face); cup / bottle = [rim centre, axis] while in her hand (null otherwise). seq = the sequence and the #sq tick of clip tick 0. Generated: never edit.',
    brim_r: HAT.R, tol: cineMod.TOL || null, contacts: [], clips: {}};
  for (const n of cineNames) {
    const T = cineTracks[n]; if (!T) continue;
    const info = cineMod.SEQ_OF[n] || {seq: 'story', t0: 0};
    const rows = T.map((P, t) => ({R: rootAt(n, t), P}));
    if (!rows[0].R) { out.clips[n] = {len: CONTRACT[n].len, seq: info || null, staged: false}; continue; }
    const col = k => rows.map(({R, P}) => (P[k] ? r3(toStage(R, P[k])) : null));
    out.clips[n] = {len: CONTRACT[n].len, seq: info, cuts: [...(CLIPS.find(c => c.name === n)?.cuts || [])], staged: true, root: rows.map(({R}) => [...r3(R.p), +R.yaw.toFixed(2)]),
      hilt: col('hilt'), tip: col('tip'), hand_l: col('hand_l'), hand_r: col('hand_r'), elbow_l: col('elbow_l'), foot_l: col('foot_l'), foot_r: col('foot_r'),
      pelvis: col('pelvis'), head: col('head'), hat_crown: col('hat_crown'),
      brim: rows.map(({R, P}) => (P.brim ? [r3(toStage(R, P.brim.c)), r3(toStageDir(R, P.brim.n))] : null)),
      mouth: col('mouth'), cup: rows.map(({R, P}) => (P.cup ? [r3(toStage(R, P.cup.rim)), r3(toStageDir(R, P.cup.up))] : null)),
      bottle: rows.map(({R, P}) => (P.bottle ? [r3(toStage(R, P.bottle.rim)), r3(toStageDir(R, P.bottle.up))] : null))};
    // the contact rows of this clip (her side): the distance per tick, the worst kept
    for (const K of (cineMod.CONTACTS || []).filter(k => k.clip === n)) {
      let worst = 0, at = K.t0;
      for (let t = K.t0; t <= K.t1; t++) {
        const {R, P} = rows[t], S = k => toStage(R, P[k]);
        let d;
        if (K.kind === 'blade') d = P.hilt ? segDist(K.p, S('hilt'), S('tip')) : 9;
        else if (K.kind === 'forearm_l') d = segDist(K.p, S('elbow_l'), S('hand_l'));
        else if (K.kind === 'brim') { if (!P.brim) d = 9; else { const c = toStage(R, P.brim.c), nn = toStageDir(R, P.brim.n), v = sub(K.p, c), h = dot(v, nn), rad = len(sub(v, times(nn, h))); d = Math.hypot(h, rad - HAT.R); } }
        else if (K.kind === 'body') d = Math.min(...P.boxes.map(b => { const L = rot([-b.q[0], -b.q[1], -b.q[2], b.q[3]], sub(toRig(R, K.p), b.t)), [lo, hi] = BOX[b.n]; return Math.hypot(...L.map((x, i) => Math.max(lo[i] - x, 0, x - hi[i]))); }));
        else d = len(sub(K.p, S(K.kind)));
        if (d > worst) { worst = d; at = t; }
      }
      contactReport[K.id] = {clip: n, ticks: [K.t0, K.t1], kind: K.kind, point: K.p, tol: K.tol, worst: +worst.toFixed(3), at};
      out.contacts.push({id: K.id, ...contactReport[K.id]});
      if (worst > K.tol) contactErrors.push(`${K.id} (${n} ${K.t0}-${K.t1}, ${K.kind}): ${worst.toFixed(3)} b from ST(${K.p}) at t${at} > ${K.tol}`);
    }
  }
  // (HF-B, HB-01) the mutual rows (scarlet_cine.mjs MUTUAL): her points against the actor's (lane H3's manifest, the last player
  // rig build), so that a grab / hold / throw meets on both bodies, not each side on its own stage point. A change that moves
  // her side of one: build with --mutual-allow (a warning), then the player rig (its actor follows her tracks), then this again.
  const mf = path.join(here, 'player_motion/cine/manifest.json');
  if (cineMod.MUTUAL && fs.existsSync(mf)) {
    const AM = JSON.parse(fs.readFileSync(mf, 'utf8'));
    for (const m of cineMod.MUTUAL) {
      const H = out.clips[m.clip], A_ = AM.clips[m.clip]?.tick;
      if (!H && ONLY) { console.log(`mutual ${m.id}: ${m.clip} is not in this --only build (not measured)`); continue; }
      if (!H?.staged || !A_) { mutualErrors.push(`${m.id}: no track of ${m.clip}`); continue; }
      if (m.over) {
        let top = m.t0;
        for (let t = m.t0; t <= m.t1; t++) if (H.pelvis[t][1] > H.pelvis[top][1]) top = t;
        const P = H.pelvis[top], Sh = A_.shoulder_r[top], du = P[1] - Sh[1], dxz = Math.hypot(P[0] - Sh[0], P[2] - Sh[2]);
        console.log(`mutual ${m.id}: her pelvis ${du.toFixed(3)} b over the actor's right shoulder, ${dxz.toFixed(3)} b off it at t${top}`);
        if (du < 0 || du > m.up || dxz > m.r) mutualErrors.push(`${m.id} (${m.clip} ${m.t0}-${m.t1}): her pelvis ${du.toFixed(3)} b over the actor's right shoulder (0..${m.up}), ${dxz.toFixed(3)} b off it (<= ${m.r}) at t${top}`);
        continue;
      }
      let worst = 0, at = m.t0;
      for (let t = m.t0; t <= m.t1; t++) {
        const d = Math.min(...[m.actor].flat().map(k => (Array.isArray(m.her) ? segDist(A_[k][t], H[m.her[0]][t], H[m.her[1]][t]) : len(sub(A_[k][t], H[m.her][t])))));
        if (d > worst) { worst = d; at = t; }
      }
      console.log(`mutual ${m.id}: worst ${worst.toFixed(3)} at t${at} (tol ${m.tol})`);
      if (worst > m.tol) mutualErrors.push(`${m.id} (${m.clip} ${m.t0}-${m.t1}): her ${[m.her].flat().join('-')} ${worst.toFixed(3)} b from the actor's ${[m.actor].flat().join(' / ')} at t${at} > ${m.tol}`);
    }
  }
  if (!ONLY) json(path.join(here, 'dev/sim/hr/cine/her_tracks.json'), out);
  else { const pf = path.join(dp, 'her_tracks.json'), prevT = fs.existsSync(pf) ? JSON.parse(fs.readFileSync(pf, 'utf8')) : {clips: {}}; out.clips = {...prevT.clips, ...out.clips}; json(pf, out); for (const [id, c] of Object.entries(contactReport)) console.log(`contact ${id}: worst ${c.worst} at t${c.at} (tol ${c.tol})`); }
}
function toRig(R, S) { const a = R.yaw * Math.PI / 180, c = Math.cos(a), s_ = Math.sin(a), dr = S[0] - R.p[0], df = S[2] - R.p[2]; return [-dr * c + df * s_, S[1] - R.p[1], -dr * s_ - df * c]; }
fail('a cutscene contact off its stage point (hr_design.md §4.3, her side)', contactErrors);
if (mutualErrors.length && flag('--mutual-allow')) console.warn(`mutual rows (--mutual-allow):\n  ${mutualErrors.join('\n  ')}`);
else fail('a mutual contact row: her side and the actor\'s (tools/player_motion/cine/manifest.json) apart (hr_design.md §4.3)', mutualErrors);
compiler.writeDispatch(CLIPS.map(c => ({id: c.id, name: c.name})));

// ---- follow, init, spawn, tick, kill, uninstall, state, flash, face -----------------------------------------------------------
const follow = createRigFollow({ns: NS, obj: OBJ, fn, uuidOf, lists: {all: PART_NAMES}, fixed: ['shadow'], staticSkip: true,
  comment: '# Parts follow the anchor position and yaw (run as and rotated as the boss at its feet, pitch 0).'});
follow.write();
// stored looks (indices of api.LOOKS / HANDS / PROP_STATES): form, phase, blade, face, the two hands; the re-parent states
// the clips set (hat, sword, scabbard, cup, bottle) are bookkeeping for tests and look_apply
const STORE = {form: 'Form', phase: 'Ph', blade: 'Bl', face: 'Fc', hR: 'HR', hL: 'HL', hat: 'Hat', sword: 'Sw', scabbard: 'Sc', props: 'Pr', cup: 'Cu', bottle: 'Bo'};
const OBJS = [`${OBJ}C`, `${OBJ}T`, `${OBJ}F`, `${OBJ}Y`, `${OBJ}S`, ...Object.values(STORE).map(s => OBJ + s), ...follow.objectives];
const anJson = JSON.stringify(anchorTable), anVer = parseInt(crypto.createHash('sha1').update(anJson).digest('hex').slice(0, 7), 16);
fn('init', ['# Rig objectives (safe on every load). hrRigC clip id, hrRigT clip tick (-1 = queued), hrRigF hit flash, hrRigY face scratch,',
  '# hrRigS state (0 normal, 1 hidden), stored looks hrRigForm / Ph / Bl / Fc / HR / HL / Hat / Sw / Sc / Pr / Cu / Bo (indices of',
  '# api.LOOKS, HANDS, PROP_STATES); hrRigQ* the follow cache. The anchor table (storage rlk:hr rig.an) loads once per version.',
  ...OBJS.map(o => `scoreboard objectives add ${o} dummy`),
  `execute unless data storage rlk:hr rig{anv:${anVer}} run function ${NS}/an/load`]);
// rest transforms: the idle clip's tick 0 for each re-parent state the look functions apply
const idleClip = CLIPS.find(c => c.name === 'idle');
const restOf = over => {
  const c = {...idleClip, keys: [[0, {...idleClip.keys[0][1], ...over}, 'io'], [1, {...idleClip.keys[0][1], ...over}, 'io']], len: 1, loop: null};
  return solveClip(c)[0];
};
const REST = restOf({});
// ---- the built dimensions (S2d) and the contract asserts (api.py is the contract: S:hr/contract.md §7) ----------------------------
const DIMS = (() => {
  const F0 = KEEP_F.idle[0].o, worldOf = (n, fr) => worldPoints(modelOn(n, fr.p), n, fr.o[n]);
  const headTop = add(F0.head.t, rot(F0.head.q, [0, .5, 0]))[1];      // the head's base box, its top face centre
  let hullTop = 0;
  for (const fr of KEEP_F.idle) for (const n of PART_NAMES) { const v = fr.o[n]; if (!v || v.s[0] < 1e-4) continue; for (const P of worldOf(n, fr)) hullTop = Math.max(hullTop, P[1]); }
  return {height_idle: +headTop.toFixed(4), hat_top: +F0._anchors.hat_crown[1].toFixed(4), hull_top: +hullTop.toFixed(4),
    hat: {R: HAT.R, crownR: HAT.crownR, crownH: HAT.crownH, crown_y0: +(HAT.gap * 3 + .002).toFixed(4), brim: SK.brim, tilt: SK.brimTilt, hand: SK.hatHand, back: SK.hatBack},
    strings: {...STRINGS, painted: stringPoints()}, sash: SASH.tails,
    sword: {len: +(SWORD.tip - SWORD.pommel).toFixed(4), tip: SWORD.tip, blade_lo: SWORD.bladeLo, guard: SWORD.guard, pommel: SWORD.pommel, grip_lo: SWORD.gripLo, grip_hi: SWORD.gripHi,
      display_scale: PART_SCALE.sword},
    scabbard: {L: SCAB.L, display_scale: PART_SCALE.scabbard},
    item_sword: {len: ITEM_SWORD.len, scale: MODEL_SCALE.item_sword, units: +(ITEM_SWORD.len * 16 / MODEL_SCALE.item_sword).toFixed(2)},
    seat_top: SUPPORTS.stone.T, stone: SUPPORTS.stone, seat_items: {bottle: SUPPORTS.stone.bottle, cup: SUPPORTS.stone.cup},
    hat_rest: Object.fromEntries(Object.entries(HAT_REST).map(([k, v]) => [k, v.t])), hat_face: HAT_FACE, shadow_r: STUB.shadow.radius,
    contacts: {grip: SK.fore, brim_hold: SK.brimHold, hilt: SK.hilt, throat: SK.throat, lip_mouth: SK.lipMouth, cup_hand: CUP.hand, cup_centre: CUP.centre,
      bottle_neck: BOTTLE.neck, two_hand: SK.twoHand, hat_floor_hold: {inset: .02, up: HAT_FLOOR_HOLD}}};
})();
{
  const bad = [];
  if (Math.abs(API.HEIGHT - DIMS.height_idle) > .02) bad.push(`api.HEIGHT ${API.HEIGHT} vs the idle-t0 head top ${DIMS.height_idle}`);
  if (Math.abs(API.HAT_TOP - DIMS.hat_top) > .01) bad.push(`api.HAT_TOP ${API.HAT_TOP} vs the idle-t0 hat crown ${DIMS.hat_top}`);
  if (Math.abs(API.BRIM_D - 2 * HAT.R) > 1e-9) bad.push(`api.BRIM_D ${API.BRIM_D} vs 2 x HAT.R ${2 * HAT.R}`);
  if (Math.abs(API.SWORD_LEN - DIMS.sword.len) > .01) bad.push(`api.SWORD_LEN ${API.SWORD_LEN} vs the sword ${DIMS.sword.len}`);
  if (Math.abs(API.SCABBARD_LEN - SCAB.L) > .01) bad.push(`api.SCABBARD_LEN ${API.SCABBARD_LEN} vs SCAB.L ${SCAB.L}`);
  if (API.ITEM_SWORD_LEN !== ITEM_SWORD.len || API.ITEM_SWORD_SCALE !== MODEL_SCALE.item_sword) bad.push(`api.ITEM_SWORD_LEN / SCALE ${API.ITEM_SWORD_LEN} / ${API.ITEM_SWORD_SCALE} vs ${ITEM_SWORD.len} / ${MODEL_SCALE.item_sword}`);
  const m = API.BOSS.hit.h - DIMS.hull_top;
  if (!(m >= .05 - 1e-9 && m <= .12 + 1e-9)) bad.push(`the registry hit h ${API.BOSS.hit.h} - the idle hull top ${DIMS.hull_top} = ${m.toFixed(3)} (want 0.05..0.12)`);
  if (bad.length) throw new Error('contract (api.py) differs from the built rig:\n  ' + bad.join('\n  '));
}
const REST_STATE = {
  hat: Object.fromEntries(LOOKS.hat.map(v => [v, restOf({hat: v, ...(v === 'hand' ? {aR: [80, 40, .9]} : {})})])),
  scabbard: Object.fromEntries(LOOKS.scabbard.map(v => [v, restOf({scab: v, ...(v === 'hand' ? {hR: 'grip', scE: -60} : {})})])),
  sword: Object.fromEntries(LOOKS.sword.map(v => [v, restOf({sword: v})])),
};
const summon = n => summonPart({uuid: uuidInts(n), tags: TAGS(n), item: itemId(DEFAULT_MODEL[n]), brightness: PART_BRIGHT[n], pose: written(REST.d[n]),
  viewRange: VIEW_RANGE, cull: CULL});
const defaults = [['form', 0, LOOKS.form.length - 1], ['phase', 0, 1], ['blade', 0, 5], ['face', 0, 2], ['hR', 0, 2], ['hL', 1, 2], ['hat', 0, 4], ['sword', 0, 2], ['scabbard', 1, 2], ['props', 0, 0], ['cup', 0, 2], ['bottle', 0, 2]];
fn('spawn', ['# @s = the boss (the anchor), at its feet. Kills old parts, summons the 29 parts (fixed UUIDs 524c4b4d-4852-4400-8000-0000000000NN) and the',
  '# shadow helper (…40) in the rest pose, re-applies the stored form / phase / blade / face / hands, and queues idle.', `function ${NS}/init`, `function ${NS}/kill`,
  ...defaults.map(([k, d, hi]) => `execute unless score @s ${OBJ}${STORE[k]} matches 0..${hi} run scoreboard players set @s ${OBJ}${STORE[k]} ${d}`),
  `scoreboard players set @s ${OBJ}S 0`, `scoreboard players set @s ${OBJ}F 0`,
  ...PART_NAMES.map(summon), summonShadow({uuid: uuidInts('shadow'), tags: SHADOW_TAGS, item: itemId('empty'), radius: STUB.shadow.radius, strength: .7, viewRange: VIEW_RANGE, cull: CULL}),
  `function ${NS}/look_apply`, `function ${NS}/play/idle`, `execute rotated as @s rotated ~ 0 run function ${NS}/follow_now`]);
fn('spawn_hidden', ['# As spawn, then hidden (every part at scale 0 until the next play / start). @s = the boss, at its feet.', `function ${NS}/spawn`, `function ${NS}/state/hidden`]);
fn('tick', ['# @s = the boss (the anchor), at its feet, once per game tick (the core calls it). Missing parts respawn; hidden: only the',
  '# follow runs until a clip is queued (its tick 0 shows the rig again).',
  `execute unless entity ${uuidOf('pelvis')} run function ${NS}/spawn`,
  `execute rotated as @s rotated ~ 0 run function ${NS}/follow`,
  `execute if score @s ${OBJ}F matches 1.. run function ${NS}/flash_tick`,
  `execute if score @s ${OBJ}S matches 1 unless score @s ${OBJ}T matches -1 run return 0`,
  `scoreboard players add @s ${OBJ}T 1`, `function ${NS}/run`]);
fn('kill', ['# Removes every rig part, the shadow helper and the anchor marker.', 'kill @e[type=item_display,tag=rlk_hr_part]', 'kill @e[type=marker,tag=rlk_hr_anchor]']);
fn('uninstall', ['# Removes the rig, the anchor marker, the face marker, the rig objectives and the rig storage (rlk:hr rig).', `function ${NS}/kill`,
  'kill @e[type=marker,tag=rlk_hr_face]', ...OBJS.map(o => `scoreboard objectives remove ${o}`), 'data remove storage rlk:hr rig']);
fn('state/hidden', ['# Hidden: every part at scale 0 where it stands (never moved, never below the floor), no clip runs, the parts keep following',
  '# the anchor. The next play/start shows the rig again. @s = the boss.', `scoreboard players set @s ${OBJ}S 1`, `scoreboard players set @s ${OBJ}T 0`,
  ...PART_NAMES.map(n => `data merge entity ${uuidOf(n)} {start_interpolation:0,interpolation_duration:0,transformation:{scale:[0f,0f,0f]}}`)]);
fn('state/normal', ['# Visible again. From hidden: the current clip restarts from its tick 0 at the next rig/tick (its keys show every part);',
  '# already visible: nothing changes (pattern cancels call it freely). @s = the boss.',
  `execute if score @s ${OBJ}S matches 1 run scoreboard players set @s ${OBJ}T -1`, `scoreboard players set @s ${OBJ}S 0`]);
const FLASH = PART_NAMES.filter(n => !['sword_glow', 'cup', 'bottle', 'hilt_sheathed'].includes(n));
fn('flash', ['# Hit feedback: the body outlines white-pink for 3 ticks. @s = the boss.', `scoreboard players set @s ${OBJ}F 3`,
  ...FLASH.map(n => `data merge entity ${uuidOf(n)} {Glowing:1b,glow_color_override:16767725}`)]);
// (a write that is not a pose carries a changed shadow_strength - her parts have no shadow -: without a changed render property the client would play the last step of
// every part again; s = its two decimals, another one for every colour)
fn('outline', ['# {c, t, s}: the body in an outline of the colour c (r x 65536 + g x 256 + b) for t ticks: her tells. s: two digits, another one for every colour (a write must change',
  '# a property the client draws with, or it plays the last step of every part again). @s = the boss. (macro)', `$scoreboard players set @s ${OBJ}F $(t)`,
  ...FLASH.map(n => `$data merge entity ${uuidOf(n)} {Glowing:1b,glow_color_override:$(c),shadow_strength:0.$(s)f}`)]);
fn('flash_tick', ['# Internal: counts the flash down.', `scoreboard players remove @s ${OBJ}F 1`, `execute if score @s ${OBJ}F matches ..0 run function ${NS}/flash_off`]);
fn('flash_off', ['# Internal: end of the hit flash.', `scoreboard players set @s ${OBJ}F 0`, ...FLASH.map(n => `data merge entity ${uuidOf(n)} {Glowing:0b,shadow_strength:0.93f}`)]);
// H2 (hr_design §5.4): her cutscenes lock the player on a camera stand (FN-cam: a spectator, far from the body), so the rig
// faces the player's body (the avatar in the F5 view; the player in developer mode) instead of the nearest non-spectator
compiler.writeFace({marker: 'rlk_hr_face', maxDeg: 12, target: FACE_BODY});

// ---- models by look (form-aware swaps) ----------------------------------------------------------------------------------------
// m/<part>/<value>: the hand / face model of the current form (the clips call these at their own ticks); m/hat, m/sash: the
// phase variant of the current form; m/body: every fixed part of the current form; m/glow: the blade look of the current form
const FORMS = LOOKS.form.filter(v => v !== 'normal');
const ghostIf = (n, model) => [`execute if score @s ${OBJ}Form matches 1.. run return run ${swap(n, ghostOf(model))}`, swap(n, model)];
for (const [part, map] of Object.entries(HAND_MODELS)) {
  const st = part === 'forearm_r' ? 'HR' : 'HL';
  STUB.hands.forEach((v, i) => fn(`m/${part}/${v}`, [`# The ${part} hand '${v}' (stored ${OBJ}${st} = ${i}) in the current form. @s = the boss.`, `scoreboard players set @s ${OBJ}${st} ${i}`, ...ghostIf(part, map[v])]));
}
LOOKS.face.forEach((v, i) => fn(`m/face/${v}`, [`# The face '${v}' (stored ${OBJ}Fc = ${i}) in the current form. @s = the boss.`, `scoreboard players set @s ${OBJ}Fc ${i}`, ...ghostIf('face', FACE_MODELS[v])]));
for (const [part, nm] of [['hat', 'hat'], ['sash_tails', 'sash']]) {
  fn(`m/${nm}`, [`# Internal: the ${part} model of the stored phase and form.`,
    ...LOOKS.phase.map((ph, i) => `execute if score @s ${OBJ}Ph matches ${i} if score @s ${OBJ}Form matches 1.. run ${swap(part, ghostOf(PHASE_MODELS[part][ph]))}`),
    ...LOOKS.phase.map((ph, i) => `execute if score @s ${OBJ}Ph matches ${i} unless score @s ${OBJ}Form matches 1.. run ${swap(part, PHASE_MODELS[part][ph])}`)]);
}
const FIXED = PART_NAMES.filter(n => !['forearm_r', 'forearm_l', 'face', 'hat', 'sash_tails', 'sword_glow'].includes(n));
fn('m/body', ['# Internal: every fixed part\'s model in the stored form (normal: its own; ghost: its twin textured rlk:mboss/scarlet/ghost).',
  ...FIXED.map(n => `execute if score @s ${OBJ}Form matches 1.. run ${swap(n, ghostOf(DEFAULT_MODEL[n]))}`),
  ...FIXED.map(n => `execute unless score @s ${OBJ}Form matches 1.. run ${swap(n, DEFAULT_MODEL[n])}`)]);
fn('m/glow', ['# Internal: the blade glow (sword_glow): the form\'s own in a glowing form, else the stored blade look.',
  ...FORMS.map((v, i) => `execute if score @s ${OBJ}Form matches ${i + 1} run return run ${swap('sword_glow', BLADE_MODELS[API.FORM[v][1]])}`),
  ...LOOKS.blade.map((v, i) => `execute if score @s ${OBJ}Bl matches ${i} run ${swap('sword_glow', BLADE_MODELS[v])}`)]);
fn('m/bright', ['# Internal: block brightness: 15 for every part in a glowing form; else 13 (sword_glow 15, sash_tails 14 in phase p2).',
  ...PART_NAMES.map(n => `execute if score @s ${OBJ}Form matches 1.. run data merge entity ${uuidOf(n)} {brightness:{block:15,sky:15}}`),
  ...PART_NAMES.filter(n => n !== 'sash_tails').map(n => `execute unless score @s ${OBJ}Form matches 1.. run data merge entity ${uuidOf(n)} {brightness:{block:${PART_BRIGHT[n]},sky:15}}`),
  `execute unless score @s ${OBJ}Form matches 1.. if score @s ${OBJ}Ph matches 1 run data merge entity ${uuidOf('sash_tails')} {brightness:{block:14,sky:15}}`,
  `execute unless score @s ${OBJ}Form matches 1.. unless score @s ${OBJ}Ph matches 1 run data merge entity ${uuidOf('sash_tails')} {brightness:{block:13,sky:15}}`]);
fn('m/hands', ['# Internal: both hands and the face in the stored form.',
  ...STUB.hands.map((v, i) => `execute if score @s ${OBJ}HR matches ${i} run function ${NS}/m/forearm_r/${v}`),
  ...STUB.hands.map((v, i) => `execute if score @s ${OBJ}HL matches ${i} run function ${NS}/m/forearm_l/${v}`),
  ...LOOKS.face.map((v, i) => `execute if score @s ${OBJ}Fc matches ${i} run function ${NS}/m/face/${v}`)]);
fn('m/all', ['# Internal: every part\'s model and brightness from the stored form, phase, blade, face and hands.',
  `function ${NS}/m/body`, `function ${NS}/m/hands`, `function ${NS}/m/hat`, `function ${NS}/m/sash`, `function ${NS}/m/glow`, `function ${NS}/m/bright`]);
// ---- looks (rig/look/<channel>/<value>) ---------------------------------------------------------------------------------------
const tf = (n, v) => `data merge entity ${uuidOf(n)} {start_interpolation:0,interpolation_duration:2,transformation:${nbt(written(v))}}`;
// a glowing form: its colour on every part first, then the twins themselves unless she wears them already (from one glowing form to another
// only the colour and the blade's glow change); the colour stays on the part through later model changes, the normal models ignore it
const TINTED = PART_NAMES.filter(n => n !== 'sword_glow' && !HIDDEN.includes(n));
const tint = (n, c) => `item modify entity ${uuidOf(n)} contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[${c}]}}}`;
LOOKS.form.forEach((v, i) => fn(`look/form/${v}`, v === 'normal'
  ? ['# Form normal: every part its own model, brightness 13 (sword_glow 15, sash_tails 14 in p2), the stored blade look. @s = the boss.',
    `scoreboard players set @s ${OBJ}Form ${i}`, `function ${NS}/m/all`]
  : [`# Form ${v}: every part its glowing twin (rlk:mboss/scarlet/ghost) in one colour, brightness 15, the blade's glow ${API.FORM[v][1]} (api.FORM_TINT). @s = the boss.`,
    ...TINTED.map(n => tint(n, API.FORM[v][0])),
    `execute if score @s ${OBJ}Form matches 1.. run return run function ${NS}/m/form/${v}`,
    `scoreboard players set @s ${OBJ}Form ${i}`, `function ${NS}/m/all`]));
FORMS.forEach((v, i) => fn(`m/form/${v}`, [`# Internal: form ${v} from another glowing form: the twins are on already.`, `scoreboard players set @s ${OBJ}Form ${i + 1}`, `function ${NS}/m/glow`]));
LOOKS.phase.forEach((v, i) => fn(`look/phase/${v}`, [`# Phase ${v}: the hat knot and the sash tails' edge ${v === 'p2' ? 'glow crimson' : 'as painted'} (models in the current form). @s = the boss.`,
  `scoreboard players set @s ${OBJ}Ph ${i}`, `function ${NS}/m/hat`, `function ${NS}/m/sash`, `function ${NS}/m/bright`]));
LOOKS.blade.forEach((v, i) => fn(`look/blade/${v}`, [`# Blade look ${v} (stored ${OBJ}Bl = ${i}): the glow overlay on the blade${v === 'off' ? ' hidden' : ''} (a glowing form keeps its own until form normal). @s = the boss.`,
  `scoreboard players set @s ${OBJ}Bl ${i}`, `function ${NS}/m/glow`]));
LOOKS.face.forEach((v, i) => fn(`look/face/${v}`, [`# Face ${v} (stored ${OBJ}Fc = ${i}; clips key their own faces). @s = the boss.`, `function ${NS}/m/face/${v}`]));
LOOKS.hat.forEach((v, i) => fn(`look/hat/${v}`, [`# Hat ${v} (stored ${OBJ}Hat = ${i}): the rest-pose transform of that state until the running clip keys the hat again (clips key their`,
  '# own hat states; PLAN §2.4). @s = the boss.', `scoreboard players set @s ${OBJ}Hat ${i}`,
  ...['hat', 'hat_strings'].map(n => tf(n, REST_STATE.hat[v].d[n]))]));
LOOKS.sword.forEach((v, i) => fn(`look/sword/${v}`, [`# Sword ${v} (stored ${OBJ}Sw = ${i}): ${v === 'hand' ? 'the drawn sword shown' : v === 'sheathed' ? 'the blade hidden, the hilt seated at the scabbard\'s mouth' : 'sword and hilt hidden'} (rest-pose transforms until the clip keys them). @s = the boss.`,
  `scoreboard players set @s ${OBJ}Sw ${i}`, ...['sword', 'sword_glow', 'hilt_sheathed'].map(n => tf(n, REST_STATE.sword[v].d[n]))]));
LOOKS.scabbard.forEach((v, i) => fn(`look/scabbard/${v}`, [`# Scabbard ${v} (stored ${OBJ}Sc = ${i})${v === 'gone' ? ': the scabbard and the sheathed hilt hidden' : ''} (rest-pose transforms until the clip keys them). @s = the boss.`,
  `scoreboard players set @s ${OBJ}Sc ${i}`, ...['scabbard', 'hilt_sheathed'].map(n => tf(n, REST_STATE.scabbard[v].d[n]))]));
fn('look/props/none', ['# Props none: the intro cup and bottle hidden (the intro clip keys them). @s = the boss.', `scoreboard players set @s ${OBJ}Pr 0`,
  `scoreboard players set @s ${OBJ}Cu 0`, `scoreboard players set @s ${OBJ}Bo 0`,
  ...['cup', 'bottle'].map(n => `data modify entity ${uuidOf(n)} transformation.scale set value [0f,0f,0f]`)]);
fn('look_apply', ['# Re-applies every stored model look (spawn): form, phase, blade, face, hands. @s = the boss.', `function ${NS}/m/all`]);

// ---- anchors: rig/anchor/<name> moves the one rlk_hr_anchor marker to that point of the current clip tick ----------------------
fn('an/load', ['# Internal (init, once per table version): the anchor table rlk:hr rig.an[<clip id>].<anchor>[<tick 0..len+1>] = "^left ^up ^forward".',
  'data modify storage rlk:hr rig.an set value []',
  ...CLIPS.filter(c => anchorTable[c.name]).flatMap(c => ['data modify storage rlk:hr rig.an append value {}',
    ...ANCHORS.map(a => `data modify storage rlk:hr rig.an[${c.id}].${a} set value ${JSON.stringify(anchorTable[c.name][a])}`)]),
  `data modify storage rlk:hr rig.anv set value ${anVer}`]);
for (const a of ANCHORS) fn(`anchor/${a}`, [`# Moves the rlk_hr_anchor marker to ${a} of the current clip tick (yaw = the boss's). Effects run at / as it. @s = the boss, at its feet.`,
  `execute unless entity @e[type=marker,tag=rlk_hr_anchor,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_anchor"]}`,
  `execute store result storage rlk:hr rig.q.c int 1 run scoreboard players get @s ${OBJ}C`,
  `execute store result storage rlk:hr rig.q.t int 1 run scoreboard players get @s ${OBJ}T`,
  `execute if score @s ${OBJ}T matches ..-1 run data modify storage rlk:hr rig.q.t set value 0`,
  `data modify storage rlk:hr rig.q.a set value "${a}"`,
  `function ${NS}/anchor/r/get with storage rlk:hr rig.q`]);
fn('anchor/r/get', ['# Internal: the anchor string of clip $(c) tick $(t) (the held last pose past the end).', '$data modify storage rlk:hr rig.q.p set from storage rlk:hr rig.an[$(c)].$(a)[$(t)]',
  `execute unless data storage rlk:hr rig.q.p run data modify storage rlk:hr rig.q.p set value "^ ^1.8 ^"`,
  `function ${NS}/anchor/r/go with storage rlk:hr rig.q`, 'data remove storage rlk:hr rig.q.p']);
fn('anchor/r/go', ['# Internal: the marker to the point (local to the boss, yaw only).', '$execute rotated as @s rotated ~ 0 run tp @e[type=marker,tag=rlk_hr_anchor,limit=1] $(p) ~ 0']);

// ---- manifest ---------------------------------------------------------------------------------------------------------------------
fs.rmSync(rigDir, {recursive: true, force: true});
for (const [p, x] of files) put(p, x);
const fnFiles = (() => { let n = 0, b = 0; const walk = d => { for (const f of fs.readdirSync(d, {withFileTypes: true})) { const p = path.join(d, f.name); if (f.isDirectory()) walk(p); else { n++; b += fs.statSync(p).size; } } }; walk(rigDir); return {files: n, bytes: b}; })();
const manifest = {
  schema: 1, id: 'scarlet', source: 'rig',
  _doc: 'Scarlet rig (tools/build_scarlet_rig.mjs, API tools/scarlet_rig_api.md): the D0 stub schema (parts, re-parent table, shadow, clips with id / len / loop / events / owner, looks, hands, prop states, anchors, calls) plus transforms, models, budgets and sprites. Generated: do not edit.',
  height: STUB.height, hat_top: STUB.hat_top, brim_d: STUB.brim_d, hip_y: HIP_Y, uuid: STUB.uuid,
  parts: STUB.parts.map(p => ({...p, model: DEFAULT_MODEL[p.name], ghost_model: ghostOf(DEFAULT_MODEL[p.name]), brightness: PART_BRIGHT[p.name], scale: PART_SCALE[p.name],
    tags: TAGS(p.name), rest: written(REST.d[p.name])})),
  reparent: STUB.reparent, shadow: {...STUB.shadow, model: itemId('empty')},
  clips: Object.fromEntries(CLIP_NAMES.map(n => [n, clipInfo[n]])), cine_source: CINE_SOURCE,
  looks: LOOKS, hands: STUB.hands, prop_states: STUB.prop_states, anchors: ANCHORS, calls: STUB.calls, macro_calls: STUB.macro_calls,
  look_models: {hands: HAND_MODELS, face: FACE_MODELS, phase: PHASE_MODELS, blade: BLADE_MODELS, ghost: 'every model <m> has the twin <m>_g (texture rlk:mboss/scarlet/ghost, tint = the form\'s)', form: API.FORM},
  stored_looks: Object.fromEntries(Object.entries(STORE).map(([k, v]) => [k, OBJ + v])),
  tags: {part: 'rlk_hr_part', anchor: 'rlk_hr_anchor', per_part: 'rlk_hr_<part>', all: ['rlk_room', 'rlk_mb_aux', 'rlk_mb_part', 'rlk_hr_part'], face_marker: 'rlk_hr_face'},
  objectives: OBJS, culling: CULL, view_range: VIEW_RANGE, storage: {anchors: 'rlk:hr rig.an', version: anVer},
  ghost_texture: itemId('ghost'), shadows: shadowTable,
  skin: {texture: SKIN_ID, file: `${TEX_DIR}/skin.png`, source: 'tools/scarlet_skin.mjs: the user\'s own skin (11-05), bytes written unchanged',
    bytes: SKIN_BYTES, sha1: SKIN_SHA1, size: [64, 64],
    layout: 'player avatar (tools/build_player_rig.mjs bodyModels = tools/arlecchino_geometry.mjs P1_SPECS) with its slim 3-px arms (the user\'s skin is a slim skin)',
    regions: SKIN_REGIONS, px: SKIN.px, body_px: SKIN.bodyPx, head0: SKIN.head0, inflate_px: {head: SKIN.inflHead, body: SKIN.infl}, inflate_ends: 'all',
    specs: BODY_SPECS, map: SKIN_MAP, hidden: HIDDEN, face_overlays: FACE_FX,
    _doc: 'map: model -> [region, row start, row end] (the base box shows the region\'s base layer, the second box its outer layer, inflated on all six sides). specs: the avatar\'s box specs (from / to in model units about the pivot [8, 8, 8]; the forearms and shins 0.02 px wider on each side, the thighs as much narrower: no two side planes in one at a joint, uv / over = [u, v, w, h, d], rows start..end). hidden: parts the skin already shows (model empty, scale 0). face_overlays: [col, row, cols, rows] of the 8 x 8 face painted by face_fx.'},
  item_sword: {model: itemId('item_sword'), length: ITEM_SWORD.len, display_scale: MODEL_SCALE.item_sword, display: ITEM_DISPLAY,
    icon: {model: itemId('item_sword_icon'), contexts: ICON_CONTEXTS, display: ICON_DISPLAY, dims: ICON,
      _doc: 'F-I (HR-03): items/item_sword.json selects on display_context: these contexts show the icon model (drawn in GUI px), every other one (the hands, item_display none) the rig model'}},
  skeleton: {hip_y: HIP_Y, hipJ: SK.hipJ, waist: SK.waist, neckB: SK.neckB, shoulder: SK.shoulder, armU: SK.armU, fore: SK.fore, thigh: SK.thigh, shin: SK.shin,
    ankleY: SK.ankleY, swing: SK.swing, brim: SK.brim, brimTilt: SK.brimTilt, hatBack: SK.hatBack, hatHand: SK.hatHand, brimHold: SK.brimHold, sashKnot: SK.sashKnot,
    scabHip: SK.scabHip, scabHipDir: SK.scabHipDir.map(x => +x.toFixed(6)), twoHand: SK.twoHand, hilt: SK.hilt, throat: SK.throat, anchors: SK.anchors, vis: SK.vis,
    _doc: 'the player avatar\'s skeleton (blocks; rig frame +X her left, +Y up, -Z forward): hip_y = the hip line at pos 0; waist = the torso pivot (the seam, body row 9) from the hip line; neckB / shoulder from the seam; armU / fore = shoulder -> elbow -> grip; thigh / shin = hip joint -> knee -> the outer-layer sole'},
  dims: DIMS,
  support: supportTable,
  retarget: {factors: {S_LEG: +S_LEG.toFixed(6), S_ARM: +S_ARM.toFixed(6), S_SCAB: +S_SCAB.toFixed(6), K_ARC: +K_ARC.toFixed(6)},
    patches: PATCHES.map(P => ({id: P.id, clip: P.clip, in: P.in, out: P.out, ...(P.set ? {set: P.set} : {}), ...(P.add ? {add: P.add} : {}), why: P.why})),
    iai_delta: IAI_DELTA, sh0: SH0P, hip_dir: hipDirChannels(), hat_flights: HAT_FLIGHTS, aside: ASIDE, bounds: GUARD_BOUND, slopes: GUARD_SLOPE, clips: retargetTable,
    _doc: 'per sample: retarget (angles kept; pos x k(lf); soles about the hip joint x S_LEG; grip distances x S_ARM + the lock rule; planted hands x S_LEG; scOff x S_SCAB; world-hat spots) -> overlay (PATCHES, the hat hand-overs, the flights) -> solve. clips: per clip the solver passes, the largest value of every correction guard (degrees, or cm for drop / bPush / close / hatBackZ / hatPush / hatClear / gripClear / handClearL / handClearR / scabFwd, percent for armUp; +/- = the two senses), the largest contact distance per kind, the largest IK stretch, the blade residue inside the body (b), the largest support move and lift; clear (V1, HR-47): the deepest fist / hilt / guard sample in the head / torso base box as shipped (b; < 0 outside; the build fails at >= 0.01)'},
  paint_roles: PAINT_ROLES,
  budgets: {atlas_px: atlasPx, atlas_budget: ATLAS_BUDGET, sprites: Object.keys(sprites).length, elements_at_rest: ELEMENTS, elements_budget: EL_BUDGET,
    parts: PART_NAMES.length, models: Object.keys(models).length, key_files: keyFiles, keys: keyLines, rig_functions: fnFiles.files, rig_bytes: fnFiles.bytes,
    cull_overhang_ticks: cullWarn.length},
  sprites: ledger,
};
if (!ONLY) json(path.join(here, 'scarlet_rig_manifest.json'), manifest);
{
  // one clip per line (a clip edit is a one-line diff); --only writes the partial track beside the partial rig
  const names = Object.keys(bladeTrack);
  const body = names.map(n => ` ${JSON.stringify(n)}: ${JSON.stringify({f0: bladeF0[n] ?? 0, ...(bladeGl[n] ? {gl: bladeGl[n]} : {}), ...Object.fromEntries(['b', 't', 'c', 'h', 'k', 'on'].map(k => [k, bladeTrack[n].map(x => x[k])])), sp: (bladeSw[n] || []).map(x => x.p), sq: (bladeSw[n] || []).map(x => x.q)})}`).join(',\n');
  put(ONLY ? path.join(dp, 'blade_track.json') : path.join(here, 'scarlet_blade_track.json'),
    `{"blade": [${SWORD.bladeLo}, ${SWORD.tip}],\n "_doc": "Generated by tools/build_scarlet_rig.mjs (do not edit): per fight clip tick 0..len the blade base b and tip t, her chest c, head h and hat crown k as [left, up, forward] blocks from her feet in her own frame; on = the drawn sword shows; f0 = the tick the sword's first key ends at (before it the rig blends in from the pose before the clip); gl = the tick the way in from the glide ends at (clips with one); sp / sq = the sword part's translation / left rotation as the client shows them each tick (display frame; the blade runs along its local +y from SWORD.bladeLo to SWORD.tip, the top-level blade).",\n "clips": {\n${body.replace(/^ /gm, '  ')}\n }}\n`);
}
if (process.env.HR_TIMES) console.log('solve ms per clip', JSON.stringify(clipTime));
console.log(`Built the Scarlet rig: ${PART_NAMES.length} parts, ${CLIPS.length} clips (${missing.length} stand-ins; cine: ${CINE_SOURCE}), ${keyFiles} key files, ${keyLines} keys, ` +
  `${fnFiles.files} rig functions (${(fnFiles.bytes / 1e6).toFixed(2)} MB), ${Object.keys(models).length} models, ${Object.keys(sprites).length} sprites ${(atlasPx / 1e6).toFixed(3)} M px, ` +
  `elements at rest ${ELEMENTS.normal} / ghost ${ELEMENTS.ghost} [${((Date.now() - t0) / 1000).toFixed(1)} s]`);
if (debugDp) {
  fs.rmSync(path.join(debugDp, 'data/rlk/function/boss/scarlet/rig'), {recursive: true, force: true});
  fs.cpSync(rigDir, path.join(debugDp, 'data/rlk/function/boss/scarlet/rig'), {recursive: true});
  if (!fs.existsSync(path.join(debugDp, 'pack.mcmeta'))) fs.copyFileSync(path.join(dp, 'pack.mcmeta'), path.join(debugDp, 'pack.mcmeta'));
  putDebug('hr_dbg/rest', PART_NAMES.map(n => `data merge entity ${uuidOf(n)} {start_interpolation:0,interpolation_duration:0,transformation:${nbt(written(REST.d[n]))}}`));
  putDebug('hr_dbg/avatar', []);      // no stand-in avatar beside her in this pack (the preview tools of tools/dev/sim/hr read the file)
  // the kit's seat stone with its items (debug renders only)
  const st = SUPPORTS.stone, sz = [2 * st.half, st.T, st.back - st.front], ctr = [0, st.T / 2, (st.back + st.front) / 2];
  // stand-ins of the kit's tuff stone (centred box) and its potion / bowl (base at the pivot) for the offline renderer
  const disp = (item, P, s) => `summon minecraft:item_display ~ ~ ~ {Tags:["hr_dbg_seat"],item_display:"none",transformation:{translation:[${P[0].toFixed(4)}f,${P[1].toFixed(4)}f,${(-P[2]).toFixed(4)}f],left_rotation:[0f,0f,0f,1f],scale:[${s.map(x => x.toFixed(4) + 'f').join(',')}],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:hr_dbg/${item}"}}}`;
  putDebug('hr_dbg/seat', [disp('tuff', ctr, sz), disp('potion', st.bottle, [.42, .42, .42]), disp('bowl', st.cup, [.42, .42, .42])]);
  putDebug('hr_dbg/seat_bottle', [disp('tuff', ctr, sz), disp('potion', st.bottle, [.42, .42, .42])]);
  putDebug('hr_dbg/seat_cup', [disp('tuff', ctr, sz), disp('bowl', st.cup, [.42, .42, .42])]);
  putDebug('hr_dbg/seat_stone', [disp('tuff', ctr, sz)]);
}
void H_POSE;
