// 라이덴, phase 2 -> 3: the models of the scene in which the armour falls (clip p2_out). Nothing of the armour is drawn anew: every mesh here is one of the approved ones, bent, broken or cut.
//   glaive_whole, glaive_stump, g_blade    the glaive; its shaft up to the gold ring, the end in splinters; what falls: gold ring, grip, guard, blade. Same frame, same scale: the two together are the whole one
//   gh_l_bent1, gh_l_bent2, gh_r_bent1 …   the great hands on their way from `open` to `mid`: a third and two thirds of it
//   gh_l_shell, gh_r_shell                 the great hands closed round her: the same hand and the same fingers, bent another way (SHELL). The heels stand on the water, the little fingers meet in front, the fingers cross over her head
//   halo_whole, halo_torn1, halo_torn2, knot_r, knot_l    the ring with its rope whole, torn at her right end, at both ends; the two knots that fall off with their tassels
//   gh_l_shell_lo + gh_l2, gh_r_shell_lo + gh_r2, halo_lo + halo2    the hands and the ring, cut by ONE plane (CUT) in the pose in which they stand from the closing of the hands to the slip (SHUT)
// The clip (clips2/p2_out.mjs) puts the parts exactly on SHUT for as long as the plane goes through all of them: move something there and the halves are cut anew.
import {mesh, fan, tube, add, sub, mul, dot, cross, unit, len, lerp, lerp3, smooth, qa, qm, qr, qBasis, bakeFace, rand, clamp, D, M} from './raiden_kit.mjs';
import {PAL, mixc, dim, vnoise} from './mats.mjs';
import {FINGERS, THUMB, SHAPES, pieces} from './raiden_p2_hands.mjs';
import {models as glaives} from './raiden_p2_glaive.mjs';
import {models as halos} from './raiden_p2_halo.mjs';

const qc = q => [-q[0], -q[1], -q[2], q[3]], H = s => [1, 3, 5].map(i => parseInt(s.slice(i, i + 2), 16));

// ==== a mesh of flat faces cut by a plane =================================================================================================================================
// A face on one side stays as it is, also when only a corner of it, a cell or so, sticks out on the other side: that would be a grain by itself in the air. One that is crossed becomes two with the same texels: they are baked as ever, every texel is divided into cells of at most FINE, and each cell goes to the side its middle lies on. So the edge is no staircase,
// and where the halves touch they are the uncut picture, texel for texel. Inside is what the walls shut off from the outside (so plates that reach into each other are one body, and a slit between two of them does no harm).
// deep = 0: the opening gets a flat face in the plane, one for each half. deep > 0: the armour is hollow. Along the outline runs a narrow lip of bare metal, behind it one texel of the plate, its thickness; within that edge one looks `deep` blocks down: the walls are the skin
// itself from behind, the floor is the section at that depth, dark lining with a few ribs. What would stand in the hollow (the root of a finger inside the hand, a plate under a plate) is taken out of it.
const FINE = 1 / 192, SUNK = .002, BACK = 8, CHINK = 12, SLIT = 1.5, SLICES = 8, SMALL = 24, WIDE = 6, CORNER = 1.5 * FINE;
const cellsOf = b => [clamp(Math.ceil(b.w / b.Wt / FINE - .01), 1, 8), clamp(Math.ceil(b.h / b.Ht / FINE - .01), 1, 8)], onto = (b, a, c) => add(b.o, add(mul(b.R, b.cx - b.w / 2 + a * b.w), mul(b.Up, b.cy + b.h / 2 - c * b.h)));
// the cells of a baked face that `keep` lets through, as a face of their own with the same texels; `inner`: the painter of the other side: the same cells seen from behind, a hair before the back of the face
function frozen(m, b, [kx, ky], keep, inner) {
  const W = b.Wt * kx, Hn = b.Ht * ky; let i0 = W, i1 = -1, j0 = Hn, j1 = -1; const own = new Uint8Array(W * Hn);
  for (let j = 0; j < Hn; j++) for (let i = 0; i < W; i++) if (b.px[(((j / ky) | 0) * b.Wt + ((i / kx) | 0)) * 4 + 3] && keep(i, j)) { own[j * W + i] = 1; if (i < i0) i0 = i; if (i > i1) i1 = i; if (j < j0) j0 = j; if (j > j1) j1 = j; }
  if (i1 < i0) return; const at = (i, j) => add(onto(b, i / W, j / Hn), mul(b.n, inner ? -.0015 : 0)), w = i1 - i0 + 1, h = j1 - j0 + 1, S = v => [0, 1, -1][v >> 1 & 3], P = [at(i0, j0), at(i0, j1 + 1), at(i1 + 1, j1 + 1), at(i1 + 1, j0)];
  const paint = c => { const i = inner ? i1 - Math.floor(c.x) : i0 + Math.floor(c.x), j = j0 + Math.floor(c.y); if (!own[j * W + i]) return {a: false}; if (inner) return inner(i, j); const k = (((j / ky) | 0) * b.Wt + ((i / kx) | 0)) * 4, p = b.px, mt = p[k] & 1 | (p[k + 1] & 1) << 1 | (p[k + 2] & 1) << 2, tu = S(p[k]), tv = S(p[k + 1]), s = mt === M.light ? 1 : 1 + .085 * tv - .04 * tu;
    return {c: [0, 1, 2].map(q => ((p[k + q] & 0xF8) + 3.5) / s), m: mt, tu, tv, w: p[k + 2] >> 1 & 3}; };
  m.f.push({P: inner ? [P[3], P[2], P[1], P[0]] : P, paint, uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: w, H: h, ppb: b.Wt / b.w * kx, two: inner ? false : b.two, i: 0, j: 0, align: 'v', out: .5, cells: [w, h]});
}
// how far every cell of a picture W x Hn lies from the cells of a set (two sweeps)
const far = (W, Hn, of) => { const Z = new Float32Array(W * Hn), g = (i, j) => i < 0 || j < 0 || i >= W || j >= Hn ? 1e6 : Z[j * W + i], R2 = Math.SQRT2; for (let i = 0; i < W * Hn; i++) Z[i] = of(i) ? 0 : 1e6;
  for (let j = 0; j < Hn; j++) for (let i = 0; i < W; i++) Z[j * W + i] = Math.min(Z[j * W + i], g(i - 1, j) + 1, g(i, j - 1) + 1, g(i - 1, j - 1) + R2, g(i + 1, j - 1) + R2); for (let j = Hn - 1; j >= 0; j--) for (let i = W - 1; i >= 0; i--) Z[j * W + i] = Math.min(Z[j * W + i], g(i + 1, j) + 1, g(i, j + 1) + 1, g(i + 1, j + 1) + R2, g(i - 1, j + 1) + R2); return Z; };
// what an outline (edges [x, y, x, y], the inside on their left) encloses, in cells, K to a texel of the size T. F: inside, that is what cannot be reached from the rim of the picture when the slits between two plates are closed (SLIT cells on either side of a wall), and round which the
// walls go at all (the winding number: a true hollow is not inside; only asked for with `whole`). Z: how far a cell lies from the outside, G: how far from a gap, a place of the outline where there is no wall: near a gap the face stands back, or it would be seen through it
function area(L, T, K, whole = true) {
  const s = T / K, X = L.flatMap(q => [q[0], q[2]]), Y = L.flatMap(q => [q[1], q[3]]), x0 = Math.min(...X) - 2 * T, y0 = Math.min(...Y) - 2 * T, nx = Math.ceil((Math.max(...X) + 2 * T - x0) / T), ny = Math.ceil((Math.max(...Y) + 2 * T - y0) / T), W = nx * K, Hn = ny * K, wall = new Uint8Array(W * Hn);
  for (const [p, q, r, t] of L) { const k = Math.ceil(Math.hypot(r - p, t - q) / s * 2) + 1; for (let u = 0; u <= k; u++) wall[Math.floor((q + (t - q) * u / k - y0) / s) * W + Math.floor((p + (r - p) * u / k - x0) / s)] = 1; }
  const D = far(W, Hn, i => wall[i]), out = new Uint8Array(W * Hn), Q = [0]; out[0] = 1; while (Q.length) { const k = Q.pop(), i = k % W; for (const q of [i ? k - 1 : -1, i < W - 1 ? k + 1 : -1, k - W, k + W]) if (q >= 0 && q < W * Hn && !out[q] && D[q] > SLIT) { out[q] = 1; Q.push(q); } }
  const E = far(W, Hn, i => out[i]), F = Uint8Array.from(E, e => (e > SLIT + .5 ? 1 : 0)), box = {F, W, Hn, K, s, x0, y0, at: (x, y) => { const i = Math.floor((x - x0) / s), j = Math.floor((y - y0) / s); return i >= 0 && j >= 0 && i < W && j < Hn && F[j * W + i] === 1; }}; if (!whole) return box;
  const round = (i, j) => { const x = x0 + i * s, y = y0 + j * s; let a = 0; for (const [p, q, r, t] of L) { const ax = p - x, ay = q - y, bx = r - x, by = t - y; a += Math.atan2(ax * by - ay * bx, ax * bx + ay * by); } return a > .5 * Math.PI; };
  // (first the texels, then, in those a wall goes through or beside, their cells)
  const hollow = new Uint8Array(W * Hn); for (let j = 0; j < ny; j++) for (let i = 0; i < nx; i++) { const m = (j * K + (K >> 1)) * W + i * K + (K >> 1); if (E[m] < SLIT + .5 - K) continue; const near = D[m] < K * 1.5, c = near || round((i + .5) * K, (j + .5) * K); for (let b = 0; b < K; b++) for (let a = 0; a < K; a++) { const k = (j * K + b) * W + i * K + a; if (F[k] && !(near ? round(i * K + a + .5, j * K + b + .5) : c)) hollow[k] = 1; } }
  // a chink between two plates, wholly inside: nobody could look into it before the cut either. It is filled, or it would stand in the dark as a little bright ring
  for (let q0 = 0, seen = new Uint8Array(W * Hn); q0 < W * Hn; q0++) if (hollow[q0] && !seen[q0]) { const Q = [q0], own = []; seen[q0] = 1; while (Q.length) { const k = Q.pop(); own.push(k); for (const q of [k - 1, k + 1, k - W, k + W]) if (hollow[q] && !seen[q]) { seen[q] = 1; Q.push(q); } } if (own.length >= CHINK * K * K) for (const k of own) F[k] = 0; }
  const G = i => F[i] && D[i] > 2.5 && (!F[i - 1] || !F[i + 1] || !F[i - W] || !F[i + W]); return {...box, Z: far(W, Hn, i => !F[i]), G: far(W, Hn, G)};
}
// what of the area P is outside in N, the next one below it, where that is more than a wall that leans (WIDE cells and more across): a gap between two plates that comes open there all at once. As much again as WIDE all round, as far as P goes
const opened = (P, N) => { const {F, W, Hn, x0, y0, s} = P, gone = F.map((v, k) => (v && !N.at(x0 + (k % W + .5) * s, y0 + ((k / W | 0) + .5) * s) ? 1 : 0)), In = far(W, Hn, i => !gone[i]); if (!In.some(x => x > WIDE / 2)) return null;
  const C = far(W, Hn, i => In[i] > WIDE / 2), E = F.map((v, k) => (v && C[k] <= WIDE * 1.5 ? 1 : 0)), Z = far(W, Hn, i => !E[i]); return {...P, F: E, Z, G: Z}; };
// one face for every piece of an area that hangs together. tex(Z, G, c) -> texel; c: x, y the texel, t = how deep behind the outline, u = how far along the piece, l = how long it is (texels), n = how large (texels)
function pieced(A, tex, lay) {
  const {F, Z, G, W, Hn, K} = A, seen = new Uint8Array(W * Hn);
  for (let s = 0; s < W * Hn; s++) if (F[s] && !seen[s]) {
    const Q = [s], own = new Set(), box = [W, Hn, -1, -1]; seen[s] = 1; while (Q.length) { const k = Q.pop(), i = k % W, j = k / W | 0; own.add(k); box[0] = Math.min(box[0], i); box[1] = Math.min(box[1], j); box[2] = Math.max(box[2], i); box[3] = Math.max(box[3], j); for (const [a, b] of [[1, 0], [-1, 0], [0, 1], [0, -1]]) { const x = i + a, y = j + b, q = y * W + x; if (x >= 0 && y >= 0 && x < W && y < Hn && F[q] && !seen[q]) { seen[q] = 1; Q.push(q); } } }
    if (own.size < 2 * K * K) continue; let mx = 0, my = 0, xx = 0, xy = 0, yy = 0; for (const k of own) { mx += k % W; my += k / W | 0; } mx /= own.size; my /= own.size; for (const k of own) { const x = k % W - mx, y = (k / W | 0) - my; xx += x * x; xy += x * y; yy += y * y; }
    const w = Math.atan2(2 * xy, xx - yy) / 2, along = k => ((k % W - mx) * Math.cos(w) + ((k / W | 0) - my) * Math.sin(w)) / K; let u0 = 1e9, u1 = -1e9; for (const k of own) { const u = along(k); u0 = Math.min(u0, u); u1 = Math.max(u1, u); }
    lay(box, (i, j) => { const k = j * W + i; return own.has(k) ? tex(Z[k], G[k], {x: i / K | 0, y: j / K | 0, t: Z[k] / K, u: along(k) - u0, l: u1 - u0, n: own.size / K / K}) : {a: false}; });
  }
}
// the face of the cut as it is painted. lip: the bare metal of the gilt disc's cut, not as bright; plate: what is under the lacquer of a plate; core: the flat dark; wall, floor: the lining of a hollow, d = how deep (0 .. 1)
const LINING = [H('#231f2a'), H('#393343'), H('#453f51'), H('#605a6c')], BARE = H('#fbeec4');
const FACE = {lip: () => ({c: dim(BARE, .70), m: M.paper, w: 0}), plate: c => ({c: dim([80, 68, 112], 1 + .10 * (rand(c.x, c.y, 3) - .5)), m: M.lacquer, w: 2}), core: c => ({c: dim(mixc(PAL.ink, PAL.iron, .25 + .5 * vnoise(c.x / 5, c.y / 3, 8)), .92), m: M.iron, w: 3}),
  wall: d => ({c: mixc(LINING[2], LINING[0], d), m: M.cloth, w: 3}),
  floor: c => { const n = c.l < 18 ? 0 : c.l < 24 ? 1 : c.l < 34 ? 2 : 3, g = c.l / (n + 1), r = n ? (c.u + g / 2) % g - g / 2 : 9, on = n && c.u > g / 2 && c.u < c.l - g / 2, k = smooth(0, 3.2, c.t - .4) * (.72 + .28 * vnoise(c.x / 3, c.y / 3, 8)); return {c: on && r > -.9 && r <= .5 ? mixc(LINING[1], LINING[3], smooth(0, 2, c.t)) : on && r > .5 && r < 1.5 ? LINING[0] : mixc(LINING[0], LINING[2], k), m: M.cloth, w: 3}; }};
// The game lights a face by the axis of the model that is nearest to its normal. For a face that lies exactly between two axes the last digit of its corners decides, so its two halves could come out in two shades: before the cut such a face is turned by a quarter of a degree towards the one it has
const firm = m => { const o = mesh(m.ppb); o.f = m.f.map(f => { const n = unit(cross(sub(f.P[1], f.P[0]), sub(f.P[2], f.P[1]))), a = n.map(Math.abs), k = a[0] > Math.max(a[1], a[2]) ? 0 : a[1] >= a[2] ? 1 : 2; if (a[k] - Math.max(...a.filter((_, i) => i !== k)) > .002) return f;
  const q = arc(n, unit(n.map((x, i) => (i === k ? x + .004 * Math.sign(x) : x)))), c = mul(f.P.reduce((x, y) => add(x, y)), .25); return {...f, P: f.P.map(p => add(c, qr(q, sub(p, c))))}; }); return o; };
// -> [the half on the side the normal points away from, the half on its side]
export function cut(m, o, n, {ppb = m.ppb, cap = true, deep = 0, face = FACE} = {}) {
  n = unit(n); const lo = mesh(m.ppb), hi = mesh(m.ppb), e1 = unit(Math.abs(n[1]) < .99 ? cross([0, 1, 0], n) : [1, 0, 0]), e2 = cross(n, e1), flat = p => { const v = sub(p, o); return [dot(v, e1), dot(v, e2)]; }, d = p => dot(sub(p, o), n), near = [];
  for (const f of m.f) {
    const D0 = f.P.map(d), a = Math.min(...D0), c = Math.max(...D0); if (c <= -deep * 1.3) { lo.f.push(f); continue; } if (a >= deep * 1.3) { hi.f.push(f); continue; }
    const b = bakeFace(f); if (!b) continue; const V = f.poly ? f.poly.map(([x, y]) => onto(b, x, y)) : f.P, w = cross(n, b.n), L = len(w); near.push({f, b, V, w: L < .05 ? null : mul(w, 1 / L), lo: c <= 0, hi: a >= 0 && c > 0});
  }
  // the outline of the body in the plane at the height z over `o`
  const outline = z => near.flatMap(({V, w}) => { if (!w) return []; const X = [], L = []; V.forEach((p, i) => { const q = V[(i + 1) % V.length], a = d(p) - z, c = d(q) - z; if (a <= 0 !== c <= 0) X.push(lerp3(p, q, a / (a - c))); }); X.sort((p, q) => dot(sub(p, q), w)); for (let i = 0; i + 1 < X.length; i += 2) L.push([...flat(X[i]), ...flat(X[i + 1])]); return L; });
  // a hollow: which places of a face belong to the skin (just before them the body ends), looked up at a few depths, a hair generously
  const K = Math.max(1, Math.round(1 / ppb / FINE)), T = 1 / ppb, SL = deep ? Array.from({length: 2 * SLICES}, (_, k) => deep * 1.3 * ((k + .5) / SLICES - 1)).map(z => { const L = outline(z); return {z, A: L.length ? area(L, T, K, false) : null}; }) : [];
  for (const q of near) {
    const {f, b, V, w} = q, k = cellsOf(b), W = b.Wt * k[0], Hn = b.Ht * k[1], O = onto(b, 0, 0), dx = mul(b.R, b.w / W), dy = mul(b.Up, -b.h / Hn), row = g => { const a = g(O), x = g(add(O, dx)) - a, y = g(add(O, dy)) - a; return (i, j) => a + (i + .5) * x + (j + .5) * y; }, side = row(d); let skin = () => true, any = false;
    if (!q.lo && !q.hi) { let up = 0, down = 0; for (let j = 0; j < Hn; j++) for (let i = 0; i < W; i++) if (b.px[(((j / k[1]) | 0) * b.Wt + ((i / k[0]) | 0)) * 4 + 3]) { const s = side(i, j); if (s > up) up = s; if (s < down) down = s; } q.lo = up <= CORNER; q.hi = !q.lo && down >= -CORNER; }
    if (deep && w) { const at = row(p => dot(p, w)), s = cross(b.n, w), up = dot(s, n), C = V.map(v => dot(v, w)), c0 = Math.min(...C), N = Math.ceil((Math.max(...C) - c0) / FINE) + 1, nn = unit(sub(b.n, mul(n, dot(b.n, n)))), S = b.two ? [2, 3, -2, -3] : [2, 3];
      const L = SL.map(({z, A}) => Uint8Array.from({length: N}, (_, i) => { const p = add(add(V[0], mul(w, c0 + (i + .5) * FINE - dot(V[0], w))), mul(s, (z - d(V[0])) / up)); return !A || S.some(x => !A.at(...flat(add(p, mul(nn, x * FINE))))) ? 1 : 0; }));
      skin = (i, j, more = 2) => { const x = (side(i, j) / deep / 1.3 + 1) * SLICES - .5, r = clamp(Math.floor(x), 0, SL.length - 2), c = Math.floor((at(i, j) - c0) / FINE); for (const t of [L[r], L[r + 1]]) for (let a = -more; a <= more; a++) if (t[clamp(c + a, 0, N - 1)]) return true; return false; };
      for (let j = 0; j < Hn && !any; j++) for (let i = 0; i < W; i++) if (Math.abs(side(i, j)) < deep + FINE && !skin(i, j)) { any = true; break; } }
    const stays = (i, j) => !any || Math.abs(side(i, j)) >= deep + FINE || skin(i, j);
    if (q.lo && !any) lo.f.push(f); else if (!q.hi) frozen(lo, b, k, (i, j) => side(i, j) <= 0 && stays(i, j)); if (q.hi && !any) hi.f.push(f); else if (!q.lo) frozen(hi, b, k, (i, j) => side(i, j) > 0 && stays(i, j));
    if (deep) for (const [h, g] of [[lo, -1], [hi, 1]]) if (g < 0 ? !q.hi : !q.lo) frozen(h, b, k, (i, j) => { const z = g * side(i, j); return z > 0 && z < deep * 1.25 && skin(i, j, 6); }, (i, j) => face.wall(clamp(Math.abs(side(i, j)) / deep)));
  }
  const L = cap ? outline(0) : []; if (!L.length) return [lo, hi];
  const none = {a: false}, put = (h, A, up, z, tex) => pieced(A, tex, ([i0, j0, i1, j1], at) => { const w = i1 - i0 + 1, hn = j1 - j0 + 1, P = (i, j) => add(add(o, mul(n, z)), add(mul(e1, A.x0 + i * A.s), mul(e2, A.y0 + j * A.s)));
    h.f.push({P: up ? [P(i0, j1 + 1), P(i0, j0), P(i1 + 1, j0), P(i1 + 1, j1 + 1)] : [P(i1 + 1, j1 + 1), P(i1 + 1, j0), P(i0, j0), P(i0, j1 + 1)], paint: c => at(up ? i0 + Math.floor(c.x) : i1 - Math.floor(c.x), j1 - Math.floor(c.y)), uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: w, H: hn, ppb: ppb * K, two: false, i: 0, j: 0, align: 'v', out: .5, cells: [w, hn]}); });
  const A = area(L, T, K), lip = deep ? K / 2 + 1 : K + 1, edge = (Z, G, c) => (Z <= 1 || G <= BACK ? none : Z <= lip && (!deep || c.n > SMALL) ? face.lip(c) : !deep ? face.core(c) : Z <= lip + K ? face.plate(c) : none); put(lo, A, true, -SUNK, edge); put(hi, A, false, SUNK, edge);
  if (deep) for (const [h, g] of [[lo, -1], [hi, 1]]) { const L1 = outline(g * deep), floor = (Z, G, c) => (Z <= 1 ? none : face.floor(c)), B = L1.length ? area(L1, T, K) : null; if (B) put(h, B, g < 0, g * deep, floor);
    // a gap that is shut at the cut and opens further down has no wall above it, and through it one would look out of the armour: there a piece of the lining lies over it
    const S = [{z: 0, A}, ...SL.filter(q => q.A && q.z * g > 0 && q.z * g < deep).sort((p, q) => g * (p.z - q.z)), {A: B}]; for (let i = 0; i + 1 < S.length; i++) { const E = S[i + 1].A && opened(S[i].A, S[i + 1].A); if (E) put(h, E, g < 0, S[i].z, floor); } }
  return [lo, hi];
}

// ==== the hands closed round her ==========================================================================================================================================
// A palm is one great plate and stays it: only the fingers bend, the thumb, and the cuff, which stands plumb on the water. The two hands do not have the same angles, so the fingers pass by each other over her head like those of folded hands.
// (Palms inward and fingers up, the thumbs of the giant behind her can only be at her back: what meets in front of her are the edges of the hands, heel to finger tip.)      thumb and fingers (index to little finger): [yaw, pitch, bends]
const SHELL = {thumb: [32, 14, [0, 14, 10]], l: [[-14, 0, [15, 34, 30]], [-20, 0, [12, 31, 28]], [-27, 0, [9, 27, 24]], [-32, 0, [11, 27, 24]]], r: [[-12, 0, [20, 38, 32]], [-16, 0, [14, 35, 29]], [-22, 0, [12, 32, 28]], [-22, 0, [14, 31, 26]]]};
const way = (yaw, pitch) => [Math.sin(yaw * D) * Math.cos(pitch * D), Math.sin(pitch * D), Math.cos(yaw * D) * Math.cos(pitch * D)], arc = (a, b) => { const q = [...cross(a, b), 1 + dot(a, b)], l = Math.hypot(...q); return q.map(v => v / l); };
const set = (d, [yaw, pitch, bend], palm) => ({...d, dir: way(yaw, pitch), ...(palm ? {palm} : {}), seg: d.seg.map((g, k) => ({...g, bend: bend[k]}))});
// a left hand; plumb: its turn, against which the cuff hangs straight down
const shaped = shape => { SHAPES._ = shape; const p = pieces('_'); delete SHAPES._; return p; };
export const closed = n => ({fingers: FINGERS.map((d, i) => set(d, SHELL[n][i])), thumb: set(THUMB, SHELL.thumb, [-.8, .35, 0])});
function shell(n, plumb) {
  const p = shaped(closed(n));
  const q = arc([0, 0, -1], unit(qr(qc(plumb), [0, -1, 0]))), o = [0, 0, -.44]; p.cuff = p.cuff.map(x => add([0, 0, -.41], qr(q, sub(x, o)))); return mesh(p.hand.ppb).add(...Object.values(p));
}
// between the open hand and `mid` the fingers have a long way; in the slow part of the closing one would see them jump. So there are two shapes on that way, a third and two thirds of it: every number of the one shape mixed with the same number of the other
const between = (a, b, u) => (typeof a === 'number' ? lerp(a, b, u) : Array.isArray(a) ? a.map((x, i) => between(x, b[i], u)) : Object.fromEntries(Object.keys(a).map(k => [k, between(a[k], b[k], u)])));
export const BENT = Object.fromEntries([['bent1', 1 / 3], ['bent2', 2 / 3]].map(([n, u]) => [n, between(SHAPES.open, SHAPES.mid, u)]));
const mirrored = m => { const o = m.mirrored(); o.f.forEach(f => { if (f.poly) f.poly = f.poly.map(([a, b]) => [1 - a, b]); }); return o; }, flip = q => [q[0], -q[1], -q[2], q[3]];
// the left hand upright: phi = how far its palm looks sideways (0: to the back, 90: to her right), lean = the fingers over to the side of the palm, roll = turned in the plane of the palm, the fingers to the side of the thumb
const stand = (phi, lean, roll) => { const Y = [-Math.sin(phi * D), 0, -Math.cos(phi * D)]; return qm(qBasis(cross(Y, [0, 1, 0]), Y, [0, 1, 0]), qa('x', -lean), qa('y', roll)); };

// ==== where they stand while the line goes through them ====================================================================================================================
// From the moment the hands are closed until everything slips: hands and ring exactly here (frame of the clip, her feet at the origin, the water at 0). The hands are a little larger than at rest (P2.ghS is 1.35): in life-size their fingers would go through her hair.
// The ring stands with its rim on the water, leans on the backs of the hands and has sunk over to her left, where its last rope is gone: SAG = how the whole armour is turned then [turn, lean, tilt]. So its horn on that side lies whole below the line. (Upright, the tip of that
// horn would be a piece by itself that has to come down through the air with nothing to hold it.)
const SQ = stand(50, 3, 16.8);
export const SAG = [0, 11, 29], SHUT = {gh_l: {t: [.415, 1.12, .58], q: SQ, s: 1.45}, gh_r: {t: [-.415, 1.12, .58], q: flip(SQ), s: 1.45}, halo: {t: [.25, 1.40, -.68], q: qm(qa(unit([SAG[1], 0, -SAG[2]]), Math.hypot(SAG[1], SAG[2])), qa('x', -4)), s: 1}};
// The plane goes through the eye of the player's lens: so it is one straight line on his picture through all depths, OUT_CUT degrees steep. n points up and to her right: what lies on that side comes down, the way it goes is `slide`; `out` lies in the plane too and points at the lens
const EYE = [0, 2.70, 7.68], MID = [0, 1.32, .75], STEEP = 35 * D, W0 = unit(sub(EYE, MID));
export const CUT = {o: MID, n: unit([-W0[2] * Math.sin(STEEP), W0[2] * Math.cos(STEEP), -W0[1] * Math.cos(STEEP)]), slide: [-Math.cos(STEEP), -Math.sin(STEEP), 0], out: W0};
const into = ({t, q, s}) => [mul(qr(qc(q), sub(CUT.o, t)), 1 / s), qr(qc(q), CUT.n)];

// ==== the broken shaft =======================================================================================================================================================
// It breaks right under the gold ring. Pale wood: long splinters stand in the stump, short ones hang from the ring; as long as the glaive is whole they are hidden, these in the shaft, those in the ring and the grip.
const BREAK = .556, WOOD = [H('#8a6f52'), H('#c8ad86')];
const wood = c => ({c: dim(mixc(...WOOD, clamp(.55 + .9 * (vnoise(c.x * 1.7, c.y / 9, 5) - .5) + .25 * (rand(Math.floor(c.x * 2), 7) - .5))), 1), m: M.cloth, w: 1});
function splinters(m, up, L) {
  const y = d => BREAK + up * d; fan(m, Array.from({length: 8}, (_, i) => { const a = up * (i + .5) * 45 * D; return [Math.sin(a) * .067, y(-.012), Math.cos(a) * .067]; }), [0, up, 0], c => ({c: dim(WOOD[0], .55 + .5 * vnoise(c.x, c.y, 11)), m: M.cloth, w: 2}), 128, {out: 0});
  for (const [x, z, h, w, d, lean] of L) { const P = [[x - w, z - d], [x + w, z - d * .4], [x - w * .2, z + d]].map(([a, b]) => [a, y(-.013), b]), tip = [x + lean, y(h), z * .8], mid = P.map(p => lerp3(p, [x + lean * .3, p[1], z], .22)).map(p => [p[0], y(h * .55), p[2]]);
    for (let i = 0; i < 3; i++) { const a = P[i], b = P[(i + 1) % 3], c = mid[(i + 1) % 3], e = mid[i], out = [a[0] + b[0] - 2 * x, 0, a[2] + b[2] - 2 * z]; for (const Q of [[e, a, b, c], [tip, e, c, tip]]) { const n = cross(sub(Q[1], Q[0]), sub(Q[2], Q[1])); m.quad(dot(n, out) > 0 ? Q : [Q[3], Q[2], Q[1], Q[0]], wood, {ppb: 128, out: .6}); } } }
}

// ==== the torn rope ==========================================================================================================================================================
// The straw rope on the yoke tears beside its knots, first at her right end, then at her left one. What was tied there (the piece of rope behind the tear, the two turns round the beam, the tassel, the strip of paper) falls as one piece: knot_r, knot_l, in the frame of the ring.
// The end that is left slips over the edge of the beam and hangs down before it, its strands opening. Thick straw is stiff: it is drawn plumb for the middle of the turns the ring goes through meanwhile (LEAN: over to her left, degrees), not for each of them.
const TEAR = .80, KNOT = 67, TURNS = 48, STRAW = [[72, 48, 32], [112, 88, 56], [152, 120, 80], [184, 152, 104], [208, 176, 128], [224, 200, 152]], LEAN = {torn1: -7, torn2: 17};
const straw = k => { const q = clamp(Math.round(k * 2) / 2, 0, 5), i = Math.min(4, Math.floor(q)); return {c: mixc(STRAW[i], STRAW[i + 1], q - i), m: M.cloth, w: 2}; };
const soft = f => { const b = bakeFace(f); if (b) for (let i = 0; i < b.px.length; i += 4) if (b.px[i + 3] && ![M.cloth, M.paper].includes(b.px[i] & 1 | (b.px[i + 1] & 1) << 1 | (b.px[i + 2] & 1) << 2)) return false; return true; };
// a line through points, smooth, as so many pieces
const flow = (P, n) => Array.from({length: n + 1}, (_, i) => { const x = i / n * (P.length - 1), k = Math.min(P.length - 2, Math.floor(x)), u = x - k, [a, b, c, d] = [P[Math.max(0, k - 1)], P[k], P[k + 1], P[Math.min(P.length - 1, k + 2)]]; return [0, 1, 2].map(j => b[j] + .5 * u * (c[j] - a[j] + u * (2 * a[j] - 5 * b[j] + 4 * c[j] - d[j] + u * (3 * (b[j] - c[j]) + d[j] - a[j])))); });
// loose straws at a torn end: o the place, t the way on
function wisp(m, o, t, r, seed, n = 8) {
  const u = unit(cross(t, Math.abs(t[1]) < .8 ? [0, 1, 0] : [1, 0, 0])), v = cross(t, u);
  for (let i = 0; i < n; i++) { const a = (i + rand(seed, i)) / n * 2 * Math.PI, out = add(mul(u, Math.cos(a)), mul(v, Math.sin(a))), side = cross(t, out), l = .07 + .10 * rand(seed, i, 2), w = .011, b = add(o, add(mul(out, r * (.25 + .6 * rand(seed, i, 3))), mul(t, -.03))), e = add(b, mul(unit(add(t, mul(out, .15 + .5 * rand(seed, i, 4)))), l + .03));
    m.quad([add(b, mul(side, -w)), add(e, mul(side, -w * .4)), add(e, mul(side, w * .4)), add(b, mul(side, w))], () => straw(2.6 + 2 * rand(seed, i, 5)), {ppb: 96, two: true, W: 1, H: 2, cells: [1, 2]}); }
}
// the end that hangs: two strands wound round each other along the line P (r: the rope's radius)
function dangling(m, P, r, seed) {
  const n = 13, C = flow(P, n), S = [0]; for (let i = 1; i <= n; i++) S.push(S[i - 1] + len(sub(C[i], C[i - 1]))); let U = [0, 0, 1]; const F = C.map((o, i) => { const t = unit(sub(C[Math.min(n, i + 1)], C[Math.max(0, i - 1)])); U = unit(sub(U, mul(t, dot(U, t)))); return {o, t, U, V: cross(t, U)}; });
  for (const q of [0, 1]) { const k = q ? n : n - 2, L = F.slice(0, k + 1).map((f, i) => { const a = (S[i] / r / 4.6 * 360 + q * 180 + seed * 60) * D, open = 1 + 1.0 * smooth(S[n] - .26, S[n], S[i]); return add(f.o, mul(add(mul(f.U, Math.cos(a)), mul(f.V, Math.sin(a))), r * .47 * open)); }), way = unit(sub(L[k], L[k - 1]));
    m.add(tube(L, u => r * .62 * (1 - .22 * smooth(.6, 1, u)), 5, {side: c => { const x = Math.floor(c.u * 15 - 1e-6), z = c.y + rand(x, q, 7) * 11, b = Math.floor(z / 11), f = F.reduce((a, g) => { const l = len(sub(c.p, g.o)); return l < a ? l : a; }, 9), up = clamp(f / r); return straw((x % 3 === 1 ? 2.9 : 4.1) + (rand(x, b * 7 + q, 5) - .5) * 1.1 - (z - b * 11 < 1 ? 1 : 0) - 2.4 * (1 - smooth(.52, .96, up))); }, cap: () => straw(1)}, {ppb: 48, up: [0, 0, 1]}));
    wisp(m, L[k], way, r * .6, seed * 10 + q); }
}
// -> the ring with one end torn, with both, and the two pieces that fall
function ropes(ring) {
  let n = ring.f.length; while (n && soft(ring.f[n - 1])) n--; const rope = ring.f.slice(n), mid = f => mul(f.P.reduce((a, b) => add(a, b)), .25), S = rope.slice(0, -2 * KNOT), K = {l: rope.slice(-2 * KNOT, -KNOT), r: rope.slice(-KNOT)}, sg = {l: 1, r: -1};      // (the rope is the last thing its module lays on the ring, the two knots the last of the rope)
  for (const s of ['l', 'r']) if (K[s].length !== KNOT || K[s].some(f => sg[s] * mid(f)[0] < .7)) throw new Error('raiden_p2_out: the rope of the ring is not built any more as the torn one needs it');
  const line = x => { const L = S.map(mid).filter(p => Math.abs(p[0] - x) < .06); return mul(L.reduce((a, b) => add(a, b), [0, 0, 0]), 1 / L.length); }, off = s => f => sg[s] * mid(f)[0] > TEAR, r = 4.1 / 48;
  const end = (m, s, lean, L) => { const g = sg[s], a = line(g * .66), b = line(g * .76), t = unit(sub(b, a)), p = [Math.sin(lean * D), -Math.cos(lean * D), 0], F = [0, 0, 1], c = add(b, add(mul(t, .07), mul(F, .055))), e = add(c, add(mul(t, .035), add(mul(F, .03), mul(p, .11)))); dangling(m, [a, b, c, e, add(e, mul(p, L * .5)), add(add(e, mul(p, L)), mul(t, -.02))], r, s === 'l' ? 1 : 2); return m; };
  const without = (...L) => { const m = mesh(ring.ppb); m.f = [...ring.f.slice(0, n), ...S.filter(f => !L.some(s => off(s)(f))), ...['l', 'r'].filter(s => !L.includes(s)).flatMap(s => K[s])]; return m; };
  // (the two turns are open where they lay against the beam: off it their faces show both sides)
  const fell = s => { const m = mesh(ring.ppb); m.f = [...S.filter(off(s)), ...K[s].slice(0, TURNS).map(f => ({...f, two: true})), ...K[s].slice(TURNS)]; const a = line(sg[s] * (TEAR + .02)), t = unit(sub(line(sg[s] * .72), line(sg[s] * .84))); wisp(m, a, t, r, s === 'l' ? 41 : 42, 12);
    // the strip of paper hung from the beam: here a thin cord ties it to the end of the rope
    const [p, q] = [...K[s].at(-4).P].sort((a, b) => b[1] - a[1]), e = lerp3(p, q, .5), b = add(line(e[0]), [0, -.6 * r, 0]); for (const w of [[.009, 0, 0], [0, 0, .009]]) m.quad([sub(b, w), sub(e, w), add(e, w), add(b, w)], c => straw(c.y % 3 ? 3.6 : 2.2), {ppb: 48, two: true}); return m; };
  return {torn1: end(without('r'), 'r', LEAN.torn1, .46), torn2: end(end(without('r', 'l'), 'r', LEAN.torn2, .46), 'l', LEAN.torn2, .36), knot_r: fell('r'), knot_l: fell('l')};
}
// where the two knots are in the frame of the ring: about these points the pieces turn when they fall
export const KNOTS = {r: [-1.13, -.42, .40], l: [1.02, -.84, .28]};

// ==== all of them ============================================================================================================================================================
export function models(phase = 2) {
  if (phase !== 2) return {parts: {}};
  const more = {}, glaive = glaives(2).parts.glaive, [stump, blade] = cut(glaive, [0, BREAK, 0], [0, 1, 0], {cap: false}); more.glaive_whole = glaive; more.glaive_stump = stump; more.g_blade = blade;
  //              x     z    how long  half its breadth, depth, how far it leans
  splinters(stump, 1, [[-.018, .024, .30, .020, .018, -.010], [.022, .010, .21, .018, .020, .012], [.004, -.030, .25, .022, .014, .004], [-.030, -.012, .13, .013, .018, -.004], [.014, .036, .11, .017, .010, .004], [.034, -.022, .08, .011, .014, .002]]);
  splinters(blade, -1, [[.010, .030, .12, .020, .016, .006], [-.026, -.004, .17, .017, .020, -.008], [.024, -.018, .09, .018, .016, .006], [-.004, -.036, .07, .018, .011, -.002]]);
  for (const [n, shape] of Object.entries(BENT)) { const p = shaped(shape), l = mesh(p.hand.ppb).add(...Object.values(p)); more['gh_l_' + n] = l; more['gh_r_' + n] = mirrored(l); }
  const hand = {l: firm(shell('l', SQ)), r: mirrored(firm(shell('r', SQ)))}; for (const s of ['l', 'r']) { const [lo, hi] = cut(hand[s], ...into(SHUT['gh_' + s]), {deep: .055}); more[`gh_${s}_shell`] = hand[s]; more[`gh_${s}_shell_lo`] = lo; more[`gh_${s}2`] = hi; }
  const ring = halos(2).parts.halo, {torn1, knot_r, knot_l, ...r} = ropes(ring), torn2 = firm(r.torn2), [lo, hi] = cut(torn2, ...into(SHUT.halo), {deep: .05}); Object.assign(more, {halo_whole: ring, halo_torn1: torn1, halo_torn2: torn2, halo_lo: lo, halo2: hi, knot_r, knot_l});
  return {parts: {}, more};
}
