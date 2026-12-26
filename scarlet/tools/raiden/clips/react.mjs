// What the player does to her. Both clips start in the middle of something else: the first 3 (flinch) or 4 (stagger) ticks are the way from whatever is on the screen to the pose of that tick, so that pose is the picture that counts.
export default () => ({
  // Her last blow was turned away: the blade springs up, it takes the arms, the chest and the head with it, and the front foot has to catch her behind.
  flinch: {
    from: {low: .20, w: .5, hip: [16, 12, 1], chest: [22, 14, 3], at: [-.15, -.02, .48], dir: [-5, 4], r: -1.05, l: -1.43, foot_l: [.17, .27, 2], foot_r: [-.14, .42, -4]},
    feet: [['r', 0, 5, 'guard', {lift: .14}]],
    keys: [
      [3, {low: .07, w: .55, off: [.02, -.05], hip: [0, -5, 2], chest: [4, -13, 4], at: [-.22, .20, .40], dir: [-26, 54], r: -.98, l: -1.36, nod: [0, -20, 4]}, {lead: 0}],
      [5.5, {low: .17, w: .85, off: [0, -.05], hip: [-18, -3, 0], chest: [-6, -7, 0], at: [-.21, .14, .36], dir: [-70, 68], r: -.74, l: -1.14, nod: [0, -9, 0]}, {lead: 0}],
      [8, {low: .11, w: .6, off: [0, 0], hip: [-26, 3, 0], chest: [-11, 7, -3], at: [-.10, .02, .36], dir: [-106, 56], r: -.40, l: -.86, nod: [0, 6, 0]}, {lead: 0}],
    ],
  },
  // Hit in the middle of the body: she folds over it, the front foot is pulled back under her, one hand leaves the shaft and the spear sags to the floor beside her.
  stagger: {
    feet: [['l', 0, 5, [.22, -.10, 18], {lift: .10}], ['l', 9, 13, 'guard', {lift: .10}]],
    keys: [
      [4, {low: .20, w: .7, off: [-.14, -.12], hip: [-20, 10, -5], chest: [0, 30, -8], at: [-.48, -.14, .36], dir: [-94, -6], edge: [0, -.8, .6], r: -.90, l: -1.2, hold_l: 0, free_l: [.10, -.26, .34], nod: [0, 16, 0], look: .5}, {lead: 0}],
      [7, {low: .28, w: .75, off: [-.18, -.06], hip: [-26, 14, -7], chest: [-4, 30, -9], at: [-.48, -.18, .37], dir: [-106, -9], r: -.95, free_l: [.10, -.28, .32], nod: [0, 22, 0], look: .4}, {lead: 0}],
      [10.5, {low: .17, w: .6, off: [-.08, 0], hip: [-28, 7, -3], chest: [-8, 13, -5], hold_l: 0, at: [-.36, -.08, .40], dir: [-112, 14], r: -.66, l: -1.02, free_l: [.0, -.12, .44], nod: [0, 8, 0], look: .8}, {lead: 0}],
      [13, {hold_l: 1}, {lead: 0}],
    ],
  },
});
