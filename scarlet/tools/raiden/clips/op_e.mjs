// Scene e of the story (tools/story/scene_e.py). op_e: she stands before the vortex with her back to the two who come in; her head turns to them, then all of her, over the left shoulder, and the spear comes down into her guard.
// Her body stands at yaw 0 all the time, as in the fight: she begins turned by half a turn (hip -180) and ends in the guard, with which op_e2 begins. (A body that is turned under a cut would be seen for one tick in its
// old pose: the client takes the new place at once, the pose a tick later.) Both begin under a cut: blend 1.
export default ({GUARD: G, add, guard}) => {
  const stand = {low: .015, w: .5, hip: [-180, 0, 0], chest: [0, 2, 0], pin: 1, pin_at: [.6, 0, -.13], dir: [90, 89.4], r: -.16, hold_l: 0, free_l: [.40, -.55, .03], edge: [-.85, 0, -.5], foot_l: [-.13, -.02, -173], foot_r: [.14, .03, -195], eyes: [0, 3, -14], look: 1};
  return {
  op_e: {
    blend: 1, from: stand, to: {eyes: [0, 1.6, 23], pin_at: stand.pin_at},
    feet: [['l', 77, 86, [-.12, .03, -85]], ['r', 91, 103, 'guard'], ['l', 108, 119, 'guard']],
    keys: [
      [22, {low: .021, chest: [.2, 1, 0], w: .515}, {lead: 0}], [44, {low: .015, chest: [0, 2, 0], w: .5}, {lead: 0}],
      [54, {eyes: [0, 3, -14], hip: [-180, 0, 0], chest: [0, 2, 0]}, {lead: 0}],
      [70, {eyes: [-12, 1.6, 9], chest: [24, 2, 0], hip: [-173, 0, 0], low: .02, w: .55}, {lead: 0}],
      [77, {w: .84, low: .03, hip: [-168, 0, -1], chest: [27, 1, -1], free_l: [.41, -.55, .06]}, {lead: 0}],
      [81, {pin: 1, dir: [90, 89.4], r: -.16}],
      [86, {pin: 0, hip: [-132, 0, 0], chest: [25, 0, 0], at: [-.58, .11, -.10], w: .5, eyes: [-12, 1.6, 16]}, {lead: 0}],
      [92, {hip: [-104, 0, 0], chest: [20, 0, 0], w: .15, low: .035, at: [-.55, .14, .06], dir: [-.02, 1, .04], edge: [-.43, 0, .9]}, {lead: 0}],
      [103, {hip: [-50, 0, 0], chest: [8, 0, 0], w: .45, low: .04, at: [-.50, .13, .22], dir: [-.04, 1, -.02], eyes: [0, 1.6, 23], free_l: [.42, -.52, .08]}, {lead: 0}],
      [109, {hip: [-32, 0, 0], chest: [2, -1, 0], w: .8, low: .04, at: [-.44, .15, .30], dir: [-.1, 1, 0], r: -.20, l: -.60, hold_l: 0, free_l: [.38, -.44, .22], edge: [.85, 0, .5]}, {lead: 0}],
      [115, {free_l: [.22, -.12, .42]}],
      [120, {hip: [-19, 5, 1], chest: [-6, 6, -2], w: .4, low: .135, at: [-.27, .04, .39], dir: [-96, 45], r: -.34, l: -.80, hold_l: 1}, {lead: 0}],
      [129, {hip: [-30, 4, -1], chest: [-13, 5, -3], w: .56, low: .125, at: [-.09, -.01, .36], dir: [-118, 57], r: -.30, l: -.80, edge: [.4, 0, .9]}, {lead: 0}],
    ],
  },
  op_e2: {
    blend: 1, from: {eyes: [0, 1.6, 23]},
    keys: [
      [14, {low: .085, chest: G.chest, hip: G.hip, dir: [-114, 60], at: G.at, nod: [0, 0, 0]}],
      [46, {low: .13, hip: [-26, 6, 0], chest: [-10, 7, -3], w: .44, at: [-.10, -.04, .39], dir: [-106, 52], nod: [0, 3, 0]}],
      [70, {low: .125, hip: [-26, 5, 0], chest: [-10, 5.5, -3], w: .45, at: [-.10, -.03, .385], dir: [-107, 53], nod: [0, 2, 0], eyes: [0, 1.6, 23]}],
      guard(104),
    ],
  },
  };
};
