// The player's figure before the gate and in 일심정토: op_d, op_d2 (scene d), op_g (into the vortex), op_e, op_e2 (the entrance): tools/story/scene_{d,g,e}.py.
import {foot} from '../../scarlet_op_walk.mjs';
import {BACK, hold} from '../avatar/moves.mjs';
import {A, add, frames, mul, q, rot, solve} from './lib.mjs';
export default ({REST, PLAY_EASY, PLAY_READY, step}, LEN) => {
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
  // ---- e: the last steps 6-32, the voice at 28: his eyes come up, and 40-56 the right hand goes to the hilt on his back ----
  // where the hilt lies in the torso as it is at tick t, and how the blade lies there: what a hand that grips it has to hold (BACK is the mount: avatar/moves.mjs)
  const onBack = (tr, t) => { const {t: neck, q: turned} = frames(solve(tr.sample(t), t).pose).body, Q = mul(turned, q(BACK.euler)); return {hR: A(add(neck, rot(turned, BACK.offset))), bd: A(rot(Q, [0, 1, 0])), bn: A(rot(Q, [0, 0, -1]))}; };
  const AT_HILT = {pR: [.9, .2, -.6], aL: [9, 0, 13, 24], rot: [0, 8, 0], tor: [-3, 7, 0], hip: [.02, -.022, -.01], head: [3, -15, 0]};
  const op_e = tr => {
    arrive(tr, 6);
    const {pR, ...body} = AT_HILT; tr.at(40, {pR}, 'l'); tr.mv(40, 56, {...body, wR: 1}, 'io');
    for (let t = 40; t <= 56; t++) tr.at(t, {hR: onBack(tr, t).hR}, 'l');
  };
  // ---- e2: his hand is on the hilt (not seen before 64); to 홍련 at the right 62-72, her nod; ahead again 80-90; he draws 84-104 and stands in the stance of play from 112 on ----
  const op_e2 = tr => {
    tr.at(0, {...REST, ...PLAY_EASY, ...AT_HILT, wR: 1, ws: 1, br: 1}, 'l');
    tr.mv(60, 72, {head: [1, 40, -2], tor: [-3, 14, 1], rot: [0, 12, 0]}, 'io'); tr.mv(80, 90, {head: [3, -26, 0]}, 'io');
    for (let t = 0; t <= 84; t++) tr.at(t, onBack(tr, t), 'l');
    // off his back along the blade; then it swings out behind him and round his right side to the front (its edge down all the way), the shoulder leads it; the right foot goes back, the left one forward
    const {fR, fL, rot: turned, tor, hip, head, ...rest} = PLAY_READY, {hR, bd} = tr.sample(84), go = (t, hand, dir, ease) => tr.at(t, hold(hand, dir, [.35, -1, 0]), ease);
    go(88, hR.map((x, i) => x - .26 * bd[i]), bd, 'i'); go(93, [.54, 1.14, -.27], [-.62, -.42, -.66], 'i'); go(95, [.62, 1.10, -.13], [.10, -.42, -.90], 'l'); go(99, [.62, .99, .09], [.92, -.36, .05], 'l');
    tr.at(104, {hR: rest.hR, bd: rest.bd, bn: rest.bn}, 'o');
    step(tr, 'R', 85, 94, [fR[0], fR[2]], .07); step(tr, 'L', 94, 104, [fL[0], fL[2]], .07);
    tr.hold(82, 'rot', 'tor', 'hip', 'kR', 'kL', 'aR', 'aL', 'pR', 'br');
    tr.at(92, {rot: [0, 15, 0], tor: [-3, 17, 0], hip: [.03, -.045, -.03]}, 'io');
    tr.at(104, {rot: turned, tor: [-8, 0, 0], hip: [0, -.075, .01]}, 'io'); tr.at(105, {head: [4, -23, 0]}, 'io'); tr.at(112, {...rest, rot: turned, tor, hip, head, wR: 1, ws: 1, br: 0}, 'io');
  };
  return {
    op_d: {build: op_d, back: 0, steps: [8, 16, 23]},
    op_d2: {build: op_d2, back: 0, handback: [LEN.op_d2 - 5, LEN.op_d2]},
    op_g: {build: op_g, back: 0, far: true},
    op_e: {build: op_e, back: 0, steps: [14, 22, 29]},
    op_e2: {build: op_e2, handback: [LEN.op_e2 - 5, LEN.op_e2]},
  };
};
