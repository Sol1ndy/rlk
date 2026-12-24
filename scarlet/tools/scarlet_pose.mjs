// Skeleton and pose solver of the 홍련 (Scarlet) rig (S:hr/PLAN.md §2.1-2.6; S2d: the player avatar's skeleton). solve(p, hist,
// plan, ctx) turns one pose (the channels below, sampled from scarlet_clips.mjs or S2b's scarlet_cine.mjs and retargeted to this
// skeleton by scarlet_retarget.mjs) into the rig-frame transform {t, q, s} of each of the 29 parts. There is no runtime
// parenting: the look states that re-parent a part (hat worn / back / hand / world / gone, scabbard hand / hip / gone, cup /
// bottle hand / rock / none; api.REPARENT) are pose channels solved here every tick.
//
// Frames. Rig frame: +X her left, +Y up, -Z forward, blocks; the origin is the anchor (the boss body) on the floor.
// Quaternions [x, y, z, w]; eulers [pitch, yaw, roll] in degrees as mboss_rig_math.q (pitch + leans back / lifts the toes,
// yaw + turns her to her right, roll + tips the top toward her right). Bearings (dirBE): 0 = forward, + = her right.
//
// The skeleton (S2d, 11-05) is the player avatar's (tools/build_player_rig.mjs transform(); slim arms): the hip line HIP_Y
// 0.765625 above the floor at pos 0 (straight legs put the shin's outer-layer sole on the floor), the hip joints 0.125 to the
// sides, the torso pivot at the seam (body row 9, 0.1875 above the hip line), the neck 0.5625 above it, the shoulder pivots
// 0.4375 above it and 0.34375 to the sides, the elbow 0.25 below the shoulder, the grip (the avatar's weapon point) 0.34375
// below the elbow, the knee 0.375 below the hip joint and the outer-layer sole 0.390625 below the knee. Every IK target is
// clamped to the chain's reach (no stretch).
//
// Pose channels (numbers / vectors interpolate; the discrete ones switch at their key: DISCRETE in scarlet_clips.mjs). The
// clips are authored on S2a's skeleton; scarlet_retarget.mjs maps every sample to this one (angles kept, the pelvis offset,
// the foot / hand targets and the grip distances scaled) and adds the derived weights (w*) below.
//   pos [x,y,z]        the pelvis offset (its pivot = the hip line, HIP_Y above the floor at rest)
//   rot [p,y,r]        the pelvis: yaw = the facing of the whole figure, then pitch / roll of the hips
//   tor [p,y,r]        the torso about the seam;  head [p,y,r]  the head about the neck
//   fL, fR [x,y,z]     sole targets in the yaw frame from the floor point under the pelvis (y 0 = planted);
//   lf 0..1            blends the sole targets into the pelvis frame (flips, tumbles, lying: the legs move with the body)
//   kL, kR [x,y,z]     knee poles (yaw frame; default forward)
//   hold 0|1           the sword in her LEFT hand (sword hand); 0 = the left arm free (aL / plL)
//   gB gE gD           the grip on a sphere about the swing centre (SK.swing above the pelvis pivot, yaw frame): bearing,
//                      elevation (deg), distance (b); interpolated as numbers, so a cut sweeps on an arc
//   gF gL              grip follow: 1 = the grip on the lever gL from her left shoulder (the chest centre with rh 1) along
//                      the blade, so a sweep turns about the shoulder
//   cB cR th ed tw     the blade: its tip at angle th in the cutting plane through bearing cB rolled by cR (0 vertical: th 0
//                      forward, 90 up; 90 horizontal: th + toward her left), the edge leading toward +th (ed 1) or -th
//                      (ed -1), twisted by tw about the blade (yaw frame)
//   rh 0..1            her right hand on the hilt below the left (two hands) .. free
//   aL, aR [p,r,k]     free hand targets about the shoulder (chest frame): pitch (+ forward / up), roll (+ out), reach 0..1
//   plL, plR [x,y,z]   planted hand targets (yaw frame from the floor point under the pelvis), weights plwL, plwR
//   pL, pR [x,y,z]     elbow poles (chest frame; x side-signed: + = outward);  frL, frR  free forearm roll (unused: box hands)
//   bwL, bwR 0..1      the hand to the hat brim (worn): the fist under the brim's side at azimuth clamp(bz + 50, 70, 90) (deg
//                      from her front toward the hand's side); pair with hand 'brim'
//   hiL 0..1           the left hand to the sheathed hilt (the iai grip; the draw); hsR 0..1 the right hand to the scabbard's
//                      throat at the hip;  scHip [p,y]  the hip scabbard turned about its mouth (deg, pelvis frame)
//   hairF 0..1, hairS  (S2a's ponytail; the hair is the skin's own since S2d: unused)
//   vis 0..1           everything scaled about the body centre (the ghost vanish / reappear)
//   sh 0..1, shW 0..1  sheathing: the sword slides into the scabbard (sh 0 = the tip at the mouth, 1 = the guard at the
//                      mouth); shW blends the sword from the free blade frame onto the scabbard's axis
//   skF                the sash's outward swing scale (1 = rest); skG skIF skIB skW (S2a's skirt panels: unused)
//   hatT [pitch, roll, lift]   the worn hat turned on her head (the hat tip)
//   hwP [x,y,z], hwE [p,y,r]   the hat in the world state (rig frame: relative to the root); scarlet_retarget.mjs maps the
//                      source spots onto HAT_REST and re-anchors the thrown paths (hwF: the flight's position)
//   hhB hhE, hhN [b,e] the hat in the right hand: the direction hand -> brim centre (bearing / elevation, yaw frame) and
//                      the crown's direction
//   scB scE scR        the scabbard in the right hand: its body direction from the mouth (bearing, elevation; yaw frame)
//                      and its roll about the body (edge side); scOff where the hand grips it (blocks from the mouth)
//   cupP, botP [x,y,z] (unused: the rock state is never keyed);  cupT, botT  the cup / bottle tilt in the hand (deg, pouring)
//   lipL 0..1          (round W, lane WC: drinking from the bottle) the left fist to her lips: the bottle's rim on SK.lipBottle
//                      (before her mouth, head frame);  botW 0..1 blends the bottle from the forearm's frame (botT) to the
//                      HEAD's: botH = its tilt there (deg: 0 upright, + the base swings forward and up, the rim to her mouth),
//                      so the bottle tips WITH the head. All three 0 = the old behaviour, bit for bit.
//   botS               the bottle's size (1 = its model; a close shot shows it larger), its neck stays in the fist
//   discrete: hat (worn|back|hand|world|gone), sword (hand|sheathed|gone), scab (hip|hand|gone), face (calm|smile|closed),
//             hL, hR (open|grip|brim), cup, bottle (none|hand|rock)
//   ph                 the loop phase 0..1 (idle sway, set by the sampler)
//   derived (scarlet_retarget.mjs): wSeat (seated on the kit's stone), wLie (lying on her back), wKnee (the right knee on the
//             floor), wLip (the cup at her lips), hatX (the hat state hand-overs), hwF (a re-anchored world-hat flight)
import {add, sub, times, len, unit, mul, q, rot, aimQ, ik, basisQ, cross, dot, perp, slerp, armFront, steadyPerp, smoothK, toDisplayT, toDisplayQ, lerp} from './mboss_rig_math.mjs';
import {PART_NAMES, PART_SCALE, SWORD, SCAB, HAT, STRINGS, CUP, BOTTLE, HILT_OFF, modelPoints, stringPoints, HAND_MODELS, FACE_MODELS, PHASE_MODELS, HIDDEN} from './scarlet_geometry.mjs';

export const HIP_Y = .765625;
const unit3 = v => { const m = Math.hypot(...v); return v.map(x => x / m); };
export const SK = {
  hipJ: [.125, 0, 0], waist: [0, .1875, 0], neckB: [0, .5625, 0], shoulder: [.34375, .4375, 0],
  armU: .25, fore: .34375, thigh: .375, shin: .390625, ankleY: 0,
  brim: [0, .540, 0], brimTilt: 0, hatBack: [0, .25, .30], hatHand: HAT.R - .04,
  brimHold: {r: .44, azAdd: 50, azMin: 70, azMax: 90, dy: -.07},
  sashKnot: [.26, .09, -.10],
  scabHip: [-.25, .19, -.18], scabHipDir: unit3([-.45, -.42, .79]),
  swing: [0, .55, 0], twoHand: .22, hilt: HILT_OFF, throat: .16,
  anchors: {head: [0, .25, -.02], chest: [0, .30, -.06]}, vis: .30,
  lipMouth: [0, .09, -(.28125 + CUP.r + .02)],
  lipBottle: [0, .085, -(.28125 + .035)],
};
export const ARM_REACH = .995 * (SK.armU + SK.fore), LEG_REACH = .995 * (SK.thigh + SK.shin);
const ARM_TURN = 85, ARM_FOLD = .15;
// S2d round 2: an arm segment turns at most LIMB_TURN degrees per tick where another bend plane allows it; a leg segment rolls
// about its own axis at most LIMB_ROLL degrees per tick (measured from the previous front carried along the swing); round 3: the
// arm is a hinge (one front per arm), and its upper segment keeps its roll within LIMB_ROLL through the bend plane (armSolve)
const LIMB_TURN = 60, LIMB_ROLL = 35;
// the fist on the world hat's brim edge: the grip point this far above the brim (the fist's end rests on the brim)
export const HAT_FLOOR_HOLD = .08;
// a contact is measured (and assisted) where its weight is full
const FULL = .999;
// the bounds of the correction guards (their own units: degrees, or cm for the distance guards) and the plan slopes per tick
export const GUARD_BOUND = {scab: 150, scabY: 90, scabH: 90, hat: 60, strings: 120, sash: 120, drop: 12, closeY: 30, incl: 20, tip: 15, rock: 12,
  aHeadR: 10, aTorY: 15, aTorP: 15, aTorR: 8, bPush: 35, bTurn: 60, close: 30, hatBackZ: 15, hatPush: 100, hatClear: 40, strHead: 150, sashSeat: 120, scabArm: 60, armUp: 101,
  gripClear: 75, handClearL: 50, handClearR: 50, scabFwd: 15};
export const GUARD_SLOPE = {scab: 22, scabY: 22, scabH: 22, hat: 22, strings: 22, sash: 22, drop: 1.5, closeY: 5, incl: 5, tip: 5, rock: 5,
  aHeadR: 5, aTorY: 5, aTorP: 5, aTorR: 5, bPush: 4, bTurn: 15, close: 3, hatBackZ: 3, hatPush: 15, hatClear: 15, strHead: 22, sashSeat: 22, scabArm: 5, armUp: 34,
  gripClear: 12, handClearL: 12, handClearR: 12, scabFwd: 3};
// V1 (HR-47, the lead's decision 11-06): the samples that keep out of her head and torso base boxes (the clear guards gripClear,
// handClearL, handClearR in solve 9b; planned with one direction per span, CLEAR_GUARDS, the builder's gate, test_rig): the fist = the forearm's centre line over its lower half (the hand,
// 0.1875-0.375 below the elbow; the grip point 0.34375), the hilt = the sword's axis from the pommel to the guard, the guard = its
// disc (the centre and 8 rim points, r 0.10); a sample counts inside at a depth >= CLEAR_GATE. The guards clear them by CLEAR_M,
// and in the head also the fist's own box (its lower half: the hand's skin never shows inside the head)
export const CLEAR_GATE = .01, CLEAR_M = .02, CLEAR_GUARDS = ['gripClear', 'handClearL', 'handClearR'];
export const FIST_AXIS = Array.from({length: 7}, (_, j) => [0, -(.1875 + .1875 * j / 6), 0]);
export const HILT_AXIS = Array.from({length: 13}, (_, j) => [0, SWORD.pommel + (SWORD.guard - SWORD.pommel) * j / 12, 0]);
export const GUARD_RIM = [[0, SWORD.guard, 0], ...Array.from({length: 8}, (_, i) => [.10 * Math.cos(i * Math.PI / 4), SWORD.guard, .10 * Math.sin(i * Math.PI / 4)])];
const D = Math.PI / 180;
export const dirBE = (b, e = 0) => { const B = b * D, E = e * D; return [-Math.sin(B) * Math.cos(E), Math.sin(E), -Math.cos(B) * Math.cos(E)]; };
const ID = [0, 0, 0, 1];
const safeAxis = v => (len(v) < 1e-4 ? [1, 0, 0] : unit(v));
const sm = u => { const x = Math.max(0, Math.min(1, u)); return x * x * (3 - 2 * x); };
// a gravity pull's weight fades out as the part turns past horizontal (no 180-degree fromTo flips when she is upside down)
const gfade = dn => Math.max(0, Math.min(1, .5 - dn[1]));
export const conj = Q => [-Q[0], -Q[1], -Q[2], Q[3]];
// limit a chain direction's turn per tick to maxDeg, measured from the previous direction carried along by its root's own
// rotation since the previous tick (a flip or a spin turns the chain with the body; only the swing is rate-limited)
function rateLimit(d, pd, dq, maxDeg) {
  if (!pd) return d;
  const c = dq ? rot(dq, pd) : pd, ang = Math.acos(Math.max(-1, Math.min(1, dot(c, d))));
  if (ang <= maxDeg * D) return d;
  const ax = cross(c, d);
  return len(ax) > 1e-6 ? rot(qa(unit(ax), maxDeg), c) : d;
}
export const qa = (axis, deg) => { const s = Math.sin(deg * D / 2); return [axis[0] * s, axis[1] * s, axis[2] * s, Math.cos(deg * D / 2)]; };
export function fromTo(a, b) {
  const c = cross(a, b), d = dot(a, b);
  if (d < -.9999) { const ax = unit(len(cross(a, [1, 0, 0])) > .1 ? cross(a, [1, 0, 0]) : cross(a, [0, 0, 1])); return [ax[0], ax[1], ax[2], 0]; }
  const w = 1 + d, m = Math.hypot(c[0], c[1], c[2], w);
  return [c[0] / m, c[1] / m, c[2] / m, w / m];
}
// blade frame: +Y along tip, the edge (model -Z) toward `edge`
export function bladeQ(tip, edge) {
  const Y = unit(tip); let Z = perp(times(edge, -1), Y);
  if (len(Z) < 1e-6) Z = perp([0, 0, 1], Y);
  Z = unit(Z);
  return basisQ(cross(Y, Z), Y, Z);
}
// IK without stretch: the target clamped to the chain's reach from the root (ik() never stretches then); short = the shortfall
function ikReach(S, W, a, b, pole, prevV) {
  const d = sub(W, S), L = len(d), R = .995 * (a + b);
  const Wc = L > R ? add(S, times(d, R / L)) : W;
  const sol = ik(S, Wc, a, b, pole, prevV);
  sol.short = len(sub(sol.W, W)); sol.target = W;
  return sol;
}

// ---- hulls (blocks, part space at display scale) ---------------------------------------------------------------------------
let HULLS = null;
// the base box (element 0) of every body model (part frame, blocks): the blade-body guard and the lying / seat contacts
export const BOX = {};
const DIRS = (() => { const L = []; for (let i = -3; i <= 3; i++) for (let j = -3; j <= 3; j++) for (const [a, b, c] of [[1, i / 3, j / 3], [-1, i / 3, j / 3]]) L.push([a, b, c], [b, a, c], [b, c, a]); return L; })();
function support(pts) {
  if (pts.length <= 24) return pts;
  const keep = new Set();
  for (const d of DIRS) { let best = -Infinity, bi = 0; for (let i = 0; i < pts.length; i++) { const v = pts[i][0] * d[0] + pts[i][1] * d[1] + pts[i][2] * d[2]; if (v > best) { best = v; bi = i; } } keep.add(bi); }
  return [...keep].sort((x, y) => x - y).map(i => pts[i]);
}
export function setModels(models) {
  HULLS = {};
  HCACHE.clear();
  HAT_VIS = null;
  for (const [n, els] of Object.entries(models)) {
    const seen = new Set(), pts = [];
    for (const P of modelPoints(els)) { const k = P.map(v => v.toFixed(3)).join(); if (!seen.has(k)) { seen.add(k); pts.push(P); } }
    HULLS[n] = support(pts);
    if (n === 'hat_p1') {
      // the hat's visible points (blocks): the crown's corners and the brim's painted ring (radius HAT.R) at the heights of
      // the brim squares (their corners outside the ring are transparent)
      const k = PART_SCALE.hat / 16, R = HAT.R / k, ys = [...new Set(pts.filter(P => Math.hypot(P[0], P[2]) > R + .1).map(P => P[1]))];
      HAT_VIS = [...pts.filter(P => Math.hypot(P[0], P[2]) <= R + .1),
        ...ys.flatMap(y => Array.from({length: 32}, (_, i) => [R * Math.cos(i * Math.PI / 16), y, R * Math.sin(i * Math.PI / 16)]))].map(P => P.map(x => x * k));
    }
  }
  for (const [n, m] of [['head', 'head'], ['torso', 'torso'], ['pelvis', 'pelvis'], ['arm_l', 'arm_l'], ['arm_r', 'arm_r'], ['forearm_l', 'forearm_l_grip'],
    ['forearm_r', 'forearm_r_grip'], ['thigh_l', 'thigh_l'], ['thigh_r', 'thigh_r'], ['shin_l', 'shin_l'], ['shin_r', 'shin_r']]) {
    const e = models[m][0], X = [(8 - e.from[0]) / 16, (8 - e.to[0]) / 16], Z = [(e.from[2] - 8) / 16, (e.to[2] - 8) / 16];
    BOX[n] = [[Math.min(...X), (e.from[1] - 8) / 16, Math.min(...Z)], [Math.max(...X), (e.to[1] - 8) / 16, Math.max(...Z)]];
    const o = models[m][1], OX = [(8 - o.from[0]) / 16, (8 - o.to[0]) / 16], OZ = [(o.from[2] - 8) / 16, (o.to[2] - 8) / 16];
    BOX[n + '_layer'] = [[Math.min(...OX), (o.from[1] - 8) / 16, Math.min(...OZ)], [Math.max(...OX), (o.to[1] - 8) / 16, Math.max(...OZ)]];
  }
}
const HCACHE = new Map();
let HAT_VIS = null;
// the painted bead strings (scarlet_geometry stringPoints), at the strings part's display scale
const STR_PTS = stringPoints().map(P => P.map(x => x * PART_SCALE.hat_strings));
export const hatVisPts = () => HAT_VIS;
// where the strings are fastened: the front edge under the brim, in the hat's frame; their hull from there
const STR_HINGE = [0, -.01, STRINGS.Z];
let STR_HULL = null;
const stringHull = () => (STR_HULL ||= hullOf('hat_strings', 'hat_strings').map(P => sub(P, STR_HINGE)));
export const hullOf = (model, n) => {
  const key = model + '|' + n;
  if (!HCACHE.has(key)) { const k = PART_SCALE[n] / 16; HCACHE.set(key, (HULLS[model] || []).map(P => [P[0] * k, P[1] * k, P[2] * k])); }
  return HCACHE.get(key);
};
export function qm(Q) {
  const [x, y, z, w] = Q;
  return [[1 - 2 * (y * y + z * z), 2 * (x * y - z * w), 2 * (x * z + y * w)], [2 * (x * y + z * w), 1 - 2 * (x * x + z * z), 2 * (y * z - x * w)], [2 * (x * z - y * w), 2 * (y * z + x * w), 1 - 2 * (x * x + y * y)]];
}
export const minY = (pts, t, Q, s = 1) => { const r = qm(Q)[1]; let m = Infinity; for (const P of pts) { const y = t[1] + s * (r[0] * P[0] + r[1] * P[1] + r[2] * P[2]); if (y < m) m = y; } return m; };
// the depth of a world point inside a part's box (part frame), > 0 inside
export function boxDepth(P, v, box) {
  const L = rot(conj(v.q), sub(P, v.t)), [lo, hi] = box;
  return Math.min(L[0] - lo[0], hi[0] - L[0], L[1] - lo[1], hi[1] - L[1], L[2] - lo[2], hi[2] - L[2]);
}
// guard bookkeeping of one solve: GUARD.min = the plan of this tick (the smoothed minimum / applied value of each guard),
// GUARD.used = {name: value} (degrees, or cm for the distance guards; {v, dir} for the vector guards bPush / bTurn / close)
let GUARD = {min: {}, used: {}, prefer: {}, sense: {}};
// turn a segment (pivot t, rotation Q, hull pts) about `axis` by the smallest angle (sense +1 / -1, or 0 = either) so its
// hull clears y >= clear; returns the new Q
function clearFloor(t, Q, pts, axis, clear, maxDeg = 100, sense = 1, name = null, s = 1) {
  const a0 = name ? Math.min(GUARD.min[name] || 0, maxDeg) : 0;
  const try1 = sg => {
    const at = a => (a ? mul(qa(axis, sg * a), Q) : Q);
    let a = a0;
    if (minY(pts, t, at(a), s) < clear) {
      let lo = a, hi = null;
      for (let x = a + 4; x <= maxDeg; x += 4) if (minY(pts, t, at(x), s) >= clear) { hi = x; break; } else lo = x;
      if (hi === null) return [maxDeg + 1, at(maxDeg)];
      for (let k = 0; k < 7; k++) { const m = (lo + hi) / 2; if (minY(pts, t, at(m), s) >= clear) hi = m; else lo = m; }
      a = hi;
    }
    return [a, at(a)];
  };
  let best = sense ? try1(sense) : null;
  if (sense && name && best[0] > .5) GUARD.sense[name] = sense;      // (12-22g: a sense given on one tick is the one to keep on the next)
  if (!sense) {
    // either sense: the smaller turn, but keep the sense the guard took last tick while it does the job (no flip-flop)
    const p1 = try1(1), p2 = try1(-1), pref = name ? GUARD.prefer[name] : 0;
    best = p1[0] <= p2[0] ? p1 : p2;
    if (pref) { const [P, O] = pref > 0 ? [p1, p2] : [p2, p1]; if (P[0] <= maxDeg && P[0] <= O[0] + 30) best = P; }
    if (name && best[0] > .5) GUARD.sense[name] = best === p1 ? 1 : -1;
  }
  if (name) GUARD.used[name] = Math.min(best[0], maxDeg);
  best.failed = best[0] > maxDeg;
  return best[1];
}

// turn a rotation Q about `axis` by the smallest angle (either sense; the planned minimum first) until ok(Q') holds (clearFloor's
// search with any criterion); returns the new Q
function turnClear(Q, ok, axis, maxDeg, name) {
  const a0 = Math.min(GUARD.min[name] || 0, maxDeg);
  const try1 = sg => {
    const at = a => (a ? mul(qa(axis, sg * a), Q) : Q);
    if (ok(at(a0))) return [a0, at(a0)];
    let lo = a0, hi = null;
    for (let x = a0 + 4; x <= maxDeg; x += 4) if (ok(at(x))) { hi = x; break; } else lo = x;
    if (hi === null) return [maxDeg + 1, at(maxDeg)];
    for (let k = 0; k < 7; k++) { const m = (lo + hi) / 2; if (ok(at(m))) hi = m; else lo = m; }
    return [hi, at(hi)];
  };
  const p1 = try1(1), p2 = try1(-1), pref = GUARD.prefer[name] || 0;
  let best = p1[0] <= p2[0] ? p1 : p2;
  // the previous tick's sense is kept while it costs at most 30 degrees more (the strings' head guard: 90, so a swing over her
  // head does not flip them through it; S2d round 2)
  if (pref) { const [P, O] = pref > 0 ? [p1, p2] : [p2, p1]; if (P[0] <= maxDeg && P[0] <= O[0] + (name === 'strHead' ? 90 : 30)) best = P; }
  if (best[0] > .5) GUARD.sense[name] = best === p1 ? 1 : -1;
  GUARD.used[name] = Math.min(best[0], maxDeg);
  return best[1];
}

// ---- the item model a part shows in a pose (for its hull; the form / phase swaps keep the geometry) ---------------------------
export function modelOn(n, p) {
  if (HIDDEN.includes(n)) return 'empty';
  if (n === 'forearm_r') return HAND_MODELS.forearm_r[p.hR || 'open'];
  if (n === 'forearm_l') return HAND_MODELS.forearm_l[p.hL || 'grip'];
  if (n === 'face') return FACE_MODELS[p.face || 'calm'];
  if (n === 'hat') return PHASE_MODELS.hat.p1;
  if (n === 'sash_tails') return PHASE_MODELS.sash_tails.p1;
  if (n === 'sword_glow') return 'glow_lilac';
  if (n === 'hilt_sheathed') return 'hilt';
  return n;
}
// the core parts (the generic floor rule, the lying / seat roots) and the parts whose hull lifts the whole figure off the floor
export const CORE = ['pelvis', 'torso', 'head', 'thigh_l', 'thigh_r', 'shin_l', 'shin_r'];
const LIFT_PARTS = ['pelvis', 'torso', 'head', 'face', 'arm_l', 'forearm_l', 'arm_r', 'forearm_r', 'thigh_l', 'shin_l', 'thigh_r', 'shin_r'];
// the blade-body guard's boxes (the hands hold the hilt and the scabbard by design)
const BLADE_BODY = ['head', 'torso', 'pelvis', 'thigh_l', 'thigh_r', 'shin_l', 'shin_r', 'arm_r', 'arm_l'];
// the body boxes a flying world hat keeps out of
const HAT_CLEAR = ['head', 'torso', 'pelvis', 'arm_l', 'arm_r', 'forearm_l', 'forearm_r', 'thigh_l', 'thigh_r', 'shin_l', 'shin_r'];

// the free blade frame of a pose (no arm, no guard): the grip G and the blade rotation SQ (also the builder's SH0' probe)
export function freeBlade(p, R, Ryaw, SL, Cw) {
  const u0 = rot(Ryaw, dirBE(p.cB, 0)), v0 = rot(qa(u0, p.cR), rot(Ryaw, [0, 1, 0]));
  const T0 = add(times(u0, Math.cos(p.th * D)), times(v0, Math.sin(p.th * D)));
  let Ed = add(times(u0, -Math.sin(p.th * D)), times(v0, Math.cos(p.th * D)));
  const twist = 90 * (1 - Math.max(-1, Math.min(1, p.ed))) + (p.tw || 0);
  if (Math.abs(twist) > 1e-6) Ed = rot(qa(T0, twist), Ed);
  const SQ = bladeQ(T0, Ed);
  const Gs = add(Cw, times(rot(Ryaw, dirBE(p.gB, p.gE)), p.gD));
  const Gf = add(lerp(SL, Cw, Math.min(1, p.rh || 0)), times(T0, p.gL || .55));
  return {G: lerp(Gs, Gf, p.gF || 0), SQ, T0};
}

// ---- solve -----------------------------------------------------------------------------------------------------------------
// p: full (retargeted) pose; hist(k): the solved output k ticks before (or null); plan: the planned guard values of this tick
// (builder pass 2+); ctx: {pass, clip, t, ref (refCore of the source)}. Returns {part: {t, q, s}} (rig frame)
// plus non-enumerable extras (_anchors, _prev, _guard, _lift, _corr, _contacts, _stretch, _support, _hatQ, _sashKnot).
export function solve(p, hist = () => null, plan = {}, ctx = {}) {
  const o = {};
  const part = (n, t, Q, s = 1) => { o[n] = {t, q: Q, s: Array.isArray(s) ? s : [s, s, s]}; };
  const prev = hist(1)?._prev || {}, keep = {};
  const pass2 = (ctx.pass || 1) > 1;
  GUARD = {min: plan, used: {}, prefer: prev.gs || {}, sense: {}};
  const pl = n => plan[n] ? (typeof plan[n] === 'number' ? plan[n] : plan[n].v) : 0;
  const pls = n => pl(n + '+') - pl(n + '-');
  const setS = (n, v) => { GUARD.used[n + '+'] = Math.max(0, v); GUARD.used[n + '-'] = Math.max(0, -v); };
  const contacts = {}, stretch = {arm: 1, leg: 1};
  const wSeat = p.wSeat || 0, wLie = p.wLie || 0, wKnee = p.wKnee || 0, wLip = p.wLip || 0;
  const lf = Math.max(0, Math.min(1, p.lf || 0));

  // ---- 1-2. the root: pelvis offset, the planted-feet drop (planned), the seat; the lying rest (below, with the torso) ----
  const Ryaw = q([0, p.rot[1], 0]);
  const floorP = [p.pos[0], 0, p.pos[2]];
  const drop = pl('drop') / 100;
  let R = [p.pos[0], HIP_Y + p.pos[1] - drop, p.pos[2]];
  if (wSeat > 0) R[1] += (SUP.T + .1406 + .004 - R[1]) * wSeat;
  // ---- 3. the torso about the seam, the head about the neck (lying incline / chin tip / rock; the reach assists; the IAI turn)
  let lie = {incl: 0, tip: 0, rock: 0};
  // the reach assists (planned): torso yaw / bow / roll with the head counter-turned (br: a torso roll for the brim, the head
  // rolling with it), the head roll for the brim
  const assist = {y: pls('aTorY'), p: pls('aTorP'), r: pls('aTorR'), hr: pls('aHeadR')};
  const frame = (R0, lieX, as) => {
    const Pq = mul(Ryaw, q([p.rot[0] + lieX.rock, 0, p.rot[2]]));
    const Wst = add(R0, rot(Pq, SK.waist));
    const Cq = mul(Pq, q([p.tor[0] - lieX.incl - as.p, p.tor[1] + as.y, p.tor[2] + as.r]));
    const Nb = add(Wst, rot(Cq, SK.neckB));
    const Hq = mul(Cq, q([p.head[0] - lieX.tip, p.head[1] - as.y, p.head[2] - as.r + as.hr]));
    return {Pq, Wst, Cq, Nb, Hq};
  };
  if (pass2) lie = {incl: pl('incl'), tip: pl('tip'), rock: pls('rock')};
  let {Pq, Wst, Cq, Nb, Hq} = frame(R, lie, assist);
  const chestFwd = () => rot(Cq, [0, 0, -1]);

  // ---- 4. legs (IK clamped to the reach; seated feet; the boot loop; the kneel root; the planted-feet drop measured) ----
  // a limb segment (S2d round 2): the front kept continuous (steadyPerp), then its roll limited to LIMB_ROLL per tick against the
  // previous front carried along the swing (a box limb never spins about itself in one tick)
  const rollQ = (key, dir, front) => {
    const ax = unit(dir);
    let F = steadyPerp(front, ax, prev['f_' + key], [0, 0, -1]);
    const pF = prev['f_' + key], pA = prev['a_' + key];
    if (pF && pA) {
      const P0 = perp(rot(fromTo(pA, ax), pF), ax);
      if (len(P0) > 1e-6) {
        const P = unit(P0), ang = Math.atan2(dot(cross(P, F), ax), dot(P, F)), lim = LIMB_ROLL * D;
        if (Math.abs(ang) > lim) { const r = Math.sign(ang) * lim; F = unit(add(times(P, Math.cos(r)), times(cross(ax, P), Math.sin(r)))); }
      }
    }
    keep['f_' + key] = F; keep['a_' + key] = ax;
    return aimQ(dir, F);
  };
  // S2d round 3 (C3-2): the arm is the avatar's hinge. The upper arm's front is the inside of the elbow's bend wherever the arm
  // bends (armFront's otherwise: a folded upper arm runs along the bend direction, where armFront falls back to the torso front),
  // and the forearm takes that front carried through the elbow (the minimal turn from the upper axis to the forearm's): one front
  // per arm, so the forearm box never twists about itself against the upper arm. Its continuity comes from the bend plane the arm
  // solve picks (armSolve: the elbow keeps pointing where it pointed), not from a roll limit per segment (round 2's rollQ on both
  // segments let their hinge axes drift apart by up to 145 deg). The legs keep rollQ (the kneel's knee lands in one tick).
  const bendFront = (up, lo, raw, sgn = 1) => {
    const u = unit(up), l = unit(lo), bend = Math.acos(Math.max(-1, Math.min(1, dot(u, l)))) / D, w = smoothK(8, 16, bend), i = perp(l, u);
    if (w <= 0 || len(i) < 1e-6) return raw;
    const F = add(times(unit(i), sgn * w), times(unit(perp(raw, u)), 1 - w));
    return len(F) > 1e-6 ? F : raw;
  };
  const qAng = (a, b) => { const d = Math.abs(a[0] * b[0] + a[1] * b[1] + a[2] * b[2] + a[3] * b[3]); return 2 * Math.acos(Math.min(1, d)) / D; };
  const hingeQ = (upDir, loDir, Fup) => { const u = unit(upDir), l = unit(loDir); return aimQ(l, rot(fromTo(u, l), Fup)); };
  const armFrontQ = (up, fo, v) => {
    const F = unit(perp(bendFront(up, fo, armFront(up, v, chestFwd())), unit(up)));
    return {qu: aimQ(up, F), qf: hingeQ(up, fo, F), F};
  };
  let legs = {};
  const solveLegs = (lfX = lf, only = null) => {
    if (!only) legs = {};
    let need = 0;
    for (const [s, k, F, kp] of [[1, 'l', p.fL, p.kL], [-1, 'r', p.fR, p.kR]]) {
      if (only && !only.includes(k)) continue;
      const H = add(R, rot(Pq, [SK.hipJ[0] * s, SK.hipJ[1], SK.hipJ[2]]));
      const Aw = add(floorP, rot(Ryaw, F)), Ab = add(R, rot(Pq, [F[0], F[1] - HIP_Y, F[2]]));
      let A = lerp(Aw, Ab, lfX);
      if (wSeat > 0) {
        const Hy = rot(conj(Ryaw), sub(H, floorP));
        A = lerp(A, add(floorP, rot(Ryaw, [Hy[0], 0, Hy[2] - .36])), wSeat);
      }
      let pole = rot(lf > .5 ? Pq : Ryaw, kp || [s * .12, 0, -1]);
      // kneeling: the right knee bends toward its spot on the floor, down-forward of the hip joint (the bend plane turns at most
      // 40 deg / tick: the knee lands one tick after the patch's full weight; a faster swing breaks the 120 deg / tick gate)
      if (k === 'r' && wKnee > 0) pole = unit(lerp(unit(pole), unit(rot(Ryaw, [0, -.55, -.83])), wKnee));
      const fwd = rot(lf > .5 ? Pq : Ryaw, [0, 0, -1]);
      // the planted-feet drop: how far the hip joint must come down for the leg to reach a planted target (cm)
      const fLift = (k === 'l' ? p.fLiftL : p.fLiftR) || 0;
      if (lf < .5 && F[1] <= .0066 && !fLift && wSeat < .5 && wKnee < .5) {
        const hz = Math.hypot(A[0] - H[0], A[2] - H[2]), dy = H[1] - A[1];
        if (hz < LEG_REACH) need = Math.max(need, dy - Math.sqrt(LEG_REACH * LEG_REACH - hz * hz));
      }
      let sol, thQ, shQ;
      // the boot loop (the sole end on the floor); the kneeling right shin rests on its knee (the kneel root sets her height),
      // only its foot end is kept off the floor
      const kneel = k === 'r' && wKnee > .5, hp = hullOf('shin_' + k, 'shin_' + k), hpts = kneel ? hp.filter(P => P[1] < -.2) : hp;
      const solveAt = Aq => {
        sol = ikReach(H, Aq, SK.thigh, SK.shin, pole, prev['leg' + k]);
        const kv = times(sol.v, -1);
        thQ = rollQ('th' + k, sub(sol.E, H), armFront(sub(sol.E, H), kv, fwd));
        shQ = rollQ('sh' + k, sub(sol.W, sol.E), armFront(sub(sol.W, sol.E), kv, fwd));
        return minY(hpts, sol.E, shQ);
      };
      const low0 = solveAt(A);
      if (low0 < .002) {
        // raise the target by the depth (up to 4 steps), then bisect an overshoot back to 0.002-0.004: a raise also turns the
        // shin, so one step can leave an inclined planted shin hovering
        let lo = 0, hi = .003 - low0, lhi = solveAt(add(A, [0, hi, 0]));
        for (let it = 0; it < 3 && lhi < .002; it++) { lo = hi; hi += .003 - lhi; lhi = solveAt(add(A, [0, hi, 0])); }
        for (let it = 0; it < 8 && lhi > .004; it++) {
          const m = (lo + hi) / 2, lm = solveAt(add(A, [0, m, 0]));
          if (lm >= .002) { hi = m; lhi = lm; } else lo = m;
        }
        A = add(A, [0, hi, 0]);
        solveAt(A);
      }
      // a stepping sole (retarget PATCHES 'ASIDE': fLiftL / fLiftR) lifts over its planted height
      if (fLift > 0) { A = add(A, [0, fLift, 0]); solveAt(A); }
      part('thigh_' + k, H, thQ); part('shin_' + k, sol.E, shQ);
      keep['leg' + k] = sol.v;
      legs[k] = {H, E: sol.E, W: sol.W, short: sol.short};
    }
    return need;
  };
  let needDrop = solveLegs();
  if (wLie > 0) {
    // lying: the legs ride the pelvis (their points in the pelvis frame, solved at the un-rocked frame); the incline / chin tip /
    // rock chosen on the grid (pass 1; pass 2 applies the plan); the root lift rests the lowest of pelvis / torso / head / legs
    // on the floor; the legs re-solved
    // the provisional legs solved high above the floor (no boot loop bends them), then carried as pelvis-frame points
    const R0 = R, Rhi = add(R, [0, 5, 0]);
    R = Rhi; ({Pq, Wst, Cq, Nb, Hq} = frame(R, lie, assist)); solveLegs(1);
    const iP = conj(Pq), legPts = [];
    for (const n of ['thigh_l', 'thigh_r', 'shin_l', 'shin_r']) for (const P of worldPoints(n, n, o[n])) legPts.push(rot(iP, sub(P, Rhi)));
    R = R0;
    if (!pass2) {
      const best = lieSearch(p, R, frame, prev.lie, legPts);
      lie = {incl: best.incl * wLie, tip: best.tip * wLie, rock: best.rock * wLie};
      keep.lie = best;
    }
    const F0 = frame(R, lie, assist);
    let low = Math.min(...[['pelvis', R, F0.Pq], ['torso', F0.Wst, F0.Cq], ['head', F0.Nb, F0.Hq]].map(([n, t, Q]) => minY(hullOf(n, n), t, Q)));
    for (const P of legPts) low = Math.min(low, R[1] + rot(F0.Pq, P)[1]);
    R = add(R, [0, (.002 - low) * wLie, 0]);
    ({Pq, Wst, Cq, Nb, Hq} = frame(R, lie, assist));
    needDrop = solveLegs();
  }
  GUARD.used.incl = lie.incl; GUARD.used.tip = lie.tip; setS('rock', lie.rock);
  if (wKnee > 0) {
    // the right knee on the floor: the root height where the lowest shin_r hull point near the knee is 0.002 (secant
    // iterations; the legs re-solved each time), blended in by wKnee
    const kneeLow = () => { const v = o.shin_r, M = qm(v.q); let low = Infinity;
      for (const P of hullOf('shin_r', 'shin_r')) if (P[1] >= -.08) low = Math.min(low, v.t[1] + M[1][0] * P[0] + M[1][1] * P[1] + M[1][2] * P[2]);
      return low; };
    const at = y => { R = [R[0], y, R[2]]; ({Pq, Wst, Cq, Nb, Hq} = frame(R, lie, assist)); needDrop = solveLegs(); return kneeLow() - .002; };
    const y0 = R[1];
    let a = y0, fa = kneeLow() - .002, b = Math.max(y0 - .12, Math.min(y0 + .25, y0 - fa)), fb = at(b);
    for (let it = 0; it < 8 && Math.abs(fb) > 5e-4; it++) {
      const c = Math.abs(fb - fa) > 1e-6 ? b - fb * (b - a) / (fb - fa) : b - fb;
      a = b; fa = fb; b = Math.max(y0 - .12, Math.min(y0 + .25, c)); fb = at(b);
    }
    // at full weight a knee that cannot land this tick (the bend plane still turning) leaves the root where the source has it:
    // no dip of the hips before the knee lands
    if (wKnee >= FULL && Math.abs(fb) > .01) b = y0;
    if (wKnee < 1 || b === y0) at(y0 + (b - y0) * wKnee);
  }
  GUARD.used.drop = Math.min(GUARD_BOUND.drop, (drop + (needDrop > .003 ? needDrop : 0)) * 100);
  part('pelvis', R, Pq); part('torso', Wst, Cq); part('head', Nb, Hq); part('face', Nb, Hq);

  // ---- 5. the hip scabbard (closeY toward the left hand at the iai grip; the two-axis floor guard) ----
  let scHipT = add(R, rot(Pq, SK.scabHip));
  const sh0 = p.scHip || [0, 0];
  const hipQ = cy => mul(Pq, mul(q([sh0[0], sh0[1] + cy, 0]), bladeQ(SK.scabHipDir, [0, 1, 0])));
  let closeY = pls('closeY');
  let scHipQ = hipQ(closeY);
  const SL0 = () => add(Wst, rot(Cq, [SK.shoulder[0], SK.shoulder[1], SK.shoulder[2]]));
  if ((p.hiL || 0) >= .5 && (p.scab || 'hip') === 'hip') {
    // the hilt within the left arm's reach: the scabbard yaws about its mouth (the right hand at the throat turns it)
    const shortAt = cy => Math.max(0, len(sub(add(scHipT, rot(hipQ(cy), [0, SK.hilt, 0])), SL0())) - ARM_REACH);
    if (shortAt(closeY) > .005) {
      let best = closeY, bs = shortAt(closeY);
      for (const sg of [1, -1]) for (let a = 2; a < GUARD_BOUND.closeY; a += 2) { const c = closeY + sg * a; if (Math.abs(c) >= GUARD_BOUND.closeY) break; const s = shortAt(c); if (s < bs - 1e-4) { bs = s; best = c; } }
      closeY = best; scHipQ = hipQ(closeY);
    }
  }
  setS('closeY', closeY);
  const scHull = hullOf('scabbard', 'scabbard');
  scHipQ = clearFloor(scHipT, scHipQ, scHull, rot(Pq, [1, 0, 0]), .03, GUARD_BOUND.scab, 0, 'scab');
  if (minY(scHull, scHipT, scHipQ) < .03 - 1e-3 || pl('scabY')) scHipQ = clearFloor(scHipT, scHipQ, scHull, rot(Pq, [0, 1, 0]), .03, GUARD_BOUND.scabY, 0, 'scabY');
  // V1 (HR-47): the sword drawn along the hip scabbard's axis (its hilt and guard where the seated hilt sat) and the left fist on it
  // keep out of her torso (a bowed / turned torso sweeps its front over the hilt at her right hip: cs1's iai draw, 162): the hip
  // scabbard's mouth moves forward along the pelvis's front by the least that clears the hilt's axis / guard and the fist's centre
  // line (toward her left shoulder) by CLEAR_M (guard scabFwd, cm, planned; only through the draw / sheathe blend)
  {
    let f = pl('scabFwd') / 100;
    if (!ctx.pre && (p.scab || 'hip') === 'hip' && (p.sword || 'hand') === 'hand' && (p.shW || 0) > 0) {   // (blend-in: the plan only)
      const fwd = rot(Pq, [0, 0, -1]), g = rot(scHipQ, [0, SK.hilt, 0]), pts = [...HILT_AXIS, ...GUARD_RIM].map(P => rot(scHipQ, [P[0], P[1] + SK.hilt, P[2]]));
      { const toS = unit(sub(SL0(), add(scHipT, g))); for (const P of FIST_AXIS) pts.push(add(g, times(toS, -P[1] - SK.fore))); }
      const need = x => { const T = add(scHipT, times(fwd, x)); let w = -Infinity; for (const P of pts) w = Math.max(w, boxDepth(add(T, P), o.torso, BOX.torso) + CLEAR_M); return w; };
      const top = GUARD_BOUND.scabFwd / 100 - .011;
      if (need(f) > 0) {
        let lo = f, hi = Math.min(top, f + .01);
        while (need(hi) > 0 && hi < top) { lo = hi; hi = Math.min(top, hi + .01); }
        for (let k = 0; k < 6; k++) { const m = (lo + hi) / 2; if (need(m) <= 0) hi = m; else lo = m; }
        f = hi;
      }
    }
    if (f > 0) { scHipT = add(scHipT, times(rot(Pq, [0, 0, -1]), f)); GUARD.used.scabFwd = f * 100; }
  }
  let scT = null, scQ = null;
  const hiltOf = () => add(scT || scHipT, rot(scQ || scHipQ, [0, SK.hilt, 0]));
  const throatOf = () => add(scHipT, rot(scHipQ, [0, SK.throat, 0]));

  // ---- 6. the worn hat's frame (the brim targets of the hands) ----
  // (hatT: the worn hat pulled out of its seat: pitch (- = the front down) and roll in degrees, a shift along the head's up axis in blocks)
  const hatTn = p.hatT || [0, 0, 0];
  const hatWorn = () => ({t: add(Nb, rot(Hq, add(SK.brim, [0, hatTn[2], 0]))), q: mul(Hq, q([SK.brimTilt + hatTn[0], 0, hatTn[1]]))});
  const brimHold = (bz, side, hat = hatWorn()) => {
    const az = Math.max(SK.brimHold.azMin, Math.min(SK.brimHold.azMax, bz + SK.brimHold.azAdd));
    return add(add(hat.t, rot(hat.q, times(dirBE(-side * az, 0), SK.brimHold.r))), [0, SK.brimHold.dy, 0]);
  };

  // ---- 7. hand targets ----
  const shoulderOf = s => add(Wst, rot(Cq, [SK.shoulder[0] * s, SK.shoulder[1], SK.shoulder[2]]));
  let SL = shoulderOf(1), SR = shoulderOf(-1);
  const armDir = (a, side) => { const P = a[0] * D, B = a[1] * D * side, y = -Math.cos(P), z = -Math.sin(P); return [-y * Math.sin(B), y * Math.cos(B), z]; };
  const poleOf = (pp, s) => rot(Cq, pp ? [pp[0] * s, pp[1], pp[2]] : [s * .55, -.35, .75]);
  // the arm's shoulder -> hand direction turns at most ARM_TURN degrees per tick (world frame; a fast sweep of a short arm would
  // flip it in one tick: the hand lags a little, the sword grip follows the hand)
  const armSolve = (k, S, target, pole) => {
    const pd = prev['ad' + k], pl = prev['al' + k], d0 = sub(target, S);
    let L0 = len(d0);
    // ... and folds / unfolds at most ARM_FOLD b per tick (a kip-up swings the shoulder past a grip held in the yaw frame)
    if (pl !== undefined && L0 > 1e-6) { const L1 = Math.max(pl - ARM_FOLD, Math.min(pl + ARM_FOLD, Math.min(L0, ARM_REACH))); target = add(S, times(d0, L1 / L0)); L0 = L1; }
    if (pd && L0 > 1e-6) { const d = rateLimit(unit(sub(target, S)), pd, null, ARM_TURN); target = add(S, times(d, L0)); }
    let sol = ikReach(S, target, SK.armU, SK.fore, pole, prev['arm' + k]);
    // the upper arm too: a folding arm whose elbow would swing more than ARM_TURN degrees keeps its elbow on the previous side
    const pu = prev['ud' + k], ud = unit(sub(sol.E, S));
    if (pu && Math.acos(Math.max(-1, Math.min(1, dot(pu, ud)))) / D > ARM_TURN) {
      const alt = ikReach(S, target, SK.armU, SK.fore, pu, null), ua = unit(sub(alt.E, S));
      if (dot(pu, ua) > dot(pu, ud)) sol = alt;
    }
    // S2d round 2: where the upper arm or the forearm would still turn more than LIMB_TURN degrees in one tick (a folded arm
    // whose bend plane flips as the target passes the pole line: the elbow orbiting the shoulder), the bend plane is chosen
    // round the shoulder -> grip line (5-degree steps) for the smallest of the two turns; the grip point is unchanged.
    // S2d round 3 (C3-2): the turn is the segment's whole turn (swing and roll: the hinge gives the arm one front, armFrontQ), and
    // where the upper arm would roll more than LIMB_ROLL degrees about itself (a fold starting off the previous bend plane), the
    // bend plane is chosen so the elbow keeps pointing where it pointed, as long as no segment turns past LIMB_TURN for it
    const pf = prev['fd' + k], pF = prev['f_ua' + k], pA = prev['a_ua' + k], pQf = prev['qf' + k];
    if (pu && pf) {
      const turn = (a0, b0) => Math.acos(Math.max(-1, Math.min(1, dot(a0, b0)))) / D;
      const W = sol.W, d = sub(W, S), L = len(d);
      if (L > 1e-4) {
        const u = unit(d), pQu = pF && pA ? aimQ(pA, pF) : null;
        const measure = (E, v) => {
          const uu = sub(E, S), ll = sub(W, E);
          if (!pQu || !pQf) return {t: Math.max(turn(pu, unit(uu)), turn(pf, unit(ll))), r: 0};
          const A = armFrontQ(uu, ll, v), U = unit(uu), P0 = perp(rot(fromTo(pA, U), pF), U);
          const r = len(P0) > 1e-6 ? Math.abs(Math.atan2(dot(cross(unit(P0), A.F), U), dot(unit(P0), A.F))) / D : 0;
          return {t: Math.max(qAng(pQu, A.qu), qAng(pQf, A.qf)), r};
        };
        const m0 = measure(sol.E, sol.v);
        if (m0.t > LIMB_TURN || m0.r > LIMB_ROLL) {
          const a = SK.armU, b = SK.fore, cosA = Math.max(-1, Math.min(1, (a * a + L * L - b * b) / (2 * a * L))), sinA = Math.sqrt(1 - cosA * cosA);
          const e0 = len(perp(sol.v, u)) > 1e-6 ? unit(perp(sol.v, u)) : unit(perp([0, -1, 0], u)), e1 = cross(u, e0);
          const cost = (m, ph) => (m0.t > LIMB_TURN ? m.t : 3 * Math.max(0, m.t - LIMB_TURN) + Math.max(0, m.r - LIMB_ROLL)) + .02 * ph;
          let best = {c: cost(m0, 0), E: sol.E, v: sol.v};
          for (let ph = 5; ph < 360; ph += 5) {
            const r = ph * D, v = add(times(e0, Math.cos(r)), times(e1, Math.sin(r)));
            const E = add(S, add(times(u, a * cosA), times(v, a * sinA))), c = cost(measure(E, v), Math.min(ph, 360 - ph));
            if (c < best.c) best = {c, E, v};
          }
          sol = {...sol, E: best.E, v: best.v};
        }
      }
    }
    keep['arm' + k] = sol.v; keep['ud' + k] = unit(sub(sol.E, S)); keep['fd' + k] = unit(sub(sol.W, sol.E));
    keep['ad' + k] = unit(sub(sol.W, S)); keep['al' + k] = len(sub(sol.W, S));
    return sol;
  };
  const prevAx = n => (prev.ax && prev.ax[n]) || [0, -1, 0];
  const prevFl = () => hist(1)?.forearm_l?.q || ID;
  // the contact a hand reaches for this tick: {kind, T (target), w} (the strongest weight wins; recorded as a shortfall)
  const handTargets = side => {
    const k = side > 0 ? 'l' : 'r', S = side > 0 ? SL : SR, a = side > 0 ? p.aL : p.aR;
    let T = add(S, times(rot(Cq, armDir(a, side)), a[2] * (SK.armU + SK.fore)));
    const cts = [];
    const w = side > 0 ? (p.plwL || 0) : (p.plwR || 0), P = side > 0 ? p.plL : p.plR;
    if (w > 0 && P) {
      let PT = add(floorP, rot(Ryaw, P)), kind = 'floor';
      if (p.stone && p.stone[k]) { PT = stoneTarget(k, p.stone[k]); kind = 'stone'; }
      else if (p.kneelHat && side < 0) kind = 'hatfloor';
      T = lerp(T, PT, w);
      if (w >= FULL) cts.push({kind, T: PT, w});
    }
    const bw = side > 0 ? (p.bwL || 0) : (p.bwR || 0);
    if (bw > 0) { const bz = side > 0 ? (p.bzL ?? 35) : (p.bzR ?? 35), B = brimHold(bz, side); T = lerp(T, B, bw); if (bw >= FULL) cts.push({kind: 'brim', T: B, w: bw, az: Math.max(SK.brimHold.azMin, Math.min(SK.brimHold.azMax, bz + SK.brimHold.azAdd))}); }
    if (side > 0 && (p.hiL || 0) > 0) { const H = hiltOf(); T = lerp(T, H, p.hiL); if (p.hiL >= FULL) cts.push({kind: 'hilt', T: H, w: p.hiL}); }
    if (side < 0 && (p.hsR || 0) > 0) { const H = throatOf(); T = lerp(T, H, p.hsR); if (p.hsR >= FULL) cts.push({kind: 'throat', T: H, w: p.hsR}); }
    if (side < 0 && wLip > 0) { const M = add(Nb, rot(Hq, SK.lipMouth)), H = sub(M, times(prevAx('forearm_r'), CUP.hand)); T = lerp(T, H, wLip); if (wLip >= FULL) cts.push({kind: 'lips', T: H, w: wLip}); }
    if (side > 0 && (p.lipL || 0) > 0) {
      // the bottle at her lips: its rim (BOTTLE.h - BOTTLE.neck above the fist along the bottle) on the mouth point
      const bq = mul(Hq, q([p.botH || 0, 0, 0])), H = sub(add(Nb, rot(Hq, SK.lipBottle)), rot(bq, [0, (BOTTLE.h - BOTTLE.neck) * (p.botS ?? 1), 0]));
      T = lerp(T, H, p.lipL); if (p.lipL >= FULL) cts.push({kind: 'lipsL', T: H, w: p.lipL});
    }
    if (side < 0 && p.hatX && p.hatX.hold) {
      // the hat hand-overs: the right hand to the hat's hold point (the pre-roll before a pickup, the put-on before a release)
      const hp = hatHoldPoint(p.hatX.hold);
      if (hp) { T = lerp(T, hp, p.hatX.hw); if (p.hatX.hw >= FULL) cts.push({kind: p.hatX.hold === 'world' ? 'hatfloor' : 'hat', T: hp, w: p.hatX.hw}); }
    }
    return {T, cts};
  };
  // the stone rule (seated; the kit's item spots, SUP): the bottle's neck in the left fist with its base on the spot, the cup's
  // base on its spot under the right fist (the frames of the previous tick); an empty hand stays at the item's hold point
  function stoneTarget(k, item) {
    if (k === 'l') {
      const bq = hist(1)?.bottle?.q || mul(prevFl(), q([p.botT || 0, 0, 0]));
      return add(rot(Ryaw, SUP.bottle), rot(bq, [0, BOTTLE.neck, 0]));
    }
    const cq = mul(Ryaw, q([p.cupT || 0, 0, 0]));
    return sub(add(rot(Ryaw, SUP.cup), rot(cq, [0, CUP.centre, 0])), times(prevAx('forearm_r'), CUP.hand));
  }
  // the hold point of a hat state (where the right hand takes / leaves the hat)
  const hatHoldPoint = st => {
    if (st === 'worn') return brimHold(p.bzR ?? 35, -1);
    if (st === 'back') {
      // the rim point of the back hat nearest her right shoulder (the top edge is out of a player-size arm's reach)
      const t = add(Wst, rot(Cq, add(SK.hatBack, [0, 0, pl('hatBackZ') / 100]))), d = rot(conj(Cq), sub(SR, t));
      const r = unit([d[0], d[1], 0]);
      return add(t, rot(Cq, times(r, HAT.R - .04)));
    }
    if (st === 'world' && p.hwS) { const c = p.hwS; return [c[0] - Math.sign(c[0]) * (HAT.R - .02), c[1] + HAT_FLOOR_HOLD, c[2]]; }
    return null;
  };

  // ---- 8. blade, arms ----
  const Cw = add(R, rot(Ryaw, SK.swing));
  let {G, SQ} = freeBlade(p, R, Ryaw, SL, Cw);
  const scab = p.scab || 'hip';
  const hold = (p.hold ?? 1) > .5;
  const shW = Math.max(0, Math.min(1, p.shW || 0));
  const sw = p.sword || 'hand';
  let solR, gripR, solL, gripL, tgtL = null, tgtR = null;
  const ctsL = [], ctsR = [];
  // planned blade corrections (pass 2+): the push of the grip (torso frame) and the turn of the blade about the grip
  const bp = plan.bPush, bt = plan.bTurn;
  const swordFree = sw === 'hand' && shW < .5 && hold;
  if (swordFree && bp && bp.v > 0) G = add(G, times(rot(Cq, bp.dir), bp.v / 100));
  if (swordFree && bt && bt.v > 0) SQ = mul(qa(unit(rot(Cq, bt.dir)), bt.v), SQ);
  const solveRight = (extra = [0, 0, 0]) => {
    const {T, cts} = handTargets(-1);
    ctsR.length = 0; ctsR.push(...cts);
    if (scab === 'hand') {
      const d = rot(Ryaw, dirBE(p.scB ?? 0, p.scE ?? 80));
      tgtR = add(T, extra);
      solR = armSolve('r', SR, tgtR, poleOf(p.pR, -1));
      gripR = solR.W;
      scQ = mul(qa(unit(d), p.scR || 0), bladeQ(d, rot(Ryaw, [0, 0, -1])));
      scT = sub(gripR, times(unit(d), p.scOff || 0));
      // the hand-held scabbard's floor guard: turned up about the fist (the smallest turn, either sense) to clear 0.03
      ({scT, scQ} = scabHandFloor(gripR, scT, scQ));
    } else {
      const rh = hold ? Math.max(0, Math.min(1, p.rh || 0)) : 0;
      const sy = rot(SQ, [0, 1, 0]);
      tgtR = add(lerp(T, add(G, times(sy, -SK.twoHand)), rh), extra);
      if (rh >= FULL) ctsR.push({kind: 'twohand', T: tgtR, w: rh});
      solR = armSolve('r', SR, tgtR, poleOf(p.pR, -1));
      gripR = solR.W;
    }
  };
  function scabHandFloor(g, t, Q) {
    const hull = hullOf('scabbard', 'scabbard'), rel = rot(conj(Q), sub(t, g));
    const lowAt = (ax, a) => { const Qa = mul(qa(ax, a), Q); return g[1] + Math.min(...hull.map(P => rot(Qa, add(rel, P))[1])); };
    const d = rot(Q, [0, 1, 0]), ax = safeAxis(cross(d, [0, 1, 0]));
    const a0 = Math.min(GUARD.min.scabH || 0, GUARD_BOUND.scabH - 1);
    let best = null;
    for (const sg of [1, -1]) {
      const axS = times(ax, sg);
      for (let a = a0; a < GUARD_BOUND.scabH; a += (a < a0 + 1e-9 && a0 > 0 ? 1 : 2)) if (lowAt(axS, a) >= .03) { if (!best || a < best.a) best = {a, ax: axS}; break; }
    }
    if (!best) { if (lowAt(ax, 0) < .03) GUARD.used.scabH = GUARD_BOUND.scabH; return {scT: t, scQ: Q}; }
    if (best.a > 0) GUARD.used.scabH = Math.max(GUARD.used.scabH || 0, best.a);
    const Qa = mul(qa(best.ax, best.a), Q);
    return {scT: add(g, rot(Qa, rel)), scQ: Qa};
  }
  let sheathe = null;
  const solveLeft = () => {
    if (shW > 0) {
      const sT = scT || scHipT, sQ = scQ || scHipQ;
      const ax = rot(sQ, [0, 1, 0]), back = times(ax, -1);
      const depth = (p.sh || 0) * (SWORD.tip - SWORD.guard);
      const Gsh = add(sT, times(back, SWORD.tip - depth));
      // on the scabbard's axis the blade takes the scabbard's edge frame (S2d: independent of the free blade, so SH0' = the
      // on-axis pose exactly and the draw / sheathe blends turn the blade at most shW of the way)
      const edgeQ = bladeQ(ax, rot(sQ, [0, 0, -1]));
      if (!sheathe) sheathe = {G0: G, SQ0: SQ};
      G = lerp(sheathe.G0, Gsh, shW); SQ = slerp(sheathe.SQ0, edgeQ, shW);
    }
    ctsL.length = 0;
    if (hold) {
      // lying (the DOWN family): the sword arm rests on the floor beside her, the hand outside her hip (0.42 b out in the torso
      // frame) and lowered until the arm's lowest point is on the floor (bisection), blended in by wLie; before she leaves the
      // floor (a kip's launch) the arm lifts off over the 3 ticks before (guard armUp, percent, planned from the launch tick);
      // the grip follows
      const wRest = wLie >= .5 && shW < .5 && sw === 'hand' ? sm((wLie - .5) / .5) : 0;
      keep.rest = wRest;
      if ((prev.rest || 0) > .5 && wRest < .5) GUARD.used.armUp = 100;
      const wr = Math.min(wRest, 1 - pl('armUp') / 100);
      if (wr > 0) {
        const Gt = rot(conj(Cq), sub(G, Wst));
        const Gx = add(Wst, rot(Cq, [Math.max(Gt[0], .42), Gt[1], Gt[2]]));
        const lowAt = dy => { solL = armSolve('l', SL, sub(Gx, [0, dy, 0]), poleOf(p.pL, 1)); const E = solL.E, W = solL.W;
          const up = sub(E, SL), fo = sub(W, E);
          const {qu: ua, qf: fa} = armFrontQ(up, fo, solL.v);
          return Math.min(minY(hullOf('arm_l', 'arm_l'), SL, ua), minY(hullOf(HAND_MODELS.forearm_l[p.hL || 'grip'], 'forearm_l'), E, fa)); };
        let lo = 0, hi = .5;
        if (lowAt(0) > .002) { for (let k = 0; k < 12; k++) { const md = (lo + hi) / 2; if (lowAt(md) >= .002) lo = md; else hi = md; } }
        G = lerp(G, sub(Gx, [0, lo, 0]), wr);
      }
      tgtL = G;
      solL = armSolve('l', SL, G, poleOf(p.pL, 1));
      gripL = solL.W;
      if (shW >= FULL) ctsL.push({kind: 'sheathe', T: G, w: shW});
      // the grip follows the hand where the arm falls short (through a draw / sheathe blend too: only the blade fully on the
      // scabbard's axis stays there)
      if (len(sub(gripL, G)) > .002 && shW < .999) G = gripL;
    } else {
      const {T, cts} = handTargets(1);
      ctsL.push(...cts);
      tgtL = T;
      solL = armSolve('l', SL, T, poleOf(p.pL, 1));
      gripL = solL.W;
    }
  };
  solveRight();
  if (!scT) { scT = scHipT; scQ = scHipQ; }
  solveLeft();
  // the prop closure: the left hand short of a point on the hand-held scabbard (the hilt, the sheathe) -> the right hand (the
  // scabbard) comes toward it by the shortfall (planned: guard close, a vector in the yaw frame)
  // (a mostly drawn blade, shW < 0.5, is the free blade's: no closure)
  const leftOnScab = scab === 'hand' && (((p.hiL || 0) >= .5 && !hold) || (hold && shW >= .5));
  {
    const cp = plan.close;
    let extra = cp && cp.v > 0 ? rot(Ryaw, times(cp.dir, cp.v / 100)) : [0, 0, 0];
    if (len(extra) > 0) { solveRight(extra); sheathe = null; solveLeft(); }
    let total = extra;
    if (leftOnScab) {
      for (let it = 0; it < 3; it++) {
        // the scabbard (with the left hand's target on it) comes toward the left hand by the shortfall
        const sh = sub(tgtL, gripL);
        if (len(sh) < .005) break;
        total = sub(total, sh);
        if (len(total) > GUARD_BOUND.close / 100) total = times(total, GUARD_BOUND.close / 100 / len(total));
        solveRight(total); sheathe = null; solveLeft();
      }
    }
    if (len(total) > 1e-6) GUARD.used.close = {v: len(total) * 100, dir: rot(conj(Ryaw), unit(total))};
  }

  // ---- 9. reach assists: a contact still short by > 0.01 turns the torso (and the head for the brim) toward it ----
  // (a sheathe into the hip scabbard counts: its point rides the pelvis, a torso turn brings the left shoulder to it; the
  // hand-held scabbard comes to the left hand by the closure instead)
  const allCts = () => [...ctsL.map(c => ({...c, side: 1})), ...ctsR.map(c => ({...c, side: -1}))]
    .filter(c => c.kind !== 'twohand' && (c.kind !== 'sheathe' || scab === 'hip'));
  {
    const cts = allCts();
    const shortOf = (F, c) => {
      const S = add(F.Wst, rot(F.Cq, [SK.shoulder[0] * c.side, SK.shoulder[1], SK.shoulder[2]]));
      let T = c.T;
      if (c.kind === 'brim') { const ht = {t: add(F.Nb, rot(F.Hq, SK.brim)), q: mul(F.Hq, q([SK.brimTilt, 0, 0]))}; T = brimHold(c.side > 0 ? (p.bzL ?? 35) : (p.bzR ?? 35), c.side, ht); }
      else if (c.kind === 'lips') T = sub(add(F.Nb, rot(F.Hq, SK.lipMouth)), times(prevAx('forearm_r'), CUP.hand));
      return Math.max(0, len(sub(T, S)) - ARM_REACH);
    };
    const worst = as => Math.max(0, ...cts.map(c => shortOf(frame(R, lie, as), c)));
    const s0 = worst(assist);
    if (cts.length && s0 > .01) {
      const brim = cts.some(c => c.kind === 'brim');
      let best = {...assist}, bv = s0, bc = 0;
      const cost = as => Math.abs(as.y - assist.y) + Math.abs(as.p - assist.p) + Math.abs(as.r - assist.r) + Math.abs(as.hr - assist.hr);
      const tryA = as => { const v = worst(as), c = cost(as); if (v < bv - 1e-4 || (Math.abs(v - bv) < 1e-4 && c < bc)) { bv = v; best = as; bc = c; } };
      if (brim) {
        const side = cts.find(c => c.kind === 'brim').side;
        for (let h = 0; h < GUARD_BOUND.aHeadR; h += 1) for (let r = -GUARD_BOUND.aTorR + 2; r <= GUARD_BOUND.aTorR - 2; r += 2) {
          const as = {...assist, hr: assist.hr - side * h, r: assist.r + r};
          if (Math.abs(as.hr) >= GUARD_BOUND.aHeadR || Math.abs(as.r) >= GUARD_BOUND.aTorR) continue;
          const v = worst(as), c = cost(as);
          if ((v <= .01 && (bv > .01 || c < bc)) || (bv > .01 && v < bv - 1e-4)) { bv = v; best = as; bc = c; }
        }
      } else {
        for (let y = -GUARD_BOUND.aTorY + 1; y <= GUARD_BOUND.aTorY - 1; y += 2) for (let pp = -GUARD_BOUND.aTorP + 1; pp <= GUARD_BOUND.aTorP - 1; pp += 2)
          for (let r = -GUARD_BOUND.aTorR + 2; r <= GUARD_BOUND.aTorR - 2; r += 2) {
            const as = {y: assist.y + y, p: assist.p + pp, r: assist.r + r, hr: assist.hr};
            if (Math.abs(as.y) >= GUARD_BOUND.aTorY || Math.abs(as.p) >= GUARD_BOUND.aTorP || Math.abs(as.r) >= GUARD_BOUND.aTorR) continue;
            // the smallest turn that brings the contact within 0.01 (else the one that helps most)
            const v = worst(as), c = cost(as);
            if ((v <= .01 && (bv > .01 || c < bc)) || (bv > .01 && v < bv - 1e-4)) { bv = v; best = as; bc = c; }
          }
      }
      if (cost(best) > 0) {
        Object.assign(assist, best);
        ({Pq, Wst, Cq, Nb, Hq} = frame(R, lie, assist));
        part('torso', Wst, Cq); part('head', Nb, Hq); part('face', Nb, Hq);
        SL = shoulderOf(1); SR = shoulderOf(-1);
        sheathe = null;
        ({G, SQ} = freeBlade(p, R, Ryaw, SL, Cw));
        if (swordFree && bp && bp.v > 0) G = add(G, times(rot(Cq, bp.dir), bp.v / 100));
        if (swordFree && bt && bt.v > 0) SQ = mul(qa(unit(rot(Cq, bt.dir)), bt.v), SQ);
        scT = null; scQ = null;
        const cl = GUARD.used.close ? rot(Ryaw, times(GUARD.used.close.dir, GUARD.used.close.v / 100)) : [0, 0, 0];
        solveRight(cl);
        if (!scT) { scT = scHipT; scQ = scHipQ; }
        solveLeft();
      }
    }
    setS('aTorY', assist.y); setS('aTorP', assist.p); setS('aTorR', assist.r); setS('aHeadR', assist.hr);
  }
  // ---- 9b. (V1, HR-47) the fists, the hilt and the guard out of her head and torso ----
  // S2a's overhead / high grips, retargeted onto the player-size arm (0.59 b from a 1.39-b shoulder), put the sword fist, the grip
  // and the guard inside the 8-px head (the blade grew out of the hat crown), and the held hilt's pommel sits in her torso in most
  // sword stances. Like hatClear, the sword grip (guard gripClear: the blade translated with it, its rotation = the attack direction
  // kept) and a free hand's target (handClearL / handClearR) move out of the head and torso base boxes: a vector in cm in the torso
  // frame, planned with ONE direction per span of ticks that need it (the builder's planOf: the direction of the span's largest
  // push, its size dilated by the slope: a hand pushed round her head one way never swaps to the other way through it), the planned
  // push first, then further along its direction, then what this tick still needs. Only horizontal moves in the torso frame (down
  // out of the head is into the torso, up out of the torso into the head, down out of the torso into the pelvis): of 16 directions
  // the smallest move that clears with the samples moved rigidly, ranked with a preference for the front, then the hand's own side
  // (the overhead guard becomes a high guard in front of or beside her head: the player-size arm cannot reach over it; a two-hand
  // grip raised with the blade laid back comes forward of her face, the blade guard below then stands the blade up out of her
  // head), behind or across her head only where nothing else holds, and for the direction of the tick before; the best few
  // verified with the arms solved (a two-hand right fist within 0.08 of its spot on the hilt). The fist's centre line, the hilt's
  // axis and the guard disc clear by CLEAR_M, in the head also the fist's box (the lower half of the forearm). Stage 2 runs after
  // the blade-body guard (a blade turned about the grip swings the pommel; the grip only moves on, never the blade deeper into her)
  const clearAcc = {gripClear: [0, 0, 0], handClearL: [0, 0, 0], handClearR: [0, 0, 0]}, clearTab = {}, clearBad = {};
  const twoH = hold && (p.rh || 0) >= .5 && scab !== 'hand';
  const clearHands = stage => {
    const iC = conj(Cq), boxes = [[o.head, BOX.head, true], [o.torso, BOX.torso, false]];
    const [flo, fhi] = BOX.forearm_l, FIST_BOX = [];
    for (let i = 0; i <= 2; i++) for (let j = 0; j <= 3; j++) for (let k = 0; k <= 2; k++)
      FIST_BOX.push([flo[0] + (fhi[0] - flo[0]) * i / 2, flo[1] + (fhi[1] - flo[1]) * .5 * j / 3, flo[2] + (fhi[2] - flo[2]) * k / 2]);
    // the samples of a solved arm (forearm frame) and of the sword at a grip: {ax: world points, hd: world points (the head only)}
    const fistPts = (S, sol, into) => {
      const up = sub(sol.E, S), fo = sub(sol.W, sol.E), qf = armFrontQ(up, fo, sol.v).qf;
      for (const P of FIST_AXIS) into.ax.push(add(sol.E, rot(qf, P)));
      for (const P of FIST_BOX) into.hd.push(add(sol.E, rot(qf, P)));
    };
    const swordPts = (g, into) => { for (const P of [...HILT_AXIS, ...GUARD_RIM]) into.ax.push(add(g, rot(SQ, P))); };
    // the violation of a sample set moved by s along d (> 0: inside): the axis samples' depth + CLEAR_M, the fist box's in the head
    // + 0.005, the extra term (a two-hand right fist off its spot by more than 0.08; stage 2: the blade deeper in her body)
    const prep = pts => ({extra: pts.extra ?? -Infinity, b: boxes.map(([v, box, isHead]) => { const iq = conj(v.q);
      return {box, iq, ax: pts.ax.map(P => rot(iq, sub(P, v.t))), hd: isHead ? pts.hd.map(P => rot(iq, sub(P, v.t))) : []}; })});
    const viol = (pp, d = null, s = 0) => {
      let w = d ? -Infinity : pp.extra;
      for (const b of pp.b) {
        const [lo, hi] = b.box, m = d ? times(rot(b.iq, d), s) : [0, 0, 0];
        const dep = L => { const x = L[0] + m[0], y = L[1] + m[1], z = L[2] + m[2]; return Math.min(x - lo[0], hi[0] - x, y - lo[1], hi[1] - y, z - lo[2], hi[2] - z); };
        for (const L of b.ax) { const v = dep(L) + CLEAR_M; if (v > w) w = v; }
        for (const L of b.hd) { const v = dep(L) + .005; if (v > w) w = v; }
      }
      return w;
    };
    // the push of one guard at this stage; tryAt(push) re-solves and returns the sample set; side = +1 the left hand (her left,
    // +x), -1 the right; returns this stage's push (world)
    // the rigid move along a direction from an origin that clears a sample set (bisected to 1/16 cm), or null within the bound
    const rigidS = (pp, d, o, base, bound) => {
      let s = null;
      for (let x = .01; len(add(add(base, o), times(d, x))) <= bound; x += .01) if (viol(pp, d, x) <= 0) { s = x; break; }
      if (s === null) return null;
      let lo = s - .01, hi = s;
      for (let k = 0; k < 4; k++) { const m = (lo + hi) / 2; if (viol(pp, d, m) <= 0) hi = m; else lo = m; }
      return hi;
    };
    // the push of one guard at this stage; tryAt(push) re-solves and returns the sample set; side = +1 the left hand (her left,
    // +x), -1 the right; returns this stage's push (world). Stage 1 also reports, for the builder's planner (planOf: one direction
    // per tick by least cost over the clip), the rigid move from none along each of the 16 directions with its preference cost
    // (clearTab) and whether the planned push failed to clear (clearBad)
    const clearPush = (name, side, tryAt) => {
      const bound = GUARD_BOUND[name] / 100 - .011, base = clearAcc[name], pc = stage === 1 ? plan[name] : null;
      const p0 = pc && pc.v > 0 ? times(rot(Cq, pc.dir), Math.min(pc.v / 100, bound)) : [0, 0, 0];
      const tw = name === 'gripClear' && twoH;
      // the preference cost of a direction (b): the front first, then the hand's own side (a two-hand grip: its right hand cannot
      // follow to her left), behind her head or across it dearest, off the floor while she lies on her sword arm's rest
      const penOf = (sa, ca) => (tw ? .15 : name === 'gripClear' ? 0 : .03) * Math.max(0, sa) + (sa < -1e-6 ? .18 * -sa + .03 : 0) + (ca < -1e-6 ? (tw ? 1 : .35) * -ca : 0)
        + (name === 'gripClear' ? .5 * Math.abs(ca) * (keep.rest || 0) : 0);
      const D16 = Array.from({length: 16}, (_, i) => { const a = i * Math.PI / 8, sa = Math.sin(a), ca = Math.cos(a); return {dl: [side * sa, 0, -ca], pen: penOf(sa, ca)}; });
      const pts0 = prep(tryAt([0, 0, 0]));
      if (stage === 1 && viol(pts0) > 0) clearTab[name] = D16.map(({dl, pen}) => [+(rigidS(pts0, rot(Cq, dl), [0, 0, 0], base, bound) ?? -1).toFixed(4), +pen.toFixed(3), +dl[0].toFixed(4), +dl[2].toFixed(4)]);
      let pts = len(p0) > 1e-6 ? prep(tryAt(p0)) : pts0;
      const v0 = viol(pts), c0 = pts.extra;
      // (a one-shot clip's blend-in ticks, never shown: only the planned push, continuous with the ticks after them)
      if (v0 <= 0 || ctx.pre) return p0;
      if (stage === 1 && len(p0) > 1e-6) clearBad[name] = rot(iC, unit(p0));
      // the candidates: the planned direction (further along it) or stage 1's, then the 16 horizontal ones from the planned push,
      // and (where a push was planned) the 16 from none: a planned push that no longer holds gives way to a move from where the hand
      // is (dearer by 0.15 x its distance from the plan)
      const pd = prev['gc_' + name], cands = [];
      const lead = len(p0) > 1e-6 ? unit(rot(iC, p0)) : len(base) > 1e-6 ? unit(rot(iC, base)) : null;
      const origins = [{o: p0, pts}];
      if (len(p0) > 1e-6) origins.push({o: [0, 0, 0], pts: pts0});
      for (const org of origins) {
        const dirs = lead && org.o === p0 ? [{dl: lead, pen: -1}, ...D16] : D16;
        for (const {dl, pen} of dirs) {
          const d = rot(Cq, dl), hi = rigidS(org.pts, d, org.o, base, bound);
          if (hi === null) continue;
          const push = add(org.o, times(d, hi));
          const cont = pd && dot(pd, dl) > .86 ? -.06 : 0, away = org.o === p0 ? 0 : .15 * len(sub(push, p0));
          cands.push({c: hi + pen + cont + away, d, dl, s: hi, push});
        }
      }
      cands.sort((x, y) => x.c - y.c);
      // verify with the arms solved (a target the arm falls short of moves further along its direction, <= 0.05): the planned
      // direction further on first, then (a planned push the arm cannot reach: the plan's ramps round a push it needs) the largest
      // share of the planned push that clears, then the best few others; where none clears, the move that keeps the hand's other
      // terms (the extra: a two-hand right fist on its spot, the left hand on the scabbard's hilt, the blade no deeper, the floor,
      // the held scabbard pointing away) and of those the least violation (within 0.005 the smaller move; the planned push itself is
      // a candidate)
      let best = {v: v0, c: c0, push: p0};
      const better = (a, b) => ((a.v <= 0) !== (b.v <= 0) ? a.v <= 0 : (a.c <= 0) !== (b.c <= 0) ? a.c <= 0
        : a.v < b.v - .005 || (a.v < b.v + .005 && len(a.push) < len(b.push)));
      const verify = (push, d) => {
        let pp = prep(tryAt(push)), v = viol(pp);
        for (let k = 0; d && k < 5 && v > 0; k++) {
          const P2 = add(push, times(d, .01));
          if (len(add(base, P2)) > bound) break;
          push = P2; pp = prep(tryAt(push)); v = viol(pp);
        }
        const r = {v, c: pp.extra, push};
        if (better(r, best)) best = r;
        return v <= 0;
      };
      const leadC = cands.find(cd => cd.c < -.5);
      if (leadC && verify(leadC.push, leadC.d)) return best.push;
      if (len(p0) > 1e-6) for (const f of [.85, .7, .55, .4, .25, .1]) if (verify(times(p0, f), null)) return best.push;
      for (const cd of cands.filter(cd => cd !== leadC).slice(0, 10)) if (verify(cd.push, cd.d)) break;
      return best.push;
    };
    const clV = GUARD.used.close ? rot(Ryaw, times(GUARD.used.close.dir, GUARD.used.close.v / 100)) : [0, 0, 0];
    // the sword grip (stage 1: the blade free in her left hand, not in a sheathe blend; stage 2: also a draw / sheathe blend that
    // the blade guard moved, the blade not yet on the scabbard's axis)
    if (swordFree || (stage === 2 && hold && sw === 'hand' && shW < .999)) {
      const G0 = G;
      // stage 2: the blade may not go deeper into her body than the blade guard left it
      const swPts = hullOf('sword', 'sword'), lowSw = g => g[1] + Math.min(...swPts.map(P => rot(SQ, P)[1]));
      const bd = g => (bladeDeep(g, SQ, 0)?.d || 0), bd0 = bd(G0), fl0 = stage === 2 ? Math.min(lowSw(G0), swordClear) : 0;
      const tryG = pv => {
        G = add(G0, pv); tgtL = G;
        solL = armSolve('l', SL, G, poleOf(p.pL, 1)); gripL = solL.W;
        if (len(sub(gripL, G)) > .002) G = gripL;
        if (twoH) solveRight(clV);
        const pts = {ax: [], hd: []};
        fistPts(SL, solL, pts); swordPts(G, pts);
        if (twoH) { fistPts(SR, solR, pts); pts.extra = len(sub(gripR, tgtR)) - .10; }
        if (stage === 2) pts.extra = Math.max(pts.extra ?? -Infinity, bd(G) - bd0 - .002, fl0 - .002 - lowSw(G));
        else pts.extra = Math.max(pts.extra ?? -Infinity, bd(G) - Math.max(bd0, 0) - .02);
        return pts;
      };
      const push = clearPush('gripClear', 1, tryG);
      let pp = prep(tryG(push));
      // stage 2, where no move clears the hilt / guard (a two-hand grip beside her head: the right arm reaches no further) and
      // not at a clip event (the attack direction there is the hazard's): the smallest turn of the blade about the grip (3-degree
      // steps, <= 21 deg, about the two axes across it), added to the blade guard's turn (bTurn, planned with it)
      if (stage === 2 && viol(pp) > 0 && !ctx.ev && !ctx.pre) {
        const SQ0 = SQ, ax0 = rot(SQ0, [0, 1, 0]), e1 = safeAxis(perp(rot(Cq, [1, 0, 0]), ax0)), e2 = safeAxis(cross(ax0, e1));
        let tilt = null;
        for (let a = 3; a <= 30 && !tilt; a += 3) for (const axis of [e1, times(e1, -1), e2, times(e2, -1)]) {
          SQ = mul(qa(axis, a), SQ0);
          if (viol(prep(tryG(push))) <= 0) { tilt = {a, axis}; break; }
        }
        SQ = tilt ? mul(qa(tilt.axis, tilt.a), SQ0) : SQ0;
        tryG(push);
        if (tilt) {
          const T = mul(qa(tilt.axis, tilt.a), turnA > 0 && turnAx ? qa(unit(turnAx), turnA) : ID), w = Math.min(1, Math.abs(T[3]));
          const ang = 2 * Math.acos(w) / D, axv = times([T[0], T[1], T[2]], Math.sign(T[3]) || 1);
          if (len(axv) > 1e-9) { turnA = ang; turnAx = unit(axv); GUARD.used.bTurn = {v: turnA, dir: rot(conj(Cq), turnAx)}; }
        }
      }
      clearAcc.gripClear = add(clearAcc.gripClear, push);
      // a two-hand right fist the grip's move left inside her (the right arm's reach, its turn per tick): the right hand's own
      // target moves out (guard handClearR), off its spot on the hilt by at most 0.11 (the suite's two-hand limit 0.12)
      if (twoH) {
        const spot = tgtR, R0 = {ax: [], hd: []};
        fistPts(SR, solR, R0);
        if (viol(prep(R0)) > 0) {
          const tryR2 = pv => { solveRight(add(clV, add(clearAcc.handClearR, pv))); const pts = {ax: [], hd: []}; fistPts(SR, solR, pts); pts.extra = len(sub(gripR, spot)) - .11; return pts; };
          const pr = clearPush('handClearR', -1, tryR2);
          tryR2(pr);
          clearAcc.handClearR = add(clearAcc.handClearR, pr);
        }
      }
    }
    if (stage === 2) return;
    // the scabbard in her right hand with the left hand on its hilt, drawing or sheathing from it (intro_end's draw): the right
    // hand's target moves, the scabbard and the left hand follow (the closure: the left hand's target is on the scabbard)
    if (leftOnScab) {
      const Gs = G, SQs = SQ;
      const tryS = pv => {
        G = Gs; SQ = SQs; sheathe = null;
        solveRight(add(clV, pv)); solveLeft();
        const pts = {ax: [], hd: [], extra: len(sub(gripL, tgtL)) - .03};
        fistPts(SR, solR, pts); fistPts(SL, solL, pts);
        if (sw === 'hand') swordPts(G, pts);
        else if (sw === 'sheathed') for (const P of [...HILT_AXIS, ...GUARD_RIM]) pts.ax.push(add(scT, rot(scQ, [P[0], P[1] + SK.hilt, P[2]])));
        return pts;
      };
      const push = clearPush('handClearR', -1, tryS);
      tryS(push);
      clearAcc.handClearR = push;
    }
    // a free hand (no contact, not on the grip, not holding the sword): its target
    const freeHand = side => {
      if ((side > 0 ? ctsL : ctsR).length) return false;
      if (side > 0) return !hold && !(p.plwL > 0) && !(p.bwL > 0) && !(p.hiL > 0);
      return !twoH && !(p.plwR > 0) && !(p.bwR > 0) && !(p.hsR > 0) && !(wLip > 0) && !(p.hatX && p.hatX.hold) && !leftOnScab;
    };
    if (freeHand(-1)) {
      // (the scabbard in her right hand with the sword sheathed: its seated hilt keeps out of her head and torso too)
      const tryR = pv => {
        solveRight(add(clV, pv)); const pts = {ax: [], hd: []}; fistPts(SR, solR, pts);
        if (scab === 'hand' && sw === 'sheathed') for (const P of [...HILT_AXIS, ...GUARD_RIM]) pts.ax.push(add(scT, rot(scQ, [P[0], P[1] + SK.hilt, P[2]])));
        // (the hand-held scabbard keeps pointing away from her forearm: its tip >= 0.55 of its length farther from the elbow
        // than its mouth, the suite's held-props rule, with 0.01 to spare)
        if (scab === 'hand') pts.extra = len(sub(scT, solR.E)) + .55 * SCAB.L + .01 - len(sub(add(scT, rot(scQ, [0, SCAB.L, 0])), solR.E));
        return pts;
      };
      const push = clearPush('handClearR', -1, tryR);
      tryR(push);
      clearAcc.handClearR = push;
    }
    if (freeHand(1)) {
      const T0 = tgtL;
      const tryL = pv => { tgtL = add(T0, pv); solL = armSolve('l', SL, tgtL, poleOf(p.pL, 1)); gripL = solL.W; const pts = {ax: [], hd: []}; fistPts(SL, solL, pts); return pts; };
      // (12-22g: not while the bottle is at her lips, lipL: there the fist belongs before her mouth, and the push opened a gap of a
      // fist between the neck and the mouth)
      const push = times(clearPush('handClearL', 1, tryL), 1 - (p.lipL || 0));
      tryL(push);
      clearAcc.handClearL = push;
    }
  };
  const clearRecord = () => {
    for (const [name, push] of Object.entries(clearAcc)) if (len(push) > 1e-5 || clearTab[name]) {
      GUARD.used[name] = {v: Math.min(GUARD_BOUND[name], len(push) * 100), dir: len(push) > 1e-5 ? rot(conj(Cq), unit(push)) : [0, 0, -1],
        ...(clearTab[name] ? {tab: clearTab[name]} : {}), ...(clearBad[name] ? {bad: clearBad[name]} : {})};
      if (len(push) > 1e-5) keep['gc_' + name] = unit(rot(conj(Cq), push));
    }
  };
  // ---- 10. the blade-body guard (sword in hand): push the grip out of her body, then turn the blade; then groundSword ----
  const armSegs = () => {
    for (const [k, S, sol] of [['l', SL, solL], ['r', SR, solR]]) {
      const up = sub(sol.E, S), fo = sub(sol.W, sol.E);
      const A = armFrontQ(up, fo, sol.v);
      keep['f_ua' + k] = A.F; keep['a_ua' + k] = unit(up); keep['qf' + k] = A.qf;
      part('arm_' + k, S, A.qu); part('forearm_' + k, sol.E, A.qf);
    }
  };
  // (the free right forearm too: only a hand on the scabbard / the throat / the grip / the hat holds near the blade by design)
  const bladeParts = scab !== 'hand' && (p.hsR || 0) < .5 && (p.rh || 0) < .5 && (p.hat || 'worn') !== 'hand' ? [...BLADE_BODY, 'forearm_r'] : BLADE_BODY;
  const bladeDeep = (Gx, SQx, margin = .02, parts = bladeParts) => {
    const ax = rot(SQx, [0, 1, 0]); let best = null;
    for (const n of parts) {
      const v = o[n]; if (!v) continue;
      const [lo, hi] = BOX[n], iq = conj(v.q);
      for (let k = 0; k <= 24; k++) {
        const y = SWORD.bladeLo + (SWORD.tip - SWORD.bladeLo) * k / 24, P = add(Gx, times(ax, y));
        const L = rot(iq, sub(P, v.t));
        let dm = Infinity, ai = 0, sg = 1;
        for (let i = 0; i < 3; i++) { const a = L[i] - lo[i], b = hi[i] - L[i]; if (a < dm) { dm = a; ai = i; sg = -1; } if (b < dm) { dm = b; ai = i; sg = 1; } }
        if (dm > -margin && (!best || dm > best.d)) { const e = [0, 0, 0]; e[ai] = sg; best = {d: dm, n: rot(v.q, e), part: n, y}; }
      }
    }
    return best;
  };
  clearHands(1);
  armSegs();
  // the stone rule with this tick's forearms: the targets above used the previous tick's frames; the refinements put the
  // bottle's base / the cup's base on its spot (the item swaps in or out of the hand there; a relaxed fixed point, <= 8
  // rounds: the forearm turns with the target, the plain iteration oscillates)
  if (p.stone) for (let it = 0; it < 8; it++) {
    const cL = ctsL.find(c => c.kind === 'stone'), cR = ctsR.find(c => c.kind === 'stone');
    if (!cL && !cR) break;
    let err = 0;
    if (cL) {
      const bq = mul(o.forearm_l.q, q([p.botT || 0, 0, 0])), spot = rot(Ryaw, SUP.bottle);
      err = Math.max(err, len(sub(sub(gripL, rot(bq, [0, BOTTLE.neck, 0])), spot)));
      cL.T = lerp(cL.T, add(spot, rot(bq, [0, BOTTLE.neck, 0])), .55); tgtL = cL.T;
      solL = armSolve('l', SL, cL.T, poleOf(p.pL, 1)); gripL = solL.W;
    }
    if (cR) {
      const cq = mul(Ryaw, q([p.cupT || 0, 0, 0])), axR = rot(o.forearm_r.q, [0, -1, 0]), spot = add(rot(Ryaw, SUP.cup), rot(cq, [0, CUP.centre, 0]));
      err = Math.max(err, len(sub(add(gripR, times(axR, CUP.hand)), spot)));
      cR.T = lerp(cR.T, sub(spot, times(axR, CUP.hand)), .55); tgtR = cR.T;
      solR = armSolve('r', SR, cR.T, poleOf(p.pR, -1)); gripR = solR.W;
    }
    armSegs();
    if (err < .004) break;
  }
  const swordClear = .10 + (.03 - .10) * wLie;
  let pushV = bp && swordFree && bp.v > 0 ? times(rot(Cq, bp.dir), bp.v / 100) : [0, 0, 0];
  let turnA = bt && swordFree && bt.v > 0 ? bt.v : 0, turnAx = bt && bt.v > 0 ? rot(Cq, bt.dir) : null;
  // the guard also runs through a draw / sheathe blend (the blade between the free pose and the scabbard's axis can sweep
  // through her head: intro_end's overhead draw); only the blade fully on the axis (shW 1) is left alone
  if (sw === 'hand' && hold && shW < .999) {
    for (let it = 0; it < 6; it++) {
      const b = bladeDeep(G, SQ); if (!b) break;
      const ax = rot(SQ, [0, 1, 0]);
      let push = perp(b.n, ax); push = len(push) < .2 ? b.n : unit(push);
      let step = times(push, b.d + .02 + .005);
      const room = (GUARD_BOUND.bPush - 1) / 100 - len(pushV);
      if (room < .005) break;
      if (len(step) > room) step = times(push, room);
      // the grip moves only as far as the sword arm takes it along the push (else stage 2 turns the blade)
      const G0 = G, sol = armSolve('l', SL, add(G, step), poleOf(p.pL, 1));
      const moved = dot(sub(sol.W, G0), push);
      if (moved < .5 * len(step)) { armSolve('l', SL, G0, poleOf(p.pL, 1)); break; }
      solL = sol; gripL = sol.W; G = gripL;
      pushV = add(pushV, sub(G, G0));
      if ((p.rh || 0) >= .5 && scab !== 'hand') solveRight();
      armSegs();
    }
    // stage 2: still inside -> turn the blade about the grip away from the body by the smallest angle (6-degree steps; about
    // the axis across the blade and the push normal, then about the normal), preferring a turn that also keeps the blade off
    // the floor (groundSword's clearance)
    let b = bladeDeep(G, SQ);
    if (b) {
      const ax = rot(SQ, [0, 1, 0]), pts = hullOf('sword', 'sword');
      const offFloor = Qx => G[1] + Math.min(...pts.map(P => rot(Qx, P)[1])) >= swordClear - 1e-3;
      let best = null;
      for (const pass of [0, 1]) {
        for (const axis of [safeAxis(cross(ax, b.n)), safeAxis(perp(b.n, ax))]) for (const sg of [1, -1]) {
          for (let a = 6; a < GUARD_BOUND.bTurn - turnA; a += 6) {
            if (best && a >= best.a) break;
            const Q2 = mul(qa(times(axis, sg), a), SQ);
            if (!bladeDeep(G, Q2) && (pass || offFloor(Q2))) { best = {a, Q2, axis: times(axis, sg)}; break; }
          }
        }
        if (best) break;
      }
      if (best) { SQ = best.Q2; turnA += best.a; turnAx = best.axis; }
    }
  }
  if (len(pushV) > 1e-5) GUARD.used.bPush = {v: len(pushV) * 100, dir: rot(conj(Cq), unit(pushV))};
  if (turnA > 0 && turnAx) GUARD.used.bTurn = {v: turnA, dir: rot(conj(Cq), unit(turnAx))};
  if (sw === 'hand' && shW < .999) SQ = groundSword(G, SQ, rot(Ryaw, [0, 0, -1]), swordClear);
  clearHands(2);
  clearRecord();
  armSegs();
  const bladeResidue = sw === 'hand' && shW < .999 && hold ? (bladeDeep(G, SQ, 0)?.d || 0) : 0;

  // ---- limb floor guard: an arm whose hull dips below 0.002 raises its target by the deficit ----
  const armLow = k => Math.min(minY(hullOf('arm_' + k, 'arm_' + k), o['arm_' + k].t, o['arm_' + k].q), minY(hullOf(k === 'l' ? HAND_MODELS.forearm_l[p.hL || 'grip'] : HAND_MODELS.forearm_r[p.hR || 'open'], 'forearm_' + k), o['forearm_' + k].t, o['forearm_' + k].q));
  for (const k of ['l', 'r']) {
    for (let it = 0; it < 3; it++) {
      const low = armLow(k);
      if (low >= .002 - 1e-4) break;
      const dy = [0, .002 - low + .001, 0];
      if (k === 'l') {
        if (hold) { G = add(G, dy); }
        tgtL = add(tgtL, dy);
        solL = armSolve('l', SL, tgtL, poleOf(p.pL, 1)); gripL = solL.W;
        if (hold && shW < .999) G = gripL;
      } else {
        tgtR = add(tgtR, dy);
        solR = armSolve('r', SR, tgtR, poleOf(p.pR, -1)); gripR = solR.W;
        if (scab === 'hand') { const d = rot(Ryaw, dirBE(p.scB ?? 0, p.scE ?? 80)); scT = sub(gripR, times(unit(d), p.scOff || 0)); }
      }
      armSegs();
    }
  }
  stretch.arm = Math.max(solL.stretch || 1, solR.stretch || 1);
  // the hip scabbard keeps out of her free right arm hanging at her side (design risk 16: idle / idle2 / walk): it yaws about its
  // mouth (the pelvis's up axis) by the smallest angle, either sense, that puts its hull and axis 0.01 outside the right forearm
  // and upper arm (it may graze her hip: 0.04 into the torso / pelvis / right thigh, its own thickness), its tip >= 0.03 above
  // the floor; inward only (its body toward straight back, away from the arm), the best turn up to 40 degrees where none
  // clears (guard scabArm, planned; where a hand holds the hip scabbard's hilt / throat, or its floor guards turn it, at most 4
  // degrees of the planned turn stay: the hand's contact holds)
  if (scab === 'hip' && shW < .5) {
    const free = (p.hsR || 0) < .5 && (p.hiL || 0) < .5 && (GUARD.used.scab || 0) < .5 && (GUARD.used.scabY || 0) < .5;
    const ax = rot(Pq, [0, 1, 0]), a0 = Math.min(pl('scabArm'), free ? GUARD_BOUND.scabArm - 1 : 4), sg0 = 1;
    let best = null;
    if (free) {
      const hull = hullOf('scabbard', 'scabbard'), pts = [...hull];
      for (let k = 1; k <= 24; k++) pts.push([0, SCAB.L * k / 24, 0]);
      const into = (Qx, n, mg) => { const v = o[n], [lo, hi] = BOX[n], iq = conj(v.q); let w = -1;
        for (const P of pts) { const L = rot(iq, sub(add(scHipT, rot(Qx, P)), v.t)); w = Math.max(w, Math.min(L[0] - lo[0], hi[0] - L[0], L[1] - lo[1], hi[1] - L[1], L[2] - lo[2], hi[2] - L[2]) + mg); } return w; };
      const bad = Qx => Math.max(into(Qx, 'forearm_r', .01), into(Qx, 'arm_r', .01), into(Qx, 'torso', -.04), into(Qx, 'pelvis', -.04), into(Qx, 'thigh_r', -.04),
        .03 - 1e-3 - minY(hull, scHipT, Qx), 0);
      for (let a = a0; a <= 40; a += 1) {
        const b = bad(a ? mul(qa(ax, sg0 * a), scHipQ) : scHipQ);
        if (!best || b < best.b - 1e-4 || (Math.abs(b - best.b) < 1e-4 && a < best.a)) best = {a, sg: sg0, b};
        if (b <= 0) break;
      }
    } else if (a0 > 0) best = {a: a0, sg: sg0, b: 0};
    if (best && best.a > 0) {
      const Q2 = mul(qa(ax, best.sg * best.a), scHipQ);
      if (scT === scHipT) scQ = Q2;
      scHipQ = Q2;
    }
    GUARD.used.scabArm = best ? best.a : 0;
  }
  // ---- 11. sword, glow, scabbard, sheathed hilt ----
  const swS = sw === 'hand' ? 1 : 0;
  part('sword', G, SQ, swS); part('sword_glow', G, SQ, swS);
  const scS = scab === 'gone' ? 0 : 1;
  part('scabbard', scT, scQ, scS);
  part('hilt_sheathed', scT, scQ, sw === 'sheathed' && scab !== 'gone' ? 1 : 0);

  // ---- 12. hat (worn / back / hand / world / gone; the hand-overs) and its strings ----
  const hat = p.hat || 'worn';
  const hatState = st => {
    if (st === 'worn' || st === 'gone') return hatWorn();
    if (st === 'back') {
      let z = pl('hatBackZ') / 100;
      // the head clearance: the brim disc (torso frame) behind every head point within its circle by 0.02
      const hp = hullOf('head', 'head'), M = qm(mul(conj(Cq), Hq)), nb = rot(conj(Cq), sub(Nb, Wst)), c = SK.hatBack;
      let need = 0;
      const pts = [...hp];
      const [lo, hi] = BOX.head_layer;
      for (let i = 0; i <= 4; i++) for (let j = 0; j <= 4; j++) pts.push([lo[0] + (hi[0] - lo[0]) * i / 4, lo[1] + (hi[1] - lo[1]) * j / 4, hi[2]]);
      for (const P of pts) {
        const x = nb[0] + M[0][0] * P[0] + M[0][1] * P[1] + M[0][2] * P[2], y = nb[1] + M[1][0] * P[0] + M[1][1] * P[1] + M[1][2] * P[2], zz = nb[2] + M[2][0] * P[0] + M[2][1] * P[1] + M[2][2] * P[2];
        if (x * x + (y - c[1]) ** 2 <= (HAT.R + .02) ** 2) need = Math.max(need, zz + .02 - (c[2] + z));
      }
      if (need > 0) z = Math.min(GUARD_BOUND.hatBackZ / 100, z + need);
      GUARD.used.hatBackZ = z * 100;
      return {t: add(Wst, rot(Cq, add(SK.hatBack, [0, 0, z]))), q: mul(Cq, q([90, 0, 0]))};
    }
    if (st === 'hand') {
      const D1 = unit(rot(Ryaw, dirBE(p.hhB ?? -90, p.hhE ?? 0))), N1 = unit(rot(Ryaw, dirBE(...(p.hhN || [-90, 0]))));
      let Nn = perp(N1, D1); if (len(Nn) < 1e-3) Nn = perp([0, 1, 0], D1);
      return {t: add(gripR, times(D1, SK.hatHand)), q: basisQ(cross(unit(Nn), unit(times(D1, -1))), unit(Nn), unit(times(D1, -1)))};
    }
    // world: a rest spot (hwS) or a re-anchored flight (hwF: {t, q})
    if (p.hwF) return {t: [...p.hwF.t], q: p.hwF.q};
    return {t: [...(p.hwS || [1, .02, -.35])], q: p.hwSq || mul(Ryaw, q(p.hwE || [0, 0, 0]))};
  };
  let H = hatState(hat), hS = hat === 'gone' ? 0 : 1;
  const hatHull = hullOf('hat_p1', 'hat');
  // the state itself clears the floor (a turn about the horizontal axis under its up axis); a hand-over blend then only lifts.
  // S2d round 2: not the worn hat (a turned brim would sink into the top of her head: g_vert's flip); the support pass's lift
  // carries a worn hat off the floor with her whole body
  if (hS && hat !== 'world' && hat !== 'worn') H = {t: H.t, q: clearFloor(H.t, H.q, hatHull, safeAxis(cross(rot(H.q, [0, 1, 0]), [0, 1, 0])), .02, GUARD_BOUND.hat, 0, 'hat')};
  if (p.hatX && hat !== 'gone') {
    // the hand-overs: put-on / swing (hatX.to: before the switch the hat blends toward the destination state, on a line or
    // over the back of her head) and pickup (hatX.from: after the switch it blends from the solved hat of the tick before
    // the switch, k ticks back, into the new state)
    const X = p.hatX;
    if (X.to && X.to.bw > 0) {
      const other = hatState(X.to.dest);
      H = X.to.path === 'arc' ? arcBlend(H, other, X.to.bw, Nb, Cq) : {t: lerp(H.t, other.t, X.to.bw), q: slerp(H.q, other.q, X.to.bw)};
    }
    const prevH = X.from && X.from.bw < 1 ? hist(X.from.k)?.hat : null;
    let floor = .002;
    if (prevH && prevH.s[0] > 0) {
      H = {t: lerp(prevH.t, H.t, X.from.bw), q: slerp(prevH.q, H.q, X.from.bw)};
      floor = Math.min(floor, minY(hatHull, prevH.t, prevH.q, 1));   // a pickup off the floor starts where the hat lay
    }
    const lo = minY(hatHull, H.t, H.q, 1);
    if (lo < floor) H = {t: add(H.t, [0, floor - lo, 0]), q: H.q};
  }
  // the hat in her hand, the hand-overs into / out of the hand and the swings between worn and back keep out of her head and
  // torso (guard hatClear, a vector in cm in the torso frame, planned like bPush): the hat moves out along the outward normal of
  // the box face nearest its deepest visible point (iterated) until every visible hat point is 0.02 outside the head / torso base
  // boxes (a player-size arm raised beside the head holds the brim's edge at the head's top corner: the source's hat raised
  // over her head, or lifted off it, would cut it); the guard fades with the hand-over's weight (none at the worn / back end of a
  // blend, none at either end of a swing)
  {
    const X = p.hatX || {}, fromH = X.from && X.from.bw < 1 ? hist(X.from.k)?.hat : null;
    let s = 0;
    if (hS && hat === 'hand') s = X.to && X.to.bw > 0 ? 1 - X.to.bw : fromH && fromH.s[0] > 0 ? X.from.bw : 1;
    else if (hS && (hat === 'worn' || hat === 'back') && X.to && X.to.path === 'arc' && X.to.bw > 0) s = 4 * X.to.bw * (1 - X.to.bw);
    if (s > 1e-3) {
      const hp = hatVisPts(), m = .02 * s, hc = plan.hatClear;
      const deepest = T => {
        let best = null;
        for (const n of ['head', 'torso']) {
          const v = o[n], [lo, hi] = BOX[n], iq = conj(v.q);
          for (const P0 of hp) {
            const L = rot(iq, sub(add(T, rot(H.q, P0)), v.t));
            let dm = Infinity, ai = 0, sg = 1;
            for (let i = 0; i < 3; i++) { const a = L[i] - lo[i], b = hi[i] - L[i]; if (a < dm) { dm = a; ai = i; sg = -1; } if (b < dm) { dm = b; ai = i; sg = 1; } }
            if (!best || dm > best.d) { const e = [0, 0, 0]; e[ai] = sg; best = {d: dm, n: rot(v.q, e)}; }
          }
        }
        return best;
      };
      // (held in her hand, no hand-over blend: the right hand follows the push below as far as the arm reaches)
      const pure = hat === 'hand' && s >= FULL && scab !== 'hand';
      const p0 = hc && hc.v > 0 ? times(rot(Cq, hc.dir), Math.min(hc.v, GUARD_BOUND.hatClear - 1) / 100 * s) : [0, 0, 0];
      let push = p0;
      for (let it = 0; it < 8; it++) {
        const b = deepest(add(H.t, push));
        if (b.d <= -m) break;
        push = add(push, times(b.n, b.d + m + .005));
      }
      // (the faces can trade the deepest point back and forth as the brim sweeps round her head: then straight away from the
      // head's centre, the smallest distance by bisection)
      if (deepest(add(H.t, push)).d > -m) {
        const dir = safeAxis(sub(add(H.t, p0), add(Nb, rot(Hq, [0, .25, 0])))), ok = x => deepest(add(H.t, add(p0, times(dir, x)))).d <= -m;
        let lo = 0, hi = .05;
        while (!ok(hi) && hi < GUARD_BOUND.hatClear / 100) { lo = hi; hi += .05; }
        for (let k = 0; k < 8; k++) { const md = (lo + hi) / 2; if (ok(md)) hi = md; else lo = md; }
        push = add(p0, times(dir, hi));
      }
      if (len(push) > 1e-5) {
        GUARD.used.hatClear = {v: Math.min(GUARD_BOUND.hatClear, len(push) * 100), dir: rot(conj(Cq), unit(push))};
        // the hat held in her hand (no hand-over blend): the right hand follows the push as far as the arm reaches, so it keeps
        // its hold on the brim
        if (pure) {
          const g0 = gripR;
          solR = armSolve('r', SR, add(gripR, push), poleOf(p.pR, -1)); gripR = solR.W; tgtR = add(g0, push);
          armSegs();
          H = {t: add(H.t, push), q: H.q};
        } else H = {t: add(H.t, push), q: H.q};
      }
    }
  }
  const hT = H.t, hQ = H.q;
  part('hat', hT, hQ, hS);
  {
    const pq = hist(2)?._hatQ || hQ;
    // 12-22g: the strings hinge where they are fastened (the front edge under the brim, STRINGS.Z before its centre), not about the
    // brim's centre: turned about the centre, the card's top came up through the brim as two striped tabs
    const A0 = STR_HINGE, hinge = add(hT, rot(hQ, A0)), stOf = Q => sub(hinge, rot(Q, A0));
    let sq = slerp(hQ, pq, .5), st = hT;
    if (hat === 'world') { sq = mul(hQ, q([90, 0, 0])); st = add(hT, rot(hQ, [0, .015 + STRINGS.Z, 0])); }   // lying over the brim, 0.015 above it
    else {
      // the lag (half the hat's turn over 2 ticks) and the 45 % gravity pull; where they would swing a string into her head
      // (its outer layer, 0.005 clear) the pull eases, then the lag (bisection; at none the strings hang in the hat's frame,
      // clear of the worn hat's head by construction)
      // (S2d round 2: tested on the painted strings, STR_PTS: the cards' corners lie outside the strands)
      const [hlo, hhi] = BOX.head_layer, iq = conj(Hq);
      const inHead = Qx => { let w = -1; const Mx = qm(Qx), sT = stOf(Qx); for (const P of STR_PTS) { const W = [sT[0] + Mx[0][0] * P[0] + Mx[0][1] * P[1] + Mx[0][2] * P[2], sT[1] + Mx[1][0] * P[0] + Mx[1][1] * P[1] + Mx[1][2] * P[2], sT[2] + Mx[2][0] * P[0] + Mx[2][1] * P[1] + Mx[2][2] * P[2]];
        const L = rot(iq, sub(W, Nb)); w = Math.max(w, Math.min(L[0] - hlo[0], hhi[0] - L[0], L[1] - hlo[1], hhi[1] - L[1], L[2] - hlo[2], hhi[2] - L[2])); } return w; };
      // (S2d round 2: the lag behind the hat at most 30 degrees: a fast spin no longer swings the strands round into her face)
      const lagTh = 2 * Math.acos(Math.min(1, Math.abs(hQ[0] * pq[0] + hQ[1] * pq[1] + hQ[2] * pq[2] + hQ[3] * pq[3]))) / D, lagCap = lagTh > 60 ? 60 / lagTh : 1;
      // (12-22g: their left-right axis stays in the brim's plane: both strands hang on one card, so a turn about the hat's fore-aft
      // axis lifted the top of one strand through the brim: a dark patch on a hat held out at a slant)
      const inBrim = Q => { const x = rot(mul(conj(hQ), Q), [1, 0, 0]), n = Math.hypot(x[0], x[2]); return n < .2 ? Q : mul(hQ, mul(fromTo(x, [x[0] / n, 0, x[2] / n]), mul(conj(hQ), Q))); };
      const strQ = (lag, pull) => { const s0 = slerp(hQ, pq, .5 * lag * lagCap), down = rot(s0, [0, -1, 0]); return inBrim(mul(slerp(ID, fromTo(down, [0, -1, 0]), .45 * pull * gfade(down)), s0)); };
      sq = strQ(1, 1);
      if (hS && inHead(sq) > -.005) {
        const ease = f => { let lo = 0, hi = 1; for (let k = 0; k < 10; k++) { const md = (lo + hi) / 2; if (inHead(f(md)) <= -.005) lo = md; else hi = md; } return lo; };
        sq = inHead(strQ(1, 0)) <= -.005 ? strQ(1, ease(x => strQ(1, x))) : strQ(ease(x => strQ(x, 0)), 0);
      }
      // still inside (a hat in her hand or on its way to her back: not in the worn frame): the strings turn about the hat's
      // left-right axis out of the head (the smallest turn, either sense; planned like the floor guards)
      if (hS && (inHead(sq) > -.005 || pl('strHead'))) sq = turnClear(sq, Qx => inHead(Qx) <= -.005, safeAxis(rot(sq, [1, 0, 0])), GUARD_BOUND.strHead, 'strHead');
      // (a hat just lifted off the ground: the hinge itself is lower than the clearance, so the strings may lie as low as it is; they
      // turn the way they lay on the brim, toward the hat's front)
      if (hS) sq = clearFloor(hinge, sq, stringHull(), safeAxis(rot(sq, [1, 0, 0])), Math.max(0, Math.min(.02, hinge[1] - .006)), GUARD_BOUND.strings, hinge[1] < .12 ? 1 : 0, 'strings');
      st = stOf(sq);
    }
    part('hat_strings', st, sq, hS);
    Object.defineProperty(o, '_hatQ', {value: hQ, enumerable: false});
  }

  // ---- 13. sash tails (from the knot at her left hip; hang with gravity, lag 3 t); the cup and the bottle ----
  {
    const kt = add(R, rot(Pq, SK.sashKnot));
    const lagK = hist(3)?._sashKnot;
    const outw = rot(Pq, unit([SK.sashKnot[0], 0, SK.sashKnot[2]]));
    let dir = unit(add(add([0, -1, 0], times(rot(Pq, [0, -1, 0]), .35)), times(outw, .34 * (p.skF ?? 1))));
    if (lagK) dir = unit(add(dir, times(sub(lagK, kt), 2.2)));
    dir = rateLimit(dir, prev.sashD, prev.Pq ? mul(Pq, conj(prev.Pq)) : null, 45);
    keep.sashD = dir; keep.Pq = Pq;
    const F = steadyPerp(rot(Pq, [0, 0, -1]), dir, prev.sash, rot(Pq, [0, 0, -1]));
    keep.sash = F;
    let sq = aimQ(dir, F);
    const sHull = hullOf('sash_p1', 'sash_tails');
    sq = clearFloor(kt, sq, sHull, safeAxis(cross(dir, [0, 1, 0])), .03, GUARD_BOUND.sash, 0, 'sash');
    // seated (the kit's stone under her thighs): the tails clear its top inside its footprint by 0.01 (guard sashSeat, planned)
    if (wSeat > 0 || pl('sashSeat')) {
      const iy = conj(Ryaw), onStone = Qx => { const Mx = qm(Qx); for (const P of sHull) {
        const W = [kt[0] + Mx[0][0] * P[0] + Mx[0][1] * P[1] + Mx[0][2] * P[2], kt[1] + Mx[1][0] * P[0] + Mx[1][1] * P[1] + Mx[1][2] * P[2], kt[2] + Mx[2][0] * P[0] + Mx[2][1] * P[1] + Mx[2][2] * P[2]];
        const L = rot(iy, W);
        if (Math.abs(L[0]) < SUP.half + .01 && L[2] > SUP.front - .01 && L[2] < SUP.back + .01 && W[1] < SUP.T + .01) return false; } return true; };
      if (wSeat > 0 && (!onStone(sq) || pl('sashSeat'))) sq = turnClear(sq, onStone, safeAxis(cross(dir, [0, 1, 0])), GUARD_BOUND.sashSeat, 'sashSeat');
    }
    part('sash_tails', kt, sq);
    Object.defineProperty(o, '_sashKnot', {value: kt, enumerable: false});
  }
  {
    const cup = p.cup || 'none', bot = p.bottle || 'none';
    const cupQ = mul(Ryaw, q([p.cupT || 0, 0, 0]));
    const axR = rot(o.forearm_r.q, [0, -1, 0]);
    const cupBase = add(add(gripR, times(axR, CUP.hand)), rot(cupQ, [0, -CUP.centre, 0]));
    if (cup === 'hand') part('cup', cupBase, cupQ);
    else part('cup', cupBase, cupQ, 0);
    // the bottle held by the neck: its neck point (BOTTLE.neck above the base) in the left fist, tilted about it (botT)
    const fl = o.forearm_l.q;
    let botQ = mul(fl, q([p.botT || 0, 0, 0]));
    if ((p.botW || 0) > 0) botQ = slerp(botQ, mul(o.head.q, q([p.botH || 0, 0, 0])), Math.min(1, p.botW));
    const botS = p.botS ?? 1, botBase = sub(add(gripL, rot(fl, [0, .008, 0])), rot(botQ, [0, BOTTLE.neck * botS, 0]));
    if (bot === 'hand') part('bottle', botBase, botQ, botS);
    else part('bottle', botBase, botQ, 0);
    keep.ax = {forearm_r: axR, forearm_l: rot(fl, [0, -1, 0])};
  }

  // ---- 14. support: the generic floor rule (S2a's contact truth, refCore), then S2c's lift-only rule ----
  const lowOf = names => { let m = Infinity; for (const n of names) { const v = o[n]; if (!v || v.s[0] < 1e-4) continue; m = Math.min(m, minY(hullOf(modelOn(n, p), n), v.t, v.q)); } return m; };
  // Touched (S2a's lowest < 0.012), weight (1 - wSeat): the lowest core point to 0.002 (it finishes a partial lying /
  // kneeling root; may be negative: no float). Airborne (>= 0.05): at least (1 - wRoot) min(S_LEG x S2a's height, 0.12) +
  // wRoot 0.002 up (wRoot = max(wSeat, wLie, wKnee)), never pulled down: a full lying / kneeling / seated root keeps her on its
  // support (S2a's LY sat 9 cm up and its kip roll-back lifted off the arms: the lying body rests on the floor until wLie ramps
  // out, then the kip leaves it)
  const wRoot = Math.max(wSeat, wLie, wKnee);
  let dy = 0;
  const lowRef = ctx.ref ? ctx.ref.low : null;
  const coreLow = lowOf(CORE);
  if (lowRef !== null && (p.vis ?? 1) >= .999 && wSeat < 1) {
    const touch = .002 - coreLow, air = Math.max(0, (1 - wRoot) * Math.min(SLEG * lowRef, .12) + wRoot * .002 - coreLow);
    const wa = Math.max(0, Math.min(1, (lowRef - .012) / (.05 - .012)));
    dy = (1 - wa) * touch * (1 - wSeat) + wa * air;
  }
  const moveAll = d => { if (d) for (const [n, v] of Object.entries(o)) if (!((n === 'hat' || n === 'hat_strings') && hat === 'world')) v.t = add(v.t, [0, d, 0]); };
  moveAll(dy);
  // planted feet stay planted: when the touch rule lifted her (a crouch's knee-end corner was the lowest point), a planted
  // foot left hovering is re-planted (that leg re-solved to its floor target from the raised hip joint)
  if (dy > .004) {
    const hov = [['l', p.fL], ['r', p.fR]].filter(([k, F]) => lf < .5 && F[1] <= .0066 && !(k === 'l' ? p.fLiftL : p.fLiftR) && wSeat < .5 && wKnee < .5
      && minY(hullOf('shin_' + k, 'shin_' + k), o['shin_' + k].t, o['shin_' + k].q) > .006).map(([k]) => k);
    if (hov.length) { const R0 = R; R = add(R, [0, dy, 0]); solveLegs(lf, hov); R = R0; }
  }
  let low = lowOf(hat === 'worn' || hat === 'back' ? [...LIFT_PARTS, 'hat'] : LIFT_PARTS);
  const lift = low < .002 ? .002 - low : 0;
  moveAll(lift);
  // a flying world hat (hwF) clears her body (guard hatPush, a vector in the rig frame, planned): out of every body box,
  // away from her body's axis (pelvis -> head centre); the 1.32-b brim leaves from her back as she falls (repel)
  if (hat === 'world' && p.hwF) {
    const hp = hatVisPts(), hpv = plan.hatPush;
    let push = hpv && hpv.v > 0 ? times(hpv.dir, hpv.v / 100) : [0, 0, 0];
    const deepest = T => {
      let w = -1;
      for (const n of HAT_CLEAR) {
        const v = o[n]; if (!v || v.s[0] < 1e-4) continue;
        const [lo, hi] = BOX[n], iq = conj(v.q);
        for (const P0 of hp) {
          const L = rot(iq, sub(add(T, rot(o.hat.q, P0)), v.t));
          w = Math.max(w, Math.min(L[0] - lo[0], hi[0] - L[0], L[1] - lo[1], hi[1] - L[1], L[2] - lo[2], hi[2] - L[2]));
        }
      }
      return w;
    };
    const axisPt = T => {
      const a = o.pelvis.t, ab = sub(add(o.head.t, rot(o.head.q, [0, .25, 0])), a);
      return add(a, times(ab, Math.max(0, Math.min(1, dot(sub(T, a), ab) / Math.max(1e-9, dot(ab, ab))))));
    };
    let T = add(o.hat.t, push);
    // (2 cm clear: the display's interpolation between keys must not bring the brim back in)
    for (let it = 0; it < 8; it++) {
      const d = deepest(T); if (d <= -.02) break;
      const step = times(safeAxis(sub(T, axisPt(T))), d + .035);
      T = add(T, step); push = add(push, step);
    }
    const mv = sub(T, o.hat.t);
    o.hat.t = T; o.hat_strings.t = add(o.hat_strings.t, mv);
    if (len(push) > 1e-5) GUARD.used.hatPush = {v: Math.min(GUARD_BOUND.hatPush, len(push) * 100), dir: unit(push)};
  }
  // visibility about the body centre
  if ((p.vis ?? 1) !== 1) {
    const c = add(R, [0, SK.vis + dy + lift, 0]);
    for (const v of Object.values(o)) { v.t = add(c, times(sub(v.t, c), p.vis)); v.s = times(v.s, p.vis); }
  }
  // the parts the skin already shows (HIDDEN: the hair, the side locks, the skirt panels) rest at scale 0 in one fixed
  // transform, so a clip keys them once at its tick 0
  for (const n of HIDDEN) o[n] = {t: [0, HIP_Y, 0], q: [0, 0, 0, 1], s: [0, 0, 0]};
  // the contacts: the grip's distance to its target after the moves (world targets stay; body targets moved with her)
  const ctsList = [];
  {
    const mv = dy + lift, WORLD = new Set(['stone', 'floor', 'hatfloor']);
    for (const [cts, g, side] of [[ctsL, gripL, 1], [ctsR, gripR, -1]]) for (const c of cts) {
      const T = WORLD.has(c.kind) ? c.T : add(c.T, [0, mv, 0]), d = len(sub(add(g, [0, mv, 0]), T));
      contacts[c.kind] = Math.max(contacts[c.kind] || 0, d);
      ctsList.push({kind: c.kind, side, d, T, ...(c.az !== undefined ? {az: c.az} : {})});
    }
  }
  // anchors (rig frame, after the support moves): the grips, the blade tip / middle (the left hand while the sword is hidden),
  // the scabbard's mouth, the crown top, the head centre, the chest
  const up = [0, dy + lift, 0];
  const swOn = o.sword.s[0] > 1e-4;
  const gW = o.sword.t, ax = rot(o.sword.q, [0, 1, 0]);
  const anchors = {
    hand_l: add(gripL, up), hand_r: add(gripR, up),
    blade_tip: swOn ? add(gW, times(ax, SWORD.tip)) : add(gripL, up),
    blade_mid: swOn ? add(gW, times(ax, (SWORD.bladeLo + SWORD.tip) / 2)) : add(gripL, up),
    scabbard_mouth: o.scabbard.t, hat_crown: add(o.hat.t, rot(o.hat.q, [0, HAT.crownH + .02, 0])),
    head: add(o.head.t, rot(o.head.q, SK.anchors.head)), chest: add(o.torso.t, rot(o.torso.q, SK.anchors.chest)),
  };
  Object.defineProperty(o, '_anchors', {value: anchors, enumerable: false});
  keep.gs = {...GUARD.prefer, ...GUARD.sense};
  Object.defineProperty(o, '_prev', {value: keep, enumerable: false});
  Object.defineProperty(o, '_lift', {value: lift, enumerable: false});
  Object.defineProperty(o, '_guard', {value: GUARD.used, enumerable: false});
  Object.defineProperty(o, '_contacts', {value: contacts, enumerable: false});
  Object.defineProperty(o, '_stretch', {value: stretch, enumerable: false});
  Object.defineProperty(o, '_support', {value: {dy, lift, coreLow: coreLow + dy + lift, lowRef, wRoot, bladeResidue, grips: {l: add(gripL, up), r: add(gripR, up)},
    targets: {l: tgtL && add(tgtL, up), r: tgtR && add(tgtR, up)}, lie, assist: {...assist}, closeY, cts: ctsList}, enumerable: false});
  return o;
}
// the lying rest: the torso incline toward her front, the chin tip and a rock of the whole figure about the pelvis that
// minimise the largest of the pelvis / torso / head gaps once the lowest of them (and the legs) rests on the floor; 1-degree
// grid, a small preference for small turns and for the previous tick's solution (no flip-flop)
// the kit's seat stone (rig frame, her yaw; request s2d-2) and its item spots: the bottle at her left, the cup at her right
export const SUP = {T: .24, front: -.135, back: .505, half: .6, bottle: [.42, .24, .15], cup: [-.42, .24, .15]};
const SLEG = .765625 / 1.18;
function lieSearch(p, R, frame, prevBest, legPts) {
  let best = null;
  const zero = {y: 0, p: 0, r: 0, hr: 0};
  // the grid stops one degree inside every bound (a planned value at its bound is a build error)
  for (let rock = -GUARD_BOUND.rock + 1; rock <= GUARD_BOUND.rock - 1; rock++) {
    let legLow = Infinity;
    const F0 = frame(R, {incl: 0, tip: 0, rock}, zero);
    for (const P of legPts) legLow = Math.min(legLow, R[1] + rot(F0.Pq, P)[1]);
    const pel = minY(hullOf('pelvis', 'pelvis'), R, F0.Pq);
    for (let incl = 0; incl < GUARD_BOUND.incl; incl++) for (let tip = 0; tip < GUARD_BOUND.tip; tip++) {
      const F = frame(R, {incl, tip, rock}, zero);
      const lows = [pel, minY(hullOf('torso', 'torso'), F.Wst, F.Cq), minY(hullOf('head', 'head'), F.Nb, F.Hq)];
      const low = Math.min(...lows, legLow);
      // gaps up to 0.035 are free (the design's prototypes: 0.01-0.035); beyond, the largest gap dominates; then the
      // smallest turns, ties to the previous tick's solution (weighted below the turns: a turn no longer needed relaxes,
      // at the planner's 5 deg/t)
      const gap = Math.max(...lows) - low;
      let cost = 10 * Math.max(0, gap - .035) + gap * .05 + .001 * (incl + tip + Math.abs(rock));
      if (prevBest) cost += .0005 * (Math.abs(incl - prevBest.incl) + Math.abs(tip - prevBest.tip) + Math.abs(rock - prevBest.rock));
      if (!best || cost < best.cost - 1e-12) best = {incl, tip, rock, cost, gap, lows: lows.map(x => x - low)};
    }
  }
  return best;
}
// the swing of the hat between worn and back (or back and worn): its position about the neck in the torso frame turns from
// over the head to behind the back on an arc (polar: angle and radius interpolated), the rotation slerped
function arcBlend(A, B, w, Nb, Cq) {
  const ic = conj(Cq), a = rot(ic, sub(A.t, Nb)), b = rot(ic, sub(B.t, Nb));
  const ang = v => Math.atan2(v[2], v[1]), rad = v => Math.hypot(v[1], v[2]);
  const t = ang(a) + (ang(b) - ang(a)) * w, r = rad(a) + (rad(b) - rad(a)) * w, x = a[0] + (b[0] - a[0]) * w;
  return {t: add(Nb, rot(Cq, [x, r * Math.cos(t), r * Math.sin(t)])), q: slerp(A.q, B.q, w)};
}
// turn the sword about its grip (smallest turn, iterated) until its whole hull is `clear` b above the floor
function groundSword(G, Q, fwd = [0, 0, -1], clear = .10) {
  const pts = hullOf('sword', 'sword');
  let out = Q;
  for (let it = 0; it < 8; it++) {
    let lo = null, ly = Infinity;
    for (const P of pts) { const y = G[1] + rot(out, P)[1]; if (y < ly) { ly = y; lo = P; } }
    if (ly >= clear - 1e-4) break;
    const L = len(lo), d = times(rot(out, lo), 1 / L), minYv = (clear + 2e-3 - G[1]) / L;
    let h = [d[0], 0, d[2]];
    if (len(h) < .25) h = add(h, times(fwd, .25 - len(h)));
    const hl = len(h) || 1e-6, sy = Math.min(1, minYv), cy = Math.sqrt(Math.max(0, 1 - sy * sy));
    const d2 = [h[0] / hl * cy, sy, h[2] / hl * cy], ax = cross(d, d2), sa = len(ax);
    if (sa < 1e-9) break;
    const ang = Math.atan2(sa, dot(d, d2)), u = times(ax, 1 / sa), sn = Math.sin(ang / 2);
    out = mul([u[0] * sn, u[1] * sn, u[2] * sn, Math.cos(ang / 2)], out);
  }
  return out;
}
export function toDisplay(n, v) {
  const k = PART_SCALE[n];
  return {t: toDisplayT(v.t), q: toDisplayQ(v.q), s: v.s.map(x => x * k)};
}
export const fromDisplay = (n, v) => ({t: [v.t[0], v.t[1], -v.t[2]], q: [-v.q[0], -v.q[1], v.q[2], v.q[3]], s: v.s.map(x => x / PART_SCALE[n])});
// world points of a part's model at a solved transform (rig frame)
export function worldPoints(model, n, v) {
  if (Math.max(...v.s.map(Math.abs)) < 1e-4) return [];
  const M = qm(v.q);
  return hullOf(model, n).map(P => { const x = P[0] * v.s[0], y = P[1] * v.s[1], z = P[2] * v.s[2];
    return [v.t[0] + M[0][0] * x + M[0][1] * y + M[0][2] * z, v.t[1] + M[1][0] * x + M[1][1] * y + M[1][2] * z, v.t[2] + M[2][0] * x + M[2][1] * y + M[2][2] * z]; });
}
export {PART_NAMES};
void STRINGS; void SCAB;
