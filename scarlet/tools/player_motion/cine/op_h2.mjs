// The player's figure at the end of the last fight (tools/story/scene_h2.py): op_h2, 250 .. 1700 of scene h, written in the scene's ticks. The place is api.H_AV; 라이덴 stands 6.5 b ahead, 홍련 1.8 to the right.
//   250-715  stands as the last blow has left the body, comes to rest and listens; at 201 the shoulders sink; 545 a look at 홍련
//   727 204, to 라이덴      855 205: a look at 홍련, who stands there all the time, and back      971 206: the eyes sink to the sword in the hand; 1018 the hand comes up a little and turns it, then it sinks and the point goes down to the water
//   1103-1412 listens; 1172 a small bow of the head, back to hers      1421 210, a nod      1477-1600 to 홍련 and back      1662 the tear behind: the head goes round, the hair and the body are drawn after it
import {hold} from '../avatar/moves.mjs';
import {inScene} from './op_c2.mjs';
const T0 = 250;
export default ({REST, step}, LEN) => {
  const LOW = {...hold([.45, .81, .03], [.10, -.525, .845], [.25, -.85, -.5]), pR: [.8, -.2, -.6]};            // the sword low at the right side, its point ahead over the water
  const DOWN = {...hold([.43, .79, .02], [.16, -.515, .84], [.25, -.85, -.5]), pR: [.8, -.2, -.6]};           // the arm quite loose, the point near the water
  const START = {...REST, fL: [-.145, 0, .14], fR: [.165, 0, -.13], kL: [-.2, 0, 1], kR: [.35, 0, 1], hip: [.006, -.035, 0], rot: [0, 14, 0], tor: [-7, 4, 0], head: [5, -17, 0], aL: [10, 0, 14, 26], ...LOW};
  const build = tr => {
    const s = inScene(tr, T0), foot = (side, a, b, [r, , f], lift = .05) => step(tr, side, a - T0, b - T0, [r, f], lift);
    s.at(250, START, 'l');
    const breath = (a, b, base, amp = 1) => { let i = 0; for (let t = a; t <= b; t += 20, i++) { const d = i % 2 ? 1 : -1; s.at(t, {tor: [base[0] + 1.0 * d * amp, base[1] + .5 * [1, .3, -1, -.3][i % 4], base[2]], aL: [6 + 1.2 * d, 0, 9 + .6 * d, 16 + 1.5 * d]}); } };
    // ---- the fight goes out of the body ----
    s.at(270, {tor: [-9, 4, 0]}).at(292, {tor: [-6, 4, 0]}).at(312, {tor: [-7, 4, 0]}).hold(318, 'hip', 'head', 'rot', 'aL', 'hR', 'bd', 'bn', 'pR', 'kL', 'kR');
    foot('R', 330, 342, [.14, 0, -.03]);
    s.at(344, {rot: [0, 5, 0], hip: [.012, -.008, 0], kR: [.3, 0, 1]}).at(350, {tor: [-1, 1, 0], head: [2, -6, 0]}).at(352, {...DOWN, aL: [5, 0, 9, 15]});
    foot('L', 346, 357, [-.13, 0, .05]);
    breath(372, 532, [-1.5, 1, 0]);
    s.hold(404, 'hip', 'head').at(430, {hip: [-.022, -.012, 0], head: [1, -7, 1]}).at(500, {hip: [-.020, -.011, 0], head: [2, -5, 1]});
    // a look at 홍련 at the right, back
    s.hold(538, 'head').at(552, {head: [1, 34, 1]}).at(572, {head: [1, 36, 1]}).at(588, {head: [2, -6, 0]});
    breath(552, 712, [-1.5, 1, 0]); s.hold(600, 'hip').at(640, {hip: [.016, -.010, 0]}).hold(690, 'hip', 'head').at(714, {head: [0, -5, 0]});
    // ---- 204, 205, 206 ----
    s.at(733, {tor: [-3, 1, 0], head: [0, -5, 0]}).at(750, {tor: [-1, 0, 0], head: [2, -6, 0]}).at(768, {head: [-9, -3, 1], tor: [-3, 1, 0]}).at(784, {head: [-8, -2, 1]}).at(797, {head: [2, -5, 0], tor: [-.5, 1, 0]}).at(814, {head: [1, 12, 1], tor: [-1, 4, 0]}).at(828, {head: [1, 13, 1], tor: [-1.5, 4, 0]}).at(842, {head: [2, -6, 0], tor: [-2, 1, 0]});
    s.hold(846, 'head', 'tor').at(862, {head: [2, 30, -1]}).at(866, {tor: [-1.5, 9, 0]}).at(886, {head: [3, 38, -2]}).at(916, {head: [2, 37, -1], tor: [-1, 9, 0]}).at(932, {head: [1, -6, 0]}).at(936, {tor: [-2, 1, 0]});
    s.hold(960, 'head', 'tor', 'hR', 'bd', 'bn', 'pR').at(978, {tor: [-3, 2, 0], head: [-12, 6, 0]}).at(992, {head: [-22, 16, 0], tor: [-5, 4, 0]});
    s.at(1002, {...hold([.33, .93, .30], [-.72, .44, .50], [.5, -.75, .3]), pR: [.8, -.6, -.3]}).at(1022, hold([.33, .94, .31], [-.78, .48, .40], [.75, -.55, .3])).at(1036, {...hold([.33, .93, .30], [-.75, .45, .45], [.7, -.6, .3]), pR: [.8, -.6, -.3], head: [-23, 17, 0], tor: [-5, 4, 0]});
    s.at(1058, {...DOWN, head: [-15, 12, 0]}).at(1074, {head: [1, -6, 0], tor: [-1, 1, 0]});
    // ---- listens to 207-209 ----
    breath(1092, 1152, [-1.5, 1, 0]); s.hold(1150, 'head').at(1172, {head: [-9, -5, 0]}).at(1178, {tor: [-4, 1, 0]}).at(1200, {head: [1, -6, 0]}); breath(1204, 1404, [-1.5, 1, 0]);
    s.hold(1230, 'head', 'hip').at(1262, {head: [2, -7, 1], hip: [-.018, -.012, 0]}).at(1330, {head: [2, -5, 1]}).at(1352, {head: [2, -7, 0]});
    // ---- 210; to 홍련 ----
    s.hold(1408, 'head', 'hip').at(1424, {head: [3, -6, 0], tor: [-2, 1, 0]}).at(1433, {head: [-8, -6, 0], tor: [-4, 1, 0]}).at(1447, {head: [2, -6, 0], tor: [-1, 1, 0]});
    s.hold(1472, 'head', 'tor', 'aL').at(1492, {head: [2, 28, 0], tor: [-1, 6, 0]}).at(1530, {head: [2, 24, 0]}).hold(1560, 'head').at(1582, {head: [2, -4, 0]}).at(1586, {tor: [-2, 1, 0]});
    breath(1600, 1660, [-1.5, 1, 0]);
    // ---- the tear: a pull from behind; the head round over the right shoulder, the left hand off the body ----
    s.hold(1660, 'hip', 'rot').at(1667, {tor: [3, 4, 0], hip: [.0, -.02, -.03], aL: [-16, 0, 20, 14]}, 'o').at(1674, {head: [2, 52, 0], tor: [-6, 20, 0], rot: [0, 12, 0], hip: [.02, -.05, .02]}).at(1688, {head: [3, 60, 0], tor: [-9, 22, 0], aL: [-24, 0, 24, 18], hip: [.02, -.07, .03]}).at(1692, {hip: [.02, -.10, -.06]}).at(1700, {head: [2, 40, 0], tor: [2, 14, 0], hip: [.01, -.12, -.50], aL: [30, 0, 34, 14]}, 'i').hold(1692, 'hR', 'bd', 'bn').at(1700, hold([.42, .84, -.34], [.16, -.44, .88], [.25, -.85, -.5]), 'i');          // (the arm goes with the body)
    foot('L', 1678, 1688, [-.15, 0, .20], .04);
    s.mv(1690, 1700, {fL: [-.16, 0, -.26]}, 'i', [0, 0, 0]); s.mv(1690, 1700, {fR: [.15, 0, -.50]}, 'i', [0, 0, 0]);               // it has him: the soles slide back over the water
  };
  return {op_h2: {build, slides: [], steps: [80, 92], slow: null, far: true}};
};
