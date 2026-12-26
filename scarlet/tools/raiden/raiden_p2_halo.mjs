// 라이덴, phase 2: what hangs behind her. halo = the ring with its crescent horns, the yoke that carries the four great arms and the straw rope on it; disc = the
// turning mirror in the ring; drums = the five thunder drums. Frame of all three: the ring's centre, +X her left, +Y up, +Z to the front (blocks).
//
// Everything here is drawn at TX texels per block. A face is laid so that its texels run along its visible edge (Q, `along`), and turned bodies are cut into
// facets with whole patterns (hoop), so the tacks and the thunder fret stay whole and no edge is a staircase.
// The sockets take their places from the rig (P2.gS, P2.ra): move a root there and the yoke follows.
import {mesh, add, sub, mul, dot, cross, unit, len, lerp, lerp3, clamp, smooth, rand, turn, chain, move, flipX, D, M} from './raiden_kit.mjs';
import {PAL, mixc, vnoise} from './mats.mjs';
import {P2} from './raiden_rig.mjs';

const TX = 48, T = 1 / TX;
// ---- colours: ramps from dark to light, a painter names a step ------------------------------------------------------------------------------------------
const H = s => [1, 3, 5].map(i => parseInt(s.slice(i, i + 2), 16));
const RAMP = {
  fuji: [H('#473a60'), PAL.fuji_dk, H('#85769f'), PAL.fuji, H('#afa1cc'), PAL.fuji_hi, PAL.fuji_lt],
  urushi: [PAL.ink, PAL.night, PAL.urushi, H('#3d305a'), PAL.urushi_hi, H('#6c5b93')],
  gold: [H('#38280f'), PAL.gold_dk, H('#84643a'), PAL.gold, H('#c3a063'), PAL.gold_hi, H('#efdaa2')],
  rope: [[72, 48, 32], [112, 88, 56], [152, 120, 80], [184, 152, 104], [208, 176, 128], [224, 200, 152]],
  skin: [H('#7d6a4e'), H('#a8916d'), H('#c8b48f'), H('#dccba9'), H('#e9dcc1')],
  iron: [H('#17141f'), PAL.iron, H('#38323f'), PAL.iron_hi],
  cord: [H('#331220'), PAL.cord_dk, PAL.cord, PAL.cord_hi],
};
const tone = (R, k) => { const q = clamp(Math.round(k * 2) / 2, 0, R.length - 1), i = Math.min(R.length - 2, Math.floor(q)); return mixc(R[i], R[i + 1], q - i); };
// step k of a ramp with a slow, calm change over the piece (c.s along it, c.t across, in texels)
const stuff = (name, m, wear) => (c, k, {h = 0, w = wear, amp = .45, lx = 9, ly = 4, seed = 1} = {}) => ({c: tone(RAMP[name], k + (amp ? (vnoise(c.s / lx, c.t / ly, seed) - .5) * 2 * amp : 0)), m, w, h});
const F = stuff('fuji', M.lacquer, 2), U = stuff('urushi', M.lacquer, 1), G = stuff('gold', M.gold, 1), R = stuff('rope', M.cloth, 2), L = stuff('skin', M.paper, 2), I = stuff('iron', M.iron, 1), C = stuff('cord', M.cloth, 2);

// ---- faces ------------------------------------------------------------------------------------------------------------------------------------------------
// a face with corners [top left, bottom left, bottom right, top right] seen from outside; its texels run along one edge ('l' 'r' 't' 'b') or between the left
// and the right one. The painter gets X, Y (the texel of the cell from the top left), Wt, Ht, s (along the piece) and t (across it) in texels, i, j
function Q(m, [A, B, C1, E], paint, {along = null, two = false, out = .5, cw, ch, s0, s1, v0, v1, fine = 1, ppb = TX, ...info} = {}) {
  const n = unit(cross(sub(C1, A), sub(E, B))), flat = v => unit(sub(v, mul(n, dot(v, n)))); let Up, Rt;
  if (along === 't' || along === 'b') { Rt = flat(along === 't' ? sub(E, A) : sub(C1, B)); Up = cross(n, Rt); }
  else { Up = flat(along === 'l' ? sub(A, B) : along === 'r' ? sub(E, C1) : add(unit(sub(A, B)), unit(sub(E, C1)))); Rt = cross(Up, n); }
  const o = mul(add(add(A, B), add(C1, E)), .25), q = [A, B, C1, E].map(p => [dot(sub(p, o), Rt), dot(sub(p, o), Up)]), xs = q.map(a => a[0]), ys = q.map(a => a[1]);
  const x0 = Math.min(...xs), x1 = Math.max(...xs), y0 = Math.min(...ys), y1 = Math.max(...ys), w = x1 - x0, h = y1 - y0; if (!(w > 1e-4 && h > 1e-4)) return m;
  const Wt = cw ?? Math.max(1, Math.round(w * ppb)), Ht = ch ?? Math.max(1, Math.round(h * ppb)), at = (x, y) => add(o, add(mul(Rt, x), mul(Up, y)));
  const rect = q.every(([a, b]) => (Math.abs(a - x0) < 2e-4 || Math.abs(a - x1) < 2e-4) && (Math.abs(b - y0) < 2e-4 || Math.abs(b - y1) < 2e-4));
  // across the piece the painter never gets a texel outside the cell (the relief asks for the neighbours), along it the pattern goes on.
  // fine: so many cells to a texel across the picture, they keep the slanting ends of a facet straight
  const fp = c => { let X = Math.floor(c.x / fine), Y = Math.floor(c.y); const k = {...info, Wt, Ht}; if (v0 !== undefined) { X = clamp(X, 0, Wt - 1); k.s = lerp(v0, v1, (Y + .5) / Ht); k.t = X + .5; } else { Y = clamp(Y, 0, Ht - 1); k.s = s0 === undefined ? X + .5 : lerp(s0, s1, (X + .5) / Wt); k.t = Y + .5; } k.X = X; k.Y = Y; return paint(k); };
  m.f.push({P: [at(x0, y1), at(x0, y0), at(x1, y0), at(x1, y1)], ...(rect ? {} : {poly: q.map(([x, y]) => [(x - x0) / w, (y1 - y) / h])}), paint: fp, uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: Wt * fine, H: Ht, ppb, two, i: 0, j: 0, align: 'v', out, cells: [Wt * fine, Ht]});
  return m;
}
// a flat polygon in the plane z of the frame f, seen from +Z: pts [x, y] in texels, counter-clockwise. The painter gets x, y in texels from the middle
function sheet(m, pts, z, paint, {f = p => p, out = .5, n, ...info} = {}) {
  const xs = pts.map(p => p[0]), ys = pts.map(p => p[1]), x0 = Math.min(...xs), x1 = Math.max(...xs), y0 = Math.min(...ys), y1 = Math.max(...ys), Wt = n ?? Math.round(x1 - x0), Ht = n ?? Math.round(y1 - y0), px = (x1 - x0) / Wt, py = (y1 - y0) / Ht;
  const fp = c => { const X = Math.floor(c.x), Y = Math.floor(c.y), x = x0 + (X + .5) * px, y = y1 - (Y + .5) * py; return paint({...info, X, Y, Wt, Ht, x, y, s: x, t: y}); };
  m.f.push({P: [[x0, y1], [x0, y0], [x1, y0], [x1, y1]].map(([x, y]) => f([x * T, y * T, z * T])), poly: pts.map(([x, y]) => [(x - x0) / (x1 - x0), (y1 - y) / (y1 - y0)]), paint: fp, uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: Wt, H: Ht, ppb: TX, two: false, i: 0, j: 0, align: 'v', out, cells: [Wt, Ht]});
  return m;
}
const ngon = (a, n) => Array.from({length: n}, (_, i) => { const t = (90 + (i - .5) * 360 / n) * D, r = a / Math.cos(Math.PI / n); return [Math.cos(t) * r, Math.sin(t) * r]; });   // by its apothem, a flat side on top
// turned about +Z. prof: [[apothem, z] ...] in texels, from the outer back edge over the front to the inside and back; n facets, facet 0 in the middle of the
// top, the angle grows to her left. rows: a painter for each step of the profile, or {p, cw, ch}. wrap: after so many facets the colours repeat.
// Neighbours overlap a little along their seam; in a flat ring every other facet therefore stands .2 texel out, or the seams would flicker
function hoop(m, prof, n, rows, {from = 0, to = n, wrap = n, f = p => p, ...info} = {}) {
  const st = 360 / n, q = 1 / Math.cos(st / 2 * D), at = ([r, z], a) => f([Math.sin(a * D) * r * q * T, Math.cos(a * D) * r * q * T, z * T]);
  rows.forEach((row, j) => { if (!row) return; const A = prof[j], B = prof[j + 1], arc = (A[0] + B[0]) * Math.tan(st / 2 * D), pt = typeof row === 'function' ? {p: row} : row, dr = A[0] - B[0], flat = Math.abs(A[1] - B[1]) < .05 * Math.abs(dr) ? Math.sign(dr) * .2 : 0;
    for (let i = from; i < to; i++) { const a = i * st, up = i % 2 ? flat : 0, A1 = [A[0], A[1] + up], B1 = [B[0], B[1] + up]; if (pt.only && !pt.only(i)) continue; Q(m, [at(A1, a - st / 2), at(B1, a - st / 2), at(B1, a + st / 2), at(A1, a + st / 2)], pt.p, {...info, i, j, s0: (i % wrap) * arc, s1: (i % wrap + 1) * arc, cw: pt.cw, ch: pt.ch}); } });
  return m;
}
// a curve through points with even bends (C2), the directions at both ends given: k 0..1 along its length -> point
function spline(V, d0, d1, fine = 60) {
  const n = V.length - 1, h = Array.from({length: n}, (_, i) => len(sub(V[i + 1], V[i]))), m = [unit(d0)], a = [], b = [];
  for (let i = 1; i < n; i++) { a.push([h[i], 2 * (h[i] + h[i - 1]), h[i - 1]]); b.push(mul(add(mul(sub(V[i], V[i - 1]), h[i] / h[i - 1]), mul(sub(V[i + 1], V[i]), h[i - 1] / h[i])), 3)); }
  if (n > 1) { b[0] = sub(b[0], mul(unit(d0), a[0][0])); b[n - 2] = sub(b[n - 2], mul(unit(d1), a[n - 2][2])); for (let i = 1; i < n - 1; i++) { const w = a[i][0] / a[i - 1][1]; a[i][1] -= w * a[i - 1][2]; b[i] = sub(b[i], mul(b[i - 1], w)); } const x = []; for (let i = n - 2; i >= 0; i--) x[i] = mul(sub(b[i], i < n - 2 ? mul(x[i + 1], a[i][2]) : [0, 0, 0]), 1 / a[i][1]); m.push(...x); }
  m.push(unit(d1)); const O = [], S = [0];
  for (let i = 0; i < n; i++) for (let k = i ? 1 : 0; k <= fine; k++) { const t = k / fine, t2 = t * t, t3 = t2 * t; O.push(add(add(mul(V[i], 2 * t3 - 3 * t2 + 1), mul(m[i], (t3 - 2 * t2 + t) * h[i])), add(mul(V[i + 1], -2 * t3 + 3 * t2), mul(m[i + 1], (t3 - t2) * h[i])))); }
  for (let i = 1; i < O.length; i++) S.push(S[i - 1] + len(sub(O[i], O[i - 1]))); const all = S.at(-1);
  const at = k => { const s = clamp(k) * all; let i = S.findIndex(x => x >= s); if (i < 1) i = 1; return lerp3(O[i - 1], O[i], (s - S[i - 1]) / ((S[i] - S[i - 1]) || 1)); };
  return Object.assign(at, {len: all, near: p => { let b = 0; O.forEach((q, i) => { if (len(sub(q, p)) < len(sub(O[b], p))) b = i; }); return S[b] / all; }});
}
// frames along a curve at the places ks: o the point, D1 the way on, Y as near to `front` as can be, X = Y x D1 (X, Y, D1 right-handed), s in texels
function frames(at, ks, front = () => [0, 0, 1]) {
  return ks.map(k => { const t = unit(sub(at(Math.min(1, k + .004)), at(Math.max(0, k - .004)))), f = front(k), Y = unit(sub(f, mul(t, dot(f, t)))); return {k, o: at(k), t, Y, X: cross(Y, t), s: k * at.len * TX}; });
}
// a body drawn along frames. sec(frame, i) -> points [x, y] (texels) in X, Y of the frame, going round clockwise (over the front in +X); rows: painters or {p, along}
function sweep(m, Fr, sec, rows, info = {}) {
  const N = Fr.map((f, i) => sec(f, i).map(([x, y]) => add(f.o, add(mul(f.X, x * T), mul(f.Y, y * T)))));
  rows.forEach((row, q) => { if (!row) return; const r = typeof row === 'function' ? {p: row} : row; for (let i = 0; i < Fr.length - 1; i++) Q(m, [N[i][q], N[i + 1][q], N[i + 1][q + 1], N[i][q + 1]], r.p, {...info, along: r.along, i, j: q, v0: Fr[i].s, v1: Fr[i + 1].s, k0: Fr[i].k, k1: Fr[i + 1].k, cw: r.cw, ch: r.ch}); });
  return m;
}
// a left part made a right one (the cut of the cells is turned too)
const mirror = m => { const o = mesh(m.ppb); o.f = m.f.map(f => ({...f, P: [3, 2, 1, 0].map(k => flipX(f.P[k])), uv: [3, 2, 1, 0].map(k => f.uv[k]), ...(f.poly ? {poly: f.poly.map(([a, b]) => [1 - a, b])} : {})})); return o; };
// a frame at o whose +Z points along z and whose +Y is as near to `up` as can be: point in it -> point outside
const seat = (o, z, up = [0, 1, 0]) => { const Z = unit(z), X = unit(cross(up, Z)), Y = cross(Z, X); return p => [0, 1, 2].map(i => o[i] + X[i] * p[0] + Y[i] * p[1] + Z[i] * p[2]); };
const polar = (a, x, r, z) => [(Math.sin(a * D) * r + Math.cos(a * D) * x) * T, (Math.cos(a * D) * r - Math.sin(a * D) * x) * T, z * T];   // texels at the angle a from the top: x to her left, r outward

// ---- the rig's places in this frame -------------------------------------------------------------------------------------------------------------------------------------
const TILT = 4, local = w => turn('x', TILT)(sub(w, P2.halo)), way = d => turn('x', TILT)(unit(d));
const SHOULDER = {o: local(P2.gS), axis: way(sub(P2.gS, P2.gE))};                              // axis: from the arm back into the socket
const ROOTS = P2.ra.map(([r, u]) => ({o: local(r), axis: way(u)}));                             // axis: the way the arm goes out

// ==== the ring ==================================================================================================================================================
// a pale band between two gold edges, inside it a dark hollow; six claws, each under a gold clasp, reach inward and hold the mirror
const HOLD = [45, 105, 165, 195, 255, 315];                                                     // where the claws are: degrees from the top to her left
function ring(m) {
  hoop(m, [[52, -3.4], [52, 2.7], [51, 3.9], [46.8, 3.9], [46.2, 1], [41.6, 1], [41.6, -3.6], [52, -3.4]], 24, [
    {ch: 6, p: c => F(c, [1, 1.5, 2, 2, 2.5, 2.5][c.Y], {amp: .2})},
    {ch: 1, p: c => G(c, 4, {amp: .3})},
    {ch: 4, p: c => F(c, [3, 2.5, 2.5, 2][c.Y], {amp: .2})},
    {ch: 3, p: c => c.Y < 1 ? G(c, 4, {amp: .3}) : U(c, 0, {amp: 0})},
    {ch: 5, p: c => c.Y === 4 ? G(c, 3.5, {amp: .2}) : U(c, [0, .5, 1, 1][c.Y], {amp: 0})},
    {ch: 4, p: c => I(c, 1 - c.Y * .3, {amp: 0})},
    {ch: 10, p: c => c.Y === 0 || c.Y === 9 ? G(c, 3, {amp: .3}) : U(c, c.Y === 1 ? 0 : 2, {amp: .2})},
  ]);
  const gold = c => { const e = Math.min(c.X, c.Wt - 1 - c.X); return G(c, e === 0 ? 4 : 2.8, {amp: 0}); }, lid = c => { const e = Math.min(c.X, c.Wt - 1 - c.X, c.Ht - 1 - c.Y), n = c.X > 1 && c.X < 4 && (c.Y === 2 || c.Y === 3); return n ? G(c, c.Y === 2 ? 5 : 4, {amp: 0, h: 1}) : G(c, e === 0 ? 4 : 2.8, {amp: 0}); }, dark = c => G(c, 1.6, {amp: 0});
  for (const a of HOLD) {
    const B = (x, r, z) => polar(a, x, r, z), w = 3, q = (r0, z0, r1, z1, p, ch) => Q(m, [B(-w, r0, z0), B(-w, r1, z1), B(w, r1, z1), B(w, r0, z0)], p, {cw: 6, ch});
    q(53, -4, 53, 3, gold); q(53, 3, 51.6, 4.8, gold); q(51.6, 4.8, 44.6, 4.8, lid, 7); q(46, -4.5, 53, -4, lid, 7);
    Q(m, [B(-w, 51.6, 4.8), B(-w, 51.6, 1), B(-w, 44.6, 1), B(-w, 44.6, 4.8)], dark); Q(m, [B(w, 44.6, 4.8), B(w, 44.6, 1), B(w, 51.6, 1), B(w, 51.6, 4.8)], dark); q(44.6, 4.8, 44.6, 1, dark);
    // the claw
    const u = 2.4, z = 2.8, r0 = 44.8, r1 = 36.7, top = c => c.Y >= c.Ht - 2 ? G(c, c.Y === c.Ht - 1 ? 4.5 : 3, {amp: 0}) : U(c, 2.4, {amp: 0}), side = k => c => c.Y >= c.Ht - 2 ? G(c, k) : U(c, k - .6, {amp: 0});
    Q(m, [B(-u, r0, z), B(-u, r1, z), B(u, r1, z), B(u, r0, z)], top); Q(m, [B(u, r0, -z), B(u, r1, -z), B(-u, r1, -z), B(-u, r0, -z)], top); Q(m, [B(-u, r1, z), B(-u, r1, -z), B(u, r1, -z), B(u, r1, z)], c => G(c, 2));
    Q(m, [B(u, r0, z), B(u, r1, z), B(u, r1, -z), B(u, r0, -z)], side(3)); Q(m, [B(-u, r0, -z), B(-u, r1, -z), B(-u, r1, z), B(-u, r0, z)], side(2));
  }
  return m;
}

// ==== the horns =================================================================================================================================================
// the horns she wears on her brow in phase 3, here as large as she is: a blade with a raised ridge, gold along both edges, a gold point, the root in a gold shoe.
// Under the ring the cradle joins them
const ROOTP = [.72, -.945, .01], MOON = spline([[0, -1.205, 0], [.50, -1.085, 0], ROOTP, [1.52, -.42, -.02], [1.80, .75, -.16], [1.30, 2.05, -.36]], [1, 0, 0], [-.56, .81, -.13]);
const ROOT = MOON.near(ROOTP), hk = k => (k - ROOT) / (1 - ROOT);                                // hk: 0 at the root of the horn, 1 at its tip
const hornWidth = k => { const s = hk(k); return s < 0 ? lerp(10, 13, smooth(-.21, 0, s)) : s < .27 ? lerp(13, 18, Math.sin(s / .27 * Math.PI / 2)) : 18 * Math.pow(Math.cos((s - .27) / .73 * Math.PI / 2), .88); };
const hornSec = (w, e = 0) => { const r = -w * .06, s = Math.min(1.5, w * .16), a = w / 2 + e, u = w * .20 + e, d = w * .11 + e; return [[-a, 0], [r - s, u], [r + s, u], [a, 0], [r, -d], [-a, 0]]; };
function horn(m) {
  const n = 13, ks = Array.from({length: n + 1}, (_, i) => lerp(ROOT, 1, i / n)), W = f => Math.max(.16, hornWidth(f.k)), at = c => hk(lerp(c.k0, c.k1, (c.Y + .5) / c.Ht)), CAP = 11 / n;
  const flank = (R, k) => c => { const e = c.j === 0 || c.j === 3 ? c.X : c.Wt - 1 - c.X; return at(c) > CAP ? G(c, e ? 3 : 4.5, {amp: .2}) : e === 0 ? G(c, 4, {amp: .2}) : R(c, k + (e === 1 ? -1 : 0), {amp: .2, lx: 22}); };
  const spine = c => at(c) > CAP ? G(c, 4.5, {amp: 0}) : F(c, 3, {amp: 0});
  const P = f => { const w = W(f); return hornSec(w); };
  sweep(m, frames(MOON, ks), P, [{p: flank(F, 2), along: 'l'}, null, {p: flank(F, 1.4), along: 'r'}, {p: flank(U, 1.5), along: 'l'}, {p: flank(U, 2), along: 'r'}], {out: 1, fine: 4});
  sweep(m, frames(MOON, ks), f => { const p = P(f), y = Math.min(.5, W(f) * .1); return [[p[1][0] - y * .5, p[1][1] + y], [p[2][0] + y * .5, p[2][1] + y]]; }, [spine], {fine: 4});
  const S = (a, b, e, k) => sweep(m, frames(MOON, [ROOT + a, ROOT + b]), f => hornSec(hornWidth(f.k), e), [0, 1, 2, 3, 4].map(j => ({p: c => G(c, k + (j === 1 ? 1 : j === 2 ? -.5 : 0) - (c.Y === c.Ht - 1 ? 1 : 0), {amp: 0}), along: j === 0 || j === 3 ? 'l' : j === 1 ? null : 'r'})));
  S(-.010, .052, .9, 3); S(.050, .064, 1.9, 4.5); return m;
}
function cradle(m) {                                                                            // half of it, from the middle to her left horn
  const sec = f => { const w = hornWidth(f.k); return [[-w / 2, 0], [-.4, 2.6], [w / 2, 0], [0, -2.2], [-w / 2, 0]]; }, p = (k, l) => ({p: c => (l === 'l' ? c.X : c.Wt - 1 - c.X) === 0 ? G(c, 4, {amp: .2}) : U(c, k, {amp: 0}), along: l});
  return sweep(m, frames(MOON, [0, .28, .52, .76, 1].map(t => t * ROOT)), sec, [p(2.6, 'l'), p(1.4, 'r'), p(1.5, 'l'), p(2, 'r')]);
}
// where the two halves meet: a round gold boss in front and behind
function boss(m) {
  for (const s of [1, -1]) { const f = p => [s * p[0], p[1] - 1.200, s * p[2]]; hoop(m, [[6.6, 1], [6, 3.6], [4.4, 3.8]], 8, [c => G(c, c.Y ? 3.5 : 2, {amp: 0}), {ch: 2, p: c => G(c, c.Y ? 2 : 4.5, {amp: 0})}], {f, fine: 4}); sheet(m, ngon(4.8, 8), 3.4, c => G(c, 3.5, {amp: 0}), {f}); } return m;
}

// ==== the yoke ==================================================================================================================================================
// one great beam behind her shoulders: from its free end at her left it runs low across the ring and rises into the shoulder of the giant arm. A bow that follows the
// rim of the mirror grows out of it and carries the three thin arms. Both are black, with a keel and a gold line along their edges
const keel = (h, d) => f => { const a = h(f.k) / 2, b = d(f.k) / 2; return [[-a, b * .45], [0, b], [a, b * .45], [a, -b], [-a, -b], [-a, b * .45]]; };
const keelRows = [{p: c => c.X === 0 ? G(c, 4.5, {amp: .2}) : U(c, 2.5, {amp: 0}), along: 'l'}, {p: c => c.X === c.Wt - 1 ? G(c, 3, {amp: .2}) : U(c, 1.5, {amp: 0}), along: 'r'}, c => U(c, .8, {amp: 0}), c => U(c, 1, {amp: 0}), c => U(c, 3, {amp: 0})];
const S0 = SHOULDER, UPW = unit(sub([-.42, .86, .06], mul(S0.axis, dot([-.42, .86, .06], S0.axis))));    // the way the beam goes into the flank of the great socket
const BEAM = (() => { const e = add(add(S0.o, mul(S0.axis, .15)), mul(UPW, -.24)); return {at: spline([[1.21, -.715, .165], [.80, -.712, .150], [0, -.690, .098], [-.62, -.620, .155], [-1.05, -.300, .255], e], [-1, -.12, 0], UPW), h: k => lerp(6.5, 14, smooth(0, .9, k)), d: k => lerp(5, 8, smooth(.3, .95, k))}; })();
const arcAt = (a, r, z) => [Math.cos(a * D) * r, Math.sin(a * D) * r, z];
const BOW = {at: spline([-64, -43, -22, -1, 20, 41].map((a, i) => arcAt(a, lerp(.655, .62, i / 5), .108)), arcAt(26, 1, 0), arcAt(131, 1, 0)), h: k => lerp(9, 6.8, k), d: () => 3.6};
const ringOf = c => G(c, Math.min(c.Y, c.Ht - 1 - c.Y) === 0 ? 4.5 : 3, {amp: 0});
// a gold sleeve round a keeled body at the place k, len texels long, standing out by e
const sleeve = (m, g, k, len1, e = .8) => { const dk = len1 * T / g.at.len / 2, s = keel(q => g.h(q) + 2 * e, q => g.d(q) + 2 * e); return sweep(m, frames(g.at, [k - dk, k + dk]), s, Array(5).fill(ringOf)); };
// a straight square post from a to b, w0 and w1 thick (texels)
function post(m, a, b, w0, w1, paint, up = [0, 1, 0]) {
  const f = seat(a, sub(b, a), up), l = len(sub(b, a)) / T, c = [[-1, 1], [-1, -1], [1, -1], [1, 1]], P0 = c.map(([x, y]) => f([x * w0 / 2 * T, y * w0 / 2 * T, 0])), P1 = c.map(([x, y]) => f([x * w1 / 2 * T, y * w1 / 2 * T, l * T]));
  for (let i = 0; i < 4; i++) { const k = (i + 1) % 4; Q(m, [P1[i], P0[i], P0[k], P1[k]], paint); } return m;
}
const TIP = (m, g, k, s) => {                                                                    // a gold end: a cap that runs to a blunt point beyond the end k of a body
  const f0 = frames(g.at, [k])[0], t = mul(f0.t, s), F3 = [[-3, .7, 1], [2.5, .7, 1], [5.5, -.4, .55]].map(([d, e, q]) => ({f: {...f0, o: add(f0.o, mul(t, d * T)), s: d}, e, q})), sec = ({e, q}) => { const a = (g.h(k) / 2 + e) * q, b = (g.d(k) / 2 + e) * q; return [[-a, b * .45], [0, b], [a, b * .45], [a, -b], [-a, -b], [-a, b * .45]]; };
  const L = s > 0 ? F3 : [...F3].reverse(); sweep(m, L.map(v => v.f), (_, i) => sec(L[i]), [4, 3, 1.5, 2, 4].map(q => c => G(c, q, {amp: 0})), {ppb: 4 * TX});
  const c = sec(F3[2]).slice(0, 5).map(([x, y]) => add(F3[2].f.o, add(mul(f0.X, x * T), mul(f0.Y, y * T)))), P = [c[0], c[4], c[3], c[2]], K = [c[1], c[0], c[2], c[1]], out = L => (s > 0 ? L : [L[3], L[2], L[1], L[0]]); for (const L of [P, K]) Q(m, out(L), c => G(c, 3, {amp: 0}), {ppb: 4 * TX});
};
function yoke(m) {
  sweep(m, frames(BEAM.at, [0, .11, .22, .33, .45, .54, .62, .70, .78, .86, .93, 1]), keel(BEAM.h, BEAM.d), keelRows);
  sweep(m, frames(BOW.at, [0, .125, .25, .375, .5, .625, .75, .875, 1]), keel(BOW.h, BOW.d), keelRows.map((r, i) => (i === 3 ? null : r)));
  TIP(m, BEAM, 0, -1); { const f = frames(BOW.at, [1])[0], c = keel(BOW.h, BOW.d)(f).map(([x, y]) => add(f.o, add(mul(f.X, x * T), mul(f.Y, y * T)))); Q(m, [c[0], c[4], c[3], c[2]], c => G(c, 3, {amp: 0})); } sleeve(m, BEAM, .955, 5, 1.2);
  // the great socket: a black dome, a gold ring at its mouth; the iron ball of the arm lies in it
  { const f = seat(S0.o, mul(S0.axis, -1)); hoop(m, [[3.6, -13], [8.6, -11.4], [14.4, -6], [15.6, -5.4]], 12, [{ch: 8, p: c => U(c, 3, {amp: 0})}, {ch: 9, p: c => c.Y === 0 ? U(c, 4, {amp: 0}) : U(c, 2, {amp: 0})}, null], {f, fine: 4});
    hoop(m, [[14.2, -6.2], [17, -4.8], [17, -.8], [13.6, .6]], 12, [{ch: 2, p: c => G(c, 3, {amp: 0})}, {ch: 5, p: c => G(c, c.Y === 0 || c.Y === 4 ? 4.5 : 3, {amp: 0})}, {ch: 4, p: c => G(c, c.Y === 0 ? 5 : 3, {amp: 0})}], {f}); hoop(m, [[3, -15.2], [4.4, -14.6], [5, -12.2]], 8, [c => G(c, 4.5, {amp: 0}), c => G(c, 2.5, {amp: 0})], {f, fine: 4}); sheet(m, ngon(3.3, 8), 15, c => G(c, 3.5, {amp: 0}), {f: p => f([-p[0], p[1], -p[2]])}); }
  // the three small ones: a short black cup on the bow, a gold ring, an iron ball
  for (const r of ROOTS) { const f = seat(r.o, unit(add(r.axis, [0, 0, .85])));
    hoop(m, [[5.4, -7.6], [8, -2.4]], 9, [{cw: 4, ch: 6, p: c => U(c, c.Y === 5 ? 0 : 2, {amp: 0})}], {f, fine: 3}); hoop(m, [[7.6, -3], [9.2, -1.6], [7.7, .8]], 9, [{cw: 6, ch: 2, p: c => G(c, c.Y ? 4 : 2, {amp: 0})}, {cw: 6, ch: 3, p: c => G(c, [5, 3.5, 2][c.Y], {amp: 0})}], {f});
    hoop(m, [[7.8, -.2], [5.9, 5.3], [0, 7.9]], 9, [{cw: 5, ch: 6, p: c => I(c, 1.6, {amp: 0})}, {cw: 5, ch: 7, p: c => I(c, 2.2, {amp: 0})}], {f, fine: 4}); }
  // on her back: a black plate in a gold line; two stout brackets go from it to the beam, her plait hangs between them
  const v = (x, y, z) => [x * T, y * T, z * T], X = 9, y0 = -44.5, y1 = -27, za = 21.4, zb = 23.4, pl = c => { const e = Math.min(c.X, c.Wt - 1 - c.X, c.Y, c.Ht - 1 - c.Y); return e === 0 ? G(c, 3.5, {amp: 0}) : U(c, 2, {amp: 0}); }, sd = c => U(c, 2.5, {amp: 0});
  Q(m, [v(X, y1, za), v(X, y0, za), v(-X, y0, za), v(-X, y1, za)], pl); Q(m, [v(X, y1, zb), v(X, y0, zb), v(X, y0, za), v(X, y1, za)], sd); Q(m, [v(-X, y1, za), v(-X, y0, za), v(-X, y0, zb), v(-X, y1, zb)], sd); Q(m, [v(-X, y1, za), v(-X, y1, zb), v(X, y1, zb), v(X, y1, za)], sd);
  for (const s of [1, -1]) post(m, v(s * 7.4, -35, za + .4), v(s * 7.4, -32.4, 4), 3, 4.4, c => c.Y < 2 ? G(c, c.Y ? 3 : 4, {amp: 0}) : U(c, 2, {amp: 0}));
  return m;
}

// ==== the mirror ================================================================================================================================================
// a temple mirror of old polished gold: nothing on it but the hand of the polisher; round it the thunder fret, one square spiral on each of the 18 facets, drawn
// on whole texels. It turns by 120 degrees in one loop of the pose and starts again, so everything on it repeats after a third of a turn
const DISC = 38, NF = 18;
const KEY = ['#########', '#.......#', '#.#####.#', '#.#...#.#', '#.#.###.#', '#.#.....#', '#.#######'];
const fret = {cw: 11, ch: 9, p: c => KEY[c.Y - 1]?.[c.X - 1] === '#' ? G(c, 3.5, {amp: 0}) : {c: H('#2a1b12'), m: M.gold, w: 3}};
// the field: a hair darker toward the rim (steps of 8, the smallest a texel can hold), one thin line
const polish = c => { const y = c.Y, k = y === 4 ? 4 : Math.round(3.4 * (1 - smooth(1, 18, y))); return {c: [208 - 8 * k, 168 - 8 * k, 104 - 8 * k], m: M.gold, w: 1}; };
function mirrorDisc(m) {
  const w = {wrap: NF / 3};
  hoop(m, [[DISC, -1.5], [DISC, 1.2], [37, 2], [35.8, 2], [35.4, .9], [26.8, .9], [27, 1.6], [25.6, 1.6], [26.9, 1], [0, 1]], NF, [
    {ch: 3, p: c => G(c, 2.5, {amp: 0})}, {ch: 1, p: c => G(c, 4, {amp: 0})}, {ch: 1, p: c => G(c, 5, {amp: 0})}, {ch: 1, p: c => G(c, .5, {amp: 0})}, fret, null, {ch: 1, p: c => G(c, 5, {amp: 0})}, null, {cw: 9, ch: 26, p: polish}], w); sheet(m, ngon(16, NF), .4, c => polish({Y: 14}));      // (behind the seams)
  // the back: the wheel that carries the mirror: a gold rim, a pale felloe, six spokes from a gold hub
  const f = p => [-p[0], p[1], -p[2]], b = {f, ...w};
  hoop(m, [[DISC, 1.5], [35, 1.9]], NF, [{ch: 3, p: c => G(c, [4.5, 3, 1][c.Y], {amp: 0})}], b);
  hoop(m, [[35.3, 1.3], [8, 1.3]], NF, [{cw: 10, ch: 27, p: c => { const y = c.Y; return y < 1 ? U(c, 0, {amp: 0}) : y < 6 ? F(c, y === 1 ? 3 : y === 5 ? 1.5 : 2.2, {amp: 0}) : y === 6 ? U(c, 0, {amp: 0}) : U(c, 1.4, {amp: 0}); }}], b);
  for (let i = 0; i < 6; i++) { const B = (x, r, z) => f(polar(i * 60, x, r, z)); Q(m, [B(-2, 30.6, 1.3), B(-2.8, 8, 1.3), B(0, 8, 3.6), B(0, 30.6, 3)], c => F(c, 2.8, {amp: 0}), {along: 'l'}); Q(m, [B(0, 30.6, 3), B(0, 8, 3.6), B(2.8, 8, 1.3), B(2, 30.6, 1.3)], c => F(c, 1.8, {amp: 0}), {along: 'r'}); }
  hoop(m, [[9.6, 1.3], [8.6, 4.2], [0, 6]], 12, [c => G(c, 2.5, {amp: 0}), {cw: 4, ch: 9, p: c => c.Y === 2 ? U(c, 0, {amp: 0}) : G(c, c.Y < 2 ? 4.5 : 3.5, {amp: 0})}], {f, fine: 4});
  return m;
}

// ==== the drums =================================================================================================================================================
// Slot k lies at 34 k degrees from the top, + = her left. Slot 0 is a part of its own (`drum`: it trembles, tears and bursts), everything else is `drums`: in the fight the clip turns both by one slot
// about +Z, puts the turn back to 0 and changes the models in the same tick. So every whole drum is the same mesh, every burst one is the same, and the bars and end links belong to `drums` at every slot.
const SLOT = 34, DR = 1.36 / T, DZ = -11;                                                              // the middle of the arc (texels). It lies behind the ring, so far that the slots 2 .. 4 pass behind the horns
const slot = k => chain(turn('z', -SLOT * k), move(polar(SLOT * k, 0, DR, DZ)));
// a small barrel: worn hide with one thin ring, drawn over the edge and nailed with one row of tacks; a gold hoop, a black body
function drum(m) {
  const n = 12, hide = c => L(c, c.Y === 4 ? 1.6 : c.Y < 2 ? 2.5 : c.Y < 4 ? 3 : 3.4, {amp: 0}), lap = rev => ({cw: 6, ch: 4, p: c => { const y = rev ? 3 - c.Y : c.Y, x = c.X; return y === 0 ? L(c, 2, {amp: 0}) : y === 3 ? G(c, 4, {amp: 0}) : y === 1 && (x === 1 || x === 4) ? I(c, 2, {amp: 0}) : L(c, 1.4, {amp: 0}); }});
  hoop(m, [[9.2, -6.4], [11.4, -3.6], [11.4, 3.6], [9.2, 6.4], [0, 6.5]], n, [lap(true), {ch: 7, p: c => U(c, 2, {amp: 0})}, lap(false), {cw: 5, ch: 9, p: hide}]);
  sheet(m, ngon(6, n), 5.9, c => L(c, 3.4, {amp: 0})); return sheet(m, ngon(9.3, n), 6.25, c => L(c, 2.5, {amp: 0}), {f: p => [-p[0], p[1], -p[2]], n: 78});
}
// ---- the torn ones ---------------------------------------------------------------------------------------------------------------------------------------------
// A tear is a long rip along a bent line [x, y] (texels from the middle of the hide), w wide in its belly; it opens a little further with every blow after it. The hide is one sheet with the rips cut
// out of it (three cells to a texel); the edges of a rip stand up as lips, behind them lies the empty barrel. GONE: what flies out with the last blow.
// The first runs aslant across the whole hide, the second comes from the rim and meets it, the third opens the lower side, the fourth takes out what still hung between them.
const HR = 9, HZ = 6.5, RIPS = [
  {at: 1, w: 1.6, P: [[-6.9, 5.0], [-3.7, 3.2], [-.8, 1.0], [2.3, -1.8], [5.1, -6.4]]},
  {at: 2, w: 1.3, P: [[5.0, 6.6], [3.9, 4.4], [2.3, 2.5], [.4, .9]]},
  {at: 3, w: 1.5, P: [[-7.9, -1.0], [-5.0, -2.1], [-2.6, -4.2], [-1.0, -7.9]]},
];
const GONE = {at: 4, poly: [[-6.0, 4.0], [-4.1, 5.5], [-1.4, 5.8], [1.2, 6.5], [4.2, 5.8], [6.0, 3.6], [6.8, .8], [6.2, -2.4], [5.3, -5.1], [2.8, -5.4], [.6, -6.6], [-1.6, -6.2], [-3.5, -4.8], [-5.8, -2.6], [-6.9, -.5], [-6.1, 1.7]]};
const within = (P, x, y) => { let c = false; for (let i = 0, j = P.length - 1; i < P.length; j = i++) if ((P[i][1] > y) !== (P[j][1] > y) && x < (P[j][0] - P[i][0]) * (y - P[i][1]) / (P[j][1] - P[i][1]) + P[i][0]) c = !c; return c; };
// the outline of a rip, counter-clockwise from the front: down its left side and up its right one
function rip({P, w}, open) {
  const seed = Math.round(P[0][0] * 10), at = spline(P.map(([x, y]) => [x * T, y * T, 0]), [P[1][0] - P[0][0], P[1][1] - P[0][1], 0], [P.at(-1)[0] - P.at(-2)[0], P.at(-1)[1] - P.at(-2)[1], 0]), n = 8, L = [], R = [];
  for (let i = 0; i <= n; i++) { const k = i / n, o = at(k), t = unit(sub(at(Math.min(1, k + .01)), at(Math.max(0, k - .01)))), h = q => w * open * Math.pow(Math.sin(Math.PI * Math.pow(.03 + .94 * k, .85)), .7) * (.86 + .28 * rand(i, q, seed)); L.push([o[0] / T + t[1] * h(1), o[1] / T - t[0] * h(1)]); R.push([o[0] / T - t[1] * h(2), o[1] / T + t[0] * h(2)]); }
  const a = [...L, ...R.reverse()], area = a.reduce((s, p, i) => { const q = a[(i + 1) % a.length]; return s + p[0] * q[1] - q[0] * p[1]; }, 0); return area > 0 ? a : a.reverse();
}
const facetR = (x, y) => { let r = 0; for (let i = 0; i < 12; i++) r = Math.max(r, x * Math.cos(i * 30 * D) + y * Math.sin(i * 30 * D)); return r; };
const hideTone = r => { const y = Math.floor((9.2 - r) / 9.2 * 9); return y === 4 ? 1.6 : y < 2 ? 2.5 : y < 4 ? 3 : 3.4; };       // the same hide as the whole one: worn at the edge, one thin ring
const inner = c => ({c: c.Y < 1 ? H('#4a3340') : c.Y < 3 ? H('#2a1c26') : H('#1b1219'), m: M.cloth, w: 3});
// the edge of a hole stands up: every side of the outline P is a small flap, pale where it is torn, dark on its inner side. skip(x, y): there is no hide at this place
function lips(m, P, skip, {wide = 1.25, lift = 1.05} = {}) {
  const n = P.length, N = P.map((p, i) => { const a = P[(i + n - 1) % n], b = P[(i + 1) % n], d = unit([b[0] - a[0], b[1] - a[1], 0]); return [d[1], -d[0]]; });
  for (let i = 0; i < n; i++) {
    const j = (i + 1) % n, a = P[i], b = P[j], x = (a[0] + b[0]) / 2, y = (a[1] + b[1]) / 2, l = Math.hypot(b[0] - a[0], b[1] - a[1]); if (l < .7 || skip(x + (N[i][0] + N[j][0]) * .4, y + (N[i][1] + N[j][1]) * .4) || facetR(x, y) > 8.6) continue;
    const e = p => [p[0] * T, p[1] * T, p[2] * T], q = (p, v) => [e([p[0] - v[0] * .2, p[1] - v[1] * .2, HZ + lift]), e([p[0] + v[0] * wide, p[1] + v[1] * wide, HZ - .1])], [A, B] = q(a, N[i]), [E, C1] = q(b, N[j]);
    Q(m, [A, B, C1, E], c => L(c, c.Y === 0 ? 4 : 3.2, {amp: 0}), {along: 't', ch: 2}); Q(m, [E, C1, B, A], c => L(c, c.Y === 1 ? 1.6 : .4, {amp: 0}), {along: 't', ch: 2});
  }
  return m;
}
// a scrap of the hide that is left on the rim: a tongue of leather from the row of tacks inward, bent out of the plane; a = where (degrees from the top), w = half its breadth, l = its length, r = how far out it begins
function scrap(m, a, w, l, z0, bend, f = p => p, r = 9.3) {
  const v = (x, r, z) => f(polar(a, x, r, z)), R = [[-w, w, r, z0], [-w * .8, w * .9, r - l * .5, z0 + bend * .4], [w * .1, w * .55, r - l, z0 + bend * 1.4]];
  for (let i = 0; i < 2; i++) { const [[a0, a1, r0, y0], [b0, b1, r1, y1]] = [R[i], R[i + 1]], P = [v(a0, r0, y0), v(b0, r1, y1), v(b1, r1, y1), v(a1, r0, y0)]; Q(m, P, c => L(c, i && c.Y > c.Ht - 3 ? 4 : i ? 3.2 : 2.5, {amp: 0}), {ppb: 2 * TX}); Q(m, [P[3], P[2], P[1], P[0]], c => L(c, 1, {amp: 0}), {ppb: 2 * TX}); }
  return m;
}
// state 1 .. 4: so many blows have torn it; 'rim': the hide is gone in front and behind, one looks through the hoop
function burst(m, s) {
  const n = 12, rim = s === 'rim', HOLES = rim ? [] : [...RIPS.filter(r => r.at <= s).map(r => rip(r, 1 + .14 * (s - r.at))), ...(s >= GONE.at ? [GONE.poly] : [])], cells = 56;
  const lap = rev => ({cw: 6, ch: 4, p: c => { const y = rev ? 3 - c.Y : c.Y, x = c.X; return y === 0 ? L(c, 2, {amp: 0}) : y === 3 ? G(c, 4, {amp: 0}) : y === 1 && (x === 1 || x === 4) ? I(c, 2, {amp: 0}) : L(c, 1.4, {amp: 0}); }});
  hoop(m, [[9.2, -6.4], [11.4, -3.6], [11.4, 3.6], [9.2, 6.4], [8.8, 6.2], [8.8, -6.2]], n, [lap(true), {ch: 7, p: c => U(c, 2, {amp: 0})}, lap(false), rim ? {ch: 1, p: c => L(c, 1, {amp: 0})} : null, {cw: 5, ch: 12, p: inner}]); if (!rim) hoop(m, [[9.25, 6.36], [8, 6.45]], n, [{cw: 5, ch: 1, p: c => L(c, 2.5, {amp: 0})}]);
  if (rim) { hoop(m, [[8.8, -6.2], [9.2, -6.4]], n, [{ch: 1, p: c => L(c, 1, {amp: 0})}]); const back = p => [-p[0], p[1], -p[2]]; for (const [a, w, l, b] of [[-34, 2.4, 7, 1], [74, 1.8, 4.2, 1.6], [163, 2.7, 5.4, .8], [-112, 1.5, 3.2, 1.4]]) scrap(m, a, w, l, 6.3, b); scrap(m, 30, 2.2, 4, 6.2, .8, back); scrap(m, -140, 1.8, 3, 6.2, 1, back); return m; }
  sheet(m, ngon(HR, n), HZ, c => (HOLES.some(P => within(P, c.x, c.y)) ? {a: false} : L(c, hideTone(facetR(c.x, c.y)), {amp: 0})), {n: cells, out: 0});
  HOLES.forEach((P, i) => lips(m, P, (x, y) => HOLES.some((O, k) => k !== i && within(O, x, y)))); if (s >= GONE.at) scrap(m, -56, 2, 6.4, HZ, 1.5, undefined, 7.2);
  sheet(m, ngon(8.85, n), -5.6, () => ({c: H('#171018'), m: M.cloth, w: 3}), {n: 8}); return sheet(m, ngon(9.3, n), 6.25, c => L(c, 2.5, {amp: 0}), {f: p => [-p[0], p[1], -p[2]], n: 78});
}
// what holds it: a forged fork of black iron that rises from the ring, its two prongs reach round the barrel to its middle; gold pins there
function fork(m, dr) {
  const R0 = 12, R1 = 14.6, z = 2.4, n = 6, A = Array.from({length: n + 1}, (_, i) => lerp(-96, 96, i / n)), P = (a, r, zz) => [Math.sin(a * D) * r * T, -Math.cos(a * D) * r * T, zz * T], end = c => c.i === 0 || c.i === n - 1;
  for (let i = 0; i < n; i++) {
    const a = A[i], b = A[i + 1], face = c => (end(c) ? (i === 0 ? c.X < 4 : c.X > c.Wt - 5) : false) ? G(c, 4, {amp: 0}) : I(c, c.Y === 0 ? 1.2 : 2.6, {amp: 0});
    Q(m, [P(a, R0, z), P(a, R1, z), P(b, R1, z), P(b, R0, z)], face, {along: 'b', i}); Q(m, [P(b, R0, -z), P(b, R1, -z), P(a, R1, -z), P(a, R0, -z)], c => I(c, 2, {amp: 0}), {along: 'b', i}); Q(m, [P(a, R1, z), P(a, R1, -z), P(b, R1, -z), P(b, R1, z)], c => I(c, 1.5, {amp: 0}), {i});
  }
  return m;
}
// the foot of the fork: a short iron block that reaches forward to the back of the ring and slides along it. The band of the ring hides it from the front
function foot(m) {
  const w = 3, r0 = 47.2 - DR, r1 = 51.6 - DR, z0 = -2, z1 = -4.8 - DZ, v = (x, y, z) => [x * T, y * T, z * T], p = k => c => I(c, c.Y === 0 ? k + 1 : k, {amp: 0});
  Q(m, [v(-w, r1, z1), v(-w, r0, z1), v(w, r0, z1), v(w, r1, z1)], p(2)); Q(m, [v(w, r1, z0), v(w, r0, z0), v(-w, r0, z0), v(-w, r1, z0)], p(2)); Q(m, [v(w, r1, z1), v(w, r0, z1), v(w, r0, z0), v(w, r1, z0)], p(1.6)); Q(m, [v(-w, r1, z0), v(-w, r0, z0), v(-w, r0, z1), v(-w, r1, z1)], p(1.6));
  Q(m, [v(-w, r1, z0), v(-w, r1, z1), v(w, r1, z1), v(w, r1, z0)], p(2.4)); return Q(m, [v(-w, r0, z1), v(-w, r0, z0), v(w, r0, z0), v(w, r0, z1)], p(1));
}
// everything but slot 0. S: slot -> 'whole' | 'rim'
function drums(S, W) {
  const m = mesh(TX), K = [0, ...Object.keys(S).map(Number)], lo = Math.min(...K), hi = Math.max(...K); for (const k of K) if (k) m.add(W[S[k]].map(slot(k)));
  // the two free ends
  for (const [s, k] of [[1, hi], [-1, lo]]) { const g = slot(k), P = [[12, 2.4], [12, -2.4], [14.6, -2.4], [14.6, 2.4]].map(([r, z]) => g([Math.sin(96 * s * D) * r * T, -Math.cos(96 * D) * r * T, z * T])); Q(m, s > 0 ? P.reverse() : P, c => G(c, 3, {amp: 0})); }
  // the arc between them: short bars from pin to pin
  for (let k = lo; k < hi; k++) { const e = 13.4 / DR / D, a0 = SLOT * k + e, a1 = SLOT * (k + 1) - e, at = Object.assign(t => polar(lerp(a0, a1, t), 0, DR, DZ), {len: (a1 - a0) * D * DR * T}); sweep(m, frames(at, [0, 1]), () => [[-1.6, 1.5], [1.6, 1.5], [1.6, -1.5], [-1.6, -1.5], [-1.6, 1.5]], [3.5, 1.5, 3, 4.5].map(q => c => G(c, Math.min(c.Y, c.Ht - 1 - c.Y) < 2 ? q : q - 1, {amp: 0}))); }
  return m;
}
function drumStates() {
  const held = s => foot(fork(s ? burst(mesh(TX), s) : drum(mesh(TX)))), W = {whole: held(0), rim: held('rim')}, up = slot(0), o = {drum_s0: W.whole.map(up), drum_rim: W.rim.map(up), drums_sym: drums({[-2]: 'whole', [-1]: 'whole', 1: 'whole', 2: 'whole'}, W)};
  for (const i of [1, 2, 3, 4]) o['drum_s' + i] = held(i).map(up);
  for (let n = 0; n < 5; n++) { const S = {}; for (let k = 1; k <= n; k++) S[-k] = 'rim'; for (let k = 1; k <= 4 - n; k++) S[k] = 'whole'; o['drums_n' + n] = drums(S, W); }
  return o;
}

// ==== the straw rope: the seal of this armour ===================================================================================================================
// one rope lies along the yoke behind her shoulders; at both ends it is wound round the beam and knotted, there hang a tassel of straw and a strip of folded paper
const straw = c => {                                                                            // long blades of straw; it gets dark where a strand dives under the other
  const x = c.j * 3 + c.X, u = (c.X + .5) / c.Wt, v = (c.Y + .5) / c.Ht, up = lerp(lerp(c.deep[0], c.deep[3], u), lerp(c.deep[1], c.deep[2], u), v), z = c.s + rand(x, c.q, 7) * 11, blade = Math.floor(z / 11), l = rand(x, blade * 7 + c.q, 5), gap = x % 3 === 1, end = z - blade * 11 < 1;
  return R(c, (gap ? 2.9 : 4.1) + (l - .5) * 1.1 - (end ? 1 : 0) - 2.7 * (1 - smooth(.56, .98, up)), {amp: 0, h: gap ? 0 : .8});
};
// strands wound round the line `at`; a strand is a five-sided tube whose sides do not turn with it (so its faces stay flat); what lies inside the other is left out
function twist(m, at, rad, {per = 6.4, strands = 2, step = 5, ph0 = 0, up = [0, 1, 0], keep} = {}) {
  const fine = 600, of = typeof step === 'function' ? step : () => step, W = [[0, 0]]; for (let i = 0; i < fine; i++) { const k = (i + .5) / fine, t = at.len * TX / fine / (per * rad(k)); W.push([W[i][0] + t, W[i][1] + t * of(k)]); }
  const n = Math.round(W[fine][1]), ks = Array.from({length: n + 1}, (_, q) => { const w = q / n * W[fine][1]; let i = W.findIndex(v => v[1] >= w - 1e-9); if (i < 1) i = 1; const g = (w - W[i - 1][1]) / (W[i][1] - W[i - 1][1]); return [(i - 1 + g) / fine, lerp(W[i - 1][0], W[i][0], g)]; });
  const line = q => ks.map(([k, turn1]) => { const f = frames(at, [k], () => up)[0], a = (ph0 + turn1 * 360 + q * 360 / strands) * D; return {k, r: rad(k), c: f.o, o: add(f.o, mul(add(mul(f.Y, Math.cos(a)), mul(f.X, Math.sin(a))), rad(k) * .47 * T))}; }), S = Array.from({length: strands}, (_, q) => line(q));
  S.forEach((O, q) => {
    let Y = null, s = 0; const N = 5, ring = O.map((o, i) => { const t = unit(sub(O[Math.min(n, i + 1)].o, O[Math.max(0, i - 1)].o)); Y = unit(sub(Y || up, mul(t, dot(Y || up, t)))); const X = cross(Y, t); if (i) s += len(sub(o.o, O[i - 1].o)) * TX; return {s, P: Array.from({length: N + 1}, (_, j) => { const a = j / N * 360 * D; return add(o.o, mul(add(mul(X, Math.sin(a)), mul(Y, Math.cos(a))), o.r * .62 * T)); })}; });
    for (let i = 0; i < n; i++) for (let j = 0; j < N; j++) {
      const A = [ring[i].P[j], ring[i + 1].P[j], ring[i + 1].P[j + 1], ring[i].P[j + 1]], c = mul(A.reduce(add), .25), hid = S.some((L, k) => k !== q && L.some((_, w) => w < n && len(sub(c, lerp3(L[w].o, L[w + 1].o, clamp(dot(sub(c, L[w].o), sub(L[w + 1].o, L[w].o)) / dot(sub(L[w + 1].o, L[w].o), sub(L[w + 1].o, L[w].o)))))) < L[w].r * .50 * T)); if (hid || (keep && !keep(c, unit(cross(sub(A[2], A[0]), sub(A[3], A[1])))))) continue;
      const deep = A.map((p, w) => { const o = O[w === 1 || w === 2 ? i + 1 : i]; return len(sub(p, o.c)) / o.r / T; }); Q(m, A, straw, {i, j, q, deep, v0: ring[i].s, v1: ring[i + 1].s});
    }
  });
  return m;
}
const ropeR = 4.1, KN = {1: 1.03, [-1]: 1.12};                                                                     // its radius in texels; |x| of the knots
const kAt = x => { let b = 0; for (let i = 0; i <= 600; i++) if (Math.abs(BEAM.at(i / 600)[0] - x) < Math.abs(BEAM.at(b)[0] - x)) b = i / 600; return b; };
// a point beside the beam: x texels across it (- = up), y texels in front of its middle
const beside = (k, x, y) => { const f = frames(BEAM.at, [k])[0]; return add(f.o, add(mul(f.X, x * T), mul(f.Y, y * T))); };
const upon = x => { const k = kAt(x); return beside(k, -BEAM.h(k) / 2 - ropeR * .45, BEAM.d(k) / 2 + .4); };

// the way of the rope: along the beam, at both ends slantwise over the two turns that hold it, then down
const OUT = {1: .09, [-1]: .02};                                                                // how far outside of the turns the end goes down
const LINE = (() => {
  const end = s => { const k = kAt(s * (KN[s] + OUT[s])), low = beside(k, BEAM.h(k) / 2 + 2, BEAM.d(k) / 2 + 7.4); return [add(low, [0, -.12, -.02]), low, beside(kAt(s * (KN[s] + OUT[s] * .1)), -.5, BEAM.d(k) / 2 + 9.2), ...[KN[s] - .17, .70, .50].map(x => upon(s * x))]; };
  return spline([...end(1), [.20, -.485, .150], [-.20, -.485, .150], ...end(-1).reverse()], [0, 1, .1], [0, -1, -.1]);
})();
// a thinner cord of straw as one tube of N sides, one groove along every side
function wound(m, at, ks, r, {N = 6, up, skip} = {}) {
  const sec = f => Array.from({length: N + 1}, (_, j) => { const a = (j - .5) / N * 360 * D, q = typeof r === 'function' ? r(f.k) : r; return [Math.sin(a) * q, Math.cos(a) * q]; });
  const p = c => R(c, (c.j === 0 ? 4 : 3) - (c.X === 1 ? 1 : 0), {amp: 0});
  return sweep(m, frames(at, ks, up), sec, Array.from({length: N}, (_, j) => (skip && skip(j) ? null : {p, along: 'l', cw: 3, ch: 5})));
}
// the same way walked at an even pace
function even(at, n = 240) { const P = Array.from({length: n + 1}, (_, i) => at(i / n)), S = [0]; for (let i = 1; i <= n; i++) S.push(S[i - 1] + len(sub(P[i], P[i - 1]))); return Object.assign(k => { const l = clamp(k) * S[n]; let i = S.findIndex(v => v >= l); if (i < 1) i = 1; return lerp3(P[i - 1], P[i], (l - S[i - 1]) / ((S[i] - S[i - 1]) || 1)); }, {len: S[n]}); }
function knot(m, s) {
  const k0 = kAt(s * KN[s]), dk = 6 * T / BEAM.at.len, a = BEAM.h(k0) / 2 + 2.6, b = BEAM.d(k0) / 2 + 2.6, e = v => Math.sign(v) * Math.pow(Math.abs(v), .72);
  // two turns round the beam, side by side; the rope itself goes slantwise over them
  for (const q of [-.5, .5]) { const at = even(t => { const w = (t + .5) * 2 * Math.PI; return beside(k0 + dk * q, -a * e(Math.cos(w)), -b * e(Math.sin(w))); }), o = beside(k0 + dk * q, 0, 0); wound(m, at, Array.from({length: 9}, (_, i) => i / 8), 3, {N: 5, up: t => sub(at(t), o), skip: j => j === 2 || j === 3}); }
  const o = LINE(s > 0 ? 0 : 1);
  // the tassel: bound with a cord, cut even
  const cord = c => C(c, c.Y ? 1 : 2.5, {amp: 0}), st = c => { const l = rand(c.j * 0 + c.i * 4 + c.X, 5, 3); return R(c, (c.Y < 1 ? 2 : 4) + (l - .5) * 1.6 - (c.Y >= c.Ht - 1 ? 1 : 0), {amp: 0}); }, f = p => [o[0] + p[0], o[1] + p[2], o[2] + p[1]];
  hoop(m, [[4.4, .8], [4.4, -1.6], [5.2, -15]], 7, [{cw: 3, ch: 3, p: cord}, {cw: 4, ch: 14, p: st}], {f}); sheet(m, ngon(5.1, 7), 14.6, c => R(c, (c.X + c.Y) % 2 ? .5 : 1.5, {amp: 0}), {f: p => [o[0] + p[0], o[1] - p[2], o[2] + p[1]]});
  // the paper beside it, toward her: four leaves of old paper, folded to and fro; their sides hang upright, every fold runs aslant the other way
  const k1 = kAt(s * (KN[s] - .22)), q = beside(k1, BEAM.h(k1) / 2 - 1, BEAM.d(k1) / 2 + 1.6), w = 6.5, h = 7, d = 3;
  for (let i = 0; i < 4; i++) { const g = i % 2 ? -1 : 1, x0 = g > 0 ? 0 : -3, z = -i * .35, v = (x, y, n) => add(q, [(s * x - s * 1.7) * T, (-i * 6.2 + y) * T, (z + n) * T]), L = [v(x0, g > 0 ? 0 : -d, .5), v(x0, (g > 0 ? 0 : -d) - h, .5), v(x0 + w, (g > 0 ? -d : 0) - h, -.5), v(x0 + w, g > 0 ? -d : 0, -.5)]; Q(m, s > 0 ? L : [L[3], L[2], L[1], L[0]], c => P0(c, i), {two: true, along: 'l', ppb: 4 * TX}); }
}
const P0 = (c, i) => ({c: i % 2 ? [200, 184, 152] : [224, 208, 176], m: M.paper, w: 2});
function rope(m) { twist(m, LINE, () => ropeR, {per: 4.6, step: 5.4, up: [0, 0, 1], keep: c => Math.abs(c[0]) > .41}); knot(m, 1); knot(m, -1); return m; }

export function models() {
  const halo = mesh(TX), h = mesh(TX); ring(halo); horn(h); cradle(h); halo.add(h, mirror(h)); boss(halo); yoke(halo); rope(halo);
  const states = drumStates(); return {parts: {halo, disc: mirrorDisc(mesh(TX)), drums: mesh(TX).add(states.drums_sym, states.drum_s0)}, states, scale: {drum: 1.5, drums: 1.5}};
}
