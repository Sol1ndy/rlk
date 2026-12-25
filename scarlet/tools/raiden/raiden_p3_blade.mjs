// Phase 3: the great sword (part blade): the sword of raiden_blade.mjs with a cap, the ends of its cord, and the stump of the giant's shaft on its guard.
//
// Frame: origin = the hand's place on the grip, +Y = the way to the tip, +Z = the way the cutting edge looks, +X = one flat side.
import {sub, mul, lerp, M, D} from './raiden_kit.mjs';
import {PAL, mixc, dim} from './mats.mjs';
import {sword, turned, facet, tile, au, ur, GRIP, TOP, PPB} from './raiden_blade.mjs';

const red = t => ({c: t < 0 ? dim(PAL.cord_dk, .8) : mixc(PAL.cord_dk, PAL.cord_hi, t), m: M.cloth, w: 2, h: 0});


export function models(phase) {
  if (phase !== 3) return {parts: {}};
  const m = sword();
  // the cap
  turned(m, GRIP, [[-.004, -.682], [.014, -.694], [.017, -.752], [-.008, -.782]], [1, 4, 2], c => au(c, c.part === 0 ? .94 : c.part === 2 ? (c.Y === 5 ? .40 : .24) : c.Y === 1 ? .70 : .56, {w: c.part ? 1 : 0}), {bottom: c => au(c, .18)});
  // ---- what is left of the giant's shaft: a sleeve of black lacquered iron on a gold foot. She took the blade off with one stroke: it is cut clean, on a slant,
  // and seen from the front the cut runs the way of the cut in the disc. low, high: its height at the edge's side and at the back's
  { const y0 = TOP - .002, S = {x: .098, z: .188, r: .062, wall: .019, low: 5 / PPB, high: 16 / PPB}, hy = z => lerp(S.high, S.low, (z + S.z) / 2 / S.z), L = [];
    for (let q = 0; q < 4; q++) for (const a of [0, 45, 90]) { const t = (q * 90 + a) * D, sx = q < 2 ? 1 : -1, sz = q === 0 || q === 3 ? 1 : -1; L.push([sx * (S.x - S.r) + Math.sin(t) * S.r, sz * (S.z - S.r) + Math.cos(t) * S.r]); }
    const N = L.length, In = L.map(([x, z]) => { const sx = Math.sign(x) * (S.x - S.r), sz = Math.sign(z) * (S.z - S.r), k = (S.r - S.wall) / S.r; return [sx + (x - sx) * k, sz + (z - sz) * k]; });
    const at = ([x, z], y) => [x, y, z], lip = {c: mixc(PAL.steel, PAL.steel_hi, .35), m: M.steel, w: 1, h: 0}, lac = flat => q => { const c = {...q, flat, X: Math.floor(q.s) + 40, Y: Math.floor(q.d)}; return (c.d < 1 ? au(c, .52) : c.d < 2 ? au(c, .90, {w: 0}) : c.d < 3 ? ur(c, .02) : c.e < 1 && c.flat ? lip : ur(c, .50 + .018 * c.d)); };
    const cutFace = c => (c.k === 0 ? {c: mixc(PAL.steel, PAL.steel_hi, .7), m: M.steel, w: 2} : {c: mixc(PAL.steel_dk, PAL.steel, .60), m: M.steel, w: 2}), inside = c => ({c: mixc(PAL.ink, PAL.iron, .5), m: M.iron, w: 2, h: 0});
    for (let i = 0; i < N; i++) { const j = (i + 1) % N, a = L[i], b = L[j], u = In[i], v = In[j], o = [a[0] + b[0], 0, a[1] + b[1]], end = Math.abs(a[1] - b[1]) < 1e-6, low = end ? 0 : .003, A = [a[0] * 1.01, a[1] * 1.005], B = [b[0] * 1.01, b[1] * 1.005], slab = d => [at(A, y0 + hy(a[1]) + .002 - d), at(B, y0 + hy(b[1]) + .002 - d)];
      facet(m, at(a, y0), at(b, y0), [at(b, y0 + hy(b[1]) - low), at(a, y0 + hy(a[1]) - low)], lac(end), o, {loose: [.1, .1], fine: 4, whole: true});
      facet(m, at(a, y0 + hy(a[1]) + .002), at(b, y0 + hy(b[1]) + .002), [at(v, y0 + hy(v[1]) + .002), at(u, y0 + hy(u[1]) + .002)], cutFace, [0, 1, 0], {loose: [.1, .1], lap: .15, fine: 4});
      if (!end) { const [p, q] = slab(0), [r, s] = slab(1 / PPB + .002); facet(m, p, q, [s, r], () => lip, o, {loose: [.05, .05], fine: 4}); }      // the cut seen from the side: one bright texel that runs along it
      if (!end && (a[1] + b[1] < S.z * 1.6)) facet(m, at(u, y0 + hy(u[1])), at(v, y0 + hy(v[1])), [at(v, y0), at(u, y0)], inside, mul(o, -1), {loose: [.1, .1], fine: 4}); } }
  // ---- the cord at the cap: a knot under it and two flat ends
  { const y = -.780, knot = c => red(c.Y === 0 ? .8 : (c.X + c.Y) % 2 ? .30 : .55), K = [[.020, .024], [.026, .032]];
    for (let i = 0; i < 4; i++) { const f = (k, h) => { const [x, z] = K[k], P = [[x, z], [x, -z], [-x, -z], [-x, z]]; return j => [P[j % 4][0], h, P[j % 4][1]]; }, u = f(0, y + .002), l = f(1, y - .030); tile(m, [u(i + 1), l(i + 1), l(i), u(i)].reverse().map((_, k, r) => [u(i), l(i), l(i + 1), u(i + 1)][k]), i % 2 ? 3 : 4, 2, knot); }
    // turned by 45 degrees, so that the flat ends are seen from the front and from the side
    for (const s of [1, -1]) { const w = .026, L = [[.012, y - .022], [.027, y - .085], [.034, y - (s > 0 ? .195 : .160)]], C = Math.SQRT1_2, pt = (k, e) => { const u = s * L[k][0] + e * w, n = s * .005; return [(n + u) * C, L[k][1], (n - u) * C]; };
      for (let k = 0; k < 2; k++) { const rows = k ? (s > 0 ? 7 : 5) : 4, pa = c => red(k && c.Y === rows - 1 ? .02 : c.X === 0 ? .62 : c.X === 3 ? .12 : .38), P = [pt(k, -1), pt(k + 1, -1), pt(k + 1, 1), pt(k, 1)], Bk = P.map(p => sub(p, [.004 * C, 0, .004 * C])); tile(m, P, 4, rows, pa); tile(m, [Bk[3], Bk[2], Bk[1], Bk[0]], 4, rows, pa, {flip: true}); } } }
  return {parts: {blade: m}};
}
