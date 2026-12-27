// p3_rise: she rolls up over the standing knee, head and chest first, the left hand pushes the water away, the right leg is drawn in under her. The sword comes up beside her until its handle stands on the ground: on it she pulls herself up from the knee. The disc rises behind her, two of
// the arms climb back onto it, a2 with its hand close before it (a fist up beside the blade would draw the eye), and a3 takes the sword where it stands
import {thrown} from './p3_down.mjs';
const by = {lead: 0}, road = (at, el) => ['road', {at, el}], {a3} = thrown(1);
export default () => ({p3_rise: {from: ['p3_down', 0], far: true, push: .4, feet: [['r', .5, 4.5, [-.24, .14, -14], {lift: .07}], ['r', 5, 11.5, [-.20, -.44, -36], {lift: .03, via: [-.14, 0]}], ['l', 13, 16, 'rest', {lift: .04}], ['r', 15, 18.5, 'rest', {lift: .06}]], keys: [
  [3.3, {low: .55, hip: [-2, -72, 0], chest: [-3, 32, -3], look: .6, nod: [0, 6, 0], l: [.70, -.24, -.22], at: [-1.18, .30, .05], dir: [-38, 10]}, by],
  [5.8, {low: .47, hip: [-6, -30, -2], chest: [-6, 30, -6], off: [0, -.28], look: 1, nod: [0, 0, 0], l: [.52, -.42, -.14], at: [-1.00, .84, .26], dir: [-48, 48]}, by],
  [8.8, {low: .34, hip: [-12, 8, -3], chest: [-8, 22, -6], off: [0, -.02], l: [.42, -.36, .34], at: [-.86, 1.13, .38], dir: [-60, 80]}, by], [11, {low: .305, hip: [-10, 10, -2], chest: [-10, 20, -5], off: [0, 0], at: [-.87, 1.12, .40], dir: [-60, 80]}, by],
  [13.6, {low: .20, hip: [-7, 12, 0], chest: [-7, 14, -3], w: .42, off: [-.03, .05], at: [-.92, 1.12, .39]}, by], [17.6, {low: .04, hip: [-2, 2, 0], chest: [-2, 3, 0], w: .52}, by], [16, {off: [.02, .16]}, by], [18.6, {off: [.004, .03]}, by],
  [8, {in: [['r', .3, undefined, {slide: [3, 8]}]]}], [15, {in: [['a3', 0, undefined, {lead: 6}]]}, {off: .5}],
  [0, {a3}], [2, {a1: 'keep', a2: 'keep', a3: 'keep'}], [5.5, {a2: road([-1.42, 1.40, -1.18], [-.6, .3, -.3])}, by], [8, {a2: road([-1.12, 2.20, -.40], [-.9, -.3, -.2])}, by], [11, {a2: road([-.62, 2.98, .24], [-.8, .2, -.2])}, by], [14.5, {a2: 'lie'}, by], [15.5, {a1: 'lie'}, by], [8, {disc_off: [0, -.35, 0]}, by], [13, {disc_off: [0, 0, 0]}, by], [17, {r: [-.72, -.14, .24]}, by],
]}});
