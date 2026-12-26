// The phrase of the fifth drum, eight blows, ever faster: the glaive from her right, her left hand, the glaive from her left, her right hand, a bolt out of the sky, and as one gesture her left hand, her right hand and the glaive from above (what the drums have in common stands in p2_drum2.mjs, the bolt in p2_drum4.mjs)
import {G, B, but, hear, weapon, sway, chop, SHARP, edges, LEFT, onHim, fall, settle} from './p2_drum2.mjs';
import {R, AWAY, READY, sky} from './p2_drum4.mjs';
const right = L => L.map(([t, at, dir, roll]) => [t, {gh_r: {at, dir, roll}}]);
export default K => ({p2_drum5: {keys: [
  // (from the clack the second stick is drawn back at once: it beats again six ticks later)
  ...but(['ra2'], 43, 47.5)(hear(K, [8, 18, 27, 35, 42, 48, 53, 58], ['d5'])), [45, {ra2: ['cocked', {tip: [1.40, 5.30, .75], el: [.5, .06, .9]}]}, {stop: true}], [50.7, {ra2: ['bounce', {tip: [1.20, 4.78, .28], el: [.62, -.22, .7]}]}],
  ...but([...B, ...R], 75, 300)(but(['g_edge'], 73.5, 300)(but(G, 76.6, 87.4)(but(G, 95.6, 300)(K.flow([['h1', 'right'], ['h3', 'left', LEFT]], {last: false, first: {loose: SHARP}}))))),
  // the last one falls from higher up than any other and pulls the whole armour down with it
  ...but(B, 0, 123)(but(['gh_r'], 0, 999)(but(G, 0, 119.2)(but(G, 134.1, 300)(fall(but(R, 0, 999)(K.strike('h8', 'top', {wind: {g_at: [-.50, 5.21, .18]}, hit: {...onHim(K), root: [2, 9, 1], off: [0, -.08, .24]}, end: {root: [3, 13, 2], off: [.02, -.19, .30]}}, {from: 95, up: 117})), 124, .45))))),
  ...chop(K.hand, 'h2', 'l'), ...but(['gh_r', 'gh_r_is'], 106, 119)(chop(K.hand, 'h4', 'r', {up: {at: [4.3, 2.9, .5], dir: [30, 48]}, wind: {at: [3.6, 3.45, 2.3], dir: [-14, 42], roll: 82}})),
  ...chop(K.hand, 'h6', 'l', {up: {at: [3.45, 2.45, .65], dir: [30, 48]}}), ...but(['gh_r'], 121, 999)(but(['gh_r'], 102, 111.5)(chop(K.hand, 'h7', 'r'))),
  // her right hand strikes twice within 18 ticks: out of the first blow it swings under her feet to her right and up again, so that at 111 both hands stand raised beside the lifted blade
  ...right([[107, [-1.5, 1.15, 1.55], [-20, 14], 14], [108.5, [-2.7, 1.80, 1.6], [-26, 32], 34], [110, [-3.4, 2.65, 1.75], [-10, 44], 62]]), [109, {gh_r_is: 'mid'}], [110.5, {gh_r_is: 'knife'}],
  // (out of the second blow it is snatched back at once: the place before her belongs to the blade, and `p2_burst` finds the hand beside her)
  ...right([[121.2, [.62, 1.03, 2.72], [3, -1], 23], [122.2, [-.30, .97, 2.0], [-10, 1], 11], [123.2, [-1.30, 1.0, 1.12], [-26, 5], 8], [124.2, [-2.18, 1.07, .28], [-40, 9], 9], [125.3, [-2.78, 1.16, -.34], [-50, 11], 12], [126.8, [-3.02, 1.24, -.60], [-55, 12], 14]]),
  [84, {...AWAY, ra3: 'fold'}], [96, AWAY], [113, {...AWAY, ra3: READY}], [121, {ra1: 'fold', ra2: 'fold', ra3: 'fold'}], ...but(['her_l'], 109, 200)(sky(108)), [110.5, {her_l: 'auto'}],
  // the weapon: low on her left until the hand has fallen past it; on her right up at once behind the hand; over her head it is lifted higher still while the hands strike
  ...weapon([[76.5, [.45, 1.66, 1.34], [62, -7], 4.7], [78, [.58, 1.50, 1.42], [82, -5], 4.6], [81.8, [.62, 1.48, 1.5], [91, -3], 4.5], [83, [.72, 1.88, 1.53], [90, 3.5], 4.52], [84.5, [.98, 3.05, 1.40], [90, 11.5], 4.62], [86.3, [1.09, 3.9, 1.19], [89.7, 15.8], 4.7],
    [96.6, [-2.62, 2.12, 1.32], [-90, 8], 4.5], [97.8, [-2.72, 2.66, 1.10], [-107, 19], 4.4], [99, [-2.42, 3.5, 1.10], [-122, 33], 4.3], [100.2, [-1.8, 4.25, 1.05], [-131, 37], 4.15], [101.4, [-1.15, 4.66, .76], [-136, 32], 4.05], [102.7, [-.70, 4.78, .40], [-137, 34], 4],
    [107, [-.60, 4.82, .30], [-139, 37], 4], [110.5, [-.55, 4.84, .27], [-139, 38.5], 4], [115, [-.52, 5.09, .24], [-136, 37], 4], [118.6, [-.50, 5.21, .18], [-134, 35], 4]]),
  ...edges('h1', 'h3', 'h8'),
  // (the butt goes by before her at 94: her right arm keeps in front of her; at the end it is drawn down with the blade)
  ...[[92, [.10, -.10, .52]], [94.5, [-.10, -.12, .50]], [97, 'auto'], [103, 'auto'], [107.5, [-.42, .60, .16]], [119, [-.42, .62, .14]], [120.8, [-.38, .50, .24]], [122.3, [-.30, .22, .46]], [124, [-.20, -.12, .54]], [126, 'auto']].map(([t, her_r]) => [t, {her_r}]),
  ...sway([[75.5, [10, 3, 5], [.11, -.05, .04]], [79.5, [9.5, -3.5, 5], [.11, .05, -.11]], [83.2, [3, 4.5, 1], [.03, -.04, .12]], [86.5, [9, -3.5, 4.5], [.11, .05, -.11]], [89, [11, -4.5, 5.5], [.13, .06, -.15]], [92, [-4, 5, -2], [-.04, -.04, .12]], [95.5, [-9, 4, -4.5], [-.10, -.06, .08]], [98, [-10, -2.5, -5], [-.11, .04, -.08]], [100.3, [-5, 2.5, -2.5], [-.05, -.02, .07]],
    [104, [-4, -6.5, -3], [-.05, .13, -.17]], [108.4, [-3, 0, -2], [-.03, -.04, -.06]], [110.6, [-1, -4, -1], [-.01, .06, -.14]], [113.4, [-6, 2.5, -4], [-.06, -.03, .06]], [116.6, [-4.5, -4.5, -3.3], [-.05, .07, -.12]], [119.6, [-4.5, -10, -3.8], [-.05, .15, -.27]]]),
  ...settle(K, 134)]}});
