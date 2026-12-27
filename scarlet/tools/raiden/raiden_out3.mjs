// What 라이덴 has at her back in phase 3, from the tick on which the closed hands are cut until they lie open (p2_out, `cut` to `bare`): the armour's rig moves it (build_raiden_rig2.mjs), p3_ready goes on from its last pose.
//   The small disc of the armour was this one all along: joined, its halves stand where it stood, as large as it was, with the three arms folded on them like its commas. Behind the closed hands they rise to their place and grow, and slip against each other along the same line as everything else.
//   Then the arms let go of the disc, one after the other, and close on the handle that she holds. The blade shoots up out of her hands last, when what lay before her is gone.
import {add, sub, mul, dot, unit, cross, qa, qm, qr, lerp, lerp3, smooth, clamp} from './raiden_kit.mjs';
import {P3} from './raiden_rig.mjs';
import {qslerp} from './raiden2_pose.mjs';
import {K, LU, LF, qc, comma, openQ, armParts} from './raiden3_pose.mjs';

const SMALL = .80 / 1.41, HILT = .28; export const DRAW = [120, 125.5];      // how large the disc of the armour is, measured with this one; when the blade comes; how much of the sword is there before that: what her hands cover
// when an arm leaves the disc and when it has the handle; the elbow of a1 has to get from her left to her right: over the top, a quarter of a turn first
const REACH = {a3: [113.5, 122], a2: [115.5, 123.5], a1: [116, 125, 90]}, NAMES = k => ['up', 'fo', 'ha'].map(x => `p${k}_${x}`);
// a3 is folded the other way round, its elbow up: so it goes over her head and not through her side
const folded = ({S}) => { const E = add(S, [-.02, P3.up, 0]), F = qr(qa('z', 200), [1, 0, 0]); return {S, E, W: add(E, mul(F, P3.fo)), F, B: [0, 0, 1]}; };
export const TAKES = Object.fromEntries(Object.entries(REACH).map(([k, [, b]]) => [k, Math.floor(b)]));

// ready: the parts of p3_ready at 0, disc: the armour's disc on its last tick {t, q} -> t => the parts at the tick t of p2_out
export function carried(ready, disc, {cut, slip, bare}) {
  const C1 = ready.yoke.t, q1 = ready.yoke.q, near = q => Math.abs(qm(qc(q), q1)[3]), q0 = [0, 1, 2].map(k => qm(disc.q, qa('z', 120 * k))).reduce((a, b) => (near(b) > near(a) ? b : a)), HALF = Object.fromEntries(['disc_a', 'disc_b'].map(n => [n, qr(qc(q1), sub(ready[n].t, C1))]));
  const FOLDED = Object.fromEntries(Object.keys(REACH).map(k => { const i = +k[1] - 1, c = k === 'a3' ? folded(comma(i)) : comma(i), x = unit(sub(c.W, c.S)), e = sub(c.E, c.S), p = unit(sub(e, mul(x, dot(e, x)))); return [k, armParts(i, {...c, n: cross(x, p)}, {t: c.W, q: openQ(c.F, c.B)})]; }));
  const turn = (a, b, u, over) => { const m = over && qm(qa('z', over), a); return !m ? qslerp(a, b, u) : u < .5 ? qslerp(a, m, 2 * u) : qslerp(m, b, 2 * u - 1); };
  return t => {
    const g = smooth(cut + .5, cut + 11, t), s = lerp(SMALL, K, g), C = add(lerp3(disc.t, C1, g), [0, 0, -.30 * Math.sin(Math.PI * g)]), q = qslerp(q0, q1, g), v = smooth(slip, bare - 5, t), S = [s, s, s], o = {yoke: {t: C, q, s: S}};
    for (const [n, d] of Object.entries(HALF)) o[n] = {t: add(C, qr(q, mul(d, v * s / K))), q, s: S};
    for (const [k, [from, to, over]] of Object.entries(REACH)) {
      const [up, fo, ha] = NAMES(k), f = FOLDED[k], u = smooth(from, to, t), [U, F, H] = [[up, over], [fo], [ha]].map(([n, m]) => turn(qm(q, f[n].q), ready[n].q, u, m)), A = add(C, qr(q, mul(f[up].t, s))), E = add(A, qr(U, [0, -LU * s / K, 0])), W = add(E, qr(F, [0, -LF * s / K, 0]));
      o[up] = {t: A, q: U, s: S}; o[fo] = {t: E, q: F, s: S}; o[ha] = {t: W, q: H, s: S};
    }
    const x = clamp((t - DRAW[0]) / (DRAW[1] - DRAW[0])), len = t < DRAW[0] ? 0 : lerp(HILT, 1, 1 - (1 - x) ** 2); o.blade = {t: ready.blade.t, q: ready.blade.q, s: len ? [K, K * len, K] : [0, 0, 0]};
    return o;
  };
}
