// The player in the first ten seconds of scene c (op_c1, 200 ticks; tools/story/scene_c1.py). The stage lies at z 449.5 and he looks north: f = 449.5 - z, r = x - 280.5. The clip carries his whole way.
//   0-18    the blade under the shaft of 라이덴, both hands on the hilt: he drives her back in three short steps, she stops him (10), he comes again; she heaves him off
//   18-44   through the air, down on the water, low and far back, one leg stretched behind him, the left hand in the water
//   44-69   her blow stopped beside his left ear (47); the one from below pressed down until its point is in the water (53, 54); a leap over the sweep that follows, both knees at the breast (55-62);
//           both hands on the hilt, he comes down on her: she catches it with the shaft (62) and throws him off (64)
//   69-92   the thrust turned away (72), the blade before his brow (80); the shaft slides off to his left (84)
//   92-110  the blade round over his head and through her: nobody there (100); he stays low, looks to the left, then up into the light
//   121-138 a somersault backwards, away from under her (128), and a slide
//   143-178 the run between the bolts, off the right foot (166), down on her: his blade grazes hers (176)
//   178-199 low before her; the blade lies across her side (181, 182), goes up through her and ends over his head (185); then he sinks behind it: the first pose of op_c2
// Everything is written beside his root (his place); `run` puts it on the stage tick by tick. HER: points and the way of her shaft in the stage frame at the ticks they touch (read out of her clip of the same name: when that clip changes, these numbers have to be read again)
const HER = {0: [[-0.325,1.948,10.773], [0.033,0.883,-0.468]], 1: [[-0.362,2.003,10.924], [0.032,0.889,-0.457]], 2: [[-0.362,2.02,11.093], [0.031,0.897,-0.441]], 3: [[-0.36,2.002,11.187], [0.031,0.898,-0.438]], 4: [[-0.349,1.952,11.251], [0.031,0.895,-0.446]], 5: [[-0.33,1.905,11.308], [0.032,0.888,-0.458]], 6: [[-0.314,1.862,11.345], [0.033,0.88,-0.475]], 7: [[-0.286,1.81,11.337], [0.034,0.866,-0.499]], 8: [[-0.197,1.705,11.166], [0.034,0.834,-0.551]], 9: [[-0.087,1.579,10.973], [0.033,0.796,-0.605]], 10: [[-0.033,1.516,10.899], [0.033,0.777,-0.628]], 11: [[-0.053,1.572,10.952], [0.035,0.797,-0.602]], 12: [[-0.097,1.678,11.059], [0.04,0.836,-0.548]], 13: [[-0.144,1.755,11.163], [0.043,0.863,-0.503]], 14: [[-0.194,1.739,11.213], [0.04,0.861,-0.508]], 15: [[-0.287,1.65,11.267], [0.025,0.837,-0.547]], 16: [[-0.329,1.593,11.303], [0.02,0.819,-0.573]], 17: [[-0.25,1.757,11.221], [0.036,0.822,-0.568]], 18: [[0.048,1.83,10.86], [0.07,0.819,-0.569]], 19: [[0.064,1.578,10.661], [0.123,0.75,-0.65]], 46: [[-1.066,1.855,4.563], [-0.626,0.572,-0.53]], 47: [[-0.458,1.554,3.735], [-0.242,0.358,-0.902]], 48: [[-0.489,1.582,3.779], [-0.248,0.416,-0.875]], 49: [[-0.062,2.459,4.274], [-0.084,0.877,-0.474]], 52: [[1.113,0.708,3.859], [0.738,-0.271,-0.617]], 53: [[0.309,0.925,3.258], [0.289,-0.156,-0.945]], 54: [[0.499,0.612,3.177], [0.363,-0.274,-0.891]], 55: [[1.25,0.448,3.196], [0.609,-0.301,-0.734]], 61: [[-0.65,1.543,4.563], [-0.114,0.681,-0.723]], 62: [[-0.464,1.551,4.636], [0.051,0.809,-0.586]], 63: [[-0.452,1.492,4.71], [0.057,0.844,-0.534]], 64: [[-0.409,1.57,4.581], [0.055,0.802,-0.594]], 71: [[-0.793,1.175,3.337], [-0.125,0.018,-0.992]], 72: [[-0.554,1.045,2.761], [-0.07,0.017,-0.997]], 73: [[-0.705,1.017,2.771], [-0.13,0.009,-0.992]], 74: [[-0.856,1.344,2.843], [-0.195,0.18,-0.964]], 79: [[-0.327,2.471,2.717], [-0.082,0.836,-0.542]], 80: [[-0.019,1.766,2.073], [-0.014,0.559,-0.829]], 81: [[-0.042,1.643,2.035], [-0.032,0.518,-0.855]], 82: [[-0.186,1.603,1.961], [-0.084,0.484,-0.871]], 83: [[-0.726,1.173,1.875], [-0.327,0.292,-0.899]], 84: [[-0.967,0.712,1.759], [-0.408,0.057,-0.911]], 85: [[-1.186,0.4,1.839], [-0.441,-0.093,-0.893]], 86: [[-1.32,0.322,1.899], [-0.463,-0.14,-0.875]], 175: [[-1.121,1.138,11.84], [-0.32,-0.191,-0.928]], 176: [[-0.247,2.391,11.772], [-0.026,0.656,-0.754]], 177: [[0.347,2.864,12.607], [0.282,0.914,-0.29]]};
export default (KIT, {op_c1: LEN}) => {
  const {REST, HIP_Y, SK, add, sub, mulv, norm, cross, dot, fit, shoulders} = KIT;
  // ---- curves: through every key without a stop (monotone between two keys); a key with `stop` rests -----------------------------------------------------------------------------------
  const curve = (T, V, S) => { const n = T.length, d = i => (V[i + 1] - V[i]) / (T[i + 1] - T[i]), m = V.map((_, i) => { if (!i || i === n - 1 || S[i]) return 0; const a = d(i - 1), b = d(i), h0 = T[i] - T[i - 1], h1 = T[i + 1] - T[i]; return a * b <= 0 ? 0 : 3 * (h0 + h1) / ((2 * h1 + h0) / a + (h1 + 2 * h0) / b); });
    return t => { if (t <= T[0]) return V[0]; if (t >= T[n - 1]) return V[n - 1]; let i = 0; while (T[i + 1] <= t) i++; const h = T[i + 1] - T[i], u = (t - T[i]) / h, u2 = u * u, u3 = u2 * u; return (2 * u3 - 3 * u2 + 1) * V[i] + (u3 - 2 * u2 + u) * h * m[i] + (3 * u2 - 2 * u3) * V[i + 1] + (u3 - u2) * h * m[i + 1]; }; };
  const len = v => Math.hypot(...v), log = (a, b) => { const c = Math.max(-1, Math.min(1, dot(a, b))), v = sub(b, mulv(a, c)), l = len(v); return l < 1e-9 ? [0, 0, 0] : mulv(v, Math.acos(c) / l); }, exp = (a, v) => { const l = len(v); return l < 1e-9 ? a : norm(add(mulv(a, Math.cos(l)), mulv(v, Math.sin(l) / l))); }, slerp = (a, b, u) => exp(a, mulv(log(a, b), u));
  // ways of the blade: the same on the sphere
  const ways = (T, V, S) => { const n = T.length, M = V.map((p, i) => { if (!i || i === n - 1 || S[i]) return [0, 0, 0]; const h0 = T[i] - T[i - 1], h1 = T[i + 1] - T[i], a = mulv(log(p, V[i - 1]), -1 / h0), b = mulv(log(p, V[i + 1]), 1 / h1), A = len(a), B = len(b); if (A < 1e-9 || B < 1e-9) return [0, 0, 0]; const turn = Math.max(0, (1 + dot(a, b) / A / B) / 2), w = add(mulv(a, 1 / A), mulv(b, 1 / B)); return len(w) < 1e-6 ? [0, 0, 0] : mulv(norm(w), turn * 3 * (h0 + h1) / ((2 * h1 + h0) / A + (h1 + 2 * h0) / B)); });
    return t => { if (t <= T[0]) return V[0]; if (t >= T[n - 1]) return V[n - 1]; let i = 0; while (T[i + 1] <= t) i++; const h = T[i + 1] - T[i], u = (t - T[i]) / h, a = V[i], d = V[i + 1], b = exp(a, mulv(M[i], h / 3)), c = exp(d, mulv(M[i + 1], -h / 3)), ab = slerp(a, b, u), bc = slerp(b, c, u), cd = slerp(c, d, u); return slerp(slerp(ab, bc, u), slerp(bc, cd, u), u); }; };

  const keys = {}, key = (t, ch, stop = false) => { for (const [k, v] of Object.entries(ch)) (keys[k] ||= []).push([t, k === 'd' ? norm(v) : v, stop]); };
  // ---- his way: [tick, r, u, f, stop] ------------------------------------------------------------------------------------------------------------------------------------------------
  const WAY = [[0, 0, 0, 9.46], [2, 0, 0, 9.73], [4, 0, 0, 9.935], [6, 0, 0, 10.06], [8, 0, 0, 10.10, 1], [10.4, 0, 0, 9.97, 1], [13.6, 0, 0, 10.05], [17, 0, 0, 10.06, 1], [18, 0, .02, 9.88], [19, 0, .14, 9.42], [21, .02, .38, 8.58], [23, .04, .46, 7.72], [25, .04, .34, 6.92], [26, .035, .18, 6.55], [27, .03, 0, 6.2, 1],
    [29, .02, 0, 5.55], [32, 0, 0, 4.76], [36, 0, 0, 3.94], [40, 0, 0, 3.4], [44.6, 0, 0, 3.12, 1], [46.4, 0, 0, 3.1, 1], [48, 0, 0, 2.86], [50, .03, 0, 2.62], [52, .08, 0, 2.55, 1], [54.4, .10, 0, 2.55, 1], [55.4, .10, .08, 2.64], [56.4, .09, .32, 2.80], [57.6, .08, .50, 2.96], [58.8, .07, .56, 3.10], [60.2, .05, .46, 3.20], [61.4, .03, .24, 3.27],
    [62.5, .02, 0, 3.30, 1], [63.8, .02, 0, 3.30, 1], [65, .03, 0, 3.06], [66.6, .05, 0, 2.46], [69, .08, 0, 2.02, 1], [71.6, .05, 0, 2.0, 1],
    [73.5, .06, 0, 1.90], [76, .12, 0, 1.78], [80, .19, 0, 1.67, 1], [81.6, .21, 0, 1.66], [83, .27, 0, 1.47], [85, .31, 0, 1.28, 1], [88, .32, 0, 1.35], [91.5, .28, 0, 1.55], [94, .22, 0, 1.82], [96, .16, 0, 2.12], [97.4, .13, .02, 2.42], [99, .08, .05, 2.82], [100.5, .04, 0, 3.16], [103, 0, 0, 3.42], [106, 0, 0, 3.5, 1], [121.4, 0, 0, 3.5, 1],
    [123, 0, .72, 3.2], [125, .04, 1.72, 2.42], [127, .06, 2.02, 1.6], [129, .08, 1.52, .76], [131.5, .08, 0, .06, 1], [133, .08, 0, -.14], [138, .06, 0, -.28, 1], [142.4, .06, 0, -.28, 1], [144, .06, 0, -.17], [145, .10, 0, .02], [146, .20, 0, .30], [147, .32, 0, .64]];
  for (const [t, r] of [[148, .42], [150, .46], [152, .22], [154, -.28], [156, -.46], [158, -.26], [160, .22], [162, .38], [164, .28], [166, .10]]) WAY.push([t, r, 0, 1.02 + .385 * (t - 148)]);
  WAY.push([167.4, .08, .40, 8.45], [169, .08, .88, 9.0], [171, .07, 1.24, 9.62], [173, .06, 1.24, 10.24], [174.6, .05, .98, 10.66], [176, .04, .52, 11.02], [177, .03, .20, 11.26], [178, .02, 0, 11.42], [179.4, .01, 0, 11.62], [181, 0, 0, 11.96], [182.4, 0, 0, 11.99], [184, -.02, 0, 12.09], [187, -.03, 0, 12.19], [191, -.03, 0, 12.22, 1]);
  const way = [1, 2, 3].map(i => curve(WAY.map(k => k[0]), WAY.map(k => k[i]), WAY.map((k, j) => k[4] || (i === 2 && j && j < WAY.length - 1 && !k[2] && (!WAY[j - 1][2] || !WAY[j + 1][2]) ? 1 : 0)))), root = t => way.map(f => f(t));

  // ---- the feet: [side, from, to, T, r, f, lift]: the step ends at `to` where the foot stands beside him at tick T; between two steps it stands on its spot, in `RIDE` it slides along with him ----------
  const FEET = [['R', -1, 0, 0, .20, .34, 0], ['L', -1, 0, 0, -.20, -.44, 0], ['L', .4, 2.6, 4, -.20, -.50, .05], ['R', 2.2, 4.4, 8, .20, .32, .06], ['L', 4.4, 7, 8, -.20, -.58, .05], ['R', 19, 26, 27, .16, .40, 0], ['L', 19, 26, 27, -.20, -.50, 0], ['R', 26.6, 30, 30, .18, .28, 0], ['L', 26.6, 30, 30, -.24, -.64, 0], ['L', 41, 43.4, 45, -.20, -.51, .06], ['R', 43, 45.4, 46.4, .18, .27, .05],
    ['R', 55.2, 62, 62.5, .17, .24, 0], ['L', 55.2, 62, 62.5, -.18, -.48, 0], ['R', 73.4, 76.4, 78, .20, .24, .06], ['L', 74.6, 78, 78, -.20, -.56, .06],
    ['L', 86.5, 91.4, 94, -.16, .30, .08], ['R', 95, 100.2, 103, .16, .30, .10], ['L', 97.2, 102.2, 106, -.20, -.58, .06], ['R', 111, 114, 118, .18, .22, .05], ['L', 113, 116, 119, -.18, -.30, .05],
    ['R', 123, 130, 131.5, .18, -.60, 0], ['L', 123, 130, 131.5, -.18, .42, 0], ['R', 166, 177, 178.4, .27, -.50, 0], ['L', 166, 177, 178.4, -.25, .38, 0], ['L', 179.2, 182.2, 185, -.25, .40, 0], ['R', 178.8, 181.8, 185, .27, -.42, 0]];
  const RIDE = [[8, 11.2], [26, 45], [46.4, 52], [63.8, 69], [80, 84.5], [130, 138.4], [177, 191]], R0 = 144, R1 = 166;
  const STRIDE = [[.32, 0], [-.08, 0], [-.48, .02], [-.66, .3], [-.42, .46], [.02, .42], [.4, .34], [.52, .16]];                                                                 // the run: where a foot is beside him, tick by tick (KIT.sprint's)
  const rode = (a, b) => { let p = [0, 0]; for (const [x, y] of RIDE) { const m = Math.max(a, x), n = Math.min(b, y); if (n > m) { const A = root(m), B = root(n); p = [p[0] + B[0] - A[0], p[1] + B[2] - A[2]]; } } return p; };
  const steps = {R: [], L: []}; for (const [side, a, b, T, r, f, lift] of FEET) { const R = root(T), d = rode(b, T); steps[side].push([a, b, [R[0] + r - d[0], R[2] + f - d[1]], lift]); }
  const foot = (side, t) => {
    if (t >= R0 && t < R1 + 3) { const T = Math.min(t, R1), S = STRIDE[Math.round((side === 'R' ? T + 4 : T) % 8 + 8) % 8], R = root(T); return [R[0] + (side === 'R' ? .1 : -.1), S[1], R[2] + S[0]]; }
    let p = null, last = 0; const on = (a, b) => { const d = rode(a, b); p = [p[0] + d[0], p[1] + d[1]]; };
    for (const [a, b, to, lift] of steps[side]) { if (t >= b) { p = to; last = b; continue; } if (t <= a) break; on(last, a); const u = (t - a) / (b - a), e = u * u * (3 - 2 * u); return [p[0] + (to[0] - p[0]) * e, lift * 4 * u * (1 - u), p[1] + (to[1] - p[1]) * e]; }
    on(last, t); return [p[0], 0, p[1]];
  };
  // the leg that stands behind him is stretched: the pelvis gives way along it (a bent leg behind the body would lay its knee on the floor)
  const straight = (t, hip, yaw, w0 = 1) => {
    if (w0 < .01 || t >= R0 && t <= 177.5 || t > 55 && t < 62.6 || t > 121.6 && t < 131.6) return hip;
    const R = root(t), C = Math.cos(yaw * Math.PI / 180), Z = Math.sin(yaw * Math.PI / 180), out = v => [v[0] * C + v[2] * Z, v[1], v[2] * C - v[0] * Z], back = v => [v[0] * C - v[2] * Z, v[1], v[2] * C + v[0] * Z];
    for (let i = 0; i < 3; i++) { const P = add(add(R, [0, HIP_Y, 0]), out(hip)), v = ['R', 'L'].map(k => sub(add(P, out([k === 'R' ? SK.hipJ : -SK.hipJ, 0, 0])), foot(k, t))), q = v[0][2] > v[1][2] ? v[0] : v[1]; q[1] -= .125 * Math.min(1, Math.max(0, q[2] / .738)); const l = len(q), w = Math.min(1, Math.max(0, (q[2] - .16) / .2)) * w0; if (l >= .738) break; hip = add(hip, back(mulv(q, w * (.738 - l) / l))); }
    return hip;
  };

  // ---- the blade against her shaft: it touches HER[t] (his side of it) `along` blocks from the grip ------------------------------------------------------------------------------------
  const meet = (t, d, along, side = 1, gap = .055) => { d = norm(d); const [K, S] = HER[t], n = mulv(norm(cross(S, d)), gap * side), P = add(K, n); return {g: sub(sub(P, mulv(d, along)), root(t)), d}; };
  // the body for a grip: pelvis and trunk go along until the hands reach (KIT.fit)
  const BODY = {hip: [0, -.10, 0], rot: [0, -8, 0], tor: [-8, 6, 0], head: [2, 2, 0], g: [.30, 1.0, .35], d: [-.1, .5, .86], two: 0};
  const held = (t, ch, o = {}) => { const c = {...BODY, ...ch}, R = root(t), f = fit({...REST, root: R, hip: straight(t, c.hip, c.rot[1]), rot: c.rot, tor: c.tor, hR: add(R, c.g), bd: norm(c.d), bn: [1, 0, 0], wR: 1, ws: 1, two: c.two}, {two: c.two > .5, reach: .54, left: c.l ? add(R, c.l) : null, ...o}); key(t, {...ch, hip: f.hip, tor: f.tor}, o.stop); return f; };
  const palm = (t, m, s, off = [0, -.05, 0]) => add(add(m.g, mulv(m.d, s)), off);                                       // the left palm behind the blade, `s` from the grip
  const ELB = {pL: [-1, -.4, .35], pR: [1, -.45, .1]}, FREE = {pR: [.6, -.5, -.8], pL: [-.6, -.5, -.8]}, CROSS = {pR: [.6, -.7, .1], pL: [-.6, -.5, -.8]}, KN = {kR: [.28, 0, 1], kL: [-.36, 0, 1]};
  key(0, KN); key(172, KN);

  // ==== 0-18 the lock: the back leg stretched, the whole body behind the blade; she leans on it, he comes up again, she gives way, he falls after her into the heave
  const LOCK = [-.33, .72, .61];
  for (const [t, u, f, lean, turn] of [[0, -.15, .06, -15, 5], [2, -.16, .10, -19, 4], [4, -.17, .10, -18, 4], [7, -.19, .06, -14, 5], [10, -.28, -.05, -5, 9], [13, -.17, .12, -17, 3], [16.4, -.19, .16, -19, 4]])
    held(t, {...meet(t === 16.4 ? 16 : t, LOCK, .63, -1), hip: [0, u, f], rot: [0, -6, 0], tor: [lean, turn, 0], head: [-lean * .7 - 2, -22 - turn, 0], two: 1, lw: 0, ...ELB, a: [30, 0, 30, 60]});
  for (const t of [1, 3, 5, 6, 8, 9, 11, 12, 14, 15, 17]) key(t, meet(t, LOCK, .63, -1));
  // ==== 18-46 heaved off: the arms go first, the legs trail; down, low, the hand in the water
  held(18, {...meet(18, [-.28, .74, .60], .62, -1), two: 1, leg: .3, hip: [0, -.09, -.04], tor: [0, 5, 0], rot: [4, -6, 0], head: [-2, 2, 0], lR: [20, 0, -5, 40], lL: [-24, 0, 5, 26]});
  key(18.4, {two: 1}); key(19.4, {two: 0, leg: 1, ...FREE, g: [.26, 1.52, .50], d: [-.08, .86, .50], hip: [0, .02, -.06], tor: [10, 4, 0], rot: [12, -8, 0], head: [-8, 4, 0], a: [76, 0, 34, 40], lR: [46, 0, -5, 30], lL: [8, 0, 5, 40]});
  key(21.4, {g: [.46, 1.42, .32], d: [.36, .86, .30], tor: [-2, 0, 0], rot: [16, -10, 3], head: [-8, 6, 0], a: [92, 0, 52, 26], lR: [62, 0, -8, 50], lL: [30, 0, 8, 74]});
  key(24, {g: [.57, 1.14, .06], d: [.70, .55, -.2], tor: [-16, -4, 0], rot: [7, -12, 2], head: [4, 8, 0], a: [52, 0, 56, 30], lR: [58, 0, -9, 34], lL: [2, 0, 9, 36]});
  key(26, {leg: 1, lw: 0, l: [-.50, .30, .36]}); key(27, {leg: 0});
  key(27, {g: [.62, .92, -.10], d: [.72, .42, -.55], hip: [0, -.18, -.02], tor: [-26, -10, -5], rot: [0, -14, 0], head: [20, 14, 0], a: [40, 0, 34, 30], lR: [50, 0, -9, 26], lL: [-12, 0, 9, 26]});
  key(30, {g: [.60, .80, -.16], d: [.58, .52, -.63], hip: [-.05, -.35, .04], tor: [-46, -20, -18], head: [44, 24, 8], lw: 1, l: [-.52, .19, .42]});
  key(35, {g: [.58, .78, -.18], d: [.56, .56, -.61], hip: [-.05, -.37, .05], tor: [-48, -22, -20], head: [47, 26, 8], l: [-.53, .17, .44]});
  key(38.6, {g: [.58, .80, -.16], d: [.58, .54, -.61], hip: [-.05, -.34, .04], tor: [-44, -20, -16], head: [43, 24, 6], lw: 1, l: [-.51, .22, .42]});
  key(41.4, {g: [.58, .86, -.08], d: [.66, .44, -.45], hip: [-.02, -.28, .02], tor: [-32, -12, -5], head: [30, 16, 2], lw: 0, a: [30, 0, 30, 60]});
  // ==== she is there: up, the blade before him
  key(43.6, {g: [.44, 1.00, .28], d: [.22, .66, .56], hip: [0, -.22, -.04], tor: [-10, -2, 0], rot: [0, -12, 0], head: [7, 8, 0], a: [34, 0, 38, 76]});
  key(45.4, {g: [.30, 1.06, .38], d: [-.34, .78, .44], hip: [0, -.21, .02], tor: [-15, 10, 0], rot: [0, -12, 0], head: [11, 0, 0], a: [46, 0, 20, 80], lw: 0, l: [-.10, 1.28, .50]});
  // 47: beside his left ear, the left palm behind the blade
  { const m = meet(47, [-.70, .66, .26], .74, 1), l = palm(47, m, .40, [0, -.02, -.07]); held(47, {...m, hip: [0, -.17, .02], rot: [0, -8, 0], tor: [-13, 12, 0], head: [11, -4, 0], lw: 1, l}); }
  { const m = meet(48, [-.74, .62, .26], .70, 1), l = palm(48, m, .40, [0, -.02, -.07]); held(48, {...m, hip: [0, -.25, .0], rot: [2, -8, 0], tor: [-3, 14, 0], head: [3, -6, 0], lw: 1, l}); }
  key(49.6, {g: [.22, 1.10, .42], d: [-.56, .78, .26], hip: [0, -.24, -.03], rot: [0, -6, 0], tor: [-8, 14, 0], head: [6, -6, 0], lw: 0, l: [-.24, 1.16, .38], a: [40, 0, 34, 70]});
  key(50.9, {g: [.40, 1.26, .34], d: [.12, .92, .32], hip: [0, -.20, 0], rot: [0, 2, 0], tor: [-8, 16, 0], head: [5, -14, 0], a: [20, 0, 44, 60]});
  key(51.9, {g: [.26, 1.42, .30], d: [.46, .66, .58], hip: [.02, -.18, .02], rot: [0, 6, 0], tor: [-7, 14, 0], head: [5, -16, 0]});
  // 53: from above on the rising shaft, the point down before him; he leans on it until it is in the water, and off it into the air
  held(53, {...meet(53, [.36, -.68, .64], .54, 1), hip: [.02, -.22, .04], rot: [0, 8, 0], tor: [-20, 6, 0], head: [15, -10, 0], a: [6, 0, 56, 50]});
  held(54, {...meet(54, [.46, -.60, .64], .57, 1), hip: [.02, -.33, -.03], rot: [0, 6, 0], tor: [-27, 6, 0], head: [20, -10, 0], a: [-30, 0, 40, 36], leg: 0, lR: [20, 0, -6, 50], lL: [10, 0, 6, 50]});
  key(54.4, {pR: [.8, -.5, -.3]}); key(55.2, {g: [.38, 1.10, .46], d: [.60, .20, .77], hip: [0, -.06, -.02], rot: [0, 0, 0], tor: [-14, 4, 0], head: [10, -4, 0], a: [30, 0, 50, 44], leg: .3});
  key(56, {leg: 1, lR: [66, 0, -6, 92], lL: [76, 0, 6, 104], hip: [0, 0, 0]});
  // over her blade: both knees at the breast, the sword over the head; then all of it comes down
  key(56.2, {g: [.42, 1.42, .36], d: [.48, .70, .53], pR: [1, -.45, .0]});
  key(57.4, {g: [.26, 1.70, .30], d: [.16, .97, -.16], rot: [-6, 0, 0], tor: [-14, 6, 0], head: [22, -6, 0], a: [70, 0, 40, 50], lR: [98, 0, -8, 112], lL: [106, 0, 8, 108], two: 0});
  key(59, {g: [.15, 1.74, .41], d: [-.06, .82, -.57], rot: [4, 0, 0], tor: [9, 8, 0], head: [2, -8, 0], a: [104, 0, 24, 40], lR: [82, 0, -8, 104], lL: [56, 0, 8, 96], two: 0, ...ELB});
  key(60.5, {g: [.10, 1.75, .38], d: [-.08, .97, .24], rot: [0, 0, 0], tor: [0, 4, 0], head: [8, -4, 0], lR: [50, 0, -7, 44], lL: [0, 0, 7, 62], two: 1});
  key(61.2, {g: [.03, 1.66, .48], d: [-.10, .76, .64]});
  held(62, {...meet(62, [-.10, .34, .93], .60, 1), leg: 1, lR: [26, 0, -7, 32], lL: [-26, 0, 7, 30], hip: [0, -.06, .04], rot: [-4, -4, 0], tor: [-20, 2, 0], head: [16, 0, 0], two: 1, ...ELB});
  key(62.8, {leg: 0});
  held(63.4, {...meet(63, [-.10, .40, .91], .60, 1), hip: [0, -.26, .10], rot: [0, -6, 0], tor: [-26, 2, 0], head: [20, 2, 0], two: 1, ...ELB, a: [30, 0, 30, 60]});
  // she throws him off: the arms go first, then he slides
  key(64.8, {g: [.10, 1.58, .40], d: [-.06, .88, .46], hip: [0, -.14, -.08], rot: [6, -6, 0], tor: [8, 0, 0], head: [-6, 4, 0], two: .6, ...FREE, a: [70, 0, 34, 40]});
  key(66.4, {g: [.30, 1.48, .24], d: [.40, .88, .08], hip: [0, -.27, -.02], rot: [0, -14, 0], tor: [-13, -4, 0], head: [11, 14, 0], a: [52, 0, 54, 30], two: 0, lw: 0});
  key(69.4, {g: [.17, 1.60, .28], d: [.10, .90, .28], hip: [0, -.19, .02], rot: [0, -26, 0], tor: [-10, -8, 0], head: [8, 28, 0], a: [-10, 0, 46, 56]});
  // 72: the thrust: the blade comes down before him and turns it past his left side
  held(72, {...meet(72, [-.26, -.86, .42], .50, 1), hip: [.06, -.21, .04], rot: [0, -38, 0], tor: [-12, -14, 0], head: [10, 46, 0], a: [-30, 0, 40, 60]});
  held(73, {...meet(73, [-.36, -.80, .46], .50, 1), hip: [.07, -.21, .0], rot: [0, -38, 0], tor: [-10, -18, 0], head: [8, 50, 0]});
  key(75.4, {g: [-.06, 1.28, .48], d: [-.70, .10, .62], hip: [.04, -.15, .02], rot: [0, -22, 0], tor: [-7, -4, 0], head: [5, 24, 0], a: [10, 0, 40, 70], lw: 0, l: [-.36, 1.26, .42]});
  key(77.8, {g: [.36, 1.50, .32], d: [-.88, .30, .34], hip: [0, -.12, .02], rot: [0, -8, 0], tor: [-5, 6, 0], head: [-2, 2, 0]});
  // 80: the blade before his brow, the left palm under it; the knees go
  for (const [t, d, along, back, u, tor, head] of [[80, [-.99, .15, .06], .55, .67, -.15, [-3, 5, 6], [4, 0, 4]], [81, [-.99, .14, .04], .52, .75, -.24, [-2, 5, 6], [5, 0, 4]], [82, [-.97, .24, .11], .59, .70, -.29, [-2, 4, 14], [4, 5, 6]]]) { const m = meet(t, d, along, -1); key(t, {...m, hip: [.03, u, 0], rot: [0, 0, 0], tor, head, lw: 1, l: palm(t, m, back)}); }
  // 84: he lets the point sink: the shaft runs off over it to his left, he goes round it
  held(83, {...meet(83, [-.90, -.22, .36], .92, -1), hip: [.06, -.31, .02], rot: [0, 0, 0], tor: [-4, 8, 10], head: [1, -6, 0], lw: .5, l: [-.34, 1.32, .34]});
  key(84.6, {g: [.18, 1.26, .48], d: [-.80, -.54, .28], hip: [.04, -.26, .04], rot: [0, 8, 0], tor: [-13, 10, 4], head: [8, -14, 0], lw: .4, l: [-.52, 1.10, .34], a: [30, 0, 44, 50]});
  // the point rises at his left, goes round over his head and falls back behind the right shoulder
  key(86.6, {g: [.06, 1.32, .47], d: [-.95, .02, .10], hip: [.04, -.22, .03], rot: [0, 6, 0], tor: [-10, 8, 2], head: [6, -12, 0], a: [40, 0, 38, 56], lw: 0});
  key(88.6, {g: [.26, 1.62, .42], d: [-.52, .82, .06], hip: [.03, -.18, .02], rot: [0, 8, 0], tor: [-6, 12, 0], head: [2, -18, 0], a: [56, 0, 30, 50]});
  key(90.8, {g: [.46, 1.56, .12], d: [.16, .93, -.33], hip: [.02, -.19, .02], rot: [0, 12, 0], tor: [-5, 20, 0], head: [2, -28, 0], a: [66, 0, 26, 46]});
  key(93.6, {g: [.44, 1.60, .02], d: [.06, .94, -.33], hip: [0, -.22, .02], rot: [0, 16, 0], tor: [-7, 28, 0], head: [3, -40, 0], a: [74, 0, 26, 40]});
  key(97, {g: [.40, 1.68, -.02], d: [.02, .90, -.44], hip: [0, -.24, .06], rot: [0, 14, 0], tor: [-13, 30, 0], head: [9, -40, 0], a: [78, 0, 28, 38]});
  // 100: from high on his right down through her
  key(98.8, {g: [.34, 1.58, .34], d: [.08, .90, .42], hip: [0, -.21, .08], rot: [0, 2, 0], tor: [-17, 10, 0], head: [14, -10, 0], a: [44, 0, 36, 50]});
  key(100, {g: [.12, 1.20, .60], d: [-.22, .10, .97], hip: [0, -.24, .08], rot: [0, -10, 0], tor: [-24, -10, 0], head: [20, 14, 0], a: [4, 0, 42, 48]});
  key(101.4, {g: [-.20, .90, .50], d: [-.76, -.46, .46], hip: [0, -.29, .08], rot: [0, -16, 0], tor: [-30, -22, 0], head: [26, 28, 0], a: [-34, 0, 40, 40]});
  key(103.4, {g: [-.36, .84, .24], d: [-.90, -.28, -.34], hip: [0, -.30, .06], rot: [0, -18, 0], tor: [-29, -30, 0], head: [24, 38, 0], a: [-50, 0, 34, 30]});
  // nobody there: he stays as he is, low, the blade behind his left hip; only the head goes: to the left; then light from above falls on him, and he looks up
  key(105, {g: [-.38, .80, .08], d: [-.74, -.32, -.60], hip: [0, -.28, .05], rot: [0, -16, 0], tor: [-24, -25, 0], head: [16, 10, 0], a: [-36, 0, 28, 40]});
  key(106.2, {head: [9, -32, 0], tor: [-20, -20, 0]}, true); key(107, {head: [9, -34, 0], g: [-.38, .81, .06], d: [-.72, -.34, -.60]}, true);
  key(109.4, {head: [38, 2, 0], tor: [2, -8, 0], g: [-.32, .84, .12], d: [-.70, -.42, -.58], hip: [0, -.17, .0], rot: [0, -12, 0], a: [-6, 0, 32, 46]});
  key(113, {g: [.12, .88, .44], d: [.10, -.20, .97], ...FREE});
  key(117, {g: [.54, .82, .10], d: [.92, -.24, .20]}); key(118.6, {head: [42, 4, 0], tor: [8, 4, 0], g: [.56, .79, -.02], d: [.86, -.22, -.40], hip: [0, -.18, -.02], a: [4, 0, 34, 44]});
  // ==== 119-138 deep into the knees, off the ground, once over backwards (the blade goes round with him: `x` turns grip and blade too), down, low, and far back over the water
  key(120.2, {head: [40, 4, 0], tor: [-24, 4, 0], g: [.56, .64, -.14], d: [.84, .02, -.42], hip: [0, -.36, -.06], rot: [0, -6, 0], a: [-40, 0, 26, 24], leg: 0, x: 0, lR: [20, 0, -5, 60], lL: [10, 0, 5, 60]});
  key(121.8, {hip: [0, -.06, -.10], tor: [4, 0, 0], head: [12, 0, 0], a: [50, 0, 28, 30], leg: .2, x: 8, g: [.60, .86, .06], d: [.80, .42, .10]}); key(122.6, {leg: 1, x: 26, rot: [0, -4, 0], hip: [0, 0, 0]});
  key(124, {x: 92, a: [128, 0, 30, 24], tor: [12, 0, 0], head: [-6, 0, 0], lR: [54, 0, -7, 70], lL: [34, 0, 7, 60], g: [.66, 1.30, .28], d: [.72, .56, .20]});
  key(126.5, {x: 206, tor: [-10, 0, 0], lR: [86, 0, -6, 104], lL: [80, 0, 6, 96], a: [90, 0, 40, 60], head: [10, 0, 0], g: [.76, 1.22, .22], d: [.86, .26, .20]});
  key(129, {x: 306, tor: [-16, 0, 0], lR: [30, 0, -8, 50], lL: [56, 0, 8, 44], a: [50, 0, 52, 40], head: [16, 0, 0], g: [.72, 1.02, .02], d: [.84, .30, -.30]});
  key(131, {x: 354, leg: 1, lR: [-22, 0, -9, 66], lL: [58, 0, 8, 66]}); key(132, {leg: 0, x: 360, hip: [0, -.22, 0], g: [.62, .90, -.14], d: [.64, .32, -.66]});
  key(134, {g: [.56, .82, -.22], d: [.46, .28, -.85], hip: [0, -.29, .04], tor: [-42, 6, -4], head: [36, -4, 0], rot: [0, -6, 0], a: [22, 0, 30, 34]});
  key(138, {g: [.52, .78, -.24], d: [.40, .24, -.88], hip: [0, -.30, .06], tor: [-41, 8, -2], head: [37, -5, 0], a: [6, 0, 26, 40]});
  key(142, {g: [.50, .76, -.24], d: [.34, .20, -.92], hip: [0, -.29, .08], tor: [-39, 8, 0], head: [35, -6, 0], a: [-22, 0, 20, 48]});
  // ==== 144-166 the run: thrown forward, the blade out to his right with its point low over the water, leaning into the curve
  for (let t = R0; t < R1; t++) { const s = Math.cos(((t + 4) % 8 + .6) / 4 * Math.PI), bank = -34 * (way[0](t + .5) - way[0](t - .5)); key(t, {hip: [0, -.14 - .04 * s * s, 0], rot: [-27, 4 * s, -bank], tor: [-13, 10 * s, 0], head: [32, -11 * s, bank * .5], a: [-10 + 50 * s, 0, 18, 58], g: [.57, .78 - .03 * s * s, -.10 - .05 * s], d: [.80, -.40, -.44]}); }
  // ==== 166-178 off the right foot, the left knee up; at the top the whole body is a bow, heels back, the blade high over the head; then all of it snaps down on her: it grazes her rising one
  key(165, {leg: 0}); key(166, {leg: .5, hip: [0, -.15, .05], rot: [-24, 2, 0], tor: [-16, 10, 0], head: [30, -9, 0], g: [.56, .92, -.16], d: [.62, .20, -.76], a: [64, 0, 26, 60], lR: [-44, 0, -6, 12], lL: [96, 0, 6, 88]});
  key(167.6, {leg: 1, hip: [0, 0, 0], rot: [-15, 2, 0], tor: [-6, 14, 0], head: [16, -14, 0], a: [96, 0, 44, 40], g: [.54, 1.32, -.10], d: [.44, .74, -.50], lR: [-40, 0, -6, 16], lL: [104, 0, 6, 104]});
  key(170.4, {rot: [13, 4, 0], tor: [13, 18, 0], head: [-10, -18, 0], a: [100, 0, 54, 26], g: [.27, 1.83, -.13], d: [-.24, .84, -.48], lR: [-44, 0, -7, 74], lL: [56, 0, 7, 98]});
  key(172.8, {rot: [13, 4, 0], tor: [15, 18, 0], head: [-14, -18, 0], a: [104, 0, 36, 30], g: [.22, 1.86, -.18], d: [-.34, .66, -.67], lR: [-36, 0, -8, 86], lL: [12, 0, 8, 88]});
  key(174.7, {rot: [-3, 0, 0], tor: [-9, 8, 0], head: [5, -8, 0], a: [40, 0, 40, 50], g: [.35, 1.73, .42], d: [-.08, .98, .18], lR: [-10, 0, -8, 78], lL: [32, 0, 8, 62]});
  held(176, {...meet(176, [-.34, .32, .88], .40, 1), rot: [-5, -6, 0], hip: [0, 0, 0], tor: [-9, -6, 0], head: [6, 6, 0], a: [-10, 0, 46, 50], lR: [-10, 0, -8, 56], lL: [44, 0, 8, 40]});
  // ==== 177-200 down, coiled to his left; and the cut that lands (181), from low there through her and up to his right
  key(177.2, {leg: 1, g: [.06, 1.14, .54], d: [-.80, .04, .60], hip: [0, -.06, 0], rot: [-4, -14, 0], tor: [-25, -14, 0], head: [22, 20, 0], a: [-20, 0, 34, 70], lR: [-24, 0, -8, 34], lL: [46, 0, 8, 40]});
  key(178, {leg: 0, g: [-.20, .96, .42], d: [-.97, -.10, -.10], hip: [0, -.26, .03], rot: [0, -20, 0], tor: [-31, -22, 0], head: [27, 33, 0], a: [-28, 0, 30, 74], kR: [.5, 0, .85], kL: [-.35, 0, 1]});
  key(179, {g: [-.35, .90, .22], d: [-.62, -.26, -.74], hip: [0, -.33, .05], rot: [0, -24, 0], tor: [-34, -26, 0], head: [29, 41, 0], a: [-36, 0, 30, 72]});
  key(180, {g: [-.28, .92, .42], d: [-.93, -.24, .28], hip: [0, -.31, .05], rot: [0, -12, 0], tor: [-31, -15, 0], head: [26, 21, 0], a: [-46, 0, 34, 56]});
  // the blade lies across her right side, on the side of the lens, and stays there for two ticks; then it goes through
  key(181, {g: [-.17, 1.00, .56], d: [-.10, .06, .99], hip: [0, -.27, .10], rot: [0, -10, 0], tor: [-28, -12, 0], head: [23, 15, 0], a: [-50, 0, 36, 40]});
  key(182.4, {g: [-.12, 1.03, .60], d: [-.05, .10, .99], hip: [0, -.27, .11], rot: [0, -7, 0], tor: [-26, -8, 0], head: [21, 9, 0], a: [-54, 0, 38, 36]});
  key(183.3, {g: [.34, 1.26, .50], d: [.26, .74, .62], hip: [0, -.22, .08], rot: [0, 14, 0], tor: [-18, 12, 0], head: [13, -24, 0], a: [-46, 0, 40, 34]});
  key(184.6, {g: [.46, 1.48, .42], d: [.42, .80, .43], hip: [0, -.20, .07], rot: [0, 25, 0], tor: [-13, 17, 0], head: [8, -38, 0], a: [-34, 0, 44, 36], kR: [.7, 0, .7]});
  key(186.5, {g: [.56, 1.42, .16], d: [.62, .74, -.26], hip: [0, -.21, .06], rot: [0, 28, 0], tor: [-15, 17, 0], head: [10, -42, 0], a: [-20, 0, 42, 36]});
  key(194, {g: [.68, .74, -.20], d: [.55, -.06, -.83], hip: [.01, -.27, .03], rot: [0, 36, 0], tor: [-31, 15, 0], head: [23, -45, 0], a: [46, 0, 36, 30]});
  key(200, {g: [.68, .70, -.22], d: [.52, -.14, -.84], hip: [.01, -.25, .03], rot: [0, 36, 0], tor: [-30, 14, 0], head: [22, -44, 0], a: [50, 0, 36, 30], pR: [.8, -.2, -.6]});
  // the elbow where the arm turns least from tick to tick
  for (const [t, ...pR] of [[97, .6, -.5, -.8], [98, .17, -.41, -.9], [99, -.02, -.57, -.82], [100, .06, -.14, -.99], [101, -.08, .12, -.99], [102, .06, -.14, -.99], [103, .30, -.30, -.89], [106, .44, -.51, -.74], [112, .6, -.6, -.4], [150, .6, -.5, -.8], [173, .6, -.5, -.8], [186, .6, -.5, -.8]]) key(t, {pR});

  // [from, to, way]: between the contacts the broad face of the blade turns to the lens (seen on its edge it is a thread)
  const FACE = [[41, 46, [-.90, -.30, -.30]], [48.6, 52, [-.95, -.30, -.07]], [55, 61, [-1, .05, 0]], [65, 70, [-.95, -.30, -.07]], [104, 111, [-.60, .10, .60]], [118, 122, [-.65, -.12, -.75]], [135, 167, [.16, -.55, .82]], [179.4, 183, [-1, .06, 0]], [183, 187, [-.93, -.32, .18]]];

  // ---- onto the stage --------------------------------------------------------------------------------------------------------------------------------------------------------------
  const run = tr => {
    const C = Object.fromEntries(Object.entries(keys).map(([k, rows]) => { rows.sort((a, b) => a[0] - b[0]); const T = rows.map(r => r[0]), V = rows.map(r => r[1]), S = rows.map(r => r[2]); if (k === 'd') return [k, ways(T, V, S)]; if (typeof V[0] === 'number') return [k, curve(T, V, S)]; const f = V[0].map((_, i) => curve(T, V.map(v => v[i]), S)); return [k, t => f.map(g => g(t))]; }));
    let n = [1, 0, 0];
    for (let t = 0; t <= LEN; t++) {
      const v = Object.fromEntries(Object.entries(C).map(([k, f]) => [k, f(t)])), R = root(t), X = v.x * Math.PI / 180, spin = p => [p[0], p[1] * Math.cos(X) + p[2] * Math.sin(X), p[2] * Math.cos(X) - p[1] * Math.sin(X)];
      v.hip = straight(t, v.hip, v.rot[1], Math.min(1, Math.max(0, (190 - t) / 6)));
      if (v.x) { const H = [v.hip[0], HIP_Y + v.hip[1], v.hip[2]]; v.g = add(H, spin(sub(v.g, H))); v.d = spin(v.d); }
      const d = v.d;
      // the broad face lies in the way of the blade; where it rests it keeps its turn
      { const m = v.x ? [0, 0, 0] : sub(C.d(t + .5), C.d(t - .5)), a = cross(d, m), w = Math.min(1, len(m) / .25); let k = norm(sub(n, mulv(d, dot(n, d)))); if (w > .15) { let q = norm(a); if (dot(q, k) < 0) q = mulv(q, -1); k = norm(add(mulv(k, 1 - .7 * w), mulv(q, .7 * w))); } n = k; }
      for (const [a, b, face] of FACE) if (t > a && t < b) { const q = norm(sub(face, mulv(d, dot(face, d)))); n = norm(add(mulv(n, .55), mulv(q, dot(q, n) < 0 ? -.45 : .45))); }
      const c = {root: R, hip: v.hip, rot: [v.rot[0] + v.x % 360, v.rot[1], v.rot[2]], tor: v.tor, head: v.head, fR: foot('R', t), fL: foot('L', t), lfR: v.leg, lfL: v.leg, lR: v.lR, lL: v.lL, kR: v.kR, kL: v.kL, aL: v.a, hR: add(R, v.g), hL: add(R, v.l), wR: 1, ws: 1, wL: v.lw, bd: d, bn: n, two: v.two, pR: v.pR, pL: v.pL};
      // the grip stays within the arm's reach
      { const S = shoulders({...REST, ...c}).R, w = sub(c.hR, S), l = len(w); if (l > .588) c.hR = add(S, mulv(w, .588 / l)); }
      tr.at(t, c, 'l');
    }
  };
  return {op_c1: {far: true, slow: null, build: run, slides: RIDE.concat([[144, 168]])}};
};
