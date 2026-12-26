// Low along the floor: she drops onto one leg beside the player's line, the blade held out over the water on that side, and sweeps it through his ankles while her weight goes over to the other leg.
export default () => {
  // the feet at the hit of the sweep to her left (L1, R1) and of the one to her right (l1, r1); the place of the butt end while the spear lies on the floor (ankle_open)
  const L0 = {lead: 0}, L1 = [.24, .26, 18], R1 = [-.52, -.10, -30], l1 = [.48, -.10, 30], r1 = [-.32, .26, -20], FLAT = [.84, .32, .34];
  // the sweep from her right to her left with the hit at h
  const sweep = h => [
    [h - 2, {low: .36, hip: [-26, 19, -4], chest: [-12, 14, -4], w: .60, off: [-.02, 0], at: [-.33, -.06, .58], dir: [-92, -10], edge: [-.1, -.6, .75], r: -1.0, l: -1.42}, L0],
    [h - 1, {low: .355, hip: [-6, 16, -1], chest: [5, 12, -1], at: [-.30, -.08, .56], dir: [-46, -10.5], r: -1.05, l: -1.45}, L0],
    [h, {low: .35, hip: [12, 13, 1], chest: [22, 11, 2], w: .38, off: [.02, 0], at: [-.22, -.08, .52], dir: [4, -10], edge: [.6, -.6, .3], r: -1.10, l: -1.48}, {snap: 'dir', lead: 0}],
    [h + 1, {hip: [24, 12, 3], chest: [31, 10, 4], w: .30, at: [-.16, -.06, .52], dir: [56, -9.5], r: -1.17, l: -1.51}, L0],
    [h + 2.5, {low: .34, hip: [32, 11, 4], chest: [36, 9, 5], w: .22, off: [.09, 0], at: [-.06, -.04, .48], dir: [94, -9], edge: [.2, -.6, -.7], r: -1.20, l: -1.52}, L0],
    [h + 4.5, {low: .335, hip: [35, 12, 5], chest: [38, 10, 6], w: .20, off: [.11, 0], at: [-.03, -.03, .46], dir: [103, -8.5], r: -1.20, l: -1.52}, L0],
  ];
  // from the end of the sweep back into the guard: the legs push, the shaft comes up in front of her and over
  const rise = t => ({
    feet: [['r', t - 1.5, t + 3.5, 'guard', {lift: .07}], ['l', t + 4.5, t + 8.5, 'guard', {lift: .05}]],
    keys: [
      [t, {low: .30, hip: [35, 11, 4], chest: [36, 9, 5], w: .20, off: [.10, 0], at: [-.03, .0, .45], dir: [104, -3], edge: [.2, -.6, -.7], r: -1.16, l: -1.49}, L0],
      [t + 3, {low: .20, hip: [22, 6, 2], chest: [18, 6, 3], w: .30, off: [0, 0], at: [-.06, .04, .44], dir: [94, 28], r: -1.0, l: -1.38}, L0],
      [t + 6, {low: .11, hip: [-2, 3, 1], chest: [1, 3, 0], w: .52, at: [-.10, .06, .44], dir: [54, 62], r: -.78, l: -1.20}, L0],
      [t + 8.5, {low: .08, hip: [-20, 2, 0], chest: [-9, 2, -2], w: .5, at: [-.13, .06, .45], dir: [-70, 73], edge: [.3, .2, .9], r: -.54, l: -1.0}, L0],
    ],
  });
  const up1 = rise(22), up2 = rise(35);
  return {
    ankle1: {
      feet: [['r', 0, 3.5, R1, {lift: .08}], ['l', 2.5, 6, [.08, .20, 12], {lift: .05}], ['l', 10.5, 13.5, L1, {lift: .05}], ...up1.feet],
      keys: [
        [2, {low: .15, hip: [-32, 6, -3], chest: [-16, 6, -4], at: [-.20, .0, .44], dir: [-110, 26], edge: [-.1, -.3, .9], r: -.62, l: -1.08}, L0],
        ['v1', {low: .27, hip: [-32, 11, -5], chest: [-18, 9, -7], w: .78, off: [-.08, 0], at: [-.32, -.04, .54], dir: [-100, -4], edge: [-.2, -.7, .7], r: -.88, l: -1.33}, L0],
        [8, {low: .33, hip: [-34, 15, -7], chest: [-19, 12, -9], w: .86, off: [-.12, 0], at: [-.36, -.06, .57], dir: [-103, -9], r: -.94, l: -1.38}, L0],
        [11.5, {low: .37, hip: [-37, 18, -8], chest: [-20, 14, -10], w: .86, off: [-.10, 0], at: [-.36, -.06, .58], dir: [-107, -10], r: -.96, l: -1.40}, L0],
        ...sweep(16), ...up1.keys,
      ],
    },
    // the other way round first; what the first sweep throws to the right is the wind-up of the second
    ankle2: {
      feet: [['l', 0, 3.5, l1, {lift: .08}], ['r', 2.5, 6, [-.08, .20, -12], {lift: .05}], ['r', 10.5, 13.5, r1, {lift: .05}], ['l', 18, 20.5, L1, {lift: .05}], ['r', 20, 23.4, R1, {lift: .05}], ...up2.feet],
      keys: [
        [1.8, {low: .13, hip: [-10, 5, 1], chest: [-2, 5, 0], at: [-.10, .11, .48], dir: [-55, 72], edge: [.5, .2, .7], r: -.52, l: -.98}, L0],
        ['v1', {low: .26, hip: [20, 10, 5], chest: [12, 8, 7], w: .22, off: [.08, 0], at: [-.04, .06, .46], dir: [62, 30], edge: [.3, -.5, .7], r: -.84, l: -1.28}, L0],
        [5.8, {low: .31, hip: [25, 12, 6], chest: [13, 10, 9], w: .16, off: [.12, 0], at: [-.02, -.0, .45], dir: [66, -1], edge: [.2, -.7, .7], r: -.96, l: -1.36}, L0],
        [8, {low: .33, hip: [27, 14, 7], chest: [14, 12, 9], w: .14, off: [.12, 0], at: [-.02, -.02, .45], dir: [69, -5], r: -.98, l: -1.38}, L0],
        [11.5, {low: .37, hip: [30, 17, 8], chest: [15, 14, 10], w: .14, off: [.12, 0], at: [-.02, -.02, .45], dir: [72, -5], r: -.98, l: -1.38}, L0],
        [14, {low: .36, hip: [16, 18, 4], chest: [5, 13, 4], w: .40, off: [.02, 0], at: [-.02, -.04, .48], dir: [65, -8], edge: [.1, -.6, .75], r: -1.08, l: -1.47}, L0],
        [15, {low: .355, hip: [0, 15, 1], chest: [-5, 12, 1], at: [-.06, -.06, .52], dir: [38, -10.5], r: -1.18, l: -1.52}, L0],
        ['h1', {low: .35, hip: [-14, 13, -1], chest: [-12, 11, -2], w: .62, off: [0, 0], at: [-.12, -.06, .53], dir: [-5, -10], edge: [-.6, -.6, .3], r: -1.20, l: -1.53}, {snap: 'dir', lead: 0}],
        [17, {hip: [-24, 12, -3], chest: [-16, 10, -4], w: .72, at: [-.20, -.04, .56], dir: [-50, -8], r: -1.12, l: -1.49}, L0],
        [18.5, {low: .33, hip: [-26, 12, -5], chest: [-15, 10, -6], w: .78, at: [-.30, .0, .60], dir: [-74, -5], edge: [-.2, -.82, -.5], r: -1.08, l: -1.44}, L0],
        [21, {low: .33, hip: [-28, 13, -6], chest: [-15, 11, -8], w: .80, off: [-.12, 0], at: [-.345, -.01, .565], dir: [-83, -6], edge: [-.2, -.97, .15], r: -1.04, l: -1.42}, L0],
        [23.4, {low: .345, hip: [-31, 17, -7], chest: [-16, 13, -9], w: .90, off: [-.09, 0], at: [-.357, -.03, .565], dir: [-88, -9], edge: [-.2, -.7, .7], r: -1.04, l: -1.43}, L0],
        [25, {low: .365, hip: [-33, 18, -8], chest: [-17, 14, -10], w: .92, off: [-.10, 0], dir: [-90, -10]}, L0],
        ...sweep(29), ...up2.keys,
      ],
    },
    // The blade meets nothing and runs on, and she after it: a quarter turn too far, onto the left foot, down on one hand, her back to the player. At 20 she has found him again over her shoulder; from 30 the legs push and she unwinds into the guard.
    ankle_open: {
      from: ['ankle1', 'h1'],
      feet: [['l', 1, 4, [.68, -.02, 92], {lift: .06}], ['r', 2.8, 7, [.10, .20, 62], {lift: .08, via: [.06, .16]}], ['r', 29.5, 34, 'guard', {lift: .07}], ['l', 33, 37.5, 'guard', {lift: .07}]],
      keys: [
        [1, {low: .34, hip: [32, 12, 5], chest: [33, 10, 8], w: .34, at: [-.16, -.06, .52], dir: [60, -9], r: -1.18, l: -1.52}, L0],
        [2, {hip: [58, 9, 9], chest: [38, 8, 14], w: .34, at: [-.08, -.05, .50], dir: [104, -8.5], edge: [.2, -.6, -.7], look: .5}, L0],
        [3.4, {low: .30, w: .38, hip: [80, 3, 14], chest: [36, 4, 20], at: [-.08, -.04, .50], dir: [126, -9], r: -1.26, l: -1.53, hold_l: 1, free_l: [.05, .0, .50], look: .1}, L0],
        [5, {hold_l: 0, free_l: [.20, -.10, .52]}, L0],
        [5.5, {low: .32, w: .38, hip: [96, 0, 24], chest: [26, -2, 30], at: [-.26, -.04, .42], dir: [131, -7], r: -1.36, look: 0}, L0],
        [8.5, {low: .345, w: .40, hip: [100, -10, 26], chest: [6, -22, 36], at: [-.42, -.16, .29], dir: [134, -5.4], r: -1.42, hold_l: 0, edge: [-.69, -.1, -.72], free_l: [.24, .06, .49], nod: [0, 0, 0], pin: 0}, L0], [9, {pin: 1, pin_s: -1.42, pin_at: FLAT, dir: [134, -5.4]}, L0], [10, {free_l: [.26, .03, .51]}],
        [12, {low: .33, free_l: [.30, -.02, .54], hip: [99, -9, 24], chest: [2, -20, 32]}, L0],
        [15.5, {low: .34, free_l: [.39, -.01, .46], hip: [98, -9, 25], chest: [-8, -18, 34], look: .3}, L0],
        [17.5, {free_l: [.50, -.08, .41]}], [19.5, {low: .34, free_l: [.57, -.14, .37], hip: [96, -8, 23], chest: [-24, -13, 28], look: 1}, L0],
        [24, {low: .345, free_l: [.55, -.09, .33], edge: [-.69, -.1, -.72], r: -1.42, dir: [134, -5.4], pin: 1, pin_at: FLAT, hip: [95, -8, 24], chest: [-24, -14, 31]}, L0],
        [25.7, {pin: 1}], [26, {pin: 0, at: [-.17, -.22, .52]}],
        [27, {low: .35, w: .36, hip: [93, -4, 21], chest: [-20, -6, 24], hold_l: 0, free_l: [.48, -.12, .42], at: [-.10, -.08, .57], dir: [134, -4.8], r: -1.40}, L0],
        ['back', {low: .30, w: .46, hip: [80, 3, 14], chest: [-10, 4, 10], hold_l: 1, l: -1.51, at: [-.20, -.02, .50], dir: [126, 4], edge: [.2, -.6, -.7], r: -1.18}, L0],
        [33, {low: .19, hip: [46, 6, 4], chest: [6, 6, 4], at: [-.10, .04, .46], dir: [108, 34], r: -.98, l: -1.36}, L0],
        [35.5, {low: .11, hip: [10, 4, 1], chest: [4, 4, 1], at: [-.10, .06, .44], dir: [60, 66], r: -.76, l: -1.18}, L0],
        [37.8, {low: .08, hip: [-16, 2, 0], chest: [-8, 2, -2], w: .5, at: [-.10, .10, .48], dir: [-75, 73], edge: [.3, .2, .9], r: -.56, l: -.98}, L0],
      ],
    },
  };
};
