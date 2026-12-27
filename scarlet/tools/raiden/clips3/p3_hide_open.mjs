// p3_hide_open: his guard throws the blade up and back over her right side, and it falls in behind the disc, where it had been hidden before. There it is caught: the handle out at her right, the point above the rim. a2 tears at it twice, the whole disc goes along and its halves gape;
// then a1 strikes at the point, at 32 the sword is out, and a3 has the handle again. It begins where p3_hide_a strikes; whatever hand has really struck last, the first three ticks are the way from there to the pose of tick 3
import {add, qr, unit} from '../raiden_kit.mjs';
import {discQ} from '../raiden3_pose.mjs';
import {hiding} from './p3_hide_a.mjs';

const by = {lead: 0};
// the caught sword in the frame of the disc: the middle of the handle outside the rim, the blade behind the upper half, its edge to the middle. caught(tick, middle of the disc, [turn, lean, tilt], pull, gap): both together; pull: so many degrees the hand has the handle away from the disc
const G = [-2.50, -.11, -.30], Y = [.866, .5, 0], Z = [.5, -.866, 0];
const caught = (t, C, a, pull = 0, gap = .02) => { const q = discQ(a); return [t, {disc_at: C, disc: a, gap, at: add(C, qr(q, add(G, [0, 0, pull * .02]))), dir: qr(q, unit(add(Y, [0, 0, -Math.tan((2 + pull) * Math.PI / 180)]))), edge: qr(q, Z)}, by]; };

export default KIT => { const {firm, road} = hiding(KIT); return {
  p3_hide_open: {
    from: ['p3_hide_a', 'h3'], start: {a3: ['palm', {at: [1.585, 1.54, -.538], look: [.561, .613, -.556], fingers: [.102, -.718, -.688], fist: 1}]}, push: .5,        // start: this hand is empty and on its way home there, `from` alone does not know how it is turned
    feet: [['l', 1.5, 7, [.26, -.20, 12], {lift: .14}], ['r', 9, 14, [-.30, .02, -14], {lift: .06}], ['l', 29.5, 35.5, 'rest'], ['r', 34, 40, 'rest']],
    keys: [
      // up, over and down behind the disc, where it strikes at 8
      [1.5, {at: [-1.35, 2.02, .12], dir: [.10, .35, .93]}, by], [3, {at: [-1.52, 2.22, .10], dir: [-.25, .80, .55]}, by], [4.5, {at: [-1.78, 2.36, -.15], dir: [-.38, .92, 0]}, by], [6, {at: [-2.15, 2.35, -.65], dir: [-.15, .85, -.50]}, by],
      [1, {disc_pin: 0}, by], [5, {disc_pin: 1, disc_at: [-.03, 2.50, -.80], disc: [-4, 0, 0]}, by],
      caught(8, [-.02, 2.50, -.74], [-2, 2, -2]), caught(9.5, [-.05, 2.47, -.64], [6, 12, -9]), caught(12, [-.06, 2.46, -.80], [-5, 2, -5]),
      // it does not come at the first pull (16), and hangs at the second one until 28
      caught(16, [0, 2.46, -.70], [16, 8, -14], 5, .08), caught(18.5, [-.08, 2.46, -.82], [-7, 1, -4]), caught(23, [.02, 2.44, -.66], [20, 10, -19], 6, .10), caught(27.5, [.02, 2.43, -.66], [23, 11, -21], 7, .14),
      [28.8, {gap: .14}, by], [29.8, {gap: 0}, by], [31, {disc_at: [0, 2.52, -.84], disc: [-12, -4, 9]}, by], [34, {disc_at: [0, 2.55, -.82], disc: [5, 2, -4]}, by], [37, {disc_at: [0, 2.57, -.83], disc: [-1, 0, 1]}, by], [35, {disc_pin: 1}, by], [40, {disc_pin: 0}, by],
      [29.5, {at: [-2.40, 2.30, -.92], dir: [.45, .72, -.53]}, by], [31.5, {at: [-2.06, 2.16, -.45], dir: [-.18, .93, -.32]}, by], [34, {at: [-1.78, 1.84, 0], dir: [-.30, .95, .02]}, by], [37.5, {at: [-1.68, 1.70, .14], dir: [-.08, .99, .06]}, by], [41, {at: [-1.68, 1.689, .157], dir: [-.049, .998, .045]}, by],
      [33.5, {in: [['a3', 0, undefined, {lead: 6.5}]]}, {off: 1}],
      // a1 swings back at the second pull and strikes the point down from above; a3 goes under the disc and behind her to where the handle will be
      [5, {a1: road([1.70, 2.80, -.40])}], [9, {a1: road([1.75, 3.75, -.42])}], [16, {a1: road([1.62, 3.95, -.42])}], [22, {a1: road([1.72, 3.85, -.42])}], [26.5, {a1: road([1.60, 4.55, -.60])}], [28.5, {a1: road([.28, 4.62, -1.12])}], [30.5, {a1: road([.85, 4.62, -.80])}], [38.5, {a1: 'lie'}],
      ...firm('a1', [[24, [.7, .4, .6]], [27, [.6, .25, .75]], [29, [.6, .25, .75]], [31, [.7, .4, .6]]]),
      [4, {a3: road([1.62, 2.10, -.42])}], [9, {a3: road([1.62, 2.60, -.42])}], [22, {a3: road([1.62, 2.60, -.42])}], [25, {a3: road([1.45, 1.60, -.40])}], [27.2, {a3: road([.90, .95, -.62])}], [29.2, {a3: road([0, .85, -.66])}], [31.2, {a3: road([-.95, 1.20, -.40])}],
      // she is thrown back, turns after the sword, and leans away from it at every pull. Her right hand is before her breast while the elbow of a2 comes up beside her shoulder
      [3, {r: [-.10, -.12, .46]}, by], [5, {r: [-.10, -.05, .46]}, by], [7.5, {r: [-.45, 0, .42]}, by],
      [5, {hip: [-10, -6, -2], chest: [-14, -11, -6], low: .08, w: .42, off: [0, -.06], nod: [-6, -8, -3], l: [.80, .16, .10]}, {lead: {hip: .5, chest: 0}}],
      [10, {hip: [-8, 2, -2], chest: [-10, 6, -5], low: .16, w: .55, off: [-.02, 0], nod: [-24, 6, -6], r: [-.70, -.20, .10], l: [.72, -.10, .20]}],
      [16, {hip: [4, 4, 3], chest: [12, 6, 8], low: .19, w: .40, off: [.03, .03], nod: [-14, 4, 4], r: [-.66, -.30, .20], l: [.66, -.22, .06]}], [19, {hip: [-6, 1, -1], chest: [-9, 0, -4], low: .13, w: .52, off: [0, -.01], nod: [-26, 2, -5], r: [-.70, -.16, .06], l: [.70, -.14, .16]}],
      [24, {hip: [8, 6, 4], chest: [18, 9, 10], low: .22, w: .36, off: [.05, .05], nod: [-10, 6, 6], r: [-.62, -.36, .26], l: [.64, -.26, 0]}], [28, {hip: [9, 7, 5], chest: [21, 10, 12], low: .24, w: .33, off: [.06, .05], nod: [-12, 6, 6]}],
      [31.5, {hip: [-6, -3, -2], chest: [-11, -5, -5], low: .07, w: .56, off: [0, 0], nod: [6, -6, -3], r: [-.62, -.28, .06], l: [.68, -.10, .16]}], [41, {hip: [0, 1, 0], chest: [0, 1.5, 0], low: -.027, w: .5}],
    ],
  },
}; };
