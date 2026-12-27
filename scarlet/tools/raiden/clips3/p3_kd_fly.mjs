// p3_kd_fly: the blow folds her over it, her feet leave the water (2), her trunk goes over backwards while arms, legs and sword still come after it. Her shoulders strike first (11), the legs fly on over her, she bounces once (15) and the heels come down last (18).
// Her own right hand has caught the sword, and it does not let go. The disc and the black arms come two ticks behind her: they are drawn after her with the hands ahead and fall down on both sides
import {LIE, thrown} from './p3_down.mjs';
const {foot_l, foot_r, disc_off, ...lie} = LIE, arms = thrown(0), by = {lead: 0}, road = (at, el) => ['road', {at, el}];
const air = [[2, 0], [3, .13], [4, .23], [5.5, .32], [7, .32], [8.5, .22], [10, .08], [11, 0], [12, .05], [13, .07], [14, .05], [15, 0]].map(([t, air]) => [t, {air}, by]);
export default () => ({p3_kd_fly: {last: true, far: true, push: .3, to: {...LIE, ...arms}, feet: [['l', 2, 16.5, foot_l, {lift: .44, late: .95}], ['r', 2.4, 7, [-.21, .10, -16], {lift: .24, late: .9}], ['r', 7, 18.5, foot_r, {lift: .46, late: .8}]], keys: [
  ...air, [3.4, {in: [['r', -.5]]}, {off: .6}],
  [1.6, {low: .13, hip: [-8, 8, 0], chest: [-4, 24, -3], off: [0, -.10], nod: [0, 12, 0], r: [-.62, -.24, .20]}, by],
  [3.4, {at: [-1.16, 1.70, .12], dir: [-60, 70]}, by],
  [4.5, {low: .10, hip: [-10, -22, 0], chest: [-6, 26, -2], off: [0, -.40], at: [-1.12, 1.55, .20], dir: [-50, 54], l: [.44, .06, .48], nod: [0, 16, 0], look: .6}, by],
  [8, {low: .24, hip: [-6, -56, 0], chest: [-3, 12, 0], off: [0, -.54], at: [-1.14, .95, .05], dir: [-40, 26], l: [.66, .14, .30], nod: [0, 4, 0], look: .1}, by],
  [11, {...lie, chest: [0, 1, 0], nod: [0, 3, 0], at: [-1.17, .24, -.40], dir: [-32, 8], edge: LIE.edge}, {...by, snap: ['low', 'hip']}], [12.4, {at: LIE.at, dir: [-31, -1.5]}, by],
  [13.2, {hip: [0, -78, 0], chest: [0, 12, 0], nod: [2, 14, 0]}, by], [16, {hip: [0, -86, 0], chest: [0, 5, 0], nod: [2, 4, 0], dir: LIE.dir}, by], [20, lie, by],
  [4, {a1: 'keep', a2: 'keep'}], [8, {a1: road([.75, 2.15, -.10], [.8, .6, .2]), a2: road([-1.00, 2.10, -.30], [-.8, .6, 0]), a3: road([-1.35, 1.10, -.70], [-.2, .8, -.4])}, by], [1, {disc_off: [0, 0, 0]}, by], [4, {disc_off: [0, 0, -.60]}, by], [6.5, {disc_off: [0, -.28, -.35]}, by], [8.5, {disc_off: [0, -.55, -.05]}, by], [11, {disc_off: [0, -.05, 0]}, by], [14.5, {disc_off}, by], ...[13, 15, 17, 20].map(t => [t, arms, by]),
]}});
