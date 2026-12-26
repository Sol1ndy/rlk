// The wheel: the spear turns beside her right shoulder in one plane, half a turn in 14 ticks, always as fast. The plane, the turning and the hands are made by the helpers; the beats are written below.
export default ({add, mul}) => {
  const D = Math.PI / 180, YAW = 15 * D, TILT = 6 * D, TURN = 180 / 14;
  // the plane of the wheel leans a little and runs from behind her right side to the player: F = to the player, U = up, N = square to it (her left)
  const F = [Math.sin(YAW), 0, Math.cos(YAW)], N0 = [Math.cos(YAW), 0, -Math.sin(YAW)], U = add(mul([0, 1, 0], Math.cos(TILT)), mul(N0, Math.sin(TILT))), N = add(mul(N0, Math.cos(TILT)), mul([0, 1, 0], -Math.sin(TILT)));
  const spin = a => add(mul(F, Math.cos(a * D)), mul(U, Math.sin(a * D)));                                                          // where the blade points: 0 to the player, 90 up, 180 behind her
  const edge = (a, roll) => add(mul(add(mul(F, Math.sin(a * D)), mul(U, -Math.cos(a * D))), Math.cos(roll * D)), mul(N, Math.sin(roll * D)));     // the sharp side: into the turn, rolled over so far that the player sees the flat
  const axis = (t, x, y, z) => [t, {pin: 1, pin_at: [x, y, z]}], grip = (t, r) => [t, {pin_s: r, r}], left = (t, hold_l, l, free_l) => [t, {hold_l, l, ...(free_l ? {free_l} : {})}];
  const L0 = {lead: 0};

  // the beats that strike with the butt end: their speed and place are not the blade's
  const BUTT = {0: ['h2', 'h4'], 52: ['h3'], 80: ['h2']};

  const wheel = rest => {
    const keys = [], feet = [['l', 1, 8, [.18, .10, 4], {lift: .28}], ['r', 12, 21, [-.18, -.42, -46], {lift: .28}]];
    // she pushes the spear off her shoulder, and from tick 4 on nothing changes the turning any more
    for (let t = 4; t <= 94.01; t += t === 4 ? 2.5 : 3.5) keys.push([t, {dir: spin((38 - t) * TURN)}]);
    // two turns that do not reach: the shaft runs through the middle, the axis stays close to her shoulder
    keys.push([.5, {pin: 0}], grip(.5, -.28), axis(1.5, -.31, 1.32, .25), axis(4.5, -.33, 1.40, .03), grip(4, -.26), axis(10, -.30, 1.36, .28), grip(10, .06), axis(17, -.31, 1.40, .02), grip(17, .30), axis(24, -.28, 1.36, .22), grip(24, -.06),
      left(2, 1, -.70), left(4.5, 0, -.6, [.1, -.3, .42]), left(9, 0, -.05, [.05, .0, .5]), left(13, 0, -.10, [-.02, .2, .46]), left(15, 1, -.03), left(18, 1, 0, [.0, .0, .5]), left(20.5, 0, -.02, [.16, -.14, .48]), left(23.5, 0, .1, [.34, -.2, .36]),
      [3, {hip: [-38, -3, 0], chest: [-26, -6, 0], low: .03, w: .52, off: [.05, 0]}, L0], [10, {hip: [-24, 8, 0], chest: [-16, 10, 0], low: .16, w: .45}, L0],
      [17, {hip: [-42, -4, 1], chest: [-34, -7, 0], low: .03, w: .45, off: [0, 0]}, {lead: {hip: 1, chest: 0, low: 1, w: 1, off: 1}}], [24, {hip: [-26, 8, 0], chest: [-16, 10, 0], low: .16, w: .5, off: [.03, 0]}, L0]);
    // hit, foot, its step, z of the foot, z of the axis when it is over her and when it strikes, how hard, the hand at the hit
    const beats = [[38, 'l', 28, 36, .50, -.10, .72, 1, .45], [52, 'r', 42, rest === 52 ? 51 : 50, -.20, .20, .82, 1, .45], [66, 'l', rest === 52 ? 55 : 56, 64, .64, .16, .93, 1.08, .45], [80, 'r', 70, rest === 80 ? 79 : 78, -.04, .38, 1.02, 1.08, .45], [94, 'l', 84, 92, .76, .23, 1.10, 1.2, .55]];
    for (const [h, f, a, b, z, zs, zh, k, rh] of beats) { const blade = f === 'l', s = blade ? 1 : -1, after = h - 14 === rest, dz = zh - zs;
      feet.push([f, a, b, blade ? [.17, z, 0] : [-.18, z, -30], {lift: .30}]);
      if (h === rest) {
        // the shaft runs back through her hand: what comes down in front is a stump, and the whole blade is out behind her. She sits back under it; the left hand takes the cap and levers the blade up
        keys.push([h - 8, {hip: [-36, -4, 2], chest: [-32, -6, 0], low: .04, w: .40, off: [0, 0]}, L0], [h, {hip: [-52, -5, 0], chest: [-30, -11, 2], low: .20, w: .72, off: [.10, 0]}, {lead: {hip: 1, low: -1, w: 1, off: 1}}], [h + 3, {hip: [-54, -5, 0], chest: [-32, -12, 2], low: .17}, L0],
          grip(h - 7, .30), grip(h - 5, .12), grip(h - 4, -.08), grip(h - 3, -.42), grip(h - 1.5, -.82), grip(h, -1.0), grip(h + 3, -1.0), axis(h - 7, -.31, 1.40, zs - .06), axis(h - 4, -.31, 1.43, zs - .14), axis(h, -.33, 1.40, zs - .29 - (h > 52 ? .04 : 0)), axis(h + 3, -.33, 1.42, zs - .29 - (h > 52 ? .04 : 0)),
          left(h - 3.2, 0, -1.38, [.10, -.02, .48]), left(h - .8, 1, -1.38), left(h + 4.5, 1, -1.32, [.05, -.1, .5]), left(h + 6.6, 0, -1.0, [.15, -.25, .48]));
        continue; }
      // over her: she stands tall on one leg, the other knee up, chest wound to the right, and the left hand pushes the shaft over the top
      keys.push([h - 10, blade ? {low: .03, w: .46, off: [.06, 0]} : {low: .03, w: .46, off: [-.03, 0]}, {lead: {low: -2, w: 0, off: 0}}], [h - 5.5, blade ? {hip: [-46, -5, 1], chest: [-28, -9, 1]} : {hip: [-40, -4, 2], chest: [-34, -8, -1]}, {lead: {hip: 2.5, chest: 0}}]);
      if (!after) keys.push(axis(h - 10, -.31, 1.37, h === 38 ? zs : zs + .42 * dz), axis(h - 7, -.31, 1.40, zs + (h === 38 ? .04 : .12) * dz), grip(h - 10, h === 38 ? -.04 : .015 * s), grip(h - 7, -.30 * s), grip(h - 3.5, -.36 * s), left(h - 9.2, 0, .16 * s, [-.06, .17, .45]), left(h - 8, 1, .10 * s), left(h - 7, 1, .01 * s), left(h - 5, 1, -.03 * s, [.05, -.05, .5]), left(h - 3, 0, 0, [.14, -.12, .50]));
      else keys.push(axis(h - 7, -.31, 1.44, zs + (h === 94 ? -.02 : .04) * dz), grip(h - 7, h === 94 ? -.52 : -.60), left(h - 3, 0, -.6, [.18, -.25, .48]));
      // it comes down with her: the foot is there, she sinks onto it, the chest turns through, the arm goes out
      keys.push(axis(h - 3.5, -.285, 1.48, zs + (h === 94 ? .38 : after ? .42 : .45) * dz), axis(h - 1, -.26, 1.39, zs + (h === 94 ? after ? .66 : .75 : after ? .77 : .82) * dz), axis(h + 1.5, -.26, 1.23, zh), grip(h + .5, -rh * s), left(h + .5, 0, .08 * -s, [.42, -.20, .32]),
        [h + 1, blade ? {hip: [-22, 13 * k, 1], chest: [-10, 16 * k, 3], low: .23 * k, w: .40, off: [.07, 0]} : {hip: [-6, 12 * k, 2], chest: [-18, 16 * k, 3], low: .20 * k, w: .36, off: [.07, 0]}, {lead: {hip: .5, chest: 0, low: -.5, w: 2, off: 2}}]);
      if (blade) for (const [t, r] of [[h - 10, 0], [h - 7, 35], [h - 5, 30], [h - 1, 0]]) keys.push([t, {edge: edge((h - t) * TURN, r)}]);
      if (h < 94) keys.push([h + 4, {edge: edge((blade ? -4 : 10) * TURN, 0)}]);
    }
    // the blade comes to rest over the floor; she sinks behind it, pushes herself up from her knee, lifts the blade the way it came and lays it back on her shoulder
    for (const [t, a] of [[95, -TURN], [96.6, -28], [99, -33], [103.5, -29], [108, -4], [112, 52], [115.5, 94]]) keys.push([t, {dir: spin(a)}, t === 99 ? {stop: true} : {}]);
    keys.push(axis(98.5, -.25, 1.17, 1.10), axis(102.5, -.26, 1.20, 1.00), axis(108, -.30, 1.34, .57), axis(112, -.37, 1.38, .28), axis(116.5, -.37, 1.30, .23), grip(104, -.52), grip(108, -.42), grip(112, -.36), grip(116.5, -.31),
      [98.5, {hip: [-14, 15, 3], chest: [-2, 19, 4], low: .255, w: .36, off: [.12, 0], nod: [0, 0, 0]}, L0], [101.5, {low: .265, hip: [-15, 16, 3], chest: [-5, 21, 4], nod: [0, 7, 0]}, L0], [109, {low: .13, hip: [-30, 5, 1], chest: [-14, 6, 0], w: .5, off: [.04, 0], nod: [0, 0, 0]}, L0], [115, {low: .06, hip: [-36, 0, 0], chest: [-26, -1, -1], off: [0, 0]}, L0],
      left(98, 0, -.8, [.22, -.42, .36]), left(105, 0, -.8, [.24, -.44, .36]), left(112, 0, -.62, [.02, -.35, .40]), left(115.5, 1, -.62));
    feet.push(['r', 102, 109, 'guard', {lift: .09}], ['l', 108, 115, 'guard', {lift: .16}]);
    return {feet, keys, free: BUTT[rest]};
  };
  // Thrown back: the wheel runs the wrong way round and faster, over her head, and the shaft comes down on her own left shoulder from behind
  const wheel_open = {
    from: ['wheel_a', 'h4'],
    feet: [['r', 2, 8, [-.20, -.44, -40], {lift: .18}], ['l', 9, 14, [.34, .34, 16], {lift: .16}], ['l', 29, 34, 'guard', {lift: .10, via: [.05, 0]}], ['r', 34, 39, 'guard', {lift: .08}]],
    keys: [
      // the blade flies up and pulls her arm and her chest open
      [2.5, {low: .13, hip: [-26, 0, 0], chest: [-20, -6, 2], w: .5, off: [.05, 0], nod: [0, -8, 0], dir: spin(44)}, L0], axis(2.5, -.27, 1.48, .62),
      [5, {low: .06, hip: [-8, -7, 1], chest: [2, -10, 2], w: .62, off: [.0, 0], nod: [0, -12, 0], dir: [.0, .99, -.10]}, L0], axis(5, -.15, 1.58, .50),
      [7, {dir: [.24, .86, -.45]}], axis(7, .13, 1.52, .45),
      // 9: the shaft falls on her left shoulder; it knocks her forward and to that side, both knees give
      [9, {low: .08, hip: [8, 2, 1], chest: [24, 1, 0], w: .5, off: [-.01, 0], nod: [-14, -5, -8], dir: [.34, .10, -.93]}, {lead: 0, snap: 'dir'}], axis(9, .28, 1.41, .43), grip(9, -.52),
      left(1, 0, -.5, [.46, .06, .30]), left(5, 0, -.2, [.52, .30, .10]), left(9, 0, -.2, [.46, .20, .28]),
      [13, {low: .27, hip: [10, 13, 6], chest: [14, 15, 7], w: .45, off: [.12, .02], nod: [-6, 16, 8], look: .6}, {lead: {low: 0, hip: 0, chest: -1, w: 0, off: 0}, over: [.10, 3]}],
      // it rolls off outside her arm, the butt thuds into the floor in front of her, and she hangs on it as on a staff; the right hand holds the hurt shoulder
      [9, {hold_r: 1}], [11, {hold_r: 0, free_r: [.05, .0, .40]}], [13.5, {hold_r: 0, free_r: [.12, .0, .29], r: -.60}], left(12.5, 1, -.72),
      [11.5, {dir: [.34, .44, -.83], pin_s: -1.1, pin_at: [.60, .72, .92]}], [14, {dir: [.12, .78, -.61], pin_s: -1.6, pin_at: [.80, .03, .86]}, {snap: ['dir', 'pin_at']}],
      [17, {low: .31, hip: [12, 16, 6], chest: [14, 19, 8], off: [.16, .02], nod: [0, 22, 6], look: .4, dir: [.16, .74, -.65]}, L0], left(18, 1, -.76),
      // she tries to rise, and the knees give once more: down she goes on the shaft, the head last
      [20.5, {low: .25, hip: [10, 13, 5], chest: [12, 13, 6], off: [.14, .02], nod: [0, 9, 3], look: .6, dir: [.16, .77, -.61], pin_s: -1.6, pin_at: [.80, .03, .86]}, L0], left(20.5, 1, -.80),
      [23.5, {low: .325, hip: [12, 16, 6], chest: [15, 20, 9], off: [.16, .02], dir: [.18, .73, -.66], pin_s: -1.6, pin_at: [.80, .035, .86]}, L0], [24.2, {nod: [0, 21, 7], look: .4}], left(24, 1, -.86),
      [27, {low: .28, hip: [8, 12, 5], chest: [10, 13, 6], off: [.13, .02], nod: [0, 12, 4], look: .7, dir: [.16, .79, -.58], hold_r: 0, free_r: [.12, .0, .29], pin_s: -1.6, pin_at: [.80, .03, .86]}, L0],
      // 32: she pushes herself up along the shaft and brings it past her face to the right shoulder
      [31, {low: .18, hip: [0, 8, 2], chest: [6, 7, 2], off: [.03, 0], w: .45, nod: [0, 3, 0], look: 1, dir: [.13, .98, -.15], hold_r: 0, free_r: [.06, -.1, .42], pin_s: -1.6, pin_at: [.70, .04, .94]}, L0], left(31, 1, -.86),
      [34, {hold_r: 1, r: -.44, dir: [-.02, 1, -.04], pin_s: -1.6, pin_at: [.40, .14, .88]}], [36.5, {low: .10, hip: [-12, 2, 0], chest: [4, -3, 0], off: [0, 0], w: .5, dir: [-.12, .99, -.04], pin_s: -1.6, pin_at: [.12, .16, .77]}, L0], left(35, 1, -.84),
    ],
  };
  return {wheel_a: wheel(52), wheel_b: wheel(0), wheel_c: wheel(80), wheel_open};
};
