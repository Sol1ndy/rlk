// The player's figure while she speaks and the armour goes (tools/story/scene_f2.py): op_f2, 200 .. 1211 of scene f, op_f3, 1211 .. 1290 (a skip lands at its first tick). Both are written in the scene's own ticks.
//   200-262   low, as the last cut has left the body (op_f1): breath, then it draws itself up; the glaive comes up and points at it (330), the sword stays low
//   441-504   「나도 잘 모르겠네」: the left hand comes up and opens, a look at the palm, then at her; the hand sinks while the words are said
//   520-1085  listening: the eyes go down with her weapon, to the piece on the water, up again; the sword stays lowered at the right side
//   1085-1211 the shaft breaks: the sword comes up, half a step back; the eyes stay on the hands that close
//   1211-1290 her words, and the stance of play, whose first pose is the clip's last one
import {hold} from '../avatar/moves.mjs';
import {inScene} from './op_c2.mjs';
export default ({REST, PLAY_READY: R, step, add, sub, mulv, shoulders}, LEN) => {
  const T0 = 200, T1 = T0 + LEN.op_f2, END = T1 + LEN.op_f3;
  const HER = [0, 2.2, 8.7], PIECE = [-1.6, .1, 6.6];                                              // her eyes; the piece of the armour on the water (she stands 9 b away)
  const LOW = {fL: [-.22, 0, .44], fR: [.26, 0, -.44], kL: [-.3, 0, 1], kR: [.7, 0, .7]}, UP = {fL: [-.14, 0, .10], fR: [.16, 0, -.16], kL: [-.2, 0, 1], kR: [.45, 0, 1]};
  const TRAIL = {...hold([.64, .80, -.08], [.80, -.22, -.50], [.3, -1, -.2]), pR: [.8, -.4, -.4]};       // out behind the right side
  const EASY = {...hold([.45, .79, .10], [.22, -.52, .82], [0, -1, -.5]), pR: [.7, -.5, -.6]}, DOWN = {...hold([.44, .79, .05], [.16, -.515, .84], [0, -1, -.6]), pR: [.7, -.5, -.6]};
  const HANG = {wL: 0, aL: [4, 0, 9, 17]};
  const within = c => { const S = shoulders(c).R, w = sub(c.hR, S), l = Math.hypot(...w); return l > .588 ? {...c, hR: add(S, mulv(w, .588 / l))} : c; };          // the grip no farther than the arm reaches (as at the end of op_f1)
  const op_f2 = tr => {
    const s = inScene(tr, T0), foot = (side, a, b, [r, , f], lift) => step(tr, side, a - T0, b - T0, [r, f], lift);
    s.at(200, within({...REST, ...LOW, ...TRAIL, hip: [0, -.27, .12], rot: [0, -10, 0], tor: [-30, 0, 0], head: [8, 4, 0], aL: [16, 0, 28, 40], look: HER, wl: 1}), 'l');
    // ---- breath; then up: first the back, then the feet under it
    for (const [t, y, x] of [[208, -.285, -33], [217, -.262, -28], [227, -.278, -31]]) s.at(t, {hip: [0, y, .12], tor: [x, 0, 0]});
    s.at(238, {tor: [-24, 3, 0], hip: [.02, -.24, .13]}).hold(230, 'rot', 'aL', 'head', 'hR', 'bd', 'bn', 'pR').at(246, {hip: [.045, -.12, .10], tor: [-12, 5, 0]}).at(257, {hip: [.03, -.022, .0], tor: [-3, 4, 0]});
    foot('R', 239, 248, UP.fR, .06); foot('L', 250, 258, UP.fL, .05); s.hold(238, 'kL', 'kR').at(256, {kL: UP.kL, kR: UP.kR});
    s.at(258, {rot: [0, 8, 0], head: [0, 0, 0]}).at(246, {hR: hold([.60, .84, .06], [.70, -.40, .25]).hR, ...hold([.58, .84, .06], [.72, -.42, .30], [.2, -1, -.2])}).at(259, {...EASY}).at(256, HANG).at(266, {tor: [-1, 3, 0], hip: [.025, -.014, 0]});
    // ---- the blade comes up at him: he does not step back; the weight goes on the back foot, the sword half up, and down again
    s.hold(318, 'hip', 'tor', 'hR', 'bd', 'bn', 'rot').at(333, {hip: [.035, -.05, -.03], tor: [-4, 6, 0], rot: [0, 13, 0], ...hold([.46, .85, .14], [.10, -.22, .95], [0, -1, -.3])}).at(352, {hip: [.03, -.03, -.02], tor: [-3, 4, 0]});
    s.hold(392, 'hR', 'bd', 'bn', 'hip', 'tor', 'rot').at(418, {...EASY, hip: [.02, -.014, 0], tor: [-1, 2, 0], rot: [0, 8, 0]});
    // ---- the left hand: up before the belt, the palm to him, closed for a moment; then his eyes go to her
    s.at(436, {wL: 0, hL: [-.32, .80, .12]}, 'l').hold(436, 'aL', 'look', 'tor', 'head').at(437, {wL: 1, hL: [-.32, .80, .12], pL: [-.7, -.7, -.2]}).at(451, {hL: [-.14, 1.22, .44], pL: [-.8, -.8, .1], look: [-.15, 1.0, .95], tor: [-6, -5, 0], head: [-2, 0, 3]}).at(464, {hL: [-.13, 1.25, .42], head: [-3, 0, 4]})
      .hold(471, 'look', 'hL', 'tor', 'head').at(479, {look: HER, tor: [-1, 1, 0], head: [2, 0, -4]}).at(486, {hL: [-.16, 1.17, .42]}).at(502, {hL: [-.32, .80, .10], pL: [-.7, -.7, -.2], head: [0, 0, -2]}).at(503, {wL: 0, ...{aL: HANG.aL}}, 'l').at(520, {head: [0, 0, 0]});
    // ---- he listens: her weapon goes into the water (575-612), his follows it; her eyes go to the piece, his too
    s.hold(545, 'hip', 'tor', 'rot').at(566, {hip: [-.02, -.012, 0], tor: [-1, 0, 0], rot: [0, 5, .8]}).hold(588, 'look').at(600, {look: [2.6, .5, 7]}).hold(616, 'look', 'hR', 'bd', 'bn').at(628, {look: HER}).at(640, DOWN).hold(622, 'tor').at(642, {tor: [-3, 1, 0]});
    s.hold(660, 'hip', 'rot').at(684, {hip: [.025, -.012, 0], rot: [0, 7, -.6]}).hold(716, 'look', 'tor').at(727, {look: PIECE, tor: [-6, -2, 0]}).hold(782, 'look').at(800, {look: HER}).hold(790, 'tor').at(812, {tor: [-2, 1, 0]});
    s.hold(842, 'hip', 'rot', 'aL').at(868, {hip: [-.03, -.014, 0], rot: [0, 3, 1], aL: [7, 0, 9, 22]}).hold(904, 'look', 'tor').at(914, {look: [-.1, .95, 1.5], tor: [-5, 2, 0]}).hold(922, 'look').at(936, {look: HER, tor: [-1, 2, 0]});
    s.hold(980, 'hip', 'rot', 'aL').at(1004, {hip: [.02, -.016, 0], rot: [0, 7, -.6], aL: [4, 0, 9, 17]}).hold(1052, 'tor').at(1070, {tor: [-4, 2, 0]});
    // ---- the shaft breaks: the sword comes up; the hands close: half a step back
    s.hold(1088, 'look').at(1096, {look: [2.6, 3.0, 7.5]}).hold(1100, 'look', 'hR', 'bd', 'bn', 'hip', 'tor', 'rot').at(1106, {hip: [.03, -.07, -.02], tor: [-5, 6, 0], rot: [0, 14, 0], ...hold([.46, .90, .16], [.06, .02, 1], [0, -1, 0])}, 'o').at(1112, {look: [2.6, .6, 7]}).hold(1118, 'look', 'hip').at(1128, {look: HER}).at(1134, {hip: [.03, -.05, -.01]});
    foot('R', 1156, 1163, [.18, 0, -.34], .05); s.hold(1152, 'hip').at(1164, {hip: [.03, -.08, -.10]}).hold(1163, 'look').at(1200, {look: [0, 1.9, 8.2]});
    s.hold(1202, 'look', 'hip', 'tor', 'aL', 'head', 'kL', 'kR').at(1206, {hip: [.02, -.10, -.14], tor: [2, 4, 0], aL: [44, 0, 26, 50], look: [0, 4, 8.4]}, 'o').at(1211, {hip: [.02, -.09, -.12], tor: [-4, 4, 0], aL: [34, 0, 24, 52]});
  };
  const {fL, fR, ...rest} = R;
  const op_f3 = tr => {
    const s = inScene(tr, T1), foot = (side, a, b, [r, , f], lift) => step(tr, side, a - T1, b - T1, [r, f], lift);
    s.at(1211, {...REST, fL: UP.fL, fR: [.18, 0, -.34], kL: UP.kL, kR: UP.kR, hip: [.02, -.09, -.12], tor: [-4, 4, 0], rot: [0, 14, 0], ...hold([.46, .90, .16], [.06, .02, 1], [0, -1, 0]), pR: [.7, -.5, -.6], aL: [34, 0, 24, 52], look: [0, 3, 8.6], wl: 1}, 'l');
    s.at(1222, {look: HER, hip: [.02, -.045, -.05], tor: [-3, 3, 0], aL: [8, 0, 12, 24]}).at(1229, {...EASY, rot: [0, 8, 0]});
    // her words are said: the sword comes round, the left foot ahead, the point at her
    s.hold(1250, 'hip', 'tor', 'rot', 'hR', 'bd', 'bn', 'pR', 'aL', 'kL', 'kR', 'head', 'look', 'wl').at(1258, hold([.56, .92, -.02], [.72, .06, -.15], [.1, -1, 0]), 'i').at(1262, {hip: [.01, -.08, -.03], tor: [-6, 8, 0], rot: [0, 18, 0]});
    foot('L', 1254, 1263, R.fL, .05); foot('R', 1264, 1273, R.fR, .05);
    s.at(1270, {hR: rest.hR, bd: rest.bd, bn: rest.bn, pR: rest.pR, aL: rest.aL}, 'o').at(1277, {hip: rest.hip, tor: rest.tor, rot: rest.rot}).at(END - 5, {...rest, wL: 0, wl: 0, br: 0});
  };
  return {op_f2: {build: op_f2, slow: null, far: true}, op_f3: {build: op_f3, handback: [LEN.op_f3 - 5, LEN.op_f3], slow: null, far: true}};
};
