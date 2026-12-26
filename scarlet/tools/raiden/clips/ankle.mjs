export default ({wind, cut, guard}) => {
  // the feet stay down through a sweep, so both are turned out by about as much as the hips stand off them before and behind it: no hip is ever turned more than about 70 degrees against a foot
  const R0 = [-.36, -.22, -28], L0 = [.42, .16, 18], L1 = [.36, -.12, 20], R1 = [-.42, .15, -18];
  // the sweep from her right to her left: the weight goes over from the right leg to the left one, the hips unwind above it, the blade comes last, a hand above the floor
  const sweep = (h, deep = 0) => [
    [h, {low: .35 + deep, hip: [2, 9, 0], chest: [18, 10, 0], w: .5, off: [0, -.02], at: [-.17, -.10, .49], dir: [3, -8], edge: 'left', r: -1.2, l: -1.5},
      {snap: 'dir', lead: {hip: .5, w: 3.5, off: 2, low: 0, chest: 0, at: 0}}],
    [h + '+4', {low: .34 + deep, hip: [40, 10, 4], chest: [35, 9, 5], w: .18, off: [0, 0], at: [.0, -.02, .43], dir: [120, -12], edge: 'back', r: -1.22, l: -1.51}, {lead: {hip: 1, w: 0, low: 0, chest: .5, at: 0}}],
  ];
  // behind it the right foot is dragged round, she hangs low over the left leg; then the legs push, and only then the spear comes up and over in front of her
  const rise = t => ({
    feet: [['r', t + 4, t + 9, [-.36, -.02, -10], {lift: .05}], ['l', t + 13, t + 19, 'guard', {lift: .12}], ['r', t + 18, t + 25, 'guard', {lift: .12}]],
    keys: [
      [t + 6.5, {w: .24}, {lead: 0}],
      [t + 8.5, {low: .32, hip: [49, 12, 6], chest: [37, 17, 8], w: .16, dir: [131, -13], edge: [-.1, -.6, -.7], nod: [0, 8, 0]}, {lead: 0}],
      [t + 11.5, {low: .30, hip: [43, 10, 5], chest: [30, 13, 7], w: .20, at: [-.02, .0, .43], dir: [124, -5], r: -1.14, l: -1.45, nod: [0, 0, 0]}, {lead: 0}],
      [t + 15.5, {low: .17, hip: [24, 5, 2], chest: [16, 6, 3], w: .38, at: [-.07, .03, .44], dir: [104, 18], r: -1.0, l: -1.36}, {lead: 0}],
      [t + 19, {low: .10, hip: [5, 3, 1], chest: [4, 3, 1], w: .54, at: [-.12, .05, .44], dir: [66, 50], r: -.8, l: -1.2}, {lead: 0}],
      [t + 22.5, {low: .07, hip: [-15, 2, 0], chest: [-7, 2, -2], w: .5, at: [-.17, .10, .47], dir: [-44, 70], r: -.6, l: -1.05}, {lead: 0}],
    ],
  });
  const up1 = rise(38), up2 = rise(66);
  return {
  // one hand lets the blade fall on the floor in front of the player, the shaft runs through it while she steps out and sits down; the left hand takes hold; the blade goes out along the floor and back
  ankle1: {
    feet: [['r', 0, 7, R0, {lift: .24}], ['l', 11, 20, L0, {lift: .26}], ...up1.feet],
    keys: [
      [2, {hold_l: 0, r: -1.0, at: [-.34, .20, .50], dir: [-104, 52], free_l: [.36, .05, .46]}, {lead: 0}], [4.3, {r: -1.25, l: -1.5, at: [-.46, .12, .42], dir: [-54, 14], free_l: [.46, .05, .40]}, {lead: 0}],
      [7.8, {low: .20, hip: [-20, 8, -3], chest: [8, 10, -5], w: .68, at: [-.46, .04, .36], dir: [-14, -22.5], edge: 'down', r: -.9, l: -1.35, hold_l: 0, free_l: [.5, -.3, .35]},
        {lead: {low: 0, hip: 1, chest: .5, w: 1}}],
      [10, {low: .17, hip: [-22, 5, -3], chest: [8, 5, -5], w: .74, at: [-.46, .05, .37], dir: [-20, -20], r: -1.0}, {lead: 0}],
      [13, {low: .22, hip: [-30, 6, -3], chest: [2, 8, -5], w: .8, at: [-.43, -.01, .41], dir: [-50, -19], r: -1.18, l: -1.49, hold_l: 0, free_l: [.35, -.2, .45]}, {lead: 0}],
      [16.5, {low: .25, hip: [-40, 7, -4], chest: [-6, 8, -6], w: .82, at: [-.28, -.02, .48], dir: [-84, -17.5], edge: [-.2, -.8, .5], r: -1.16, l: -1.47, hold_l: 1}, {lead: 0}],
      wind(22, 'low_r', 'h1', {low: .28, hip: [-42, 7, -4], chest: [-13, 6, -5], w: .78, off: [0, 0], at: [-.30, -.02, .49], dir: [-106, -17], edge: [-.26, -.72, .64], r: -1.08, l: -1.41},
        {most: ['h1-5.5', .8], creep: {low: .09, hip: [-8, 2, -1], chest: [-13, 5, -2], w: .1, at: [-.03, -.01, 0], dir: [-19, 0.5]}}),
      ...sweep('h1'), ...up1.keys,
    ],
  },
  // the other way round first: the blade is laid down at her left; what the first sweep throws to the right is the wind-up of the second one
  ankle2: {
    feet: [['l', 0, 7, L1, {lift: .24}], ['r', 11, 20, R1, {lift: .26}], ['l', 46, 50.3, L0, {lift: .22}], ['r', 49, 53, R0, {lift: .16}], ...up2.feet],
    keys: [
      [3, {r: -1.0, l: -1.36, at: [-.19, .18, .54], dir: [-66, 56]}, {lead: 0}],
      [7.8, {low: .20, hip: [8, 8, 3], chest: [-26, 10, 4], w: .36, at: [-.10, .10, .49], dir: [33, -22], edge: 'down', r: -1.1, l: -1.42}, {lead: {low: 0, hip: 1, chest: .5, w: 1}}],
      [10, {low: .17, hip: [14, 5, 3], chest: [-18, 5, 4], w: .28, dir: [38, -19]}, {lead: 0}],
      [15.5, {low: .24, hip: [32, 6, 4], chest: [14, 8, 6], w: .18, at: [-0.07, .0, 0.42], dir: [78, -18], edge: [.2, -.8, .5], r: -1.2, l: -1.5}, {lead: 0}],
      wind(22, 'low_l', 'h1', {low: .28, hip: [44, 6, 4], chest: [26, 6, 5], w: .22, off: [0, 0], at: [-0.05, -.02, 0.4], dir: [106, -16], edge: [.24, -.74, .63], r: -1.22, l: -1.51},
        {most: ['h1-5.5', .8], creep: {low: .08, hip: [7, 2, 1], chest: [10, 5, 2], w: -.1, at: [.02, -.02, -.03], dir: [18, 0]}}),
      ['h1', {low: .34, hip: [2, 9, 0], chest: [6, 10, 0], w: .5, off: [0, -.02], at: [-.12, -.05, .48], dir: [-3, -10], edge: 'right', r: -1.22, l: -1.51},
        {snap: 'dir', lead: {hip: .5, w: 3.5, off: 2, low: 0, chest: 0, at: 0}}],
      ['h1+4', {low: .33, hip: [-38, 9, -4], chest: [-23, 9, -5], w: .82, off: [0, 0], at: [-.29, .0, .48], dir: [-112, -14], edge: 'back', r: -1.10, l: -1.43}, {lead: {hip: 1, w: 0, low: 0, chest: .5, at: 0}}],
      // the body runs on to the right, the wrists turn the blade over, the left foot comes after it
      [45.5, {low: .36, hip: [-44, 10, -5], chest: [-28, 13, -7], w: .88, at: [-.31, .0, .48], dir: [-124, -13]}, {lead: 0}],
      [48.5, {low: .28, hip: [-45, 6, -4], chest: [-19, 6, -6], w: .78, at: [-.30, .02, .48], dir: [-113, -11], edge: [-.26, -.72, .64]}, {lead: 0}], [51.3, {w: .95}, {lead: 0}],
      wind(55, 'low_r', 'h2', {low: .34, hip: [-48, 9, -5], chest: [-24, 10, -7], w: .84, off: [0, 0], at: [-.31, -.02, .48], dir: [-124, -16], edge: [-.26, -.72, .65], r: -1.07, l: -1.41},
        {most: ['h2-5.5', .8], creep: {low: .04, hip: [-5, 1, -1], chest: [-8, 3, -2], w: .06, at: [-.02, .0, 0], dir: [-7, 0]}}),
      ...sweep('h2', .02), ...up2.keys,
    ],
  },
  // the blade meets nothing, runs on to her left and sticks in the floor; she is thrown round it and drops on one knee behind her own spear, one arm still hanging on it; up along the shaft and on round, the same way
  ankle_open: {
    from: ['ankle2', 'h2'], turns: 1, dig: [[4, 29.5, .14]],
    feet: [
      ['r', 0, 5, [.55, .45, 84], {lift: .14, via: [-.10, .30]}], ['l', 5, 11, [.40, -.30, 192], {lift: .16, via: [.10, 0]}], ['r', 10.6, 16, [.76, .52, 172], {lift: .04}],
      ['r', 26.5, 31.8, [.10, -.56, 290], {lift: .16, via: [.18, -.05]}], ['l', 31.6, 37.6, 'guard', {lift: .16, via: [.16, 0]}], ['r', 36.8, 41.5, 'guard', {lift: .12}],
    ],
    keys: [
      [1.5, {hold_l: 1, l: -1.5, free_l: [.05, -.05, .52]}, {lead: 0}],
      [3, {low: .30, hip: [38, 6, 4], chest: [30, 6, 2], w: .2, off: [0, 0], at: [-.18, .0, .50], dir: [106, -13], edge: 'back', r: -1.24, look: .5}, {lead: 0}],
      [4.7, {low: .25, hip: [54, 1, 0], chest: [32, 4, -1], dir: [118, -20], r: -1.46, pin: 0, pin_at: [3.52, .02, -.79], pin_s: 1.6, hold_l: 0, free_l: [.40, .05, .46], look: 0}, {lead: 0}],
      [5.4, {pin: 1}, {lead: 0}], [6.5, {free_l: [.60, .14, .28], dir: [116, -24], r: -1.44}, {lead: 0}],
      [8.5, {low: .18, hip: [118, -2, -4], chest: [18, -4, -5], w: .5, dir: [111, -26], r: -1.37, free_l: [.64, .16, .10], nod: [0, -8, 0]}, {lead: 0}],
      [11.5, {low: .24, hip: [168, -9, -3], chest: [0, -12, -5], w: .5, dir: [98.5, -27], r: -1.36, free_l: [.62, .0, .24], nod: [0, 4, 0]}, {lead: 0}],
      [14.7, {r: -1.34, dir: [96.5, -29.3]}, {lead: 0}],
      [15, {low: .345, hip: [186, -16, -2], chest: [-10, -20, -6], free_l: [.36, -.50, .36], nod: [0, 22, 0]}, {lead: 0}],
      // the point does not leave its place in the floor before 28: she hangs on the far end of the shaft, and only her back goes up and down
      [18.5, {low: .32, hip: [183, -14, -1], chest: [-7, -16, -5], dir: [97, -30], r: -1.32, nod: [0, 14, 0]}, {lead: 0}],
      [22, {low: .34, hip: [181, -15, -1], chest: [-5, -19, -5], w: .48, hold_l: 0, look: 0, dir: [96, -29.6], r: -1.32, free_l: [.36, -.48, .38], nod: [0, 18, 0]}, {lead: 0}],
      [24.5, {low: .32, hip: [182, -12, 0], chest: [4, -14, -2], dir: [94, -28.8], r: -1.32, nod: [0, 8, 0]}, {lead: 0}],
      [26, {dir: [92, -27.2], r: -1.33}, {lead: 0}],
      // she looks round, pushes herself up along it, and goes on round the same way in three steps with the spear coming up behind her
      [27, {pin: 1, at: [-.46, .23, .42]}, {lead: 0}], [29.6, {pin: 0}, {lead: 0}],
      [28, {low: .19, hip: [184, -5, 0], chest: [14, -8, 0], w: .3, r: -1.37, dir: [89.2, -22.6], free_l: [.40, -.35, .40], look: .6, nod: [0, 0, 0]}, {lead: 0}],
      [31, {low: .16, hip: [214, -2, 0], chest: [11, -4, 0], at: [-.42, .10, .46], dir: [102, 6], r: -1.28, hold_l: 0, free_l: [.3, -.3, .45]}, {lead: 0}],
      [33.5, {low: .14, hip: [244, 0, 0], chest: [5, -2, 0], w: .5, at: [-.38, .06, .46], dir: [128, 33], r: -1.08, l: -1.42, look: .8, hold_l: 0, free_l: [.2, -.25, .48]}, {lead: 0}],
      [36, {low: .10, hip: [278, 1, 0], chest: [-2, 0, -1], at: [-.32, .06, .46], dir: [165, 51], r: -.86, l: -1.26}, {lead: 0}],
      [36.8, {hold_l: 1}, {lead: 0}],
      [38.5, {hip: [308, 2, 0], chest: [-6, 2, -2], at: [-.23, .04, .44], dir: [206, 60], r: -.62, l: -1.08, look: 1}, {lead: 0}],
      [41, {low: .08, hip: [325, 2, 0], chest: [-9, 2, -2], at: [-.13, .01, .39], dir: [234, 61], r: -.40, l: -.90}, {lead: 0}],
    ],
  },
  };
};
