// p3_grog_in: her guard is broken. She is thrown open, the sword tips over to her right, and a3 loses it; her own hand is still on the handle, it runs through her fingers until the blade stands in the water, and she hangs on it. Then the left knee gives way,
// the head falls last. The black arms come down two ticks behind her: a3 swings through behind her back to her left; a2 falls elbow first, close before the disc, and its hand trails: behind her
// right shoulder down and out under her own arm, on the inner side of the blade (round the outside it would go through the blade, and a hand that flies up high looks like a wave)
import {kneel, by, hang, road} from './p3_grog.mjs';
export default kit => {
  const {held, KNEE} = kneel(kit), {at, dir, hip, chest, off, l, nod, disc, disc_off, a1, a2, a3, el_a1, el_a2, el_a3} = KNEE;
  return {p3_grog_in: {
    last: true, dig: [[4, 12, 2.6]], push: .4, to: KNEE, feet: [['r', 1, 6, KNEE.foot_r, {lift: .13}], ['l', 5.5, 9.5, KNEE.foot_l, {lift: .08}]],
    keys: [
      [3.4, {in: [['r', -.4]]}, {off: .6}], [7.8, {in: [['r', .5, undefined, {slide: [4.2, 7.6]}]]}],
      [3.4, held([-.95, 1.40, .04], [-86, 58], -.4), by], [4.8, held([-.99, 1.44, .12], [-92, 14], -.3), by], [6, held([-.97, 1.50, .28], [-90, -26], .1), by], [7.6, {at, dir}, by],
      [1.5, {r: [-.62, -.30, .16]}, by], [3, {low: .05, hip: [-6, -5, 1], chest: [-6, -11, 2], off: [0, -.06], nod: [0, -14, 0], l: [.52, -.04, .42]}, {lead: {hip: .5, chest: 0}}],
      [6.2, {low: .16, hip: [-20, 5, -4], chest: [-16, 8, -9], off: [-.02, .10], nod: [2, 6, 0], l: [.62, -.12, .30]}, by], [9.4, {low: KNEE.low, hip, chest, off, l}, {...by, snap: 'low'}], [11, {nod, disc, disc_off}, by],
      [3, {a1: 'keep', a2: 'keep'}], [6, {a2: road([-.62, 3.15, -.50], [-.9, -.2, -.2])}, by], [7.9, {a2: road([-1.30, 2.0, -.08], [-.4, -.8, -.4])}, by], [9.8, {a2: road([-1.18, .78, .18], [-.5, -.3, -.8])}, by], [7, {a3: hang([-.25, .75, -.95], [.6, -1, -.4])}, by], [9.4, {a3: hang([.90, .45, -.50], [.8, -.6, -.4])}, by],
      [11.5, {a1, a2, a3}, by], [7, {el_a1: 'keep', el_a3: 'keep'}], [10, {el_a1, el_a3}, by],
      [5, {el_a2: 'keep'}], [7, {el_a2: [-.8, -.5, -.3]}, by], [9, {el_a2: [-.6, -.45, -.65]}, by], [11.5, {el_a2}, by],
    ],
  }};
};
