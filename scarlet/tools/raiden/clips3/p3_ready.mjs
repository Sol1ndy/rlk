// p3_ready: the first picture of the third phase. What was the armour lies cut in two on the water; inside of it she stands with her head bowed, and five hands hold one sword upright before her. She lifts her head and looks at him; then one hand after the other lets go and goes home, a1 over her head, a2 round her right side,
// her left, her right one. With the last two the sword goes over to her right, leaning out as a heavy thing does that is carried; there a3 holds it alone and stands it upright, and the fight begins.
// Tick 0 is the last pose of p2_out: hips, chest, head, feet and both her own hands
const by = {lead: 0}, HOLD = {a1: .67, a2: .32, a3: 0, r: -.33, l: -.52}, held = (...L) => L.map(h => [h, HOLD[h]]);
export default () => ({p3_ready: {
  start: {low: -.005, w: .5, off: [0, .01], hip: [0, 1, 0], chest: [0, 3, 0], look: 0, nod: [0, 20, 0], foot_l: [.13, .03, 5], foot_r: [-.13, -.05, -5], at: [0, 1.69, .61], dir: [0, 80]}, in: held('a1', 'a2', 'a3', 'r', 'l'), far: true,
  feet: [['r', 23, 27, 'rest', {lift: .04}], ['l', 31, 35, 'rest', {lift: .04}]],
  keys: [
    [1.5, {look: 'keep', nod: 'keep', hip: 'keep', chest: 'keep', low: 'keep'}, by], [9.5, {look: 1, nod: [0, 0, 0], hip: [0, 0, 0], chest: [0, 0, 0], low: -.027}, by],
    ['let1', {in: held('a2', 'a3', 'r', 'l')}, {off: 0}], ['let2', {in: held('a3', 'r', 'l')}, {off: 0}], ['let3', {in: held('a3', 'r')}, {off: 0}], ['let4', {in: held('a3')}, {off: 0}],
    [18, {at: 'keep', dir: 'keep'}, by], [25.5, {at: [-.70, 1.77, .62], dir: [-76, 58]}, by], [28.5, {at: [-1.08, 1.78, .56], dir: [-82, 58]}, by], [32.5, {at: [-1.88, 1.78, .32], dir: [-80, 68]}, by], [38.5, {at: [-1.68, 1.69, .16], dir: [-47.5, 86]}, by],
    [24, {chest: 'keep'}, by], [31, {chest: [-7, 1, -2]}, by], [39, {chest: [0, 0, 0]}, by],
    // the elbow of a3 goes from her left over her head and behind her to her back, where it rests: evenly, as soon as a1 is out of its way. Over her head the sword leans, or the forearm would lie along the handle; behind her the arm is almost stretched, or the elbow would go through the disc
    [0, {el_a1: [-2, 1, 2]}, by], [9, {el_a1: [-2, 1, 2]}, by], [12, {el_a1: 'auto'}, by], ...[[0, [3, .4, 1]], [11, [3, .4, 1]], [16, [2.2, 2.4, .9]], [20, [.5, 3.2, .8]], [24, [-1.2, 3, -.2]], [27, [-2, 2, -1.4]], [30, [-1.8, 1, -2.4]], [33, [-1, -.6, -2.8]], [35.5, [-.2, -1.9, -2.2]], [38, [.4, -2.6, -1.4]]].map(([t, el_a3]) => [t, {el_a3}, by]),
  ],
}});
