// The armour of the second phase comes out of the lightning (90 ticks = 1010 .. 1100 of scene c, tools/story/scene_c3.py). Tick 0 is the end of `op_c2` (first phase): she floats, the spear held up to the sky. The pillar strikes through it (0): the spear is gone, the light arches her.
// Then one strike, one piece, ever faster: the ring (8), the drums (17), the three thin arms (24 26 28), shoulder, forearm and fist of the giant arm (33 35 37), the two great hands, which strike the water (43 45).
// The giant arm goes up into the sky (50), the last bolt comes down into the fist and is the glaive (60); its weight pulls the arm back and out, and it cuts across before her from her right down into the water (71, the point goes under). Then it is drawn out of the water, everything hangs, swings out and rests.
//   come          a piece: nothing of it until a tick before the strike, then it falls in out of the bolt and is there on the tick of the strike; it is driven a little beyond its place, springs back and settles. What hangs there already takes the blow, sags and comes up, and shakes her
//   her arms      lead: the left one opens before the thin arms come, the right one before the giant one, both press down before the great hands, the right one goes up before the giant fist
//   early, lead   the blows of the strikes come from outside: neither she nor the weight may give way before them. What the giant arm does with its weapon is her own
//   ok            the thin arms swing out from behind the ring, through its rim
export default ({KEEP, GH0, add, mul}) => {
  const RING = ['halo', 'disc'], DRUMS = ['drums', 'drum'], THIN = i => [`ra${i}_up`, `ra${i}_fo`], S = {stop: true}, all = (what, parts, v) => Object.fromEntries(parts.map(p => [`${what}.${p}`, v]));
  const come = (e, parts, from, {deep = .10, back = -.05} = {}) => [[`${e}-1`, {...all('size', parts, 0), ...all('move', parts, from)}, S], [e, all('size', parts, 1), S], [e, all('move', parts, [0, 0, 0])], [`${e}+1`, all('move', parts, mul(from, -deep))], [`${e}+3`, all('move', parts, mul(from, -back))], [`${e}+6`, all('move', parts, [0, 0, 0]), S]];
  const row = (name, list) => list.map(([t, v]) => [t, typeof name === 'string' ? {[name]: v} : name(v)]);              // one channel, tick by tick
  // a thin arm by the ways of its two bones
  const unit = v => mul(v, 1 / Math.hypot(...v)), arm = (i, upper, fore) => ({at: add([[.52, 3.38, -.37], [.72, 3.07, -.36], [.68, 2.70, -.345]][i - 1], add(mul(unit(upper), 1.2), mul(unit(fore), i === 3 ? 1.2472 : 1.5355))), el: unit(upper)});
  return {p2_armor: {
    blend: 1, ok: [/thin arm \d in the halo/], flesh: {clip: 'op_c2', hold: 0, by: 7}, far: true, dig: [['left-1', 'blow', -.25], ['blow', 'blow+9', -.5], ['blow+9', 'blow+15', .1]],
    lead: {root: 0, off: 0, g_at: 0}, early: [[0, 0], ['right+2', 0], ['reach', 2], ['bolt-2', 2], ['bolt', 0], ['bolt+3', 1.5], ['blow-4', 2]],
    start: {...all('size', [...RING, ...DRUMS, ...THIN(1), ...THIN(2), ...THIN(3), 'g_sode', 'g_upper', 'g_fore', 'g_hand', 'glaive', 'gh_l', 'gh_r'], 0), drums_is: 'n0', gh_l_is: 'plant', gh_r_is: 'plant',
      ra1: arm(1, [.30, .78, -.55], [.24, .70, -.67]), ra2: arm(2, [.70, .42, -.58], [.62, .36, -.70]), ra3: arm(3, [.80, -.04, -.60], [.70, -.10, -.70]), g_at: [-3.1, 4.5, .7], g_dir: [20, 60],
      her: [0, .21, 0], hip: [-5, -2, 4], chest: [-8, -4, 13], nod: [0, 0, 0], look: 1, eyes: [0, 1.6, 9], her_r: [-.515, .545, .09], her_l: [.83, -.05, -.06], leg_l: [-8, 4, 10], leg_r: [-22, 4, 14]},
    keys: [
      // ---- the pieces
      // the ring: it falls on her from behind and strikes her between the shoulders, leans over her, rings on and comes up again slowly; its disc spins out. The drums hook into it and rattle on it
      ...come('ring', RING, [0, 1.7, -.5]), ...come('drums', DRUMS, [0, 1.5, -.2]),
      ...row(v => ({...all('turn', RING, v), ...all('turn', DRUMS, v)}), [[6, [17, 0, 12]], [8, [14, 0, 7]], [9.6, [21, 0, -5]], [11.8, [9, 0, 3]], [14, [14, 0, -1.4]], [17, [11, 0, 0]], [24, [0, 0, 0]]]),
      ...row('disc', [[7, 138], [8, 121], [12, 58], [17, 20], [26, 0]]), ...row('ring', [[15, 9], [17, 3], [18, -4.5], [20, 3], [22.4, -1.3], [25, 0]]), ...row('hit', [[16.8, 0], [17.6, .07], [20.6, -.014], [24, 0]]),
      // the thin arms: they spring open from the top to the lowest, a little too far to the front, and swing back
      ...come('arm1', THIN(1), [0, 0, 0]), ...come('arm2', THIN(2), [0, 0, 0]), ...come('arm3', THIN(3), [0, 0, 0]),
      ['arm1-2', {ra1: arm(1, [.30, .78, -.55], [.24, .70, -.67])}, S], ['arm1', {ra1: arm(1, [.42, .90, -.08], [.34, .94, 0])}], ['arm1+2.4', {ra1: arm(1, [.40, .88, .24], [.28, .82, .50])}], ['arm1+7', {ra1: 'fan'}],
      ['arm2-2', {ra2: arm(2, [.70, .42, -.58], [.62, .36, -.70])}, S], ['arm2', {ra2: arm(2, [.86, .50, 0], [.86, .50, .08])}], ['arm2+2.4', {ra2: arm(2, [.80, .52, .28], [.62, .52, .58])}], ['arm2+7', {ra2: 'fan'}],
      ['arm3-2', {ra3: arm(3, [.80, -.04, -.60], [.70, -.10, -.70])}, S], ['arm3', {ra3: arm(3, [.985, -.02, .16], [.97, 0, .24])}], ['arm3+2.4', {ra3: arm(3, [.94, -.06, .34], [.58, -.02, .81])}], ['arm3+7', {ra3: 'fan'}],
      // the giant arm: piece after piece hangs itself on from the shoulder; with the fist the weight falls, swings out and hangs
      ...come('sode', ['g_sode', 'g_upper'], [-.5, 1.6, 0]), ...come('fore', ['g_fore'], [-.6, 1.5, 0]), ...come('fist', ['g_hand'], [-.5, 1.5, 0]),
      // the great hands strike the water on both sides, and there they stay and prop the armour
      [38, {gh_l: {at: [2.35, .27, 1.75], dir: [14, 0], roll: 180}, gh_r: {at: [-2.55, .27, 1.95], dir: [-20, 0], roll: 180}}], ...come('left', ['gh_l'], [.2, 2.4, -.2], {deep: .04, back: 0}), ...come('right', ['gh_r'], [-.2, 2.4, -.2], {deep: .04, back: 0}),
      ['left-2', {gh_l_dir: [14, 14]}], ['left', {gh_l_dir: [14, 0]}, S], ['right-2', {gh_r_dir: [-20, 14]}], ['right', {gh_r_dir: [-20, 0]}, S],
      // the bolt is the glaive
      ['bolt-1', {'size.glaive': 0}, S], ['bolt', {'size.glaive': 1}, S], [58, {g_s: 4.12}],

      // ---- the armour under the blows
      [8, {off: [0, 0, 0], root: [0, 0, 0]}, S], [9.6, {off: [0, -.20, .06], root: [0, 5, 0]}], [12.4, {off: [0, .05, -.02], root: [0, -2, 0]}], [15.5, {off: [0, 0, 0], root: [0, 0, 0]}],
      [17, {off: [0, 0, 0], root: [0, 0, 0]}, S], [18.6, {off: [0, -.22, .04], root: [0, -4.5, 0]}], [21.6, {off: [0, .05, -.02], root: [0, 1.5, 0]}],
      [24, {off: [0, 0, 0], root: [0, 0, 0]}, S], [25.2, {off: [.02, -.06, 0], root: [1, -1, 2]}], [27, {off: [.03, -.08, 0], root: [2, -1.5, 3.5]}], [29.4, {off: [.05, -.10, .01], root: [3.5, -1.5, 5]}], [33, {off: [-.02, .03, 0], root: [-1, .5, -1.5]}],
      [34.4, {off: [-.06, -.10, .02], root: [-3, 0, -4.5]}], [36.4, {off: [-.09, -.14, .04], root: [-5, 1, -6.5]}], [38.6, {off: [-.15, -.34, .08], root: [-8, 3, -10]}], [42.4, {off: [.04, .06, -.02], root: [2, -1, 3]}],
      [43, {off: [.04, .05, -.02]}], [44, {off: [.05, -.06, 0], root: [3, 1.5, 4]}], [46.4, {off: [-.02, -.14, .02], root: [-2, 4, -2.5]}], [49.6, {off: [0, .07, -.02], root: [0, -2, 0]}],
      [55, {off: [-.04, .08, -.03], root: [-2, -3, -4]}], [59.4, {off: [-.08, .20, -.05], root: [-3, -5, -6]}], [61.8, {off: [-.08, .18, -.05], root: [-3, -5, -6]}], [63.4, {off: [-.14, -.24, 0], root: [-6, 1, -12]}], [65.8, {off: [-.14, .12, -.12], root: [-14, -8, -11]}],
      [69, {off: [0, .02, .06], root: [-1, 3, 0]}], [71.9, {off: [.10, -.24, .18], root: [13, 11, 7]}], [75, {off: [.06, -.10, .10], root: [11, 7, 5]}], [79, {off: [.02, .05, .02], root: [5, 1.5, 1.5]}], [83.5, {off: [0, -.02, 0], root: [1, .8, 0]}], [87.5, {off: [0, 0, 0], root: [0, 0, 0]}],

      // ---- the giant arm: it falls, swings (the empty fist turned sideways: along the arm one would look into its hollow), goes up at her side into the sky, gives way under the glaive, leans back and out with it (66), and cuts: over her head to her left and down (68 to 71), in four ticks through half a circle; the point stays in the water until 77 and comes out while the arm goes back to its side. (The dir z of the raised blade stays under .4: further forward, and its butt would strike the elbow and the pauldron.) The elbow goes behind the pauldron, and the pauldron tips with it
      ...[[31, [-3.1, 4.5, .7], [20, 60]], [33, [-3.2, 4.3, .8], [16, 52]], [35, [-3.45, 3.9, 1.0], [6, 34]], [37, [-3.55, 3.25, 1.2], [-14, 14]], [38.6, [-3.42, 2.05, 1.22], [-46, -14]], [40.2, [-3.02, 1.26, .92], [-72, -24]], [42.2, [-2.76, 1.06, .50], [-86, -22]], [45, [-2.82, 1.20, .26], [-84, -12]],
        [49, [-2.90, 1.28, .44], [-68, -10]], [51, [-3.24, 1.72, .98], [-50, -2]], [53, [-3.94, 2.76, 1.42], [-34, 18]], [55, [-4.30, 3.98, 1.32], [-40, 50]], [57, [-4.18, 5.02, 1.02], [-30, 78]], [59, [-3.92, 5.66, .80], [-20, 86]], [60, [-3.86, 5.76, .76], [.08, .90, .42]],
        [62.6, [-3.86, 5.72, .74], [.04, .93, .36]], [64, [-3.98, 5.18, .70], [-.16, .95, .26]], [65.9, [-4.12, 5.34, .54], [-.60, .76, .22]], [66.7, [-4.08, 5.32, .62], [-.61, .75, .23]], [67.6, [-3.84, 5.04, .96], [-.40, .86, .32]], [68.6, [-3.40, 4.38, 1.44], [.12, .90, .43]],
        [69.45, [-2.96, 3.58, 1.81], [.59, .63, .50]], [70.3, [-2.58, 2.82, 2.02], [.86, .12, .50]], ['blow+.15', [-2.28, 2.22, 2.08], [.84, -.41, .36]], [72.1, [-2.16, 2.02, 2.06], [.77, -.575, .28]], [74.4, [-2.20, 2.08, 2.00], [.78, -.565, .29]], [77, [-2.36, 2.16, 1.84], [.80, -.52, .32]], [80, [-2.64, 2.10, 1.56], [.82, -.45, .36]], [83.6, [-2.90, 1.94, 1.28], [.84, -.38, .39]], [87, [-3.04, 1.85, 1.12], [65, -19.5]],
      ].map(([t, p, a]) => [t, {g_at: p, g_dir: a}]),
      // the flat of the blade to the lens while it is raised; on the way the edge turns into the cut, and it lies in the water with the edge down
      ...row('g_edge', [['bolt', [.95, -.10, 0]], [62.6, [.95, -.10, 0]], [66, [.80, .55, .10]], [68.6, [1, -.10, 0]], [70, [.42, -.90, 0]], [71.2, [-.40, -.90, -.12]], [74, 'down']]), ...row('g_roll', [[53, 0], [58, 35], [66.6, 35], [71, 0]]),
      [50, {g_go: 1}, S], [57, {g_go: 0}, S], [76, {g_go: 0}, S], [86, {g_go: 1}, S],
      [49, {g_el: 'auto'}, S], [53, {g_el: [.1, 0, -1]}], [57, {g_el: [.3, .1, -1]}], [63.6, {g_el: [.3, .1, -1]}, S], [66.4, {g_el: [-.5, .2, -.8]}], [69, {g_el: [-1, -.2, -.4]}], [73, {g_el: 'auto'}, S], ...row('g_sode', [[50, [0, 0]], [54, [4, 13]], [63, [4, 13]], [65.6, [0, 19]], [68, [0, 17]], [73, [0, 0]]]),
      // the great hands let go of the water, turn over and open
      [71.5, {gh_r: KEEP, gh_r_dir: KEEP, gh_r_roll: KEEP, gh_l: KEEP, gh_l_dir: KEEP, gh_l_roll: KEEP}], [74, {gh_r: {at: [-2.62, .60, 1.62], dir: [-22, -6], roll: 172}}], [76.6, {gh_r: {at: [-2.72, 1.04, 1.02], dir: [-26, -9], roll: 144}}], [79.2, {gh_r: {at: [-2.72, 1.04, .62], dir: [-30, -5], roll: 104}}],
      [82, {gh_r: {at: [-2.58, .72, .41], dir: [-32, -4], roll: 62}}], [87, {gh_r: {at: GH0.r.at, dir: GH0.r.dir, roll: GH0.r.roll}}], [76.8, {gh_r_is: 'open'}],
      [73, {gh_l: {at: [2.37, .32, 1.70], dir: [15, -1], roll: 180}}], [75.6, {gh_l: {at: [2.42, .76, 1.36], dir: [19, -6], roll: 170}}], [78.4, {gh_l: {at: [2.36, .98, .96], dir: [25, -4], roll: 136}}], [81.2, {gh_l: {at: [2.08, .92, .66], dir: [30, 0], roll: 94}}], [84.2, {gh_l: {at: [1.76, .78, .49], dir: [31, 1], roll: 54}}],
      [88.5, {gh_l: {at: GH0.l.at, dir: GH0.l.dir, roll: GH0.l.roll}}], [78.6, {gh_l_is: 'open'}],

      // ---- she. The pillar: breast and throat to the sky, the arms are thrown open; then it lets her go, and the ring throws her forward
      [4, {hip: [1, -12, 0], her: [0, .20, -.04], look: 0, leg_l: [-22, 9, 26], leg_r: [-30, 8, 38]}], [8, {hip: [0, -8, 0], her: [0, .13, -.02]}], [11, {hip: [0, 1, 0], her: [0, .02, .10], leg_l: [-4, 6, 12], leg_r: [-12, 6, 24]}], [13.4, {her: [0, -.03, .03]}], [15.5, {hip: [0, 0, 0], her: [0, 0, 0], look: .6, leg_l: [0, 3, 6], leg_r: [-4, 3, 10]}],
      [18.6, {her: [0, -.05, .02]}], [21.6, {her: [0, 0, 0], look: 1}],
      [52, {look: 1}, S], [57, {look: .2}, S], [61.4, {look: .2}, S], [64.4, {look: 1}, S],               // she looks up to what is coming, and then to him
      ...row('chest', [[4, [3, -16, 3]], [8, [0, -10, 0]], [11, [0, 8, 0]], [13.4, [0, 5, 0]], [17, [0, -4, 0]], [18.6, [0, 9, 0]], [21.6, [0, 0, 0]], [24, [2, -2, 0]], [28.6, [12, -4, 5]], [32.4, [-2, -3, -1]], [34.6, [-10, -4, -4]], [38.8, [-14, 8, -10]], [42.4, [2, -2, 3]], [46.4, [0, 6, 0]], [49.6, [0, -2, 0]],
        [55, [3, -6, 4]], [59.4, [5, -11, 6]], [61.6, [4, -10, 5]], [63.4, [-4, 1, -5]], [65.4, [-11, -10, -5]], [68.6, [-5, -1, -1]], [70.6, [1, 5, 1]], [73, [9, 12, 3]], [75.8, [9, 10, 3]], [80.5, [4, 1, 1]], [86, [0, 0, 0]]]),
      ...row('nod', [[4, [0, -8, 4]], [8, [0, -8, 0]], [10.6, [0, -8, 0]], [13.4, [0, 13, 0]], [16, [0, 4, 0]], [18.6, [0, 15, 0]], [21.6, [0, 2, 0]], [28.6, [-4, -2, 2]], [32.4, [0, 0, 0]], [34.6, [3, -2, -2]], [38.8, [6, 8, -6]], [42.4, [0, 0, 2]], [46.4, [0, 8, 0]], [49.6, [0, 0, 0]],
        [52, [0, 0, 0]], [57, [-6, -15, 3]], [61.4, [-7, -17, 3]], [64, [2, 7, -2]], [66, [8, 4, 0]], [71.4, [-4, 8, 0]], [74, [-3, 10, 0]], [80, [0, 7, 0]], [86, [0, 3, 0]]]),
      ...row('her_r', [[4, [-.66, .36, -.20]], [8, [-.70, -.02, -.14]], [11, [-.66, -.24, -.12]], [14, [-.52, -.50, .10]], [17, [-.46, -.55, .18]], [18.8, [-.48, -.59, .12]], [22, [-.44, -.53, .22]], [29, [-.44, -.50, .24]], [31.6, [-.66, -.30, .30]], [34, [-.84, -.02, .14]], [36.6, [-.86, .02, .02]], [39.4, [-.64, -.42, .06]],
        [41.8, [-.60, -.48, .06]], [43.6, [-.68, -.18, .20]], [45.8, [-.56, -.56, .14]], [48.5, [-.58, -.56, .06]], [51.5, [-.84, -.14, .12]], [54.5, [-.78, .36, .02]], [57.5, [-.58, .68, -.02]], [60, [-.50, .73, -.02]], [61.8, [-.50, .73, -.02]], [63.4, [-.56, .60, -.02]], [65.6, [-.66, .50, -.10]], [67, [-.56, .49, .28]], [68.4, [-.46, .36, .46]], [69.8, [-.35, .21, .57]],
        [71.2, [-.22, .06, .61]], [72.8, [-.08, -.10, .61]], [75.6, [.03, -.27, .51]], [79, [-.16, -.44, .36]], [83, 'auto']]),
      ...row('her_l', [[4, [.72, .04, -.20]], [8, [.72, -.06, -.14]], [11, [.68, -.24, -.12]], [14, [.52, -.50, .10]], [17, [.46, -.55, .18]], [18.8, [.48, -.59, .12]], [21, [.54, -.46, .26]], [23.4, [.76, -.22, .26]], [26, [.88, .02, .12]], [28.6, [.88, .04, .04]], [33, [.74, -.30, .10]], [37, [.70, -.34, .06]], [39.4, [.80, -.10, .04]],
        [41.4, [.70, -.14, .22]], [43.6, [.56, -.54, .16]], [48.6, [.54, -.57, .06]], [55, [.62, -.46, -.06]], [60, [.62, -.48, -.12]], [65, [.56, -.60, -.16]], [68.2, [.62, -.48, -.04]], [72, [.62, -.44, -.16]], [76, [.56, -.50, -.04]], [80, 'auto']]),
      [72, {eyes: [0, 1.6, 9]}], [88, {eyes: [0, 2.45, 4.2]}],
    ],
  }};
};
