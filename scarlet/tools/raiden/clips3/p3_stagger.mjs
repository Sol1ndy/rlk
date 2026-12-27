// p3_stagger: a skill has hit her in the middle of the body. She folds over it, the left foot is pulled back under her, the left hand goes to her belly; the sword grows too heavy for a3 and sinks to the side. Two ticks behind her the disc lurches and the two arms that lie on it slip off its rim.
// Then she straightens up and everything is drawn back to its place
const by = {lead: 0}, road = (at, el) => ['road', {at, el}];
export default () => ({p3_stagger: {push: .5, feet: [['l', 0, 5, [.22, -.14, 14], {lift: .10}], ['l', 9, 13, 'rest', {lift: .10}]], keys: [
  [4, {low: .20, w: .62, off: [-.04, -.10], hip: [4, 10, -4], chest: [8, 28, -7], nod: [0, 14, 0], look: .5, l: [.10, -.26, .34], r: [-.70, -.10, .10]}, by], [7, {low: .27, w: .66, off: [-.06, -.04], hip: [2, 13, -5], chest: [6, 27, -8], nod: [0, 20, 0], look: .4, l: [.10, -.28, .32], r: [-.66, -.26, .16]}, by],
  [10.5, {low: .15, w: .55, off: [-.02, 0], hip: [0, 6, -2], chest: [1, 12, -4], nod: [0, 7, 0], look: .8, l: [.26, -.36, .34], r: [-.54, -.42, .16]}, by],
  [4, {at: [-1.62, 1.56, .10], dir: [-76, 66]}, by], [7.5, {at: [-1.58, 1.38, .08], dir: [-86, 46]}, by], [11, {at: [-1.62, 1.60, .14], dir: [-70, 72]}, by],
  [6, {disc: [5, 8, -9], disc_off: [0, -.20, .02]}, by], [10, {disc: [-2, -2, 3], disc_off: [0, .03, 0]}, by],
  [2, {a1: 'keep', a2: 'keep'}], [7, {a1: road([1.20, 1.30, -.05], [.8, .3, .4]), a2: road([-.15, 3.35, .15], [-.9, .4, 0])}, by], [13, {a1: 'lie', a2: 'lie'}, by],
]}});
