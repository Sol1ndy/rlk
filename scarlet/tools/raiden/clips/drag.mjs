// The blade drags along the floor behind her: five bounds, one to a beat, then up out of the floor through the player to the sky, and down again with all of her.
export default ({cut, lunge, sub}) => {
  const D = Math.PI / 180, L0 = {lead: 0}, R = -.76;
  // the spear while it is dragged: the right hand is at H, the point `y` over the floor in the direction `yaw`. The hands follow the hips late, the point stays down whatever the body does
  const tow = (t, H, yaw, y = .08, o = {}) => [t, {pin: 1, pin_s: R, r: R, l: -1.28, pin_at: H, dir: [yaw, Math.asin((y - H[1]) / (1.6 - R)) / D]}, o];
  // the spear stuck in the floor: the point is `out` nearer to her than where it went in, the cap lies towards `cap`, `roll` turns the shaft
  const stuck = (t, cap, roll, out = 0, ch = {}, o = {}) => { const P = [1.05 - .25 * out, -.17 + .28 * out, 3.64 - .95 * out]; return [t, {pin: 1, pin_s: 1.6, pin_at: P, dir: sub(P, [cap[0], cap[1], cap[2] + .02]), edge: [Math.sin(roll * D), -Math.cos(roll * D), 0], ...ch}, {lead: 0, ...o}]; };
  const feet = [['l', 0, 5, [.14, -.22, 8], {lift: 0}], ['r', 1, 8, [-.13, .38, -12], {lift: .26}]], keys = [];
  // A bound. T: the foot comes down in front, hard; T+2.5: she falls into that knee, the head goes on down; T+6: thrown off the floor again, long from the toes to the head; T+10: hanging, the knees drawn up. While it is down the foot runs back with the floor.
  const run = [[8, 'r'], [22, 'l'], [36, 'r'], [50, 'l']];
  run.forEach(([T, f], i) => { const g = f === 'l' ? 'r' : 'l', k = f === 'r' ? 1 : -1, x = f === 'r' ? -.13 : .13, big = 1 + i * .06;
    feet.push([f, T, T + 6, [x * .9, -.40, f === 'r' ? -18 : 6], {lift: 0}]);
    if (T < 50) feet.push([f, T + 6, T + 28, [x, .40, f === 'r' ? -12 : 4], {lift: .30, late: .8}]);
    else feet.push([f, T + 6, T + 14, [.18, -.36, 14], {lift: .16}]);
    if (!i) feet.push([g, 5, 22, [-x, .40, 4], {lift: .30, late: .8}]);
    keys.push(
      [T, {low: .06, hip: [-22 + 13 * k, 20, 2 * k], chest: [-34 - 12 * k, 7, -5], w: .5, off: [0, i ? -.12 : -.06], nod: [0, -4, 0]}, L0],
      [T + 2.5, {low: .25 * big}, L0], [T + 3, {hip: [-22 + 9 * k, 27, 3 * k], chest: [-34 - 8 * k, 14, -5], nod: [0, 5, 0]}, L0],
      [T + 6.3, {low: -.01, off: [0, .10], hip: [-22 - 3 * k, 19, 0], chest: [-36 + 2 * k, 2, -5], nod: [0, -5, 0]}, L0], [T + 10, {low: .09, off: [0, .03], hip: [-22 - 11 * k, 20, -2 * k], chest: [-36 + 10 * k, 5, -5]}, L0],
      ...[[6, 0], [7.5, .09], [10, .18], [12.5, .09], [14, 0]].map(([d, a]) => [T + d, {air: a * big}]),
      tow(T, [-.47, .90, -.10], -164), tow(T + 1.6, [-.49, .80, -.10], -170, .13), tow(T + 4, [-.49, .72, -.13], -167));
    if (T < 50) keys.push(tow(T + 7, [-.46, .94, -.17], -161), tow(T + 11, [-.46, .98, -.13], -162));
  });
  return {
    drag: {
      dig: [['h2+1', 'h2+13', .14]],
      feet: [...feet, ['r', 70, 78, [-.20, -.40, -34], {lift: .20}], lunge('r', 'h2', [-.04, .60, -3], {lift: .34}), ['r', 102, 109, 'guard', {lift: .14}], ['l', 108, 115, 'guard', {lift: .14}]],
      keys: [[.5, {pin: 0}], ...keys,
        // the fifth bound lands in front of the player: while she still hangs in the air the hands run back to the end of the shaft, then the hips turn, then the trunk, and the point leaves the floor behind her and comes up in front
        [54, {at: [-.42, -.40, .22]}], [57.5, {pin: 0}],
        // (for the beat before that the blade swings out to her right, off the floor: the player must see it there)
        [58.5, {at: [-.42, -.30, .36], dir: [-139, -7], r: -.94, l: -1.40}, L0], [61, {low: .10, hip: [-34, 20, -3], chest: [-38, 12, -7], w: .45, nod: [0, 0, 0], at: [-.40, -.22, .46], dir: [-138, -9], r: -1.06, l: -1.46}, L0], [62.7, {dir: [-116, -19]}],
        [64.2, {at: [-.12, -.20, .56], dir: [-74, -20], r: -1.10, l: -1.48}, L0],
        ['h1', {low: .19, hip: [8, 15, 2], chest: [18, 16, 3], w: .62, at: [-.12, -.10, .54], dir: [-5, 1], r: -1.08, l: -1.46}, {snap: 'dir', lead: {hip: .5, chest: 0, low: 1, w: 1, off: 1, at: 0}}],
        [69, {low: .06, hip: [14, 2, 0], chest: [18, -4, 6], w: .66, at: [-.12, .22, .50], dir: [4, 60]}, L0],
        // it pulls her up with it until she stands on her toes with both arms stretched out over her head; there she holds the weight, shaking
        [74.5, {low: -.03, hip: [-8, -5, 0], chest: [-8, -11, 0], w: .5, off: [0, -.02], at: [-.09, .37, .425], edge: [-.8, 0, .6], r: -1.0, l: -1.38}, L0],
        // (the weight draws her over backwards: she bends like a bow, the point sinks behind her head, slowly at first)
        ...[0, 1, 2, 3, 4, 5, 6, 7, 8, 9].map(i => [74.5 + i * 1.65, {dir: [180 - i, 85.5 - i * i * .13 + (i % 2 ? -.8 : .8)], low: -.03 + (i % 2 ? .008 : 0)}, L0]),
        [80, {hip: [-16, -8, 0], chest: [-18, -14, 1], off: [0, .02], w: .55}, L0], [86.5, {hip: [-24, -11, 0], chest: [-26, -17, 1], off: [0, .08], w: .40}, L0], [89.6, {at: [-.15, .36, .49], r: -1.0, l: -1.38, edge: [-.8, 0, .6]}, L0], [90.4, {hip: [2, -2, 0], chest: [-20, -13, -2]}, L0],
        ...cut('h2', 'top', {low: .21}, {low: .28, dir: [12, -13]}, {over: [.03, 2]}),
        ['h2+4', {dir: [11, -13]}, {stop: true}],
        [101, {low: .295, hip: [22, 19, 2], chest: [34, 24, 4], w: .60, dir: [11, -12]}, {lead: 0, stop: true}],
        [107, {low: .20, hip: [12, 9, 2], chest: [24, 9, 3], w: .5, at: [-.16, .02, .46], dir: [33, 13], r: -1.20, l: -1.50, nod: [0, 0, 0]}, {lead: {hip: 1, low: 1.5, chest: .5, at: 2}}],
        [111, {low: .12, hip: [-6, 4, 1], chest: [6, 4, 1], at: [.01, .06, .44], dir: [26, 46], r: -1.06, l: -1.36}, L0], [115, {low: .08, hip: [-22, 2, 0], chest: [-10, 2, -2], at: [0, .04, .36], dir: [2, 82], r: -.60, l: -.88}, L0], [116.5, {r: -.42, l: -.74}],
      ],
    },
    // The point goes into the floor beside the player and stays there, and she runs into the end of her own shaft. She does not let go of it: two pulls with a twist, the third one brings it out and throws her back.
    drag_open: {
      from: ['drag', 'h2'], dig: [[0, 33, .4]],
      feet: [['l', 1, 7, [.50, .26, 18], {lift: .18}], ['r', 31, 37, 'guard', {lift: .16}], ['l', 36, 41, 'guard', {lift: .10, via: [.07, 0]}]],
      keys: [
        [.5, {pin: 1, pin_s: 1.6, pin_at: [-.13, 1.18, 3.50], dir: [-.13, .15, .98]}, L0], [1.6, {pin_at: [.46, .62, 3.60], dir: [.04, -.03, 1]}], stuck(3, [.34, .74, .64], 0, 0, {r: -1.16, l: -1.48, el_l: [0, 0, 0]}, {snap: 'dir'}),
        // it stops dead; she does not: the cap goes into her belly and she folds over it, over to her left, the head last
        [3.5, {low: .20, hip: [22, 20, 5], chest: [26, 20, 5], w: .46, off: [0, -.04], nod: [0, 0, 0], look: .6}, L0], stuck(5, [.36, .66, .66], 0),
        [7, {low: .27, hip: [14, 33, 8], chest: [14, 30, 11], w: .36, off: [0, -.175], look: 0, el_l: [1.4, .6, .8]}, L0], [8, {nod: [0, 26, 8]}], stuck(7.5, [.38, .52, .66], 0),
        [10, {low: .24, chest: [15, 27, 10]}, L0], stuck(10, [.38, .56, .66], 0),
        // 12: she throws herself back and turns the shaft; nothing moves but her
        [13.5, {low: .24, hip: [24, 0, 6], chest: [28, -4, 7], w: .42, off: [0, -.05], look: .9}, L0], [14.5, {nod: [0, -6, 0]}], stuck(13.5, [.40, .86, .60], 36, .08, {r: -1.22, l: -1.54}),
        [18, {low: .30, hip: [14, 25, 6], chest: [16, 25, 8], w: .38, off: [0, -.165], look: .1}, L0], [19, {nod: [0, 18, 6]}], stuck(18, [.40, .52, .64], 0, .08),
        // 22: again, lower, with her whole weight and the shaft turned the other way
        [23.5, {low: .33, hip: [30, -6, 7], chest: [32, -10, 8], w: .46, off: [0, -.07], look: .9}, L0], [24.5, {nod: [0, -10, 0]}], stuck(23.5, [.44, .87, .58], -44, .16),
        [27.5, {low: .28, hip: [20, 14, 6], chest: [24, 14, 9], w: .42, off: [-.01, -.16], look: .5}, L0], [28, {nod: [0, 10, 3]}], stuck(27.5, [.42, .60, .60], 0, .14),
        // 32: it comes out all at once, the point flies up, and she catches herself on the right foot behind her
        [31.5, {low: .20, hip: [20, -5, 0], chest: [30, -8, 0], w: .5, off: [0, -.09], nod: [0, -4, 0], look: 1}, L0], stuck(31, [.38, .88, .52], 16, .30, {el_l: [1.4, .6, .8]}),
        [33, {pin: 0, at: [-.14, .02, .55], dir: [12, 8], r: -1.18, l: -1.52, el_l: [0, 0, 0]}, L0], [37, {low: .13, hip: [-22, -2, 0], chest: [-10, -4, -1], w: .55, off: [0, 0], at: [-.04, .06, .44], dir: [6, 62], r: -.86, l: -1.18}, L0], [40.5, {at: [-.05, .05, .39], dir: [-60, 80], r: -.44, l: -.76}, L0],
      ],
    },
  };
};
