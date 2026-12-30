// The player's figure on the way into the second phase (tools/story/scene_c4.py): op_c4, 1100 .. 1180 of scene c. The clip counts from 590, which is tick 1100 of the scene: all ticks in this file are 510 less than the scene's.
//   590-600  the wind of the great blow: the arm before the eyes, the sword trails low behind; at 592 it strikes and pushes the body back, then the body leans into it
//   600-612  「낭자, 조심하게!」: the arm sinks, a look at 홍련
//   612-626  the eyes go up at what stands there, the body sets itself down into the knees, both hands take the sword up beside the head
//   626-664  seen from behind: the back foot comes up, the front one goes ahead: out of the wide stance, in which the blow has pushed the body back (BACK), into the stance of play, whose first pose is the clip's last one
import {hold} from '../avatar/moves.mjs';
import {SHIELD, SUNK, inScene} from './op_c2.mjs';
const BACK = -.22, near = ([r, u, f]) => [r, u, f + BACK];                                         // the hands' places are measured from where the player stood before the blow
export default ({REST, PLAY_READY: R, step}, LEN) => {
  const T0 = 590, END = T0 + LEN.op_c4;
  // seen from the front: both feet on the water side by side, the left one a little ahead, the legs nearly straight; the sword low behind at the right side, its point over the water; then upright beside the head, in both hands
  const WIDE = {fL: [-.27, 0, -.08], fR: [.29, 0, -.27], kL: [-.40, 0, 1], kR: [.55, 0, 1]}, TRAIL = {...hold([.52, .86, -.12], [.40, -.49, -.77], [.3, -1, -.2]), pR: [.8, -.3, -.5]};
  const HIGH = {...hold([.17, 1.09, .06], [.40, .89, -.20], [0, .2, 1]), pR: [.9, -.6, -.1], pL: [-.8, -.7, .1], two: 1}, LOWER = {wL: 1, hL: [-.22, 1.0, .20], pL: SUNK.pL};
  const build = tr => {
    const s = inScene(tr, T0), foot = (side, a, b, [r, , f], lift) => step(tr, side, a - T0, b - T0, [r, f], lift);
    s.at(590, {...REST, ...WIDE, ...SHIELD, ...TRAIL, hL: near(SHIELD.hL), root: [0, 0, BACK], aL: [30, 0, 24, 52], hip: [0, -.03, 0], rot: [0, 16, 0], tor: [-10, 4, 0], look: [0, 3.0, 9], wl: 1}, 'l');
    s.at(592.5, {hip: [0, -.07, -.06], tor: [2, 7, 0]}, 'o').at(599, {hip: [0, -.055, .03], tor: [-15, 4, 0]}).at(608, {hip: [0, -.012, .01], tor: [-6, 6, 0]});
    s.hold(598, 'hL', 'pL', 'look').at(607, {...LOWER, look: [8.5, 2.3, 2.6]}).hold(612, 'look', 'hL', 'wL', 'pL', 'hR', 'bd', 'bn', 'pR', 'two').at(619, {look: [0, 4.4, 9]});
    s.at(615, hold([.50, .98, .02], [.86, .30, -.40], [.1, -.6, .8]), 'i').at(619.5, HIGH, 'o').hold(610, 'hip', 'tor').at(619, {hip: [0, -.08, .035], tor: [-11, 9, 0]}, 'o').at(630, {hip: [0, -.05, .02], tor: [-8, 8, 0]});
    s.hold(634, 'root').at(653, {root: [0, 0, 0]}).hold(630, 'hip', 'tor', 'hR', 'bd', 'bn', 'pR', 'pL', 'two', 'wL', 'rot', 'kL', 'kR', 'look', 'wl', 'aL', 'head');
    foot('R', 634, 643, R.fR, .05); foot('L', 645, 654, R.fL, .05);
    const {fL, fR, ...rest} = R;
    s.at(658, {hR: rest.hR, bd: rest.bd, bn: rest.bn, pR: rest.pR, aL: rest.aL, wL: 0, two: 0}).at(END - 5, {...rest, wL: 0, wl: 0, br: 0});
  };
  return {op_c4: {build, handback: [LEN.op_c4 - 5, LEN.op_c4], steps: [53, 64], slow: null, far: true}};
};
