// The last picture of scene f (tools/story/scene_f2.py, 1211 .. 1290; a skip lands at its tick 0): the armour lies cut in two round her, all five hands are on the great sword. Out of the last pose of p2_out she raises her head to him and the great sword comes down till its point is at him: 승부를 보자 (9);
// then the sword goes up again before her, and she bows her head behind it: that is how a duel begins. The last pose is the first one of p3_ready, which goes on from there
const by = {lead: 0}, S = {lead: 0, stop: true}, HOLD = {a1: .67, a2: .32, a3: 0, r: -.33, l: -.52}, ALL = Object.entries(HOLD);
const BEGIN = {low: -.005, w: .5, off: [0, .01], hip: [0, 1, 0], chest: [0, 3, 0], look: 0, nod: [0, 20, 0], foot_l: [.13, .03, 5], foot_r: [-.13, -.05, -5], at: [0, 1.69, .61], dir: [0, 80]};
const row = (k, L) => L.map(([t, v, x]) => [t, {[k]: v}, x || by]);
export default () => ({p3_f3: {
  blend: 1, far: true, start: BEGIN, to: {...BEGIN, in: ALL}, in: ALL,
  keys: [
    ...[0, 78].map(t => [t, {el_a1: [-2, 1, 2], el_a3: [3, .4, 1]}, by]), ...[12, 42].map(t => [t, {el_a1: [-2, 1, 2], el_a3: [2.4, -1.6, 1.2]}, by]), [56, {el_a2: 'auto'}, by], [78, {el_a2: [-2.9, .75, .4]}, by],          // (el_a2: where p3_ready has it)
    ...row('look', [[2, 0], [10, 1], [52, 1], [68, 0, S]]), ...row('nod', [[2, [0, 20, 0]], [10, [0, -1, 0]], [22, [0, 1, 1]], [30, [0, 5, 0]], [37, [0, 0, 0]], [52, [0, 1, 0]], [67, [0, 22, 0]], [74, [0, 20, 0], S]]),
    ...row('chest', [[3, [0, 4, 0]], [12, [0, -1, 0]], [30, [0, 2, 0]], [38, [0, -1, 0]], [52, [0, 0, 0]], [68, [0, 4, 0]], [75, [0, 3, 0], S]]), ...row('low', [[8, -.03], [30, -.012], [44, -.028], [66, .012], [76, -.005, S]]),
    ...row('at', [[1.5, [0, 1.70, .61]], [6, [-0.120, 1.560, 0.685]], [11, [-0.24, 1.34, 0.72]], [28, [-0.25, 1.36, 0.71]], [42, [-0.24, 1.34, 0.72]], [54, [-0.096, 1.580, 0.665]], [64, [0, 1.70, .61]], [76, [0, 1.69, .61], S]]),
    ...row('dir', [[1.5, [0, 81]], [6, [-25.0, 66.0]], [11, [-50, 42]], [14, [-50, 45.5]], [28, [-50, 44]], [42, [-51, 45]], [54, [-20.00, 64.0]], [64, [0, 80.5]], [77, [0, 80], S]]),
  ],
}});
