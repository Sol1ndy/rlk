// The three puppet arms of phase 2 on her left. Each is the black arm of phase 3 (a core, a forked iron hinge with a gold pin at the elbow, an iron ball in a gold ring at shoulder and wrist),
// and over it lies a pale sleeve: three long plates of wisteria lacquer, held by one gold rim at the root and one at the mouth. Between the plates, at the elbow and at the wrist the black arm is seen.
// ra1 and ra2 hold the two sticks of the thunder drums, ra3 shows the open palm. In the change to phase 3 the sleeves fall off.
// Frames: an upper arm hangs from its root (the origin) to the elbow (0, -1.2, 0); a forearm from the elbow (the origin) to the wrist (0, -1.12, 0), the hand beyond it. +Z = to the front, +X = the upper side.
import {mesh, fan, M, add, sub, mul, dot, cross, unit, len, lerp, clamp, D, qAim, qr, turn, move, chain} from './raiden_kit.mjs';
import {PAL, mixc, dim, vnoise} from './mats.mjs';
import {P2} from './raiden_rig.mjs';

// ---- measures (blocks) --------------------------------------------------------------------------------------------------------------------
const UP = P2.raU, FO = P2.raF, PPB = 48, FINE = 64;
// the sleeves: [y, radius, how far the limb is bowed to its lower side]
const SLEEVE_U = [[-.200, .148, 0], [-.335, .186, -.010], [-.530, .208, -.018], [-.770, .195, -.014], [-1.035, .158, 0]];
const SLEEVE_F = [[-.150, .156, 0], [-.295, .184, -.010], [-.480, .189, -.018], [-.740, .160, -.014], [-1.064, .114, 0]];
const PLATES = [22, 142, 262], GAP = .050, BORDER = .046, THICK = .024;                                           // where the middles of the three plates look (degrees, 0 = +Z, + toward +X); the slit between two plates; the slanting border along it; their thickness
const RIM = {h: .042, d: [.003, .015], deep: .026};                                               // the gold rims: height, how far they stand out at the plate and at the mouth, how far the lip goes in
const HINGE = {r: .130, w: .092, in: .048, out: .088, bev: .015, top: .20, pin: .050, drum: .110}, BALL = .084;
const STICK = {r: .051, from: -.165, to: .585};                                                 // a drumstick: its butt and its end from the middle of the fist

// ---- faces that meet cleanly (from raiden_p3_arms.mjs) ---------------------------------------------------------------------------------------
const steps = n => Array.from({length: n + 1}, (_, i) => i / n), arc = (r, a0, a1, n) => Array.from({length: n + 1}, (_, i) => { const a = lerp(a0, a1, i / n) * D; return [Math.sin(a) * r, Math.cos(a) * r]; });
// a mirrored copy; the outlines of cut faces are mirrored with it
const mirrored = m => { const o = mesh(m.ppb), X = p => [-p[0], p[1], p[2]]; o.f = m.f.map(f => ({...f, P: [3, 2, 1, 0].map(k => X(f.P[k])), uv: [3, 2, 1, 0].map(k => f.uv[k]), ...(f.poly ? {poly: f.poly.map(([a, b]) => [1 - a, b])} : {})})); return o; };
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
function sheet(m, pts, n, paint, ppb = m.ppb, fine = 8) {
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
function disk(O, z0, z1, paint, {bev = 0, front = true, back = false, skip = []} = {}) {                      // (front, back: false = open)
  const m = mesh(PPB), n = O.length, In = O.map((p, i) => { const a = O[(i + n - 1) % n], b = O[(i + 1) % n], e = unit([p[0] - a[0], p[1] - a[1], 0]), f = unit([b[0] - p[0], b[1] - p[1], 0]), s = [-e[1] - f[1], e[0] + f[0]], k = bev / (1 + e[0] * f[0] + e[1] * f[1]); return [p[0] + s[0] * k, p[1] + s[1] * k]; });
  for (let i = 0; i < n; i++) {
    if (skip.includes(i)) continue; const p = O[i], q = O[(i + 1) % n], a = In[i], b = In[(i + 1) % n];
    if (bev) facet(m, [[...a, z1], [...p, z1 - bev], [...q, z1 - bev], [...b, z1]], paint.bevel, {base: 'b', i});
    facet(m, [[...p, z1 - bev], [...p, z0], [...q, z0], [...q, z1 - bev]], paint.side, {base: 'b', i});
  }
  if (front) sheet(m, In.map(p => [...p, z1]), [0, 0, 1], paint.front);
  if (back) sheet(m, O.map(p => [...p, z0]), [0, 0, -1], paint.back);
  return m;
}
// a turned body: rings of eight points [radius, height] along the axis `Y` from the middle o, one row of facets between two rings
function turned(o, Y, X, prof, paint, n = 8) {
  const m = mesh(FINE), Z = cross(X, Y), P = ([r, h], k) => { const a = (k + .5) * 360 / n * D; return add(add(o, mul(Y, h)), add(mul(X, Math.sin(a) * r), mul(Z, Math.cos(a) * r))); };
  for (let j = 0; j + 1 < prof.length; j++) for (let k = 0; k < n; k++) facet(m, [P(prof[j], k), P(prof[j + 1], k), P(prof[j + 1], k + 1), P(prof[j], k + 1)], paint, {base: prof[j][0] > prof[j + 1][0] ? 't' : 'b', i: k, j});
  return m;
}

// ---- paints: every facet has one quiet tone ---------------------------------------------------------------------------------------------------
const flat = (c, m = M.lacquer, w = 1) => () => ({c, m, w});
const AU = k => ({c: k < 1 ? mixc(PAL.gold_dk, PAL.gold, k) : mixc(PAL.gold, PAL.gold_hi, k - 1), m: M.gold, w: 1}), GOLD = k => () => AU(k);
const FE = k => ({c: mixc(PAL.iron, PAL.iron_hi, k), m: M.iron, w: 1}), IRON = k => () => FE(k);
const INK = flat(PAL.ink, M.lacquer, 2), BLACK = flat(PAL.night, M.lacquer, 1);
const G = () => AU(1), tone = (t, k) => ({...t, c: dim(t.c, k)});
const PALE = mixc(PAL.fuji, PAL.fuji_hi, .18), PALE_LO = mixc(PAL.fuji_dk, PAL.fuji, .82), PALE_HI = mixc(PAL.fuji, PAL.fuji_hi, .70);

// ---- the pale sleeve ---------------------------------------------------------------------------------------------------------------------------
const polar = (a, r, y, c = 0) => [c + Math.sin(a * D) * r, y, Math.cos(a * D) * r];
function sleeve(L) {
  const m = mesh(PPB), at = y => { let k = L.findIndex(p => p[0] <= y); if (k < 1) k = k < 0 ? L.length - 1 : 1; const t = (y - L[k - 1][0]) / (L[k][0] - L[k - 1][0]); return [lerp(L[k - 1][1], L[k][1], t), lerp(L[k - 1][2], L[k][2], t)]; };
  const y0 = L[0][0], y1 = L.at(-1)[0], vs = L.map(l => (y0 - l[0]) / (y0 - y1)), Y = v => clamp(lerp(y0, y1, v), y1 + .008, y0 - .008), half = r => 60 - GAP / 2 / r / D;                    // half the breadth of a plate in degrees: the slit has one breadth all along
  const field = r => half(r) - BORDER / r / D, cut = (k, r) => [-half(r), -field(r), field(r), half(r)][k], P = (n, k, y, d = 0) => { const [r, c] = at(y); return polar(PLATES[n] + cut(k, r), r + d, y, c); };
  for (let n = 0; n < 3; n++) {
    // the plate: a wide field between two slanting borders, along each slit a lighter edge of one texel
    // (the borders have one breadth all along and reach a hair over the field, so the line between them is straight)
    m.add(skin((u, v) => P(n, 1 + u, Y(v)), [0, 1], vs, flat(PALE, M.lacquer, 3), {ppb: 24}));
    for (const k of [0, 2]) m.add(skin((u, v) => { const a = P(n, k ? 3 : 0, Y(v)), b = P(n, k ? 2 : 1, Y(v)); return (u > .5) === (k > 0) ? a : add(b, mul(unit(sub(b, a)), .004)); }, [0, 1], vs, c => (k ? c.dr : c.du) < 1 ? {c: PALE_HI, m: M.lacquer, w: 2} : {c: PALE_LO, m: M.lacquer, w: 3}, {lean: k ? 'r' : 'l'}));
    for (const k of [0, 3]) m.add(skin((u, v) => P(n, k, Y(v), (k ? u : 1 - u) ? -THICK : .0015), [0, 1], vs, flat(PAL.urushi, M.lacquer, 2), {lean: k ? 'l' : 'r'}));
    // the black arm under the slit; in the slit that is seen from the front runs the vermilion cord of its seam
    const a = PLATES[n] + 60, front = n === 2, N = [Math.sin(a * D), 0, Math.cos(a * D)], T = [N[2], 0, -N[0]];
    m.add(skin((u, v) => { const y = clamp(lerp(y0, y1, v), y1 + .0135, y0 - .0135), [r, c] = at(y), b = Math.min(.055, r * .42); return add([c, y, 0], add(mul(N, r - .031), mul(T, (u * 2 - 1) * b))); }, [0, 1], [vs[0], vs[2], vs[4]], c => front && Math.abs(c.du - c.dr) < 1.1 ? {c: mixc(PAL.cord, PAL.cord_hi, .5), m: M.cloth, w: 2} : INK(c), {ppb: FINE, lean: 'l'}));
  }
  // the two gold rims: a band that opens to the mouth, its lip, the dark within
  for (const [y, s] of [[y0, 1], [y1, -1]]) {
    const pt = (j, yy, d) => P(Math.floor(((j % 12) + 12) % 12 / 4), ((j % 4) + 4) % 4, yy, d), yi = y - s * RIM.h, ym = y + s * .004, yd = y - s * .010;
    for (let j = 0; j < 12; j++) {
      const o0 = pt(j, ym, RIM.d[1]), o1 = pt(j + 1, ym, RIM.d[1]), i0 = pt(j, yi, RIM.d[0]), i1 = pt(j + 1, yi, RIM.d[0]), l0 = pt(j, yd, -RIM.deep), l1 = pt(j + 1, yd, -RIM.deep);
      facet(m, s > 0 ? [o0, i0, i1, o1] : [i0, o0, o1, i1], c => AU((s > 0 ? c.v : 1 - c.v) < .5 ? 1.55 : .95), {base: s > 0 ? 't' : 'b'});
      facet(m, s > 0 ? [l0, o0, o1, l1] : [o0, l0, l1, o1], GOLD(.62), {base: s > 0 ? 'b' : 't', out: 1.6});
    }
    sheet(m, Array.from({length: 12}, (_, j) => pt(j, yd - s * .004, -RIM.deep + .006)), [0, s, 0], INK, 24);
  }
  return m;
}

// ---- the hinge of the elbow: its pin lies where the bones really turn ---------------------------------------------------------------------------
// the axis of the bend of arm i in the frame of its upper arm (0) and of its forearm (1): degrees round the limb
const bendAxis = (i, k) => { const [, u, w] = P2.ra[i], U = unit(u), W = unit(w), q = qAim(mul(k ? W : U, -1), [0, 0, 1]), n = unit(cross(U, W)), v = qr([-q[0], -q[1], -q[2], q[3]], n[2] < 0 ? mul(n, -1) : n); return Math.atan2(v[0], v[2]) / D; };
function fork() {
  const H = HINGE, m = mesh(PPB), O = [[H.w, H.top], ...arc(H.r, 62, 298, 5), [-H.w, H.top]].reverse(), n = O.length, front = flat(mixc(PAL.iron_hi, PAL.urushi, .45), M.iron, 1), side = IRON(.3), bevel = flat(mixc(PAL.iron_hi, PAL.steel_dk, .8), M.iron, 1);
  m.add(disk(O, H.in, H.out, {front, bevel, side, back: INK}, {bev: H.bev, back: true, skip: [n - 1]}));
  // the gold pin: a flat cap of eight sides
  m.add(turned([0, 0, 0], [0, 0, 1], [1, 0, 0], [[.034, H.out + .020], [H.pin, H.out - .001]], GOLD(.95), 8)); sheet(m, Array.from({length: 8}, (_, k) => polar((k + .5) * 45, .034, 0)).map(p => [p[0], p[2]]).reverse().map(p => [...p, H.out + .020]), [0, 0, 1], GOLD(1.35), FINE);
  return mesh(PPB).add(m, m.map(turn('y', 180)));
}
function upper(i) {
  const m = mesh(PPB).add(sleeve(SLEEVE_U));
  m.add(turned([0, 0, 0], [0, 1, 0], [1, 0, 0], [[.100, -.120], [.094, -.215]], flat(PAL.urushi), 6));                              // the neck: out of the iron ball of the yoke into the sleeve
  return m.add(fork().map(chain(turn('y', bendAxis(i, 0)), move([0, -UP, 0]))));
}

// ---- the forearm ---------------------------------------------------------------------------------------------------------------------------
function fore(i) {
  const m = mesh(PPB).add(sleeve(SLEEVE_F)), H = HINGE, z = H.in - .006, w = H.w - .012, k = mesh(PPB);
  k.add(disk(arc(H.drum, 0, 360, 8).slice(0, 8).reverse(), -z, z, {side: IRON(.5)}, {front: false}));
  for (const s of [1, -1]) { const a = -.04, b = -.17, q = z - .006; k.quad([[-s * w, a, s * q], [-s * w, b, s * q], [s * w, b, s * q], [s * w, a, s * q]], BLACK); k.quad([[s * w, a, s * q], [s * w, b, s * q], [s * w, b, -s * q], [s * w, a, -s * q]], BLACK); }
  m.add(k.map(turn('y', bendAxis(i, 1))));
  return m;
}
// the iron ball of the wrist, in the gold ring of the mouth; back: the way from the hand to the arm. Its axis lies midway between the two, so its open ends stay hidden in both
function ball(back) {
  const Y = unit(add(unit(back), [0, 1, 0])), X = unit(cross(Y, [0, 0, 1])), b = a => [Math.cos(a * D) * BALL, Math.sin(a * D) * BALL];
  return turned([0, -FO, 0], Y, X, [b(66), b(22), b(-32)], c => FE([1.5, .9][c.j]));
}

// ---- the hands: matte shell white ---------------------------------------------------------------------------------------------------------------
const EDGE = .70;                                                                                  // how broad the back of a finger is between its cut edges
// bone white in steps a texel can hold, so its shadow keeps one hue: 0 deep shadow .. 1 full light
const WHITE = [[160, 152, 168], [176, 168, 184], [184, 176, 184], [200, 192, 200], [208, 200, 200], [216, 208, 208], [224, 216, 216], [232, 224, 224]], shell = k => WHITE[Math.round(clamp(k) * 7)];
const JOINT = [88, 80, 104];
const bone = (k = 1, seed = 41) => c => ({c: shell(k - .02 + (vnoise(Math.floor(c.x) / 9, Math.floor(c.y) / 9, seed) - .5) * .12), m: M.paper, w: 0});
// a finger: a body along a line of points. n0: the way its back looks at the first point; w, t: half its breadth, its thickness at every point; lines: at which points a joint is cut;
// soft: the first strips (the knuckle), shaded at the sides; hide: the first strips whose lower side lies in the palm
function digit(pts, n0, w, t, lines, {under = true, soft = 0, seed = 41, ground = -.6, cap = true, hide = 1, front = false} = {}) {
  const m = mesh(FINE), n = pts.length, dir = pts.map((_, i) => unit(sub(pts[Math.min(n - 1, i + 1)], pts[Math.max(0, i - 1)]))), s = unit(cross(mul(unit(sub(pts[1], pts[0])), -1), n0)), nn = dir.map(d => unit(cross(s, mul(d, -1)))).map((q, i) => (dot(q, i ? q : n0) < 0 ? mul(q, -1) : q));
  const X = [-1, -EDGE, EDGE, 1], Z = [ground, 1, 1, ground], L = [0]; for (let i = 1; i < n; i++) L.push(L[i - 1] + len(sub(pts[i], pts[i - 1]))); const vs = L.map(l => l / L[n - 1]);
  // at a bend the thickness is measured across the bisector
  const st = pts.map((_, i) => { if (!i || i === n - 1) return 1; const a = unit(sub(pts[i], pts[i - 1])); return 1 / Math.max(.6, dot(a, dir[i])); });
  const at = (a, b, i) => add(pts[i], add(mul(s, a * w[i]), mul(nn[i], b * t[i] * st[i]))), white = bone(1, seed);
  const pic = c => { const back = c.i === 1; if (back && lines.includes(c.j) && c.dn < 1) return {c: JOINT, m: M.paper, w: 1}; const q = white(c); return back ? q : {...q, c: shell(c.j < soft ? .42 : .55)}; };
  // (the upper edge of the two sides lies a hair under the back: at a bend nothing of them comes through it)
  for (const k of [0, 1, 2]) m.add(skin((u, v) => { const q = k + Math.round(u); return at(X[q], k !== 1 && Z[q] === 1 ? .955 : Z[q], vs.findIndex(x => Math.abs(x - v) < 1e-6)); }, [0, 1], vs, c => pic({...c, i: k}), {ppb: FINE, lean: k === 2 ? 'r' : 'l'}));
  if (under) for (let i = hide + 1; i < n - 1; i++) facet(m, [at(1, ground, i), at(1, ground, i + 1), at(-1, ground, i + 1), at(-1, ground, i)], c => (front && lines.includes(i) && c.dn < 1 ? {c: JOINT, m: M.paper, w: 1} : {...white(c), c: shell(front ? 1 : .25)}));
  if (cap) facet(m, [at(-EDGE, 1, n - 1), at(-1, ground, n - 1), at(1, ground, n - 1), at(EDGE, 1, n - 1)], c => ({...white(c), c: shell(.6)}), {base: 'b'});
  return m;
}
// the section of a palm: half its breadth, its height to the back and to the inner side, the cut corners. All sections have parallel sides, so every leaf between two of them is flat
const palm = (w, t, b, cx, cz) => [[-w, cz - b], [-w, t - cz], [cx - w, t], [w - cx, t], [w, t - cz], [w, cz - b], [w - cx, -b], [cx - w, -b]];
// a hollow body from closed rings (each a list of points, seen from its end counted to the left)
function loft(rings, paint, lean = () => 'l') { const n = rings[0].length, L = [0]; for (let i = 1; i < rings.length; i++) L.push(L[i - 1] + len(sub(rings[i][0], rings[i - 1][0]))); const vs = L.map(l => l / L.at(-1)); return skin((u, v) => rings[vs.findIndex(x => Math.abs(x - v) < 1e-6)][Math.round(u * n) % n], steps(n), vs, paint, {ppb: FINE, lean}); }
// the ferrule: a gold ring of eight sides at the root of a hand, round the ball of the wrist. o: the ball's middle, N: the way back to the arm, Z: the way its first flat looks.
// at(r, d): its eight points at the radius r, d behind the ball's middle, from the left of Z over Z to the right and round
function ferrule(o, N, Z) {
  N = unit(N); Z = unit(sub(Z, mul(N, dot(N, Z)))); const X = cross(N, Z), at = (r, d) => Array.from({length: 8}, (_, k) => { const a = (k * 45 - 112.5) * D; return add(add(o, mul(N, -d)), add(mul(X, Math.sin(a) * r), mul(Z, Math.cos(a) * r))); });
  const m = mesh(FINE), a = at(.092, .020), b = at(.092, .040);
  for (let k = 0; k < 8; k++) { const l = (k + 1) % 8; facet(m, [a[k], b[k], b[l], a[l]], c => ({...tone(G(c), c.v < .5 ? 1.12 : .86), h: undefined}), {base: 't'}); }
  sheet(m, a, N, c => (c.e < 1 ? {...tone(G(c), .80), h: undefined} : {...INK(c), h: undefined}), FINE, 6);
  return m;
}
// the open left hand, seen on its palm: the back looks to +Z, the fingers hang along -Y and lie close together in one slight curve, the thumb to -X
function open() {
  const m = mesh(FINE), pal = bone(1, 43), R = [[-.030, .076, .068, .060, .050, .025], [-.116, .108, .060, .046, .060, .028], [-.208, .137, .049, .016, .070, .022]].map(([y, ...p]) => palm(...p).map(([x, z]) => [x, y, z]));
  m.add(ferrule([0, 0, 0], [0, 1, 0], [0, 0, 1]), loft(R, pal, () => 'l'));
  sheet(m, R[2], [0, -1, 0], () => ({c: shell(.35), m: M.paper, w: 1}));
  const F = [[-.1025, -.200, .98, -.020], [-.0345, -.210, 1.08, -.006], [.0345, -.206, 1.02, .008], [.1025, -.190, .86, .022]], CURL = [[4, 9, 9], [5, 10, 9], [6, 10, 10], [8, 11, 10]];
  F.forEach(([x, y, k, side], j) => {
    const z = [.007, .014, .013, .005][j], P = [[x * [.80, .98, .98, .78][j], y + .034, z], [x + side * .024, y - .024, z - .003]]; let a = 0, p = P[1]; [.096, .078, .040, .017, .012].forEach((l, i) => { a += i < 3 ? CURL[j][i] : 14; const c = Math.cos(a * D) * l * k; p = add(p, [side * c, -c, -Math.sin(a * D) * l * k]); P.push(p); });
    m.add(digit(P, [0, 0, 1], [.0300, .0325, .0305, .0268, .0225, .0180, .0095].map(v => v * [1, 1.03, 1, .92][j]), [.033, .033, .0295, .026, .0215, .0165, .008], [2, 3], {soft: 1, seed: 44 + j, hide: -1, front: true}));
  });
  m.add(digit([[-.044, -.060, -.012], [-.106, -.108, -.022], [-.158, -.168, -.032], [-.184, -.232, -.044], [-.190, -.262, -.050]], unit([-.55, .1, .83]), [.028, .036, .034, .028, .016], [.030, .033, .030, .025, .012], [2], {seed: 49, hide: -1, front: true}));
  return m;
}
function fist() {
  const m = mesh(FINE), pal = bone(1, 53), C = .034, O = [[-1, -1, 0, 1], [-1, 1, 0, -1], [-1, 1, 1, 0], [1, 1, -1, 0], [1, 1, 0, -1], [1, -1, 0, 1], [1, -1, -1, 0], [-1, -1, 1, 0]];                 // eight corners: the four edges are cut off by one breadth
  // the palm from the ferrule to the grip: [z, middle x, y, half breadth x, y]
  const Q = [[-.352, 0, -.160, .078, .078, .046], [-.255, -.006, -.092, .086, .100], [-.150, -.012, -.022, .108, .128], [-.088, -.012, .002, .112, .132]].map(([z, x, y, a, b, c = C]) => O.map(([p, q, i, j]) => [x + p * a + i * c, y + q * b + j * c, z]));
  m.add(ferrule([0, -.163, -.383], [0, 0, -1], [0, 1, 0]), loft(Q, pal)); sheet(m, Q[3], [0, 0, 1], c => ({...pal(c), c: shell(.1)}));
  // the back of the hand beside the grip
  const E = [[-.086, .130], [-.104, .117], [-.123, .092], [-.123, -.088], [-.104, -.113], [-.086, -.126]]; for (let i = 0; i < 5; i++) { const [a, b] = E[i], [p, q] = E[i + 1]; m.quad([[a, b, .040], [a, b, -.100], [p, q, -.100], [p, q, .040]], pal); }
  [.0975, .0325, -.0325, -.0975].forEach((y, j) => {
    const k = [1, 1.03, 1, .95][j], P = [[-.100, -.030], [-.104, .052], [-.086, .078], [-.022, .117], [.060, .100], [.113, .034], [.114, -.030], [.106, -.048]].map(([x, z]) => [x * k, y, z * k]);
    m.add(digit(P, [-1, 0, 0], [.028, .0318, .0318, .0318, .0312, .0295, .0265, .016], [.022, .034, .034, .034, .033, .031, .028, .014], [3, 4], {under: false, seed: 54 + j}));
  });
  m.add(digit([[.040, -.026, -.205], [.110, .020, -.140], [.170, .050, -.066], [.180, .074, .014], [.175, .083, .042], [.166, .087, .058]], unit([.8, 0, -.6]), [.030, .037, .034, .029, .023, .012], [.028, .034, .031, .026, .020, .010], [2], {seed: 59}));
  return m;
}

// ---- the drumstick: dark turned wood along +Y, the middle of the fist at the origin; a thick round head, two gold rings -------------------------------------
const WOOD = [[60, 32, 38], [82, 48, 48], [104, 64, 58]];
function stick() {
  const {r, from, to} = STICK, wood = k => ({c: WOOD[k], m: M.lacquer, w: 2});
  const prof = [[.040, to], [.090, to - .045], [.090, to - .100], [r, to - .150], [r * 1.12, to - .152], [r * 1.12, to - .186], [r, -.128], [r * 1.16, -.130], [r * 1.16, from]];
  const m = turned([0, 0, 0], [0, 1, 0], [1, 0, 0], prof, c => (c.j === 4 || c.j === 7 ? AU(1.2) : c.j === 3 || c.j === 6 ? AU(.7) : wood([2, 1, 0, 0, 0, 1][c.j])), 8);
  m.f = m.f.filter(f => f.j !== 3 && f.j !== 6).map(f => (f.j === 5 ? {...f, cells: f.cells.map((v, k) => Math.ceil(v / (k ? 16 : 2)))} : f));       // (the shaft is of one tone: few texels are enough)
  const cap = (q, y, s, p, ppb = FINE) => sheet(m, Array.from({length: 8}, (_, k) => { const a = s * (k + .5) * 45 * D; return [Math.sin(a) * q, y, Math.cos(a) * q]; }), [0, s, 0], p, ppb);
  cap(.040, to, 1, () => wood(2)); cap(r * 1.16, from, -1, GOLD(.8));
  cap(.084, .108, 1, INK, 24); cap(.084, -.106, -1, INK, 24); return m;                                                                // the dark in the hollow of the fist
}

// ---- the arms ------------------------------------------------------------------------------------------------------------------------------
// what is given in the world (a way) in the frame of the forearm i
const seen = (i, v) => { const q = qAim(mul(unit(P2.ra[i][2]), -1), [0, 0, 1]); return qr([-q[0], -q[1], -q[2], q[3]], unit(v)); };
const WRIST = [0, -FO, 0];
// a fist whose stick points along `way` (in the world); the forearm runs into it as straight as the grip allows
function drummer(i, way, hand) { const Y = seen(i, way), q = qAim(Y, [0, -1, 0]), f = p => qr(q, p), o = add(WRIST, mul(f([0, -.163, -.383]), -1)); return hand.map(p => add(f(p), o)).add(ball(f([0, 0, -1]))); }
// the open hand: fingers along `way`, the palm looks along `palmTo`
function shown(i, way, palmTo) { const q = qAim(mul(seen(i, way), -1), mul(seen(i, palmTo), -1)); return open().map(p => add(qr(q, p), WRIST)).add(ball(qr(q, [0, 1, 0]))); }
export function models(phase) {
  if (phase !== 2) return {parts: {}};
  const parts = {}, held = mesh(FINE).add(mirrored(fist()), stick());                                                                 // (left hands: the back of the fist looks to +X)
  for (let i = 0; i < 3; i++) { parts[`ra${i + 1}_up`] = upper(i); parts[`ra${i + 1}_fo`] = fore(i); }
  parts.ra1_fo.add(drummer(0, [-.72, .62, .30], held));
  parts.ra2_fo.add(drummer(1, [-.25, .93, .25], held));
  parts.ra3_fo.add(shown(2, [.86, .42, .28], [-.10, -.05, 1]));
  return {parts};
}
