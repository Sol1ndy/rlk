// The colours of 라이덴's armour (PAL) and the few painters that more than one module uses. Lacquer, laces and patterns are painted in the modules themselves.
import {M, clamp, lerp, rand} from './raiden_kit.mjs';
const H = s => [1, 3, 5].map(i => parseInt(s.slice(i, i + 2), 16));
export const PAL = {
  ink: H('#15111f'), night: H('#221a35'), urushi: H('#2f2447'), urushi_hi: H('#4b3c6d'),            // black-violet lacquer, from the gaps to its light
  fuji_dk: H('#6d5f8f'), fuji: H('#9a8abb'), fuji_hi: H('#c3b6dc'), fuji_lt: H('#dcd2ee'),              // the pale wisteria lacquer of the plates
  gold_dk: H('#5f4522'), gold: H('#a9834a'), gold_hi: H('#dcbd7c'),
  steel_dk: H('#4a4a5c'), steel: H('#9a9cb0'), steel_hi: H('#d9dce8'),
  iron: H('#2a2632'), iron_hi: H('#47414f'),
  cord: H('#7d2f3a'), cord_dk: H('#4d1c2a'), cord_hi: H('#b04b4b'),
};
export const mixc = (a, b, t) => [0, 1, 2].map(i => lerp(a[i], b[i], clamp(t)));
export const dim = (c, k) => c.map(v => v * k);
// noise on whole texels / smooth
export const grain = (x, y, s = 0) => rand(Math.floor(x), Math.floor(y), s) - .5;
export function vnoise(x, y, s = 0) { const i = Math.floor(x), j = Math.floor(y), f = x - i, g = y - j, u = f * f * (3 - 2 * f), v = g * g * (3 - 2 * g), r = (a, b) => rand(a, b, s); return lerp(lerp(r(i, j), r(i + 1, j), u), lerp(r(i, j + 1), r(i + 1, j + 1), u), v); }
export const gold = ({seed = 2, worn = 1, hammer = 0} = {}) => c => {
  const n = vnoise(c.x / 4, c.y / 4, seed) - .5, g = clamp(.52 - (c.v - .5) * .35 + n * .5 + grain(c.x, c.y, seed) * .22);
  return {c: g > .5 ? mixc(PAL.gold, PAL.gold_hi, (g - .5) * 1.5) : mixc(PAL.gold_dk, PAL.gold, g * 2), m: M.gold, w: worn + (n < -.28 ? 1 : 0), h: hammer * vnoise(c.x / 2.2, c.y / 2.2, seed + 9)};
};
export const plain = (col, m = M.cloth, k = .12, seed = 4) => c => ({c: dim(col, 1 + k * grain(c.x, c.y, seed)), m, w: 1, h: 0});
