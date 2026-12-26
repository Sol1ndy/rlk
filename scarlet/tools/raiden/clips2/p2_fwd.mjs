// The glide to the player (32 ticks, a loop; up to .3 blocks a tick): the armour lies on the air 9 degrees forward, and what hangs on it stays behind and swims, every thing a little later than the one it hangs on; the great hands are swept back behind her.
// The blade lies low along her right side, its point ahead: nothing is wound up, and from the front it is another picture than the quiet stance. The shaft is held short, so that the point stays in front of him.
// c = a wave of the whole loop, d = one of half of it (for what flutters), both with a phase.
export default () => ({
  p2_fwd: {keys: [0, 4, 8, 12, 16, 20, 24, 28].map(t => { const c = p => Math.sin(Math.PI * t / 16 + p), d = p => Math.sin(Math.PI * t / 8 + p); return [t, {
    root: [3 + 1.3 * c(0), 9.4 + 1.4 * c(.9), -.8 + 1.4 * c(-1.2)], off: [.05 * c(-1.2), -.02 + .06 * c(.5), .02 + .05 * c(1.6)],
    g_at: [-3.34, 1.86 + .09 * c(-.7), .56 + .10 * c(.4)], g_dir: [28 + 3 * c(-1), -5.5 + 1.8 * c(-1.4)], g_s: 3.35,
    gh_l: {at: [1.96, 1.06 + .10 * c(-1.9), -.50 + .08 * c(-.6)], dir: [64, -4 + 5 * c(-2.4)], roll: 36}, gh_r: {at: [-2.16, 1.08 + .10 * c(1.2), -.56 + .08 * c(2.5)], dir: [-62, -4 + 5 * c(.6)], roll: 36},
    ra1: {at: [1.50, 5.84, -.86 + .12 * c(-1.7)], el: [.92, -.37, -.09]}, ra2: {at: [2.95, 4.52, -.50 + .12 * c(-2.1)], el: [.35, -.47, -.81]}, ra3: {at: [2.98, 2.82, .02 + .11 * c(-2.5)], el: [.27, -.27, -.92]},
    leg_l: [-26 + 4 * d(-.5), 3, 15 + 5 * d(-1.3)], leg_r: [-16 + 4 * d(2.2), 3, 30 + 5 * d(1.4)], her_l: [.42, -.50, -.12 + .04 * c(-1.5)], chest: [0, 4, 0], nod: [0, -3, 0],
    'turn.braid': [24 + 5 * d(-1.6), 0, 4 * c(-1)], 'turn.tl_l': [24 + 6 * d(-1.8), 0, 5 * c(-1.6)], 'turn.tl_r': [24 + 6 * d(-2.4), 0, 5 * c(-2.1)],
  }]; })},
});
