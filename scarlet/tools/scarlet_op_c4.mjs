// 홍련 on the way into the second phase (tools/story/scene_c4.py): op_c4, 1100 .. 1180 of scene c. The clip counts from 590, which is tick 1100 of the scene: all ticks in this file are 510 less than the scene's. From 634 (the scene's 1144) on she is petals.
//   590-598  the wind of the great blow: it strikes her at 592 and pushes the body back, she leans into it, the hat held fast      594 「낭자, 조심하게!」: her head goes round to the player at her left, the chest after it,
//   599-608  the right hand leaves the brim and goes to the mouth of the scabbard, the left arm goes out before the player; a nod with the last word (606)      622-634 back to what stands there
import {kit} from './scarlet_op_c2.mjs';
export default (KIT, LEN) => {
  const {one, row, nF, nP, HELD, LEAN, A} = kit(KIT, LEN);
  // she stands wide, seen from the front: both feet on the water side by side, the left one a little ahead, the legs nearly straight
  const WIDE = {pos: nP(-.01, -.010, .03 - A), fL: nF('L', .26, 0, -.12 - A), fR: nF('R', -.29, 0, -.14 - A), kL: [.30, 0, -1], kR: [-.45, 0, -1]};
  return [one('op_c4', {...HELD, ...LEAN, ...WIDE, rot: [-5, -6, 1], tor: [-12, 4, -3], head: [8, 1, 1], pR: [1, -.5, .25]}, 590,
    row('pos', [592.5, nP(-.02, -.045, .10 - A), 'o'], [598, nP(-.01, -.025, .02 - A)], [606, nP(.03, -.012, -.01 - A)], [620, nP(.025, -.008, -.005 - A)], [632, nP(0, -.008, .01 - A)], [640, nP(.005, -.012, .01 - A)]),
    row('tor', [592.5, [-1, 5, -4], 'o'], [598, [-15, 2, -3]], [605, [-8, -15, 0]], [609, [-10, -16, 0]], [620, [-7, -15, 0]], [630, [-6, 1, -3]], [640, [-5, 2, -3]]),
    row('rot', [598, [-5, -6, 1]], [607, [-3, -1, 1]], [620, [-3, -1, 1]], [632, [-3, -7, 1]]),
    row('head', [592.5, [3, 4, 2], 'o'], [596, [9, -6, 2]], [602, [15, -38, 3]], [606, [5, -42, 4]], [610, [16, -40, 3]], [620, [15, -39, 3]], [630, [19, -3, 1]], [640, [20, -1, 1]]),
    row('bwR', [598, 1], [606, 0]), row('hsR', [602, 0], [610, 1]), row('hR', [601, 'grip']),
    row('aR', [598, HELD.aR], [605, [44, 34, .82]], [610, [18, 14, .8]]), row('pR', [598, [1, -.5, .25]], [608, [.8, -.4, .7]]),
    row('aL', [597, LEAN.aL], [603, [58, 12, .90]], [607, [66, 20, .97]], [611, [62, 18, .95]], [621, [60, 17, .94]], [632, [36, -12, .70]]), row('pL', [597, HELD.pL], [605, [.6, -.8, .1]], [621, [.6, -.8, .1]], [632, HELD.pL]),
    row('hatT', [592.5, [-13, 5, .03], 'o'], [600, [-4, 3, .01]], [618, [0, 2, .0]], [628, [0, 1, 0]]),
  )];
};
