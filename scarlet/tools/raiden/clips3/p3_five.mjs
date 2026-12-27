// p3_five: the great cut of the opening, this time with five hands. Far away she lifts the sword to the sky; one hand after the other takes the handle, and at every one the sword is struck: it jerks up, stands a little straighter, and the shock goes through her into the water.
// Then it leans back over her right shoulder, nothing moves for nine ticks, and one swing from above on her right to below on her left sends the wave off
export default ({UNDER}) => {
  const L0 = {lead: 0}, r = ['r', -.3], l = ['l', -.6], a3 = ['a3', .1, undefined, {out: 3}], a2 = ['a2', .4], a1 = ['a1', .7];
  // a hand takes the handle at g: how high the sword stands from then on, and how upright; the jerk goes over both. Her knees give two ticks later and are straight again before the next one
  const grip = (g, held, [x, y, z], [yaw, pitch], {deep = .10, turn = 0, tilt = 0} = {}) => [[g, {in: held}, {off: 0}], [`${g}-.5`, {at: 'keep', dir: 'keep', low: 'keep', chest: 'keep'}, L0], [`${g}+1`, {at: [x, y + .17, z], dir: [yaw, pitch + 4], low: -.05, chest: [turn, -7, tilt], gap: .06}, L0],
    [`${g}+2.3`, {low: deep, chest: [turn * .7, 1, tilt * .7]}, L0], [`${g}+3`, {at: [x, y - .015, z], dir: [yaw, pitch - .5], gap: .03}, L0], [`${g}+5`, {low: -.01, chest: [turn * .4, -3, tilt * .4]}, L0], [`${g}+5.4`, {at: [x, y, z], dir: [yaw, pitch]}, L0]];
  // the swing, tick by tick. Time stands still from 56 to 65, and what lies between 56 and 67 is made up for in the two ticks behind it: 61.5 is the tick 66
  const swing = [
    ['still', {at: [-.62, 1.92, -.20], dir: [-150, 50], edge: [-.88, -.03, .47], hip: [-22, 0, -5], chest: [-14, -12, 1], low: .12, w: .74, off: [.08, .06]}],
    [61.5, {at: [-.61, 1.69, .50], dir: [-83, 25], hip: [-13, 2, -2], chest: [-10, 0, -1], low: .16, w: .53, off: [.01, .11]}],
    [67, {at: [-.29, 1.40, .91], dir: [-37, 6], hip: [-6, 6, 0], chest: [-6, 10, 0], low: .20, w: .38, off: [-.03, .07]}],
    [68, {at: [.01, 1.34, 1.19], dir: [22, -2], hip: [2, 8, 0], chest: [0, 10, 2], low: .20, w: .32, off: [-.029, .065]}],
    [69, {at: [.51, 1.16, .91], dir: [64, -12], hip: [14, 6, 2], chest: [6, 6, 6], low: .24, w: .28, off: [-.04, .068]}],
    [70, {at: [.73, 1.11, .83], dir: [80, -13.5], hip: [25, 8, 4], chest: [16, 6, 6], low: .265, w: .26, off: [-.024, .057]}],
    [72, {at: [.75, 1.11, .82], dir: [84, -13.5], hip: [28, 8, 4], chest: [18, 6, 6], low: .27, w: .25, off: [0, .04]}],
    [84, {at: [.74, 1.13, .82], dir: [83, -13], hip: [27, 7, 4], chest: [17, 5, 6], low: .26, w: .26, off: [.003, .034]}]].map(([t, c]) => [t, c, L0]);
  return {p3_five: {parts: [{keys: []}, {
    still: [['still', 'swing-1']], raw: true, start: {at: [-.38, 1.58, .66], dir: [-66, 62], hip: [0, 1, 0], chest: [0, 0, 0], low: .06, w: .5, off: [0, 0], foot_l: [.14, .12, 8], foot_r: [-.12, .12, -8]}, in: [a3],
    feet: [['r', 45, 52, [-.30, -.46, -46], {lift: .08}], ['r', 67, 73, [-.20, .26, 16], {lift: .05}], ['r', 84.5, 90.5, 'rest', {lift: .10}], ['l', 88.5, 95, 'rest', {lift: .08}]],
    keys: [
      [10, {at: [-.28, 1.76, .63], dir: [-66, 69], hip: [0, 0, 0], chest: [0, -3, 0], low: -.01}, L0],
      ...grip('g1', [r, a3], [-.24, 1.84, .60], [-66, 73], {turn: 5, tilt: -2}), [17, {in: [r]}], [21, {a3: ['palm', {at: [.86, 1.95, .62], look: [-.24, -.16, .96], fingers: [-.94, -.20, -.27], fist: 1}]}], [9.5, {r: [-.62, -.16, .34]}, L0], [15.5, {l: [.56, -.10, .40]}, L0],
      ...grip('g2', [r, l], [-.17, 1.92, .59], [-66, 77], {turn: -3, tilt: 2}),
      ...grip('g3', [r, l, a3], [-.13, 2.00, .59], [-66, 81], {turn: 3, tilt: 2}),
      ...grip('g4', [r, l, a3, a2], [-.08, 2.03, .56], [-66, 85], {turn: -3, tilt: 3}),
      ...grip('g5', [r, l, a3, a2, a1], [-.04, 2.07, .55], [-66, 89], {deep: .14}),
      [31, {el_a2: 'auto'}, {stop: true}], [33, {el_a2: [-.7, .6, .55]}, {stop: true}], [46, {el_a2: [-.7, .6, .55]}, {stop: true}], [52, {el_a2: 'auto'}, {stop: true}],
      // the pillar of light stands on the sword: she draws herself up under it, her disc opens; then the sword sinks back and she turns under it, her right foot behind her
      ['pillar+5', {hip: [0, -3, 0], low: -.03, chest: [0, -8, 0], at: [-.05, 2.12, .55], dir: [-90, 88.5], w: .5, off: [0, 0]}, L0], ['pillar+1', {gap: .05}], ['pillar+8', {gap: .15}], ['swing', {gap: .15}, {stop: true}], [70, {gap: .03}], [73, {gap: .05}], [84, {gap: .02}],
      [46, {at: [-.14, 2.13, .56], dir: [-95, 86], hip: [-3, -3, 0], chest: [-3, -9, 0], low: -.02, w: .51, off: [0, 0]}, L0], [48, {at: [-.36, 2.07, .50], dir: [-116, 79], hip: [-10, -2, -1], chest: [-12, -9, 0]}, L0], [49.5, {at: [-.52, 2.06, .34], dir: [-130, 72], hip: [-13, -2, -2], chest: [-10, -9, 0], low: .04, w: .60, off: [0, .14]}, L0], [51.5, {at: [-.58, 2.00, .06], dir: [-142, 62], hip: [-19, -1, -4], chest: [-13, -11, 1], low: .09, w: .67, off: [.05, .16]}, L0], [54, {at: [-.62, 1.95, -.13], dir: [-149, 52.5], hip: [-21.7, 0, -5], chest: [-14, -12, 1], low: .118, w: .73, off: [.08, .07]}, L0],
      ...swing,
      [61.5, {edge: [-.26, -.72, .65]}], [67, {edge: [.07, -.98, .19]}], [69, {edge: [-.17, -.98, -.12]}], [71, {edge: [-.24, -.97, .02]}, {stop: true}], ['end', {edge: 'keep'}, {stop: true}],
      ['still', {el_a1: [.19, .84, .51], el_a2: [-.80, .17, -.58]}], [61.5, {el_a1: [.25, .88, .42], el_a2: [-.84, .50, -.20]}], [67, {el_a1: [.04, .83, .55], el_a2: [-.76, .65, .03]}], [68, {el_a1: [.12, .86, .49], el_a2: [-.48, .85, .22]}], [69, {el_a1: [.22, .77, .60], el_a2: [.08, .97, .24]}], [70, {el_a1: 'auto', el_a2: [.37, .93, -.07]}], [72, {el_a2: [.45, .80, -.35]}], [80, {el_a2: 'auto'}],
      [66.98, {in: [r, l, a3, a1]}, {off: 0}], [66.99, {in: [r, l, a3, ['a2', .4, 45, {lead: .01}], a1]}],
      // back: the black hands let go; her own two raise the sword before her and her right one carries it over to her right. a3 goes home round her left, low under the disc and behind her legs, and takes it there
      ['end-1', {in: [r, l]}], ['end+1', {in: [r]}], ['end+10', {in: [['a3', 0, undefined, {lead: 5}]]}, {off: 0}], ['end+12', {r: [-.62, -.34, .34]}, L0], ['end+3', {l: [.50, -.34, .30]}, L0],
      ['end+2.5', {a3: ['road', {at: [1.15, 1.00, .10], el: [.8, -.6, -.2]}]}], ['end+4.5', {a3: ['road', {at: [.80, .86, -.42], el: [.8, -.6, -.2]}]}], ['end+6.5', {a3: UNDER}],
      ['end+2.5', {at: [.45, 1.36, .86], dir: [70, 20], hip: [21, 5, 3], chest: [13, 5, 4], low: .19, w: .32, off: [.01, .03]}, L0], ['end+4.5', {at: [.02, 1.50, .82], dir: [50, 52], hip: [14, 4, 2], chest: [8, 4, 2], low: .12, w: .40}, L0],
      ['end+6.5', {at: [-.38, 1.55, .66], dir: [10, 74], hip: [7, 3, 1], chest: [3, 4, 0], low: .06, w: .46, off: [.01, .01]}, L0], ['end+10', {at: [-.96, 1.57, .38], dir: [-42, 80], hip: [-3, 1, 0], chest: [-4, 2, -1], low: 0, w: .5, off: [0, 0]}, L0]]}]}};
};
