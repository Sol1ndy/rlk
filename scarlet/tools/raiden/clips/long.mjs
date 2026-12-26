// long: the spear laid along her cheek, three thrusts that go a little deeper each time, then one to the end of the shaft; long_open: that blade struck down into the floor, two pulls until it lets go
// long_open: the blade stands in the floor beside his foot, the place s = 1 of the shaft at ROOT. stuck(yaw, pitch, out) = the keys of the spear while it stands there, bent aside by the pull and drawn out so far; the place s = -1.1 between her hands is what is written down.
const D = Math.PI / 180, ROOT = [-.14, 0, 2.2], GRIP = -1.1, YAW = 21, PITCH = -34;
const lie = (y, p) => [Math.sin(y * D) * Math.cos(p * D), Math.sin(p * D), Math.cos(y * D) * Math.cos(p * D)], stuck = (y = 0, p = 0, out = 0) => { const d = lie(YAW + y, PITCH + p); return {pin_at: ROOT.map((v, i) => +(v - d[i] * (1 - GRIP + out)).toFixed(4)), dir: d}; };
export default ({wind, cut}) => ({
  long: {
    long: true,
    feet: [['l', 1, 8, [.14, .32, -4], {lift: .20}], ['r', 13, 21, [-.28, -.44, -68], {lift: .24}], ['l', 30, 36, [.10, .54, -2], {lift: .20}], ['r', 43, 47, [-.32, -.32, -66], {lift: .10}], ['l', 45, 50, [.02, .66, -2], {lift: .18}], ['r', 57, 61, [-.44, -.20, -64], {lift: .10}], ['l', 59, 64, [-.10, .76, -2], {lift: .20}],
      ['l', 70, 77, [-.10, .22, -8], {lift: .18}], ['r', 77, 84, [-.52, -.42, -74], {lift: .18}], ['l', 87, 93, [-.31, .74, 4], {lift: .30}], ['r', 87.5, 92.5, [-.62, -.28, -62], {lift: .12}], ['l', 103, 111, [.17, .27, 2], {lift: .16}], ['r', 110, 117, 'guard', {lift: .14}]],
    keys: [
      // the left hand lets go below, the right one lifts the spear over to the shoulder, the left one takes it again in front
      // (it tips over as evenly as its weight lets it: this is no blow)
      [.7, {hold_l: 1, l: -.8, r: -.32}],
      [2.4, {hold_l: 0, l: -.55, free_l: [.10, -.07, .43], at: [-.36, .06, .46], dir: [-74, 71], r: -.46, hip: [-40, -3, -2], chest: [-22, -4, -4], w: .8, low: .02}, {lead: 0}],
      [4, {at: [-.42, .15, .38], dir: [-42, 50], r: -.62, low: .04}, {lead: 0}], [4.8, {l: -.36}], [5.5, {dir: [-25, 28]}],
      [6.7, {hold_l: 1, l: -.30, at: [-.45, .25, .28], r: -.82, dir: [-19, 12], low: .10, hip: [-52, 0, -4], chest: [-26, -2, -5]}, {lead: 0}],
      // the point tells him the beat, out and back, out and back; the foot and the knees do it, the arms only hold
      [8, {at: [-.42, .22, .42], dir: [-15, -6], w: .45, low: .15, hip: [-48, 5, -3], chest: [-24, 3, -4]}, {lead: 0}], [12, {at: [-.50, .26, .20], dir: [-15, -4], w: .5, low: .08, hip: [-54, -2, -4], chest: [-28, -4, -6]}, {lead: 0}],
      [19, {at: [-.53, .28, .12], dir: [-17, -2], low: .02, w: .3, hip: [-58, -5, -5], chest: [-30, -6, -7]}, {lead: 0}], [22, {at: [-.42, .22, .44], dir: [-15, -7], low: .19, w: .55, hip: [-50, 6, -3], chest: [-26, 4, -4]}, {lead: 0}],
      wind(27, 'thrust', 'h1', {dir: [-14, -5], low: .10, off: [0, 0], hip: [-54, 0, -4], chest: [-28, -3, -6], at: [-.49, .23, .25]}, {creep: {hip: [-9, -4, -1], chest: [-6, -5, -2], at: [-.05, .04, -.09], low: .07, dir: [-6, 3]}}), [36.7, {at: [-.36, .13, .33], r: -.95, l: -.45}], ...cut('h1', 'thrust', {l: -.60}),
      wind(45, 'thrust', 'h2', {low: .13, w: .6, dir: [-17, -4], hip: [-62, -3, -5], chest: [-32, -6, -7], at: [-.53, .25, .18]}), [50.6, {at: [-.36, .13, .33], r: -.95, l: -.45}], ...cut('h2', 'thrust', {}, {low: .22, hip: [-28, 16, -1], chest: [-6, 18, -1], w: .32, at: [-.16, -.06, .35], r: -1.24, l: -.80}),
      wind(59, 'thrust', 'h3', {low: .15, w: .65, dir: [-18, -3], hip: [-66, -4, -6], chest: [-34, -8, -8], at: [-.54, .26, .13]}, {loose: {hip: 2.5, w: 2.5, off: 2.5, low: 2, chest: 2, at: 1.5, r: 1.5, l: 1.5, dir: 1.5}}), [64.6, {at: [-.42, .17, .29], r: -.91, l: -.36, chest: [-15, 1, -5]}, {lead: 0}], ...cut('h3', 'thrust', {low: .19, dir: [13, -5], at: [-.25, .05, .35], chest: [-15, 14, -2], hip: [-26, 14, -2], r: -1.05, l: -.69}, {low: .27, hip: [-22, 19, 0], chest: [-6, 21, 0], w: .28, dir: [8, -5], at: [-.19, -.06, .37], r: -1.24, l: -.82}),
      // two steps back, the shaft runs through the front hand until it touches the blade; she stands wound up like a spring beside her own point
      wind(84, 'full', 'h4', {at: [-.52, .34, .20], dir: [-10, 10], low: .16}, {loose: {hip: 4.5, w: 4.5, off: 4.5, low: 3, chest: 3.5, at: 3.8, r: 3.8, l: 3.8, dir: 3.4}}), [92.4, {at: [-.39, .17, .32], r: -.62, l: -.08, chest: [-12, 2, -5]}, {lead: 0}], ...cut('h4', 'full', {dir: [20, -5], at: [-.265, .01, .46], chest: [-13, 12, -1], hip: [-20, 16, -1], r: -1.1, l: -.74, off: [-.01, .01]}, {dir: [17, -6], hip: [-16, 21, 0], chest: [14, 18, -3], low: .24}),
      // so long and flat she stays, sinking on, until the point has stopped shaking
      [100, {dir: [14, -5], hip: [-14, 23, 0], chest: [16, 20, -3], low: .27, w: .28, at: [.05, .02, .32], r: -1.52, l: -1.20}],
      [89, {air: 0}], [91, {air: .08}], [93, {air: 0}],
      [107, {hold_l: 1}], [106, {hip: [-44, 4, -2], chest: [-22, 2, -3], low: .10, w: .55, off: [0, 0], at: [-.40, .18, .36], dir: [-14, 14], r: -.9, l: -.5}, {lead: 0}],
      [111, {hold_l: 0, free_l: [.10, -.10, .46], at: [-.34, .06, .46], dir: [-62, 76], r: -.5}, {lead: 0}], [114, {l: -.8}], [118, {hold_l: 1, r: -.32, dir: [-112, 60]}, {lead: 0}],
    ],
  },
  long_open: {
    from: ['long', 'h4'], far: true, dig: [[0, 38, .45]],
    feet: [['r', 1.5, 8, [-.62, .24, -64], {lift: .20}], ['l', 16, 22, [-.22, .56, -2], {lift: .14}], ['r', 27, 32, [-.60, -.10, -70], {lift: .14}], ['l', 33.5, 39, [-.02, .30, 0], {lift: .20}], ['r', 39.5, 44, 'guard', {lift: .16}], ['l', 43.5, 47.5, 'guard', {lift: .09}]],
    keys: [
      // struck from above: the point goes down, the end of the shaft kicks up out of her rear hand, the blade is in the floor
      [.5, {pin: 1, pin_s: GRIP, pin_at: [-.64, .62, .90], dir: [18, -7]}], [2, {pin_at: [-.76, .90, .72], dir: [21, -22]}], [3, stuck(9)], [4, stuck(11, -5)], [5, stuck(11, 3)], [6, stuck(11, -2)], [7, stuck(10, 1)], [8.5, stuck(6)],
      [.5, {hold_l: 1, hold_r: 1, free_r: [-.20, -.09, .37]}], [1.5, {r: -1.04, l: -.76}], [2.5, {hold_r: 0}],
      // her whole weight still goes forward and runs up on the shaft; the rear foot catches her
      [3.5, {r: -1.2, l: -.5, free_r: [-.48, -.1, .3], low: .28, hip: [-36.5, 23.66, -4], chest: [-13.2, 19.2, 3], w: .3, off: [-.05, -.051], nod: [0, 0, 0]}, {lead: 0}],
      [7, {low: .27, hip: [-33.05, 23.8, -1.94], chest: [-2.4, 22.88, 4], w: .4, off: [-.097, -.013], free_r: [-.62, .06, .2], nod: [0, 14, 0]}, {lead: 0}],
      [11, {hold_r: 1, r: -1.36, l: -.80, low: .24, hip: [-56, 12, 2], chest: [-25, 14, 2], w: .6, off: [.03, -.07], nod: [0, 4, 0], ...stuck()}, {lead: 0}],
      // one pull with the hips: the shaft bends, the blade stays, she is thrown back onto it
      [14, {low: .19, hip: [-50, -9, 0], chest: [-24, -10, 0], w: .95, off: [.0, -.02], r: -1.3, l: -.88, ...stuck(3, 4, .02)}, {lead: 0}], [17, {low: .20, hip: [-57, 9, 2], chest: [-26, 9, 2], w: .62, off: [.07, -.09], ...stuck(-1, -1)}, {lead: 0}],
      [21, {low: .25, hip: [-57, 12, 1], chest: [-25, 12, 3], w: .62, off: [.05, -.07], nod: [0, 8, 0], r: -1.34, l: -.82, ...stuck()}, {lead: 0}],
      // and once more, lower and longer, with everything she has: it gives by a hand's breadth
      [25, {low: .28, hip: [-54, -12, 0], chest: [-26, -12, 0], w: .92, off: [.0, .0], nod: [0, 0, 0], r: -1.34, l: -.84, ...stuck(1, 6, .08)}, {lead: 0}], [29, {low: .22, hip: [-55, 12, 2], chest: [-22, 12, 2], w: .62, off: [-.04, -.05], ...stuck(-1, 1, .08)}, {lead: 0}],
      [33, {low: .24, hip: [-50, 11, 0], chest: [-19, 12, 3], w: .66, off: [-.04, -.02], nod: [0, 6, 0], r: -1.36, l: -.84, ...stuck(0, 1, .08)}, {lead: 0}],
      // out it comes, she tumbles back a step with it; the blade goes on up by its own weight and falls back over the shoulder
      ['back', {low: .10, hip: [-58, -7, -2], chest: [-28, -8, -2], w: .72, off: [0, -.0], nod: [0, 0, 0], r: -1.32, l: -.84, ...stuck(-5, 10, .54)}, {lead: 0}], [37.5, {hold_l: 1, pin: 1}],
      [40, {low: .08, hip: [-54, -9, -3], chest: [-28, -11, -3], w: .6, off: [0, 0], r: -1.06, l: -.66, at: [-.46, .08, .40], dir: [2, 12], pin: 0}, {lead: 0}],
      [42.7, {low: .06, hip: [-50, -5, -2], chest: [-24, -6, -3], w: .5, r: -.92, l: -.56, at: [-.45, .11, .40], dir: [-18, 44]}, {lead: 0}], [43.8, {hold_l: 0, free_l: [.12, -.14, .40]}],
      [45.6, {low: .10, hip: [-40, 1, -1], chest: [-20, 0, -3], w: .5, off: [0, 0], r: -.55, l: -.8, at: [-.36, .06, .45], dir: [-62, 74]}, {lead: 0}], [47, {hold_l: 1, r: -.36, at: [-.17, .04, .40]}],
    ],
  },
});
