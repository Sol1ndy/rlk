// The three black arms of phase 3: the puppet arms of phase 2 without their pale sleeves. Folded on the disc they are the three commas of her crest; the shoulder cap of each belongs to its upper arm and turns with it.
// Frames: +Z = to the front, away from the disc. The arm turns to -X at the elbow, so +X is the OUTER side of the comma all along (upper arm, forearm, open hand).
// Upper arm: from the middle of its shoulder (the origin) to the elbow (0, -1.2, 0). Forearm: from the elbow (the origin) to the wrist (0, -1.12, 0).
import {mesh, fan, tube, M, add, sub, mul, dot, cross, unit, len, lerp, clamp, flipX, qr, D} from './raiden_kit.mjs';
import {PAL, gold, plain, mixc, dim, vnoise} from './mats.mjs';
import {P3, FIST} from './raiden_rig.mjs';

// ---- measures (blocks) --------------------------------------------------------------------------------------------------------------------
const UP = P3.up, FO = P3.fo, PPB = 48, FINE = 64;
// a cross-section of a limb, half its breadth = 1: flat in front, flatter at the back (the disc lies there); counted from the front to +X and round
const SEC = [[-.42, .79], [.42, .79], [.80, .55], [1, .17], [1, -.20], [.72, -.52], [.26, -.64], [-.26, -.64], [-.72, -.52], [-1, -.20], [-1, .17], [-.80, .55]];
// [y, half the breadth, how far the limb is bowed to its outer side]: from the hood of the shoulder to the wrist one line that only gets narrower, like the tail of a comma
const LIMB_U = [[-.245, .186, -.004], [-.460, .188, .018], [-.680, .177, .036], [-.870, .162, .030], [-1.030, .146, .004]], LIMB_U3 = LIMB_U.map(([y, r, c], i) => [y, r - [.012, .008, .003, 0, 0][i], c]);   // (the third shoulder has the narrower hood)
const LIMB_F = [[-.175, .143, .003], [-.36, .140, .034], [-.58, .130, .048], [-.82, .114, .036], [-1.045, .096, .004]];
const ELBOW = .136, BALL = .074;                                                                  // the radius of the cheeks of the hinge; of the iron ball in the wrist

// ---- faces that meet cleanly -------------------------------------------------------------------------------------
// the place (0..1, 0..1) of the point (a, b) in the quad q (2D: top left, bottom left, bottom right, top right)
function inside(q, a, b) {
  const [A, B, C, E] = q, e = [E[0] - A[0], E[1] - A[1]], f = [B[0] - A[0], B[1] - A[1]], g = [A[0] - E[0] + C[0] - B[0], A[1] - E[1] + C[1] - B[1]], h = [a - A[0], b - A[1]], X = (p, r) => p[0] * r[1] - p[1] * r[0];
  const k2 = X(g, f), k1 = X(e, f) + X(h, g), k0 = X(h, e); let v;
  if (Math.abs(k2) < 1e-9) v = -k0 / (k1 || 1e-12); else { const w = Math.sqrt(Math.max(0, k1 * k1 - 4 * k0 * k2)), v1 = (-k1 - w) / (2 * k2), v2 = (-k1 + w) / (2 * k2), far = x => Math.max(0, -x, x - 1); v = far(v1) < far(v2) ? v1 : v2; }
  const dx = e[0] + g[0] * v, dy = e[1] + g[1] * v; return [Math.abs(dx) > Math.abs(dy) ? (h[0] - f[0] * v) / (dx || 1e-12) : (h[1] - f[1] * v) / (dy || 1e-12), v];
}
// one flat facet, corners [top left, bottom left, bottom right, top right] seen from outside (two of them may be one point). Its picture stands along the edge `base` ('l' 'r' 't' 'b'),
// so that edge is exact; where another edge runs aslant the cells are as fine as it needs (steps of an eighth of a texel): no step of an edge is ever seen, and the texels of the drawing stay whole.
// The painter gets s, t = the place between the four edges, du, dn = the distance from the left and the upper edge, dr, dd = from the right and the lower one (texels)
const FINER = 8;
function facet(m, P, paint, {base = 'l', ppb = m.ppb, place, W, H, i = 0, j = 0, out = .5} = {}) {
  const [A, B, C, E] = P, n = unit(cross(sub(C, A), sub(E, B))), flat = v => sub(v, mul(n, dot(v, n)));
  let e = {l: sub(A, B), r: sub(E, C), t: sub(E, A), b: sub(C, B)}[base]; if (len(e) < 1e-4) e = {l: sub(E, C), r: sub(A, B), t: sub(C, B), b: sub(E, A)}[base];
  let Up, R; if (base === 'l' || base === 'r') { Up = unit(flat(e)); R = cross(Up, n); } else { R = unit(flat(e)); Up = cross(n, R); }
  const o = mul(add(add(A, B), add(C, E)), .25), q = P.map(p => [dot(sub(p, o), R), dot(sub(p, o), Up)]), xs = q.map(a => a[0]), ys = q.map(a => a[1]), x0 = Math.min(...xs), x1 = Math.max(...xs), y0 = Math.min(...ys), y1 = Math.max(...ys);
  const w = (x1 - x0) * ppb, h = (y1 - y0) * ppb, slant = (k, a, b) => { const d = Math.abs(q[a][k] - q[b][k]) * ppb, l = Math.abs(q[a][1 - k] - q[b][1 - k]) * ppb; return d < .12 || l < .3 ? [0, 0] : [d, d / l]; };
  const SX = [slant(0, 0, 1), slant(0, 3, 2)], SY = [slant(1, 0, 3), slant(1, 1, 2)], cells = (own, other) => Math.min(FINER, Math.max(Math.max(...own.map(a => a[0])) > 0 ? FINER : 1, Math.ceil(FINER * Math.max(...other.map(a => a[1]))))), fx = cells(SX, SY), fy = cells(SY, SX);
  const L = (a, b) => len(sub(P[a], P[b])) * ppb, [l, r, tp, bt] = [L(0, 1), L(3, 2), L(0, 3), L(1, 2)], pt = (x, y) => add(o, add(mul(R, x), mul(Up, y)));
  const pic = c => { let [s, t] = inside(q, lerp(x0, x1, c.u), lerp(y1, y0, c.v)); s = clamp(s); t = clamp(t); const v = lerp(l, r, s), z = lerp(tp, bt, t), d = {...c, s, t, u: s, v: t, W: W ?? z, H: H ?? v, i, j, dn: t * v, dd: (1 - t) * v, du: s * z, dr: (1 - s) * z}; if (place) Object.assign(d, place(s, t)); return paint({...d, x: d.u * d.W, y: d.v * d.H}); };
  m.f.push({P: [pt(x0, y1), pt(x0, y0), pt(x1, y0), pt(x1, y1)], poly: q.map(([x, y]) => [(x - x0) / (x1 - x0), (y1 - y) / (y1 - y0)]), paint: pic, uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: w, H: h, cells: [Math.max(1, Math.round(w)) * fx, Math.max(1, Math.round(h)) * fy], ppb, two: false, i, j, align: 'v', out});
  return m;
}
// a flat face of any outline, its edge as fine; the painter gets e = the distance from the edge (texels)
function sheet(m, pts, n, paint, ppb = m.ppb, fine = 3) {
  fan(m, pts, n, paint, ppb); const f = m.f.at(-1), P = f.poly.map(([a, b]) => [a * f.W, b * f.H]); f.cells = [Math.max(1, Math.round(f.W)) * fine, Math.max(1, Math.round(f.H)) * fine];
  f.paint = c => { let e = 99; for (let i = 0, j = P.length - 1; i < P.length; j = i++) { const [ax, ay] = P[j], bx = P[i][0] - ax, by = P[i][1] - ay, t = clamp(((c.u * f.W - ax) * bx + (c.v * f.H - ay) * by) / (bx * bx + by * by || 1e-9)); e = Math.min(e, Math.hypot(c.u * f.W - ax - bx * t, c.v * f.H - ay - by * t)); } return paint({...c, e}); };
  return m;
}
// a curved skin over a grid (like surface()): the painter sees one patch. lean: along which edge the picture of a facet stands, 'l' / 'r' or a function of the column
function skin(at, us, vs, paint, {ppb = PPB, lean = 'l', W, H} = {}) {
  const m = mesh(ppb), P = vs.map(v => us.map(u => at(u, v))), arc = L => L.reduce((s, p, i) => (i ? s + len(sub(p, L[i - 1])) : 0), 0);
  W ??= ppb * Math.max(...P.map(arc)); H ??= ppb * Math.max(...us.map((_, i) => arc(P.map(r => r[i]))));
  for (let j = 0; j < vs.length - 1; j++) for (let i = 0; i < us.length - 1; i++)
    facet(m, [P[j][i], P[j + 1][i], P[j + 1][i + 1], P[j][i + 1]], paint, {base: typeof lean === 'function' ? lean(i) : lean, W, H, i, j, place: (s, t) => ({u: lerp(us[i], us[i + 1], s), v: lerp(vs[j], vs[j + 1], t)})});
  return m;
}
const steps = n => Array.from({length: n + 1}, (_, i) => i / n);

// ---- paints --------------------------------------------------------------------------------------------------------------------------------
const G = gold(), INK = plain(PAL.ink, M.lacquer);
const tone = (t, k, h = 0) => ({...t, c: dim(t.c, k), h: (t.h || 0) + h});
const GOLD = (h = 1, k = 1) => c => tone(G(c), k, h);
const seamCord = y => ({c: mixc(PAL.cord, PAL.cord_hi, [.55, .15, -.0][((y % 3) + 3) % 3]), m: M.cloth, w: 2, h: .6});
const cordAt = k => ({c: [PAL.cord_hi, PAL.cord, PAL.cord_dk][((k % 3) + 3) % 3], m: M.cloth, w: 2, h: ((k % 3) + 3) % 3 === 2 ? 0 : .6});
const STEEL = k => ({c: mixc(PAL.steel_dk, PAL.steel, k), m: M.iron, w: 1, h: 0});

// calm black lacquer: one tone a facet, k = 0 ink .. 1 night .. 2 urushi .. 3 its light, a little lighter at the upper end of the limb
// (the steps are tones a texel can hold, all of one hue)
const RAMP = [[16, 8, 24], [24, 16, 32], [32, 24, 40], [32, 24, 48], [40, 32, 56], [40, 32, 64], [48, 40, 72], [56, 48, 88], [64, 56, 96], [72, 64, 112]];
const LAC = k => c => ({c: RAMP[Math.round(clamp(k + .24 - (c.j ?? 2) * .11, 0, 3) * 3)], m: M.lacquer, w: 1, h: 0}), LAK = k => { const t = LAC(k)({}); return () => t; };

// ---- a limb --------------------------------------------------------------------------------------------------------------------------------
// the limb L as a function: the point number k of its section at the height y, d outside the lacquer; the front field and the cut edge beside it have one breadth (2 keel, cut) all along
const body = (L, keel, cut) => {
  const at = y => { let k = L.findIndex(p => p[0] <= y); if (k < 1) k = k < 0 ? L.length - 1 : 1; const t = (y - L[k - 1][0]) / (L[k][0] - L[k - 1][0]); return [lerp(L[k - 1][1], L[k][1], t), lerp(L[k - 1][2], L[k][2], t)]; };
  const pt = (k, y, d = 0) => { const j = ((k % 12) + 12) % 12, [r, c] = at(y), [x, z] = SEC[j]; const e = r + d, top = e * SEC[1][1];
    // every side keeps its slope while the limb gets thinner: so its facets are flat and meet without steps
    if (j === 2) return [c + keel + cut + d * .7, y, top - cut * .44]; if (j === 3) return [c + e, y, top - cut * .44 - Math.max(0, r - keel - cut) * 1.25];
    if (j === 11 || j === 10) { const q = top - (r * .80 - keel) * .62; return j === 11 ? [c - e * .80, y, q] : [c - e, y, q - r * .20 * 1.9]; } return [c + (j < 2 ? Math.sign(x) * (keel + d * .3) : x * (r + d)), y, z * (r + d)]; };
  return {at, pt, L};
};
// three long shells: A = front and outer side, one whole; B = the inner side, a step lower; C = the back. top(k): where the shell begins at the point k of the section
const STEP = .020;
function shells(B, top) {
  const m = mesh(PPB), ys = B.L.map(l => l[0]), all = ys[0] - ys.at(-1), vs = ys.map(y => (ys[0] - y) / all), Y = v => (v === 0 ? top : lerp(ys[0], ys.at(-1), v));
  const A = [LAC(1.75), LAC(2.35), LAC(1.9), LAC(1.2), LAC(.8)], I = [LAC(.6), LAC(1.0), LAC(1.0), LAC(1.05)], col = (k0, n, d) => (u, v) => { const k = k0 + Math.round(u * n); return B.pt(k, Y(v), d(k)); };
  // A: a lighter edge along the seam
  m.add(skin(col(0, 5, () => 0), steps(5), vs, c => { const t = A[c.i](c); return c.i === 0 && c.du < 1 ? {...t, c: mixc(PAL.urushi_hi, PAL.fuji_dk, .35)} : t; }, {lean: i => 'llrll'[i]}));
  // its edge
  m.add(skin((u, v) => B.pt(0, Y(v), u ? 0 : -STEP - .012), [0, 1], vs, INK, {lean: 'r'}));
  // B: from the back to the seam; along the seam the dark groove and in it the cord
  m.add(skin(col(8, 4, () => -STEP), steps(4), vs, c => { const t = I[c.i](c); if (c.i < 3 || c.dr >= 2.4) return t; return c.dr < .7 || c.dr >= 1.6 ? {...INK(c), h: undefined} : {...seamCord(Math.floor(c.y)), h: undefined}; }, {lean: i => 'rllr'[i]}));
  // C: closes the limb at the back, edge to edge with the two others
  m.add(skin(col(5, 3, k => (k === 5 ? 0 : -STEP)), steps(3), vs, LAC(.6), {lean: i => 'llr'[i]}));
  return m;
}
// a gold ring on the end of a limb, in it the dark. y: where the shells end; dir -1 = the lower end, 1 = the upper end; h: its height, d: how far it stands out
function ring(B, y, dir, {h = .034, d = .006, deep = .024, end = null, closed = false} = {}) {
  const m = mesh(FINE), a = y + dir * .013, i = a - dir * .014, P = (q, yy, dd) => B.pt(q, yy, dd), hi = dir > 0 ? a : a + h, lo = dir > 0 ? a - h : a, lip = c => tone(G(c), .74);
  for (let k = 0; k < 12; k++) {
    facet(m, [P(k, hi, d), P(k, lo, d), P(k + 1, lo, d), P(k + 1, hi, d)], c => { const f = dir > 0 ? c.v : 1 - c.v; return {...tone(G(c), f < .5 ? 1.12 : .86), h: undefined}; }, {base: dir > 0 ? 't' : 'b'});
    if (!end) facet(m, dir > 0 ? [P(k, i, -deep), P(k, a, d), P(k + 1, a, d), P(k + 1, i, -deep)] : [P(k, a, d), P(k, i, -deep), P(k + 1, i, -deep), P(k + 1, a, d)], lip, {base: dir > 0 ? 'b' : 't'});
  }
  // the side to the limb: on the inner side and at the back the lacquer lies a step lower than the ring, so there one looks behind it (closed: for an arm that lies in the water)
  if (closed) { const y1 = dir > 0 ? lo + .001 : hi - .001; sheet(m, Array.from({length: 12}, (_, k) => P(k, y1, d - .001)), [0, -dir, 0], c => ({...tone(G(c), .5), h: undefined}), PPB, 4); }
  return sheet(m, Array.from({length: 12}, (_, k) => (end ? P(k, a, d) : P(k, i - dir * .004, -deep * .7))), [0, dir, 0], end || INK, end ? FINE : PPB, end ? 6 : 2);
}
// a round flat body whose axis is Z: outline points (counter-clockwise from the front), front at z1, back at z0; bev = the slope of the front edge.
// front, back: true = a face of one facet to each side of the outline (its painter: v 0 in the middle .. 1 at the edge, dd = the distance from the edge), 'sheet' = one plain sheet
function wedges(m, O, z, up, paint) { const c = [0, 0, z], n = O.length; for (let i = 0; i < n; i++) { const p = [...O[i], z], q = [...O[(i + 1) % n], z]; facet(m, up > 0 ? [c, p, q, c] : [c, q, p, c], paint, {base: 'b', i}); } }
function disk(O, z0, z1, paint, {bev = 0, front = true, back = false, skip = []} = {}) {
  const m = mesh(PPB), n = O.length, In = O.map((p, i) => { const a = O[(i + n - 1) % n], b = O[(i + 1) % n], e = unit([p[0] - a[0], p[1] - a[1], 0]), f = unit([b[0] - p[0], b[1] - p[1], 0]), s = [-e[1] - f[1], e[0] + f[0]], k = bev / (1 + e[0] * f[0] + e[1] * f[1]); return [p[0] + s[0] * k, p[1] + s[1] * k]; });
  for (let i = 0; i < n; i++) {
    if (skip.includes(i)) continue; const p = O[i], q = O[(i + 1) % n], a = In[i], b = In[(i + 1) % n];
    if (bev) facet(m, [[...a, z1], [...p, z1 - bev], [...q, z1 - bev], [...b, z1]], paint.bevel, {base: 'b', i});
    facet(m, [[...p, z1 - bev], [...p, z0], [...q, z0], [...q, z1 - bev]], paint.side, {base: 'b', i});
  }
  if (front === true) wedges(m, In, z1, 1, paint.front); else if (front) sheet(m, In.map(p => [...p, z1]), [0, 0, 1], paint.front, PPB, 8);
  if (back === true) wedges(m, O, z0, -1, paint.back); else if (back) sheet(m, O.map(p => [...p, z0]), [0, 0, -1], paint.back, PPB, 8);
  return m;
}
// a turned body: rings of eight points [radius, height] along the axis `Y` from the middle o, one row of facets between two rings
function turned(o, Y, X, prof, paint, n = 8) {
  const m = mesh(FINE), Z = cross(X, Y), P = ([r, h], k) => { const a = (k + .5) * 360 / n * D; return add(add(o, mul(Y, h)), add(mul(X, Math.sin(a) * r), mul(Z, Math.cos(a) * r))); };
  for (let j = 0; j + 1 < prof.length; j++) for (let k = 0; k < n; k++) facet(m, [P(prof[j], k), P(prof[j + 1], k), P(prof[j + 1], k + 1), P(prof[j], k + 1)], paint, {base: prof[j][0] > prof[j + 1][0] ? 't' : 'b', i: k, j});
  return m;
}
const arc = (r, a0, a1, n) => Array.from({length: n + 1}, (_, i) => { const a = lerp(a0, a1, i / n) * D; return [Math.sin(a) * r, Math.cos(a) * r]; });         // counted from the top, clockwise

// ---- what is seen in its seat when an arm is gone (scene h: they go to ash a few ticks before the disc) ----------------------------------------------------------------------------------------------------
// the torn end of a cord along the points `pts`: a twisted cord that opens into three frayed strands
export function torn(pts, {r = .014, seed = 0} = {}) {
  const m = tube(pts, r, 4, c => ({c: [PAL.cord, mixc(PAL.cord, PAL.cord_hi, .35), PAL.cord_dk][(Math.floor(c.y * .6) + c.i + seed) % 3], m: M.cloth, w: 2, h: 0}), {ppb: FINE, ends: false}), e = pts.at(-1), d = unit(sub(e, pts.at(-2))), X = unit(cross(d, Math.abs(d[2]) > .8 ? [1, 0, 0] : [0, 0, 1])), Z = cross(X, d);
  for (let i = 0; i < 3; i++) { const a = (i * 120 + seed * 47) * D, o = add(mul(X, Math.cos(a)), mul(Z, Math.sin(a))), s = mul(unit(cross(o, d)), r * .62), b = add(e, mul(o, r * .45)), t = add(e, add(mul(o, r * 1.5), mul(d, .030 + .012 * ((i + seed) % 3)))), q = mul(s, .45);
    m.quad([sub(t, q), sub(b, s), add(b, s), add(t, q)], c => ({c: c.v < .45 ? PAL.cord_hi : PAL.cord, m: M.cloth, w: 2, h: 0}), {two: true, ppb: FINE}); }
  return m;
}
// ---- the shoulder -----------------------------------------------------------------------------------------------------------------------------
// A ball of black lames about a gold bolt, and a hood that goes from it over into the arm. It belongs to the upper arm: whichever way that points, the cap points there too, and the ball turns in its seat on the yoke (raiden_p3_disc.mjs).
// It is closed on every side, so nobody looks into anything. The bolt lies along the hinge of the elbow. Behind the ball is as deep as the disc is thick
const LAMES = [[.280, 0, .268, .082], [.274, .074, .208, .166], [.222, .158, .082, .214]], TONES = [1.4, 1.9, 2.5];         // each lame: its edge, and where it goes under the next one (radius, height)
const HOOD = (a => [...a.map(([x, f]) => [-x, f]), ...[...a].reverse()])([[.288, 0], [.276, .084], [.222, .172], [.088, .224]]).concat([[.276, -.084], [.222, -.160], [.088, -.180], [-.088, -.180], [-.222, -.160], [-.276, -.084]]);            // the section of the hood at the ball, round from her right side over the front
const CAP = {k: .84, z: .12, y: -.300}, CAP3 = {k: .72, z: .04, y: -.270};                      // the mouth of the hood: how much smaller, about which height, where
const URU = k => ({c: k > 4.4 ? [104, 88, 152] : RAMP[Math.round(clamp(k, 0, 4) * 2 + 1)], m: M.lacquer, w: 0, h: 0});
function shoulder({k, z: zc, y: ym}, cut) {
  const m = mesh(PPB), face = (P, paint, o) => { const [A, B, C, E] = P, q = mul(add(add(A, B), add(C, E)), .25), out = [q[0], Math.max(0, q[1]), q[2]]; return facet(m, dot(cross(sub(C, A), sub(E, B)), out) > 0 ? P : [E, C, B, A], paint, o); };
  for (const f of [1, -1]) LAMES.forEach(([r0, z0, r1, z1], i) => { for (let j = -1; j < 9; j++) { const p = (r, a, z) => [Math.cos(a * 22.5 * D) * r, Math.sin(a * 22.5 * D) * r, f * z]; face([p(r0, j + 1, z0), p(r1, j + 1, z1), p(r1, j, z1), p(r0, j, z0)], c => URU(c.dd < 2 ? .2 : c.dn < 2 ? TONES[i] + 1.8 : TONES[i]), {base: 't'}); } });
  const bolt = c => ({...tone(G(c), c.j ? .80 : 1.14), h: undefined}); m.add(turned([0, 0, 0], [0, 0, 1], [1, 0, 0], [[0, .278], [.070, .266], [.100, .206]], bolt));
  if (!cut) m.add(turned([0, 0, 0], [0, 0, -1], [1, 0, 0], [[0, .224], [.090, .204]], bolt));
  // torn out of its seat: a dark hole behind, and the cords that held it
  else { sheet(m, arc(.090, 0, 360, 12).slice(1).map(([x, y]) => [x, y, -.206]), [0, 0, -1], INK); [[[-.045, .030], [-.090, .075], .10], [[.010, -.040], [.020, -.095], .13], [[.050, .025], [.115, .040], .08], [[-.005, .055], [.010, .120], .11]].forEach(([[a, b], [c, d], h], i) => m.add(torn([[a, b, -.200], [lerp(a, c, .35), lerp(b, d, .35), -.200 - h * .55], [c, d, -.200 - h]], {seed: i}))); }
  // the hood: three rows of leaves; every side keeps its direction from one section to the next, so each leaf is flat
  const at = (t, y, d = 1) => HOOD.map(([x, z]) => { const s = (1 - t * (1 - k)) * d, c = zc; return [x * s, y, c + (z - c) * s]; }), S = [at(0, .012), at(.30, ym * .37), at(.74, ym * .70), at(1, ym)], IN = at(1, ym + .006, .86), n = HOOD.length, side = [1.4, 1.9, 2.6, 2.9, 2.6, 1.9, 1.4, 1.0, .6, .4, .4, .4, .6, 1.0];
  for (let q = 0; q < n; q++) { const r = (q + 1) % n;
    for (let i = 0; i < 3; i++) face([S[i][q], S[i + 1][q], S[i + 1][r], S[i][r]], c => (i === 2 && c.dd < 3 ? {...tone(G(c), 1.12), h: undefined} : i === 2 && c.dd < 5 ? URU(.3) : i === 0 && c.dn < 2 ? URU(Math.min(4.6, side[q] + 2.2)) : URU(side[q])), {base: 'b'});       // the lit edge over the ball, the gold mouth
    facet(m, [S[3][q], IN[q], IN[r], S[3][r]], c => (c.dn < 1.5 ? {...tone(G(c), .74), h: undefined} : INK(c)), {base: 't'}); }
  // a dark plate closes the mouth round the arm
  return sheet(m, at(1, ym + .008, .90), [0, -1, 0], INK);
}

// ---- the upper arm -------------------------------------------------------------------------------------------------------------------------
const ZF = [.066, .100], ZB = [-.074, -.046];                                                                    // the two cheeks of the hinge
function upper(L, cap = CAP, cut = false) {
  // the upper end lies in the hood, so it needs no ring
  const B = body(L, .078, .038), m = mesh(PPB).add(shells(B, L[0][0]), ring(B, L.at(-1)[0], -1, {closed: cut}), shoulder(cap, cut));
  // the fork: two cheeks, round about the pin; black lacquer like the limb, so the comma runs on through the joint
  const O = [[.116, .19], ...arc(ELBOW, 66, 294, 9), [-.116, .19]].reverse(), n = O.length, down = p => [p[0], p[1] - UP, p[2]];
  const face = LAK(1.35), dark = LAK(.45), cheek = {front: face, bevel: c => LAK(c.dn < 1 ? 3 : 2.3)(c), side: LAK(.8), back: LAK(.7)};
  m.add(disk(O, ZF[0], ZF[1], {...cheek, back: dark}, {bev: .024, back: 'sheet', skip: [n - 1]}).map(down), disk(O, ZB[0], ZB[1], {...cheek, front: dark}, {front: 'sheet', back: true, skip: [n - 1]}).map(down));
  // the cap of the pin: the same gold rivet as on the shoulder, smaller
  m.add(turned([0, -UP, 0], [0, 0, 1], [1, 0, 0], [[0, .127], [.040, .121], [.054, .098]], c => ({...tone(G(c), c.j ? .80 : 1.14), h: undefined})));
  return m;
}

// ---- the forearm ---------------------------------------------------------------------------------------------------------------------------
const SPL = {from: -.245, to: -.975, w: .040, bev: .011, z: [.010, .024]};                                          // the pale splint: one breadth all along; half its breadth, its sloping border, how far border and face stand out
function splint(B) {
  const m = mesh(PPB), {w, bev, z, from, to} = SPL, ys = [from, ...LIMB_F.map(l => l[0]).filter(y => y < from - .03 && y > to + .03), to], vs = ys.map(y => (from - y) / (from - to)), F = c => ({c: mixc(PAL.fuji_hi, PAL.fuji, .35 + Math.floor(c.v * 7) * .10), m: M.lacquer, w: 1, h: 0});
  const P = (x, y, d) => { const [r, c] = B.at(y); return [c + x, y, r * .79 + d]; }, Y = v => lerp(from, to, v), flat = (p, k = 1) => c => ({...tone(p(c), k), h: undefined});
  m.add(skin((u, v) => { const k = Math.round(u * 3); return P([-w, bev - w, w - bev, w][k], Y(v), z[k % 3 ? 1 : 0]); }, steps(3), vs, c => { const e = Math.min(c.v, 1 - c.v) * c.H; return e < 1 ? {...F(c), c: mixc(PAL.fuji_dk, PAL.fuji, .3), h: undefined} : c.i === 1 ? flat(F)(c) : {...F(c), c: PAL.fuji_lt, h: undefined}; }, {lean: 'l'}));
  const edge = flat(F, .5);
  for (const s of [1, -1]) m.add(skin((u, v) => P(s * w, Y(v), (s > 0 ? u : 1 - u) ? -.020 : z[0]), [0, 1], vs, edge, {lean: s > 0 ? 'l' : 'r'}));
  for (const up of [1, 0]) { const y = up ? from : to, q = (x, d) => P(x, y, d); facet(m, up ? [q(-w, -.01), q(-w, z[1] - .004), q(w, z[1] - .004), q(w, -.01)] : [q(-w, z[1] - .004), q(-w, -.01), q(w, -.01), q(w, z[1] - .004)], edge, {base: up ? 'b' : 't'}); }
  for (const y of [from - .045, to + .045]) m.add(disk([[-1, -1], [1, -1], [1, 1], [-1, 1]].map(([a, b]) => [B.at(y)[1] + a * .0125, y + b * .0125]), B.at(y)[0] * .79 + z[1], B.at(y)[0] * .79 + z[1] + .010, {front: GOLD(0, 1.1), side: GOLD(0, .6)}, {front: 'sheet'}));
  return m;
}
function fore(closed = false) {
  const B = body(LIMB_F, .050, .032), m = mesh(PPB).add(shells(B, LIMB_F[0][0]), ring(B, LIMB_F[0][0], 1, {closed}), splint(B));
  // the end at the wrist: a narrow gold ring, its face closed by a dark plate
  m.add(ring(B, LIMB_F.at(-1)[0], -1, {h: .030, closed, end: c => (c.e < 1 ? {...tone(G(c), .80), h: undefined} : c.e < 2 ? {...INK(c), h: undefined} : {c: PAL.iron, m: M.iron, w: 1})}));
  // the drum between the cheeks, the cord round it, the tongue that goes into the forearm
  const R = .118, z0 = -.032, z1 = .040;
  m.add(disk(arc(R, 0, 360, 12).slice(0, 12).reverse(), z0, z1, {side: c => { const f = c.v * c.H; return f < 1 || f > c.H - 1 ? STEEL(0) : {...cordAt(Math.floor(c.x) + Math.floor(f)), h: undefined}; }, front: LAK(.4), back: LAK(.4)}, {front: 'sheet', back: 'sheet'}));
  const w = .108; m.quad([[-w, -.03, z1 - .006], [-w, -.22, z1 - .006], [w, -.22, z1 - .006], [w, -.03, z1 - .006]], INK); m.quad([[w, -.03, z0 + .006], [w, -.22, z0 + .006], [-w, -.22, z0 + .006], [-w, -.03, z0 + .006]], INK);
  for (const s of [1, -1]) { const a = z1 - .006, b = z0 + .006; m.quad([[s * w, -.03, s > 0 ? a : b], [s * w, -.22, s > 0 ? a : b], [s * w, -.22, s > 0 ? b : a], [s * w, -.03, s > 0 ? b : a]], INK); }
  // the wrist: an iron ball in the ring; the hand sits on it with a gold ferrule and may look any way
  const b = a => [Math.cos(a * D) * BALL, Math.sin(a * D) * BALL];
  m.add(turned([0, -FO, 0], [0, 1, 0], [1, 0, 0], [b(56), b(20), b(-20), b(-56)], c => ({c: mixc(PAL.iron, PAL.iron_hi, [.9, .6, .25][c.j]), m: M.iron, w: 1})));
  { const [r, h] = b(-56); sheet(m, Array.from({length: 8}, (_, k) => { const a = (k + .5) * 45 * D; return [Math.sin(a) * r, -FO + h, Math.cos(a) * r]; }), [0, -1, 0], () => ({c: PAL.iron, m: M.iron, w: 1})); }     // (its lower end: seen when the hand hangs loose)
  return m;
}

// ---- the hands: shell white, polished -------------------------------------------------------------------------------------------------------
const EDGE = .70;                                                                                  // how broad the back of a finger is between its cut edges
// bone white in steps a texel can hold, so its shadow keeps one hue: 0 deep shadow .. 1 full light
const WHITE = [[160, 152, 168], [176, 168, 184], [184, 176, 184], [200, 192, 200], [208, 200, 200], [216, 208, 208], [224, 216, 216], [232, 224, 224]], shell = k => WHITE[Math.round(clamp(k) * 7)];
const JOINT = [88, 80, 104], SHADE = mixc(PAL.urushi_hi, WHITE[0], .35);
const bone = (k = 1, seed = 41) => c => ({c: shell(k - .02 + (vnoise(Math.floor(c.x) / 9, Math.floor(c.y) / 9, seed) - .5) * .12), m: M.paper, w: 0});
// a finger: a body along a line of points. n0: the way its back looks at the first point; w, t: half its breadth, its thickness at every point; lines: at which points a joint is cut;
// soft: the first strips (the knuckle), shaded at the sides; hide: the first strips whose lower side lies in the palm; inner: how light the lower side is, if it is to be seen: then the joints are cut there too
function digit(pts, n0, w, t, lines, {under = true, soft = 0, seed = 41, ground = -.6, cap = true, hide = 1, inner = 0} = {}) {
  const m = mesh(FINE), n = pts.length, dir = pts.map((_, i) => unit(sub(pts[Math.min(n - 1, i + 1)], pts[Math.max(0, i - 1)]))), s = unit(cross(mul(unit(sub(pts[1], pts[0])), -1), n0)), nn = dir.map(d => unit(cross(s, mul(d, -1)))).map((q, i) => (dot(q, i ? q : n0) < 0 ? mul(q, -1) : q));
  const X = [-1, -EDGE, EDGE, 1], Z = [ground, 1, 1, ground], L = [0]; for (let i = 1; i < n; i++) L.push(L[i - 1] + len(sub(pts[i], pts[i - 1]))); const vs = L.map(l => l / L[n - 1]);
  // at a bend the thickness is measured across the bisector
  const st = pts.map((_, i) => { if (!i || i === n - 1) return 1; const a = unit(sub(pts[i], pts[i - 1])); return 1 / Math.max(.6, dot(a, dir[i])); });
  const at = (a, b, i) => add(pts[i], add(mul(s, a * w[i]), mul(nn[i], b * t[i] * st[i]))), white = bone(1, seed);
  const pic = c => { const back = c.i === 1; if (back && lines.includes(c.j) && c.dn < 1) return {c: JOINT, m: M.paper, w: 1}; const q = white(c); return back ? q : {...q, c: shell(c.j < soft ? .42 : .55)}; };
  // (the upper edge of the two sides lies a hair under the back: at a bend nothing of them comes through it)
  for (const k of [0, 1, 2]) m.add(skin((u, v) => { const q = k + Math.round(u); return at(X[q], k !== 1 && Z[q] === 1 ? .955 : Z[q], vs.findIndex(x => Math.abs(x - v) < 1e-6)); }, [0, 1], vs, c => pic({...c, i: k}), {ppb: FINE, lean: k === 2 ? 'r' : 'l'}));
  if (under) for (let i = hide + 1; i < n - 1; i++) facet(m, [at(1, ground, i), at(1, ground, i + 1), at(-1, ground, i + 1), at(-1, ground, i)], c => (inner && lines.includes(i) && c.dn < 1.2 ? {c: JOINT, m: M.paper, w: 1} : {...white(c), c: shell(inner || .25)}));
  if (cap) facet(m, [at(-EDGE, 1, n - 1), at(-1, ground, n - 1), at(1, ground, n - 1), at(EDGE, 1, n - 1)], c => ({...white(c), c: shell(.6)}), {base: 'b'});
  return m;
}
// the section of a palm: half its breadth, its height to the back and to the inner side, the cut corners. All sections have parallel sides, so every leaf between two of them is flat
const palm = (w, t, b, cx, cz) => [[-w, cz - b], [-w, t - cz], [cx - w, t], [w - cx, t], [w, t - cz], [w, cz - b], [w - cx, -b], [cx - w, -b]];
// a hollow body from closed rings (each a list of points, seen from its end counted to the left)
function loft(rings, paint, lean = () => 'l') { const n = rings[0].length, L = [0]; for (let i = 1; i < rings.length; i++) L.push(L[i - 1] + len(sub(rings[i][0], rings[i - 1][0]))); const vs = L.map(l => l / L.at(-1)); return skin((u, v) => rings[vs.findIndex(x => Math.abs(x - v) < 1e-6)][Math.round(u * n) % n], steps(n), vs, paint, {ppb: FINE, lean}); }
// the ferrule: a gold ring of eight sides at the root of a hand, round the ball of the wrist. o: the ball's middle, N: the way back to the arm, Z: the way its first flat looks.
// at(r, d): its eight points at the radius r, d behind the ball's middle, from the left of Z over Z to the right and round
function ferrule(o, N, Z, closed = false) {
  N = unit(N); Z = unit(sub(Z, mul(N, dot(N, Z)))); const X = cross(N, Z), at = (r, d) => Array.from({length: 8}, (_, k) => { const a = (k * 45 - 112.5) * D; return add(add(o, mul(N, -d)), add(mul(X, Math.sin(a) * r), mul(Z, Math.cos(a) * r))); });
  const m = mesh(FINE), a = at(.092, .020), b = at(.092, .040);
  for (let k = 0; k < 8; k++) { const l = (k + 1) % 8; facet(m, [a[k], b[k], b[l], a[l]], c => ({...tone(G(c), c.v < .5 ? 1.12 : .86), h: undefined}), {base: 't'}); }
  if (closed) sheet(m, b, mul(N, -1), c => ({...tone(G(c), .5), h: undefined}), FINE, 4);                    // its lower side, round the root of the hand
  sheet(m, a, N, c => (c.e < 1 ? {...tone(G(c), .80), h: undefined} : {...INK(c), h: undefined}), FINE, 6);
  return m;
}

// the shapes of a hand, all in one frame (blocks, before the scale of the figure): the origin = the wrist, the middle of the ball at the end of the forearm (the display of the forearm: 0, -1.12, 0); fingers to -Y, the back of the hand to +Z.
// The fist is drawn round its shaft and then put into this frame (inHand; FIST in raiden_rig.mjs). HAND: the middle of the hollow of the hand on its skin, of a right one (a left one has the other sign of x).
// a1 and a2 are left hands, a3 is a right one (SIDE): seen from its back with the fingers down, a left hand has its thumb at -X, a right one at +X; round the shaft the back of a left fist looks to +X, of a right one to -X.
export const SIDE = {pa1_ha: 'l', pa2_ha: 'l', pa3_ha: 'r'};
const handed = (p, side) => { const [x, y, z, w] = FIST[side]; return qr([-x, -y, -z, w], sub(p, FIST.wrist)); }, inHand = (m, side) => m.map(p => handed(p, side));
export const HAND = {rest: [0, -.125, -.050], palm: [0, -.135, -.050], grip: handed([0, 0, -.088], 'r')};
// a mirrored copy; the outlines of cut faces are mirrored with it
const mirrored = m => { const o = mesh(m.ppb); o.f = m.f.map(f => ({...f, P: [3, 2, 1, 0].map(k => flipX(f.P[k])), uv: [3, 2, 1, 0].map(k => f.uv[k]), ...(f.poly ? {poly: f.poly.map(([a, b]) => [1 - a, b])} : {})})); return o; };

// the same picture on fewer cells (k of them each way, never coarser than the texels of the drawing): for the hands that are seen in the fight only, so the sheet stays small
const coarse = (m, k) => { for (const f of m.f) if (f.cells) f.cells = f.cells.map((n, i) => { const w = Math.max(1, Math.round(i ? f.H : f.W)); return n <= w ? n : Math.max(w, Math.round(n * k)); }); return m; };

function open() {
  // the palm: from the ferrule it opens to the knuckles and gets flatter; its back is one smooth face between two sloping edges
  const m = mesh(FINE), pal = bone(1, 43), R = [[-.030, .076, .068, .060, .050, .025], [-.116, .108, .060, .050, .060, .030], [-.208, .137, .049, .036, .070, .035]].map(([y, ...p]) => palm(...p).map(([x, z]) => [x, y, z]));
  m.add(ferrule([0, 0, 0], [0, 1, 0], [0, 0, 1]), loft(R, c => { const t = pal(c); return c.i > 4 ? {...t, c: shell(.3)} : t; }, () => 'l'));
  sheet(m, R[2], [0, -1, 0], () => ({c: SHADE, m: M.paper, w: 1}));
  const F = [[-.1025, -.200, .96, -.05], [-.0345, -.210, 1.06, -.018], [.0345, -.206, 1, .016], [.1025, -.190, .84, .05]], CURL = [[9, 14, 12], [10, 15, 13], [12, 16, 13], [14, 18, 14]];
  F.forEach(([x, y, k, side], j) => {                                                               // the backs of the fingers go on from the back of the hand without a step
    const z = [-.003, .014, .013, -.005][j], P = [[x * [.80, .98, .98, .78][j], y + .034, z - [.010, 0, 0, .010][j]], [x + side * .024, y - .024, z - .003]]; let a = 0, p = P[1]; [.096, .078, .040, .017, .012].forEach((l, i) => { a += i < 3 ? CURL[j][i] : 16; const c = Math.cos(a * D) * l * k; p = add(p, [side * c, -c, -Math.sin(a * D) * l * k]); P.push(p); });
    m.add(digit(P, unit([[-.26, 0, 0, .28][j], 0, 1]), [.0300, .0325, .0305, .0268, .0225, .0180, .0095].map(v => v * [1, 1.03, 1, .92][j]), [.033, .033, .0295, .026, .0215, .0165, .008], [2, 3], {soft: 1, hide: -1, seed: 44 + j}));
  });
  m.add(digit([[-.050, -.098, -.006], [-.108, -.126, -.006], [-.163, -.174, -.013], [-.194, -.236, -.027], [-.202, -.265, -.035]], unit([-.55, .1, .83]), [.024, .031, .032, .027, .015], [.026, .032, .029, .024, .012], [2], {seed: 49, hide: -1}));
  return m;
}
// the stretched hand: it slaps, and it waits for a blade. The same plates as the open one; the fingers lie side by side and are bent back a little, the thumb stands off by 35 degrees. Its inner side is what the player
// sees, so it is drawn: three pads of the same white shell on the hollow of the hand, the dark seams between them are the lines of a palm, and the joints of the fingers go round to it
const SEAM = mixc(JOINT, WHITE[0], .30), FLAT = {z: y => -.048 - (y + .030) * .075, lift: .011, bev: .009};
function pad(m, O, paint) {
  const {z, lift, bev} = FLAT, n = O.length, P = ([x, y], h) => [x, y, z(y) - h], In = O.map((p, i) => { const a = O[(i + n - 1) % n], b = O[(i + 1) % n], e = unit([p[0] - a[0], p[1] - a[1], 0]), f = unit([b[0] - p[0], b[1] - p[1], 0]), k = bev / (1 + e[0] * f[0] + e[1] * f[1]); return [p[0] + (-e[1] - f[1]) * k, p[1] + (e[0] + f[0]) * k]; });
  sheet(m, In.map(p => P(p, lift)), unit([0, .075, -1]), c => paint(c), FINE, 6);
  O.forEach((p, i) => { const j = (i + 1) % n, up = O[j][0] - p[0]; facet(m, [P(In[j], lift), P(O[j], -.002), P(p, -.002), P(In[i], lift)], c => ({...paint(c), c: shell(up < -.02 ? .85 : .42)}), {base: 'b'}); });
}
function flat() {
  const m = mesh(FINE), pal = bone(1, 43), Z = FLAT.z, R = [[-.030, .076, .068, .050, .030, .022], [-.116, .112, .060, .050, .040, .022], [-.208, .1325, .047, .044, .026, .020]].map(([y, w, t, cx, cz, ci]) => [[-w, Z(y) + ci], [-w, t - cz], [cx - w, t], [w - cx, t], [w, t - cz], [w, Z(y) + ci], [w - ci, Z(y)], [ci - w, Z(y)]].map(([x, z]) => [x, y, z]));
  m.add(ferrule([0, 0, 0], [0, 1, 0], [0, 0, 1], true), loft(R, c => (c.i === 6 ? {c: SEAM, m: M.paper, w: 1} : c.i > 4 ? {...pal(c), c: shell(.42)} : pal(c)), () => 'l'));
  sheet(m, R[2], [0, -1, 0], () => ({c: SEAM, m: M.paper, w: 1}));
  const skinOf = seed => { const w = bone(.93, seed); return c => w(c); };
  pad(m, [[-.006, -.045], [-.044, -.041], [-.076, -.092], [-.094, -.146], [-.046, -.139], [-.006, -.098]], skinOf(61));                                      // the ball of the thumb
  pad(m, [[.046, -.041], [.006, -.045], [.006, -.101], [-.030, -.142], [.034, -.150], [.100, -.154], [.076, -.092]], skinOf(62));                             // the heel of the hand
  pad(m, [[.103, -.166], [.034, -.162], [-.034, -.152], [-.097, -.157], [-.110, -.206], [.110, -.206]], skinOf(63));                                          // under the fingers
  const F = [[-.1015, -.198, .97, .010], [-.0338, -.204, 1.07, .002], [.0338, -.202, 1.01, -.004], [.1015, -.192, .85, -.012]], BACK = [-1, -3, -3];
  F.forEach(([x, y, k, side], j) => {
    const z = [.004, .012, .011, .002][j], P = [[x * [.86, 1, 1, .84][j], y + .030, z], [x + side * .024, y - .024, z]]; let a = 0, p = P[1]; [.096, .078, .040, .017, .012].forEach((l, i) => { a += i < 3 ? BACK[i] : 0; const c = Math.cos(a * D) * l * k; p = add(p, [side * c, -c, -Math.sin(a * D) * l * k]); P.push(p); });
    m.add(digit(P, unit([[-.16, 0, 0, .18][j], 0, 1]), [.0310, .0322, .0312, .0290, .0250, .0200, .0110].map(v => v * [1, 1.02, 1, .95][j]), [.033, .033, .0295, .026, .0215, .0165, .008], [2, 3], {soft: 1, hide: -1, seed: 44 + j, ground: -.85, inner: .9}));
  });
  const c = Math.cos(35 * D), s = Math.sin(35 * D), T = [[-.052, -.066, -.004], [-.140, -.132, -.010]]; for (const [l, z] of [[.098, -.014], [.066, -.012], [.030, -.009]]) { const p = T.at(-1); T.push([p[0] - s * l, p[1] - c * l, z]); }
  m.add(digit(T, unit([-.35, .1, .93]), [.026, .034, .034, .028, .015], [.028, .034, .030, .024, .012], [2], {seed: 49, hide: -1, ground: -.85, inner: .9}));
  return m;
}
// the closed hand, in the frame of its shaft. It is seen empty too, so the inner sides of its fingers are drawn, and a core fills its hollow: thinner than the shaft, so it lies hidden in it while the hand holds the sword
function fist() {
  const m = mesh(FINE), pal = bone(1, 53), C = .034, O = [[-1, -1, 0, 1], [-1, 1, 0, -1], [-1, 1, 1, 0], [1, 1, -1, 0], [1, 1, 0, -1], [1, -1, 0, 1], [1, -1, -1, 0], [-1, -1, 1, 0]];                 // eight corners: the four edges are cut off by one breadth
  // the palm from the ferrule to the grip: [z, middle x, y, half breadth x, y]
  const Q = [[-.352, 0, -.160, .078, .078, .046], [-.255, -.006, -.092, .086, .100], [-.150, -.012, -.022, .108, .128], [-.088, -.012, .002, .112, .132]].map(([z, x, y, a, b, c = C]) => O.map(([p, q, i, j]) => [x + p * a + i * c, y + q * b + j * c, z]));
  m.add(ferrule([0, -.163, -.383], [0, 0, -1], [0, 1, 0], true), loft(Q, pal)); sheet(m, Q[3], [0, 0, 1], c => ({...pal(c), c: shell(.1)}));
  for (const s of [1, -1]) sheet(m, [0, 1, 2, 3, 4, 5, 6, 7].map(k => { const a = -s * k * 45 * D; return [Math.sin(a) * .052, s * .085, Math.cos(a) * .052]; }), [0, s, 0], c => ({...pal(c), c: shell(.1)}));
  // the back of the hand beside the grip
  const E = [[-.086, .130], [-.104, .117], [-.123, .092], [-.123, -.088], [-.104, -.113], [-.086, -.126]]; for (let i = 0; i < 5; i++) { const [a, b] = E[i], [p, q] = E[i + 1]; m.quad([[a, b, .040], [a, b, -.100], [p, q, -.100], [p, q, .040]], pal); m.quad([[p, q, .040], [p, q, -.100], [a, b, -.100], [a, b, .040]], c => ({...pal(c), c: shell(.1)})); }
  [.0975, .0325, -.0325, -.0975].forEach((y, j) => {
    const k = [1, 1.03, 1, .95][j], P = [[-.100, -.030], [-.104, .052], [-.086, .078], [-.022, .117], [.060, .100], [.113, .034], [.114, -.030], [.106, -.048]].map(([x, z]) => [x * k, y, z * k]);
    m.add(digit(P, [-1, 0, 0], [.028, .0318, .0318, .0318, .0312, .0295, .0265, .016], [.022, .034, .034, .034, .033, .031, .028, .014], [3, 4], {hide: -1, seed: 54 + j}));
  });
  m.add(digit([[.040, -.026, -.205], [.110, .020, -.140], [.170, .050, -.066], [.180, .074, .014], [.175, .083, .042], [.166, .087, .058]], unit([.8, 0, -.6]), [.030, .037, .034, .029, .023, .012], [.028, .034, .031, .026, .020, .010], [2], {seed: 59, hide: -1}));
  return m;
}

// ---- the arms ------------------------------------------------------------------------------------------------------------------------------
export function models(phase) {
  if (phase !== 3) return {parts: {}};
  const u = upper(LIMB_U), f = fore(), L = {rest: open(), grip: inHand(coarse(mirrored(fist()), .5), 'l'), palm: coarse(flat(), .75)}, R = {rest: coarse(mirrored(L.rest), .5), grip: inHand(fist(), 'r'), palm: mirrored(L.palm)}, states = {};
  for (const [n, side] of Object.entries(SIDE)) for (const [k, h] of Object.entries(side === 'l' ? L : R)) states[`${n}_${k}`] = h;
  // the pieces of an arm that has been cut off, to be seen from all sides (its hand: the rest state). Nothing in the pack shows them any more
  const more = {pa1_up_cut: upper(LIMB_U, CAP, true), pa3_up_cut: upper(LIMB_U3, CAP3, true), pa1_fo_cut: fore(true)}; more.pa2_up_cut = more.pa1_up_cut; more.pa2_fo_cut = more.pa3_fo_cut = more.pa1_fo_cut;
  return {parts: {pa1_up: u, pa2_up: u, pa3_up: upper(LIMB_U3, CAP3), pa1_fo: f, pa2_fo: f, pa3_fo: f, pa1_ha: L.rest, pa2_ha: L.rest, pa3_ha: R.grip}, states, more};
}
