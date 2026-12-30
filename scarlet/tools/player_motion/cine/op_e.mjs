// The player's figure at the entrance (tools/story/scene_e.py). op_e (0 .. 880): walks in out of the south, stops at the voice (30); listens; 689: the lightning runs over the water past the feet, half a step back, the hand goes to
// the hilt on the back. op_e2: a look at 홍련, who goes; draws; the stance of play.
import {BACK, hold} from '../avatar/moves.mjs';
import {A, add, frames, mul, q, rot, solve} from './lib.mjs';
export const RING = 689;                                                                                     // the lightning is at the feet (scene_e.py: RING)
export default ({REST, PLAY_EASY, PLAY_READY, step}, LEN) => {
  // ---- the way in: V a tick, from 28 on slower and slower, at the place at 46 ----
  const V = .095, SLOW = 28, STOP = 46, come = t => t >= STOP ? 0 : t >= SLOW ? -V * (STOP - t) ** 2 / (2 * (STOP - SLOW)) : -V * (STOP - SLOW) / 2 - V * (SLOW - t);
  const FELL = [-4, 4, 12, 20, 28, 37, 46], phase = t => { let i = 0; while (i < FELL.length - 2 && FELL[i + 1] <= t) i++; return i - 1 + (t - FELL[i]) / (FELL[i + 1] - FELL[i]); };     // the feet come down: right at -4, left at 4, …
  const body = t => { const a = Math.PI * phase(t), c = Math.cos(a), w = Math.min(1, Math.max(0, (STOP + 1 - t) / 12));                    // c = 1: the left foot has come down in front
    return {hip: [-.02 * Math.sin(a) * w, -.05 * w - (.02 + .016 * Math.cos(2 * a)) * w, 0], rot: [0, 5 - 5 * w + 4 * c * w, 0], tor: [-1 - 2.5 * w, -8 * c * w, 0], head: [3 + 3 * w, 3 * w * c, 0], aL: [3 - 15 * c * w, 0, 8, 14 + 4 * w], aR: [6 + 9 * c * w, 0, -8, 15]}; };
  // where the hilt lies in the torso as it is at tick t, and how the blade lies there: what a hand that grips it has to hold (BACK is the mount: avatar/moves.mjs)
  const onBack = (tr, t) => { const {t: neck, q: turned} = frames(solve(tr.sample(t), t).pose).body, Q = mul(turned, q(BACK.euler)); return {hR: A(add(neck, rot(turned, BACK.offset))), bd: A(rot(Q, [0, 1, 0])), bn: A(rot(Q, [0, 0, -1]))}; };
  const AT_HILT = {pR: [.9, .2, -.6], aL: [7, 0, 10, 26], rot: [0, 8, 0], tor: [-3, 7, 0], hip: [.02, -.022, -.01], head: [3, -15, 0]};
  const op_e = tr => {
    tr.at(0, {...REST, ...PLAY_EASY, ...body(0), root: [0, 0, come(0)], fL: [-.12, .06, come(-4) - .05], fR: [.12, 0, come(-4) + .33], br: 1}, 'l');
    step(tr, 'L', 0, 4, [-.12, come(4) + .33], .05); step(tr, 'R', 3, 12, [.12, come(12) + .33], .11); step(tr, 'L', 11, 20, [-.12, come(20) + .33], .11); step(tr, 'R', 19, 28, [.12, come(28) + .33], .11);
    step(tr, 'L', 27, 37, [-.125, .05], .10); step(tr, 'R', 37, 46, [.135, -.04], .06);
    for (let t = 1; t <= STOP; t++) tr.at(t, {root: [0, 0, come(t)], ...body(t)}, 'l');
    tr.at(50, {hip: [.012, -.018, 0], rot: [0, 5, 0], tor: [-1, 0, 0], aL: PLAY_EASY.aL, aR: PLAY_EASY.aR}, 'o'); tr.at(60, {hip: PLAY_EASY.hip, head: [2, -4, 0]}, 'io');
    // ---- listening: the weight, a glance at 홍련 ----
    const AWAY = [-.018, -.012, .004];
    for (const [a, b, to] of [[150, 176, AWAY], [330, 356, PLAY_EASY.hip], [520, 546, AWAY], [640, 660, PLAY_EASY.hip]]) tr.mv(a, b, {hip: to}, 'io');
    tr.hold(512, 'head', 'tor'); tr.at(524, {head: [1, 30, -1], tor: [-1, 8, 0]}, 'io'); tr.hold(552, 'head', 'tor'); tr.at(566, {head: [2, -4, 0], tor: [-1, 0, 0]}, 'io');
    // ---- the lightning runs past: the eyes on the water before the feet, the right foot goes back, the arms leave the body; then the hand goes to the hilt and the eyes to her ----
    const R = RING, OUT = {aL: [17, 0, 17, 40], aR: [-6, 0, -15, 30]};
    tr.hold(R - 6, 'head', 'tor', 'aL', 'aR', 'hip', 'rot'); tr.at(R - 1, {head: [-19, -6, 0], tor: [-6, 0, 0]}, 'io');
    step(tr, 'R', R, R + 7, [.17, -.36], .08);
    tr.at(R + 4, {hip: [.02, -.085, -.07], rot: [0, 13, 0], tor: [-9, -2, -2], ...OUT}, 'o'); tr.at(R + 9, {hip: [.03, -.10, -.14], rot: [0, 16, 0], tor: [-11, 1, 0]}, 'o');
    tr.hold(R + 9, 'head'); tr.at(R + 18, {head: [4, -20, 0]}, 'io');
    tr.hold(R + 14, 'hip', 'rot', 'tor', 'aL', 'aR'); tr.at(R + 30, {hip: [.02, -.045, -.12], rot: [0, 12, 0], tor: [-5, 7, 0], aL: AT_HILT.aL}, 'io'); tr.at(R + 28, {head: [3, -20, 0]}, 'io');
    tr.at(R + 14, {pR: AT_HILT.pR}, 'l'); tr.hold(R + 15, 'wR'); tr.at(R + 30, {wR: 1}, 'io');
    for (let t = R + 14; t <= R + 34; t++) tr.at(t, {hR: onBack(tr, t).hR}, 'l');
  };
  // ---- e2: the hand on the hilt; to 홍련 at the right 1-9, her nod; ahead again 17-27; he draws 21-41 and stands in the stance of play from 49 on ----
  const op_e2 = tr => {
    tr.at(0, {...REST, ...PLAY_EASY, ...AT_HILT, wR: 1, ws: 1, br: 1}, 'l');
    tr.mv(1, 9, {head: [1, 40, -2], tor: [-3, 14, 1], rot: [0, 12, 0]}, 'io'); tr.mv(17, 27, {head: [3, -26, 0]}, 'io');
    for (let t = 0; t <= 21; t++) tr.at(t, onBack(tr, t), 'l');
    // off his back along the blade; then it swings out behind him and round his right side to the front (its edge down all the way), the shoulder leads it; the right foot goes back, the left one forward
    const {fR, fL, rot: turned, tor, hip, head, ...rest} = PLAY_READY, {hR, bd} = tr.sample(21), go = (t, hand, dir, ease) => tr.at(t, hold(hand, dir, [.35, -1, 0]), ease);
    go(25, hR.map((x, i) => x - .26 * bd[i]), bd, 'i'); go(30, [.54, 1.14, -.27], [-.62, -.42, -.66], 'i'); go(32, [.62, 1.10, -.13], [.10, -.42, -.90], 'l'); go(36, [.62, .99, .09], [.92, -.36, .05], 'l');
    tr.at(41, {hR: rest.hR, bd: rest.bd, bn: rest.bn}, 'o');
    step(tr, 'R', 22, 31, [fR[0], fR[2]], .07); step(tr, 'L', 31, 41, [fL[0], fL[2]], .07);
    tr.hold(19, 'rot', 'tor', 'hip', 'kR', 'kL', 'aR', 'aL', 'pR', 'br');
    tr.at(29, {rot: [0, 15, 0], tor: [-3, 17, 0], hip: [.03, -.045, -.03]}, 'io');
    tr.at(41, {rot: turned, tor: [-8, 0, 0], hip: [0, -.075, .01]}, 'io'); tr.at(42, {head: [4, -23, 0]}, 'io'); tr.at(49, {...rest, rot: turned, tor, hip, head, wR: 1, ws: 1, br: 0}, 'io');
  };
  return {
    op_e: {build: op_e, back: 0, steps: [4, 12, 20, 28, 37, 46, RING + 7], far: true, slow: null},
    op_e2: {build: op_e2, handback: [LEN.op_e2 - 5, LEN.op_e2]},
  };
};
