// The four walks of the third phase: p3_walk, p3_walk_b, p3_side_l, p3_side_r. Legs and hips go as in the first phase, only that she faces him. What is above them walks upright and quiet: the shoulders take back what the hips turn, her hands hardly swing,
// and the sword stays upright in a3, sinks with every step and swings one degree, later than she does.
// The loops are waves, as in the first phase: c(x) is 1 at the place x of the loop (0..1) and -1 half a loop away, cc(x) the same twice in a loop: every line says WHEN a part of her is furthest
const N = 14, loop = f => [...Array(8).keys()].map(i => [i * N / 8, f(x => Math.cos(2 * Math.PI * (i / 8 - x)), x => Math.cos(4 * Math.PI * (i / 8 - x))), {lead: 0}]);
const twice = s => ({...s, make: (n, T) => s.make(n, T / 2)});                             // two short steps in the time of one loop
export default ({REST, add, angles, stride}) => {
  const [yaw, pitch] = angles(REST.dir), L = [.463, -.522, .104], R = [-.465, -.498, .150];
  // sword and hands: `down` how much lower she goes than she stands, `a` the wave of her steps, `b` that of her weight
  const quiet = (down, a, b, side = 0) => ({at: add(REST.at, [side * .02 * a(.42), -down - .03 * b(.2), .02 * (1 - Math.abs(side)) * a(.4)]), dir: [yaw, pitch + a(.36)], l: add(L, [.01, .01 * b(.3), -.05 * a(.12) * (1 - Math.abs(side))]), r: add(R, [-.01, .01 * b(.3), .05 * a(.12) * (1 - Math.abs(side))])});
  return {
    // the left foot lands at 0, the right one at half; she sinks into every step and rises over the standing leg
    p3_walk: {feet: stride({v: [0, .12], duty: .56, lift: .13, l: [.12, 0, 2], r: [-.13, -.06, -8]}), keys: loop((c, cc) => ({
      low: .07 + .033 * cc(.07), off: [.045 * c(.27), 0], hip: [-7 * c(.02), 3 + 1.5 * cc(.05), -3 * c(.27)], chest: [8 * c(.06), 1 + 1.5 * cc(.13), 3 * c(.30)], ...quiet(.10, c, cc)}))},
    // backwards: the foot feels its way and takes the weight late; the trunk stays over the hips
    p3_walk_b: {feet: stride({v: [0, -.10], duty: .58, lift: .11, l: [.13, .06, 4], r: [-.14, -.08, -10]}), keys: loop((c, cc) => ({
      low: .08 + .028 * cc(.12), off: [.04 * c(.32), 0], hip: [6 * c(.04), -1 + 1.5 * cc(.1), -2.5 * c(.3)], chest: [-7 * c(.08), 2 + 1.5 * cc(.18), 2.5 * c(.33)], ...quiet(.11, c, cc)}))},
    // sideways she never crosses her feet: the leading foot reaches out at 0 and 7, the other one closes up behind it
    p3_side_l: {feet: twice(stride({v: [.10, 0], duty: .56, lift: .10, l: [.25, .12, 10], r: [-.25, -.14, -14]})), keys: loop((c, cc) => ({
      low: .09 + .03 * cc(.06), off: [.035 * cc(.42), 0], hip: [3 * cc(.05), 2, 2 + 3 * cc(.45)], chest: [-3 * cc(.1), 1 + 1.5 * cc(.14), -2 - 3 * cc(.05)], ...quiet(.12, cc, cc, 1)}))},
    p3_side_r: {feet: twice(stride({v: [-.10, 0], duty: .56, lift: .10, l: [.25, .12, 10], r: [-.25, -.14, -14], lands: {r: 0, l: .5}})), keys: loop((c, cc) => ({
      low: .09 + .03 * cc(.06), off: [-.035 * cc(.42), 0], hip: [-3 * cc(.05), 2, -2 - 3 * cc(.45)], chest: [3 * cc(.1), 1 + 1.5 * cc(.14), 2 + 3 * cc(.05)], ...quiet(.12, cc, cc, -1)}))},
  };
};
