// The rig of the boss 라이덴 (phase 1): her clips as functions of item displays.
//   node tools/build_raiden_rig.mjs --datapack <pack root> [--resourcepack <rp>] [--only a,b] [--debug] [--soft] [--clips <file>] [--volt]
// reads   tools/raiden/raiden_clips.mjs (CLIPS, points; --clips: another file) and the contract (python3 tools/mboss_raiden/api.py --clips): names, numbers, lengths, loops and events come from there
// writes  data/rlk/function/boss/raiden/rig/**, tools/raiden_rig_manifest.json, tools/raiden_blade_track.json; with --resourcepack also the models of phase 1 (tools/raiden/build_raiden.mjs --phase 1) and the lightning on the blade (tools/raiden/raiden_volt.mjs)
// --only  builds and checks only these clips; every other file stays (a full build must have run before, or nothing but the clips' own files is written)
// --volt  only the lightning on the blade: its functions rig/volt/** and, with --resourcepack, its pictures and models (no clip is read; a second instead of minutes)
// --debug prints, per clip and part, the largest difference between sample(t) and what the screen shows.  --soft: faults of the clips are printed, but do not stop the build
//
// The frame is the display's own (+X her left, +Y up, +Z forward), so nothing is turned round between a clip and a transformation.
//
// Time. Tick t of a clip = the t-th rig/tick after rig/play/<clip> (the first one is tick 0, in the same game tick). A key sent at tick a with the length n reaches its pose at tick a + n;
// between them the client moves on a straight line and turns the short way. So the keys of every part are chosen (tools/mboss_rig_compile.mjs, segments) such that this path stays within TOL of
// sample(t) at every tick, and the keys of the spear and of both arms end on every hit.
// A quick swing gets a key at every tick where its arc would be cut short by more than CHORD (the point of the spear, looked at every quarter of a tick).
// What this file adds to that library's compileClip:
//   1. a key of two ticks and more carries the tick at which it ends in PortalCooldown (the slow motion of a perfect dodge reads it: player/def/beat/st/left);
//   2. a part that stands still gets no key: an unchanged transformation with start_interpolation would play the move before it once more;
//   3. a long key right behind a fast one is sent as 2 + 2 + the rest: the client starts from what it drew last, up to a tick behind, and would spread that lag over the whole long key;
//   4. after a cut (a tick the clip names in `cuts`: the part is put there at once) the next key waits, so that the client has drawn the cut;
//   5. a hidden part (scale 0) gets no keys; two ticks before it shows again it is put where it will appear;
//   6. while nobody sees her (`hidden` of the clip: [[first, last tick], ...], the teleports) nothing is sent, except that two ticks before she is seen again every part is put at once into the pose of THAT tick. So the write of
//      rig/unhide (it makes the client start the last move anew) finds nothing to replay, and the keys go on from there in the same game tick.
// The last part of the contract is no part of her: `volt`, the lightning on the blade. It has the keys of the spear one by one (its scale is its own: the lightning reaches further than the spear); rig/volt/<level> changes what it shows.
// From clip to clip. The first key of every part (tick 0 to f0, all parts together) starts from whatever is on the screen: that is the blending. Two things can go wrong there: the turn is near 180
// degrees (the client may take either way, and every part another one), and the spear cuts through her. Where the parts may stand anywhere (rdRigG 1..), tick 0 measures how far the spear and
// the pelvis have to turn; from FAR on the way goes over a pose in between: the spear lies across before her, the whole body is turned by a quarter (c/<clip>/in).
// A clip that begins while she is hidden (a teleport before a pattern: she is seen from its tick 3) needs no way in: every part is put at once where the first key would lead (c/<clip>/in_h).
import fs from 'node:fs';
import path from 'node:path';
import {execFileSync} from 'node:child_process';
import {pathToFileURL} from 'node:url';
import {createRigCompiler, createRigFollow, summonPart, summonShadow, cullOverhang, interp, written, nbt, shown} from './mboss_rig_compile.mjs';
import {qAngle, rot, mul, unit4, add, sub, len, dot} from './mboss_rig_math.mjs';
import {assemble} from './raiden/raiden_parts.mjs';
import {FACES} from './raiden/raiden_skin.mjs';
import {qAim, qa} from './raiden/raiden_kit.mjs';
import {soleCorners} from './raiden/raiden_pose.mjs';
import {SCALE as VOLT_SCALE, LEVELS, LANCE_NEAR, voltItem, buildVolt} from './raiden/raiden_volt.mjs';

const arg = n => { const i = process.argv.indexOf(n); return i < 0 ? null : process.argv[i + 1]; }, flag = n => process.argv.includes(n), here = path.dirname(new URL(import.meta.url).pathname);
if (!arg('--datapack')) { console.error('node tools/build_raiden_rig.mjs --datapack <pack root> [--resourcepack <rp>] [--only a,b] [--debug] [--soft] [--clips <file>] [--volt]'); process.exit(2); }
const DP = path.resolve(arg('--datapack')), ONLY = arg('--only') && arg('--only').split(','), SOFT = flag('--soft'), DEBUG = flag('--debug'), VOLT = flag('--volt');
const API = JSON.parse(execFileSync('python3', [path.join(here, 'mboss_raiden/api.py'), '--clips'], {encoding: 'utf8', env: {...process.env, PYTHONDONTWRITEBYTECODE: '1'}}));
const NS = `${API.ns}rig`, OBJ = API.obj, G = `${OBJ}G`, ROOT = path.join(DP, 'data/rlk/function', API.root, 'rig'), MANIFEST = path.join(DP, 'tools/raiden_rig_manifest.json'), TRACK = path.join(DP, 'tools/raiden_blade_track.json');
const HEAD = '# Generated by tools/build_raiden_rig.mjs - edit the generator, not this file.\n', STORE = 'rlk:rdrig';
const files = new Map(), fn = (name, lines) => files.set(name, HEAD + (Array.isArray(lines) ? lines.join('\n') : lines).trim() + '\n');
const put = (f, text) => { fs.mkdirSync(path.dirname(f), {recursive: true}); if (!fs.existsSync(f) || fs.readFileSync(f, 'utf8') !== text) { fs.writeFileSync(f, text); return 1; } return 0; };
const PARTS = API.parts, SOLID = PARTS.filter(n => n !== 'volt'), hex = i => i.toString(16).padStart(2, '0'), uuid = nn => API.uuid.replace('{:02x}', hex(nn)), uuidOf = n => uuid(n === 'shadow' ? API.shadow : PARTS.indexOf(n));
if (arg('--resourcepack')) { const rp = path.resolve(arg('--resourcepack')); if (!VOLT) execFileSync(process.execPath, [path.join(here, 'raiden/build_raiden.mjs'), '--resourcepack', rp, '--phase', '1'], {stdio: 'inherit'}); buildVolt(rp); }
// the lightning on the blade: another model. With a new item the client goes on from the pose it draws and counts the whole move anew: in the middle of a stroke the lightning would stay behind the blade.
// So it is told how many ticks of the move are left. After rig/set and rig/heal it is off. The lance has a second model for an avatar near her: there the point is past him already and the rest would run by right under the lens
function voltFns() {
  for (const l of LEVELS) fn(`volt/${l}`, [`# The lightning on the blade: ${l}. @s = the body, before rig/tick of the same game tick.`, `execute store success score #v ${G} run data modify entity ${uuidOf('volt')} item.components."minecraft:item_model" set value "${voltItem(l)}"`, ...(l === 'lance' ? [`execute at @s if entity @e[tag=rlk_body,distance=..${LANCE_NEAR}] run data modify entity ${uuidOf('volt')} item.components."minecraft:item_model" set value "${voltItem('lance_near')}"`] : []), `execute if score #v ${G} matches 1 run function ${NS}/volt/on`]);
  fn('volt/on', ['# It has got another item: the client counts the move it is in anew from here, so its length becomes what is left of it (none left: 0 and less, it stands where it should). @s = the body, before rig/tick.', `execute store result score #v ${G} run data get entity ${uuidOf('volt')} PortalCooldown`, `scoreboard players operation #v ${G} -= @s ${OBJ}T`, `execute store result entity ${uuidOf('volt')} interpolation_duration int 1 run scoreboard players remove #v ${G} 1`]);
}
if (VOLT) { voltFns(); let n = 0; for (const [f, t] of files) n += put(path.join(ROOT, f + '.mcfunction'), t); console.log(`the lightning alone: ${files.size} functions, files changed ${n}`); process.exit(0); }
const {CLIPS, points} = await import(pathToFileURL(path.resolve(arg('--clips') || path.join(here, 'raiden/raiden_clips.mjs'))).href);

// ---- the parts ------------------------------------------------------------------------------------------------------------------------------------------------------------
const ints = u => { const h = u.replace(/-/g, ''); return [0, 8, 16, 24].map(i => parseInt(h.slice(i, i + 8), 16) | 0); };
const MODEL = await assemble(1), SCALE = {...Object.fromEntries(SOLID.map(n => [n, MODEL[n].scale])), volt: VOLT_SCALE}, item = n => (n === 'volt' ? voltItem('off') : `rlk:raiden/p1/${n}`), CULL = {width: 16, height: 16};
// the outermost points of every model in the part's frame (blocks): enough to know how low and how far it reaches
const DIRS = (() => { const o = []; for (let i = 0; i < 160; i++) { const y = 1 - 2 * (i + .5) / 160, r = Math.sqrt(1 - y * y), a = i * 2.399963; o.push([Math.cos(a) * r, y, Math.sin(a) * r]); } return o; })();
const HULL = Object.fromEntries(SOLID.map(n => { const P = MODEL[n].mesh.f.flatMap(f => f.P), S = new Map(); for (const d of DIRS) { let b = P[0], m = -1e9; for (const p of P) { const v = dot(p, d); if (v > m) { m = v; b = p; } } S.set(b.join(), b); } return [n, [...S.values()]]; }));
// a foot stands on the sole of the skin's inner layer; the outer one is a quarter of a pixel thicker and sinks into the ground, as it does with every player
for (const n of ['shin_l', 'shin_r']) HULL[n] = HULL[n].map(p => [Math.max(-.125, Math.min(.125, p[0])), Math.max(-.375, p[1]), Math.max(-.125, Math.min(.125, p[2]))]);
const place = (v, k, p) => add(v.t, rot(v.q, p.map((x, i) => x * v.s[i] / k)));
const lowest = (n, v) => (shown(v) ? Math.min(...HULL[n].map(p => place(v, SCALE[n], p)[1])) : 1);

// ---- tolerances: blocks, degrees. The spear is long (half a degree is .014 at its point); the plait and the tails swing freely ------------------------------------------------
const TOL = {t: .012, s: .015, rDefault: 1.2, r: {spear: .5, arm_l: 1, arm_r: 1, thigh_l: .8, thigh_r: .8, shin_l: .8, shin_r: .8, braid: 2.5, tl_l: 2.5, tl_r: 2.5}, tp: {spear: .015, thigh_l: .008, thigh_r: .008, shin_l: .008, shin_r: .008, braid: .025, tl_l: .025, tl_r: .025}};
const compiler = createRigCompiler({ns: NS, obj: OBJ, fn, parts: PARTS, uuidOf, tol: TOL});
const ARMS = {r: ['arm_r', 'fore_r'], l: ['arm_l', 'fore_l']}, HITTERS = ['spear', ...ARMS.r, ...ARMS.l], SHINS = ['shin_l', 'shin_r'];
// clips in which the blade sticks in the ground by design (motion.md); other clips may name the ticks: buried: [[a, b], ...]
const STUCK = ['drop_open'], DEEP = .7;
// ticks from what is on the screen into a clip: patterns and their openings 3 (a pattern may begin under a teleport and is seen from its tick 3 on: from there it has to move), a loop 5, the rest 4; `blend` of a clip wins
const HEAL = 20, BLEND = 4, QUICK = 3, LOOP_IN = 5, FAR = 100, HAND = [0, -.33, 0], CHORD = .12, BOW = .35;
const faults = [], notes = [], fault = (clip, text) => (clip.todo ? notes : faults).push(`${clip.name}: ${text}`);

// ---- the clips as the contract names them --------------------------------------------------------------------------------------------------------------------------------------
const clips = Object.entries(API.clips).map(([name, a]) => {
  const c = CLIPS[name]; if (!c) throw new Error(`clip ${name}: the contract has it, raiden_clips.mjs does not`);
  if (c.len !== a.len || JSON.stringify(c.loop || null) !== JSON.stringify(a.loop) || JSON.stringify(Object.entries(c.events || {}).sort()) !== JSON.stringify(Object.entries(a.events).sort())) throw new Error(`clip ${name}: length, loop or events are not those of the contract`);
  const hidden = (c.hidden || []).map(x => [...x]); if (hidden.some(([p, q], i) => q - p < 2 || p <= (i ? hidden[i - 1][1] + 1 : 0) || q >= a.len)) throw new Error(`clip ${name}: hidden ticks ${JSON.stringify(hidden)}`);
  return {name, ...a, todo: !!c.todo, hidden, cuts: (c.cuts || []).filter(t => !hidden.some(([p, q]) => t >= p && t <= q + 1)), blend: c.blend, free: c.def?.free || [], buried: c.buried || (STUCK.includes(name) ? [[0, a.len]] : name === 'drop' ? [[a.events.fall, a.len]] : []), sample: c.sample, solved: c.solved};
});
for (const n of Object.keys(CLIPS)) if (!API.clips[n]) throw new Error(`clip ${n}: not in the contract`);
for (const n of ONLY || []) if (!API.clips[n]) throw new Error(`--only ${n}: no such clip`);
const hitsOf = c => Object.entries(c.events).filter(([k]) => /^h\d$/.test(k)).map(([, t]) => t).sort((a, b) => a - b);
const quick = c => /_open$|^flinch$|^kd_fly$|^arrive$/.test(c.name) || Object.keys(c.events).some(k => /^[hbtw]\d$/.test(k));
const f0Of = c => Math.min(c.blend ?? (c.loop ? LOOP_IN : quick(c) ? QUICK : BLEND), ...hitsOf(c), ...c.hidden.map(x => x[0] - 1), c.len);
const toDisplay = (n, v) => ({t: [...v.t], q: unit4(v.q), s: v.s.map(x => x * SCALE[n])});
const poseAt = (c, t) => { const s = c.sample(t), o = {...s, volt: s.spear}; return Object.fromEntries(PARTS.map(n => { if (!o[n] || ![...o[n].t, ...o[n].q, ...o[n].s].every(Number.isFinite)) throw new Error(`clip ${c.name} tick ${t}: no pose for ${n}`); return [n, toDisplay(n, o[n])]; })); };
const framesOf = c => { const F = Array.from({length: c.len + 1}, (_, t) => poseAt(c, t)); if (c.loop) F[c.len] = F[0]; return F; };       // (a loop ends exactly where it begins)
const FR = Object.fromEntries(clips.map(c => [c.name, framesOf(c)]));
const undisplay = v => Object.fromEntries(SOLID.map(n => [n, {t: v[n].t, q: v[n].q, s: v[n].s.map(x => x / SCALE[n])}]));
// how far the hand of a side is from the line of the shaft
const handOff = (v, sd) => { const h = place(v['fore_' + sd], 1, HAND), a = rot(v.spear.q, [0, 1, 0]), d = sub(h, v.spear.t), y = dot(d, a); return len(sub(d, a.map(x => x * Math.max(-1.6, Math.min(1.6, y))))); };

// Does she hold the shaft with this hand? The clip knows (1 = holds, less = lets go or takes hold). A hand that has let go may still pass close by the shaft; only a clip without that knowledge is judged by the distance.
const holds = (c, t, sd, v) => { const h = c.solved && c.solved(t).info['hand_' + sd]; return h ? h.hold >= .98 : handOff(v, sd) < .06; };

// ---- one clip: the keys of every part, and what the screen shows with them -----------------------------------------------------------------------------------------------------------
function compile(c) {
  const F = FR[c.name], L = c.len, f0 = f0Of(c), hits = hitsOf(c), cuts = c.cuts.filter(t => t > 0 && t <= L), gaps = c.hidden.map(([p, q]) => [p, q + 1]), unseen = t => gaps.some(([p, a]) => t >= p && t < a), extra = Object.fromEntries(PARTS.map(n => [n, new Set()])), K = {}, V = {};
  const held = Object.fromEntries(Object.keys(ARMS).map(sd => [sd, F.map((f, t) => holds(c, t, sd, f))]));
  const calm = t => !unseen(t) && (t > f0 && !cuts.includes(t) && !cuts.includes(t - 1) || (c.loop && t <= f0));      // (the ticks on which the screen has to show the clip: not while it is still blending in, not at a cut, not while she is hidden)
  const PLAY = {};
  const part = n => {
    const seq = F.map(f => f[n]), W = seq.map(written), sent = W.map(v => JSON.stringify(v));
    const bound = [...new Set([0, f0, ...cuts.flatMap(t => [t - 1, t]), ...gaps.flat(), ...(HITTERS.includes(n) ? hits : []), ...extra[n], L])].filter(t => t >= 0 && t <= L && (t === 0 || t >= f0 || c.loop) && !gaps.some(([p, a]) => t > p && t < a)).sort((a, b) => a - b), segs = [];
    for (let i = 0; i < bound.length - 1; i++) { const a = bound[i], b = bound[i + 1]; if (i === 0 && !c.loop) segs.push([a, b]); else if (unseen(a)) segs.push([a, b, true]); else for (const [x, y] of compiler.segments(seq.slice(a, b + 1), n, 1)) segs.push([x + a, y + a]); }
    const keys = []; let snapped = -1;
    segs.forEach(([a, b, away], i) => {
      if (away) { keys.push({at: b - 2, dur: 0, from: a, to: b}); return; }                                                                                     // (6)
      if (a > 0 && sent[a] === sent[b] && keys.length && sent[keys.at(-1).to] === sent[b]) return;                                                       // (2)
      if (b - a === 1 && cuts.includes(b)) { if (sent[a] !== sent[b]) { keys.push({at: b, dur: 0, from: a, to: b}); snapped = b; } return; }
      if (a === snapped) { const w = b - a >= 4 ? 2 : 1; if (b - a > w) keys.push({at: a + w, dur: b - a - w, from: a, to: b}); return; }                 // (4)
      const p = segs[i - 1], fast = p && !p[2] && p[1] - p[0] <= 2 && (qAngle(W[p[0]].q, W[p[1]].q) > 10 || len(sub(W[p[0]].t, W[p[1]].t)) > .05);
      if (fast && b - a >= 6) keys.push({at: a, dur: 2, from: a, to: a + 2}, {at: a + 2, dur: 2, from: a + 2, to: a + 4}, {at: a + 4, dur: b - a - 4, from: a + 4, to: b}); else keys.push({at: a, dur: b - a, from: a, to: b});      // (3)
    });
    const quiet = [];                                                                                                                                          // (5)
    for (const k of keys) { const hid = !shown(W[k.from]), last = quiet.at(-1); if (hid && !shown(W[k.to]) && k.at > 0) continue; if (hid && last && shown(W[k.to])) { const at = Math.max(last.at + Math.max(1, last.dur), k.at - 2); if (at < k.at) quiet.push({at, dur: 0, from: last.to, to: k.from, pose: {...seq[k.dur ? k.from : k.to], s: [0, 0, 0]}}); } quiet.push(k); }
    // what the client shows (the first key starts from the clip's own first pose; a loop from its end, which is the same)
    const out = [], play = []; let from = W[0], tgt = W[0], k0 = 0, d = 0; const by = new Map(quiet.map(k => [k.at, k])), now = t => (d > 0 && t < k0 + d ? interp(from, tgt, (t - k0) / d) : tgt);
    for (let t = 0; t <= L; t++) { const cur = now(t), k = by.get(t); if (k) { from = t ? cur : W[0]; tgt = k.pose ? written(k.pose) : W[k.to]; k0 = t; d = k.dur; play.push({at: t, dur: d, from, tgt}); } out.push(now(t)); }
    K[n] = quiet; V[n] = out; PLAY[n] = play;
  };
  SOLID.forEach(part);
  const show = t => Object.fromEntries(SOLID.map(n => [n, V[n][t]]));
  // the screen between two ticks (t real)
  const between = (n, t) => { const k = PLAY[n].findLast(x => x.at <= t + 1e-9); return k.dur ? interp(k.from, k.tgt, Math.min(1, (t - k.at) / k.dur)) : k.tgt; };
  // how far the point of the spear is off its way (the clip's own, from half a tick before to half a tick behind): a display goes straight from key to key and would cut a wide arc short
  const TIPS = new Map(), tipAt = i => { if (!TIPS.has(i)) { const s = c.sample(i / 16).spear; TIPS.set(i, shown(s) ? add(s.t, rot(unit4(s.q), [0, 1.6 * s.s[1], 0])) : null); } return TIPS.get(i); };
  const chord = t => { const v = between('spear', t); if (!shown(v)) return 0; const p = add(v.t, rot(unit4(v.q), [0, 1.6 * v.s[1] / SCALE.spear, 0])); let m = 9; for (let i = Math.max(0, Math.round((t - .5) * 16)); i <= Math.min(L * 16, Math.round((t + .5) * 16)); i++) if (tipAt(i)) m = Math.min(m, len(sub(p, tipAt(i)))); return m === 9 ? 0 : m; };
  const QUARTERS = [...Array(L).keys()].filter(t => t >= f0 && !unseen(t) && !unseen(t + 1) && !cuts.includes(t + 1) && !cuts.includes(t) && tipAt(t * 16) && tipAt(t * 16 + 16) && len(sub(tipAt(t * 16), tipAt(t * 16 + 16))) > .15).flatMap(t => [t, t + .25, t + .5, t + .75]);
  // a tick at which the screen is wrong in a way that shows gets keys of its own: the parts concerned end a key there
  const mend = (parts, measure, limit) => { for (let guard = 0; guard < 60; guard++) { let worst = null; for (let t = 0; t <= L; t++) if (calm(t)) { const e = measure(t); if (e > limit && (!worst || e > worst.e)) worst = {t, e}; } if (!worst || parts.every(n => extra[n].has(worst.t))) return; for (const n of parts) { extra[n].add(worst.t); part(n); } } };
  for (const sd of ['r', 'l']) mend([...ARMS[sd], 'spear'], t => (shown(V.spear[t]) && held[sd][t] && handOff(F[t], sd) < .035 ? handOff(show(t), sd) : 0), .045);
  if (quick(c)) { let worst; for (let i = 0; i < 120 && (worst = QUARTERS.map(t => [t, chord(t)]).filter(x => x[1] > CHORD * .8 && [Math.floor(x[0]), Math.ceil(x[0])].some(u => !extra.spear.has(u))).sort((a, b) => b[1] - a[1])[0]); i++) { extra.spear.add(Math.floor(worst[0])); extra.spear.add(Math.ceil(worst[0])); part('spear'); } }
  for (const n of [...SHINS, 'spear']) mend([n], t => (shown(V[n][t]) ? Math.min(0, lowest(n, F[t][n])) - lowest(n, V[n][t]) : 0), .008);
  // ---- the gates
  for (const n of SOLID) for (const k of K[n]) { const a = qAngle(F[k.from][n].q, F[k.to][n].q); if (k.dur && k.at > 0 && !unseen(k.at) && a > 120 && shown(F[k.from][n]) && shown(F[k.to][n])) fault(c, `${n} turns ${a.toFixed(0)} degrees in one key, ticks ${k.from}-${k.to}: the client may take either way round`); }
  const span = (list, text, say = x => fault(c, x)) => { if (!list.length) return; const w = list.reduce((a, b) => (b[1] > a[1] ? b : a)); say(`${text(w[1])} at tick ${w[0]} (${list.length} ticks, ${list[0][0]}-${list.at(-1)[0]})`); };
  const ticks = [...Array(L + 1).keys()].filter(calm), off = {}, floor = {};
  for (const sd of ['r', 'l']) { off[sd] = ticks.filter(t => shown(V.spear[t]) && held[sd][t]).map(t => [t, handOff(show(t), sd)]); span(off[sd].filter(x => x[1] > .05), v => `the hand hand_${sd} is ${v.toFixed(3)} off the shaft`); }
  const buried = t => c.buried.some(([a, b]) => t >= a && t <= b);
  // above CHORD the spear has a key at both ends of the tick: more a display cannot do. What is left is the bow of the way inside that one tick (the middle of the shaft goes round her, the client draws it straight): told, a fault only from BOW on
  { const w = QUARTERS.map(t => [t, chord(t)]).filter(x => x[1] > CHORD), keyed = t => [Math.floor(t), Math.ceil(t)].every(u => extra.spear.has(u)), bad = quick(c) ? w.filter(x => x[1] > BOW || !keyed(x[0])) : [];
    span(bad, v => `the point of the spear cuts its arc short by ${v.toFixed(2)}`); if (!bad.length) span(w, v => `within single ticks the point goes up to ${v.toFixed(2)} b inside its arc (${quick(c) ? 'every tick has its key, the client draws straight between them' : 'few keys, a slow clip'})`, x => notes.push(`${c.name}: ${x}`)); }
  // measured on the real mesh (the check of the clips takes the bare boxes): 2 to 3 cm are a sleeve that touches the water, which is told; a fault from .03 on
  for (const n of SOLID) { floor[n] = ticks.map(t => [t, -lowest(n, V[n][t])]); const over = v => floor[n].filter(x => x[1] > (n === 'spear' && buried(x[0]) ? DEEP : v)); span(over(.02), v => `${n} is ${v.toFixed(3)} under the floor`, over(.03).length ? undefined : x => notes.push(`${c.name}: ${x}`)); }
  { const o = ticks.filter(t => SOLID.some(n => shown(V[n][t]) && HULL[n].some(p => cullOverhang(place(V[n][t], SCALE[n], p), CULL) > 0))); if (o.length) notes.push(`${c.name}: outside the culling box at ticks ${o[0]}-${o.at(-1)}`); }
  // ---- the track (TRACK_DOC of the contract)
  const r = (v, d = 4) => v.map(x => { const y = +x.toFixed(d); return y === 0 ? 0 : y; }), O = V.pelvis.map((_, t) => undisplay(show(t))), P = O.map(o => points(o)), track = {len: L, f0};
  for (const k of ['tip', 'base', 'butt', 'edge', 'hand_r', 'hand_l', 'head', 'chest']) track[k] = P.map(p => r(p[k]));
  track.sp = V.spear.map(v => r(v.t, 5)); track.sq = V.spear.map(v => r(v.q, 5));
  // where a foot comes down again: [tick, 'l' or 'r', left, front, how high it was]. The rings on the water spread from there
  track.feet = ['l', 'r'].flatMap(s => { const out = []; let top = 0; O.forEach((o, t) => { if (unseen(t)) { top = 0; return; } const C = soleCorners(o, s), y = Math.min(...C.map(p => p[1])); if (y > .03) top = Math.max(top, y); else { if (top > .05) out.push([t, s, ...r([0, 2].map(i => C.reduce((a, p) => a + p[i], 0) / 4), 2), +top.toFixed(2)]); top = 0; } }); return out; }).sort((a, b) => a[0] - b[0]);
  // at a hit one end of the spear is as fast as it gets; the blows of a chain come every 5 ticks, so each is judged between its neighbours only
  hits.forEach((h, i) => { if (c.free.some(k => c.events[k] === h)) return; const v = t => (t < 1 || t > L || unseen(t) || unseen(t - 1) ? 0 : Math.max(len(sub(P[t].tip, P[t - 1].tip)), len(sub(P[t].butt, P[t - 1].butt)))), lo = Math.max(1, h - 6, (hits[i - 1] ?? -9) + 3), hi = Math.min(L, h + 5, (hits[i + 1] ?? 1e9) - 3), at = Array.from({length: hi - lo + 1}, (_, j) => lo + j), best = at.reduce((a, t) => (v(t) > v(a) + 1e-3 ? t : a), h), near = Math.max(v(h - 1), v(h), v(h + 1));
    if (near < v(best) * .92) fault(c, `the spear is fastest at tick ${best} (${v(best).toFixed(2)} b), not at the hit ${h} (${v(h).toFixed(2)} b)`); });
  let err = {}; for (const n of SOLID) { let a = 0, d = 0, at = 0; for (const t of ticks) { if (!shown(V[n][t]) || !shown(F[t][n])) continue; const x = qAngle(unit4(V[n][t].q), F[t][n].q), y = len(sub(V[n][t].t, F[t][n].t)); if (y > d) { d = y; at = t; } a = Math.max(a, x); } err[n] = {d, a, at}; }
  const hand = Math.max(0, ...off.r.map(x => x[1]), ...off.l.map(x => x[1]));
  if (DEBUG) console.log(`${c.name}: worst hand ${hand.toFixed(3)}; ` + SOLID.map(n => `${n} ${err[n].d.toFixed(3)}/${err[n].a.toFixed(1)}`).join('  '));
  K.volt = K.spear;
  return {F, f0, K, V, track, hits, hand, err, chord: Math.max(0, ...QUARTERS.map(chord))};
}

// ---- the way in from anywhere (see the head of this file) -------------------------------------------------------------------------------------------------------------------------------
console.log(`${PARTS.length} parts, ${clips.length} clips${clips.some(c => c.todo) ? ` (${clips.filter(c => c.todo).length} stand-ins)` : ''}`);
const NEAR = 102, DOT = Math.round(1000 * Math.cos(FAR / 2 * Math.PI / 180)), DOTN = Math.round(1000 * Math.cos(NEAR / 2 * Math.PI / 180));
const yawed = (v, deg) => { const q = qa('y', deg); return {t: rot(q, v.t), q: unit4(mul(q, v.q)), s: v.s}; };
// the poses over which the spear may go: before her, best lying across; the more it points at her or away from her (z), the worse
const VIA = (() => { const o = []; for (const el of [-60, -30, 0, 30, 60, 90]) for (let az = 0; az < (el === 90 ? 30 : 360); az += 30) for (let roll = 0; roll < 360; roll += 60) { const e = el * Math.PI / 180, z = az * Math.PI / 180, y = [Math.cos(z) * Math.cos(e), Math.sin(e), Math.sin(z) * Math.cos(e)];
  o.push({t: [0, Math.max(1.15, 1.62 * Math.abs(y[1]) + .03), .62], q: unit4(mul(qAim(y, [0, 0, 1]), qa('y', roll))), s: [SCALE.spear, SCALE.spear, SCALE.spear], z: 8 * Math.abs(y[2])}); } return o; })();
// how much of the way from a to b the shaft spends in her (a post .2 thick at the origin, up to the crown)
const through = (a, b) => { let n = 0; for (let i = 1; i < 8; i++) { const v = interp(a, b, i / 8), d = rot(v.q, [0, 1, 0]); for (let s = -1.5; s <= 1.5; s += .25) { const p = add(v.t, d.map(x => x * s)); if (p[1] > 0 && p[1] < 1.95 && Math.hypot(p[0], p[2]) < .24) n++; } } return n; };
// every place the spear has in any clip, thinned out: no two of them nearer than 12 degrees; and how well one gets from there to every pose of VIA
const SOURCES = (() => { const o = []; for (const c of clips) FR[c.name].forEach((f, t) => { if (t % 2 === 0 && shown(f.spear) && !o.some(v => qAngle(v.q, f.spear.q) < 12)) o.push(f.spear); }); return o; })();
const REACH = VIA.map(v => SOURCES.map(s => (qAngle(s.q, v.q) <= NEAR ? through(s, v) : -1)));
function viasFor(T) {                                                          // the fewest poses that lead from everything far away to T
  let S = SOURCES.map((v, i) => i).filter(i => qAngle(SOURCES[i].q, T.q) > FAR - 8); const out = [], C = VIA.map((v, j) => ({v, j})).filter(({v}) => qAngle(v.q, T.q) <= 112).map(x => ({...x, cost: x.v.z + through(x.v, T)}));
  while (S.length && out.length < 6) { let best = null; for (const {v, j, cost} of C) { let w = 0; for (const i of S) if (REACH[j][i] >= 0) w += 1 / (1 + .3 * (cost + REACH[j][i])); if (w > (best ? best.w : 0)) best = {v, j, w}; } if (!best) break; out.push(best.v); S = S.filter(i => REACH[best.j][i] < 0); }
  return {out, left: S.length};
}
const merge = (n, dur, v, end = 0) => `data merge entity ${uuidOf(n)} {start_interpolation:0,interpolation_duration:${dur},transformation:${nbt(v)}${dur >= 2 || n === 'volt' ? `,PortalCooldown:${end}` : ''}}`;          // (the lightning always knows the end of its move: volt/on)
// score #a = 1000 x the inner product of the quaternion in the storage with q: from FAR degrees on it lies within -DOT..DOT
// the spear and its lightning, always together
const both = (dur, v, end) => [merge('volt', dur, {...v, s: v.s.map(x => x / SCALE.spear * SCALE.volt)}, end), merge('spear', dur, v, end)];
const inner = (key, q) => [...['a', 'b', 'c', 'd'].map((s, i) => `execute store result score #${s} ${G} run data get storage ${STORE} ${key}[${i}] ${(q[i] * 1000).toFixed(1)}`), ...['b', 'c', 'd'].map(s => `scoreboard players operation #a ${G} += #${s} ${G}`)];
const guard = FR.idle[0], nearGuard = f => PARTS.every(n => !['spear', 'pelvis'].includes(n) || qAngle(f[n].q, guard[n].q) < 45);
function wayIn(c, r, add_) {
  const T = r.F[r.f0], h = Math.max(1, Math.floor(r.f0 / 2)), always = !nearGuard(T), on = always ? '' : `execute if score @s ${G} matches 1.. run `, D = `c/${c.name}/`, {out, left} = shown(T.spear) ? viasFor(T.spear) : {out: [], left: 0};
  if (left) notes.push(`${c.name}: ${left} of ${SOURCES.length} places of the spear have no good way in`);
  add_(0, `${on}function ${NS}/read`, true); add_(0, `${on}function ${NS}/${D}in`);
  // she herself is turned round: everything goes over a quarter turn, to the side that is nearer
  const [A, B] = [90, -90].map(d => Object.fromEntries(PARTS.map(n => [n, yawed(T[n], d)]))), all = (P, dur, end) => PARTS.filter(n => shown(P[n])).map(n => merge(n, dur, P[n], end));
  fn(D + 'in', [`# Tick 0 of ${c.name} from any pose: is the turn of the pelvis or of the spear too wide for one key? Storage ${STORE}: p, q = where they stood. @s = the body.`,
    ...inner('p', T.pelvis.q), `execute if score #a ${G} matches -${DOT}..${DOT} run return run function ${NS}/${D}in_b`,
    ...(out.length ? [...inner('q', T.spear.q), `execute if score #a ${G} matches -${DOT}..${DOT} run function ${NS}/${D}in_s`] : [])]);
  fn(D + 'in_b', ['# She stands the other way round: over a quarter turn, to the nearer side', `scoreboard players set @s ${G} 3`, ...inner('p', A.pelvis.q), `execute if score #a ${G} matches -707..707 run return run function ${NS}/${D}in_b2`, ...all(A, h, h)]);
  fn(D + 'in_b2', all(B, h, h)); fn(D + 'go_b', [`scoreboard players set @s ${G} 1`, ...all(T, r.f0 - h, r.f0)]);
  add_(h, `execute if score @s ${G} matches 3 run function ${NS}/${D}go_b`);
  if (out.length) {
    fn(D + 'in_s', [`# The spear has to turn far: over a pose across before her, the first one that lies less than about ${NEAR} degrees away`, `scoreboard players set @s ${G} 2`,
      ...out.flatMap((v, i) => { const [a, b] = both(h, v, h); return i === out.length - 1 ? [a, b] : [...inner('q', v.q), `execute unless score #a ${G} matches -${DOTN}..${DOTN} run ${a}`, `execute unless score #a ${G} matches -${DOTN}..${DOTN} run return run ${b}`]; })]);
    fn(D + 'go_s', [`scoreboard players set @s ${G} 1`, ...both(r.f0 - h, T.spear, r.f0)]); add_(h, `execute if score @s ${G} matches 2 run function ${NS}/${D}go_s`);
  }
  // begun while she is hidden: at once into the first pose
  fn(D + 'in_h', [`# ${c.name} begins while nobody sees her: every part at once into the pose of its tick ${r.f0}, no way in. @s = the body.`, `scoreboard players set @s ${G} 1`, ...PARTS.map(n => merge(n, 0, T[n]))]);
  add_(0, `execute if score @s ${OBJ}S matches 1 run return run function ${NS}/${D}in_h`, true);
  return out.length;
}

// ---- write the clips --------------------------------------------------------------------------------------------------------------------------------------------------------------------
const info = {}, tracks = {}; let total = 0;
for (const c of clips) {
  if (ONLY && !ONLY.includes(c.name)) continue;
  const r = compile(c), by = new Map(), add_ = (t, l, first) => { if (!by.has(t)) by.set(t, []); by.get(t)[first ? 'unshift' : 'push'](l); }, lead = c.loop ? r.f0 : 0, D = `c/${c.name}/`;
  let keys = 0; const goal = Object.fromEntries(PARTS.map(n => [n, []]));
  for (const n of PARTS) {
    if (lead) { add_(0, merge(n, lead, r.F[lead][n], lead)); goal[n].push([0, r.F[lead][n]]); keys++; }
    for (const k of r.K[n]) { const at = k.at < lead ? c.len + k.at : k.at; add_(at, merge(n, k.dur, k.pose || r.F[k.to][n], at + k.dur)); goal[n].push([at, k.pose || r.F[k.to][n]]); keys++; }
  }
  const vias = wayIn(c, r, add_);
  // rdRigG: 0 = the parts stand near the guard, 1 = anywhere, 2 / 3 = on the way over the pose in between
  const tame = nearGuard(r.F[c.len]) && (!c.loop || r.F.every(nearGuard)); add_(0, `execute if score @s ${G} matches ..1 run scoreboard players set @s ${G} 1`);
  if (tame) add_(c.loop ? lead : c.len, `scoreboard players set @s ${G} 0`);
  const ticks = [...by.keys()].sort((a, b) => a - b); for (const t of ticks) fn(`${D}k/${t}`, by.get(t));
  const leaf = list => list.map(t => `execute if score @s ${OBJ}T matches ${t} run return run function ${NS}/${D}k/${t}`), tree = list => {
    if (list.length <= 8) return leaf(list);
    const g = Math.ceil(list.length / Math.ceil(list.length / 8)), out = []; for (let i = 0; i < list.length; i += g) { const p = list.slice(i, i + g), f = `${D}b/${p[0]}_${p.at(-1)}`; fn(f, leaf(p)); out.push(`execute if score @s ${OBJ}T matches ..${p.at(-1)} run return run function ${NS}/${f}`); } return out; };
  fn(`${D}run`, [`# ${c.name}: ${c.len} ticks${lead ? `, a loop; the first ${lead} ticks lead in from the pose before, the ticks 0-${lead - 1} of every later round are ${c.len}-${c.len + lead - 1}` : ', then the last pose stays'}. @s = the body.`,
    lead ? `execute if score @s ${OBJ}T matches ${c.len + lead}.. run scoreboard players set @s ${OBJ}T ${lead}` : `execute if score @s ${OBJ}T matches ${c.len + 1}.. run return run scoreboard players set @s ${OBJ}T ${c.len + 1}`, ...tree(ticks)]);
  fn(`play/${c.name}`, [`# ${c.name} (${c.len} ticks) from its tick 0: the next rig/tick, normally later in the same game tick, shows it. @s = the body.`, `scoreboard players set @s ${OBJ}C ${c.id}`, `scoreboard players set @s ${OBJ}T -1`]);
  // parts that were killed in the middle of the clip: where the last key that has begun leads to. A part whose next key is far away would stay in the guard until then. One pose per HEAL ticks, taken at their end:
  // a part that gets a key before that end is put right by the key
  const wins = []; for (let a = 0; a < c.len + (lead || 1); a += HEAL) { const b = a + HEAL - 1; wins.push(b); fn(`${D}h/${a}`, PARTS.flatMap(n => { const g = goal[n].filter(x => x[0] <= b).sort((x, y) => x[0] - y[0]).at(-1); return g ? [merge(n, 0, g[1])] : []; })); }
  fn(`${D}heal`, [`# New parts, ${c.name} running: the pose of the clip about now`, ...wins.map((b, i) => (i === wins.length - 1 ? `function ${NS}/${D}h/${b - HEAL + 1}` : `execute if score @s ${OBJ}T matches ..${b} run return run function ${NS}/${D}h/${b - HEAL + 1}`))]);
  const per = ticks.filter(t => t > 0).map(t => by.get(t).filter(l => l.startsWith('data merge')).length), avg = keys / (c.len + (lead || 1)), max = Math.max(0, ...per); total += keys;
  info[c.name] = {id: c.id, len: c.len, loop: c.loop, events: c.events, f0: r.f0, ...(lead ? {lead} : {}), ...(c.todo ? {todo: true} : {}), ...(c.hidden.length ? {hidden: c.hidden} : {}), keys, avg: +avg.toFixed(1), max, vias, hand: +r.hand.toFixed(3), chord: +r.chord.toFixed(3)}; tracks[c.name] = r.track;
  console.log(`${c.name.padEnd(11)} ${String(c.len).padStart(3)} ticks  ${String(keys).padStart(4)} keys  ${avg.toFixed(1).padStart(4)} a tick, at most ${String(max).padStart(2)}  first key ${r.f0}  hand ${r.hand.toFixed(3)}  spear ${r.err.spear.d.toFixed(3)} b ${r.err.spear.a.toFixed(1)} deg  chord ${r.chord.toFixed(3)}${c.todo ? '  (todo)' : ''}`);
}

// ---- the calls of the contract ---------------------------------------------------------------------------------------------------------------------------------------------------------------
const follow = createRigFollow({ns: NS, obj: OBJ, fn, uuidOf, lists: {all: PARTS}, fixed: ['shadow'], staticSkip: true, comment: '# The parts follow the place and the yaw of the body (run as the body and rotated as it, at its feet, pitch 0).'});
const Q = `${OBJ}Q`, objectives = [`${OBJ}C`, `${OBJ}T`, `${OBJ}O`, `${OBJ}S`, G, ...follow.objectives], HRQ = ['hrRigQ', 'hrRigQx', 'hrRigQy', 'hrRigQz', 'hrRigQw'], everyone = [...PARTS, 'shadow'];
if (!ONLY) {
  compiler.writeDispatch(clips); follow.write();
  fn('follow_now', ['# The body was teleported inside a hook of this tick: the parts go there now. @s = the body.', ...follow.invalidate, `execute at @s rotated ~ 0 run function ${NS}/follow`]);
  fn('init', [`# The scoreboards of the rig (may run at every load). ${OBJ}C number of the clip, ${OBJ}T its tick (-1 = begins at the next rig/tick), ${OBJ}G where the parts may stand, ${OBJ}O ticks left of the outline,`, `# ${OBJ}S 1 = hidden, ${Q}* the place of the last follow. The five of the first boss are made too: rig/share copies into them, and they do not exist where he was never fought.`,
    ...[...objectives, ...HRQ].map(o => `scoreboard objectives add ${o} dummy`)]);
  fn('spawn', [`# Sets the ${PARTS.length} parts (UUID ${uuid(0).slice(0, -2)}NN) and the shadow up at the feet of the body and begins idle. @s = the body, at its feet.`, `function ${NS}/init`, `scoreboard players set @s ${OBJ}S 0`, `scoreboard players set @s ${G} 0`, `function ${NS}/set`, `function ${NS}/play/idle`]);
  fn('set', [`# The parts, in the guard`, `function ${NS}/kill`, `scoreboard players set @s ${OBJ}O 0`,
    ...PARTS.map((n, i) => summonPart({uuid: ints(uuid(i)), tags: ['rlk_room', 'rlk_mb_aux', 'rlk_mb_part', `${API.tag}part`, API.tag + n], item: item(n), brightness: 13, pose: guard[n], viewRange: 2, cull: CULL})),
    summonShadow({uuid: ints(uuid(API.shadow)), tags: ['rlk_room', 'rlk_mb_aux', `${API.tag}part`, `${API.tag}shadow`], item: 'rlk:mboss/scarlet/empty', radius: .6, strength: .7, viewRange: 2, cull: CULL}), `function ${NS}/follow_now`]);
  fn('heal', ['# The parts are gone (something has killed them): they come back in the pose of the clip, which goes on where it is. @s = the body, at its feet.', `function ${NS}/set`, `scoreboard players set @s ${G} 1`, `execute if score @s ${OBJ}S matches 1 run function ${NS}/hide`, `execute unless score @s ${OBJ}C matches 0.. run return run function ${NS}/play/idle`,
    `execute if score @s ${OBJ}T matches ..-1 run return 0`, ...clips.map(c => `execute if score @s ${OBJ}C matches ${c.id} run return run function ${NS}/c/${c.name}/heal`)]);
  fn('tick', ['# One game tick of the rig, after the pattern: missing parts come back, the parts follow the body, the clip goes on by one tick. @s = the body, at its feet.', `execute unless entity ${uuid(0)} run function ${NS}/heal`, `execute rotated as @s rotated ~ 0 run function ${NS}/follow`,
    `execute if score @s ${OBJ}O matches 1.. run function ${NS}/outline_tick`, `scoreboard players add @s ${OBJ}T 1`, `function ${NS}/run`]);
  fn('read', ['# Where the pelvis and the spear stand (or are on their way to), before the first keys of a clip', `data modify storage ${STORE} p set from entity ${uuidOf('pelvis')} transformation.left_rotation`, `data modify storage ${STORE} q set from entity ${uuidOf('spear')} transformation.left_rotation`]);
  fn('share', ['# The slow motion of a perfect dodge (player/def/beat/st/lead*) reads the last step of the body under the names of the first boss. @s = the body.', ...['mv', 'px', 'py', 'pz', 'pw'].map(a => `scoreboard players operation #${a} hrRigQ = #${a} ${Q}`), ...['x', 'y', 'z', 'w'].map(a => `scoreboard players operation @s hrRigQ${a} = @s ${Q}${a}`)]);
  fn('kill', ['# Takes the parts and the shadow away', `kill @e[type=minecraft:item_display,tag=${API.tag}part]`]);
  fn('uninstall', ['# The parts, the scoreboards and the storage of the rig (those of the first boss stay: his own uninstall removes them)', `function ${NS}/kill`, ...objectives.map(o => `scoreboard objectives remove ${o}`), `data remove storage ${STORE} p`, `data remove storage ${STORE} q`, `data remove storage ${STORE} o`]);
  // hidden = not drawn at any distance; the clip runs on, so she shows in the right pose again
  fn('hide', ['# Not drawn any more; the clip runs on. @s = the body, before rig/tick of the same game tick.', `scoreboard players set @s ${OBJ}S 1`, ...everyone.map(n => `data merge entity ${uuidOf(n)} {view_range:0f}`)]);
  fn('unhide', ['# Drawn again. In a clip that vanishes: on its tick a1, a2, ...; for a clip that began while she was hidden: from its tick 3 on. @s = the body, before rig/tick of the same game tick.', `scoreboard players set @s ${OBJ}S 0`, ...everyone.map(n => `data merge entity ${uuidOf(n)} {view_range:2f}`)]);
  // her face: the head's display gets another item (models: raiden/build_raiden.mjs). `set` says no to the item it has already, so nothing is sent then; with a new item the client goes on from the pose it draws. rig/set gives the open face
  for (const f of ['open', ...Object.keys(FACES)]) fn(`face/${f}`, [`# Her eyes: ${f}`, `data modify entity ${uuidOf('head')} item.components."minecraft:item_model" set value "${f === 'open' ? item('head') : item('head_' + f)}"`]);
  voltFns();
  // a write to a display makes the client start its last move anew; with another shadow strength (nobody sees it: the parts cast none) it goes on from what is drawn. So every outline carries another one
  fn('outline', ['# {c, t}: the body in an outline of the colour c (r x 65536 + g x 256 + b) for t ticks. @s = the body. (macro)', `$scoreboard players set @s ${OBJ}O $(t)`, `$data modify storage ${STORE} o set value {c:$(c),s:1}`, `scoreboard players add #n ${OBJ}O 1`, `execute if score #n ${OBJ}O matches 10.. run scoreboard players set #n ${OBJ}O 1`,
    `execute store result storage ${STORE} o.s int 1 run scoreboard players get #n ${OBJ}O`, `function ${NS}/outline_on with storage ${STORE} o`]);
  fn('outline_on', ['# {c, s} (macro)', ...SOLID.map(n => `$data merge entity ${uuidOf(n)} {Glowing:1b,glow_color_override:$(c),shadow_strength:0.$(s)f}`)]);
  fn('outline_tick', ['# Counts the outline down', `scoreboard players remove @s ${OBJ}O 1`, `execute if score @s ${OBJ}O matches ..0 run function ${NS}/outline_off`]);
  fn('outline_off', SOLID.map(n => `data merge entity ${uuidOf(n)} {Glowing:0b,shadow_strength:1f}`));
}

// ---- out ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
if (notes.length) console.log('notes (nothing stops):\n  ' + notes.join('\n  '));
if (faults.length) { console.log(`${faults.length} faults of the clips:\n  ${faults.join('\n  ')}`); if (!SOFT) { console.log('Nothing was written (--soft writes all the same).'); process.exit(1); } }
let wrote = 0, gone = 0; for (const [n, t] of files) wrote += put(path.join(ROOT, n + '.mcfunction'), t);
const old = (d, base = '') => (fs.existsSync(d) ? fs.readdirSync(d, {withFileTypes: true}).flatMap(e => (e.isDirectory() ? old(path.join(d, e.name), base + e.name + '/') : [base + e.name])) : []);
for (const f of old(ROOT)) { const n = f.replace(/\.mcfunction$/, ''); if (!files.has(n) && (!ONLY || ONLY.some(c => n.startsWith(`c/${c}/`)))) { fs.rmSync(path.join(ROOT, f)); gone++; } }
const prune = d => { if (!fs.existsSync(d)) return; for (const e of fs.readdirSync(d, {withFileTypes: true})) if (e.isDirectory()) { const p = path.join(d, e.name); prune(p); if (!fs.readdirSync(p).length) fs.rmdirSync(p); } }; prune(ROOT);
const before = f => (fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : null), sorted = o => Object.fromEntries(clips.filter(c => o[c.name]).map(c => [c.name, o[c.name]]));
const oldM = ONLY && before(MANIFEST), oldT = ONLY && before(TRACK);
if (!ONLY || (oldM && oldT)) {
  const T = sorted({...(oldT ? oldT.clips : {}), ...tracks}), M = {schema: 1, id: API.id, ns: NS, obj: OBJ, storage: STORE, objectives, parts: PARTS.map((n, i) => ({name: n, uuid: uuid(i), tag: API.tag + n, item: item(n), scale: SCALE[n]})), shadow: {uuid: uuid(API.shadow), tag: `${API.tag}shadow`}, calls: API.calls, macro_calls: API.macro_calls, clips: sorted({...(oldM ? oldM.clips : {}), ...info})};
  wrote += put(TRACK, '{"schema": 1, "clips": {\n' + Object.entries(T).map(([n, t]) => JSON.stringify(n) + ': ' + JSON.stringify(t)).join(',\n') + '\n}}\n'); wrote += put(MANIFEST, JSON.stringify(M, null, 1) + '\n');
}
console.log(`${files.size} functions, ${total} keys over ${clips.reduce((s, c) => s + (ONLY && !ONLY.includes(c.name) ? 0 : c.len), 0)} ticks; files changed ${wrote}, removed ${gone}`);
