// Scene c of the story, the stand-off, the change and her words (tools/story/scene_c2.py, scene_c5.py: 200 to 1010). The keys are written in the scene's own ticks, but for those behind her words: they count 510 less (the scene's 952 is 442 there).
// She stands as the last blow has left her, bent, the point of the spear in the water, and draws
// herself up: hips, chest, the spear, last of all the eyes. While the lightning comes over the water she stands with the spear upright, her eyes sink and the left hand opens to it. 352: something takes her by the breast and lifts her out of the water, head, arms, legs and spear hang after; 1.05 b over
// it she floats. 444: her eyes open; 452 .. 462 she draws herself together, 462 .. 469 the whole body throws the spear to the sky (the hand runs down the shaft to its end), and there it stays until the pillar strikes (500, scene_c3.py). 479 .. 485: at the strike the left arm flies open.
const T0 = 200, WORDS = 510;                                              // WORDS: how long the block is that begins at 442
export default ({smooth}) => {
  const BOW = {low: .17, w: .42, hip: [-20, 9, -2], chest: [8, 15, -4], at: [-.47, -.44, .11], dir: [-38, -34], r: -.02, hold_l: 0, free_l: [.33, -.50, .16], edge: 'fwd', nod: [0, 30, 0], look: 0, eyes: [0, 1.6, 9],
    foot_l: [.20, .26, 6], foot_r: [-.22, -.30, -48]};
  const ALONE = {hold_l: 0, eyes: BOW.eyes};                                              // the left hand is never at the spear here
  const UP = {low: .015, w: .5, hip: [-4, 0, 0], chest: [-4, -2, 0], dir: [-90, 89.4], r: -.16, free_l: [.40, -.55, .03], edge: [-1, 0, .25], nod: [0, 0, 0], look: 1};
  const PIN = {pin_at: [-.52, 0, .34], at: [-.52, .09, .34]};
  const COIL = {air: .93, low: .15, hip: [10, 8, -1], chest: [14, 12, -7], at: [-.50, -.40, .20], dir: [-98, 80], r: -.12, free_l: [.14, -.32, .40], nod: [0, -3, 0]};
  const HIGH = {air: 1.18, low: 0, hip: [-4, -1, 3], chest: [-6, -2, 11], at: [-.53, .53, .10], dir: [-86, 80], r: -1.30, free_l: [.58, -.36, -.14], nod: [0, 0, 0]};
  const TOP = {air: 1.26, chest: [-8, -4, 13], hip: [-5, -2, 4], at: [-.515, .545, .09], dir: [-86, 81], nod: [0, 1, 0], free_l: [.83, -.05, -.06]};
  const keys = [
    // ---- 200-262 up: the hips first, the head last; the point comes out of the water, the cap goes down on it at 246 ----
    [207, {low: .175, hip: [-20, 10, -2], chest: [8, 16, -4], nod: [0, 31, 0], look: 0}, {lead: 0}],
    [224, {low: .10, hip: [-14, 5, -1], chest: [3, 11, -2], nod: [0, 26, 0], look: .1, w: .5}, {lead: 0}],
    [222, {at: [-.52, -.34, .14], dir: [-10, -14], r: -.06}, {lead: 0}], [231, {at: [-.55, -.06, .28], dir: [-6, 40], r: -.11}, {lead: 0}],          // (the shaft stays at her right side all the way up)
    [236, {low: .03, hip: [-6, 1, 0], chest: [-2, 2, 0], w: .5, free_l: [.40, -.53, .06]}, {lead: 0}],
    [238, {at: [-.53, .13, .36], dir: [-14, 76], r: -.14}, {lead: 0}],
    [245, {pin: 0}], [246, {...PIN, dir: UP.dir, r: UP.r, pin: 1, edge: UP.edge}, {lead: 0}],
    [250, {low: .015, hip: UP.hip, chest: UP.chest, nod: [0, 4, 0], look: .8}, {lead: 0}],
    [258, {nod: [0, 0, 0], look: 1}],
    // ---- 268-352 the lightning comes to her: she breathes in, her eyes sink, the left hand opens and calls it ----
    [274, {chest: [-4, -2, 0], nod: [0, 0, 0], low: .015, free_l: UP.free_l}, {lead: 0}], [288, {chest: [-2, -6, 1], low: .004, nod: [0, 5, 0], free_l: [.58, -.46, .16]}, {lead: 0}], [304, {chest: [0, -8, 2], low: .002, nod: [0, 10, 1], free_l: [.72, -.26, .30]}, {lead: 0}],
    [326, {chest: [-1, -5, 1], low: .012, nod: [0, 14, 0], free_l: [.70, -.31, .28]}, {lead: 0}], [346, {chest: [-2, -2, 0], low: .045, hip: UP.hip, nod: [0, 15, 0], free_l: [.62, -.40, .20], air: 0}, {lead: 0}],
    // ---- 352-396 up into the air: something takes her by the breast; the head falls back, arms, legs and spear hang after ----
    [351, {pin: 1, dir: UP.dir, r: UP.r, ...PIN}, {lead: 0}],
    [354, {pin: 0, air: .006, low: .03}, {lead: 0}],
    [359, {air: .07, low: 0, chest: [0, -13, 1], hip: [-3, 1, 0], nod: [0, -7, 0], free_l: [.60, -.42, -.02], at: [-.54, .02, .30], dir: [-92, 84]}, {lead: 0}],
    [368, {air: .34, chest: [4, -17, 4], hip: [-5, -5, 1], nod: [2, -11, 3], free_l: [.66, -.33, -.20], at: [-.64, -.06, .16], dir: [-92, 71]}, {lead: 0}],
    [379, {air: .73, low: .02, chest: [6, -14, 5], hip: [-5, -6, 2], nod: [2, -8, 4], free_l: [.72, -.21, -.16], at: [-.70, -.02, .10], dir: [-90, 66]}, {lead: 0}],
    [389, {air: .99, chest: [3, -9, 3], hip: [-2, -5, 1], nod: [1, 3, 1], at: [-.64, .01, .18], dir: [-94, 75]}, {lead: 0}],
    [398, {air: 1.05, low: 0, chest: [1, -4, 1], hip: [0, -3, 0], nod: [0, 13, 0], at: [-.58, .02, .26], dir: [-98, 82], free_l: [.55, -.42, -.02], r: UP.r}, {lead: 0}],
    // ---- 396-444 she floats, her eyes on nothing ----
    [420, {air: 1.09, chest: [0, -5, 0], nod: [0, 14, 0]}, {lead: 0}], [443, {air: 1.06, chest: [0, -3, 0], hip: [0, -3, 0], nod: [0, 12, 0], low: 0}, {lead: 0}],
    // ---- behind her words (510 ticks later than the numbers say): 444 the eyes; 452-461 she sinks and draws herself together, the spear low at her side; 462-468 all of her goes up, the arm throws the spear to the sky; there she strains, a little higher from strike to strike; at the one of 479 the left arm flies open ----
    [449, {nod: [0, 1, 0]}], [452, {air: 1.06, chest: [0, -3, 0], hip: [0, -3, 0], low: 0, at: [-.58, .02, .26], dir: [-98, 82], r: UP.r, free_l: [.55, -.42, -.02]}, {lead: 0}],
    [460, {...COIL}, {lead: 0, until: 972}],
    [469, {...HIGH, edge: [-1, 0, .25]}, {lead: 0, over: [.06, 5]}],
    [479, {free_l: [.60, -.35, -.12]}, {lead: 0}], [484, {air: 1.21, chest: [-7, -3, 12], hip: [-4, -2, 3]}, {lead: 0}], [485, {free_l: [.86, .02, -.02]}, {lead: 0}], [490, {free_l: [.83, -.06, -.06]}, {lead: 0}], [499, {...TOP}, {lead: 0}],
  ];
  // ---- 442-952 her words (in the scene's own ticks). She breathes with all of her body, up and down in the air; the head and the free hand speak, seldom. 577 .. 722: the open hand goes up as the sea goes up, and comes down at 702, when the
  // light comes back. 722 .. 847 the world turns round her: she lifts her face a little, no more. 934 .. 952 before the lens: the eyes sink and shut ----
  const REST_L = [.55, -.42, -.02];
  const words = [
    ...[[468, 1.12], [502, 1.03], [536, 1.12], [570, 1.04], [606, 1.12], [642, 1.03], [678, 1.10], [708, 1.05], [742, 1.09], [778, 1.05], [814, 1.10], [850, 1.05], [900, 1.10], [944, 1.06], [952, 1.06]].map(([t, air]) => [t, {air}, {lead: 0}]),
    [464, {nod: [-5, 8, -1]}], [484, {nod: [-6, 9, -2], chest: [2, -4, 0], free_l: REST_L}, {lead: 0}], [510, {nod: [1, 10, 0], chest: [5, -5, 1], free_l: [.60, -.27, .23]}, {lead: 0}], [530, {nod: [3, 10, 1], free_l: [.62, -.28, .20]}, {lead: 0}],
    [560, {nod: [2, 13, 1], chest: [0, -3, 0], free_l: REST_L}, {lead: 0}],
    [574, {at: [-.58, .02, .26], dir: [-98, 82], free_l: REST_L}, {lead: 0}], [590, {at: [-.62, -.03, .04], dir: [-104, 84], nod: [0, 12, 0], chest: [0, -3, 0]}, {lead: 0}], [596, {free_l: [.50, -.44, .10]}, {lead: 0}],
    [640, {nod: [7, 6, 1], chest: [-3, -6, 1], free_l: [.34, -.12, .50]}, {lead: 0}], [688, {nod: [8, 3, 1], chest: [-5, -8, 2], free_l: [.32, .05, .53]}, {lead: 0}], [698, {nod: [8, 2, 1], chest: [-5, -9, 2], free_l: [.31, .09, .52]}, {lead: 0}],
    [703, {nod: [4, 9, 0], chest: [0, -1, 0], free_l: [.36, -.30, .46]}, {lead: 0}], [716, {nod: [0, 12, 0], chest: [0, -3, 0], free_l: [.52, -.43, .10]}, {lead: 0}],
    [724, {at: [-.60, 0, .14], dir: [-100, 83], nod: [0, 12, 0], free_l: REST_L}, {lead: 0}], [768, {nod: [0, 5, 0], chest: [0, -6, 0], free_l: [.60, -.37, .04]}, {lead: 0}], [806, {nod: [0, 3, 0], chest: [0, -7, 0], free_l: [.62, -.36, .05]}, {lead: 0}],
    [846, {nod: [0, 5, 0], chest: [0, -5, 0]}, {lead: 0}], [900, {at: [-.58, .02, .26], dir: [-98, 82], chest: [0, -3, 0], free_l: REST_L}, {lead: 0}],
    [932, {nod: [0, 6, 0]}, {lead: 0}], [945, {nod: [0, 13, 0]}, {lead: 0, stop: true}], [952, {nod: [0, 13, 0]}, {lead: 0}],
  ];
  // the wind that goes up round her with the lightning, from 346 on, in waves: it lifts the plait out to her left, where it is seen from the front, and the two tails of the bow to either side. In the calm (396-446) the waves are slow
  const draft = t => {
    const s = t + T0, k = smooth(346, 372, s), c = s - .62 * (Math.min(50 + WORDS, Math.max(0, s - 392))), w = (a, b) => Math.sin(c * a + b);
    return {braid: [(.056 + .018 * w(.21, 0)) * k, (.071 + .025 * w(.25, 1)) * k, (-.020 + .010 * w(.13, 2)) * k], tl_l: [(.052 + .014 * w(.23, 1)) * k, (.056 + .016 * w(.19, 0)) * k, -.012 * k], tl_r: [(-.052 + .014 * w(.20, 2)) * k, (.056 + .016 * w(.22, 3)) * k, -.012 * k]};
  };
  const LAST = {...ALONE, ...UP, ...HIGH, ...TOP, pin_at: PIN.pin_at};
  return {op_c2: {blend: 1, far: true, long: true, from: BOW, to: LAST, draft, dig: [[0, 17, .32]],
    feet: [['r', 12, 22, [-.14, -.03, -15], {lift: .05}], ['l', 24, 34, [.13, .02, 7], {lift: .05}], ['l', 157, 172, [.10, -.10, 4], {lift: .03}], ['r', 160, 178, [-.10, -.30, -8], {lift: .05}], ['l', 182, 200, [.09, .03, 4], {lift: .02}], ['r', 184, 206, [-.09, -.10, -8], {lift: .03}], ['r', 262 + WORDS, 270 + WORDS, [-.09, -.27, -8], {lift: .04}], ['l', 262 + WORDS, 271 + WORDS, [.09, -.10, 4], {lift: .02}]],
    keys: [...keys.map(([t, ...k]) => [(t > 445 ? t + WORDS : t) - T0, ...k]), ...words.map(([t, ...k]) => [t - T0, ...k])].sort((a, b) => a[0] - b[0])}};
};
