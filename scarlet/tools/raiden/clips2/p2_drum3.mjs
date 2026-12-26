// The phrase of the third drum, five blows: the glaive from her right, her left hand, the glaive from her left, her right hand, the glaive from above (the parts it has in common with the other drums stand in p2_drum2.mjs)
import {G, B, but, hear, wider, weapon, sway, chop, SHARP, edges, LEFT, onHim, fall, settle} from './p2_drum2.mjs';
export default K => ({p2_drum3: {keys: [...hear(K, [8, 16, 24, 32, 40]),
  // (the second stick has beaten for the last time at 32: it swings up into its place and does not stop where it has sprung to)
  [39.5, wider({ra2: 'raised'}), {stop: true}],
  ...but(B, 57, 200)(but(['g_edge'], 55.5, 300)(but(G, 58.6, 66.6)(but(G, 74.6, 200)(K.flow([['h1', 'right'], ['h3', 'left', LEFT]], {last: false, first: {loose: SHARP}}))))),
  ...but(B, 0, 87)(but(G, 0, 82.4)(but(G, 98.1, 200)(fall(K.strike('h5', 'top', {hit: onHim(K)}, {from: 74, up: 82}), 88)))),
  ...chop(K.hand, 'h2', 'l'), ...chop(K.hand, 'h4', 'r', {up: {at: [4.3, 2.9, .5], dir: [30, 48]}, wind: {at: [3.6, 3.45, 2.3], dir: [-14, 42], roll: 82}}),
  // on her left the blade waits low until the hand has fallen past it; on her right it goes up at once, behind the hand (flatter than it will stand, so that the butt does not go over her face)
  ...weapon([[58.5, [.45, 1.66, 1.34], [62, -7], 4.7], [60, [.58, 1.50, 1.42], [82, -5], 4.6], [61.8, [.62, 1.48, 1.5], [91, -3], 4.5], [63, [.72, 1.92, 1.53], [90, 3.5], 4.52], [64.4, [.98, 3.12, 1.40], [90, 11.5], 4.62], [66, [1.09, 3.92, 1.19], [89.7, 15.8], 4.7],
    [75.4, [-2.62, 2.12, 1.32], [-90, 8], 4.5], [76.4, [-2.72, 2.66, 1.10], [-107, 19], 4.4], [77.4, [-2.42, 3.5, 1.10], [-122, 33], 4.3], [78.4, [-1.8, 4.25, 1.05], [-131, 37], 4.15], [79.5, [-1.15, 4.66, .76], [-136, 32], 4.05], [80.8, [-.72, 4.78, .40], [-137, 34], 4], [82.4, [-.60, 4.80, .28], [-136, 36], 4]]),
  ...edges('h1', 'h3', 'h5'),
  // (the butt goes by before her at 73: her right arm keeps in front of her)
  [71, {her_r: [.10, -.10, .52]}], [73.5, {her_r: [-.10, -.12, .50]}], [76, {her_r: 'auto'}],
  ...sway([[57.5, [10, 3, 5], [.11, -.05, .04]], [60.5, [9.5, -3.5, 5], [.11, .05, -.11]], [63.2, [3, 4.5, 1], [.03, -.04, .12]], [66, [9, -3.5, 4.5], [.11, .05, -.11]], [68, [11, -4.5, 5.5], [.13, .06, -.15]], [71, [-4, 5, -2], [-.04, -.04, .12]], [74.5, [-9, 4, -4.5], [-.10, -.06, .08]], [77, [-10, -2.5, -5], [-.11, .04, -.08]], [79.3, [-5, 2.5, -2.5], [-.05, -.02, .07]], [82, [-5, -8, -4], [-.06, .12, -.22]]]),
  ...settle(K, 98)]}});
