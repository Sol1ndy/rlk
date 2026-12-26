// What she does between the attacks: standing, walking, running, the hop away from a player who stands too close, and how she takes up the guard.
// The loops are written as waves: c(x) is 1 at the place x of the loop (0..1) and -1 half a loop away, cc(x) the same twice in a loop. So every line says WHEN a part of her is furthest: the feet lead, the hips follow, then the chest, the blade is last.
const loop = (N, f, n = 8) => [...Array(n).keys()].map(i => [i * N / n, f(x => Math.cos(2 * Math.PI * (i / n - x)), x => Math.cos(4 * Math.PI * (i / n - x))), {lead: 0}]);
const twice = s => ({...s, make: (n, T) => s.make(n, T / 2)});                             // two short steps in the time of one loop
export default ({GUARD: G, add, stride}) => ({
  // the guard, breathing: the weight goes a little over the front foot and back, the chest rises, the blade follows late
  idle: {
    lead: {hip: 0, low: 0, w: 0, chest: -2, at: -3},
    keys: [
      [0, {low: G.low, w: G.w, hip: G.hip, chest: G.chest, at: G.at, dir: [-114, 60]}],
      [24, {low: G.low - .015, w: G.w - .03, hip: add(G.hip, [-.8, -.4, 0]), chest: add(G.chest, [-.7, -1.5, -.3]), at: add(G.at, [0, .008, 0])}],
      [31, {dir: [-115.4, 60.7]}],
    ],
  },
  // The left foot lands at 0, the right one at half. She falls into every step and rises over the standing leg; the hip goes forward with its foot, the shoulders against it, the blade nods behind.
  walk: {
    feet: stride({v: [0, .12], duty: .56, lift: .13, l: [.12, .0, 2], r: [-.13, -.06, -20]}),
    keys: loop(14, (c, cc) => ({
      low: .09 + .035 * cc(.07), off: [.045 * c(.27), 0], hip: [-22 - 9 * c(.02), 5 + 2 * cc(.05), -3 * c(.27)], chest: [-18 + 14 * c(.06), 3 + 3 * cc(.13), -3 + 5 * c(.30)],
      at: [-.09, -.01 - .02 * cc(.15), .35], dir: [-114 + 4 * c(.13), 60 - 4 * cc(.19)],
    })),
  },
  // Backwards: the foot feels its way behind her and takes the weight late; the trunk stays back over the hips and the eyes on the player.
  walk_b: {
    feet: stride({v: [0, -.10], duty: .58, lift: .11, l: [.13, .06, 4], r: [-.14, -.10, -34]}),
    keys: loop(14, (c, cc) => ({
      low: .10 + .028 * cc(.12), off: [.04 * c(.32), 0], hip: [-26 + 7 * c(.04), -1 + 1.5 * cc(.1), -2.5 * c(.3)], chest: [-15 - 11 * c(.08), 4 + 2.5 * cc(.18), -3 + 4 * c(.33)],
      at: [-.09, -.01 - .016 * cc(.2), .35], dir: [-114 - 3 * c(.14), 58 - 3 * cc(.24)],
    })),
  },
  // Sideways she never crosses her feet: the leading foot reaches out (0 and 7), the other one closes up behind it. Twice in a loop.
  side_l: {
    feet: twice(stride({v: [.10, 0], duty: .56, lift: .10, l: [.23, .24, 14], r: [-.22, -.26, -40]})),
    keys: loop(14, (c, cc) => ({
      low: .11 + .03 * cc(.06), off: [.035 * cc(.42), 0], hip: [-22 + 4 * cc(.05), 2, 3 + 3 * cc(.45)], chest: [-18 - 5 * cc(.1), 3 + 1.5 * cc(.14), -5 - 4 * cc(.05)],
      at: [-.09, -.01 - .014 * cc(.16), .35], dir: [-114 + 2.5 * cc(.3), 60 - 3 * cc(.2)],
    })),
  },
  side_r: {
    feet: twice(stride({v: [-.10, 0], duty: .56, lift: .10, l: [.20, .24, -4], r: [-.25, -.26, -58], lands: {r: 0, l: .5}})),
    keys: loop(14, (c, cc) => ({
      low: .11 + .03 * cc(.06), off: [-.035 * cc(.42), 0], hip: [-32 - 4 * cc(.05), 2, -2 - 3 * cc(.45)], chest: [-9 + 5 * cc(.1), 3 + 1.5 * cc(.14), -2 + 4 * cc(.05)],
      at: [-.09, -.01 - .014 * cc(.16), .35], dir: [-114 - 2.5 * cc(.3), 60 - 3 * cc(.2)],
    })),
  },
  // She has been standing with the spear upright on the floor beside her. She draws it up out of her knees, the left foot takes the ground, the blade falls to her right and the left hand catches the shaft; the right foot goes back under the weight.
  intro: {
    from: {low: .02, hip: [-8, 0, 1], chest: [-8, -2, -1], w: .55, pin: 1, pin_at: [-.60, 0, .16], dir: [-90, 88], r: -.22, hold_l: 0, free_l: [.40, -.52, .04], edge: [.85, 0, .5], foot_l: [.15, .06, 10], foot_r: [-.16, -.06, -22]},
    feet: [['l', 5, 11, [.18, .34, 2], {lift: .15}], ['r', 11, 16, 'guard', {lift: .10}], ['l', 16, 19, 'guard', {lift: .03}]],
    keys: [
      [3.5, {low: .12, hip: [-14, 4, -3], chest: [-12, 6, -5], w: .75, at: [-.44, .18, .30], pin: 1, hold_l: 0, free_l: [.42, -.46, .10], r: -.22, dir: [-90, 88], nod: [0, 6, 0]}, {lead: 0}],
      [4.5, {pin: 0}],
      [7.5, {low: .02, hip: [-22, -3, -4], chest: [-18, -6, -5], at: [-.42, .22, .38], dir: [-110, 83], r: -.40, hold_l: 0, free_l: [.22, -.10, .42], nod: [0, 0, 0]}, {lead: 0}],
      [11.3, {low: .16, hip: [-16, 8, 2], chest: [-10, 9, -1], w: .30, at: [-.26, .02, .40], dir: [-88, 47], r: -.36, l: -.80, hold_l: 1}, {lead: 0}],
      [16, {low: .16, hip: [-34, 4, -2], chest: [-14, 7, -4], w: .64, at: [-.09, -.01, .36], dir: [-119, 57], r: -.30, l: -.80, edge: [.4, 0, .9]}, {lead: {hip: 0, low: 0, w: 0, chest: 0, at: 0}}],
    ],
  },
});
