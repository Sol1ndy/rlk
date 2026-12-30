// The black arms that come out of the vortices beside the player (라이덴, phase 3, p3_rift): their way tick by tick. No clip: each has a clock of its own that begins when its vortex opens.
// Written in the picture of the player: +x right, +y up, +z towards the lens, the player's feet in the origin; given in the frame of the vortex: its middle, +z to the breast of the player (CHEST over his feet), +y up. That is the frame of a display that stands
// in the vortex and looks at the player. So whoever calls boss/raiden/rig3/arm/<blow> stands in the middle of the vortex and faces that point.
// What has not passed the plane of the vortex yet is not there: a display cannot be cut, so the bone, the hand and the sword are pressed together along their length up to the plane. The elbow stays in the vortex, no arm gets longer.
import {add, sub, mul, unit, cross, dot, qa, qm, qr, qBasis, clamp} from './raiden_kit.mjs';
import {FIST} from './raiden_rig.mjs';
import {K, LF, TIP, BUTT, BASE, qc, fist, opened, openQ, swordQ} from './raiden3_pose.mjs';
export const CHEST = 1.1, POINT = 2.5;                                       // POINT: from here on (blocks from the grip) the steel has a model of its own, blade_point (build_raiden.mjs): the point that hangs out of the vortex over him
const D = Math.PI / 180, GONE = {t: [0, 0, 0], q: [0, 0, 0, 1], s: [0, 0, 0]}, dir = (az, el, side) => [side * Math.cos(az * D) * Math.cos(el * D), Math.sin(el * D), Math.sin(az * D) * Math.cos(el * D)];      // (az: 0 = straight across the picture, + towards the lens)
const from = (...v) => t => v[Math.min(v.length - 1, Math.max(0, t - 3))];       // (a table begins at tick 3, where the arm begins to come out)

export function arms3(RIFT3, ARM3) {
  const N = ARM3.len, ticks = [...Array(N + 1).keys()], places = {h1: RIFT3.at.h1[0], h2: RIFT3.at.h2[0], h3: RIFT3.at.h3[0], h4r: RIFT3.at.h4[0], h4l: RIFT3.at.h4[1]}, out = {};
  // the frame of a vortex: O its middle, Z to the player
  const frame = ([deg, d, h]) => { const O = [Math.sin(deg * D) * d, h, -Math.cos(deg * D) * d], Z = unit(sub([0, CHEST, 0], O)), X = unit(cross([0, 1, 0], Z)); return {O, Z, q: qBasis(X, cross(Z, X), Z)}; };
  const local = (F, v) => ({t: qr(qc(F.q), sub(v.t, F.O)), q: qm(qc(F.q), v.q), s: v.s}), over = (F, p) => dot(sub(p, F.O), F.Z);
  // the forearm that ends in the wrist W and comes along f; what lies behind the plane is pressed into it. front: where its front looks
  const bone = (F, W, f, front) => { const h = over(F, W), u = clamp(h / Math.max(1e-6, dot(f, F.Z)) / LF); if (u < .03) return GONE; const y = mul(f, -1), z = unit(sub(front, mul(y, dot(front, y)))); return {t: sub(W, mul(f, LF * u)), q: qBasis(cross(y, z), y, z), s: [K, K * u, K]}; };
  const hand = (F, W, q) => { const k = K * clamp(over(F, W) / .25); return k < .05 ? GONE : {t: W, q, s: [k, k, k]}; };
  // the sword {G, Y, Z}: the piece of it that lies before the plane, held at its free end
  const steel = (F, sw, lo = BUTT) => { const h = over(F, sw.G), v = dot(sw.Y, F.Z), y = Math.abs(v) < 1e-4 ? (h > 0 ? -99 : 99) : -h / v, [a, b] = v > 0 ? [Math.max(lo, y), TIP] : [lo, Math.min(TIP, y)], k = (b - a) / (TIP - lo); if (k < .03) return GONE; return {t: add(sw.G, mul(sw.Y, v > 0 ? TIP * (1 - k) : lo * (1 - k))), q: swordQ(sw.Y, sw.Z), s: [K, K * k, K]}; };
  // the steel that is out, for the trail behind it: [its point, where it begins or leaves the plane], null while less than a quarter of a block of it is out
  const edge = (F, {G, Y}) => { const h = over(F, G), v = dot(Y, F.Z), tip = add(G, mul(Y, TIP)), y = Math.max(BASE, v > 1e-4 ? -h / v : BASE); return over(F, tip) < 0 || TIP - y < .25 ? null : [tip, add(G, mul(Y, y))].map(p => qr(qc(F.q), sub(p, F.O))); };
  const arm = (h, say, parts, way) => { const F = frame(places[h]), L = ticks.map(t => (t <= ARM3.out || t >= N ? {} : way(F, t))); out[h] = {say, ...(parts.blade ? {edge: L.map(x => x.edge || null)} : {}), parts: Object.fromEntries(Object.entries(parts).map(([p, o]) => { const w = L.map(x => (x[p] && x[p].s[1] ? local(F, x[p]) : null)); return [p, {...o, way: w.map((v, t) => v || {...(w.slice(t).find(Boolean) || w.findLast(Boolean)), s: [0, 0, 0]})}]; }))}; };      // (while it is not there it waits where it will come, and goes where it went)
  const dress = (k, state) => ({fo: {part: `p${k}_fo`, as: `p${k}_fo`}, ha: {part: `p${k}_ha`, state, as: `p${k}_ha`}}), volt = ticks_ => ({volt: {volt: ticks_, as: 'pa1_ha'}});

  // ---- across the picture. The hand comes out and draws the sword behind it out of the vortex, swings it away from him (the blade ahead of him, in the picture before him), and through him; then it goes back in and the sword slides after it, the point last.
  // reach: how far the wrist stands from the vortex; az, el: where the blade points; turn: 0 the forearm of the wind-up (f0), 1 that of the blow (f1). The blade never comes nearer to the lens than 3 blocks
  // There is ONE sword: two ticks behind its blow it is on its way back (gone at 18), and the arm that takes it over (late) brings no more steel out of its vortex than has gone into the one before (its vortex opens 10 ticks behind the other)
  const cut = (h, k, side, say, {f0, f1, az, el, rise, late}) => {
    const reach = from(...(late ? [0, .10, .30, .58, .82, .92] : [0, .38, .72, .90, .94, .92]), .90, .96, 1.08, 1.19, 1.22, 1.08, .40, -.85, -2.4, -4.0, -4.4), turn = from(0, 0, 0, 0, 0, 0, 0, .1, .5, 1, 1.15, 1.2, 1.1, 1);
    arm(h, say, {...dress(k, 'grip'), blade: {part: 'blade', as: 'blade'}, ...volt([[4, 'high'], [ARM3.hit, 'off']])}, (F, t) => {
      const Y = dir(az(t), el(t), side), next = dir(az(t) + 1, el(t) + rise, side), Z = unit(sub(sub(next, Y), mul(Y, dot(sub(next, Y), Y)))), f = unit(add(mul(f0, 1 - turn(t)), mul(f1, turn(t)))), W = add(F.O, mul(f, reach(t)));
      const e = unit(sub(f, mul(Y, dot(f, Y)))), at = Math.atan2(dot(cross(Z, e), Y), dot(Z, e)) / D, g = fist({G: [0, 0, 0], Y, Z}, 0, at), G = sub(W, g.W), q = opened(k, g.q), ha = hand(F, W, q);
      return {fo: bone(F, W, f, cross(f, Y)), ha, blade: reach(t) < 0 ? GONE : steel(F, {G, Y, Z}), volt: ha, edge: edge(F, {G, Y})};      // (the hand is through: the sword goes with it, no hilt hangs beside the vortex)
    });
  };
  cut('h1', 'a3', -1, 'The arm out of the vortex on the right: straight across the picture, from the right to the left.', {f0: unit([-.80, -.34, -.34]), f1: unit([-.80, -.46, .34]), az: from(-120, -100, -76, -52, -44, -50, -57, -50, -28, 0, 5, 9, 12, 14, 14, 14), el: from(4, 4, 4, 4, 4, 4, 4, 3, -2, -8, -10, -10, -8, -6, -5), rise: -.12});
  cut('h2', 'a2', 1, 'The arm out of the vortex on the left: low over the water and up through him, from the left to the right.', {f0: unit([.80, -.42, -.30]), f1: unit([.80, -.40, .34]), az: from(-120, -120, -114, -103, -86, -60, -48, -41, -24, 0, 4, 7, 10, 13, 14, 14), el: from(-10, -10, -11, -14, -17, -20, -20, -17, -2, 12, 16, 18, 18, 17, 15, 14), rise: 1.2, late: true});

  // ---- from above. The point looks out of the vortex over him, draws back a little and shoots straight down into the water before his feet, a little to his right (BESIDE: where it strikes), past his sword and not through him; the hand is seen when it is all out
  const BESIDE = [.35, 0, -.65];
  { const out_ = from(0, .60, 1.08, 1.28, 1.30, 1.18, 1.00, 1.60, 2.95, 4.25, 4.30, 4.30, 4.28, 3.95, 3.10, 2.10, 1.15, .45, .05), slot = .55, k = 'a1';
    arm('h3', 'The arm out of the vortex over him: the point first, straight down.', {...dress(k, 'grip'), blade: {part: 'blade', as: 'blade'}, point: {part: 'blade_point', as: 'blade'}}, (F, t) => {
      const Y = unit(sub(BESIDE, F.O)), Z = unit(cross(Y, [0, 1, 0])), G = add(add(F.O, mul(Y, out_(t) - TIP)), mul(Z, .20)), sw = {G, Y, Z}, f = unit(add(mul(Y, .92), mul(Z, .40))), g = fist(sw, slot, 0), ha = hand(F, g.W, opened(k, g.q));
      return {fo: bone(F, g.W, f, cross(f, Z)), ha, ...(t < ARM3.hit ? {point: steel(F, sw, POINT)} : {}), ...(t >= ARM3.hit - 1 ? {blade: steel(F, sw)} : {}), edge: edge(F, sw)};
    }); }

  // ---- two open palms with lightning in them, from both sides, together
  for (const [h, k, side] of [['h4r', 'a3', -1], ['h4l', 'a2', 1]]) { const reach = from(0, .34, .60, .70, .72, .66, .58, .70, .98, 1.22, 1.25, 1.23, 1.18, .95, .55, .15, -.2, -.3, -.3), up = 72;
    arm(h, `An open palm with lightning in it out of the vortex on the ${side < 0 ? 'right' : 'left'}, for the clap from both sides.`, {...dress(k, 'palm'), ...volt([[4, 'low'], [8, 'high'], [ARM3.in, 'off']])}, (F, t) => {
      const f = F.Z, up_ = unit(sub([0, 1, 0], mul(f, dot([0, 1, 0], f)))), W = add(F.O, mul(f, reach(t))), fingers = add(mul(up_, Math.sin(up * D)), mul(f, Math.cos(up * D))), back = add(mul(f, -Math.sin(up * D)), mul(up_, Math.cos(up * D))), ha = hand(F, W, openQ(fingers, back)); return {fo: bone(F, W, f, up_), ha, volt: ha};
    }); }
  return out;
}

// ---- the thrusting arms (p3_round, the clock). Whoever calls boss/raiden/rig3/arm/<t1|t2|t3> stands in the middle of the vortex and looks where the spear shall go: +z here, the point goes straight along it. Three of the same, so that three can be out at once; <t<i>s>: the ones that
// are stopped at THRUST3.short: the point stands still at once, the shaft gives to the side, and is drawn back (the hand has not come out of the vortex by then).
// She holds her own spear of phase 1, at her size, near the end of its shaft: the hand comes out of the vortex, the forearm is in it to the end. What lies behind the plane is pressed together like the arms above.
// OFF: the wrist lies .43 beside the shaft: so the shaft runs that much on the other side of the middle. The elbow lies a little nearer to the shaft than the wrist: the forearm comes out of the vortex beside the shaft, and not over its rim
const OFF = .18, SPEAR = 1.6 * K, SLOT = -.62 * K, HANDS_ = {t1: ['a3', [-.55, -.83]], t2: ['a2', [.55, -.83]], t3: ['a1', [.30, .95]]};      // SPEAR: from the middle of the shaft to either end; the second one: where the wrist lies, seen from the shaft (right and up are -x and +y for him who looks at the point)
export function thrusts3(THRUST3) {
  const {len: N, reach, short} = THRUST3, out = {}, Y = [0, 0, 1], one = [K, K, K];
  // how far the point stands before the plane, tick by tick: it looks out, waits, and shoots; tick 8 and 9 stand still
  const FAR = [0, 0, 0, .50, .86, .80, 1.55, 2.80, reach, reach, reach - .12, 2.35, 1.15, .40, 0], NEAR = [0, 0, 0, .50, .86, .80, 1.15, 1.66, short, short, short - .05, 1.30, .62, .15, 0];
  // how far the shaft is bent aside about the hand (degrees): the blow of the other blade, a tremble, then it goes with the arm
  const BENT = [0, 0, 0, 0, 0, 0, 0, 0, 0, 7.5, 5, 6, 4, 2, 0];
  for (const [n, [k, side]] of Object.entries(HANDS_)) for (const stopped of [false, true]) {
    const at = stopped ? NEAR : FAR, turn = (n === 't2' ? -1 : 1), e = unit([-side[0], -side[1], 0]), L = [...Array(N + 1).keys()].map(t => {
      if (t < 2 || t >= N) return {};
      const b = stopped ? BENT[t] * turn : 0, tip = at[t], M = add(mul(e, stopped ? 0 : OFF), [0, 0, tip - SPEAR]), q0 = qa('y', b), y = qr(q0, Y), Z = [0, 1, 0], G0 = add(M, mul(Y, SLOT)), turned = p => add(G0, qr(q0, sub(p, G0)));      // (the shaft turns in the fist)
      const mid = turned(M), P = add(mid, mul(y, SPEAR)), h0 = P[2], ends = add(mid, mul(y, -SPEAR)), seen = clamp(h0 / Math.max(.05, h0 - ends[2])), g = Math.atan2(dot(cross(Z, e), Y), dot(Z, e)) / D, h = fist({G: G0, Y, Z}, 0, g), W = h.W, s = clamp(W[2] / .22), f = unit(add(mul(Y, .944), mul(e, -.15))), u = clamp(W[2] / f[2] / LF);
      return {fo: u < .03 ? null : {t: sub(W, mul(f, LF * u)), q: qBasis(cross(mul(f, -1), unit(sub(cross(f, Y), mul(f, dot(cross(f, Y), f))))), mul(f, -1), unit(sub(cross(f, Y), mul(f, dot(cross(f, Y), f))))), s: [K, K * u, K]}, ha: s < .05 ? null : {t: W, q: opened(k, h.q), s: [K * s, K * s, K * s]},
        spear: seen < .04 ? null : {t: add(P, mul(y, -SPEAR * seen)), q: swordQ(y, Z), s: [K, K * seen, K]}};
    });
    const way = p => { const w = L.map(x => x[p] || null); return w.map((v, t) => v || {...(w.slice(t).find(Boolean) || w.findLast(Boolean)), s: [0, 0, 0]}); };
    const say = `A spear out of a vortex, the arm ${k}: straight to where the caller looks${stopped ? `, stopped ${short} blocks before it` : ''}.`;
    out[n + (stopped ? 's' : '')] = {say, parts: {...(stopped ? {} : {fo: {part: `p${k}_fo`, as: `p${k}_fo`, way: way('fo')}, ha: {part: `p${k}_ha`, state: 'grip', as: `p${k}_ha`, way: way('ha')}}), spear: {spear: true, as: 'blade', way: way('spear')}, volt: {spark: [[2, 'low'], [5, 'high'], [THRUST3.in, 'low'], [N - 1, 'off']], as: 'blade', way: way('spear')}}, tip: at};
  }
  return out;
}

// ---- her own spears in the three black hands while they thrust into the vortices beside her (p3_round, p3_ring, the laps). What is seen of one: the shaft from its butt, a little behind the fist, to the plane of the vortex; the rest is in it. SHAFT3: the piece of the model of the spear that is a model of its own for this (its lower and its upper end, build_raiden_rig3.mjs)
// OWN3: from which tick to which it is there; it grows out of the fist within GROW ticks and goes the same way
export const SHAFT3 = [-1.6, .26];
const GROW = 3, BEHIND = .24, INTO = .04, GRIP3 = mul(FIST.wrist, -K), Y3 = [0, 1, 0];
export const OWN3 = {p3_ring: {a3: [16, 99], a2: [18, 99], a1: [21, 99]}, p3_round: {a3: [9, 81], a2: [13, 64], a1: [17, 73]}, ...Object.fromEntries(['p3_lap1', 'p3_lap2', 'p3_lap3'].map(c => [c, {a3: [-9, 999], a2: [-9, 999], a1: [-9, 999]}]))};
export const ROOT3 = {a1: [-.12, 3.15, -.6], a2: [-.44, 2.17, -.6], a3: [.56, 2.38, -.6]};
// the shaft in the fist of k. hand: the hand as the clip gives it (t, q), V: the middle of its vortex -> {t, q, s} of the spear, pressed together along its length; when the hand is in the vortex nothing of it is outside
export function ownSpear(clip, k, t, hand, V) {
  const w = OWN3[clip]?.[k]; if (!w) return null; const u = unit(sub(V, ROOT3[k])), q = qm(hand.q, qc(opened(k, [0, 0, 0, 1]))), y0 = qr(q, Y3), s = dot(y0, u) < 0 ? -1 : 1, y = mul(y0, s), G = add(hand.t, qr(q, GRIP3)), grown = clamp(Math.min((t - w[0]) / GROW, (w[1] - t) / GROW));
  const a = -BEHIND * grown * clamp(hand.s[1] / K * 1.6), end = INTO - dot(sub(G, V), u) / Math.max(.2, dot(y, u)), L = Math.max(0, end * grown - a), f = L / (SHAFT3[1] - SHAFT3[0]);
  return {t: add(G, mul(y, a - SHAFT3[0] * f)), q: swordQ(y, qr(q, [0, 0, 1])), s: L < .04 || end <= a || hand.s[1] < .05 * K ? [0, 0, 0] : [K, f, K]};
}
