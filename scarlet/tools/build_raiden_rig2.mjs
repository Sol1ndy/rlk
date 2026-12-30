// The rig of the armour (라이덴, phase 2): the clips of raiden2_clips.mjs as functions of item displays.
//   node tools/build_raiden_rig2.mjs --datapack <pack root> [--resourcepack <rp>] [--only a,b] [--debug] [--soft] [--clips <file>]
// reads   tools/raiden/raiden2_clips.mjs (CLIPS2, points2; --clips: another file) and the contracts (tools/mboss_raiden/api.py and api2.py, --clips)
// writes  data/rlk/function/boss/raiden/rig2/**, tools/raiden2_rig_manifest.json, tools/raiden2_track.json; with --resourcepack also the models of phase 2 (tools/raiden/build_raiden.mjs --phase 2) and the
//         lightning on the glaive and on the great hands (tools/raiden/raiden2_volt.mjs)
// --only, --debug, --soft as in build_raiden_rig.mjs. How a clip becomes keys and how a tick of a clip lies in time is told at the head of that file; both rigs have it from raiden_rig_lib.mjs. What this one has of its own:
//   The two rigs. Only one lives at a time, and they share the scores rdRigC T O S G Q* (the numbers of these clips go on behind those of phase 1). Which one stands there is told by the halo (UUID ..10).
//     rig2/armor takes the 14 parts of her body over from phase 1 as they are (the same displays, another model), removes the spear and its lightning and sets up the armour at scale 0, where its pieces will appear;
//     rig2/spawn sets everything up at once, whatever stood there before. Then play/<clip> and tick as in phase 1.
//   The disc behind her looks the same after a third of a turn. A clip begins with it at 0 and may end a third further, so nothing ever turns it back: its keys go to the nearest of the three equal poses (#t rdRigY = how
//     many thirds to add; chosen at tick 0 from the pose it has, one round of a loop changes it).
//   The drums. `drum` is the one on top, `drums` are the others; the module calls model/drum/<state> and model/drums/<state>. In p2_burst the clip does it: the torn one is an empty rim at once, the ring goes on by one place, and at
//     its `click` both parts are put back by that place with the next models: the same picture. #n rdRigY = how many are torn on the ring (n0 .. n4), #d the state of the drum on top. When the fifth one bursts there is none to follow:
//     the ring stays where it is. While the ring turns, model/* only notes what the drum on top shall look like when it has arrived.
//   sink/<0 .. 4>: the armour hangs .1 lower for every torn drum. Nothing in the clips knows of it: the parts are teleported lower than the body stands (#y rdRigY = sixths of a step, one per tick). The shadow stays on the
//     ground, and so do the great hands: in the quiet stance they lie .04 and .10 above it.
//   Lightning: v_g, v_l, v_r ride on the glaive and on the great hands with exactly their keys (a scale of their own).
//   The way out: play/p2_out, the armour comes off (contract: api3.py, OUT). No clip of the fight, it stands in the manifest beside the others (`out`). Its pieces that only it has are set up in its first tick and get their size in one tick, where they come
//     from. On its tick `strip` the caller runs rig3/strip before rig2/tick: from then on this rig moves what that one has set up, as well (raiden_out3.mjs), her body and the new parts at the height of the body (#y = 25), the armour lower as before. After the last
//     tick: rig2/shed, every piece that is left makes one last move into the water and is gone behind it; from there on the rig of phase 3 goes on by itself.
import path from 'node:path';
import {execFileSync} from 'node:child_process';
import {pathToFileURL} from 'node:url';
import {createRigCompiler, createRigFollow, summonPart, summonShadow, cullOverhang, shown} from './mboss_rig_compile.mjs';
import {intsOf, hullOf, place, keysOf, screenOf, between, mergeLine, ticksTree, put, writer, readJson, trackText} from './raiden_rig_lib.mjs';
import {qAngle, rot, mul, unit4, add, sub, len, dot} from './mboss_rig_math.mjs';
import {assemble} from './raiden/raiden_parts.mjs';
import {qa} from './raiden/raiden_kit.mjs';
import {P2, P3} from './raiden/raiden_rig.mjs';
import {TIP, BASE} from './raiden/raiden2_pose.mjs';
import {SCALE as VOLT_SCALE, LEVELS, voltItem, buildVolt2} from './raiden/raiden2_volt.mjs';
import {shed} from './raiden/clips2/p2_out.mjs';
import {carried, TAKES, DRAW} from './raiden/raiden_out3.mjs';
import {SCALE as VOLT3_SCALE, voltItem as voltItem3} from './raiden/raiden_volt3.mjs';

const arg = n => { const i = process.argv.indexOf(n); return i < 0 ? null : process.argv[i + 1]; }, flag = n => process.argv.includes(n), here = path.dirname(new URL(import.meta.url).pathname);
if (!arg('--datapack')) { console.error('node tools/build_raiden_rig2.mjs --datapack <pack root> [--resourcepack <rp>] [--only a,b] [--debug] [--soft] [--clips <file>]'); process.exit(2); }
const DP = path.resolve(arg('--datapack')), ONLY = arg('--only') && arg('--only').split(','), SOFT = flag('--soft'), DEBUG = flag('--debug');
const contract = f => JSON.parse(execFileSync('python3', [path.join(here, 'mboss_raiden', f), '--clips'], {encoding: 'utf8', env: {...process.env, PYTHONDONTWRITEBYTECODE: '1'}})), ONE = contract('api.py'), API = contract('api2.py'), NEXT = contract('api3.py'), OUT = NEXT.out;
const NS = `${ONE.ns}rig2`, FIRST = `${ONE.ns}rig`, OBJ = ONE.obj, G = `${OBJ}G`, Y = `${OBJ}Y`, ROOT = path.join(DP, 'data/rlk/function', ONE.root, 'rig2'), MANIFEST = path.join(DP, 'tools/raiden2_rig_manifest.json'), TRACK = path.join(DP, 'tools/raiden2_track.json');
const STORE = 'rlk:rdrig2', {files, fn, out} = writer(ROOT, '# Generated by tools/build_raiden_rig2.mjs - edit the generator, not this file.\n');
if (arg('--resourcepack')) { const rp = path.resolve(arg('--resourcepack')); execFileSync(process.execPath, [path.join(here, 'raiden/build_raiden.mjs'), '--resourcepack', rp, '--phase', '2'], {stdio: 'inherit'}); await buildVolt2(rp); }
const {CLIPS2, points2} = await import(pathToFileURL(path.resolve(arg('--clips') || path.join(here, 'raiden/raiden2_clips.mjs'))).href);

// ---- the parts ------------------------------------------------------------------------------------------------------------------------------------------------------------
const SOLID = API.parts, VOLTS = Object.keys(API.volt), RIDES = Object.fromEntries(VOLTS.map(v => [v, API.volt[v][1]])), PARTS = [...SOLID, ...VOLTS], ARMOR = Object.keys(API.armor), HANDS = ['gh_l', 'gh_r'], RING = ['drums', 'drum'];
const uuid = nn => ONE.uuid.replace('{:02x}', nn.toString(16).padStart(2, '0')), nnOf = n => (n === 'shadow' ? ONE.shadow : API.volt[n]?.[0] ?? API.armor[n] ?? OUT.parts[n] ?? NEXT.back[n] ?? NEXT.volt[n]?.[0] ?? API.body.indexOf(n)), uuidOf = n => uuid(nnOf(n)), HALO = uuidOf('halo');
const item = (n, state = API.models[n]?.[0]) => (RIDES[n] ? voltItem(n, 'off') : `rlk:raiden/p2/${n}${state ? '_' + state : ''}`), STATED = Object.keys(API.models), AT_REST = {drum: 's0', drums: 'n0', gh_l: 'open', gh_r: 'open'};
const MODEL = await assemble(2), meshes = n => (API.models[n] ? API.models[n].map(s => MODEL[`${n}_${s}`]) : [MODEL[n]]), SCALE = {...Object.fromEntries(SOLID.map(n => [n, meshes(n)[0].scale])), ...VOLT_SCALE};
// what only the way out has: its own pieces, and what phase 3 carries at her back (the shoulder plates stand still in it)
const BITS = Object.keys(OUT.parts), BACK = Object.keys(NEXT.back).filter(n => !n.startsWith('so_')), MODEL3 = await assemble(3), state3 = n => NEXT.models[n]?.[0], scale3 = n => MODEL3[state3(n) ? `${n}_${state3(n)}` : n].scale; for (const n of BITS) SCALE[n] = MODEL[n].scale; for (const n of BACK) SCALE[n] = scale3(n);
const HULL = Object.fromEntries(SOLID.map(n => [n, Object.fromEntries((API.models[n] || ['']).map(s => [s, hullOf(MODEL[s ? `${n}_${s}` : n].mesh)]))])), hull = (n, state) => HULL[n][state ?? ''] || Object.values(HULL[n]).flat();
const lowest = (n, v, state, shape = hull) => (shown(v) ? Math.min(...shape(n, state).map(p => place(v, SCALE[n], p)[1])) : 9);

// ---- tolerances: blocks, degrees. The glaive reaches 4.9 blocks (a third of a degree is .03 at its point); the plait and the tails swing freely ------------------------------------
const TOL = {t: .015, s: .015, rDefault: 1.2, r: {glaive: .35, halo: .5, drums: .6, drum: .6, disc: 2.5, g_sode: .8, g_upper: .8, g_fore: .8, g_hand: 1, gh_l: 1, gh_r: 1, braid: 2.5, tl_l: 2.5, tl_r: 2.5, g_blade: .5, gh_l2: 1, gh_r2: 1, halo2: .5, blade: .35, yoke: .8, disc_a: .8, disc_b: .8}, tp: {glaive: .025, disc: .03, gh_l: .025, gh_r: .025, g_sode: .02, braid: .025, tl_l: .025, tl_r: .025}};
const compiler = createRigCompiler({ns: NS, obj: OBJ, fn, parts: PARTS, uuidOf, tol: TOL});
// ticks from what is on the screen into a clip; hidden ticks and the clip's own `blend` win. HEAL: see build_raiden_rig.mjs
const LOOP_IN = 5, QUICK = 3, HEAL = 20, CHORD = .15, BOW = .75, STEP = 6, SHADOW = {from: .6, to: 1.6, at: 8, dur: 40};
const faults = [], notes = [], fault = (c, text) => faults.push(`${c.name}: ${text}`), note = (c, text) => notes.push(`${c.name}: ${text}`);
// what strikes with a hit or a beat: these parts end a key on its tick
const STRIKES = {g: ['glaive', 'g_hand', 'g_fore', 'g_upper'], l: ['gh_l'], r: ['gh_r'], lr: HANDS}, BEATS = ['drum', 'ra1_up', 'ra1_fo', 'ra2_up', 'ra2_fo'];

// ---- the clips as the contract names them --------------------------------------------------------------------------------------------------------------------------------------
const toDisplay = (n, v) => ({t: [...v.t], q: unit4(v.q), s: v.s.map(x => (Math.abs(x) < 2e-3 ? 0 : x * SCALE[n]))}), third = k => qa('z', 120 * k), turned = (v, k) => ({...v, q: unit4(mul(v.q, third(k)))});
const poseAt = (c, t) => { const s = c.sample(t); return Object.fromEntries(PARTS.map(n => { const v = s[RIDES[n] || n]; if (!v || ![...v.t, ...v.q, ...v.s].every(Number.isFinite)) throw new Error(`clip ${c.name} tick ${t}: no pose for ${n}`); return [n, toDisplay(n, v)]; })); };
const clips = Object.entries(API.clips).map(([name, a]) => {
  const c = CLIPS2[name]; if (!c) throw new Error(`clip ${name}: the contract has it, raiden2_clips.mjs does not`);
  if (c.len !== a.len || !!c.loop !== !!a.loop || JSON.stringify(Object.entries(c.events || {}).sort()) !== JSON.stringify(Object.entries(a.events).sort())) throw new Error(`clip ${name}: length, loop or events are not those of the contract`);
  const ev = a.events, gaps = (API.gone[name] || []).map(([b, e]) => [ev[b] + 1, ev[e]]), o = {name, ...a, sample: c.sample, items: t => ({...AT_REST, ...c.items(t)}), free: (c.def?.free || []).map(k => ev[k]), gaps};
  o.f0 = Math.min(c.def?.blend ?? (a.loop ? LOOP_IN : QUICK), ...gaps.map(x => x[0] - 1)); o.lead = a.loop ? o.f0 : 0;
  o.hits = (API.hits[name] || []).map(([k, by]) => [ev[k], by]); o.beats = Object.entries(ev).filter(([k]) => /^d\d$/.test(k)).map(x => x[1]);
  const F = o.F = Array.from({length: a.len + 1}, (_, t) => poseAt(c, a.loop && t === a.len ? 0 : t)); F.forEach((f, t) => { if (t) { const was = F[t - 1].disc.q; f.disc = [0, 1, -1].map(k => turned(f.disc, k)).reduce((x, y) => (qAngle(y.q, was) < qAngle(x.q, was) ? y : x)); } });      // (the disc never jumps back)
  if (a.loop) o.thirds = [0, 1, 2].reduce((x, k) => (qAngle(turned(F[0].disc, k).q, F[a.len].disc.q) < qAngle(turned(F[0].disc, x).q, F[a.len].disc.q) ? k : x));      // (so many thirds further is it after a round)
  // a tick at which something is put in place at once: the pose in which it arrives there
  o.seams = Object.fromEntries(PARTS.map(n => [n, new Map()])); for (const t of (c.cuts || []).filter(t => t > 0 && t < a.len)) { const pre = poseAt(c, t - .002); for (const n of SOLID) if (n !== 'disc' && (qAngle(pre[n].q, F[t][n].q) > 2 || len(sub(pre[n].t, F[t][n].t)) > .02)) { if (!RING.includes(n)) throw new Error(`clip ${name}: ${n} is cut at ${t}`); o.seams[n].set(t, pre[n]); } }
  // the models a clip asks for: [tick, state], the first one at tick 0
  o.wears = Object.fromEntries(STATED.map(n => { const L = []; for (let t = 0; t <= a.len; t++) { const s = o.items(t)[n]; if (!API.models[n].includes(s)) throw new Error(`clip ${name}: ${n} in the state ${s}`); if (!L.length || L.at(-1)[1] !== s) L.push([t, s]); } if (a.loop && L.length > 1) throw new Error(`clip ${name}: a loop that changes a model`); return [n, L]; }));
  o.worn = (n, t) => o.wears[n]?.findLast(x => x[0] <= t)[1];
  if (name !== 'p2_burst' && RING.some(n => o.wears[n].length > 1 || o.wears[n][0][1] !== AT_REST[n])) throw new Error(`clip ${name}: only p2_burst changes the drums`);
  return o;
});
for (const n of Object.keys(CLIPS2)) if (!API.clips[n]) throw new Error(`clip ${n}: not in the contract`);
for (const n of ONLY || []) if (!API.clips[n] && n !== OUT.clip) throw new Error(`--only ${n}: no such clip`);
const undisplay = v => Object.fromEntries(SOLID.map(n => [n, {t: v[n].t, q: v[n].q, s: v[n].s.map(x => x / SCALE[n])}])), clip = n => clips.find(c => c.name === n), REST = clip('p2_idle').F[0];
const CULL = (() => { let r = 0, h = 0; for (const c of clips) for (const f of c.F) for (const n of SOLID) if (shown(f[n])) for (const p of hull(n)) { const q = place(f[n], SCALE[n], p); r = Math.max(r, Math.hypot(q[0], q[2])); h = Math.max(h, q[1]); } return {width: 2 * Math.ceil(r + .25), height: Math.ceil(h + .25)}; })();

// ---- where two pieces meet: how far they gape (blocks). A gap on the screen gets keys of its own ------------------------------------------------------------------------------------------
const at = (n, p) => f => place(f[n], SCALE[n], p), PALM = [0, -.51, -.86].map(v => v / Math.hypot(.51, .86) * .485), gap = (a, b) => f => len(sub(a(f), b(f)));      // (PALM: from the fist back to the end of the forearm)
const JOINTS = [
  ['the elbow of the giant arm', ['g_upper', 'g_fore'], gap(at('g_upper', [0, -P2.gL[0], 0]), f => f.g_fore.t)], ['its wrist', ['g_fore', 'g_hand'], gap(at('g_fore', [0, .485 - P2.gL[1], 0]), at('g_hand', PALM))],
  ['its grip', ['g_hand', 'glaive'], f => { const a = rot(f.glaive.q, [0, 1, 0]), d = sub(f.g_hand.t, f.glaive.t), y = dot(d, a); return len(sub(d, a.map(x => x * y))); }],
  ...[1, 2, 3].map(i => [`the elbow of thin arm ${i}`, [`ra${i}_up`, `ra${i}_fo`], gap(at(`ra${i}_up`, [0, -P2.raU, 0]), f => f[`ra${i}_fo`].t)]),
], GAPE = .05;
for (const [what, , g] of JOINTS) if (g(REST) > .005) throw new Error(`${what} gapes by ${g(REST).toFixed(3)} in the quiet stance: the numbers here are not those of the rig`);

// ---- one clip: the keys of every part, and what the screen shows with them -----------------------------------------------------------------------------------------------------------
// (names: its parts, changes: those whose model it changes, joints, shape(part, state): what they look like, broken: the tick from which on the glaive has no blade; all of these only in the way out)
function compile(c) {
  const {F, len: L, f0, gaps, hits, beats, names = SOLID, changes = HANDS, joints = JOINTS, shape = hull, broken = L + 1} = c, low = (n, v, t) => lowest(n, v, c.worn(n, t), shape), unseen = t => gaps.some(([p, a]) => t >= p && t < a), extra = Object.fromEntries(names.map(n => [n, new Set()])), K = {}, V = {}, PLAY = {};
  const calm = t => !unseen(t) && (t > f0 || !!c.loop);                      // (the ticks on which the screen has to show the clip: not while it is still blending in, not while she is hidden)
  const own = n => [...hits.filter(([, by]) => STRIKES[by].includes(n)).map(x => x[0]), ...(BEATS.includes(n) ? beats : []), ...(changes.includes(n) ? c.wears[n].map(x => x[0]) : [])];
  const keysFor = (n, seq, seams) => {
    const bound = [...new Set([0, f0, ...gaps.flat(), ...seams.keys(), ...own(n), ...extra[n], L])].filter(t => t >= 0 && t <= L && (t === 0 || t >= f0 || c.loop) && !gaps.some(([p, a]) => t > p && t < a)).sort((a, b) => a - b), segs = [];
    for (let i = 0; i < bound.length - 1; i++) { const a = bound[i], b = bound[i + 1]; if (i === 0 && !c.loop) segs.push([a, b]); else if (unseen(a)) segs.push([a, b, true]); else for (const [x, y] of compiler.segments([...seq.slice(a, b), seams.get(b) || seq[b]], n, 1)) segs.push([x + a, y + a]); }
    const keys = keysOf(seq, segs, [], seams);
    if (changes.includes(n)) for (const [t, s] of c.wears[n]) { const k = keys.find(x => x.at === t); if (k) k.wear = s; else keys.push({at: t, wear: s}); }      // (another model: in the same write as the key that begins there, alone where the hand stands still)
    return keys.sort((x, y) => x.at - y.at);
  };
  const part = n => { K[n] = keysFor(n, F.map(f => f[n]), c.seams[n]); ({V: V[n], play: PLAY[n]} = screenOf(F.map(f => f[n]), K[n].filter(k => k.dur !== undefined))); };
  names.forEach(part);
  const show = t => Object.fromEntries(names.map(n => [n, V[n][t]])), seen = (names, t) => names.every(n => shown(V[n][t]) && shown(F[t][n]));
  // a tick at which the screen is wrong in a way that shows gets keys of its own: the parts concerned end a key there
  const mend = (parts, measure, limit) => { for (let guard = 0; guard < 80; guard++) { let worst = null; for (let t = 0; t <= L; t++) if (calm(t) && seen(parts, t)) { const e = measure(show(t), t); if (e > limit && (!worst || e > worst.e) && !parts.every(n => extra[n].has(t))) worst = {t, e}; } if (!worst) return; for (const n of parts) { extra[n].add(worst.t); part(n); } } };
  const wide = g => (f, t) => g(f) - g(F[t]);                                // (a gap the clip itself has is wanted: the armour comes flying in piece by piece)
  for (const [, parts, g] of joints) mend(parts, wide(g), GAPE * .9);
  // how far the point of the glaive is off its way (the clip's own, from half a tick before to half a tick behind): a display goes straight from key to key and would cut a wide arc short
  const TIPS = new Map(), tipAt = i => { if (!TIPS.has(i)) { const v = c.sample(i / 4).glaive; TIPS.set(i, v.s[1] > 2e-3 ? add(v.t, rot(unit4(v.q), [0, TIP * v.s[1], 0])) : null); } return TIPS.get(i); }, tipOf = v => add(v.t, rot(unit4(v.q), [0, TIP * v.s[1] / SCALE.glaive, 0]));
  const off = (p, a, b) => { const d = sub(b, a), l = dot(d, d), u = l ? Math.max(0, Math.min(1, dot(sub(p, a), d) / l)) : 0; return len(sub(p, add(a, d.map(x => x * u)))); };
  const chord = t => { const v = between(PLAY.glaive, t); if (!shown(v)) return 0; const p = tipOf(v), i = Math.round(t * 4); let m = 9; for (let j = Math.max(0, i - 2); j < Math.min(L * 4, i + 2); j++) if (tipAt(j) && tipAt(j + 1)) m = Math.min(m, off(p, tipAt(j), tipAt(j + 1))); return m === 9 ? 0 : m; };
  const FAST = [...Array(L).keys()].filter(t => t >= f0 && t < broken && !unseen(t) && !unseen(t + 1) && seen(['glaive'], t) && seen(['glaive'], t + 1) && len(sub(tipOf(F[t].glaive), tipOf(F[t + 1].glaive))) > .25).flatMap(t => [t, t + .25, t + .5, t + .75]);
  { let worst; for (let i = 0; i < 160 && (worst = FAST.map(t => [t, chord(t)]).filter(x => x[1] > CHORD * .8 && [Math.floor(x[0]), Math.ceil(x[0])].some(u => !extra.glaive.has(u))).sort((a, b) => b[1] - a[1])[0]); i++) { for (const n of ['glaive', 'g_hand']) { extra[n].add(Math.floor(worst[0])); extra[n].add(Math.ceil(worst[0])); part(n); } } }
  for (const n of ['glaive', ...HANDS]) mend([n], (f, t) => Math.min(0, low(n, F[t][n], t)) - low(n, f[n], t), .015);
  // ---- the gates
  for (const n of names) for (const k of K[n]) if (k.dur && k.at > 0 && !unseen(k.at)) { const a = qAngle(F[k.from][n].q, F[k.to][n].q); if (a > 120 && shown(F[k.from][n]) && shown(F[k.to][n])) fault(c, `${n} turns ${a.toFixed(0)} degrees in one key, ticks ${k.from}-${k.to}: the client may take either way round`); }
  const span = (list, text, say) => { if (!list.length) return; const w = list.reduce((a, b) => (b[1] > a[1] ? b : a)); say(c, `${text(w[1])} at tick ${w[0]} (${list.length} ticks, ${list[0][0]}-${list.at(-1)[0]})`); };
  const ticks = [...Array(L + 1).keys()].filter(calm); let joint = 0;
  for (const [what, parts, g] of joints) { const l = ticks.filter(t => seen(parts, t)).map(t => [t, wide(g)(show(t), t)]); joint = Math.max(joint, ...l.map(x => x[1])); span(l.filter(x => x[1] > GAPE), v => `${what} gapes by ${v.toFixed(3)}`, fault); }
  // above CHORD the glaive has a key at both ends of the tick: more a display cannot do. What is left is the bow of the way inside that one tick
  { const w = FAST.map(t => [t, chord(t)]).filter(x => x[1] > CHORD), bad = w.filter(x => x[1] > BOW || ![Math.floor(x[0]), Math.ceil(x[0])].every(u => extra.glaive.has(u))); span(bad, v => `the point of the glaive cuts its arc short by ${v.toFixed(2)}`, fault); if (!bad.length) span(w, v => `within single ticks the point goes up to ${v.toFixed(2)} b inside its arc (every tick has its key, the client draws straight between them)`, note); }
  // the floor: no deeper than the clip itself goes
  for (const n of names) { const l = ticks.filter(t => seen([n], t)).map(t => [t, -low(n, V[n][t], t), -low(n, F[t][n], t)]); span(l.filter(x => x[1] > .02 && x[1] > x[2] + .03), v => `${n} is ${v.toFixed(3)} under the floor, deeper than in the clip`, fault); }
  { const o = ticks.filter(t => names.some(n => shown(V[n][t]) && shape(n, c.worn(n, t)).some(p => cullOverhang(place(V[n][t], SCALE[n], p), CULL) > 0))); if (o.length) fault(c, `outside the culling box at ticks ${o[0]}-${o.at(-1)}`); }
  // ---- the track (TRACK2 of the contract)
  const r = (v, d = 4) => v.map(x => { const y = +x.toFixed(d); return y === 0 ? 0 : y; }), P = V.pelvis.map((_, t) => points2(undisplay(show(t)))), track = {len: L, f0};
  for (const k of ['tip', 'base', 'butt', 'edge', 'fist', 'blade', 'palm_l', 'palm_r', 'knife_l', 'knife_r', 'stick1', 'stick2', 'head', 'chest', 'top']) track[k] = P.map(p => r(p[k]));
  for (const [k, n] of [['g', 'glaive'], ['l', 'gh_l'], ['r', 'gh_r']]) { track[k + 't'] = V[n].map(v => r(v.t, 5)); track[k + 'q'] = V[n].map(v => r(v.q, 5)); }
  // at a hit its weapon is as fast as it gets; each blow is judged between its neighbours only
  hits.forEach(([h, by], i) => { if (by === 'lr' || c.free.includes(h)) return; const k = {g: 'tip', l: 'knife_l', r: 'knife_r'}[by], v = t => (t < 1 || t > L || unseen(t) || unseen(t - 1) ? 0 : len(sub(P[t][k], P[t - 1][k]))), same = hits.filter(x => x[1] === by).map(x => x[0]), j = same.indexOf(h), lo = Math.max(1, h - 6, (same[j - 1] ?? -9) + 5), hi = Math.min(L, h + 5, (same[j + 1] ?? 1e9) - 5), best = Array.from({length: hi - lo + 1}, (_, q) => lo + q).reduce((a, t) => (v(t) > v(a) + 1e-3 ? t : a), h), near = Math.max(v(h - 1), v(h), v(h + 1));
    if (near < v(best) * .85) fault(c, `hit ${i + 1}: ${k} is fastest at tick ${best} (${v(best).toFixed(2)} b), not at ${h} (${v(h).toFixed(2)} b)`); });
  // the largest difference between the clip and the screen: place and turn of a part, and the farthest of its outermost points
  const err = {}; let worst = {d: 0}; for (const n of names) { const e = err[n] = {d: 0, a: 0, p: 0}, H = shape(n).filter((_, i) => i % 9 === 0); for (const t of ticks) { if (!seen([n], t)) continue; const v = V[n][t], w = F[t][n]; e.d = Math.max(e.d, len(sub(v.t, w.t))); e.a = Math.max(e.a, qAngle(unit4(v.q), w.q)); for (const p of H) { const d = len(sub(place(v, SCALE[n], p), place(w, SCALE[n], p))); if (d > e.p) e.p = d; if (d > worst.d) worst = {d, n, t}; } } }
  if (DEBUG) console.log(`${c.name}: ` + names.map(n => `${n} ${K[n].length}k ${err[n].d.toFixed(3)}/${err[n].a.toFixed(1)}/${err[n].p.toFixed(2)}`).join('  '));
  for (const v of VOLTS) K[v] = K[RIDES[v]].filter(k => k.dur !== undefined).map(({wear, ...k}) => k);
  return {K, V, track, worst, joint, keysFor, chord: Math.max(0, ...FAST.map(chord))};
}

// ---- lines ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
const TOLD = new Set([...VOLTS, ...RING]);                                  // (parts whose model changes from outside: they always know the end of their move, see on/<part>)
const merge = (n, dur, v, end = 0, wear = null) => mergeLine(uuidOf(n), dur, v, end, TOLD.has(n), wear ? `,item:{components:{"minecraft:item_model":"${item(n, wear)}"}}` : ''), wearLine = (n, s) => `data modify entity ${uuidOf(n)} item.components."minecraft:item_model" set value "${item(n, s)}"`;
const y = (h, op) => `score #${h} ${Y} ${op}`, setY = (h, v) => `scoreboard players set #${h} ${Y} ${v}`;
const T = `score @s ${OBJ}T`;
// one key of a part: the disc in the one of its three equal poses it is nearest to
const lines = (n, dur, v, end, wear) => (n === 'disc' ? [0, 1, 2].map(k => `execute if ${y('t', `matches ${k}`)} run ${merge(n, dur, turned(v, k), end)}`) : [merge(n, dur, v, end, wear)]);
// sink: how much lower at index i (STEP of them to a step of the contract)
const DROP = Array.from({length: 4 * STEP + 1}, (_, i) => { const u = i % STEP / STEP; return +(.1 * (Math.floor(i / STEP) + u * u * (3 - 2 * u))).toFixed(4); });

// ---- write the clips --------------------------------------------------------------------------------------------------------------------------------------------------------------------
console.log(`${SOLID.length} parts, ${VOLTS.length} lightnings, ${clips.length} clips; culling box ${CULL.width} x ${CULL.height}`);
const info = {}, tracks = {}; let total = 0;
for (const c of clips) {
  if (ONLY && !ONLY.includes(c.name)) continue;
  const r = compile(c), {F, lead} = c, by = new Map(), add_ = (t, l, first) => { if (!by.has(t)) by.set(t, []); by.get(t)[first ? 'unshift' : 'push'](...[l].flat()); }, D = `c/${c.name}/`, burst = c.name === 'p2_burst', turn = c.events.turn, click = c.events.click;
  const goal = Object.fromEntries(PARTS.map(n => [n, []])); let keys = 0;
  for (const n of PARTS) {
    if (lead) { add_(0, lines(n, lead, F[lead][n], lead, HANDS.includes(n) ? c.worn(n, 0) : null)); goal[n].push([0, F[lead][n]]); keys++; }
    for (const k of r.K[n]) { const at = k.at < lead ? c.len + k.at : k.at; if (k.dur === undefined) { add_(at, wearLine(n, k.wear)); continue; } if (lead && k.at === 0) k.wear = undefined;
      const v = k.pose || F[k.to][n], L = lines(n, k.dur, v, at + k.dur, k.wear); goal[n].push([at, v]); keys++; add_(at, burst && RING.includes(n) && at >= turn ? L.map(l => `execute unless ${y('b', 'matches 5')} run ${l}`) : L); }
  }
  if (lead) add_(c.len, [`scoreboard players add #t ${Y} ${c.thirds}`, `execute if ${y('t', 'matches 3..')} run scoreboard players remove #t ${Y} 3`], true);
  if (burst) {
    // the fifth one: the ring does not turn, so from the turn on both parts have keys without it
    const still = F.map((f, t) => { const h = f.halo.q, q = f.drums.q, w = mul([-h[0], -h[1], -h[2], h[3]], q), a = 2 * Math.atan2(w[2], w[3]) * 180 / Math.PI; return t < turn ? f : Object.fromEntries(RING.map(n => [n, {...f[n], q: unit4(mul(f[n].q, qa('z', -a)))}])); });
    for (const n of RING) for (const k of r.keysFor(n, still.map(f => f[n]), new Map()).filter(k => k.at >= turn)) add_(k.at, `execute if ${y('b', 'matches 5')} run ${merge(n, k.dur, k.pose || still[k.to][n], k.at + k.dur)}`);
    // the change of the models comes before the keys of that tick; what they show is a matter of scores (burst/*)
    add_(click, `execute if ${y('b', 'matches 1')} run function ${NS}/burst/click`, true);
  }
  if (c.name === 'p2_armor') add_(SHADOW.at, `data merge entity ${uuidOf('shadow')} {start_interpolation:0,interpolation_duration:${SHADOW.dur},shadow_radius:${SHADOW.to}f}`);
  // begun while she is hidden: at once into the first pose; else the disc looks where it stands
  fn(D + 'in_h', [`# ${c.name} begins while nobody sees her: every part at once into the pose of its tick ${c.f0}, no way in. @s = the body.`, setY('t', 0), ...PARTS.map(n => merge(n, 0, F[c.f0][n], 0, HANDS.includes(n) ? c.worn(n, 0) : null))]);
  add_(0, [burst ? `function ${NS}/burst/pop` : `execute if ${y('b', 'matches 1..')} run function ${NS}/burst/click`, `execute if score @s ${OBJ}S matches 1 run return run function ${NS}/${D}in_h`, `function ${NS}/disc`], true);
  const ticks = [...by.keys()].sort((a, b) => a - b); for (const t of ticks) fn(`${D}k/${t}`, by.get(t));
  fn(`${D}run`, [`# ${c.name}: ${c.len} ticks${lead ? `, a loop; the first ${lead} ticks lead in from the pose before, the ticks 0-${lead - 1} of every later round are ${c.len}-${c.len + lead - 1}` : ', then the last pose stays'}. @s = the body.`,
    lead ? `execute if ${T} matches ${c.len + lead}.. run scoreboard players set @s ${OBJ}T ${lead}` : `execute if ${T} matches ${c.len + 1}.. run return run scoreboard players set @s ${OBJ}T ${c.len + 1}`, ...ticksTree(ticks, {score: `@s ${OBJ}T`, ns: NS, dir: D, fn})]);
  fn(`play/${c.name}`, [`# ${c.name} (${c.len} ticks) from its tick 0: the next rig2/tick, normally later in the same game tick, shows it. @s = the body.`, `scoreboard players set @s ${OBJ}C ${c.id}`, `scoreboard players set @s ${OBJ}T -1`]);
  // parts that were killed in the middle of the clip: where the last key that has begun leads to, one pose per HEAL ticks (build_raiden_rig.mjs)
  const wins = []; for (let a = 0; a < c.len + (lead || 1); a += HEAL) { const b = a + HEAL - 1; wins.push(b); fn(`${D}h/${a}`, PARTS.flatMap(n => { const g = goal[n].filter(x => x[0] <= b).sort((x, z) => x[0] - z[0]).at(-1); return g ? [merge(n, 0, g[1], 0, HANDS.includes(n) ? c.worn(n, Math.min(c.len, b)) : null)] : []; })); }
  fn(`${D}heal`, [`# New parts, ${c.name} running: the pose of the clip about now`, ...wins.map((b, i) => (i === wins.length - 1 ? `function ${NS}/${D}h/${b - HEAL + 1}` : `execute if ${T} matches ..${b} run return run function ${NS}/${D}h/${b - HEAL + 1}`))]);
  const count = t => by.get(t).length, all = ticks.reduce((s, t) => s + count(t), 0), avg = all / (c.len + (lead || 1)), max = Math.max(...ticks.map(count)); total += keys;
  info[c.name] = {id: c.id, len: c.len, loop: c.loop, events: c.events, f0: c.f0, ...(lead ? {lead} : {}), ...(c.gaps.length ? {hidden: c.gaps.map(([p, a]) => [p, a - 1])} : {}), keys, avg: +avg.toFixed(1), max, joint: +r.joint.toFixed(3), chord: +r.chord.toFixed(3), error: +r.worst.d.toFixed(3)}; tracks[c.name] = r.track;
  console.log(`${c.name.padEnd(12)} ${String(c.len).padStart(3)} ticks  ${String(keys).padStart(4)} keys  commands ${avg.toFixed(1).padStart(4)} a tick, at most ${String(max).padStart(2)} (tick ${ticks.find(t => count(t) === max)})  first key ${c.f0}  joint ${r.joint.toFixed(3)}  chord ${r.chord.toFixed(2)}  farthest from the clip ${r.worst.d.toFixed(3)} (${r.worst.n}, tick ${r.worst.t})`);
}

// ---- the way out ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// The clip stands in the frame of the world. What hangs lower than the body (four steps of the sinking, as after the fourth drum) is written so much higher.
const LOW = ['shadow', ...HANDS, 'v_l', 'v_r'], DOWN = DROP[4 * STEP], CARRY = 4 * STEP + 1, SHED = `${ONE.tag}shed`, OUT_ID = 104, D_OUT = `c/${OUT.clip}/`, LEAVES = [...ARMOR, ...BITS];
const tags = n => ['rlk_room', 'rlk_mb_aux', 'rlk_mb_part', `${ONE.tag}part`, ONE.tag + n], gone = v => ({...v, s: [0, 0, 0]}), tpHere = n => `tp ${uuidOf(n)} ~ ~ ~ ~ ~`;
let wayOut = null;
if (!ONLY || ONLY.includes(OUT.clip)) {
  const {clip: name, len: L, events: ev} = OUT, {strip, cut, slip, bare} = ev, clip = CLIPS2[name], raw = Array.from({length: L + 1}, (_, t) => clip.sample(t)), was = {[strip]: clip.sample(strip - .002), [cut]: clip.sample(cut - .002)}, {CLIPS3} = await import('./raiden/raiden3_clips.mjs'), READY = CLIPS3.p3_ready.sample(0), next = carried(READY, was[cut].disc, ev);
  // from this tick on a piece is seen, from that one on it is not any more (its display goes)
  const from = {g_blade: ev.snap, knot_r: ev.rope1, knot_l: ev.rope2, gh_l2: cut, gh_r2: cut, halo2: cut, ...Object.fromEntries(BACK.map(n => [n, cut]))}, names = [...SOLID, ...BITS, ...BACK], until = Object.fromEntries([...SOLID, ...BITS].flatMap(n => { const t = raw.findIndex((f, t) => t > (from[n] ?? 0) && Math.max(...f[n].s) < 2e-3); return t < 0 ? [] : [[n, t]]; })); for (const n of API.body) until[n] = strip;
  const poseIn = (n, t) => { const a = from[n] ?? 0, b = until[n] ?? L + 1, x = Math.max(a, Math.min(b - 1, t)), v = BACK.includes(n) ? next(x)[n] : t >= b && was[b] ? was[b][n] : raw[x][n], d = toDisplay(n, v); return t < a ? gone(d) : d; }, F = Array.from({length: L + 1}, (_, t) => Object.fromEntries(names.map(n => [n, poseIn(n, t)])));
  F.forEach((f, t) => { if (t) { const q = F[t - 1].disc.q; f.disc = [0, 1, -1].map(k => turned(f.disc, k)).reduce((a, b) => (qAngle(b.q, q) < qAngle(a.q, q) ? b : a)); } });
  const PALMS = Object.keys(TAKES).map(h => `p${h}_ha`), changes = [...Object.keys(OUT.models), ...PALMS], wears = Object.fromEntries(Object.keys(OUT.models).map(n => { const l = []; for (let t = 0; t <= L; t++) { const x = clip.items(t)[n]; if (l.at(-1)?.[1] !== x) l.push([t, x]); } return [n, l]; })); for (const [h, t] of Object.entries(TAKES)) wears[`p${h}_ha`] = [[cut, 'rest'], [t, 'grip']];
  const bare_ = x => (x && x !== 'whole' ? '_' + x : ''), model = (n, x) => `rlk:raiden/${BACK.includes(n) ? 'p3' : 'p2'}/${n}${bare_(x)}`, SHAPE = Object.fromEntries(names.map(n => [n, Object.fromEntries((wears[n] || [[0, '']]).map(([, x]) => [x, hullOf((BACK.includes(n) ? MODEL3 : MODEL)[n + bare_(x)].mesh)]))])), shape = (n, x) => SHAPE[n][x ?? ''] || Object.values(SHAPE[n]).flat();
  const seams = Object.fromEntries(names.map(n => [n, new Map(from[n] !== undefined ? [[from[n], gone(F[from[n]][n])]] : until[n] === strip ? [[strip, F[strip][n]]] : [])])), arms = PALMS.flatMap(p => { const [up, fo, ha] = ['up', 'fo', 'ha'].map(x => p.replace('ha', x)); return [[`the elbow of ${up.slice(1, 3)}`, [up, fo], gap(at(up, [0, -P3.up, 0]), f => f[fo].t)], ['its wrist', [fo, ha], gap(at(fo, [0, -P3.fo, 0]), f => f[ha].t)]]; });
  const c = {name, len: L, loop: null, events: ev, sample: clip.sample, f0: QUICK, gaps: [], hits: [], beats: [], free: [], F, names, changes, shape, seams, wears, worn: (n, t) => wears[n]?.findLast(x => x[0] <= t)?.[1], broken: ev.snap, joints: [...JOINTS, ...arms]}, r = compile(c), by = new Map(), add_ = (t, ...l) => { if (!by.has(t)) by.set(t, []); by.get(t).push(...l); };
  const higher = (n, v) => (LOW.includes(n) || from[n] !== undefined ? v : {...v, t: add(v.t, [0, DOWN, 0])}), body3 = n => ({...toDisplay(n, READY[n]), s: READY[n].s.map(x => x * scale3(n))}); let keys = 0, lit = false;
  add_(0, ...[['n', 4], ['ng', 4], ['d', 5], ['b', 0]].map(x => setY(...x)), `function ${NS}/disc`, ...VOLTS.map(n => `kill ${uuidOf(n)}`));
  add_(1, ...BITS.map(n => summonPart({uuid: intsOf(uuidOf(n)), tags: [...tags(n), SHED], item: model(n), brightness: 13, pose: gone(F[from[n]][n]), viewRange: 2, cull: CULL})), `execute rotated as @s rotated ~ 0 run function ${NS}/${D_OUT}bits`);
  // the rig of phase 3 has been set up in this tick: her body gets the models and the size of that phase, and the height of the body with everything new
  add_(strip, setY('y', CARRY), setY('gy', CARRY), ...API.body.map(n => merge(n, 0, n === 'head' ? gone(body3(n)) : body3(n))), `execute rotated as @s rotated ~ 0 run function ${NS}/follow/sunk`);
  add_(slip + 4, merge('head', 0, body3('head')));          // (its horns are higher than the closed hands: only when the upper half slides)
  add_(strip + 2, ...ARMOR.filter(n => !until[n]).map(n => `tag ${uuidOf(n)} add ${SHED}`));
  for (const [n, t] of Object.entries(until)) if (t !== strip) add_(t, `kill ${uuidOf(n)}`);
  for (const n of names) for (const k of r.K[n]) {
    if (k.at < (from[n] ?? 0) || k.at >= (until[n] ?? L)) continue; const m = k.wear && model(n, k.wear); if (k.dur === undefined) { add_(k.at, `data modify entity ${uuidOf(n)} item.components."minecraft:item_model" set value "${m}"`); continue; }
    const v = higher(n, k.pose || F[k.to][n]), end = k.at + k.dur; keys++; add_(k.at, ...(n === 'disc' ? lines(n, k.dur, v, end) : [mergeLine(uuidOf(n), k.dur, v, end, false, m ? `,item:{components:{"minecraft:item_model":"${m}"}}` : '')]));
    // the lightning on the sword while it shoots up; from p3_ready on the module says how much there is of it
    if (n === 'blade' && end > DRAW[0]) { keys++; add_(k.at, mergeLine(uuidOf('v_b'), k.dur, {...v, s: v.s.map(x => x / SCALE.blade * VOLT3_SCALE.v_b)}, end, false, lit ? '' : `,item:{components:{"minecraft:item_model":"${voltItem3('v_b', 'high')}"}}`)); lit = true; }
  }
  add_(slip, `data merge entity ${uuidOf('shadow')} {start_interpolation:0,interpolation_duration:${bare - slip},shadow_radius:.9f}`);
  const ticks = [...by.keys()].sort((a, b) => a - b), count = t => by.get(t).length, most = Math.max(...ticks.map(count)); for (const t of ticks) fn(`${D_OUT}k/${t}`, by.get(t)); total += keys;
  fn(`${D_OUT}run`, [`# ${name}: ${L} ticks, then the last pose stays. On the tick ${strip} the caller runs rig3/strip before rig2/tick, behind the last one rig2/shed. @s = the body.`, `execute if ${T} matches ${L + 1}.. run return run scoreboard players set @s ${OBJ}T ${L + 1}`, ...ticksTree(ticks, {score: `@s ${OBJ}T`, ns: NS, dir: D_OUT, fn})]);
  fn(`play/${name}`, [`# ${name} (${L} ticks) from its tick 0: the next rig2/tick, normally later in the same game tick, shows it. The armour hangs as low as after the fourth drum. @s = the body.`, `scoreboard players set @s ${OBJ}C ${OUT_ID}`, `scoreboard players set @s ${OBJ}T -1`, `execute unless ${y('y', `matches ${CARRY - 1}`)} run scoreboard players remove @s ${OBJ}Qw 36000`, setY('y', CARRY - 1), setY('gy', CARRY - 1)]);
  fn(`${D_OUT}bits`, ['# The pieces that only this clip has: at the height of the body', ...BITS.map(tpHere)]);
  fn(`${D_OUT}high`, ['# Her body and what phase 3 has set up stand at the height of the body, the armour round them hangs as low as before', ...[...API.body, ...Object.keys(NEXT.back), ...Object.keys(NEXT.volt)].map(tpHere), `execute positioned ~ ~-${DOWN} ~ run function ${NS}/${D_OUT}armor`]);
  fn(`${D_OUT}armor`, ARMOR.filter(n => !LOW.includes(n) && !until[n]).map(tpHere));
  const SINK = +execFileSync('python3', ['-c', 'import sys; sys.path.insert(0, sys.argv[1]); import api3; print(api3.OUT_SINK)', path.join(here, 'mboss_raiden')], {encoding: 'utf8', env: {...process.env, PYTHONDONTWRITEBYTECODE: '1'}});
  fn('shed', [`# Behind the last tick of ${name}: this rig lets go. Every piece that is left gets one last move into the water, ${SINK} ticks long, and is gone behind it. Then rig3/play/p3_f3 (scene f) and rig3/tick in the same game tick. @s = the body.`, ...LEAVES.filter(n => !until[n]).map(n => mergeLine(uuidOf(n), SINK, higher(n, toDisplay(n, shed(n, raw[L]))), SINK)), `schedule function ${NS}/shed_off ${SINK}t replace`]);
  fn('shed_off', ['# The pieces of the armour have sunk', `kill @e[type=minecraft:item_display,tag=${SHED}]`]);
  wayOut = {clip: name, id: OUT_ID, len: L, events: ev, f0: c.f0, keys, avg: +(ticks.reduce((a, t) => a + count(t), 0) / (L + 1)).toFixed(1), max: most, joint: +r.joint.toFixed(3), error: +r.worst.d.toFixed(3), parts: Object.fromEntries(BITS.map(n => [n, {uuid: uuidOf(n), item: model(n), scale: SCALE[n], from: from[n], ...(until[n] ? {until: until[n]} : {})}]))};
  tracks[name] = r.track; const point = (n, p) => F.map(f => place(f[n], SCALE[n], p).map(x => +x.toFixed(4))), BROKEN = Math.min(...shape('g_blade').map(p => p[1]));
  // where the shaft gives way, and the blade by itself from then on
  tracks[name].grip = point('glaive', [0, BROKEN, 0]); for (const [k, p] of [['tip', [0, TIP, 0]], ['base', [0, BROKEN, 0]], ['blade', [0, (TIP + BASE) / 2, 0]]]) { const l = point('g_blade', p); for (let t = ev.snap; t <= L; t++) tracks[name][k][t] = l[t]; }
  console.log(`${name.padEnd(12)} ${String(L).padStart(3)} ticks  ${String(keys).padStart(4)} keys  commands ${wayOut.avg.toFixed(1).padStart(4)} a tick, at most ${String(most).padStart(2)} (tick ${ticks.find(t => count(t) === most)})  first key ${c.f0}  joint ${r.joint.toFixed(3)}  chord ${r.chord.toFixed(2)}  farthest from the clip ${r.worst.d.toFixed(3)} (${r.worst.n}, tick ${r.worst.t})`);
}

// ---- the calls of the contract ---------------------------------------------------------------------------------------------------------------------------------------------------------------
const sunk = `execute if ${y('y', 'matches 1..')} run return run function ${NS}/follow/sunk`;
const follow = createRigFollow({ns: NS, obj: OBJ, uuidOf, lists: {all: PARTS}, fixed: ['shadow'], staticSkip: true, comment: '# The parts follow the place and the yaw of the body (run as the body and rotated as it, at its feet, pitch 0).', fn: (n, l) => fn(n, n === 'follow' ? [...l.slice(0, -1), sunk, l.at(-1)] : l)});
const Q = `${OBJ}Q`, objectives = [`${OBJ}C`, `${OBJ}T`, `${OBJ}O`, `${OBJ}S`, G, ...follow.objectives, Y], everyone = [...PARTS, 'shadow'];
if (!ONLY) {
  const tp = n => `tp ${uuidOf(n)} ~ ~ ~ ~ ~`, ids = clips.map(c => c.id);
  // the clip that runs -> its runner, in groups of six
  { const g = []; for (let i = 0; i < clips.length; i += 6) { const p = clips.slice(i, i + 6), f = `d/${p[0].id}_${p.at(-1).id}`; fn(f, p.map(c => `execute if score @s ${OBJ}C matches ${c.id} run return run function ${NS}/c/${c.name}/run`)); g.push(`execute if score @s ${OBJ}C matches ${p[0].id}..${p.at(-1).id} run return run function ${NS}/${f}`); } fn('run', ['# The clip that runs -> its runner. @s = the body.', ...g, `execute if score @s ${OBJ}C matches ${OUT_ID} run return run function ${NS}/${D_OUT}run`]); }
  // ---- places
  follow.write();
  const depths = [...Array(4 * STEP).keys()].map(i => i + 1).sort((a, b) => (a % STEP > 0) - (b % STEP > 0) || a - b);
  fn('follow/sunk', ['# The armour hangs lower than the body stands (#y); the shadow and the great hands stay on the ground', ...LOW.map(tp), `execute if score @s ${OBJ}C matches ${OUT_ID} run function ${NS}/${D_OUT}bits`, `execute if ${y('y', `matches ${CARRY}`)} run return run function ${NS}/${D_OUT}high`, ...depths.map(i => `execute if ${y('y', `matches ${i}`)} positioned ~ ~-${DROP[i]} ~ run return run function ${NS}/follow/high`)]);
  fn('follow/high', PARTS.filter(n => !LOW.includes(n)).map(tp));
  fn('follow_now', ['# The body was teleported inside a hook of this tick: the parts go there now. @s = the body.', ...follow.invalidate, `execute at @s rotated ~ 0 run function ${NS}/follow`]);
  fn('lead', [`# The slow motion of a perfect dodge (player/def/beat/st/lead_m): the parts of the rig that lives, to the place and the yaw this is called with.`, `execute unless entity ${HALO} run return run function ${FIRST}/follow/all`, sunk, `function ${NS}/follow/all`]);
  for (let k = 0; k <= 4; k++) fn(`sink/${k}`, [`# The armour goes to ${DROP[k * STEP]} below its own height, ${STEP} ticks for a step.`, setY('gy', k * STEP)]);
  fn('sink/step', ['# One tick on the way there; the parts are teleported in this tick although the body may stand still. @s = the body, before rig2/follow.', '# (a whole turn more in the yaw of the last follow: another number, the same way. So the place before stays known, which the slow motion reads)', `execute if ${y('y', `> #gy ${Y}`)} run scoreboard players remove #y ${Y} 1`, `execute if ${y('y', `< #gy ${Y}`)} run scoreboard players add #y ${Y} 1`, `scoreboard players remove @s ${Q}w 36000`]);
  // ---- setting up, taking away
  fn('init', [`# The scoreboards of the rig (may run at every load): those of phase 1's, which it shares, and ${Y}, all of it fake players:`, '# #y #gy the armour hangs so many sixths of a step lower, and shall; #n drums torn on the ring, #d state of the drum on top (5 = rim); #b 1 = the ring goes on to the next drum, 5 = there is none; #ng = #n when it has arrived; #t the disc: thirds of a turn to add',
    `function ${FIRST}/init`, `scoreboard objectives add ${Y} dummy`]);
  const fresh = [`scoreboard players set @s ${OBJ}O 0`, ...['y', 'gy', 'n', 'ng', 'd', 'b', 't'].map(h => setY(h, 0))];
  const summon = (n, pose) => summonPart({uuid: intsOf(uuidOf(n)), tags: tags(n), item: item(n, AT_REST[n]), brightness: 13, pose, viewRange: 2, cull: CULL}), A = clip('p2_armor').F;
  fn('armor', ['# From the rig of phase 1 to this one: the spear and its lightning go, the parts of her body put on their other models, the armour is set up at scale 0 where its pieces will appear. Then play/p2_armor and tick in the same game tick. @s = the body, at its feet.', `function ${NS}/init`, ...fresh, `kill ${uuid(ONE.parts.indexOf('spear'))}`, `kill ${uuid(ONE.parts.indexOf('volt'))}`,
    ...API.body.map(n => wearLine(n)), ...[...ARMOR, ...VOLTS].map(n => summon(n, gone(A.find(f => shown(f[n]))[n])))]);
  fn('spawn', [`# Sets the ${PARTS.length} parts (UUID ${uuid(0).slice(0, -2)}NN) and the shadow up at the feet of the body, all drums whole, nothing sunk, and begins p2_idle. Whatever rig stood there goes. @s = the body, at its feet.`, `function ${NS}/init`, ...fresh, `scoreboard players set @s ${OBJ}S 0`, `function ${NS}/set`, `function ${NS}/play/p2_idle`]);
  fn('set', ['# The parts, in the quiet stance', `function ${NS}/kill`, ...PARTS.map(n => summon(n, REST[n])), summonShadow({uuid: intsOf(uuidOf('shadow')), tags: ['rlk_room', 'rlk_mb_aux', `${ONE.tag}part`, `${ONE.tag}shadow`], item: 'rlk:mboss/scarlet/empty', radius: SHADOW.to, strength: .7, viewRange: 2, cull: CULL}), `function ${NS}/follow_now`]);
  fn('heal', ['# The parts are gone (something has killed them): they come back in the pose of the clip, which goes on where it is, with the drums as they were. @s = the body, at its feet.', `function ${NS}/set`, `scoreboard players set @s ${OBJ}O 0`, setY('t', 0), `function ${NS}/model/shown`, `execute if ${y('b', 'matches 1')} run ${wearLine('drum', 'rim')}`, `execute if score @s ${OBJ}S matches 1 run function ${NS}/hide`, `execute unless score @s ${OBJ}C matches ${ids[0]}..${ids.at(-1)} run return run function ${NS}/play/p2_idle`,
    `execute if ${T} matches ..-1 run return 0`, ...clips.map(c => `execute if score @s ${OBJ}C matches ${c.id} run return run function ${NS}/c/${c.name}/heal`)]);
  fn('tick', ['# One tick of the rig, after the pattern: missing parts come back, the parts follow the body, the clip goes on by one tick. @s = the body, at its feet.', `execute unless entity ${HALO} run function ${NS}/heal`, `execute unless ${y('y', `= #gy ${Y}`)} run function ${NS}/sink/step`, `execute rotated as @s rotated ~ 0 run function ${NS}/follow`,
    `execute if score @s ${OBJ}O matches 1.. run function ${NS}/outline_tick`, `scoreboard players add @s ${OBJ}T 1`, `function ${NS}/run`]);
  fn('kill', ['# Takes the parts and the shadow away (of either rig)', `kill @e[type=minecraft:item_display,tag=${ONE.tag}part]`]);
  fn('uninstall', ['# The parts, the scoreboards of both rigs and the storage of this one', `schedule clear ${NS}/shed_off`, `function ${FIRST}/uninstall`, `scoreboard objectives remove ${Y}`, `data remove storage ${STORE} o`]);
  fn('hide', ['# Not drawn any more; the clip runs on. @s = the body, before rig2/tick of the same game tick.', `scoreboard players set @s ${OBJ}S 1`, ...everyone.map(n => `data merge entity ${uuidOf(n)} {view_range:0f}`)]);
  fn('unhide', ['# Drawn again. In a clip that vanishes: on its tick a1, a2, ...; for a clip that began while she was hidden: from its tick 3 on. @s = the body, before rig2/tick of the same game tick.', `scoreboard players set @s ${OBJ}S 0`, ...everyone.map(n => `data merge entity ${uuidOf(n)} {view_range:2f}`)]);
  // ---- the disc: which of its three equal poses is the nearest to the one it has (its left rotation is the armour's lean and its own turn a about z: z / w = tan(a / 2))
  fn('disc', ['# Tick 0 of a clip: #t = the thirds of a turn to add to the disc of the clip, so that it goes on the short way from where it stands', setY('t', 0), `execute store result score #a ${G} run data get entity ${uuidOf('disc')} transformation.left_rotation[2] 1000`, `execute if score #a ${G} matches -500..500 run return 0`,
    `execute store result score #b ${G} run data get entity ${uuidOf('disc')} transformation.left_rotation[3] 1000`, `scoreboard players operation #a ${G} *= #b ${G}`, `execute if score #a ${G} matches 0.. run return run scoreboard players set #t ${Y} 1`, setY('t', 2)]);
  // ---- models. With a new item the client goes on from the pose it draws and counts the whole move anew: in the middle of a stroke the part would stay behind. So it is told how many ticks of the move are left
  for (const n of TOLD) fn(`on/${n}`, [`# ${n} has got another model: its move has as many ticks as are left of it (none left: 0 and less, it stands where it should). @s = the body, before rig2/tick.`, `execute store result score #v ${G} run data get entity ${uuidOf(n)} PortalCooldown`, `scoreboard players operation #v ${G} -= @s ${OBJ}T`, `execute store result entity ${uuidOf(n)} interpolation_duration int 1 run scoreboard players remove #v ${G} 1`]);
  const wear = (n, s) => [`execute store success score #v ${G} run ${RIDES[n] ? `data modify entity ${uuidOf(n)} item.components."minecraft:item_model" set value "${voltItem(n, s)}"` : wearLine(n, s)}`, `execute if score #v ${G} matches 1 run function ${NS}/on/${n}`];
  API.models.drum.forEach((s, i) => fn(`model/drum/${s}`, [`# The drum on top: ${s}. While the ring turns${s === 'rim' ? ' it is one already' : ', this is noted and seen when the next drum has arrived'}. @s = the body, before rig2/tick of the same game tick.`, `execute if ${y('b', 'matches 1..')} run return ${s === 'rim' ? 0 : `run ${setY('d', i)}`}`, setY('d', i), ...wear('drum', s)]));
  API.models.drums.forEach((s, k) => { fn(`model/drums/${s}`, [`# The drums round the ring: ${k} torn. @s = the body, before rig2/tick of the same game tick.`, `execute if ${y('b', 'matches 1..')} run return run ${setY('ng', k)}`, setY('n', k), ...wear('drums', s)]); });
  fn('model/shown', ['# Both parts of the ring show what #n and #d say', ...API.models.drums.map((s, k) => `execute if ${y('n', `matches ${k}`)} run ${wearLine('drums', s)}`), ...API.models.drum.map((s, i) => `execute if ${y('d', `matches ${i}`)} run ${wearLine('drum', s)}`)]);
  fn('burst/pop', ['# Tick 0 of p2_burst: the drum on top is an empty rim. #b = 1: the next one comes, whole if nobody says anything else; 5: that was the fifth', setY('d', 5), `function ${NS}/model/shown`, `scoreboard players operation #ng ${Y} = #n ${Y}`, setY('b', 5), `execute if ${y('n', 'matches 4..')} run return 0`, setY('b', 1), `scoreboard players add #ng ${Y} 1`, setY('d', 0)]);
  fn('burst/click', ['# The ring has arrived, or another clip begins before it has: the models of the next drum', `execute if ${y('b', 'matches 5')} run return run ${setY('b', 0)}`, setY('b', 0), `scoreboard players operation #n ${Y} = #ng ${Y}`, `function ${NS}/model/shown`]);
  for (const v of VOLTS) for (const l of LEVELS) fn(`volt/${v}/${l}`, [`# The lightning on ${RIDES[v]}: ${l}. @s = the body, before rig2/tick of the same game tick.`, ...wear(v, l)]);
  // ---- outlines. Every one carries another shadow strength (nobody sees it), so that the client does not play the last move once more (build_raiden_rig.mjs)
  const lit = {outline: HANDS, outline_g: ['glaive', 'g_hand']};
  for (const [f, names] of Object.entries(lit)) {
    fn(f, [`# {c, t}: ${f === 'outline' ? 'the two great hands' : 'the glaive and its fist'} in an outline of the colour c (r x 65536 + g x 256 + b) for t ticks. @s = the body. (macro)`, `$scoreboard players set @s ${OBJ}O $(t)`, `$data modify storage ${STORE} o set value {c:$(c),s:1}`, `scoreboard players add #n ${OBJ}O 1`, `execute if score #n ${OBJ}O matches 10.. run scoreboard players set #n ${OBJ}O 1`, `execute store result storage ${STORE} o.s int 1 run scoreboard players get #n ${OBJ}O`, `function ${NS}/${f}_on with storage ${STORE} o`]);
    fn(`${f}_on`, ['# {c, s} (macro)', ...names.map(n => `$data merge entity ${uuidOf(n)} {Glowing:1b,glow_color_override:$(c),shadow_strength:0.$(s)f}`)]);
  }
  fn('outline_tick', ['# Counts the outline down', `scoreboard players remove @s ${OBJ}O 1`, `execute if score @s ${OBJ}O matches ..0 run function ${NS}/outline_off`]);
  fn('outline_off', Object.values(lit).flat().map(n => `data merge entity ${uuidOf(n)} {Glowing:0b,shadow_strength:1f}`));
}

// ---- out ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
if (notes.length) console.log('notes (nothing stops):\n  ' + notes.join('\n  '));
if (faults.length) { console.log(`${faults.length} faults of the clips:\n  ${faults.join('\n  ')}`); if (!SOFT) { console.log('Nothing was written (--soft writes all the same).'); process.exit(1); } }
let [wrote, removed] = out(n => !ONLY || ONLY.some(c => n.startsWith(`c/${c}/`)));
const sorted = o => Object.fromEntries([...clips.map(c => c.name), OUT.clip].filter(n => o[n]).map(n => [n, o[n]])), oldM = ONLY && readJson(MANIFEST), oldT = ONLY && readJson(TRACK);
if (!ONLY || (oldM && oldT)) {
  const M = {schema: 1, id: ONE.id, ns: NS, obj: OBJ, storage: STORE, objectives, parts: PARTS.map(n => ({name: n, uuid: uuidOf(n), tag: ONE.tag + n, item: item(n, AT_REST[n]), scale: SCALE[n], ...(RIDES[n] ? {rides: RIDES[n]} : {}), ...(API.models[n] ? {states: API.models[n]} : {})})), shadow: {uuid: uuidOf('shadow'), tag: `${ONE.tag}shadow`}, sink: DROP.filter((_, i) => i % STEP === 0),
    calls: [...new Set([...files.keys()].filter(f => !/^(c|d|k|on|burst|follow)\/|_on$|_off$|_tick$|^(run|set|heal|disc|follow)$|^sink\/step$|^model\/shown$/.test(f)))].sort(), clips: sorted({...(oldM ? oldM.clips : {}), ...info}), out: wayOut || oldM.out}; if (oldM) M.calls = oldM.calls;
  wrote += put(TRACK, trackText(sorted({...(oldT ? oldT.clips : {}), ...tracks}))); wrote += put(MANIFEST, JSON.stringify(M, null, 1) + '\n');
}
console.log(`${files.size} functions, ${total} keys over ${clips.reduce((s, c) => s + (ONLY && !ONLY.includes(c.name) ? 0 : c.len), 0)} ticks; files changed ${wrote}, removed ${removed}`);
