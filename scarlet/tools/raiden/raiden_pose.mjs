// 라이덴 in the first phase as a puppet with weight: from a pose in plain words (where the feet stand, how the hips and the chest are turned, where the spear is held and where it points) to the 15 parts.
// Frame of a clip: +X her left, +Y up, +Z forward (to the player), blocks, the origin on the floor between her feet. It is the frame of the item displays: nothing is mirrored anywhere.
// Order of the work: feet -> pelvis (never higher than the legs allow) -> chest -> spear -> hands. The spear comes first and the hands find their places on it; no limb is ever stretched.
import {add, sub, mul, unit, len, cross, dot, qa, qm, qr, qBasis, D, clamp, lerp3, smooth} from './raiden_kit.mjs';
import {SK} from './raiden_rig.mjs';

export const PARTS = ['pelvis', 'torso', 'head', 'arm_r', 'fore_r', 'arm_l', 'fore_l', 'thigh_r', 'shin_r', 'thigh_l', 'shin_l', 'braid', 'tl_l', 'tl_r', 'spear'];
export const HANG = ['braid', 'tl_l', 'tl_r'], TIP = 1.6, BASE = .58, BUTT = -1.6;          // places on the shaft: the point, where the blade begins, the iron cap
export const EYES = [0, 1.6, 2.3];                                                          // where the player's eyes are while a clip runs
const S1 = [1, 1, 1], UP = [0, 1, 0], HALF = .125, sg = n => n === 'l' ? 1 : -1;
export const qc = ([x, y, z, w]) => [-x, -y, -z, w];
export const qangle = (a, b) => 2 * Math.acos(Math.min(1, Math.abs(a[0] * b[0] + a[1] * b[1] + a[2] * b[2] + a[3] * b[3]))) / D;
export const heading = yaw => [Math.sin(yaw * D), 0, Math.cos(yaw * D)], side = yaw => [Math.cos(yaw * D), 0, -Math.sin(yaw * D)];
// a way in the frame of the clip from two angles that can be read: yaw 0 = to the player, + = to her left; pitch + = up. And back.
export const way = (yaw, pitch) => [Math.sin(yaw * D) * Math.cos(pitch * D), Math.sin(pitch * D), Math.cos(yaw * D) * Math.cos(pitch * D)];
export const angles = d => [Math.atan2(d[0], d[2]) / D, Math.asin(clamp(d[1], -1, 1)) / D];
// leaning and tilting are written in the frame of the clip, whatever the turn: lean + = to the player, tilt + = to her left
const tip = (lean, tilt) => { const a = Math.hypot(lean, tilt); return a < 1e-9 ? [0, 0, 0, 1] : qa([lean / a, 0, -tilt / a], a); };
export const body = (hip, chest) => ({P: qm(tip(hip[1], hip[2]), qa('y', hip[0])), T: qm(tip(hip[1] + chest[1], hip[2] + chest[2]), qa('y', hip[0] + chest[0]))});

// ---- a limb of two boxes with a hinge on the edge ----------------------------------------------------------------------------------------------------
// a, b: the lengths; z: the edge about which it bends (elbow: the back edge, knee: the front edge); most: the largest bend (degrees)
const limb = (a, b, z, most) => { const f = Math.atan2(HALF, a) + Math.atan2(HALF, b), A = a * a + b * b + 2 * HALF * HALF, B = 2 * Math.hypot(a, HALF) * Math.hypot(b, HALF);
  return {a, b, z, most, max: Math.sqrt(A + B * Math.cos(f)), min: Math.sqrt(A + B * Math.cos(f + most * D)), bend: d => clamp(Math.acos(clamp((d * d - A) / B, -1, 1)) - f, 0, most * D)}; };
export const ARM = limb(SK.armU, .33, -HALF, 138), LEG = limb(SK.thigh, SK.shin, HALF, 142);
// from the joint S to the end H, bending in the plane that stands square to X (X = the axis of the hinge, her left). Returns both frames, the middle joint, the end that is reached and the bend.
function solve2(L, S, H, X) {
  const v = sub(H, S), d = Math.max(len(v), 1e-6), u = mul(v, 1 / d), k = L.bend(d), s = L.z < 0 ? -1 : 1, c = Math.cos(k), n = Math.sin(k);
  const y = -L.a - L.b * c + HALF * n, z = s * (HALF - L.b * n - HALF * c), al = Math.atan2(z, -y);                              // where the end lies in the frame of the first bone
  X = unit(sub(X, mul(u, dot(X, u)))); const m = cross(u, X), Y = add(mul(u, -Math.cos(al)), mul(m, Math.sin(al))), Z = add(mul(u, Math.sin(al)), mul(m, Math.cos(al)));
  const q = qBasis(X, Y, Z), q2 = qm(q, qa('x', s * k / D)), J = add(S, sub(qr(q, [0, -L.a, L.z]), qr(q2, [0, 0, L.z])));
  return {q, q2, J, end: add(J, qr(q2, [0, -L.b, 0])), bend: k / D, d};
}
// A leg to a foot at F = [x, height, z, yaw]. There is no ankle: the sole is the end of the shin, so it rolls over that edge of the foot on which it leans, and that edge stays where it is. Flat only under an upright shin. (The toes keep their direction only while the shin stands: a leg that lies would have to roll about itself for it; it still lies on the floor and not in it.) High in the air there is no such edge, and the middle of the sole goes where the foot is asked to be.
function leg(J, F) {
  const P = [F[0], F[1], F[2]], X0 = side(F[3]), Z0 = heading(F[3]), E = HALF * (1 - smooth(.04, .30, F[1])); let C = P, yaw = F[3], turn = 0, r;
  for (let i = 0; i < 160; i++) { const g = i < 25 ? 1 : i < 70 ? .5 : .2;
    r = solve2(LEG, J, C, side(yaw)); const X = qr(r.q2, [1, 0, 0]), Z = qr(r.q2, [0, 0, 1]), sx = -Math.sign(X[1]), sz = -Math.sign(Z[1]);
    const f = smooth(.12, .36, qr(r.q2, UP)[1]), e = Math.atan2(cross([X[0], 0, X[2]], X0)[1], X[0] * X0[0] + X[2] * X0[2]) / D, N = add(P, add(add(mul(sub(X0, X), E * f * sx), [0, E * (1 - f) * Math.abs(X[1]), 0]), mul(sub(Z0, Z), E * sz))), dC = sub(N, C);
    turn = clamp(turn + .8 * g * e, -70, 70); const y1 = F[3] + f * turn, dy = Math.abs(y1 - yaw); yaw = y1; C = add(C, mul(dC, .7 * g)); if (dy < 1e-6 && len(dC) < 1e-7) break;
  }
  r = solve2(LEG, J, C, side(yaw)); return {...r, miss: len(sub(r.end, C)), sole: C, tilt: Math.acos(clamp(qr(r.q2, UP)[1], -1, 1)) / D};
}
// how high a hip joint can be above a foot whose middle lies D away: the straight leg rolls over the edge of its foot
const REACH = [...Array(181).keys()].map(i => { const a = i / 2 * D; return [HALF + .75 * Math.sin(a) - HALF * Math.cos(a), .75 * Math.cos(a) + HALF * Math.sin(a)]; });
export function reach(d) { if (d >= REACH[180][0]) return REACH[180][1]; let i = Math.max(1, REACH.findIndex(r => r[0] >= d)); const [a, b] = [REACH[i - 1], REACH[i]]; return a[1] + (b[1] - a[1]) * clamp((d - a[0]) / (b[0] - a[0])); }
const smin = (a, b, k) => { const h = Math.max(k - Math.abs(a - b), 0) / k; return Math.min(a, b) - h * h * k / 4; };

// Where an elbow points when nobody says so, from the way u of the hand (frame of the chest, +x = away from the body): for a hand in front it lies down and out, and from there it is carried along
// the shortest way to u. So it is behind a hanging hand, in front of a raised one, under one that reaches across, and it never flips: the only way without an answer is the one behind her other shoulder.
const HAND0 = unit([.22, -.18, .95]), ELB0 = unit(sub([.60, -.80, 0], mul(HAND0, dot([.60, -.80, 0], HAND0))));
const elbow = u => { const c = 1 + dot(HAND0, u); return c < 1e-6 ? ELB0 : sub(ELB0, mul(add(HAND0, u), dot(ELB0, u) / c)); };
const GIVE = .06, ARMS = ARM.max + GIVE - .012;                                              // the shoulder goes with a reaching hand by up to one pixel of the skin; then the arm is at its end
// the point nearest to G from which both hands reach the shaft: two balls (Dykstra's way to their common part)
function within(G, balls) {
  if (!balls.length) return G; let x = G; const p = balls.map(() => [0, 0, 0]);
  for (let i = 0; i < 40; i++) { const x0 = x; balls.forEach(([c, r], j) => { const y = add(x, p[j]), v = sub(y, c), l = len(v), n = l > r ? add(c, mul(v, r / l)) : y; p[j] = sub(y, n); x = n; }); if (balls.length < 2 || len(sub(x, x0)) < 1e-6) break; }
  return x;
}

// ---- the pose ------------------------------------------------------------------------------------------------------------------------------------------
// pose: pos [x, z] of the pelvis on the floor, high (height of the hip joints, .75 = upright), hip / chest [turn, lean, tilt] (chest: against the hips), foot_l / foot_r [x, height, z, yaw], eyes (a point), look 0..1, nod [turn, lean, tilt],
// at [x, y, z]: the place of the right hand's grip from the middle between the shoulders in the frame of the chest, r / l: the places of the hands on the shaft (s), dir (unit), edge (unit),
// pin 0..1: the spear leaves her and keeps the place pin_s of its shaft at the point pin_at of the clip's frame (it stands on the floor, it flies); size: of the spear (0 = gone),
// hold_r / hold_l 0..1, free_r / free_l: where the hand is when it holds nothing (frame of the chest), el_r / el_l: ways of the elbows in the frame of the chest ([0, 0, 0] = by themselves), hang: {braid, tl_l, tl_r: unit ways} or none (they hang still)
export function solveFull(p) {
  const o = {}, I = {}, {P: qP, T: qT} = body(p.hip, p.chest);
  // the pelvis: as high as it was asked, but never higher than the legs reach
  let y = p.high; const J = {}; for (const n of ['l', 'r']) { J[n] = qr(qP, [sg(n) * SK.legX, 0, 0]); const F = p['foot_' + n]; y = smin(y, F[1] + reach(Math.hypot(p.pos[0] + J[n][0] - F[0], p.pos[1] + J[n][2] - F[2])) - J[n][1] - .002, .02); }
  const H = [p.pos[0], y, p.pos[1]]; I.sunk = p.high - y;
  for (const n of ['l', 'r']) { const r = leg(add(H, J[n]), p['foot_' + n]); o['thigh_' + n] = {t: add(H, J[n]), q: r.q, s: S1}; o['shin_' + n] = {t: r.J, q: r.q2, s: S1}; I['leg_' + n] = r; }
  // leaning opens the waist on one side: the chest sinks by what covers the gap
  const w = qr(qm(qc(qP), qT), UP), seam = add(H, qr(qP, [0, SK.seam - .14 * Math.abs(w[2]) - .20 * Math.abs(w[0]), 0])), M = add(seam, qr(qT, [0, SK.shY, 0])), nk = add(seam, qr(qT, [0, SK.neck, 0]));
  o.pelvis = {t: H, q: qP, s: S1}; o.torso = {t: seam, q: qT, s: S1}; I.bow = Math.acos(clamp(w[1], -1, 1)) / D;
  // the head looks at the player as far as the neck goes, and stays upright
  { const e = qr(qc(qT), sub(p.eyes, add(nk, [0, .25, 0]))), lk = p.look ?? 1, lim = (a, m) => m * Math.tanh(a / m * 1.0), ya = Math.atan2(e[0], e[2]) / D, pi = -Math.atan2(e[1], Math.hypot(e[0], e[2])) / D;
    const soft = (a, m) => Math.abs(a) < m * .7 ? a : Math.sign(a) * (m * .7 + m * .3 * Math.tanh((Math.abs(a) - m * .7) / (m * .3))), nd = p.nod || [0, 0, 0];
    const back = Math.abs(ya) > 110 ? clamp((180 - Math.abs(ya)) / 70) : 1, Y = soft(ya, 72) * back, u = qr(qc(qT), UP), up = Math.atan2(u[0], Math.max(.2, u[1])) / D;      // (behind her back the head does not jump from one shoulder to the other)
    I.neck = Y * lk; o.head = {t: nk, q: qm(qT, qa('y', Y * lk + nd[0]), qa('x', soft(pi, 46) * lk + nd[1]), qa('z', -soft(up, 26) * .7 * lk * Math.cos(Y * D) - nd[2])), s: S1}; }
  // the spear, then the hands on it
  const d = p.dir, sh = n => add(M, qr(qT, [sg(n) * SK.shX, 0, 0])), hold = {r: p.hold_r ?? 1, l: p.hold_l ?? 1}, s = {r: p.r, l: p.l}, G0 = add(M, qr(qT, p.at)), balls = [];
  for (const n of ['r', 'l']) if (hold[n] > .02) balls.push([sub(sh(n), mul(d, s[n] - s.r)), ARMS + 1.5 * (1 - hold[n])]);
  const pin = p.pin || 0, G1 = within(G0, balls), G = pin > 0 ? lerp3(G1, add(p.pin_at, mul(d, s.r - p.pin_s)), pin) : G1, O = sub(G, mul(d, s.r)), e = p.edge, Z = unit(sub(e, mul(d, dot(e, d)))), z = Math.max(.001, p.size ?? 1); o.spear = {t: O, q: qBasis(cross(d, Z), d, Z), s: [z, z, z]}; I.pull = pin > 0 ? 0 : len(sub(G, G0));
  for (const n of ['r', 'l']) {
    const on = add(O, mul(d, s[n])), fr = add(M, qr(qT, p['free_' + n] || [sg(n) * .42, -.5, .1])), h = hold[n], T = h >= 1 ? on : lerp3(fr, on, h), S = sh(n), v = sub(T, S), k = len(v), vc = qr(qc(qT), v), out = sg(n) * vc[0];
    const gv = mul([sg(n) * Math.min(0, out), vc[1], vc[2]], GIVE * smooth(.40, .62, k) / Math.max(k, 1e-6)), S2 = add(S, qr(qT, gv)), u = unit(sub(T, S2)), uc = qr(qc(qT), u), ow = p['el_' + n] || [0, 0, 0], q = elbow([sg(n) * uc[0], uc[1], uc[2]]), k1 = Math.max(0, 1 - len(ow)), pl = [ow[0] + k1 * sg(n) * q[0], ow[1] + k1 * q[1], ow[2] + k1 * q[2]];
    const pw = qr(qT, pl), m = unit(sub(mul(u, dot(pw, u)), pw)), r = solve2(ARM, S2, T, cross(m, u));                                                                  // m: away from the elbow = the front of the arm
    o['arm_' + n] = {t: S2, q: r.q, s: S1}; o['fore_' + n] = {t: r.J, q: r.q2, s: S1}; I['hand_' + n] = {off: h >= .98 ? len(sub(r.end, on)) : 0, miss: len(sub(r.end, T)), bend: r.bend, d: r.d, hold: h, along: Math.acos(Math.abs(dot(qr(r.q2, UP), d))) / D, in: qr(qc(qT), sub(T, M))};
  }
  hang(o, p.hang || rest(o)); return {parts: o, info: I};
}
export const solve1 = p => solveFull(p).parts;

// ---- what hangs on her: the plait at the back of her head, the two tails of the bow at her waist -------------------------------------------------------------
const TL = {tl_l: 1, tl_r: -1}, ROPE = {braid: {L: .56, m: .34, of: 'torso'}, tl_l: {L: .42, m: .27, of: 'pelvis'}, tl_r: {L: .42, m: .27, of: 'pelvis'}};
const FLAT = {braid: .06, tl_l: .08, tl_r: .08};                                            // so high over the floor they lie on it: half of what they measure across, in the way they turn there
const root = (o, n) => { const [x, y, z] = n === 'braid' ? add(o.head.t, qr(o.head.q, [0, .12, -.27])) : add(o.pelvis.t, qr(o.pelvis.q, [TL[n] * .026, .080, -.172 + TL[n] * .004])); return [x, Math.max(y, FLAT[n]), z]; };
// A rope that would hang into the floor lies down on it: the plait away over her head, the tails down along her legs (she lies on her back; upright it never comes to that).
function lay(o, n, w) {
  const y = (FLAT[n] - root(o, n)[1]) / ROPE[n].L; if (w[1] >= y) return w;
  const q = o[ROPE[n].of].q, a = qr(q, [0, n === 'braid' ? 1 : -1, 0]), b = qr(q, [0, 0, -1]), h = unit([w[0] + .6 * a[0] + .1 * b[0], 0, w[2] + .6 * a[2] + .1 * b[2]]), c = Math.sqrt(Math.max(0, 1 - y * y)); return [h[0] * c, y, h[2] * c];
}
const BOX = {pelvis: [[0, .094, 0], [.25, .094, .125]], torso: [[0, .281, 0], [.25, .281, .125]], head: [[0, .25, 0], [.25, .25, .25]], thigh: [[0, -.1875, 0], [.125, .1875, .125]], shin: [[0, -.1875, 0], [.125, .1875, .125]], arm: [[0, -.0625, 0], [.094, .1875, .125]], fore: [[0, -.1875, 0], [.094, .1875, .125]]};
export const boxOf = n => BOX[n.split('_')[0]];
// how far a point lies from a box of the body (negative = inside)
export function gap(o, n, p, wide = 0) { const [c, h] = boxOf(n), v = qr(qc(o[n].q), sub(p, o[n].t)), a = [0, 1, 2].map(i => Math.abs(v[i] - c[i]) - h[i] - (i === 0 ? wide : 0)), m = Math.max(...a); return m > 0 ? Math.hypot(...a.map(x => Math.max(0, x))) : m; }
// The way w (unit, frame of the clip) that a rope wants, turned back from her body until it lies clear of it: about the left-right axis of the part it hangs on, by the smallest angle that will do. (The first part of the plait may lie in the hair and the collar: when she looks over her shoulder its root is there.)
// up 0 .. 1: how much a draft carries it (swing): then it may rise behind her until it points steeply upwards, and swing out further to a side.
function clear(o, n, w, up = 0) {
  const R = ROPE[n], q = o[R.of].q, A = root(o, n), v = qr(qc(q), w), s0 = Math.atan2(v[2], up ? -v[1] : Math.max(.05, -v[1])), sl = s0 > 100 * D ? s0 - 2 * Math.PI : s0, sx = clamp(v[0], -.42 - .44 * up, .42 + .44 * up), L = n === 'braid' ? ['torso'] : ['pelvis', 'thigh_l', 'thigh_r', 'shin_l', 'shin_r'], far = n === 'braid' ? .035 : .028, i0 = n === 'braid' ? 3 : 1;
  const at = a => { const k = Math.sqrt(1 - sx * sx); return qr(q, [sx, -Math.cos(a) * k, Math.sin(a) * k]); }, ok = a => { const x = at(a); for (let i = i0; i <= 7; i++) { const p = add(A, mul(x, R.L * i / 7)); for (const b of L) if (gap(o, b, p, n === 'braid' ? .2 : 0) < far) return false; } return true; };
  let a = clamp(sl, (-34 - 116 * up) * D, 15 * D); if (ok(a)) return at(a); let lo = -100 * D, hi = a; if (!ok(lo)) return at(lo); for (let i = 0; i < 12; i++) { const m = (lo + hi) / 2; if (ok(m)) lo = m; else hi = m; } return at(lo);
}
const rest = o => Object.fromEntries(HANG.map(n => [n, lay(o, n, clear(o, n, n === 'braid' ? [0, -1, 0] : unit(add([0, -1, 0], qr(o.pelvis.q, [TL[n] * .20, 0, -.07])))))]));
function hang(o, h) { for (const n of HANG) { const y = mul(h[n], -1), z = qr(o[ROPE[n].of].q, [0, 0, 1]), Z = unit(sub(z, mul(y, dot(z, y)))); o[n] = {t: root(o, n), q: qBasis(cross(y, Z), y, Z), s: S1}; } return o; }
// One small step of the pendulums. st: {name: {p: where the weight is, v: its speed}} (blocks, ticks), o: the parts now. Damped, heavy enough not to flutter; the body pushes them away.
// draft [x, y, z]: a wind that pushes them (blocks a tick², frame of the clip; their own weight is .045); {braid, tl_l, tl_r}: one for each; or nothing.
export function swing(o, st, dt, draft = null) {
  const out = {}; for (const n of HANG) { const R = ROPE[n], A = root(o, n), dr = draft && (Array.isArray(draft) ? draft : draft[n]), up = dr ? clamp(dr[1] / .06) : 0, lean = n === 'braid' ? [0, 0, 0] : mul(qr(o.pelvis.q, [TL[n] * .20, 0, -.07]), .045);
    if (!st[n]) { const w = rest(o)[n]; st[n] = {p: add(A, mul(w, R.m)), v: [0, 0, 0]}; out[n] = w; continue; }
    const s = st[n], v = mul(add(s.v, mul(add(dr ? add([0, -.045, 0], dr) : [0, -.045, 0], lean), dt)), Math.pow(.74, dt)), q = add(s.p, mul(v, dt)), w = lay(o, n, clear(o, n, unit(sub(q, A)), up)), p = add(A, mul(w, R.m)); s.v = mul(sub(p, s.p), 1 / dt); const k = len(s.v); if (k > .45) s.v = mul(s.v, .45 / k); s.p = p; out[n] = w; }
  return out;
}

// ---- keeping the spear out of her ------------------------------------------------------------------------------------------------------------------------------
// What pushes the spear (a segment through O along d) out of the boxes of the body: the sum of the ways out (frame of the clip), nothing if all is clear. hands: [[s, reach of the arm from], …]; floor: how low the shaft may go.
const KEEP = [['torso', .085, .13], ['pelvis', .08, .12], ['head', .085, .12], ['thigh_l', .07, .08], ['thigh_r', .07, .08], ['shin_l', .06, .06], ['shin_r', .06, .06]];
// The blade is no line: its belly stands .22 in front of the shaft's axis and the point curves back behind it. [place on the shaft, how far to the side of the edge]; with `up` = how much the edge looks upwards this is what really touches the floor.
const BLADE = [[.7, .090], [1.05, .112], [1.3, .105], [1.4, .093], [1.5, .069], [1.5, -.080], [1.6, -.090]];
export const lowBlade = (at, up) => Math.min(...BLADE.map(([s, z]) => at(s)[1] + z * up));
export function push(o, O, d, hands, floor = .05) {
  let F = [0, 0, 0], worst = 0; const at = s => add(O, mul(d, s));
  for (const [n, wide, hw] of KEEP) { const [c, h] = boxOf(n), q = qc(o[n].q), p0 = sub(qr(q, sub(O, o[n].t)), c), dv = qr(q, d); let deep = 0, way = null;
    const look = (s, w) => { const p = [p0[0] + dv[0] * s, p0[1] + dv[1] * s, p0[2] + dv[2] * s], a = [h[0] - Math.abs(p[0]) + w, h[1] - Math.abs(p[1]) + w, p[2] > 0 || n[0] !== 't' && n[0] !== 'p' ? h[2] - Math.abs(p[2]) + w : h[2] + Math.min(.12, -p[2] * 2) - Math.abs(p[2]) + w]; const m = Math.min(...a); if (m > deep) { const i = a.indexOf(m), v = [0, 0, 0]; v[i] = i === 2 && n === 'torso' && p[2] > -.05 ? m : Math.sign(p[i] || 1) * m; if (i === 2 && n === 'torso' && p[2] > -.05) v[2] = h[2] - p[2] + w; deep = m; way = v; } };
    for (let s = BUTT; s <= TIP + .001; s += .1) look(s, wide); for (const [s] of hands) look(s, hw); if (way) { F = add(F, qr(o[n].q, way)); worst = Math.max(worst, deep); } }
  const low = Math.min(at(TIP)[1], at(BUTT)[1], at(1)[1] - .04, lowBlade(at, qr(o.spear.q, [0, 0, 1])[1]) + .05); if (low < floor) { F = add(F, [0, floor - low, 0]); worst = Math.max(worst, floor - low); }
  for (const [s, S, w] of hands) { if (w < .9) continue; const v = sub(at(s), S), l = len(v); if (l > ARMS - .008) { F = add(F, mul(v, (ARMS - .008 - l) / l)); worst = Math.max(worst, l - ARMS + .008); } }
  return worst > 0 ? F : null;
}

// ---- what the others ask of a pose -----------------------------------------------------------------------------------------------------------------------
export function points(o) {
  const S = o.spear, at = s => add(S.t, qr(S.q, [0, s, 0])), hand = n => add(o['fore_' + n].t, qr(o['fore_' + n].q, [0, -.33, 0]));
  return {tip: at(TIP), base: at(BASE), butt: at(BUTT), edge: qr(S.q, [0, 0, 1]), hand_r: hand('r'), hand_l: hand('l'), head: add(o.head.t, qr(o.head.q, [0, .5, 0])), chest: add(o.torso.t, qr(o.torso.q, [0, .32, .125]))};
}
export const corners = (o, n) => { const [c, h] = boxOf(n), r = []; for (const x of [-1, 1]) for (const y of [-1, 1]) for (const z of [-1, 1]) r.push(add(o[n].t, qr(o[n].q, [c[0] + x * h[0], c[1] + y * h[1], c[2] + z * h[2]]))); return r; };
export const soleCorners = (o, n) => [[-1, -1], [1, -1], [1, 1], [-1, 1]].map(([x, z]) => add(o['shin_' + n].t, qr(o['shin_' + n].q, [x * HALF, -SK.shin, z * HALF])));
