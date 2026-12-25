// Phase 2: the giant naginata (part glaive).
//
// Frame: origin = the middle of the giant's fist, +Y = the way to the tip, +Z = the way the cutting edge looks, +X = one flat side.
//
// Everything from the socket of the grip (SOCK) up to the tip is the great sword of phase 3 (sword in raiden_blade.mjs), moved up by RISE. In the change the shaft
// breaks off right under that grip. Only here the giant's collar on the guard is whole and closed; there it is cut. The point lies at y 4.89 and stays .155 above
// the floor over the whole loop of the stance. The model reaches further than 4.5 blocks from its origin, so its scale is 4.
import {mesh, fan, sub, len, clamp, M, D} from './raiden_kit.mjs';
import {PAL, mixc, dim, vnoise} from './mats.mjs';
import {sword, turned, ring, facet, tile, oct, au, ur, GRIP, GR, TOP, PPB} from './raiden_blade.mjs';

const RISE = 1.32;                                                                           // the middle of the sword's grip in the frame of the naginata
// the giant's shaft: half its width (it has eight sides), half the length wound with cord, the point of the spike; the lower end of the sword's grip
const SH = {r: .070, grip: .62, butt: -1.60}, POLE = {x: SH.r, z: SH.r, c: 4}, SOCK = RISE + GR.y0;

// the giant's cord: a flat dark band wound close round the shaft, six texels wide, a groove between two turns
const band = c => { const y = c.Y % 7, n = 1 + (vnoise(c.X / 6, c.Y / 2, 41) - .5) * .10; return y === 6 ? {c: dim(PAL.ink, .62), m: M.cloth, w: 3, h: -1} : {c: dim(mixc(PAL.night, PAL.urushi_hi, [.34, .16, .10, .05, 0, 0][y]), n * (y > 4 ? .78 : 1)), m: M.cloth, w: 2, h: 0}; };
// the giant's lacquer: one even tone; a texel along every edge of the eight sides is rubbed a little lighter
const pole = c => ur(c, c.X % 4 === 0 ? .74 : .50, {w: 1});

// ---- the giant's collar on the guard: black lacquered iron on a gold foot, closed, its mouth a plain gold ring ------------------------------------------
function collar(m) {
  const N = 12, H = .254, y0 = TOP - .002, at = (i, d = 0) => { const a = (i + .5) * 360 / N * D, s = Math.sin(a), c = Math.cos(a), x = Math.sign(s) * Math.pow(Math.abs(s), 2 / 3) * .096, z = Math.sign(c) * Math.pow(Math.abs(c), 2 / 3) * .187, l = Math.hypot(x, z); return [x * (1 + d / l), z * (1 + d / l)]; };
  const p = (i, y, d) => { const [x, z] = at(i, d); return [x, y0 + y, z]; }, rows = Math.round((H - .036) * PPB);
  const body = c => { const y = rows - 1 - c.Y; return y < 2 ? au(c, y < 1 ? .55 : .86) : y < 3 ? ur(c, .04, {w: 1}) : ur(c, .60 - .02 * y, {w: 1}); };
  for (let i = 0; i < N; i++) {
    const w = len(sub(p(i, 0), p(i + 1, 0))), n = Math.max(1, Math.round(w * PPB)), q = (a, da, b, db, k, f, fine = 4) => tile(m, [p(i, a, da), p(i, b, db), p(i + 1, b, db), p(i + 1, a, da)], n, k, f, {fine});
    q(H - .036, 0, 0, 0, rows, body, 1); q(H, .008, H - .034, .008, 2, c => au(c, c.Y ? .56 : .74), 1);
    facet(m, p(i, H - .034, .008), p(i + 1, H - .034, .008), [p(i + 1, H - .037, -.003), p(i, H - .037, -.003)], c => au(c, .16), [0, -1, 0], {loose: [.35, .35], fine: 4});
    facet(m, p(i, H, .008), p(i + 1, H, .008), [p(i + 1, H + .002, -.012), p(i, H + .002, -.012)], c => au(c, .95, {w: 0}), [0, 1, 0], {loose: [.1, .1], fine: 4});
  }
  fan(m, Array.from({length: N}, (_, i) => p(i, H - .012, .003)), [0, 1, 0], c => ({c: PAL.ink, m: M.iron, w: 3, h: 0}), PPB * 3, {out: 0});   // the dark inside, sunk under the mouth
}

export function models(phase = 2) {
  if (phase !== 2) return {parts: {}};
  const s = sword(); collar(s);
  const m = mesh(PPB).add(s.map(p => [p[0], p[1] + RISE, p[2]]));
  // ---- the giant's shaft: the socket that takes the grip, the cord under the fist, the bare lacquer, the spike
  const lie = (y1, y0, paint, d = 0) => turned(m, POLE, [[d, y1], [d, y0]], [Math.round((y1 - y0) * PPB)], paint), T = SOCK;
  // (with a smaller RISE the lower end of the grip vanishes in the fist: then the socket is left out)
  if (T >= SH.grip) { for (let i = 0; i < 8; i++) facet(m, oct(POLE, .003, T + .053, i), oct(POLE, .003, T + .053, i + 1), [oct(GRIP, -.004, T + .053, i + 1), oct(GRIP, -.004, T + .053, i)], c => au(c, c.e < 1.2 ? .10 : .50), [0, 1, 0], {loose: [.1, .1], fine: 4});   // its upper side: a flat shoulder, the grip stands in it
    turned(m, POLE, [[.001, T + .056], [.012, T + .046], [.012, T - .046], [-.002, T - .058]], [1, 6, 1], c => au(c, c.part === 0 ? .94 : c.part === 2 ? .20 : c.Y === 1 ? .72 : c.Y === 5 ? .34 : c.Y === 6 ? .70 : .56, {w: c.part ? 1 : 0}));
    lie(T, SH.grip - .01, pole); }
  lie(SH.grip, -SH.grip, band, .006); lie(-SH.grip + .01, -1.34, pole);
  for (const y of [-SH.grip, -.98]) ring(m, POLE, y, .044, .012);
  turned(m, POLE, [[-.002, -1.300], [.012, -1.310], [.012, -1.356], [-.016, -1.364]], [1, 3, 1], c => au(c, c.part === 0 ? .92 : c.part === 2 ? .20 : c.Y === 1 ? .70 : .52, {w: c.part ? 1 : 0}));
  // the spike: iron ground to eight flat sides that run to one point, bright where two of them meet and at the point
  { const point = [0, SH.butt, 0], y = -1.340;
    for (let i = 0; i < 8; i++) { const a = oct(POLE, -.004, y, i), b = oct(POLE, -.004, y, i + 1);
      facet(m, a, point, [point, b], c => { const t = clamp((c.s - 10) / 7), g = c.k === 0; return {c: dim(mixc(mixc(PAL.iron, PAL.iron_hi, .8), g ? PAL.steel : PAL.steel_dk, g ? .45 + .4 * t : .25 + .6 * t), 1 + (vnoise(c.k, c.s / 5, 3 + i) - .5) * .10), m: M.iron, w: g || t > .5 ? 1 : 2, h: 0}; }, [a[0] + b[0], -.05, a[2] + b[2]], {loose: [0, 0], lap: .35, far: -.05, fine: 4}); } }
  return {parts: {glaive: m}, scale: {glaive: 4}};
}
