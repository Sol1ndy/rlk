// The black arms that come out of the vortices beside the player (라이덴, phase 3, p3_rift): their way tick by tick. No clip: each has a clock of its own that begins when its vortex opens.
// Written in the picture of the player: +x right, +y up, +z towards the lens, the player's feet in the origin; given in the frame of the vortex: its middle, +z to the breast of the player (CHEST over his feet), +y up. That is the frame of a display that stands
// in the vortex and looks at the player. So whoever calls boss/raiden/rig3/arm/<blow> stands in the middle of the vortex and faces that point.
// What has not passed the plane of the vortex yet is not there: a display cannot be cut, so the bone, the hand and the sword are pressed together along their length up to the plane. The elbow stays in the vortex, no arm gets longer.
import {add, sub, mul, unit, cross, dot, qm, qr, qBasis, clamp} from './raiden_kit.mjs';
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
      return {fo: bone(F, W, f, cross(f, Y)), ha, blade: steel(F, {G, Y, Z}), volt: ha, edge: edge(F, {G, Y})};
    });
  };
  cut('h1', 'a3', -1, 'The arm out of the vortex on the right: straight across the picture, from the right to the left.', {f0: unit([-.80, -.34, -.34]), f1: unit([-.80, -.46, .34]), az: from(-120, -100, -76, -52, -44, -50, -57, -50, -28, 0, 22, 32, 30, 22, 16, 14), el: from(4, 4, 4, 4, 4, 4, 4, 3, -2, -8, -10, -10, -8, -6, -5), rise: -.12});
  cut('h2', 'a2', 1, 'The arm out of the vortex on the left: low over the water and up through him, from the left to the right.', {f0: unit([.80, -.42, -.30]), f1: unit([.80, -.40, .34]), az: from(-120, -120, -114, -103, -86, -60, -48, -41, -24, 0, 15, 21, 20, 17, 15, 14), el: from(-10, -10, -11, -14, -17, -20, -20, -17, -2, 23, 40, 46, 42, 30, 19, 14), rise: 1.2, late: true});

  // ---- from above. The point looks out of the vortex over him, draws back a little and shoots straight down through him into the water; the hand is seen when it is all out
  { const out_ = from(0, .60, 1.08, 1.28, 1.30, 1.18, 1.00, 1.60, 2.95, 4.25, 4.30, 4.30, 4.28, 3.95, 3.10, 2.10, 1.15, .45, .05), slot = .55, k = 'a1';
    arm('h3', 'The arm out of the vortex over him: the point first, straight down.', {...dress(k, 'grip'), blade: {part: 'blade', as: 'blade'}, point: {part: 'blade_point', as: 'blade'}}, (F, t) => {
      const Y = F.Z, Z = unit(cross(Y, [0, 1, 0])), G = add(add(F.O, mul(Y, out_(t) - TIP)), mul(Z, .20)), sw = {G, Y, Z}, f = unit(add(mul(Y, .92), mul(Z, .40))), g = fist(sw, slot, 0), ha = hand(F, g.W, opened(k, g.q));
      return {fo: bone(F, g.W, f, cross(f, Z)), ha, ...(t < ARM3.hit ? {point: steel(F, sw, POINT)} : {}), ...(t >= ARM3.hit - 1 ? {blade: steel(F, sw)} : {}), edge: edge(F, sw)};
    }); }

  // ---- two open palms with lightning in them, from both sides, together
  for (const [h, k, side] of [['h4r', 'a3', -1], ['h4l', 'a2', 1]]) { const reach = from(0, .34, .60, .70, .72, .66, .58, .70, .98, 1.22, 1.25, 1.23, 1.18, .95, .55, .15, -.2, -.3, -.3), up = 72;
    arm(h, `An open palm with lightning in it out of the vortex on the ${side < 0 ? 'right' : 'left'}, for the clap from both sides.`, {...dress(k, 'palm'), ...volt([[4, 'low'], [8, 'high'], [ARM3.in, 'off']])}, (F, t) => {
      const f = F.Z, up_ = unit(sub([0, 1, 0], mul(f, dot([0, 1, 0], f)))), W = add(F.O, mul(f, reach(t))), fingers = add(mul(up_, Math.sin(up * D)), mul(f, Math.cos(up * D))), back = add(mul(f, -Math.sin(up * D)), mul(up_, Math.cos(up * D))), ha = hand(F, W, openQ(fingers, back)); return {fo: bone(F, W, f, up_), ha, volt: ha};
    }); }
  return out;
}
