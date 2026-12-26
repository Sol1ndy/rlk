export default ({wind, cut}) => ({
  block: {
    // both feet give way for the blow; the shove and the first cut each win real ground with the left foot, the rear foot is drawn up between them; for the cut from the left they change places
    feet: [
      ['r', 0, 4.5, [-.25, -.50, -46], {lift: .16}], ['l', 3.5, 7, [.18, .04, 6], {lift: .12}],
      ['l', 15, 18.5, [.20, .32, 4], {lift: .22}], ['r', 18, 21, [-.24, -.34, -46], {lift: .10}],
      ['l', 30, 36, [.20, .60, 4], {lift: .26}],
      ['l', 58, 61.5, [.25, -.32, 14], {lift: .18}], ['r', 60, 64, [-.14, .30, -4], {lift: .22}],
      ['r', 86, 92, [-.14, .62, -3], {lift: .28}],
      ['r', 103, 110, 'guard', {lift: .12}], ['l', 110, 117, 'guard', {lift: .10}],
    ],
    keys: [
      // the shaft flies up across her face, both arms bent behind it; the blow lands on it and drives her back over the right foot
      [4, {low: .09, w: .55, hip: [-18, 0, 0], chest: [8, -4, 0], at: [-.42, .18, .42], dir: [-102, 8], edge: 'up', r: .10, l: -.80}, {lead: 0}],
      [7, {low: .08, w: .6}, {lead: 0}],
      [9.5, {low: .18, w: .92, off: [0, -.05], hip: [-24, -8, -2], chest: [10, -11, -4], at: [-.44, .13, .37], dir: [-106, -3], nod: [0, -7, 0]}, {lead: {low: 0, hip: .5, chest: .5, w: 0, off: 0, at: .8}}],
      // she takes it, sinks behind the shaft, and steps through it: the whole body behind both hands
      [15, {low: .23, w: .85, off: [0, 0], hip: [-34, 4, -3], chest: [2, 5, -4], at: [-.44, .04, .40], dir: [-118, 5], nod: [0, 5, 0]}, {lead: 0}],
      [22, {low: .17, w: .34, hip: [-8, 12, 2], chest: [8, 15, 2], at: [-.40, .10, .53], dir: [-91, 6], edge: 'up', nod: [0, 0, 0]}, {lead: {low: 0, hip: 1.5, chest: .5, w: 1, at: 0}, snap: 'at'}],
      // out of the shove the hands run down the shaft and the blade goes up over the right shoulder
      [24, {low: .15, w: .52, hip: [-22, 5, -1], chest: [-6, 5, -2], at: [-.43, .16, .54], dir: [-96, 16], r: -.12, l: -1.02}, {lead: 0}],
      [26, {low: .13, w: .68, hip: [-31, 0, -4], chest: [-18, 0, -5], at: [-.42, .22, .50], dir: [-103, 27], r: -.55, l: -1.26}, {lead: 0}],
      wind(28, 'over_r', 'h1', {low: .13, w: .86, off: [-.02, .0], hip: [-38, -4, -6], chest: [-25, -5, -8], at: [-.34, .26, .42], dir: [-112, 32], l: -1.38}, {lead: 0, creep: {hip: [-2, 0, 0], chest: [-8, -2, 1.5], dir: [-6, 0]}, out: {hip: [16, 0, 0], chest: [14, 0, 0], dir: [6, 0]}}),
      ...cut('h1', 'over_r', {hip: [8, 11, 3], chest: [38, 15, 4], at: [-.15, -.06, .45], hold_r: 1, free_r: [-.35, .10, .10]}).slice(0, 1),
      // beaten aside: the blade runs on to her left, the right hand loses the shaft, and the chest lies open before the player
      [40.5, {hold_r: 0, free_r: [-.44, .18, .40], dir: [68, -8], at: [.62, -.20, .54], l: -1.45,}, {lead: 0}],
      [43, {low: .13, w: .55, off: [.14, -.05], hip: [6, -5, 5], chest: [14, -10, 9], at: [.74, -.02, .24], dir: [96, -6], r: -1.0, l: -1.25, free_r: [-.80, .10, -.02], nod: [0, -8, 0]}, {lead: {low: 0, hip: .5, chest: 0, w: 0, off: 0, at: .5}}],
      [47, {low: .18, w: .5, off: [.27, -.04], hip: [1, -5, 7], chest: [6, -8, 15], at: [.80, -.14, .18], dir: [107, -13], edge: 'fwd', free_r: [-.81, -.10, .0], nod: [0, -3, 0]}, {lead: 0}],
      // she drags the spear in again, the free hand reaches over and takes hold
      [50.5, {low: .18, w: .6, off: [.17, -.02], hip: [4, 2, 2], chest: [22, 2, 8], hold_r: 0, at: [.52, -.12, .34], dir: [112, 0], r: -1.0, l: -1.3, free_r: [-.44, .06, .44], nod: [0, 0, 0]}, {lead: 0}],
      [53.5, {hold_r: 1, at: [.10, .06, .42], dir: [120, 30], l: -1.36}, {lead: 0}],
      wind(56, 'over_l', 'h2', {low: .17, w: .55, hip: [14, -2, 4], chest: [48, -6, 9]}, {creep: {hip: [14, 0, 0], chest: [-6, -2, 2]}, out: {dir: [-6, 0]}}),
      ...cut('h2', 'over_l', {hold_l: 1, free_l: [.26, .05, .28]}).slice(0, 1),
      [68, {hold_l: 0, free_l: [.44, .16, .46], dir: [-58, -4]}, {lead: 0}],
      [71, {low: .13, w: .45, off: [-.14, -.05], hip: [0, -5, -5], chest: [-8, -10, -9], at: [-.76, .02, .24], dir: [-94, 4], r: -1.15, l: -1.45, free_l: [.80, .10, -.02], nod: [0, -8, 0]}, {lead: {low: 0, hip: .5, chest: 0, w: 0, off: 0, at: .5}}],
      [75, {low: .18, w: .5, off: [-.27, -.04], hip: [3, -5, -7], chest: [-4, -8, -15], at: [-.80, -.06, .16], dir: [-108, 0], edge: 'fwd', free_l: [.81, -.10, .0], nod: [0, -3, 0]}, {lead: 0}],
      [79, {low: .19, w: .4, off: [-.15, -.02], hip: [-2, 2, -2], chest: [-22, 2, -8], hold_l: 0, at: [-.50, .06, .34], dir: [-112, 24], r: -1.05, l: -1.42, free_l: [.34, .0, .46], nod: [0, 0, 0]}, {lead: 0}],
      [82, {hold_l: 1}, {lead: 0}],
      wind(84, 'top', 'h3', {low: .15, w: .20, off: [-.02, .0], hip: [-16, -9, -4], chest: [-28, -11, -8], at: [-.24, .44, .32], dir: [-158, 72], l: -1.27}, {loose: {dir: 3.2, low: 6.5}, creep: {low: .03}}),
      // she rises with the stepping foot, so that there is a height to fall from
      [91, {low: .08}, {lead: 0}], ...cut('h3', 'top', {}, {off: [.10, 0], hip: [24, 17, 4], chest: [36, 20, 7]}, {over: [.04, 2]}),
      ['h3+4', {dir: [21, -12]}, {stop: true}], [100, {dir: [22, -8.5]}],
      [102, {low: .34, off: [.13, 0], hip: [24, 18, 5], chest: [36, 23, 9], w: .60, dir: [23, -11.5], at: [-.18, .01, .50], nod: [0, 14, 0]}, {lead: 0, stop: true}],
      [108, {low: .20, off: [.04, 0], hip: [17, 9, 2], chest: [30, 9, 3], w: .5, at: [-.17, .02, .46], dir: [50, 8], r: -1.22, l: -1.50, nod: [0, 0, 0]}, {lead: {hip: 1, low: 1.5, chest: .5, at: 2}}],
      [112, {low: .12, off: [0, 0], hip: [-3, 4, 1], chest: [8, 4, 1], at: [.01, .06, .44], dir: [32, 46], r: -1.08, l: -1.36}, {lead: 0}],
      [116, {low: .08, hip: [-20, 2, 0], chest: [-8, 2, -2], at: [.0, .04, .36], dir: [6, 84], r: -.60, l: -.88}, {lead: 0}], [118, {at: [-.05, .02, .36], r: -.42, l: -.74}, {lead: 0}],
    ],
  },
  block_open: {
    from: ['block', 'h3'], dig: [[2.5, 25.5, .06]],
    feet: [['l', 2, 8, [.44, .32, 20], {lift: .16}], ['r', 11, 17, [-.12, .10, -26], {lift: .10}], ['l', 27, 32, 'guard', {lift: .10}], ['r', 31.5, 36, 'guard', {lift: .08}]],
    keys: [
      // beaten down: the point is driven into the floor beside the player and stands; her body does not stop with it
      [1.5, {hold_r: 0, free_r: [-.12, .10, .44], at: [.20, -.12, .32], dir: [12, -12], r: -.95, l: -1.0}, {lead: 0}],
      [3, {low: .24, hip: [20, 14, 3], chest: [16, 14, 5], w: .7, off: [.05, .02], at: [.41, -.19, .43], dir: [31.1, -21.3], r: -.42, l: -.42, edge: [1, .3, 0], free_r: [-.46, .27, .31], nod: [0, -10, 0], pin: 1, pin_at: [1.6, .01, 2.2], pin_s: 1.6}, {lead: 0, snap: 'dir'}],
      // the other foot catches her, the free arm flies out behind, and she sinks past her own hand
      [6, {low: .15, hip: [16, 14, 5], chest: [4, 10, 12], w: .5, off: [.10, .06], at: [.54, -.16, .38], dir: [26.9, -23.4], r: -.18, l: -.18, free_r: [-.80, .16, -.10], pin: 1, nod: [0, 2, 0]}, {lead: 0}],
      [10, {low: .29, hip: [10, 18, 7], chest: [0, 26, 10], w: .35, off: [.12, .02], at: [.57, -.03, .37], dir: [22.5, -18.3], r: .08, l: .08, free_r: [-.78, .06, -.18], pin: 1, nod: [0, 16, 0], look: .6}, {lead: 0}],
      [13, {low: .26, hip: [6, 15, 8], chest: [0, 24, 14], w: .25, off: [.09, .0], at: [.59, -.02, .36], dir: [17.4, -17.1], r: .03, l: .03, free_r: [-.72, -.18, -.02], pin: 1, nod: [0, 18, 0], look: .5}, {lead: 0}],
      [18, {low: .37, hip: [2, 18, 4], chest: [8, 31, 8], w: .45, off: [.21, .06], at: [.55, -.01, .38], dir: [20.8, -14.7], r: .01, l: .01, free_r: [-.40, -.44, .20], pin: 1, nod: [0, 27, 0], look: .4}, {lead: {low: 0, hip: .5, chest: -.5, w: 0, off: 0}}],
      [21.5, {low: .32, hip: [0, 16, 4], chest: [8, 27, 9], w: .45, off: [.20, .04], at: [.57, -.05, .37], dir: [20.4, -16.3], r: -.05, l: -.05, free_r: [-.38, -.46, .20], pin: 1, nod: [0, 22, 0]}, {lead: 0}],
      // the legs push first, then the point comes out of the floor and rises beside her; the right hand takes hold when it stands
      [25, {low: .22, hip: [-3, 12, 3], chest: [10, 18, 6], w: .5, off: [.12, .03], at: [.58, -.17, .35], dir: [23.1, -20.4], r: -.24, l: -.24, free_r: [-.40, -.34, .30], pin: 1, edge: [1, .3, 0], nod: [0, 13, 0], look: .7}, {lead: 0}],
      [27.5, {low: .15, hip: [-8, 8, 2], chest: [8, 11, 3], w: .5, off: [.05, .01], pin: 0, at: [.50, -.08, .42], dir: [15, 4], r: -.56, l: -.60, free_r: [-.32, -.16, .40], nod: [0, 5, 0], look: 1}, {lead: 0}],
      [30, {hold_r: 0, at: [.46, .06, .42], dir: [-10, 34], r: -.52, l: -.68, free_r: [-.16, .04, .44]}, {lead: 0}],
      [32, {low: .10, hip: [-18, 4, 0], chest: [-3, 6, 0], w: .5, off: [0, 0], at: [.16, .10, .42], dir: [-46, 66], r: -.40, l: -.76, nod: [0, 2, 0]}, {lead: 0}],
      [33, {hold_r: 1}, {lead: 0}],
    ],
  },
});
