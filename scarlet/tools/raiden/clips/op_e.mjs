// Scene e of the story, the entrance (tools/story/scene_e.py). op_e (0 .. 880): she stands before the vortex with her back to the two who come in and hardly moves while she speaks: a breath, the weight from one foot to the
// other; over the water her head sinks to the one who looks up out of it (292), and with 「결심」 the chin comes up and the hand closes (389). 505 .. 600: she turns to them over the left shoulder, head, chest, hips, a small
// step of each foot, the spear upright in her hand. 663: its cap strikes the water at 「법칙」. 805 .. 814: the spear comes round in one go and its point stops at the lens; there she stands to the end. op_e2 (a new place, far off): into the guard.
// Her body stands at yaw 0 all the time, as in the fight: she begins turned by half a turn (hip -180). Both clips begin under a cut: blend 1.
export default ({GUARD: G, guard}) => {
  const stand = {low: .015, w: .5, hip: [-180, 0, 0], chest: [0, 2, 0], pin: 1, pin_at: [.73, 0, -.22], dir: [90, 89.4], r: -.47, hold_l: 0, free_l: [.40, -.55, .03], edge: [-.85, 0, -.5], foot_l: [-.13, -.02, -173], foot_r: [.14, .03, -195], eyes: [0, 1.7, -14], look: 1};
  // turned round, the spear upright beside her right foot
  const UP = {low: .015, hip: [-4, 0, 0], chest: [-4, -1, 0], dir: [-90, 89.4], r: -.47, at: [-.59, -.265, .42], free_l: [.40, -.55, .03]}, PIN = [-.62, 0, .32];
  const still = {lead: 0};
  return {
  op_e: {
    blend: 1, from: stand, to: {eyes: [0, 1.6, 23], pin_at: PIN, low: .12, chest: [2, 6, -1], dir: [10, 8], at: [-.42, -.22, .42], hip: [-18, 5, 0], w: .5, free_l: [.44, -.42, -.10], hold_l: 0, r: UP.r, l: -.80, edge: 'down'}, long: true,
    feet: [['l', 536, 548, [-.12, .03, -85]], ['r', 555, 570, [-.15, -.06, -28]], ['l', 575, 589, [.13, .02, 7]], ['r', 594, 604, [-.14, -.03, -15], {lift: .05}], ['r', 804, 813, 'guard'], ['l', 815, 822, 'guard']],
    keys: [
      // ---- 0-290 with her back to them: breath and weight ----
      [22, {low: .021, chest: [.2, 1, 0], w: .515}, still], [44, {low: .015, chest: [0, 2, 0], w: .5}, still], [70, {low: .022, chest: [.3, .8, 0], w: .52}, still], [96, {low: .015, chest: [0, 2, 0], w: .5}, still],
      [122, {low: .022, chest: [.4, .8, 0]}, still], [148, {low: .015, chest: [0, 2, 0]}, still], [172, {low: .022, chest: [.4, .8, 0], w: .5}, still],
      [190, {hip: [-180, 0, 0], nod: [0, 0, 0]}, still], [204, {low: .016, chest: [0, -1.5, 0], w: .56, nod: [0, -3, 0]}, still], [206, {hip: [-179, 0, 1]}, still], [232, {low: .023, chest: [.4, .4, 0], w: .58}, still], [258, {low: .017, chest: [0, 1.4, 0], w: .56}, still],
      // ---- 290-480 the one in the water: the head sinks; 「결심」: up again ----
      [284, {nod: [0, -3, 0], low: .023, chest: [.4, 1, 0]}, still], [318, {nod: [2, 15, 0], chest: [0, 4, 0], low: .02}, still], [352, {nod: [2, 17, 0], chest: [.4, 3, 0], low: .026}, still], [380, {nod: [2, 16, 0], chest: [0, 4, 0], low: .02, w: .56, hip: [-179, 0, 1]}, still],
      [404, {nod: [0, -2, 0], chest: [0, -1, 0], low: .012, w: .5, hip: [-180, 0, 0]}, still], [432, {nod: [0, -1, 0], chest: [.3, 1, 0], low: .021}, still], [460, {nod: [0, 0, 0], chest: [0, 2, 0], low: .015}, still], [484, {chest: [.3, 1, 0], low: .021}, still],
      // ---- 505-604 she turns ----
      [506, {eyes: [0, 1.7, -14], hip: [-180, 0, 0], chest: [0, 2, 0], low: .015, w: .5}, still],
      [524, {eyes: [-12, 1.6, 9]}], [528, {chest: [22, 2, 0], hip: [-174, 0, 0], low: .02, w: .55}, still],
      [536, {w: .84, low: .03, hip: [-168, 0, -1], chest: [27, 1, -1], free_l: [.41, -.55, .06]}, still],
      [541, {pin: 1, dir: [90, 89.4], r: -.47, edge: stand.edge}],
      [548, {pin: 0, hip: [-134, 0, 0], chest: [25, 0, 0], at: [-.62, -.18, -.08], w: .5}, still],
      [556, {hip: [-108, 0, 0], chest: [20, 0, 0], w: .15, low: .035, at: [-.60, -.16, .06], dir: [-.02, 1, .04], edge: [-.43, 0, .9]}, still],
      [550, {pin_at: stand.pin_at}], [562, {eyes: [-6, 1.6, 20]}], [604, {pin_at: PIN}],
      [570, {hip: [-56, 0, 0], chest: [9, 0, 0], w: .45, low: .04, at: [-.58, -.17, .20], dir: [-.04, 1, -.02], free_l: [.42, -.52, .08]}, still],
      [580, {hip: [-30, 0, 0], chest: [3, 0, 0], w: .82, low: .035, eyes: [0, 1.6, 23]}, still], [588, {hip: [-14, 0, 0], chest: [-2, 0, 0], w: .5, at: [-.60, -.18, .28]}, still],
      [600, {hip: UP.hip, chest: UP.chest, at: [-.59, -.23, .40], dir: UP.dir, r: UP.r, free_l: UP.free_l, w: .24, low: .02, edge: [-1, 0, .25]}, still],
      [608, {pin: 0}], [609, {pin: 1, dir: UP.dir, at: UP.at, w: .5}, still],
      [630, {low: .021, chest: [-4, .5, 0]}, still],
      // ---- 649-663 the cap strikes the water ----
      [647, {pin: 1, low: .015, chest: UP.chest, hip: UP.hip, w: .5, dir: UP.dir}, still], [648, {pin: 0, at: UP.at}, still],
      [657, {at: [-.60, .12, .34], low: .004, chest: [-6, -4, -1], w: .54, nod: [0, -2, 0], dir: [-92, 88]}, still], [660, {at: [-.60, .14, .34]}, still],
      [662.6, {pin: 0, at: UP.at, dir: UP.dir, chest: [-2, 5, 1], low: .05, nod: [0, 3, 0]}, still], [663, {pin: 1}],
      [672, {low: .025, chest: [-4, 0, 0], nod: [0, 0, 0], w: .5}, still],
      // ---- 672-796 she stands; the eyes open at 791 (scene_e.py) ----
      [700, {low: .015, chest: [-4, -1, 0]}, still], [726, {low: .022, chest: [-3.7, .4, 0]}, still], [750, {low: .015, chest: [-4, -1, 0]}, still], [774, {low: .022, chest: [-3.7, .4, 0], nod: [0, 3, 0]}, still], [789, {nod: [0, 0, 0], low: .015, chest: [-4, -1.5, 0]}, still],
      // ---- 799-814 the spear comes round ----
      [799, {pin: 1, dir: UP.dir, r: UP.r, hip: UP.hip, chest: UP.chest, free_l: UP.free_l, hold_l: 0, low: .015, w: .5}], [800, {pin: 0, at: UP.at}],
      [805, {at: [-.60, -.12, .33], dir: [-100, 80], hip: [-12, -1, 0], chest: [-8, -2, 0], low: .03, w: .36}, still],
      [810, {dir: [-24, 44], at: [-.52, -.16, .34]}],
      [814, {dir: [10, 7], at: [-.42, -.22, .42], hip: [-18, 5, 0], chest: [2, 6, -1], low: .12, w: .5, free_l: [.44, -.42, -.10], edge: 'down'}, {lead: 0, over: [.06, 4, {dir: [0, 3]}]}],
      [840, {low: .115, chest: [2, 5, -1], w: .5}, still], [864, {low: .125, chest: [2, 6.5, -1], dir: [10, 8]}, still],
    ],
  },
  op_e2: {
    blend: 1, from: {eyes: [0, 1.6, 23], low: .125, hip: [-26, 5, 0], chest: [-10, 6, -3], w: .45, at: [-.10, -.03, .385], dir: [-107, 53]},
    keys: [[16, {low: .13, chest: [-10, 7, -3]}, still], guard(52)],
  },
  };
};
