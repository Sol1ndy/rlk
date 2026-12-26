// The glide away from the player (32 ticks, a loop; up to .2 blocks a tick): the armour leans back 5 degrees, and what hangs on it (legs, plait, tails, great hands) is left behind on his side.
// The blade is held across between the two of them, over his head and under her feet: a guard, not a wound-up blow, and it does not lie over her body. The fist goes against the bobbing of the armour, so the blade stays there. c and d as in p2_fwd.
export default () => ({
  p2_back: {keys: [0, 4, 8, 12, 16, 20, 24, 28].map(t => { const c = p => Math.sin(Math.PI * t / 16 + p), d = p => Math.sin(Math.PI * t / 8 + p); return [t, {
    root: [-1.4 * c(0), -5 + 1.1 * c(.9), 1.3 * c(-1.2)], off: [.04 * c(-1.2), .06 * c(.4), -.02 + .04 * c(1.6)],
    g_at: [-2.98, 1.85 - .03 * c(-.7), 1.32 + .08 * c(.4)], g_dir: [67 + 2.4 * c(-1), -7.5 + 1.2 * c(-1.4)],
    gh_l: {at: [1.62, .82 + .10 * c(-1.9), .86 + .07 * c(-.6)], dir: [16, 4 + 5 * c(-2.4)], roll: 40}, gh_r: {at: [-2.44, .80 + .10 * c(1.2), .80 + .07 * c(2.5)], dir: [-16, 4 + 5 * c(.6)], roll: 40},
    ra1: {at: [1.33, 5.88, .18 + .10 * c(-1.7)], el: [.58, 0, -.81]}, ra2: {at: [2.77, 4.59, .45 + .10 * c(-2.1)], el: [.50, -.23, -.84]}, ra3: {at: [2.58, 3.02, .94 + .08 * c(-2.5)], el: [.57, -.34, -.75]},
    leg_l: [24 + 4 * d(-.5), 3, 8 + 4 * d(-1.3)], leg_r: [15 + 4 * d(2.2), 3, 17 + 4 * d(1.4)], chest: [0, -2, 0],
    'turn.braid': [-12 + 4 * d(-1.6), 0, 3 * c(-1)], 'turn.tl_l': [-17 + 5 * d(-1.8), 0, 4 * c(-1.6)], 'turn.tl_r': [-17 + 5 * d(-2.4), 0, 4 * c(-2.1)],
  }]; })},
});
