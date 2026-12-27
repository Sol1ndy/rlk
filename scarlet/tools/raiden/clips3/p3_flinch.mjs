// p3_flinch: her last blow was turned away. It begins where her own hand has struck; the blade springs up from his guard and takes the arm, the chest and the head with it, the front foot is pulled back under her. The disc jerks after her, and a3 catches the sword and stands it up again.
// Whatever hand has really struck last: the first three ticks are the way from there to the pose of tick 3, and that one is the picture that counts
const by = {lead: 0};
export default () => ({p3_flinch: {
  start: {at: [-.77, 1.47, .28], dir: [26, 0], hip: [4, 3, 0], chest: [5, 4, 2], off: [0, -.20], low: .15, w: .40, l: [.80, -.22, -.08], foot_l: [.20, .28, 4], foot_r: [-.26, -.12, -10]}, in: [['r', -.5]], blend: 3, push: .5,
  feet: [['l', .5, 5.5, 'rest', {lift: .10}], ['r', 5.5, 9.5, 'rest', {lift: .05}]],
  keys: [
    [3, {low: .07, w: .55, off: [.02, -.10], hip: [0, -5, 2], chest: [-6, -13, 4], nod: [0, -20, 4], l: [.72, .12, .20], at: [-1.06, 2.14, .22], dir: [-34, 58]}, by], [1.5, {at: [-.96, 1.80, .24], dir: [6, 28]}, by],
    [5.5, {low: .15, w: .60, off: [0, -.04], hip: [-3, -3, 0], chest: [-6, -5, 1], nod: [0, -8, 0], l: [.62, -.22, .24], at: [-1.32, 1.86, .20], dir: [-62, 74]}, by], [8, {low: .06, w: .5, off: [0, .02], hip: [0, 3, 0], chest: [0, 4, -1], nod: [0, 5, 0], at: [-1.60, 1.71, .17], dir: [-56, 83]}, by],
    [5.5, {in: [['a3', 0, undefined, {lead: 4}]]}, {off: 1}], [7, {r: [-.74, -.10, .22]}, by], [5, {disc: [-2, -7, 3], disc_off: [0, .05, -.06]}, by], [8, {disc: [1, 2, -1], disc_off: [0, -.02, 0]}, by],
  ],
}});
