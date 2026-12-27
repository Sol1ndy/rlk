// p3_throw_open: his guard sends the wide cut back the way it came. The sword goes round to her right and she cannot hold it: it drags her after it into a lunge to that side, and there she hangs bent over on the end of the handle, the point in the water, her front and the disc open to him. She looks round at him first, then she straightens up
export default ({add, mul, way}) => {
  const L0 = {lead: 0}, held = (hand, dir, s = .8) => ({at: add(hand, mul(way(...dir), s)), dir});          // her hand and how far it holds below the middle of the handle: it slips to its end
  return {p3_throw_open: {
    from: ['p3_throw', 'h4'], push: .5, dig: [[7, 37, .8]],
    feet: [['l', 2, 7.5, [.30, .22, -6], {lift: .10}], ['r', 5.5, 10.5, [-.50, -.16, -44], {lift: .08}], ['r', 34.5, 39.5, 'rest', {lift: .10}], ['l', 38.5, 43.5, 'rest', {lift: .10}]],
    keys: [
      ...[[1, [-.98, 1.40, -.20], [-9, 5], .38], [2, [-1.18, 1.45, -.12], [-36, 11], .42], [3, [-1.24, 1.48, 0], [-65, 14], .50], [4, [-1.24, 1.46, .06], [-87, 12], .65], [6, [-1.24, 1.30, .08], [-99, 0]], [8.5, [-1.24, 1.04, .02], [-101, -10]], [11, [-1.22, .86, -.04], [-102, -14]], [14, [-1.20, .96, -.02], [-100, -11]],
        [20, [-1.22, .87, -.05], [-102, -13.5]], [26, [-1.20, .93, -.03], [-100, -11.5]], [33, [-1.21, .89, -.04], [-101, -12.5]], [36.5, [-1.14, 1.10, .04], [-100, 6]]].map(([t, h, d, s]) => [t, held(h, d, s), L0]),
      [6, {in: [['r', -.8, undefined, {slide: [.5, 6]}]]}], [7, {edge: 'down'}], [36, {edge: 'down'}],
      // the arm first, then the shoulders, then the hips and the feet; she bends down after the blade and breathes there twice
      [2.5, {hip: [4, -2, -2], chest: [-10, -8, -6], low: .15, w: .50, off: [0, -.10], nod: [8, -12, -4], l: [.78, .10, .24]}, L0], [5, {hip: [-12, 3, -7], chest: [-24, 1, -11], low: .16, w: .62, off: [-.06, -.04], nod: [0, -4, -4], l: [.76, .16, .16]}, L0],
      [8.5, {hip: [-20, 8, -12], chest: [-20, 7, -16], low: .27, w: .76, off: [-.10, 0], nod: [-20, 4, 0], l: [.70, .04, .06]}, L0], [11, {hip: [-24, 12, -14], chest: [-19, 13, -19], low: .36, w: .80, off: [-.12, 0], nod: [-32, 12, 0], l: [.64, -.22, .16]}, L0], [14, {hip: [-21, 9, -11], chest: [-17, 9, -15], low: .30, off: [-.10, 0], nod: [-34, 18, 0], l: [.56, -.36, .14]}, L0],
      [20, {hip: [-23, 12, -13], chest: [-18, 13, -18], low: .35, w: .78, nod: [-30, 22, 0], l: [.54, -.38, .20]}, L0], [26, {hip: [-21, 9, -11], chest: [-17, 9, -15], low: .30, nod: [-22, 16, 2], l: [.56, -.36, .15]}, L0], [32, {hip: [-22, 10, -12], chest: [-17, 11, -16], low: .32, w: .74, off: [-.10, 0], nod: [4, 2, 4], l: [.54, -.37, .19]}, L0],
      [37, {hip: [-14, 6, -6], chest: [-16, 7, -8], low: .22, w: .60, off: [-.05, 0], nod: [6, 0, 2]}, L0], [42, {hip: [-4, 2, 0], chest: [-4, 2, 0], low: .04, w: .5, off: [0, 0], nod: [0, 0, 0], r: [-.46, -.44, .16], l: [.46, -.50, .12]}, L0],
      [39, {in: [['a3', 0, undefined, {lead: 7}]]}, {off: 1.5}], [39.4, {at: [-1.38, 1.46, .08], dir: [-98, 44]}, L0], [42, {at: [-1.57, 1.59, .16], dir: [-74, 72]}, L0],
    ],
  }};
};
