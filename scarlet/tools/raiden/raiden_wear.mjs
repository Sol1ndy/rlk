// What 라이덴 herself wears besides her skin: the plait and the bow at her back with its two tails (both phases), the fan-shaped hairpin (phase 2), the horns and two short laced shoulder
// plates (phase 3). Only ornaments: her body and her clothes are the skin (raiden_skin.mjs). Every piece lies in the frame of the part it hangs on (+X her left, +Y up, +Z forward, blocks).
import {mesh, box, tube, M, add, sub, mul, dot, cross, unit, len, lerp, lerp3, clamp, turn, move, chain, flipX, D} from './raiden_kit.mjs';
import {PAL, mixc} from './mats.mjs';
import {hairTones} from './raiden_skin.mjs';

const PPB = 32, T = 1 / 48, TX = 48, fl = Math.floor, N = n => [...Array(n).keys()], md = (a, n) => ((fl(a) % n) + n) % n;               // 32 texels to a block, two to a pixel of the skin; the horns finer
const H = s => [1, 3, 5].map(i => parseInt(s.slice(i, i + 2), 16));
const ramp = (L, t) => { const x = clamp(t) * (L.length - 1), i = Math.min(L.length - 2, fl(x)); return mixc(L[i], L[i + 1], x - i); };
const GOLD = [H('#3a2a17'), PAL.gold_dk, PAL.gold, PAL.gold_hi, H('#f1dda8')], CORD = [H('#331320'), PAL.cord_dk, PAL.cord, PAL.cord_hi];
const BENI = ['#3d0f38', '#75195f', '#9a265f', '#b4416b', '#cf6a86'].map(H), MURA = ['#220e56', '#2d1669', '#4a2e8a', '#7342a4', '#a67dda'].map(H);              // the crimson of the sash and the violet of the hair on her skin
const gd = (t, o) => ({c: ramp(GOLD, t), m: M.gold, w: 1, ...o}), clo = (R, t, o) => ({c: ramp(R, t), m: M.cloth, w: 2, ...o}), lac = (R, t, o) => ({c: ramp(R, t), m: M.lacquer, w: 1, ...o});
const mirror = m => { const o = mesh(m.ppb); o.f = m.f.map(f => ({...f, P: [3, 2, 1, 0].map(k => flipX(f.P[k])), uv: [3, 2, 1, 0].map(k => f.uv[k]), ...(f.poly ? {poly: f.poly.map(([a, b]) => [1 - a, b])} : {})})); return o; };
const twin = m => mesh(PPB).add(m, mirror(m));
// a face that is not a rectangle is cut out of its cell texel by texel: cells four times as fine give it a straight edge, the picture on it keeps its own texels
const even = (m, k = 4) => { const o = mesh(m.ppb); o.f = m.f.map(f => {
  const [A, B, C, E] = f.P, W = Math.max(1, Math.round(f.W)), H = Math.max(1, Math.round(f.H)); if (len(sub(add(A, C), add(B, E))) + Math.abs(dot(sub(B, A), sub(E, A))) < 1e-6) return f;
  return {...f, cells: (f.cells || [W, H]).map(n => n * k), paint: c => { const x = clamp(fl(c.u * W), 0, W - 1) + .5, y = clamp(fl(c.v * H), 0, H - 1) + .5; return f.paint({...c, W, H, x, y, u: x / W, v: y / H}); }}; }); return o; };

// ---- a face whose texels run along the edge that is seen, and a body drawn along a curve (the horns) ---------------------------------------------------
function Q(m, [A, B, C1, E], paint, {along = null, two = false, out = .5, cw, ch, s0, s1, v0, v1, ppb = TX, fine = 1, fy = 1, ...info} = {}) {
  const n = unit(cross(sub(C1, A), sub(E, B))), flat = v => unit(sub(v, mul(n, dot(v, n)))); let Up, Rt;
  if (along === 't' || along === 'b') { Rt = flat(along === 't' ? sub(E, A) : sub(C1, B)); Up = cross(n, Rt); }
  else { Up = flat(along === 'l' ? sub(A, B) : along === 'r' ? sub(E, C1) : add(unit(sub(A, B)), unit(sub(E, C1)))); Rt = cross(Up, n); }
  const o = mul(add(add(A, B), add(C1, E)), .25), q = [A, B, C1, E].map(p => [dot(sub(p, o), Rt), dot(sub(p, o), Up)]), xs = q.map(a => a[0]), ys = q.map(a => a[1]);
  const x0 = Math.min(...xs), x1 = Math.max(...xs), y0 = Math.min(...ys), y1 = Math.max(...ys), w = x1 - x0, h = y1 - y0; if (!(w > 1e-4 && h > 1e-4)) return m;
  const Wt = (cw ?? Math.max(1, Math.round(w * ppb))) * fine, Ht = (ch ?? Math.max(1, Math.round(h * ppb))) * fy, at = (x, y) => add(o, add(mul(Rt, x), mul(Up, y)));
  const rect = [[A, E], [A, B], [B, C1], [C1, E]].every(([a, b]) => len(sub(a, b)) > 1e-4) && q.every(([a, b]) => (Math.abs(a - x0) < 2e-4 || Math.abs(a - x1) < 2e-4) && (Math.abs(b - y0) < 2e-4 || Math.abs(b - y1) < 2e-4));
  // across the piece the painter never gets a texel outside the cell (the relief asks for the neighbours), along it the pattern goes on
  const fp = c => { let X = Math.floor(c.x / fine), Y = Math.floor(c.y / fy); const k = {...info, Wt: Wt / fine, Ht: Ht / fy}; if (v0 !== undefined) { X = clamp(X, 0, Wt / fine - 1); k.s = lerp(v0, v1, (Y + .5) * fy / Ht); k.t = X + .5; } else { Y = clamp(Y, 0, Ht / fy - 1); k.s = s0 === undefined ? X + .5 : lerp(s0, s1, (X + .5) * fine / Wt); k.t = Y + .5; } k.X = X; k.Y = Y; return paint(k); };
  m.f.push({P: [at(x0, y1), at(x0, y0), at(x1, y0), at(x1, y1)], ...(rect ? {} : {poly: q.map(([x, y]) => [(x - x0) / w, (y1 - y) / h])}), paint: fp, uv: [[0, 0], [0, 1], [1, 1], [1, 0]], W: Wt, H: Ht, ppb, two, i: 0, j: 0, align: 'v', out, cells: [Wt, Ht]});
  return m;
}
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
function frames(at, ks, front = () => [0, 0, 1]) {
  return ks.map(k => { const t = unit(sub(at(Math.min(1, k + .004)), at(Math.max(0, k - .004)))), f = front(k), Y = unit(sub(f, mul(t, dot(f, t)))); return {k, o: at(k), t, Y, X: cross(Y, t), s: k * at.len * TX}; });
}
function sweep(m, Fr, sec, rows, info = {}) {
  const N = Fr.map((f, i) => sec(f, i).map(([x, y]) => add(f.o, add(mul(f.X, x * T), mul(f.Y, y * T)))));
  rows.forEach((row, q) => { if (!row) return; const r = typeof row === 'function' ? {p: row} : row; for (let i = 0; i < Fr.length - 1; i++) Q(m, [N[i][q], N[i + 1][q], N[i + 1][q + 1], N[i][q + 1]], r.p, {...info, along: r.along, i, j: q, v0: Fr[i].s, v1: Fr[i + 1].s, k0: Fr[i].k, k1: Fr[i + 1].k, cw: r.cw, ch: r.ch}); });
  return m;
}

// ---- the plait ---------------------------------------------------------------------------------------------------------------------------------------------
// It hangs from the nape to her waist: locks from the left and from the right by turns, each comes from the outside above and dives under the next one in the middle, as a plait of three
// strands shows them. Its tones are those of the hair on the skin.
export function plait(file, {long = .56, n = 10} = {}) {
  const HAIR = hairTones(file), m = mesh(PPB), hair = t => ({c: ramp(HAIR, t), m: M.hair, w: 1}), y0 = -.090, h = (long + y0) / n;
  for (const i of N(n)) {
    const k = i / (n - 1), s = i % 2 ? 1 : -1, w = lerp(.040, .031, k), l = lerp(.076, .062, k), d = lerp(.046, .036, k);
    const lock = c => hair([.86, 1, .80, .44, 0][fl(c.v * 5)] - ((s > 0 ? c.u : 1 - c.u) > .67 ? .34 : 0)), flank = c => hair(.62 - .42 * c.v);        // light where it bends over, dark where it dives
    m.add(box([-w, -l, -d], [w, l, d], {back: lock, front: () => hair(.2), side: flank, up: () => hair(.76), down: () => hair(0)}, {ppb: PPB}).map(chain(turn('x', -9), turn('z', -36 * s), move([s * lerp(.030, .026, k), y0 - h * (i + .5), 0]))));
  }
  const cuff = (y, w, d, hh, t) => box([-w, y - hh, -d], [w, y + hh, d], {side: c => gd(c.v < .34 ? t + .22 : c.v < .67 ? t : t - .20), up: () => gd(t + .1), down: () => gd(t - .3)}, {ppb: PPB});
  m.add(cuff(-.034, .090, .068, .032, .52), cuff(-long, .056, .050, .024, .50));
  // the loose end below the lower cuff: three pointed locks
  for (const [x, l, a, z] of [[-.022, .070, -8, .004], [.022, .078, 7, -.004], [0, .100, 0, 0]]) m.add(tube([[0, 0, 0], [0, -l * .55, 0], [0, -l, 0]], t => [lerp(.032, .004, t * t), lerp(.032, .004, t * t)], 4, c => hair(lerp(.40, .90, c.v) - (c.i % 2 ? .12 : 0)), {ppb: PPB, spin: 45}).map(chain(turn('z', a), move([x, -long - .020, z]))));
  return even(m);
}
// ---- the hairpin of phase 2: a small open fan of gold over her left ear, a crimson tassel hanging from its root -------------------------------------------------------
export function hairpin() {
  const m = mesh(PPB), n = 5, R = .168, r = .046, A = i => (-62 + 124 * i / n) * D, P = (q, a, z) => [Math.sin(a) * q, Math.cos(a) * q, z], fanned = mesh(PPB), J = [.94, 1, 1.05, 1, .94];
  for (const i of N(n)) {
    const a = A(i) + .03, b = A(i + 1) - .03, z = i % 2 ? .010 : .018, q = R * J[i], tone = c => { const y = fl(c.y), last = c.H - 1 - y; return gd(y < 1 ? .92 : last < 1 ? .26 : (i % 2 ? .50 : .62) - .20 * c.v - (c.u < .34 ? 0 : c.u > .67 ? .08 : -.04)); };
    const f = [P(q, a, z), P(r, a, z), P(r, b, z), P(q, b, z)], k = [P(q, b, -.004), P(r, b, -.004), P(r, a, -.004), P(q, a, -.004)];      // (seen from +Z, +X lies to the right)
    fanned.quad(f, tone, {cells: [3, 6], H: 6, W: 3}); fanned.quad(k, c => gd(.38 - .1 * c.v), {cells: [3, 6], H: 6, W: 3});
    fanned.quad([P(q, a, -.004), P(q, a, z), P(q, b, z), P(q, b, -.004)], () => gd(.86), {cells: [3, 1]}); fanned.quad([k[3], k[2], f[1], f[0]], () => gd(.30), {cells: [1, 6]}); fanned.quad([f[3], f[2], k[1], k[0]], () => gd(.30), {cells: [1, 6]});
  }
  // the root: a boss with a violet stone
  fanned.add(box([-.036, -.036, -.008], [.036, .036, .034], {front: c => { const x = Math.abs(c.u - .5), y = Math.abs(c.v - .5); return x < .26 && y < .26 ? {c: c.v < .5 ? H('#c3a2f4') : H('#7a4cc4'), m: M.lacquer, w: 0} : gd(.74 - .3 * c.v); }, up: () => gd(.8), side: () => gd(.42), down: () => gd(.2)}, {ppb: 56}));
  // the tassel: a cord, a gold cap, the threads
  const tas = mesh(PPB).add(box([-.007, -.120, .004], [.007, -.030, .018], {all: () => clo(CORD, .80)}, {ppb: PPB, drop: ['up', 'down']}), box([-.020, -.150, -.009], [.020, -.118, .031], {side: c => gd(c.v < .5 ? .74 : .40), up: () => gd(.8), down: () => gd(.2)}, {ppb: PPB}));
  tas.add(box([-.026, -.254, -.015], [.026, -.148, .037], {side: c => (c.H - c.y < 1 && md(c.x, 2) ? {a: false} : clo(CORD, (md(c.x, 2) ? .62 : 1) - (c.v > .7 ? .14 : 0))), down: () => clo(CORD, .2)}, {ppb: 96, drop: ['up']}).map(p => { const k = lerp(1, .66, (p[1] + .254) / .106); return [p[0] * k, p[1], .011 + (p[2] - .011) * k]; }));
  // its root lies on the hair before her ear; it opens up and outward, half turned to the front, so that one knows it for a fan from the front and from the side; the tassel hangs straight down
  m.add(fanned.map(chain(turn('z', -38), turn('y', 35), move([.310, .306, .150]))), tas.map(chain(turn('y', 35), move([.310, .306, .152]))));
  return even(m);
}
// ---- the bow at the back of her waist (frame of the pelvis): two broad loops, narrow at the knot, a little raised, a gold line along their edges ------------------------------------------
const FINE = 48;
export function bow() {
  const m = mesh(PPB), y = .110, L = .29, K = x => clamp((x - .03) / (L - .03));
  const silk = t => c => { const r = fl(c.y); return r < 1 || r > c.H - 2 ? gd(.56) : clo(BENI, t - .14 * c.v - (md(c.x, 5) === 1 ? .12 : 0)); };
  const loop = box([.030, -.080, -.046], [L, .080, .004], {back: silk(.74), front: silk(.50), up: () => clo(BENI, .84), down: () => gd(.42), left: c => clo(BENI, Math.min(c.x, c.W - c.x, c.y, c.H - c.y) < 1 ? .80 : .04), right: () => clo(BENI, .1)}, {ppb: FINE});        // (open at its outer end)
  m.add(twin(loop.map(p => [p[0], p[1] * lerp(.52, 1.42, K(p[0])), p[2] * lerp(.7, 1.2, K(p[0]))]).map(turn('z', 11))).map(move([0, y, -.150])));
  m.add(box([-.046, y - .052, -.222], [.046, y + .052, -.140], {back: c => clo(BENI, .96 - .36 * c.v - (md(c.x, 4) === 1 ? .14 : 0)), up: () => clo(BENI, 1), side: () => clo(BENI, .44), down: () => clo(BENI, .1)}, {ppb: FINE, drop: ['front']}));
  m.add(box([-.050, y - .012, -.227], [.050, y + .012, -.138], {all: () => gd(.58), up: () => gd(.8), down: () => gd(.24)}, {ppb: PPB, drop: ['front']}));
  return even(m);
}
// one tail of the bow; it hangs from the origin along -Y, its outer side looks to -Z. l long, w half its width at the foot, which is cut like a swallow's tail; the hem is gold, the edges a lighter crimson
export function tail(l, w, {hem = 2, lift = .10} = {}) {
  const m = mesh(FINE), n = 4, at = (t, x) => [x * lerp(w * .55, w, Math.pow(t, .7)), -l * t, -lift * t * t + .018 * Math.sin(t * 5.2)], C = 2 * Math.round(w * FINE), R = Math.round(l * FINE / n), Hh = n * R;
  const foot = c => Hh - 1 - fl(c.y) - Math.min(fl(c.x), C - 1 - fl(c.x)), out = c => { const x = fl(c.x), f = foot(c); return f < 0 ? {a: false} : f < hem ? gd(f ? .72 : .46) : f === hem ? clo(BENI, .10) : clo(BENI, (x === 0 || x === C - 1 ? .86 : .60) - .14 * c.v); }, inn = c => { const f = foot(c); return f < 0 ? {a: false} : f < hem ? gd(.36) : clo(BENI, .34 - .10 * c.v); };
  for (const j of N(n)) { const a = j / n, b = (j + 1) / n, uv = [[0, a], [0, b], [1, b], [1, a]]; m.quad([at(a, 1), at(b, 1), at(b, -1), at(a, -1)], out, {uv, W: C, H: Hh, cells: [C, R], j}); m.quad([at(a, -1), at(b, -1), at(b, 1), at(a, 1)].map(p => add(p, [0, 0, .010])), inn, {uv, W: C, H: Hh, cells: [C, R], j}); for (const s of [1, -1]) { const P = [at(a, s), at(b, s), add(at(b, s), [0, 0, .010]), add(at(a, s), [0, 0, .010])]; m.quad(s > 0 ? P.reverse() : P, () => clo(BENI, .60), {cells: [1, R]}); } }
  return even(m);
}
// ---- the horns of phase 3: gilt crescents with a ridge, their roots in gold shoes, on a small plate over the fringe -----------------------------------------------------------------
export function horns() {
  const m = mesh(PPB), V = [[.018, .400, .318], [.170, .470, .340], [.322, .652, .322], [.376, .838, .272], [.350, .990, .216]], HN = spline(V, [.93, .30, .10], [-.40, .90, -.30]), n = 11, ks = N(n + 1).map(i => i / n);
  const wide = k => k < .30 ? lerp(4.4, 5.8, Math.sin(k / .30 * Math.PI / 2)) : 5.8 * Math.pow(Math.cos((k - .30) / .70 * Math.PI / 2), .85), sec = (w, e = 0, lift = 0, thin = 1) => { const r = -w * .06, sp = Math.min(.55, w * .22) * thin, a = w / 2 + e, u = .30 * Math.min(1, w / 2) + w * .28 + e, d = .20 * Math.min(1, w / 2) + w * .16 + e; return [[-a, 0], [r - sp, u + lift], [r + sp, u + lift], [a, 0], [r, -d], [-a, 0]]; };
  const kAt = c => lerp(c.k0, c.k1, (c.Y + .5) / c.Ht), flank = t => c => gd((c.j === 0 || c.j === 3 ? c.X : c.Wt - 1 - c.X) === 0 ? .82 : t + .14 + .08 * kAt(c)), spine = () => gd(.72), h = mesh(64);
  sweep(h, frames(HN, ks), f => sec(Math.max(.10, wide(f.k)), 0, .16), [null, spine], {fine: 6, fy: 2, out: .1}); sweep(h, frames(HN, ks), f => sec(Math.max(.10, wide(f.k)), 0, 0, .3), [{p: flank(.40), along: 'l'}, null, {p: flank(.24), along: 'r'}, {p: flank(.16), along: 'l'}, {p: flank(.22), along: 'r'}], {ppb: 64, fine: 4, fy: 2, out: .3});
  const shoe = (a, b, e, t) => sweep(h, frames(HN, [a, b]), f => sec(wide(f.k), e), N(5).map(j => ({p: c => gd(t + (j === 1 ? .3 : j === 2 ? -.12 : 0) - (c.Y === c.Ht - 1 ? .16 : 0)), along: j === 0 || j === 3 ? 'l' : j === 1 ? null : 'r'})), {ppb: 64, out: .1, fine: 4});
  shoe(0, .112, .5, .50); shoe(.112, .136, 1.0, .72);
  // the two flat ends of the collar
  for (const [k, s] of [[.112, -1], [.136, 1]]) { const f = frames(HN, [k])[0], [a, b, c, d, e] = sec(wide(k), 1.0).map(([x, y]) => add(f.o, add(mul(f.X, x * T), mul(f.Y, y * T)))); for (const [L, t] of [[[a, b, c, d], .46], [[a, d, e, e], .22]]) Q(h, dot(cross(sub(L[2], L[0]), sub(L[3], L[1])), f.t) * s > 0 ? L : [...L].reverse(), () => gd(t), {ppb: 64, fine: 8, fy: 8}); }
  m.add(twin(h));
  // the boss both stand in, six-sided with a bright bevel; behind it a narrow plate that lies on the hair
  const P = (i, r, z) => [Math.cos(i * Math.PI / 3) * r, .408 + Math.sin(i * Math.PI / 3) * r, z], b = mesh(64), R = [[.062, .280], [.062, .376], [.050, .390]];
  for (const i of N(6)) for (const k of [0, 1]) Q(b, [P(i, ...R[k + 1]), P(i, ...R[k]), P(i + 1, ...R[k]), P(i + 1, ...R[k + 1])], () => gd(k ? .80 : i === 1 ? .62 : .34), {ppb: 64, ...(k ? {fine: 8, fy: 4} : {})});
  for (const i of [0, 3]) Q(b, [2, 3, 0, 1].map(k => P(i + k, .0505, .3897)), () => gd(.66), {ppb: 64, fine: 8, fy: 8});
  m.add(b, box([-.150, .376, .248], [.150, .438, .302], {front: c => { const y = fl(c.y), e = Math.min(c.x, c.W - c.x); return gd(y < 1 || e < 1 ? .78 : y > c.H - 1.5 ? .30 : .52); }, up: () => gd(.74), side: () => gd(.40), down: () => gd(.22)}, {ppb: 48, drop: ['back']}));
  return m;
}
// ---- a short shoulder plate of phase 3 round the outside of her left upper arm (frame of the arm; the outside is +X): a cap over the shoulder and two laced rows in the violet of her hair
export function sode() {
  const m = mesh(PPB), t = .020, lace = c => { const x = Math.abs(c.x - c.W / 2); return x > 2 && x < 3.1; };
  const row = (k, laced) => c => { const y = fl(c.y); return y > c.H - 2 ? (k ? gd(.62) : lac(MURA, .08)) : laced && lace(c) ? clo(CORD, y ? .84 : .62) : lac(MURA, y ? .62 : .84); };
  // a row: its broad side outside, its two ends turned round the arm to the front and to the back, so that nobody looks behind it; the lower one stands a little further out
  for (const k of [0, 1]) {
    const z = .166 + .005 * k, P = {all: row(k, false), up: () => lac(MURA, .7), down: () => (k ? gd(.4) : lac(MURA, 0)), right: () => lac(MURA, 0)}, g = box([0, -.125, -z], [t, 0, z], {...P, left: row(k, true)}, {ppb: PPB});
    for (const s of [1, -1]) g.add(box([-.052, -.125, s * z], [0, 0, s * (z - t)], P, {ppb: PPB, drop: ['left']}));
    m.add(g.map(chain(turn('z', 8), move([.120 + .0201 * k, .136 - .0931 * k, 0]))));
  }
  // the cap: a flat piece on the shoulder and one that bends down over its edge, with a gold line
  const cap = c => lac(MURA, .78 - .1 * c.v), P = {all: () => lac(MURA, .52), up: cap, down: () => lac(MURA, 0)};
  m.add(box([.012, .146, -.162], [.120, .166, .162], P, {ppb: PPB}), box([0, -.020, -.176], [.074, 0, .176], {...P, up: c => (c.W - c.x < 1 ? gd(.62) : cap(c)), left: () => gd(.5)}, {ppb: PPB}).map(chain(turn('z', -48), move([.112, .166, 0]))));
  return even(m);
}
export {mirror, twin};
