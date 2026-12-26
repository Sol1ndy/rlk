// 라이덴 in the first ten seconds of scene c (tools/story/scene_c1.py): the fight at its height. One clip in four pieces; between them she is lightning, and nobody sees her body.
// Her body is put elsewhere by the scene (sc.rd.blink, sc.rd.move); inside a piece she steps on her own feet, so a foot on the floor stays where it is.
const D = Math.PI / 180, s = x => Math.sin(x * D), c = x => Math.cos(x * D), on = {lead: 0};
// where the sharp side looks while the spear points to [yaw, pitch]: a 0 = left as seen along the spear, 90 up, 180 right, -90 down
const roll = (y, p, a) => [c(a) * c(y) - s(a) * s(y) * s(p), s(a) * c(p), -c(a) * s(y) - s(a) * c(y) * s(p)];
const to = (t, y, p, a, ch = {}, o = {}) => [t, {dir: [y, p], ...(a === undefined ? {} : {edge: typeof a === 'number' ? roll(y, p, a) : a}), ...ch}, {lead: 0, ...o}];

// Several pieces in one clip: from tick `at` on she stands in the `from` of that piece (the tick is one in which she is not seen). A piece is written like a clip of its own, with the ticks of the whole.
const chain = (GUARD, pieces, rest) => {
  const {foot_l, foot_r, edge, ...still} = GUARD, last = {}, feet = [], keys = [], put = ch => { const {edge, foot_l, foot_r, ...v} = ch; Object.assign(last, v); };
  pieces.forEach(({at, from, feet: F = [], keys: K}, i) => {
    const first = {...still, ...from}; delete first.foot_l; delete first.foot_r;
    if (i) {
      keys.push([at - .5, {...last}, {lead: 0, stop: true}], [at, first, {lead: 0, stop: true}]);
      for (const n of ['l', 'r']) feet.push([n, at - .6, at - .1, from['foot_' + n], {lift: .1}]);
    }
    put(first); for (const [t, ch, o] of K) { put(ch); keys.push([t, ch, o]); } feet.push(...F);
  });
  return {from: pieces[0].from, feet, keys, cuts: pieces.slice(1).map(p => p.at), ...rest};
};

export default ({GUARD}) => ({
  op_c1: chain(GUARD, [
      // 0-40: the shaft lies in his blade. He drives her back over the water (the scene moves her, 0-8), all her weight on the back foot; she stops him, chest and hips over the shaft (10); he comes again, she sinks under it (16) and
      // heaves him off with hips and arms; the blade runs out to her left. Then she gathers herself for the leap
      {from: {low: .15, w: .56, hip: [-18, 2, -3], chest: [-8, -4, -4], at: [-.23, -.05, .45], dir: [4, 62], edge: [0, -.6, .8], r: -1.08, l: -1.42, eyes: [0, 1.5, 1.8], nod: [-26, 0, 0], foot_l: [.12, .40, 6], foot_r: [-.22, -.42, -52]},
        feet: [['l', 16, 18, [.14, .62, 6], {lift: .07}], ['r', 18.6, 21.4, [-.24, -.06, -40], {lift: .05}], ['r', 29, 33, [-.28, -.22, -46], {lift: .06}], ['l', 34, 38, [.10, .74, 4], {lift: .06}]],
        keys: [
          [17, {eyes: [0, 1.5, 1.8]}], [22, {eyes: [0, 1.6, 4.0]}], [28, {eyes: [0, 1.1, 6.4]}], [39.4, {eyes: [0, .9, 8.7]}],
          [2.5, {low: .19, w: .60, hip: [-17, 1, -3], chest: [-8, -6, -4], at: [-.19, -.10, .30], dir: [4, 64]}, on],
          [6.5, {low: .21, w: .60, hip: [-16, 4, -3], chest: [-7, -1, -4], at: [-.19, -.13, .33], dir: [4, 61]}, on],
          [10, {low: .16, w: .38, hip: [-7, 16, -1], chest: [3, 14, -2], at: [-.18, -.18, .45], dir: [3, 51]}, on],
          [13.4, {low: .15, w: .42, hip: [-13, 9, -2], chest: [-3, 5, -3], at: [-.19, -.15, .37], dir: [5, 60]}, on],
          [16, {low: .23, hip: [-23, 8, -4], chest: [-11, 7, -5], w: .55, at: [-.24, -.19, .36], dir: [2, 55]}, on],
          // hips and arms go through under his blade: the shaft throws him, and the blade falls after him; the left hand lets go
          [18, {low: .10, hip: [0, 7, 2], chest: [5, 4, 3], w: .42, at: [-.20, .10, .55], dir: [7, 55], r: -.92, l: -1.30, nod: [-8, 0, 0], hold_l: 1, free_l: [.20, -.10, .40]}, {lead: 0, snap: 'dir'}],
          [20, {low: .17, hip: [4, 13, 2], chest: [6, 11, 3], w: .34, at: [-.27, .14, .56], dir: [13, 39], r: -.80, l: -1.18, hold_l: 0, free_l: [.40, -.12, .36]}, on],
          [22, {nod: [0, 0, 0], low: .16, hip: [3, 11, 1], chest: [4, 9, 2], at: [-.36, .11, .52], dir: [15, 23], r: -.74, l: -1.08, free_l: [.50, -.22, .12]}, on],
          // the blade goes back over her head in a wide ring, she sinks and gathers herself for the leap
          [24.5, {low: .12, hip: [-2, 6, 0], chest: [0, 5, 1], w: .42, at: [-.42, .11, .50], dir: [10, 28], r: -.68, l: -1.04, free_l: [.52, -.28, .04]}, on],
          [28.5, {low: .09, hip: [-14, 2, -2], chest: [-6, -1, -2], w: .52, at: [-.45, .17, .43], dir: [-14, 66], r: -.58, l: -1.0, free_l: [.42, -.16, .24]}, on],
          [32, {low: .12, hip: [-27, 1, -4], chest: [-13, -2, -4], w: .58, at: [-.38, .22, .37], dir: [-96, 62], r: -.52, l: -1.0, hold_l: 0, free_l: [.10, .04, .42]}, on], [34.4, {hold_l: 1}, on],
          [35, {low: .18, hip: [-37, 7, -4], chest: [-21, 4, -5], w: .60, at: [-.37, .06, .39], dir: [-140, 24], r: -.46, l: -.96}, on],
          [38, {low: .25, hip: [-43, 15, -4], chest: [-26, 10, -5], w: .52, at: [-.34, -.12, .40], dir: [-156, -8], edge: [0, -.9, .3], r: -.42, l: -.94, nod: [0, -8, 0]}, on],
          [39.4, {low: .30, hip: [-44, 22, -4], chest: [-27, 14, -5], w: .36, at: [-.33, -.12, .41], dir: [-158, -12], nod: [0, -16, 0]}, on],
        ]},
      // 44-99: right before him, the blade already over her right shoulder. Down from her right (47), back up from her left (53); he presses the point into the water, she tears it back flat through the water under his feet (57), but he is over it
      // and comes down on her (62): his blade falls on the shaft, she sinks and throws him off. Out of that a thrust with the left hand ahead (72), over her head and straight down (80); the shaft slides off his blade and she hangs open
      {at: 40, from: {low: .16, w: .72, hip: [-34, 2, -5], chest: [-20, 1, -7], at: [-.18, .20, .41], dir: [-114, 44], edge: [-.3, -.5, .8], r: -.46, l: -.98, eyes: [0, 1.5, 2.8], foot_l: [.02, .14, 0], foot_r: [-.42, -.34, -48]},
        feet: [['l', 44.4, 46.6, [.16, .42, 8], {lift: .07}], ['r', 48, 50.4, [-.30, .20, -30], {lift: .06}], ['l', 50.6, 52.8, [.10, .85, 6], {lift: .06}], ['r', 54, 56.2, [-.36, .34, -44], {lift: .05}],
          ['r', 65.5, 69, [-.40, .66, -52], {lift: .06}], ['l', 69.4, 71.6, [.08, 1.62, 2], {lift: .07}], ['r', 74, 77, [-.36, 1.28, -46], {lift: .06}], ['l', 77.4, 79.4, [.14, 2.16, 4], {lift: .08}], ['r', 82, 85.5, [-.40, 1.72, -34], {lift: .06}], ['r', 91, 94.4, [-.20, 1.98, -30], {lift: .05}]],
        keys: [
          [47, {eyes: [0, 1.5, 2.8]}], [53, {eyes: [0, 1.4, 3.3]}], [58, {eyes: [0, 2.1, 2.9]}], [62, {eyes: [0, 1.8, 2.5]}], [68, {eyes: [0, 1.5, 3.8]}], [84, {eyes: [0, 1.4, 4.6]}], [92, {eyes: [0, 1.5, 4.3]}], [99, {eyes: [0, 1.4, 3.3]}],
          [44.2, {low: .19, hip: [-41, 0, -6], chest: [-28, -2, -9], w: .78, at: [-.17, .16, .40], dir: [-122, 34], r: -.48, l: -1.02}, on],
          [45.2, {dir: [-94, 38]}, on],
          // from high on her right; his blade stops it beside his left ear
          [47, {low: .15, hip: [0, 7, 1], chest: [7, 8, 2], w: .42, at: [-.17, .06, .58], dir: [-15, 21], edge: [.75, -.65, 0], r: -1.10, l: -1.46}, {snap: 'dir', lead: {low: .5, hip: .75, chest: .25, at: 0, w: .5}}],
          [48.2, {low: .18, hip: [-2, 9, 1], chest: [4, 10, 2], at: [-.17, .06, .55], dir: [-16, 26], edge: [.38, -.78, .5], r: -1.08, l: -1.44}, on],
          // the point goes up along his blade, over his head and down at her left
          [49.3, {low: .12, hip: [5, 4, 2], chest: [6, 2, 3], at: [-.12, .20, .50], dir: [2, 70], edge: [-.07, -.34, .94]}, on],
          [50.3, {hip: [16, 5, 4], chest: [12, 5, 6], w: .28, at: [-.08, .12, .51], dir: [46, 50], edge: [-.39, -.27, .88]}, on],
          [51.2, {low: .22, hip: [25, 8, 5], chest: [19, 9, 8], w: .20, at: [-.06, .02, .56], dir: [62, 8], edge: [-.47, 0, .88]}, on],
          [52.1, {dir: [48, -17], edge: [-.56, .32, .77]}, on],
          // up again from her left; he presses it down at his right hip
          [53, {low: .09, hip: [2, 3, 0], chest: [10, 2, -1], w: .52, at: [-.10, -.08, .55], dir: [17, -9], edge: [-.7, .7, 0], r: -1.16, l: -1.50}, {snap: 'dir', lead: {low: .5, hip: .75, chest: .25, at: 0, w: .5}}],
          [54.2, {low: .17, hip: [6, 8, 1], chest: [13, 10, 0], w: .42, at: [-.12, -.04, .56], dir: [24, -17], r: -1.20, l: -1.53}, on],
          // she tears it back, flat through the water where his feet were
          [55.4, {low: .25, hip: [20, 13, 3], chest: [22, 17, 3], w: .28, at: [-.06, .04, .56], dir: [44, -17], edge: [-1, 0, 0], r: -1.24, l: -1.54}, on],
          [57, {low: .28, hip: [-6, 14, 0], chest: [0, 19, 0], w: .42, at: [-.12, .02, .54], dir: [4, -15], edge: [-1, 0, 0], r: -1.20, l: -1.52}, {lead: {low: .4, hip: .7, chest: .3, at: 0, w: .6}}],
          [58.4, {low: .24, hip: [-24, 9, -3], chest: [-16, 12, -4], w: .56, at: [-.25, -.05, .54], dir: [-30, -8], edge: [-.76, -.42, -.5], r: -1.08, l: -1.36, hold_l: 1, free_l: [.10, -.10, .46]}, on],
          // the point goes up, the left hand goes ahead: the shaft stands between her and what comes down
          [60, {low: .15, hip: [-24, 3, -3], chest: [-14, 2, -4], w: .56, at: [-.28, -.02, .40], dir: [-22, 24], edge: [-.61, -.79, .13], hold_l: 0, free_l: [.06, .08, .45]}, on],
          [61.2, {l: -.64}, on], [61.5, {hold_l: 1}, on],
          [62, {low: .17, hip: [-24, 4, -2], chest: [-14, 1, -3], w: .44, at: [-.22, -.14, .33], dir: [5, 54], edge: [0, -.6, .8], r: -1.02, l: -.60}, on],
          [63.4, {low: .28, hip: [-24, -2, -2], chest: [-15, -6, -3], at: [-.24, -.14, .32], dir: [6, 58]}, on],
          // hips, chest, arms: up and forward under him
          [64.8, {low: .11, hip: [-28, 11, 1], chest: [-18, 10, 1], w: .34, at: [-.26, -.04, .40], dir: [3, 42], r: -1.08, l: -.68}, on],
          [66.4, {low: .10, hip: [-36, 6, -2], chest: [-24, 4, -2], w: .46, at: [-.36, .02, .36], dir: [-4, 24], edge: [0, -1, 0], r: -1.02, l: -.56}, on],
          [69.8, {low: .15, hip: [-50, 0, -5], chest: [-28, -2, -7], w: .72, at: [-.48, .18, .24], dir: [-12, 2], edge: [0, -1, 0], r: -.80, l: -.20, hold_l: 1, free_l: [.0, .0, .44]}, on],
          // the thrust, the left hand ahead; it runs along his blade and past his left side
          [72, {low: .18, hip: [-36, 10, -2], chest: [-14, 9, -3], w: .38, at: [-.19, .05, .28], dir: [-4, 1], edge: [0, -1, 0], r: -1.08, l: -.62}, {lead: {hip: .5, low: .5, w: .5, chest: .3, at: 0}, snap: ['at', 'r', 'l']}],
          [73.4, {hip: [-34, 12, -1], chest: [-14, 11, -2], at: [-.38, .04, .42], dir: [-9, 1], r: -1.20, l: -.74}, on],
          [75.4, {low: .10, hip: [-37, 0, -4], chest: [-21, -4, -5], w: .60, at: [-.38, .14, .31], dir: [-24, 54], edge: [0, 0, 1], r: -1.31, l: -.79}, on],
          [77.4, {low: .04, hip: [-34, -4, -5], chest: [-18, -8, -6], w: .72, at: [-.21, .17, .29], dir: [-120, 76], edge: [.6, 0, .8], r: -1.36, l: -.84}, on],
          // over her head and straight down on the blade he holds across his brow
          [80, {low: .18, hip: [-14, 9, 0], chest: [-2, 9, 1], w: .38, at: [.06, -.10, .30], dir: [-1, 34], edge: [0, -1, 0], r: -1.40, l: -.94}, {snap: 'dir', lead: {low: .4, hip: .6, chest: .2, at: 0, w: .6}}],
          [81.8, {low: .23, hip: [-11, 14, 0], chest: [0, 13, 1], dir: [-4, 30]}, on],
          // it slides off to his left and into the water; the left hand loses the shaft, she goes after it and hangs open
          [83, {low: .25, hip: [-12, 16, -2], chest: [-4, 15, -2], w: .32, at: [-.17, -.07, .44], dir: [-20, 17], free_l: [.26, .0, .40]}, on], [82, {hold_l: 1}, on], [83.3, {hold_l: 0}, on],
          [84.4, {dir: [-25, -1], at: [-.24, -.15, .45], free_l: [.50, .02, .40]}, on],
          [85.4, {low: .26, hip: [-14, 18, -4], chest: [-8, 18, -4], w: .30, at: [-.29, -.20, .42], dir: [-27, -7], edge: [.3, -.9, 0], nod: [0, -8, 0]}, on], [86.4, {free_l: [.57, -.10, .24]}, on],
          [88.5, {low: .24, hip: [-18, 15, -5], chest: [-10, 13, -5], at: [-.33, -.22, .38], dir: [-31, -10], nod: [0, -14, 0], free_l: [.52, -.28, .12]}, on],
          // and stands up quite calmly, the point trails in the water; she looks at the blade that comes
          [91.4, {low: .19, w: .40, hip: [-17, 10, -4], chest: [-10, 9, -4], at: [-.37, -.27, .34], dir: [-34, -13], r: -1.22, nod: [0, -12, 0], free_l: [.44, -.40, .12]}, on],
          [95, {low: .02, w: .50, hip: [-16, 3, -2], chest: [-7, 2, -2], at: [-.40, -.31, .30], dir: [-36, -17], r: -1.02, free_l: [.37, -.49, .11], nod: [0, -4, 0]}, on],
          [99, {low: .015, w: .50, hip: [-15, 0, -2], chest: [-6, -2, -2], at: [-.43, -.36, .24], dir: [-37, -19], r: -.94, free_l: [.36, -.52, .08], nod: [0, 0, 0]}, on],
        ]},
      // 112-136: in the sky, the right arm up, the blade full of the lightning that strikes it; it comes round under her, both hands go over her eyes, and she falls behind it; into the floor, down on one knee; she looks up at him
      {at: 104, from: {low: .30, look: .9, eyes: [0, 1.4, 1.0], hip: [-14, -6, 3], chest: [-12, -8, 4], w: .5, off: [-.10, .20], air: 7.2, at: [-.52, .36, .20], dir: [-138, 57], edge: [0, 0, 1], r: -.24, l: -.60, hold_l: 0, free_l: [.44, -.16, .34], foot_l: [.30, .10, -14], foot_r: [-.04, -.46, -30]},
        feet: [['l', 125, 128, [.20, .34, 6], {}], ['r', 125, 128, [-.30, -.36, -34], {}]],
        keys: [
          [122, {eyes: [0, 1.5, 1.0]}], [124, {eyes: [0, 1.9, 1.6]}], [126, {eyes: [0, 2.2, 2.4]}], [128, {eyes: [0, 2.0, 3.2]}], [132, {eyes: [0, 1.2, 4.6]}],
          [112, {air: 7.2}], [118, {air: 7.40}], [120, {air: 7.36}, on], [121.5, {air: 7.10}, on], [123, {air: 6.45}, on], [124, {air: 5.65}, on], [125, {air: 4.5}, on], [126, {air: 3.1}, on], [127, {air: 1.6}, on], [128, {air: 0}, {lead: 0, stop: 'air'}],
          [116, {low: .34, hip: [-17, -10, 4], chest: [-15, -13, 5], at: [-.54, .40, .16], dir: [-144, 62], free_l: [.46, -.20, .30]}, on],
          [117.2, {at: [-.50, .34, .40], dir: [-130, 38], hold_l: 0, free_l: [.24, -.06, .46]}, on], [119.4, {hold_l: 1}, on],
          [118.3, {dir: [-128, 2]}, on],
          [119.4, {low: .37, hip: [-20, -6, 1], chest: [-10, -18, -3], at: [-.12, .04, .55], dir: [-112, -30], nod: [0, -8, 0], edge: [-.9, .1, .4], r: -.40, l: -.76}, on],
          [121, {low: .34, hip: [-25, 3, 0], chest: [-15, -22, -4], at: [.02, -.02, .56], dir: [-90, -50], nod: [0, -16, 0], r: -.66, l: -1.02}, on],
          [124, {low: .32, off: [-.10, .20], hip: [-27, 6, 0], chest: [-17, -24, -4], at: [.03, -.15, .57], dir: [-88, -50], r: -.66, l: -1.02}, on],
          [125.6, {low: .29, hip: [-28, 5, -1], chest: [-17, -19, -3], at: [-.05, -.10, .56], dir: [-112, -64], r: -.48, l: -.84}, on],
          [126.8, {low: .22, off: [-.04, .08], hip: [-31, 6, -1], chest: [-17, -2, 0], at: [-.075, -.20, .55], dir: [-40, -83], r: -.18, l: -.53}, on],
          [128, {low: .34, w: .45, off: [0, 0], hip: [-30, 16, -2], chest: [-16, 16, 4], at: [.025, -.043, .42], dir: [12, -67], r: .40, l: .08}, on],
          [130, {low: .37, hip: [-30, 20, -1], chest: [-16, 20, 5], nod: [0, 0, 0]}, on],
          [133, {low: .35, hip: [-30, 15, -1], chest: [-16, 13, 5]}, on],
          [138, {low: .29, hip: [-28, 8, -1], chest: [-15, 5, 4]}, on],
        ]},
      // 143-199: far off, low, the left hand ahead, the blade behind her and full of lightning: from there up to meet him. It grazes his blade, flies high, and his goes through her guard; she is driven back over the water
      // and hangs over her spear. The last pose is the first one of op_c2
      {at: 140, from: {low: .20, w: .62, hip: [-42, 7, -4], chest: [-27, 5, -5], at: [-.34, -.08, .39], dir: [-146, -8], edge: [0, -.9, .3], r: -.40, l: -.93, hold_l: 0, free_l: [.36, -.04, .47], eyes: [0, 1.5, 9], foot_l: [.20, .44, 6], foot_r: [-.32, -.34, -54]},
        feet: [['l', 172.4, 175, [.16, .60, 6], {lift: .07}], ['r', 182, 184.6, [-.28, -.44, -46], {lift: .05}], ['l', 183.8, 186.6, [.20, .30, 8], {lift: .05}], ['r', 187, 191, [-.22, -.30, -48], {lift: .04}], ['l', 191, 195, [.20, .26, 6], {lift: .03}]],
        keys: [
          [166, {eyes: [0, 1.7, 5.8]}], [171, {eyes: [0, 2.8, 4.0]}], [176, {eyes: [0, 2.2, 2.4]}], [181, {eyes: [0, 1.3, 2.0]}], [187, {eyes: [0, 1.6, 9]}],
          [164, {}, on],
          [170.6, {low: .28, hip: [-47, 11, -5], chest: [-32, 9, -7], w: .72, at: [-.38, -.16, .37], dir: [-160, -15], nod: [0, -12, 0], free_l: [.36, .02, .48]}, on],
          // down beside her right foot through the water and up
          [172, {low: .29, hip: [-43, 12, -5], chest: [-28, 10, -7], w: .71, at: [-.59, -.23, .30], dir: [-150, -34], r: -.38, free_l: [.42, -.04, .43]}, on],
          [173, {low: .26, hip: [-34, 11, -5], chest: [-21, 8, -7], w: .65, at: [-.59, -.15, .30], dir: [-114, -52], r: -.54, nod: [-10, -12, 0], free_l: [.48, -.07, .34]}, on],
          [174, {low: .20, hip: [-22, 8, -4], chest: [-11, 5, -5], w: .57, at: [-.47, -.05, .34], dir: [-60, -46], r: -.76, free_l: [.52, -.10, .22]}, on],
          [175, {low: .13, hip: [-9, 3, -2], chest: [1, -1, -2], w: .48, at: [-.44, .06, .44], dir: [-19, -11], r: -1.0, free_l: [.54, -.10, .10]}, on],
          // the two blades graze
          [176, {low: .08, hip: [4, -2, 1], chest: [12, -6, 2], w: .40, at: [-.38, .16, .44], dir: [-2, 41], edge: [.5, .8, 0], r: -1.20, nod: [0, -12, 0], free_l: [.55, -.05, .02]}, {snap: 'dir', lead: {low: .4, hip: .7, chest: .3, at: 0, w: .6}}],
          [177.8, {low: .06, hip: [13, -7, 4], chest: [19, -14, 6], w: .46, at: [-.28, .36, .33], dir: [56, 66], r: -1.22, nod: [0, -10, 3], free_l: [.55, .06, .08]}, on],
          [180, {hip: [13, -7, 4], chest: [20, -15, 6], at: [-.26, .38, .32], dir: [66, 66], low: .06, r: -1.20, nod: [0, -10, 4], free_l: [.54, .12, .20]}, on],
          // his blade lies across her right side, under the raised arm: she folds over it; then it goes through, and she is thrown back
          [181, {low: .07, off: [0, 0], hip: [12, -5, 4], chest: [19, -11, 5], at: [-.27, .38, .32], dir: [64, 67], look: 1, nod: [0, -6, 4]}, on],
          [182.5, {low: .15, w: .60, off: [0, -.08], hip: [5, 10, -3], chest: [8, 17, -5], at: [-.32, .33, .32], dir: [36, 76], r: -.98, free_l: [.46, .02, .42], look: .3, nod: [0, 16, 0]}, on],
          [185.6, {low: .17, w: .55, off: [0, -.04], hip: [-6, 20, -4], chest: [2, 25, -6], at: [-.42, .04, .39], dir: [-16, 26], r: -.62, free_l: [.40, -.26, .34], look: .2, nod: [0, 18, 0]}, on],
          [189, {low: .24, w: .50, off: [0, 0], hip: [-16, 14, -3], chest: [6, 20, -5], at: [-.45, -.30, .22], dir: [-34, -20], edge: 'fwd', r: -.20, free_l: [.35, -.44, .22], look: 0, nod: [0, 24, 0]}, on],
          [193, {low: .185, w: .42, hip: [-20, 10, -2], chest: [8, 16, -4], at: [-.46, -.43, .12], dir: [-38, -33], r: -.03, free_l: [.33, -.50, .16], nod: [0, 28, 0]}, on],
          [200, {low: .17, w: .42, hip: [-20, 9, -2], chest: [8, 15, -4], at: [-.47, -.44, .11], dir: [-38, -34], edge: 'fwd', r: -.02, l: -.7, hold_l: 0, free_l: [.33, -.50, .16], nod: [0, 30, 0], look: 0}, on],
        ]},
    ], {blend: 1, far: true, long: true, dig: [[126, 139.5, .6], [170, 175.5, .9], [187, 200, .5]],
        to: {low: .17, w: .42, hip: [-20, 9, -2], chest: [8, 15, -4], at: [-.47, -.44, .11], dir: [-38, -34], edge: 'fwd', r: -.02, l: -.7, hold_l: 0, free_l: [.33, -.50, .16], look: 0, nod: [0, 30, 0]}}),
});
