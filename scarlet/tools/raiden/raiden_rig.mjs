// The figure of 라이덴 in her armour: where every part stands (D-frame: +X her left, +Y up, +Z forward, blocks; the origin is the floor under her).
// pose2(f) / pose3(f): the quiet stance of phase 2 / 3 at the place f of its loop (0..1 = one round of the breathing; the disc of phase 2 needs three for a whole turn). solve*(pose) -> {part: {t, q, s}} as an item display takes them.
import {add, sub, mul, unit, len, cross, dot, qa, qm, qr, qe, qAim, qBasis, D} from './raiden_kit.mjs';
export const SK = {hip: .75, seam: .1875, neck: .5625, shY: .4375, shX: .34375, armU: .25, legX: .125, thigh: .375, shin: .375};
const S1 = [1, 1, 1], sin = (f, k = 0) => Math.sin((f + k) * 2 * Math.PI);
// an elbow turns about the back edge of the arm, a knee about the front edge of the leg (z): the outside of the bend stays closed
const hinge = (at, q, q2, z) => add(at, sub(qr(q, [0, 0, z]), qr(q2, [0, 0, z])));
// the figure. angles in degrees: limbs [pitch (+ forward), twist (+ inward), roll (+ outward)], elbow / knee + bends the natural way
export function figure(p) {
  const o = {}, Q0 = qe(p.rot || [0, 0, 0]), H = add(p.pos, qr(Q0, [0, SK.hip, 0])), qP = qm(Q0, qe(p.pel || [0, 0, 0])), tor = p.tor || [0, 0, 0],
    seam = add(H, qr(qP, [0, SK.seam - .14 * Math.abs(Math.sin(tor[0] * D)), 0])), qT = qm(qP, qe(tor)),      // (leaning opens the waist at the front or at the back by half the depth of the body: she sinks by it)
    nk = add(seam, qr(qT, [0, SK.neck, 0]));
  o.pelvis = {t: H, q: qP, s: S1}; o.torso = {t: seam, q: qT, s: S1}; o.head = {t: nk, q: qm(qT, qe(p.head || [0, 0, 0])), s: S1};
  for (const [n, sg] of [['l', 1], ['r', -1]]) {
    const A = p['arm_' + n], q = qm(qT, qa('z', sg * A[2]), qa('x', -A[0]), qa('y', -sg * A[1])), sh = add(seam, qr(qT, [sg * SK.shX, SK.shY, 0])), qf = qm(q, qa('x', -(p['elb_' + n] || 0))), el = hinge(add(sh, qr(q, [0, -SK.armU, 0])), q, qf, -.125);
    o['arm_' + n] = {t: sh, q, s: S1}; o['fore_' + n] = {t: el, q: qf, s: S1}; o['_hand_' + n] = {t: add(el, qr(qf, [0, -.33, 0])), q: qf, s: S1};
    const L = p['leg_' + n], ql = qm(qP, qa('z', sg * L[2]), qa('x', -L[0]), qa('y', -sg * L[1])), hj = add(H, qr(qP, [sg * SK.legX, 0, 0])), qs = qm(ql, qa('x', p['knee_' + n] || 0)), kn = hinge(add(hj, qr(ql, [0, -SK.thigh, 0])), ql, qs, .125);
    o['thigh_' + n] = {t: hj, q: ql, s: S1}; o['shin_' + n] = {t: kn, q: qs, s: S1};
  }
  return o;
}
// a chain of two bones hanging along -Y: from S over the elbow E to the hand H; front = where the parts' +Z looks
export const bones = (S, E, H, front) => [{t: S, q: qAim(sub(S, E), front), s: S1}, {t: E, q: qAim(sub(E, H), front), s: S1}, {t: H, q: qAim(sub(E, H), front), s: S1}];

// the two tails of the bow at the back of her waist: they hang from its knot, the right one a little behind the left one, `out` degrees to the side, `back` degrees away from her legs
const tails = (o, {c, d}, out, back) => { const P = o.pelvis; for (const [n, sg] of [['tl_l', 1], ['tl_r', -1]]) o[n] = {t: add(P.t, qr(P.q, [sg * .026, .080, -.172 + sg * .004])), q: qm(P.q, qa('z', sg * (out + .8 * d)), qa('x', back + 1.6 * (sg > 0 ? c : d))), s: S1}; };

// ---- phase 2: she floats in the armour of a giant ------------------------------------------------------------------------------------------------
export const P2 = {
  pos: [0, 1.05, 0], halo: [0, 2.98, -.66],
  gS: [-1.62, 3.46, -.30], gH: [-3.05, 1.82, 1.08], gP: [-1, -.60, -.30], gL: [1.76, 1.82],                                // the giant arm: shoulder, grip, the side on which the elbow lies, the lengths of the two bones
  sodeT: [-1.42, 4.06, -.12], sodeD: [-.80, -.60, .06], sodeN: [-.34, .52, .78],                                           // its pauldron: where it hangs, the way down, the way it looks
  pole: [.86, -.32, .40], edge: [-.15, -.90, .42],                                                                             // the naginata: the way to its tip, the way its edge looks
  ra: [[[.52, 3.38, -.37], [.42, .89, -.04], [.26, .95, .18]], [[.72, 3.07, -.36], [.86, .50, .04], [.74, .60, .32]], [[.68, 2.70, -.345], [.97, .02, .20], [.72, .22, .66]]], raU: 1.2, raF: 1.12,
  gh: [[1.55, .66, .42], [-2.40, .61, .35]], ghT: [26, 24, 12], ghS: 1.35,                  // her two giant hands: places, how they are turned (yaw, roll, tilt), how much larger than drawn
};
P2.gE = bend(P2.gS, P2.gH, P2.gP, ...P2.gL);                                                                              // where the elbow lies at rest
export function pose2(f) {
  const b = sin(f), c = sin(f, -.12), d = sin(f, -.25);
  return {f, pos: [0, P2.pos[1] + .05 * b, 0], rot: [0, 0, 0], pel: [2, 0, 0], tor: [-3 + .8 * c, 0, 0], head: [5 - .8 * c, 0, 0], arm_l: [2 + 1.5 * c, 4, 15 + 1.2 * d], arm_r: [5 + 1.5 * c, 4, 16 + 1.2 * d], elb_l: 18, elb_r: 22,
    leg_l: [c, 0, 3], leg_r: [-7 + c, 0, 3], knee_l: 13 + 2 * d, knee_r: 20 + 2 * d, b, c, d};
}
export function solve2(p) {
  const o = figure(p), P = P2, {b, c, d, f} = p, up = v => add(v, [0, .05 * c, 0]), slow = v => add(v, [0, .06 * d, 0]);
  const T = o.torso;
  o.halo = {t: up(P.halo), q: qa('x', -4), s: S1}; o.disc = {t: up(P.halo), q: qm(qa('x', -4), qa('z', -360 / 3 * f)), s: S1}; o.drums = {t: up(P.halo), q: qa('x', -4 + .6 * d), s: S1};
  const G = add(P.gH, [0, .04 * d, 0]), pole = unit(add(P.pole, [.012 * c, 0, .01 * d]));
  const gS = slow(P.gS), gE = bend(gS, G, P.gP, ...P.gL), n = unit(cross(sub(gE, gS), sub(G, gE))); [o.g_upper, o.g_fore] = bones(gS, gE, G, n[2] < 0 ? mul(n, -1) : n);      // +Z of both bones = the axis on which the elbow bends
  { const Y = pole, Z = unit(sub(P.edge, mul(Y, P.edge[0] * Y[0] + P.edge[1] * Y[1] + P.edge[2] * Y[2]))); o.glaive = {t: G, q: qAim(Y, Z), s: S1}; o.g_hand = {t: G, q: qAim(Y, sub(G, gE)), s: S1}; }   // the fist: its axis = the shaft, its +Z = away from the forearm
  o.g_sode = {t: slow(P.sodeT), q: qm(qAim(mul(P.sodeD, -1), P.sodeN), qa('x', 1.2 * d)), s: S1};
  P.ra.forEach(([R, u, w], i) => { const k = [b, c, d][i], S = up(R), U = unit(add(u, [0, .03 * k, .02 * k])), W = unit(add(w, [.03 * k, 0, .05 * k])), E = add(S, mul(U, P.raU)); o[`ra${i + 1}_up`] = {t: S, q: qAim(mul(U, -1), [0, 0, 1]), s: S1}; o[`ra${i + 1}_fo`] = {t: E, q: qAim(mul(W, -1), [0, 0, 1]), s: S1}; });
  P.gh.forEach((v, i) => { const sg = i ? -1 : 1; o[i ? 'gh_r' : 'gh_l'] = {t: add(v, [0, .07 * (i ? d : c), 0]), q: qm(qa('y', sg * P.ghT[0]), qa('z', sg * P.ghT[1]), qa('x', P.ghT[2] + 2 * c)), s: [P.ghS, P.ghS, P.ghS]}; });
  tails(o, p, 13, 6);
  const Hd = o.head; o.braid = {t: add(Hd.t, qr(Hd.q, [0, .12, -.27])), q: qm(T.q, qa('x', 4 + 1.5 * d), qa('z', 2 * c)), s: S1};
  return o;
}

// ---- phase 3: she stands on the floor; behind her the gilt disc, cut in two, and on it three black arms that lie like the three commas of her crest ----
const pol = (r, a) => [Math.cos(a * D) * r, Math.sin(a * D) * r];
export const P3 = {k: 1.12, disc: [0, 2.30, -.74], sock: .53, up: 1.2, fo: 1.12, rim: 1.14, cut: 35, slip: .30, z: .20, blade: [-1.50, 1.52, .14], lean: [-.045, 1, .05], edge: [-.64, 0, .77], roots: [102, 222, -18], pole: [-.1, -1, -.37]};
// A black hand has one frame for all its shapes: the origin in the wrist, the fingers to -Y, the back to +Z. So when it opens or closes only its item changes. A fist round a shaft is reckoned from the shaft: the origin in its middle, +Y along it to the side
// of the thumb, +Z away from the forearm. wrist: where the wrist is in that frame; l, r: the turn from there to the frame of the hand, of a left one and of a right one
export const FIST = {wrist: [0, -.163, -.383], l: qBasis([0, -1, 0], [0, 0, -1], [1, 0, 0]), r: qBasis([0, 1, 0], [0, 0, -1], [-1, 0, 0])};
// two bones from S to H, the elbow on the side of `pole`
export function bend(S, H, pole, a, b) { const v = sub(H, S), L = Math.min(len(v), a + b - 1e-4), u = unit(v), d = (a * a - b * b + L * L) / (2 * L), h = Math.sqrt(Math.max(0, a * a - d * d)), p = unit(sub(pole, mul(u, dot(pole, u)))); return add(S, add(mul(u, d), mul(p, h))); }
export function pose3(f) {
  const b = sin(f), c = sin(f, -.12), d = sin(f, -.25);
  return {f, pos: [0, .027, 0], rot: [0, 0, 0], pel: [1, 0, 0], tor: [1.5 + .7 * b, 0, 0], head: [3 - .7 * b, 0, 0], arm_l: [3 + 1.2 * b, 4, 14 + .6 * d], arm_r: [6 + 1.2 * b, 4, 15 + .6 * d], elb_l: 15 + d, elb_r: 19 + d, leg_l: [4, -6, 3.5], leg_r: [-2, -6, 4], knee_l: 4, knee_r: 2, b, c, d};
}
export function solve3(p) {
  const o = figure(p), P = P3, {b, c, d} = p, C = add(P.disc, [0, .012 * c, 0]), at = (r, a, z) => { const [x, y] = pol(r, a); return add(C, [x, y, z]); };
  const [cx, cy] = pol(P.slip / 2, P.cut); o.disc_a = {t: add(C, [-cx, -cy, 0]), q: qa('x', 0), s: S1}; o.disc_b = {t: add(C, [cx, cy, -.004]), q: qa('x', 0), s: S1}; o.yoke = {t: C, q: qa('x', 0), s: S1};
  const G = add(P.blade, [0, .012 * d, 0]), Y = unit(add(P.lean, [.006 * c, 0, .005 * d])), Z = unit(sub(P.edge, mul(Y, dot(P.edge, Y)))); o.blade = {t: G, q: qAim(Y, Z), s: S1};
  // the three arms are the three commas: root on the inner circle, elbow and wrist on the outer one, all the same way round (clockwise from the front)
  const r0 = P.sock, r1 = P.rim, a1 = Math.acos((r0 * r0 + r1 * r1 - P.up * P.up) / (2 * r0 * r1)) / D, a2 = 2 * Math.asin(P.fo / 2 / r1) / D, arms = [];
  const lie = (a, k, z) => { const w = a - a1 - a2 + .8 * k; return [at(r0, a, z), at(r1, a - a1 + .5 * k, z), at(r1, w, z), sub(at(r1, w, z), at(r1 + .01, w - 24, z + .02))]; };
  arms.push(lie(P.roots[0], b, P.z), lie(P.roots[1], c, P.z));
  const S = at(r0, P.roots[2], P.z), W = add(G, add(mul(Y, .02), [.36, -.16, -.16])); arms.push([S, bend(S, W, P.pole, P.up, P.fo), W, null]);
  arms.forEach(([S, E, H, dir], i) => {
    const n = 'pa' + (i + 1), out = [0, 0, 1], [u, fo] = bones(S, E, H, out); o[n + '_up'] = u; o[n + '_fo'] = fo;
    const f = qAim(Y, sub(G, H)); o[n + '_ha'] = dir ? {t: H, q: qAim(unit(dir), out), s: S1} : {t: add(G, qr(f, FIST.wrist)), q: qm(f, FIST.r), s: S1};
  });
  tails(o, p, 11, 4);
  for (const n of ['l', 'r']) o['so_' + n] = {...o['arm_' + n]};                                                               // the shoulder plates sit on her upper arms
  const Hd = o.head; o.braid = {t: add(Hd.t, qr(Hd.q, [.075, .12, -.27])), q: qm(o.torso.q, qa('x', 2 + 1.2 * d), qa('z', 1.5 * c)), s: S1};       // (a little to her left, past the beam of the disc)
  // the whole figure a little taller than a player
  for (const v of Object.values(o)) { v.t = mul(v.t, P.k); v.s = v.s.map(x => x * P.k); }
  return o;
}
