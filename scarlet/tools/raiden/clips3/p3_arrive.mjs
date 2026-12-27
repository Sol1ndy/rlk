// p3_arrive: she has come with the lightning, and no blow follows. Nobody sees her before tick 3 (api.BLINK): then her knees are just catching her, and she stands at 6.5, drawing in the foot behind her. What she carries comes to rest after her: the sword at 8, the golden disc, which drops in behind her from above and a little askew, at 9;
// the two empty arms appear stretched out to both sides and fold onto it, first the one on top, then the lower one
const by = {lead: 0}, spread = (at, look, fingers, el) => ['palm', {at, look, fingers, el, fist: 1}];
export default () => ({p3_arrive: {
  start: {low: .15, w: .5, off: [0, -.02], hip: [-4, 6, 0], chest: [-3, 10, 0], nod: [0, 4, 0], foot_r: [-.22, -.22, -16], l: [.56, -.22, .22], at: [-1.64, 1.46, .10], dir: [-84, 70], disc: [0, -7, 16], disc_off: [0, .30, -.16],
    a1: spread([1.60, 4.25, -.10], [-.1, .2, -.95], [.9, -.35, 0], [.3, .9, .3]), a2: spread([-1.40, 4.10, -.10], [.2, .1, -.95], [-.4, .9, 0], [-.9, .2, .3])}, push: .5,
  feet: [['r', 5, 8.5, 'rest', {lift: .07}]],
  keys: [
    [2.4, {low: .17, at: 'keep', dir: 'keep', disc: 'keep', disc_off: 'keep', a1: 'keep', a2: 'keep', hip: 'keep', chest: 'keep', l: 'keep'}, by],
    [3.7, {low: .21, hip: [-3, 8, 0], chest: [-3, 13, 0], nod: [0, 5, 0], at: [-1.62, 1.40, .10], dir: [-86, 67], l: [.52, -.30, .22]}, by],
    [6.6, {low: -.035, hip: [0, -1, 0], chest: [0, -2, 0], nod: [0, 0, 0]}, by], [9.2, {low: -.027, hip: [0, 1, 0], chest: [0, 0, 0]}, by], [8, {l: [.47, -.51, .11]}, by], [7.2, {at: [-1.69, 1.74, .16], dir: [-40, 87]}, by], [9.6, {at: [-1.68, 1.69, .16], dir: [-47.5, 86]}, by],
    [4.2, {disc: [0, -5, 9], disc_off: [0, .12, -.10]}, by], [6.4, {disc: [0, 3, -5], disc_off: [0, -.09, .02]}, by], [9, {disc: [0, 0, 1], disc_off: [0, .01, 0]}, by], [11, {disc: [0, 0, 0], disc_off: [0, 0, 0]}, by],
    [10, {a2: 'lie'}, by], [11.5, {a1: 'lie'}, by],
  ],
}});
