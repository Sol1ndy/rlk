export default ({wind, cut, lunge, back}) => ({
  step: {
    feet: [
      ['r', 0, 6, [-.25, -.48, -46], {lift: .30}], ['l', 10, 20, [.22, -.24, 8], {lift: .32}], lunge('r', 'h1'),
      back('l', 44, 49), back('r', 48, 54, [-.22, -.24, -8]), lunge('l', 'h2'),
      back('r', 72, 77), back('l', 76, 82, [.22, -.24, 8]), ['r', 84, 90, [-.13, .62, -3], {lift: .30}],
      ['r', 101, 109, 'guard', {lift: .12}], ['l', 109, 116, 'guard', {lift: .10}],
    ],
    keys: [
      // she comes on: every step falls with her whole weight, the spear rocks on her shoulder
      [3, {low: .02, hip: [-24, -2, 1], chest: [-14, -3, 1], w: .48, at: [-.08, .03, .34], dir: [-116, 68]}, {lead: 0}],
      [7, {low: .20, hip: [-32, 8, -2], chest: [-10, 11, -3], w: .56, at: [-.11, -.05, .37], dir: [-108, 54]}, {lead: {low: 0, hip: -.5, chest: -1, w: 0}, over: [.12, 3]}],
      // the second one falls on the left foot; the blade goes up over her and from there falls back over the right leg
      [15, {low: .01, hip: [-26, -3, -3], chest: [-12, -4, -3], w: .62, at: [-.14, .16, .36], dir: [-112, 80], r: -.6, l: -1.1}, {lead: 0}],
      [21, {low: .19, hip: [-28, 7, 1], chest: [-18, 9, 0], w: .55, at: [-.24, .20, .40], dir: [-112, 58], r: -.85, l: -1.3}, {lead: {low: 0, hip: 0, chest: -.5, w: 0}}],
      wind(26, 'over_r', 'h1', {}, {lead: 0}),
      // down to her left; two short steps back, the spear goes round over the left shoulder; down to the right
      ...cut('h1', 'over_r'),
      // the heavy blade drifts on at the end of the cut and is already on its way up when the foot leaves: it neither stops nor is torn up afterwards
      [41.5, {dir: [55, -6]}, {lead: 0}], [45, {dir: [70, 2], at: [-.19, -.07, .50]}, {lead: 0}],
      [49, {low: .14, hip: [35, 4, 4], chest: [36, 4, 8], w: .4, at: [-.14, .04, .46], dir: [94, 18], r: -1.18, l: -1.49}],
      wind(54, 'over_l', 'h2'), ...cut('h2', 'over_l'),
      // once more over the right shoulder, higher: both hands over her brow, and down into the floor with all her weight
      [69.5, {dir: [-66, -5]}, {lead: 0}], [73, {dir: [-79, 2], at: [-.26, -.03, .50]}, {lead: 0}],
      [77, {low: .14, hip: [-30, 4, -4], chest: [-18, 2, -8], w: .6, at: [-.22, .20, .42], dir: [-106, 22], r: -1.15, l: -1.45}],
      wind(82, 'top', 'h3', {}, {loose: {dir: 3.2}}), ...cut('h3', 'top', {}, {off: [.09, 0], hip: [24, 17, 4], chest: [36, 20, 7]}, {over: [.04, 2]}),
      // the point strikes the floor and springs up once; she goes on sinking behind it, her head last. Then the legs and the chest lift, and the spear comes after them
      ['h3+4', {dir: [21, -12]}, {stop: true}], [98, {dir: [22, -8.5]}],
      [100, {low: .34, off: [.12, 0], hip: [24, 18, 5], chest: [36, 23, 9], w: .60, dir: [23, -11.5], at: [-.18, .01, .50], nod: [0, 14, 0]}, {lead: 0, stop: true}],
      [106, {low: .20, off: [.04, 0], hip: [17, 9, 2], chest: [30, 9, 3], w: .5, at: [-.17, .02, .46], dir: [50, 8], r: -1.22, l: -1.50, nod: [0, 0, 0]}, {lead: {hip: 1, low: 1.5, chest: .5, at: 2}}],
      [110, {low: .12, off: [0, 0], hip: [-3, 4, 1], chest: [8, 4, 1], at: [.01, .06, .44], dir: [32, 46], r: -1.08, l: -1.36}, {lead: 0}],
      [114, {low: .08, hip: [-20, 2, 0], chest: [-8, 2, -2], at: [.0, .04, .36], dir: [6, 84], r: -.60, l: -.88}, {lead: 0}], [116, {at: [-.05, .02, .36], r: -.42, l: -.74}, {lead: 0}],
    ],
  },
  // All three were thrown back. The blade flies up and over her head, the left hand loses the shaft, both arms stand open. She falls back over her right foot, and before she has found her balance the falling spear tears her to the side:
  // a second step catches her, her knees give, the point finds the ground far out at her right and she hangs on the shaft with her head down. Then she heaves herself up along it.
  step_open: {
    from: ['step', 'h3'], dig: [[26, 31.5, .06]],
    feet: [['r', 2, 9, [-.30, -.46, -40], {lift: .16}], ['l', 10, 17, [.34, -.68, 20], {lift: .16, via: [.10, 0]}], ['l', 29, 33.5, 'guard', {lift: .10}], ['r', 33, 36, 'guard', {lift: .04}]],
    keys: [
      [3, {low: .14, hip: [4, -2, 0], chest: [8, -12, -2], w: .5, at: [-.20, .42, .40], dir: [-22, 68], edge: 'fwd', r: -1.0, l: -1.3, hold_l: 0, free_l: [.40, .20, .36], nod: [0, -12, 0]}, {lead: 0, snap: 'dir'}],
      [6, {low: .06, hip: [-6, -11, -3], chest: [-8, -17, -4], w: .6, off: [-.04, -.08], at: [-.32, .54, .14], dir: [-130, 58], edge: 'right', r: -1.0, free_l: [.62, .50, .04], nod: [0, -22, 4]}, {lead: 0}],
      [10, {low: .12, hip: [-20, -10, -7], chest: [-18, -14, -8], w: .85, off: [-.02, -.14], at: [-.48, .30, .34], dir: [-118, 22], r: -1.05, free_l: [.76, .26, .06], nod: [0, -8, 4]}, {lead: 0}],
      [13, {low: .16, hip: [-26, -3, -6], chest: [-26, -4, -14], w: .65, off: [-.06, -.10], at: [-.54, .0, .46], dir: [-110, 0], edge: [0, -.8, .6], r: -1.0, free_l: [.75, .10, .10], nod: [0, 0, 0]}, {lead: 0}],
      [17, {low: .27, hip: [-18, 9, 4], chest: [-16, 4, -16], w: .5, off: [-.29, .02], at: [-.50, -.18, .42], dir: [-104, -6], r: -.72, l: -1.05, hold_l: 0, free_l: [.72, -.02, .18]}, {lead: {low: 0, hip: 0, chest: -2, w: 1, off: 1}, over: [.2, 4]}],
      [22, {low: .24, hip: [-12, 10, -6], chest: [-6, 8, -10], w: .75, off: [-.19, .06], at: [-.46, -.02, .44], dir: [-103, -14], r: -.46, hold_l: 1, l: -.90, nod: [0, 10, 0], look: .6}, {lead: 0}],
      [25, {at: [-.46, .0, .45], dir: [-107, -20], r: -.30, l: -.78, pin: 0, pin_at: [-2.55, .01, -.50], pin_s: 1.6}],
      // the point finds the floor and stops; she sinks on behind it, deepest just after the contact, and hangs there with her head down
      [27, {low: .30, hip: [-10, 13, -7], chest: [-4, 14, -11], w: .8, off: [-.16, .08], at: [-.46, .06, .45], dir: [-109.3, -22.7], edge: [0, -.6, .8], r: -.19, l: -.68, pin: 1, nod: [0, 23, 0], look: .4}, {lead: 0}],
      [28, {low: .32, hip: [-10, 14, -7]}, {lead: 0, stop: true}], [28.5, {chest: [-4, 16, -12], nod: [0, 26, 0]}, {lead: 0, stop: true}],
      // the legs push first, while the point still stands in the floor; the chest and the head come up behind them, and only then the spear
      [30, {low: .26, hip: [-11, 12, -7], w: .72, off: [-.13, .06], at: [-.46, .08, .45], dir: [-110.5, -20.5], pin: 1, r: -.18, l: -.68}, {lead: 0}],
      [31.5, {pin: 0, at: [-.42, .02, .44], dir: [-111.5, -9]}, {lead: 0}],
      [32, {low: .17, hip: [-16, 8, -4], chest: [-8, 11, -7], w: .6, off: [-.06, .03], nod: [0, 15, 0], look: .7}, {lead: 0}],
      [33, {at: [-.33, -.03, .41], dir: [-112.5, 16], r: -.23, l: -.74}, {lead: 0}],
      [34, {low: .11, hip: [-23, 4, -1], chest: [-11, 5, -4], w: .52, off: [-.01, 0], nod: [0, 4, 0], look: 1}, {lead: 0}],
    ],
  },
});
