// The player in the last fight (op_h1, 250 ticks; tools/story/scene_h1.py). The stage lies at z 447 and he looks north: f = 447 - z, r = x - 280.5. The clip carries his whole way.
//   0-50    the ring: one blade of the great sword after the other out of the vortices round him, once round the clock (tools/story/h1.json: blades): he turns with them on the spot, parries (12 17 22 30 38 41), goes under one (26), lets one pass his breast (34); the ninth he
//           catches with both hands (44) and it holds him, while the one behind him comes (48, that is 홍련's)
//   50-72   back to back with her, breathing; 72-110 the run beside her, his are the blades from his left (83 102), under the high one (94)
//   110-126 the leap at 라이덴, the lock on her blade; thrown off; 134 under her wide cut; 142 with 홍련 against the one that comes back
//   146-166 she is gone; the water of her blow (157) throws him back
//   166-204 far from her: her last thrust comes out before his breast (183): he turns half aside, his blade along hers, and goes along it into the vortex (203)
//   208-222 out of the one before her, over her hands, the cut from the top (219); down beside her blade, the slide back, upright (246): the last pose is that of scene h2
// Written beside his root and in his own heading (`y`, + = to his right): r right, u up, f ahead; `run` puts it on the stage tick by tick
import fs from 'node:fs';
import {euler, A} from './lib.mjs';
import {q as quat, mul as qmul} from '../../mboss_rig_math.mjs';
const BLADES = Object.fromEntries(JSON.parse(fs.readFileSync(new URL('../../story/h1.json', import.meta.url), 'utf8')).blades.map(([t, v, p]) => [t, [v, p].map(([x, y, z]) => [x - 280.5, y - 201, 447 - z])]));
// 라이덴's blade in the world: the grip and the way of the steel (out of p3_h1: when that clip changes, these numbers have to be read again)
const HER = /*HER*/{117: [[279.58,202.72,441.42],[0.306,0.139,0.942]], 118: [[279.72,202.7,441.52],[0.845,0.087,0.528]], 119: [[279.72,202.685,441.464],[0.87,0.072,0.488]], 120: [[279.72,202.677,441.432],[0.872,0.07,0.484]], 121: [[279.722,202.671,441.42],[0.87,0.073,0.487]], 122: [[279.725,202.666,441.41],[0.868,0.078,0.491]], 123: [[279.729,202.662,441.404],[0.865,0.082,0.495]], 124: [[279.736,202.66,441.4],[0.863,0.086,0.498]], 125: [[279.773,202.666,441.421],[0.876,0.089,0.474]], 126: [[279.96,202.699,441.53],[0.944,0.094,0.315]], 133: [[280.66,202.5,441.62],[0.615,-0.035,0.788]], 134: [[280.26,202.48,441.62],[-0.139,-0.052,0.989]], 135: [[279.848,202.526,441.375],[-0.776,-0.006,0.631]], 140: [[279.58,202.66,441.1],[-0.843,0.105,0.527]], 141: [[279.84,202.62,441.44],[-0.499,0.07,0.864]], 142: [[280.1,202.62,441.6],[-0.104,0.07,0.992]], 143: [[280.113,202.623,441.626],[-0.082,0.075,0.994]], 144: [[280.119,202.633,441.638],[-0.072,0.081,0.994]], 145: [[280.086,202.681,441.592],[-0.11,0.171,0.979]], 146: [[279.934,202.856,441.338],[-0.281,0.529,0.801]], 156: [[281.173,204.495,441.386],[-0.101,0.62,0.778]], 157: [[281.24,203.12,441.48],[-0.035,-0.139,0.99]], 158: [[281.258,202.685,441.514],[-0.03,-0.4,0.916]], 159: [[281.26,202.605,441.52],[-0.031,-0.438,0.898]], 160: [[281.26,202.586,441.52],[-0.031,-0.438,0.898]]}/*END*/;
export default (KIT, {op_h1: LEN}) => {
  const {REST, HIP_Y, SK, add, sub, mulv, norm, cross, dot, fit, shoulders} = KIT, DEG = Math.PI / 180, len = v => Math.hypot(...v);
  // ---- curves as in op_c1: through every key without a stop, monotone between two keys; a key with `stop` rests ----
  const curve = (T, V, S) => { const n = T.length, d = i => (V[i + 1] - V[i]) / (T[i + 1] - T[i]), m = V.map((_, i) => { if (!i || i === n - 1 || S[i]) return 0; const a = d(i - 1), b = d(i), h0 = T[i] - T[i - 1], h1 = T[i + 1] - T[i]; return a * b <= 0 ? 0 : 3 * (h0 + h1) / ((2 * h1 + h0) / a + (h1 + 2 * h0) / b); });
    return t => { if (t <= T[0]) return V[0]; if (t >= T[n - 1]) return V[n - 1]; let i = 0; while (T[i + 1] <= t) i++; const h = T[i + 1] - T[i], u = (t - T[i]) / h, u2 = u * u, u3 = u2 * u; return (2 * u3 - 3 * u2 + 1) * V[i] + (u3 - 2 * u2 + u) * h * m[i] + (3 * u2 - 2 * u3) * V[i + 1] + (u3 - u2) * h * m[i + 1]; }; };
  const log = (a, b) => { const c = Math.max(-1, Math.min(1, dot(a, b))), v = sub(b, mulv(a, c)), l = len(v); return l < 1e-9 ? [0, 0, 0] : mulv(v, Math.acos(c) / l); }, exp = (a, v) => { const l = len(v); return l < 1e-9 ? a : norm(add(mulv(a, Math.cos(l)), mulv(v, Math.sin(l) / l))); }, slerp = (a, b, u) => exp(a, mulv(log(a, b), u));
  const ways = (T, V, S) => { const n = T.length, M = V.map((p, i) => { if (!i || i === n - 1 || S[i]) return [0, 0, 0]; const h0 = T[i] - T[i - 1], h1 = T[i + 1] - T[i], a = mulv(log(p, V[i - 1]), -1 / h0), b = mulv(log(p, V[i + 1]), 1 / h1), A_ = len(a), B = len(b); if (A_ < 1e-9 || B < 1e-9) return [0, 0, 0]; const turn = Math.max(0, (1 + dot(a, b) / A_ / B) / 2), w = add(mulv(a, 1 / A_), mulv(b, 1 / B)); return len(w) < 1e-6 ? [0, 0, 0] : mulv(norm(w), turn * 3 * (h0 + h1) / ((2 * h1 + h0) / A_ + (h1 + 2 * h0) / B)); });
    return t => { if (t <= T[0]) return V[0]; if (t >= T[n - 1]) return V[n - 1]; let i = 0; while (T[i + 1] <= t) i++; const h = T[i + 1] - T[i], u = (t - T[i]) / h, a = V[i], d = V[i + 1], b = exp(a, mulv(M[i], h / 3)), c = exp(d, mulv(M[i + 1], -h / 3)), ab = slerp(a, b, u), bc = slerp(b, c, u), cd = slerp(c, d, u); return slerp(slerp(ab, bc, u), slerp(bc, cd, u), u); }; };
  const keys = {}, key = (t, ch, stop = false) => { for (const [k, v] of Object.entries(ch)) (keys[k] ||= []).push([t, k === 'd' ? norm(v) : v, stop]); };

  // ---- his way: [tick, r, u, f, stop]; his heading: [tick, y] --------------------------------------------------------------------------------------------------------------------------
  const V0 = -13.2, RUN = [78, 109], AT = t => V0 + .385 * (t - 78);
  const WAY = [[0, 0, 0, -14], [10, 0, 0, -14], [12, .06, 0, -14.08], [17, -.06, 0, -13.96], [22, .02, 0, -14.06], [26, 0, 0, -13.98], [30, 0, 0, -13.92], [34, .08, 0, -14.02], [38, .04, 0, -14], [41, 0, 0, -13.98], [43.4, 0, 0, -13.94], [44.6, 0, 0, -14.04], [47.4, 0, 0, -14.16], [49.4, 0, 0, -14.10], [53, 0, 0, -14.0, 1], [71.5, 0, 0, -14.0, 1], [74, -.02, 0, -13.92], [76, -.06, 0, -13.68]];
  for (let t = 78; t <= 109; t++) WAY.push([t, t < 92 ? -.10 : t < 98 ? -.10 - .02 : -.10, 0, AT(t)]);
  WAY.push([110.4, -.06, .10, -.6], [112, 0, .55, .35], [114, .08, .98, 1.42], [115.6, .12, 1.0, 2.22], [117, .13, .55, 2.95], [118, .13, .12, 3.32], [119, .13, 0, 3.42], [121, .13, 0, 3.40, 1], [125, .13, 0, 3.36, 1], [127, .02, 0, 2.95], [130, -.22, 0, 2.30, 1], [132.4, -.35, 0, 2.55], [134, -.40, 0, 2.72], [137, -.32, 0, 2.62], [140, -.22, 0, 2.48], [142, -.20, 0, 2.48], [144.6, -.02, 0, 2.38, 1],
    [147, -.06, 0, 2.62], [151, -.30, 0, 2.50, 1], [154.5, -.45, 0, 2.40, 1], [157, -.75, .02, 2.05], [159, -1.0, .30, 1.0], [161, -1.1, .22, .05], [162.4, -1.15, 0, -.6], [165, -1.2, 0, -1.4], [166, 0, 0, -8.3], [170, 0, 0, -8.5, 1], [180, 0, 0, -8.52, 1], [181.6, .12, 0, -8.52], [183, .60, 0, -8.55], [186, .64, 0, -8.66, 1], [189, .64, 0, -8.62], [191, .65, 0, -8.72, 1], [194.4, .62, 0, -8.64], [197, .46, 0, -8.20], [199.4, .36, .06, -7.72], [201, .33, .30, -7.25], [202.4, .32, .36, -6.75], [204, .30, .36, -6.1],
    [207, 0, .84, 3.0], [208, 0, .90, 3.7], [209, .02, 1.10, 4.32], [211, .06, 1.66, 4.58], [213, .10, 2.03, 4.78], [215, .14, 2.12, 4.92], [217, .20, 1.82, 5.08], [218, .24, 1.42, 5.14], [219, .28, .92, 5.12], [220, .44, .45, 4.75], [221.4, .62, 0, 4.15], [226, .64, 0, 4.02], [228.6, .60, 0, 2.9], [231.6, .42, 0, 1.4], [235, .20, 0, .42], [238, .04, 0, .05], [240.4, 0, 0, 0, 1]);
  const YAW = [[0, -30], [10, -8], [12, 4], [15, 28], [17, 45], [19.6, 66], [22, 92], [24, 116], [26, 142], [28.2, 168], [30, 186], [32, 208], [34, 234], [36, 254], [38, 272], [41, 316], [43.6, 358], [46, 360, 1], [71.5, 360, 1], [74.4, 356], [78, 360, 1], [92, 360], [94, 354], [96.5, 360, 1], [109, 360, 1], [118, 366], [125, 366, 1], [130, 352], [134, 340], [138, 352], [142, 338], [145, 342, 1], [148, 372], [151, 350], [154, 366], [158, 372], [165, 366, 1], [166, 360, 1], [180, 360, 1], [183, 292], [186, 286], [193, 288, 1], [196, 330], [199, 356], [201, 360, 1], [219, 360], [222, 352], [232, 356], [240, 360, 1]];
  const chan = L => curve(L.map(k => k[0]), L.map(k => k[1]), L.map(k => k[2])), yaw = chan(YAW.map(([t, v, s]) => [t, v, s]));
  const way = [1, 2, 3].map(i => curve(WAY.map(k => k[0]), WAY.map(k => k[i]), WAY.map((k, j) => k[4] || (i === 2 && j && j < WAY.length - 1 && !k[2] && (!WAY[j - 1][2] || !WAY[j + 1][2]) ? 1 : 0)))), root = t => way.map(f => f(t));
  const out = (v, y) => { const c = Math.cos(y * DEG), s = Math.sin(y * DEG); return [v[0] * c + v[2] * s, v[1], v[2] * c - v[0] * s]; }, into = (v, y) => out(v, -y), here = (P, t) => into(sub(P, root(t)), yaw(t));

  // ---- the feet: [side, from, to, T, r, f, lift, up, leap]: the step ends at `to` where the foot stands beside him at tick T (in his heading then; `up` over the floor); between two steps it stands on its spot, in `RIDE` it slides along with him. `leap`: he jumps in it, so the foot goes with him and not with the ground ----------
  const FEET = [['R', -1, 0, 6, .20, -.36, 0], ['L', -1, 0, 6, -.18, .26, 0], ['R', 9, 11.6, 12, .22, .30, .06], ['L', 12.4, 15, 17, -.18, -.30, .06], ['R', 15, 17.4, 19, .20, .26, .06], ['L', 18, 20.4, 22, -.22, .24, .06], ['R', 20.6, 23, 24, .20, -.24, .06], ['L', 23.2, 25.4, 26, -.28, .22, .06], ['R', 25.4, 27.8, 28.6, .28, -.22, .06], ['L', 28, 30, 30.6, -.20, -.28, .06], ['R', 30, 32, 33, .20, .28, .06], ['L', 32, 34, 35, -.22, .20, .06], ['R', 34.2, 36.4, 38, .22, -.28, .06], ['L', 36.4, 38.4, 39.4, -.18, .30, .06], ['R', 38.6, 40.6, 41.6, .20, -.30, .06], ['L', 40.6, 42.8, 44.2, -.17, -.39, .06], ['R', 42.6, 44, 45, .20, .32, .05],
    ['L', 51, 54, 56, -.20, -.16, .04], ['R', 53, 56, 56, .20, .16, .04], ['R', 72.4, 76, 76, .10, .32, .12], ['L', 74.4, 76, 76, -.10, -.42, 0, .46],
    ['R', 110, 117.6, 118.6, .20, .30, 0, 0, 1], ['L', 110, 118, 119, -.20, -.22, 0, 0, 1], ['L', 128, 131, 133.6, -.30, .34, .05], ['R', 130.6, 133.4, 134, .34, -.30, .05], ['R', 135.6, 138, 141, .22, .28, .06], ['L', 137.6, 140.6, 142, -.22, -.46, .06], ['L', 144.6, 148, 149, -.18, -.18, .05], ['R', 148, 150.6, 152, .18, .20, .05], ['L', 151.6, 154, 154.5, -.18, -.30, .05],
    ['R', 157, 162, 162.6, .20, .30, 0, 0, 1], ['L', 157, 162, 162.6, -.22, -.52, 0, 0, 1], ['R', 165, 166, 168, .20, .26, 0], ['L', 165, 166, 168, -.20, -.36, 0], ['R', 180.4, 182.6, 184, .20, -.10, .05], ['L', 181.4, 183.8, 186, -.34, .20, .05], ['R', 193, 195.6, 197.6, .10, .30, .10], ['L', 195.4, 198.4, 200, -.10, .10, .12], ['R', 197.6, 200, 201, .10, 0, .1],
    ['R', 204, 221, 221.6, .24, .30, 0, 0, 1], ['L', 204, 221, 221.6, -.22, -.50, 0, 0, 1], ['L', 234, 238, 240, -.16, -.06, .05], ['R', 237.4, 241, 242, .15, .06, .04]];
  const RIDE = [[12, 13], [44, 47.6], [118, 121], [125, 129.6], [142, 144.6], [162, 166], [183, 186], [189, 191], [221, 238]], R0 = 76, R1 = 110, duck = t => Math.max(0, 1 - Math.abs(t - 94) / 4);
  const STRIDE = [[.32, 0], [-.08, 0], [-.48, .02], [-.66, .3], [-.42, .46], [.02, .42], [.4, .34], [.52, .16]];                                                                 // the run: where a foot is beside him, tick by tick (KIT.sprint's)
  const SOON = {83: [.11, 0], 102: [.10, .03], 103: [.12, 0]};                                                                                                                   // in a cut the pelvis goes ahead: the foot behind him leaves the water sooner
  const rode = (a, b) => { let p = [0, 0]; for (const [x, y] of RIDE) { const m = Math.max(a, x), n = Math.min(b, y); if (n > m) { const P = root(m), Q = root(n); p = [p[0] + Q[0] - P[0], p[1] + Q[2] - P[2]]; } } return p; };
  const steps = {R: [], L: []}; for (const [side, a, b, T, r, f, lift, up = 0, leap] of FEET) { const P = add(root(T), out([r, 0, f], yaw(T))), d = rode(b, T); steps[side].push([a, b, [P[0] - d[0], P[2] - d[1]], lift, up, leap]); }
  const foot = (side, t) => {
    if (t >= R0 && t < R1 + 1) { const T = Math.min(t, R1), S = STRIDE[Math.round((side === 'R' ? T + 4 : T) % 8 + 8) % 8], R = root(T), D = S[0] < -.4 && SOON[T] || [0, 0]; return [R[0] + (side === 'R' ? .1 : -.1), S[1] * (1 - .5 * duck(T)) + D[1], R[2] + S[0] + D[0]]; }
    let p = null, last = 0; const on = (a, b) => { const d = rode(a, b); p = [p[0] + d[0], p[1] + d[1]]; };
    for (const [a, b, to, lift, up, leap] of steps[side]) {
      if (t >= b) { p = to; last = b; continue; } if (t <= a) break; const u = (t - a) / (b - a), e = u * u * (3 - 2 * u);
      if (leap) { const A0 = into(sub(foot(side, a), root(a)), yaw(a)), B0 = into(sub([to[0], up, to[1]], root(b)), yaw(b)); return add(root(t), out(A0.map((x, i) => x + (B0[i] - x) * e + (i === 1 ? lift * 4 * u * (1 - u) : 0)), yaw(t))); }
      on(last, a); return [p[0] + (to[0] - p[0]) * e, lift * 4 * u * (1 - u) + up * e, p[1] + (to[1] - p[1]) * e];
    }
    on(last, t); return [p[0], 0, p[1]];
  };
  // the leg that stands behind him is stretched: the pelvis gives way along it (a bent leg behind the body would lay its knee on the floor)
  const straight = (t, hip, y) => {
    const R = root(t);
    for (let i = 0; i < 3; i++) { const P = add(add(R, [0, HIP_Y, 0]), out(hip, y)), v = ['R', 'L'].map(k => sub(add(P, out([k === 'R' ? SK.hipJ : -SK.hipJ, 0, 0], y)), foot(k, t))), h = v.map(a => into(a, y)), n = h[0][2] > h[1][2] ? 0 : 1, q = v[n]; q[1] -= .125 * Math.min(1, Math.max(0, h[n][2] / .738)); const l = len(q), w = Math.min(1, Math.max(0, (h[n][2] - .16) / .2)); if (l >= .738 || w <= 0) break; hip = add(hip, into(mulv(q, w * (.738 - l) / l), y)); }
    return hip;
  };
  const turned = (e, y, prev) => euler(qmul(quat([0, y, 0]), quat(e)), prev || [e[0], y, e[2]]);

  // ---- his blade on another: `line` = [a point of it, its way] on the stage, `at` the place on it, `along` how far from his grip they touch, `gap` between the middles, side: on which side of it he is
  const meet = (t, [O, S], at, d, along, side = 1, gap = .06) => { const y = yaw(t); d = norm(d); const s = into(norm(S), y), n = mulv(norm(cross(s, d)), gap * side), P = add(here(add(O, mulv(norm(S), at)), t), n); return {g: sub(P, mulv(d, along)), d}; };
  const steel = t => { const [v, p] = BLADES[t]; return [v, sub(p, v)]; };
  const hers = t => { const [g, s] = HER[t]; return [[g[0] - 280.5, g[1] - 201, 447 - g[2]], [s[0], s[1], -s[2]]]; };
  const BODY = {hip: [0, -.10, 0], rot: [0, 0, 0], tor: [-8, 6, 0], head: [2, 2, 0], g: [.30, 1.0, .35], d: [-.1, .5, .86], two: 0};
  const held = (t, ch, o = {}) => { const c = {...BODY, ...ch}, R = root(t), y = yaw(t), f = fit({...REST, root: R, hip: o.low || t > R0 && t < R1 ? c.hip : straight(t, c.hip, y), rot: turned(c.rot, y), tor: c.tor, hR: add(R, out(c.g, y)), bd: out(norm(c.d), y), bn: [1, 0, 0], wR: 1, ws: 1, two: c.two}, {two: c.two > .5, reach: .54, left: c.l ? add(R, out(c.l, y)) : null, ...o}); key(t, {...ch, hip: f.hip, tor: f.tor}, o.stop); return f; };
  const ELB = {pL: [-1, -.4, .35], pR: [1, -.45, .1]}, FREE = {pR: [.7, -.5, -.6], pL: [-.6, -.5, -.8]}, KN = {kR: [.28, 0, 1], kL: [-.36, 0, 1]};
  key(0, {...KN, ...FREE, a: [20, 0, 40, 60], l: [-.4, 1.1, .4], lw: 0, two: 0, leg: 0, x: 0, lR: [0, 0, 0, 10], lL: [0, 0, 0, 10]});

  // ==== 0-44 round the clock. Between two contacts the blade swings through before him, the free arm goes against it, the head is a beat ahead of the shoulders
  key(0, {g: [.45, .90, .10], d: [.55, -.30, .30], hip: [0, -.14, 0], rot: [0, 0, 0], tor: [-10, 20, 0], head: [6, -10, 0]});
  key(9, {g: [.42, .96, .24], d: [.40, .20, .70], hip: [0, -.17, 0], rot: [0, 0, 0], tor: [-12, 14, 0], head: [6, -12, 0]});
  held(12, {...meet(12, steel(12), 2.25, [-.52, .80, .30], .62, 1), hip: [.02, -.17, -.02], rot: [0, 0, 0], tor: [-4, 6, 0], head: [2, -4, 0], a: [-20, 0, 40, 50]});
  key(13.6, {g: [-.02, 1.34, .46], d: [-.84, .48, -.10], tor: [-8, -10, 0], head: [4, 16, 0]});
  held(17, {...meet(17, steel(17), 2.30, [.42, -.66, .62], .60, -1), hip: [0, -.24, 0], tor: [-18, -6, 0], head: [14, 8, 0], a: [40, 0, 50, 40]});
  key(18, {g: [.40, 1.40, .62]}); key(19, {g: [.66, 1.10, .44], d: [.86, -.10, -.36], tor: [-12, 16, 0], head: [6, 12, 0], hip: [0, -.18, 0]});
  held(22, {...meet(22, steel(22), 2.25, [-.40, .84, .36], .62, 1), hip: [0, -.12, 0], tor: [-4, 8, 0], head: [0, 0, 0], a: [-34, 0, 46, 40]});
  // 26: under it, deep in both knees, the blade drawn round behind the shoulder
  key(24, {g: [.46, 1.03, .92], d: [-.34, .69, -.65], hip: [0, -.26, 0], tor: [-24, -8, 0], head: [10, 20, 0]});
  key(25, {g: [.65, .80, .79], d: [-.15, .63, -.76]}); key(26, {g: [.76, .62, .44], d: [.40, .52, -.75], hip: [0, -.40, .04], rot: [0, 0, 0], tor: [-44, 6, -6], head: [30, 14, 4], a: [10, 0, 56, 30]});
  key(27.6, {g: [.50, .72, .16], d: [.76, -.42, -.40], hip: [0, -.34, .02], tor: [-34, 24, 0], head: [22, 0, 0]});
  // 30: out of the knees, from below against it
  held(30, {...meet(30, steel(30), 2.30, [.46, .62, .62], .64, -1), hip: [0, -.10, .04], tor: [-6, 14, 0], head: [4, -8, 0], a: [-40, 0, 44, 30]});
  key(31.8, {g: [.36, 1.52, .22], d: [.42, .86, -.24], tor: [2, 16, 0], head: [-2, 0, 0], hip: [.04, -.10, 0]});
  // 34: it goes past his breast: he leans away from it, the sword out behind
  key(34, {g: [.56, 1.24, -.06], d: [.82, .42, -.38], hip: [.08, -.15, -.06], rot: [0, 0, 0], tor: [8, 34, 10], head: [0, -36, -4], a: [-10, 0, 74, 20]});
  key(36, {g: [.42, 1.36, .28], d: [.40, .86, .20], hip: [.02, -.14, 0], tor: [-6, 16, 2], head: [2, -8, 0], a: [20, 0, 50, 40]});
  held(38, {...meet(38, steel(38), 2.35, [-.74, .46, .48], .66, 1), hip: [0, -.18, .02], tor: [-10, -8, 0], head: [6, 12, 0], a: [50, 0, 36, 40]});
  key(39.4, {g: [-.10, 1.12, .46], d: [-.84, -.30, .20], tor: [-14, -18, 0], head: [8, 26, 0]});
  held(41, {...meet(41, steel(41), 2.35, [.46, -.50, .70], .44, -1), hip: [0, -.22, .02], tor: [-16, 0, 0], head: [12, 8, 0], a: [14, 0, 42, 40]});
  key(42.6, {g: [.38, 1.38, .60], d: [.50, .62, .40], two: .35, tor: [-11, 10, 8], head: [4, -2, 0], hip: [.14, -.13, .04]}); key(43.3, {g: [.47, 1.42, .50], two: .8}); key(41.4, {two: 0}); key(42, {a: [44, 0, 22, 54]}); key(43, {a: [74, 0, 0, 50]});
  // 44-50 the ninth, straight at his face: both hands, the blade across it; it presses him back
  const CROSS = [-.72, .56, .34]; for (const [t, u, f, lean] of [[44, -.18, .04, -12], [46, -.26, -.02, -8], [48.4, -.27, .02, -13]]) held(t, {...meet(t, steel(44), 2.42 + (t > 45 ? .08 : 0), CROSS, .58, 1), hip: [0, u, f], tor: [lean, 6, 0], head: [-lean * .6, -6, 0], two: 1, ...ELB, leg: 0});
  // 49-72 the blade before him goes, the one behind him has struck steel that is not his: he straightens, the head goes over the left shoulder to her and comes back. He breathes
  key(50.4, {g: [.06, 1.18, .46], d: [-.52, .78, .34], hip: [0, -.18, 0], tor: [-9, 6, 0], head: [4, -20, 0], two: 1});
  key(53, {g: [.24, 1.06, .40], d: [-.30, .78, .55], hip: [0, -.12, 0], tor: [-3, 10, 0], head: [3, -46, 0], two: 0, ...FREE, a: [24, 0, 24, 60]}); key(55, {head: [2, -50, 0], tor: [-1, 8, 0]}, true); key(57.4, {head: [1, -49, 0], hip: [0, -.055, 0], g: [.30, 1.00, .36], d: [-.16, .62, .76], tor: [1, 6, 0]});
  key(61, {head: [3, -14, 0], hip: [0, -.075, 0], tor: [-3, 6, 0], a: [6, 0, 16, 34], g: [.33, .97, .33], d: [-.04, .46, .88]}); key(64, {head: [2, 0, 0], hip: [0, -.05, 0], tor: [1, 5, 0], g: [.34, .99, .33], d: [0, .44, .90]}); key(68, {head: [4, 0, 0], hip: [0, -.09, 0], tor: [-5, 5, 0], a: [4, 0, 15, 36], g: [.36, .95, .28], d: [.10, .30, .92]});
  key(71.4, {head: [12, 0, 0], hip: [0, -.21, .02], tor: [-20, 8, 0], a: [20, 0, 22, 50], g: [.50, .86, .02], d: [.60, -.24, -.1]}); key(74, {head: [22, 0, 0], hip: [0, -.19, .04], rot: [-14, 0, 0], tor: [-17, 6, 0]});

  // ==== 76-110 the run: thrown forward, the blade out to his right with its point low over the water; into it he cuts at what comes from his left
  const jog = t => { const s = Math.cos(((t + 4) % 8 + .6) / 4 * Math.PI), u = duck(t) ** .6; return {hip: [0, -.14 - .04 * s * s - .20 * u, 0], rot: [-25 - 8 * u, 5 * s, 0], tor: [-13 - 22 * u, 10 * s, 0], head: [32 + 14 * u, -11 * s, 0], a: [-10 + 50 * s, 0, 18, 58], g: [.57, .78 - .03 * s * s - .06 * u, -.10 - .05 * s], d: [.80, -.40 + .1 * u, -.44]}; };
  // a cut: the shoulders draw back, all of him goes into it and out of it again within a few ticks (`into_`: how much of the cut's posture there is); the blade comes round before him, over the water, back to its place
  const cuts = [[83, 2.95, 89], [102, 3.05, 110]].map(([t, at, back]) => { const ch = {...meet(t, steel(t), at, [-.62, .52, .58], .72, 1), hip: [0, -.145, .047], rot: [-20, -8, 0], tor: [-10, -14, 0], head: [22, -14, 0], a: [-30, 0, 34, 40]}, f = held(t, ch), J = jog(t); return {t, back, more: {hip: sub(f.hip, J.hip), rot: sub(ch.rot, J.rot), tor: sub(f.tor, J.tor), head: sub(ch.head, J.head), a: sub(ch.a, J.a)}}; });
  const into_ = curve([-4, -2, -1, 0, 1, 2, 3, 5], [0, -.25, .35, 1, .9, .55, .2, 0], []);
  for (let t = 76; t < 110; t++) { const J = jog(t); for (const c of cuts) { if (Math.abs(t - c.t - .5) < 5) for (const [k, v] of Object.entries(c.more)) J[k] = add(J[k], mulv(v, into_(t - c.t))); if (t > c.t - 4 && t < c.back) { delete J.g; delete J.d; } } key(t, J); }
  for (const {t} of cuts) { key(t - 2.6, {g: [.66, .98, .16], d: [.62, .42, -.66]}); key(t - 1.6, {g: [.66, 1.24, .46], d: [.30, .92, -.05]}); key(t - .8, {g: [.36, 1.24, .86], d: [-.05, .85, .52]}); key(t + 1.4, {g: [-.20, 1.02, .78], d: [-.94, .08, .33]}); }
  // back again: the first time before him over the water (she is in the air there), the second time over his right shoulder (she runs beside him)
  key(86, {g: [.10, .94, .92], d: [-.30, -.12, .95]}); key(87.2, {g: [.64, .86, .66], d: [.62, -.22, .75]}); key(88.2, {g: [.70, .82, .20], d: [.90, -.32, .05]});
  key(104, {g: [-.18, .98, .78], d: [-.86, -.47, 0]}); key(105, {g: [.16, 1.04, .94], d: [-.62, -.25, .74]}); key(106, {g: [.60, 1.16, .70], d: [.14, .80, .58]}); key(107.2, {g: [.82, 1.10, .24], d: [.17, .63, -.76]}); key(108.4, {g: [.62, .96, 0], d: [.74, .10, -.66]});
  key(90.6, KN); key(92.8, {kR: [1, 0, .45]}); key(95, {kR: [1, 0, .45]}); key(97.4, KN);
  key(76, {leg: 0}); key(108.6, {leg: 0}); key(68, {pR: FREE.pR}); key(77, {pR: [.1, -.85, .5]}); key(80.5, {pR: [.15, -.95, .3]}); key(85, {pR: [.2, -.95, .15]}); key(87, {pR: [0, -.78, -.62]}); key(88, {pR: [-.35, -.8, -.4]}); key(89, {pR: [-.35, -.85, .2]}); key(91, {pR: [.1, -.92, .35]}); key(111, {pR: [.15, -.92, .4]});      // the elbow of the arm with the sword hangs all through the run: the hand swings past the shoulder and it does not turn over
  // ==== 110-126 off the right foot, the blade high over the head, and all of it down on hers; the lock
  key(110, {leg: .4, hip: [0, -.15, .05], rot: [-20, 2, 0], tor: [-14, 10, 0], head: [26, -9, 0], g: [.56, .96, -.10], d: [.62, .30, -.66], a: [60, 0, 26, 60], lR: [-44, 0, -6, 12], lL: [90, 0, 6, 88]});
  key(111.4, {leg: 1, hip: [0, 0, 0], rot: [-8, 2, 0], tor: [-2, 14, 0], head: [10, -12, 0], a: [100, 0, 44, 40], g: [.68, 1.36, -.16], d: [.40, .78, -.46], lR: [-40, 0, -6, 20], lL: [96, 0, 6, 104]});
  key(112.6, {g: [.52, 1.70, -.20]}); for (const [t, two] of [[76, .32], [90, .66], [102, .90], [110, .98], [113, .98]]) key(t, {two}); key(114, {rot: [14, 5, 0], tor: [12, 15.5, 1], head: [-10, -14, 0], two: 1, a: [120, 0, 30, 50], g: [.14, 1.76, -.09], d: [.02, .79, -.61], lR: [-40, 0, -7, 84], lL: [50, 0, 7, 96], ...ELB});
  key(116.4, {rot: [0, 0, 0], tor: [-2, 6, 0], head: [6, -6, 0], g: [.12, 1.84, .30], d: [-.04, .96, .22], lR: [4, 0, -8, 70], lL: [20, 0, 8, 80]});
  const ON = [.24, .52, .82]; held(118, {...meet(118, hers(118), 1.55, ON, .66, -1), leg: .5, rot: [-4, 0, 0], hip: [0, -.12, 0], tor: [-10, 2, 0], head: [6, 6, 0], two: 1, lR: [20, 0, -8, 40], lL: [-20, 0, 8, 30], ...ELB});
  key(119, {leg: 0}); for (const [t, u, f, lean] of [[119.4, -.33, .08, -17], [121.5, -.27, .12, -12], [124.6, -.28, .09, -14]]) held(t, {...meet(t, hers(Math.round(t)), 1.55, ON, .66, -1), rot: [0, 0, 0], hip: [0, u, f], tor: [lean, 2, 0], head: [-lean * .5, 10, 0], two: 1, ...ELB}, {low: 1});
  // thrown off; the sweep comes: down under it, flat over the water, the left hand in it
  key(126.6, {g: [.12, 1.50, .38], d: [.10, .92, .38], hip: [0, -.14, -.06], rot: [0, 0, 0], tor: [6, 4, 0], head: [-4, 6, 0], two: .6, ...FREE, a: [70, 0, 34, 40]});
  key(129.6, {g: [.64, 1.18, .28], d: [.52, .74, -.40], hip: [0, -.24, 0], tor: [-14, 6, 0], head: [12, 4, 0], two: 0, a: [40, 0, 40, 40], lw: 0});
  key(131, {g: [.70, .94, .10]}); key(132.4, {g: [.60, .72, -.04], d: [.78, .10, -.60], hip: [0, -.40, .02], tor: [-46, 14, -8], head: [38, -6, 4], a: [30, 0, 30, 30], lw: .3, l: [-.46, .24, .40]});
  key(134.2, {g: [.62, .56, -.08], d: [.80, .02, -.60], hip: [0, -.47, .02], tor: [-60, 18, -10], head: [48, -14, 6], lw: .9, l: [-.46, .12, .42]});
  key(137, {g: [.56, .70, .02], d: [.70, .20, -.60], hip: [0, -.32, .02], tor: [-36, 14, -4], head: [28, -10, 2], lw: .2, a: [10, 0, 36, 40]});
  key(139.6, {g: [.40, 1.06, .46], d: [.10, .84, .30], hip: [0, -.20, .02], tor: [-14, 0, 0], head: [10, -4, 0], lw: 0, two: .3});
  const TOP = [.05, .92, .38]; for (const [t, u, lean] of [[142, -.18, -12], [143.2, -.24, -10], [145, -.25, -16]]) held(t, {...meet(t, hers(Math.round(t)), 2.6, TOP, .60, 1), hip: [0, u, 0], tor: [lean, 0, 0], head: [-lean * .6, 0, 0], two: 1, ...ELB});
  // ==== 146-166 the weight is gone from his blade: a step after it; he looks for her, left, right, up. The water throws him back
  key(147.4, {g: [.08, 1.16, .52], d: [-.14, .40, .90], hip: [0, -.20, .10], tor: [-22, 0, 0], head: [16, 2, 0], two: 1});
  key(149.6, {g: [.26, 1.04, .40], d: [-.10, .60, .76], hip: [0, -.14, 0], tor: [-6, 6, 0], head: [0, -44, 0], two: 0, ...FREE, a: [20, 0, 26, 50]}); key(152, {head: [-6, 30, 0], tor: [-2, 0, 0]}); key(153.6, {head: [-34, 26, 0], tor: [6, 4, 0], g: [.32, 1.12, .34], d: [0, .80, .56]});
  key(156, {head: [-10, 14, 0], hip: [0, -.28, -.04], tor: [-10, -6, 0], g: [.20, 1.26, .42], d: [-.50, .80, .20], leg: 0, a: [70, 0, 30, 60]}); key(157.6, {leg: .4, tor: [6, -4, 0], hip: [0, -.10, 0]});
  key(159, {leg: 1, rot: [16, 0, 0], tor: [-6, 0, 0], head: [2, 6, 0], g: [.40, 1.34, .30], d: [.30, .90, .20], a: [96, 0, 46, 30], lR: [60, 0, -8, 40], lL: [36, 0, 8, 60]}); key(161, {g: [.68, 1.10, .18]}); key(161.6, {leg: 1, rot: [6, 0, 0]}); key(162.6, {leg: 0, rot: [0, 0, 0], hip: [0, -.30, 0], tor: [-34, 0, 0], head: [28, 4, 0], g: [.56, .84, -.06], d: [.70, .30, -.60], a: [30, 0, 40, 40]});
  key(165, {hip: [0, -.30, 0], tor: [-36, -4, 0], head: [32, 4, 0], g: [.56, .82, -.10], d: [.66, .30, -.66]}, true);
  // ==== 166-204 low and ready, the blade before him; the vortex opens before his breast: he turns beside it, his blade against the back of hers, the left palm behind it
  key(166, {hip: [0, -.22, 0], tor: [-14, 10, 0], head: [10, -8, 0], g: [.34, .98, .36], d: [-.10, .50, .86], a: [30, 0, 30, 60]}, true); key(174, {hip: [0, -.20, 0], tor: [-12, 9, 0], head: [8, -7, 0], g: [.34, 1.0, .35], d: [-.10, .54, .84]}, true); key(180, {hip: [0, -.23, .02], tor: [-15, 9, 0], head: [10, -7, 0], g: [.32, 1.02, .37], d: [-.12, .58, .80]}); key(181.6, {hip: [0, -.18, -.04], tor: [-2, 0, 0], head: [0, 0, 0]});
  const SIDE = [.24, .95, .20], push = (t, at, ch) => { const m = meet(t, steel(183), at, SIDE, .42, 1, .11); held(t, {...m, hip: [0, -.18, -.05], rot: [0, 0, 0], tor: [4, 4, 0], head: [0, 24, 0], lw: 1, l: add(m.g, add(mulv(m.d, .30), [0, -.02, -.07])), pR: [.8, -.5, .1], pL: [-.8, -.5, .2], ...ch}); key(t, {l: add(m.g, add(mulv(m.d, .30), [-.03, .01, -.06]))}); };
  for (const [t, two] of [[180, .46], [182.6, 0], [194.6, 0], [197, .82]]) key(t, {two}); push(183, 1.66, {tor: [8, 8, 0], head: [2, 14, 0], hip: [0, -.14, -.08]}); push(186, 1.76, {hip: [0, -.22, -.04], tor: [2, 4, 0], head: [0, 22, 0]}); push(189.4, 1.70, {hip: [0, -.20, -.04]}); push(191, 1.80, {hip: [0, -.26, -.04], tor: [5, 5, 0], head: [2, 28, 0]}); push(194.4, 1.62, {hip: [0, -.21, -.02], tor: [-4, 6, 0], head: [0, 32, 0]});
  key(196.4, {lw: .3, g: [.46, .90, .66], d: [.20, .80, .52], hip: [0, -.20, .04], rot: [-10, 0, 0], tor: [-16, 8, 0], head: [16, 10, 0], a: [-20, 0, 30, 60], leg: 0, pL: FREE.pL});
  key(196, {pR: [.6, .42, .68]}); key(197, {pR: [.1, .84, .53]}); key(198, {pR: [.5, .42, .77]}); key(199.6, {pR: [.82, -.1, .55]}); key(203, {pR: [.86, -.5, -.1]});      // the elbow goes over, not through: the hand swings past the shoulder
  key(197.4, {g: [.72, .94, .42]}); key(198.4, {lw: 0, g: [.74, .90, .12], d: [.56, .30, -.50], hip: [0, -.24, .06], rot: [-20, 0, 0], tor: [-20, 10, 0], head: [28, -6, 0], a: [60, 0, 24, 50]}); key(199.6, {leg: .3, lR: [-30, 0, -5, 10], lL: [70, 0, 5, 80]});
  key(201, {leg: 1, hip: [0, 0, 0], rot: [-44, 0, 0], tor: [-14, 6, 0], head: [40, -4, 0], a: [150, 0, 20, 14], g: [.40, .90, -.06], d: [.10, -.02, -.95], lR: [-32, 0, -5, 16], lL: [30, 0, 5, 60]});
  key(203, {rot: [-78, 0, 0], tor: [-6, 0, 0], head: [42, 0, 0], a: [172, 0, 12, 8], g: [.28, .84, -.06], d: [-.02, -.06, -1], lR: [-10, 0, -5, 12], lL: [0, 0, 5, 24]});
  // ==== 207-222 out of the one before her as he went in, over her blade and her hands: the knees come up, the sword goes over the head; for a moment he hangs there; then all of him in one cut
  key(207, {rot: [-78, 0, 0], g: [.40, .84, -.10], d: [.30, .06, -.95], a: [172, 0, 12, 8], lR: [-14, 0, -5, 4], lL: [-11, 0, 5, 12]}); key(209, {rot: [-52, 0, 0], tor: [-4, 6, 0], head: [30, 0, 0], a: [120, 0, 30, 30], g: [.54, 1.04, .10], d: [.60, .20, -.72], lR: [-23, 0, -5, 7], lL: [-17, 0, 5, 18]});
  key(211.4, {rot: [-14, 0, 0], tor: [2, 12, 0], head: [18, -10, 0], a: [100, 0, 50, 30], g: [.46, 1.56, .10], d: [.30, .88, -.36], lR: [-38, 0, -6, 12], lL: [-31, 0, 5, 26]});
  key(214, {rot: [8.5, 1.4, 0], tor: [13.8, 16, 1.4], head: [8, -14, 0], two: 1, ...ELB, g: [.13, 1.60, -.13], d: [.08, .70, -.71], lR: [-68, 0, -8, 16], lL: [-60, 0, 6, 32]}); key(216.4, {rot: [10.3, 1.3, 0], tor: [15.2, 16.2, 1.9], head: [6, -14, 0], g: [.13, 1.53, -.16], d: [.07, .63, -.77], lR: [-72, 0, -8, 16], lL: [-64, 0, 6, 30]});
  key(218, {rot: [-4, 0, 0], tor: [-6, 4, 0], head: [16, -4, 0], g: [.12, 1.72, .42], d: [0, .90, .44], lR: [-52, 0, -8, 24], lL: [-62, 0, 6, 20], two: 1}); key(219, {rot: [-14, 0, 0], tor: [-20, 0, 0], head: [22, 0, 0], g: [.06, 1.28, .60], d: [-.08, .10, .98], leg: 1, lR: [-10, 0, -8, 40], lL: [-58, 0, 6, 16]});
  key(220, {leg: .7, lR: [38, 0, -8, 70], lL: [-54, 0, 6, 16], g: [-.04, .88, .52], d: [-.24, -.60, .74], tor: [-34, -6, 0], head: [30, 6, 0], two: 1}); key(221.4, {leg: 0, rot: [0, 0, 0], hip: [0, -.33, .03], tor: [-42, -10, 0], head: [38, 8, 0], g: [-.14, .72, .44], d: [-.52, -.42, .60], two: .5, ...FREE, a: [0, 0, 40, 40]});
  // ==== 222-250 he stays down in the cut until she gives way; then he slides back from her, low; stops; and comes up, the blade sinks at his right side
  key(225.4, {g: [-.16, .70, .42], d: [-.56, -.42, .56], hip: [0, -.38, .02], tor: [-43, -10, 0], head: [36, 8, 0]});
  key(228, {two: 0, g: [.10, .74, .46], d: [.10, -.20, .90], hip: [0, -.36, .02], tor: [-40, 0, 0], head: [36, 2, 0], a: [30, 0, 44, 40]}); key(231.4, {g: [.50, .78, .14], d: [.80, -.10, .20], hip: [0, -.32, .02], tor: [-32, 6, 0], head: [30, -4, 0], a: [16, 0, 36, 40]});
  key(235.6, {g: [.53, .81, .01], d: [.78, -.44, .44], hip: [0, -.24, .02], tor: [-22, 8, 0], head: [22, -6, 0], a: [4, 0, 22, 36]}); key(238.4, {d: [.56, -.49, .67]}); key(241, {g: [.47, .81, .04], d: [.30, -.52, .80], hip: [0, -.06, 0], tor: [-7, 5, 0], head: [9, -4, 0], a: [2, 0, 12, 22]}); key(247, {g: [.45, .81, .03], d: [.10, -.525, .845], hip: [0, -.015, 0], tor: [-3, 4, 0], head: [5, -3, 0], a: [2, 0, 9, 14]}, true);

  // [from, to, way]: between the contacts the broad face of the blade turns to the lens (seen on its edge it is a thread), in his own heading
  const FACE = [[50, 71, [-1, .1, 0]], [86.5, 99, [.17, -.51, .84]], [166, 180, [-1, .1, 0]], [230, 250, [-1, .1, .2]]];
  // ---- onto the stage --------------------------------------------------------------------------------------------------------------------------------------------------------------
  const run = tr => {                                           // (of two keys of one tick the later one counts)
    const C = Object.fromEntries(Object.entries(keys).map(([k, rows]) => { rows.sort((a, b) => a[0] - b[0]); rows = rows.filter((r, i) => i + 1 === rows.length || rows[i + 1][0] !== r[0]); const T = rows.map(r => r[0]), V = rows.map(r => r[1]), S = rows.map(r => r[2]); if (k === 'd') return [k, ways(T, V, S)]; if (typeof V[0] === 'number') return [k, curve(T, V, S)]; const f = V[0].map((_, i) => curve(T, V.map(v => v[i]), S)); return [k, t => f.map(g => g(t))]; }));
    let n = [1, 0, 0], prev = null;
    for (let t = 0; t <= LEN; t++) {
      const v = Object.fromEntries(Object.entries(C).map(([k, f]) => [k, f(t)])), R = root(t), y = yaw(t), on = v.leg < .02 && !(t >= 71 && t <= R1);
      if (on) v.hip = straight(t, v.hip, y);
      const m = sub(out(C.d(t + .5), yaw(t + .5)), out(C.d(t - .5), yaw(t - .5))), d = norm(out(v.d, y)), a = cross(d, m), w = Math.min(1, len(m) / .25);
      { let k = norm(sub(n, mulv(d, dot(n, d)))); if (w > .15 && len(a) > 1e-6) { let q = norm(a); if (dot(q, k) < 0) q = mulv(q, -1); k = norm(add(mulv(k, 1 - .7 * w), mulv(q, .7 * w))); } n = k; }
      for (const [p, q_, face] of FACE) if (t > p && t < q_) { const F = out(face, y), q = norm(sub(F, mulv(d, dot(F, d)))); n = norm(add(mulv(n, .55), mulv(q, dot(q, n) < 0 ? -.45 : .45))); }
      const rot = turned([v.rot[0] + v.x, v.rot[1], v.rot[2]], y, prev); prev = rot;
      const c = {root: R, hip: v.hip, rot, tor: v.tor, head: v.head, fR: foot('R', t), fL: foot('L', t), lfR: v.leg, lfL: v.leg, lR: v.lR, lL: v.lL, kR: v.kR, kL: v.kL, aL: v.a, hR: add(R, out(v.g, y)), hL: add(R, out(v.l, y)), wR: 1, ws: 1, wL: v.lw, bd: d, bn: n, two: v.two, pR: v.pR, pL: v.pL};
      // the grip stays within the arm's reach
      { const S = shoulders({...REST, ...c}).R, k = sub(c.hR, S), l = len(k); if (l > .588) c.hR = add(S, mulv(k, .588 / l)); }
      tr.at(t, c, 'l');
    }
  };
  return {op_h1: {far: true, slow: null, build: run, cuts: [166, 207], slides: RIDE}};
};
