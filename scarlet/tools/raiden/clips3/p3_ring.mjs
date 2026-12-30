// p3_ring: she calls the ring. Both her hands lift the great sword out to her left, its flat to the player, and drive it down into the water before her, and round the player the vortices open one after the other; her black arms unfold to their own three. The last pose is the one in which every lap begins and ends:
// she stands tall behind the sword, and a1 is in its vortex up to the elbow (the last thrust of a lap is its, and the first ticks of the next one draw it out)
import {LU, LF, PALM, openQ} from '../raiden3_pose.mjs';
import {ROOT3} from '../raiden_rift3.mjs';

// What p3_ring, the three laps and p3_round share: the sword in the water, and three arms that thrust into the vortices beside her (their hands: THRUST_BY of the contract, every g<i> and h<i> in one row)
export const thrusting = ({contract, VORTEX, add, sub, mul, unit, clamp, lerp}) => {
  const L0 = {lead: 0}, st = {stop: true}, ROOT = ROOT3, ROW = ['a3', 'a2', 'a1'], HAND = .30, IN = .84, READY = -.32, EL = {a1: [.9, 0, .42], a2: [-.35, 1, .1], a3: [.35, 1, .02]};
  const SWORD = {at: [-.18, 1.49, .53], dir: [90, -64], edge: [-.9, -.44, 0]}, GRIP = [['r', .06], ['l', .33]], STAND = {hip: [0, -1, 0], chest: [0, -3, 0], low: -.03, w: .5, off: [0, 0], nod: [0, 3, 0], foot_l: [.17, .04, 14], foot_r: [-.17, .04, -14]};
  const line = k => { const v = sub(VORTEX[k], ROOT[k]), D = Math.hypot(...v); return {D, u: mul(v, 1 / D)}; };
  // the wrist d blocks behind the middle of its vortex (- = before it). The fist holds a spear that lies along that line: the wrist beside it on the side of the elbow, the knuckles across it. Once the fist is in the vortex nobody sees it: from there on the wrist goes over to the other side of the line, so that the forearm passes through the middle of the vortex and not over its rim
  const beside = d => .20 - .54 * clamp((d + .05) / .5), dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2], across = k => { const {u} = line(k); return unit(sub(mul(u, dot(EL[k], u)), EL[k])); }, cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
  const rotate = ([x, y, z, w], v) => { const t = mul(cross([x, y, z], v), 2); return add(add(v, mul(t, w)), cross([x, y, z], t)); };
  const arm = (k, d) => { const {u} = line(k), e = across(k), back = mul(cross(u, e), k === 'a3' ? 1 : -1), W = add(add(VORTEX[k], mul(u, d)), mul(e, -beside(d))); return {[k]: ['palm', {at: add(W, rotate(openQ(e, back), PALM)), look: mul(back, -1), fingers: e, fist: 1, el: EL[k]}], [`el_${k}`]: EL[k]}; };
  // and what of the arm is outside then: every bone is pressed together along its length up to the plane of the vortex, which lies across the line from the root to its middle (a, b: how far along that line the bone begins and ends). What is less than a twentieth is not there
  const out = (k, d) => { const {D, u} = line(k), W = add(mul(u, D + d), mul(across(k), -beside(d))), L = Math.hypot(...W), w = mul(W, 1 / L), f = (L * L + LU * LU - LF * LF) / (2 * L), n = unit(sub(EL[k], mul(w, dot(EL[k], w)))), e = Math.max(.02, dot(add(mul(w, f), mul(n, Math.sqrt(Math.max(0, LU * LU - f * f)))), u));
    const cut = (a, b) => { const s = b <= D ? 1 : clamp((D - a) / Math.max(.05, b - a)); return s < .05 ? 0 : [1, s, 1]; }; return {[`size.p${k}_up`]: cut(0, e), [`size.p${k}_fo`]: cut(e, D + d), [`size.p${k}_ha`]: cut(D + d, D + d + HAND)}; };
  // one thrust, x = ticks after the blow: the arm draws back, shoots in so that it is deepest 2 ticks before the blow, pushes once more, and comes out
  const WAY = (x, back) => { const P = [[-8.5, READY], [-6, READY - back], [-5, READY - back * 1.05], [-4, READY + .34], [-3, .50], [-2, IN], [0, IN + .04], [2, IN - .06], [3, .52], [4, .06], [5, READY - .02], [6.5, READY - .05], [9, READY]]; if (x <= P[0][0]) return READY; for (let i = 1; i < P.length; i++) if (x <= P[i][0]) return lerp(P[i - 1][1], P[i][1], (x - P[i - 1][0]) / (P[i][0] - P[i - 1][0])); return READY; };
  // how far the thrust has her: a little against it first, then with it, then it lets her go
  const PULL = x => { const P = [[-8, 0], [-5.5, -.35], [-4, .1], [-2, 1], [1, .85], [3, .45], [6, 0]]; if (x <= P[0][0] || x >= 6) return 0; for (let i = 1; i < P.length; i++) if (x <= P[i][0]) return lerp(P[i - 1][1], P[i][1], (x - P[i - 1][0]) / (P[i][0] - P[i - 1][0])); };
  const SIDE = {a3: 1, a2: -1, a1: 0}, sum = (a, b, s) => a.map((x, i) => x + b[i] * s);
  const GIVE = {a1: {hip: [0, -1, 0], chest: [0, -5, 0], nod: [0, 3, 0], disc: [0, -4, 0]}, a2: {hip: [2, 1, -2], chest: [5, 1, -5], nod: [0, 0, -2], disc: [0, 0, -3]}, a3: {hip: [-2, 1, 2], chest: [-5, 1, 5], nod: [0, 0, 2], disc: [0, 0, 3]}};
  // keys of all thrusts of a clip. from, to: where they are written (since, until: those of one arm); back: how far an arm draws back; far: how far her body goes with it; base(t): how she stands meanwhile; more: a thrust of the clip before (its tick, its hand)
  const all = (name, {from = 0, to, since: born = {}, until = {}, back = .30, far = 1, base = () => STAND, more = [], arms = ROW} = {}) => {
    const N = contract(name).len, B = [...more, ...Object.entries(contract(name).events).filter(([e]) => /^[gh]\d$/.test(e)).map(([, t]) => t).sort((a, b) => a - b).map((t, i) => [t, ROW[i % 3]])], K = [], end = to ?? N, last = to === undefined ? B.at(-1)[0] : 1e9, since = (t, h) => (h === last ? Math.min(1, t - h) : t - h);      // (the last thrust of a lap stays in: the next lap draws it out)
    for (const k of arms) { const own = B.filter(b => b[1] === k).map(b => b[0]); const t0 = born[k] ?? from, t1 = until[k] ?? end; for (let t = t0; t <= t1; t++) { const near = own.filter(h => t > h - 9 && t < h + 9.5).sort((a, b) => Math.abs(a - t) - Math.abs(b - t))[0]; if (near === undefined && t % 6 && t !== t0 && t !== t1) continue; const d = near === undefined ? READY : WAY(since(t, near), back); K.push([t, {...arm(k, d), ...out(k, d)}, {...L0, ...st}]); } }
    for (let t = from; t <= end; t += .5) { if (t % 2 && !B.some(([h]) => t >= h - 5 && t <= h - 1 && t % 1 === 0)) continue; const S = base(t), c = {}; for (const n of ['hip', 'chest', 'nod']) c[n] = B.reduce((a, [h, k]) => sum(a, GIVE[k][n], PULL(since(t, h)) * far), S[n]); c.disc = B.reduce((a, [h, k]) => sum(a, GIVE[k].disc, PULL(since(t, h)) * far), [0, 0, 0]); K.push([t, {...S, ...c, foot_l: undefined, foot_r: undefined}, L0]); }
    return K.map(([t, c, o]) => [t, Object.fromEntries(Object.entries(c).filter(([, v]) => v !== undefined)), o]); };
  // the pose between two laps: a1 is in its vortex, the tick after its blow
  const PLANT = (() => { const c = {...STAND, ...SWORD, disc: mul(GIVE.a1.disc, .85)}; for (const n of ['hip', 'chest', 'nod']) c[n] = sum(STAND[n], GIVE.a1[n], .85); for (const [k, d] of [['a3', READY], ['a2', READY], ['a1', WAY(1, 0)]]) Object.assign(c, arm(k, d), out(k, d)); return c; })();
  return {L0, st, READY, IN, SWORD, GRIP, STAND, PLANT, arm, out, all, GIVE};
};

export default KIT => {
  const {L0, st, READY, SWORD, GRIP, STAND, PLANT, arm, out} = thrusting(KIT);
  const row = (k, t0, ...L) => L.map((d, i) => [t0 + i, {...arm(k, d), ...out(k, d)}, {...L0, ...st}]);
  return {p3_ring: {
    start: {...STAND, at: [-.06, 1.50, .58], dir: [90, -30], edge: 'down', low: .04, chest: [0, 4, 0], hip: [0, 1, 0]}, in: GRIP, to: PLANT, free: ['open'], dig: [[0, 40, 4]], feet: [],
    keys: [
      [3.6, {at: [-.06, 1.72, .60], dir: [92, 12], edge: 'down', chest: [-4, -9, -3], hip: [-2, -3, -1], low: -.05, nod: [0, 0, 0]}, L0], [5.2, {at: [-.06, 1.74, .60], dir: [92, 16]}, L0], [6.6, {at: [-.10, 1.66, .60], dir: [91, -16]}, L0], [8, {at: [-.17, 1.42, .55], dir: [90, -60], edge: SWORD.edge, chest: [0, 11, 0], hip: [0, 5, 0], low: .13, nod: [0, 5, 0]}, L0], [11.5, {at: [-.17, 1.40, .54], dir: [90, -62.5], chest: [0, 9, 0], hip: [0, 4, 0], low: .11}, L0], [17, {...SWORD, ...STAND, foot_l: undefined, foot_r: undefined}, L0],
      [7, {a3: 'keep', a2: 'keep'}], [17.3, arm('a3', READY - .2)], [18, arm('a2', READY - .2)], [12, {a1: 'keep'}], [21, arm('a1', READY - .2)], [22, arm('a3', READY)], [24, arm('a2', READY)], [27, arm('a1', READY)], ...row('a1', 32, READY, READY - .30, READY - .33, .02, .50, .84, .86, .84, .81),
    ].map(([t, c, o]) => [t, Object.fromEntries(Object.entries(c).filter(([, v]) => v !== undefined)), ...(o ? [o] : [])])}};
};
