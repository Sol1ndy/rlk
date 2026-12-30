// The player's figure before the gate: op_d, op_d2 (scene d), op_g (into the vortex): tools/story/scene_{d,g}.py.
import {foot} from '../../scarlet_op_walk.mjs';
export default ({REST, PLAY_EASY, step}, LEN) => {
  // ---- d: the last steps up to the place (0-23), up at the gate 26-44; 「아까 그 공간으로 …」 70, to 홍련 at the right 104-122; listens to her from there on ----
  const V = .09, come = t => V * (t < 10 ? t - 16.5 : t < 23 ? -6.5 + (t - 10) - (t - 10) ** 2 / 26 : 0);         // the way: even, then slower and slower
  const AT_HER = {hip: [.03, -.008, -.005], rot: [0, 14, 0], tor: [-1, 16, 1], head: [1, 44, -2], aR: [2, 0, -10, 18], aL: [8, 0, 8, 14]};
  const arrive = (tr, T) => {                                                                                         // the last three steps from tick T on; he stands at T + 34
    const body = t => { const a = Math.PI * (t - 8) / 8, c = Math.cos(a), w = Math.min(1, (24 - t) / 10);             // c = 1: the left foot has come down in front
      return {hip: [-.02 * Math.sin(a) * w, -.05 * w - (.02 + .016 * Math.cos(2 * a)) * w, 0], rot: [0, 5 - 5 * w + 4 * c * w, 0], tor: [-1 - 2 * w, -8 * c * w, 0], head: [3, 3 * w * c, 0], aL: [3 - 15 * c * w, 0, 8, 14 + 4 * w], aR: [6 + 9 * c * w, 0, -8, 15]}; };
    tr.at(0, {...REST, ...PLAY_EASY, ...body(0), root: [0, 0, come(0)], fR: [.12, 0, come(0) + .30], fL: [-.12, .02, come(0) - .40], br: 1}, 'l');
    step(tr, 'L', T, T + 8, [-.12, come(8) + .32], .11); step(tr, 'R', T + 7, T + 16, [.135, -.04], .11); step(tr, 'L', T + 16, T + 23, [-.125, .05], .07);
    for (let t = 0; t <= 23; t++) tr.at(T + t, {root: [0, 0, come(t)]}, 'l');
    for (let t = 0; t <= 20; t += 2) tr.at(T + t, body(t), 'l');
    tr.at(T + 26, {hip: [.012, -.018, 0], rot: [0, 5, 0], tor: [-1, 0, 0], aL: PLAY_EASY.aL, aR: PLAY_EASY.aR}, 'o'); tr.at(T + 34, {hip: PLAY_EASY.hip}, 'io');
  };
  const op_d = tr => {
    arrive(tr, 0);
    tr.mv(26, 42, {head: [13, 2, 0], tor: [1, 0, 0]}, 'io');                                                        // up at the beams
    tr.mv(64, 84, {head: [7, 3, 0], tor: [0, 1, 0]}, 'io');                                                          // down into the vortex
    tr.hold(104, 'hip', 'rot', 'tor', 'head', 'aR', 'aL');
    tr.at(120, {rot: AT_HER.rot, hip: AT_HER.hip}, 'io'); tr.at(122, {head: AT_HER.head}, 'io'); tr.at(125, {tor: AT_HER.tor, aR: AT_HER.aR, aL: AT_HER.aL}, 'io');
  };
  // ---- d2: listens, a small nod 48-60, the gate again 62-82: the first pose of play ----
  const op_d2 = tr => {
    tr.at(0, {...REST, ...PLAY_EASY, ...AT_HER, br: 1}, 'l');
    tr.mv(46, 51, {head: [-10, 42, -2]}, 'io'); tr.mv(52, 59, {head: [2, 43, -2]}, 'io');
    tr.hold(62, 'hip', 'rot', 'tor', 'head', 'aR', 'aL', 'br');
    tr.at(78, {head: PLAY_EASY.head}, 'io'); tr.at(82, {hip: PLAY_EASY.hip, rot: PLAY_EASY.rot, tor: PLAY_EASY.tor, aR: PLAY_EASY.aR, aL: PLAY_EASY.aL, br: 0}, 'io');
  };
  // ---- g: on into the vortex, 0.15 b a tick, under way already: even steps, the eyes on it ----
  const ON = .15, sole = foot({T: 12, v: ON, stand: 4.4, reach: .33, air: [[.18, -.46, .13], [.44, -.17, .19], [.72, .22, .13], [.9, .36, .04]]});
  const op_g = tr => {
    for (let t = 0; t <= LEN.op_g; t++) {
      const z = ON * t, [l, hl] = sole(t), [r, hr] = sole(t - 6), a = Math.PI * t / 6, c = Math.cos(a), s = Math.sin(a);         // c = 1: the left foot has come down in front
      tr.at(t, {...(t ? {} : {...REST, ...PLAY_EASY}), root: [0, 0, z], fL: [-.1, hl, z + l], fR: [.1, hr, z + r], hip: [-.018 * s, -.052 - .02 * Math.cos(2 * a - .5), 0], rot: [-2, 5 * c, 0], tor: [-3, -9 * c, 0], head: [8, 4 * c, 0],
        aL: [2 - 16 * c, 0, 8, 20], aR: [4 + 13 * c, 0, -8, 18]}, 'l');
    }
  };
  return {
    op_d: {build: op_d, back: 0, steps: [8, 16, 23]},
    op_d2: {build: op_d2, back: 0, handback: [LEN.op_d2 - 5, LEN.op_d2]},
    op_g: {build: op_g, back: 0, far: true},
  };
};
