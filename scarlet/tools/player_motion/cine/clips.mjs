// The cutscene actor's 5 clips (lane H3; tools/dev/plan/combat/hr_design.md §3 shot tables, §4.2, §4.3), as channel tracks for
// tools/player_motion/cine/lib.mjs. The player plays Eve's part of the reference video (video_notes.md §2.3-§2.6): walking in
// and standing in CS0; the blade lock, the shove, the hit and the knee in CS1; the deflect, the grab, the hilt strike, the two
// cuts, the throw and the kick in the repel; the ground and aerial duel of the ending. The clips run on the sequence clock
// (`#sq hr` -> `#cavT cine`), so every tick below is a tick of §3's tables. Positions are ST(r, u, f): r to the actor's right, u up,
// f forward (toward her); the stage origin is the avatar's feet.
//
// Everything a sequence or her clip relies on is data here: LIMIT (api.ACTOR_LIMIT), CONTACT (§4.3, the actor's side of each
// row), and per clip len / grip / beats / handback / two (two-hand spans) / slides (spans where the soles may drag) / steps
// (footfall ticks, for the step sounds) / her (where the shot table puts her feet: the sheets' stand-in post, nothing else).
import fs from 'node:fs';
import {REST, SWORD, SK, HIP_Y, Tracks, solve, frames, points, shoulders, groundHip, A, rot} from './lib.mjs';
import {q as quat, mul as qmul} from '../../mboss_rig_math.mjs';

export const LIMIT = {fwd: 2.5, back: 1.5, side: 1.5, cs0_back: 6.0, air: 7.0};
// (round Y) the ending's approach E4 (E4T = tools/scarlet_cine.mjs E4, tools/mboss_scarlet/seq.py E4_*): the coil, the burst, the stop
export const E4T = {coil: 174, dash: 181, stop: 187};
const add = (a, b) => a.map((x, i) => x + b[i]);
const sub = (a, b) => a.map((x, i) => x - b[i]);
const mulv = (a, s) => a.map(x => x * s);
const norm = v => { const m = Math.hypot(...v); return v.map(x => x / m); };
const cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const mix = (a, b, u) => a.map((x, i) => x + (b[i] - x) * u);

// §4.3, the actor's side: `blade` = the blade's centre line (root..tip) through the point, `tip` = the blade's point there,
// `hilt` = the hilt (pommel..guard) there, hand_l / foot_r = that grip point / sole there, `under` = the named point under it
// (within r sideways, below[0]..below[1] lower: her forearm lies on the shoulder).
// (round W, lane WC: w_brief §4.5 / §4.6) the locks a swordfighter's distance apart; the exchange on the ground (KA1-KA4)
export const K = {
  K1: [0, 1.45, .95], KR: [0, 1.55, .65], KW: [.15, 1.95, .85], KH: [0, 2.20, 1.10], KS: [.20, 1.50, 1.60], KK: [0, .35, 2.7],
  KG: [0, 2.05, 2.95], KE2: [0, 1.5, 2.2], KE5: [0, 1.5, 3.45], KA1: [0, 1.45, 3.5], KA2: [0, 1.85, 3.05], KA3: [0, 1.25, 3.55], KA4: [0, 1.5, 3.45],
};
export const CONTACT = {
  K1: {clip: 'cs1', ticks: [10, 30], p: K.K1, what: 'blade', tol: .08},
  KR: {clip: 'repel', ticks: [0, 26], p: K.KR, what: 'blade', tol: .08},
  KW: {clip: 'repel', ticks: [36, 48], p: K.KW, what: 'hand_l', tol: .12},
  KH: {clip: 'repel', ticks: [49, 49], p: K.KH, what: 'hilt', tol: .12},
  KS: {clip: 'repel', ticks: [70, 78], p: K.KS, what: 'under', point: 'shoulder_r', r: .25, below: [.08, .40], tol: .001},
  KK: {clip: 'repel', ticks: [129, 129], p: K.KK, what: 'foot_r', tol: .12},
  KG: {clip: 'ending', ticks: [52, 52], p: K.KG, what: 'tip', tol: .08},
  KE2: {clip: 'ending', ticks: [56, 80], p: K.KE2, what: 'blade', tol: .08},
  KE5: {clip: 'ending', ticks: [190, 204], p: K.KE5, what: 'blade', tol: .08},
  KA1: {clip: 'ending', ticks: [228, 228], p: K.KA1, what: 'blade', tol: .08},
  KA2: {clip: 'ending', ticks: [262, 262], p: K.KA2, what: 'blade', tol: .08},
  KA3: {clip: 'ending', ticks: [286, 286], p: K.KA3, what: 'blade', tol: .08},
  KA4: {clip: 'ending', ticks: [298, 304], p: K.KA4, what: 'blade', tol: .08},
};

// (HF-B, HB-01) the mutual rows (both figures' points; the same table as tools/scarlet_cine.mjs MUTUAL and test_contact.py): her
// point or segment from lane H2c's tools/dev/sim/hr/cine/her_tracks.json against the actor's point; `over`: her pelvis no more
// than `up` b over the actor's right shoulder and within `r` b of it on the floor plane at her highest tick of t0..t1
export const MUTUAL = [
  {id: 'KW.grip', clip: 'repel', t0: 36, t1: 48, her: 'hand_l', actor: 'hand_l', tol: .2},
  {id: 'KH.hilt', clip: 'repel', t0: 49, t1: 49, her: 'hat_crown', actor: ['pommel', 'hilt'], tol: .2},
  {id: 'KS.hook', clip: 'repel', t0: 70, t1: 78, her: ['elbow_l', 'hand_l'], actor: 'shoulder_r', tol: .3},
  {id: 'KT.grip_l', clip: 'repel', t0: 86, t1: 91, her: ['elbow_l', 'hand_l'], actor: 'hand_l', tol: .15},
  {id: 'KT.grip_r', clip: 'repel', t0: 78, t1: 96, her: ['elbow_l', 'hand_l'], actor: 'hand_r', tol: .15},
  {id: 'KT.over', clip: 'repel', t0: 84, t1: 92, over: true, up: .6, r: .5},
  {id: 'KK.kick', clip: 'repel', t0: 129, t1: 129, her: 'pelvis', actor: 'foot_r', tol: .5},
];
// her points per tick in the stage frame (the rig builder writes them; RLK_CINE_HER_TRACKS: an authoring copy, e.g. the her_tracks.json
// of a `build_scarlet_rig.mjs --only` build)
export const HER_TRACKS = process.env.RLK_CINE_HER_TRACKS || new URL('../../dev/sim/hr/cine/her_tracks.json', import.meta.url).pathname;
let HER = null;
export const herTrack = clip => { HER = HER || JSON.parse(fs.readFileSync(HER_TRACKS, 'utf8')); return HER.clips[clip]; };

// ---- the vocabulary ---------------------------------------------------------------------------------------------------------
// arms by angles [x, y, z, elbow]: x + swings forward, z lifts outward (right arm -, left arm +)
const ARM = {
  lowR: [8, 0, -7, 14], lowL: [3, 0, 7, 9],          // hanging; the right hand carries the sword low
  balL: [-18, 0, 22, 38],                              // the free left arm of a stance: a little back and out, bent
  outL: [10, 0, 55, 30], backL: [-45, 0, 30, 25], guardL: [35, 10, 15, 80],
};
const SW_LOW = [-130, 0, 0];                           // in the low right hand: the point forward and down
// the avatar's idle: what every clip hands back in (standing, facing her, the arms down, the sword low)
export const IDLE_CHANNELS = {...REST, aR: ARM.lowR, aL: ARM.lowL, sw: SW_LOW};

const feet = (root, R, L) => ({fR: [root[0] + R[0], 0, root[2] + R[1]], fL: [root[0] + L[0], 0, root[2] + L[1]]});
const STAND = {R: [.125, 0], L: [-.125, 0]};
// the fighting stance: the right (sword) foot leads, the feet apart; flatHip() puts the pelvis where both shins stand upright
const READY = {R: [.2, .26], L: [-.2, -.24]};
// a sword held in space: the grip point, the blade's direction, the side its edge faces (the broad face's normal follows)
const blade = (hilt, dir, edge = [0, 0, 1]) => { const d = norm(dir); return {hR: hilt, wR: 1, bd: d, bn: norm(cross(d, edge)), ws: 1}; };
// the blade-lock convention of §3.0, the actor's half of the X: round W (w_brief §4.5, "it's a sword fight but it feels like they are
// talking with their bodies"): the hilt 0.36 below K, 0.26 to its right and 0.55 before it - the blades meet at the middle of the
// actor's blade, the hands held before the chest, the body upright (it was 0.25 before K: the actor leant in, chest to chest)
const LOCK_OFF = [.26, -.36, -.55];
const ELBOWS_OUT = {pL: [-1, -.4, .35], pR: [1, -.45, .1]};       // two hands on the hilt: the elbows point out and forward, clear of the chest
const lock = Kp => { const hilt = add(Kp, LOCK_OFF); return {...blade(hilt, sub(Kp, hilt), [0, 0, 1]), ...ELBOWS_OUT}; };
// a blade whose centre line passes K: the hilt `along` b from K back along dir
const thru = (Kp, dir, along = .65, edge = [0, 0, 1]) => { const d = norm(dir); return blade(sub(Kp, mulv(d, along)), d, edge); };
const pommelOf = c => add(c.hR, mulv(norm(c.bd), SWORD.left));

// The pelvis offset (hip) that keeps both shins upright over planted feet at the given drop: with no ankle the sole only lies
// flat under an upright shin. Solves the two knee circles in the plan view; falls back to the midpoint when they do not meet.
function flatHip(c, drop) {
  const yaw = c.rot[1] * Math.PI / 180, R = Math.sqrt(Math.max(0, .375 ** 2 - (.375 - drop) ** 2));
  // hip joints in the plan (r, f) relative to the pelvis centre, the figure turned by yaw (+ = to its right)
  const jr = [.125 * Math.cos(yaw), -.125 * Math.sin(yaw)], jl = [-jr[0], -jr[1]];
  const a = [c.fR[0] - jr[0], c.fR[2] - jr[1]], b = [c.fL[0] - jl[0], c.fL[2] - jl[1]];     // pelvis centre must be R from both
  const d = Math.hypot(b[0] - a[0], b[1] - a[1]), m = [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2];
  let P = m;
  if (d > 1e-6 && d <= 2 * R) { const h = Math.sqrt(R * R - d * d / 4), n = [-(b[1] - a[1]) / d, (b[0] - a[0]) / d]; const s = n[1] <= 0 ? 1 : -1; P = [m[0] + s * n[0] * h, m[1] + s * n[1] * h]; }
  // into the yaw frame, relative to the root
  const w = [P[0] - c.root[0], P[1] - c.root[2]];
  return [w[0] * Math.cos(yaw) - w[1] * Math.sin(yaw), -drop, w[0] * Math.sin(yaw) + w[1] * Math.cos(yaw)];
}
// Fit the body to a grip: move the pelvis (r, f) and turn / lean the torso until the right hand reaches the hilt and, with two
// hands, the left reaches its place under it. A fixed pattern search (deterministic), kept near the pose it starts from.
function fit(c, {two = c.two > .5, reach = .55, vars = ['hr', 'hf', 'ty', 'tp', 'tr'], left = null} = {}) {
  const tR = c.hR, tL = two ? pommelOf(c) : left;
  const get = x => ({...c, hip: [c.hip[0] + x.hr, c.hip[1], c.hip[2] + x.hf], tor: [c.tor[0] + x.tp, c.tor[1] + x.ty, c.tor[2] + x.tr]});
  const cost = x => {
    const s = shoulders(get(x)), e = (S, T) => { const d = Math.hypot(...sub(S, T)); return Math.max(0, d - reach) ** 2 + Math.max(0, .26 - d) ** 2; };
    return 60 * (e(s.R, tR) + (tL ? e(s.L, tL) : 0)) + .15 * (x.hr ** 2 + x.hf ** 2) + 2e-5 * (x.ty ** 2 + x.tp ** 2 + 2 * x.tr ** 2);
  };
  let x = {hr: 0, hf: 0, ty: 0, tp: 0, tr: 0}, best = cost(x);
  for (let step = 1; step > .01; step /= 2) {
    for (let pass = 0; pass < 4; pass++) for (const v of vars) for (const s of [1, -1]) {
      const y = {...x, [v]: x[v] + s * step * (v[0] === 'h' ? .12 : 14)}, cy = cost(y);
      if (cy < best - 1e-12) { x = y; best = cy; }
    }
  }
  return get(x);
}
// (HF-B) the throw's fit: as fit(), with both hands on their holds, and the head (the 0.5-b box above the neck) kept `clear` b
// from the segment `seg` (her pelvis -> her head: she lies over the back) and the right shoulder under her pelvis on the floor plane
function headAt(c) {
  const Qroot = quat(c.rot), Qyaw = quat([0, c.rot[1], 0]), Qbody = qmul(Qroot, quat(c.tor)), Qhead = qmul(Qbody, quat(c.head));
  const hipW = add(add(A(c.root), [0, HIP_Y, 0]), rot(Qyaw, A(c.hip)));
  return A(add(add(hipW, rot(Qbody, [0, SK.neck, 0])), rot(Qhead, [0, .25, 0])));
}
const segPt = (P, a, b) => { const ab = sub(b, a), L = Math.max(1e-9, dot(ab, ab)), u = Math.max(0, Math.min(1, dot(sub(P, a), ab) / L)); return Math.hypot(...sub(P, add(a, mulv(ab, u)))); };
function throwFit(c, left, seg, pelvis, {reach = .55, clear = .44, vars = ['hr', 'hf', 'ty', 'tr'], prev = null} = {}) {
  const get = x => ({...c, hip: [c.hip[0] + x.hr, c.hip[1], c.hip[2] + x.hf], tor: [c.tor[0] + x.tp, c.tor[1] + x.ty, c.tor[2] + x.tr]});
  // `prev`: the last tick's answer: the search starts there and pays for leaving it (the body moves smoothly tick to tick)
  const cost = x => {
    const g = get(x), s = shoulders(g), e = (S, T) => { const d = Math.hypot(...sub(S, T)); return Math.max(0, d - reach) ** 2 + Math.max(0, .26 - d) ** 2; };
    const H = headAt(g), hd = segPt(H, seg[0], seg[1]), sh = Math.hypot(s.R[0] - pelvis[0], s.R[2] - pelvis[2]);
    const side = 20 * Math.max(0, H[0] - (pelvis[0] - .35)) ** 2;     // the head ducks to the left of her (stage -r of her body)
    // (round X: no interpenetration in the contact rows, test_contact `gap` >= 0.25 b: the torso's axis - the pelvis and 0.4 b up
    // the torso from it - stays 0.3 b off hers; the fit had slid the hips 0.35 b back into her pelvis at 79-80 to reach the holds)
    const Qb = qmul(quat(g.rot), quat(g.tor)), Wa = add(add(A(g.root), [0, HIP_Y, 0]), rot(quat([0, g.rot[1], 0]), A(g.hip)));
    const Ca = add(Wa, rot(Qb, [0, .4, 0]));
    const wd = Math.min(...[0, .25, .5, .75, 1].map(u => segPt(A(mix(Wa, Ca, u)), seg[0], seg[1])));
    const body = 600 * Math.max(0, .3 - wd) ** 2;
    const jump = prev ? 30 * ((x.hr - prev.hr) ** 2 + (x.hf - prev.hf) ** 2) + 4e-4 * ((x.ty - prev.ty) ** 2 + (x.tr - prev.tr) ** 2) : 0;
    return 60 * (e(s.R, c.hR) + (left ? e(s.L, left) : 0)) + 100 * Math.max(0, clear - hd) ** 2 + 4 * Math.max(0, sh - .3) ** 2 + 3 * (x.hr ** 2 + x.hf ** 2)
      + 6e-5 * (x.ty ** 2 + 2 * x.tr ** 2) + jump + side + body;
  };
  let x = prev ? {...prev} : {hr: 0, hf: 0, ty: 0, tp: 0, tr: 0}, best = cost(x);
  for (let step = 1; step > .01; step /= 2) {
    for (let pass = 0; pass < 4; pass++) for (const v of vars) for (const sg of [1, -1]) {
      const y = {...x, [v]: x[v] + sg * step * (v[0] === 'h' ? .12 : 14)}, cy = cost(y);
      if (cy < best - 1e-12) { x = y; best = cy; }
    }
  }
  return {...get(x), _x: x};
}
// a step: the sole lifts and lands (a parabola `lift` high) between t0 and t1
const step = (tr, side, t0, t1, to, lift = .12) => tr.mv(t0, t1, {['f' + side]: [to[0], 0, to[1]]}, 'io', {['f' + side]: [0, lift, 0]});
// set a full pose at a tick: every channel of the pose is keyed (the others keep running)
const pose = (tr, t, p, ease = 'io') => tr.at(t, p, ease);
const move = (tr, t0, t1, p, ease = 'io') => tr.mv(t0, t1, p, ease);

// ---- stances at a root -----------------------------------------------------------------------------------------------------------
// standing with the sword low (the idle's channels at a root)
const standAt = root => ({root, ...feet(root, STAND.R, STAND.L), hip: [0, 0, 0], rot: [0, 0, 0], tor: [0, 0, 0], head: [0, 0, 0],
  aR: ARM.lowR, aL: ARM.lowL, wR: 0, wL: 0, ws: 0, sw: SW_LOW, two: 0, lfR: 0, lfL: 0, kR: REST.kR, kL: REST.kL});
// the ready stance: feet apart, the right foot leading, the knees soft, the body a quarter turned, the sword in a middle guard
function readyAt(root, {drop = .07, yaw = -12, hand = [.16, .98, .40], dir = [-.12, .42, .9]} = {}) {
  const c = {...REST, root, ...feet(root, READY.R, READY.L), rot: [0, yaw, 0], tor: [-6, 4, 0], head: [2, -yaw - 4, 0], aL: ARM.balL, wL: 0, two: 0,
    kR: [.25, 0, 1], kL: [-.45, 0, 1], lfR: 0, lfL: 0, ...blade(add(root, hand), dir, [0, -1, 0]), pR: [.7, -.6, -.5]};
  c.hip = flatHip(c, drop);
  return c;
}


const O = [0, 0, 0];
const EZ = {l: u => u, io: u => u * u * (3 - 2 * u), i: u => u * u, o: u => 1 - (1 - u) ** 2};
const dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
const slerpDir = (a, b, u) => { a = norm(a); b = norm(b); const th = Math.acos(Math.max(-1, Math.min(1, dot(a, b)))); if (th < 1e-4) return a; const s = Math.sin(th); return a.map((x, i) => (x * Math.sin((1 - u) * th) + b[i] * Math.sin(u * th)) / s); };
// A cut: the grip and the blade's direction swept between two held poses with a key on every tick (a sparse key would let the
// client cut the corner: a swing would read as a thrust). The broad face lies in the swing's plane, so the edge leads.
function sweep(tr, t0, t1, from, to, {ease = 'io', via = null, n = null, hvia = null} = {}) {
  const axis = n || norm(cross(norm(from.bd), norm(via || to.bd)));
  tr.hold(t0, 'hR', 'bd', 'bn');
  for (let t = t0 + 1; t <= t1; t++) {
    const u = EZ[ease]((t - t0) / (t1 - t0));
    const dir = via ? (u < .5 ? slerpDir(from.bd, via, u * 2) : slerpDir(via, to.bd, u * 2 - 1)) : slerpDir(from.bd, to.bd, u);
    const h = hvia ? (u < .5 ? mix(from.hR, hvia, u * 2) : mix(hvia, to.hR, u * 2 - 1)) : mix(from.hR, to.hR, u);
    tr.at(t, {hR: h, bd: dir, bn: axis}, 'l');
  }
}
// The switch from the sword carried by the arm's angles to the sword held in space: at tick t the held values are set to
// what is shown, then the arm's weight rises over n ticks, so nothing jumps. (12-22g: the sword's weight switches at t itself: while it
// rose with the arm's, the blade was carried half way round by the turning forearm and back, a kick of 7-12 degrees for one tick)
function toIK(tr, t, n = 2) {
  const p = solve(tr.sample(t), t).pose, f = frames(p), P = points(p);
  tr.hold(t - 1, 'hR', 'bd', 'bn');
  tr.at(t, {hR: P.hilt, bd: norm(sub(P.tip, P.hilt)), bn: A(rot(f.weapon.q, [0, 0, -1]))}, 'l');
  tr.hold(t - 1, 'ws');
  tr.at(t, {ws: 1}, 'l');
  tr.hold(t, 'wR');
  tr.at(t + n, {wR: 1}, 'l');
}
// the low carry as a held pose at a root (what the arm's angles of the idle show), for the moves that end in the idle
const LOW_HELD = root => ({hR: add(root, [.413, .829, .164]), bd: norm([.038, -.307, .951]), bn: norm([0, .951, .307])});
// back to the arm's angles of the idle over t0..t1 (the held pose first comes to the low carry)
function toIdleArms(tr, t0, t1, root) {
  tr.mv(t0, t1 - 3, LOW_HELD(root), 'io');
  tr.hold(t1 - 4, 'aR', 'sw');
  tr.hold(t1 - 3, 'wR', 'two', 'wL');
  tr.at(t1 - 3, {aR: ARM.lowR, sw: SW_LOW}, 'l');
  tr.at(t1, {wR: 0, two: 0, wL: 0}, 'l');
  tr.hold(t1 - 1, 'ws');                                    // (12-22g: held to the last tick, as in toIK)
  tr.at(t1, {ws: 0}, 'l');
}
// the grip carried with a moving root: a key on every tick at root(t) + the offset blended from relA to relB
function carry(tr, t0, t1, relA, relB, ease = 'io') {
  tr.hold(t0, 'hR');
  for (let t = t0 + 1; t <= t1; t++) tr.at(t, {hR: add(tr.val('root', t), mix(relA, relB, EZ[ease]((t - t0) / (t1 - t0))))}, 'l');
}
// the switch back to the arm's angles (a flip, a hang): the angles first, then the weights fall over n ticks
function toFK(tr, t, aR, sw, n = 2) { tr.hold(t - 1, 'aR', 'sw'); tr.at(t, {aR, sw}, 'l'); tr.hold(t, 'wR', 'ws'); tr.at(t + n, {wR: 0, ws: 0}, 'l'); }
const stance = (root, R, L, {drop = .06, yaw = 0} = {}) => { const c = {root, ...feet(root, R, L), rot: [0, yaw, 0]}; return {...c, hip: flatHip({...REST, ...c}, drop)}; };

// ============================================================================================================================
// cs0: 1440 t (§3.1). Stands at f -6.0 under the arrival blindness 0-20; walks in 20-100 (0.075 b/t; a 16-tick cycle: the 24
// of the design cannot plant a sole at this speed with these legs); stops, looks ahead 100-110; idle to 666; lifts the head
// toward her 670-690, the weight forward 690-700; idle to 1230; the head follows her leap 1236-1258, a guarded half step back
// 1250-1259 (f -0.3); raises the sword into a middle guard 1262-1284; steps forward to the mark 1390-1400; lowers into the
// idle 1430-1440.
const CS0_PLANTS = Array.from({length: 10}, (_, k) => 24 + 8 * k);
function cs0(tr) {
  const v = .075, f0 = -6, rootAt = t => [0, 0, f0 + v * (t - 20)];
  pose(tr, 0, {...standAt([0, 0, f0]), head: [-4, 0, 0], br: 1});
  tr.hold(20, 'root'); tr.at(100, {root: O}, 'l');
  step(tr, 'L', 20, 24, [-.11, rootAt(24)[2] + .3], .07);
  CS0_PLANTS.slice(1).forEach((T, i) => { const side = i % 2 === 0 ? 'R' : 'L'; step(tr, side, T - 8, T, [side === 'R' ? (T === 96 ? .125 : .11) : -.11, rootAt(T)[2] + .3], .11); });
  step(tr, 'L', 96, 102, [-.125, 0], .07);
  tr.hold(20, 'hip', 'tor', 'aL', 'aR', 'head');
  for (let t = 22; t <= 100; t += 2) {
    const w = Math.min(1, (t - 20) / 4, (104 - t) / 8), a = 2 * Math.PI * (t - 24) / 16;
    tr.at(t, {hip: [-.025 * Math.sin(a) * w, -(.0675 + .0175 * Math.cos(2 * a)) * w, 0], tor: [-3 * w, -5 * Math.cos(a) * w, 0],
      aL: [3 - 16 * Math.cos(a) * w, 0, 7, 9 + 8 * w], aR: [8 + 5 * Math.cos(a) * w, 0, -7, 14], head: [-4 + 3 * w, 5 * Math.cos(a) * w, 0]}, 'l');
  }
  tr.at(106, {hip: [0, 0, 0], tor: [0, 0, 0], aL: ARM.lowL, aR: ARM.lowR, head: [1, 0, 0]}, 'o');
  tr.at(110, {head: [-3, 0, 0]}, 'io');
  // 670-700 the guest looks up at her; the weight comes forward with a half step
  tr.mv(670, 690, {head: [4, 0, 0]}, 'io');
  step(tr, 'L', 690, 698, [-.125, .14], .05);
  tr.mv(690, 700, {hip: [0, -.012, .06], tor: [-3, 0, 0]}, 'io');
  // 1234-1258 the head follows her leap; 1250-1259 a guarded half step back
  tr.mv(1232, 1236, {wl: 1, look: [0, 1.7, 13.5]}, 'io');
  tr.at(1246, {look: [0, 6.0, 10.2]}, 'io'); tr.at(1258, {look: [0, 1.0, 6.5]}, 'io'); tr.at(1284, {look: [0, 1.6, 6.5]}, 'io');
  const R1 = [0, 0, -.3], g = readyAt(R1, {drop: .05, yaw: -10});
  tr.mv(1250, 1258, {root: R1}, 'io');
  step(tr, 'L', 1250, 1255, [g.fL[0], g.fL[2]], .06);
  step(tr, 'R', 1255, 1259, [g.fR[0], g.fR[2]], .04);
  tr.mv(1250, 1259, {hip: g.hip, rot: g.rot, tor: [-4, 4, 0], kR: g.kR, kL: g.kL}, 'io');
  // 1262-1284 the sword comes up into a middle guard
  toIK(tr, 1262, 2);
  tr.mv(1264, 1284, {hR: g.hR, bd: g.bd, bn: g.bn, pR: g.pR, aL: ARM.balL, tor: g.tor, br: .4}, 'io');
  // 1390-1400 steps forward to the mark, the guard held
  const g0 = readyAt(O, {drop: .05, yaw: -10});
  tr.mv(1390, 1400, {root: O, hR: g0.hR}, 'io');
  step(tr, 'R', 1390, 1395, [g0.fR[0], g0.fR[2]], .08);
  step(tr, 'L', 1395, 1400, [g0.fL[0], g0.fL[2]], .08);
  // 1430-1440 lowers into the avatar's idle
  step(tr, 'L', 1430, 1434, [-.125, 0], .06);
  step(tr, 'R', 1434, 1438, [.125, 0], .05);
  tr.mv(1430, 1439, {hip: [0, 0, 0], rot: [0, 0, 0], tor: [0, 0, 0], kR: REST.kR, kL: REST.kL, aL: ARM.lowL, wl: 0, head: [0, 0, 0], br: 0}, 'io');
  toIdleArms(tr, 1430, 1440, O);
}

// ============================================================================================================================
// cs1: 720 t (§3.2). ready 0-6; guard up 6-10; the cut on the blade at K1 at 10 (two hands, the knees and elbows give 10-14);
// lock 10-30, pushing 24-30; the shove 30-34; slides back 34-44 (f -1.2), the feet dragging; recovers, steps forward 60-82;
// into a crouch, rises 86-114, stands to 340; the flick that refuses the offer 344-384; at 641, off screen, stands with the feet apart and the
// sword low (the field shot), held to 702; two short steps into the idle, at 720.
function cs1(tr) {
  const rdy = readyAt(O);
  pose(tr, 0, rdy);
  const feetLock = feet(O, READY.R, READY.L);
  const lk = fit({...rdy, ...feetLock, ...lock(K.K1), two: 1, rot: [0, -6, 0], tor: [-10, 8, 0], hip: [.05, -.06, .06], head: [6, 4, 0], kL: [-.4, 0, 1]});
  tr.hold(6, ...Object.keys(lk));
  pose(tr, 10, lk, 'o');
  const give = fit({...lk, hip: [lk.hip[0], -.15, lk.hip[2] - .05], tor: [lk.tor[0] + 4, lk.tor[1], lk.tor[2]]}, {reach: .5});
  pose(tr, 14, give, 'o');
  pose(tr, 23, fit({...give, hip: [give.hip[0], -.13, give.hip[2] - .02]}, {reach: .5}), 'io');
  const push = fit({...lk, hip: [lk.hip[0] + .02, -.11, lk.hip[2] + .03], tor: [-22, 6, 0], head: [14, 2, 0]}, {reach: .56});
  pose(tr, 30, push, 'i');
  // 30-34 the shove: the blade swings up and through as she springs off
  const thr = fit({...push, ...blade([.24, 1.5, .72], [-.45, .8, .4], [0, 0, 1]), two: 1, tor: [-10, -4, 0], hip: [.02, -.09, .04], head: [4, 2, 0]});
  pose(tr, 34, thr, 'o');
  // 34-44 slides back, the feet dragging, low and braced; the left hand leaves the hilt
  const B = [0, 0, -1.2];
  const brace = {...readyAt(B, {drop: .16, yaw: -18, hand: [.42, .78, .30], dir: [.25, -.12, .95]}), tor: [-24, 6, 0], head: [16, 14, 0], aL: [20, 0, 35, 50]};
  pose(tr, 44, brace, 'o');
  pose(tr, 58, {...readyAt(B, {drop: .08, yaw: -14}), aL: ARM.balL}, 'io');
  // 60-82 three low steps forward to the mark, sinking into a crouch with the sword trailing out low on the left; still down at 84 (S4 opens
  // over the shoulder), up again 86-114: the legs push first, the back unrolls after them, the head comes up last, the sword drawn in
  tr.hold(60, ...Object.keys(REST));
  const low = {...readyAt(O, {drop: .20, yaw: -14, hand: [.20, .66, .34], dir: [-.72, -.24, .55]}), tor: [-27, 10, 0], head: [17, 10, 0], aL: [16, 0, 26, 62], pR: [.8, -.3, -.4]};
  tr.at(68, {root: [0, 0, -.62]}, 'l'); step(tr, 'L', 60, 68, [low.fL[0], low.fL[2] - .30]);
  tr.at(76, {root: [0, 0, -.06]}, 'l'); step(tr, 'R', 68, 76, [low.fR[0], low.fR[2]]);
  step(tr, 'L', 76, 82, [low.fL[0], low.fL[2]], .07);
  tr.mv(60, 82, {hR: low.hR, bd: low.bd, bn: low.bn, pR: low.pR, tor: low.tor, head: low.head, aL: low.aL, rot: low.rot, hip: low.hip}, 'io');
  tr.at(82, {root: O}, 'o');
  tr.hold(86, ...Object.keys(REST));
  tr.mv(86, 110, {hip: [0, 0, 0], rot: [0, 0, 0], kR: REST.kR, kL: REST.kL}, 'io');
  tr.at(94, {tor: [-24, 9, 0], head: [12, 8, 0]}, 'i'); tr.at(111, {tor: [1.5, -1, 0]}, 'io'); tr.at(120, {tor: [0, 0, 0]}, 'io');
  tr.at(108, {head: [1, 2, 0]}, 'io'); tr.at(118, {head: [0, 0, 0]}, 'io');
  tr.mv(88, 112, {aL: [6, 0, 10, 16]}, 'io'); tr.at(122, {aL: ARM.lowL}, 'io');
  step(tr, 'L', 96, 104, [-.125, 0], .05); step(tr, 'R', 105, 112, [.125, 0], .05);
  toIdleArms(tr, 88, 116, O);
  tr.at(122, {br: 1}, 'l');
  // 342-384 the offer refused: a breath in, the shoulder drops back (342-350, the blade drawn level across the body), one flick up past the
  // face (351-358, the point from her side over to the other), the arm runs on (361) and comes down easily, the chin up
  tr.mv(340, 349, {tor: [-3, 13, 0], head: [4, -12, 0]}, 'io');
  toIK(tr, 342, 2);
  const f0 = {hR: [.30, .99, .37], bd: norm([-.92, -.24, .30]), bn: norm([0, 1, 0])}, f1 = {hR: [.37, 1.10, .33], bd: norm([.62, .77, -.14])};
  tr.mv(344, 351, {...f0, pR: [.8, -.6, -.2]}, 'io');
  sweep(tr, 351, 358, f0, f1, {ease: 'io', via: norm([-.18, .98, .10]), n: norm([0, .1, 1]), hvia: [.33, 1.15, .45]});
  tr.mv(351, 358, {tor: [0, -13, 0], head: [2, 11, 0]}, 'io');
  tr.at(362, {hR: [.42, 1.0, .24], bd: norm([.74, .62, -.26]), tor: [-1, -16, 0], head: [3, 13, 0]}, 'o');
  toIdleArms(tr, 364, 384, O);
  tr.mv(364, 382, {tor: [0, 0, 0], head: [2, 0, 0]}, 'io'); tr.at(396, {head: [0, 0, 0]}, 'io');
  // 641 (off screen, behind the petal): stands with the feet apart, the back straight, the sword low; the cut at 650 goes past. 704-718 two short steps
  // together into the stance the fight goes on from
  tr.hold(638, ...Object.keys(REST));
  tr.at(641, {fR: [.19, 0, .05], fL: [-.19, 0, -.05], tor: [-3, 0, 0], head: [-2, 0, 0], aR: [10, 0, -15, 16], aL: [6, 0, 16, 14], sw: SW_LOW}, 'l');
  tr.hold(702, ...Object.keys(REST));
  step(tr, 'R', 704, 711, [.125, 0], .05);
  step(tr, 'L', 711, 718, [-.125, 0], .05);
  tr.mv(704, 719, {tor: [0, 0, 0], head: [0, 0, 0], aR: ARM.lowR, aL: ARM.lowL, br: 0}, 'io');
}

// ============================================================================================================================
// repel: 140 t (§3.4). The high guard at KR 0-4 (two hands, the knees bent); holds 4-22; heaves up 22-26; beats her blade
// aside 26-30; steps in (f +0.5) 30-36, the left hand seizes her sword wrist at KW 36 and holds it high 36-48; the hilt
// strike on her hat at KH 49 (a short hop: the crown is 2.2 b up); round X (x_brief ruling 3: a swordfighter's distance outside
// the grab / hilt / hook / throw / kick): lands and hops back out of her to f -0.7 50-52, the rising cut 56 and the level cut 62
// from a sword's reach, the level cut carrying it round her right side 1 b off (r -1.0) 62-66, behind her 67-68 (f 1.8); the
// right arm hooks her sword arm over the right shoulder 70-76 (KS on the shoulder); bends and throws 78-96, straightens 96-102,
// stepping back to f 1.5 98-102; looks down at her, the blade pointed at her 104-116; steps in again 116-122, the right leg back
// 120-128, the kick at KK 129; back-flip to the mark 132-138, lands, the idle at 140. `{at:5}` shows ticks 0-129 only (the
// ending's tick 0 is the kick's pose).
function repel(tr) {
  const hiltR = add(K.KR, [.35, -.2, -.2]), gR = {...blade(hiltR, sub(K.KR, hiltR), [0, 1, .3]), ...ELBOWS_OUT};
  const st0 = stance(O, [.27, .14], [-.25, -.2], {drop: .1});
  const base = {...REST, ...st0, ...gR, two: 1, tor: [-4, 6, 0], head: [10, 0, 0], kR: [.3, 0, 1], kL: [-.4, 0, 1], look: [0, 2.2, 1.3], wl: .5};
  const g0 = fit(base);
  pose(tr, 0, g0);
  pose(tr, 4, fit({...base, hip: [g0.hip[0], -.2, g0.hip[2] - .04], tor: [0, 6, 0]}, {reach: .5}), 'o');
  pose(tr, 13, fit({...base, hip: [g0.hip[0], -.23, g0.hip[2] - .05], tor: [1, 6, 0]}, {reach: .49}), 'io');
  pose(tr, 22, fit({...base, hip: [g0.hip[0], -.19, g0.hip[2] - .03], tor: [-1, 6, 0]}, {reach: .5}), 'io');
  // 22-26 heaves up under her blade (the hands stay: the legs and the back lift)
  pose(tr, 26, fit({...base, hip: [g0.hip[0], -.1, g0.hip[2] + .01], tor: [-8, 4, 0], head: [6, 0, 0]}, {reach: .57}), 'i');
  // 26-30 beats her blade up and wide
  const wide = blade([.5, 1.55, .5], [.55, .8, .22], [1, 0, 0]);
  sweep(tr, 26, 30, gR, wide, {ease: 'o'});
  tr.at(28, {two: 0}, 'l');
  tr.at(30, {hip: [.04, -.08, .04], tor: [-4, 14, 0], aL: [30, 0, 20, 60]}, 'o');
  // 30-36 steps in, the body turned behind the reaching left arm; 36 the left hand has her sword wrist, held high to 48
  const A1 = [0, 0, .5];
  tr.mv(30, 36, {root: A1}, 'io');
  step(tr, 'L', 30, 34, [-.16, .62], .08);
  const cock = blade([.56, 1.5, .28], [.25, .9, -.35], [1, 0, 0]);
  const grab = fit({...REST, root: A1, ...feet(O, [.27, .14], [-.16, .62]), rot: [0, 20, 0], tor: [-2, 30, 0], hip: [.06, -.02, .16], head: [10, -40, 0], ...cock, hL: K.KW, wL: 1,
    pL: [-.8, -.3, -.3], kR: [.4, 0, 1], kL: [-.1, 0, 1]}, {two: false, left: K.KW, reach: .57, vars: ['hr', 'hf', 'ty', 'tr']});
  tr.hold(30, 'rot', 'head', 'hL', 'wL', 'pL', 'kR', 'kL', 'wl', 'pR');
  tr.at(31, {hL: [-.1, 1.3, .7]}, 'l');
  tr.at(36, {hip: grab.hip, tor: grab.tor, rot: grab.rot, head: grab.head, hL: K.KW, wL: 1, pL: grab.pL, kR: grab.kR, kL: grab.kL, hR: cock.hR, bd: cock.bd, bn: cock.bn, wl: 0}, 'o');
  step(tr, 'R', 33, 38, [.3, .36], .05);
  tr.at(43, {hip: add(grab.hip, [0, .015, .02])}, 'io');
  // 46-49 the hilt strike: a short hop, the pommel driven forward and down onto her hat
  const pd = norm([.6, -.6, -.53]), hand49 = sub(add(K.KH, [0, -.04, -.02]), mulv(pd, SWORD.pommel));
  const hit = fit({...REST, root: A1, ...feet(O, [.3, .36], [-.16, .62]), rot: [0, 0, 0], tor: [-4, -14, 0], hip: [0, .14, .04], ...blade(hand49, pd, [1, 0, 0])}, {reach: .58, vars: ['hr', 'ty', 'tr']});
  tr.hold(43, 'hR', 'bd', 'bn');
  tr.at(47, {hR: [.56, 1.9, .46], bd: norm([-.15, .35, -.92])}, 'io');
  tr.hold(46, 'hip', 'tor', 'rot', 'head', 'lfR', 'lfL', 'lR', 'lL');
  tr.hold(48, 'wL', 'hL', 'aL');
  tr.at(49, {hip: hit.hip, tor: hit.tor, rot: hit.rot, head: [14, 0, 0], hR: hand49, bd: pd, bn: [1, 0, 0], lfR: 1, lfL: 1, lR: [8, 0, -4, 14], lL: [-6, 0, 4, 20]}, 'i');
  tr.at(49, {aL: [110, 0, 64, 30]}, 'l');
  tr.at(51, {wL: 0}, 'l');
  tr.at(55, {aL: ARM.balL}, 'io');
  // 49-53 lands and hops back out of her (round X: the torsos 0.4 b apart at the strike, >= 1.5 b from 52), the blade coming down
  // with the body and to the low left for the rising cut (53-56)
  const AB = [0, 0, -.7];
  tr.mv(50, 52, {root: AB}, 'io');
  step(tr, 'R', 50, 52, [.3, -.74], .08);
  step(tr, 'L', 50, 52, [-.16, -.48], .08);
  // (the hand stays high as the body goes back, the point turned down past her: the strike's pommel-down blade never sweeps through
  // the floor, the head or the arm's 120-degree limit on its way to the low left)
  tr.at(51, {hR: [.22, 1.62, .32], bd: norm([.3, -.45, .84]), bn: [1, 0, 0]}, 'io');
  const lowL = blade(add(AB, [-.1, .94, .42]), [-.62, -.4, .68], [0, 1, 0]);
  tr.at(53, {hip: [0, -.1, .1], tor: [-12, -24, 0], rot: [0, 0, 0], head: [4, 20, 0], lfR: 0, lfL: 0, hR: lowL.hR, bd: lowL.bd, bn: lowL.bn}, 'o');
  // 53-56 the rising cut from a sword's reach, lower left to upper right; 56-62 the blade comes round level; 62-68 the level cut
  // carries it round her
  const highR = blade(add(AB, [.42, 1.56, .42]), [.5, .82, .28], [0, 1, 0]);
  sweep(tr, 53, 56, lowL, highR, {ease: 'io', via: norm([-.1, .25, .96])});
  tr.at(56, {hip: [.02, -.03, .12], tor: [-4, 18, 0], head: [2, -14, 0]}, 'o');
  const lvl0 = blade(add(AB, [.4, 1.12, .0]), [.95, .02, -.3], [0, 0, 1]);
  sweep(tr, 56, 61, highR, lvl0, {ease: 'io', n: [0, 1, 0]});
  tr.at(61, {hip: [.02, -.1, .02], tor: [-8, 30, 0], head: [2, -26, 0]}, 'io');
  // round X: round her right side 1 b off her (r -1.0 at her f; was r -0.5: 0.3 b torso to torso), behind her at 67-68
  const A2 = [0, 0, 1.8], lvl1 = blade(add(A2, [.36, 1.1, .2]), [.6, 0, -.8], [0, 0, -1]);
  const P64 = [-.85, 0, .45], lvlm = blade(add(P64, [.4, 1.1, .35]), [.86, 0, .5], [0, 0, 1]);
  tr.hold(61, 'root', 'fR', 'fL', 'rot');
  tr.at(62, {root: [-.15, 0, -.45]}, 'i'); tr.at(64, {root: P64}, 'l'); tr.at(66, {root: [-1.0, 0, 1.35]}, 'l');
  tr.at(67, {root: [-.55, 0, 1.75]}, 'l'); tr.at(68, {root: A2}, 'o');
  const lvl66 = blade(add([-1.0, 0, 1.35], [.38, 1.1, .15]), [.75, 0, -.66], [0, 0, 1]);
  sweep(tr, 61, 64, lvl0, lvlm, {ease: 'l', n: [0, 1, 0]});
  sweep(tr, 64, 66, lvlm, lvl66, {ease: 'l', n: [0, 1, 0]});
  sweep(tr, 66, 68, lvl66, lvl1, {ease: 'l', n: [0, 1, 0]});
  tr.hold(61, 'lfR', 'lfL', 'lR', 'lL', 'kR', 'kL');
  tr.at(62, {lfR: 1, lfL: 1, lR: [-20, 0, -4, 30], lL: [36, 0, 4, 40], hip: [0, .0, .04]}, 'l');
  tr.at(63, {hip: [0, .04, .05]}, 'l');
  tr.at(65, {lR: [44, 0, -4, 40], lL: [-30, 0, 4, 44], hip: [0, .03, .06], tor: [-10, 8, 0], head: [2, 30, 0]}, 'l');
  tr.at(67, {lR: [30, 0, -4, 24], lL: [-22, 0, 4, 30], hip: [0, .0, .02]}, 'l');
  tr.at(67, {fR: [.16, 0, 1.94], fL: [-.2, 0, 1.52]});
  tr.hold(67, 'lfR', 'lfL');
  tr.at(68, {lfR: 0, lfL: 0, hip: [0, -.07, 0], tor: [-4, -14, 0], head: [0, 40, 0], kR: [.2, 0, 1], kL: [-.3, 0, 1]}, 'o');
  step(tr, 'L', 68, 72, [-.2, 1.76], .05);
  // 68-78 back to her: the right fist goes back over the shoulder and hooks her sword arm, the knees under her
  const hook = blade([.26, 1.6, 1.74], [.7, .68, -.2], [0, 0, 1]);
  tr.at(70, {head: [0, 20, 0], tor: [8, 0, 0], hip: [0, -.1, -.06]}, 'io');
  tr.at(72, {hR: hook.hR, bd: hook.bd, bn: hook.bn, pR: [.9, -.2, .3]}, 'io');      // (12-22g: the fist is over her arm before the body bends)
  tr.at(76, {hip: [0, -.14, -.02], tor: [10, 4, 0], head: [-6, 24, 0], hR: hook.hR, bd: hook.bd, bn: hook.bn, pR: [.9, -.2, .3]}, 'io');
  tr.mv(72, 78, {hL: [-.02, 1.2, 2.12], wL: 1, pL: [-1, -.4, .1]}, 'io');
  // 78-96 (HF-B, HB-01) the throw: the hands hold her sword forearm (her tracks: the right fist with the sword over the forearm
  // nearer her elbow 78-96, the blade out past the right side; the left hand round her wrist behind her grip 86-91 - before that
  // it reaches for the wrist, after it lets go: both holds with the head clear of her body are out of reach earlier), the hips
  // dropped back under her and the back bent forward: she is levered onto the back and rolled over the right shoulder, low
  // (MUTUAL KT.over: her pelvis <= 0.6 b over that shoulder); the fist keeps hold to 96, pulling down in front; 96-102 lets go
  // and straightens.
  // (Before: both hands went to the floor in front while she sailed 2 b over the bent back: no contact 84-96.)
  tr.hold(78, 'hip', 'tor', 'head', 'hR', 'bd', 'bn', 'rot', 'hL', 'wL', 'pL', 'pR');
  const arm = herTrack('repel'), out = blade([0, 0, 0], [.38, -.48, .79], [0, -1, 0]);
  const bd78 = tr.val('bd', 78), bn78 = tr.val('bn', 78);
  // the body: the bend (hips back and down, the back forward, rolled to the left with the head ducked left: her body goes over
  // the right shoulder) designed at the key ticks, fitted at every tick 79-96 (her forearm moves tick by tick): the right fist
  // reaches its hold, the left hand its hold 86-91 (both fitted 0.52 b from the shoulder: the IK's reach with a margin), the head
  // stays 0.44 b off her body
  const BEND = [[78, [0, -.14, -.02], [10, 4, 0], [-6, 24, 0]], [79, [0, -.15, -.02], [0, 2, -6], [-12, 0, -8]], [80, [0, -.16, .06], [-10, 2, -10], [-20, 0, -14]], [82, [0, -.18, -.14], [-32, 2, -16], [-30, 0, -20]],
    [84, [0, -.2, -.16], [-42, 2, -18], [-32, 0, -22]], [86, [0, -.21, -.18], [-48, 2, -18], [-30, 0, -22]], [90, [0, -.22, -.2], [-56, 2, -16], [-28, 0, -22]],
    [92, [0, -.21, -.19], [-56, 2, -14], [-24, 0, -20]], [94, [0, -.19, -.16], [-48, 2, -10], [-14, 0, -12]], [96, [0, -.16, -.12], [-42, 0, -8], [-4, 0, -4]]];
  let xPrev = {hr: 0, hf: 0, ty: 0, tp: 0, tr: 0};       // (round X: the first tick pays for leaving the hook's pose too)
  for (let t = 79; t <= 96; t++) {
    const g = arm.hand_l[t], d = norm(sub(arm.elbow_l[t], g));                // from her grip toward her elbow
    const holdL = add(g, mulv(d, .05)), holdR = add(add(g, mulv(d, .22)), [0, .05, 0]), wb = EZ.io(Math.min(1, (t - 78) / 4));
    const i = BEND.findIndex(([b]) => b >= t), [ta, ha, ra, da] = BEND[Math.max(0, i - 1)], [tb, hb, rb, db] = BEND[i], u = EZ.io((t - ta) / Math.max(1, tb - ta));
    const hip = mix(ha, hb, u), tor = mix(ra, rb, u), head = mix(da, db, u);
    const both = t >= 86 && t <= 91;
    const c = {...tr.sample(t), hR: holdR}, f = throwFit({...c, hip, tor, head}, both ? holdL : null, [arm.pelvis[t], arm.head[t]], arm.pelvis[t], {prev: xPrev, vars: ['hf', 'ty'], reach: .52});
    xPrev = f._x;
    // the left hand: 79-85 reaching for her wrist (on the line to it, within reach), 86-91 round it; 92-97 lets go (below)
    const sL = shoulders(f).L, toL = sub(holdL, sL), dl = Math.hypot(...toL), reachL = add(sL, mulv(toL, Math.min(1, .52 / dl)));
    tr.at(t, {hip: f.hip, tor: f.tor, head, hR: holdR, bd: norm(slerpDir(bd78, out.bd, wb)), bn: norm(slerpDir(bn78, out.bn, wb)),
      ...(t <= 91 ? {hL: both ? holdL : reachL} : {})}, 'l');
  }
  // the left hand lets go as she slides off in front (92-97, the arm's angles blended in); the right fist keeps its hook to 96
  tr.hold(91, 'wL', 'aL'); tr.at(92, {aL: [10, 0, 30, 70]}, 'l'); tr.at(98, {wL: 0}, 'io'); tr.at(102, {aL: ARM.balL}, 'io');
  const over = blade(add(A2, [.32, 1.06, .34]), [-.3, -.38, .74], [0, 0, 1]);
  // 96-101 the left hand lets go of her wrist (the arm's angles blended in, ARM.balL), the right fist comes up off her arm


  tr.at(102, {hip: [0, -.02, .02], tor: [-10, 0, 0], head: [16, 0, 0], hR: add(A2, [.4, .9, .2]), bd: norm([.2, -.3, .84]), bn: [0, .86, .51], pR: REST.pR}, 'io');
  // round X: steps back off her as she falls (98-102: f 1.5; at 1.8 the torsos were 1.3 b apart for 26 t), the point at her
  // 104-116; steps in again 116-122 for the kick
  const A3 = [0, 0, 1.5];
  tr.hold(98, 'root', 'fR', 'fL');
  tr.mv(98, 102, {root: A3}, 'io');
  step(tr, 'R', 98, 101, [.16, 1.64], .06);
  step(tr, 'L', 99, 102, [-.2, 1.46], .06);
  // 104-116 stands over her, the point at her
  tr.mv(104, 112, {hR: add(over.hR, sub(A3, A2)), bd: over.bd, bn: over.bn, tor: [-14, 6, 0], head: [26, -4, 0], hip: [0, -.03, .04]}, 'io');
  tr.hold(116, 'root', 'fL');
  tr.mv(116, 122, {root: A2}, 'io');
  step(tr, 'L', 116, 120, [-.2, 1.76], .06);
  // 120-128 the right leg goes back; 129 the kick lands on her flank
  tr.hold(120, 'hip', 'tor', 'head', 'fR', 'hR', 'bd', 'aL', 'kR');
  tr.at(126, {fR: [.2, .3, 1.36], kR: [.3, 0, 1], hip: [-.05, -.03, .04], tor: [-6, 10, 0], head: [22, -8, 0], hR: add(A2, [.5, 1.0, .0]), bd: norm([.5, -.2, .84]), aL: [30, 0, 30, 40]}, 'io', {fR: [0, .1, 0]});
  tr.at(129, {fR: add(K.KK, [0, 0, 0]), kR: [.2, .3, 1], hip: [-.04, -.07, .3], tor: [6, -8, 0], head: [24, 4, 0], hR: add(A2, [.56, 1.0, -.1]), bd: norm([.7, .2, .7]), aL: [-30, 0, 34, 30]}, 'i');
  // 129-132 the leg comes back under; 132-137 the back-flip to the mark; lands, rises into the idle
  tr.at(132, {fR: [.14, 0, 1.86], kR: REST.kR, hip: [0, -.2, -.06], tor: [-20, 0, 0], head: [10, 0, 0], hR: add(A2, [.44, .8, .1]), bd: norm([.3, -.2, .93]), aL: [10, 0, 20, 40]}, 'io', {fR: [0, .12, 0]});
  toFK(tr, 130, [6, 0, -80, 12], [180, 0, 0]);
  tr.hold(132, 'root', 'rot', 'lfR', 'lfL', 'lR', 'lL', 'fL', 'kL');
  tr.at(133, {lfR: 1, lfL: 1, lR: [40, 0, -4, 70], lL: [40, 0, 4, 70], hip: [0, .2, -.06], tor: [-10, 0, 0], aL: [20, 0, 24, 60]}, 'l');
  tr.at(135.5, {hip: [0, .8, 0]}, 'o');
  tr.at(135, {lR: [80, 0, -6, 108], lL: [80, 0, 6, 108], tor: [-26, 0, 0], head: [-6, 0, 0]}, 'l');
  tr.at(138, {root: O, rot: [360, 0, 0], hip: [0, -.09, -.08], lR: [50, 0, -4, 78], lL: [50, 0, 4, 78], tor: [-22, 0, 0], head: [8, 0, 0]}, 'l');
  tr.at(138, {fR: [.125, 0, 0], fL: [-.125, 0, 0], kL: REST.kL});
  tr.hold(138, 'lfR', 'lfL', 'aR', 'sw', 'aL');
  tr.at(139, {lfR: 0, lfL: 0, hip: [0, -.12, -.16], tor: [-12, 0, 0], aR: [10, 0, -44, 20], sw: [-150, 0, 0], aL: [8, 0, 12, 20]}, 'l');
  tr.at(140, {hip: [0, 0, 0], tor: [0, 0, 0], head: [0, 0, 0], aL: ARM.lowL, aR: ARM.lowR, sw: SW_LOW}, 'o');
}

// ============================================================================================================================
// ending: 1372 t (§3.5). Tick 0 = the repel's kick (f 1.8). Steps back to f 0.8 4-16, ready; lunges (f 1.3) 50-54, the cut's
// point grazes her brim at KG 52; lock at KE2 56-80 (two hands), pushing 76-80; shoved back to -0.6 80-90, skids to -1.5 by
// 104; crouches 104-116; the dash-cut to +1.0 118-124 finds only air, the follow-through held; round Y: backs off to the origin
// 150-166, coils 174-180, bursts to 2.5 181-187 (was a run 150-188); the
// clash at KE5 190, lock to 204; springs up 204-216; in the air: the passing cut at KA1 228, a turn, the level guard over the
// head at KA2 262 (two hands), the big cut at KA3 286, the lock at KA4 298-304; pushed off, falls 304-330, lands in a crouch
// at the mark, rises; (turned to ST2 by `face` 338-350;) the sword lowered 380-400; the left hand half raised 566-584,
// lowered 590-606; a nod 860; stands to 1372 (= the coda's tick 0).
function ending(tr) {
  const A2 = [0, 0, 1.8], E1 = [0, 0, .8];
  // 0-16 the leg comes back, two steps back to f 0.8, the ready stance by 20
  const r1 = readyAt(E1);
  tr.at(4, {fR: [.16, 0, 1.9], kR: REST.kR, hip: [0, -.06, 0], tor: [-6, 0, 0], head: [8, 0, 0]}, 'io', {fR: [0, .08, 0]});
  tr.mv(4, 16, {root: E1}, 'io');
  step(tr, 'L', 4, 8, [-.18, 1.2], .07);
  step(tr, 'R', 8, 12, [r1.fR[0], r1.fR[2]], .07);
  step(tr, 'L', 12, 16, [r1.fL[0], r1.fL[2]], .07);
  tr.mv(4, 20, {hip: r1.hip, rot: r1.rot, tor: r1.tor, head: r1.head, hR: r1.hR, bd: r1.bd, bn: r1.bn, pR: r1.pR, aL: r1.aL, kR: r1.kR, kL: r1.kL, look: [0, 1.6, 4.6], wl: .5}, 'io');
  // 46-50 the sword goes back over the right shoulder; 50-54 the lunge, the cut's point on her brim at 52, down into the lock
  const E2 = [0, 0, 1.3], dG = norm([-.45, .42, 1.25]), hG = sub(K.KG, mulv(dG, SWORD.tip));
  const cock = blade(add(E1, [.5, 1.46, -.06]), [.55, .7, -.45], [0, 1, 0]);
  tr.mv(44, 50, {hR: cock.hR, bd: cock.bd, bn: cock.bn, tor: [-4, 16, 0], hip: add(r1.hip, [0, -.03, -.04])}, 'io');
  const lkE = lock(K.KE2);
  sweep(tr, 50, 52, cock, {hR: hG, bd: dG}, {ease: 'i', via: norm([.8, .5, .34])});
  const midE = {hR: [.56, 1.3, 1.74], bd: norm([-.68, .62, .4])};
  sweep(tr, 52, 54, {hR: hG, bd: dG}, midE, {ease: 'l'});
  sweep(tr, 54, 56, midE, lkE, {ease: 'l'});
  tr.mv(50, 54, {root: E2}, 'io');
  step(tr, 'R', 50, 54, [.24, 1.3 + .34], .06);
  const l2 = fit({...r1, root: E2, ...feet(E2, [.24, .34], [-.2, -.5 - .0]), ...lkE, two: 1, rot: [0, -6, 0], tor: [-12, 8, 0], hip: [.05, -.1, .0], head: [6, 4, 0], wl: 0});
  tr.hold(50, 'hip', 'rot', 'tor', 'head', 'two', 'wl', 'aL', 'pL', 'pR');
  tr.at(52, {hip: [.04, -.1, .04], tor: [-8, -6, 0]}, 'i');
  tr.hold(53, 'two');
  tr.at(56, {hip: l2.hip, rot: l2.rot, tor: l2.tor, head: l2.head, two: 1, wl: 0, pL: ELBOWS_OUT.pL, pR: ELBOWS_OUT.pR}, 'o');
  tr.mv(50, 56, {fL: [-.2, 0, 1.3 - .3]}, 'io');
  // 56-80 lock; the burst at 70 jolts both; 76-80 pushing
  tr.at(69, {hip: add(l2.hip, [0, -.03, -.02])}, 'io');
  tr.at(71, {hip: add(l2.hip, [0, -.07, -.06]), tor: add(l2.tor, [5, 0, 0])}, 'o');
  const p2 = fit({...l2, ...feet(E2, [.24, .34], [-.2, -.3]), hip: add(l2.hip, [0, -.02, .03]), tor: [-20, 6, 0]}, {reach: .56});
  tr.at(80, {hip: p2.hip, tor: p2.tor, head: [12, 2, 0]}, 'io');
  // 80-90 shoved back, sliding to f -0.6; 94-104 skids on to -1.5, low; 104-116 gathers in a crouch, the sword drawn back
  const E3 = [0, 0, -.6], E4 = [0, 0, -1.5];
  const sk = {...readyAt(E3, {drop: .12, yaw: -16, hand: [.4, .95, .28], dir: [.1, .5, .86]}), tor: [-14, 6, 0], head: [10, 12, 0], aL: [10, 0, 40, 40], two: 0};
  tr.hold(80, ...Object.keys(REST));
  tr.at(83, {two: 0}, 'l');
  pose(tr, 90, sk, 'o');
  const sk2 = {...readyAt(E4, {drop: .2, yaw: -20, hand: [.46, .7, .1], dir: [.5, -.1, .86]}), tor: [-26, 8, 0], head: [20, 14, 0], aL: [30, 0, 30, 60]};
  tr.hold(94, ...Object.keys(REST));
  pose(tr, 104, sk2, 'o');
  const back = blade(add(E4, [.5, .74, -.16]), [.45, .1, -.89], [0, 1, 0]);
  tr.at(114, {hip: add(sk2.hip, [0, -.06, -.04]), tor: [-34, 26, 0], head: [26, -10, 0], hR: back.hR, bd: back.bd, bn: back.bn, aL: [40, 0, 20, 70]}, 'io');
  // 118-124 the dash-cut: 2.5 b in 6 ticks, the blade sweeping level from behind the right hip across the front
  const E5 = [0, 0, 1.0];
  tr.hold(118, ...Object.keys(REST));
  tr.at(124, {root: E5}, 'io');
  const cutA = {hR: add(E4, [.5, .74, -.16]), bd: back.bd}, cutB = blade(add(E5, [-.3, 1.0, .5]), [-.9, .1, .42], [0, 1, 0]);
  sweep(tr, 118, 124, cutA, cutB, {ease: 'io', via: norm([.6, .05, .8]), n: [0, 1, 0], hvia: [.5, .98, .1]});
  tr.at(119, {lfR: 1, lfL: 1, lR: [60, 0, -6, 60], lL: [-40, 0, 6, 50], hip: [0, -.16, .04]}, 'l');
  tr.at(121, {hip: [0, -.13, .1], tor: [-30, -10, 0], head: [22, 6, 0], lR: [62, 0, -6, 62], lL: [-48, 0, 6, 22], aL: [-30, 0, 40, 30]}, 'l');
  const land5 = stance(E5, [.22, .42], [-.2, -.5], {drop: .22, yaw: 0});
  tr.at(123, {fR: land5.fR, fL: land5.fL, kR: [.2, 0, 1], kL: [-.5, 0, .8]});
  tr.hold(123, 'lfR', 'lfL');
  tr.at(124, {lfR: 0, lfL: 0, hip: [.0, -.19, .1], tor: [-26, -38, 0], head: [14, 30, 0], rot: [0, 0, 0], aL: [-40, 0, 50, 20]}, 'o');
  // 124-146 holds the follow-through, then comes up into the ready stance
  const r5 = readyAt(E5);
  tr.hold(132, ...Object.keys(REST));
  pose(tr, 146, {...r5, wl: .5, look: [0, 1.6, 11]}, 'io');
  // 150-190 (round Y, y_brief "YC" 2: the run in - three driving steps over 24 t - was too slow). The standoff: two measured
  // steps back to the stage origin 150-166, the sword low and back, eyes on her; the coil E4T.coil-180 (sinks over the rear leg,
  // the blade drawn back past the hip); the burst E4T.dash-E4T.stop: 2.5 b in 6 t, both feet off the ground, the body flat behind
  // the leading shoulder; the hard stop on the right foot at E4T.stop
  const E6 = [0, 0, 2.5], E5b = [0, 0, 0];
  const r5b = readyAt(E5b, {drop: .1, yaw: -16, hand: [.42, .86, .12], dir: [.3, -.25, .9]});
  tr.mv(150, 166, {root: E5b}, 'io');
  step(tr, 'L', 150, 155, [-.18, .4], .08);
  step(tr, 'R', 155, 160, [r5b.fR[0], r5b.fR[2]], .08);
  step(tr, 'L', 160, 166, [r5b.fL[0], r5b.fL[2]], .08);
  tr.mv(150, 166, {hip: r5b.hip, rot: r5b.rot, tor: [-12, 6, 0], head: [10, 8, 0], hR: r5b.hR, bd: r5b.bd, bn: r5b.bn, pR: r5b.pR, kR: r5b.kR, kL: r5b.kL, aL: [20, 0, 24, 50]}, 'io');
  tr.hold(E4T.coil, ...Object.keys(REST));
  const coil = blade(add(E5b, [.4, .8, -.04]), [.5, .05, -.86], [0, 1, 0]);
  tr.at(E4T.dash - 1, {hip: add(r5b.hip, [0, -.12, -.1]), tor: [-32, 24, 0], head: [24, -8, 0], hR: coil.hR, bd: coil.bd, bn: coil.bn, aL: [44, 0, 18, 70]}, 'i');
  tr.hold(E4T.dash - 1, 'fR', 'fL', 'lfR', 'lfL');
  tr.hold(E4T.dash, 'root');
  tr.at(E4T.stop, {root: E6}, 'l');
  tr.at(E4T.dash, {lfR: 1, lfL: 1, lR: [62, 0, -6, 62], lL: [-44, 0, 6, 48], hip: [0, -.1, -.02], tor: [-34, 24, 0], head: [26, -10, 0], aL: [10, 0, 30, 50]}, 'l');
  tr.at(E4T.dash + 2, {aL: [-30, 0, 44, 26]}, 'l');
  tr.at(E4T.stop - 2, {lR: [56, 0, -6, 50], lL: [-50, 0, 6, 32], hip: [0, -.08, .1], tor: [-20, 10, 0], head: [16, 0, 0]}, 'l');
  const land6 = stance(E6, [.24, .34], [-.2, -.46], {drop: .2, yaw: 0});
  tr.at(E4T.stop - 1, {fR: land6.fR, fL: land6.fL, kR: [.2, 0, 1], kL: [-.5, 0, .8]});
  tr.hold(E4T.stop - 1, 'lfR', 'lfL', 'hip');
  tr.at(E4T.stop, {lfR: 0, lfL: 0, hip: [.02, -.2, -.06], tor: [-10, 4, 0], head: [8, 4, 0], aL: [10, 0, 30, 40]}, 'o');
  // 188-190 the cut comes down into the clash at KE5 (two hands), lock to 204
  const lk5 = lock(K.KE5), up5 = blade(add(E6, [.56, 1.6, -.1]), [.3, .85, -.42], [1, 0, 0]);
  // (round Y) the blade comes up over the right shoulder in the last ticks of the dash, down through the stop into the clash
  sweep(tr, E4T.dash, E4T.stop, coil, up5, {ease: 'l'});
  const mid5 = blade(add(E6, [.52, 1.62, .38]), [-.1, .95, .3], [1, 0, 0]);
  sweep(tr, E4T.stop, 189, up5, mid5, {ease: 'i'});
  sweep(tr, 189, 190, mid5, lk5, {ease: 'l'});
  const l5 = fit({...r5, root: E6, ...feet(E6, [.24, .34], [-.2, -.46]), ...lk5, two: 1, rot: [0, -6, 0], tor: [-12, 8, 0], hip: [.05, -.1, .02], head: [6, 4, 0], wl: 0});
  tr.hold(E4T.stop, 'two', 'rot', 'wl', 'pL', 'pR');
  tr.at(190, {hip: l5.hip, rot: l5.rot, tor: l5.tor, head: l5.head, two: 1, wl: 0, aL: ARM.balL, pL: ELBOWS_OUT.pL, pR: ELBOWS_OUT.pR}, 'i');
  tr.hold(192, ...Object.keys(REST));      // (round Y) the freeze: both figures still for two ticks on the contact
  tr.at(197, {hip: add(l5.hip, [0, -.06, -.03])}, 'io');
  tr.at(204, {hip: add(l5.hip, [0, -.12, -.02])}, 'io');
  // 204-310 (round W, w_brief §4.6: the aerial duel is gone) the exchange on the ground at E6, 2.25 b from her: back into the guard
  // 204-212; a1 228 the block, the blade up to its left onto her diagonal at KA1; a2 262 the raised horizontal guard under her
  // overhead at KA2 (the arms give, the knees bend); a3 286 its own descending cut from high on its right meets hers at KA3; the X
  // lock at KA4 298-304; pushed off 304-310 (sliding back to f 1.9); a backward spring 312-329 home to the stage origin
  const r6 = readyAt(E6);
  tr.hold(204, ...Object.keys(REST));
  pose(tr, 212, {...r6, two: 0, wl: .5, look: [0, 1.5, 4.75], pL: r6.pL, pR: r6.pR}, 'io');
  const ready6 = {hR: r6.hR, bd: r6.bd, bn: r6.bn};
  // a1: the block (one hand, the left hand braced at the pommel for the impact 226-232)
  const b1 = thru(K.KA1, [-.42, .6, .55], .62, [-1, 0, 0]);
  sweep(tr, 220, 226, ready6, b1, {ease: 'io'});
  tr.hold(226, 'hR', 'bd', 'bn');
  tr.at(228, {hR: b1.hR, bd: b1.bd, bn: b1.bn}, 'l');
  tr.at(222, {tor: [-4, -14, 0], head: [2, 10, 0], aL: [10, 0, 30, 50]}, 'io');
  tr.at(228, {hip: add(r6.hip, [0, -.03, 0])}, 'l');
  tr.at(231, {hip: add(r6.hip, [0, -.08, -.04]), tor: [-2, -18, 0]}, 'o');
  sweep(tr, 228, 238, b1, ready6, {ease: 'io'});
  tr.at(240, {hip: r6.hip, tor: r6.tor, head: r6.head, aL: ARM.balL}, 'io');
  // a2: the raised horizontal guard (one hand, the hilt over its right shoulder, the blade across before its head to its left, the
  // left hand open under the flat), K at the blade's middle
  const g2 = blade(add(K.KA2, [.4, -.04, -.12]), [-1, .05, .25], [0, 1, 0]);
  sweep(tr, 246, 259, ready6, g2, {ease: 'io', via: norm([.3, .9, .3])});
  tr.at(259, {tor: [-6, 6, 0], head: [12, 0, 0], aL: [70, 0, 30, 70]}, 'io');
  tr.hold(262, 'hR', 'bd', 'bn', 'hip', 'tor');
  tr.at(265, {hR: add(g2.hR, [0, -.2, -.05]), hip: add(r6.hip, [0, -.1, -.03]), tor: [0, 6, 0]}, 'o');
  sweep(tr, 266, 274, {hR: add(g2.hR, [0, -.2, -.05]), bd: g2.bd, bn: g2.bn}, ready6, {ease: 'io'});
  tr.at(274, {hip: r6.hip, tor: r6.tor, head: r6.head, aL: ARM.balL}, 'io');
  // a3: its own cut from high on its right down across to its left, meeting hers at KA3 (every tick 282-289)
  const hi3 = blade(add(E6, [.5, 1.68, -.1]), [.3, .8, -.5], [1, 0, 0]);
  const c3 = thru(K.KA3, [-.35, -.35, .85], .65, [1, 0, 0]);
  const lo3 = blade(add(E6, [-.12, .92, .45]), [-.5, -.6, .62], [1, 0, 0]);
  sweep(tr, 274, 282, ready6, hi3, {ease: 'io'});
  tr.at(280, {tor: [6, 22, 0], head: [-8, -18, 0], aL: [-10, 0, 50, 40]}, 'io');
  sweep(tr, 282, 286, hi3, c3, {ease: 'i'});
  sweep(tr, 286, 289, c3, lo3, {ease: 'o'});
  tr.at(286, {tor: [-12, -4, 0], head: [-2, 0, 0]}, 'i');
  tr.at(289, {hip: add(r6.hip, [0, -.06, .02]), tor: [-18, -18, 0]}, 'o');
  // the lock at KA4 (two hands) 291-298, pressing to 304
  const lk4 = lock(K.KA4);
  const b4 = fit({...r6, ...lk4, two: 1, rot: [0, -6, 0], tor: [-12, 8, 0], hip: [.05, -.1, .02], head: [6, 4, 0], wl: 0});
  sweep(tr, 289, 297, lo3, lk4, {ease: 'io'});
  tr.hold(291, 'two', 'pL', 'pR');
  tr.at(297, {hR: lk4.hR, bd: lk4.bd, bn: lk4.bn}, 'l');
  tr.mv(291, 298, {pL: ELBOWS_OUT.pL, pR: ELBOWS_OUT.pR, hip: b4.hip, tor: b4.tor, head: b4.head, rot: b4.rot, two: 1, wl: 0}, 'io');
  tr.at(304, {hip: add(b4.hip, [0, -.04, .03]), tor: add(b4.tor, [-6, 0, 0])}, 'io');
  // pushed off 304-310: slides back to f 1.9, the heels dragging, the left hand off; 312-329 a backward spring home (low)
  const E7 = [0, 0, 1.9];
  tr.hold(304, ...Object.keys(REST));
  tr.at(306, {two: 0}, 'l');
  tr.at(310, {root: E7, hip: add(r6.hip, [0, -.1, -.04]), tor: [-16, 6, 0], head: [10, 8, 0], aL: [20, 0, 35, 50], fR: add(r6.fR, [0, 0, -.6]), fL: add(r6.fL, [0, 0, -.6])}, 'o');
  carry(tr, 304, 310, sub(lk4.hR, E6), [.42, .86, .3], 'o');
  // 311-329 backs off home to the stage origin in three steps (the soles may drag: a declared slide)
  tr.at(315, {root: [0, 0, 1.45], hip: add(r6.hip, [0, -.04, -.02]), tor: [-10, 4, 0]}, 'io');
  tr.at(319, {root: [0, 0, .95]}, 'l'); tr.at(323, {root: [0, 0, .45]}, 'l'); tr.at(328, {root: O}, 'o');
  step(tr, 'R', 311, 315, [.2, 1.45], .08);
  step(tr, 'L', 315, 319, [-.2, .82], .08);
  step(tr, 'R', 319, 323, [.2, .5], .08);
  step(tr, 'L', 323, 327, [-.2, -.14], .08);
  carry(tr, 310, 328, [.42, .86, .3], [.46, .9, .3], 'io');
  tr.at(326, {tor: [-10, 0, 0], head: [6, 0, 0], aL: [10, 0, 40, 40]}, 'io');
  const ld = stance(O, [.2, .16], [-.2, -.14], {drop: .26});
  tr.at(329, {fR: ld.fR, fL: ld.fL, kR: [.25, 0, 1], kL: [-.3, 0, 1], rot: [0, 0, 0]});
  tr.hold(329, 'lfR', 'lfL');
  tr.at(330, {lfR: 0, lfL: 0, hip: [0, -.12, 0], lR: [20, 0, -6, 30], lL: [16, 0, 6, 30], bd: norm([.3, -.1, .95])}, 'l');
  tr.at(333, {hip: ld.hip, tor: [-24, 0, 0], head: [14, 0, 0], aL: [20, 0, 30, 60]}, 'o');
  const r9 = readyAt(O, {drop: .04, yaw: -6, hand: [.3, .95, .34], dir: [.0, .2, .98]});
  tr.at(342, {hip: r9.hip, rot: [0, -6, 0], tor: [-3, 3, 0], head: [0, 6, 0], aL: ARM.balL, hR: r9.hR, bd: r9.bd, bn: r9.bn}, 'io');
  step(tr, 'R', 338, 343, [r9.fR[0], r9.fR[2]], .04); step(tr, 'L', 343, 348, [r9.fL[0], r9.fL[2]], .04);
  // 380-400 the sword comes down, the feet together: stands as the avatar stands
  step(tr, 'L', 380, 386, [-.125, 0], .05); step(tr, 'R', 386, 392, [.125, 0], .05);
  tr.mv(380, 396, {hip: [0, 0, 0], rot: [0, 0, 0], tor: [0, 0, 0], head: [0, 0, 0], aL: ARM.lowL, kR: REST.kR, kL: REST.kL}, 'io');
  toIdleArms(tr, 380, 400, O);
  tr.mv(400, 410, {br: 1}, 'l');
  // 566-606 the left hand comes half way up, and down again; 856-864 a nod
  tr.mv(566, 584, {aL: [34, 0, 10, 72], head: [-2, 0, 0]}, 'io');
  tr.mv(590, 606, {aL: ARM.lowL, head: [0, 0, 0]}, 'io');
  tr.mv(856, 860, {head: [-9, 0, 0]}, 'io'); tr.at(865, {head: [0, 0, 0]}, 'io');
  tr.mv(1340, 1372, {br: 0}, 'l');
}

// coda: 120 t. The idle; the right forearm lifts a little as the gift arrives 44-56, back by 70.
function coda(tr) {
  tr.at(16, {br: 1}, 'l');
  tr.mv(44, 56, {aR: [12, 0, -9, 36], sw: [-116, 0, 0]}, 'io');
  tr.at(70, {aR: ARM.lowR, sw: SW_LOW}, 'io');
  tr.mv(100, 120, {br: 0}, 'l');
}

// the ending starts in the repel's kick
const repelTracks = new Tracks(140, IDLE_CHANNELS); repel(repelTracks);
const KICK = repelTracks.sample(129);
const mk = (id, len, build, extra = {}) => ({id, len, build, handback: [len], ...extra});
export const CLIPS = [
  mk('cs0', 1440, cs0, {grip: 'right hand, the point down until 1262', sync: [1290], slow: ['root 20-100'], steps: [...CS0_PLANTS, 102, 1255, 1259, 1395, 1400, 1434, 1438],
    beats: 'stands at f -6.0 0-20; walks in 20-100 (16-t cycle, 0.075 b/t); stops 100-110; idle; head up toward her 670-690, weight forward 690-700; idle; head follows her leap 1236-1258, half step back 1250-1259 (f -0.3); middle guard 1262-1284; steps forward to 0 1390-1400; idle 1430-1440',
    her: [[0, [0, 0, 20.73]], [1052, [0, 0, 20.7]], [1148, [0, 0, 13.5]], [1234, [0, 0, 13.5]], [1246, [0, 4.5, 10]], [1258, [0, 0, 6.5]]]}),
  mk('cs1', 720, cs1, {grip: 'right hand; two hands 6-34', two: [[10, 30]], slides: [[30, 44]], sync: [566], steps: [68, 76, 82, 104, 112, 711, 718],
    beats: 'ready 0-6; guard up 6-10; the cut on the blade at K1 at 10; lock 10-30, pushing 24-30; the shove 30-34; slides back 34-44; recovers, low steps forward 60-82 into a crouch; rises 86-114; the offer refused with a flick of the sword 344-362, the arm down by 384; stands with the feet apart 641-702; steps together 704-718; idle 720',
    her: [[0, [0, 0, 9]], [6, [0, 0, 9]], [10, [0, 0, 2.25]], [34, [0, 0, 2.25]], [50, [0, 0, 9]]]}),
  mk('repel', 140, repel, {keep: [129], grip: 'two hands 0-30; left hand free 30-140 (on her wrist 36-48; the throw: the right fist with the sword hooked over her sword forearm 78-96, the left hand round her wrist 86-91)', two: [[0, 26]], slides: [[61, 68], [129, 139]], steps: [34, 38, 52, 68, 72, 101, 102, 120, 132, 138],
    beats: 'high guard at KR 0-4; holds 4-22; heaves 22-26; beats her blade aside 26-30; steps in 30-36; left hand on her wrist at KW 36-48; hilt strike at KH 49; lands and hops back to f -0.7 50-52 (round X); rising cut 56; level cut 62, round her right side 62-67 (r -1.0); behind her 68; hooks her arm over the right shoulder 70-76; the throw 78-96: the right fist over her sword forearm 78-96, the left hand round her wrist 86-91 (reaching 79-85, letting go 92-97), the hips back under her, the back bent, the head ducked left: she goes over the right shoulder, low (her pelvis 0.35 b over it at 88); lets go 96, straightens 96-102 stepping back to f 1.5 98-102 (round X); the point at her 104-116; steps in 116-122; leg back 120-128; kick at KK 129; back-flip 132-138; idle 140',
    her: [[0, [0, 1, 1.4]], [6, [0, 0, 1.95]], [52, [0, 0, 1.1]], [68, [0, 0, 1.2]], [78, [0, 0, 1.2]], [88, [0.28, 1.4, 2.0]], [101, [0, 0, 3.0]], [129, [0, 0, 3.0]], [135, [0, 0, 8]], [140, [0, 0, 9]]]}),
  mk('ending', 1372, ending, {start: KICK, after: ['repel', 129], grounded: [[330, 1372]],
    grip: 'right hand; two hands 56-80, 190-204, 298-304; left hand free 556-616', two: [[56, 80], [190, 204], [298, 304]],
    slides: [[50, 56], [80, 104], [117, 124], [304, 330]], steps: [8, 12, 16, 54, 123, 172, 180, 187, 189, 330, 343, 348, 386, 392],
    beats: 'the kick\'s pose 0; steps back to f 0.8 4-16, ready; lunge 50-54, the point on her brim at KG 52; lock at KE2 56-80; shoved back 80-90, skids to -1.5 by 104; crouch 104-116; dash-cut to +1.0 118-124; follow-through; runs to 2.5 164-188; clash at KE5 190, lock to 204; the exchange on the ground (round W): the block at KA1 228; the raised guard at KA2 262; its cut on hers at KA3 286; lock at KA4 298-304; pushed off 304-310, backs off home 311-328, rises; sword lowered 380-400; left hand half raised 566-584, lowered 590-606; nod 860; stands to 1372',
    her: [[0, [0, 0, 4.8]], [22, [0, 0, 5.2]], [50, [0, 0, 5.2]], [54, [0, 0, 3.5]], [80, [0, 0, 3.5]], [86, [0, 0, 6.6]], [116, [0, 0, 6.6]], [136, [0, 0, 11]], [150, [0, 0, 11]], [188, [0, 0, 4.75]], [254, [0, 0, 4.75]], [262, [0, 0, 4.35]], [266, [0, 0, 4.35]], [274, [0, 0, 4.75]], [304, [0, 0, 4.75]], [310, [0, 0, 5.3]], [314, [0, 0, 5.3]], [334, [0, 0, 9]]]}),
  mk('coda', 120, coda, {grip: 'right hand, sword low', beats: 'idle; the right forearm lifts a little 44-56, back by 70', her: [[0, [0, 0, 4.5]]]}),
];
