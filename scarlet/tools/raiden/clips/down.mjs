// What happens to her when she loses: thrown on her back and up again, down on one knee with her balance broken, and the last blow of the phase.
// While she kneels she kneels half a block to her own right (the left of the screen): straight in front of the player his own head would hide her.
export default ({GUARD: G, add}) => {
  // on her back, her head away from the player: the left knee stands, the left arm lies thrown out, the right hand has not let go of the spear and the blade points back along the way she came
  const lie = {low: .54, w: .5, off: [0, -.56], hip: [0, -86, 0], chest: [0, 7, 0], look: 0, nod: [6, 6, 0], hold_l: 0, free_l: [.58, .10, .03], el_l: [.6, -.6, 0], at: [-.60, -.06, .02], el_r: [0, -1, 0], r: -.30, dir: [-24, -2.5], edge: 'left', foot_l: [.21, .24, 8], foot_r: [-.20, .56, -22]};
  // on the right knee, hanging by one hand on the spear like on a stick; the other forearm lies on the left knee, the head has dropped
  const hang = {low: .305, w: .5, hip: [-28, 10, -4], chest: [-26, 20, -10], look: .2, nod: [0, 30, 4], pin: 1, pin_at: [-1.25, 0, .40], dir: [120, 80], edge: [.85, 0, .5], at: [-.40, .40, .30], r: -.24, hold_l: 0, free_l: [.33, -.42, .20], foot_l: [-.24, .34, 2], foot_r: [-.62, -.46, -14]};
  const {foot_l, foot_r, edge, ...hung} = hang;
  // on the knee without the spear, her face to the sky; and the way of the spear: up out of her hands, half a turn in four ticks, gone at 18
  const sky = {low: .30, w: .5, hip: [-10, 2, -2], chest: [-10, -4, -4], nod: [0, 0, 0], look: 1, eyes: [-.8, 9, 1.6], hold_r: 0, hold_l: 0, free_l: [.37, -.52, .12], free_r: [-.40, -.54, .02], pin: 1, size: 0, foot_l: hang.foot_l, foot_r: hang.foot_r};
  const P0 = [-.53, 1.98, .14], up = [[3.5, 0], [4, .38], [5, 1.2], [6, 1.95], [8, 3.2], [10, 4.4], [12, 5.4], [15, 6.6], [18, 7.6]], turn = a => [Math.cos(a * Math.PI / 180), Math.sin(a * Math.PI / 180), -.12];
  const flight = [...up.map(([t, y]) => [t, {pin_at: add(P0, [-.03 * (t - 3.5), y, -.05 * (t - 3.5)])}]), [4.2, {pin: 1}], ...[[5, 122], [6, 160], [8, 245], [10, 335], [12, 425], [14, 512], [16, 595], [18, 675]].map(([t, a]) => [t, {dir: turn(a)}]), [17, {size: 1}], [18, {size: 0}]];
  return {
  // The blow folds her over it, her feet leave the floor (2), the trunk goes over backwards while arms, spear and legs are still coming after it. Her shoulders strike first (11), the legs fly on over her, she bounces once (15) and the heels come down last (18).
  kd_fly: {
    to: lie,
    feet: [['l', 2, 16.5, lie.foot_l, {lift: .44, late: .95}], ['r', 2.4, 7, [-.21, .10, -16], {lift: .24, late: .9}], ['r', 7, 18.5, lie.foot_r, {lift: .46, late: .8}]],
    keys: [
      [1.6, {low: .13, hip: [-26, 8, 0], chest: [-10, 26, -3], w: .5, off: [0, -.10], at: [-.20, .05, .42], dir: [-106, 58], nod: [0, 12, 0]}, {lead: 0}],
      [2.2, {hold_l: 1}], [3, {at: [-.44, .14, .40], dir: [-92, 78]}, {lead: 0}], [4, {hold_l: 0, free_l: [.34, -.06, .54], el_l: [0, 0, 0]}], [6, {free_l: [.44, .06, .48], el_l: [.6, -.6, 0]}],
      ...[[2, 0], [3, .13], [4, .23], [5.5, .32], [7, .32], [8.5, .22], [10, .08], [11, 0], [12, .05], [13, .07], [14, .05], [15, 0]].map(([t, air]) => [t, {air}]),
      [4.5, {low: .10, hip: [-22, -22, 0], chest: [-10, 28, -2], off: [0, -.40], at: [-.52, .12, .38], dir: [-46, 58], nod: [0, 16, 0], look: .6}, {lead: 0}],
      [8, {low: .24, hip: [-10, -58, 0], chest: [-5, 12, 0], off: [0, -.54], at: [-.50, .12, .36], dir: [-38, 30], free_l: [.50, .16, .38], nod: [0, 4, 0], look: .1}, {lead: 0}],
      [11, {low: .54, hip: [0, -84, 0], chest: [0, 1, 0], off: [0, -.56], at: [-.60, .0, .08], dir: [-27, 9], r: -.30, free_l: [.57, .18, .14], el_r: [0, -1, 0], nod: [0, 3, 0], look: 0}, {lead: 0, snap: ['low', 'hip']}],
      [12.4, {dir: [-26, -1.5]}],
      [13.2, {low: .53, hip: [0, -78, 0], chest: [0, 12, 0], at: [-.58, -.02, .12], free_l: [.56, .14, .22], nod: [2, 14, 0]}, {lead: 0}], [14.2, {dir: [-25, 4]}],
      [16, {low: .54, hip: [0, -87, 0], chest: [0, 5, 0], at: [-.60, -.05, .02], free_l: [.58, .11, .02], nod: [2, 4, 0], dir: [-24, -2.5]}, {lead: 0}],
      [20, {hip: [0, -85, 0], chest: [0, 8, 0], nod: [6, 8, 0], edge: 'left'}, {lead: 0}],
    ],
  },
  // she lies and breathes
  down: {
    from: lie, to: lie,
    keys: [
      [0, {low: lie.low, hip: lie.hip, chest: lie.chest, nod: lie.nod, free_l: lie.free_l, at: lie.at}, {lead: 0}],
      [15, {low: .528, hip: [0, -84.6, 0], chest: [0, 11, 0], nod: [4, 1, 0], free_l: [.58, .105, .045], at: [-.60, -.055, .032]}, {lead: 0}],
      [21, {low: .532, chest: [0, 10, 0], nod: [4.5, 2, 0]}, {lead: 0}],
    ],
  },
  // She rolls up over the standing knee: head and chest first, the left hand pushes the floor away, the right leg is drawn in under her. The spear stands up beside her and takes her weight; with both hands on it she comes off her knee.
  rise: {
    from: lie,
    feet: [['r', .5, 4.5, [-.24, .14, -14], {lift: .07}], ['r', 6, 10, [-.20, -.46, -30], {lift: .10, via: [-.16, 0]}], ['l', 13, 16, 'guard', {lift: .04}], ['r', 15, 18.5, 'guard', {lift: .06}]],
    keys: [
      [3.3, {low: .55, hip: [-4, -72, 0], chest: [-6, 32, -3], look: .6, nod: [0, 6, 0], free_l: [.58, -.10, .03], el_l: [.5, -.5, 0], el_r: [0, 0, 0], at: [-.55, -.02, .22], dir: [-36, 14], r: -.60}, {lead: 0}],
      [5.8, {low: .49, hip: [-18, -30, -2], chest: [-16, 30, -7], off: [0, -.28], look: 1, nod: [0, 0, 0], free_l: [.48, -.42, -.08], el_l: [0, 0, 0], at: [-.46, .18, .38], dir: [-44, 53], r: -.82}, {lead: 0}],
      [7.4, {pin: 0, r: -.80}],
      [8.8, {low: .34, hip: [-26, 8, -3], chest: [-22, 22, -7], off: [0, -.02], pin: 1, pin_at: [-.37, 0, .43], dir: [-20, 84], r: -.52, l: -.70, free_l: [.24, -.30, .46], hold_l: 0, at: [-.28, .26, .42]}, {lead: 0}],
      [11, {low: .305, hip: [-26, 10, -2], chest: [-26, 20, -6], off: [0, 0], w: .5, hold_l: 1, l: -.70, pin: 1, dir: [-20, 84], r: -.50}, {lead: 0}],
      [13.6, {low: .20, hip: [-26, 14, 0], chest: [-20, 15, -3], w: .42, off: [-.05, .05], pin: 1, r: -.48, l: -.62}, {lead: 0}],
      [15, {pin: 0, at: [-.20, .10, .42], dir: [-76, 80]}],
      [17.6, {low: .06, hip: [-30, 0, -1], chest: [-13, 1, -4], w: .55, at: [-.10, .02, .36], dir: [-116, 63], r: -.30, l: -.80, edge: G.edge}, {lead: 0}],
    ],
  },
  // Her balance breaks: she is thrown open, reels to her right over a foot that comes too late, rams the butt of the spear into the ground, and behind it her knee gives way (9). The head falls last.
  grog_in: {
    to: hang,
    feet: [['r', 1, 6, hang.foot_r, {lift: .15}], ['l', 5, 9.5, hang.foot_l, {lift: .10}]],
    keys: [
      [1.4, {free_l: [.16, -.28, .40], hold_l: .6}],
      [3, {low: .05, hip: [-24, -7, 1], chest: [-8, -16, 2], w: .5, at: [-.30, .16, .42], dir: [-106, 64], r: -.28, l: -.80, hold_l: 0, free_l: [.42, .0, .42], nod: [0, -14, 0], edge: [.6, 0, .8]}, {lead: 0}],
      [5.6, {low: .15, hip: [-32, 5, -7], chest: [-20, 6, -12], w: .56, off: [-.02, .14], at: [-.56, .28, .34], dir: [-112, 82], r: -.24, pin: 0, free_l: [.70, .08, .16], nod: [0, -6, -4]}, {lead: 0}], [6.2, {at: [-.56, .32, .34]}],
      [7, {pin: 1, pin_at: hang.pin_at, dir: [150, 83], r: -.26}],
      [9.4, {low: .31, hip: [-28, 9, -5], chest: [-24, 13, -13], w: .5, off: [-.02, .05], free_l: [.56, -.30, .24], nod: [0, 4, 0], look: .5}, {lead: 0, snap: 'low'}],
    ],
  },
  // She hangs on the shaft and gasps: two breaths, the second one does not lift her any more.
  grog: {
    from: hang, to: hang,
    keys: [
      [0, hung, {lead: 0}],
      [8, {low: .285, hip: [-28, 8, -4], chest: [-25, 13, -8], nod: [0, 24, 2], free_l: [.33, -.44, .22], dir: [114, 80.8]}, {lead: 0}],
      [18, {low: .306, hip: [-28, 10.5, -4], chest: [-26, 21, -10.5], nod: [0, 31, 5], free_l: [.33, -.42, .19], dir: [122, 79.6]}, {lead: 0}],
      [26, {low: .294, hip: [-28, 9, -4], chest: [-25, 16, -9], nod: [-3, 28, 4], free_l: [.33, -.43, .21], dir: [117, 80.4]}, {lead: 0}],
      [34, {low: .309, hip: [-28, 11, -4], chest: [-26, 22, -11], nod: [-1, 33, 5], free_l: [.33, -.415, .19], dir: [123, 79.4]}, {lead: 0}],
    ],
  },
  // The head comes up first and finds the player. She climbs up the shaft, the foot goes back under her, the spear leaves the ground and falls into the left hand.
  grog_out: {
    from: hang,
    feet: [['l', 7, 12, 'guard', {lift: .11}], ['r', 12, 17, 'guard', {lift: .12}]],
    keys: [
      [4.5, {low: .295, hip: [-28, 12, -2], chest: [-22, 14, -5], off: [.06, .02], look: .9, nod: [0, 0, 0], w: .5, free_l: [.34, -.44, .24]}, {lead: 0}],
      [9, {low: .17, hip: [-32, 12, -1], chest: [-20, 12, -4], w: .5, off: [.04, .12], pin: 1, pin_at: hang.pin_at, r: -.26, dir: [120, 83], free_l: [.44, -.34, .24], hold_l: 0}, {lead: 0}],
      [10.6, {pin: 0, at: [-.46, .12, .40], dir: [-140, 86]}],
      [13.4, {low: .08, hip: [-28, 2, 0], chest: [-14, 2, -4], w: .35, off: [0, 0], at: [-.36, .10, .42], dir: [-100, 78], r: -.30, l: -.80, hold_l: 0, free_l: [.12, -.20, .44], edge: G.edge}, {lead: 0}],
      [16, {hold_l: 1, at: [-.16, .02, .38], dir: [-112, 63]}, {lead: 0}],
      [17.4, {low: .13, hip: [-33, 5, -2], chest: [-12, 6, -4], w: .6, at: [-.09, -.02, .35], dir: [-117, 57]}, {lead: 0}],
    ],
  },
  // The last blow tears the spear out of both hands (4); it goes up turning and does not come down. Her arms are still in the air when she reels back over the right foot; she stands and sways, then the right knee breaks (22).
  // For a while there is nothing but breath, and at last (40) she lifts her face to the empty sky.
  yield: {
    to: sky,
    feet: [['r', 5, 10, hang.foot_r, {lift: .14}], ['l', 12, 17, hang.foot_l, {lift: .10}]],
    keys: [
      [1.8, {low: .16, hip: [-26, 9, 0], chest: [-10, 13, -3], at: [-.10, .04, .40], dir: [-108, 52], nod: [0, 6, 0]}, {lead: 0}],
      [3.5, {low: .05, hip: [-24, -2, 0], chest: [-10, -7, 0], at: [-.14, .33, .45], dir: [-98, 71], nod: [0, -12, 0], pin: 0, hold_r: 1, hold_l: 1, pin_s: 0, free_r: [-.26, .42, .28], free_l: [.12, .16, .46]}, {lead: 0}],
      ...flight,
      [4.3, {hold_r: 0, hold_l: 0}],
      [6.4, {low: .03, hip: [-26, -11, -2], chest: [-12, -20, -3], w: .6, off: [0, -.06], free_r: [-.54, .38, .06], free_l: [.52, .36, .10], nod: [0, -10, 0], eyes: [-.6, 5.5, .8]}, {lead: 0}],
      [11, {low: .15, hip: [-30, 0, -7], chest: [-14, -6, -7], w: .72, off: [0, -.02], free_r: [-.62, .02, .14], free_l: [.64, .06, .12], nod: [0, 0, 0], eyes: [-.5, 3.2, 2]}, {lead: 0}],
      [16, {low: .08, hip: [-24, 1, 0], chest: [-10, 2, -2], w: .42, off: [0, 0], free_r: [-.44, -.48, .06], free_l: [.46, -.46, .10], nod: [0, 8, 0], eyes: [-.2, .6, 2.2], look: .8}, {lead: 0}],
      [18.6, {low: .11, hip: [-22, 3, -2], chest: [-12, 6, -5], w: .5, nod: [0, 14, 0]}, {lead: 0}],
      [22, {low: .31, hip: [-14, 10, -4], chest: [-16, 12, -8], w: .5, free_r: [-.46, -.44, .16], free_l: [.44, -.40, .24], nod: [0, 12, 0], look: .3}, {lead: 0, snap: ['low']}],
      [25.5, {low: .305, hip: [-14, 13, -3], chest: [-16, 27, -7], free_r: [-.26, -.54, .26], free_l: [.30, -.42, .26], nod: [0, 30, 2], look: .1, eyes: [-.4, .6, 2.2]}, {lead: 0, stop: true}],
      [29.5, {low: .285, hip: [-14, 10, -3], chest: [-15, 17, -5], nod: [0, 23, 1], free_r: [-.31, -.53, .24], free_l: [.32, -.44, .25]}, {lead: 0}],
      [34, {low: .308, hip: [-14, 13, -3], chest: [-16, 27, -7], nod: [0, 31, 3], look: .1, eyes: [-.6, 2, 2.2], free_l: [.30, -.42, .26], free_r: [-.28, -.54, .22]}, {lead: 0}],
      [41, {low: .30, hip: sky.hip, chest: [-10, -5, -4], nod: [0, 0, 2], look: 1, eyes: [-.8, 6.5, 1.8], free_l: [.36, -.50, .16], free_r: [-.40, -.54, .03]}, {lead: {chest: 1, low: 1, hip: 1.5}, stop: true}],
      [50, {low: .280, hip: [-10, 0, -2], chest: [-9, -10, -3], eyes: sky.eyes, nod: [0, -3, 0], free_l: [.40, -.49, .15], free_r: [-.44, -.51, .04]}, {lead: 0}],
      [61, {low: .310, hip: [-10, 3, -2], chest: [-11, 1, -5], nod: [0, 1, -1], free_l: [.35, -.53, .11], free_r: [-.38, -.55, .0]}, {lead: 0}],
    ],
  },
  };
};
