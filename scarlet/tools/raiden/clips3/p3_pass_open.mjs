// p3_pass_open: his guard throws the blade up again and the black arm goes with it, over to her right until the point stands in the water behind her. The disc turns after it, she gives a step back and stands there with both arms spread, until a3 has the handle again
export default () => ({
  p3_pass_open: {
    from: ['p3_pass', 'h5'], push: .5,
    feet: [['l', 1.5, 8, [.28, -.36, 16], {lift: .16}], ['r', 9, 14, [-.34, -.16, -14], {lift: .06}], ['l', 35, 41, 'rest'], ['r', 39, 45, 'rest']],
    keys: [
      // the sword springs up from his guard and drags the arm that holds it over to her right and back, until the point stands in the water behind her
      [2.5, {at: [-.30, 2.72, .42], dir: [-30, 28]}, {lead: 0}], [4.5, {at: [-.66, 2.90, .34], dir: [-52, 60]}, {lead: 0}], [6.5, {at: [-1.04, 2.62, .04], dir: [-80, 52]}, {lead: 0}], [9.5, {at: [-1.46, 2.28, .02], dir: [-93, 4]}, {lead: 0}], [12, {at: [-1.54, 2.06, 0], dir: [-98, -29]}, {lead: 0}], [14, {dir: [-99, -26]}, {lead: 0}], [16.5, {at: [-1.52, 2.02, .02], dir: [-98, -29]}, {lead: 0}], [30, {at: [-1.46, 1.96, .06], dir: [-95, -28]}, {lead: 0}],
      [4, {nod: [-6, -14, -5]}], [9, {nod: [-10, -6, -4]}], [17, {nod: [4, 16, 3]}], [25, {nod: [-3, 7, -4]}], [30, {nod: [0, 9, 0]}], [35, {nod: [0, 0, 0]}],
      [5, {hip: [-8, -7, -2], chest: [-14, -13, -7], low: .06, w: .40, off: [0, -.06], r: [-.86, .20, -.12], l: [.84, .24, .04], disc: [-8, -7, 9]}, {lead: {hip: .5, chest: 0}}],
      [12, {hip: [-10, -5, -3], chest: [-20, -9, -9], low: .20, w: .44, off: [0, -.02], r: [-.90, .02, .02], l: [.88, .10, .10], disc: [4, -3, -4]}, {lead: {hip: .5, chest: 0}}],
      [18, {hip: [-5, 5, 2], chest: [-11, 11, 6], low: .15, w: .56, off: [.02, .02], r: [-.82, -.24, .10], l: [.82, -.04, .18], disc: [3, 2, 4]}], [25, {hip: [-9, 1, -2], chest: [-16, 1, -5], low: .22, w: .44, off: [-.02, -.01], r: [-.88, -.08, 0], l: [.86, -.16, .08], disc: [-1, -1, -2]}], [30, {hip: [-7, 4, 0], chest: [-12, 7, 0], low: .17, w: .50, r: [-.66, -.34, .26], l: [.80, -.24, .10], disc: [0, 0, 0]}],
      [36, {at: [-1.46, 1.66, .10], dir: [-92, 34], hip: [-6, 3, 0], chest: [-8, 4, -1], low: .10, w: .5, r: [-.48, -.40, .26], l: [.54, -.46, .10]}, {lead: 0}], [26, {el_a3: [.5, -1, -.3]}, {stop: true}], [42, {el_a3: [.5, -1, -.3]}, {stop: true}], [34, {in: [['a3', -.34, undefined, {lead: 8}]]}, {off: 2}], [40, {in: [['a3', 0]]}], [41, {at: [-1.62, 1.60, .20], dir: [-64, 76]}, {lead: 0}],
    ],
  },
});
