// The player's figure in the stand-off and the change (tools/story/scene_c2.py), under her words (scene_c5.py) and on through the coming of the armour (scene_c3.py): op_c2, 200 .. 1100 of scene c.
// Written in the scene's own ticks (s), but for what comes behind her words: that is in ticks that count 510 less (e; the scene's 952 is 442 there).
//   200-244  low, as the last cut has left it, the blade run out behind; it draws itself up, the sword sinks with its point to the water, low at the right side: a stance to strike out of
//   235-263  to the petals and to 홍련, who stands at the right all at once; then 라이덴 again
//   306-352  behind 홍련's face: 「낭자...」, a look at her; the lightning on the water. From there on the eyes go with 라이덴 as she rises; the sword comes up before the breast only behind the next cut (354-369): here it would stand right before the lens
//   500-590  the pillar: the arm before the eyes, a jerk at every strike; it sinks, the eyes go up at what stands there; the burst of the water (571) pushes the body back
import {hold} from '../avatar/moves.mjs';
export const T0 = 200, WORDS = 510;                                                      // WORDS: how long the block is that begins at 442
// the scene's ticks for a clip's tracks: the clip begins at t0
export const inScene = (tr, t0) => { const s = {at: (t, c, e = 'io') => (tr.at(t - t0, c, e), s), mv: (a, b, c, e = 'io', arc) => (tr.mv(a - t0, b - t0, c, e, arc), s), hold: (t, ...ch) => (tr.hold(t - t0, ...ch), s)}; return s; };
// the wide stance against the wind, and what the arms do in it: the left forearm before the eyes, the sword low at the right side; or the sword up before the breast
export const WIDE = {fL: [-.17, 0, .30], fR: [.21, 0, -.34], kL: [-.3, 0, 1], kR: [.6, 0, .8]};
export const SHIELD = {wL: 1, hL: [-.02, 1.50, .37], pL: [-1, -.35, .1], ...hold([.56, .83, -.02], [.42, -.30, .86], [.3, -1, -.2]), pR: [.8, -.3, -.5]};
export const RAISED = {...hold([.38, .98, .16], [-.50, .42, .75], [.2, -.8, .6]), pR: [.8, -.5, -.3], wL: 0, aL: [30, 0, 24, 52]};
export const SUNK = {wL: 1, hL: [-.26, .98, .52], pL: [-.8, -1, -.1]};                         // the left hand, come down from before the eyes, still ahead of the breast
export default ({REST, PLAY_READY: R, step}, LEN) => {
  const LOW = {...REST, fL: [-.25, 0, .40], fR: [.27, 0, -.42], kL: [-.35, 0, 1], kR: [.7, 0, .7], hip: [.01, -.25, .03], rot: [0, 36, 0], tor: [-30, 14, 0], head: [22, -44, 0], aL: [50, 0, 36, 30], ...hold([.68, .70, -.22], [.52, -.14, -.84], [.3, -1, 0]), pR: [.8, -.2, -.6]};
  // the stand-off: the blade low at the right side, the point behind, just over the water: a stance to strike out of, and the lens behind the player sees all of it (the stance of play holds it ahead, where the body hides it)
  const SIDE = {...hold([.53, .91, -.04], [-.22, -.59, -.77], [.35, -1, 0]), pR: [.9, -.1, -.4]};
  const build = tr => {
    const s = inScene(tr, T0), e = inScene(tr, T0 - WORDS), foot = (side, a, b, [r, , f], lift) => step(tr, side, a - T0, b - T0, [r, f], lift);
    s.at(200, LOW, 'l');
    // ---- up: the back foot comes in, the hips rise over it, the shoulders; the blade sinks to the water last ----
    s.at(207, {hip: [.01, -.26, .03], tor: [-31, 14, 0]}).hold(207, 'rot', 'head', 'kL', 'kR', 'aL', 'hR', 'bd', 'bn', 'pR');
    foot('R', 211, 221, R.fR, .05); foot('L', 225, 235, R.fL, .05);
    s.at(236, {hip: [0, -.065, 0], kL: R.kL, kR: R.kR}).at(238, {rot: R.rot}).at(234, {tor: [-8, 4, 0]}).at(232, {head: [6, -29, 0]}).at(236, {aL: [30, 0, 22, 48]});
    s.at(237, SIDE);
    // ---- 홍련 is there ----
    s.hold(235, 'head', 'tor').at(242, {head: [2, 38, -2], tor: [-6, 11, 0]}).at(254, {head: [0, 41, -2], tor: [-6, 11, 0]}).at(263, {head: [3, -27, 0], tor: [-7, 4, 0]});
    s.hold(268, 'hip', 'aL').at(290, {hip: [.004, -.075, .005], aL: [32, 0, 21, 50]});
    // ---- the lightning runs past the feet: the eyes go with it; 「낭자...」: a look at her; the sword comes up ----
    s.hold(286, 'head').at(300, {head: [-12, -10, 0]}).at(309, {head: [-10, -26, 0]}).at(318, {head: [1, 24, -2], tor: [-6, 7, 0]}).at(327, {head: [1, 25, -2], tor: [-6, 7, 0]}).at(336, {head: [3, -26, 0], tor: [-8, 3, 0]});
    s.hold(354, 'hR', 'bd', 'bn', 'pR', 'hip', 'aL').at(358, hold([.62, .97, 0], [.50, -.36, -.78], [.3, -1, 0]), 'i').at(363, hold([.62, .96, .16], [.90, .10, .26], [.2, -1, .1]), 'l').at(369, {...RAISED, hip: [.0, -.10, .015]});
    // ---- up with her ----
    s.hold(350, 'head').at(352, {look: [0, 1.7, 9], wl: 0}, 'l').at(358, {wl: 1}).at(364, {look: [0, 1.75, 9]}).at(396, {look: [0, 2.8, 9]});
    s.hold(400, 'hip', 'tor').at(430, {hip: [.004, -.105, .02], tor: [-9.5, 3, 0]}).at(442, {hip: [.002, -.103, .018], tor: [-9, 3, 0]});
    // ---- 442-952 her words. Till 577 nobody sees the two: the sword goes down again to the right side ----
    s.hold(450, 'hR', 'bd', 'bn', 'pR', 'look', 'hip', 'tor', 'aL', 'fL', 'fR', 'kL', 'kR').at(500, {...SIDE, hip: [0, -.065, 0], tor: [-7, 3, 0]});
    // 577 the sea gets up at the right: a look at it, back to 라이덴; then the wind of it: a step into a wide stance, bent into it, the left arm before the breast; every stroke goes through the shoulders
    s.hold(590, 'look', 'wl', 'head').at(604, {look: [7, 1.9, 6]}).at(626, {look: [7, 2.6, 6]}).at(638, {look: [0, 2.4, 7]});
    s.hold(622, 'hip', 'tor', 'aL', 'hR', 'bd', 'bn', 'pR', 'kL', 'kR');
    foot('R', 634, 642, [.27, 0, -.42], .06); foot('L', 645, 652, [-.21, 0, .34], .05);
    s.at(650, {hip: [.02, -.17, .02], tor: [-13, 6, 5], kL: [-.35, 0, 1], kR: [.7, 0, .7]}).at(652, {aL: [62, 0, 20, 74]}).at(652, hold([.55, .82, -.10], [.02, -.42, -.91], [.35, -1, 0]));
    for (const t of [663, 675, 684, 695]) s.at(t, {tor: [-13, 6, 5]}).at(t + 2, {tor: [-17, 5, 8]}, 'o');
    // 702 the light is back: out of the crouch, and up at her
    s.at(701, {tor: [-14, 6, 5]}).at(704, {tor: [-20, 5, 5], head: [0, 0, 0]}, 'o').hold(704, 'hip', 'aL').at(721, {tor: [-9, 4, 0], hip: [.01, -.13, .02], aL: [40, 0, 26, 50]});
    // 722 the world turns over: the feet stay where they are, the weight goes against it, first to one side, then to the other
    s.hold(721, 'look', 'hR', 'bd', 'bn', 'pR').at(722, {look: [0, 2.5, 5], ...hold([.50, .84, -.02], [.10, -.53, -.84], [.35, -.8, .5]), pR: [.8, -.2, -.6], hip: [.01, -.13, .02]}).at(752, {tor: [-9, 4, 9], hip: [.05, -.17, .02], aL: [46, 0, 44, 40]}).at(776, {tor: [-11, 4, -8], hip: [-.05, -.19, .02], aL: [44, 0, 50, 38]}).at(800, {tor: [-8, 4, 1], hip: [.0, -.14, .01], aL: [36, 0, 30, 46]});
    s.at(824, {tor: [-6, 4, 0], hip: [0, -.12, .01]}).at(846, {tor: [-7, 4, 0], hip: [0, -.13, .01]});
    // 847 upright, the sword low in a loose hand. 876 a breath; 900 the hand closes round the grip and the blade comes round; behind the picture (934 on) it goes up before the breast again
    s.hold(846, 'fL', 'fR', 'kL', 'kR', 'aL', 'hR', 'bd', 'bn', 'pR', 'look').at(847, {fL: R.fL, fR: R.fR, kL: R.kL, kR: R.kR, hip: [0, -.045, 0], tor: [-3, 5, 0], aL: [20, 0, 16, 34], look: [0, 2.6, 9], ...hold([.45, .85, .11], [.20, -.54, .82], [.35, -.8, -.6]), pR: [.8, -.2, -.6]}, 'l');
    s.at(872, {tor: [-3, 5, 0], hip: [0, -.047, 0]}).at(886, {tor: [2.5, 5, 0], hip: [0, -.030, 0], aL: [18, 0, 20, 36]}).at(904, {tor: [-4, 5, 0], hip: [0, -.055, 0], aL: [22, 0, 15, 36]});
    s.hold(898, 'hR', 'bd', 'bn', 'pR').at(908, {...hold([.47, .87, .17], [-.10, -.55, .83], [.35, -.7, -.6]), pR: [.8, -.3, -.5]}).at(913, {...hold([.47, .86, .17], [-.12, -.555, .82], [.35, -.7, -.6])});
    s.hold(934, 'hR', 'bd', 'bn', 'pR', 'aL', 'look', 'hip', 'tor').at(950, {...RAISED, look: [0, 2.8, 9], hip: [.002, -.103, .018], tor: [-9, 3, 0]});
    // ---- the spear goes up ----
    e.hold(442, 'hip', 'tor').at(460, {hip: [0, -.10, .015], tor: [-8, 3, 0]}).at(480, {hip: [0, -.13, 0], tor: [-9, 3, 0]});
    e.hold(456, 'look').at(478, {look: [0, 3.3, 9]});
    // ---- 500 the pillar: wide, low, the arm before the eyes; every strike goes through the shoulders ----
    e.hold(499, 'hip', 'tor', 'hL', 'wL', 'pL', 'hR', 'bd', 'bn', 'pR', 'look', 'rot', 'aL', 'kL', 'kR').at(499, {hL: [-.30, 1.05, .34]}, 'l');
    foot('R', 501 + WORDS, 506 + WORDS, WIDE.fR, .06); foot('L', 506 + WORDS, 511 + WORDS, WIDE.fL, .04);
    e.at(504, {...SHIELD, hip: [0, -.17, -.03], tor: [-3, 4, 0], rot: [0, 28, 0], kL: WIDE.kL, kR: WIDE.kR}, 'o');
    for (const [t, d] of [[508, 5], [517, 5], [525, 3], [529, 4], [534, 3], [538, 5], [544, 6]]) e.at(t, {tor: [-12, 4, 0]}).at(t + 2, {tor: [-12 - d, 4, 0]}, 'o');
    e.hold(511, 'hip').at(520, {hip: [0, -.18, .01]}).at(546, {hip: [0, -.17, .01]});
    // ---- the arm sinks, the eyes go up; 566 the weight goes down; 571 the burst ----
    e.hold(546, 'hL', 'hR', 'bd', 'bn', 'pR', 'tor', 'look').at(557, {tor: [-3, 4, 0], look: [0, 4.4, 9]}).at(558, {...RAISED, ...hold([.40, .96, .12], [-.28, .10, .95], [.2, -.95, .15]), ...SUNK}).at(560, {hip: [0, -.12, 0]});
    e.hold(564, 'hip', 'tor', 'hL', 'pL', 'hR', 'bd', 'bn', 'pR').hold(572, 'root', 'fL', 'fR').at(570, {hip: [0, -.20, .03], tor: [-14, 4, 0]}).at(570, {hL: [-.10, 1.28, .68], pL: SHIELD.pL});
    e.at(573, {...SHIELD, tor: [4, 6, 0], hip: [0, -.21, -.05]}, 'o').at(579, {root: [0, 0, -.22], fL: [-.17, 0, .08], fR: [.21, 0, -.56]}, 'o').at(579, {tor: [-16, 4, 0], hip: [0, -.21, .02]}).at(590, {tor: [-13, 4, 0], hip: [0, -.19, .02]});
  };
  return {op_c2: {build, cuts: [722 - T0, 847 - T0], slides: [[571 + WORDS - T0, 580 + WORDS - T0]], steps: [21, 35], slow: null, far: true}};
};
