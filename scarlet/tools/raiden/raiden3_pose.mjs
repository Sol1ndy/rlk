// 라이덴 in the third phase as one body with weight: her own body on her own feet, behind it the cut disc with three black arms, and one sword of five blocks that is always in a hand. From a pose in plain words to the 29 parts.
// Frame of a clip: +X her left, +Y up, +Z forward (to the player, who stands at z 2.4), blocks, the origin on the floor between her feet. It is the frame of the item displays: nothing is mirrored anywhere.
// Order of the work: her body (raiden_pose.mjs as it is, 1.12 times as large) -> the disc, which follows her shoulders -> the sword, whose way is written first -> the hands, which find their places on it. No arm is ever stretched.
// This file knows one moment only. What comes late (the disc, a hand without an order, plait and tails) and what is looked for over a whole clip (the side of an elbow) is worked out by raiden3_clips.mjs with the small steps given here.
import {add, sub, mul, unit, len, cross, dot, qa, qm, qr, qBasis, qAim, D, clamp, lerp, lerp3, smooth} from './raiden_kit.mjs';
import {SK, P3, FIST, bend, solve3, pose3} from './raiden_rig.mjs';
import {solveFull, swing, gap, boxOf, soleCorners, qc, qangle, way, angles, ARM} from './raiden_pose.mjs';
import {HAND, SIDE} from './raiden_p3_arms.mjs';
export {way, angles, qc, qangle, gap, swing, soleCorners, boxOf};

export const K = P3.k, S1 = [K, K, K], BLACK = ['a1', 'a2', 'a3'], OWN = ['l', 'r'], HANDS = [...BLACK, ...OWN], sg = n => n === 'l' ? 1 : -1;
export const TIP = 4.0, BUTT = -1.1, BASE = 1.2, MID = 2.6, STEP = .314;                     // places on the sword, from the middle of the handle: the point, the cap with its cord, where the steel begins, the middle of the steel; how far apart two hands on the handle stand
export const PLAYER = [0, 1.30, 2.4], EYES3 = [0, 1.79 / K, 2.4 / K];                        // the player's breast; where she looks (body units), so that her head at rest stands as in raiden_rig.mjs
export const LU = P3.up * K, LF = P3.fo * K, REACH = LU + LF - .012, BEND = 70;              // the bones of a black arm, how far its wrist gets, how far the ball of the wrist bends
// the outline of the sword in its own frame: [place, back, edge, half its thickness], measured on the mesh
export const STEEL = [[-1.09, -.05, .05, .05], [-.88, -.10, .10, .09], [-.60, -.12, .12, .10], [-.30, -.12, .12, .10], [0, -.12, .12, .10], [.30, -.12, .12, .10], [.60, -.12, .12, .10], [.81, -.24, .24, .22], [1.0, -.21, .19, .12], [1.23, -.19, .19, .06], [1.55, -.15, .17, .04], [1.80, -.11, .18, .04],
  [2.05, -.12, .22, .04], [2.30, -.12, .24, .04], [2.55, -.15, .27, .04], [2.80, -.16, .32, .04], [3.05, -.19, .34, .04], [3.30, -.26, .32, .04], [3.55, -.35, .24, .04], [3.80, -.52, .04, .04], [4.02, -.55, -.42, .02]];

// ---- her body --------------------------------------------------------------------------------------------------------------------------------------------------
// The places of her own empty hands: from the middle between the shoulders, in the frame of her chest, body units (1 = 1.12 b); written for the right one. [place, way of the elbow]
export const PLACE = {down: [[-.465, -.498, .150], [0, 0, 0]], out: [[-.70, -.32, .10], [0, 0, 0]], chest: [[-.10, -.13, .30], [-.75, -.55, .1]], behind: [[-.10, -.46, -.27], [-.8, .1, -.5]]};
const DOWN_L = [.463, -.522, .104];
export const placeOf = (n, v) => { if (Array.isArray(v)) return [v, [0, 0, 0]]; const p = PLACE[v]; if (!p) throw new Error(`her hand has no state "${v}" (${Object.keys(PLACE).join(' ')} or a place)`); return n === 'r' ? p : v === 'down' ? [DOWN_L, p[1]] : p.map(([x, y, z]) => [-x, y, z]); };
export const mids = o => add(o.torso.t, qr(o.torso.q, [0, SK.shY, 0]));                        // the middle between her shoulders (body units)
export const shoulder = (o, n) => add(mids(o), qr(o.torso.q, [sg(n) * SK.shX, 0, 0]));
export const ARMS = ARM.max + .06 - .012;                                                    // so far from the shoulder her hand gets (body units)
// p: a pose of raiden_pose.mjs without a spear; hand_l, hand_r: where her hands are (body units, frame of the clip) or none; M, qT: her chest there, if it is known already. -> {parts (body units), info}
export function herBody(p, hands = {}) {
  const f = n => { const h = hands[n]; return h ? qr(qc(hands.q), sub(h, hands.M)) : placeOf(n, 'down')[0]; };
  return solveFull({look: 1, eyes: EYES3, nod: [0, 0, 0], ...p, at: [0, 0, .3], r: 0, l: 0, dir: [0, 1, 0], edge: [0, 0, 1], hold_r: 0, hold_l: 0, pin: 1, pin_at: [0, 0, 9], pin_s: 0, size: 1, free_r: f('r'), free_l: f('l')});
}

// ---- the disc --------------------------------------------------------------------------------------------------------------------------------------------------------
export const DISC0 = mul(P3.disc, K), CHEST0 = [0, 1.5562, .0249], LEAN0 = 2.5, GO = .6;                   // where its middle rests; the middle between her shoulders then; her lean then; it goes with .6 of every turn of her chest
const lean = (a, b) => { const l = Math.hypot(a, b); return l < 1e-9 ? [0, 0, 0, 1] : qa([a / l, 0, -b / l], l); };
export const discQ = ([turn, le, ti]) => qm(lean(le, ti), qa('y', turn));                      // angles as her hips have them: lean to the player, tilt to her left, both in the frame of the clip
// where it would hang if it had no weight: [x, y, z, turn, lean, tilt]. M: the middle between her shoulders (blocks), a: her chest [turn, lean, tilt]
export const discAt = (M, a, off = [0, 0, 0], more = [0, 0, 0]) => { const g = [GO * a[0], GO * (a[1] - LEAN0), GO * a[2]]; return [...add(add(M, qr(discQ(g), sub(DISC0, CHEST0))), off), ...add(g, more)]; };
const pol = (r, a) => [Math.cos(a * D) * r, Math.sin(a * D) * r], CX = pol(P3.slip / 2, P3.cut), CN = pol(1, P3.cut + 90);
export const discParts = ({C, q}, gap = 0, own = {}) => { const at = v => add(C, qr(q, mul(v, K))), g = gap / 2 / K; return {disc_a: {t: at([-CX[0] + CN[0] * g, -CX[1] + CN[1] * g, 0]), q, s: S1}, disc_b: {t: at([CX[0] - CN[0] * g, CX[1] - CN[1] * g, -.004]), q, s: S1}, yoke: {t: C, q, s: S1}}; };
// a place of the disc's own frame (body units, as in raiden_rig.mjs) in the clip, and a way of it
export const onDisc = ({C, q}, v) => add(C, qr(q, mul(v, K)));
export const rootOf = i => [...pol(P3.sock, P3.roots[i]), P3.z];

// ---- the black arms ------------------------------------------------------------------------------------------------------------------------------------------------------
// The comma: the arm folded flat on the disc, all three the same way round. k: the breath (-1 .. 1). In the frame of the disc: root, elbow, wrist, way of the fingers
const A1 = Math.acos((P3.sock ** 2 + P3.rim ** 2 - P3.up ** 2) / (2 * P3.sock * P3.rim)) / D, A2 = 2 * Math.asin(P3.fo / 2 / P3.rim) / D;
export const comma = (i, k = 0) => { const a = P3.roots[i], r = P3.rim, z = P3.z, w = a - A1 - A2 + .8 * k, at = (r, a, z) => [...pol(r, a), z]; return {S: at(P3.sock, a, z), E: at(r, a - A1 + .5 * k, z), W: at(r, w, z), F: unit(sub(at(r + .01, w - 24, z + .02), at(r, w, z))), B: [0, 0, 1]}; };
export const PALM = mul(HAND.palm, K);
const GW = mul(FIST.wrist, K);
// the frame of a fist on the handle: s its place, f how it is turned about the handle (degrees, from the edge); and where its wrist is
export const fistQ = (Y, Z, f) => { const z = qr(qa(Y, f), Z); return qBasis(cross(Y, z), Y, z); };
export const fist = (sw, s, f) => { const q = fistQ(sw.Y, sw.Z, f), G = add(sw.G, mul(sw.Y, s)); return {G, q, W: add(G, qr(q, GW)), into: qr(q, [0, 0, 1])}; };
// the frame of an open hand from the way its fingers point and the way its back looks
export const openQ = (F, Bk) => { const Y = mul(unit(F), -1); return qAim(Y, Math.abs(dot(Y, unit(Bk))) > .995 ? [Bk[1], Bk[2], Bk[0]] : Bk); };
// the frame of a fist round the handle (of the arm k: 'a1' 'a2' 'a3') as that of the hand, in which it is shown and in which it opens: its fingers go on where the fist looked
export const opened = (k, q) => qm(q, FIST[SIDE[`p${k}_ha`]]);
// shoulder S, wrist W, the side on which the elbow lies -> elbow (inside: the angle between the two bones, 180 = straight), both bones as displays, the way the forearm goes into the hand. Both hinges turn about the axis that stands square to the plane of the arm
export function chain(S, W, pole) {
  let v = sub(W, S), d = len(v); const miss = Math.max(0, d - REACH), u = unit(v); if (miss) { W = add(S, mul(u, REACH)); d = REACH; }
  let p = sub(pole, mul(u, dot(pole, u))); if (len(p) < 1e-5) p = Math.abs(u[1]) < .9 ? cross(u, [0, 1, 0]) : [1, 0, 0]; p = unit(p); const E = bend(S, W, p, LU, LF), n = cross(u, p), f = unit(sub(W, E));
  return {S, E, W, n, f, u, p, miss, fold: Math.acos(clamp(dot(unit(sub(S, E)), f) * -1, -1, 1)) / D, inside: Math.acos(clamp(dot(unit(sub(S, E)), f), -1, 1)) / D};
}
const boneQ = (Y, n, tw) => { const y = unit(Y), z = unit(sub(n, mul(y, dot(n, y)))); return qBasis(cross(y, z), y, z); };
// at rest a3 holds the sword as in raiden_rig.mjs, where its two bones look straight ahead and not along their hinge: near that place they are turned back by so much
export const armParts = (i, c, hand, size = 1, tw = 0) => { const s = mul(S1, size), n = 'pa' + (i + 1), front = tw > 0 ? unit(lerp3(c.n, [0, 0, 1], tw)) : c.n; return {[n + '_up']: {t: c.S, q: boneQ(sub(c.S, c.E), front), s}, [n + '_fo']: {t: c.E, q: boneQ(sub(c.E, c.W), front), s}, [n + '_ha']: {t: hand.t, q: hand.q, s}}; };
export const wrist = (c, into) => Math.acos(clamp(dot(c.f, into), -1, 1)) / D;                 // how far the wrist is bent

// ---- the sword ------------------------------------------------------------------------------------------------------------------------------------------------------------
export const swordQ = (Y, Z) => qBasis(cross(Y, Z), Y, Z);
export const square = (d, e) => { const v = sub(e, mul(d, dot(e, d))); return len(v) < .05 ? null : unit(v); };
export const ofSword = (sw, y, z = 0, x = 0) => add(add(sw.G, mul(sw.Y, y)), add(mul(sw.Z, z), mul(cross(sw.Y, sw.Z), x)));
export const lowest = sw => Math.min(...STEEL.flatMap(([y, a, b, t]) => [ofSword(sw, y, a)[1], ofSword(sw, y, b)[1]].map(h => h - t * Math.abs(cross(sw.Y, sw.Z)[1]))));

// ---- the stance of the design, taken apart into the words of this file ---------------------------------------------------------------------------------------------------------
const O3 = solve3(pose3(0)), BL = O3.blade;
export const REST_SW = {G: BL.t, Y: qr(BL.q, [0, 1, 0]), Z: qr(BL.q, [0, 0, 1])};
{ const z = qr(O3.pa3_ha.q, [0, -1, 0]); REST_SW.f = Math.atan2(dot(cross(REST_SW.Z, z), REST_SW.Y), dot(REST_SW.Z, z)) / D; }              // how the fist of a3 is turned on the handle
export const REST_POLE = (() => { const S = O3.pa3_up.t, E = O3.pa3_fo.t, W = fist(REST_SW, 0, REST_SW.f).W, u = unit(sub(W, S)), v = sub(E, S); return unit(sub(v, mul(u, dot(v, u)))); })(), REST_W = fist(REST_SW, 0, REST_SW.f).W;

// ---- what lies near what: simple bodies fitted to the meshes ---------------------------------------------------------------------------------------------------------------------------
export const nearest = (p, a, b) => { const d = sub(b, a), u = clamp(dot(sub(p, a), d) / (dot(d, d) || 1)); return len(sub(p, add(a, mul(d, u)))); };
// two rods: the least distance between the lines a-b and c-d
export function rods(a, b, c, d) {
  const u = sub(b, a), v = sub(d, c), w = sub(a, c), A = dot(u, u), Bb = dot(u, v), C = dot(v, v), E = dot(u, w), F = dot(v, w), den = A * C - Bb * Bb; let s = den > 1e-9 ? clamp((Bb * F - C * E) / den) : 0, t = C > 1e-9 ? (Bb * s + F) / C : 0;
  if (t < 0) { t = 0; s = A > 1e-9 ? clamp(-E / A) : 0; } else if (t > 1) { t = 1; s = A > 1e-9 ? clamp((Bb - E) / A) : 0; } return len(sub(add(a, mul(u, s)), add(c, mul(v, t))));
}
const HORN = [[.25, .42, .36], [.36, .62, .335], [.40, .80, .285], [.385, .98, .22]];
// rods of her that a sword or a black arm may not touch: [name, a, b, radius] (blocks). o: her parts in blocks
export function rodsOf(o) {
  const at = (n, v) => add(o[n].t, qr(o[n].q, mul(v, K))), R = []; for (const s of [1, -1]) for (let i = 0; i < 3; i++) R.push(['horns', at('head', [s * HORN[i][0], ...HORN[i].slice(1)]), at('head', [s * HORN[i + 1][0], ...HORN[i + 1].slice(1)]), .055]);
  R.push(['plait', at('braid', [0, -.08, 0]), at('braid', [0, -.62, 0]), .10]); return R;
}
export const FLESH = ['torso', 'pelvis', 'head', 'arm_l', 'fore_l', 'arm_r', 'fore_r', 'thigh_l', 'thigh_r', 'shin_l', 'shin_r'], NAME = {torso: 'chest', pelvis: 'hips', head: 'head', arm_l: 'left upper arm', fore_l: 'left forearm', arm_r: 'right upper arm', fore_r: 'right forearm', thigh_l: 'left thigh', thigh_r: 'right thigh', shin_l: 'left shin', shin_r: 'right shin'};
// how far a point (blocks) is from a box of her body. o: her parts in blocks
export function fromBox(o, n, p, wide = 0) { const [c, h] = boxOf(n), v = qr(qc(o[n].q), sub(p, o[n].t)), a = [0, 1, 2].map(i => Math.abs(v[i] / K - c[i]) - h[i] - (i === 0 ? wide : 0)), m = Math.max(...a); return (m > 0 ? Math.hypot(...a.map(x => Math.max(0, x))) : m) * K; }
// how far a point (blocks) is from the disc, less than nothing inside it. The shoulders are left out: the arms grow out of them
export function discGap({C, q}, p) { const v = mul(qr(qc(q), sub(p, C)), 1 / K), r = Math.hypot(v[0], v[1]), dz = v[2] > 0 ? v[2] - .05 : -v[2] - .08, dr = r - 1.40; return (dr <= 0 ? dz <= 0 ? Math.max(dz, dr) : dz : dz <= 0 ? dr : Math.hypot(dr, dz)) * K; }

// ---- what the others ask of a pose ---------------------------------------------------------------------------------------------------------------------------------------------------------------
export function points3(o, items = {}) {
  const S = o.blade, at = y => add(S.t, qr(S.q, [0, y, 0])), own = n => add(o['fore_' + n].t, qr(o['fore_' + n].q, [0, -.33 * K, 0])), black = i => { const n = `pa${i}_ha`, h = o[n], [x, y, z] = HAND[items[n] || 'palm']; return add(h.t, qr(h.q, mul([SIDE[n] === 'l' ? -x : x, y, z], K))); }, top = (n, r) => { const d = o[n], z = [0, 1, 2].map(i => i); return Math.max(...[0, 30, 60, 90, 120, 150, 180, 210, 240, 270, 300, 330].map(a => add(d.t, qr(d.q, [...pol(r, a), 0]))[1])); };
  return {tip: at(TIP), base: at(BASE), butt: at(BUTT), grip: at(0), edge: qr(S.q, [0, 0, 1]), blade: at(MID), palm_a1: black(1), palm_a2: black(2), palm_a3: black(3), palm_l: own('l'), palm_r: own('r'), head: add(o.head.t, qr(o.head.q, [0, .5 * K, 0])), chest: add(o.torso.t, qr(o.torso.q, [0, .32 * K, .125 * K])),
    top: (() => { const d = o.disc_a, hi = [...Array(24).keys()].map(i => add(d.t, qr(d.q, [...pol(1.41 * K, i * 15), 0]))).reduce((a, b) => b[1] > a[1] ? b : a); return hi; })()};
}
// the real point of the steel: it is bent back from the line of the handle
export const realTip = o => add(o.blade.t, qr(o.blade.q, [0, 4.02, -.48]));

// the lens of the game (tools/mboss_lib.py CAM_HOME_*): 2.7 over the floor, 3.48 behind the avatar, 5.6 degrees down, field of view 70, 16:9
export const LENS = {eye: [0, 2.25625 + 1.62 * .0625 + 3.5 * Math.sin(5.625 * D), 2.4 + 3.5 * Math.cos(5.625 * D)], pitch: 5.625};
export const onScreen = p => { const v = sub(p, LENS.eye), c = Math.cos(LENS.pitch * D), s = Math.sin(LENS.pitch * D), z = -v[2] * c - v[1] * s, y = v[1] * c - v[2] * s, k = Math.tan(35 * D); return z < .1 ? null : [v[0] / z / k * 9 / 16, y / z / k, z]; };         // -1 .. 1 is the picture, then the depth
// is a point hidden behind the avatar (a body 1.9 high and .8 wide at z 2.4)?
export const behindAvatar = p => { const e = LENS.eye, d = sub(p, e), u = (2.4 - e[2]) / d[2]; if (u >= 1 || u <= 0) return false; const x = e[0] + d[0] * u, y = e[1] + d[1] * u; return Math.abs(x) < .4 && y < 1.9; };
export const HANGS = ["braid", "tl_l", "tl_r"];
export {P3};
