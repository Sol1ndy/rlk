// The phrase of the fourth drum, seven blows: the glaive from her right, her left hand, a bolt out of the sky, the glaive from her left, her right hand, a bolt, the glaive from above (the parts it has in common with the other drums stand in p2_drum2.mjs)
import {G, B, but, hear, weapon, sway, chop, SHARP, edges, LEFT, onHim, fall, settle} from './p2_drum2.mjs';

// ---- a bolt out of the sky ----
// Neither the glaive nor a hand strikes: the empty thin arm shoots up, stands straight up from 7 ticks before the bolt on (as far up as it can reach, or its elbow is seen) and falls with it. The two with the sticks lie low at the side meanwhile, so that it is the only one that points to the sky. She gives the sign with her own left hand, two ticks before
export const R = ['ra1', 'ra2', 'ra3'], AWAY = {ra1: {at: [2.38, 4.12, -.42], el: [.5, -.6, 0], stick: [78, 12]}, ra2: {at: [2.66, 3.0, -.40], el: [.45, -.65, .15], stick: [80, -14]}};
export const READY = {at: [2.45, 2.30, .80], el: [.3, .6, .5], stick: [60, -40]}, UP = {at: [.88, 5.0, .45], el: [-.7, .1, .5], stick: [30, 84]}, DOWN = {at: [2.40, 2.0, .85], el: [.3, .6, .5], stick: [55, -62]};
export const sky = H => { const S = {stop: true};
  return [[H - 12.3, {ra3: READY}, S], [H - 7, {ra3: UP}, S], [H - 4.6, {ra3: {...UP, at: [.86, 5.01, .40]}}, S], [H - 1.9, {ra3: DOWN}, {part: .42}], [H + .5, {ra3: DOWN}, S], [H + 3, {ra3: READY}, S],
    [H - 11.2, {her_l: [.50, -.12, .36]}], [H - 8.5, {her_l: [.56, .52, .24]}], [H - 5, {her_l: [.50, .62, .20]}, S], [H - 1.5, {her_l: [.52, -.16, .44]}], [H + 4, {her_l: [.50, -.12, .36]}], [H - 7.5, {nod: [0, -7, 0]}], [H - 4, {nod: [0, -7, 0]}], [H - 1, {nod: [0, 9, 0]}], [H + 5, {nod: [0, 0, 0]}]]; };
export default K => ({p2_drum4: {keys: [...hear(K, [8, 16, 21, 29, 37, 42, 50], ['d3', 'd6']),
  ...but([...B, ...R], 67, 300)(but(['g_edge'], 65.5, 300)(but(G, 68.6, 81.6)(but(G, 89.6, 300)(K.flow([['h1', 'right'], ['h4', 'left', LEFT]], {last: false, first: {loose: SHARP}}))))),
  ...but(B, 0, 107)(but(['gh_r'], 108.5, 999)(but(G, 0, 101.2)(but(G, 118.1, 300)(fall(but(R, 0, 999)(K.strike('h7', 'top', {hit: onHim(K)}, {from: 89, up: 101})), 108))))),
  ...chop(K.hand, 'h2', 'l'), ...chop(K.hand, 'h5', 'r', {up: {at: [4.3, 2.9, .5], dir: [30, 48]}, wind: {at: [3.6, 3.45, 2.3], dir: [-14, 42], roll: 82}}),
  // (before the second clack the first stick has beaten only five ticks ago: they pass each other close by)
  [39.4, {ra1: ['bounce', {tip: [.12, 5.18, -.10], el: [.75, -.5, .3]}], ra2: ['raised', {tip: [1.52, 5.06, .52], el: [.9, -.1, .3]}]}],
  [62.5, {ra1: 'fold', ra2: 'fold'}], [58, {ra3: 'fold'}], [71, AWAY], [86, AWAY], [101, AWAY], ...sky(79), ...sky(100).filter(([t]) => t !== 103), [106.3, {ra1: 'fold', ra2: 'fold'}], [107, {ra3: 'fold'}],
  // the weapon waits low on her left until the hand has fallen past it and the thin arm begins to fall; on her right it goes up at once, behind the hand (flatter than it will stand, so that the butt does not go over her face)
  ...weapon([[68.5, [.45, 1.66, 1.34], [62, -7], 4.7], [70, [.58, 1.50, 1.42], [82, -5], 4.6], [72.5, [.62, 1.47, 1.5], [91, -3], 4.5], [74.6, [.62, 1.50, 1.52], [92, -2], 4.5], [76.2, [.74, 2.0, 1.55], [90, 4], 4.5], [77.8, [.98, 2.95, 1.44], [90, 10], 4.6], [79.4, [1.07, 3.68, 1.27], [89, 14.5], 4.7], [81, [1.10, 3.95, 1.19], [90, 16], 4.7],
    [90.6, [-2.62, 2.12, 1.32], [-90, 8], 4.5], [91.8, [-2.72, 2.66, 1.10], [-107, 19], 4.4], [93.2, [-2.42, 3.5, 1.10], [-122, 33], 4.3], [94.8, [-1.8, 4.25, 1.05], [-131, 37], 4.15], [96.6, [-1.15, 4.66, .76], [-136, 32], 4.05], [99, [-.70, 4.78, .40], [-137, 34], 4]]),
  ...edges('h1', 'h4', 'h7'),
  // (the butt goes by before her at 88: her right arm keeps in front of her)
  [86, {her_r: [.10, -.10, .52]}], [88.5, {her_r: [-.10, -.12, .50]}], [91, {her_r: 'auto'}],
  // (with either bolt the armour lifts itself and is thrown down)
  ...sway([[67.5, [10, 3, 5], [.11, -.05, .04]], [70.5, [9.5, -3.5, 5], [.11, .05, -.11]], [73.2, [3, 4.5, 1], [.03, -.04, .12]], [75.8, [8, -6, 4.5], [.10, .12, -.15]], [79.5, [8.5, 4.5, 4.5], [.10, -.11, .04]], [82.5, [11, -4.5, 5.5], [.13, .06, -.15]], [86, [-4, 5, -2], [-.04, -.04, .12]], [89.5, [-9, 4, -4.5], [-.10, -.06, .08]], [92, [-10, -2.5, -5], [-.11, .04, -.08]], [94.3, [-5, 2.5, -2.5], [-.05, -.02, .07]], [96.8, [-5, -6.5, -4], [-.06, .13, -.17]], [100.5, [-5, -3, -4], [-.06, 0, -.14]], [103, [-5, -8.5, -4], [-.06, .12, -.24]]]),
  ...settle(K, 118)]}});
