// Phase 1: her spear (part spear): a naginata she has used for years. Black lacquered wood bound with iron, and the steel of the great blade of the later phases, shortened.
//
// Frame: origin = the middle of the shaft, +Y = the way to the tip, +Z = the way the sharp edge looks, +X = one flat side. A place on the shaft is its y: s in the clips.
// The whole weapon runs from TIP (1.6) to BUTT (-1.6). The model reaches further than 1.5 blocks from its origin, so its scale is 2.
import {mesh, fan, smooth, M, D} from './raiden_kit.mjs';
import {PAL, mixc, dim, vnoise} from './mats.mjs';
import {steel, turned, facet, oct, au, ur, PPB} from './raiden_blade.mjs';

export const TIP = 1.6, BUTT = -1.6, BASE = .56;                                           // the point, the end of the butt cap, the root of the blade (where it leaves its collar)
// the shaft: half its width (it has eight sides), texels a side; the wound part between the two places of the hands in the guard; the iron at both ends
const SH = {x: .040, z: .044, c: 2}, WRAP = [-.96, -.06], CAP = -1.36, SOCK = .24;
// the steel, forged like the one of the great blade but long and slender: no belly, one even bend, a short point (measures in the blade's own size, K brings it to 1.05 b). TILT brings its point back over the shaft
const K = {y: .47, z: .47, x: .60}, TILT = 4;
const SHAPE = {L: 2.27, n: [13, 8], lean: [[0, 5], [.25, 3], [.50, -4], [.75, -13], [1, -23]], width: [[0, .300], [.12, .284], [.35, .268], [.60, .270], [.76, .278], [.85, .254], [.92, .180], [.965, .092], [1, 0]]};

const iron = (c, t, {w = 1, h = 0, s = 3} = {}) => { const X = c.X ?? c.x, Y = c.Y ?? c.y, n = 1 + (vnoise(X / 2.3, Y / 3.1 + (c.p ? c.p[1] * 7 : 0), s) - .5) * .30; return {c: dim(t > .5 ? mixc(PAL.iron_hi, PAL.steel_dk, t * 2 - 1) : mixc(PAL.iron, PAL.iron_hi, t * 2), n), m: M.iron, w, h}; };
// the lacquer: rubbed through to the wood on the corners, most of all where the hands slide (just above and below the wound part)
const WOOD = [74, 57, 50], lacquer = c => {
  const y = c.p[1], hand = Math.max(smooth(.24, .02, Math.abs(y - .06)), smooth(.30, .04, Math.abs(y + 1.08))), n = vnoise(c.X / 2, c.p[1] * 9, 17), g = vnoise(c.X * 3.1, c.p[1] * 5, 5) - .5, corner = c.X % 2 === 0;
  if (hand * .55 + n * .55 > (corner ? .64 : .92)) return {c: dim(WOOD, .82 + g * .4), m: M.cloth, w: 3, h: 0};
  const t = ur(c, corner ? .84 : .50, {w: hand > .3 ? 2 : 1}), k = (t.c[0] + t.c[1] + t.c[2]) / 3; return {...t, c: t.c.map(v => v * .62 + k * .38)};      // (nearer to black than the violet of the armour)
};
// the cord: a flat dark band wound close, five texels to a turn, worn pale and flat in the two places where the hands lie
const band = c => {
  const y = c.Y % 5, w = Math.max(smooth(.20, .06, Math.abs(c.p[1] + .25)), smooth(.20, .06, Math.abs(c.p[1] + .75))), n = 1 + (vnoise(c.X / 3, c.Y / 2, 41) - .5) * .22;
  if (y === 4) return {c: dim(PAL.cord_dk, .42), m: M.cloth, w: 3, h: -1};
  return {c: dim(mixc(PAL.cord_dk, PAL.cord, [.40, .30, .20, .04][y]), n * (.70 + .22 * w)).map((v, i) => v * (1 - .25 * w) + [96, 78, 74][i] * .25 * w), m: M.cloth, w: 3, h: 0};
};

export function models(phase = 1) {
  if (phase !== 1) return {parts: {}};
  const m = mesh(PPB), rows = (a, b) => Math.max(1, Math.round((a - b) * PPB)), lie = (y1, y0, d, paint) => turned(m, SH, [[d, y1], [d, y0]], [rows(y1, y0)], paint);
  // ---- the steel, its root standing in the collar
  { const t = TILT * D, cs = Math.cos(t), sn = Math.sin(t), at = p => { const y = p[1] * K.y, z = p[2] * K.z; return [p[0] * K.x, y * cs - z * sn, z * cs + y * sn]; };
    const s = steel({shape: SHAPE}), old = p => c => { const t = p(c); return t && t.m === M.gold ? {...t, c: dim(PAL.iron, .85), m: M.iron, w: 2} : t; }, top = Math.max(...s.f.flatMap(f => f.P.map(p => at(p)[1])));
    const y0 = TIP - top; const b = s.map(p => { const q = at(p); return [q[0], q[1] + y0, q[2]]; }); for (const f of b.f) f.paint = old(f.paint); m.add(b); }      // (the groove stays, the gold line in it does not: this one is a tool)
  // ---- the shaft
  lie(SOCK + .02, WRAP[1] - .01, 0, lacquer); lie(WRAP[1], WRAP[0], .005, band); lie(WRAP[0] + .01, CAP - .02, 0, lacquer);
  // ---- the binding at both ends of the cord: a narrow iron band each, and one more half way down the bare wood
  for (const [y, h, d] of [[WRAP[1], .034, .012], [WRAP[0], .034, .012], [-1.18, .026, .008]]) turned(m, SH, [[-.001, y + h / 2 + .002], [d, y + h / 2 - .006], [d, y - h / 2 + .006], [-.001, y - h / 2 - .002]], [1, 1, 1], c => iron(c, c.part === 0 ? .85 : c.part === 1 ? .55 : .12));
  // ---- the socket: iron, drawn over the end of the shaft, swelling a little to the guard; two long tongues of it run down the wood before and behind the hand
  { const S1 = [.004, SOCK], S2 = [.010, BASE - .135];
    turned(m, SH, [[S2[0], S2[1]], [S1[0], S1[1]], [-.002, S1[1] - .010]], [rows(S2[1], S1[1]), 1], c => iron(c, c.part ? .10 : c.X % 2 === 0 ? .66 : .42, {w: 1}));
    turned(m, SH, [[-.002, SOCK + .016], [.013, SOCK + .010], [.013, SOCK - .010], [-.002, SOCK - .016]], [1, 1, 1], c => iron(c, c.part === 0 ? .9 : c.part === 1 ? .6 : .12));
    for (const sz of [1, -1]) { const z = sz * (SH.z + .007), w = .014, y0 = SOCK - .24, y1 = SOCK - .008, P = [[-sz * w, y1, z], [-sz * w, y0, z], [sz * w, y0, z], [sz * w, y1, z]];
      m.quad(P, c => (c.v > .5 && Math.abs(((c.v * 15) | 0) - 12) < 1 ? {c: PAL.steel, m: M.iron, w: 0, h: 1} : iron(c, .55 - .25 * c.u)), {W: 2, H: 15, cells: [2, 15]});
      for (const sx of [1, -1]) { const e = [[sx * w, y1, sz * SH.z - sz * .002], [sx * w, y0, sz * SH.z - sz * .002]], f = e.map(p => [p[0], p[1], z]); facet(m, f[1], f[0], [e[0], e[1]], c => iron(c, .3), [sx, 0, 0], {loose: [.1, .1], fine: 4}); }
      facet(m, [-w, y0, z], [w, y0, z], [[w, y0 - .004, sz * SH.z - sz * .002], [-w, y0 - .004, sz * SH.z - sz * .002]], c => iron(c, .2), [0, -1, 0], {loose: [.1, .1], fine: 4}); } }
  // ---- the guard: one plain iron plate, longer toward the edge and the back than to the sides
  { const N = 12, y = BASE - .120, h = .013, L = Array.from({length: N}, (_, i) => { const a = (i + .5) * 360 / N * D; return [Math.sin(a) * .080, Math.cos(a) * .112]; }), In = L.map(([x, z]) => [x * .84, z * .88]), p = (Q, i, u) => [Q[i % N][0], y + u, Q[i % N][1]];
    fan(m, In.map(([x, z]) => [x * 1.02, y + h - .001, z * 1.02]), [0, 1, 0], c => iron(c, .40, {w: 2}), PPB * 3, {out: 0}); fan(m, In.map(([x, z]) => [x * 1.02, y - h + .001, z * 1.02]), [0, -1, 0], c => iron(c, .22, {w: 2}), PPB * 3, {out: 0});
    for (let i = 0; i < N; i++) { const o = [L[i][0] + L[(i + 1) % N][0], 0, L[i][1] + L[(i + 1) % N][1]];
      facet(m, p(L, i, h - .005), p(L, i + 1, h - .005), [p(In, i + 1, h), p(In, i, h)], c => iron(c, .95, {w: 0}), [0, 1, 0], {loose: [.2, .2], fine: 4}); facet(m, p(L, i, .005 - h), p(L, i + 1, .005 - h), [p(In, i + 1, -h), p(In, i, -h)], c => iron(c, .15), [0, -1, 0], {loose: [.2, .2], fine: 4});
      facet(m, p(L, i, h - .005), p(L, i + 1, h - .005), [p(L, i + 1, .005 - h), p(L, i, .005 - h)], c => iron(c, .70), o, {loose: [.1, .1], fine: 4}); } }
  // ---- the collar of the blade: a plain wedge of old brass, as the one of the great sword
  { const y0 = BASE - .108, y1 = BASE + .012, zb = -.060, zf = .082, x = .0255, r = rows(y1, y0), pa = c => { const Y = Math.floor(c.y); return au(c, Y === 0 ? .74 : Y === 1 ? .16 : .36, {w: 2}); };
    for (const s of [1, -1]) { const a = [s * x, zb], b = [s * x, .030], e = [s * .005, zf], side = ([p, q]) => { const P = [[p[0], y1, p[1]], [p[0], y0, p[1]], [q[0], y0, q[1]], [q[0], y1, q[1]]]; m.quad(s > 0 ? [P[3], P[2], P[1], P[0]] : P, pa, {W: 6, H: r}); }; side([a, b]); side([b, e]); }
    m.quad([[x, y1, zb], [x, y0, zb], [-x, y0, zb], [-x, y1, zb]], pa, {H: r}); m.quad([[-.005, y1, zf], [-.005, y0, zf], [.005, y0, zf], [.005, y1, zf]], pa, {H: r});
    fan(m, [[x, y1, zb], [-x, y1, zb], [-x, y1, .030], [-.005, y1, zf], [.005, y1, zf], [x, y1, .030]], [0, 1, 0], c => au(c, .8, {w: 1}), PPB, {out: 0}); }
  // ---- the butt: a long cap of iron, forged to a blunt point that has met many floors
  turned(m, SH, [[-.001, CAP + .008], [.012, CAP], [.012, CAP - .030], [.004, CAP - .038], [.007, -1.545], [-.003, -1.578], [-.022, BUTT]], [1, 2, 1, rows(CAP - .038, -1.545), 1, 1],
    c => iron(c, c.part === 0 ? .9 : c.part === 1 ? .6 : c.part === 2 ? .1 : c.part >= 4 ? .56 + .14 * (c.part - 4) : c.X % 2 === 0 ? .62 : .38, {w: c.part >= 4 ? 0 : 1}));
  fan(m, Array.from({length: 8}, (_, i) => oct(SH, -.0215, BUTT + .0005, i)), [0, -1, 0], c => iron(c, .8, {w: 0}), PPB, {out: 0});
  return {parts: {spear: m}, scale: {spear: 2}};
}
