// The steel of 라이덴's great blade: the same blade at the same size on the giant's naginata (phase 2) and on the great sword (phase 3).
//   sword() -> Mesh: the whole sword, grip, guard, collar and steel (its frame: see below).
//   steel(opts) -> Mesh: the blade alone. Its root is at the origin (y 0, the middle of its width at z 0), +Y = the way to the tip, +Z = the way the cutting edge looks, +X = one flat side.
//   Everything below y .06 is meant to stand in a collar. BL: its measures. facet, tile, through: how its faces are laid; both weapons use them too.
//
// How the blade is built: two lines carry it, the back K (LEAN turns it) and the cutting edge E (WIDTH away from it). The ground bevel is a strip of constant
// width along E, so its inner line R, the ridge, is clean as well. The flat lies between the ridge and the roof of the back; the roof is a strip of two texels
// a side along K that covers the end of the flat. Where the ridge meets the roof (X) one plane a side runs from there to the tip: the point.
// Every facet carries its texel grid along the line that is seen (facet), so no outline shows stairs.
import {mesh, fan, add, sub, mul, dot, cross, unit, len, lerp, clamp, smooth, M, D} from './raiden_kit.mjs';
import {PAL, mixc, dim, vnoise} from './mats.mjs';

export const PPB = 64, TX = 1 / PPB, NEAR = .004;
export const BL = {z0: -.15, L: 2.60, bev: .0905, roof: .030, hr: .030, hb: .0245};              // root, length along the back, width of the bevel and of the roof, half thickness at the ridge and at the roof
export const GROOVE = 1.16;                                                                 // the groove with the sunk gold line ends so high above the root
// a smooth line through [t, value] (monotone cubic): widths and angles along the blade
export function through(P) {
  const n = P.length, h = [], s = [], m = [];
  for (let i = 0; i < n - 1; i++) { h.push(P[i + 1][0] - P[i][0]); s.push((P[i + 1][1] - P[i][1]) / h[i]); }
  m.push(s[0]); for (let i = 1; i < n - 1; i++) m.push(s[i - 1] * s[i] <= 0 ? 0 : 3 * (h[i - 1] + h[i]) / ((2 * h[i] + h[i - 1]) / s[i - 1] + (h[i] + 2 * h[i - 1]) / s[i])); m.push(s[n - 2]);
  return t => { let i = 0; while (i < n - 2 && t > P[i + 1][0]) i++; const u = clamp((t - P[i][0]) / h[i]), a = u * u * (3 - 2 * u), H = h[i]; return P[i][1] * (1 - a) + P[i + 1][1] * a + H * (u * (1 - u) * (1 - u) * m[i] - u * u * (1 - u) * m[i + 1]); };
}

// ---- the lines of the blade ---------------------------------------------------------------------------------------------------------------------------
// a shape: L its length along the back; lean: the way of the back, degrees from upright (- = backwards); width; n: into how many facets the edge and the back are cut
const GREAT = {L: BL.L, lean: [[0, 2], [.12, 5], [.30, 3], [.50, -5], [.70, -14], [.86, -22], [1, -29]], n: [19, 10],
  width: [[0, .300], [.10, .285], [.22, .271], [.38, .306], [.52, .384], [.62, .444], [.68, .460], [.75, .442], [.83, .360], [.90, .240], [.955, .114], [1, 0]]};
const FINE = 1300, on = (L, t) => L[Math.round(clamp(t) * FINE)], at3 = (p, x) => [x, p[1], p[0]];
function lines(shape) {
  const LEAN = through(shape.lean), WIDTH = through(shape.width), LINE = (() => {
    const K = [[BL.z0, 0]], T = []; for (let i = 0; i <= FINE; i++) { const t = i / FINE, a = LEAN(t) * D; T.push([Math.cos(a), -Math.sin(a)]); if (i < FINE) { const b = LEAN((i + .5) / FINE) * D, d = shape.L / FINE; K.push([K[i][0] + Math.sin(b) * d, K[i][1] + Math.cos(b) * d]); } }
    const off = f => K.map((k, i) => { const d = f(i / FINE); return [k[0] + T[i][0] * d, k[1] + T[i][1] * d]; }), E = off(WIDTH);
    const inn = E.map((_, i) => { const a = E[Math.max(0, i - 8)], b = E[Math.min(FINE, i + 8)], u = unit([b[0] - a[0], b[1] - a[1], 0]); return [-u[1], u[0]]; });   // from the edge into the blade
    return {K, F: off(() => BL.roof), G: off(() => BL.roof + 2 * TX), E, inn, R: E.map((e, i) => [e[0] + inn[i][0] * BL.bev, e[1] + inn[i][1] * BL.bev])};
  })();
  // where the ridge meets the roof of the back: [place on the edge line, place on the back line]
  const MEET = (() => { for (let i = FINE; i > 0; i--) { const r = LINE.R[i]; let j = 0, d = 1e9; for (let k = i - 260 > 0 ? i - 260 : 0; k <= FINE; k++) { const q = Math.hypot(LINE.K[k][0] - r[0], LINE.K[k][1] - r[1]); if (q < d) { d = q; j = k; } } const a = LEAN(j / FINE) * D, side = (r[0] - LINE.K[j][0]) * Math.cos(a) - (r[1] - LINE.K[j][1]) * Math.sin(a); if (side >= BL.roof) return [i / FINE, j / FINE]; } })();
  const HR = t => lerp(BL.hr, .022, smooth(MEET[0] - .25, MEET[0], t)), HF = t => lerp(BL.hb, .022, smooth(MEET[1] - .25, MEET[1], t));
  return {LINE, MEET, HR, HF};
}
// stations on a line from 0 to `end` so that every piece turns by the same angle (and none gets too long)
function stations(L, n, end, straight = 14) {
  const N = Math.round(end * FINE), c = [0]; for (let i = 1; i <= N; i++) { const p = L[Math.max(0, i - 6)], q = L[i - 1], r = L[i], s = L[Math.min(FINE, i + 5)], u = Math.atan2(q[0] - p[0], q[1] - p[1]), v = Math.atan2(s[0] - r[0], s[1] - r[1]); c.push(c.at(-1) + (i > 6 ? Math.abs(v - u) / D / 5 : 0) + straight * Math.hypot(r[0] - q[0], r[1] - q[1])); }
  return Array.from({length: n + 1}, (_, k) => (k === n ? end : c.findIndex(x => x >= c.at(-1) * k / n - 1e-9) / FINE));
}
// from the point p of one line straight across (along n) to the line L: [point, t]
function across(p, n, L) {
  let best = null; for (let i = 1; i < L.length; i++) { const a = L[i - 1], b = L[i], c = [-n[1], n[0]], da = (a[0] - p[0]) * c[0] + (a[1] - p[1]) * c[1], db = (b[0] - p[0]) * c[0] + (b[1] - p[1]) * c[1]; if (da * db > 0) continue; const k = da / ((da - db) || 1e-12), q = [lerp(a[0], b[0], k), lerp(a[1], b[1], k)], d = Math.abs((q[0] - p[0]) * n[0] + (q[1] - p[1]) * n[1]); if (!best || d < best[2]) best = [q, (i - 1 + k) / FINE, d]; }
  return best || [L[0], 0, 0];                                             // below the root (inside the collar)
}
// ---- a facet: a flat polygon that contains the line A0-A1; its texels run along that line. B: the two points of the other side, first the one at A1 ---------
// lap: how far it reaches over the line A; far: how far the points of the other side are drawn in (+) or let out (-); both in texels. The joints to the next
// facets are cut half a texel wide where they run askew (loose: at A0's end, at A1's end), so no hole stays between two rows. clip: lines [p, q, a point on the side that stays]; clipIn: how far inside of them (texels).
// lay: how much higher the facet lies at A0's end and at A1's end; so two neighbours that turn hardly at all do not lie in one plane where they overlap
// fine: the cut is made on a grid so many times finer, the painting stays on whole texels: for edges that run askew to the grid and are seen.
// whole: the columns are exactly one texel wide (else they are stretched to fill the facet), so lines go on from facet to facet.
// trim: so many columns at the line A end with it, so that nothing stands out over the bend there.
// The painter gets c.k = the number of the texel column counted from the line A, c.K = how many there are, c.s = the way along A in texels (from s0 on),
// c.d / c.e = the distance from A / from the other side in texels
export function facet(m, A0, A1, B, paint, side, {ppb = PPB, s0 = 0, lap = 0, far = 0, loose = [null, null], clip = [], clipIn = .5, lay = null, fine = 1, whole = false, trim = 0} = {}) {
  const t = 1 / ppb, al = unit(sub(A1, A0)), mid = mul(B.reduce(add, [0, 0, 0]), 1 / B.length); let w = sub(mid, A0); w = unit(sub(w, mul(al, dot(w, al)))); let n = unit(cross(al, w)); if (dot(n, side) < 0) n = mul(n, -1);
  if (lay && (lay[0] || lay[1])) return facet(m, add(A0, mul(n, lay[0])), add(A1, mul(n, lay[1])), [add(B[0], mul(n, lay[1])), add(B[1], mul(n, lay[0]))], paint, side, {ppb, s0, lap, far, loose, clip, clipIn, fine, whole, trim});
  const R = cross(al, n), sg = dot(R, w) > 0 ? 1 : -1, H = len(sub(A1, A0)), flat = p => [dot(sub(p, A0), w), dot(sub(p, A0), al)], o = B.map(flat), b1 = o[0], b0 = o[1];
  // over the line A the joints go on in their own direction, so no wedge opens there
  const P = [[-lap * t, b0[0] > t ? -lap * t * b0[1] / b0[0] : 0], [-lap * t, b1[0] > t ? H - lap * t * (b1[1] - H) / b1[0] : H], ...o.map(([x, y], i) => [Math.max(0, x - (Array.isArray(far) ? far[i] : far) * t), y])];
  loose = loose.map((v, i) => v ?? (Math.abs(P[i][1] - P[3 - i][1]) < .45 * t ? .02 : .55));
  let x1 = Math.max(...P.map(p => p[0])); const x0 = -lap * t, y0 = Math.min(...P.map(p => p[1])), y1 = Math.max(...P.map(p => p[1])); if (x1 - x0 < .15 * t) return m; if (whole) x1 = x0 + Math.ceil((x1 - x0) / t - .02) * t;
  const K = Math.max(1, Math.floor((x1 - x0) * ppb + (ppb > PPB ? .25 : .5))), J = Math.max(1, Math.round((y1 - y0) * ppb)), at = (x, y) => add(A0, add(mul(w, x), mul(al, y))), xl = sg > 0 ? x0 : x1, xr = sg > 0 ? x1 : x0;
  let cut = P.map(([x, y], i) => [x, y + (i === 0 || i === 3 ? -loose[0] : loose[1]) * t]);
  for (const [p, q, s] of clip) { const a = flat(p), b = flat(q), c = flat(s), f = ([x, y]) => (b[0] - a[0]) * (y - a[1]) - (b[1] - a[1]) * (x - a[0]), sn = Math.sign(f(c)), in5 = clipIn * t * Math.hypot(b[0] - a[0], b[1] - a[1]), r = []; cut.forEach((u, i) => { const v = cut[(i + 1) % cut.length], fu = f(u) * sn - in5, fv = f(v) * sn - in5; if (fu >= 0) r.push(u); if (fu * fv < 0) r.push([lerp(u[0], v[0], fu / (fu - fv)), lerp(u[1], v[1], fu / (fu - fv))]); }); cut = r; if (cut.length < 3) return m; }
  const g0 = P[3], g1 = P[2], away = (x, y) => { const e = [g1[0] - g0[0], g1[1] - g0[1]], l = Math.hypot(...e); return l < 1e-6 ? Math.hypot(x - g0[0], y - g0[1]) : Math.abs((x - g0[0]) * e[1] - (y - g0[1]) * e[0]) / l; };
  m.f.push({P: [at(xl, y1), at(xl, y0), at(xr, y0), at(xr, y1)], poly: cut.map(([x, y]) => [(x - xl) / (xr - xl), (y1 - y) / (y1 - y0)]), cells: [K * fine, J * fine], uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: K * fine, H: J * fine, ppb, two: false, i: 0, j: 0, align: 'v', out: 0,
    paint: c => { const i = clamp(Math.floor(c.x / fine), 0, K - 1), k = sg > 0 ? i : K - 1 - i, x = x0 + (k + .5) * (x1 - x0) / K, y = y1 - (Math.floor(c.y / fine) + .5) / J * (y1 - y0); if (k < trim && (y < -.1 * t || y > H + .1 * t)) return {a: false}; return paint({...c, k, K, s: s0 + y * ppb, d: x * ppb, e: away(x, y) * ppb, left: sg > 0}); }});
  return m;
}

// a rectangle with a fixed number of texels; the painter gets the whole numbers X (from X0 on, to the right; or to the left with flip) and Y (from Y0 on, down)
export function tile(m, P, cols, rows, paint, {X0 = 0, Y0 = 0, flip = false, ppb = PPB, fine = 1} = {}) {
  m.f.push({P, cells: [cols * fine, rows * fine], uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: cols * fine, H: rows * fine, ppb, two: false, i: 0, j: 0, align: 'v', out: .5, paint: c => { const i = Math.floor(c.x / fine), j = Math.floor(c.y / fine); return paint({...c, X: X0 + (flip ? cols - 1 - i : i), Y: Y0 + j}); }}); return m;
}
// ---- the steel ----------------------------------------------------------------------------------------------------------------------------------------
const WHITE = [240, 242, 250];
// the grain of forged steel: long quiet streaks along the blade
const streak = (s, k, seed) => (vnoise(s / 34, k / 1.3, seed) - .5) * .13 + (vnoise(s / 48 + k / 40, 3.5, seed + 3) - .5) * .12;
// the temper line: how far the hard steel reaches from the edge (texels, a real number that is never rounded). It is no line of its own: only the border at which the bright steel
// turns to grey, about two texels soft, so it can rise and fall without stairs. Long swells, no two alike
const HAMON = through([[0, 2.4], [22, 3.6], [46, 2.3], [80, 4.0], [104, 2.5], [128, 3.5], [152, 2.3], [186, 4.1], [206, 2.8], [235, 2.4]]);
// the ground edge: white at the cutting line, falling off toward the ridge
const steelBevel = c => {
  const d = c.k + .5, H = HAMON(clamp(c.s, 0, 235)), soft = smooth(H + 1.1, H - 1.1, d), v = .30 + .24 * clamp(1 - d / 6) + .44 * soft * (1 - .07 * d);        // v: 0 dark steel .. .5 steel .. 1 white
  return {c: c.k === 0 ? WHITE : dim(v > .5 ? mixc(PAL.steel, PAL.steel_hi, v * 2 - 1) : mixc(PAL.steel_dk, PAL.steel, v * 2), 1 + streak(c.s, c.d, 11) * .4), m: M.steel, w: Math.min(2, c.k >> 1), tv: 1};
};
// the flat: k counts from the ridge. 0 the ridge itself; 4-8 the groove with the sunk gold line in its floor
const GK = 4, body = (s, e) => .08 + .16 * clamp(s / 150) + .16 * smooth(16, 0, e);                 // darkest behind the ridge, lighter toward the back and toward the point
const steelFlat = c => {
  const g = streak(c.s, c.d, 23), j = c.k - GK, end = GROOVE * PPB - c.s, lip = {c: mixc(PAL.steel_dk, PAL.steel, .62), m: M.steel, w: 1, h: -.2};
  if (c.k === 0) return {c: mixc(PAL.steel_dk, PAL.steel, .62), m: M.steel, w: 2, h: 0};
  if (j >= 0 && j < 5 && end > 0) {
    if (end <= 1 || j === 4) return lip;                                           // its end, cut square, and the side that looks to the light
    if (j === 0) return {c: dim(PAL.iron, .62), m: M.iron, w: 2, h: -1};
    if (j === 2 && end > 3) return {c: dim(mixc(PAL.gold, PAL.gold_hi, .30), 1 + g), m: M.gold, w: 0, h: -1};
    return {c: dim(PAL.iron, .85), m: M.iron, w: 2, h: -1.2};
  }
  return {c: dim(mixc(PAL.steel_dk, PAL.steel, body(c.s, c.e)), 1 + g * .6), m: M.steel, w: 1, h: 0};
};
const steelRoof = c => ({c: dim(mixc(PAL.steel_dk, PAL.steel, c.k === 0 ? 1 : .80), 1 + streak(c.s, c.d, 31) * .4), m: M.steel, w: 1, h: 0});
const steelLip = c => ({c: dim(mixc(PAL.steel_dk, PAL.steel, body(c.s, 0)), 1 + streak(c.s, 0, 23) * .6), m: M.steel, w: 1, h: 0});

// the blade: its root at the origin (y 0, the middle of its width at z 0), the back 2.60 long. Everything below y .06 is meant to stand in a collar
export function steel({bevel = steelBevel, flat = steelFlat, point = steelBevel, roof = steelRoof, lip = steelLip, shape = GREAT} = {}) {
  const {LINE, MEET, HR, HF} = lines(shape), m = mesh(PPB), ts = stations(LINE.E, shape.n[0], MEET[0]), tk = [...stations(LINE.K, shape.n[1], MEET[1]), 1], tip = LINE.K[FINE], pairs = ts.map((t, i) => {
    const e = on(LINE.E, t), r = on(LINE.R, t), n = LINE.inn[Math.round(t * FINE)]; if (i === ts.length - 1) return {e, r, f: r, t, tf: MEET[1]}; const c = across(r, n, LINE.F); return {e, r, f: c[0], t, tf: c[1]}; });
  for (const sx of [1, -1]) {
    const o = [sx, 0, 0], q = (p, x) => at3(p, sx * x), n = ts.length - 1; let s = 0, w = 0;
    for (let i = 0; i < n; i++) { const a = pairs[i], b = pairs[i + 1], ha = HR(a.t), hb = HR(b.t), A0 = q(a.e, 0), A1 = q(b.e, 0), R0 = q(a.r, ha), R1 = q(b.r, hb), dip = i % 2 ? NEAR / 2 : 0;
      facet(m, A0, A1, [R1, R0], bevel, o, {s0: s, loose: [.18, .18], far: -.05, fine: i > n - 13 ? 4 : 1});
      // the flat reaches a hair under the roof; every second one leans in a little toward the back, so two of them never share a plane where they overlap; at the ridge all of them are closed
      const F0 = q(a.f, HF(a.tf) - dip), F1 = q(b.f, i === n - 1 ? hb : HF(b.tf) - dip);
      facet(m, R0, R1, [F1, F0], flat, o, {s0: w, lap: .1, far: i === n - 1 ? 0 : .1, whole: true, trim: 3, loose: [.6, .6], fine: 4}); s += len(sub(A1, A0)) * PPB; w += len(sub(R1, R0)) * PPB; }
    const E = pairs[n], X = q(E.r, HR(E.t)), Tp = q(tip, 0), E0 = q(E.e, 0); facet(m, E0, Tp, [Tp, X], point, o, {s0: s, loose: [.3, 0], fine: 4});
    s = 0; for (let i = 0; i < tk.length - 1; i++) { const a = tk[i], b = tk[i + 1], K0 = q(on(LINE.K, a), 0), K1 = q(on(LINE.K, b), 0), end = i === tk.length - 2, f = t => q(on(LINE.F, t), HF(t) + .003), g = t => q(on(LINE.G, t), HF(t) + .0035);
      facet(m, K0, K1, end ? [Tp, add(X, [sx * .003, 0, 0])] : [f(b), f(a)], roof, o, {s0: s, clip: end ? [[E0, Tp, X]] : [], clipIn: .1, fine: end ? 4 : 1});
      if (!end) facet(m, f(a), f(b), [g(b), g(a)], lip, o, {s0: s, clip: i > tk.length - 5 ? [[q(pairs[n - 1].r, 0), q(E.r, 0), q(LINE.K[0], 0)]] : [], clipIn: 1.1, fine: i > tk.length - 5 ? 4 : 1});   // lies over the end of the flat
      s += len(sub(K1, K0)) * PPB; }
  }
  return m;
}

// ==== the sword that both weapons are: grip, guard, collar and steel (sword) ================================================================================
// Frame: y 0 = the middle of its grip (the place of the hand), +Y = the way to the tip, +Z = the way the cutting edge looks, +X = one flat side.
export const PLACE = .28, GR = {z: .070, x: .055, y0: -.70, y1: .70};                       // the grip: half its depth and width; five places of .28, one for each hand, y 0 is the middle of the third
export const GU = {y: .722, z: .220, x: .200, h: .024, field: .014, rim: .030};             // the guard: middle, half depth, half width, half thickness of the rim and of the field, width of the rim
export const TOP = GU.y + GU.field;                                                         // the upper side of the guard's field: the collars stand on it
const HB = {y1: 1.10, d: .016}, ROOT = 1.04;                                                // the collar of the blade: its top, how far it stands out from the steel; where the root of the blade stands
// an eight-sided piece, flat sides to the front and to the sides. S: {x, z: half width and depth, c: texels a side}. prof: [[how far outside S, y], ...] from the top down;
// rows: the texels of each step. X counts the columns round (with c 3: X 4 = the middle of the +X side, X 16 = of the -X side), Y the rows from the top; part: the number of the step
const OCT = 1 / Math.cos(22.5 * D);
export const GRIP = {x: GR.x, z: GR.z, c: 3}, oct = (S, d, y, i) => { const a = (i + .5) * 45 * D; return [Math.sin(a) * OCT * (S.x + d), y, Math.cos(a) * OCT * (S.z + d)]; };
export function turned(m, S, prof, rows, paint, {bottom = null} = {}) {
  let Y0 = 0; for (let k = 1; k < prof.length; k++) { const [r0, a] = prof[k - 1], [r1, b] = prof[k], y = Y0; for (let i = 0; i < 8; i++) {
    const q = (r, h, j) => oct(S, r, h, i + j), pa = c => paint({...c, part: k - 1});
    if (r0 === r1 || rows[k - 1] > 1) tile(m, [q(r0, a, 0), q(r1, b, 0), q(r1, b, 1), q(r0, a, 1)], S.c, rows[k - 1], pa, {X0: i * S.c, Y0, fine: r0 === r1 ? 1 : 4});
    else { const [R, h, r, g] = r0 > r1 ? [r0, a, r1, b] : [r1, b, r0, a], n = q(r0, 0, 0), e = q(r0, 0, 1); facet(m, q(R, h, 0), q(R, h, 1), [q(r, g, 1), q(r, g, 0)], c => pa({...c, X: i * S.c + c.s, Y: y}), [n[0] + e[0], a - b > .02 ? 0 : r0 < r1 ? 9 : -9, n[2] + e[2]], {loose: [.2, .2], fine: 4}); }   // a sloping step: its texels lie along the outer edge
  } Y0 += rows[k - 1]; }
  if (bottom) { const [r, y] = prof.at(-1); fan(m, Array.from({length: 8}, (_, i) => oct(S, r + .012, y + .004, i)), [0, -1, 0], bottom, PPB, {out: 0}); }
  return m;
}

// ---- gold, lacquer, cord ------------------------------------------------------------------------------------------------------------------------------
export const au = (c, t, {h = 0, w = 1, s = 5} = {}) => { const X = c.X ?? c.x, Y = c.Y ?? c.y, n = 1 + (vnoise(X / 3.1 + (c.p ? c.p[1] * 9 : 0), Y / 2.7, s) - .5) * .20; return {c: dim(t > .5 ? mixc(PAL.gold, PAL.gold_hi, t * 2 - 1) : mixc(PAL.gold_dk, PAL.gold, t * 2), n), m: M.gold, w, h}; };
export const ur = (c, t, {h = 0, w = 0, s = 8} = {}) => { const X = c.X ?? c.x, Y = c.Y ?? c.y, n = 1 + (vnoise(X / 5, Y / 7, s) - .5) * .16; return {c: dim(t > .5 ? mixc(PAL.urushi, PAL.urushi_hi, t * 2 - 1) : mixc(PAL.ink, PAL.urushi, t * 2), n), m: M.lacquer, w, h}; };
// a ring: its outer side and the slopes above and below it; under: only the lower slope (the guard lies on it); short: so much is left out below (over the fist)
export const ring = (m, S, y, h, d, {under = false, short = 0} = {}) => turned(m, S, [...(under ? [[d, y + h / 2]] : [[-.002, y + h / 2 + .002], [d, y + h / 2 - .008]]), [d, y - h / 2 + (short || .008)], ...(short ? [] : [[-.002, y - h / 2 - .002]])], [...(under ? [] : [1]), 2, ...(short ? [] : [1])],
  c => { const p = c.part + (under ? 1 : 0); return au(c, p === 0 ? .92 : p === 2 ? .20 : c.Y === (under ? 0 : 1) ? .67 : .48, {w: p ? 1 : 0}); });
// the grip: two flat cords wound round it the opposite way, one turn to a place, laid over black ray skin. They cross under every ring, which holds them, and on the far side in the middle
// of every place; so each place shows one large diamond of the skin. The cords lie where the hand closes (d 0), the skin lies deeper
const CORD = {w: .098, deep: .008, under: .004};
const skin = c => ({c: dim(PAL.ink, c.X % 3 === 1 ? 1.05 : .86), m: M.lacquer, w: 2, h: 0});
const cordTone = (c, over) => ({c: dim(c.k === 0 ? mixc(PAL.cord_dk, PAL.cord, .92) : c.k >= c.K - 1 ? dim(PAL.cord_dk, .62) : mixc(PAL.cord_dk, PAL.cord, .70), over ? 1 : .88), m: M.cloth, w: 2, h: 0});
function winding(m) {
  const up = CORD.w / 2 * Math.hypot(1, PLACE / (Math.PI * (GR.x + GR.z))), y0 = GR.y0 + .01, y1 = GR.y1 - .01;
  for (const hand of [1, -1]) for (let t = -1; t < 6; t++) for (let i = 0; i < 8; i++) {
    const d = hand > 0 ? 0 : -CORD.under, base = GR.y0 + t * PLACE, k = i, a = base + PLACE * (hand > 0 ? k : 8 - k) / 8, b = base + PLACE * (hand > 0 ? k + 1 : 7 - k) / 8;
    if (Math.min(a, b) + up < y0 || Math.max(a, b) - up > y1) continue;
    const p = (y, j) => oct(GRIP, d, y, j), P = [p(a + up, k), p(b + up, k + 1), p(b - up, k + 1), p(a - up, k)], o = [P[0][0] + P[1][0], 0, P[0][2] + P[1][2]], clip = [];
    if (Math.min(a, b) - up < y0) clip.push([p(y0, k), p(y0, k + 1), p(y0 + 1, k)]); if (Math.max(a, b) + up > y1) clip.push([p(y1, k), p(y1, k + 1), p(y1 - 1, k)]);
    facet(m, P[0], P[1], [P[2], P[3]], c => cordTone(c, hand > 0), o, {loose: [0, 0], fine: 8, clip, clipIn: 0});
  }
}
export function sword() {
  const m = mesh(PPB);
  // ---- the grip: five places, four rings between them, the fifth ring under the guard
  for (let i = 0; i < 8; i++) tile(m, [oct(GRIP, -CORD.deep, GR.y1, i), oct(GRIP, -CORD.deep, GR.y0, i), oct(GRIP, -CORD.deep, GR.y0, i + 1), oct(GRIP, -CORD.deep, GR.y1, i + 1)], 3, 90, skin, {X0: i * 3});
  winding(m);
  for (let i = 0; i < 5; i++) ring(m, GRIP, i === 4 ? .678 : -.42 + i * PLACE, i === 4 ? .044 : .030, .012, {under: i === 4, short: i === 2 ? .008 : 0});
  // ---- the guard: a flat plate with a raised edge
  { const N = 16, sup = (a, e) => Math.sign(a) * Math.pow(Math.abs(a), e), L = Array.from({length: N}, (_, i) => { const a = (i + .5) * 360 / N * D; return [sup(Math.sin(a), .72) * GU.x * 1.0, sup(Math.cos(a), .72) * GU.z]; });
    const mx = Math.max(...L.map(p => p[0])), mz = Math.max(...L.map(p => p[1])); L.forEach(p => { p[0] *= GU.x / mx; p[1] *= GU.z / mz; });
    const ins = d => L.map(([x, z]) => { const l = Math.hypot(x, z); return [x * (1 - d / l), z * (1 - d / l)]; }), In = ins(GU.rim), Fd = ins(.014), y = GU.y;
    const depth = (x, z) => { let d = 1e9; for (let i = 0; i < N; i++) { const a = L[i], b = L[(i + 1) % N], e = [b[0] - a[0], b[1] - a[1]], t = clamp(((x - a[0]) * e[0] + (z - a[1]) * e[1]) / (e[0] * e[0] + e[1] * e[1])); d = Math.min(d, Math.hypot(x - a[0] - e[0] * t, z - a[1] - e[1] * t)); } return d; };
    const field = k => c => { const d = (depth(c.p[0], c.p[2]) - GU.rim) * PPB; return au(c, (d < 1 ? .12 : d < 2 ? .34 : .50) * k); };
    fan(m, Fd.map(([x, z]) => [x, y + GU.field, z]), [0, 1, 0], field(1), PPB, {out: 0}); fan(m, Fd.map(([x, z]) => [x, y - GU.field, z]), [0, -1, 0], field(.8), PPB, {out: 0});
    for (let i = 0; i < N; i++) { const j = (i + 1) % N, p = (Q, k, h) => [Q[k][0], y + h, Q[k][1]], H = GU.field - .0015, O = GU.h, o = [L[i][0] + L[j][0], 0, L[i][1] + L[j][1]];
      facet(m, p(L, i, O), p(L, j, O), [p(In, j, H), p(In, i, H)], c => au(c, c.k ? .62 : .95, {w: c.k ? 1 : 0}), [0, 1, 0], {loose: [.35, .35]}); facet(m, p(L, i, -O), p(L, j, -O), [p(In, j, -H), p(In, i, -H)], c => au(c, c.k ? .40 : .62), [0, -1, 0], {loose: [.35, .35]});
      facet(m, p(L, i, O), p(L, j, O), [p(L, j, -O), p(L, i, -O)], c => au(c, c.k === 0 ? .80 : .50), o); }
  }
  // ---- the collar of the blade: one plain wedge of gold with file strokes, its mouth bright
  { const d = HB.d, y0 = TOP - .003, y1 = HB.y1, rows = Math.round((y1 - y0) * PPB), zr = -BL.z0 - BL.bev, P = [[BL.z0 - d, BL.hb + d], [zr, BL.hr + d], [-BL.z0 + d, .010]], q = (p, s, h) => [p[1] * s, h, p[0]], cols = [0, 1].map(i => Math.round(Math.hypot(P[i + 1][0] - P[i][0], P[i + 1][1] - P[i][1]) * PPB));
    const paint = c => (c.Y === 0 ? au(c, .96, {w: 0, h: .6}) : c.Y === 1 ? au(c, .24) : au(c, c.Y === 4 ? .84 : c.Y === 5 ? .30 : .62));
    for (const s of [1, -1]) { let X = 0; for (let i = 0; i < 2; i++) { const a = P[i], b = P[i + 1], Q = [q(a, s, y1), q(a, s, y0), q(b, s, y0), q(b, s, y1)]; tile(m, s > 0 ? [Q[3], Q[2], Q[1], Q[0]] : Q, cols[i], rows, paint, {X0: X, flip: s > 0}); X += cols[i]; } }
    tile(m, [q(P[0], 1, y1), q(P[0], 1, y0), q(P[0], -1, y0), q(P[0], -1, y1)], 5, rows, c => paint({...c, X: -9})); tile(m, [q(P[2], -1, y1), q(P[2], -1, y0), q(P[2], 1, y0), q(P[2], 1, y1)], 1, rows, c => paint({...c, X: -9}));
    const I = [[BL.z0 + .003, BL.hb - .004], [zr, BL.hr - .003], [-BL.z0 - .004, .001]], r = k => [[0, 1], [1, 1], [2, 1], [2, -1], [1, -1], [0, -1]].map(([i, s]) => (k ? q(I[i], s, y1 + .008) : q(P[i], s, y1))), T = r(0), U = r(1);
    for (let i = 0; i < 6; i++) { const j = (i + 1) % 6; facet(m, T[i], T[j], [U[j], U[i]], c => au(c, .82, {w: 0}), [0, 1, 0], {loose: [.05, .05], fine: 4}); } }
  return m.add(steel().map(p => [p[0], p[1] + ROOT, p[2]]));
}
