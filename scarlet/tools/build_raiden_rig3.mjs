// The rig of the five hands (라이덴, phase 3): the clips of raiden3_clips.mjs as functions of item displays.
//   node tools/build_raiden_rig3.mjs --datapack <pack root> [--resourcepack <rp>] [--only a,b] [--debug] [--soft]
// reads   tools/raiden/raiden3_clips.mjs (CLIPS3, points3), tools/raiden/raiden_rift3.mjs (the arms that come out of the vortices) and the contracts (tools/mboss_raiden/api.py and api3.py)
// writes  data/rlk/function/boss/raiden/rig3/**, tools/raiden3_rig_manifest.json, tools/raiden3_track.json; with --resourcepack also the models of phase 3 (tools/raiden/build_raiden.mjs --phase 3) and the
//         lightning on the hands and on the great sword (tools/raiden/raiden_volt3.mjs)
// --only, --debug, --soft as in build_raiden_rig.mjs. How a clip becomes keys and how a tick of a clip lies in time is told at the head of that file; the three rigs have it from raiden_rig_lib.mjs. What this one has of its own:
//   The three rigs. Only one lives at a time, and they share the scores rdRigC T O S G Q* Y (the numbers of these clips go on behind those of phase 2). Which one stands there is told by the yoke at her back (UUID ..26).
//     rig3/strip takes the 14 parts of her body over from phase 2 as they are (the same displays, another model), sets up the shoulder plates and, at scale 0, what she carries at her back: the clip of phase 2's rig (p2_out) shows
//     that one by one, and from its last tick on play/p3_ready and tick go on here. rig3/spawn sets everything up at once, whatever stood there before.
//   Five hands, one sword. The hands change their model inside the clips (open, closed, stretched): the model goes into the write of the key that begins on that tick. While the sword flies (from th<i> until she is seen again) it is hidden.
//   v_h, the lightning on the hand that strikes next (VOLT3 of the contract). It has the keys of that hand while its window lasts. Between two windows it has no size and is put on the next hand before it grows there, within one tick.
//     The black hands and her own have frames of their own, so it has two shapes; the clip chooses (#vs rdRigY), volt/v_h/<off|high> only whether it burns. v_b rides on the sword with its keys, one by one.
//   hand/<hand>/off, until the next spawn or strip (#oa1 #oa2 #oa3 #ol rdRigY). A black arm: its three displays go, three others take over their poses, fall and stay where they lie. From then on the keys of the clips for this arm have
//     nobody to go to; the lightning passes the empty place. Her own left arm: the same with three others that hang down from her shoulder in every clip (c/<clip>/l).
//     An arm that hangs before the player comes off on the next tick on which its three parts have just ended a move (JOIN, every third tick, so 2 ticks late at most; before the fourth it waits for it): only there the pose it was
//     sent is the one that is drawn, and nothing jumps. If it was still swinging down, or on its way back, it goes on from there for some ticks (hand/<hand>/<tick of the clip>) before it falls or hangs like any other.
//   play/hang_<hand> (#hg rdRigY), in p3_fade<n> on its tick `drop`: that one arm goes its other way, `hang` of the clip, until the clip is over.
//   arm/<blow>: an arm that comes out of a vortex beside the player, on its own clock (#wh1 .. rdRigY), at most four displays. The manifest has the way of its steel (arms.<blow>.edge: by tick [point, where the steel begins],
//     in the frame of the vortex: z to the player's breast).
import path from 'node:path';
import {execFileSync} from 'node:child_process';
import {createRigCompiler, createRigFollow, summonPart, summonShadow, cullOverhang, shown, interp, written} from './mboss_rig_compile.mjs';
import {intsOf, hullOf, place, keysOf, screenOf, between, mergeLine, ticksTree, put, writer, readJson, trackText} from './raiden_rig_lib.mjs';
import {qAngle, rot, mul, unit4, add, sub, len, dot, cross, unit, times} from './mboss_rig_math.mjs';
import {assemble} from './raiden/raiden_parts.mjs';
import {qa, qAim, lerp3, smooth} from './raiden/raiden_kit.mjs';
import {P3} from './raiden/raiden_rig.mjs';
import {CLIPS3, points3} from './raiden/raiden3_clips.mjs';
import {K as TALL, TIP} from './raiden/raiden3_pose.mjs';
import {arms3} from './raiden/raiden_rift3.mjs';
import {SCALE as VOLT_SCALE, LEVELS, voltItem, buildVolt3} from './raiden/raiden_volt3.mjs';

const arg = n => { const i = process.argv.indexOf(n); return i < 0 ? null : process.argv[i + 1]; }, flag = n => process.argv.includes(n), here = path.dirname(new URL(import.meta.url).pathname);
if (!arg('--datapack')) { console.error('node tools/build_raiden_rig3.mjs --datapack <pack root> [--resourcepack <rp>] [--only a,b] [--debug] [--soft]'); process.exit(2); }
const DP = path.resolve(arg('--datapack')), ONLY = arg('--only') && arg('--only').split(','), SOFT = flag('--soft'), DEBUG = flag('--debug'), DIR = path.join(here, 'mboss_raiden');
const python = (...a) => JSON.parse(execFileSync('python3', a, {encoding: 'utf8', env: {...process.env, PYTHONDONTWRITEBYTECODE: '1'}})), ONE = python(path.join(DIR, 'api.py'), '--clips'), API = python(path.join(DIR, 'api3.py'), '--clips');
const [VOLT, RIFT] = python('-c', 'import json, sys; sys.path.insert(0, sys.argv[1]); import api3; print(json.dumps([api3.VOLT3, api3.RIFT3]))', DIR), ARMS3 = arms3(RIFT, API.arm);
const NS = `${ONE.ns}rig3`, BEFORE = `${ONE.ns}rig2`, OBJ = ONE.obj, G = `${OBJ}G`, Y = `${OBJ}Y`, ROOT = path.join(DP, 'data/rlk/function', ONE.root, 'rig3'), MANIFEST = path.join(DP, 'tools/raiden3_rig_manifest.json'), TRACK = path.join(DP, 'tools/raiden3_track.json');
const STORE = 'rlk:rdrig3', {files, fn, out} = writer(ROOT, '# Generated by tools/build_raiden_rig3.mjs - edit the generator, not this file.\n');
if (arg('--resourcepack')) { const rp = path.resolve(arg('--resourcepack')); execFileSync(process.execPath, [path.join(here, 'raiden/build_raiden.mjs'), '--resourcepack', rp, '--phase', '3'], {stdio: 'inherit'}); buildVolt3(rp); }

// ---- the parts ------------------------------------------------------------------------------------------------------------------------------------------------------------
const SOLID = API.parts, VOLTS = Object.keys(API.volt), PARTS = [...SOLID, ...VOLTS], BLACK = ['a1', 'a2', 'a3'], OWN = ['l', 'r'], isBlack = h => BLACK.includes(h);
const armOf = h => (isBlack(h) ? ['up', 'fo', 'ha'].map(x => `p${h}_${x}`) : [`arm_${h}`, `fore_${h}`, `so_${h}`]), handOf = h => (isBlack(h) ? `p${h}_ha` : `fore_${h}`), HANDS = BLACK.map(handOf), DISC = ['disc_a', 'disc_b'];
// displays that are not in the contract: an arm that lies in the water, her left arm without strength, the arms out of the vortices (four each)
const LIMP = {l_arm: 'arm_l', l_fore: 'fore_l', l_so: 'so_l'}, MORE = Object.fromEntries([...BLACK.flatMap(h => armOf(h).map(n => n + '_cut')), ...Object.keys(LIMP)].map((n, i) => [n, 0x50 + i])), OUTS = Object.fromEntries(Object.entries(ARMS3).flatMap(([h, a], i) => Object.keys(a.parts).map((p, j) => [`${h}_${p}`, 0x60 + 4 * i + j])));
const uuid = nn => ONE.uuid.replace('{:02x}', nn.toString(16).padStart(2, '0')), nnOf = n => (n === 'shadow' ? ONE.shadow : API.volt[n]?.[0] ?? API.back[n] ?? MORE[n] ?? OUTS[n] ?? API.body.indexOf(n)), uuidOf = n => uuid(nnOf(n)), YOKE = uuidOf('yoke');
const MODEL = await assemble(3), STATES = {...API.models, ...Object.fromEntries(DISC.map(n => [n, ['', 'fall']]))}, modelOf = (n, s) => (s ? `${n}_${s}` : n), item = (n, s = '') => `rlk:raiden/p3/${modelOf(n, s)}`;
const scaleOf = n => MODEL[modelOf(n, STATES[n]?.[0])].scale, SCALE = {...Object.fromEntries(SOLID.map(n => [n, scaleOf(n)])), ...Object.fromEntries(Object.entries(LIMP).map(([n, of]) => [n, scaleOf(of)])), ...VOLT_SCALE};
const HULL = Object.fromEntries(SOLID.map(n => [n, Object.fromEntries((STATES[n] || ['']).map(s => [s, hullOf(MODEL[modelOf(n, s)].mesh)]))])), hull = (n, s) => HULL[n][s ?? ''] || Object.values(HULL[n]).flat();
const lowest = (n, v, s) => (shown(v) ? Math.min(...hull(n, s).map(p => place(v, SCALE[n], p)[1])) : 9);

// ---- tolerances: blocks, degrees. The sword reaches 4 blocks from the grip (a third of a degree is .025 at its point), a black bone 1.3; the plait and the tails swing freely ----------------------------------------
const TOL = {t: .015, s: .015, rDefault: 1.2, r: {blade: .35, yoke: .8, disc_a: .8, disc_b: .8, ...Object.fromEntries(BLACK.flatMap(h => armOf(h).slice(0, 2).map(n => [n, .8]))), braid: 2.5, tl_l: 2.5, tl_r: 2.5}, tp: {blade: .02, disc_a: .02, disc_b: .02, yoke: .02, braid: .025, tl_l: .025, tl_r: .025}};
const compiler = createRigCompiler({ns: NS, obj: OBJ, fn, parts: PARTS, uuidOf, tol: TOL});
// ticks from what is on the screen into a clip; hidden ticks, cuts and the clip's own `blend` win. HEAL: see build_raiden_rig.mjs
const LOOP_IN = 5, QUICK = 3, HEAL = 20, CHORD = .15, BOW = .9, GAPE = .05, SHADOW = .9, FALL = 26;
const faults = [], notes = [], fault = (c, text) => faults.push(`${c.name}: ${text}`), note = (c, text) => notes.push(`${c.name}: ${text}`);

// ---- the clips as the contract names them --------------------------------------------------------------------------------------------------------------------------------------
const toDisplay = (n, v) => ({t: [...v.t], q: unit4(v.q), s: v.s.map(x => (Math.abs(x) < 2e-3 ? 0 : x * SCALE[n]))}), none = v => ({...v, s: [0, 0, 0]});
const poseAt = (c, t, names = SOLID) => { const s = c.sample(t); return Object.fromEntries(names.map(n => { const v = s[n]; if (!v || ![...v.t, ...v.q, ...v.s].every(Number.isFinite)) throw new Error(`clip ${c.name} tick ${t}: no pose for ${n}`); return [n, toDisplay(n, v)]; })); };
const load = name => {
  const a = API.clips[name], c = CLIPS3[name]; if (!c) throw new Error(`clip ${name}: the contract has it, raiden3_clips.mjs does not`);
  if (c.len !== a.len || !!c.loop !== !!a.loop || JSON.stringify(Object.entries(c.events || {}).sort()) !== JSON.stringify(Object.entries(a.events).sort())) throw new Error(`clip ${name}: length, loop or events are not those of the contract`);
  const ev = a.events, gaps = (API.gone[name] || []).map(([b, e]) => [ev[b] + 1, ev[e]]), o = {name, ...a, todo: !!c.todo, sample: c.sample, holding: c.holding, free: (c.def?.free || []).map(k => ev[k]), gaps}, hidden = t => gaps.some(([p, e]) => t > p - 1 && t <= e);
  o.cuts = (c.cuts || []).filter(t => t > 0 && t < a.len && !hidden(t)); o.f0 = Math.min(c.blend ?? (a.loop ? LOOP_IN : QUICK), ...gaps.map(x => x[0] - 1), ...o.cuts.map(t => t - 1)); o.lead = a.loop ? o.f0 : 0;
  o.hits = (API.hits[name] || []).map(([k, by, kind]) => ({t: ev[k], by, kind}));
  const F = o.F = Array.from({length: a.len + 1}, (_, t) => poseAt(c, a.loop && t === a.len ? 0 : gaps.some(g => g[0] === t) && (c.cuts || []).includes(t) ? t - .002 : t));      // (the clip may take her next pose on the very tick on which she vanishes: until then she is on her way in the old one)
  // the sword leaves her hand: it is hidden from that tick on until she is seen again
  o.thrown = Object.keys(ev).filter(k => /^th\d$/.test(k)).map(k => ev[k]); for (const t of o.thrown) for (let i = t; i < gaps.find(g => g[1] > t)[1]; i++) F[i].blade = none(F[i].blade);
  // the models a clip asks for: [tick, state], the first one at tick 0, the others not while the clip is still blending in (a model that comes in the middle of a move lets the move begin anew). The halves of the disc are heavy pieces of their own as soon as the yoke that held them is gone
  o.wears = Object.fromEntries(Object.keys(STATES).map(n => { const L = []; for (let t = 0; t <= a.len; t++) { if (t && t < o.f0) continue; const s = DISC.includes(n) ? (shown(F[t].yoke) ? '' : 'fall') : c.items(t)[n]; if (!STATES[n].includes(s)) throw new Error(`clip ${name}: ${n} in the state ${s}`); if (!L.length || L.at(-1)[1] !== s) L.push([t, s]); } if (a.loop && L.length > 1) throw new Error(`clip ${name}: a loop that changes a model`); return [n, L]; }));
  o.worn = (n, t) => o.wears[n]?.findLast(x => x[0] <= t)?.[1]; for (const n of DISC) if (!o.wears[n].some(x => x[1])) o.wears[n] = [];
  if (c.hang && !c.todo) { const {hand, from, clip} = c.hang, n = handOf(hand), wears = [], worn = t => wears.findLast(x => x[0] <= t)?.[1] ?? o.worn(n, Math.min(t, from)); for (let t = from + 1; t <= a.len; t++) { const s = clip.items(t)[n]; if (s !== worn(t)) wears.push([t, s]); }
    o.hang = {hand, from, wears, worn, F: Array.from({length: a.len + 1}, (_, t) => (t > from ? poseAt(clip, t, armOf(hand)) : F[t]))}; }
  return o;
};
for (const n of Object.keys(CLIPS3)) if (!API.clips[n]) throw new Error(`clip ${n}: not in the contract`);
for (const n of ONLY || []) if (!API.clips[n]) throw new Error(`--only ${n}: no such clip`);
const clips = Object.keys(API.clips).filter(n => !ONLY || ONLY.includes(n) || n === 'p3_idle').map(load), clip = n => clips.find(c => c.name === n), REST = clip('p3_idle').F[0], undisplay = v => Object.fromEntries(SOLID.map(n => [n, {t: v[n].t, q: v[n].q, s: v[n].s.map(x => x / SCALE[n])}]));
const oldM = ONLY && readJson(MANIFEST), oldT = ONLY && readJson(TRACK);
const CULL = oldM ? oldM.cull : (() => { let r = 0, h = 0; for (const c of clips) for (const f of c.F) for (const n of SOLID) if (shown(f[n])) for (const p of hull(n)) { const q = place(f[n], SCALE[n], p); r = Math.max(r, Math.hypot(q[0], q[2])); h = Math.max(h, q[1]); } return {width: 2 * Math.ceil(r + .25), height: Math.ceil(h + .25)}; })();

// ---- where two pieces meet: how far they gape (blocks). A gap on the screen gets keys of its own ------------------------------------------------------------------------------------------
const at = (n, p) => f => place(f[n], SCALE[n], p), gap = (a, b) => f => len(sub(a(f), b(f))), HOLLOW = {a1: [-.163, -.295, 0], a2: [-.163, -.295, 0], a3: [.163, -.295, 0], l: [0, -.33, 0], r: [0, -.33, 0]};      // (the middle of a closed hand in the frame of its display)
const JOINTS = [...BLACK.flatMap(h => { const [up, fo, ha] = armOf(h); return [[`the elbow of ${h}`, [up, fo], gap(at(up, [0, -P3.up, 0]), f => f[fo].t)], [`the wrist of ${h}`, [fo, ha], gap(at(fo, [0, -P3.fo, 0]), f => f[ha].t)]]; }),
  ...[...BLACK, ...OWN].map(h => [`${h} on the handle`, [handOf(h), 'blade'], f => { const a = rot(f.blade.q, [0, 1, 0]), d = sub(at(handOf(h), HOLLOW[h])(f), f.blade.t), y = dot(d, a); return len(sub(d, times(a, y))); }, h])];
for (const [what, , g, h] of JOINTS) if (!h && g(REST) > .005) throw new Error(`${what} gapes by ${g(REST).toFixed(3)} in the quiet stance: the numbers here are not those of the rig`);

// ---- one clip: the keys of every part, and what the screen shows with them -----------------------------------------------------------------------------------------------------------
// the keys of one part. seq: its pose at every tick, more: ticks at which a key has to end, wears: its models
function keysFor(c, n, seq, {more = [], cuts = c.cuts, wears = [], as = n} = {}) {
  const {len: L, f0, gaps} = c, bound = [...new Set([0, f0, ...gaps.flat(), ...cuts.flatMap(t => [t - 1, t]), ...more, ...wears.map(x => x[0]), L])].filter(t => t >= 0 && t <= L && (t === 0 || t >= f0 || c.loop) && !gaps.some(([p, a]) => t > p && t < a)).sort((a, b) => a - b), segs = [];
  for (let i = 0; i < bound.length - 1; i++) { const a = bound[i], b = bound[i + 1]; if (i === 0 && !c.loop) segs.push([a, b]); else if (gaps.some(g => a >= g[0] && a < g[1])) segs.push([a, b, true]); else for (const [x, y] of compiler.segments(seq.slice(a, b + 1), as, 1)) segs.push([x + a, y + a]); }
  const keys = keysOf(seq, segs, cuts); for (const [t, s] of wears) { const k = keys.find(x => x.at === t); if (k) k.wear = s; else keys.push({at: t, wear: s}); }      // (another model: in the same write as the key that begins there, alone where the part stands still)
  return keys.sort((x, y) => x.at - y.at);
}
const moves = L => L.filter(k => k.dur !== undefined);
function compile(c) {
  const {F, len: L, f0, gaps, hits, cuts} = c, unseen = t => gaps.some(([p, a]) => t >= p && t < a), extra = Object.fromEntries(SOLID.map(n => [n, new Set()])), K = {}, V = {}, PLAY = {};
  const calm = t => !unseen(t) && (t > f0 || !!c.loop) && !cuts.includes(t) && !cuts.includes(t - 1);      // (the ticks on which the screen has to show the clip: not while it is still blending in, not at a cut, not while she is hidden)
  // what strikes ends a key on the tick of the hit: the arm, and the sword if it is in it
  const strikes = n => hits.filter(h => (h.kind === 'clap' ? OWN : h.kind === 'burst' ? [] : [h.by]).some(o => armOf(o).includes(n)) || (n === 'blade' && !['clap', 'burst', 'palm'].includes(h.kind))).map(h => h.t);
  const part = n => { const seq = F.map(f => f[n]); K[n] = keysFor(c, n, seq, {more: [...strikes(n), ...extra[n]], wears: c.wears[n], ...(n === 'blade' && c.thrown.length ? {cuts: [...cuts, ...c.thrown]} : {})}); ({V: V[n], play: PLAY[n]} = screenOf(seq, moves(K[n]))); };
  if (c.hang) for (const n of armOf(c.hang.hand)) extra[n].add(c.hang.from);
  SOLID.forEach(part);
  const show = t => Object.fromEntries(SOLID.map(n => [n, V[n][t]])), seen = (names, t) => names.every(n => shown(V[n][t]) && shown(F[t][n]));
  // a tick at which the screen is wrong in a way that shows gets keys of its own: the parts concerned end a key there
  const mend = (parts, measure, limit, when = () => true) => { for (let guard = 0; guard < 80; guard++) { let worst = null; for (let t = 0; t <= L; t++) if (calm(t) && when(t) && seen(parts, t)) { const e = measure(show(t), t); if (e > limit && (!worst || e > worst.e) && !parts.every(n => extra[n].has(t))) worst = {t, e}; } if (!worst) return; for (const n of parts) { extra[n].add(worst.t); part(n); } } };
  const wide = g => (f, t) => g(f) - g(F[t]), holds = h => t => !h || c.holding(h, t);      // (what the clip itself has is left to its author)
  for (const [, parts, g, h] of JOINTS) mend(parts, wide(g), GAPE * .9, holds(h));
  // how far the point of the sword is off its way (the clip's own, from half a tick before to half a tick behind): a display goes straight from key to key and would cut a wide arc short
  const LONG = TIP / TALL, tipOf = v => add(v.t, rot(unit4(v.q), [0, LONG * v.s[1] / SCALE.blade, 0])), TIPS = new Map(), tipAt = i => { if (!TIPS.has(i)) { const v = toDisplay('blade', c.sample(i / 4).blade); TIPS.set(i, shown(v) ? tipOf(v) : null); } return TIPS.get(i); };
  const off = (p, a, b) => { const d = sub(b, a), l = dot(d, d), u = l ? Math.max(0, Math.min(1, dot(sub(p, a), d) / l)) : 0; return len(sub(p, add(a, times(d, u)))); };
  const chord = t => { const v = between(PLAY.blade, t); if (!shown(v)) return 0; const p = tipOf(v), i = Math.round(t * 4); let m = 9; for (let j = Math.max(0, i - 2); j < Math.min(L * 4, i + 2); j++) if (tipAt(j) && tipAt(j + 1)) m = Math.min(m, off(p, tipAt(j), tipAt(j + 1))); return m === 9 ? 0 : m; };
  const FAST = [...Array(L).keys()].filter(t => t >= f0 && calm(t) && calm(t + 1) && seen(['blade'], t) && seen(['blade'], t + 1) && len(sub(tipOf(F[t].blade), tipOf(F[t + 1].blade))) > .25).flatMap(t => [t, t + .25, t + .5, t + .75]);
  const ends = t => [Math.floor(t), Math.ceil(t)], who = t => ['blade', ...[...BLACK, ...OWN].filter(h => c.holding(h, t)).map(handOf)];
  { let worst; for (let i = 0; i < 160 && (worst = FAST.map(t => [t, chord(t)]).filter(x => x[1] > CHORD * .8 && ends(x[0]).some(u => !extra.blade.has(u))).sort((a, b) => b[1] - a[1])[0]); i++) for (const n of who(worst[0])) { for (const u of ends(worst[0])) extra[n].add(u); part(n); } }
  for (const n of ['blade', ...HANDS]) mend([n], (f, t) => Math.min(0, lowest(n, F[t][n], c.worn(n, t))) - lowest(n, f[n], c.worn(n, t)), .015);
  // ---- the gates
  for (const n of SOLID) for (const k of moves(K[n])) if (k.dur && k.at > 0 && !unseen(k.at)) { const a = qAngle(F[k.from][n].q, F[k.to][n].q); if (a > 120 && shown(F[k.from][n]) && shown(F[k.to][n])) fault(c, `${n} turns ${a.toFixed(0)} degrees in one key, ticks ${k.from}-${k.to}: the client may take either way round`); }
  const span = (list, text, say) => { if (!list.length) return; const w = list.reduce((a, b) => (b[1] > a[1] ? b : a)); say(c, `${text(w[1])} at tick ${w[0]} (${list.length} ticks, ${list[0][0]}-${list.at(-1)[0]})`); };
  const ticks = [...Array(L + 1).keys()].filter(calm); let joint = 0;
  for (const [what, parts, g, h] of JOINTS) { const l = ticks.filter(t => holds(h)(t) && seen(parts, t)).map(t => [t, wide(g)(show(t), t)]); joint = Math.max(joint, ...l.map(x => x[1])); span(l.filter(x => x[1] > GAPE), v => `${what} gapes by ${v.toFixed(3)}`, fault); }
  // above CHORD the sword has a key at both ends of the tick: more a display cannot do. What is left is the bow of the way inside that one tick
  { const w = FAST.map(t => [t, chord(t)]).filter(x => x[1] > CHORD), bad = w.filter(x => x[1] > BOW || !ends(x[0]).every(u => extra.blade.has(u))); span(bad, v => `the point of the sword cuts its arc short by ${v.toFixed(2)}`, fault); if (!bad.length) span(w, v => `within single ticks the point goes up to ${v.toFixed(2)} b inside its arc (every tick has its key, the client draws straight between them)`, note); }
  // the floor: no deeper than the clip itself goes
  for (const n of SOLID) { const l = ticks.filter(t => seen([n], t)).map(t => [t, -lowest(n, V[n][t], c.worn(n, t)), -lowest(n, F[t][n], c.worn(n, t))]); span(l.filter(x => x[1] > .02 && x[1] > x[2] + .03), v => `${n} is ${v.toFixed(3)} under the floor, deeper than in the clip`, fault); }
  { const o = ticks.filter(t => SOLID.some(n => shown(V[n][t]) && hull(n).some(p => cullOverhang(place(V[n][t], SCALE[n], p), CULL) > 0))); if (o.length) fault(c, `outside the culling box at ticks ${o[0]}-${o.at(-1)}`); }
  // ---- the track (TRACK3 of the contract), and the size of the sword (0 = there is none)
  const r = (v, d = 4) => v.map(x => { const y = +x.toFixed(d); return y === 0 ? 0 : y; }), P = V.pelvis.map((_, t) => points3(undisplay(show(t)), Object.fromEntries(HANDS.map(n => [n, c.worn(n, t)])))), track = {len: L, f0};
  for (const k of ['tip', 'base', 'butt', 'grip', 'edge', 'blade', 'palm_a1', 'palm_a2', 'palm_a3', 'palm_l', 'palm_r', 'head', 'chest', 'top']) track[k] = P.map(p => r(p[k]));
  track.bq = V.blade.map(v => r(v.q, 5)); track.bs = V.blade.map(v => r(v.s.map(x => x / SCALE.blade)));
  // at a hit the sword or the bare hand is as fast as it gets; each blow is judged between its neighbours only
  hits.forEach(({t: h, by, kind}, i) => { if (!['high', 'side', 'low', 'top', 'thrust', 'palm'].includes(kind) || c.free.includes(h) || !shown(F[h].blade)) return; const k = kind === 'palm' ? `palm_${by}` : 'tip', v = t => (t < 1 || t > L || unseen(t) || unseen(t - 1) ? 0 : len(sub(P[t][k], P[t - 1][k]))), lo = Math.max(1, h - 6, (hits[i - 1]?.t ?? -9) + 4), hi = Math.min(L, h + 5, (hits[i + 1]?.t ?? 1e9) - 4), best = Array.from({length: hi - lo + 1}, (_, q) => lo + q).reduce((a, t) => (v(t) > v(a) + 1e-3 ? t : a), h), near = Math.max(v(h - 1), v(h), v(h + 1));
    if (near < v(best) * .85) fault(c, `hit ${i + 1}: ${k} is fastest at tick ${best} (${v(best).toFixed(2)} b), not at ${h} (${v(h).toFixed(2)} b)`); });
  // the largest difference between the clip and the screen: place and turn of a part, and the farthest of its outermost points
  const err = {}; let worst = {d: 0}; for (const n of SOLID) { const e = err[n] = {d: 0, a: 0, p: 0}, H = hull(n).filter((_, i) => i % 9 === 0); for (const t of ticks) { if (!seen([n], t)) continue; const v = V[n][t], w = F[t][n]; e.d = Math.max(e.d, len(sub(v.t, w.t))); e.a = Math.max(e.a, qAngle(unit4(v.q), w.q)); for (const p of H) { const d = len(sub(place(v, SCALE[n], p), place(w, SCALE[n], p))); if (d > e.p) e.p = d; if (d > worst.d) worst = {d, n, t}; } } }
  if (DEBUG) console.log(`${c.name}: ` + SOLID.map(n => `${n} ${K[n].length}k ${err[n].d.toFixed(3)}/${err[n].a.toFixed(1)}/${err[n].p.toFixed(2)}`).join('  '));
  K.v_b = moves(K.blade).map(({wear, ...k}) => k); K.v_h = spark(c, K, V);
  return {K, V, track, worst, joint, chord: Math.max(0, ...FAST.map(chord))};
}
// the lightning on the hand that strikes next. It has no size outside its windows; it is put on the hand on which it will be next, and grows there within one tick. Then it has the keys of that hand
function spark(c, K, V) {
  const W = (VOLT[c.name] || []).filter(r => r[0] === 'v_h').map(([, by, from, to]) => ({n: handOf(by), wear: isBlack(by) ? 'k' : 'o', from, to})), ride = (n, v, k = 1) => ({t: v.t, q: v.q, s: v.s.map(x => x / SCALE[n] * SCALE.v_h * k)}), L = [];
  W.forEach((w, i) => { w.dark = W[i + 1]?.from === w.to + 1 ? w.to : w.to + 1; w.grow = Math.max(w.from - 1, (W[i - 1]?.dark ?? 0) + 1); });
  const wait = (t, w) => L.push({at: t, dur: 0, pose: w ? ride(w.n, V[w.n][w.grow], 0) : none({t: [0, 1, 0], q: [0, 0, 0, 1]}), wear: w?.wear});
  wait(0, W[0]); W.forEach((w, i) => { const t = w.grow + 1; L.push({at: w.grow, dur: 1, pose: ride(w.n, V[w.n][t])}); for (const k of moves(K[w.n])) if (k.at < w.dark && k.at + k.dur > t || (k.dur === 0 && k.at > w.grow && k.at < w.dark)) L.push({at: Math.max(t, k.at), dur: Math.min(k.dur, k.at + k.dur - t), pose: ride(w.n, c.F[k.to][w.n])}); wait(w.dark, W[i + 1]); });
  return L;
}

// ---- her left arm without strength: from the shoulder of the clip straight down, as it hangs in the quiet stance; it swings a little behind every movement of the shoulder ---------------------------------
const LOCAL = {arm: REST.arm_l.q, fore: REST.fore_l.q, elbow: rot([-REST.arm_l.q[0], -REST.arm_l.q[1], -REST.arm_l.q[2], REST.arm_l.q[3]], sub(REST.fore_l.t, REST.arm_l.t))}, REACH = len(LOCAL.elbow) + .55 * TALL;
function limp(c) {
  const {F, len: N} = c, S = F.map(f => f.arm_l.t), acc = t => { const [a, b, d] = [S[Math.max(0, t - 1)], S[t], S[Math.min(N, t + 1)]], v = [d[0] - 2 * b[0] + a[0], 0, d[2] - 2 * b[2] + a[2]]; return len(v) > .5 ? [0, 0, 0] : v; }, X = []; let x = [0, 0, 0], v = [0, 0, 0];
  for (let r = 0; r < (c.loop ? 3 : 1); r++) for (let t = 0; t <= N; t++) { X[t] = x; v = add(times(v, .72), add(times(x, -.16), times(acc(t), -1))); x = add(x, v); }
  const tilt = (d, q) => { const a = [0, -1, 0], b = unit(add(a, d)), n = cross(a, b), l = len(n); return l < 1e-6 ? q : mul(qa(times(n, 1 / l), Math.asin(Math.min(1, l)) * 180 / Math.PI), q); };
  return F.map((f, t) => { const z = rot(f.torso.q, [0, 0, 1]), y = qa('y', Math.atan2(z[0], z[2]) * 180 / Math.PI), low = Math.min(1, (S[t][1] - .06) / REACH), out = low < .985 ? times(rot(y, [1, 0, 0]), Math.sqrt(1 - low * low) / Math.max(.05, low)) : [0, 0, 0];      // (she kneels or lies: the arm goes aside instead of into the floor)
    const arm = unit4(tilt(add(times(X[t], .8), out), mul(y, LOCAL.arm))), fore = unit4(tilt(add(times(X[t], 1.4), out), mul(y, LOCAL.fore))), s = n => F[t][n].s; return {l_arm: {t: S[t], q: arm, s: s('arm_l')}, l_so: {t: S[t], q: arm, s: s('so_l')}, l_fore: {t: add(S[t], rot(arm, LOCAL.elbow)), q: fore, s: s('fore_l')}}; });
}
// ---- an arm that is cut off -----------------------------------------------------------------------------------------------------------------------------------------------------------------
const JOIN = [4, 7, 10, 13, 16, 19, 22, 25], OWNWAY = 8, HANGS = h => clips.find(x => x.hang?.hand === h), joints = c => JOIN.map(d => c.hang.from + d), LONG = [P3.up, P3.fo, .40].map(x => x * TALL), ease = (s, n) => (n > 1 ? smooth(0, 1, (s - 1) / (n - 1)) : 1);
// a black arm: shoulder, elbow, wrist and finger tips on strings, from the pose in which it hangs until it lies in the water. The blow throws the hand up a little (KNOCK: up, back, by a quarter of a tick); the shoulder
// comes down before the disc, not through it; where she stands (a dome as wide, as deep and as high as BULK) the arm slides off to the side on which its hand is. a1 and a3 come down on the same side: a3 is thrown clear of the place where a1 lies (AWAY: to that side and back, by a quarter of a tick)
const KNOCK = [[0, .004], [.012, .002], [.026, -.002], [.034, -.004]], AWAY = {a1: [0, 0], a2: [0, 0], a3: [.056, -.014]}, BULK = [.8, .5, 2.7];
function fallen(h) {
  const c = HANGS(h), own = armOf(h), still = c.hang.from + 12, [up, fo, ha] = own.map(n => c.hang.F[still][n]), OVER = [.24, .15, .10, .05], way = [], down = q => rot(q, [0, -1, 0]);
  let P = [up.t, fo.t, ha.t, add(ha.t, times(down(ha.q), LONG[2]))], O; const back = P[0][2], side = Math.sign(P[2][0]), pose = () => { const n = cross(sub(P[1], P[0]), sub(P[2], P[1])), z = len(n) > .05 ? unit(times(n, Math.sign(n[1]) || 1)) : [0, 1, 0], b = (i, front) => qAim(sub(P[i], P[i + 1]), front); return [{t: P[0], q: b(0, z), s: up.s}, {t: P[1], q: b(1, z), s: fo.s}, {t: P[2], q: b(2, [0, 1, 0]), s: ha.s}]; };
  const slide = () => { for (let i = 0; i < 3; i++) for (const u of [.15, .4, .65, .9]) { const p = lerp3(P[i], P[i + 1], u), k = Math.sqrt(Math.min(1, Math.max(1e-4, (BULK[2] - p[1]) / .8))), x = BULK[0] * k, z = p[2] / BULK[1] / k; if (Math.hypot(p[0] / x, z) < 1) for (const [j, w] of [[i, 1 - u], [i + 1, u]]) { const d = (side * Math.sqrt(1 - z * z) * x - p[0]) * w * .1; P[j] = add(P[j], [d, 0, 0]); O[j] = add(O[j], [d * .95, 0, 0]); } }
    P = P.map((p, i) => { if (p[1] < .75 || p[2] >= back) return p; O[i] = [O[i][0], O[i][1], back]; return [p[0], p[1], back]; }); };
  O = P.map((p, i) => sub(p, [side * AWAY[h][0], KNOCK[i][0], KNOCK[i][1] + AWAY[h][1]]));
  for (let t = 0; t <= FALL; t++) { way.push(t ? pose() : [up, fo, ha]); for (let j = 0; j < 4; j++) { P = P.map((p, i) => { const v = times(sub(p, O[i]), p[1] <= OVER[i] + .003 ? .80 : .992); O[i] = p; return add(add(p, v), [0, -.03 / 16, 0]); }); for (let r = 0; r < 12; r++) { if (r % 4 === 0) slide(); for (let i = 0; i < 3; i++) { const d = sub(P[i + 1], P[i]), l = len(d), e = times(d, (l - LONG[i]) / l / 2); P[i] = add(P[i], e); P[i + 1] = sub(P[i + 1], e); } P = P.map((p, i) => [p[0], Math.max(p[1], OVER[i]), p[2]]); } } }
  // `from`: tick of the clip on which it comes off -> its first ticks, until it is on the common way. While it is still swinging down it swings on and falls meanwhile; on its way back up it comes down again
  const from = {}; for (const j of joints(c)) from[j] = Array.from({length: OWNWAY + 1}, (_, s) => { const g = c.hang.F[j < still ? Math.min(still, j + Math.max(0, s - 1)) : j], w = ease(s, OWNWAY), q = own.map((n, i) => interp(g[n], way[s][i], w).q), t0 = lerp3(add(g[own[0]].t, sub(way[s][0].t, way[0][0].t)), way[s][0].t, w), t1 = add(t0, rot(q[0], [0, -LONG[0], 0])), t2 = add(t1, rot(q[1], [0, -LONG[1], 0])); return [t0, t1, t2].map((t, i) => ({t, q: unit4(q[i]), s: way[0][i].s})); });
  return {way, from};
}
// her own left arm: out of the hand that is held out it goes down to her side
function lame(c, hangs) {
  return Object.fromEntries(joints(c).map(j => { const n = Math.min(OWNWAY, c.len - j), g = c.hang.F[j]; return [j, Array.from({length: n + 1}, (_, s) => { const w = s ? ease(s, n) : 0, to = hangs[j + s], arm = unit4(interp(g.arm_l, to.l_arm, w).q), fore = unit4(interp(g.fore_l, to.l_fore, w).q), t = to.l_arm.t; return {l_arm: {t, q: arm, s: to.l_arm.s}, l_so: {t, q: arm, s: to.l_so.s}, l_fore: {t: add(t, rot(arm, LOCAL.elbow)), q: fore, s: to.l_fore.s}}; })]; }));
}
// the keys of parts that are set up on tick 0 of their own clock in the first pose: a display that is new cannot move before the tick after
const fresh_ = (n, seq, more, first) => moves(keysFor({len: seq.length - 1, f0: first, gaps: [], cuts: []}, n, seq, {more})).flatMap(k => (k.at ? [k] : k.dur > 1 ? [{...k, at: 1, dur: k.dur - 1}] : []));

// ---- lines ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
const TOLD = new Set(VOLTS);                                                // (parts whose model changes from outside: they always know the end of their move, see on/<part>)
const wearOf = (n, s) => (n === 'v_h' ? voltItem(n, 'high', s) : item(n, s)), merge = (n, dur, v, end = 0, wear = null, id = n) => mergeLine(uuidOf(id), dur, v, end, TOLD.has(n), wear === null || wear === undefined ? '' : `,item:{components:{"minecraft:item_model":"${wearOf(n, wear)}"}}`), wearLine = (n, model) => `data modify entity ${uuidOf(n)} item.components."minecraft:item_model" set value "${model}"`;
const y = (h, op) => `score #${h} ${Y} ${op}`, setY = (h, v) => `scoreboard players set #${h} ${Y} ${v}`, T = `score @s ${OBJ}T`, call = n => `function ${NS}/${n}`;
// key lines by tick -> k/<tick> and the lines that find them
const rows = () => { const by = new Map(); return {by, add: (t, l, first) => { if (!by.has(t)) by.set(t, []); by.get(t)[first ? 'unshift' : 'push'](...[l].flat()); }, write: (D, score) => { const ticks = [...by.keys()].sort((a, b) => a - b); for (const t of ticks) fn(`${D}k/${t}`, by.get(t)); return ticksTree(ticks, {score, ns: NS, dir: D, fn}); }}; };

// ---- write the clips --------------------------------------------------------------------------------------------------------------------------------------------------------------------
console.log(`${SOLID.length} parts, ${VOLTS.length} lightnings, ${clips.length} clips; culling box ${CULL.width} x ${CULL.height}`);
const info = {}, tracks = {}; let total = 0, LAME = {};
for (const c of clips) {
  if (ONLY && !ONLY.includes(c.name)) continue;
  const r = compile(c), {F, lead, hang} = c, R = rows(), D = `c/${c.name}/`, wear0 = n => (n === 'v_h' ? r.K.v_h[0].wear : c.worn(n, 0)), goal = Object.fromEntries(PARTS.map(n => [n, []])), F0 = n => (n === 'v_b' ? {...F[c.f0].blade, s: F[c.f0].blade.s.map(x => x / SCALE.blade * SCALE.v_b)} : n === 'v_h' ? r.K.v_h[0].pose : F[c.f0][n]); let keys = 0;
  for (const n of PARTS) {
    const hung = hang && armOf(hang.hand).includes(n), ours = (t, l) => (hung && t >= hang.from ? `execute unless ${y('hg', 'matches 1')} run ${l}` : l), poseOf = k => k.pose || (n === 'v_b' ? {...F[k.to].blade, s: F[k.to].blade.s.map(x => x / SCALE.blade * SCALE.v_b)} : F[k.to][n]);
    const still = lead && moves(r.K[n]).every(k => JSON.stringify(written(poseOf(k))) === JSON.stringify(written(F0(n))));      // (a loop in which it does not move: with a second key of the same pose the client would play the way in once more)
    if (lead) { R.add(0, merge(n, lead, n === 'v_h' ? F0(n) : F[lead][n] || poseOf({to: lead}), lead, wear0(n))); goal[n].push([0, n === 'v_h' ? F0(n) : poseOf({to: lead})]); keys++; if (n === 'v_h' || still) continue; }
    for (const k of r.K[n]) { const at = k.at < lead ? c.len + k.at : k.at; if (k.dur === undefined) { R.add(at, ours(at, wearLine(n, wearOf(n, k.wear)))); continue; } if (lead && k.at === 0) k.wear = undefined;
      const v = poseOf(k), l = merge(n, k.dur, v, at + k.dur, k.wear); goal[n].push([at, v]); keys++; R.add(at, ours(at, l)); if (n === 'v_h' && k.wear) R.add(at, setY('vs', k.wear === 'o' ? 1 : 0)); }
  }
  // the arm that hangs down before the player when a round was met: its other way, from `drop` on
  if (hang) { R.add(0, setY('hg', 0)); for (const n of armOf(hang.hand)) for (const k of keysFor(c, n, hang.F.map(f => f[n]), {more: [hang.from, ...joints(c)], wears: n === handOf(hang.hand) ? hang.wears : []})) if (k.at >= hang.from) { R.add(k.at, `execute if ${y('hg', 'matches 1')} run ${k.dur === undefined ? wearLine(n, item(n, k.wear)) : merge(n, k.dur, hang.F[k.to][n], k.at + k.dur, k.wear)}`); keys++; } }
  // her left arm once it has been cut: three other displays with a way of their own
  const Q = rows(), hangs = limp(c); if (hang?.hand === 'l') LAME = lame(c, hangs); for (const [n, of] of Object.entries(LIMP)) { const seq = hangs.map(f => f[n]); if (lead) Q.add(0, merge(n, lead, seq[lead], lead)); for (const k of keysFor(c, n, seq, {as: of, more: hang?.hand === 'l' ? joints(c).map(j => Math.min(c.len, j + OWNWAY)) : []})) { const at = k.at < lead ? c.len + k.at : k.at; Q.add(at, merge(n, k.dur, seq[k.to], at + k.dur)); } }
  fn(`${D}l/run`, [`# ${c.name}: her left arm has no strength any more and hangs down from her shoulder. @s = the body.`, ...(hang?.hand === 'l' ? [`execute if ${y('fl', 'matches -1..')} run return 0`] : []), ...Q.write(`${D}l/`, `@s ${OBJ}T`)]);
  // begun while she is hidden: at once into the first pose
  fn(D + 'in_h', [`# ${c.name} begins while nobody sees her: every part at once into the pose of its tick ${c.f0}, no way in. @s = the body.`, ...PARTS.map(n => merge(n, 0, F0(n), 0, wear0(n)))]);
  R.add(0, `execute if score @s ${OBJ}S matches 1 run return run function ${NS}/${D}in_h`, true);
  const tree = R.write(D, `@s ${OBJ}T`), {by} = R, ticks = [...by.keys()].sort((a, b) => a - b);
  fn(`${D}run`, [`# ${c.name}: ${c.len} ticks${lead ? `, a loop; the first ${lead} ticks lead in from the pose before, the ticks 0-${lead - 1} of every later round are ${c.len}-${c.len + lead - 1}` : ', then the last pose stays'}. @s = the body.`,
    lead ? `execute if ${T} matches ${c.len + lead}.. run scoreboard players set @s ${OBJ}T ${lead}` : `execute if ${T} matches ${c.len + 1}.. run return run scoreboard players set @s ${OBJ}T ${c.len + 1}`, `execute if ${y('ol', 'matches 1')} run function ${NS}/${D}l/run`, ...tree]);
  fn(`play/${c.name}`, [`# ${c.name} (${c.len} ticks) from its tick 0: the next rig3/tick, normally later in the same game tick, shows it. @s = the body.`, `scoreboard players set @s ${OBJ}C ${c.id}`, `scoreboard players set @s ${OBJ}T -1`]);
  if (hang) fn(`play/hang_${hang.hand}`, [`# In ${c.name}, on its tick ${hang.from} before rig3/tick: the arm ${hang.hand} hangs down before the player until the clip is over. Any other clip, or this one from its beginning, ends it.`, setY('hg', 1)]);
  // parts that were killed in the middle of the clip: where the last key that has begun leads to, one pose per HEAL ticks (build_raiden_rig.mjs)
  const wins = []; for (let a = 0; a < c.len + (lead || 1); a += HEAL) { const b = a + HEAL - 1; wins.push(b); fn(`${D}h/${a}`, PARTS.flatMap(n => { const g = goal[n].filter(x => x[0] <= b).sort((x, z) => x[0] - z[0]).at(-1); return g ? [merge(n, 0, g[1], 0, c.worn(n, Math.min(c.len, b)))] : []; })); }
  fn(`${D}heal`, [`# New parts, ${c.name} running: the pose of the clip about now`, ...wins.map((b, i) => (i === wins.length - 1 ? `function ${NS}/${D}h/${b - HEAL + 1}` : `execute if ${T} matches ..${b} run return run function ${NS}/${D}h/${b - HEAL + 1}`))]);
  const count = t => by.get(t).length, all = ticks.reduce((s, t) => s + count(t), 0), avg = all / (c.len + (lead || 1)), max = Math.max(...ticks.map(count)); total += keys;
  info[c.name] = {id: c.id, len: c.len, loop: c.loop, events: c.events, f0: c.f0, ...(lead ? {lead} : {}), ...(c.gaps.length ? {hidden: c.gaps.map(([p, a]) => [p, a - 1])} : {}), ...(hang ? {hang: `play/hang_${hang.hand}`} : {}), ...(c.todo ? {todo: true} : {}), keys, avg: +avg.toFixed(1), max, joint: +r.joint.toFixed(3), chord: +r.chord.toFixed(3), error: +r.worst.d.toFixed(3)}; tracks[c.name] = r.track;
  // where the arm hangs that is to be struck: the palm, and the shoulder at which it comes off, by tick of the clip
  if (hang) { const P = F.map((f, t) => points3(undisplay({...f, ...hang.F[t]}), Object.fromEntries(HANDS.map(n => [n, n === handOf(hang.hand) ? hang.worn(t) : c.worn(n, t)])))[`palm_${hang.hand}`]), at3 = v => v.map(x => +x.toFixed(4)); tracks[c.name].hang = {hand: hang.hand, from: hang.from, palm: P.map(at3), root: hang.F.map(f => at3(f[armOf(hang.hand)[0]].t))}; }
  console.log(`${c.name.padEnd(12)} ${String(c.len).padStart(3)} ticks  ${String(keys).padStart(4)} keys  commands ${avg.toFixed(1).padStart(4)} a tick, at most ${String(max).padStart(2)} (tick ${ticks.find(t => count(t) === max)})  first key ${c.f0}  joint ${r.joint.toFixed(3)}  chord ${r.chord.toFixed(2)}  farthest from the clip ${r.worst.d.toFixed(3)} (${r.worst.n}, tick ${r.worst.t})${c.todo ? '  NOT WRITTEN YET' : ''}`);
}

// ---- the calls of the contract ---------------------------------------------------------------------------------------------------------------------------------------------------------------
const LIMPS = Object.keys(LIMP), everyone = [...PARTS, ...LIMPS, 'shadow'], AUX = ['rlk_room', 'rlk_mb_aux', `${ONE.tag}part`], here_ = L => L.map(n => `tp ${uuidOf(n)} ~ ~ ~ ~ ~`), killed = L => L.map(n => `kill ${uuidOf(n)}`);
const follow = createRigFollow({ns: NS, obj: OBJ, fn, uuidOf, lists: {all: [...PARTS, ...LIMPS]}, fixed: ['shadow'], staticSkip: true, comment: '# The parts follow the place and the yaw of the body (run as the body and rotated as it, at its feet, pitch 0).'});
const objectives = [`${OBJ}C`, `${OBJ}T`, `${OBJ}O`, `${OBJ}S`, G, ...follow.objectives, Y];
const atRest = n => (n === 'v_h' ? voltItem(n, 'off') : n === 'v_b' ? voltItem(n, 'off') : item(n, STATES[n] ? clip('p3_idle').worn(n, 0) || '' : ''));
if (!ONLY) {
  const summon = (n, pose, model = atRest(n), tags = [...AUX, 'rlk_mb_part', ONE.tag + n]) => summonPart({uuid: intsOf(uuidOf(n)), tags, item: model, brightness: 13, pose, viewRange: 2, cull: CULL}), poseIn = (f, n) => (n === 'v_h' ? none({t: [0, 1, 0], q: [0, 0, 0, 1]}) : n === 'v_b' ? {...f.blade, s: f.blade.s.map(x => x / SCALE.blade * SCALE.v_b)} : f[n]);
  // the clip that runs -> its runner, in groups of six
  { const g = []; for (let i = 0; i < clips.length; i += 6) { const p = clips.slice(i, i + 6), f = `d/${p[0].id}_${p.at(-1).id}`; fn(f, p.map(c => `execute if score @s ${OBJ}C matches ${c.id} run return run function ${NS}/c/${c.name}/run`)); g.push(`execute if score @s ${OBJ}C matches ${p[0].id}..${p.at(-1).id} run return run function ${NS}/${f}`); } fn('run', ['# The clip that runs -> its runner. @s = the body.', ...g]); }
  // ---- places
  follow.write();
  fn('lead', ['# The slow motion of a perfect dodge (player/def/beat/st/lead_m): the parts of the rig that lives, to the place and the yaw this is called with.', `execute unless entity ${YOKE} run return run function ${BEFORE}/lead`, call('follow/all')]);
  // ---- setting up, taking away
  const RUNS = Object.keys(ARMS3), fresh = [`scoreboard players set @s ${OBJ}O 0`, ...[...BLACK, 'l'].map(h => setY('o' + h, 0)), ...['hg', 'vs', 'cut', 'fall', 'arm'].map(h => setY(h, 0)), ...[...BLACK, 'l'].map(h => setY('f' + h, -2)), ...RUNS.map(h => setY('w' + h, -2))];
  fn('init', [`# The scoreboards of the rig (may run at every load): those of phase 2's, which it shares. Its own fake players in ${Y}:`, '# #oa1 #oa2 #oa3 #ol 1 = this arm has been cut off; #hg 1 = the arm of `hang` hangs down; #vs the shape of v_h (0 a black hand, 1 her own); #cut 1 2 3 4 = the arm a1 a2 a3 l has been struck and comes off on its next joint; #fall arms that are falling, #fa1 .. #fl how long already (-2 = none), #ja1 .. #jl the tick of the clip on which it came off (0 = not out of `hang`); #arm arms out of vortices, #wh1 .. how long already (-2 = not there)', `function ${BEFORE}/init`]);
  const READY = clip('p3_ready').F[0];
  fn('strip', ['# From the rig of phase 2 to this one, inside the closed hands: the parts of her body put on their other models, the shoulder plates are there, what she carries at her back is set up at scale 0 (c/p2_out of rig2 shows it). That rig goes on until its clip is over; then rig2/shed, play/p3_ready and tick here in the same game tick. @s = the body, at its feet.', call('init'), ...fresh,
    ...API.body.map(n => wearLine(n, item(n))), ...[...Object.keys(API.back), ...VOLTS].map(n => summon(n, n.startsWith('so_') ? READY[n] : none(poseIn(READY, n))))]);
  fn('spawn', [`# Sets the ${PARTS.length} parts (UUID ${uuid(0).slice(0, -2)}NN) and the shadow up at the feet of the body, with all five hands, and begins p3_idle. Whatever rig stood there goes. @s = the body, at its feet.`, call('init'), ...fresh, `scoreboard players set @s ${OBJ}S 0`, call('set'), call('play/p3_idle')]);
  fn('set', ['# The parts, in the quiet stance', call('kill'), ...PARTS.map(n => summon(n, poseIn(REST, n))), summonShadow({uuid: intsOf(uuidOf('shadow')), tags: [...AUX, `${ONE.tag}shadow`], item: 'rlk:mboss/scarlet/empty', radius: SHADOW, strength: .7, viewRange: 2, cull: CULL}), call('follow_now')]);
  fn('heal', ['# The parts are gone (something has killed them): they come back in the pose of the clip, which goes on where it is, without the arms that have been cut off. @s = the body, at its feet.', call('set'), `scoreboard players set @s ${OBJ}O 0`, ...BLACK.map(h => `execute if ${y('o' + h, 'matches 1')} run function ${NS}/hand/${h}/gone`), `execute if ${y('ol', 'matches 1')} rotated as @s rotated ~ 0 run function ${NS}/hand/l/limp`,
    `execute if score @s ${OBJ}S matches 1 run function ${NS}/hide`, `execute unless score @s ${OBJ}C matches ${clips[0].id}..${clips.at(-1).id} run return run function ${NS}/play/p3_idle`, `execute if ${T} matches ..-1 run return 0`, ...clips.map(c => `execute if score @s ${OBJ}C matches ${c.id} run return run function ${NS}/c/${c.name}/heal`)]);
  fn('tick', ['# One tick of the rig, after the pattern: missing parts come back, the parts follow the body, the clip goes on by one tick, and so do the arms that fall or come out of a vortex. @s = the body, at its feet.', `execute unless entity ${YOKE} run function ${NS}/heal`, `execute rotated as @s rotated ~ 0 run function ${NS}/follow`,
    `execute if score @s ${OBJ}O matches 1.. run function ${NS}/outline_tick`, `scoreboard players add @s ${OBJ}T 1`, `execute if ${y('cut', 'matches 1..')} run function ${NS}/hand/wait`, call('run'), `execute if ${y('fall', 'matches 1..')} run function ${NS}/hand/fall`, `execute if ${y('arm', 'matches 1..')} run function ${NS}/arm/tick`]);
  fn('kill', ['# Takes the parts and the shadow away (of any of the three rigs), with every arm that lies in the water or looks out of a vortex', `kill @e[type=minecraft:item_display,tag=${ONE.tag}part]`]);
  fn('uninstall', ['# The parts, the scoreboards of all three rigs and the storage of this one', `function ${BEFORE}/uninstall`, `data remove storage ${STORE} o`]);
  fn('hide', ['# Not drawn any more; the clip runs on. @s = the body, before rig3/tick of the same game tick.', `scoreboard players set @s ${OBJ}S 1`, ...everyone.map(n => `data merge entity ${uuidOf(n)} {view_range:0f}`)]);
  fn('unhide', ['# Drawn again. In a clip that vanishes: on its tick a1, a2, ...; for a clip that began while she was hidden: from its tick 3 on. @s = the body, before rig3/tick of the same game tick.', `scoreboard players set @s ${OBJ}S 0`, ...everyone.map(n => `data merge entity ${uuidOf(n)} {view_range:2f}`)]);
  // ---- models. With a new item the client goes on from the pose it draws and counts the whole move anew: in the middle of a stroke the part would stay behind. So it is told how many ticks of the move are left
  for (const n of TOLD) fn(`on/${n}`, [`# ${n} has got another model: its move has as many ticks as are left of it (none left: 0 and less, it stands where it should). @s = the body, before rig3/tick.`, `execute store result score #v ${G} run data get entity ${uuidOf(n)} PortalCooldown`, `scoreboard players operation #v ${G} -= @s ${OBJ}T`, `execute store result entity ${uuidOf(n)} interpolation_duration int 1 run scoreboard players remove #v ${G} 1`]);
  const wear = (n, line) => [`execute store success score #v ${G} run ${line}`, `execute if score #v ${G} matches 1 run function ${NS}/on/${n}`];
  for (const l of LEVELS) fn(`volt/v_b/${l}`, [`# The lightning on the sword: ${l}. @s = the body, before rig3/tick of the same game tick.`, ...wear('v_b', wearLine('v_b', voltItem('v_b', l)))]);
  const onHand = '@s = the body, before rig3/tick of the same game tick.';
  fn('volt/v_h/off', [`# No lightning on the hand that strikes next. ${onHand}`, ...wear('v_h', wearLine('v_h', voltItem('v_h', 'off')))]);
  fn('volt/v_h/high', [`# The lightning on the hand that strikes next. It is seen only while the clip gives it a size (VOLT3 of the contract). ${onHand}`, `execute if ${y('vs', 'matches 1')} run return run function ${NS}/volt/v_h/o_high`, ...wear('v_h', wearLine('v_h', voltItem('v_h', 'high', 'k')))]);
  fn('volt/v_h/o_high', wear('v_h', wearLine('v_h', voltItem('v_h', 'high', 'o'))));
  // ---- an arm is cut off
  const ARMS = [...BLACK, 'l'], struck = (h, say, does) => {
    const c = HANGS(h), J = joints(c), id = c.id;
    fn(`hand/${h}/off`, [`# ${say} In ${c.name}, while the arm hangs (play/hang_${h}), it comes off on the next joint (at most 2 ticks later, before tick ${J[0]} on that one). @s = the body, before rig3/tick of the same game tick.`, `execute if ${y('o' + h, 'matches 1')} run return 0`, setY('o' + h, 1), setY('j' + h, 0),
      `execute if ${y('hg', 'matches 1')} if score @s ${OBJ}C matches ${id} if ${T} matches ${c.hang.from - 1}..${J.at(-1) - 1} run return run ${setY('cut', ARMS.indexOf(h) + 1)}`, `execute at @s rotated ~ 0 run function ${NS}/hand/${h}/${does}`]);
    fn(`hand/${h}/wait`, [`# Not yet, or now: the joints of the arm in ${c.name}. If another clip has begun, at once`, `execute if score @s ${OBJ}C matches ${id} if ${T} matches ..${J.at(-1) - 1} ${J.slice(0, -1).map(j => `unless ${T} matches ${j}`).join(' ')} run return 0`, setY('cut', 0), `execute if score @s ${OBJ}C matches ${id} run scoreboard players operation #j${h} ${Y} = @s ${OBJ}T`, `execute at @s rotated ~ 0 run function ${NS}/hand/${h}/${does}`]);
  };
  fn('hand/wait', ['# An arm that has been struck while it hung', ...ARMS.map((h, i) => `execute if ${y('cut', `matches ${i + 1}`)} run return run function ${NS}/hand/${h}/wait`)]);
  for (const h of BLACK) {
    const own = armOf(h), cut = own.map(n => n + '_cut'), {way, from} = fallen(h), R = rows(), firsts = [];
    struck(h, `The black arm ${h} is cut off: it falls into the water before her and stays there.`, 'drop');
    fn(`hand/${h}/drop`, ['# Three other displays take over the poses of the arm and fall', ...cut.map((n, i) => summon(n, way[0][i], item(own[i], i < 2 ? 'cut' : 'rest'), AUX)), ...here_(cut), ...cut.map((n, i) => `data modify entity ${uuidOf(n)} transformation set from entity ${uuidOf(own[i])} transformation`), call(`hand/${h}/gone`), setY('f' + h, -1), `scoreboard players add #fall ${Y} 1`]);
    fn(`hand/${h}/gone`, killed(own));
    const write = (Q, W, more, first) => own.forEach((n, i) => { const seq = W.map(f => f[i]); for (const k of fresh_(n, seq, more, first)) Q.add(k.at, mergeLine(uuidOf(cut[i]), k.dur, seq[k.to], k.at + k.dur)); });
    for (const [j, W] of Object.entries(from)) { const Q = rows(); write(Q, W, [2, 4, 6], 1); fn(`hand/${h}/${j}/run`, Q.write(`hand/${h}/${j}/`, `#f${h} ${Y}`)); firsts.push(`execute if ${y('j' + h, `matches ${j}`)} if ${y('f' + h, `matches ..${OWNWAY - 1}`)} run return run function ${NS}/hand/${h}/${j}/run`); }
    write(R, way, [OWNWAY], 4);
    R.add(FALL, [setY('f' + h, -2), `scoreboard players remove #fall ${Y} 1`]); fn(`hand/${h}/fall`, [`scoreboard players add #f${h} ${Y} 1`, ...firsts, ...R.write(`hand/${h}/`, `#f${h} ${Y}`)]);
  }
  struck('l', 'Her left arm has no strength any more: it hangs down from her shoulder in every clip.', 'limp');
  fn('hand/l/limp', ['# Three other displays take over the poses of the arm; from the next key on (c/<clip>/l) they hang', ...LIMPS.map(n => summon(n, REST[LIMP[n]], item(LIMP[n]), [...AUX, 'rlk_mb_part'])), ...here_(LIMPS), ...LIMPS.map(n => `data modify entity ${uuidOf(n)} transformation set from entity ${uuidOf(LIMP[n])} transformation`), ...killed(Object.values(LIMP)), `execute if ${y('jl', 'matches 1..')} run ${setY('fl', -1)}`, `execute if ${y('jl', 'matches 1..')} run scoreboard players add #fall ${Y} 1`]);
  { const rest = [setY('fl', -2), `scoreboard players remove #fall ${Y} 1`], ways = Object.entries(LAME).map(([j, W]) => { const Q = rows(); for (const n of LIMPS) { const seq = W.map(f => f[n]); for (const k of fresh_(LIMP[n], seq, [], 1)) Q.add(k.at, merge(n, k.dur, seq[k.to], +j + k.at + k.dur)); } Q.add(W.length - 2, rest); fn(`hand/l/${j}/run`, Q.write(`hand/l/${j}/`, `#fl ${Y}`)); return `execute if ${y('jl', `matches ${j}`)} run return run function ${NS}/hand/l/${j}/run`; });
    fn('hand/l/rest', rest); fn('hand/l/fall', [`# Out of the hand that is held out down to her side, ${OWNWAY} ticks; then c/<clip>/l goes on`, `scoreboard players add #fl ${Y} 1`, `execute unless score @s ${OBJ}C matches ${HANGS('l').id} run return run function ${NS}/hand/l/rest`, ...ways]); }
  fn('hand/fall', ['# The arms that are falling', ...ARMS.map(h => `execute if ${y('f' + h, 'matches -1..')} run function ${NS}/hand/${h}/fall`)]);
  // ---- the arms out of the vortices: called where the middle of the vortex is, looking to the player. They stand there and look there until they are gone; whoever moves the vortex moves them with it (their tag). What the slow motion reads: the tick of p3_rift at which a move ends
  const armTag = `${ONE.tag}arm`, itemOf = (a, l = 'off') => (a.volt ? voltItem('v_h', l) : item(a.part, a.state));
  for (const [h, a] of Object.entries(ARMS3)) {
    const ids = [], summons = [], R = rows(), began = clip('p3_rift').events[h.slice(0, 2)] - API.arm.hit;
    for (const [p, o] of Object.entries(a.parts)) {
      const n = `${h}_${p}`, k = o.volt ? SCALE.v_h : scaleOf(o.as), seq = o.way.map(v => ({...v, s: v.s.map(x => x * k)})); ids.push(n); summons.push(summon(n, seq[0], itemOf(o), [...AUX, armTag, `${armTag}_${h}`]));
      for (const q of keysFor({len: API.arm.len, f0: 1, gaps: [], cuts: []}, o.as, seq, {more: [API.arm.hit], wears: o.volt || []})) { const m = q.wear && itemOf(o, q.wear); R.add(q.at, q.dur === undefined ? wearLine(n, m) : mergeLine(uuidOf(n), q.dur, seq[q.to], began + q.at + q.dur, true, m ? `,item:{components:{"minecraft:item_model":"${m}"}}` : '')); }
    }
    fn(`arm/${h}`, [`# ${a.say} Called in the middle of the vortex, looking to the player, on the tick on which it opens, before rig3/tick: out from tick ${API.arm.out} on, the blow on tick ${API.arm.hit}, back from tick ${API.arm.in}, gone on tick ${API.arm.len}. Its tag: ${armTag}_${h}`,
      `execute unless ${y('w' + h, 'matches -1..')} run scoreboard players add #arm ${Y} 1`, setY('w' + h, -1), ...killed(ids), ...summons, ...here_(ids)]);
    R.add(API.arm.len, [...killed(ids), setY('w' + h, -2), `scoreboard players remove #arm ${Y} 1`]); fn(`arm/${h}_tick`, [`scoreboard players add #w${h} ${Y} 1`, ...R.write(`arm/${h}/`, `#w${h} ${Y}`)]);
  }
  fn('arm/tick', ['# The arms that are out', ...RUNS.map(h => `execute if ${y('w' + h, 'matches -1..')} run function ${NS}/arm/${h}_tick`)]);
  fn('arm/clear', ['# Every arm out of a vortex is gone at once', `kill @e[type=minecraft:item_display,tag=${armTag}]`, setY('arm', 0), ...RUNS.map(h => setY('w' + h, -2))]);
  // ---- outlines, on the bare hand that strikes, in the clips that show the sign of such a blow (v<i>). Every one carries another shadow strength (nobody sees it), so that the client does not play the last move once more (build_raiden_rig.mjs)
  const PALMS = clips.filter(c => Object.keys(c.events).some(e => /^v\d$/.test(e))).flatMap(c => HANDS.flatMap(n => c.wears[n].flatMap(([t, s], i) => (s === 'palm' ? [[c, n, (c.wears[n][i + 1]?.[0] ?? c.len + 1) - 1]] : [])))).sort((a, b) => a[2] - b[2]), glow = '{Glowing:1b,glow_color_override:$(c),shadow_strength:0.$(s)f}';
  fn('outline', ['# {c, t}: the bare hand that strikes next in an outline of the colour c (r x 65536 + g x 256 + b) for t ticks. @s = the body. (macro)', `$scoreboard players set @s ${OBJ}O $(t)`, `$data modify storage ${STORE} o set value {c:$(c),s:1}`, `scoreboard players add #n ${OBJ}O 1`, `execute if score #n ${OBJ}O matches 10.. run scoreboard players set #n ${OBJ}O 1`, `execute store result storage ${STORE} o.s int 1 run scoreboard players get #n ${OBJ}O`,
    ...PALMS.map(([c, n, t]) => `execute if score @s ${OBJ}C matches ${c.id} if ${T} matches ..${t} run return run function ${NS}/outline_${n} with storage ${STORE} o`), `function ${NS}/outline_arm with storage ${STORE} o`]);
  for (const n of new Set(PALMS.map(x => x[1]))) fn(`outline_${n}`, ['# {c, s} (macro)', `$data merge entity ${uuidOf(n)} ${glow}`]);
  const CLAP = Object.entries(ARMS3).filter(([, a]) => !a.parts.blade).map(([h]) => uuidOf(`${h}_ha`)); fn('outline_arm', ['# {c, s}: the two palms out of the vortices (macro)', ...CLAP.map(u => `$data merge entity ${u} ${glow}`)]);
  fn('outline_tick', ['# Counts the outline down', `scoreboard players remove @s ${OBJ}O 1`, `execute if score @s ${OBJ}O matches ..0 run function ${NS}/outline_off`]);
  fn('outline_off', [...HANDS.map(uuidOf), ...CLAP].map(u => `data merge entity ${u} {Glowing:0b,shadow_strength:1f}`));
}

// ---- out ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
if (notes.length) console.log('notes (nothing stops):\n  ' + notes.join('\n  '));
if (faults.length) { console.log(`${faults.length} faults of the clips:\n  ${faults.join('\n  ')}`); if (!SOFT) { console.log('Nothing was written (--soft writes all the same).'); process.exit(1); } }
let [wrote, gone] = out(n => !ONLY || ONLY.some(c => n.startsWith(`c/${c}/`)));
const sorted = o => Object.fromEntries(Object.keys(API.clips).filter(n => o[n]).map(n => [n, o[n]]));
if (!ONLY || (oldM && oldT)) {
  const M = {schema: 1, id: ONE.id, ns: NS, obj: OBJ, storage: STORE, objectives, cull: CULL, parts: PARTS.map(n => ({name: n, uuid: uuidOf(n), tag: ONE.tag + n, item: atRest(n), scale: SCALE[n], ...(n === 'v_b' ? {rides: 'blade'} : {}), ...(API.models[n] ? {states: API.models[n]} : {})})), shadow: {uuid: uuidOf('shadow'), tag: `${ONE.tag}shadow`},
    calls: [...new Set([...files.keys()].filter(f => !/^(c|d|on|follow)\/|^(run|set|heal|follow|outline_.*)$|^hand\/(fall|wait|.\d?\/(?!off))|^arm\/(tick|h.*_tick|h.*\/)|^volt\/v_h\/o_/.test(f)))].sort(), arms: Object.fromEntries(Object.entries(ARMS3).map(([h, a]) => [h, {tag: `${ONE.tag}arm_${h}`, parts: Object.keys(a.parts), ...(a.edge ? {edge: a.edge.map(e => e && e.map(p => p.map(x => +x.toFixed(3))))} : {})}])), clips: sorted({...(oldM ? oldM.clips : {}), ...info})}; if (oldM) M.calls = oldM.calls;
  wrote += put(TRACK, trackText(sorted({...(oldT ? oldT.clips : {}), ...tracks}))); wrote += put(MANIFEST, JSON.stringify(M, null, 1) + '\n');
}
console.log(`${files.size} functions, ${total} keys over ${Object.values(info).reduce((s, c) => s + c.len, 0)} ticks; files changed ${wrote}, removed ${gone}`);
