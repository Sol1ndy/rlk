// 라이덴, phase 2: the giant's right arm: its pauldron (g_sode), the upper arm with the fork of the elbow (g_upper), the forearm (g_fore) and the fist (g_hand).
// Pale wisteria lacquer outside, black inside. Gold only round a whole group of plates; a single plate has a light edge one texel wide. Two kinds of joints:
// an iron ball in a gold ring (shoulder, wrist) and a flat iron fork with a gold pin (elbow). The three commas stand once, on the pauldron.
import {mesh, tube, fan, box, M, add, sub, mul, dot, cross, unit, len, lerp, clamp, smooth, D, turn, move, chain, about, frame} from './raiden_kit.mjs';
import {PAL, mixc, vnoise} from './mats.mjs';

// ---- the main measures (blocks, degrees; "round" an axis: 0 = +Z, 90 = +X) --------------------------------------------------------------------------------
const SO = {R: 1.85, y0: -.27, pitch: .336, over: .085, t: .055, w0: .975, dw: .042, flare: .095, proud: .082, crestY: -.755, crestR: .48, swing: -25, lace: .72, lw: 7 / 96};
const EL = {R: .335, z0: .150, z1: .238, w: .205, drum: .265};                     // the elbow: radius of the cheeks, where a cheek begins and ends along the pin, half the breadth of its neck, radius of the drum between them
const UP = {open: 165, arc: 264, t: .042, end: -1.315};                              // open: the side the shells leave free
const FO = {mid: 15, half: 60, wrap: 72, shaft: -46.5, horn: -83};                  // the middle shell: its middle and half its arc; how far a side shell goes on from there; the side on which the naginata passes the cuff
const HA = {pitch: .186, half: .0835, w: [0, -.51, -.86], ball: .485};              // fingers: distance and half the breadth; the way from the grip to the elbow, how far the ball of the wrist lies on it

// ---- small tools ------------------------------------------------------------------------------------------------------------------------------------------
const H = s => [1, 3, 5].map(i => parseInt(s.slice(i, i + 2), 16)), fl = Math.floor;
const rg = n => Array.from({length: n}, (_, i) => i), mean = L => L.reduce((a, b) => a + b, 0) / L.length, rev = L => [...L].reverse(), back = P => P.map(rev);
// a grid of points P[row][column] (rows go down, columns to the right, seen from outside) -> facets whose cells hold whole texels, so painted lines stay even
function sheet(P, paint, {ppb = 48, align = 'v', out = .5, minU = 1, minV = 1, nx, ny} = {}) {
  const nv = P.length - 1, nu = P[0].length - 1, m = mesh(ppb);
  const cw = nx || rg(nu).map(i => Math.max(minU, Math.round(mean(P.map(r => len(sub(r[i + 1], r[i])))) * ppb))), ch = ny || rg(nv).map(j => Math.max(minV, Math.round(mean(rg(nu + 1).map(i => len(sub(P[j + 1][i], P[j][i])))) * ppb)));
  const cu = [0], cv = [0]; cw.forEach(w => cu.push(cu.at(-1) + w)); ch.forEach(h => cv.push(cv.at(-1) + h)); const W = cu.at(-1), Ht = cv.at(-1), pt = c => paint(Object.assign(c, {cu, cv}));
  for (let j = 0; j < nv; j++) for (let i = 0; i < nu; i++) m.quad([P[j][i], P[j + 1][i], P[j + 1][i + 1], P[j][i + 1]], pt, {uv: [[cu[i] / W, cv[j] / Ht], [cu[i] / W, cv[j + 1] / Ht], [cu[i + 1] / W, cv[j + 1] / Ht], [cu[i + 1] / W, cv[j] / Ht]], W, H: Ht, i, j, align, out, cells: [cw[i], ch[j]]});
  return m;
}
const polar = (r, a, y) => [Math.sin(a * D) * r, y, Math.cos(a * D) * r];
// a turned body: prof [[radius, y] ...] from the top down, from..to degrees round
const turned = (prof, n, paint, {from = 0, to = 360, ...o} = {}) => sheet(prof.map(([r, y]) => rg(n + 1).map(i => polar(r, lerp(from, to, i / n), y))), paint, o);
const disc = (r, y, n, paint, up = 1, ppb = 48) => fan(mesh(ppb), rg(n).map(i => polar(r, i / n * 360, y)), [0, up, 0], paint, ppb);
// a face with corners [top left, bottom left, bottom right, top right] seen from outside; its texels run along one edge ('l' 'r' 't' 'b') or between the left and
// the right one; `fine` cells to a texel keep slanting ends straight. The painter gets X, Y (texel of the cell), Wt, Ht and what else was given
function Q(m, [A, B, C1, E], paint, {along = null, out = .5, cw, ch, s0 = 0, ppb = 48, two = false, fine = 1, ...info} = {}) {
  const n = unit(cross(sub(C1, A), sub(E, B))), flat = v => unit(sub(v, mul(n, dot(v, n)))); let Up, Rt;
  if (along === 't' || along === 'b') { Rt = flat(along === 't' ? sub(E, A) : sub(C1, B)); Up = cross(n, Rt); }
  else { Up = flat(along === 'l' ? sub(A, B) : along === 'r' ? sub(E, C1) : add(unit(sub(A, B)), unit(sub(E, C1)))); Rt = cross(Up, n); }
  const o = mul(add(add(A, B), add(C1, E)), .25), q = [A, B, C1, E].map(p => [dot(sub(p, o), Rt), dot(sub(p, o), Up)]), xs = q.map(a => a[0]), ys = q.map(a => a[1]);
  const x0 = Math.min(...xs), x1 = Math.max(...xs), y0 = Math.min(...ys), y1 = Math.max(...ys), w = x1 - x0, h = y1 - y0; if (!(w > 1e-4 && h > 1e-4)) return m;
  const Wt = (cw ?? Math.max(1, Math.round(w * ppb))) * fine, Ht = ch ?? Math.max(1, Math.round(h * ppb)), at = (x, y) => add(o, add(mul(Rt, x), mul(Up, y)));
  const rect = q.every(([a, b]) => (Math.abs(a - x0) < 2e-4 || Math.abs(a - x1) < 2e-4) && (Math.abs(b - y0) < 2e-4 || Math.abs(b - y1) < 2e-4));
  const fp = c => { const X = Math.floor(c.x / fine), Y = clamp(Math.floor(c.y), 0, Ht - 1); return paint({...info, Wt: Wt / fine, Ht, X, Y, s: s0 + X + .5, t: Y + .5}); };
  m.f.push({P: [at(x0, y1), at(x0, y0), at(x1, y0), at(x1, y1)], ...(rect ? {} : {poly: q.map(([x, y]) => [(x - x0) / w, (y1 - y) / h])}), paint: fp, uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: Wt, H: Ht, ppb, two, i: 0, j: 0, align: 'v', out, cells: [Wt, Ht]});
  return m;
}
// a body that swells and narrows, from a grid of points like sheet(): every facet is a sheet of its own with fine cells, laid along one of its long edges (al: 'l' / 'r' for
// each column), so that no steps show where two facets meet. The painter gets X, Wt, Ht, the column i, the row j and v, 0..1 from the top of the whole body to its end
function facets(P, paint, al = () => 'l', {ppb = 48, fine = 4, out = .3} = {}) {
  const m = mesh(ppb), nv = P.length - 1, nu = P[0].length - 1, L = [0]; for (let j = 0; j < nv; j++) L.push(L[j] + mean(P[j].map((p, i) => len(sub(p, P[j + 1][i]))))); const all = L[nv];
  for (let j = 0; j < nv; j++) for (let i = 0; i < nu; i++) Q(m, [P[j][i], P[j + 1][i], P[j + 1][i + 1], P[j][i + 1]], c => { const y = L[j] + (c.Y + .5) / c.Ht * (L[j + 1] - L[j]); return paint({...c, v: y / all, y: y * ppb, H: all * ppb}); }, {along: al(i, nu, j), fine, out, ppb, i, j});
  return m;
}
// a piece cut from a thick sheet: the outline O [x, y] (counter-clockwise, seen from +Z) from z0 up to z1, a sloping flank `bev` wide, along the upper edge a border `lip` wide.
// Flank and border are true quads along the edge, and the flat face ends under the border: so the outline is made of straight lines, not of texels
function slab(O, z0, z1, {side, bevel, lip, face, under, ulip}, {bev = 0, lw = 0, uw = .05, ppb = 64, fppb = ppb * 2, out = .5, skip = [], up = [0, 1, 0], fn = p => p} = {}) {
  const n = O.length, m = mesh(ppb), nrm = (a, b) => { const e = [b[0] - a[0], b[1] - a[1]], l = Math.hypot(...e) || 1; return [-e[1] / l, e[0] / l]; };
  const less = d => O.map((p, i) => { const a = nrm(O[(i + n - 1) % n], p), b = nrm(p, O[(i + 1) % n]), k = (typeof d === 'function' ? d(i) : d) / Math.max(.35, 1 + a[0] * b[0] + a[1] * b[1]); return [p[0] + (a[0] + b[0]) * k, p[1] + (a[1] + b[1]) * k]; });
  const B = less(bev), g = (a, b) => (typeof a === 'function' ? i => a(i) + b(i) : a + b), one = v => (typeof v === 'function' ? v : () => v), L = less(g(one(bev), one(lw))), F = less(g(one(bev), i => one(lw)(i) * .5)), D0 = ulip && less(uw), at = (p, z) => fn([p[0], p[1], z]), zb = bev ? z1 - (typeof bev === 'function' ? bev(0) : bev) * .9 : z1;
  for (let i = 0; i < n; i++) {
    if (skip.includes(i)) continue; const k = (i + 1) % n, o = {along: 't', fine: 3, ppb, i, out};
    if (bev && bevel) Q(m, [at(B[i], z1), at(O[i], side ? zb : z0), at(O[k], side ? zb : z0), at(B[k], z1)], bevel, o);
    if (side) Q(m, [at(O[i], zb), at(O[i], z0), at(O[k], z0), at(O[k], zb)], side, o);
    if (ulip) Q(m, [at(D0[k], z0), at(O[k], z0), at(O[i], z0), at(D0[i], z0)], ulip, {...o, along: 'b'});
    if (lip) Q(m, [at(L[i], z1), at(B[i], z1), at(B[k], z1), at(L[k], z1)], lip, {...o, along: 'b'});
  }
  const o0 = at([0, 0], 0), N = unit(cross(sub(at([1, 0], 0), o0), sub(at([0, 1], 0), o0))), U = sub(fn(up), fn([0, 0, 0]));
  if (face) fan(m, (lip ? F : B).map(p => at(p, z1 - (lip ? .004 : 0))), N, face, fppb, {up: U}); if (under) fan(m, rev(less(ulip ? uw * .5 : .006)).map(p => at(p, z0 + (ulip ? .004 : 0))), mul(N, -1), under, fppb, {up: U});
  return m;
}
const ngon = (n, r, turnBy = 0) => rg(n).map(i => { const q = (i * 360 / n + turnBy) * D; return [Math.cos(q) * r, Math.sin(q) * r]; });
// the head of a pin: two steps and a flat top. o the place, n the way it stands out
function pin(o, n, r, h, {k = 8, up = [0, 1, 0]} = {}) {
  const Z = unit(n), Y = unit(sub(up, mul(Z, dot(up, Z)))), X = cross(Y, Z), at = p => add(o, add(add(mul(X, p[0]), mul(Y, p[1])), mul(Z, p[2])));
  return mesh(64).add(slab(ngon(k, r, 180 / k), -.012, h * .45, {bevel: () => gd(.50)}, {bev: r * .24, fn: at}), slab(ngon(k, r * .70, 180 / k), h * .30, h, {side: c => gd(.30), bevel: c => gd(.72), face: c => gd(.56)}, {bev: r * .20, fn: at}));
}

// ---- paints -----------------------------------------------------------------------------------------------------------------------------------------------------
const ramp = (L, t) => { const x = clamp(t) * (L.length - 1), i = Math.min(L.length - 2, fl(x)); return mixc(L[i], L[i + 1], x - i); };
// a texel holds eight steps between two tones of the palette: wisteria, black lacquer and iron go along steps on which the hue stays the same
const PU = [[24, 16, 32], [32, 24, 48], [48, 40, 72], [64, 56, 96], [80, 72, 120], [112, 96, 152]], PI = [[16, 16, 24], [40, 32, 48], [56, 48, 64], [72, 64, 80], [104, 96, 120]], stepped = (L, t) => ramp(L, Math.round(clamp(t) * (L.length - 1) * 2) / (L.length - 1) / 2);
const PG = [H('#3a2a17'), PAL.gold_dk, PAL.gold, PAL.gold_hi, H('#f1dda8')], PC = [H('#331320'), PAL.cord_dk, PAL.cord, PAL.cord_hi];
const pale = (t, o) => ({c: [152, 136, 184].map(v => v + 2 + 8 * Math.round((clamp(t) - .5) * 22)), m: M.lacquer, w: 3, h: 0, ...o}), dark = (t, o) => ({c: stepped(PU, t), m: M.lacquer, w: 1, h: 0, ...o}), gd = (t, o) => ({c: ramp(PG, t), m: M.gold, w: 1, ...o}), clo = (t, o) => ({c: ramp(PC, t), m: M.cloth, w: 2, ...o}), irn = (t, o) => ({c: stepped(PI, t), m: M.iron, w: 1, h: 0, ...o});
const soft = (c, s, k = 9) => vnoise(c.x / k, c.y / k, s) - .5;                                     // a slow change of tone, no speckle
const EDGE = .74, DK = t => () => dark(t);
const cord = y => clo([.86, .82, .74][((fl(y) % 3) + 3) % 3]);                                 // a thin twisted cord, y along it
const BEAD = c => gd(c.v < .5 ? .60 : .36, {tv: c.v < .5 ? 1 : -1}), LIP = c => (c.y < 1 ? gd(.26) : dark(.10)), LITE = () => pale(EDGE, {h: undefined}), LOW = () => pale(.10, {h: undefined});
const IR = c => irn(c.v < .3 ? .50 : .38);

// ================================================================================================================================================ g_sode
// one comma of the crest as an outline of sixteen straight lines (counter-clockwise), the circle round all three has the radius r
function comma(r, turnBy = 0, {hr = .290, hx = .470, end = 142, lead = 104, pw = .66} = {}) {
  const P = [], pol = (q, a) => [q * r * Math.cos(a * D), q * r * Math.sin(a * D)], ro = a => lerp(hx + hr, 1, smooth(0, lead, a)), s0 = [hx + hr * Math.cos(112 * D), hr * Math.sin(112 * D)], r0 = Math.hypot(...s0), a0 = Math.atan2(s0[1], s0[0]) / D;
  for (const a of [22, 50, 80, 112]) P.push(pol(ro(a), a)); P.push(pol(.985, end), pol(.955, end)); for (const a of [116, 90, 63]) P.push(pol(lerp(r0, .955, Math.pow((a - a0) / (end - a0), pw)), a));
  for (const a of [112, 153, 194, 235, 276, 317, 352]) P.push([(hx + hr * Math.cos(a * D)) * r, hr * Math.sin(a * D) * r]);
  const c = Math.cos(turnBy * D), s = Math.sin(turnBy * D); return P.map(([x, y]) => [x * c - y * s, x * s + y * c]);
}
function sode() {
  const m = mesh(48), {R, y0, pitch, over, t, w0, dw, flare, proud, lace, lw} = SO;
  const zm = y => { const s = clamp(-y / 2, -.1, 1.15); return .42 * s + .075 * Math.sin(Math.PI * clamp(s)); };                     // the middle line, seen from the side
  const at = (a, y, off) => { const q = a / R; return [Math.sin(q) * (R + off), y, zm(y) - R + Math.cos(q) * (R + off)]; };              // a = the way from the middle along the bend
  // the columns: the two edges, and between them fixed lines, so that the pairs of laces run on straight from lame to lame
  const mid = (lace - lw - lw) / 2 + lw, A = [null, -lace - lw, -lace + lw, -mid, -lw, lw, mid, lace - lw, lace + lw, null], NC = A.length - 1, LACED = [1, 4, 7];
  const lame = rg(5).map(k => {
    const last = k === 4, hb = w0 + dw * k, ht = hb - flare, yt = y0 - k * pitch + over, drop = s => (last ? .26 * Math.pow(smooth(.42, 1.02, Math.abs(s)), 1.5) - .02 : (.015 + .008 * k) * s * s), yb = s => y0 - (k + 1) * pitch - drop(s);
    const pt = (s, v, off = 0) => at(s * lerp(ht, hb, v) * (last ? 1 + .05 * smooth(.7, 1, Math.abs(s)) * v : 1), lerp(yt, yb(s), v), lerp(-.012, proud, v) + (last ? .11 * smooth(.55, 1.05, Math.abs(s)) * v : 0) + off);
    const S = (v, e = 0) => A.map((a, i) => (a === null ? (i ? 1 : -1) * (1 - e / hb) : a / lerp(ht, hb, v)));                      // the places of the columns at the height v; e: how far the edges are drawn in
    return {k, last, hb, ht, yt, yb, drop, pt, S, up: (s, d, off) => pt(s, 1 - d / (yt - yb(s)), off)};
  });
  const bp = [[.10, .140], [.040, .062], [-.06, .045], [-.30, .095]], bw = y => .985 + .05 * y, bt = .07, bf = y => { let i = 1; while (i < 3 && y < bp[i][0]) i++; const [a, b] = [bp[i - 1], bp[i]]; return lerp(a[1], b[1], clamp((y - a[0]) / (b[0] - a[0]))); };
  // the outermost surface over the place (x, y)
  const surf = (x, y) => { let z = -9; for (const L of lame) { const q = Math.asin(clamp(x / (R + .04), -1, 1)), v = (L.yt - y) / (L.yt - L.yb(q * R / L.hb)); if (v >= 0 && v <= 1) z = Math.max(z, zm(y) - R + Math.cos(q) * (R + lerp(-.012, proud, v))); } if (y > bp[3][0]) z = Math.max(z, zm(y) - R + Math.cos(Math.asin(x / (R + .06))) * (R + bf(y))); return z; };
  const bare = q => { q.f = q.f.filter(f => !f.P.every(p => Math.hypot(p[0], (p[1] - SO.crestY) / .97) < SO.crestR - .01)); return q; };                 // what the crest covers is left out

  // ---- the lames
  for (const L of lame) {
    const {k, last, hb, pt, up, S} = L, edgeOver = k ? a => lame[k - 1].yb(a / lame[k - 1].hb) : () => -.304, h = last ? .042 : .024, e = last ? .020 : .006, bead = last ? BEAD : LITE, lip = last ? LIP : c => (c.y < 1 ? LOW() : dark(.08));
    const front = c => {
      const y = fl((edgeOver(R * Math.asin(clamp(c.p[0] / (R + .05), -1, 1))) - c.p[1]) * 48);                    // y: texels below the edge of the plate above
      if (LACED.includes(c.i)) { const X = fl(c.x) - c.cu[c.i], in2 = X === 1 || X === 2 || X === 4 || X === 5; if (in2) return y < 1 ? clo(.34) : y < 3 ? clo(.60) : cord(c.y); if (y >= 1) return pale(y < 3 ? .20 : .33); }     // two cords, a line of shade at each side
      return pale(y < 1 ? .06 : y < 2 ? .16 : y < 4 ? .27 : .45);
    };
    const rows = [0, 1].map(v => S(v, .008).map(s => (v ? up(s, last ? .040 : .016, 0) : pt(s, 0)))); m.add(bare(sheet(rows, front, {nx: rg(NC).map(i => (LACED.includes(i) ? 7 : Math.round(len(sub(rows[1][i + 1], rows[1][i])) * 48)))})));
    // the inner side: black; under the last lame a turned-in edge
    const S2 = rg(6).map(i => 2 * i / 5 - 1); m.add(sheet([rev(S2).map(s => pt(s, 0, -t)), rev(S2).map(s => (last ? up(s, .06, -t) : pt(s, 1, -t)))], c => dark(c.y < 1 ? .72 : c.y < 2 ? .44 : .30 + soft(c, 30 + k) * .08)));
    m.add(sheet([S2.map(s => pt(s, 0, -t - .012)), S2.map(s => pt(s, 0, .026))], DK(.12)));                                                     // and closed above: one can look down between the lames
    const T = S(1, 0), S3 = T.map(s => s * (Math.abs(s) > .99 ? .982 : 1)); if (last) m.add(facets([rev(S3).map(s => up(s, .12, -t - e)), rev(S3).map(s => up(s, -.004, -t - e))], c => dark(c.Y < 1 ? .72 : .34), () => 'b'));
    // its edge: a light line; the last one is bound with gold below and up both sides
    m.add(bare(sheet([T.map(s => up(s, h, e)), T.map(s => up(s, -.004, e))], bead, {align: 'h', minV: last ? 2 : 1})), bare(sheet([T.map(s => up(s, -.004, e)), T.map(s => up(s, -.004, -t - e))], lip, {align: 'h', minV: 3})));
    const v1 = 1 - h / (L.yt - L.yb(1)), qs = 1 - (last ? .040 : .022) / hb;
    for (const g of [-1, 1]) {
      const a = v => pt(g * qs, v, e), b = v => pt(g * 1.004, v, e), c = v => pt(g * 1.004, v, -t - (last ? .026 : .006)), d = v => pt(g * (1 - .045 / hb), v, -t - .026), two = (p, q, z) => (g > 0 ? [[p(.12), q(.12)], [p(z), q(z)]] : [[q(.12), p(.12)], [q(z), p(z)]]);
      m.add(sheet(two(a, b, v1), last ? c => gd((c.u < .5) === (g > 0) ? .56 : .42, {tu: c.u < .5 ? -1 : 1}) : LITE, {minU: last ? 2 : 1}), sheet(two(b, c, 1), c => ((g > 0 ? c.x < 1 : c.x > c.W - 1) ? (last ? gd(.30) : LOW()) : dark(.12)), {minU: 3})); if (last) m.add(sheet(two(c, d, .985), DK(.3)));
    }
  }
  // ---- the top board: black, it bends outward under a rolled gold rim; three large pins
  {
    const S = rg(11).map(i => i / 5 - 1), S2 = S.filter((_, i) => i % 2 === 0), P = bp.map(([y, f]) => S.map(s => at(s * bw(y), y, f))), e = .020, L = bp[3], row = (y, o, k = 1) => S.map(s => at(s * bw(y) * k, y, o));
    m.add(sheet(P, c => { const y = c.H - c.y; return dark(y < 4 && y >= 3 ? .06 : lerp(.62, .40, smooth(0, .8, c.v)), {w: 3}); }), sheet(back([S2.map(s => at(s * bw(.085), .085, bf(.085) - bt)), S2.map(s => at(s * bw(-.06), -.06, .045 - bt)), S2.map(s => at(s * bw(L[0]), L[0], L[1] - bt))]), DK(.28)));
    m.add(sheet([row(L[0] + .042, L[1] - .009 + e), row(L[0] - .004, L[1] + e)], BEAD, {align: 'h', minV: 2}), sheet([row(L[0] - .004, L[1] + e), row(L[0] - .004, L[1] - bt)], LIP, {align: 'h', minV: 3}));
    m.add(sheet([row(.152, .106, 1.007), row(.146, .158, 1.007), row(.096, .152, 1.007), row(.092, .124, 1.007)], c => (c.j > 1 ? dark(.10) : gd(c.j ? .36 : .62)), {align: 'h'}), sheet(back([row(.152, .106, 1.007), row(.080, .034, 1.007)]), c => (c.y < 1 ? gd(.30) : dark(.3)), {align: 'h'}));
    for (const g of [-1, 1]) {
      const O = bp.map(([y, f]) => at(g * bw(y), y, f)), I = bp.map(([y, f]) => at(g * bw(y), y, f - bt)); m.add(sheet(g > 0 ? O.map((p, i) => [p, I[i]]) : O.map((p, i) => [I[i], p]), c => ((g > 0 ? c.x < 1 : c.x > c.W - 1) ? gd(.36) : dark(.14)), {minU: 3}));
      const a = g * bw(.116), q = a / R; m.add(box([-.011, -.046, -.070], [.011, .044, .062], c => gd(.42), {drop: [g > 0 ? 'right' : 'left'], ppb: 48}).map(chain(turn('x', -12), turn('y', q / D), move(at(a + g * .008, .116, .098)))));
    }
    for (const s of [-.66, 0, .66]) { const y = -.120, q = s * bw(y) / R; m.add(pin(at(s * bw(y), y, bf(y)), [Math.sin(q), .12, Math.cos(q)], .066, .046)); }
  }
  // ---- the crest: one gold ring, a black field, on it the three commas as forged relief
  {
    const RR = SO.crestR, N = 20, zt = .078, zf = .026, rf = .392;
    const lay = rg(61).map(i => -22 + i / 2).map(tilt => { const f = turn('x', tilt), h = rg(13).flatMap(r => rg(36).map(i => { const p = f([Math.cos(i * 10 * D) * r / 12 * rf, Math.sin(i * 10 * D) * r / 12 * rf, zf]); return surf(p[0], p[1] + SO.crestY) - p[2]; })), z = Math.max(...h); return {tilt, z: z + .007, gap: z - mean(h)}; }).sort((a, b) => a.gap - b.gap)[0], tilt = lay.tilt;
    const C = [0, SO.crestY, lay.z], fn = chain(turn('x', tilt), move(C)), pt = (r, i, z) => [Math.cos(i / N * 2 * Math.PI) * r, Math.sin(i / N * 2 * Math.PI) * r, z];
    const foot = i => { const p = pt(RR, i, 0); let z = 0; for (let k = 0; k < 8; k++) { const w = fn([p[0], p[1], z]); z += (surf(w[0], w[1]) - w[2]) / Math.cos(tilt * D); } return [p[0], p[1], Math.min(z, .04) - .035]; };
    const prof = [[RR, zt - .030], [RR - .024, zt], [rf + .026, zt], [rf - .006, zf - .008]], tone = [.66, .50, .26];
    for (let i = 0; i < N; i++) {
      const o = {along: 'b', fine: 3, ppb: 48}; prof.slice(1).forEach(([r, z], j) => { const [a, b] = prof[j]; Q(m, [pt(a, i + 1, b), pt(r, i + 1, z), pt(r, i, z), pt(a, i, b)].map(fn), () => gd(tone[j]), {...o, ch: j === 1 ? 2 : 1}); });
      Q(m, [pt(RR, i, prof[0][1]), foot(i), foot(i + 1), pt(RR, i + 1, prof[0][1])].map(fn), c => (c.Y < 1 ? gd(.30) : dark(.14)), {along: 't', ppb: 48});
    }
    m.add(fan(mesh(48), rg(N).map(i => pt(rf + .012, i, zf)), [0, 0, 1], () => dark(.20), 48).map(fn));
    m.add(fan(mesh(48), rg(N).reverse().map(i => pt(rf, i, zf - .004)), [0, 0, -1], DK(.1), 48).map(fn));                        // its back, for who looks from behind between the lames
    for (let k = 0; k < 3; k++) { const tail = i => i === 4 || i === 5; m.add(slab(comma(.350, k * 120 + 40), zf - .004, zf + .040, {bevel: c => gd(.34 + .0 * c.i), lip: () => gd(.72), face: () => gd(.58)}, {bev: i => (tail(i) ? .003 : .016), lw: i => (tail(i) ? .002 : .015), ppb: 72, fn})); }
  }
  // ---- the crescent blade on the top board, in a gold shoe
  {
    const L = 1.14, b0 = 6 * D, b1 = 90 * D, rr = L / (b1 - b0), o = [0, .12, .085], pts = rg(9).map(i => { const b = lerp(b0, b1, i / 8); return add(o, [0, rr * (Math.sin(b) - Math.sin(b0)), rr * (Math.cos(b0) - Math.cos(b))]); }), sw = about(o, turn('y', SO.swing));
    m.add(blade(pts, v => .100 * Math.pow(Math.sin(Math.PI * clamp(.24 + v * .76)), .85) + .002, v => .044 * Math.pow(1 - v, .6) + .002, .80).map(sw));
    m.add(box([-.075, .10, -.02], [.075, .215, .20], () => gd(.46), {chamfer: .024, drop: ['down']}).map(sw));
  }
  // ---- at the rear edge: a gold ring, a cord with a knot and two tassels. it hangs the way the world hangs when she is at rest
  {
    const TW = c => clo([.86, .66, .46][(((fl(c.x) + fl(c.y)) % 3) + 3) % 3]), TS = c => clo(c.y < 2 ? .75 : fl(c.x) % 3 ? .60 : .42);
    const L = lame[1], o = L.pt(-1.03, .62, -.02), f = frame(o, [-.604, .588, .538], [.621, -.076, .780]), put = q => m.add(q.map(p => f([p[0] * .92, p[1] * .78, p[2]]))), c3 = (P, r) => tube(P, r, 3, TW, {ends: false, ppb: 48});
    put(slab(ngon(8, .070, 22.5), -.014, .014, {side: () => gd(.40), bevel: () => gd(.62), face: () => gd(.24), under: () => gd(.30)}, {bev: .012}).map(p => [p[0], p[1] - .035, p[2]]));
    put(c3([[0, -.075, 0], [.008, -.20, .004], [0, -.33, 0]], .024));
    for (const g of [-1, 1]) put(c3([[0, -.36, .012 * g], [g * .10, -.27, .012 * g], [g * .185, -.30, 0], [g * .17, -.385, -.01 * g], [g * .02, -.385, -.012 * g]], .023));
    put(box([-.055, -.435, -.05], [.055, -.325, .05], TW, {drop: ['up'], ppb: 48}));
    for (const g of [-1, 1]) {
      const e = [g * .075, -.62 - (g > 0 ? .05 : 0), g * .012]; put(c3([[g * .02, -.42, 0], [g * .06, -.52, 0], e], .021));
      put(mesh().add(turned([[.030, .02], [.050, -.015], [.046, -.055]], 6, () => gd(.5)), turned([[.046, -.055], [.062, -.12], [.072, -.30]], 6, TS), disc(.072, -.30, 6, () => clo(.25), -1)).map(move(e)));
    }
  }
  return m;
}
// a curved blade of pale lacquer with four flanks, its point shod with gold from `tip` on: half its breadth and half its thickness along the curve
function blade(pts, wide, thin, tip, up = [1, 0, 0]) {
  const m = tube(pts, v => [wide(v), thin(v)], 4, c => { const i = fl(c.u * 4) & 3; return c.v > tip ? gd(i === 0 || i === 1 ? .62 : .42) : c.v > tip - .025 ? pale(.10) : pale([.56, .62, .68, .68][i] - .10 * smooth(.25, 0, c.v)); }, {up, ppb: 48});
  for (const f of m.f) { const [a, b, c, d] = f.P, k = (p, q) => 4 * Math.max(1, Math.round(Math.max(p, q) * 48)); f.cells = [k(len(sub(a, d)), len(sub(b, c))), k(len(sub(a, b)), len(sub(d, c)))]; f.out = 2; }      // fine cells: its slanting edges and its point stay straight
  return m;
}

// ================================================================================================================================================ g_upper
const arcPt = (r, a0, a1, n) => rg(n + 1).map(i => { const a = lerp(a0, a1, i / n) * D; return [Math.cos(a) * r, Math.sin(a) * r]; });
function upper() {
  const m = mesh(48), a0 = UP.open + (360 - UP.arc) / 2, a1 = a0 + UP.arc, n = 9, S = rg(n + 1).map(i => lerp(a0, a1, i / n)), t = UP.t;
  // the shoulder: an iron ball in a gold ring
  m.add(disc(.13, .229, 12, () => irn(.5)), turned([[.13, .235], [.235, .13], [.27, .0], [.25, -.10], [.20, -.17]], 12, IR), turned([[.215, -.125], [.283, -.142], [.294, -.180], [.262, -.215]], 12, c => gd([.66, .50, .30][c.j])));
  // the core: black lacquer, two quiet rings
  m.add(turned([[.215, -.17], [.286, -.64], [.262, UP.end]], 9, c => { const y = fl(c.y), k = [21, 22, 47, 48].indexOf(y); return dark(k < 0 ? .30 : k % 2 ? .10 : .62); }, {from: UP.open, to: UP.open + 360}));
  // three shells, each over the next. gold only round the three together: up their free edges and round the lowest one
  const SH = [[-.185, -.66, .335, .432], [-.56, -1.0, .322, .412], [-.90, -1.285, .300, .376]];
  SH.forEach(([y0, y1, r0, r1], k) => {
    const last = k === 2, e = last ? .020 : .006, h = last ? .042 : .024, row = (r, y) => S.map(a => polar(r, a, y)), hid = k ? y0 - SH[k - 1][1] : -.1;
    m.add(facets([row(r0, y0), row(r1, y1)], c => { const y = c.y - (hid + .01) * 48; return pale(y < 1 ? .06 : y < 2 ? .16 : y < 4 ? .27 : .45); }));
    m.add(sheet(back([row(r0 - t, y0), row(r1 - t, y1)]), DK(.22))); m.add(sheet([row(r0 - t, y0), row(r0, y0)], DK(.12)));
    m.add(sheet([row(r1 - .006 + e, y1 + h), row(r1 + e, y1 - .004)], last ? BEAD : LITE, {align: 'h', minV: last ? 2 : 1}), sheet([row(r1 + e, y1 - .004), row(r1 - t - .005, y1 - .004)], last ? LIP : c => (c.y < 1 ? LOW() : dark(.08)), {align: 'h', minV: 3}));
    for (const g of [0, 1]) { const a = g ? a1 : a0, d = g ? -5 : 5, P = [[r0, y0], [r1, y1]].map(([r, y]) => [polar(r + .016, a + d, y), polar(r + .016, a + (g ? .3 : -.3), y), polar(r - t - .005, a + (g ? .3 : -.3), y)]); m.add(sheet(g ? P : back(P), c => { const wall = c.i === (g ? 1 : 0), x = fl(c.x) - c.cu[c.i]; return wall ? ((g ? x === 0 : x === c.cu[1] - 1) ? gd(.28) : dark(.1)) : gd(.50, {tu: x ? 1 : -1}); }, {minU: 2})); }
    // a cord ties the shell together under the arm
    const y = lerp(y0, y1, .66), r = lerp(r0, r1, .66) + .016, b = a1 - 360; m.add(tube([polar(r, a0 + 7, y), polar(r - .004, a0 - 4, y - .004), polar(r - .034, UP.open + 26, y - .016), polar(r - .034, UP.open - 26, y - .016), polar(r - .004, b + 4, y - .004), polar(r, b - 7, y)], .018, 3, c => cord(c.y), {ends: false, up: [0, 1, 0], ppb: 48}));
  });
  m.add(fan(mesh(48), [...rg(9).map(i => polar(.340, lerp(a0, a1, i / 8), UP.end + .012)), ...[24, 0, -24].map(a => polar(.258, UP.open + 360 + a, UP.end + .012))].reverse(), [0, -1, 0], DK(.06), 48));
  // the fork of the elbow: two flat cheeks of black iron round one pin
  {
    const {R, z0, z1, w} = EL, a = Math.acos(w / R) / D, O = [[w, .455], [-w, .455], ...arcPt(R, 180 - a, 360 + a, 13)], down = p => [p[0], p[1] - 1.76, p[2]];
    const flat = () => irn(.38);
    m.add(slab(O, z0, z1, {side: () => irn(.30), bevel: c => irn(c.i > 1 && c.i < 15 ? .80 : .62), lip: () => irn(.56), face: flat, under: DK(.05), ulip: () => irn(.34)}, {bev: .026, lw: .030, uw: .08, ppb: 48, skip: [0]}).map(down));
    m.add(slab(O, z0, z1, {side: () => irn(.30), bevel: () => irn(.74), lip: () => irn(.52), face: () => irn(.38), under: DK(.05), ulip: () => irn(.34)}, {bev: .026, lw: .030, uw: .08, ppb: 48, skip: [0]}).map(p => down([-p[0], p[1], -p[2]])));
    m.add(slab(ngon(12, .172, 15), z1 - .01, z1 + .014, {side: () => irn(.12), bevel: () => irn(.80), lip: () => irn(.26), face: () => irn(.2)}, {bev: .012, lw: .03}).map(down));
    m.add(pin([0, -1.76, z1 + .012], [0, 0, 1], .118, .062, {k: 10}), pin([0, -1.76, -z1], [0, 0, -1], .118, .062, {k: 8}));
  }
  return m;
}

// ================================================================================================================================================ g_fore
const table = T => y => { let i = 1; const d = Math.sign(T[1][0] - T[0][0]); while (i < T.length - 1 && (y - T[i][0]) * d > 0) i++; const [a, b] = [T[i - 1], T[i]]; return lerp(a[1], b[1], clamp((y - a[0]) / (b[0] - a[0]))); };
const ARM = [[-.420, .318], [-.60, .372], [-.80, .380], [-1.00, .345], [-1.20, .290]], ra = table(ARM);                        // the shells: height, radius
function fore() {
  const m = mesh(48), ys = ARM.map(a => a[0]), last = ys.length - 1, {mid, half, wrap} = FO, a0 = mid - half, a1 = mid + half, b0 = a0 - wrap, b1 = a1 + wrap;
  const out = .026, shell = (from, to, k, d, paint, al) => facets(ys.map(y => rg(k + 1).map(i => polar(ra(y) + d, lerp(from, to, i / k), y))), paint, al);
  // the elbow, what lies between the cheeks: an iron drum with two turns of cord, the black tongue
  { const put = frame([0, 0, 0], [0, 0, 1], [0, 1, 0]), z = EL.z0 - .012; m.add(turned([[EL.drum, z], [EL.drum, -z]], 16, c => { const y = fl(c.y), k = Math.min(y, c.H - 1 - y); return k === 3 || k === 5 ? cord(c.x) : irn(k === 0 ? .62 : k === 4 ? .05 : .26); }, {ny: [14]}).map(put)); m.add(box([-.225, -.50, -z + .006], [.225, 0, z - .006], DK(.12), {drop: ['up', 'down']})); }
  // the sleeve, where the shells leave it free, and the black ends
  m.add(turned(ys.map(y => [ra(y) - .040, y]), 5, c => dark(.24 + soft(c, 7, 7) * .10, {m: M.cloth, w: 3}), {from: b1 - 6, to: b0 + 366}), fan(mesh(192), rg(24).map(i => polar(ra(ys[0]) - (i * 15 > b1 - b0 ? .046 : .02), b0 + i * 15, ys[0] - .012)), [0, 1, 0], () => dark(.05, {m: M.cloth}), 192));
  // the two side shells; where they go under the middle one a cord runs along the seam
  const side = (c, d, e) => (d < 5 ? (d === 2 || d === 3 ? cord(c.y) : dark(.05)) : d < 6 || e < 1 ? pale(.66) : pale(.41));                                     // d: texels from the middle shell, e: from the free edge
  m.add(shell(b0, a0 + 3, 3, 0, c => side(c, c.i === 2 ? c.Wt - 1 - c.X : 99, c.i ? 9 : c.X), i => 'lrr'[i]), shell(a1 - 3, b1, 3, 0, c => side(c, c.i ? 99 : c.X, c.i === 2 ? c.Wt - 1 - c.X : 9), i => 'llr'[i]));
  for (const [a, g] of [[b0, 0], [b1, 1]]) m.add(sheet(ys.map(y => (g ? [polar(ra(y), a, y), polar(ra(y) - .045, a, y)] : [polar(ra(y) - .045, a, y), polar(ra(y), a, y)])), DK(.10)));
  // the middle shell, one great quiet plate; its long edges
  m.add(shell(a0, a1, 5, out, c => ((c.i === 0 && c.X < 1) || (c.i === 4 && c.X > c.Wt - 2) ? pale(EDGE) : pale(.45)), i => 'llrrr'[i]));
  for (const [a, g] of [[a0, 0], [a1, 1]]) m.add(sheet(ys.map(y => (g ? [polar(ra(y) + out, a, y), polar(ra(y) - .02, a, y)] : [polar(ra(y) - .02, a, y), polar(ra(y) + out, a, y)])), DK(.12)));
  // gold round the group: the upper end; a light edge where the shells lie over the cuff
  { const at = (a, d, y) => polar(ra(ys[0]) + d + (a >= a0 - .1 && a <= a1 + .1 ? out : 0), a, y), AA = [b0, b0 + 24, b0 + 48, a0 - .2, a0, ...rg(4).map(i => a0 + (i + 1) * 24), a1, a1 + .2, a1 + 24, a1 + 48, b1], r = (d, y) => AA.map(a => at(a, d, y));
    m.add(sheet([r(-.034, ys[0] + .008), r(.004, ys[0] + .012), r(.022, ys[0] - .014), r(.022, ys[0] - .042)], c => gd([.34, .68, .48][c.j]), {align: 'h'})); 
    const q = (d, y) => AA.map(a => polar(ra(ys[last]) + d + (a >= a0 - .1 && a <= a1 + .1 ? out : 0), a, y)), e = ys[last]; m.add(sheet([q(.006, e + .024), q(.006, e - .003)], LITE, {align: 'h'}), sheet([q(.006, e - .003), q(-.05, e - .003)], DK(.06), {align: 'h'})); }
  // on it a long splint with two gold pins
  {
    const w = .056, b = .013, Y = [-.50, -.60, -.80, -1.0, -1.10], A = polar(1, mid, 0), X = [Math.cos(mid * D), 0, -Math.sin(mid * D)], f = y => ra(y) * Math.cos(12 * D) + out + .003, P = (x, y, d) => add(add(mul(A, f(y) + d), mul(X, x)), [0, y, 0]), h = .026;
    m.add(sheet(Y.map((y, j) => { const e = j === 0 ? -b : j === 4 ? b : 0; return [P(-w, y, 0), P(b - w, y + e, h), P(w - b, y + e, h), P(w, y, 0)]; }), c => pale(c.i === 1 ? .60 : c.i ? .36 : .74), {ppb: 64}));
    for (const [y, e, g] of [[Y[0], -b, 1], [Y[4], b, 0]]) m.add(sheet(g ? [[P(w, y, 0), P(-w, y, 0)].reverse(), [P(-w + b, y + e, h), P(w - b, y + e, h)]] : [[P(-w + b, y + e, h), P(w - b, y + e, h)], [P(-w, y, 0), P(w, y, 0)]], () => pale(g ? .72 : .30), {align: 'h', ppb: 64}));
    for (const y of [Y[0] - .055, Y[4] + .055]) m.add(pin(P(0, y, h), A, .026, .018, {k: 6}));
  }
  // the horn behind the elbow: a blade of the same make as the one on the pauldron, held by a gold shoe that sits on the side shell
  {
    const a = FO.horn, r = y => ra(y), P = [[-.74, .375], [-.56, .395], [-.36, .425], [-.12, .470], [.12, .530], [.34, .605], [.53, .690], [.68, .785]].map(([y, x]) => polar(x, a, y));
    m.add(blade(P, v => .105 * Math.pow(Math.sin(Math.PI * clamp(.20 + v * .80)), .9) + .002, v => .050 * Math.pow(1 - v, .55) + .002, .80, [Math.cos(a * D), 0, -Math.sin(a * D)]));
    const f = frame(polar(r(-.60) + .012, a, -.60), unit(sub(P[2], P[1])), polar(1, a, 0)); m.add(box([-.105, -.075, -.03], [.105, .075, .104], c => gd(.44 + .10 * (c.v < .3)), {chamfer: .024, drop: ['back'], ppb: 48}).map(f), pin(f([0, 0, .104]), polar(1, a, 0), .036, .024, {k: 6}));
  }
  // the cuff: a cone, its mouth cut slantwise because the shaft passes there; the gold of its mouth closes the group
  {
    const n = 14, S = rg(n + 1).map(i => i * 360 / n), T = [.272, -1.150], B = [.365, -1.52], cut = a => { const k = .30 * Math.cos((a - FO.shaft) * D); return (-1.405 + k * T[0] - T[1]) / (B[1] - T[1] - k * (B[0] - T[0])); };      // where the plane of the mouth meets this line of the cone
    const row = (v, o = 0) => S.map(a => { const t = cut(a) + v; return polar(lerp(T[0], B[0], t) + o, a, lerp(T[1], B[1], t)); }), top = o => S.map(a => polar(T[0] + o, a, T[1]));
    m.add(facets([top(0), row(-.05)], c => { const y = c.Y - 3; return pale(y < 1 ? .08 : y < 2 ? .18 : y < 3 ? .30 : .47); }), sheet(back([top(-.034), row(-.01, -.034)]), DK(.20)), disc(.262, -1.212, n, DK(.03), -1));
    m.add(sheet([row(-.12, .014), row(.012, .016)], BEAD, {minV: 2, align: 'h'}), sheet([row(.012, .016), row(.012, -.04)], LIP, {align: 'h', minV: 2}));
  }
  return m;
}

// ================================================================================================================================================ g_hand
// a line of points in the plane XZ, moved inward (toward the middle) by d, corners stay corners
function inward(L, d) {
  const N = L.slice(1).map((q, i) => { const e = [q[0] - L[i][0], q[1] - L[i][1]], l = Math.hypot(...e); return [-e[1] / l, e[0] / l]; }).map((v, i) => (v[0] * L[i][0] + v[1] * L[i][1] > 0 ? [-v[0], -v[1]] : v));
  return L.map((q, i) => { const a = N[Math.max(0, i - 1)], b = N[Math.min(N.length - 1, i)], k = d / (1 + a[0] * b[0] + a[1] * b[1]); return [q[0] + (a[0] + b[0]) * k, q[1] + (a[1] + b[1]) * k]; });
}
// a plate bent along the line L (x, z), from y - h to y + h, its two long edges cut off by c, its sides `deep`. All its faces are true quads along the finger. paint(c): c.j = 0 .. 4 (side, cut edge, back, cut edge, side), c.i = the facet, c.e = texels to the end, c.b = texels from the beginning
function bent(m, L, y, h, c, deep, paint, end, deepEnd) {
  const n = L.length - 1, at = (d, yy) => inward(L, d).map(([x, z]) => [x, yy, z]), R = [at(deep, y + h), at(c, y + h), at(0, y + h - c), at(0, y - h + c), at(c, y - h), at(deep, y - h)];
  for (let j = 0; j < 5; j++) for (let i = 0; i < n; i++) Q(m, [R[j][i], R[j + 1][i], R[j + 1][i + 1], R[j][i + 1]], c => paint({...c, i, j, b: i ? 99 : c.X, e: i === n - 1 ? c.Wt - 1 - c.X : 99, u: (i + (c.X + .5) / c.Wt) / n}), {along: j < 2 ? 'b' : 't', fine: 3});
  const [a, b] = [L[n - 1], L[n]], dir = unit([b[0] - a[0], 0, b[1] - a[1]]); if (end) { Q(m, [R[2][n], R[1][n], R[4][n], R[3][n]], end, {along: 't', ppb: 144}); if (deepEnd) Q(m, [R[1][n], R[0][n], R[5][n], R[4][n]], end, {along: 't', ppb: 144}); }
  return dir;
}
// the fist lies with its back up (-X) in the world: seen from the front one looks at the fingers (+Z) and a little on the back of the hand
function hand() {
  const m = mesh(48), W = HA.w, V = [0, -W[2], W[1]], on = (d, l) => [W[2] * d + V[2] * l, W[1] * d + V[1] * l];                       // on: the place [z, y]; d = the way toward the elbow, l = across it
  // the black body: round the shaft, and the heel that leads to the wrist
  for (const s of [1, -1]) m.add(slab(ngon(12, .232, 15), 0, .368, {side: DK(.16), lip: DK(.30), face: DK(.08)}, {lw: .03, ppb: 48, fppb: 48, out: .9, fn: p => [p[0], s * p[2], -s * p[1]]}));
  { const E = [[.12, -.352], [.12, .352], [-.12, .330], [-.26, .215], on(.36, .150), on(.36, -.150), [-.16, -.385]]; for (const s of [1, -1]) m.add(slab(s > 0 ? E : rev(E).map(([z, y]) => [-z, y]), s > 0 ? .12 : -.12, s > 0 ? .292 : .235, {side: DK(.20), bevel: DK(.36), face: DK(.24)}, {bev: .05, ppb: 48, fn: s > 0 ? ([z, y, h]) => [-h - .22 * (z - .12), y, z] : p => [p[2], p[1], -p[0]]})); }
  // the wrist: an iron ball in a gold ring
  { const f = frame([0, 0, 0], W, [-1, 0, 0]), b = HA.ball; m.add(turned([[.10, b + .19], [.18, b + .12], [.212, b], [.19, b - .11]], 12, IR).map(f), turned([[.200, b - .045], [.232, b - .062], [.240, b - .098], [.205, b - .130]], 12, c => gd([.62, .50, .30][c.j])).map(f)); }
  // four fingers of two plates, each once round the shaft: the first plate lies over the second one, the tip is black
  const FA = [[[-.300, .150], [-.172, .316], [.030, .356]], [[.005, .322], [.198, .290], [.304, .115]], [[.274, .150], [.262, -.070]]];
  for (let k = 0; k < 4; k++) {
    const y = (1.5 - k) * HA.pitch, g = [1, 1.035, 1.01, .945][k];
    FA.forEach((L, i) => bent(m, L.map(([x, z]) => [x * g, z * g]), y, HA.half - [0, .006, .012][i], .026, .135, c => {
      if (i === 2) return dark(c.j === 2 ? .34 : .18); if (c.j % 4 === 0) return pale(.13); return pale(c.e < 1 ? EDGE : i && c.b < 1 ? .08 : i && c.b < 2 ? .22 : [0, .56, .45, .50][c.j] - .03 * i);
    }, i < 2 ? () => pale(.12) : DK(.2), i === 2));
  }
  // the knuckles: one bar of black lacquer across the hand with a step over every finger
  {
    // the heights y of its steps, the way out of its section on the step (1) and beside it (0)
    const bar = [[-.296, .050], [-.350, .078], [-.350, .152], [-.284, .206], [-.215, .200]], up = [[-.322, .038], [-.384, .070], [-.384, .163], [-.310, .224], [-.215, .200]], end = HA.pitch * 1.5 + HA.half + .010, Y = [[end, 0]];
    for (let k = 0; k < 4; k++) { const y = (1.5 - k) * HA.pitch, h = .066; Y.push([y + h, 0], [y + h, 1], [y - h, 1], [y - h, 0]); } Y.push([-end, 0]);
    const at = ([y, q]) => bar.map((p, i) => [lerp(p[0], up[i][0], q), y, lerp(p[1], up[i][1], q)]);
    m.add(facets(Y.map(at), c => { const w = c.j ? (c.j - 1) % 4 : 3; return dark(c.i === 3 ? .10 : w === 1 ? [.74, .50, .36][c.i] : w === 3 ? .12 : w === 0 ? .62 : .24); }, (i, n, j) => (j % 2 ? 't' : 'l'))); m.add(fan(mesh(192), at(Y[0]), [0, 1, 0], DK(.24), 192), fan(mesh(192), rev(at(Y.at(-1))), [0, -1, 0], DK(.24), 192));
  }
  // the back of the hand: one broad flat plate with a thin gold rim, from the knuckles to the wrist, askew like the hand itself
  {
    const E = [[.040, -.392], [.040, .392], [-.10, .372], [-.27, .250], on(.435, .115), on(.435, -.115), [-.17, -.432]], tilt = .24;
    m.add(slab(E, -.12, 0, {side: c => (c.Y < 1 ? pale(.12) : dark(.10)), bevel: () => pale(.62), lip: () => gd(.54), face: () => pale(.45)}, {bev: .030, lw: .024, ppb: 48, fn: ([z, y, h]) => [-(.372 + tilt * (z - .04) + h), y, z]}));
  }
  // the thumb comes from the side of the blade, under the shaft, and closes over the first two fingers
  {
    const T = [[.12, .170, -.330], [.310, .262, -.180], [.402, .262, .030], [.356, .205, .262], [.200, .070, .404], [.112, -.022, .424]], O = [[.7, .6, -.4], [.90, .42, -.25], [1, .12, .16], [.80, .10, .62], [.42, .0, .90], [.20, -.2, .95]].map(unit), h = [.085, .102, .102, .098, .088, .062], c = .026, dp = .13;
    for (let i = 0; i < 4; i++) {
      const last = i === 3, ids = last ? [3, 4, 5] : [i, i + 1], S = ids.map((k, q) => { const Tn = unit(sub(T[Math.min(ids.at(-1), k + 1)], T[Math.max(ids[0], k - 1)])), o = unit(sub(O[k], mul(Tn, dot(O[k], Tn)))), X = cross(Tn, o), w = h[k] - .004 * i, lift = -.006 * i; return [[1, -dp], [1, -c], [1 - c / w, 0], [-1 + c / w, 0], [-1, -c], [-1, -dp]].map(([x, d]) => add(T[k], add(mul(X, x * w), mul(o, d + lift)))); });
      for (let q = 0; q < S.length - 1; q++) for (let j = 0; j < 5; j++) Q(m, [S[q][j], S[q + 1][j], S[q + 1][j + 1], S[q][j + 1]], c => { if (!i) return dark(.22); const e = q === S.length - 2 ? c.Ht - 1 - c.Y : 9, b = q ? 9 : c.Y; return j % 4 === 0 ? pale(.16) : pale(e < 1 ? EDGE : b < 1 ? .08 : b < 2 ? .24 : [0, .56, .54, .62][j]); }, {along: j < 2 ? 'r' : 'l', out: .9});
      for (let q = 0; q < S.length - 1; q++) Q(m, [S[q][5], S[q + 1][5], S[q + 1][0], S[q][0]], DK(.10), {along: 'l'}); const Z = S.at(-1); Q(m, [Z[2], Z[1], Z[4], Z[3]], () => pale(i ? .22 : .1), {along: 't', ppb: 144}); Q(m, [Z[1], Z[0], Z[5], Z[4]], () => pale(i ? .18 : .1), {along: 't', ppb: 144});
    }
  }
  return m;
}

export function models() {
  return {parts: {g_sode: sode(), g_upper: upper(), g_fore: fore(), g_hand: hand()}};
}
