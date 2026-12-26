// 라이덴 in the armour of a giant (phase 2) as one body with weight: from a pose in plain words (how the armour leans, where the giant fist is and where its blade points, what the thin arms and the great hands do) to the 31 parts.
// Frame of a clip: +X her left, +Y up, +Z forward (to the player, who stands at z 4.2), blocks, the origin on the floor under her. It is the frame of the item displays: nothing is mirrored anywhere.
// Order of the work: root of the armour -> halo and yoke -> shoulder of the giant arm -> fist, wrist, elbow -> pauldron; thin arms on the halo; her body in the middle, which makes the gesture of the giant arm small.
// This file knows one moment only. What comes late (springs, pendulums) is worked out over a whole clip by raiden2_clips.mjs with the small steps given here.
import {add, sub, mul, unit, len, cross, dot, qa, qm, qr, qe, qAim, qBasis, D, clamp, lerp, lerp3, smooth} from './raiden_kit.mjs';
import {SK, P2, bones, bend} from './raiden_rig.mjs';
import {qc, qangle, way, angles, ARM, gap, boxOf} from './raiden_pose.mjs';
export {qc, qangle, way, angles, gap, boxOf};
export const TIP = 4.91, BASE = 2.2, BUTT = -1.6, PIVOT = [0, 1.9, 0], EYES = [0, 2.45, 4.2], PLAYER = [0, 1.2, 4.2];   // places on the glaive from its own origin; the point about which the armour leans; where she looks (between the avatar and the lens)
const S1 = [1, 1, 1], UP = [0, 1, 0], sg = n => n === 'l' ? 1 : -1, sin = (f, k = 0) => Math.sin((f + k) * 2 * Math.PI);
export const breath = f => ({b: sin(f), c: sin(f, -.12), d: sin(f, -.25)});                  // the slow breathing of the quiet stance (as in raiden_rig.mjs): body, armour, what hangs last
// ---- turns -------------------------------------------------------------------------------------------------------------------------------------------------
export const arc = (a, b) => { const c = cross(a, b), d = dot(a, b); if (d < -.99999) { const x = Math.abs(a[0]) < .9 ? [1, 0, 0] : [0, 1, 0]; return qa(cross(a, x), 180); } const q = [...c, 1 + d], l = Math.hypot(...q); return q.map(v => v / l); };       // the shortest turn from the way a to the way b
export const rotvec = q => { const s = q[3] < 0 ? -1 : 1, l = Math.hypot(q[0], q[1], q[2]), a = 2 * Math.atan2(l, s * q[3]); return l < 1e-9 ? [0, 0, 0] : [q[0], q[1], q[2]].map(v => s * v / l * a / D); }, fromvec = v => { const a = len(v); return a < 1e-9 ? [0, 0, 0, 1] : qa(v, a); };
export const qslerp = (a, b, u) => { const d = a[0] * b[0] + a[1] * b[1] + a[2] * b[2] + a[3] * b[3], v = rotvec(qm(qc(a), d < 0 ? b.map(x => -x) : b)); return qm(a, fromvec(mul(v, u))); };
export const tilt = (lean, side) => { const a = Math.hypot(lean, side); return a < 1e-9 ? [0, 0, 0, 1] : qa([lean / a, 0, -side / a], a); };              // lean + = to the player, side + = to her left, whatever the turn
// the armour as a whole: v = [x, y, z, turn, lean, tilt] -> how a point / a way / a turn of the resting figure is moved by it
export const rooted = v => { const q = qm(tilt(v[4], v[5]), qa('y', v[3])), o = [v[0], v[1], v[2]]; return {q, p: x => add(add(PIVOT, o), qr(q, sub(x, PIVOT))), w: x => qr(q, x), back: x => add(PIVOT, qr(qc(q), sub(sub(x, PIVOT), o)))}; };

// ---- the thin arms --------------------------------------------------------------------------------------------------------------------------------------------
// U, W: the ways of the upper arm and the forearm (frame of the armour), roll: how much the forearm is twisted against the pin of its elbow (0 = as in the quiet stance). Both bones stand on the pin, which is square to both of them:
// the fork of the elbow always holds the forearm as a real one does.
const WRIST = [0, -P2.raF, 0], STICKS = [[-.72, .62, .30], [-.25, .93, .25]], PALM3 = [[.86, .42, .28], [-.10, -.05, 1]];                                     // (the last two as in raiden_p2_arms.mjs: how stick and hand sit on the forearms)
const onPin = (d, n) => { const Y = mul(d, -1), z = sub(n, mul(Y, dot(n, Y))), Z = unit(z); return qBasis(cross(Y, Z), Y, Z); };
export const RA = P2.ra.map(([R, u, w], i) => {
  const U = unit(u), W = unit(w), qU = qAim(mul(U, -1), [0, 0, 1]), qW = qAim(mul(W, -1), [0, 0, 1]), sign = cross(U, W)[2] < 0 ? -1 : 1, n = mul(unit(cross(U, W)), sign), seen = v => qr(qc(qW), unit(v)), a = {R, U, W, qU, qW, sign, pin: n, cU: qm(qc(onPin(U, n)), qU), cW: qm(qc(onPin(W, n)), qW)};
  if (i < 2) { const Y = seen(STICKS[i]), q = qAim(Y, [0, -1, 0]); a.grip = sub(WRIST, qr(q, [0, -.163, -.383])); a.dir = Y; a.head = add(a.grip, mul(Y, .55)); } else { const q = qAim(mul(seen(PALM3[0]), -1), mul(seen(PALM3[1]), -1)); a.grip = add(WRIST, qr(q, [0, -.14, 0])); a.dir = qr(q, [0, -1, 0]); a.head = add(WRIST, qr(q, [0, -.42, 0])); }
  return a; });
// the pin for two ways; `old` = the pin a moment ago: while the arm is nearly straight it keeps that one
export const pinOf = (i, U, W, old) => { const c = mul(cross(U, W), RA[i].sign), l = len(c); return old ? unit(add(c, mul(old, .4))) : l < 1e-4 ? RA[i].pin : mul(c, 1 / l); };
export function thin(i, U, W, roll, pin) { const A = RA[i], n = pin || pinOf(i, U, W); return {qu: qm(onPin(U, n), A.cU), qf: qm(onPin(W, n), qa('y', roll), A.cW), E: mul(U, P2.raU)}; }
export const thinAt = (i, r, p) => add(r.E, qr(r.qf, p));
// From a target to the two ways and the roll. T = {at: the grip (ra3: the palm)} or {tip: the head of the stick (ra3: the finger tips)}, from the root of the arm in the frame of the armour; el: the side of the elbow;
// stick: [yaw, pitch] = where the stick (the fingers) should point as well as can be, or roll: degrees about the line from the elbow to the target. Without both the elbow is twisted as little as can be.
export function reachThin(i, T) {
  const A = RA[i], p = T.tip ? A.head : A.grip, H = T.tip || T.at, rho = len(p), S = [0, 0, 0], E = bend(S, H, T.el || [.7, -.2, .7], P2.raU, rho), U = unit(E), far = len(H) - P2.raU - rho, P = far > 0 ? mul(unit(H), P2.raU + rho) : H, v = unit(sub(P, E)), Q0 = qm(arc(qr(A.qW, unit(p)), v), A.qW), want = T.stick && way(...T.stick);
  const as = a => { const qf = qm(qa(v, a), Q0), W = qr(qf, [0, -1, 0]), l = len(cross(U, W)), rel = qm(qc(onPin(W, pinOf(i, U, W))), qf, qc(A.cW)); let roll = 2 * Math.atan2(rel[1], rel[3]) / D; roll -= 360 * Math.round(roll / 360); return {U, W, roll, qf, l}; };
  if (T.roll !== undefined) return {...as(T.roll), miss: Math.max(0, far)};
  let best = null, c0 = 9e9; for (let a = -180; a < 180; a += 3) { const r = as(a), c = (want ? 2 * (1 - dot(qr(r.qf, A.dir), want)) : 0) + .5 * (r.roll / 60) ** 2 + 4 * Math.max(0, Math.abs(r.roll) / 60 - 1.3) ** 2 + (r.l < .3 ? 4 * (.3 - r.l) : 0); if (c < c0) { c0 = c; best = r; } }
  return {...best, miss: Math.max(0, far)};
}

// ---- the giant arm ------------------------------------------------------------------------------------------------------------------------------------------------
const [GA, GB] = P2.gL, HB = .485, HW = [0, -.51, -.86].map(v => v / Math.hypot(.51, .86));                                                    // the two bones; the ball of the wrist: so far from the grip, on this side of the hand
const G0 = {S: P2.gS, E: P2.gE, a: unit(sub(P2.gE, P2.gS))}, V0 = sub(P2.gH, P2.gS), SODE = {T: P2.sodeT, q: qAim(mul(P2.sodeD, -1), P2.sodeN)};
export const REST_G = {at: P2.gH, dir: unit(P2.pole), edge: P2.edge};
// how the shoulder goes with the fist by itself: up and back when the arm is lifted, forward and down when it strikes, a little inward when it reaches across; never more than .35
export function shrug(fist) { const v = sub(sub(fist, P2.gS), V0), l = len(v), far = Math.max(0, len(sub(fist, P2.gS)) - 3.15), u = unit(sub(fist, P2.gS)), s = add([.055 * v[0], .085 * v[1], .075 * v[2]], mul(u, .9 * far)), m = len(s); return m < 1e-9 || l < 1e-9 ? [0, 0, 0] : mul(s, .35 * Math.tanh(m / .35) / m); }
// S: the shoulder, G: the grip, d: the way of the shaft, el: the side of the elbow. The forearm ends in the ball of the wrist; the hand turns about the shaft until that ball lies on the side of the elbow
// roll: the fist rolled about the shaft by so many degrees more (+ = right-handed about the way of the blade); the ball of the wrist goes along, and the forearm with it
export function giant(S, G, d, el, roll = 0) {
  let E = bend(S, G, el, GA, GB), W = G, Z = [0, 0, 1], over = 0; const L2 = GB - HB;
  for (let k = 0; k < 14; k++) { const z = sub(G, E); Z = unit(sub(z, mul(d, dot(z, d)))); if (roll) Z = qr(qa(d, roll), Z); const q = qBasis(cross(d, Z), d, Z), W1 = add(G, qr(q, mul(HW, HB))); W = k ? lerp3(W, W1, .7) : W1; over = Math.max(0, len(sub(W, S)) - GA - L2); E = lerp3(E, bend(S, W, el, GA, L2), k ? .7 : 1); }
  E = bend(S, W, el, GA, L2); const u = unit(sub(W, S)), pin = unit(cross(sub(E, S), sub(W, E))), a = unit(sub(E, S)), b = unit(sub(W, E)); return {S, E, W, G, Z, pin: mul(pin, PIN), a, b, over, fold: 180 - Math.acos(clamp(dot(a, b), -1, 1)) / D, wrist: Math.acos(clamp(dot(mul(b, -1), qr(qBasis(cross(d, Z), d, Z), HW)), -1, 1)) / D, u};
}
// the side of the elbow as one angle: 0 = as in the quiet stance, carried along with the way from the shoulder to the fist; + = turned about that way. Frame of the armour
const U0 = unit(sub(P2.gH, P2.gS)), SIDE0 = unit(sub(P2.gP, mul(U0, dot(P2.gP, U0))));
export const sideAt = (u, a) => qr(qa(u, a), qr(arc(U0, u), SIDE0));
const PIN = unit(cross(sub(P2.gE, P2.gS), sub(P2.gH, P2.gE)))[2] < 0 ? -1 : 1;                                                              // (the pin of the elbow looks to the same side for ever: the arm never turns over)
// The pauldron hangs from the yoke by its own weight and lies on the arm like a roof. When the arm is lifted it is not flung up with it: it rides up on its cords, tips by a few degrees and lets the arm pass below it, so the crest stays towards the player and nobody
// looks at its unlit underside. ROOF = tried-out places, one for a way a of the upper arm: x = its turn (rotation vector, degrees), m = its place, both against the quiet stance, frame of the armour. In between the nearest ones are mixed.
const ROOF = [
  {a: [-.83, -.53, -.17], x: [0, 0, 0], m: [0, 0, 0]}, {a: [.79, .36, .5], x: [-15, -8, 2], m: [-.16, .24, .09]}, {a: [-.41, .07, .91], x: [-13, -4, -3], m: [-.04, .17, .04]},
  {a: [.35, -.75, .56], x: [-9, 0, -3], m: [-.02, .1, .01]}, {a: [-.45, -.73, .52], x: [-9, 0, -4], m: [.02, .11, -.01]}, {a: [.19, .81, .55], x: [-12, -12, -3], m: [-.26, .15, .14]},
  {a: [.3, -.02, .95], x: [-20, -2, -10], m: [-.11, .29, -.01]}, {a: [-.86, -.23, .46], x: [-3, 6, 3], m: [.21, .15, -.01]}, {a: [.72, -.22, .66], x: [-10, -2, 0], m: [-.07, .17, .03]},
  {a: [-.11, -.49, .87], x: [-12, -1, -6], m: [-.03, .15, 0]}, {a: [-.51, -.35, .78], x: [-20, 0, -11], m: [.01, .27, -.01]}, {a: [-.11, -.93, .34], x: [-7, 0, -2], m: [.01, .08, -0]},
  {a: [-.64, -.76, .13], x: [-9, 3, -4], m: [.07, .14, -.02]}, {a: [-.15, .68, .72], x: [-13, -9, -3], m: [-.12, .19, .1]}, {a: [-.8, -.32, -.51], x: [-2, -1, -11], m: [.05, .12, -.03]},
  {a: [.43, -.43, .79], x: [-10, -1, -2], m: [-.06, .14, .03]}, {a: [.58, .68, .46], x: [-13, -8, 0], m: [-.18, .2, .1]}, {a: [-.11, -.12, .99], x: [-22, -4, -14], m: [-.11, .31, -.01]},
  {a: [-.97, -.26, .03], x: [5, -6, -5], m: [.19, .18, -.12]}, {a: [.61, .09, .79], x: [-21, -8, 5], m: [-.13, .3, .08]}, {a: [-.75, -.55, .37], x: [-8, 5, 6], m: [.16, .13, -.05]},
  {a: [-.32, .43, .85], x: [-15, -8, -8], m: [-.1, .28, 0]}, {a: [.04, -.81, .59], x: [-9, 0, -4], m: [-.01, .1, 0]},
];
const off = a => smooth(1, 9, Math.acos(clamp(dot(G0.a, a), -1, 1)) / D);
export const roofOf = a => { let W = 1e-9, x = [0, 0, 0], m = [0, 0, 0]; for (const r of ROOF) { const w = Math.exp(-((Math.acos(clamp(dot(unit(r.a), a), -1, 1)) / D / 13) ** 2)); W += w; x = add(x, mul(r.x, w)); m = add(m, mul(r.m, w)); } const k = off(a) / W; return [...mul(x, k), ...mul(m, k)]; };       // (exactly 0 in the quiet stance)
// What the table leaves over: the forearm sweeps past the lower rim while the arm comes up or goes down, and the plate must be on one side of it or on the other. YIELD = small swings and lifts of the plate; for every step of a clip one of them is chosen so that
// the bones stay out of it and the plate goes the shortest way (the cheapest path through the whole clip, not step by step: so it makes room before the arm is there and does not tremble; in the quiet stance nothing touches and nothing is added). L = [{v: its turn and place, S, E, W = shoulder, elbow, wrist, G = fist, d and s = way of the glaive and how much of it is in front of the fist, from the place of
// the plate in the quiet stance}, ...] in the frame of the armour, `dt` ticks apart; gives back what has to be added to v. SKIN = places of the plate and of what hangs in it (its own frame, thinned out from the mesh).
const SKIN = [
  [-.84, -.39, -.04], [1.03, -2.08, .3], [1.03, .13, -.15], [-1.01, -2.1, .27], [-.29, .82, .72], [.35, -.92, .38], [0, -1.91, .51], [.04, .2, 0], [-.58, -1.27, -.38], [-.42, -.97, .31], [.98, -1.11, .04], [.5, -.3, .1], [-1.02, -1.44, .1], [-.2, -.36, .27],
  [.52, -1.61, .39], [-.52, -1.61, .39], [-.99, .16, -.21], [0, -1.4, .32], [-.51, .07, .01], [-.84, -.91, -.12], [.88, -.62, .03], [-.09, .6, .23], [.53, .15, .03], [.94, -1.63, .22], [0, -.73, .19], [-.52, -.6, .2], [.73, -1.28, .28], [-.04, -1.03, .43],
  [-.85, -1.77, .18], [.1, -.18, .12], [-.73, -1.28, .28], [.7, -1.92, .28], [.75, -.18, -.11], [.35, -.57, .29], [.73, -.94, .21], [-.51, -1.94, .39], [-.73, -.94, .21], [-.51, -.28, .13], [-.22, -1.71, .4], [.22, -1.71, .4], [.39, -1.19, .24], [-.98, -1.1, .07],
  [-.19, .77, .46], [-.25, -.7, .32], [.3, -.01, .03], [-.77, .01, -.16], [-.22, -1.27, .4], [1.06, -1.89, .11], [.21, -1.14, .45], [-.95, -.18, -.16], [.06, -.49, .26], [-.67, -1.02, -.28], [-1.11, -1.9, .14], [-.1, -.01, .05], [-.41, -1.41, .27], [-.69, -.18, 0],
  [.71, -.39, .01], [-.79, -1.53, .15], [0, -1.6, .46], [-.74, -.74, .03], [.5, -.73, .18], [1.01, -1.45, .07], [-.34, -.18, -.01], [.52, -1.92, .43], [-.99, -.78, 0], [-.74, -1.96, .38], [-.22, -1.93, .45], [.22, -1.93, .45], [.5, -1.4, .31], [.72, -1.63, .3],
  [.22, -1.4, .37], [.22, -.39, .14], [.08, -.85, .38], [.9, -.43, -.09], [-.02, .31, .18], [-.39, -1.19, .24], [-.32, .15, .07], [-.22, -1.06, .31], [.71, .12, -.09], [0, -1.19, .28], [.92, -1.29, .18], [.71, -.73, .11], [-.36, -.52, .09], [.88, -.01, -.16],
  [-.73, -1.62, .32], [.51, -.95, .25],
];
const BONE = [.32, .31], YIELD = [-24, -16, -8, 0, 8].flatMap(x => [-20, -10, 0, 10, 20].flatMap(z => [0, .15, .30, .45].map(y => ({x, z, y, d: [...qr(SODE.q, [x, 0, z]), 0, y, 0], c: .5 * (x / 12) ** 2 + .5 * (z / 12) ** 2 + .5 * (y / .15) ** 2}))));
const bonesOf = ({S, E, W, G, d: gd, s: gs}) => [[lerp3(S, E, .25), E, BONE[0]], [E, W, BONE[1]], ...(G ? [[add(G, mul(gd, .35)), add(G, mul(gd, gs)), .22], [sub(G, mul(gd, .5)), sub(G, mul(gd, 6.5 - gs)), .10]] : [])].map(([s, e, R]) => { const d = sub(e, s); return [s, d, dot(d, d), R]; });
// how deep the bones are in the plate when it has the turn and place v
const rub = (bone, v) => { const q = qm(fromvec([v[0], v[1], v[2]]), SODE.q), X = qr(q, [1, 0, 0]), Y = qr(q, [0, 1, 0]), Z = qr(q, [0, 0, 1]); let deep = 0;
  for (const [s, d, dd, R] of bone) { const ox = v[3] - s[0], oy = v[4] - s[1], oz = v[5] - s[2]; for (const [a, b, c] of SKIN) { const x = ox + X[0] * a + Y[0] * b + Z[0] * c, y = oy + X[1] * a + Y[1] * b + Z[1] * c, z = oz + X[2] * a + Y[2] * b + Z[2] * c, t = (x * d[0] + y * d[1] + z * d[2]) / dd, u = t < 0 ? 0 : t > 1 ? 1 : t, i = x - d[0] * u, j = y - d[1] * u, k = z - d[2] * u, h = i * i + j * j + k * k, r = R - deep; if (r > 0 && h < r * r) deep = R - Math.sqrt(h); } } return deep; };
const plus6 = (a, b, k = 1) => a.map((x, i) => x + b[i] * k);
export function giveWay(L, dt) {
  const N = YIELD.length, go = YIELD.map(a => YIELD.map(b => (((a.x - b.x) / 8) ** 2 + ((a.z - b.z) / 8) ** 2 + ((a.y - b.y) / .10) ** 2) / dt)), back = []; let C = YIELD.map(y => 99 * y.c);
  for (const l of L) { const bone = bonesOf(l), own = YIELD.map(y => (y.c + 200 * Math.max(0, rub(bone, plus6(l.v, y.d)) - .03)) * dt);
    const from = [], D1 = own.map((o, b) => { let m = 1e9, k = 0; for (let a = 0; a < N; a++) { const c = C[a] + go[a][b]; if (c < m) { m = c; k = a; } } from.push(k); return m + o; }); back.push(from); C = D1; }
  let k = C.indexOf(Math.min(...C)); const out = []; for (let i = L.length - 1; i >= 0; i--) { out[i] = YIELD[k].d; k = back[i][k]; } return out;
}
// It is heavy and comes after what is asked for, so a quick arm still brushes it here and there. There it gets one more small push shortly before, tried out: the one that leaves the least of it. T = what is asked for, half a tick apart (changed in place), L as above at the
// same ticks; run(T, a, b, st) = the states of the plate from step a to step b, out of the state st
export function pushOn(T, L, run) {
  const n = T.length - 1, B = L.map(bonesOf), done = []; for (let k = 0; k < 6; k++) {
    const S = run(T, 0, n), D = S.map((s, i) => done.some(j => Math.abs(i - j) < 3) ? 0 : rub(B[i], s.x)), i = D.indexOf(Math.max(...D)); if (D[i] < .11) break; done.push(i);
    const a = Math.max(0, i - 14), b = Math.min(n, i + 12), bump = (y, c, j) => plus6(T[j], y.d, Math.exp(-(((j - c) / 3.2) ** 2)) * smooth(0, 5, j) * smooth(n, n - 9, j)), cost = U => run(U, a, b, S[a]).reduce((s, x, j) => s + Math.max(0, rub(B[a + j], x.x) - .09) ** 1.5, 0); let best = cost(T), U = null;
    for (const c of [i - 4, i - 2, i]) for (const y of YIELD) if (y.c) { const V = T.slice(); for (let j = a; j <= b; j++) V[j] = bump(y, c, j); const m = cost(V) + .002 * y.c; if (m < best) { best = m; U = [y, c]; } }
    if (U) { const V = T.map((_, j) => bump(...U, j)); V.forEach((v, j) => { T[j] = v; }); } }
}
// one step of dt ticks. st = {x: turn and place (3 + 3), v: how fast (a tick)}, to: the turn and the place that are asked for. It follows like a heavy thing, a little late and a little beyond, never by more than 8 degrees a tick
export function stepSode(st, to, dt) { const w = .90, z = .55, v = st.v.map((u, i) => u + ((to[i] - st.x[i]) * w * w - 2 * z * w * u) * dt), s = len(v.slice(0, 3)), k = s > 8 ? 8 / s : 1; for (let i = 0; i < 3; i++) v[i] *= k; return {x: st.x.map((y, i) => y + v[i] * dt), v}; }

// ---- her arms (as in raiden_pose.mjs) ---------------------------------------------------------------------------------------------------------------------------------
const HALF = .125, HAND0 = unit([.22, -.18, .95]), ELB0 = unit(sub([.60, -.80, 0], mul(HAND0, dot([.60, -.80, 0], HAND0))));
const elbow = u => { const c = 1 + dot(HAND0, u); return c < 1e-6 ? ELB0 : sub(ELB0, mul(add(HAND0, u), dot(ELB0, u) / c)); };
// the hand at T (from the middle between the shoulders, frame of the chest) -> the turn of the upper arm against the chest and the bend of the elbow
export function herArm(n, T, el) {
  const S = [sg(n) * SK.shX, 0, 0], v = sub(T, S), d = Math.max(len(v), 1e-6), u = mul(v, 1 / d), k = ARM.bend(d), q = elbow([sg(n) * u[0], u[1], u[2]]), pl = el || [sg(n) * q[0], q[1], q[2]], m = unit(sub(mul(u, dot(pl, u)), pl)), c = Math.cos(k), s = Math.sin(k);
  const y = -ARM.a - ARM.b * c + HALF * s, z = -(HALF - ARM.b * s - HALF * c), al = Math.atan2(z, -y), X = unit(cross(m, u)), M = cross(u, X), Y = add(mul(u, -Math.cos(al)), mul(M, Math.sin(al))), Z = add(mul(u, Math.sin(al)), mul(M, Math.cos(al)));
  return {q: qBasis(X, Y, Z), bend: k / D, miss: Math.max(0, d - ARM.max)};
}
const hinge = (at, q, q2, z) => add(at, sub(qr(q, [0, 0, z]), qr(q2, [0, 0, z])));
// her 11 boxes out of the place of her hips and the turns of all of them: whatever is mixed, no limb is ever stretched
export function flesh({H, P, T, head, arm_l, arm_r, elb_l, elb_r, leg_l, leg_r, knee_l, knee_r}) {
  const o = {}, w = qr(qm(qc(P), T), UP), seam = add(H, qr(P, [0, SK.seam - .14 * Math.abs(w[2]) - .20 * Math.abs(w[0]), 0])); o.pelvis = {t: H, q: P, s: S1}; o.torso = {t: seam, q: T, s: S1}; o.head = {t: add(seam, qr(T, [0, SK.neck, 0])), q: head, s: S1};
  for (const n of ['l', 'r']) { const a = n === 'l' ? arm_l : arm_r, e = n === 'l' ? elb_l : elb_r, L = n === 'l' ? leg_l : leg_r, k = n === 'l' ? knee_l : knee_r, sh = add(seam, qr(T, [sg(n) * SK.shX, SK.shY, 0])), f = qm(a, qa('x', -e)), hj = add(H, qr(P, [sg(n) * SK.legX, 0, 0])), s = qm(L, qa('x', k));
    o['arm_' + n] = {t: sh, q: a, s: S1}; o['fore_' + n] = {t: hinge(add(sh, qr(a, [0, -SK.armU, 0])), a, f, -HALF), q: f, s: S1}; o['thigh_' + n] = {t: hj, q: L, s: S1}; o['shin_' + n] = {t: hinge(add(hj, qr(L, [0, -SK.thigh, 0])), L, s, HALF), q: s, s: S1}; }
  return o;
}

// ---- what hangs on her: the plait, the two tails of the bow -------------------------------------------------------------------------------------------------------------
export const HANG = ['braid', 'tl_l', 'tl_r'], TL = {tl_l: 1, tl_r: -1}, ROPE = {braid: {L: .56, m: .34, of: 'torso'}, tl_l: {L: .42, m: .27, of: 'pelvis'}, tl_r: {L: .42, m: .27, of: 'pelvis'}};
export const ropeRoot = (o, n) => n === 'braid' ? add(o.head.t, qr(o.head.q, [0, .12, -.27])) : add(o.pelvis.t, qr(o.pelvis.q, [TL[n] * .026, .080, -.172 + TL[n] * .004]));
// how they lie in the quiet stance (frame of the part they hang on), and how a way becomes a turn
const ropeRest = (n, {c, d}) => n === 'braid' ? qm(qa('x', 4 + 1.5 * d), qa('z', 2 * c)) : qm(qa('z', TL[n] * (13 + .8 * d)), qa('x', 6 + 1.6 * (TL[n] > 0 ? c : d)));
const clear = (o, n, w) => {                                                                       // turned back from her body until it lies clear of it
  const R = ROPE[n], q = o[R.of].q, A = ropeRoot(o, n), v = qr(qc(q), w), sl = Math.atan2(v[2], Math.max(.05, -v[1])), sx = clamp(v[0], -.6, .6), L = n === 'braid' ? ['torso'] : ['pelvis', 'thigh_l', 'thigh_r', 'shin_l', 'shin_r'], far = n === 'braid' ? .03 : .022, i0 = n === 'braid' ? 3 : 2;
  const at = a => { const k = Math.sqrt(1 - sx * sx); return qr(q, [sx, -Math.cos(a) * k, Math.sin(a) * k]); }, ok = a => { const x = at(a); for (let i = i0; i <= 6; i++) { const p = add(A, mul(x, R.L * i / 6)); for (const b of L) if (gap(o, b, p, n === 'braid' ? .2 : 0) < far) return false; } return true; };
  let a = clamp(sl, -75 * D, 12 * D); if (ok(a)) return at(a); let lo = -100 * D, hi = a; if (!ok(lo)) return at(lo); for (let i = 0; i < 9; i++) { const m = (lo + hi) / 2; if (ok(m)) lo = m; else hi = m; } return at(lo);
};
// one small step of the pendulums: st = {name: {p: where the weight is, v: its speed}}; -> {name: how far (unit way) it hangs}. They hang by their weight and by the stiffness of the cloth, are damped, and her body pushes them away
export function swingRopes(o, st, dt, br) {
  const out = {}; for (const n of HANG) { const R = ROPE[n], A = ropeRoot(o, n), q0 = qm(o[R.of].q, ropeRest(n, br)), r = qr(q0, [0, -1, 0]), lean = mul(add(r, [0, 1, 0]), .045); if (!st[n]) st[n] = {p: add(A, mul(r, R.m)), v: [0, 0, 0]};
    const s = st[n], v = mul(add(s.v, mul(add([0, -.045, 0], lean), dt)), Math.pow(.78, dt)), w1 = clear(o, n, unit(sub(add(s.p, mul(v, dt)), A))), a = s.w ? Math.acos(clamp(dot(s.w, w1), -1, 1)) / D : 0, w = a > 24 * dt ? unit(lerp3(s.w, w1, 24 * dt / a)) : w1, p = add(A, mul(w, R.m)); s.v = mul(sub(p, s.p), 1 / dt); const k = len(s.v); if (k > .38) s.v = mul(s.v, .38 / k); s.p = p; s.w = w; out[n] = w; }
  return out;
}

// ---- one moment -----------------------------------------------------------------------------------------------------------------------------------------------------------
// s: {br: breath(f), body, halo, arms: the root as each of them has it [x, y, z, turn, lean, tilt] (body: a little early, arms: late),
//     her [x, y, z], hip, chest, nod [turn, lean, tilt], look, eyes, arm_r / arm_l: {to: place of the hand, el, w: 0 = it hangs … 1 = it is there}, legs: {l, r: [pitch, roll, knee, turn] against the quiet stance}, ropes: {name: way},
//     g: {at, dir, edge, s, el, roll: of the fist about the shaft, shift: of the shoulder}, sode: how the pauldron is turned (rotation vector, 3) and moved (3) against the quiet stance, ra: [{U, W, roll, sway: a turn thrown upon the forearm}] x 3, gh: {l, r: {t, q}}, ring, disc, hit, hum, extra: {part: {size, move, turn}}}
// her arm as it hangs in the quiet stance
export const armRest = (n, {c, d}) => ({q: qm(qa('z', sg(n) * ((n === 'l' ? 15 : 16) + 1.2 * d)), qa('x', -((n === 'l' ? 2 : 5) + 1.5 * c)), qa('y', -sg(n) * 4)), bend: n === 'l' ? 18 : 22});
export function solve(s) {
  const o = {}, I = {}, {b, c, d} = s.br, B = rooted(s.body), H = rooted(s.halo), A = rooted(s.arms), up = [0, .05 * c, 0];
  // her body
  { const hip = s.hip, ch = s.chest, P = qm(B.q, tilt(hip[1], hip[2]), qa('y', hip[0]), qa('x', 2)), T = qm(B.q, tilt(hip[1] + ch[1], hip[2] + ch[2]), qa('y', hip[0] + ch[0]), qa('x', -1 + .8 * c)), h = add(B.p([0, P2.pos[1] + .05 * b + SK.hip, 0]), s.her);
    const w = qr(qm(qc(P), T), UP), seam = add(h, qr(P, [0, SK.seam - .14 * Math.abs(w[2]) - .20 * Math.abs(w[0]), 0])), nk = add(seam, qr(T, [0, SK.neck, 0]));
    const e = qr(qc(T), sub(s.eyes, add(nk, [0, .25, 0]))), soft = (a, m) => Math.abs(a) < m * .7 ? a : Math.sign(a) * (m * .7 + m * .3 * Math.tanh((Math.abs(a) - m * .7) / (m * .3))), Y = soft(Math.atan2(e[0], e[2]) / D, 68), pi = soft(-Math.atan2(e[1], Math.hypot(e[0], e[2])) / D, 46), u = qr(qc(T), UP), ro = soft(Math.atan2(u[0], Math.max(.2, u[1])) / D, 26), lk = s.look;
    I.neck = Y * lk + s.nod[0]; const q = {H: h, P, T, head: qm(T, qa('y', Y * lk + s.nod[0]), qa('x', pi * lk + 5 * (1 - lk) + s.nod[1]), qa('z', -ro * .7 * lk * Math.cos(Y * D) - s.nod[2]))};
    for (const n of ['l', 'r']) {
      const g = s['arm_' + n], k = sg(n), {q: rest, bend: e0} = armRest(n, s.br); let a = rest, eb = e0;
      if (g.q) { a = g.q; eb = g.bend; } else if (g.w > 1e-4) { const r = herArm(n, g.to, g.el); a = qslerp(rest, r.q, g.w); eb = lerp(e0, r.bend, g.w); I['miss_' + n] = r.miss * g.w; } q['arm_' + n] = qm(T, a); q['elb_' + n] = eb;
      const L = s.legs[n], p0 = n === 'l' ? c : -7 + c; q['leg_' + n] = qm(P, qa('y', L[3] || 0), qa('z', k * (3 + L[1])), qa('x', -(p0 + L[0]))); q['knee_' + n] = Math.max(2, (n === 'l' ? 13 : 20) + 2 * d + L[2]); }
    Object.assign(o, flesh(q)); }
  for (const n of HANG) { const q0 = qm(o[ROPE[n].of].q, ropeRest(n, s.br)), w = s.ropes?.[n]; o[n] = {t: ropeRoot(o, n), q: w ? qm(arc(qr(q0, [0, -1, 0]), w), q0) : q0, s: S1}; }
  // halo, disc, drums. A beat pushes the drum back, the ring answers a little
  const C = add(P2.halo, up), hum = s.hum || 0, C2 = H.p(add(C, [0, 0, -hum])), qh = qm(H.q, qa('x', -4)), qd = qm(H.q, qa('x', -4 + .6 * d), qa('z', s.ring));
  o.halo = {t: C2, q: qh, s: S1}; o.disc = {t: C2, q: qm(qh, qa('z', s.disc)), s: S1}; o.drums = {t: C2, q: qd, s: S1}; o.drum = {t: add(C2, qr(qd, [0, 0, -s.hit])), q: qd, s: S1};
  // the thin arms: their roots on the halo, their ways a little later than it
  s.ra.forEach((r, i) => { const S = H.p(add(add(RA[i].R, up), [0, 0, -hum])), k = [b, c, d][i], U = unit(add(r.U, [0, .03 * k, .02 * k])), W = unit(add(r.sway ? qr(r.sway, r.W) : r.W, [.03 * k, 0, .05 * k])), t = thin(i, U, W, r.roll, r.pin); o[`ra${i + 1}_up`] = {t: S, q: qm(A.q, t.qu), s: S1}; o[`ra${i + 1}_fo`] = {t: add(S, A.w(t.E)), q: qm(A.q, t.qf), s: S1}; });
  // the giant arm
  { const g = s.g, S = add(H.p(add(P2.gS, [0, .06 * d, 0])), g.shift), r = giant(S, g.at, g.dir, g.el, g.roll || 0), Zg = unit(sub(g.edge, mul(g.dir, dot(g.edge, g.dir)))); I.giant = r;
    o.g_upper = {t: S, q: qAim(mul(r.a, -1), r.pin), s: S1}; o.g_fore = {t: r.E, q: qAim(mul(r.b, -1), r.pin), s: S1}; o.g_hand = {t: g.at, q: qBasis(cross(g.dir, r.Z), g.dir, r.Z), s: S1}; o.glaive = {t: add(g.at, mul(g.dir, g.s - TIP)), q: qBasis(cross(g.dir, Zg), g.dir, Zg), s: S1};
    o.g_sode = {t: add(H.p(add(add(P2.sodeT, s.sode.slice(3)), [0, .06 * d, 0])), mul(g.shift, .75)), q: qm(H.q, fromvec(s.sode.slice(0, 3)), SODE.q, qa('x', 1.2 * d)), s: S1}; }
  for (const n of ['l', 'r']) o['gh_' + n] = {t: s.gh[n].t, q: s.gh[n].q, s: [P2.ghS, P2.ghS, P2.ghS]};
  for (const [n, x] of Object.entries(s.extra || {})) { const p = o[n]; if (x.turn) p.q = qm(qe(x.turn), p.q); if (x.move) p.t = add(p.t, x.move); if (x.size !== undefined) p.s = p.s.map(v => v * Math.max(.0005, x.size)); }
  return {parts: o, info: I};
}

// ---- the great hands: fingers along `dir`, roll 0 = the palm looks up, + = the edge of the little finger goes down (both hands) -------------------------------------------------
export const palmQ = (n, dir, roll) => { const Z = unit(dir); let Y = sub(UP, mul(Z, Z[1])); if (len(Y) < .02) Y = [0, 0, 1]; Y = unit(Y); return qm(qBasis(cross(Y, Z), Y, Z), qa('z', sg(n) * roll)); };
export const GH0 = Object.fromEntries(['l', 'r'].map((n, i) => { const k = sg(n), q = qm(qa('y', k * P2.ghT[0]), qa('z', k * P2.ghT[1]), qa('x', P2.ghT[2])), dir = qr(q, [0, 0, 1]), r = rotvec(qm(qc(palmQ(n, dir, 0)), q)); return [n, {at: P2.gh[i], dir, roll: k * r[2]}]; }));

// ---- places the others ask for -----------------------------------------------------------------------------------------------------------------------------------------------
export function points(o) {
  const G = o.glaive, at = s => add(G.t, qr(G.q, [0, s * G.s[0], 0])), of = (n, v) => add(o[n].t, qr(o[n].q, v.map((x, i) => x * o[n].s[i])));
  return {tip: at(TIP), base: at(BASE), butt: at(BUTT), edge: qr(G.q, [0, 0, 1]), fist: o.g_hand.t, blade: add(at((BASE + TIP) / 2), qr(G.q, [0, 0, .08])), palm_l: o.gh_l.t, palm_r: o.gh_r.t, knife_l: of('gh_l', [-.44, .04, .30]), knife_r: of('gh_r', [.44, .04, .30]),
    stick1: add(o.ra1_fo.t, qr(o.ra1_fo.q, RA[0].head)), stick2: add(o.ra2_fo.t, qr(o.ra2_fo.q, RA[1].head)), palm3: add(o.ra3_fo.t, qr(o.ra3_fo.q, RA[2].grip)), head: add(o.head.t, qr(o.head.q, [0, .5, 0])), chest: add(o.torso.t, qr(o.torso.q, [0, .32, .125])), top: add(o.drum.t, qr(o.drum.q, [0, 1.36, -.1275]))};
}
