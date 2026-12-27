// p3_star_open: the lightning she has driven into the water runs back up the sword and throws both her hands off it. Two steps she staggers back and stands there bent, her numb hands before her, while the great sword goes on standing in the water alone. She looks up at him, goes back to it and draws it out
export default ({home}) => {
  const L0 = {lead: 0}, AT = [-.10, 1.42, .71], shakes = [[.5, 0], [1.5, 2.5], [3, -2], [4.5, 1.5], [6, -1], [7.5, .5], [9, 0]];     // the sword quivers when nobody holds it any longer
  return {p3_star_open: {
    from: ['p3_star', 'h6'], alone: true, raw: true, dig: [[0, 46, 4]],
    feet: [['l', 2.5, 6.5, [.26, -.36, 16], {lift: .10}], ['r', 6, 10.5, [-.24, -.80, -22], {lift: .09}], ['r', 29, 32.5, [-.24, -.22, -14], {lift: .09}], ['l', 31.5, 35, [.26, .12, 12], {lift: .09}], ['l', 38, 42, 'rest', {lift: .08}], ['r', 41, 45, 'rest', {lift: .08}]],
    keys: [
      [1.8, {in: []}, {off: 0}], [0, {edge: [1, 0, 0]}], [35.5, {edge: [1, 0, 0]}], ...shakes.map(([t, d]) => [t, {at: AT, dir: [120, -80 + d]}, L0]), [35.5, {at: AT, dir: [120, -80]}, L0],
      [1, {hip: [0, 10, 0], chest: [0, 6, 0], low: .33, w: .5, nod: [0, 2, 0]}, L0],
      [2.7, {hip: [5, -7, 2], chest: [5, -17, 4], low: .10, nod: [0, -16, 0], r: [-.48, .34, .30], l: [.56, .16, .30]}, L0],
      [4.3, {hip: [9, -12, 3], chest: [10, -22, 6], low: .07, w: .56, nod: [2, -12, 0], r: [-.56, .42, -.04], l: [.66, .14, -.08]}, L0],
      [6.8, {hip: [6, -4, 2], chest: [5, -8, 4], low: .15, w: .40, nod: [0, 4, 0], r: [-.62, .10, -.14], l: [.64, -.10, -.12]}, L0],
      [10.5, {hip: [-6, 13, -3], chest: [-6, 15, -3], low: .32, w: .54, nod: [0, 14, 0], r: [-.34, -.44, .36], l: [.26, -.40, .44]}, L0],
      [14, {hip: [-8, 11, -2], chest: [-8, 13, -3], low: .27, nod: [0, 12, 2], r: [-.16, -.42, .42], l: [.08, -.38, .46]}, L0], [20, {hip: [-8, 14, -2], chest: [-8, 18, -3], low: .32, nod: [0, 16, 2]}, L0], [26, {hip: [-7, 11, -2], chest: [-7, 14, -3], low: .28, nod: [0, 6, 1], r: [-.16, -.40, .44], l: [.08, -.36, .48]}, L0],
      [29.5, {hip: [-5, 12, -2], chest: [-5, 11, -2], low: .27, w: .50, nod: [0, -8, 0], r: [-.26, -.40, .40], l: [.24, -.38, .42]}, L0],
      [34.8, {hip: [-2, 11, 0], chest: [-8, 7, 0], low: .30, w: .48, nod: [0, 0, 0]}, L0], [36, {hip: [-2, 14, 0], chest: [-7, 11, 0], low: .38, w: .5}, L0],
      // the lightning has gone through the black arms too: they jump off the disc and hang from it, limp, on both sides of her, and the disc sinks to one side, until she has the sword again
      [2.5, {disc: [-6, 4, 6]}], [7, {disc: [8, -3, -16]}], [12, {disc: [5, 2, -11]}], [18, {disc: [6, 0, -14]}], [26, {disc: [5, 1, -13]}], [36, {disc: [0, 0, 0]}],
      [2, {a1: 'keep', a2: 'keep'}], ...[[11, 1.15, .30], [18, 1.07, .24], [26, 1.12, .28]].map(([t, y, z]) => [t, {a1: ['hang', {at: [1.10, y, z], el: [1, .3, .2]}]}, {stop: true}]), [37, {a1: 'lie'}],
      ...[[9, 1.20, .30], [16, 1.64, .16], [25, 1.02, .30]].map(([t, y, z]) => [t, {a2: ['hang', {at: [-1.15, y, z], el: [-1, .3, .3]}]}, {stop: true}]), [35, {a2: 'lie'}],
      [34.8, {in: [['r', .34, undefined, {lead: 4}], ['l', .60, undefined, {lead: 3}]]}],
      [36.3, {in: ['r']}], [40.2, {in: [['r', -.35, undefined, {slide: [36.8, 40.2]}]]}], [38, {at: [-.46, 1.36, .40], dir: [-122, -46], hip: [-14, 6, -2], chest: [-12, 3, -3], low: .24}, L0], [40, {at: [-1.26, 1.46, .16], dir: [-97, 8], hip: [-14, 2, -1], chest: [-12, 0, -2], low: .10, l: [.44, -.42, .24]}, L0], home(38.6, 7.4)],
  }};
};
