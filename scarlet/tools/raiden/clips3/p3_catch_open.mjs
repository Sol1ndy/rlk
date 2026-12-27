// p3_catch_open: the waiting hand is struck. The wrist folds back over itself, the arm goes after it, the disc after the arm, and she is dragged along to her left. The arm then hangs from its elbow until she has pulled herself together (36)
import {handAt} from './p3_catch.mjs';
export default ({UNDER, add, mul, unit, way}) => {
  const by = {lead: 0}, hand = handAt({add, mul, unit}), held = (h, dir, s = -.9) => ({at: add(h, mul(way(...dir), -s)), dir});      // held: the sword where her hand has it, s from the middle of the handle
  const limp = (W, fingers = [.24, -.90, -.36], look = [.62, .44, -.65]) => hand(W, fingers, look, [.5, 1, .1], {fist: 1, loose: .55});
  const body = (t, hip, chest, low, w, off, nod, l) => [t, {hip, chest, low, w, off, nod, ...(l && {l})}, by];
  return {p3_catch_open: {
    from: ['p3_catch', 17], push: .4, dig: [[3, 34, .7]], feet: [['l', 1.8, 5.3, [.36, -.14, 24], {lift: .08}], ['r', 5.3, 11.4, [-.20, -.30, -2], {lift: .05}], ['r', 34, 39, 'rest'], ['l', 38, 43.5, 'rest']],
    keys: [
      [1.1, {a3: hand([1.44, 2.02, .98], [.34, .52, -.78], [-.10, .84, .54], [.9, -.6, .1])}, by], [2.4, {a3: hand([1.70, 2.16, .42], [.45, .45, -.77], [.10, .80, .58], [.9, -.8, 0])}, by],
      [3.9, {a3: hand([2.02, 2.24, -.36], [.62, .10, -.78], [.36, .82, .44], [.7, .3, .2])}, by], [5.6, {a3: limp([2.10, 2.16, -.80], [.50, -.50, -.70], [.50, .80, -.20])}, by],
      [8.8, {a3: limp([1.98, 1.96, -.62])}, by], [14, {a3: limp([1.94, 1.92, -.54])}, by], [16.5, {a3: limp([1.96, 2.06, -.44])}, by], [20, {a3: limp([1.92, 1.88, -.56])}, by], [24, {a3: limp([1.94, 1.91, -.52])}, by], [27, {a3: limp([1.96, 2.04, -.42])}, by], [30.5, {a3: limp([1.92, 1.86, -.54])}, by],
      [33.2, {a3: hand([1.56, 1.25, -.75], [-.30, -.60, .74], [.60, -.70, -.30], [.9, .1, -.2], {fist: 1})}, by], [36, {a3: UNDER}, by],
      [1.8, {disc: [10, 0, 0]}, by], [4.2, {disc: [38, -4, -10]}, by], [5.6, {disc: [36, -4, -13]}, by], [10.5, {disc: [24, -3, -9]}, by], [16, {disc: [19, -3, -8]}, by], [20, {disc: [28, -4, -11]}, by], [24, {disc: [25, -3, -9]}, by], [27, {disc: [20, -3, -8]}, by], [30.5, {disc: [28, -4, -11]}, by], [37, {disc: [-5, 0, 2]}, by], [42, {disc: [0, 0, 0]}, by],
      body(1.1, [-10, 1, -1], [-10, -5, 0], .10, .60, [.02, -.05], [2, -6, -4]), body(2.8, [2, 2, 3], [14, -7, 7], .13, .46, [.06, -.08], [-4, -6, -8], [.62, .06, .26]), body(5.3, [24, 3, 6], [26, 3, 12], .22, .26, [.06, -.06], [10, 6, -10], [.58, -.14, .40]),
      // she breathes against the weight: up at 16 and 27, down again after it
      body(10.5, [22, 6, 5], [20, 9, 10], .26, .34, [.02, -.04], [6, 14, -6], [.44, -.30, .42]), body(16.5, [19, 4, 4], [15, 4, 8], .225, .36, [.02, -.05], [2, 4, -6], [.47, -.24, .42]), body(20.5, [22, 7, 5], [21, 10, 10], .265, .33, [.03, -.04], [6, 16, -6], [.44, -.32, .41]),
      body(24, [22, 6, 5], [20, 8, 10], .255, .34, [.02, -.04], [6, 12, -6], [.44, -.30, .41]), body(27, [18, 4, 4], [14, 4, 8], .22, .38, [.01, -.05], [2, 4, -6], [.47, -.25, .41]), body(31, [21, 7, 5], [20, 9, 9], .26, .36, [.02, -.03], [4, 14, -6], [.45, -.31, .41]),
      body(37, [0, 2, 0], [-6, 2, 0], .06, .5, [0, 0], [0, 0, 0], [.48, -.48, .12]),
      // the sword is too heavy to come along: the handle slips through her hand to its very end, behind her back and out at her right side, and the point drops into the water like an anchor
      [4, {in: [['r', -.9, undefined, {slide: [0, 4]}]]}], [1, held([-.78, .85, -.58], [-79, -8], .28), by], [2, held([-.77, .88, -.54], [-82, -7.5], -.20), by], [3, held([-.78, .92, -.42], [-86, -12], -.68), by], [4, held([-.68, .93, -.33], [-90, -13]), by], [5.3, held([-.50, .96, -.02], [-95, -14]), by], [6.8, held([-.44, .97, .10], [-98, -15]), by],
      [10.5, held([-.42, .90, .10], [-100, -15]), by], [16.5, held([-.46, .98, .06], [-100, -15]), by], [20.5, held([-.42, .88, .10], [-101, -15]), by], [24, held([-.42, .90, .10], [-100, -15]), by], [27, held([-.47, .98, .05], [-100, -15]), by], [31, held([-.43, .90, .09], [-100, -15]), by],
      [35.5, {at: [-.92, 1.36, .22], dir: [-98, 34]}, by], [40, {in: [['a3', 0, undefined, {lead: 6.5}]]}, {off: 1}], [40.5, {at: [-1.32, 1.56, .22], dir: [-86, 70]}, by]],
  }};
};
