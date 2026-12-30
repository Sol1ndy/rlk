// The player in scene j (tools/story/scene_j.py): op_j, 0 .. 240, and op_j2, the 50 ticks behind it. The stage lies at his last place, z 449.5, and he looks north: f = 449.5 - z, r = x - 280.5.
//   0-72    the corner: what comes out of the vortices round him (tools/story/j.json: arms). 14 he parries the one from the left, 30 he goes under the one from the right, 43 the one from above, with both hands, past his side into the water; 54 the great palm throws
//           him back, 63 the other one drives him on; down on the right knee, the point in the water
//   72-131  he breathes; looks up at the five hands; the wave: he gets up and is too late, the sword only half up
//   131-216 she stands between him and it. He is still half in his knee, the arm before his eyes, and sees it
//   216-290 he rises behind her, the sword comes before him, he takes the stance of play (op_j2 ends in it)
// Written beside his root and in his own heading (`y`, + = to his right): r right, u up, f ahead; `run` puts it on the stage tick by tick. The helpers are those of op_h1
import {euler} from './lib.mjs';
import {q as quat, mul as qmul} from '../../mboss_rig_math.mjs';
// the steel out of the vortices on the stage at the blows, [the grip end, the point], and the middle of the palms (out of raiden_rift3.mjs for the places in j.json: when those change, these numbers have to be read again)
const STEEL = {14: [[-0.397,1.647,7.409],[1.827,3.347,7.43]], 30: [[0.061,1.323,3.674],[-2.73,1.51,3.799]], 43: [[-0.722,2.435,4.71],[-0.668,0.475,2.711]], 54: [0.296,1.555,3.201], 63: [-0.589,1.199,2.077]};
export default (KIT, {op_j: LEN, op_j2: LEN2}) => {
  const {REST, PLAY_READY, HIP_Y, SK, add, sub, mulv, norm, cross, dot, fit, shoulders} = KIT, DEG = Math.PI / 180, len = v => Math.hypot(...v);
  // ---- curves: through every key without a stop, monotone between two keys; a key with `stop` rests ----
  const curve = (T, V, S) => { const n = T.length, d = i => (V[i + 1] - V[i]) / (T[i + 1] - T[i]), m = V.map((_, i) => { if (!i || i === n - 1 || S[i]) return 0; const a = d(i - 1), b = d(i), h0 = T[i] - T[i - 1], h1 = T[i + 1] - T[i]; return a * b <= 0 ? 0 : 3 * (h0 + h1) / ((2 * h1 + h0) / a + (h1 + 2 * h0) / b); });
    return t => { if (t <= T[0]) return V[0]; if (t >= T[n - 1]) return V[n - 1]; let i = 0; while (T[i + 1] <= t) i++; const h = T[i + 1] - T[i], u = (t - T[i]) / h, u2 = u * u, u3 = u2 * u; return (2 * u3 - 3 * u2 + 1) * V[i] + (u3 - 2 * u2 + u) * h * m[i] + (3 * u2 - 2 * u3) * V[i + 1] + (u3 - u2) * h * m[i + 1]; }; };
  const log = (a, b) => { const c = Math.max(-1, Math.min(1, dot(a, b))), v = sub(b, mulv(a, c)), l = len(v); return l < 1e-9 ? [0, 0, 0] : mulv(v, Math.acos(c) / l); }, exp = (a, v) => { const l = len(v); return l < 1e-9 ? a : norm(add(mulv(a, Math.cos(l)), mulv(v, Math.sin(l) / l))); }, slerp = (a, b, u) => exp(a, mulv(log(a, b), u));
  const ways = (T, V, S) => { const n = T.length, M = V.map((p, i) => { if (!i || i === n - 1 || S[i]) return [0, 0, 0]; const h0 = T[i] - T[i - 1], h1 = T[i + 1] - T[i], a = mulv(log(p, V[i - 1]), -1 / h0), b = mulv(log(p, V[i + 1]), 1 / h1), A_ = len(a), B = len(b); if (A_ < 1e-9 || B < 1e-9) return [0, 0, 0]; const turn = Math.max(0, (1 + dot(a, b) / A_ / B) / 2), w = add(mulv(a, 1 / A_), mulv(b, 1 / B)); return len(w) < 1e-6 ? [0, 0, 0] : mulv(norm(w), turn * 3 * (h0 + h1) / ((2 * h1 + h0) / A_ + (h1 + 2 * h0) / B)); });
    return t => { if (t <= T[0]) return V[0]; if (t >= T[n - 1]) return V[n - 1]; let i = 0; while (T[i + 1] <= t) i++; const h = T[i + 1] - T[i], u = (t - T[i]) / h, a = V[i], d = V[i + 1], b = exp(a, mulv(M[i], h / 3)), c = exp(d, mulv(M[i + 1], -h / 3)), ab = slerp(a, b, u), bc = slerp(b, c, u), cd = slerp(c, d, u); return slerp(slerp(ab, bc, u), slerp(bc, cd, u), u); }; };
  const keys = {}, key = (t, ch, stop = false) => { for (const [k, v] of Object.entries(ch)) (keys[k] ||= []).push([t, k === 'd' ? norm(v) : v, stop]); };

  // ---- his way: [tick, r, u, f, stop]; his heading: [tick, y] --------------------------------------------------------------------------------------------------------------------------
  const WAY = [[0, 0, 0, 6.52], [8, 0, 0, 6.52], [14, 0, 0, 6.46], [17, .02, 0, 6.28], [19, .02, 0, 6.24, 1], [20, .02, 0, 3.24, 1], [22, .04, 0, 3.22, 1], [27, .08, 0, 3.18], [30, .16, 0, 3.10], [34, .16, 0, 2.98], [39, .06, 0, 3.02], [43, .05, 0, 2.98], [46.4, .06, 0, 2.80, 1], [51, .02, 0, 2.80], [54, 0, 0, 2.74], [55, 0, .05, 2.50], [56.6, 0, .20, 2.14], [58.4, 0, .16, 1.88], [60, 0, 0, 1.74], [62.4, .02, 0, 1.66], [63.4, .04, 0, 1.60], [64.6, .08, .05, 1.14], [66.4, .10, .06, .56], [68, .07, 0, .26], [71, .01, 0, .03], [73, 0, 0, 0, 1]];
  const YAW = [[0, -8], [10, -16], [14, -8], [18, 6], [24, 30], [30, 12], [35, -8], [43, -6], [48, 0], [52, 14], [54, 10], [58, -6], [62, -26], [64, -14], [68, -4], [73, 0, 1]];
  const chan = L => curve(L.map(k => k[0]), L.map(k => k[1]), L.map(k => k[2])), yaw = chan(YAW), way = [1, 2, 3].map(i => curve(WAY.map(k => k[0]), WAY.map(k => k[i]), WAY.map((k, j) => k[4] || (i === 2 && j && j < WAY.length - 1 && !k[2] ? 1 : 0)))), root = t => way.map(f => f(t));
  const out = (v, y) => { const c = Math.cos(y * DEG), s = Math.sin(y * DEG); return [v[0] * c + v[2] * s, v[1], v[2] * c - v[0] * s]; }, into = (v, y) => out(v, -y), here = (P, t) => into(sub(P, root(t)), yaw(t));

  // ---- the feet: [side, from, to, T, r, f, lift, up, leap] as in op_h1: the step ends at `to` where the foot stands beside him at tick T (in his heading then; `up` over the floor); in RIDE it slides along with him
  const KNEE = [.14, -.43, .10];
  const FEET = [['R', -1, 0, 4, .20, -.28, 0], ['L', -1, 0, 4, -.18, .26, 0], ['L', 9.6, 12.6, 14, -.20, .30, .06], ['R', 14.6, 17, 19, .22, -.36, .05], ['R', 19, 20, 22, .22, -.36, 0], ['L', 19, 20, 22, -.20, .28, 0], ['R', 24, 27.6, 30, .28, -.20, .05], ['L', 25, 28.6, 31, -.30, .26, .06], ['R', 34, 37, 40, .20, -.24, .06], ['L', 36.4, 40, 43, -.20, .30, .06], ['R', 41, 43, 45, .22, -.32, .05], ['L', 48, 51.4, 53, -.18, .18, .05],
    ['R', 54, 60.2, 60.6, .20, -.42, 0, 0, 1], ['L', 54, 60.6, 61, -.22, .20, 0, 0, 1], ['L', 63.4, 68, 69, -.18, .30, 0, 0, 1], ['R', 63.4, 68.4, 71, KNEE[0], KNEE[1], 0, KNEE[2], 1],
    ['L', 111.5, 116, 117, -.17, .33, .05], ['R', 225, 231.6, 240, .16, -.17, .07], ['L', 236, 242.5, 244, -.14, .17, .05]];
  const RIDE = [[14, 17], [43, 46.4], [60.2, 63.4], [68, 73]];
  const rode = (a, b) => { let p = [0, 0]; for (const [x, y] of RIDE) { const m = Math.max(a, x), n = Math.min(b, y); if (n > m) { const P = root(m), Q = root(n); p = [p[0] + Q[0] - P[0], p[1] + Q[2] - P[2]]; } } return p; };
  const steps = {R: [], L: []}; for (const [side, a, b, T, r, f, lift, up = 0, leap] of FEET) { const P = add(root(T), out([r, 0, f], yaw(T))), d = rode(b, T); steps[side].push([a, b, [P[0] - d[0], P[2] - d[1]], lift, up, leap]); }
  const foot = (side, t) => {
    let p = null, last = 0, h = 0; const on = (a, b) => { const d = rode(a, b); p = [p[0] + d[0], p[1] + d[1]]; };
    for (const [a, b, to, lift, up, leap] of steps[side]) {
      if (t >= b) { p = to; last = b; h = up; continue; } if (t <= a) break; const u = (t - a) / (b - a), e = u * u * (3 - 2 * u);
      if (leap) { const A0 = into(sub(foot(side, a), root(a)), yaw(a)), B0 = into(sub([to[0], up, to[1]], root(b)), yaw(b)); return add(root(t), out(A0.map((x, i) => x + (B0[i] - x) * e + (i === 1 ? lift * 4 * u * (1 - u) : 0)), yaw(t))); }
      on(last, a); return [p[0] + (to[0] - p[0]) * e, lift * 4 * u * (1 - u) + h + (up - h) * e, p[1] + (to[1] - p[1]) * e];
    }
    on(last, t); return [p[0], h, p[1]];
  };
  // the leg that stands behind him is stretched: the pelvis gives way along it
  const straight = (t, hip, y) => {
    const R = root(t);
    for (let i = 0; i < 3; i++) { const P = add(add(R, [0, HIP_Y, 0]), out(hip, y)), v = ['R', 'L'].map(k => sub(add(P, out([k === 'R' ? SK.hipJ : -SK.hipJ, 0, 0], y)), foot(k, t))), h = v.map(a => into(a, y)), n = h[0][2] > h[1][2] ? 0 : 1, q = v[n]; q[1] -= .125 * Math.min(1, Math.max(0, h[n][2] / .738)); const l = len(q), w = Math.min(1, Math.max(0, (h[n][2] - .16) / .2)); if (l >= .738 || w <= 0) break; hip = add(hip, into(mulv(q, w * (.738 - l) / l), y)); }
    return hip;
  };
  const turned = (e, y, prev) => euler(qmul(quat([0, y, 0]), quat(e)), prev || [e[0], y, e[2]]);

  // ---- his blade on the steel [a point of it, the end of it]: `at` the place on it, `along` how far from his grip they touch, `gap` between the middles, side: on which side of it he is
  const meet = (t, [O, S], at, d, along, side = 1, gap = .06) => { const y = yaw(t); d = norm(d); const s = into(norm(S), y), n = mulv(norm(cross(s, d)), gap * side), P = add(here(add(O, mulv(norm(S), at)), t), n); return {g: sub(P, mulv(d, along)), d}; };
  const steel = t => { const [v, p] = STEEL[t]; return [v, sub(p, v)]; };
  const BODY = {hip: [0, -.10, 0], rot: [0, 0, 0], tor: [-8, 6, 0], head: [2, 2, 0], g: [.30, 1.0, .35], d: [-.1, .5, .86], two: 0};
  const held = (t, ch, o = {}) => { const c = {...BODY, ...ch}, R = root(t), y = yaw(t), f = fit({...REST, root: R, hip: o.low ? c.hip : straight(t, c.hip, y), rot: turned(c.rot, y), tor: c.tor, hR: add(R, out(c.g, y)), bd: out(norm(c.d), y), bn: [1, 0, 0], wR: 1, ws: 1, two: c.two}, {two: c.two > .5, reach: .54, left: c.l ? add(R, out(c.l, y)) : null, ...o}); key(t, {...ch, hip: f.hip, tor: f.tor}, o.stop); return f; };
  const ELB = {pL: [-1, -.4, .35], pR: [1, -.45, .1]}, FREE = {pR: [.7, -.5, -.6], pL: [-.6, -.5, -.8]}, KN = {kR: [.28, 0, 1], kL: [-.36, 0, 1]};
  key(0, {...KN, ...FREE, a: [20, 0, 36, 60], l: [-.4, 1.1, .4], lw: 0, two: 0, leg: 0, x: 0, lR: [0, 0, 0, 10], lL: [0, 0, 0, 10]});

  // ==== 0-20 low and ready; the head goes to the left, where the air opens; the first one from low at his left up across: his blade against it before his breast, and it pushes him
  key(0, {g: [.36, .92, .30], d: [.02, .46, .88], hip: [0, -.17, 0], rot: [0, 0, 0], tor: [-13, 8, 0], head: [6, -6, 0]});
  key(6, {g: [.37, .93, .27], d: [.06, .44, .88], hip: [0, -.19, 0], tor: [-14, 10, 0], head: [6, -34, 0]});
  key(10.4, {g: [.50, 1.02, .02], d: [.56, .26, .30], hip: [0, -.24, -.03], tor: [-12, 24, 0], head: [4, -40, 0], a: [40, 0, 30, 60]});
  key(12.4, {g: [.52, 1.22, .36], d: [.34, .66, .60]});
  held(14, {...meet(14, steel(14), .56, [-.52, .72, .46], .74, 1), hip: [0, -.14, .02], tor: [-6, 2, 0], head: [-2, -6, 0], a: [-20, 0, 44, 46]});
  key(16.4, {g: [.34, 1.50, .28], d: [-.30, .92, -.10], hip: [0, -.17, -.06], tor: [4, 6, 0], head: [-6, 4, 0], a: [40, 0, 50, 40]});
  // ==== 20-33 the head is round to his right before the shoulders are; under it, deep in both knees, the blade drawn in behind the shoulder
  key(21, {g: [.46, 1.10, .26], d: [.20, .84, .30], hip: [0, -.18, 0], tor: [-9, 10, 0], head: [2, 38, 0], a: [16, 0, 34, 54]});
  key(26, {g: [.54, .98, .06], d: [.52, .60, -.44], hip: [0, -.24, .02], tor: [-22, 12, 0], head: [10, 30, 0]});
  key(28.6, {g: [.60, .62, -.02], d: [.72, .14, -.64], hip: [0, -.50, .05], tor: [-66, 14, -8], head: [48, -4, 6], a: [24, 0, 50, 40]}); key(31, {g: [.60, .62, .04], d: [.78, .06, -.60], hip: [0, -.51, .06], tor: [-67, 12, -8], head: [44, -8, 6]});
  // ==== 34-50 out of the knees; the third one from above: both hands, across his left side, and with it down into the water
  key(35, {g: [.46, .98, .30], d: [.52, .62, -.10], hip: [0, -.26, .02], tor: [-24, 10, 0], head: [2, -6, 0], a: [40, 0, 24, 60]}); key(37.5, {two: 0}); key(39.6, {two: 1, ...ELB, g: [.10, 1.24, .37], d: [.24, .94, .02], hip: [0, -.16, -.02], tor: [2, 10, 0], head: [-16, -16, 0]});
  const OVER = [-.78, .42, .30]; for (const [t, at, u, lean, turn] of [[43, 1.02, -.16, -4, -8], [44.4, 1.10, -.26, -12, -12], [46.4, 1.20, -.30, -16, -14]]) held(t, {...meet(t, steel(43), at, OVER, .80, 1), hip: [.04, u, .02], tor: [lean, turn, 0], head: [-lean * .4 - 4, -8, 0], two: 1, ...ELB}, {low: 1});
  // ==== 48-54 it goes back; the next opens at his right: he has just the time to bring the flat of the blade before it, the left hand behind it
  key(49, {g: [.06, 1.16, .44], d: [-.40, .82, .30], hip: [0, -.20, 0], tor: [-9, 2, 0], head: [4, 18, 0], two: .8}); key(51.6, {g: [.22, 1.10, .40], d: [.04, .97, .06], hip: [0, -.22, -.02], tor: [-10, 12, 0], head: [4, 26, 0], two: .3, lw: .5, l: [.10, 1.36, .40]});
  key(54, {g: [.28, 1.04, .42], d: [.10, .98, .02], hip: [0, -.24, -.04], rot: [2, 0, 0], tor: [-12, 16, 0], head: [8, 10, 0], two: 0, lw: 1, l: [.20, 1.32, .40], leg: 0, a: [70, 0, 20, 60]});
  // ==== 54-60 thrown: the hips go first, the head, the arms and the legs trail; the feet find the water, he slides
  key(55.4, {leg: .5, rot: [12, 0, 0], hip: [0, -.18, -.06], tor: [-30, 6, 0], head: [16, 0, 0], g: [.34, 1.04, .52], d: [.22, .80, .50], lw: .3, lR: [52, 0, -8, 40], lL: [44, 0, 8, 34], ...FREE});
  key(57.4, {leg: 1, rot: [20, 0, 4], hip: [0, -.06, 0], tor: [-28, 4, 0], head: [18, -4, 0], g: [.56, 1.06, .40], d: [.60, .46, .50], lw: 0, a: [84, 0, 50, 30], lR: [64, 0, -8, 46], lL: [40, 0, 8, 60]});
  key(60, {leg: .3, rot: [6, 0, 0], hip: [0, -.23, 0], tor: [-30, 6, 0], head: [22, -14, 0], g: [.60, .82, .02], d: [.70, .14, -.60], a: [40, 0, 50, 40]}); key(60.8, {leg: 0, rot: [0, 0, 0]});
  // ==== 61-73 the other palm from his left: the forearm before it, too late for the blade; it drives him on, the right knee goes down, the point into the water
  key(62.2, {g: [.56, .84, .10], d: [.66, .20, -.40], hip: [0, -.22, .02], tor: [-26, -6, 0], head: [14, -26, 0], lw: .4, l: [-.34, 1.12, .34]});
  key(63.4, {g: [.52, .88, .16], d: [.66, .30, -.20], hip: [.02, -.195, -.02], tor: [-18, -12, 0], head: [10, -30, 0], lw: 1, l: [-.40, 1.14, .30], leg: 0, pL: [-.7, -.6, .2]});
  key(65, {leg: .6, rot: [8, 0, 10], hip: [.02, -.28, 0], tor: [-22, 0, 8], head: [16, -14, 0], g: [.62, 1.00, .30], d: [.64, .40, .40], lw: .2, l: [-.30, 1.10, .30], a: [70, 0, 46, 40], lR: [30, 0, -10, 70], lL: [54, 0, 10, 50]});
  key(67.4, {g: [.56, 1.00, .40], d: [.40, .10, .80], leg: .2, rot: [0, 0, 6], hip: [.02, -.22, .02], tor: [-30, 4, 4], head: [20, -4, 0], lw: 0, a: [50, 0, 34, 50], pR: [.8, -.2, -.6]});
  key(68.6, {leg: 0}); const DOWN = {hip: [.01, -.215, .02], rot: [0, 0, 0], tor: [-34, 6, 2], head: [22, -2, 0], g: [.42, .76, .36], d: [.30, -.42, .66], a: [30, 0, 24, 66]};
  key(70, {...DOWN, tor: [-42, 6, 3], head: [30, -2, 0], g: [.43, .80, .37], kR: [.10, 0, 1], kL: [-.30, 0, 1], lw: 0, two: 0, ...FREE}); key(74, {...DOWN, tor: [-46, 6, 2], head: [36, 0, 0], lw: 1, l: [-.24, .50, .30], pL: [-.8, -.2, -.3]});
  // ==== 74-112 he breathes, twice, the hand on the knee; the head comes up: far off five hands close
  key(79, {tor: [-38, 6, 2], head: [30, 0, 0]}); key(84, {tor: [-43, 6, 2], head: [28, 0, 0]}); key(89, {tor: [-35, 6, 1], head: [14, 0, 0], g: [.42, .77, .36]}); key(95, {tor: [-38, 6, 1], head: [17, 0, 0]}); key(102, {tor: [-33, 6, 1], head: [12, 0, 0]}); key(109, {tor: [-32, 5, 0], head: [10, 0, 0], hip: [.01, -.215, .02], g: [.42, .78, .36], d: [.30, -.42, .66]});
  // ==== 112-131 the wave: he presses himself up, the point comes out of the water; at half height he is still, the blade half before him, and it is there
  key(112, {l: [-.24, .50, .30], lw: 1, tor: [-38, 4, 0], head: [16, 0, 0]}); key(116, {hip: [0, -.215, .04], tor: [-40, 2, 0], head: [22, 0, 0], g: [.42, .74, .40], d: [.30, -.36, .72]}); key(119, {lw: 0, a: [36, 0, 30, 60]});
  key(121, {hip: [0, -.21, .03], tor: [-32, 4, 0], head: [18, 0, 0], g: [.42, .82, .40], d: [.24, .02, .90]}); key(126, {hip: [0, -.205, .01], tor: [-22, 6, 0], head: [10, 0, 0], g: [.34, .98, .42], d: [-.02, .44, .84], a: [54, 0, 24, 74]});
  key(130, {hip: [0, -.205, -.01], tor: [-15, 8, 0], head: [2, 0, 0], g: [.28, 1.06, .42], d: [-.18, .66, .66], a: [88, 0, 10, 84]});
  // ==== 131-150 the petals, and it does not come: the arm that he has thrown up before his eyes stays there, sinks
  key(133.4, {hip: [0, -.23, -.05], tor: [-22, 10, 0], head: [22, -4, 0], g: [.30, 1.02, .38], a: [116, 0, -4, 96]}); key(138, {hip: [0, -.235, -.05], tor: [-24, 10, 0], head: [20, -2, 0], g: [.32, .98, .36], d: [-.10, .54, .76], a: [114, 0, -4, 98]});
  key(146, {hip: [0, -.225, -.03], tor: [-22, 8, 0], head: [8, 8, 0], a: [82, 0, 8, 84], g: [.34, .94, .36], d: [.02, .40, .86]}); key(158, {hip: [0, -.22, -.02], tor: [-23, 6, 0], head: [4, 14, 0], a: [48, 0, 20, 70], g: [.44, .78, .28], d: [.66, -.48, .46]});
  key(172, {tor: [-21, 6, 0]}); key(186, {tor: [-24, 6, 0]}); key(200, {tor: [-21, 6, 0]}); key(214, {hip: [0, -.22, -.02], tor: [-23, 6, 0], head: [4, 14, 0], a: [44, 0, 20, 68], g: [.44, .78, .28], d: [.66, -.48, .46]});
  // ==== 218-290 he rises behind her; the weight goes over the front foot, the back one comes up; the sword comes before him, the eyes along it to the wave
  key(224, {hip: [0, -.21, .06], tor: [-30, 4, 0], head: [12, 10, 0], g: [.42, .84, .34], d: [.22, .04, .90], a: [30, 0, 22, 56]}); key(233, {hip: [0, -.16, .05], tor: [-22, 2, 0], head: [10, 8, 0], g: [.46, .86, .28], d: [.30, .02, .88]});
  key(243, {hip: [0, -.075, .01], tor: [-11, 4, 0], head: [2, 2, 0], g: [.46, .92, .24], d: [.40, .08, .86], a: [22, 0, 20, 54]}); key(254, {hip: [0, -.055, 0], tor: [-7, 5, 0], head: [2, -2, 0], g: [.45, .98, .24], d: [.30, .24, .88]}, true);
  key(290, {g: [.45, .98, .24]});

  // [from, to, way]: between the blows the broad face of the blade turns to the lens (seen on its edge it is a thread), in his own heading
  const FACE = [[18, 24, [-1, .1, 0]], [70, 111, [-1, 0, 0]], [121, 160, [-.5, .7, 0]], [216, 262, [-1, .1, 0]]];
  const run = (tr, T0, T1) => {                                           // (of two keys of one tick the later one counts)
    const C = Object.fromEntries(Object.entries(keys).map(([k, rows]) => { rows.sort((a, b) => a[0] - b[0]); rows = rows.filter((r, i) => i + 1 === rows.length || rows[i + 1][0] !== r[0]); const T = rows.map(r => r[0]), V = rows.map(r => r[1]), S = rows.map(r => r[2]); if (k === 'd') return [k, ways(T, V, S)]; if (typeof V[0] === 'number') return [k, curve(T, V, S)]; const f = V[0].map((_, i) => curve(T, V.map(v => v[i]), S)); return [k, t => f.map(g => g(t))]; }));
    let n = [1, 0, 0], prev = null;
    for (let t = 0; t <= T1; t++) {
      const v = Object.fromEntries(Object.entries(C).map(([k, f]) => [k, f(t)])), R = root(t), y = yaw(t), on = v.leg < .02 && t >= 0;
      if (on && (t < 58 || t > 236)) v.hip = straight(t, v.hip, y);
      const m = sub(out(C.d(t + .5), yaw(t + .5)), out(C.d(t - .5), yaw(t - .5))), d = norm(out(v.d, y)), a = cross(d, m), w = Math.min(1, len(m) / .25);
      { let k = norm(sub(n, mulv(d, dot(n, d)))); if (w > .15 && len(a) > 1e-6) { let q = norm(a); if (dot(q, k) < 0) q = mulv(q, -1); k = norm(add(mulv(k, 1 - .7 * w), mulv(q, .7 * w))); } n = k; }
      for (const [p, q_, face] of FACE) if (t > p && t < q_) { const F = out(face, y), q = norm(sub(F, mulv(d, dot(F, d)))); n = norm(add(mulv(n, .55), mulv(q, dot(q, n) < 0 ? -.45 : .45))); }
      const rot = turned([v.rot[0] + v.x, v.rot[1], v.rot[2]], y, prev); prev = rot;
      const c = {root: R, hip: v.hip, rot, tor: v.tor, head: v.head, fR: foot('R', t), fL: foot('L', t), lfR: v.leg, lfL: v.leg, lR: v.lR, lL: v.lL, kR: v.kR, kL: v.kL, aL: v.a, hR: add(R, out(v.g, y)), hL: add(R, out(v.l, y)), wR: 1, ws: 1, wL: v.lw, bd: d, bn: n, two: v.two, pR: v.pR, pL: v.pL};
      // the grip stays within the arm's reach
      { const S = shoulders({...REST, ...c}).R, k = sub(c.hR, S), l = len(k); if (l > .588) c.hR = add(S, mulv(k, .588 / l)); }
      if (t >= T0) tr.at(t - T0, c, 'l');
    }
  };
  // the last pose of all is the first one of play
  const home = tr => { const {root: _r, ...R} = {...REST, ...PLAY_READY}; tr.at(45, {...R, root: [0, 0, 0], lfR: 0, lfL: 0, wR: 1, ws: 1, wL: 0, two: 0}, 'io').at(LEN2, {...R, root: [0, 0, 0], lfR: 0, lfL: 0, wR: 1, ws: 1, wL: 0, two: 0}, 'l'); };
  return {
    op_j: {far: true, slow: null, cuts: [20], build: tr => run(tr, 0, LEN), slides: [...RIDE, [54, 60.6], [63.4, 73]], steps: []},
    op_j2: {far: true, slow: null, build: tr => { run(tr, LEN, LEN + 22); home(tr); }, steps: [], handback: [LEN2 - 5, LEN2]},
  };
};
