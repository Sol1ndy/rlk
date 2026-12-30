// The player in the first ten seconds of scene f (op_f1, 200 ticks; tools/story/scene_f1.py), against 라이덴 in the armour (tools/raiden/clips2/p2_f1.mjs). The stage lies at z 449.5 and he looks north: r = x - 280.5, f = 449.5 - z.
// The clip carries his whole way. Where he touches her (her blade on his, her shaft and her fist under his feet, her great hand, the ring) the places come out of her clip: tools/story/poses.json, so hers is worked out first
// (node tools/story/poses.mjs rd p2_f1), then this one (… av op_f1).
import fs from 'node:fs';
const POSES = () => JSON.parse(fs.readFileSync(new URL('../../story/poses.json', import.meta.url), 'utf8')).rd?.p2_f1;
const SUNK = .4, HERS = [[0, 440.6], [73, 440.6], [74, 440.0], [108, 440.0], [122, 442.0], [160, 442.6], [176, 440.9], [190, 440.5], [200, 440.5]];          // the armour hangs so much lower; her way (scene_f1.py: hers)
export default (KIT, {op_f1: LEN}) => {
  const {REST, HIP_Y, SK, add, sub, mulv, norm, cross, dot, fit, shoulders} = KIT;
  // ---- curves (as in op_c1.mjs): through every key without a stop, monotone between two keys; a key with `stop` rests ------------------------------------------------------------------
  const curve = (T, V, S) => { const n = T.length, d = i => (V[i + 1] - V[i]) / (T[i + 1] - T[i]), m = V.map((_, i) => { if (!i || i === n - 1 || S[i]) return 0; const a = d(i - 1), b = d(i), h0 = T[i] - T[i - 1], h1 = T[i + 1] - T[i]; return a * b <= 0 ? 0 : 3 * (h0 + h1) / ((2 * h1 + h0) / a + (h1 + 2 * h0) / b); });
    return t => { if (t <= T[0]) return V[0]; if (t >= T[n - 1]) return V[n - 1]; let i = 0; while (T[i + 1] <= t) i++; const h = T[i + 1] - T[i], u = (t - T[i]) / h, u2 = u * u, u3 = u2 * u; return (2 * u3 - 3 * u2 + 1) * V[i] + (u3 - 2 * u2 + u) * h * m[i] + (3 * u2 - 2 * u3) * V[i + 1] + (u3 - u2) * h * m[i + 1]; }; };
  const len = v => Math.hypot(...v), log = (a, b) => { const c = Math.max(-1, Math.min(1, dot(a, b))), v = sub(b, mulv(a, c)), l = len(v); return l < 1e-9 ? [0, 0, 0] : mulv(v, Math.acos(c) / l); }, exp = (a, v) => { const l = len(v); return l < 1e-9 ? a : norm(add(mulv(a, Math.cos(l)), mulv(v, Math.sin(l) / l))); }, slerp = (a, b, u) => exp(a, mulv(log(a, b), u));
  const ways = (T, V, S) => { const n = T.length, M = V.map((p, i) => { if (!i || i === n - 1 || S[i]) return [0, 0, 0]; const h0 = T[i] - T[i - 1], h1 = T[i + 1] - T[i], a = mulv(log(p, V[i - 1]), -1 / h0), b = mulv(log(p, V[i + 1]), 1 / h1), A = len(a), B = len(b); if (A < 1e-9 || B < 1e-9) return [0, 0, 0]; const turn = Math.max(0, (1 + dot(a, b) / A / B) / 2), w = add(mulv(a, 1 / A), mulv(b, 1 / B)); return len(w) < 1e-6 ? [0, 0, 0] : mulv(norm(w), turn * 3 * (h0 + h1) / ((2 * h1 + h0) / A + (h1 + 2 * h0) / B)); });
    return t => { if (t <= T[0]) return V[0]; if (t >= T[n - 1]) return V[n - 1]; let i = 0; while (T[i + 1] <= t) i++; const h = T[i + 1] - T[i], u = (t - T[i]) / h, a = V[i], d = V[i + 1], b = exp(a, mulv(M[i], h / 3)), c = exp(d, mulv(M[i + 1], -h / 3)), ab = slerp(a, b, u), bc = slerp(b, c, u), cd = slerp(c, d, u); return slerp(slerp(ab, bc, u), slerp(bc, cd, u), u); }; };
  const lerp3 = (a, b, u) => a.map((x, i) => x + (b[i] - x) * u), clamp = (x, a = 0, b = 1) => Math.max(a, Math.min(b, x)), ease = u => { u = clamp(u); return u * u * (3 - 2 * u); };

  // ---- she, in the frame of the stage -------------------------------------------------------------------------------------------------------------------------------------------------
  const P2 = POSES(), herZ = curve(HERS.map(k => k[0]), HERS.map(k => k[1]), HERS.map(() => 1)), hersAt = t => { let i = 0; while (i < HERS.length - 2 && HERS[i + 1][0] <= t) i++; const [a, p] = HERS[i], [b, q] = HERS[i + 1]; return p + (q - p) * clamp((t - a) / (b - a)); };
  const her = (name, t) => { const L = P2?.[name]; if (!L) return [0, 1.5, 4]; const i = Math.min(L.length - 2, Math.floor(t)), [r, u, f] = lerp3(L[i], L[i + 1], t - i); return [-r, u - (/^palm_[lr]/.test(name) ? 0 : SUNK), 449.5 - hersAt(t) - f]; };          // (she looks at him: her right is his left)
  const shaft = (t, s) => { const a = her('fist', t), b = her('tip', t); return add(a, mulv(norm(sub(b, a)), s)); };
  const shaftAt = (t, r) => { const a = her('fist', t), b = her('tip', t); return lerp3(a, b, (r - a[0]) / (b[0] - a[0])); };

  const keys = {}, key = (t, ch, stop = false) => { for (const [k, v] of Object.entries(ch)) (keys[k] ||= []).push([t, k === 'd' ? norm(v) : v, stop]); };
  // ---- his way: [tick, r, u, f, stop]. At the cuts of the picture at 74 and at 110 he is put somewhere else: every picture has a way of its own, and its keys beyond a cut only keep him going evenly through it
  const CUTS = [74, 110], pic = t => CUTS.filter(c => t >= c).length;
  const RUN0 = 27, RUN1 = 41, ON = t => 3.55 - 3.45 * (t - RUN0) / (RUN1 - RUN0), TOP = s => .07 + .30 * ease((1.0 - s) / .7);                               // up her shaft: how far from her fist he is; how thick what he stands on is
  const under = t => { const p = shaft(t, Math.max(0, ON(Math.min(t, RUN1)))); return [p[0], p[1] + TOP(ON(Math.min(t, RUN1))), p[2]]; };
  const arm = t => add(her('fist', t), [.1, .33, .05]);                                                                                                      // the back of the great fist
  const WAY = [[0, 0, 0, 3.02], [2, 0, 0, 3.0], [4, 0, 0, 2.80], [7, 0, 0, 2.56], [11, 0, 0, 2.40], [16, 0, 0, 2.33, 1], [18.5, -.10, 0, 2.42], [21, -.16, 0, 2.55, 1], [22.6, -.12, 0, 2.62], [24, .05, .42, 3.3], [25.6, .22, .72, 4.0]];
  for (let t = RUN0; t < 48.01; t += .5) WAY.push([t, ...under(t)]);
  const REL = 48, V0 = [.13, .585, -.245], G = .08, fly = (p, v, n) => [p[0] + v[0] * n, p[1] + v[1] * n - G / 2 * n * n, p[2] + v[2] * n], P0 = under(REL);
  for (let n = 1; n <= 19; n++) WAY.push([REL + n, ...fly(P0, V0, n)]);
  const last = WAY[WAY.length - 1]; WAY.push([68, last[1], 0, last[3] - .25], [70, last[1], 0, last[3] - .62], [73, last[1], 0, last[3] - .85, 1]);
  // under the cut: far out, and the run between the spears
  const FAR = [[66, -1.1], [70, -1.1], [74, -.6], [78, -.05], [81, .55], [84, .75], [88, .10], [91, -.55], [94, -.70], [98, -.05], [101, .40], [104, .35], [107, .05], [109, 0], [113, 0], [117, 0]].map(([t, r]) => [t, r, 0, -7.0 + .285 * (t - 74)]);
  // the slide under the wide cut
  const NEAR = [[99, 0, 0, -3.04], [103, 0, 0, -1.90], [110, 0, 0, .10], [116, 0, 0, 1.75], [119, 0, 0, 2.50], [122, 0, 0, 3.02], [125, 0, 0, 3.32], [128, 0, 0, 3.54], [131, 0, 0, 3.70], [134, -.02, 0, 3.88], [138, -.12, 0, 4.18], [141, -.22, 0, 4.50]];
  // up over the arm that lies across before her, onto the ring, and off again
  NEAR.push([142, -.25, 0, 4.6], [144, -.22, 0, 5.1], [146, -.16, .9, 5.55], [148, ...arm(148)], [150, ...arm(150)], [152, .16, 2.75, 6.2], [154, .30, 3.58, 6.08], [156, .40, 3.88, 6.05], [157.5, .44, 3.70, 6.1], [159, .45, 3.16, 6.16], [160.4, .45, 2.62, 6.2], [165, .45, 2.55, 6.25, 1],
    [167, .40, 2.95, 5.8], [170, .2, 3.45, 4.75], [173, 0, 3.36, 3.85], [176, 0, 2.72, 2.90], [179, 0, 1.58, 2.00], [182, 0, .16, 1.10], [182.4, 0, 0, .98], [186, 0, 0, .36], [190, 0, 0, .06], [193, 0, 0, 0, 1]);
  const ways3 = [WAY, FAR, NEAR].map(W => [1, 2, 3].map(i => curve(W.map(k => k[0]), W.map(k => k[i]), W.map((k, j) => k[4] || (i === 2 && j && j < W.length - 1 && !k[2] && (!W[j - 1][2] || !W[j + 1][2]) ? 1 : 0))))), way = (p, t) => ways3[p].map(f => f(t)), root = t => way(pic(t), t);

  // ---- the feet: they stand on places (STANDS: side, from, to, t -> place; a list for every picture), and between two of them they swing (back and up first, then forward). `lift` of the swing before it; `leap`: he jumps in it, so the foot goes with him and not with the ground ------------
  const beside = (T, r, f, u = 0) => { const R = root(T), p = [R[0] + r, u, R[2] + f]; return () => p; }, ride = (r, f, u = 0) => t => { const R = root(t), g = typeof f === 'number' ? f : f(t); return [R[0] + r, u, R[2] + g]; }, along = (...K) => curve(K.map(k => k[0]), K.map(k => k[1]), K.map(() => 0));
  const on = (s, w) => t => { const p = shaft(t, s); return [p[0] + w, p[1] + TOP(s), p[2]]; };
  const STANDS = [[
    ['R', -1, 17, ride(.20, .30)], ['L', -1, 15, ride(-.20, along([2, -.50], [9, -.59]))], ['L', 17.6, 23.2, beside(20, -.26, .10), .14], ['R', 19.4, 22.8, beside(21, .22, -.42), .05],
    ['R', 27, 28.7, on(3.35, .05), .2], ['L', 30, 32.2, on(2.5, -.05), .3], ['R', 33.2, 35.6, on(1.65, .05), .3], ['L', 36.6, 38.6, on(.8, -.05), .3], ['R', 40, 48, on(.12, .10), .25], ['L', 42.6, 48, on(.0, -.16), .2],
    ['L', 66.5, 73.9, ride(-.2, .32), 0], ['R', 66.5, 73.9, ride(.2, along([67, -.5], [69.5, -.62])), 0],
  ], [], []];
  // the run: every 3.4 ticks a foot comes down (the first, the right one, at 73) and lies still for 2.6 ticks, in the middle of them just under him. A picture has the stands that are seen in it and the ones just beyond its cuts, all on its own way
  const run = (p, i0, i1) => { for (let i = i0; i <= i1; i++) { const t = 73 + 3.4 * i, R = way(p, t + 1.3), k = i & 1 ? 'L' : 'R'; STANDS[p].push([k, t, t + 2.6, () => [R[0] + (k === 'R' ? .09 : -.09), 0, R[2]], .42]); } };
  run(1, -1, 11); run(2, 9, 12);
  // the slide on his knees (the feet lie behind them), and up out of it
  STANDS[2].push(['R', 117.8, 129, ride(.15, -.12, .13), .05], ['L', 117.8, 131, ride(-.15, along([128.5, -.12], [131, -.02]), .13), .05], ['R', 132.4, 140.4, beside(136, .16, .42), .05], ['L', 137, 142, beside(140, -.16, .38), .1]);
  STANDS[2].push(['R', 141.6, 144.6, beside(142.6, .1, .4), .3], ['L', 147, 150.6, t => add(arm(t), [-.05, 0, .1]), .12, 1], ['R', 147.6, 150.6, t => add(arm(t), [.12, 0, -.15]), .2, 1]);
  STANDS[2].push(['L', 182.2, 200, ride(-.22, .44), 0], ['R', 182.2, 200, ride(.26, along([183, -.44], [186, -.58], [193, -.44])), 0]);
  for (const S of STANDS) for (const k of 'RL') S[k] = S.filter(s => s[0] === k).sort((a, b) => a[1] - b[1]);
  const foot = (side, t) => { const L = STANDS[pic(t)][side]; let i = 0; while (i < L.length - 1 && L[i + 1][1] <= t) i++; const [, , b, p] = L[i]; if (t <= b || i === L.length - 1) return p(Math.min(t, 200)); const [, a2, , q, lift = .1, leap] = L[i + 1], u = clamp((t - b) / (a2 - b)), e = ease(u), from = s => leap ? root(s) : [0, 0, 0], P = sub(p(b), from(b)), Q = sub(q(a2), from(a2));
    return add(from(t), [P[0] + (Q[0] - P[0]) * e, P[1] + (Q[1] - P[1]) * e + lift * Math.sin(Math.PI * Math.pow(u, .75)), P[2] + (Q[2] - P[2]) * (e * .8 + .2 * u * u)]); };

  // ---- grips ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  // his blade under hers where hers lies at `r` beside the middle of the stage: it touches her `along` blocks from the grip
  const meet = (t, d, along, r, gap = .06) => { d = norm(d); const K = shaftAt(t, r), S = norm(sub(her('tip', t), her('fist', t))); let n = norm(cross(S, d)); if (n[1] > 0) n = mulv(n, -1); const P = add(K, mulv(n, gap)); return {g: sub(sub(P, mulv(d, along)), root(t)), d}; };
  const BODY = {hip: [0, -.10, 0], rot: [0, -8, 0], tor: [-8, 6, 0], head: [2, 2, 0], g: [.30, 1.0, .35], d: [-.1, .5, .86], two: 0};
  const held = (t, ch, o = {}) => { const c = {...BODY, ...ch}, R = root(t), f = fit({...REST, root: R, hip: c.hip, rot: c.rot, tor: c.tor, hR: add(R, c.g), bd: norm(c.d), bn: [1, 0, 0], wR: 1, ws: 1, two: c.two}, {two: c.two > .5, reach: .54, left: c.l ? add(R, c.l) : null, ...o}); key(t, {...ch, hip: f.hip, tor: f.tor}, o.stop); return f; };
  const palm = (m, s, off = [0, -.06, 0]) => add(add(m.g, mulv(m.d, s)), off);
  const ELB = {pL: [-1, -.4, .35], pR: [1, -.45, .1]}, FREE = {pR: [.6, -.5, -.8], pL: [-.6, -.5, -.8]}, KN = {kR: [.24, 0, 1], kL: [-.32, 0, 1]};
  key(0, {...KN, x: 0, leg: 0, two: 0, lw: 1, a: [30, 0, 30, 60], lR: [0, 0, -5, 20], lL: [0, 0, 5, 20], ...ELB});

  // ==== 0-20 her blade on his, before his brow; the left palm under the blade. It drives him into his knees and back over the water
  for (const [t, d, hip, tor, head] of [[2, [-.98, .16, .02], [0, -.12, -.02], [2, 4, 2], [8, -6, 0]], [3.4, [-.98, .10, .03], [0, -.27, .0], [-3, 4, 4], [10, -8, 0]], [6, [-.98, .10, .04], [0, -.35, .02], [-7, 4, 5], [12, -8, 0]], [10, [-.98, .12, .04], [0, -.40, .04], [-10, 4, 6], [14, -8, 0]], [13, [-.98, .10, .04], [0, -.42, .04], [-11, 5, 6], [15, -8, 0]], [16, [-.98, .13, .04], [0, -.37, .03], [-8, 6, 5], [13, -8, 0]]]) {
    const m = meet(t, d, .30, .30); held(t, {...m, hip, rot: [0, 0, 0], tor, head, lw: 1, l: palm(m, .92)}); }
  { const m = meet(2, [-.97, .20, .02], .30, .30), g = add(m.g, [0, .05, -.03]); key(0, {g, d: m.d, hip: [0, -.07, .02], rot: [0, 0, 0], tor: [3, 4, 1], head: [6, -4, 0], l: palm({g, d: m.d}, .92)}); }       // (hers comes down on it only at 2)
  for (const t of [4.6, 8, 11.5, 14.5]) { const m = meet(t, [-.98, .12, .04], .30, .30); key(t, {...m, l: palm(m, .92)}); }
  // 17-22 out from under it: the hips go left, the guard takes it past his right side into the water (he kneels so low that the left knee has to come forward round the outside)
  key(14, KN); key(16, {kL: [-1, .3, .7]}); key(18, KN);
  { const m = meet(18.5, [-.80, .58, .10], .24, her('tip', 18.5)[0] - .12); held(18.5, {...m, hip: [-.10, -.30, .02], rot: [0, 8, 0], tor: [-10, 14, 4], head: [8, -10, 0], lw: .7, l: palm(m, .72)}); }
  key(20, {g: [.50, 1.02, .42], d: [-.10, .86, .50], hip: [-.08, -.26, .04], rot: [0, 14, 0], tor: [-20, 18, 4], head: [12, -10, 0], lw: 0, a: [20, 0, 40, 50], ...FREE});
  key(21.4, {g: [.58, .74, .30], d: [.36, .46, .80], hip: [-.04, -.265, .04], rot: [0, 6, 0], tor: [-32, 12, 0], head: [22, -8, 0], a: [-30, 0, 34, 40]});
  // 23-27 up on her shaft
  key(23, {g: [.56, .80, .02], d: [.70, .10, .10], hip: [0, -.30, .06], rot: [-6, -8, 0], tor: [-26, 4, 0], head: [22, -4, 0], a: [40, 0, 40, 50], leg: 0});
  key(24.6, {g: [.60, 1.02, -.14], d: [.66, -.02, -.72], hip: [0, -.02, 0], rot: [-10, -18, 0], tor: [-14, 0, 0], head: [16, 4, 0], a: [86, 0, 36, 60], leg: .4, lR: [70, 0, -4, 60], lL: [-20, 0, 4, 40]});
  key(26.4, {leg: 0});
  // 27-41 the run up along it: thrown forward, the blade behind him
  for (let t = 27; t <= 41.2; t += .85) { const s = Math.cos((t - 28.5) / 3.3 * Math.PI), bob = Math.abs(Math.sin((t - 27) / 3.3 * Math.PI)); key(t, {hip: [0, -.15 + .05 * bob, .02], rot: [-16, -27 + 5 * s, 0], tor: [-14, 10 * s, 0], head: [20, -8 * s + 6, 0], a: [-6 + 48 * s, 0, 22, 62], g: [.44, .92 + .04 * bob, -.34 - .05 * s], d: [.42, -.12, -.90], leg: 0}); }
  // 42-48 the arm is torn up under him: deep into the knees, then thrown
  key(42.6, {hip: [0, -.26, .02], rot: [-6, -24, 0], tor: [-24, 6, 0], head: [26, 4, 0], a: [40, 0, 50, 50], g: [.52, .92, -.22], d: [.70, .20, -.68]});
  key(45, {hip: [0, -.40, .04], rot: [-4, -20, 0], tor: [-34, 0, 0], head: [34, 6, 0], a: [60, 0, 66, 40], g: [.62, .84, -.02], d: [.86, .34, -.36], leg: 0});
  key(47.2, {hip: [0, -.34, .02], rot: [0, -16, 0], tor: [-24, 0, 0], head: [22, 6, 0], leg: 0, a: [80, 0, 80, 30]});
  // 48-67 thrown up; over, head down between the two hands; round, and down on his feet
  key(49, {leg: .8, hip: [0, 0, 0], rot: [4, -10, 0], tor: [6, 0, 0], head: [-8, 4, 0], a: [90, 0, 86, 24], g: [.72, 1.34, .0], d: [.86, .50, .10], lR: [30, 0, -8, 40], lL: [-14, 0, 8, 30], x: 6}); key(49.6, {leg: 1});
  key(52, {x: 2, rot: [10, 0, 0], tor: [12, 0, 0], head: [-6, 0, 0], a: [120, 0, 70, 20], g: [.62, 1.66, .10], d: [.60, .78, .16], lR: [-12, 0, -9, 60], lL: [-30, 0, 9, 50]});
  key(55, {x: -52, rot: [0, 0, 0], tor: [-4, 0, 0], head: [14, 0, 0], lR: [6, 0, -6, 50], lL: [-10, 0, 6, 30]});
  key(58, {x: -138, tor: [0, 0, 0], head: [10, 0, 0], a: [150, 0, 24, 14], g: [.36, 1.90, .12], d: [.12, .98, .10], lR: [-4, 0, -4, 14], lL: [-10, 0, 4, 24]});
  key(61.4, {x: -196, tor: [-6, 0, 0], head: [8, 0, 0], a: [150, 0, 20, 20], g: [.38, 1.86, .16], d: [.16, .97, .14], lR: [4, 0, -4, 14], lL: [0, 0, 4, 20]});
  key(64, {x: -276, tor: [-26, 0, 0], head: [20, 0, 0], a: [70, 0, 50, 40], g: [.62, 1.20, .10], d: [.84, .34, -.20], lR: [70, 0, -7, 80], lL: [84, 0, 7, 92]});
  key(66.6, {x: -346, leg: 1, lR: [10, 0, -8, 50], lL: [50, 0, 8, 50], tor: [-20, 0, 0], head: [18, 0, 0]}); key(67.6, {leg: 0, x: -360, hip: [0, -.22, 0], g: [.62, .92, -.10], d: [.70, .34, -.62]});
  key(70, {hip: [0, -.36, .04], rot: [0, -10, 0], tor: [-42, 4, 0], head: [38, 4, 0], g: [.60, .80, -.18], d: [.56, .30, -.76], a: [0, 0, 24, 20]}); key(73.9, {hip: [0, -.30, .04], rot: [0, -8, 0], tor: [-36, 4, 0], head: [34, 4, 0], g: [.58, .82, -.20], d: [.52, .26, -.80]});
  // ==== 74-117 the run
  const pump = t => Math.cos((t - 74.4) / 3.4 * Math.PI);
  for (let t = 74; t <= 114.1; t += .85) { const s = pump(t), bob = Math.abs(Math.sin((t - 73) / 3.4 * Math.PI)), p = pic(t), bank = -40 * (way(p, t + .5)[0] - way(p, t - .5)[0]); key(t, {hip: [0, -.15 + .05 * bob, 0], rot: [-22, 5 * s, -bank], tor: [-14, 11 * s, 0], head: [28, -12 * s, bank * .5], a: [-8 + 52 * s, 0, 18, 62], g: [.52, .84 + .03 * bob, -.26 - .05 * s], d: [.55, -.22, -.80], leg: 0}); }
  // 116-130 down on his knees, back, and back: her blade over his face
  key(116, {leg: .3, hip: [0, -.22, .02], rot: [2, 0, 0], tor: [-6, 0, 0], head: [12, 0, 0], lR: [40, 0, -7, 90], lL: [20, 0, 7, 100], a: [30, 0, 50, 40], g: [.60, .80, -.20], d: [.66, .16, -.72]});
  key(118, {leg: 1, hip: [0, -.40, -.05], rot: [28, 0, 0], tor: [2, 0, 0], head: [-6, 0, 0], lR: [33, 0, -9, 149], lL: [33, 0, 9, 149], a: [-20, 0, 66, 30], g: [.66, .60, -.38], d: [.62, .24, -.74]});
  key(121, {leg: 1, hip: [0, -.44, -.08], rot: [52, 0, 0], tor: [10, 0, 0], head: [-16, 0, 0], lR: [11.5, 0, -10, 153], lL: [11.5, 0, 10, 153], a: [-46, 0, 68, 20], g: [.66, .42, -.52], d: [.58, .20, -.80]});
  key(125, {hip: [0, -.44, -.08], rot: [56, 0, 0], tor: [12, 0, 0], head: [-18, 0, 0], lR: [7.5, 0, -10, 153], lL: [7.5, 0, 10, 153], a: [-50, 0, 72, 20], g: [.66, .38, -.54], d: [.58, .16, -.80]});
  key(129, {leg: 1, hip: [0, -.415, -.06], rot: [30, 0, 0], tor: [0, 0, 0], head: [-4, 0, 0], lR: [30, 0, -9, 150], lL: [30, 0, 9, 150], a: [-10, 0, 50, 40], g: [.62, .56, -.36], d: [.60, .20, -.78]});
  key(133, {leg: .4, hip: [0, -.35, .02], rot: [-4, 0, 0], tor: [-20, 0, 0], head: [16, 0, 0], lR: [60, 0, -9, 150], lL: [60, 0, 9, 150], a: [30, 0, 40, 50], g: [.58, .74, -.20], d: [.58, .10, -.80]});
  key(136, {leg: 0, hip: [0, -.30, .06], rot: [-14, 0, 0], tor: [-24, 4, 0], head: [30, 0, 0], a: [50, 0, 40, 50], g: [.56, .78, -.18], d: [.56, .06, -.82]});
  // ==== 142-165 over her great hand, up, and down on the ring
  key(142, {leg: 0, hip: [0, -.18, .04], rot: [-20, -20, 0], tor: [-16, 0, 0], head: [28, 6, 0], a: [40, 0, 40, 50], g: [.54, .86, -.24], d: [.56, .0, -.82]});
  key(146.4, {leg: 0, hip: [0, -.26, .06], rot: [-14, 6, 0], tor: [-24, 4, 0], head: [32, 0, 0], a: [10, 0, 50, 40], g: [.58, .86, -.20], d: [.66, .20, -.70], lR: [80, 0, -6, 90], lL: [30, 0, 6, 60], two: 0});
  key(149, {leg: .6, hip: [0, -.05, .02], rot: [-6, 14, 0], tor: [-2, 10, 0], head: [10, -6, 0], a: [120, 0, 40, 40], g: [.46, 1.40, -.10], d: [.44, .70, -.56], lR: [92, 0, -6, 100], lL: [-34, 0, 6, 20], ...FREE});
  key(152, {leg: 1, hip: [0, 0, 0], rot: [10, 9, 0], tor: [14, 7.5, .5], head: [-8, 0, 0], g: [.11, 1.81, -.10], d: [.05, .77, -.64], two: 1, ...ELB, lR: [40, 0, -7, 96], lL: [-30, 0, 7, 70]});
  key(155.8, {rot: [20, 1, 0], tor: [22, 4, 2], head: [-26, 0, 0], g: [.07, 1.68, -.23], d: [.19, .56, -.81], two: 1, lR: [-14, 0, -9, 100], lL: [-34, 0, 9, 76]});
  key(157.8, {rot: [0, 0, 0], tor: [-6, 6, 0], head: [6, -6, 0], g: [.16, 1.90, .28], d: [.10, .92, .36], lR: [20, 0, -8, 80], lL: [16, 0, 8, 84]});
  key(159.2, {rot: [-10, -8, 0], tor: [-24, -4, 0], head: [22, 0, 0], g: [.0, 1.55, .60], d: [-.36, .22, .90], lR: [50, 0, -9, 90], lL: [44, 0, 9, 92]});
  key(161, {rot: [-14, -12, 0], tor: [-36, -8, 0], head: [34, 0, 0], g: [-.10, 1.02, .58], d: [-.52, -.40, .76], lR: [76, 0, -10, 100], lL: [66, 0, 10, 96]});
  key(164.6, {rot: [-10, -12, 0], tor: [-36, -10, 0], head: [36, 2, 0], g: [-.12, .98, .56], d: [-.54, -.43, .72], two: 1, leg: 1, lR: [84, 0, -10, 112], lL: [78, 0, 10, 110]});
  // 165-200 off it with both feet, through the air away from her; down, low, and still
  key(167, {rot: [12, 0, 0], tor: [-14, 0, 0], head: [10, 0, 0], g: [.20, 1.36, .56], d: [.10, .60, .78], two: .3, lR: [44, 0, -8, 24], lL: [60, 0, 8, 30], ...FREE});
  key(170, {rot: [16, -6, 0], tor: [-10, 4, 0], head: [4, 2, 0], g: [.58, 1.40, .20], d: [.74, .62, .10], two: 0, a: [70, 0, 60, 40], lR: [60, 0, -9, 70], lL: [34, 0, 9, 50]});
  key(174, {rot: [8, -10, 0], tor: [-16, 2, 0], head: [12, 8, 0], g: [.70, 1.16, .02], d: [.90, .30, -.20], a: [90, 0, 60, 40], lR: [30, 0, -9, 70], lL: [40, 0, 9, 40]});
  key(180.6, {leg: 1, rot: [2, -12, 0], tor: [-20, 0, 0], head: [16, 10, 0], g: [.68, 1.0, -.08], d: [.88, .14, -.40], a: [50, 0, 50, 40], lR: [-20, 0, -9, 40], lL: [46, 0, 9, 34]}); key(182.5, {leg: 0, hip: [0, -.18, 0]});
  key(186, {hip: [0, -.40, .10], rot: [0, -12, 0], tor: [-42, 0, 0], head: [38, 12, 0], g: [.64, .74, -.16], d: [.78, -.06, -.60], a: [10, 0, 40, 30]});
  key(193, {hip: [0, -.30, .12], rot: [0, -10, 0], tor: [-34, 0, 0], head: [28, 10, 0], g: [.64, .78, -.10], d: [.80, -.20, -.52], a: [20, 0, 30, 40]});
  key(200, {hip: [0, -.27, .12], rot: [0, -10, 0], tor: [-30, 0, 0], head: [25, 10, 0], g: [.64, .80, -.08], d: [.80, -.22, -.50], a: [16, 0, 28, 40]});

  // ---- onto the stage --------------------------------------------------------------------------------------------------------------------------------------------------------------
  const play = tr => {
    const C = Object.fromEntries(Object.entries(keys).map(([k, rows]) => { rows.sort((a, b) => a[0] - b[0]); rows = rows.filter((r, i) => i === rows.length - 1 || rows[i + 1][0] - r[0] > .05); const T = rows.map(r => r[0]), V = rows.map(r => r[1]), S = rows.map(r => r[2]); if (k === 'd') return [k, ways(T, V, S)]; if (typeof V[0] === 'number') return [k, curve(T, V, S)]; const f = V[0].map((_, i) => curve(T, V.map(v => v[i]), S)); return [k, t => f.map(g => g(t))]; }));
    let n = [0, 0, 1];
    for (let t = 0; t <= LEN; t++) {
      const v = Object.fromEntries(Object.entries(C).map(([k, f]) => [k, f(t)])), R = root(t), X = v.x * Math.PI / 180, spin = p => [p[0], p[1] * Math.cos(X) + p[2] * Math.sin(X), p[2] * Math.cos(X) - p[1] * Math.sin(X)];
      if (v.x) { const H = [v.hip[0], HIP_Y + v.hip[1], v.hip[2]]; v.g = add(H, spin(sub(v.g, H))); v.d = spin(v.d); }
      const d = v.d;
      { const m = v.x ? [0, 0, 0] : sub(C.d(t + .5), C.d(t - .5)), a = cross(d, m), w = Math.min(1, len(m) / .25); let k = norm(sub(n, mulv(d, dot(n, d)))); if (w > .15) { let q = norm(a); if (dot(q, k) < 0) q = mulv(q, -1); k = norm(add(mulv(k, 1 - .7 * w), mulv(q, .7 * w))); } n = k; }
      const c = {root: R, hip: v.hip, rot: [v.rot[0] + v.x % 360, v.rot[1], v.rot[2]], tor: v.tor, head: v.head, fR: foot('R', t), fL: foot('L', t), lfR: v.leg, lfL: v.leg, lR: v.lR, lL: v.lL, kR: v.kR, kL: v.kL, aL: v.a, hR: add(R, v.g), hL: add(R, v.l), wR: 1, ws: 1, wL: v.lw, bd: d, bn: n, two: v.two, pR: v.pR, pL: v.pL};
      { const S = shoulders({...REST, ...c}).R, w = sub(c.hR, S), l = len(w); if (l > .588) c.hR = add(S, mulv(w, .588 / l)); }
      tr.at(t, c, 'l');
    }
  };
  return {op_f1: {far: true, slow: null, cuts: CUTS, build: play}};
};
