// 라이덴, phase 3: the gilt disc she cut in two (disc_a the upper half, disc_b the lower one) and the yoke that carries the three arms. Frame of all three: the
// disc's middle, +X her left, +Y up, +Z to the front (the gilt side); blocks. Angles are those of a graph seen from the front (0 = her left, 90 = up).
//
// Both halves are the same body turned by half a turn: everything round is laid in facets (ring) that begin and end exactly on the cut, so the cut stays dead
// straight; flat fields are one sheet (sheet), whose rough edges lie under the mouldings and under the bright lips of the cut.
import {mesh, add, sub, mul, dot, cross, unit, lerp, clamp, smooth, rand, turn, chain, move, D, M} from './raiden_kit.mjs';
import {PAL, mixc, vnoise} from './mats.mjs';
import {P3, armDirs} from './raiden_rig.mjs';

const TX = 48, T = 1 / TX;
const H = s => [1, 3, 5].map(i => parseInt(s.slice(i, i + 2), 16));
const RAMP = {
  urushi: [[24, 16, 32], [32, 24, 48], [40, 32, 64], [56, 48, 88], [72, 64, 112], [104, 88, 152]],   // PAL's black-violet on the eight steps a texel can hold, so no step changes its hue
  gold: [H('#38280f'), PAL.gold_dk, H('#84643a'), PAL.gold, H('#c3a063'), PAL.gold_hi, H('#efdaa2')],
  leaf: [0, 1, 2, 3, 4, 5, 6, 7].map(i => [184 + 8 * i, 144 + 8 * i, 72 + 8 * (i - (i > 3))]),    // old leaf gold: cooler than the cast gold of the mouldings; one hue on every step
};
const tone = (R, k) => { const q = clamp(k, 0, R.length - 1), i = Math.min(R.length - 2, Math.floor(q)); return mixc(R[i], R[i + 1], q - i); };
const half2 = k => Math.round(k * 2) / 2;
const stuff = (name, m, wear) => (c, k, {h = 0, w = wear, amp = .3, lx = 11, ly = 4, seed = 1} = {}) => ({c: tone(RAMP[name], half2(k + (amp ? (vnoise(c.s / lx, c.t / ly, seed) - .5) * 2 * amp : 0))), m, w, h});
const U = stuff('urushi', M.lacquer, 0), G = stuff('gold', M.gold, 1);
const BARE = H('#fbeec4');

// ---- faces ---------------------------------------------------------------------------------------------------------------------------------------------
// a face with corners [top left, bottom left, bottom right, top right] seen from outside; its texels run along one edge ('l' 'r' 't' 'b') or between the left and
// the right one; `fine` (along) and `fy` (across) cells to a texel of the painter keep the slanting ends of a facet straight. The painter gets X, Y (texel of the cell), Wt, Ht, s (along the piece) and t (across it) in texels, and i, j
function Q(m, [A, B, C1, E], paint, {along = null, out = .5, cw, ch, s0 = 0, ppb = TX, two = false, fine = 1, fy = 1, ...info} = {}) {
  const n = unit(cross(sub(C1, A), sub(E, B))), flat = v => unit(sub(v, mul(n, dot(v, n)))); let Up, Rt;
  if (along === 't' || along === 'b') { Rt = flat(along === 't' ? sub(E, A) : sub(C1, B)); Up = cross(n, Rt); }
  else { Up = flat(along === 'l' ? sub(A, B) : along === 'r' ? sub(E, C1) : add(unit(sub(A, B)), unit(sub(E, C1)))); Rt = cross(Up, n); }
  const o = mul(add(add(A, B), add(C1, E)), .25), q = [A, B, C1, E].map(p => [dot(sub(p, o), Rt), dot(sub(p, o), Up)]), xs = q.map(a => a[0]), ys = q.map(a => a[1]);
  const x0 = Math.min(...xs), x1 = Math.max(...xs), y0 = Math.min(...ys), y1 = Math.max(...ys), w = x1 - x0, h = y1 - y0; if (!(w > 1e-4 && h > 1e-4)) return m;
  const Wt = (cw ?? Math.max(1, Math.round(w * ppb))) * fine, Hp = ch ?? Math.max(1, Math.round(h * ppb)), Ht = Hp * fy, at = (x, y) => add(o, add(mul(Rt, x), mul(Up, y)));
  const rect = q.every(([a, b]) => (Math.abs(a - x0) < 2e-4 || Math.abs(a - x1) < 2e-4) && (Math.abs(b - y0) < 2e-4 || Math.abs(b - y1) < 2e-4));
  const fp = c => { const X = Math.floor(c.x / fine), Y = clamp(Math.floor(c.y / fy), 0, Hp - 1); return paint({...info, Wt: Wt / fine, Ht: Hp, X, Y, s: s0 + X + .5, t: Y + .5}); };
  m.f.push({P: [at(x0, y1), at(x0, y0), at(x1, y0), at(x1, y1)], ...(rect ? {} : {poly: q.map(([x, y]) => [(x - x0) / w, (y1 - y) / h])}), paint: fp, uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: Wt, H: Ht, ppb, two, i: 0, j: 0, align: 'v', out, cells: [Wt, Ht]});
  return m;
}
// a flat polygon in the plane z of the frame f, seen from +Z, pts [x, y] in blocks. Its texels lie on the whole grid of the disc (so the pattern of both halves is
// one), the painter gets x, y in blocks and gx, gy, the texel of that grid
function sheet(m, pts, z, paint, {f = p => p, out = .5, ppb = TX} = {}) {
  const xs = pts.map(p => p[0]), ys = pts.map(p => p[1]), k = ppb, X0 = Math.floor(Math.min(...xs) * k), X1 = Math.ceil(Math.max(...xs) * k), Y0 = Math.floor(Math.min(...ys) * k), Y1 = Math.ceil(Math.max(...ys) * k), W = X1 - X0, Ht = Y1 - Y0;
  const fp = c => { const gx = X0 + Math.floor(c.x), gy = Y1 - 1 - Math.floor(c.y); return paint({gx, gy, x: (gx + .5) / k, y: (gy + .5) / k, s: gx, t: gy}); };
  m.f.push({P: [[X0, Y1], [X0, Y0], [X1, Y0], [X1, Y1]].map(([x, y]) => f([x / k, y / k, z])), poly: pts.map(([x, y]) => [(x * k - X0) / W, (Y1 - y * k) / Ht]), paint: fp, uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W, H: Ht, ppb, two: false, i: 0, j: 0, align: 'v', out, cells: [W, Ht]});
  return m;
}
const pol = (r, a, z = 0) => [Math.cos(a * D) * r, Math.sin(a * D) * r, z];
// round about +Z from the angle a0 on, in `k` facets of `st` degrees. prof: [[radius, z] ...] going over the front from the outside to the inside (over the back
// from the inside to the outside); rows: a painter for each step, or {p, cw, ch, ends}; skip(i, j): facets left out; ends: how far
// the first and the last facet (those at the cut) reach over, in texels
function ring(m, prof, a0, st, k, rows, {f = p => p, skip, out, fine = 1, fy = 1, ends = out} = {}) {
  rows.forEach((row, j) => { if (!row) return; const r = typeof row === 'function' ? {p: row} : row, [ra, za] = prof[j], [rb, zb] = prof[j + 1], arc = Math.round((ra + rb) * Math.sin(st / 2 * D) * TX);
    for (let i = 0; i < k; i++) { if (skip && skip(i, j)) continue; const a = a0 + i * st, b = a + st, o = i === 0 || i === k - 1 ? r.ends ?? ends : out; Q(m, [pol(ra, b, za), pol(rb, b, zb), pol(rb, a, zb), pol(ra, a, za)].map(f), r.p, {i, j, s0: -i * (r.cw ?? arc), out: o, fine, fy, cw: r.cw, ch: r.ch}); } });
  return m;
}
const halfDisc = (r, a0, n, s) => { const o = []; for (let i = 0; i <= n; i++) o.push(pol(r, a0 + 180 * i / n)); return o.map(([x, y]) => { const N = [-Math.sin(a0 * D), Math.cos(a0 * D)], d = x * N[0] + y * N[1], k = Math.max(0, s - d); return [x + N[0] * k, y + N[1] * k]; }); };   // the half disc above the line at a0, s inside of it

// ==== the disc =====================================================================================================================================================
const N2 = 16, ST = 180 / N2, LEAF = 14, ZF = .014, ZB = .030, ZI = .006, ZL = .050;               // facets of a half; the leaves (texels); field in front, field of the back, the sunk field inside its hoop, the rails along the cut
// the gilding: old leaf, rubbed dull, laid in whole squares: each has one tone, lightest in the middle and a little lighter above, and differs from its neighbour by a
// step at most. The band between the engraved lines is a step darker, the one outside of them two
const leaf = a0 => c => {
  const i = Math.floor(c.gx / LEAF), j = Math.floor(c.gy / LEAF), X = (i + .5) * LEAF * T, Y = (j + .5) * LEAF * T;
  const a = (((Math.atan2(c.y, c.x) / D - a0) % ST) + ST) % ST - ST / 2, R = Math.hypot(c.x, c.y) * Math.cos(a * D) / Math.cos(ST / 2 * D);        // the radius of the facetted ring this texel lies on
  return {c: RAMP.leaf[clamp(Math.round(6.8 - 2.6 * smooth(.15, 1.0, Math.hypot(X, Y)) + .5 * Y + (rand(i, j, 11) - .5) * .8) - (R > .957 ? 2 : R > .905 ? 1 : 0), 0, 7)], m: M.gold, w: 2};
};
// the thunder fret: a square spiral 9 x 7 on every facet, raised on a dark ground
const KEY = ['#########', '#.......#', '#.#####.#', '#.#...#.#', '#.#.###.#', '#.#.....#', '#.#######'];
const fret = {cw: 11, ch: 9, ends: 0, p: c => { const on = KEY[c.Y - 1]?.[c.X - 1] === '#'; return on ? G(c, 3.7, {amp: 0}) : {c: H('#33200f'), m: M.gold, w: 2}; }};
// what the stroke laid open, from the front to the back: leaf, black lacquer, hemp cloth, wood, lacquer
const layers = (z0, z1) => c => { const z = lerp(z1, z0, (c.Y + .5) / c.Ht), d = z1 - z, e = z - z0; if (c.Y === 0) return G(c, 3, {amp: 0}); if (d < .021) return U(c, .5, {amp: 0}); if (d < .032) return {c: (c.X + c.Y) % 2 ? H('#c2ac84') : H('#9c8660'), m: M.cloth, w: 2, h: 0}; if (e < .010) return U(c, 1, {amp: 0}); return {c: mixc(H('#7a4a2c'), H('#96633d'), vnoise(c.X / 9, c.Y, 5)), m: M.cloth, w: 2, h: 0}; };

function halfOf(a0, core) {
  const m = mesh(TX), u = pol(1, a0), nn = [Math.sin(a0 * D), -Math.cos(a0 * D)], P = (x, s, z) => [u[0] * x - nn[0] * s, u[1] * x - nn[1] * s, z];                    // along the cut, inward from it, z
  // the moulding, three steps down from the rim to the fret, a bead round the field
  ring(m, [[1.400, -.034], [1.400, .024], [1.382, .046], [1.350, .046], [1.341, .033], [1.306, .019], [1.128, .019], [1.121, .031], [1.092, .031], [1.080, .0135]], a0, ST, N2, [
    {ch: 3, p: c => G(c, [3.5, 3, 3][c.Y], {amp: .2})},
    {ch: 1, p: c => G(c, 6, {amp: .2, w: 0})},
    {ch: 2, p: c => G(c, c.Y ? 4 : 5, {amp: .25, w: 0})},
    {ch: 1, p: c => G(c, .8, {amp: 0})},
    {ch: 3, p: c => G(c, [4.6, 3.6, 0][c.Y], {amp: c.Y > 1 ? 0 : .2})},
    fret,
    {ch: 1, p: c => G(c, .3, {amp: 0})},
    {ch: 2, p: c => c.Y ? G(c, 4.5, {amp: .2, w: 0}) : G(c, 5.5, {amp: .2, w: 0})},
    {ch: 1, p: c => G(c, 1.8, {amp: 0})},
  ], {fine: 4});
  sheet(m, halfDisc(1.088, a0, N2, .020), ZF, leaf(a0), {out: 0});
  ring(m, [[.968, ZF + .004], [.884, ZF + .004]], a0, ST, N2, [{ch: 4, p: c => (c.Y === 0 || c.Y === 3 ? {c: H('#6e4f24'), m: M.gold, w: 2} : {a: false})}], {fine: 4});           // two engraved lines
  // the lips of the cut: bare metal, one line of light
  const lip = (x0, x1, z) => Q(m, [P(x0, .036, z), P(x0, -.004, z), P(x1, -.004, z), P(x1, .036, z)], c => (c.Y ? {c: BARE, m: M.paper, w: 0} : G(c, 5.2, {amp: .3, w: 0})), {ch: 2});
  lip(-1.082, 1.082, ZF + .0045); lip(-1.306, -1.128, .0235); lip(1.128, 1.306, .0235);
  // the face of the cut
  const cut = (x0, x1, z0, z1, e0 = 0, e1 = 0) => Q(m, [P(x0, .001, z1 + e0), P(x0, .001, z0), P(x1, .001, z0), P(x1, .001, z1 + e1)], layers(z0, Math.max(z1, z1 + e0)), {ppb: 96, along: 'b'});
  cut(-1.092, 1.092, -ZL, ZF + .0045); for (const s of [1, -1]) { const c2 = (a, b, ...z) => (s > 0 ? cut(a, b, ...z) : cut(-b, -a, z[0], z[1], z[3] || 0, z[2] || 0)); c2(1.346, 1.399, -.036, .045, 0, -.021); c2(1.304, 1.346, -.040, .031); c2(1.086, 1.304, -ZL, .0235); }
  Q(m, [P(-.262, .001, -ZL), P(-.262, .001, -.058), P(.262, .001, -.058), P(.262, .001, -ZL)], c => U(c, 1, {amp: 0}));
  if (core) Q(m, [P(-1.075, .04, 0), P(-1.075, -.04, 0), P(1.385, -.04, 0), P(1.385, .04, 0)], c => U(c, 0, {amp: 0}), {ppb: 8, ch: 1, two: true});                     // the dark core between the halves

  // ---- the back: the wheel of black lacquer that carried the mirror. Its own frame: seen from behind, x to the right
  const f = p => [-p[0], p[1], -p[2]], b0 = 180 - (a0 + 180);
  ring(m, [[1.400, .034], [1.306, .046], [1.296, .029]], b0, ST, N2, [{ch: 4, p: c => (c.Y ? G(c, [5, 3, 3, 4.5][c.Y], {amp: .25}) : G(c, 5, {amp: .2}))}, {ch: 1, p: c => G(c, 0, {amp: 0})}], {f, fine: 4});
  // the felloe: a flat ring, each facet a little lighter toward the top; it rises to a hoop and falls to the sunk field between the spokes
  const up = c => Math.sin((b0 + (c.i + .5) * ST) * D) * .5;
  ring(m, [[1.297, ZB], [.862, ZB], [.806, .046], [.790, ZI - .002]], b0, ST, N2, [
    {p: c => { const y = c.Y, z = c.Ht - 1 - y; return U(c, y < 2 || z < 1 ? .5 : 1.9 + up(c), {amp: 0}); }},
    {ch: 3, p: c => U(c, c.Y === 2 ? 4.6 : 3 + up(c), {amp: 0})},
    {ch: 2, p: c => U(c, .3, {amp: 0})},
  ], {f, fine: 4});
  const fh = p => f(turn('z', b0)(p));                                                             // the sheets of the back lie along the cut, so their edge stays straight
  sheet(m, halfDisc(.800, 0, N2, .020), ZI, c => U({s: 0, t: 0}, 1, {amp: 0}), {f: fh});
  for (let i = 0; i < 4; i++) {
    const a = b0 + 22.5 + 45 * i, S = turn('z', a - 90), q = (x, y, z) => f(S([x, y, z])), w0 = .052, w1 = .070, y0 = 1.302, y1 = .255, z = .062, e = .016, side = k => c => U(c, k, {amp: 0});
    Q(m, [q(-w0, y0, z), q(-w1, y1, z), q(w1, y1, z), q(w0, y0, z)], c => U(c, Math.min(c.X, c.Wt - 1 - c.X) === 0 ? 4.8 : 3.5, {amp: 0}));
    Q(m, [q(-w0 - e, y0, ZI - .002), q(-w1 - e, y1, ZI - .002), q(-w1, y1, z), q(-w0, y0, z)], side(2)); Q(m, [q(w0, y0, z), q(w1, y1, z), q(w1 + e, y1, ZI - .002), q(w0 + e, y0, ZI - .002)], side(.5));
    sheet(m, [0, 1, 2, 3, 4, 5, 6, 7].map(j => pol(.035, 22.5 + 45 * j)), z + .007, c => G(c, c.y - c.x * .4 > .012 ? 5.8 : c.y - c.x * .4 > -.012 ? 4.2 : 2.4, {amp: 0}), {f: p => q(p[0], p[1] + 1.225, p[2]), ppb: 576, out: 0});
  }
  // the hub, black as the wheel; only the cap on its middle is gold
  ring(m, [[.285, ZI], [.262, .062], [.196, .066]], b0, 22.5, 8, [{cw: 30, ch: 4, p: c => U(c, .8, {amp: 0})}, {cw: 30, ch: 3, p: c => U(c, c.Y ? 3 : 4.8, {amp: 0})}], {f});
  sheet(m, halfDisc(.200, 0, 8, 0), .058, c => U({s: 0, t: 0}, 1, {amp: 0}), {f: fh});
  ring(m, [[.105, .058], [0, .078]], b0, 22.5, 8, [{cw: 24, ch: 8, p: c => G(c, c.Y < 2 ? 3 : c.Y < 4 ? 5 : 4, {amp: 0})}], {f, fine: 2, fy: 4});
  // the rails along the cut: the stroke tore the lacquer off; a line of bare metal, the hemp, the wood
  { const L = (x, s, z) => { const p = P(x, s, 0); return [p[0], p[1], -z]; }, W = .060; for (const [a, b] of [[.272, 1.305], [-1.305, -.272]]) {
    Q(m, [L(a, -.004, ZL), L(a, W, ZL), L(b, W, ZL), L(b, -.004, ZL)], c => (c.Y === 0 ? G(c, 5.6, {amp: 0, w: 0}) : c.Y === 1 ? {c: H('#bfae8c'), m: M.cloth, w: 2} : {c: H('#7a4a2c'), m: M.cloth, w: 2}), {ch: 3});
    Q(m, [L(a, W, ZL), L(a, W, ZI), L(b, W, ZI), L(b, W, ZL)], c => U(c, .5, {amp: 0}), {ch: 2}); } }
  return m.map(p => [p[0] - nn[0] * .015, p[1] - nn[1] * .015, p[2]]);                              // a hair of dark between the two lips
}

// ==== the yoke ====================================================================================================================================================
// a boss = a forged shoulder cap of two pieces under one gold rivet: behind, half a dome of three lames, each lying over the lower one; in front the neck, a hood that
// starts over the dome's middle and closes round the root of the arm (local -Y). Together they are the head of the comma
const DOME = [[.300, .052], [.290, .172], [.226, .306], [.088, .386]];
function boss({hz = .425, hl = .30, wide = .235} = {}) {
  const m = mesh(TX), st = 22.5;                                                                   // the dome: half a turn in eight facets
  ring(m, [[.342, ZF], [.335, .050], [.296, .058]], 0, st, 8, [{ch: 2, p: c => G(c, c.Y ? 3 : 1.2, {amp: .2})}, {ch: 2, p: c => G(c, c.Y ? 3.4 : 5.4, {amp: .2, w: 0})}]);
  const lame = k => ({cw: 32, ch: 14, p: c => U(c, c.Y > 11 ? .2 : c.Y < 2 ? k + 1.8 : k, {amp: 0})}), under = {cw: 4, ch: 14, p: c => U(c, .5, {amp: 0})};             // the edge is lit, the end lies dark under the next lame
  for (const [from, by, n] of [[0, st, 8], [-5, 5, 1], [180, 5, 1]]) [[DOME[0], [.286, .170]], [[.300, .160], [.224, .306]], [[.240, .298], [.088, .388]]].forEach((p, i) => ring(m, p, from, by, n, [n > 1 ? lame([1.4, 1.9, 2.5][i]) : under], {out: .6, fine: 4}));   // a narrow leaf more on each side goes under the neck
  ring(m, [[.106, .376], [.074, .438], [0, .450]], 0, 45, 8, [{cw: 24, ch: 6, p: c => (c.Y < 2 ? U(c, 0, {amp: 0}) : G(c, c.Y < 4 ? 3 : 5.4, {amp: 0}))}, {cw: 24, ch: 8, p: c => G(c, c.Y < 2 ? 5 : c.Y < 5 ? 3 : 4.4, {amp: 0, w: 1})}], {fine: 2, fy: 4});
  // the neck: its section narrows from the dome's own outline to the arm's root and keeps the direction of every side, so each side is a flat leaf
  const g = .010, A0 = [[.306, .014], [.300, .176], [.234, .306 + g], [.090, .388 + g]], d1 = unit([-.066, .140, 0]), d2 = unit([-.144, .082, 0]), B = [wide, .19], dx = wide * .32 - B[0], dz = hz - B[1], det = d1[0] * d2[1] - d1[1] * d2[0], l1 = (dx * d2[1] - dz * d2[0]) / det;
  const A3 = [[B[0] + .006 * (B[1] - .014) / .162, .014], B, [B[0] + d1[0] * l1, B[1] + d1[1] * l1], [wide * .32, hz]], whole = a => [...a.map(([x, z]) => [-x, z]), ...[...a].reverse()], E0 = whole(A0), E3 = whole(A3);
  const at = (t, y) => E0.map(([x, z], i) => [lerp(x, E3[i][0], t), y, lerp(z, E3[i][1], t)]), S = [at(0, .012), at(.30, -hl * .37), at(.74, -hl * .70), at(1, -hl)], IN = E3.map(([x, z]) => [x * .80, -hl + .004, z < .1 ? z : .2 + (z - .2) * .80]);
  for (let q = 0; q < 7; q++) {
    const k = [1.2, 1.9, 2.6, 2.9, 2.6, 1.9, 1.2][q];
    for (let i = 0; i < 3; i++) Q(m, [S[i][q], S[i + 1][q], S[i + 1][q + 1], S[i][q + 1]], c => {
      const e = i === 2 ? c.Ht - 1 - c.Y : 99; if (e < 3) return G(c, 5.4, {amp: 0, w: 0}); if (e < 5) return U(c, .3, {amp: 0}); if (i === 0 && c.Y < 2) return U(c, 4.6, {amp: 0});   // the lit edge, the gold mouth
      return (q === 0 && c.X < 8) || (q === 6 && c.X > c.Wt - 9) ? G(c, 4.2, {amp: 0}) : U(c, k, {amp: 0}); }, {cw: 32, ch: 12, along: 'b', ...(q % 6 ? {fine: 4} : {fine: 2, fy: 4})});              // and the gold foot, which goes on from the seat ring
    Q(m, [S[3][q], IN[q], IN[q + 1], S[3][q + 1]], c => (c.Y < 2 ? G(c, 3, {amp: 0}) : U(c, 0, {amp: 0})), {cw: 24, ch: 6, along: 't'});
  }
  sheet(m, whole(A3).reverse().map(([x, z]) => [x * .97, z * .985]), -hl + .035, c => ({c: PAL.ink, m: M.lacquer, w: 3}), {f: ([x, z, y]) => [x, y, z], out: 0});          // a dark floor inside the mouth
  return m;
}
const DIR = armDirs(), LOW = P3.disc[1] - 2.12, BACK = -.122 - P3.disc[2];                          // where each arm goes from its boss; how much higher the disc hangs than the beam was drawn for; how far before the disc her back is
function yoke() {
  const m = mesh(TX);
  P3.roots.forEach((a, i) => m.add(boss(i === 2 ? {hz: .374, hl: .27, wide: .200} : {}).map(chain(turn('z', DIR[i] + 90), move(pol(P3.sock, a))))));
  // the strap: flat on the disc from one lower boss to the other, just under the line of her crown, so that the field between her horns stays free
  const Z = .046, edge = c => U(c, Math.min(c.Y, c.Ht - 1 - c.Y) === 0 ? 2.5 : 1.2, {amp: 0}), yb = -.38, w = .055, X = [-.10, .30];
  Q(m, [[X[0], yb + w, Z], [X[0], yb - w, Z], [X[1], yb - w, Z], [X[1], yb + w, Z]], edge); Q(m, [[X[0], yb + w, ZF], [X[0], yb + w, Z], [X[1], yb + w, Z], [X[1], yb + w, ZF]], c => U(c, 1, {amp: 0})); Q(m, [[X[0], yb - w, Z], [X[0], yb - w, ZF], [X[1], yb - w, ZF], [X[1], yb - w, Z]], c => U(c, .5, {amp: 0}));
  // the beam: from the strap down past the braid on her right side, forward to the plate on her back
  const L = [[.040, -.345, .035], [-.010, -.470, .170], [-.105, -.72 - (LOW - .18) * .8, .345], [-.130, -.84 - LOW, BACK - .025]], hw = [.050, .055, .055, .060], hd = [.022, .035, .042, .035];
  const F = L.map((p, i) => { const t = unit(sub(L[Math.min(3, i + 1)], L[Math.max(0, i - 1)])), Y = unit(sub([0, 0, 1], mul(t, t[2]))), X = cross(Y, t), v = (x, y) => add(p, add(mul(X, x * hw[i]), mul(Y, y * hd[i]))); return [v(-1, 1), v(1, 1), v(1, -1), v(-1, -1), v(-1, 1)]; });
  for (let i = 0; i < 3; i++) for (let q = 0; q < 4; q++) Q(m, [F[i][q], F[i + 1][q], F[i + 1][q + 1], F[i][q + 1]], c => { const e = Math.min(c.X, c.Wt - 1 - c.X); return i === 2 && c.Y > c.Ht - 3 ? G(c, 4, {amp: .2}) : U(c, e === 0 ? 2.5 : [.8, .8, .5, .8][q], {amp: .2}); });
  { const x0 = -.215, x1 = .035, y0 = -.945 - LOW, y1 = -.775 - LOW, z0 = BACK - .028, z1 = BACK + .022, g = c => { const e = Math.min(c.X, c.Wt - 1 - c.X, c.Y, c.Ht - 1 - c.Y); return e === 0 ? G(c, 4, {amp: .2}) : U(c, 2, {amp: .2}); }, s = c => G(c, 3, {amp: .2});
    Q(m, [[x1, y1, z0], [x1, y0, z0], [x0, y0, z0], [x0, y1, z0]], g); Q(m, [[x1, y1, z1], [x1, y0, z1], [x1, y0, z0], [x1, y1, z0]], s); Q(m, [[x0, y1, z0], [x0, y0, z0], [x0, y0, z1], [x0, y1, z1]], s); Q(m, [[x0, y1, z0], [x0, y1, z1], [x1, y1, z1], [x1, y1, z0]], s); }
  return m;
}

export function models(phase) {
  if (phase !== 3) return {parts: {}};
  return {parts: {disc_a: halfOf(P3.cut, true), disc_b: halfOf(P3.cut + 180, false), yoke: yoke()}};
}
