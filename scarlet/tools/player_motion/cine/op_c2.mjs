// The player's figure in the stand-off and the change (tools/story/scene_c2.py) and on through the coming of the armour (scene_c3.py): op_c2, 200 .. 590 of scene c, written in the scene's own ticks.
//   200-244  low, as the last cut has left it, the blade run out behind; it draws itself up, the sword sinks with its point to the water, low at the right side: a stance to strike out of
//   235-263  to the petals and to 홍련, who stands at the right all at once; then 라이덴 again
//   306-352  behind 홍련's face: 「낭자...」, a look at her; the lightning on the water; the sword comes up before the breast. From there on the eyes go with 라이덴 as she rises
//   500-590  the pillar: the arm before the eyes, a jerk at every strike; it sinks, the eyes go up at what stands there; the burst of the water (571) pushes the body back
import {hold} from '../avatar/moves.mjs';
export const T0 = 200;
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
    const s = inScene(tr, T0), foot = (side, a, b, [r, , f], lift) => step(tr, side, a - T0, b - T0, [r, f], lift);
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
    s.hold(334, 'hR', 'bd', 'bn', 'pR', 'hip', 'aL').at(338, hold([.62, .97, 0], [.50, -.36, -.78], [.3, -1, 0]), 'i').at(343, hold([.62, .96, .16], [.90, .10, .26], [.2, -1, .1]), 'l').at(349, {...RAISED, hip: [.0, -.10, .015]});
    // ---- up with her ----
    s.hold(350, 'head').at(352, {look: [0, 1.7, 9], wl: 0}, 'l').at(358, {wl: 1}).at(364, {look: [0, 1.75, 9]}).at(396, {look: [0, 2.8, 9]}).hold(456, 'look').at(478, {look: [0, 3.3, 9]});
    s.hold(400, 'hip', 'tor').at(430, {hip: [.004, -.105, .02], tor: [-9.5, 3, 0]}).at(460, {hip: [0, -.10, .015], tor: [-8, 3, 0]}).at(480, {hip: [0, -.13, 0], tor: [-9, 3, 0]});
    // ---- 500 the pillar: wide, low, the arm before the eyes; every strike goes through the shoulders ----
    s.hold(499, 'hip', 'tor', 'hL', 'wL', 'pL', 'hR', 'bd', 'bn', 'pR', 'look', 'rot', 'aL', 'kL', 'kR').at(499, {hL: [-.30, 1.05, .34]}, 'l');
    foot('R', 501, 506, WIDE.fR, .06); foot('L', 506, 511, WIDE.fL, .04);
    s.at(504, {...SHIELD, hip: [0, -.17, -.03], tor: [-3, 4, 0], rot: [0, 28, 0], kL: WIDE.kL, kR: WIDE.kR}, 'o');
    for (const [t, d] of [[508, 5], [517, 5], [525, 3], [529, 4], [534, 3], [538, 5], [544, 6]]) s.at(t, {tor: [-12, 4, 0]}).at(t + 2, {tor: [-12 - d, 4, 0]}, 'o');
    s.hold(511, 'hip').at(520, {hip: [0, -.18, .01]}).at(546, {hip: [0, -.17, .01]});
    // ---- the arm sinks, the eyes go up; 566 the weight goes down; 571 the burst ----
    s.hold(546, 'hL', 'hR', 'bd', 'bn', 'pR', 'tor', 'look').at(557, {tor: [-3, 4, 0], look: [0, 4.4, 9]}).at(558, {...RAISED, ...hold([.40, .96, .12], [-.28, .10, .95], [.2, -.95, .15]), ...SUNK}).at(560, {hip: [0, -.12, 0]});
    s.hold(564, 'hip', 'tor', 'hL', 'pL', 'hR', 'bd', 'bn', 'pR').hold(572, 'root', 'fL', 'fR').at(570, {hip: [0, -.20, .03], tor: [-14, 4, 0]}).at(570, {hL: [-.10, 1.28, .68], pL: SHIELD.pL});
    s.at(573, {...SHIELD, tor: [4, 6, 0], hip: [0, -.21, -.05]}, 'o').at(579, {root: [0, 0, -.22], fL: [-.17, 0, .08], fR: [.21, 0, -.56]}, 'o').at(579, {tor: [-16, 4, 0], hip: [0, -.21, .02]}).at(590, {tor: [-13, 4, 0], hip: [0, -.19, .02]});
  };
  return {op_c2: {build, slides: [[571 - T0, 580 - T0]], steps: [21, 35], slow: null, far: true}};
};
