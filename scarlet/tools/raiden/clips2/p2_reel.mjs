// Struck by a skill (32 ticks): the light side is thrown back and up, the arm of the giant stays behind with its weight, so the whole ring is wrung round and tipped. Then that weight falls, pulls everything down to its own side and swings there until it has run out;
// the great hands are flung out and drop on the floor, the thin arms are whipped wide and wilt, her head hangs. At 24 all of it is on its way up again, she first, one thing after the other, a little too far, and settles in the quiet stance.
//   snap at 3: the clip is blended in over three ticks from whatever she did before, and there the blow has to stand already
//   early 0, lead 0: the blow comes from outside, so neither she nor the weight may go before it; getting up is her own again
export default ({KEEP, GH0}) => ({
  p2_reel: {lead: {root: 0, off: 0, g_at: 0}, early: [[7, 0], [13, 2.5]], dig: [[4, 30, 0]], keys: [
    [3, {root: [12, -13, 6], off: [.18, .06, -.56]}, {snap: true}], [6, {root: [7, -9, 1], off: [.10, -.05, -.48]}], [10, {root: [-3, -5.5, -11], off: [-.05, -.32, -.33]}], [14, {root: [0, -8, -4.5], off: [.03, -.20, -.36]}],
    [18.5, {root: [-2.5, -6.5, -8.5], off: [-.01, -.28, -.32]}], [22.5, {root: [-1.5, -8, -6.5], off: [.01, -.26, -.33]}], [28, {root: [1.5, 3.2, 1.6], off: [-.01, .08, .05]}],
    [1.4, {ring: 0}], [3, {ring: -5}], [5, {ring: 3.4}], [7.4, {ring: -1.4}], [10, {ring: 0}], [0, {disc: 0}], [3.4, {disc: -34}], [11, {disc: -10}], [24, {disc: 0}],
    // the weapon is heavier than all the rest: it stays where it was while the armour is thrown back, only its point is tossed up, and not as high as her breast (he shall see her struck); then the weight falls past her, down, and drags there
    [1, {g_at: [-2.98, 1.86, 1.16], g_dir: [63, -17], g_go: 0}], [3, {g_at: [-2.82, 2.06, 1.22], g_dir: [57, -11]}], [5, {g_at: [-2.86, 2.16, .98], g_dir: [60, -9]}], [7.2, {g_at: [-3.00, 1.74, .62], g_dir: [66, -10]}], [9.8, {g_at: [-3.10, 1.02, .28], g_dir: [68, -9]}], [12.5, {g_at: [-3.08, 1.12, .20], g_dir: [64, -4]}], [16, {g_at: [-3.00, 1.36, .30], g_dir: [66, -7]}],
    [20, {g_at: [-3.02, 1.08, .22], g_dir: [66, -8.5]}], [23.4, {g_at: [-3.04, 1.24, .34], g_dir: [65, -9], g_go: 0}], [28, {g_at: [-3.10, 2.02, 1.16], g_dir: [64, -15], g_go: 1}],
    // the great hands: flung out, turned over by it, down with a knock, the right one a little later
    [3.6, {gh_l: {at: [2.40, 1.22, .20], dir: [48, 14], roll: 52}, gh_r: {at: [-3.34, 1.10, .22], dir: [-42, 12], roll: 46}}], [8.4, {gh_l: {at: [2.62, .46, .30], dir: [52, -3], roll: 4}}], [9.2, {gh_r: {at: [-3.96, .50, .34], dir: [-26, -3], roll: 4}}],
    [10.2, {gh_l: {at: [2.64, .60, .34], dir: [51, -6], roll: 8}}], [11, {gh_r: {at: [-4.02, .60, .38], dir: [-24, -6], roll: 8}}], [12.4, {gh_l: {at: [2.64, .47, .36], dir: [50, -3], roll: 6}}], [13.2, {gh_r: {at: [-4.02, .52, .40], dir: [-23, -3], roll: 6}}],
    [22, {gh_l: KEEP, gh_l_dir: KEEP, gh_l_roll: KEEP}], [23, {gh_r: KEEP, gh_r_dir: KEEP, gh_r_roll: KEEP}], [29, {gh_l: {at: [1.55, .74, .46], dir: GH0.l.dir, roll: GH0.l.roll}}], [30, {gh_r: {at: [-2.40, .67, .38], dir: GH0.r.dir, roll: GH0.r.roll}}],
    // she: the chin on the breast, thrown back, down again; hands and feet stay behind, fly up before her and hang
    [2.2, {chest: [8, -6, 2], nod: [-6, 20, 0]}], [5, {nod: [-4, -14, 5], look: .3}], [8.6, {chest: [2, 20, -2]}], [10, {nod: [2, 36, 6], look: 0}], [14, {chest: [-1, 14, 0], nod: [-2, 26, 2]}], [19.5, {chest: [1, 19, 1], nod: [1, 34, 5], look: 0}], [25.4, {look: 1, nod: [0, -8, 0]}], [26.6, {chest: [0, -6, 0]}],
    [2.8, {her_l: [.60, -.20, .32]}], [3.4, {her_r: [-.56, -.29, .30]}], [8.4, {her_l: [.42, -.54, .16], her_r: [-.46, -.53, .15]}], [12, {her_l: [.42, -.53, .26], her_r: [-.44, -.53, .23]}], [16.5, {her_l: [.42, -.55, .08], her_r: [-.43, -.55, .09]}], [22, {her_l: [.42, -.54, .18], her_r: [-.43, -.54, .17]}], [29, {her_l: 'auto', her_r: 'auto'}],
    [3.4, {leg_l: [30, 5, 18], leg_r: [38, 8, 26]}], [8.6, {leg_l: [-12, 3, 10], leg_r: [-7, 4, 14]}], [13, {leg_l: [5, 2, 4], leg_r: [8, 3, 8]}], [18, {leg_l: [0, 0, 0], leg_r: [0, 0, 0]}],
    // the thin arms stay behind, are whipped wide and wilt from the forearm on
    [2, {ra1: {at: [1.05, 5.62, .82], el: [.42, .40, -.81]}, ra2: {at: [2.10, 4.80, 1.12], el: [.56, .20, -.80]}, ra3: {at: [2.24, 3.30, 1.22], el: [.72, -.08, -.69]}}],
    [5.2, {ra1: {at: [2.58, 4.98, -.52], el: [-.40, .60, -.69]}, ra2: {at: [3.24, 3.36, -.30], el: [-.10, .74, -.66]}, ra3: {at: [2.86, 1.96, .06], el: [.24, .40, -.88]}}],
    [10, {ra1: {at: [2.52, 4.22, .34], el: [-.30, .88, -.36]}}], [10.6, {ra2: {at: [2.80, 2.46, .66], el: [.34, .84, -.42]}}], [11.2, {ra3: {at: [2.24, 1.36, .62], el: [.68, .58, -.45]}}],
    [14.4, {ra1: {at: [2.60, 4.66, .16], el: [-.42, .82, -.38]}, ra2: {at: [3.02, 2.90, .56], el: [.24, .82, -.52]}, ra3: {at: [2.48, 1.62, .60], el: [.61, .55, -.57]}}],
    [21.5, {ra1: {at: [2.56, 4.36, .28], el: [-.33, .86, -.36]}, ra2: {at: [2.90, 2.62, .60], el: [.31, .84, -.45]}, ra3: {at: [2.36, 1.46, .60], el: [.65, .59, -.48]}}], [28.6, {ra1: 'fan'}], [29.4, {ra2: 'fan'}], [30.2, {ra3: 'fan'}],
  ]},
});
