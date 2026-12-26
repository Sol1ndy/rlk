// Scene a of the story (tools/story/scene_a.py): she stands behind the player like a statue, the spear upright beside her on the water. Up to the tick 474 nothing but her breath and her head moves.
// Then the strike. The clip runs 3 ticks behind the scene. The spear leaves the water at 472 of the scene and is over her head at 487; from 550 she winds up, her eyes stay on the lens; the blade is in front of her at 570, and under the
// white that follows the cut runs out. She stays as the cut has left her. When she is alone (730) she draws herself up, turns the spear upright and lets it down through her hand: the cap is on the water at 765, and she is the statue again.
const HIT = 567;
export default ({wind}) => {
  const from = {low: .015, w: .5, hip: [0, 0, 0], chest: [0, -2, 0], pin: 1, pin_at: [-.60, 0, .13], dir: [-90, 89.4], r: -.16, hold_l: 0, free_l: [.40, -.55, .03], edge: [-1, 0, .25],
    foot_l: [.13, .02, 7], foot_r: [-.14, -.03, -15], eyes: [0, 1.2, 14], look: 1, nod: [0, 0, 0]};
  const breath = [...Array(21).keys()].map(i => [22 * (i + 1), i % 2 ? {low: .015, chest: [0, -2, 0], w: .5} : {low: .021, chest: [.2, -1, 0], w: .515}, {lead: 0}]);
  const head = [
    [338, {nod: [0, 0, 0]}], [366, {nod: [-2, 2.5, 3]}], [398, {nod: [-2, 3, 3]}],                   // 「넌, 『예외』구나.」: she knows now what kneels there
    [401, {nod: [0, 3, 0]}], [414, {nod: [0, 9, 0]}], [423, {nod: [0, 10, 0]}], [439, {nod: [0, -1, 0]}], [466, {nod: [0, -2, 0]}],      // 「예외는...」 with her eyes closed, the head sinks; 「영원의 적.」: it comes up
  ];
  const raise = [
    [467, {low: .020, chest: [.17, -1.13, 0], w: .513, hip: [0, 0, 0]}, {lead: 0}],
    [469, {pin: 1, dir: [-90, 89.4], r: -.16, at: [-.592, .085, .145], free_l: [.40, -.55, .03]}, {lead: 0}],
    [476, {low: .036, chest: [-3, 1, -2], w: .44, hip: [-3, 1, 0]}, {lead: 0}],                        // the weight goes to the left foot, she breathes in
    [474, {pin: 0, at: [-.590, .125, .165], dir: [-90, 88], r: -.17}, {lead: 0}],
    [478, {at: [-.61, .25, .20], dir: [-90, 86], r: -.22, nod: [0, 0, 0]}, {lead: 0}],
    [484, {low: -.005, chest: [7, -5, 4], w: .42, hip: [3, -1, 0], at: [-.50, .555, .115], dir: [90, 77], r: -.45, free_l: [.45, -.50, .06], nod: [0, 1, 0]}, {lead: 0, over: [.05, 4]}],
    [505, {low: .0, chest: [5, -4, 3], hip: [2, -1, 0], w: .43, at: [-.50, .55, .12], dir: [90, 78], nod: [0, 2, 0]}, {lead: 0}],
    [531, {low: .012, chest: [4, -2, 3], nod: [0, 4, 0]}, {lead: 0}], [538, {nod: [0, 5, 0]}], [545, {nod: [0, 0, 0]}],                   // the eyes close and open
    [546, {low: .012, chest: [4, -3, 3], hip: [2, -1, 0], w: .43, at: [-.50, .555, .12], dir: [90, 78], r: -.45, hold_l: 0, free_l: [.45, -.50, .06]}, {lead: 0}],
  ];
  const strike = [
    [552, {hip: [-22, -1, -3], chest: [-14, -4, -3], low: .06, w: .74, at: [-.44, .47, .22], dir: [-140, 66], r: -.72, free_l: [.22, -.02, .44], edge: [-.7, -.2, .7]}, {lead: 0}],
    [555, {hold_l: 0}],
    wind(558, 'flat_r', HIT, {low: .19, hip: [-50, 1, -6], chest: [-28, -3, -8], w: .80, off: [0, 0], at: [-.31, .16, .45], dir: [-126, 18], edge: [-.6, -.4, .8], r: -1.02, l: -1.41, hold_l: 1},
      {creep: {low: .03, hip: [-3, 0, 0], chest: [-6, -1, -1], at: [-.02, .01, 0], dir: [-8, 2]}, lead: {hip: 1, chest: .5, low: 1, w: 1, at: 0}}),
    [HIT, {low: .23, hip: [8, 10, 2], chest: [22, 10, 2], w: .54, off: [0, -.12], at: [-.16, -.01, .46], dir: [-4, 1], r: -1.19, l: -1.50}, {snap: 'dir', lead: {hip: .5, w: 2, off: 2, low: 0, chest: 0, at: 0}}],
    [HIT + 4, {low: .25, hip: [50, 9, 5], chest: [35, 10, 7], w: .64, off: [0, 0], at: [-.01, .01, .45], dir: [118, -4], r: -1.22, l: -1.51}, {lead: {hip: 1, w: 0, low: 0, chest: .5, at: 0}}],
  ];
  const after = [
    [HIT + 10, {low: .25, hip: [50, 7, 5], chest: [36, 8, 7], w: .62, at: [-.01, .0, .45], dir: [122, -9], nod: [0, 0, 0]}, {lead: 0}],
    [600, {low: .19, hip: [44, 4, 4], chest: [30, 4, 5], w: .58, at: [-.02, .01, .45], dir: [118, -12]}, {lead: 0}],
    [640, {low: .16, hip: [40, 3, 3], chest: [27, 3, 4], w: .56, at: [-.03, .01, .45], dir: [116, -13]}, {lead: 0}],
    [736, {low: .16, hip: [40, 3, 3], chest: [27, 3, 4], w: .56, at: [-.03, .01, .45], dir: [116, -13], r: -1.22, l: -1.51, hold_l: 1, eyes: [0, 1.2, 40]}, {lead: 0}],
    [745, {low: .08, hip: [18, 1, 1], chest: [8, 0, 1], w: .30, at: [-.26, .10, .44], dir: [104, 34], r: -1.10, hold_l: 0, free_l: [.30, -.34, .30]}, {lead: 0}],
    [752, {low: .03, hip: [3, 0, 0], chest: [0, -1, 0], w: .45, at: [-.48, .11, .30], dir: [80, 78], r: -.95, free_l: [.40, -.52, .10], edge: [-1, 0, .25]}, {lead: 0}],
    [757, {low: .018, hip: [0, 0, 0], chest: [0, -2, 0], w: .5, at: [-.585, .09, .16], dir: [-90, 89.2], r: -.80, free_l: [.40, -.55, .03]}, {lead: 0}],
    [764, {pin: 0, at: [-.592, .085, .145], dir: [-90, 89.4], r: -.16}, {lead: 0}], [765, {pin: 1}],
    [795, {low: .021, chest: [.2, -1, 0], nod: [0, 1, 0]}, {lead: 0}],
  ];
  return {op_a: {blend: 1, far: true, long: true, from, to: {...from, eyes: [0, 1.2, 40], nod: [0, 2, 0]},
    feet: [['r', 548, 555, [-.26, -.40, -48], {lift: .10}], ['r', HIT - 8, HIT - 2, [-.14, .52, 8], {lift: .20}], ['l', HIT - 6, HIT - 2, [.22, -.10, 40], {lift: .03}],
      ['r', 738, 748, [-.14, -.03, -15], {lift: .08}], ['l', 748, 755, [.13, .02, 7], {lift: .05}]],
    keys: [...breath, ...head, ...raise, ...strike, ...after].sort((a, b) => a[0] - b[0])}};
};
