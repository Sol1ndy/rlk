// p3_empty_open: all four are parried, and nothing is left to hold her. She falls forward after her own hand, catches herself on the sword, whose blade goes into the water at her right, and hangs there with two black arms limp before her, until she gets up and a3 has the handle again
export default ({home}) => ({
  p3_empty_open: {
    from: ['p3_empty', 'h4'], push: .4, dig: [[4, 36, .95]],
    feet: [['r', 1.5, 7, [-.30, .40, -14], {lift: .08}], ['l', 34, 40, 'rest'], ['r', 38, 44, 'rest']],
    keys: [
      // his guard throws the hand aside and nothing holds her any more: she falls after it, and the sword she carries low at her right catches her, its blade in the water, the hand slipping to the end of the handle
      [3, {at: [-.84, .92, .24], dir: [-62, -8]}, {lead: 0}], [6, {at: [-1.20, .96, .90], dir: [-54, -16]}, {lead: 0}], [9.5, {at: [-1.36, .77, 1.27], dir: [-50, -26]}, {lead: 0}], [18, {at: [-1.35, .81, 1.25], dir: [-49, -25]}, {lead: 0}], [27, {at: [-1.36, .77, 1.27], dir: [-50, -26]}, {lead: 0}], [32, {at: [-1.14, .98, .78], dir: [-58, -13]}, {lead: 0}],
      [8, {in: [['r', -.65, undefined, {slide: [1.5, 8]}]]}], [36, {in: [['r', -.55, undefined, {slide: [30, 36]}]]}],
      [5, {hip: [14, 12, 2], chest: [16, 18, 6], low: .20, w: .40, off: [.02, .10], nod: [2, 8, 4], disc: [6, 3, -3], l: [.80, -.10, .20]}, {lead: {hip: 1, chest: 0}}],
      [10.5, {hip: [12, 14, 0], chest: [10, 20, -6], low: .32, w: .42, off: [.03, .10], nod: [-2, 16, -6], disc: [-3, 2, 6], l: [.62, -.34, .30]}, {lead: {hip: 1, chest: 0}}],
      [18, {hip: [10, 12, 0], chest: [8, 16, -4], low: .28, w: .45, off: [.02, .08], nod: [0, 12, -2], disc: [0, -3, 2], l: [.56, -.42, .28]}], [26, {hip: [11, 14, 0], chest: [10, 19, -5], low: .31, w: .43, off: [.03, .10], nod: [-3, 10, -4], disc: [1, 0, -1], l: [.58, -.42, .30]}],
      // the limp arms swing once and come to rest: the lower one before her right side over the sword, the upper one at her left, beside her face
      [1, {a2: 'keep'}], [4, {a2: ['palm', {at: [-.66, 1.02, 1.62], look: [-.5, -.5, .4], fingers: [-.5, -.5, .7], el: [-.5, .3, .8], fist: 1}]}], [10, {a2: ['hang', {at: [-.12, .62, 1.30], el: [-.5, .3, .8]}]}], [27, {a2: ['hang', {at: [-.12, .62, 1.30], el: [-.5, .3, .8]}]}], [38, {a2: 'lie'}],
      [4, {a1: 'keep'}], [12, {a1: ['hang', {at: [.90, 1, .80], el: [.7, .5, .5]}]}], [26, {a1: ['hang', {at: [.90, 1, .80], el: [.7, .5, .5]}]}], [37, {a1: 'lie'}],
      home(34.5, 11.5),
    ],
  },
});
