// p3_grog_out: she comes to herself. The head first; then she draws the sword out of the water while she gets up, it rises at her right, and a3, which has come round behind her back, takes it again and stands it up. The other two climb back onto the disc
import {kneel, by, hang, road} from './p3_grog.mjs';
export default kit => {
  const {held, KNEE: {at, dir, el_a1, el_a2, el_a3}} = kneel(kit);
  return {p3_grog_out: {
    from: ['p3_grog', 0], dig: [[0, 11, 2.6]], push: .4, feet: [['l', 7, 12, 'rest', {lift: .10}], ['r', 11.5, 17, 'rest', {lift: .10}]],
    keys: [
      [4.5, {look: .9, nod: [0, 0, 0], low: .30, off: [.03, .02], chest: [-10, 12, -8]}, by], [9, {low: .17, off: [.02, .05], hip: [-12, 9, -2], chest: [-8, 8, -3]}, by], [13.4, {low: .08, hip: [-4, 4, 0], chest: [-3, 3, 0]}, by], [17.4, {low: -.01}, by],
      [5.5, {at, dir}, by], [8, held([-.96, 1.52, .36], [-100, -46], .3), by], [10, held([-1.0, 1.46, .28], [-106, -10], -.1), by], [12, held([-.98, 1.40, .20], [-98, 32], -.4), by], [15.5, {at: [-1.46, 1.64, .20], dir: [-80, 74]}, by],
      [12.5, {in: [['r', -.4, undefined, {slide: [7, 12]}]]}], [13.5, {in: [['a3', 0, undefined, {lead: 5}]]}, {off: 1}],
      [4, {a3: 'keep'}], [6.4, {a3: hang([.90, .45, -.50], [.8, -.6, -.4])}, by], [8.6, {a3: hang([-.25, .75, -.95], [.6, -1, -.4])}, by],
      // a2 draws its hand back behind the blade while it is still low and lifts it close before the disc, the elbow swings out under it: a fist raised against the sky beside the sword would draw the eye
      [5, {a1: 'keep'}], [3.5, {a2: 'keep'}], [6, {a2: road([-1.38, .54, .04], [-.9, .2, -.5])}, by], [8.5, {a2: road([-1.28, 1.75, -.30], [-.9, .3, -.4])}, by], [11.5, {a2: road([-.85, 3.05, -.40], [-.8, .5, -.4])}, by], [15.5, {a2: 'lie'}, by], [16, {a1: 'lie'}, by],
      [0, {el_a1, el_a2, el_a3}, by], [3, {el_a1, el_a2, el_a3}, by], [7, {el_a1: 'auto', el_a2: 'auto', el_a3: 'auto'}, by],
    ],
  }};
};
