// The cutscene actor's 5 clips (lane H3; tools/dev/plan/combat/hr_design.md §3 shot tables, §4.2, §4.3), as channel tracks for
// tools/player_motion/cine/lib.mjs. The player plays Eve's part of the reference video (video_notes.md §2.3-§2.6): walking in
// and standing in CS0; the blade lock, the shove, the hit and the knee in CS1; the deflect, the grab, the hilt strike, the two
// cuts, the throw and the kick in the repel; the ground and aerial duel of the ending; in `last`, right before the ending, the
// parry, the ring of her shadows, her own scabbard as the trap for her thrust, the one cut, and the sheathed sword thrown back to
// her. The clips run on the sequence clock (`#sq hr` -> `#cavT cine`), so every tick below is a tick of §3's tables. Positions are
// ST(r, u, f): r to the actor's right, u up, f forward (toward her); the stage origin is the avatar's feet.
//
// Everything a sequence or her clip relies on is data here: LIMIT (api.ACTOR_LIMIT), CONTACT (§4.3, the actor's side of each
// row), and per clip len / grip / beats / handback (the ticks at which he stands as the avatar stands in play: the first pose of the play rig's
// stance, which takes his place without a cut; READY with the sword in the hand, EASY with the sword on the back: tools/player_motion/avatar/
// moves.mjs) / back (from which tick on the sword is on his back) / two (two-hand spans) / slides (spans where the soles may drag) / steps
// (footfall ticks, for the step sounds) / her (where the shot table puts her feet: the sheets' stand-in post, nothing else).
import fs from 'node:fs';
import {REST, SWORD, SK, HIP_Y, Tracks, solve, frames, points, shoulders, groundHip, A, rot} from './lib.mjs';
import {q as quat, mul as qmul} from '../../mboss_rig_math.mjs';
import {READY as PLAY_READY, EASY as PLAY_EASY} from '../avatar/moves.mjs';

export const LIMIT = {fwd: 2.5, back: 1.5, side: 1.5, cs0_back: 6.0, ending_back: 6.0, ending_fwd: 6.6, last_fwd: 10.2, air: 7.0};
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
  K1: [0, 1.45, .95], KR: [0, 1.55, .65], KW: [.15, 1.95, .85], KH: [0, 2.20, 1.10], KS: [.20, 1.50, 1.60], KK: [-.02, 1.24, 1.84],
  KE2: [0, 1.5, 2.2], KL2: [.14, 1.64, 2.3], KL3: [-.1, 1.42, 2.14], KL4: [.1, 1.3, 2.26], KL5: [0, 1.52, 2.2], KE5: [0, 1.5, 3.45],
  KA1: [0, 7.95, 3.5], KA2: [0, 8.35, 3.3], KA3: [0, 7.75, 3.5], KA4: [0, 8.0, 3.45], KA5: [.05, 7.9, 3.45],
  KF1: [0, 1.55, 10.65], KF5: [.10, 1.30, 1.60], KF6: [0, 1.0, .35],
};
export const CONTACT = {
  K1: {clip: 'cs1', ticks: [10, 30], p: K.K1, what: 'blade', tol: .08},
  KR: {clip: 'repel', ticks: [0, 26], p: K.KR, what: 'blade', tol: .08},
  KW: {clip: 'repel', ticks: [36, 48], p: K.KW, what: 'hand_l', tol: .12},
  KH: {clip: 'repel', ticks: [49, 49], p: K.KH, what: 'hilt', tol: .12},
  KS: {clip: 'repel', ticks: [70, 78], p: K.KS, what: 'under', point: 'shoulder_r', r: .25, below: [.08, .40], tol: .001},
  KK: {clip: 'repel', ticks: [129, 129], p: K.KK, what: 'foot_r', tol: .12},
  KE2: {clip: 'ending', ticks: [56, 58], p: K.KE2, what: 'blade', tol: .08},
  KL2: {clip: 'ending', ticks: [62, 63], p: K.KL2, what: 'blade', tol: .08},
  KL3: {clip: 'ending', ticks: [70, 71], p: K.KL3, what: 'blade', tol: .08},
  KL4: {clip: 'ending', ticks: [74, 74], p: K.KL4, what: 'blade', tol: .08},
  KL5: {clip: 'ending', ticks: [77, 80], p: K.KL5, what: 'blade', tol: .08},
  KE5: {clip: 'ending', ticks: [190, 204], p: K.KE5, what: 'blade', tol: .08},
  KA1: {clip: 'ending', ticks: [228, 230], p: K.KA1, what: 'blade', tol: .08},
  KA5: {clip: 'ending', ticks: [248, 249], p: K.KA5, what: 'blade', tol: .08},
  KA2: {clip: 'ending', ticks: [262, 264], p: K.KA2, what: 'blade', tol: .08},
  KA3: {clip: 'ending', ticks: [286, 288], p: K.KA3, what: 'blade', tol: .08},
  KA4: {clip: 'ending', ticks: [298, 304], p: K.KA4, what: 'blade', tol: .08},
  KF1: {clip: 'last', ticks: [0, 4], p: K.KF1, what: 'blade', tol: .08},
  KF5: {clip: 'last', ticks: [97, 97], p: K.KF5, what: 'blade', tol: .08},
  KF6: {clip: 'last', ticks: [79, 94], p: K.KF6, what: 'hand_l', tol: .03},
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
  {id: 'KK.kick', clip: 'repel', t0: 129, t1: 129, her: 'hat_crown', actor: 'foot_r', tol: .2},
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
// how he stands in the scenes: facing her, the arms down, the sword low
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
// Into the ready stance of play (the left foot leads, the sword at the right hip): the right foot goes back, the left one forward, the body turns over them; he stands
// in it from t1 on. The sword is held in space (ws 1) from t0.
function toPlay(tr, t0, t1, {lift = .06} = {}) {
  const a = Math.round(t0 + (t1 - t0) * .08), b = Math.round(t0 + (t1 - t0) * .52), c = Math.round(t0 + (t1 - t0) * .46), d = Math.round(t0 + (t1 - t0) * .92);
  step(tr, 'R', a, b, [PLAY_READY.fR[0], PLAY_READY.fR[2]], lift);
  step(tr, 'L', c, d, [PLAY_READY.fL[0], PLAY_READY.fL[2]], lift);
  const {fR, fL, ...rest} = PLAY_READY;
  tr.mv(t0, t1, {...rest, root: O, wL: 0, two: 0, wl: 0, br: 0}, 'io');
}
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
// cs0: 1930 t (§3.1). Stands at f -6.0 under the arrival blindness; walks from 15 on (0.055 b/t; a 20-tick cycle) and is set back once, in step, at the
// picture cut 150 (from f 1.4 to -4.95: behind the lens of I1 the way is longer than the arena's); at the mark 240, stands still by 258; idle to 929; once
// more from f -1.6 to the mark 944-973 (I10: past the lens into the picture), lifts the head toward her 978-990, the weight forward 984-994; idle to
// 1686; the head follows her leap 1691-1730, a guarded half step back 1722-1731 (f -0.3); raises the sword into a middle guard 1734-1754; steps forward to the
// mark 1862-1872 (behind the lens); into the ready stance of play 1906-1922.
const CS0_V = .055, CS0_CUT = 150, CS0_END = 240;
const CS0_ROOT = t => (t < CS0_CUT ? -6 + CS0_V * (Math.max(15, t) - 15) : -CS0_V * Math.max(0, CS0_END - t));
const CS0_PLANTS = Array.from({length: 23}, (_, k) => 20 + 10 * k).map(t => (t === CS0_CUT ? t - 1 : t));       // the foot of the cut is down a tick before it
function cs0(tr) {
  const half = 5 * CS0_V, foot = (side, f) => ({['f' + side]: [side === 'R' ? .11 : -.11, 0, f]});
  pose(tr, 0, {...standAt([0, 0, -6]), head: [-4, 0, 0], br: 1});
  tr.hold(15, 'root'); tr.at(CS0_CUT - 1, {root: [0, 0, CS0_ROOT(CS0_CUT - 1)]}, 'l');
  tr.at(CS0_CUT, {root: [0, 0, CS0_ROOT(CS0_CUT)]}, 'l').at(CS0_END, {root: O}, 'l');
  const before = CS0_ROOT(CS0_CUT - 1) + CS0_V;                                                            // where the cut finds him
  CS0_PLANTS.forEach((T, i) => {
    const side = i % 2 ? 'R' : 'L', last = T === CS0_END, t0 = i ? T - (T === CS0_CUT - 1 ? 9 : 10) : 15;
    step(tr, side, t0, T, last ? [-.125, 0] : [side === 'R' ? .11 : -.11, (T === CS0_CUT - 1 ? before : CS0_ROOT(T)) + half], i ? .1 : .07);
    if (T === CS0_CUT - 1) { tr.hold(T, 'fL', 'fR'); tr.at(CS0_CUT, {...foot('R', CS0_ROOT(CS0_CUT) + half), ...foot('L', CS0_ROOT(CS0_CUT) - half)}, 'l'); }
  });
  step(tr, 'R', CS0_END - 1, CS0_END + 7, [.125, 0], .07);
  tr.hold(15, 'hip', 'tor', 'aL', 'aR', 'head');
  const walk = (t, w, a, x0) => tr.at(t, {hip: [-.025 * Math.sin(a) * w, -(.0625 + .0175 * Math.cos(2 * a)) * w, 0], tor: [-3 * w, -5 * Math.cos(a) * w, 0],
    aL: [3 - 15 * Math.cos(a) * w, 0, 7, 9 + 8 * w], aR: [8 + 5 * Math.cos(a) * w, 0, -7, 14], head: [x0 + 3 * w, 5 * Math.cos(a) * w, 0]}, 'l');
  for (let t = 16; t <= CS0_END + 4; t += 2) walk(t, Math.min(1, (t - 15) / 5, (CS0_END + 6 - t) / 8), 2 * Math.PI * (t - 20) / 20, -4);
  tr.at(252, {hip: [0, 0, 0], tor: [0, 0, 0], aL: ARM.lowL, aR: ARM.lowR, head: [1, 0, 0]}, 'o');
  tr.at(258, {head: [-3, 0, 0]}, 'io');
  // 930-973 (nobody sees the guest from 786 on) back to f -1.6, and from 944 on the last steps into the picture of I10, past the lens
  const f1 = -1.6, w1 = t => [0, 0, f1 - f1 * Math.max(0, Math.min(1, (t - 944) / 29))];
  tr.hold(929, 'root', 'fL', 'fR', 'hip', 'tor', 'aL', 'aR', 'head'); tr.at(930, {root: [0, 0, f1], fL: [-.125, 0, f1], fR: [.125, 0, f1]}, 'l');
  tr.hold(944, 'root', 'hip', 'tor', 'aL', 'aR', 'head'); tr.at(973, {root: O}, 'l');
  step(tr, 'L', 944, 951, [-.11, w1(951)[2] + .27], .08); step(tr, 'R', 950, 961, [.11, w1(961)[2] + .27], .1); step(tr, 'L', 960, 971, [-.12, .05], .1); step(tr, 'R', 970, 979, [.125, 0], .07);
  for (let t = 946; t <= 978; t += 2) walk(t, Math.min(1, (t - 944) / 4, (980 - t) / 8), 2 * Math.PI * (t - 951) / 20, -3);
  tr.at(982, {hip: O, tor: O, aL: ARM.lowL, aR: ARM.lowR}, 'o');
  // 978-994 the guest looks up at her; the weight comes forward with a half step
  tr.hold(978, 'head'); tr.at(990, {head: [4, 0, 0]}, 'io');
  step(tr, 'L', 984, 992, [-.125, .14], .05);
  tr.mv(984, 994, {hip: [0, -.012, .06], tor: [-3, 0, 0]}, 'io');
  // 1688-1730 the head follows her leap (10 b high); 1722-1731 a guarded half step back
  tr.mv(1686, 1691, {wl: 1, look: [0, 1.7, 13.5]}, 'io');
  tr.at(1698, {look: [0, 7.5, 12.2]}, 'o'); tr.at(1710, {look: [0, 11.0, 10.0]}, 'io'); tr.at(1730, {look: [0, 1.0, 6.5]}, 'i'); tr.at(1754, {look: [0, 1.6, 6.5]}, 'io');
  const R1 = [0, 0, -.3], g = readyAt(R1, {drop: .05, yaw: -10});
  tr.mv(1722, 1730, {root: R1}, 'io');
  step(tr, 'L', 1722, 1727, [g.fL[0], g.fL[2]], .06);
  step(tr, 'R', 1727, 1731, [g.fR[0], g.fR[2]], .04);
  tr.mv(1722, 1731, {hip: g.hip, rot: g.rot, tor: [-4, 4, 0], kR: g.kR, kL: g.kL}, 'io');
  // 1734-1754 the sword comes up into a middle guard
  toIK(tr, 1734, 2);
  tr.mv(1736, 1754, {hR: g.hR, bd: g.bd, bn: g.bn, pR: g.pR, aL: ARM.balL, tor: g.tor, br: .4}, 'io');
  // 1862-1872 steps forward to the mark, the guard held
  const g0 = readyAt(O, {drop: .05, yaw: -10});
  tr.mv(1862, 1872, {root: O, hR: g0.hR}, 'io');
  step(tr, 'R', 1862, 1867, [g0.fR[0], g0.fR[2]], .08);
  step(tr, 'L', 1867, 1872, [g0.fL[0], g0.fL[2]], .08);
  // 1906-1922 into the ready stance of play, still from there on
  toPlay(tr, 1906, 1922);
}

// ============================================================================================================================
// cs1: 755 t (§3.2). ready 0-6; guard up 6-10; the cut on the blade at K1 at 10 (two hands, the knees and elbows give 10-14);
// lock 10-30, pushing 24-30; the shove 30-34; slides back 34-44 (f -1.2), the feet dragging; recovers, steps forward 60-82;
// into a crouch, rises 86-114, stands to 375; the flick that refuses the offer 379-419; at 676, off screen, stands with the feet apart and the
// sword low (the field shot), held to 737; two short steps into the idle, at 755.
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
  // 377-419 the offer refused: a breath in, the shoulder drops back (377-385, the blade drawn level across the body), one flick up past the
  // face (386-393, the point from her side over to the other), the arm runs on (396) and comes down easily, the chin up
  tr.mv(375, 384, {tor: [-3, 13, 0], head: [4, -12, 0]}, 'io');
  toIK(tr, 377, 2);
  const f0 = {hR: [.30, .99, .37], bd: norm([-.92, -.24, .30]), bn: norm([0, 1, 0])}, f1 = {hR: [.37, 1.10, .33], bd: norm([.62, .77, -.14])};
  tr.mv(379, 386, {...f0, pR: [.8, -.6, -.2]}, 'io');
  sweep(tr, 386, 393, f0, f1, {ease: 'io', via: norm([-.18, .98, .10]), n: norm([0, .1, 1]), hvia: [.33, 1.15, .45]});
  tr.mv(386, 393, {tor: [0, -13, 0], head: [2, 11, 0]}, 'io');
  tr.at(397, {hR: [.42, 1.0, .24], bd: norm([.74, .62, -.26]), tor: [-1, -16, 0], head: [3, 13, 0]}, 'o');
  toIdleArms(tr, 399, 419, O);
  tr.mv(399, 417, {tor: [0, 0, 0], head: [2, 0, 0]}, 'io'); tr.at(431, {head: [0, 0, 0]}, 'io');
  // 676 (off screen, behind the petal): stands with the feet apart, the back straight, the sword low; the cut at 685 goes past. 733-748 the sword comes up
  // and he steps into the ready stance of play, in which the fight goes on
  tr.hold(673, ...Object.keys(REST));
  tr.at(676, {fR: [.19, 0, .05], fL: [-.19, 0, -.05], tor: [-3, 0, 0], head: [-2, 0, 0], aR: [10, 0, -15, 16], aL: [6, 0, 16, 14], sw: SW_LOW}, 'l');
  tr.hold(731, ...Object.keys(REST));
  toIK(tr, 733, 3);
  toPlay(tr, 736, 749);
}

// ============================================================================================================================
// repel: 148 t (§3.4). The high guard at KR 0-4 (two hands, the knees bent); holds 4-22; heaves up 22-26; beats her blade
// aside 26-30; steps in (f +0.5) 30-36, the left hand seizes her sword wrist at KW 36 and holds it high 36-48; the hilt
// strike on her hat at KH 49 (a short hop: the crown is 2.2 b up); round X (x_brief ruling 3: a swordfighter's distance outside
// the grab / hilt / hook / throw / kick): lands and hops back out of her to f -0.7 50-52, the rising cut 56 and the level cut 62
// from a sword's reach, the level cut carrying it round her right side 1 b off (r -1.0) 62-66, behind her 67-68 (f 1.8); the
// right arm hooks her sword arm over the right shoulder 70-76 (KS on the shoulder); bends and throws 78-96, straightens and steps
// back to f .95 96-108 while she bounces up before it; the right knee comes up 108-118 and waits 118-127 (the slow moment), the kick at
// KK 129; back-flip to the mark 132-138, lands and rises into the ready stance of play by 143, still to 148. `{at:5}` shows ticks 0-129 only.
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
    const holdL = add(g, mulv(d, .05)), holdR = add(add(g, mulv(d, .22)), [0, .05, t > 94 ? -.03 * (t - 94) : 0]), wb = EZ.io(Math.min(1, (t - 78) / 4));
    const i = BEND.findIndex(([b]) => b >= t), [ta, ha, ra, da] = BEND[Math.max(0, i - 1)], [tb, hb, rb, db] = BEND[i], u = EZ.io((t - ta) / Math.max(1, tb - ta));
    const hip = mix(ha, hb, u), tor = mix(ra, rb, u), head = mix(da, db, u);
    const both = t >= 86 && t <= 91;
    const c = {...tr.sample(t), hR: holdR}, f = throwFit({...c, hip, tor, head}, both ? holdL : null, [arm.pelvis[t], arm.head[t]], arm.pelvis[t], {prev: xPrev, vars: ['hf', 'ty'], reach: .52});
    xPrev = f._x;
    // the left hand: 79-85 reaching for her wrist (on the line to it, within reach), 86-91 round it; 92-97 lets go (below)
    const sL = shoulders(f).L, toL = sub(holdL, sL), dl = Math.hypot(...toL), reachL = add(sL, mulv(toL, Math.min(1, .52 / dl)));
    tr.at(t, {hip: f.hip, tor: f.tor, head, hR: holdR, bd: norm(slerpDir(norm(slerpDir(bd78, out.bd, wb)), norm([.42, -.36, .84]), Math.max(0, t - 92) / 4)), bn: norm(slerpDir(bn78, out.bn, wb)),
      ...(t <= 91 ? {hL: both ? holdL : reachL} : {})}, 'l');
  }
  // the left hand lets go as she slides off in front (92-97, the arm's angles blended in); the right fist keeps its hook to 96
  tr.hold(91, 'wL', 'aL'); tr.at(92, {aL: [10, 0, 30, 70]}, 'l'); tr.at(98, {wL: 0}, 'io'); tr.at(102, {aL: ARM.balL}, 'io');
  // 96-108 the right fist comes up off her arm, the back straightens, two steps back off her as she bounces up (f 1.8 -> .95); the sword
  // goes down behind the right hip
  const A3 = [0, 0, .95], low3 = blade(add(A3, [.47, .88, -.2]), [.34, -.36, -.87], [0, .9, -.4]);
  tr.hold(98, 'root', 'fR', 'fL');
  tr.mv(98, 106, {root: A3}, 'io');
  step(tr, 'R', 98, 102, [.2, 1.28], .07);
  step(tr, 'L', 102, 106, [-.14, .96], .07);
  tr.at(102, {hip: [0, -.08, .02], tor: [-16, 4, 0], head: [18, -4, 0], hR: add([0, 0, 1.38], [.46, .95, .1]), bd: norm([.76, -.3, .3]), bn: [0, .8, .6], pR: REST.pR}, 'io');
  tr.at(108, {hip: [-.03, -.05, -.02], tor: [-2, 12, 0], head: [16, -8, 0], hR: low3.hR, bd: low3.bd, bn: low3.bn, aL: [40, 0, 26, 40]}, 'io');
  // 108-118 the right knee comes up before her, 118-127 it waits there while she hangs in the air (the slow moment: only a slow lean back),
  // 126-129 he lunges and the leg goes out against the crown of her hat at KK, the whole body behind it
  tr.hold(108, 'fR', 'kR');
  tr.at(118, {fR: [.12, .56, 1.2], kR: [.1, 1, .5], hip: [-.05, -.01, -.03], tor: [8, 16, 0], head: [6, -14, 0], hR: add(low3.hR, [.02, .04, -.06]), bd: norm([.4, -.24, -.88]), aL: [66, 0, 30, 56], wl: 0}, 'io', {fR: [0, .06, -.04]});
  tr.hold(118, 'root', 'kL');
  tr.at(127, {root: [0, 0, .9], fR: [.12, .6, 1.13], hip: [-.05, .0, -.05], tor: [12, 20, 0], head: [2, -18, 0], hR: add(low3.hR, [.04, .08, -.12]), bd: norm([.44, -.16, -.88]), aL: [74, 0, 30, 66]}, 'io');
  step(tr, 'L', 126, 128, [-.12, 1.2], .05);
  tr.at(129, {root: [0, 0, 1.22], fR: add(K.KK, [0, 0, 0]), kR: [.2, .5, 1], hip: [-.04, -.03, .14], tor: [22, -14, 0], head: [-8, 6, 0], hR: add(A3, [.6, 1.0, .2]), bd: norm([.72, .1, -.68]), aL: [-34, 0, 36, 30]}, 'i');
  // 129-132 the leg comes back under; 132-137 the back-flip to the mark; lands with the feet of the ready stance, low, and rises into it
  tr.hold(129, 'root', 'fL');
  tr.at(132, {fR: [.14, 0, 1.2], kR: REST.kR, hip: [0, -.2, -.06], tor: [-20, 0, 0], head: [10, 0, 0], hR: add(A3, [.44, .8, .2]), bd: norm([.3, -.2, .93]), aL: [10, 0, 20, 40]}, 'io', {fR: [0, .12, 0]});
  toFK(tr, 130, [6, 0, -80, 12], [180, 0, 0]);
  tr.hold(132, 'root', 'rot', 'lfR', 'lfL', 'lR', 'lL', 'fL', 'kL');
  tr.at(133, {lfR: 1, lfL: 1, lR: [40, 0, -4, 70], lL: [40, 0, 4, 70], hip: [0, .2, -.06], tor: [-10, 0, 0], aL: [20, 0, 24, 60]}, 'l');
  tr.at(135.5, {hip: [0, .8, 0]}, 'o');
  tr.at(135, {lR: [80, 0, -6, 108], lL: [80, 0, 6, 108], tor: [-26, 0, 0], head: [-6, 0, 0]}, 'l');
  tr.at(138, {root: O, rot: [360, 0, 0], hip: [0, -.09, -.08], lR: [50, 0, -4, 78], lL: [50, 0, 4, 78], tor: [-22, 0, 0], head: [8, 0, 0]}, 'l');
  tr.at(138, {fR: PLAY_READY.fR, fL: PLAY_READY.fL, kL: PLAY_READY.kL, kR: PLAY_READY.kR});
  tr.hold(138, 'lfR', 'lfL', 'aR', 'sw', 'aL');
  tr.at(139, {lfR: 0, lfL: 0, rot: [360, 9, 0], hip: [0, -.15, -.05], tor: [-18, 2, 0], head: [10, -9, 0], aR: [14, 0, -56, 24], sw: [-138, 0, 0], aL: [12, 0, 26, 30]}, 'l');
  toIK(tr, 139, 1);
  { const {fR, fL, rot: r_, ...rest} = PLAY_READY; tr.mv(140, 143, {...rest, rot: [360 + r_[0], r_[1], r_[2]], wL: 0, two: 0, wl: 0, br: 0}, 'o'); }
}

// a picture cut at tick T (the clip's `cuts`): every channel holds what it has until T - 1 and starts anew from p at T
const snap = (tr, T, p) => { tr.hold(T - 1, ...Object.keys(REST)); tr.at(T, {...REST, ...p}, 'l'); };
// the body in the air: the pelvis at the stage point P, pitched / turned / rolled by rot; the legs by their angles
const airAt = (P, rot, x = {}) => ({root: [P[0], P[1] - HIP_Y, P[2]], hip: [0, 0, 0], rot, lfR: 1, lfL: 1, wl: 0, two: 0, wL: 0, br: 0, ...x});
// the right hand's targets of the ticks t0 .. t1 brought within the arm's reach of the shoulder (the body moves away under a hand that glides
// on keys of its own): the channel gets a key on each of these ticks
const reachR = (tr, t0, t1, far = .58) => {
  const ks = tr.k.hR, out = [];
  for (let t = t0; t <= t1; t++) { const c = tr.sample(t), S = shoulders(c).R, d = sub(c.hR, S), n = Math.hypot(...d); out.push({t, v: n > far ? add(S, mulv(d, far / n)) : [...c.hR], e: 'l'}); }
  tr.k.hR = [...ks.filter(k => k.t < t0), ...out, ...ks.filter(k => k.t > t1)];
};
// the run of the charge from tick t0 (the root at f0) to t1, RUN_V a tick: a step every four ticks, the body thrown forward, the blade trailing
// (every tick). STRIDE: a foot's place under him, [forward, up]: it stands on its spot for two ticks (the ground passes under it at RUN_V), then
// swings through (the same as hers: scarlet_cine.mjs); the right one comes down at t % 8 = 0, so it is the front foot of the coil at 174.
// from = the tick of a picture cut in view: the snap there takes the pose of t0 = from + 2, as the next key goes out two ticks after a snap (no
// leap to make up for them)
const RUN_V = .4, STRIDE = [[.32, 0], [-.08, 0], [-.48, .02], [-.66, .3], [-.42, .46], [.02, .42], [.4, .34], [.52, .16]];
function sprint(tr, t0, t1, f0, from = t0) {
  for (let t = from; t <= t1; t++) {
    const n = Math.max(t, t0), f = f0 + RUN_V * (n - t0), R = STRIDE[n % 8], L = STRIDE[(n + 4) % 8], s = Math.cos((n % 8 + .6) / 4 * Math.PI);      // s = 1: the right leg in front
    const hilt = [.44, .7 - .03 * s * s, f - .22 - .05 * s];
    tr.at(t, {root: [0, 0, f], hip: [0, -.13 - .04 * s * s, 0], rot: [-32, 0, 0], tor: [-14, 8 * s, 0], head: [34, -4 * s, 0], lfR: 0, lfL: 0, fR: [.1, R[1], f + R[0]], fL: [-.1, L[1], f + L[0]], kR: REST.kR, kL: REST.kL,
      aL: [-10 + 46 * s, 0, 16, 56], hR: hilt, bd: norm([.16, .06, -1]), bn: [1, 0, 0], wR: 1, ws: 1, pR: [.9, .3, -.4], two: 0, wL: 0, wl: 0}, 'l');
  }
}

// ============================================================================================================================
// ending: 1418 t. Opens under a full white with a place of its own (the ready stance at f 0.3). 12-24 she comes in with a low spinning cut:
// the actor drops under it and slips forward to f 1.3, the sword stretched back; 28-48 (very slow) up, the sword goes back over the right
// shoulder; 50-54 into her lunge; the five clashes KE2 56, KL2 62, KL3 70, KL4 74, KL5 77, pressed to 80; knocked away 80-93.
// 94 (picture cut) a backward cartwheel f 0 -> -4.9, 108-120 the slide on to -6.0, low, the blade high behind, 119-121 up into the run; 122-174 the charge: the low run at
// her (0.4 b/t), from 124 (picture cut 122) at f 1.4, set back out of the picture at 142 and 161; 174-180 the coil, 181-187 the burst (1.04 b/t with hers), the cut into the clash KE5 at 190;
// 206-306 the fight in the air, every shot a cut with a place of its own: thrown over backward 206-222, KA1 228 the block, KA5 248, KA2 262
// the guard over the head, 274-284 a turn, KA3 286 cut on cut, KA4 298-304 the upright lock; 306-338 thrown apart, down to f -1.5; crouched
// among the reeds to 378; 378 (cut) standing at the stage origin; 581-603 the sword held up overhead (it goes out at 593), the arm down by
// 619; 882-890 a nod; stands to 1418.
function ending(tr) {
  const O3 = [0, 0, .3], E1 = [0, 0, 1.3], key = k => K[k];
  // E1: the guard; the duck and the slip under the blade 14-24
  const r0 = readyAt(O3, {drop: .12, yaw: -16, hand: [.34, .96, .34], dir: [-.1, .5, .86]});
  tr.at(0, {...r0, look: [0, 1.4, 4.7], wl: .5});
  tr.at(10, {hip: add(r0.hip, [0, -.03, -.02])}, 'io');
  tr.hold(13, ...Object.keys(REST));
  const back = blade(add(E1, [.5, .86, -.62]), [.34, .16, -.93], [0, 1, 0]), duck = blade(add([0, 0, .8], [.5, .74, -.3]), [.5, .1, -.86], [0, 1, 0]);
  sweep(tr, 13, 18, r0, duck, {ease: 'io', via: norm([.9, .1, .3])});
  sweep(tr, 18, 24, duck, back, {ease: 'io'});
  tr.at(17, {hip: [.05, -.36, .1], rot: [-10, -20, 0], tor: [-34, 26, 6], head: [30, -10, 0], root: [0, 0, .5], aL: [40, 0, 30, 60], wl: 0}, 'io');
  tr.at(20, {hip: [.05, -.38, .12], rot: [-14, -14, 0], tor: [-40, 34, 4], head: [34, -18, 0], root: [0, 0, 1.0], aL: [70, 0, 34, 30]}, 'l');
  tr.at(24, {hip: [.03, -.28, .06], rot: [-8, -10, 0], tor: [-26, 30, 0], head: [22, -18, 0], root: E1, aL: [40, 0, 30, 50]}, 'o');
  step(tr, 'R', 13, 18, [.24, 1.18], .07); step(tr, 'L', 16, 22, [-.22, 1.0], .06);
  step(tr, 'R', 24, 30, [.24, 1.62], .05);
  tr.at(13, {kR: [.3, 0, 1], kL: [-.4, 0, 1]});
  // the slow beat 28-48: he comes up out of it, the sword drawn on over the right shoulder
  const cock = blade(add(E1, [.44, 1.4, -.04]), [.2, .5, -.84], [0, 1, 0]);
  tr.at(30, {hip: [.02, -.24, .04], tor: [-16, 26, 0], head: [12, -16, 0], rot: [0, -8, 0], aL: [20, 0, 30, 56]}, 'io');
  sweep(tr, 30, 49, back, cock, {ease: 'io', via: norm([.8, .5, -.4]), hvia: add(E1, [.62, 1.16, -.4])});
  tr.at(49, {hip: [.0, -.12, -.02], tor: [-2, 18, 0], head: [2, -12, 0], rot: [0, -6, 0], aL: [10, 0, 34, 50]}, 'io');
  tr.hold(49, 'fR', 'fL', 'root', 'kR', 'kL');
  // E2: the clashes (two hands from the first contact on). LX: the body fitted to a grip through K; between two contacts the blade comes back
  const base2 = {...REST, ...stance(E1, [.24, .34], [-.2, -.3], {drop: .1}), rot: [0, -6, 0], tor: [-12, 8, 0], head: [6, 4, 0], kR: [.3, 0, 1], kL: [-.4, 0, 1], ...ELBOWS_OUT, two: 1};
  const LX = (c, x = {}) => fit({...base2, ...c, ...ELBOWS_OUT, two: 1, ...x});
  const lk1 = lock(K.KE2), g1 = LX(lk1), g2 = LX(thru(K.KL2, [-.34, .3, .89], .68), {tor: [-10, -10, 0]}), g3 = LX(thru(K.KL3, [-.1, .8, .58], .66), {tor: [-16, 10, 0]}),
    g4 = LX(thru(K.KL4, [.34, .3, .89], .66), {tor: [-5, 14, 0], head: [4, 4, -4]}), g5 = LX(lock(K.KL5));
  const body = g => ({hip: g.hip, tor: g.tor, rot: g.rot, head: g.head});
  step(tr, 'L', 49, 54, [-.2, 1.0], .05); step(tr, 'R', 50, 54, [.24, 1.64], .05);
  sweep(tr, 50, 56, cock, g1, {ease: 'i', via: norm([.12, .95, .3]), hvia: add(E1, [.5, 1.4, .24])});
  tr.hold(50, 'two', 'pL', 'pR', 'hip', 'tor', 'rot', 'head', 'aL');
  tr.at(54, {two: 0}); tr.at(56, {...body(g1), two: 1, pL: ELBOWS_OUT.pL, pR: ELBOWS_OUT.pR}, 'i');
  const away = (c, dh, d) => ({hR: add(c.hR, dh), bd: norm(d), bn: c.bn});
  const beat = (t0, tm, t1, a, mid, b) => { tr.hold(t0, ...Object.keys(body(a))); sweep(tr, t0, tm, a, mid, {ease: 'o'}); sweep(tr, tm, t1, mid, b, {ease: 'i'}); tr.at(tm, {hip: add(b.hip, [0, -.03, -.06]), tor: add(b.tor, [8, 0, 0])}, 'io'); tr.at(t1, body(b), 'i'); };
  beat(58, 60, 62, g1, away(g1, [.15, .05, .0], [.42, .86, .3]), g2);
  beat(63, 66, 70, g2, away(g3, [.38, .14, -.05], [.62, .75, .12]), g3);
  beat(71, 72, 74, g3, away(g4, [-.02, .06, -.14], [.0, .9, .2]), g4);
  beat(74, 75, 77, g4, away(g5, [.05, .08, -.14], [.2, .9, .2]), g5);
  tr.at(80, {hip: add(g5.hip, [0, -.02, .02]), tor: add(g5.tor, [-3, 0, 0])}, 'io');
  tr.hold(80, ...Object.keys(REST));
  // knocked away 80-93: both feet off the ground, the chest thrown back
  tr.at(82, {two: 0, lfR: 1, lfL: 1, lR: [50, 0, -5, 40], lL: [20, 0, 5, 60]}, 'l');
  tr.at(84, {hip: [0, .16, -.1], tor: [14, 0, 0], rot: [10, -6, 0], head: [-10, 0, 0], aL: [70, 0, 50, 30], root: [0, 0, .5]}, 'l');
  carry(tr, 80, 93, sub(g5.hR, E1), [.44, 1.24, .1], 'io');
  tr.at(88, {bd: norm([.5, .8, -.1])}, 'io');
  tr.at(93, {root: [0, 0, -1.4], hip: [0, -.02, -.06], tor: [6, 0, 0], rot: [2, -10, 0], lR: [34, 0, -5, 60], lL: [44, 0, 5, 70]}, 'l');
  // E3 (cut 94): one turn backward over the hand 94-108 (seen from his right side), then the slide 108-120, low, the blade high behind him
  const WHEEL = t => { const u = (t - 94) / 14, a = 360 * u; return {root: [0, 0, -4.9 * u], hip: [0, .1 + .5 * Math.sin(Math.PI * u), 0], rot: [a, 0, 0], tor: [8 - 14 * u, 0, 0], head: [-10, 0, 0], lfR: 1, lfL: 1,
    lR: [40 * Math.cos(u * 6.28) + 10, 0, -10, 20 + 20 * u], lL: [-46 * Math.cos(u * 6.28) + 10, 0, 10, 24 + 30 * u], aL: [150 - 60 * u, 0, 20, 10], aR: [30 - 60 * u, 0, -84, 6], sw: [-176 - 60 * Math.max(0, u - .6) / .4, 0, 0], wR: 0, ws: 0, wL: 0, two: 0, wl: 0, br: 0}; };
  snap(tr, 94, WHEEL(94));
  for (let t = 95; t <= 108; t++) tr.at(t, WHEEL(t), 'l');
  const S1 = [0, 0, -4.9], S2 = [0, 0, -6.0], low = stance(S1, [.3, .52], [-.26, -.42], {drop: .3}), high = blade(add(S1, [.5, 1.34, -.5]), [.16, .72, -.68], [0, 1, 0]);
  tr.at(109, {rot: [360, 0, 0], lfR: 1, lfL: 1, hip: [0, -.08, 0]}, 'l'); tr.at(110, {rot: [0, 0, 0]}, 'l');
  tr.at(109, {fR: low.fR, fL: low.fL, kR: [.4, 0, 1], kL: [-.5, 0, .6], hR: high.hR, bd: high.bd, bn: high.bn}, 'l');
  tr.at(111, {lfR: 0, lfL: 0, wR: 1, ws: 1, hip: [.0, -.32, .02], tor: [-34, 24, 0], head: [30, -20, 0], aL: [58, 0, 30, 14]}, 'o');
  for (const [t, f] of [[108, 0], [112, -.6], [116, -.95], [119, -1.1]]) tr.at(t, {...(t > 108 ? {root: [0, 0, -4.9 + f], fR: add(low.fR, [0, 0, f]), fL: add(low.fL, [0, 0, f]), hR: add(high.hR, [0, 0, f])} : {})}, 'l');
  tr.at(118, {hip: [0, -.36, .04], tor: [-40, 20, 0], head: [34, -16, 0]}, 'io');
  // out of the slide into the run in the last two ticks before the cut 122. The charge 122-174: low, the blade trailing, in three stretches (seq.py
  // ACTOR_RUNS): he is in the picture 122-131, 145-157 and from 169 on
  tr.hold(119, ...Object.keys(REST)); sprint(tr, 121, 121, -5.7);
  sprint(tr, 124, 133, 1.4, 122);
  tr.hold(141, ...Object.keys(REST)); sprint(tr, 142, 158, -6.0);
  tr.hold(160, ...Object.keys(REST)); sprint(tr, 161, 172, -5.2);
  // E4: the coil 174-180, the burst, the hard stop on the right foot
  const E5b = [0, 0, 0], E6 = [0, 0, 2.5];
  const r5b = readyAt(E5b, {drop: .2, yaw: -16, hand: [.42, .8, .02], dir: [.5, .05, -.86]}), coil = blade(add(E5b, [.4, .8, -.04]), [.5, .05, -.86], [0, 1, 0]);
  tr.at(174, {...r5b, lfR: 0, lfL: 0, hR: coil.hR, bd: coil.bd, bn: coil.bn, wl: 0, tor: [-22, 14, 0], head: [18, 0, 0], aL: [30, 0, 24, 60]}, 'l');
  tr.at(E4T.dash - 1, {hip: add(r5b.hip, [0, -.1, -.1]), tor: [-34, 24, 0], head: [26, -8, 0], aL: [44, 0, 18, 70]}, 'i');
  tr.hold(E4T.dash - 1, 'fR', 'fL', 'lfR', 'lfL', 'hR', 'bd', 'bn');
  tr.hold(E4T.dash, 'root');
  tr.at(E4T.stop, {root: E6}, 'l');
  tr.at(E4T.dash, {lfR: 1, lfL: 1, lR: [62, 0, -6, 62], lL: [-44, 0, 6, 48], hip: [0, -.04, -.02], tor: [-34, 24, 0], head: [26, -10, 0], aL: [10, 0, 30, 50]}, 'l');
  tr.at(E4T.dash + 3, {hip: [0, .3, .04], aL: [-30, 0, 44, 26]}, 'l');
  tr.at(E4T.stop - 2, {lR: [56, 0, -6, 50], lL: [-50, 0, 6, 32], hip: [0, .16, .1], tor: [-20, 10, 0], head: [16, 0, 0]}, 'l');
  const land6 = stance(E6, [.24, .34], [-.2, -.46], {drop: .2, yaw: 0});
  tr.at(E4T.stop - 1, {fR: land6.fR, fL: land6.fL, kR: [.2, 0, 1], kL: [-.5, 0, .8]});
  tr.hold(E4T.stop - 1, 'lfR', 'lfL', 'hip');
  tr.at(E4T.stop, {lfR: 0, lfL: 0, hip: [.02, -.2, -.06], tor: [-10, 4, 0], head: [8, 4, 0], aL: [10, 0, 30, 40]}, 'o');
  // the blade comes up over the right shoulder in the last ticks of the dash, down through the stop into the clash at KE5 (two hands), lock to 205
  const lk5 = lock(K.KE5), up5 = blade(add(E6, [.56, 1.6, -.1]), [.3, .85, -.42], [1, 0, 0]), r5 = readyAt(E6);
  sweep(tr, E4T.dash, E4T.stop, coil, up5, {ease: 'l'});
  const mid5 = blade(add(E6, [.52, 1.62, .38]), [-.1, .95, .3], [1, 0, 0]);
  sweep(tr, E4T.stop, 189, up5, mid5, {ease: 'i'});
  sweep(tr, 189, 190, mid5, lk5, {ease: 'l'});
  const l5 = fit({...r5, root: E6, ...feet(E6, [.24, .34], [-.2, -.46]), ...lk5, two: 1, rot: [0, -6, 0], tor: [-12, 8, 0], hip: [.05, -.1, .02], head: [6, 4, 0], wl: 0});
  tr.hold(E4T.stop, 'two', 'rot', 'wl', 'pL', 'pR');
  tr.at(190, {hip: l5.hip, rot: l5.rot, tor: l5.tor, head: l5.head, two: 1, wl: 0, aL: ARM.balL, pL: ELBOWS_OUT.pL, pR: ELBOWS_OUT.pR}, 'i');
  tr.hold(192, ...Object.keys(REST));      // the freeze: both figures still for two ticks on the contact
  tr.at(198, {hip: add(l5.hip, [0, -.06, -.03])}, 'io');
  tr.at(205, {hip: add(l5.hip, [0, -.12, -.02])}, 'io');
  // ---- E6 206-306, in the air (u about 6.5-8.5): each shot its own place (snap), its own drift and turn. SKYC: a pose fitted to a contact
  const ARMS = {aL: [-20, 0, 60, 40], aR: [10, 0, -50, 30], pR: [.8, -.4, .2], pL: [-.8, -.4, .2]};
  const LG = (a, ka, b, kb) => ({lR: [a, 0, -8, ka], lL: [b, 0, 8, kb]});
  const SKYC = (P, rot, c, x = {}, o = {}) => { const g = fit({...REST, ...airAt(P, rot), ...ARMS, ...c, ...x}, {two: false, reach: .55, ...o}); return g; };
  const fly = (t0, t1, a, b, ease = 'l') => { for (let t = t0 + 1; t <= t1; t++) { const u = EZ[ease]((t - t0) / (t1 - t0)), o = {}; for (const ch of ['root', 'rot', 'tor', 'head', 'lR', 'lL', 'aL', 'hip']) if (a[ch] && b[ch]) o[ch] = mix(a[ch], b[ch], u); tr.at(t, o, 'l'); } };
  // 2 (206): thrown over backward right before the lens, the sword arm flung out
  { const a = {...airAt([.6, 7.3, 2.95], [6, 14, 6]), ...ARMS, tor: [10, 0, 0], head: [-8, 0, 0], ...LG(60, 50, 20, 70), aL: [100, 0, 50, 20], aR: [70, 0, -60, 20], sw: [-116, 0, 0], wR: 0, ws: 0},
      b = {...airAt([.56, 7.62, 2.55], [126, 26, 20]), tor: [16, 0, 0], head: [-20, 0, 0], ...LG(74, 70, 10, 40), aL: [150, 0, 70, 24]};
    snap(tr, 206, a); fly(206, 221, a, b, 'o'); tr.hold(206, 'aR', 'sw'); tr.at(221, {aR: [140, 0, -70, 20], sw: [-124, 0, 0]}, 'io'); }
  // 3 (222), from the side: the block at KA1 228-230, thrown round by it
  { const c = thru(K.KA1, [-.36, .5, .79], .62, [-1, 0, 0]), g = SKYC([0, 7.62, 2.55], [-14, 10, 4], c), w = {...airAt([0, 7.42, 2.2], [-4, -6, 12]), ...ARMS, tor: [-4, -16, 0], head: [6, 14, 0], ...LG(50, 60, -10, 50), ...blade([.34, 7.66, 2.72], [-.1, .9, .4], [1, 0, 0])};
    snap(tr, 222, w); tr.hold(222, 'hR', 'bd', 'bn');
    fly(222, 228, w, {...g, ...LG(36, 40, -34, 40), head: [4, 0, 0]}, 'i'); sweep(tr, 222, 228, w, c, {ease: 'i'}); tr.hold(230, ...Object.keys(REST));
    fly(230, 239, {...g, ...LG(36, 40, -34, 40), head: [4, 0, 0]}, {...airAt([-.1, 7.5, 1.98], [30, -30, -24]), tor: [8, -20, 0], head: [-6, 20, 0], ...LG(70, 60, 10, 30), aL: [80, 0, 70, 30]}, 'o');
    sweep(tr, 230, 239, c, blade([.3, 7.86, 2.36], [.5, .8, .1], [1, 0, 0]), {ease: 'o'}); }
  // 4 (240), from above: KA5 248
  { const c = thru(K.KA5, [-.5, .42, .76], .62, [-1, 0, 0]), g = SKYC([-.05, 7.55, 2.5], [-10, 12, -6], c), w = {...airAt([-.3, 7.2, 1.95], [10, 34, -26]), ...ARMS, tor: [0, 24, 0], head: [0, -20, 0], ...LG(60, 70, 0, 40), ...blade([.24, 7.4, 1.95], [.8, .3, -.4], [0, 0, 1])};
    snap(tr, 240, w); fly(240, 248, w, {...g, ...LG(20, 40, -30, 50)}, 'i'); sweep(tr, 240, 248, w, c, {ease: 'i', via: norm([.6, .3, .7])}); tr.hold(249, ...Object.keys(REST));
    fly(249, 255, {...g, ...LG(20, 40, -30, 50)}, {...airAt([.24, 7.4, 2.2], [14, -20, 18]), tor: [6, -20, 0], head: [-4, 16, 0], ...LG(60, 50, 6, 40), aL: [60, 0, 60, 30]}, 'o'); sweep(tr, 249, 255, c, blade([.44, 7.7, 2.5], [.4, .8, .3], [1, 0, 0]), {ease: 'o'}); }
  // 5 (256), from below: the guard over the head at KA2 262-264
  { const c = blade(add(K.KA2, [.42, -.03, -.1]), [-1, .05, .2], [0, 1, 0]), g = SKYC([.02, 7.42, 2.78], [-4, 0, 0], c, {}, {reach: .57}), w = {...airAt([-.1, 7.18, 2.5], [-8, -16, 14]), ...ARMS, tor: [-4, -10, 0], head: [14, 10, 0], ...LG(34, 60, -30, 40), ...blade([.4, 7.5, 2.8], [.3, .8, .4], [1, 0, 0])};
    snap(tr, 256, w); fly(256, 262, w, {...g, ...LG(44, 60, -24, 50), head: [20, 0, 0], aL: [120, 0, 40, 50]}, 'io'); sweep(tr, 256, 261, w, c, {ease: 'io'}); tr.hold(264, ...Object.keys(REST));
    fly(264, 273, {...g, ...LG(44, 60, -24, 50), head: [20, 0, 0], aL: [120, 0, 40, 50]}, {...airAt([-.3, 6.9, 2.4], [34, 26, -24]), tor: [12, 14, 0], head: [0, -10, 0], ...LG(80, 60, 30, 70), aL: [100, 0, 70, 20]}, 'o'); sweep(tr, 264, 273, c, blade([.14, 7.3, 2.7], [-.2, .9, .3], [0, 1, 0]), {ease: 'o'}); }
  // 6 (274), small beyond her: one turn round himself 274-284 (slow at its end), the cut that meets hers at KA3 286-288
  { const c = thru(K.KA3, [-.5, -.12, .85], .62, [1, 0, 0]), g = SKYC([0, 7.36, 2.5], [-12, 8, 0], c), hi = {...airAt([.0, 7.5, 2.0], [-6, 30, -8]), tor: [4, 26, 0], head: [0, -26, 0], ...LG(50, 60, -10, 50), aL: [40, 0, 50, 50]};
    const w = {...hi, ...airAt([.05, 7.56, 1.9], [-6, -300, 10]), ...ARMS, ...hi.lR && LG(60, 80, 30, 80), ...blade([.4, 7.9, 1.8], [.4, .8, -.4], [1, 0, 0])};
    snap(tr, 274, w); fly(274, 283, w, hi, 'o'); tr.hold(274, 'hR', 'bd', 'bn');
    const up6 = blade([.42, 8.14, 1.96], [.3, .84, -.45], [1, 0, 0]);
    sweep(tr, 274, 283, w, up6, {ease: 'io'}); fly(283, 286, hi, {...g, ...LG(30, 40, -30, 40), head: [2, 0, 0]}, 'i'); sweep(tr, 283, 286, up6, c, {ease: 'i', via: norm([-.1, .8, .6])}); tr.hold(288, ...Object.keys(REST));
    fly(288, 291, {...g, ...LG(30, 40, -30, 40), head: [2, 0, 0]}, {...airAt([0, 7.4, 2.3], [-2, 6, -8]), tor: [-4, -10, 0], ...LG(40, 50, -20, 40)}, 'o'); sweep(tr, 288, 291, c, blade([.3, 7.7, 2.9], [-.2, .9, .3], [1, 0, 0]), {ease: 'o'}); }
  // 7 (292), from the side: the upright lock at KA4 298-305 (two hands), face to face
  { const c = {...thru(K.KA4, [-.05, .99, .1], .42, [0, 0, 1]), ...ELBOWS_OUT}, L7 = P => fit({...REST, ...airAt(P, [0, -8, 0]), ...ELBOWS_OUT, ...c, two: 1, tor: [13, 4, 12], head: [2, 4, -4]}, {two: true, reach: .585}), g = L7([.13, 7.2, 2.93]);   // (leaned to his right: her blade passes beside his head)
    const w = {...airAt([.04, 7.26, 2.62], [2, -10, -6]), ...ARMS, tor: [0, 0, 0], head: [2, 4, 0], ...LG(40, 50, -14, 40), ...blade([.24, 7.5, 3.1], [.1, .96, .2], [0, 0, 1])};
    snap(tr, 292, w); fly(292, 298, w, {...g, ...LG(30, 40, -30, 44)}, 'i'); sweep(tr, 292, 298, w, c, {ease: 'i'}); tr.hold(293, 'two', 'pL', 'pR'); tr.at(298, {two: 1, pL: ELBOWS_OUT.pL, pR: ELBOWS_OUT.pR}, 'i');
    for (let t = 299; t <= 305; t++) { const u = (t - 298) / 7; tr.at(t, {hip: add(g.hip, [0, -.03 * u, -.02 * u]), rot: add(g.rot, [-2 * u, 0, 7 * u]), lR: [30 + 10 * u, 0, -8, 40 + 20 * u], lL: [-30 - 8 * u, 0, 8, 44 + 10 * u]}, 'l'); } }
  // ---- E7 306-338 (cut): thrown apart; the fall is real (0.0123 b/t2): u 5.5 + .22 t - .0123 t2, f 2.4 -> -1.5, once over backward, the feet
  // under him from 330; 338 down, low; still among the reeds to 377
  { const y = t => Math.max(0, 5.5 + .22 * t - .012295 * t * t - .0), spin = t => 360 * EZ.io(Math.min(1, Math.max(0, (t - 2) / 26)));
    const P = t => ({root: [0, t >= 32 ? 0 : y(t), 2.4 - 3.9 * t / 32], hip: [0, .0, 0], rot: [t < 28 ? 10 + spin(t) * .97222 : 0, 0, 0]});
    snap(tr, 306, {...airAt([0, 6.27, 2.4], [10, 0, 0]), ...P(0), ...ARMS, tor: [12, 0, 0], head: [-10, 0, 0], ...LG(60, 30, 20, 60), aL: [110, 0, 60, 20], aR: [90, 0, -60, 16], sw: [-112, 0, 0], wR: 0, ws: 0});
    for (let t = 1; t <= 27; t++) tr.at(306 + t, P(t), 'l');
    tr.at(334, {...P(28), rot: [0, 0, 0]}, 'l'); for (let t = 29; t <= 32; t++) tr.at(306 + t, {root: P(t).root}, 'l');
    tr.at(314, {lR: [80, 0, -6, 90], lL: [80, 0, 6, 96], tor: [-20, 0, 0], head: [10, 0, 0], aL: [60, 0, 40, 70], aR: [40, 0, -40, 50]}, 'io');
    tr.hold(326, 'lR', 'lL', 'tor', 'head', 'aL', 'aR', 'sw'); tr.at(336, {lR: [38, 0, -7, 30], lL: [16, 0, 7, 24], tor: [-14, 0, 0], head: [12, 0, 0], aL: [70, 0, 60, 24], aR: [10, 0, -60, 24], sw: [-240, 0, 0]}, 'io');
    const B1 = [0, 0, -1.5], ld = stance(B1, [.26, .24], [-.24, -.3], {drop: .28}), hold = blade(add(B1, [.52, .62, -.1]), [.5, .1, -.86], [0, 1, 0]);
    tr.at(336, {fR: ld.fR, fL: ld.fL, kR: [.35, 0, 1], kL: [-.4, 0, 1]}); tr.hold(337, 'lfR', 'lfL', 'hip'); toIK(tr, 336, 2);
    tr.at(338, {lfR: 0, lfL: 0, hip: [0, -.16, 0]}, 'l'); tr.at(341, {hip: add(ld.hip, [0, -.06, 0]), tor: [-34, 6, 0], head: [28, -4, 0], hR: hold.hR, bd: hold.bd, bn: hold.bn, aL: [50, 0, 30, 20]}, 'o');
    tr.at(350, {hip: ld.hip, tor: [-28, 6, 0], head: [22, -4, 0]}, 'io'); tr.at(364, {tor: [-29, 6, 0], head: [24, -4, 0]}, 'io'); tr.at(377, {tor: [-28, 6, 0], head: [22, -4, 0]}, 'io'); }
  // 378 (cut) he stands at the stage origin as the avatar stands
  snap(tr, 378, {...IDLE_CHANNELS, br: 1});
  // 577-591 the right hand lifts the sword up overhead; it goes out at 593 (the sequence hides it and lights the place); 603-619 the arm comes
  // down, both hands empty from here on; 882-890 a nod
  tr.hold(577, 'aR', 'sw', 'aL', 'head', 'tor');
  tr.at(584, {aR: [96, 0, -16, 30], sw: [-104, 0, 0]}, 'io');
  tr.at(591, {aR: [168, 0, -10, 8], sw: [-150, 0, 0], head: [16, -8, 0], tor: [2, 0, 0], aL: [-4, 0, 9, 12]}, 'io');
  tr.hold(603, 'aR', 'head', 'tor', 'aL', 'sw');
  tr.at(619, {aR: ARM.lowR, sw: SW_LOW, head: [0, 0, 0], tor: [0, 0, 0], aL: ARM.lowL}, 'io');
  tr.mv(882, 886, {head: [-9, 0, 0]}, 'io'); tr.at(891, {head: [0, 0, 0]}, 'io');
  // from 1258 on the picture is hers: he comes to stand as the avatar stands with the sword on the back (SWORD_BACK), in which play goes on
  tr.mv(1262, 1282, {...PLAY_EASY, br: 1}, 'io');
  tr.mv(1386, 1418, {br: 0}, 'l');
  reachR(tr, 14, 305);
}

// ============================================================================================================================
// last: 140 t (§3.5), right before the ending and on its stage; 62, 98, 103 and 126 are cuts of the picture. In the heart of the
// flower (f 10): the parry at KF1 (the repel's first guard), the knees and the elbows give 2-5; her figure bursts against him: the
// jolt 7-9 throws the left hand off the hilt and turns the head aside, the guard again at 12. Eight shadows rise round him and he does
// not look about: the blade sinks 13-21, turned out to the side (from behind and from above it would hide behind him), quite still
// 22-33; 34-37 one sweep, faster and faster, up into the guard: the blade right over his head, under the eight points (held to 61, not
// seen). 62 in the moon behind her, upright, HER scabbard beside his head in his left hand (SCAB: its line); 64-68 it turns once round
// the hand and stops dead; still to 77. 78-79 he opens like a door, a quarter turn to his right and one step aside, the scabbard level
// before the belly, its mouth toward her (KF6): her point goes in. Like stone to 94, the knees give at 88 (her guard meets the mouth).
// 94-97 the door shuts: the hips first, he throws himself back and wrenches the hilt up out of her fingers, the left hand goes on
// round his front and back past his side, the blade comes from low behind up through her (KF5 at 97). 98-102 the end of the cut, held.
// 103 from behind: the blade sinks to 109, he looks at the sheathed sword 111, draws back 112-114, throws: it leaves the hand at 116,
// he follows through to 119. 126 the ending's tick 0 in every channel: the ending goes on with the same actor.
const HEART = [0, 0, 10];
// the channels of another clip at a tick (a shared pose is written once, in its own clip); the same pose somewhere else on the floor
const played = {};
const tickOf = (id, t) => {
  if (!played[id]) { const c = CLIPS.find(x => x.id === id); played[id] = new Tracks(c.len, c.start || IDLE_CHANNELS); c.build(played[id]); }
  return played[id].sample(t);
};
const moved = (c, d) => ({...c, ...Object.fromEntries(['root', 'fR', 'fL', 'hR', 'hL', 'look'].map(k => [k, add(c[k], d)]))});
// a vector turned a degrees about the upright axis (+ = to his right); a pose without the named channels (they have keys of their own)
const turned = (v, a) => { const s = Math.sin(a * Math.PI / 180), c = Math.cos(a * Math.PI / 180); return [v[0] * c + v[2] * s, v[1], v[2] * c - v[0] * s]; };
const but = (c, ...chs) => Object.fromEntries(Object.entries(c).filter(([k]) => !chs.includes(k)));
// the broad face of a blade that points along d turned to the sky, or half to the sky and half to the side (it shows from behind and from straight above)
const skyward = d => { d = norm(d); return norm(sub([0, 1, 0], mulv(d, d[1]))); };
const halfUp = d => { const u = skyward(d); return norm(sub(u, cross(norm(d), u))); };
// her scabbard in his left hand, 62-116 (from 94 with her sword in it): the direction from the mouth to the tail and the side of its edge
// (the cords). The fist holds it SCAB_HOLD behind the mouth: the line itself comes from the solved hand (scabbardLine)
const SCAB_HOLD = .30, UPRIGHT = [.06, .99, .05];
const spun = a => { const s = Math.sin(a * Math.PI / 180), c = Math.cos(a * Math.PI / 180); return [[UPRIGHT[0] * c + s, UPRIGHT[1] * c - .06 * s, .05 + .05 * Math.max(0, c)], [-c, s, 0]]; };
const SCAB = [[62, ...spun(0)], [63, ...spun(0)], [64, ...spun(-14)], [65, ...spun(76)], [66, ...spun(173)], [67, ...spun(270)], [68, ...spun(360)], [77, ...spun(0)],
  [78, [.80, .60, -.06], [-.60, .80, 0]], [79, [0, 0, -1], [0, 1, 0]], [94, [0, 0, -1], [0, 1, 0]],
  [95, [.72, -.66, -.19], [0, 1, 0]], [96, [.02, -.21, -.98], [0, .4, -.9]], [97, [-.21, -.29, -.93], [0, .95, -.3]],
  [98, [.12, -.28, -.95], [0, .96, -.28]], [102, [.12, -.28, -.95], [0, .96, -.28]],
  [103, [-.12, -.45, -.88], [0, .88, -.45]], [109, [-.12, -.45, -.88], [0, .88, -.45]], [111, [-.14, -.40, -.90], [0, .9, -.4]],
  [114, [-.10, -.26, -.96], [0, .96, -.26]], [115, [-.06, -.10, -.99], [0, .99, -.1]], [116, [-.04, -.30, -.95], [0, .95, -.3]]];
function last(tr) {
  const H = HEART, h = v => add(H, v), ALL = Object.keys(REST);
  // the parry 0-6: her weight presses the grip down and toward him, the blade stays on KF1
  const g0 = moved(tickOf('repel', 0), H), g4 = moved(tickOf('repel', 4), H), grip = add(g4.hR, [.01, -.05, -.04]);
  const give = {...g4, hR: grip, bd: norm(sub(K.KF1, grip))};
  pose(tr, 0, g0); tr.hold(2, ...ALL);
  pose(tr, 5, give, 'o');
  tr.at(6, {hip: add(g4.hip, [-.01, -.015, -.01]), head: [13, 0, 0], wL: 1}, 'io');
  tr.hold(6, ...ALL);
  // the burst 7-10: chest and hip back, the head aside, the blade upright before him as cover, the left arm thrown out; half a step back
  const jolt = {...give, two: 0, wl: 0, hip: [.17, -.2, -.07], tor: [11, 12, 4], head: [-6, 32, -6], ...blade(h([.35, 1.37, .23]), [-.32, .94, .02], [1, 0, .3])};
  pose(tr, 8, but(jolt, 'fL', 'fR', 'hL', 'wL', 'two'), 'o');
  tr.at(7, {two: 0}, 'l');
  for (const [t, p] of [[7, [.06, 1.32, .42]], [8, [-.38, 1.38, .36]], [9, [-.68, 1.28, .10]], [10, [-.72, 1.10, -.04]]]) tr.at(t, {hL: h(p)}, 'l');
  step(tr, 'L', 6, 9, [H[0] - .26, H[2] - .38], .05);
  tr.at(9, {hip: add(jolt.hip, [-.01, -.02, -.01]), tor: add(jolt.tor, [2, 1, 0])}, 'l');
  // the guard at 12 (the ready stance of cs1, wider)
  const G = {...readyAt(H, {drop: .1, yaw: -14}), fR: h([.27, 0, .14]), fL: h([-.26, 0, -.38])};
  G.hip = flatHip(G, .1);
  tr.hold(9, ...ALL.filter(c => c !== 'hL')); tr.hold(10, 'hL', 'wL');
  pose(tr, 12, but(G, 'fL', 'hL', 'two'), 'io');
  // the blade sinks 13-21, he draws himself up, the left foot comes up beside the right
  const dLow = [.62, -.5, .6];
  const low = {...standAt(H), fR: h([.27, 0, .14]), fL: h([-.2, 0, -.08]), hip: [.035, -.02, .03], tor: [-2, 0, 0], head: [-2, 0, 0], aL: [6, 0, 14, 14],
    ...blade(h([.56, .84, .12]), dLow), bn: halfUp(dLow), pR: [.6, -.5, -.8]};
  tr.hold(13, ...ALL);
  step(tr, 'L', 14, 19, [low.fL[0], low.fL[2]], .05);
  tr.at(21, but(low, 'fL'), 'io');
  // up over the head 34-37: round the front, faster and faster, the broad face to the sky (the lens hangs straight above). At 37 the blade lies
  // right over his head, where the eight points meet (u 1.82): the head ducks aside under it, the left palm is up beside it
  tr.hold(33, ...ALL);
  const dTop = norm([-Math.cos(18 * Math.PI / 180), Math.sin(18 * Math.PI / 180), .03]);
  for (const [t, p, d] of [[34, [.58, .92, .24], [.52, -.34, .78]], [35, [.57, 1.14, .38], [.22, .06, .97]], [36, [.52, 1.46, .34], [-.38, .30, .87]], [37, [.46, 1.67, .05], dTop]])
    tr.at(t, {hR: h(p), bd: norm(d), bn: t === 34 ? norm(add(halfUp(d), skyward(d))) : skyward(d)}, 'l');
  tr.at(37, {hip: [0, -.31, 0], tor: [0, 0, -6], head: [0, 0, 14], kR: [.35, 0, 1], kL: [-.45, 0, 1], pR: [.9, -.5, -.1]}, 'i');
  tr.at(34, {hL: h([-.50, .95, .2])}, 'l'); tr.at(35, {hL: h([-.56, 1.13, .34]), wL: 1, pL: [-.9, -.4, .2]}, 'l');
  tr.at(36, {hL: h([-.56, 1.34, .34])}, 'l'); tr.at(37, {hL: h([-.52, 1.48, .24])}, 'l');
  // 62 (picture cut) in the moon behind her, her scabbard upright beside his head
  const B = [.35, 0, .1], b = v => add(B, v), fist = [-.17, 1.36, .32], dRest = [.50, -.52, .69];
  snap(tr, 62, {root: B, rot: [0, 6, 0], fR: b([.21, 0, .10]), fL: b([-.23, 0, .02]), hip: [.05, -.03, .04], tor: [5, 5, -1], head: [-8, -11, 1], kR: [.25, 0, 1], kL: [-.45, 0, 1],
    ...blade(b([.45, .83, .12]), dRest), bn: halfUp(dRest), pR: [.6, -.5, -.8], hL: fist, wL: 1, pL: [-.7, -1, -.1]});
  // 64-68 the scabbard turns once round the fist (SCAB): the fist goes round with it, the elbow swings; stops dead
  tr.hold(64, ...ALL);
  for (const [t, p, pole] of [[65, [-.16, 1.31, .52], [-1, -.6, 0]], [66, [-.20, 1.37, .54], [-1, -.3, .1]], [67, [-.27, 1.41, .46], [-1, -.6, 0]], [68, [-.17, 1.34, .32], [-.7, -1, -.1]]])
    tr.at(t, {hL: p, pL: pole}, 'l');
  tr.at(70, {hL: fist}, 'io');
  tr.at(65, {tor: [4, 11, 0]}, 'o'); tr.at(68, {tor: [5, 4, -2]}, 'io'); tr.at(71, {tor: [5, 5, -1]}, 'io');
  tr.at(65, {head: [-7, -17, 0]}, 'o'); tr.at(68, {head: [-8, -10, 2]}, 'io'); tr.at(71, {head: [-8, -11, 1]}, 'io');
  // 78-79 opens like a door: a quarter turn to his right, one step aside; the head stays on her
  tr.hold(77, ...ALL);
  const T = [-.35, 0, .05];
  const trap = {root: T, rot: [0, 90, 0], hip: [0, -.12, 0], tor: [-4, 0, 0], head: [0, -70, 0], fL: [-.35, 0, .42], fR: [-.35, 0, -.38], kR: [.3, 0, 1], kL: [-.3, 0, 1],
    ...blade([-.30, .80, -.42], [-.05, -.42, -.90], [0, 1, 0]), pR: [.6, -.5, -.8], hL: K.KF6, wL: 1, pL: [-.6, -.5, -.8]};
  tr.at(78, {root: [-.02, 0, .08], rot: [0, 45, 0], hip: [0, -.06, 0], tor: [-2, 4, 0], head: [1, -44, 0], kR: [.2, 0, 1], kL: [-.25, 0, 1], fL: [-.10, .07, .26], fR: [.10, .06, -.14],
    ...blade([.42, .86, -.14], [.79, -.51, -.33]), bn: norm([.59, .78, .20]), pR: [.6, -.5, -.8], hL: [-.04, 1.17, .54], pL: [-.05, -.3, -.85]}, 'l');
  tr.at(79, trap, 'l');
  // 88 her guard meets the mouth: the knees give a little, the hand stays
  tr.hold(87, ...ALL);
  tr.at(89, {hip: [.03, -.15, 0], hR: [-.30, .775, -.44]}, 'o');
  // 92-94 a breath in: down and back
  tr.hold(92, ...ALL);
  tr.at(94, {hL: K.KF6, hip: [.04, -.17, 0], tor: [-6, 7, 0], head: [2, -76, 0], hR: [-.28, .77, -.47], bd: norm([0, -.40, -.92])}, 'io');
  // 94-97 the door shuts. The sheathed sword goes round his front (95 its tail toward the lens, 96 at arm's length on his left): any
  // shorter way leads through his chest or through the brim of her hat; the elbows (pL, pR) are the ones that turn least
  for (const [t, root, yaw, hip, tor, head] of [[95, [-.32, 0, .11], 54, [.02, -.17, .03], [1.5, 19, 19], [4, -62, -6]], [96, [-.26, 0, .20], 16, [0, -.16, .06], [-12, 16, -6.5], [4, -32, 0]], [97, [-.20, 0, .30], -10, [0, -.15, .10], [-4, 2, 0], [2, 8, 0]]])
    tr.at(t, {root, rot: [0, yaw, 0], hip, tor, head}, 'l');
  for (const [t, p, d] of [[95, [-.29, .91, -.68], [.78, -.42, -.47]], [96, [.32, .95, .05], [.72, -.49, .50]], [97, [.24, 1.02, .78], [-.14, .28, .82]]])
    tr.at(t, {hR: p, bd: norm(d), bn: norm(cross(norm(d), norm([-.3, 1, .2])))}, 'l');
  for (const [t, p, pole] of [[95, [-.05, 1.24, .71], [1.14, 0, .74]], [96, [-.98, 1.21, .92], [.09, -.88, .25]], [97, [-1.05, 1.19, .17], [-3.3, -.41, -.57]]]) tr.at(t, {hL: p, pL: pole}, 'l');
  for (const [t, pole] of [[95, [3.8, 1.2, 1.3]], [96, [.35, -.56, .07]], [97, [.6, -.5, -.8]]]) tr.at(t, {pR: pole}, 'l');
  for (const [t, p] of [[95, [-.10, .09, -.10]], [96, [.02, .11, .50]], [97, [-.05, 0, .92]]]) tr.at(t, {fR: p}, 'l');
  tr.at(97, {kR: [.1, 0, 1], kL: [-.3, 0, 1]}, 'l');
  // 98 (picture cut) the end of the cut, black from the side: the rear leg by its angles, straight, on its toes
  const E = [-.2, 0, .4], e = v => add(E, v);
  snap(tr, 98, {root: E, rot: [0, -14, 0], hip: [0, -.32, .14], tor: [-18, -24, 0], head: [14, 38, 0], fR: e([.12, 0, .58]), kR: [.1, 0, 1], lfL: 1, lL: [-64.2, 0, 3, 4],
    ...blade(e([.12, 1.50, .84]), [0, .999, .02], [0, 0, -1]), pR: [.6, -1, .1], hL: e([-.46, 1.08, -.42]), wL: 1, pL: [-.8, -.2, -.6]});
  // 103 (picture cut) from behind: the blade sinks 103-109 to his right side
  const Q = [.70, 0, .1], w = v => add(Q, v), broad = d => { d = norm(d); return norm(sub([-.6, .5, -.7], mulv(d, dot(d, [-.6, .5, -.7])))); };   // broad: its broad face to the lens
  snap(tr, 103, {root: Q, rot: [0, 0, 0], hip: [0, -.06, 0], tor: [-2, 0, 0], head: [2, -6, 0], fL: w([-.24, 0, -.14]), fR: w([.23, 0, .20]), kR: [.25, 0, 1], kL: [-.35, 0, 1],
    ...blade(w([.40, 1.66, .26]), [.12, .98, .12]), bn: broad([.12, .98, .12]), pR: [.9, -.6, -.3], hL: w([-.42, .95, .10]), wL: 1, pL: [-.9, -.4, -.4]});
  tr.hold(105, ...ALL);
  for (const [t, p, d] of [[106, [.49, 1.54, .30], [.42, .88, .17]], [107, [.58, 1.22, .28], [.86, .40, .30]], [108, [.58, .92, .17], [.93, -.22, .32]], [109, [.52, .85, .13], [.83, -.49, .28]]])
    tr.at(t, {hR: w(p), bd: norm(d), bn: broad(d)}, 'l');
  // 109-111 looks at what he holds; 112-114 draws back; 116 lets go; 117-119 follows through
  tr.hold(108, 'head', 'tor', 'rot', 'hip', 'hL');
  tr.at(111, {head: [-24, -46, 0], tor: [-4, -6, 0], hL: w([-.44, 1.02, .16])}, 'io');
  tr.hold(112, ...ALL);
  tr.at(114, {rot: [0, -20, 0], hip: [-.05, -.14, -.09], tor: [-8, -28, 0], head: [6, 44, 0], hL: [.02, 1.02, -.46], pL: [-.8, .2, -.8]}, 'io');
  tr.at(115, {rot: [0, -2, 0], hip: [-.02, -.13, .02], tor: [-12, -6, 0], head: [6, 8, 0], hL: [.10, .87, .30], pL: [-1, -.2, -.6]}, 'l');
  tr.at(116, {rot: [0, 16, 0], hip: [.03, -.08, .12], tor: [-8, 20, 0], head: [4, -34, 0], hL: [.15, 1.50, .65], pL: [-.7, .6, -.7]}, 'l');
  tr.at(117, {hL: [.18, 1.68, .62], hip: [.03, -.07, .12]}, 'l'); tr.at(119, {hL: [.20, 1.40, .52], tor: [-5, 10, 0], hip: [.02, -.06, .08], head: [2, -20, 0], rot: [0, 10, 0]}, 'io');
  // 126 (picture cut) the ending's first tick
  snap(tr, 126, tickOf('ending', 0));
}
// a direction at a tick: the keys of SCAB, turned from one to the next
const scabAt = t => {
  const i = Math.max(1, SCAB.findIndex(k => k[0] >= t)), [ta, da, ea] = SCAB[i - 1], [tb, db, eb] = SCAB[i], u = Math.min(1, Math.max(0, (t - ta) / (tb - ta)));
  const d = slerpDir(da, db, u), e = slerpDir(ea, eb, u); return [d, norm(sub(e, mulv(d, dot(d, e))))];
};
// the line of her scabbard on every tick 62-116: m its mouth, d toward the tail, e its edge, all in ST; the hand is taken as it is solved
function scabbardLine() {
  const tr = new Tracks(140, IDLE_CHANNELS), out = {}; let hist = null;
  last(tr);
  for (let t = 62; t <= 116; t++) {
    if (t === 62 || t === 98 || t === 103) hist = null;
    const s = solve(tr.sample(t), t, hist), [d, e] = scabAt(t); hist = s.hist;
    const r4 = v => v.map(x => +x.toFixed(4) + 0);
    out[t] = {m: r4(sub(points(s.pose).hand_l, mulv(d, SCAB_HOLD))), d: r4(d), e: r4(e)};
  }
  return out;
}

const SWORD_BACK = 1260;                               // ending: from this tick on the sword is on his back (not to be seen: it is gone from the picture since 593, and the avatar has it on its back under the black)
const mk = (id, len, build, extra = {}) => ({id, len, build, handback: [len - 5, len], ...extra});
export const CLIPS = [
  mk('cs0', 1930, cs0, {grip: 'right hand, the point down until 1734', sync: [1758], cuts: [CS0_CUT], slow: ['root 15-149', 'root 150-240'], slides: [[929, 931]], steps: [...CS0_PLANTS, 247, 951, 961, 971, 979, 1727, 1731, 1867, 1872, 1914, 1921],
    beats: 'stands at f -6.0; walks in from 15 on (20-t cycle, 0.055 b/t), set back in step at the picture cut 150, at the mark 240, still by 258; idle; unseen back to f -1.6 at 930, the last steps to the mark 944-973; head up toward her 978-990, weight forward 984-994; idle; head follows her leap 1691-1730, half step back 1722-1731 (f -0.3); middle guard 1734-1754; steps forward to 0 1862-1872; into the ready stance of play 1906-1922, still to 1930',
    her: [[0, [0, 0, 20.73]], [1478, [0, 0, 20.7]], [1598, [0, 0, 13.5]], [1690, [0, 0, 13.5]], [1710, [0, 10, 10]], [1730, [0, 0, 6.5]]]}),
  mk('cs1', 755, cs1, {grip: 'right hand; two hands 6-34', two: [[10, 30]], slides: [[30, 44]], sync: [601], steps: [68, 76, 82, 104, 112, 743, 748],
    beats: 'ready 0-6; guard up 6-10; the cut on the blade at K1 at 10; lock 10-30, pushing 24-30; the shove 30-34; slides back 34-44; recovers, low steps forward 60-82 into a crouch; rises 86-114; the offer refused with a flick of the sword 379-397, the arm down by 419; stands with the feet apart 676-733; the sword up and into the ready stance of play 733-749, still to 755',
    her: [[0, [0, 0, 9]], [6, [0, 0, 9]], [10, [0, 0, 2.25]], [34, [0, 0, 2.25]], [50, [0, 0, 9]]]}),
  mk('repel', 148, repel, {grip: 'two hands 0-30; left hand free 30-140 (on her wrist 36-48; the throw: the right fist with the sword hooked over her sword forearm 78-96, the left hand round her wrist 86-91)', two: [[0, 26]], slides: [[61, 68], [129, 139]], steps: [34, 38, 52, 68, 72, 102, 106, 128, 132, 138],
    beats: 'high guard at KR 0-4; holds 4-22; heaves 22-26; beats her blade aside 26-30; steps in 30-36; left hand on her wrist at KW 36-48; hilt strike at KH 49; lands and hops back to f -0.7 50-52 (round X); rising cut 56; level cut 62, round her right side 62-67 (r -1.0); behind her 68; hooks her arm over the right shoulder 70-76; the throw 78-96: the right fist over her sword forearm 78-96, the left hand round her wrist 86-91 (reaching 79-85, letting go 92-97), the hips back under her, the back bent, the head ducked left: she goes over the right shoulder, low (her pelvis 0.35 b over it at 88); lets go 96, straightens and steps back to f .95 96-108; the right knee up 108-118, waiting there to 127; kick at KK 129; back-flip 132-138; up into the ready stance of play by 143, still to 148',
    her: [[0, [0, 0, 1.95]], [6, [0, 0, 1.95]], [52, [0, 0, 1.1]], [68, [0, 0, 1.2]], [78, [0, 0, 1.2]], [88, [0.28, 1.4, 2.0]], [101, [0, 0, 3.0]], [108, [0, 1.76, 2.75]], [118, [0, 0.89, 2.52]], [129, [0, 0.8, 2.47]], [135, [0, 0, 8]], [140, [0, 0, 9]]]}),
  mk('ending', 1418, ending, {back: SWORD_BACK, handback: [1418], sync: [1258], cuts: [94, 122, 142, 161, 206, 222, 240, 256, 274, 292, 306, 378], grounded: [[378, 1418]],
    grip: 'right hand; two hands 56-58, 77-80, 190-204, 298-304; none from 593 on (the sword has gone)', two: [[56, 57], [77, 80], [190, 204], [298, 304]],
    slides: [[13, 30], [49, 56], [80, 94], [108, 121], [172, 175], [187, 189], [338, 341]], steps: [18, 24, 30, 54, 124, 128, 132, 144, 148, 152, 156, 164, 168, 172, 187, 189, 338],
    beats: 'the ready stance 0; ducks under her cut and slips in 13-24; up, the sword over the shoulder 28-49; the clashes at KE2 56, KL2 62, KL3 70, KL4 74, KL5 77-80; knocked away 80-93; a turn over the hand 94-108, the slide to 120; the charge at her 122-174 (0.4 b/t; set anew at 122, 142 and 161), coil, burst 181-187, the clash at KE5 190; in the air 206-305 (KA1 228, KA5 248, KA2 262, KA3 286, KA4 298-304); thrown apart, down at 338; crouched to 377; stands from 378; the sword up overhead 577-591, gone at 593, the arm down 603-619; nod 886; out of the picture from 1258, the sword on the back again from 1260, stands as in play to 1418',
    her: [[0, [0, 0, 4.7]], [12, [0, 0, 4.7]], [19, [0, 0, 2.9]], [24, [0, 0, 2.9]], [32, [0, 0, 4.1]], [50, [0, 0, 4.1]], [54, [0, 0, 3.5]], [80, [0, 0, 3.5]], [90, [0, 0, 7.2]], [181, [0, 0, 11]], [187, [0, 0, 4.75]], [206, [0, 6.5, 4.75]], [306, [0, 5.5, 4.75]], [334, [0, 0, 10.5]], [378, [0, 0, 9]]]}),
  mk('last', 140, last, {cuts: [62, 98, 103, 126], handback: [], grip: 'right hand; two hands 0-6; her scabbard in the left 62-116', two: [[0, 6]],
    steps: [9, 19, 79, 97],
    beats: 'the parry at KF1 0-4, pressed to 6; her figure bursts against him 7-9, guard 12; the blade sinks 13-21, still to 33; up over the head 34-37, held to 61; from 62 before the moon, her scabbard beside his head: it turns once round the hand 64-68, still to 77; opens like a door 78-79, the scabbard level (KF6), her point goes in; like stone to 94; the door shuts 94-97: her sheathed sword wrenched up out of her fingers at 95 and carried past his left side, the rising cut through KF5 at 97; the end of the cut held 98-102; from behind 103: the blade sinks to 109, looks at the sheathed sword 111, throws it at 116; the ending\'s tick 0 from 126',
    her: [[0, [0, 0, 11.95]], [6, [0, 0, 11.95]], [53, [-.2, 0, 6.3]], [58, [-.2, 0, 4.7]], [77, [-.2, 0, 4.7]], [80, [-.12, 0, 2.54]], [84, [-.12, 0, 2.54]], [88, [-.12, 0, 2.04]], [97, [-.1, 0, 2.0]], [98, [-.1, 0, 2.2]], [103, [0, 0, 3.0]], [108, [0, 0, 4.7]]]}),
];
// the helpers of this file for the clips of the story scenes (op.mjs, op_*.mjs)
export const KIT = {add, sub, mulv, norm, cross, dot, mix, slerpDir, feet, blade, thru, flatHip, fit, headAt, step, pose, move, standAt, readyAt, toPlay, sweep, toIK, toFK, toIdleArms, carry, stance, snap, airAt, reachR, sprint, ARM, PLAY_READY, PLAY_EASY};
// what `last` holds besides the sword, tick by tick (here: its poses borrow from two clips of this list)
CLIPS.find(c => c.id === 'last').props = {scabbard: scabbardLine()};
