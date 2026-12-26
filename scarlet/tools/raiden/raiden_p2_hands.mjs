// 라이덴's armour, phase 2: the two huge free hands (gh_l, gh_r) that float low before her, palms up, open and heavy like the hands of a seated temple guardian.
// Frame: +X = her left, +Y = the side the palm looks to, +Z = where the fingers point; the origin is the middle of the palm. gh_l is a left hand: with the palm up and
// the fingers away from her the thumb lies on her outer side (+X), the little finger toward her middle. gh_r = its mirror image.
//
// How it is built: a dark hand (core, pads, palm) and over its back a pale gauntlet. Every phalanx has one plate, wide at its lower end, and out of that end the next one comes.
// The back of the hand: one great plate and under its lip the knuckle lame with the gold line at the root of the fingers. The palm is a hollow with a flat gold ring on its floor.
// At the wrist a closed cuff of three lames on paired cords; the hand floats, so one sees into the cuff: a dark wall and a dark floor.
import {mesh, fan, M, add, sub, mul, unit, cross, dot, len, lerp, lerp3, clamp, D, qa, qm, qr} from './raiden_kit.mjs';
import {PAL, gold, mixc, dim} from './mats.mjs';
import {P2} from './raiden_rig.mjs';

const PPB = 48, FINER = 4;

// ---- faces that meet cleanly (from raiden_p3_arms) ---------------------------------------------------------------------------------------------------------
// the place (0..1, 0..1) of the point (a, b) in the quad q (2D: top left, bottom left, bottom right, top right)
function inside(q, a, b) {
  const [A, B, C, E] = q, e = [E[0] - A[0], E[1] - A[1]], f = [B[0] - A[0], B[1] - A[1]], g = [A[0] - E[0] + C[0] - B[0], A[1] - E[1] + C[1] - B[1]], h = [a - A[0], b - A[1]], X = (p, r) => p[0] * r[1] - p[1] * r[0];
  const k2 = X(g, f), k1 = X(e, f) + X(h, g), k0 = X(h, e); let v;
  if (Math.abs(k2) < 1e-9) v = -k0 / (k1 || 1e-12); else { const w = Math.sqrt(Math.max(0, k1 * k1 - 4 * k0 * k2)), v1 = (-k1 - w) / (2 * k2), v2 = (-k1 + w) / (2 * k2), far = x => Math.max(0, -x, x - 1); v = far(v1) < far(v2) ? v1 : v2; }
  const dx = e[0] + g[0] * v, dy = e[1] + g[1] * v; return [Math.abs(dx) > Math.abs(dy) ? (h[0] - f[0] * v) / (dx || 1e-12) : (h[1] - f[1] * v) / (dy || 1e-12), v];
}
// the distance (texels) from the line through a and b, for a picture whose corners are P
const toSide = (P, a, b) => { const [ax, ay] = P[a], dx = P[b][0] - ax, dy = P[b][1] - ay, l = Math.hypot(dx, dy); return l < 1e-3 ? () => 99 : (x, y) => Math.abs((x - ax) * dy - (y - ay) * dx) / l; };
// one flat facet, corners [top left, bottom left, bottom right, top right] seen from outside (two of them may be one point). Its picture stands along the edge `base` ('l' 'r' 't' 'b');
// where another edge runs aslant the cells are an eighth of a texel broad that way (a quarter if both do and the face is large), so no step of an edge is seen. The painter gets du, dr, dn, dd = the distance from the left, right,
// upper, lower edge in texels, s, t = the place between the edges, n = the way the facet looks, i, j = its number
function facet(m, P, paint, {base = 'l', ppb = m.ppb, i = 0, j = 0, out = .5, two = false, ...info} = {}) {
  const [A, B, C, E] = P, n = unit(cross(sub(C, A), sub(E, B))), flat = v => sub(v, mul(n, dot(v, n)));
  let e = {l: sub(A, B), r: sub(E, C), t: sub(E, A), b: sub(C, B)}[base]; if (len(e) < 1e-4) e = {l: sub(E, C), r: sub(A, B), t: sub(C, B), b: sub(E, A)}[base];
  let Up, R; if (base === 'l' || base === 'r') { Up = unit(flat(e)); R = cross(Up, n); } else { R = unit(flat(e)); Up = cross(n, R); }
  const o = mul(add(add(A, B), add(C, E)), .25), q = P.map(p => [dot(sub(p, o), R), dot(sub(p, o), Up)]), xs = q.map(a => a[0]), ys = q.map(a => a[1]), x0 = Math.min(...xs), x1 = Math.max(...xs), y0 = Math.min(...ys), y1 = Math.max(...ys);
  const w = (x1 - x0) * ppb, h = (y1 - y0) * ppb, slant = (k, a, b) => Math.abs(q[a][k] - q[b][k]) * ppb, sx = Math.max(slant(0, 0, 1), slant(0, 3, 2)) > .2, sy = Math.max(slant(1, 0, 3), slant(1, 1, 2)) > .2, both = w * h < 60 ? 2 * FINER : FINER, fx = sx ? (sy ? both : 2 * FINER) : 1, fy = sy ? (sx ? both : 2 * FINER) : 1;
  const pt = (x, y) => add(o, add(mul(R, x), mul(Up, y))), T = q.map(([x, y]) => [(x - x0) * ppb, (y1 - y) * ppb]), [du, dd, dr, dn] = [[0, 1], [1, 2], [2, 3], [3, 0]].map(([a, b]) => toSide(T, a, b));
  const pic = c => { const [s, t] = inside(q, lerp(x0, x1, c.u), lerp(y1, y0, c.v)), x = c.u * w, y = c.v * h; return paint({...c, ...info, s: clamp(s), t: clamp(t), v: clamp(t), x, y, w, hh: h, nn: n, i, j, du: du(x, y), dd: dd(x, y), dr: dr(x, y), dn: dn(x, y)}); };
  m.f.push({P: [pt(x0, y1), pt(x0, y0), pt(x1, y0), pt(x1, y1)], poly: q.map(([x, y]) => [(x - x0) / (x1 - x0), (y1 - y) / (y1 - y0)]), paint: pic, uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: w, H: h, cells: [Math.max(1, Math.round(w)) * fx, Math.max(1, Math.round(h)) * fy], ppb, two, i, j, align: 'v', out});
  return m;
}
// a flat face of any outline, its edge as fine; the painter gets e(k) = the distance from the edge k .. k + 1, e() = from the nearest one (texels)
function sheet(m, pts, n, paint, {ppb = m.ppb, up, fine = FINER, out = .5} = {}) {
  fan(m, pts, n, paint, ppb, up ? {up, out} : {out}); const f = m.f.at(-1), P = f.poly.map(([a, b]) => [a * f.W, b * f.H]), L = P.map((_, k) => toSide(P, k, (k + 1) % P.length)); f.cells = [Math.max(1, Math.round(f.W)) * fine, Math.max(1, Math.round(f.H)) * fine];
  f.paint = c => paint({...c, e: k => (k === undefined ? Math.min(...L.map(d => d(c.u * f.W, c.v * f.H))) : L[k](c.u * f.W, c.v * f.H))}); return m;
}
// a skin through rows of points: seen from outside the points of a row run to the right, the rows downward
function skin(m, rows, paint, {lean = () => 'l', from = 0, to = rows[0].length - 2, j0 = 0, sides = false, ...info} = {}) {
  for (let j = 0; j + 1 < rows.length; j++) for (let i = from; i <= to; i++) facet(m, [rows[j][i], rows[j + 1][i], rows[j + 1][i + 1], rows[j][i + 1]], paint, {base: lean(i, j), i, j: j + j0, ...(sides && (i === 0 || i === to) ? {two: true} : {}), last: j + 2 === rows.length, ...info});
  return m;
}
// a facet whose four corners do not lie in one plane becomes two triangles, folded along the diagonal where they bend less
function fold(m, [A, B, C, E], paint, o = {}) {
  const N = (a, b, c) => unit(cross(sub(b, a), sub(c, a))), p1 = N(A, B, C), p2 = N(A, C, E), q1 = N(A, B, E), q2 = N(B, C, E), nn = unit(add(p1, p2)), far = {dn: 99}, under = {dd: 99};
  if (dot(p1, p2) > .99995) return facet(m, [A, B, C, E], paint, o);
  if (dot(p1, p2) >= dot(q1, q2)) { facet(m, [A, B, C, C], c => paint({...c, ...far, nn}), {...o, base: 'b'}); return facet(m, [A, A, C, E], c => paint({...c, ...under, nn}), {...o, base: 't'}); }
  facet(m, [E, B, C, C], c => paint({...c, ...far, nn}), {...o, base: 'b'}); return facet(m, [A, B, B, E], c => paint({...c, ...under, nn}), {...o, base: 't'});
}
// the mirror image; a face with a cut outline has to turn its outline over too
function mirrored(m) { const o = m.mirrored(); o.f.forEach(f => { if (f.poly) f.poly = f.poly.map(([a, b]) => [1 - a, b]); }); return o; }

// ---- paints ------------------------------------------------------------------------------------------------------------------------------------------------
const G = gold({seed: 7}), INK = {c: PAL.ink, m: M.cloth, w: 3};
const GOLD = k => c => { const t = G({...c, v: .5}); return {...t, c: dim(t.c, k), h: undefined}; };
// what looks down stands in the shade of the game's light (at rest the backs of the hands do): its colour is mixed that much lighter, so that the plate stays the same violet all round
const REST = qm(qa('y', P2.ghT[0]), qa('z', P2.ghT[1]), qa('x', P2.ghT[2])), shade = n => { const w = qr(REST, n), d = [[.16165, .80823, -.56576], [-.16165, .80823, .56576]].reduce((s, l) => s + Math.max(0, dot(l, w)), 0); return lerp(1, .84 / Math.min(1, d * .6 + .4), .74); };
// the pale lacquer: worn, a deeper violet in the field, no noise. k moves it between its dark and its light
const P0 = [112, 97, 150], P1 = [142, 126, 182], LIP = [187, 167, 238], RIDGE = [162, 145, 204], UNDER = [58, 48, 88];
const snap = v => clamp(Math.round((v - 4) / 8), 0, 31) * 8;                                   // to the nearest colour the texture can hold, so that the hue stays
const lac = (col, n, w = 2, top = 218) => { const k = Math.min(shade(n), (col === LIP ? 252 : top) / Math.max(...col)); return {c: mul(col, k).map(snap), m: M.lacquer, w}; }, pale = (c, k = .5) => lac(mixc(P0, P1, k), c.nn);
// a plate: the edge of its lower end one texel wide and light, under the lip of the plate before it the shade
const plate = c => {
  if (c.last && c.dd < 1) return lac(LIP, c.nn);
  if ((c.i === 0 && c.du < .8) || (c.i === c.n - 1 && c.dr < .8)) return lac(RIDGE, c.nn);
  if (c.shade && c.j === 0 && c.dn < c.shade) return lac(UNDER, c.nn, 3);
  return pale(c, c.great && c.dd > 2.9 && c.dd < 3.8 ? -.35 : c.last && c.dd < 3 ? .75 : .42);
};
// the dark lacquer: a few fixed tones of one hue, one a facet; k = 0 the gaps .. 7 its light
const RAMP = [[16, 16, 24], [24, 24, 40], [32, 24, 48], [40, 32, 64], [48, 40, 72], [56, 48, 88], [64, 56, 96], [72, 64, 112]], dark = (k, w = 2) => ({c: RAMP[clamp(Math.round(k), 0, 7)], m: M.lacquer, w});
// the lower end of a plate: its thickness, one texel wide, laid along every edge of it (S: the section from the +x edge round the back; N: the way the end looks; the middle: c); behind it the dark
const TH = 1.1 / PPB;
function lipEnd(m, S, N, up, was = n => n) {
  const n = S.length, side = S.slice(1).map((p, i) => unit(cross(N, sub(p, S[i])))), c = mul(S.reduce((s, p) => add(s, p), [0, 0, 0]), 1 / n), sg = dot(side[1], sub(c, S[1])) > 0 ? 1 : -1, I = S.map((p, i) => {
    const a = mul(side[Math.max(0, i - 1)], sg), b = mul(side[Math.min(n - 2, i)], sg); return add(p, mul(add(a, b), TH / (1 + dot(a, b)))); });
  for (let i = 0; i + 1 < n; i++) facet(m, [I[i + 1], S[i + 1], S[i], I[i]], c => lac(LIP, was(c.nn)), {base: 'b', i});
  return sheet(m, S.map((p, i) => add(lerp3(p, I[i], .5), mul(N, -.004))), N, () => INK, {up, fine: 2});
}

// ---- a finger ------------------------------------------------------------------------------------------------------------------------------------------------
// the section of a plate, half breadth = 1, half height = 1: from its edge on the +x side round the back to the edge on the -x side; of the dark core from -x over the palm's side to +x
const SEC = [[1, .16], [1, -.38], [.56, -1], [-.56, -1], [-1, -.38], [-1, .16]], CORE = [[-.965, -.02], [-.56, .86], [.56, .86], [.965, -.02]];
// root: the first joint, dir: where the first phalanx points, palm: where its inner side looks; seg: for every phalanx {a, b half breadth and height, l length, bend: how far it turns to the palm}
// as: the same finger in the open hand. Its plates are painted for the way they look there, so that a plate keeps its texels when the hand changes its shape
function digit({root, dir, palm, seg}, {ball = false, as} = {}) {
  const m = mesh(PPB); let o = root, Z = unit(dir), Y = unit(sub(palm, mul(Z, dot(palm, Z)))); const X = cross(Y, Z), n = seg.length;
  const tilt = (Y, Z, a) => { const c = Math.cos(a * D), s = Math.sin(a * D); return [sub(mul(Y, c), mul(Z, s)), add(mul(Z, c), mul(Y, s))]; };       // turned by a to the palm
  let y0, z0, x0; if (as) { z0 = unit(as.dir); y0 = unit(sub(as.palm, mul(z0, dot(as.palm, z0)))); x0 = cross(y0, z0); }
  seg.forEach((g, k) => {
    [Y, Z] = tilt(Y, Z, g.bend); if (as) [y0, z0] = tilt(y0, z0, as.seg[k].bend); const wY = y0, wZ = z0, was = as ? n => add(mul(x0, dot(n, X)), add(mul(wY, dot(n, Yk)), mul(wZ, dot(n, Zk)))) : n => n; const O = o, Yk = Y, Zk = Z, last = k === n - 1, nx = seg[k + 1], at = (x, y, z) => add(O, add(mul(X, x), add(mul(Yk, y), mul(Zk, z)))), row = (S, z, w = 1, h = w, up = 0) => S.map(([x, y]) => at(x * g.a * w, y * g.b * h + up, z));
    const lap = last ? 0 : .22 * g.b, L = g.l, end = L + lap;
    // the dark: a floor inside the plate, so that no slit is open
    m.quad([at(-g.a * .99, .05 * g.b, -.02), at(-g.a * .99, .05 * g.b, last ? L * .6 : end - .004), at(g.a * .99, .05 * g.b, last ? L * .6 : end - .004), at(g.a * .99, .05 * g.b, -.02)], () => INK);
    // the core on the palm's side: a pad with a crease before and behind it, both in the plane that halves the bend
    const half = (h, bend, z) => { const [y] = tilt(Yk, Zk, -bend / 2 * (z ? -1 : 1)); return CORE.map(([a, b], i) => { const q = i === 1 || i === 2 ? h : 1; return add(add(O, mul(Zk, z)), add(mul(X, a * g.a), mul(y, b * g.b * q))); }); };
    const e = .20 * L, crease = .70, rows = [k ? half(crease, g.bend, 0) : row(CORE, -.05), k || ball ? row(CORE, e) : null, ...(last ? [row(CORE, L * .64), row(CORE, L, .58, .60)] : [row(CORE, L - e), half(crease, nx.bend, L)])].filter(Boolean);
    skin(m, rows, c => { const f = c.i === 1 ? 5 : 3, a = (k ? c.j === 0 : false) || (c.last && !last); return a && (c.j === 0 && k ? c.dn : c.dd) < .8 ? dark(0, 3) : dark(f - (a ? 1 : 0)); }, {lean: (i, j) => (k && j === 0 ? 'lbr'[i] : !last && j === rows.length - 2 ? 'ltr'[i] : 'llr'[i])});
    // the plate over its back
    if (last) {
      skin(m, [row(SEC, -.02), row(SEC, L * .64), row(SEC, L, .60, .62)], c => (c.j === 1 ? pale({nn: was(c.nn)}, .5) : plate({...c, nn: was(c.nn), last: false})), {lean: i => 'lbbbr'[i], n: 5, sides: true, shade: lapOf(seg, k)});
      const S = row(SEC, L, .60, .62), K = row(CORE, L, .58, .60); sheet(m, [...S, K[1], K[2]], Zk, c => (c.e(5) + c.e(7) > 0 && Yside(c) ? dark(5) : pale({nn: was(Zk)}, .6)), {up: Yk});
      function Yside(c) { return c.v * (.86 * .60 + .62) < .86 * .60 - .16 * .62; }
    } else {
      skin(m, [row(SEC, -.02), row(SEC, end)], c => plate({...c, nn: was(c.nn)}), {lean: i => 'lbbbr'[i], n: 5, sides: true, shade: k || ball ? lapOf(seg, k) : 0});
      lipEnd(m, row(SEC, end), Zk, Yk, was);
    }
    o = at(0, 0, L);
  });
  return m;
}
const lapOf = (seg, k) => (k ? (.22 * seg[k - 1].b + .02) * PPB + 1.6 : 0);
const deg = (yaw, pitch = 0) => [Math.sin(yaw * D) * Math.cos(pitch * D), Math.sin(pitch * D), Math.cos(yaw * D) * Math.cos(pitch * D)];
const phal = (a, b, L, bend, thin = [1, .90, .81]) => L.map((l, k) => ({a: a * thin[k], b: b * thin[k], l, bend: bend[k]}));

// ---- the hand ------------------------------------------------------------------------------------------------------------------------------------------------
// the line of the knuckles: an arc over the breadth of the hand, furthest out at the middle finger
const arcZ = x => .475 - (x - .10) ** 2 * .52, AX = .004;
export const FINGERS = [                                                                      // index, middle, ring, little finger
  {root: [.352, AX, arcZ(.352) - .03], dir: deg(8), palm: [.05, 1, 0], seg: phal(.106, .100, [.275, .190, .170], [6, 13, 11])},
  {root: [.120, AX - .008, arcZ(.120) - .03], dir: deg(2), palm: [0, 1, 0], seg: phal(.110, .104, [.300, .215, .180], [8, 15, 12])},
  {root: [-.114, AX - .004, arcZ(-.114) - .03], dir: deg(-4), palm: [0, 1, 0], seg: phal(.106, .100, [.285, .200, .172], [10, 17, 13])},
  {root: [-.338, AX + .006, arcZ(-.338) - .03], dir: deg(-12), palm: [-.05, 1, 0], seg: phal(.094, .090, [.215, .150, .145], [12, 19, 14])},
];
export const THUMB = {root: [.158, .020, -.350], dir: deg(42, 9), palm: [-.42, .9, 0], seg: [{a: .150, b: .148, l: .365, bend: 0}, {a: .128, b: .116, l: .265, bend: 6}, {a: .116, b: .104, l: .235, bend: 14}]};
// ---- the four shapes -----------------------------------------------------------------------------------------------------------------------------------------
// the same hand, only fingers and thumb are bent differently. bent(i, yaw, pitch, bend): the finger i pointed another way
// and, for the hand's edge, its root moved along the knuckles
const bent = (i, yaw, pitch, bend, x) => ({...FINGERS[i], ...(x === undefined ? {} : {root: [x, AX - .003, arcZ(x) - .03]}), dir: deg(yaw, pitch), seg: FINGERS[i].seg.map((g, k) => ({...g, bend: bend[k]}))}), thumbs = (yaw, pitch, palm, bend, root = THUMB.root) => ({...THUMB, root, dir: deg(yaw, pitch), palm, seg: THUMB.seg.map((g, k) => ({...g, bend: bend[k]}))});
export const SHAPES = {
  open: {fingers: FINGERS, thumb: THUMB},
  mid: {fingers: [bent(0, 2, 0, [18, 28, 22], .336), bent(1, 0, 0, [20, 30, 23], .106), bent(2, -1, 0, [21, 31, 24], -.124), bent(3, -3, 0, [22, 31, 24], -.342)], thumb: thumbs(37, 17, [-.8, .35, 0], [0, 14, 13])},
  knife: {fingers: [bent(0, -2.3, 0, [1, 2, 2], .306), bent(1, -1.4, 0, [1, 2, 2], .083), bent(2, -.2, 0, [1, 2, 2], -.140), bent(3, 1, 0, [1, 2, 2], -.347)], thumb: thumbs(33, 27, [-.85, -.5, 0], [0, 26, 10], [.166, .042, -.345])},
  plant: {fingers: [bent(0, 16, -14.77, [0, 32, 30]), bent(1, 4, -15.31, [0, 32, 30]), bent(2, -9, -14.66, [0, 32, 30]), bent(3, -24, -11.86, [0, 32, 30])], thumb: thumbs(58, -4.71, [-.42, .9, 0], [0, 14, 16])},
};
// the ground under the hand `plant`: the plane y = h + k z of the hand's frame (as drawn), the hand lies on the side of smaller y. The rim of the cuff, the heel, the finger tips and the thumb touch it
export const PLANT = {h: .1887, k: -.0478};
// the section of the back of the hand, from the edge on the thumb's side round the back to the edge on the other side
const BACK = [[.487, .05], [.487, -.055], [.405, -.135], [.130, -.162], [-.130, -.162], [-.385, -.130], [-.470, -.045], [-.470, .05]];
// the same section at the wrist: every side keeps its slope and only gets shorter, so the facets between the two are flat
const WRIST = (() => { const k = [1.0, .80, .50, .50, .50, .80], P = [[.268, .068]]; for (let i = 0; i < 6; i++) { const d = sub([...BACK[i + 1], 0], [...BACK[i], 0]), p = P.at(-1); P.push([p[0] + d[0] * k[i], p[1] + d[1] * k[i]]); } P.push([P[6][0], .068]); return P; })();
function hand() {
  const m = mesh(PPB), row = (S, k, z, up = 0) => S.map(([x, y]) => [x * k, y * k + up, z]), lean = i => 'lbbbbbr'[i];
  // the great plate over the back, its lower end wide and light
  const E = row(BACK, 1.05, .175); skin(m, [row(WRIST, 1.05, -.43), E], plate, {lean, n: 7, sides: true, great: true}); lipEnd(m, E, [0, 0, 1], [0, 1, 0]);
  // the knuckle lame under it, and the gold line at the root of the fingers: a narrow rim, a hand's breadth thick; behind the rim it is dark
  const B0 = row(BACK, 1, .14), B1 = B0.map(([x, y]) => [x, y, arcZ(x)]), r = p => [p[0] * 1.012, p[1] - .009, p[2] - .004], R0 = B1.map(p => add(r(p), [0, 0, -.022])), R1 = B1.map(p => add(r(p), [0, 0, .010]));
  skin(m, [B0, B1], c => (c.j === 0 && c.dn < .035 * PPB + 2 ? lac(UNDER, c.nn, 3) : pale(c, .4)), {lean: i => 'lrrlllr'[i], n: 7});
  skin(m, [R0, R1], GOLD(1), {lean: () => 't'});
  // ---- the palm: from the ring on its floor the hollow rises to the ball of the thumb, the heel, the pads of the fingers, and falls to the edge of the back plate
  const C0 = [-.035, .020], RING = [.178, .136], Y0 = .042, ring = (r, y) => Array.from({length: 12}, (_, k) => { const a = (k * 30 + 15) * D; return [C0[0] + Math.sin(a) * r, y, C0[1] + Math.cos(a) * r]; });
  const yF = .108, front = x => [x, yF, arcZ(x) + .006];
  const O = [front(.12), front(.355), front(.466), [.405, .000, -.04], [.268, .02, -.42], [.09, .10, -.42], [-.09, .10, -.42], [-.262, .02, -.42], [-.398, .000, -.04], front(-.446), front(-.340), front(-.12)];
  const C = [[.105, .146, .335], [.285, .146, .295], [.385, .136, .225], [.310, .150, -.02], [.215, .160, -.22], [.070, .150, -.275], [-.085, .150, -.275], [-.200, .185, -.225], [-.315, .190, -.03], [-.365, .154, .180], [-.280, .148, .265], [-.120, .146, .325]];
  const tone = c => dark(c.nn[1] > .93 ? 5 : 4), A = ring(RING[0], Y0), B = ring(RING[1], Y0 - .010);
  // seen from above with the outside down in the picture the ring runs to the right as k grows
  const In = k => (k < 3 || k > 8 ? add(O[k], [0, 0, -.007]) : O[k]);                       // (at the fingers it ends under the gold bevel)
  for (let k = 0; k < 12; k++) {
    const l = (k + 1) % 12;
    fold(m, [A[k], C[k], C[l], A[l]], c => tone(c), {base: 't', i: k});
    fold(m, [C[k], In(k), In(l), C[l]], tone, {base: 'b', i: k});
    facet(m, [B[k], A[k], A[l], B[l]], c => (c.dd < .7 ? dark(0, 3) : GOLD(c.dn < .8 ? .72 : 1.05)(c)), {base: 'b', i: k});
  }
  sheet(m, B, [0, 1, 0], () => dark(1));
  // the end of the hand, out of which the fingers come: dark, with the gold line above and below
  const bot = [6, 5, 4, 3, 2, 1].map(i => R1[i]), up6 = [O[9], O[10], O[11], O[0], O[1], O[2]];
  const low = p => add(p, [0, -.010, 0]);
  for (let k = 0; k < 5; k++) facet(m, [low(up6[k]), bot[k], bot[k + 1], low(up6[k + 1])], c => (c.dd < 1 ? GOLD(.85)(c) : INK), {base: 'b'});
  // the gold line on the palm's side: a narrow bevel over the edge
  skin(m, [up6.map(([x, y, z]) => [x, y + .016, z - .018]), up6.map(([x, y, z]) => [x, y - .014, z + .012])], GOLD(.95), {lean: () => 'b'});
  // the dark between the pads and the edge of the back plate: narrow strips inside the shell, laid along its edge
  for (const [x, L] of [[1, [[.276, -.42], [.506, .172], [.483, .172], [.483, arcZ(.483)]]], [-1, [[.269, -.42], [.489, .172], [.466, .172], [.466, arcZ(-.466)]]]]) for (const k of [0, 2]) {
    const [a, b] = [L[k], L[k + 1]], p = ([u, v], d) => [x * (u - d), .022, v];
    facet(m, x > 0 ? [p(a, .09), p(b, .09), p(b, 0), p(a, 0)] : [p(a, 0), p(b, 0), p(b, .09), p(a, .09)], () => INK, {base: x > 0 ? 'r' : 'l', out: .2});
  }
  // the sides of the hand under its pads
  for (const [a, b, x] of [[O[3], O[2], 1], [O[9], O[8], -1]]) { const f = x > 0 ? b : a, g = [f[0], -.01, f[2]]; facet(m, x > 0 ? [b, g, a, a] : [b, b, g, a], () => dark(3), {base: x > 0 ? 'l' : 'r'}); }
  return m;
}

// ---- the cuff ------------------------------------------------------------------------------------------------------------------------------------------------
const OV = [.322, .176], oval = (d, z, n = 12) => Array.from({length: n}, (_, i) => { const t = (i + .5) / n * 2 * Math.PI, e = (v, q) => Math.sign(v) * Math.abs(v) ** q; return [-e(Math.sin(t), .8) * (OV[0] + d), .004 + e(Math.cos(t), .8) * (OV[1] + d), z]; });
// lames: [where it begins, how far out, where it ends, how far out], from the hand to the open end
const LAMES = [[-.385, .004, -.545, .026], [-.500, .008, -.675, .034], [-.630, .014, -.800, .042]];
function cuff() {
  const m = mesh(PPB), ring = (d, z) => { const o = oval(d, z); return [...o, o[0]]; };
  const rows = LAMES.map(([a, d, b, e]) => [ring(d, a), ring(e, b)]);
  rows.forEach(([a, b], j) => {
    skin(m, [a, b], c => {
      const x = c.x - c.w / 2, k = Math.abs(x), y = Math.floor(c.y + j * 5);
      if (c.i % 2 === 0 && k < 1.5 && k > .5 && (j < 2 || c.t < .8)) return {c: y % 3 ? mixc(PAL.cord, PAL.cord_hi, .45) : PAL.cord, m: M.cloth, w: 2};
      return plate({...c, i: 3, last: true, shade: j ? (.045 * PPB) + 1.6 : 0});
    }, {lean: () => 'b', n: 99, two: true});
    if (j < 2) sheet(m, oval(LAMES[j][3] - .004, LAMES[j][2] + .007), [0, 0, -1], () => INK, {up: [0, 1, 0], fine: 2, out: 0});
  });
  sheet(m, oval(LAMES[0][1] - .004, LAMES[0][0] - .012).reverse(), [0, 0, 1], () => INK, {up: [0, 1, 0], fine: 2, out: 0});
  // the gold rim, the wall and the floor of the dark inside
  const z = LAMES[2][2]; skin(m, [ring(.050, z + .012), ring(.054, z - .026)], GOLD(1), {lean: () => 'b'}); skin(m, [ring(.054, z - .026), ring(.016, z - .026)], GOLD(.85), {lean: () => 't'});
  skin(m, [ring(.036, z + .012), ring(.050, z + .012)], GOLD(.8), {lean: () => 'b'});
  skin(m, [ring(.016, z - .026), ring(-.030, z + .17)], c => dark(3 - 3 * c.t, 3), {lean: () => 't'}); sheet(m, oval(-.030, z + .17), [0, 0, -1], () => INK, {up: [0, 1, 0], fine: 1});
  return m;
}

// the pieces of the left hand in one of its shapes
export const pieces = n => { const {fingers, thumb} = SHAPES[n], as = (f, o) => (f === o ? null : o); return {hand: hand(), cuff: cuff(), ...Object.fromEntries(fingers.map((f, i) => ['f' + i, digit(f, {as: as(f, FINGERS[i])})])), thumb: digit(thumb, {ball: true, as: as(thumb, THUMB)})}; };
export function models() {
  const states = {}; for (const n of Object.keys(SHAPES)) { const l = mesh(PPB).add(...Object.values(pieces(n))); states['gh_l_' + n] = l; states['gh_r_' + n] = mirrored(l); }
  return {parts: {gh_l: states.gh_l_open, gh_r: states.gh_r_open}, states};
}
