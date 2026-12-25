// The modelling kit of 라이덴's armour: free meshes with painted, relief-carrying textures as item models.
//
// Frame of every part ("D-frame", the one an item display uses): +X = her LEFT, +Y = up, +Z = FORWARD, in blocks, the part's joint
// at the origin. It is right-handed; nothing is mirrored between the author's numbers and the game.
//
// A model is a bag of flat faces. Every face becomes one flat element of the item model (from = to in one axis) turned freely
// (the game takes any angles x, y, z about any origin since 1.21.11), with its own cell of the part's texture sheet. Faces that
// are not rectangles are cut out of their rectangle by the alpha of the cell. So any shape made of flat faces can be built:
// curved plates, cones, horns, cords, broken shards.
//
// A painter is a function ctx -> texel. ctx: {u, v} place on the whole patch (0..1, u to the right, v DOWN, seen from outside),
// {x, y} the same in texels, {W, H} the patch in texels, p the point in the part's frame (blocks), n the face's normal, i the
// number of the facet along u, j along v. It returns {c: [r, g, b], m: material, h: height in texels (optional), a: false = hole}.
// From the heights the kit makes the relief: a slope of the surface is kept as a tilt of the texel's normal.
//
// How a texel is written (raiden.glsl reads it): the five upper bits of r, g, b are the colour; bit 0 of r, g, b together the
// material (M below); bits 1-2 of r the tilt to the right (1) or left (2), bits 1-2 of g the tilt up (1) or down (2);
// bits 1-2 of b how worn the surface is (0 polished .. 3 dull).
import fs from 'node:fs';
import zlib from 'node:zlib';

export const M = {cloth: 0, lacquer: 1, gold: 2, steel: 3, light: 4, paper: 5, hair: 6, iron: 7};

// ---- vectors ----------------------------------------------------------------------------------------------------------------
export const add = (a, b) => [a[0] + b[0], a[1] + b[1], a[2] + b[2]];
export const sub = (a, b) => [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
export const mul = (a, k) => [a[0] * k, a[1] * k, a[2] * k];
export const dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
export const cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
export const len = a => Math.hypot(a[0], a[1], a[2]);
export const unit = a => { const l = len(a) || 1e-12; return [a[0] / l, a[1] / l, a[2] / l]; };
export const lerp3 = (a, b, t) => [a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t];
export const D = Math.PI / 180;
export const clamp = (x, a = 0, b = 1) => Math.min(b, Math.max(a, x));
export const lerp = (a, b, t) => a + (b - a) * t;
export const smooth = (a, b, x) => { const t = clamp((x - a) / (b - a)); return t * t * (3 - 2 * t); };
// turn about an axis through the origin (right-handed, degrees)
export function turn(axis, deg) {
  const a = axis === 'x' ? [1, 0, 0] : axis === 'y' ? [0, 1, 0] : axis === 'z' ? [0, 0, 1] : unit(axis), c = Math.cos(deg * D), s = Math.sin(deg * D);
  return p => { const k = dot(a, p) * (1 - c), x = cross(a, p); return [p[0] * c + x[0] * s + a[0] * k, p[1] * c + x[1] * s + a[1] * k, p[2] * c + x[2] * s + a[2] * k]; };
}
export const about = (o, f) => p => add(f(sub(p, o)), o);
export const move = d => p => add(p, d);
export const chain = (...f) => p => f.reduce((q, g) => g(q), p);          // the first one is applied first
export const flipX = p => [-p[0], p[1], p[2]];
// the frame (x, y, z) -> D-frame of something whose +Y points along `y` and whose +Z is as near to `z` as can be
export function frame(o, y, z = [0, 0, 1]) { const Y = unit(y), X = unit(cross(Y, z)), Z = cross(X, Y); return p => [0, 1, 2].map(i => o[i] + X[i] * p[0] + Y[i] * p[1] + Z[i] * p[2]); }
export function rand(...n) { let h = 2166136261; for (const x of n) { let v = Math.round(x * 1000) | 0; for (let k = 0; k < 4; k++) { h ^= v & 255; h = Math.imul(h, 16777619); v >>= 8; } } h ^= h >>> 15; h = Math.imul(h, 2246822519); h ^= h >>> 13; return (h >>> 0) / 4294967296; }

// quaternions [x, y, z, w]; qe: turns about x, then y, then z of the parent (degrees)
export const qa = (axis, deg) => { const a = axis === 'x' ? [1, 0, 0] : axis === 'y' ? [0, 1, 0] : axis === 'z' ? [0, 0, 1] : unit(axis), s = Math.sin(deg * D / 2); return [a[0] * s, a[1] * s, a[2] * s, Math.cos(deg * D / 2)]; };
export const qm = (...Q) => Q.reduce(([a, b, c, d], [e, f, g, h]) => [d * e + a * h + b * g - c * f, d * f - a * g + b * h + c * e, d * g + a * f - b * e + c * h, d * h - a * e - b * f - c * g]);
export const qr = (q, v) => { const u = [q[0], q[1], q[2]], t = mul(cross(u, v), 2); return add(add(v, mul(t, q[3])), cross(u, t)); };
export const qe = ([x, y, z]) => qm(qa('z', z), qa('y', y), qa('x', x));
export function qBasis(X, Y, Z) { const m = X[0] + Y[1] + Z[2]; let q; if (m > 0) { const s = Math.sqrt(m + 1) * 2; q = [(Y[2] - Z[1]) / s, (Z[0] - X[2]) / s, (X[1] - Y[0]) / s, s / 4]; } else if (X[0] > Y[1] && X[0] > Z[2]) { const s = Math.sqrt(1 + X[0] - Y[1] - Z[2]) * 2; q = [s / 4, (Y[0] + X[1]) / s, (Z[0] + X[2]) / s, (Y[2] - Z[1]) / s]; } else if (Y[1] > Z[2]) { const s = Math.sqrt(1 + Y[1] - X[0] - Z[2]) * 2; q = [(Y[0] + X[1]) / s, s / 4, (Z[1] + Y[2]) / s, (Z[0] - X[2]) / s]; } else { const s = Math.sqrt(1 + Z[2] - X[0] - Y[1]) * 2; q = [(Z[0] + X[2]) / s, (Z[1] + Y[2]) / s, s / 4, (X[1] - Y[0]) / s]; } const l = Math.hypot(...q); return q.map(v => v / l); }
// the turn that lays the part's +Y along `y` and its +Z as near to `z` as can be (limbs: use y = the way back to the joint before, they hang along -Y)
export const qAim = (y, z = [0, 0, 1]) => { const Y = unit(y); let X = cross(Y, z); if (len(X) < 1e-4) X = cross(Y, [1, 0, 0]); X = unit(X); return qBasis(X, Y, cross(X, Y)); };

// ---- faces --------------------------------------------------------------------------------------------------------------------
// P: the corners [top left, bottom left, bottom right, top right] seen from OUTSIDE (counter-clockwise). uv: the same corners on the patch.
export class Mesh {
  constructor(ppb = 32) { this.ppb = ppb; this.f = []; }
  quad(P, paint, {uv = [[0, 0], [0, 1], [1, 1], [1, 0]], W, H, ppb = this.ppb, two = false, i = 0, j = 0, align = 'v', out = .5, cells = null} = {}) {
    const w = (len(sub(P[3], P[0])) + len(sub(P[2], P[1]))) / 2, h = (len(sub(P[0], P[1])) + len(sub(P[3], P[2]))) / 2;
    if (w < 1e-4 || h < 1e-4) return this;
    this.f.push({P, paint, uv, W: W ?? w * ppb, H: H ?? h * ppb, ppb, two, i, j, align, out, cells}); return this;
  }
  add(...ms) { for (const m of ms) for (const f of m.f) this.f.push(f); return this; }
  map(fn, mirror = false) {                                                 // a moved copy; mirror = fn turns left into right: the corners change their order
    const o = new Mesh(this.ppb);
    for (const f of this.f) { const P = f.P.map(fn); o.f.push(mirror ? {...f, P: [P[3], P[2], P[1], P[0]], uv: [f.uv[3], f.uv[2], f.uv[1], f.uv[0]]} : {...f, P}); }
    return o;
  }
  mirrored() { return this.map(flipX, true); }
}
export const mesh = ppb => new Mesh(ppb);

// ---- shapes: every one returns a Mesh -------------------------------------------------------------------------------------------------
// paints: one painter, or {front, back, left, right, up, down, side, rim, in, cap ...} with `all` for the rest
const pick = (p, ...k) => { if (typeof p === 'function') return p; for (const n of k) if (p[n] !== undefined) return p[n]; return p.all; };

// a box a..b; chamfer = width of the cut edges (blocks): they catch the light. drop: names of faces left out
export function box(a, b, paint, {ppb = 32, chamfer = 0, drop = [], fn = p => p} = {}) {
  const lo = a.map((x, i) => Math.min(x, b[i])), hi = a.map((x, i) => Math.max(x, b[i])), m = mesh(ppb), c = chamfer, no = n => drop.includes(n);
  const [x0, y0, z0] = lo, [x1, y1, z1] = hi, q = (n, P, o) => { const pt = pick(paint, n, ['up', 'down'].includes(n) ? 'cap' : 'side'); if (!no(n) && pt) m.quad(P.map(fn), pt, o); };
  q('front', [[x0 + c, y1 - c, z1], [x0 + c, y0 + c, z1], [x1 - c, y0 + c, z1], [x1 - c, y1 - c, z1]]);
  q('back', [[x1 - c, y1 - c, z0], [x1 - c, y0 + c, z0], [x0 + c, y0 + c, z0], [x0 + c, y1 - c, z0]]);
  q('left', [[x1, y1 - c, z1 - c], [x1, y0 + c, z1 - c], [x1, y0 + c, z0 + c], [x1, y1 - c, z0 + c]]);
  q('right', [[x0, y1 - c, z0 + c], [x0, y0 + c, z0 + c], [x0, y0 + c, z1 - c], [x0, y1 - c, z1 - c]]);
  q('up', [[x0 + c, y1, z0 + c], [x0 + c, y1, z1 - c], [x1 - c, y1, z1 - c], [x1 - c, y1, z0 + c]]);
  q('down', [[x0 + c, y0, z1 - c], [x0 + c, y0, z0 + c], [x1 - c, y0, z0 + c], [x1 - c, y0, z1 - c]]);
  if (c > 0) {
    const e = pick(paint, 'edge', 'side'), Q = (P, o) => m.quad(P.map(fn), e, o);
    const ok = (...n) => !n.some(no);
    // the four upright ones, the four at the top, the four at the bottom
    if (ok('front', 'left')) Q([[x1 - c, y1 - c, z1], [x1 - c, y0 + c, z1], [x1, y0 + c, z1 - c], [x1, y1 - c, z1 - c]]);
    if (ok('front', 'right')) Q([[x0, y1 - c, z1 - c], [x0, y0 + c, z1 - c], [x0 + c, y0 + c, z1], [x0 + c, y1 - c, z1]]);
    if (ok('back', 'left')) Q([[x1, y1 - c, z0 + c], [x1, y0 + c, z0 + c], [x1 - c, y0 + c, z0], [x1 - c, y1 - c, z0]]);
    if (ok('back', 'right')) Q([[x0 + c, y1 - c, z0], [x0 + c, y0 + c, z0], [x0, y0 + c, z0 + c], [x0, y1 - c, z0 + c]]);
    if (ok('up', 'front')) Q([[x0 + c, y1, z1 - c], [x0 + c, y1 - c, z1], [x1 - c, y1 - c, z1], [x1 - c, y1, z1 - c]]);
    if (ok('up', 'back')) Q([[x1 - c, y1, z0 + c], [x1 - c, y1 - c, z0], [x0 + c, y1 - c, z0], [x0 + c, y1, z0 + c]]);
    if (ok('up', 'left')) Q([[x1 - c, y1, z1 - c], [x1, y1 - c, z1 - c], [x1, y1 - c, z0 + c], [x1 - c, y1, z0 + c]]);
    if (ok('up', 'right')) Q([[x0 + c, y1, z0 + c], [x0, y1 - c, z0 + c], [x0, y1 - c, z1 - c], [x0 + c, y1, z1 - c]]);
    if (ok('down', 'front')) Q([[x0 + c, y0 + c, z1], [x0 + c, y0, z1 - c], [x1 - c, y0, z1 - c], [x1 - c, y0 + c, z1]]);
    if (ok('down', 'back')) Q([[x1 - c, y0 + c, z0], [x1 - c, y0, z0 + c], [x0 + c, y0, z0 + c], [x0 + c, y0 + c, z0]]);
    if (ok('down', 'left')) Q([[x1, y0 + c, z1 - c], [x1 - c, y0, z1 - c], [x1 - c, y0, z0 + c], [x1, y0 + c, z0 + c]]);
    if (ok('down', 'right')) Q([[x0, y0 + c, z0 + c], [x0 + c, y0, z0 + c], [x0 + c, y0, z1 - c], [x0, y0 + c, z1 - c]]);
  }
  return m;
}

// a flat polygon (any outline without holes) with normal n: one cell cut out by its alpha. up: which way is up in the picture
export function fan(m, pts, n, paint, ppb = 32, {up = Math.abs(n[1]) > .9 ? [0, 0, -Math.sign(n[1])] : [0, 1, 0], two = false, out = .5} = {}) {
  n = unit(n); const Up = unit(sub(up, mul(n, dot(up, n)))), R = cross(Up, n), o = pts[0], q = pts.map(p => [dot(sub(p, o), R), dot(sub(p, o), Up)]);
  const x0 = Math.min(...q.map(a => a[0])), x1 = Math.max(...q.map(a => a[0])), y0 = Math.min(...q.map(a => a[1])), y1 = Math.max(...q.map(a => a[1])), at = (x, y) => add(o, add(mul(R, x), mul(Up, y)));
  m.f.push({P: [at(x0, y1), at(x0, y0), at(x1, y0), at(x1, y1)], poly: q.map(([x, y]) => [(x - x0) / ((x1 - x0) || 1), (y1 - y) / ((y1 - y0) || 1)]), paint, uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: (x1 - x0) * ppb, H: (y1 - y0) * ppb, ppb, two, i: 0, j: 0, align: 'v', out});
  return m;
}
// a tube along a line of points; r: a number or t -> radius or [across, along the second way]; n sides; taper to a point with r -> 0. ends: caps
export function tube(pts, r, n, paint, {ppb = 32, up = [0, 0, 1], ends = true, spin = 0, W, shape} = {}) {
  const k = pts.length, R = typeof r === 'function' ? r : () => r, F = []; let U0 = null; const Ls = [0]; for (let i = 1; i < k; i++) Ls.push(Ls[i - 1] + len(sub(pts[i], pts[i - 1]))); const all = Ls[k - 1];
  for (let i = 0; i < k; i++) { const t = unit(sub(pts[Math.min(k - 1, i + 1)], pts[Math.max(0, i - 1)])); let u = U0 || up; u = sub(u, mul(t, dot(u, t))); if (len(u) < 1e-3) u = sub([1, 0, 0], mul(t, t[0])); U0 = unit(u); F.push([pts[i], unit(cross(U0, t)), U0]); }
  const ring = i => { const q = R(Ls[i] / all), [a, b] = Array.isArray(q) ? q : [q, q], [o, X, Y] = F[i]; return Array.from({length: n + 1}, (_, s) => { const w = shape ? shape[s % n] : [Math.sin((s / n * 360 + spin) * D), Math.cos((s / n * 360 + spin) * D)]; return add(o, add(mul(X, w[0] * a), mul(Y, w[1] * b))); }); };
  const G = pts.map((_, i) => ring(i)), m = mesh(ppb), circ = Math.max(...G.map(g => g.reduce((s, p, i) => (i ? s + len(sub(p, g[i - 1])) : 0), 0))) * ppb;
  // seen from outside with the line running DOWN the picture (v), the ring runs to the left: so u is turned
  for (let i = 0; i < k - 1; i++) for (let s = 0; s < n; s++) {
    const A = G[i][s], B = G[i][s + 1], C = G[i + 1][s + 1], E = G[i + 1][s], u0 = s / n, u1 = (s + 1) / n, v0 = Ls[i] / all, v1 = Ls[i + 1] / all;
    const nn = cross(sub(E, A), sub(B, A)), c = sub(mul(add(add(A, B), add(C, E)), .25), lerp3(pts[i], pts[i + 1], .5));
    m.quad(dot(nn, c) > 0 ? [B, C, E, A].reverse().map((_, q) => [A, E, C, B][q]) : [B, C, E, A], pick(paint, 'side', 'front'), {uv: dot(nn, c) > 0 ? [[u0, v0], [u0, v1], [u1, v1], [u1, v0]] : [[u1, v0], [u1, v1], [u0, v1], [u0, v0]], W: W ?? circ, H: all * ppb, i: s, j: i, out: .5});
  }
  if (ends && pick(paint, 'cap')) for (const i of [0, k - 1]) { const q = R(i ? 1 : 0), a = Array.isArray(q) ? Math.max(...q) : q; if (a > .004) { const t = mul(unit(sub(pts[i], pts[i ? i - 1 : 1])), 1); fan(m, G[i].slice(0, n), t, pick(paint, 'cap'), ppb); } }
  return m;
}
// ---- baking: cells, sheets, elements --------------------------------------------------------------------------------------------------------------
// the place (u, v) of the point (a, b) in the quad with corners q[4] (2D) and values w[4]: inverse bilinear
function inverse(q, a, b) {
  const [A, B, C, E] = q, e = [E[0] - A[0], E[1] - A[1]], f = [B[0] - A[0], B[1] - A[1]], g = [A[0] - E[0] + C[0] - B[0], A[1] - E[1] + C[1] - B[1]], h = [a - A[0], b - A[1]], X = (p, r) => p[0] * r[1] - p[1] * r[0];
  const k2 = X(g, f), k1 = X(e, f) + X(h, g), k0 = X(h, e); let v;
  if (Math.abs(k2) < 1e-9) v = -k0 / (k1 || 1e-12); else { const w = Math.sqrt(Math.max(0, k1 * k1 - 4 * k0 * k2)), v1 = (-k1 - w) / (2 * k2), v2 = (-k1 + w) / (2 * k2), far = x => Math.max(0, -x, x - 1); v = far(v1) < far(v2) ? v1 : v2; }
  const dx = e[0] + g[0] * v, dy = e[1] + g[1] * v, u = Math.abs(dx) > Math.abs(dy) ? (h[0] - f[0] * v) / (dx || 1e-12) : (h[1] - f[1] * v) / (dy || 1e-12); return [u, v];
}
const inPoly = (P, x, y) => { let c = false; for (let i = 0, j = P.length - 1; i < P.length; j = i++) if ((P[i][1] > y) !== (P[j][1] > y) && x < (P[j][0] - P[i][0]) * (y - P[i][1]) / (P[j][1] - P[i][1]) + P[i][0]) c = !c; return c; };
const dPoly = (P, x, y) => { let d = 1e9; for (let i = 0, j = P.length - 1; i < P.length; j = i++) { const ax = P[j][0], ay = P[j][1], bx = P[i][0] - ax, by = P[i][1] - ay, t = clamp(((x - ax) * bx + (y - ay) * by) / (bx * bx + by * by || 1e-12)); d = Math.min(d, Math.hypot(x - ax - bx * t, y - ay - by * t)); } return inPoly(P, x, y) ? -d : d; };
const enc = (c, m, tu, tv, w) => { const q = x => clamp(Math.round(x), 0, 255) & 0xF8, s = t => (t > 0 ? 1 : t < 0 ? 2 : 0); return [q(c[0]) | s(tu) << 1 | (m & 1), q(c[1]) | s(tv) << 1 | (m >> 1 & 1), q(c[2]) | (w & 3) << 1 | (m >> 2 & 1), 255]; };

export function bakeFace(f) {
  const [A, B, C, E] = f.P, n = unit(cross(sub(C, A), sub(E, B)));                                        // outward
  let Up, R;
  if (f.align === 'h') { R = unit(add(unit(sub(E, A)), unit(sub(C, B)))); R = unit(sub(R, mul(n, dot(R, n)))); Up = cross(n, R); } else { Up = unit(add(unit(sub(A, B)), unit(sub(E, C)))); Up = unit(sub(Up, mul(n, dot(Up, n)))); R = cross(Up, n); }
  const o = mul(add(add(A, B), add(C, E)), .25), q = f.P.map(p => [dot(sub(p, o), R), dot(sub(p, o), Up)]), off = Math.max(...f.P.map(p => Math.abs(dot(sub(p, o), n))));
  const x0 = Math.min(...q.map(a => a[0])), x1 = Math.max(...q.map(a => a[0])), y0 = Math.min(...q.map(a => a[1])), y1 = Math.max(...q.map(a => a[1])), w = x1 - x0, h = y1 - y0;
  const [Wt, Ht] = f.cells || [Math.max(1, Math.ceil(w * f.ppb - .2)), Math.max(1, Math.ceil(h * f.ppb - .2))], px = w / Wt, py = h / Ht;
  const rect = q.every(([a, b]) => (Math.abs(a - x0) < 1e-4 || Math.abs(a - x1) < 1e-4) && (Math.abs(b - y0) < 1e-4 || Math.abs(b - y1) < 1e-4));
  const cut = f.poly ? f.poly.map(([a, b]) => [a * Wt, b * Ht]) : rect ? null : q.map(([a, b]) => [(a - x0) / px, (y1 - b) / py]);
  const cache = new Map(), T = (i, j) => {
    const key = i * 4096 + j; if (cache.has(key)) return cache.get(key);
    const a = x0 + (i + .5) * px, b = y1 - (j + .5) * py, [s, t] = inverse(q, a, b), U = f.uv, lin = k => (1 - t) * ((1 - s) * U[0][k] + s * U[3][k]) + t * ((1 - s) * U[1][k] + s * U[2][k]);
    const u = lin(0), v = lin(1), r = f.paint({u, v, x: u * f.W, y: v * f.H, W: f.W, H: f.H, p: add(o, add(mul(R, a), mul(Up, b))), n, i: f.i, j: f.j, ppb: f.ppb}); cache.set(key, r); return r; };
  const out = Buffer.alloc(Wt * Ht * 4); let any = false;
  for (let j = 0; j < Ht; j++) for (let i = 0; i < Wt; i++) {
    if (cut && dPoly(cut, i + .5, j + .5) > f.out) continue;
    const t = T(i, j); if (!t || t.a === false) continue; any = true;
    let tu = t.tu ?? 0, tv = t.tv ?? 0;
    if (t.h !== undefined) { const H = (a, b) => { const z = T(a, b); return z && z.a !== false && z.h !== undefined ? z.h : t.h; }, dx = H(i + 1, j) - H(i - 1, j), dy = H(i, j + 1) - H(i, j - 1), k = t.k ?? .55; tu = dx > k ? -1 : dx < -k ? 1 : 0; tv = dy > k ? 1 : dy < -k ? -1 : 0; }
    // a little of the relief is painted in, so it reads in flat light too
    const s = t.m === M.light ? 1 : 1 + .085 * tv - .04 * tu; out.set(enc([t.c[0] * s, t.c[1] * s, t.c[2] * s], t.m ?? 0, tu, tv, t.w ?? 0), (j * Wt + i) * 4);
  }
  return any ? {o, R, Up, n, w, h, cx: (x0 + x1) / 2, cy: (y0 + y1) / 2, Wt, Ht, px: out, two: f.two, off} : null;
}
const r4 = v => { const x = Math.round(v * 1e4) / 1e4; return x === 0 ? 0 : x; };
// model: name of the sheet's texture id. parts: {name: {mesh, scale}} -> {name: model json}, sheet {w, h, px}
export function bakeParts(parts, tex, {width = 512, tint = true} = {}) {
  const cells = [], uniq = new Map(), rec = {}; let worst = 0;
  for (const [name, {mesh: m, scale = 1}] of Object.entries(parts)) {
    rec[name] = {scale, faces: []};
    for (const f of m.f) { const b = bakeFace(f); if (!b) continue; worst = Math.max(worst, b.off); const key = b.Wt + ':' + b.px.toString('latin1'); let k = uniq.get(key); if (k === undefined) { k = cells.length; uniq.set(key, k); cells.push({w: b.Wt, h: b.Ht, px: b.px}); } rec[name].faces.push([b, k]); }
  }
  const order = cells.map((_, i) => i).sort((a, b) => cells[b].h - cells[a].h || cells[b].w - cells[a].w); let x = 0, y = 0, row = 0;
  while (cells.some(c => c.w + 2 > width)) width *= 2;
  for (const i of order) { const c = cells[i]; if (x + c.w + 2 > width) { x = 0; y += row; row = 0; } c.x = x + 1; c.y = y + 1; x += c.w + 2; row = Math.max(row, c.h + 2); }
  let height = 16; while (height < y + row) height += 16; const S = Buffer.alloc(width * height * 4);
  for (const c of cells) for (let j = -1; j <= c.h; j++) for (let i = -1; i <= c.w; i++) { const a = clamp(i, 0, c.w - 1), b = clamp(j, 0, c.h - 1), s = (b * c.w + a) * 4, d = ((c.y + j) * width + c.x + i) * 4; c.px.copy(S, d, s, s + 4); }
  const models = {};
  for (const [name, {scale, faces}] of Object.entries(rec)) {
    const els = [], K = 16 / scale, md = v => [-v[0], v[1], -v[2]];
    for (const [b, k] of faces) {
      const c = cells[k], ctr = add(b.o, add(mul(b.R, b.cx), mul(b.Up, b.cy))), O = [8 - ctr[0] * K, 8 + ctr[1] * K, 8 - ctr[2] * K].map(r4), hw = b.w / 2 * K, hh = b.h / 2 * K;
      const r = md(b.R), u = md(b.Up), nn = md(b.n), X = mul(r, -1), Z = mul(nn, -1);                         // columns of the turn: e_x -> -r, e_y -> u, e_z -> -n
      const by = Math.asin(clamp(-X[2], -1, 1)), cb = Math.cos(by); let ax, az; if (cb > 1e-5) { ax = Math.atan2(u[2], Z[2]); az = Math.atan2(X[1], X[0]); } else { az = 0; ax = X[2] < 0 ? Math.atan2(u[0], u[1]) : Math.atan2(-u[0], u[1]); }
      const from = [O[0] - hw, O[1] - hh, O[2]].map(r4), to = [O[0] + hw, O[1] + hh, O[2]].map(r4); if ([...from, ...to].some(v => v < -16 || v > 32)) throw new Error(`${name}: a face reaches ${[...from, ...to].map(v => v.toFixed(1))} (outside -16..32: raise the part's scale, now ${scale})`);
      const uv = [c.x / width * 16, c.y / height * 16, (c.x + c.w) / width * 16, (c.y + c.h) / height * 16].map(v => Math.round(v * 1e6) / 1e6), t = tint ? {tintindex: 0} : {}, el = {from, to, faces: {north: {uv, texture: '#0', ...t}}};
      if (b.two) el.faces.south = {uv: [uv[2], uv[1], uv[0], uv[3]], texture: '#0', ...t};
      const rot = {x: r4(ax / D), y: r4(by / D), z: r4(az / D)}; if (rot.x || rot.y || rot.z) el.rotation = {origin: O, ...rot}; els.push(el);
    }
    models[name] = {textures: {0: tex, particle: tex}, elements: els};
  }
  return {models, sheet: {w: width, h: height, px: S}, cells: cells.length, faces: Object.values(rec).reduce((a, r) => a + r.faces.length, 0), worst};
}

// ---- png --------------------------------------------------------------------------------------------------------------------------------------------
const CRC = (() => { const t = new Uint32Array(256); for (let n = 0; n < 256; n++) { let c = n; for (let k = 0; k < 8; k++) c = c & 1 ? 0xEDB88320 ^ (c >>> 1) : c >>> 1; t[n] = c >>> 0; } return b => { let c = 0xFFFFFFFF; for (const x of b) c = t[(c ^ x) & 255] ^ (c >>> 8); return (c ^ 0xFFFFFFFF) >>> 0; }; })();
export function png(w, h, px) {
  const ck = (t, d) => { const b = Buffer.alloc(12 + d.length); b.writeUInt32BE(d.length, 0); b.write(t, 4, 'latin1'); d.copy(b, 8); b.writeUInt32BE(CRC(b.subarray(4, 8 + d.length)), 8 + d.length); return b; };
  const raw = Buffer.alloc((w * 4 + 1) * h); for (let y = 0; y < h; y++) px.copy(raw, y * (w * 4 + 1) + 1, y * w * 4, (y + 1) * w * 4);
  const hd = Buffer.alloc(13); hd.writeUInt32BE(w, 0); hd.writeUInt32BE(h, 4); hd[8] = 8; hd[9] = 6; return Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), ck('IHDR', hd), ck('IDAT', zlib.deflateSync(raw, {level: 9})), ck('IEND', Buffer.alloc(0))]);
}
// reads a PNG file of 8 bits (RGB, RGBA, grey, palette) -> {w, h, px: RGBA}
export function readPng(file) {
  const b = fs.readFileSync(file); let p = 8, w = 0, h = 0, type = 6, pal = null, clear = null; const data = [];
  while (p < b.length) { const n = b.readUInt32BE(p), t = b.toString('latin1', p + 4, p + 8), d = b.subarray(p + 8, p + 8 + n); p += n + 12;
    if (t === 'IHDR') { w = d.readUInt32BE(0); h = d.readUInt32BE(4); type = d[9]; if (d[8] !== 8 || d[12]) throw new Error(file + ': only 8 bits, not interlaced'); } else if (t === 'PLTE') pal = d; else if (t === 'tRNS') clear = d; else if (t === 'IDAT') data.push(d); }
  const raw = zlib.inflateSync(Buffer.concat(data)), k = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[type], row = w * k, px = new Uint8Array(w * h * 4), cur = new Uint8Array(row * h);
  for (let y = 0; y < h; y++) { const f = raw[y * (row + 1)]; for (let x = 0; x < row; x++) {
    const v = raw[y * (row + 1) + 1 + x], a = x >= k ? cur[y * row + x - k] : 0, u = y ? cur[(y - 1) * row + x] : 0, c = x >= k && y ? cur[(y - 1) * row + x - k] : 0, e = a + u - c, pa = Math.abs(e - a), pb = Math.abs(e - u), pc = Math.abs(e - c);
    cur[y * row + x] = v + (f === 1 ? a : f === 2 ? u : f === 3 ? a + u >> 1 : f === 4 ? (pa <= pb && pa <= pc ? a : pb <= pc ? u : c) : 0); } }
  for (let i = 0; i < w * h; i++) { const s = cur.subarray(i * k, i * k + k); px.set(type === 6 ? s : type === 2 ? [s[0], s[1], s[2], 255] : type === 3 ? [pal[s[0] * 3], pal[s[0] * 3 + 1], pal[s[0] * 3 + 2], clear && s[0] < clear.length ? clear[s[0]] : 255] : [s[0], s[0], s[0], type === 4 ? s[1] : 255], i * 4); }
  return {w, h, px};
}
