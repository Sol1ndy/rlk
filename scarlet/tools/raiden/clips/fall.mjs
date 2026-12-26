// The spear by itself: how far it leans from upright (degrees), tick by tick. Until she has it again it falls like a tree: every tick faster than the one before. Then her weight comes on it: it stands still for a moment, and goes down with her.
const TREE = t => 1.6 * Math.cosh((t - 34) / 5.4), HAUL = {54: 33, 55: 37, 56: 39.4, 57: 40, 58: 39.2, 59: 38, 60: 37.2, 61: 37.6, 62: 40.2, 63: 46.4, 64: 56, 65: 69.6, 66: 85, 67: 95};
const lean = [...Array(33).keys()].map(i => i + 35).map(t => [t, {dir: [-4 - 5 * Math.max(0, t - 54) / 12, 90 - (HAUL[t] ?? TREE(t))]}]);
const E1 = [-.62, 0, .78];
// fall_open: the spear torn out of her hands. Its heavy point (s = .2) flies on a parabola from the tick 3 to the tick 26 while it turns over backwards one time and a half; then the blade stands in the floor and the shaft shakes itself still.
const D = Math.PI / 180, [T0, T1, SPOT, ROOT] = [3, 26, 1.2, [.92, 0, -.92]], A = [.12, 1.06, 1.36], TURN = {3: 34, 4: 52, 5: 74, 6: 98}, END = 588;
const lie = (f, h) => [Math.sin(h * D) * Math.cos(f * D), Math.sin(f * D), Math.cos(h * D) * Math.cos(f * D)], stand = (f, h = -16) => ROOT.map((v, i) => +(v - lie(f, h)[i] * (SPOT - .2)).toFixed(4));
const FLY = Array.from({length: T1 - T0}, (_, i) => T0 + i).map(t => { const n = T1 - T0, u = t - T0, k = u / n, G = .042, B = stand(END), f = TURN[t] ?? 98 + (END - 98) * (t - 6) / (T1 - 6);
  return [t, {pin_at: [A[0] + (B[0] - A[0]) * k, A[1] + ((B[1] - A[1]) / n + G * n / 2) * u - G * u * u / 2, A[2] + (B[2] - A[2]) * k], dir: lie(f, -6 - 10 * k)}]; });
const PULL = a => stand(END).map((v, i) => +(v - lie(END, -16)[i] * a).toFixed(4));
const SHAKE = [0, 6, -4.5, 3.2, -2.2, 1.4, -.8, .4, 0].map((a, i) => [T1 + i, {pin_at: stand(END + a), dir: lie(END + a, -16)}]);
export default ({}) => ({
  fall: {long: true, dig: [[66, 84, .10]],
    feet: [['l', 0, 7, [.34, .34, 10], {lift: .26}], ['r', 11, 20, [-.26, -.32, -42], {lift: .36}], ['l', 58, 64, [.66, .52, 12], {lift: .20}], ['r', 58, 64, [.02, -.42, -32], {lift: .24, late: .9}], ['r', 79, 86, 'guard', {lift: .10}], ['l', 84, 92, 'guard', {lift: .12, via: [.14, 0]}]],
    keys: [
      [.5, {pin_at: [.27, .12, .50]}], [1.5, {pin: 1}], [2.5, {pin_at: [.21, .16, .553]}],
      [3, {r: -.432, l: -.72, chest: [10.64, -.72, -2], hip: [-18, 3, 0]}, {lead: 0}], [4, {r: -.485, l: -.794}],
      [5, {low: .0, hip: [-8, 4, 0], chest: [30.4, -.6, -2], w: .52, off: [-.1, .13], dir: [-90, 86], pin_at: [.19, .28, .52], r: -.46, l: -.76, edge: E1}, {lead: 0}],
      [6, {pin_at: [.17, .25, .54]}], [7, {pin_at: [.16, .15, .55]}],
      [8, {low: .14, hip: [4, 13, -2], chest: [22, 4, -4], w: .55, off: [-.09, .045], dir: [-4, 89], pin_at: [.16, .02, .55], r: -.395, l: -.68, nod: [0, 4, 0]}, {lead: 0, over: [.12, 3]}],
      [17, {low: -.01, hip: [-10, 2, 0], chest: [28, -4, -2], w: .35, off: [-.10, .03], dir: [-70, 88], pin_at: [.17, .32, .53], r: -.38, l: -.68, nod: [0, 0, 0]}, {lead: 0}],
      [18, {pin_at: [.17, .41, .51], r: -.44, l: -.74}], [19, {pin_at: [.17, .41, .51]}], [20, {pin_at: [.17, .33, .53], r: -.655, l: -.94}], [21, {pin_at: [.16, .18, .54]}],
      [22, {low: .24, hip: [8, 13.48, -3], chest: [22.3, 7.8, -1.8], w: .55, dir: [-4, 89.5], off: [-.077, .062], pin_at: [.16, .02, .55], r: -.555, l: -.84, nod: [0, 6, 0]}, {lead: 0, over: [.12, 3]}],
      [31, {low: .09, hip: [-2, 9, 0], chest: [10, 7.8, 0], w: .45, off: [-.09, .041], nod: [0, 0, 0], r: -.38, l: -.7}, {lead: 0}], [33, {dir: [-4, 88.5]}],
      [33.5, {hold_r: 1, hold_l: 1, free_r: [.05, 0, .4], free_l: [.12, -.2, .4]}], [34, {low: .08, hip: [-3, 7, 0], chest: [9, 6.36, 0], w: .48, off: [-.09, .045], r: -.38, l: -.7}, {lead: 0}],
      ['let', {hold_r: 0, hold_l: 0, free_r: [-.2, .02, .48], free_l: [.36, -.12, .46]}],
      // she stands up to her full height and lets her arms sink, her weight on the rear leg, her eyes on him: the spear is none of her business
      [41, {low: .05, hip: [-16, -4, 0], chest: [-6, -7, 0], w: .62, off: [-.06, -.06], free_r: [-.66, -.34, .18], free_l: [.66, -.36, .18]}, {lead: 0}],
      [46, {low: .055, hip: [-20, -2, 0], chest: [-6, -3, -2], w: .69, off: [-.03, -.03], free_r: [-.51, -.46, .10], free_l: [.51, -.47, .10]}, {lead: 0}],
      ...lean,
      [49, {low: .15, hip: [-20, 7, 0], chest: [-12, 8, 0], w: .64, off: [-.03, .0], free_r: [-.54, -.42, .02], free_l: [.54, -.44, .02], hold_r: 0, hold_l: 0}, {lead: 0}],
      [50.5, {free_r: [-.62, -.44, .4], free_l: [.48, -.40, .24]}], [52, {free_r: [-.53, -.04, .41]}],
      [54, {low: .06, hip: [8, 20, 0], chest: [24, 14, 0], w: .28, off: [.02, .142], hold_r: 1, hold_l: 0, free_l: [.18, .02, .44], r: -.36, l: -.74, pin_at: [.17, .02, .54]}, {lead: 0}], [55.5, {pin_at: [.17, .03, .36]}], [57, {hold_l: 1, air: 0, low: .06, hip: [2, 21.82, 0], chest: [14, 19.8, 0], pin_at: [.18, .035, .13], r: -.439, l: -.736}],
      ['s1', {low: .2, hip: [-4, 6, 0], chest: [-1.5, 6, 0], w: .25, off: [.004, .059], air: .11, r: -.16, l: -.45, pin_at: [.20, .035, -.01]}, {lead: 0}], [61, {air: .15, low: .10, hip: [0, 7, 0], chest: [-.1, 1, 0], off: [0, .031], pin_at: [.34, .035, -.2], r: .048, l: -.283}, {lead: 0}], [62.5, {r: .133, l: -.175}],
      [64, {low: .24, hip: [0, 23.5, 0], chest: [0, 23.6, 2], w: .55, off: [-.04, .058], air: 0, r: -.12, l: -.52, pin_at: [.355, .08, -.29], edge: [-.5, 0, .8]}, {lead: 0}],
      // her whole weight goes down with it: the knee and the blade strike the floor together, the shaft springs under her hands, she goes on sinking, her head last
      ['h1', {low: .32, hip: [-3, 27, 0], chest: [0, 31, 0], w: .55, off: [-.03, .06], r: -.403, l: -.78, el_r: [-.6, .8, .2], el_l: [.6, .8, .2], pin_at: [.345, .298, -.3], edge: [-.4, -.8, 0]}, {lead: 0}],
      [67, {r: -.46, l: -.83, pin_at: [.360, .355, -.31]}],
      [68, {low: .329, hip: [2, 29, 0], chest: [-3, 34, 3], w: .55, off: [-.017, .07], r: -.47, l: -.84, el_r: [-.6, .8, .2], el_l: [.6, .8, .2], dir: [-9, -6.2], pin_at: [.360, .365, -.31]}, {lead: 0}], [70, {low: .32, hip: [2, 28, 0], chest: [-3, 32, 4], dir: [-9, -4.2], pin_at: [.360, .37, -.31], nod: [0, 4, 0]}, {lead: 0}],
      [73, {low: .335, hip: [3, 30, 0], chest: [-3, 35, 4], dir: [-9, -6.2], pin_at: [.360, .365, -.31], nod: [0, 0, 0]}, {lead: 0}],
      // she heaves herself up along the shaft, the point still in the floor; then the legs lift it with hanging arms, and it goes round over the right shoulder
      [76, {low: .31, hip: [2, 29, 0], chest: [0, 32, 3], w: .56, off: [-.004, .05], dir: [-9, -6.2], pin_at: [.360, .37, -.3], r: -.5, l: -.88, nod: [0, -7, 0]}, {lead: 0}],
      [79, {low: .30, hip: [-1, 27, 0], chest: [4, 31, 2], w: .56, off: [-.012, .07], dir: [-9, -6.2], pin_at: [.33, .38, -.25], r: -.56, l: -.92, nod: [0, -9, 0]}, {lead: 0}],
      [82, {low: .25, hip: [-12, 28, 0], chest: [10, 32, 0], w: .55, off: [-.027, 0], dir: [-9, 5], pin_at: [.367, .358, -.1], r: -.6, l: -.904, edge: [-.4, -.7, .3], el_r: [0, 0, 0], el_l: [0, 0, 0]}, {lead: 0}],
      [85, {low: .16, hip: [-20, 18, 0], chest: [16.8, 31.5, 0], w: .5, off: [-.082, .013], dir: [-19, 21], pin_at: [.20, .34, .16], r: -.8, l: -1.1, nod: [0, 0, 0]}, {lead: 0}],
      [88, {low: .09, hip: [-18, 16, 0], chest: [12.3, 32.9, 0], w: .56, off: [-.04, .038], dir: [-46, 44], pin_at: [.171, .381, .45], r: -.758, l: -1.118}, {lead: 0}],
      [91, {low: .075, hip: [-24, 7, 0], chest: [-7, 9, -1], off: [0, .01], dir: [-90, 60], pin_at: [.27, .22, .48], r: -.44, l: -.88}, {lead: 0}], [93.4, {pin_at: [.27, .12, .50], pin: 1}],
    ],
  },
  fall_open: {
    from: ['fall', 'h1'], dig: [[24, 46, .55], [0, 3, .1]],
    feet: [['l', 2.5, 10, [.12, -.46, 4], {lift: .24}], ['r', 11, 17.5, [-.62, -.46, -46], {lift: .20}], ['l', 18, 23, [-.10, -.10, 14], {lift: .12}], ['l', 28, 34, [.30, .10, 40], {lift: .16}], ['r', 34, 39, [-.06, -.40, 4], {lift: .14}], ['r', 46, 51, 'guard', {lift: .10}], ['l', 49, 53.5, 'guard', {lift: .10}]],
    keys: [
      // the blade is thrown up, the shaft strikes her under the chest and tears itself out of her hands
      [.5, {pin: 1, pin_s: .2, pin_at: [.075, .475, 1.46], dir: [-9, 8]}], [1, {pin_at: [.08, .53, 1.455], dir: [-8.6, 13], nod: [0, 10, 0]}], [2, {pin_at: [.10, .75, 1.42], dir: [-7.6, 22]}],
      ...FLY, ...SHAKE,
      [1.5, {low: .275, hip: [-3, 23, 0], chest: [0, 30, 0], w: .55, off: [-.03, .07]}, {lead: 0}], [1.6, {hold_r: 1, hold_l: 1, r: -.40, l: -.78, free_r: [-.15, .06, .44], free_l: [.10, -.12, .46]}],
      [3, {low: .19, hip: [-2, 13, -2], chest: [-2, 21, -3], w: .56, off: [-.04, .02], hold_r: 0, hold_l: 0, nod: [0, 14, 0]}, {lead: 0}],
      // upright, both arms torn up, her hips still before her heels: the front foot is off the floor and comes back to catch her
      [6.4, {low: .06, hip: [-8, -8, -4], chest: [-8, -14, -4], w: .8, off: [-.06, -.02], free_r: [-.48, .35, .32], free_l: [.3, .2, .4], nod: [0, -14, 0]}, {lead: 0}],
      [11, {low: .10, hip: [-16, -8, -6], chest: [-14, -12, -6], w: .45, off: [-.10, .02], free_r: [-.76, .13, .14], free_l: [.72, .37, .13]}, {lead: 0}],
      [17, {low: .22, hip: [-6, 10, 2], chest: [-2, 10, 6], w: .6, off: [-.02, .02], free_r: [-.72, .02, .16], free_l: [.72, .0, .02], nod: [0, 0, 0]}, {lead: 0}],
      [23, {low: .27, hip: [-20, 14, -4], chest: [-12, 20, -8], w: .62, off: [-.02, .04], free_r: [-.54, -.32, .24], free_l: [.62, -.30, .16], nod: [0, 8, 0]}, {lead: 0}],
      // her eyes go up after it and come back to him; it drives into the floor behind her, she sinks once more and looks round for it, steps over and takes hold
      [4, {eyes: [0, 1.6, 2.3]}], [9, {eyes: [.4, 3.4, 1.5]}], [14, {eyes: [.5, 3.6, 1.2]}], [20, {eyes: [0, 1.6, 2.3]}], [26, {eyes: [0, 1.6, 2.3]}], [30, {eyes: [1.3, 1.2, .3]}], [35, {eyes: [1.3, 1.2, .3]}], [41, {eyes: [0, 1.6, 2.3]}],
      [27, {low: .32, hip: [-16, 18, -2], chest: [-10, 27, -7], w: .55, off: [0, .02], free_r: [-.46, -.48, .24], free_l: [.54, -.44, .14], nod: [0, 12, 0]}, {lead: 0}],
      [31, {low: .20, hip: [-4, 8, 0], chest: [6, 12, 0], w: .62, off: [0, .02], free_r: [-.48, -.42, .20], free_l: [.56, -.34, .20], nod: [0, 0, 0]}, {lead: 0}],
      [36, {low: .16, hip: [20, 8, 2], chest: [18, 6, 4], w: .4, off: [0, 0], hold_l: 0, free_l: [.34, .08, .42], free_r: [-.40, -.30, .30], nod: [0, 0, 0]}, {lead: 0}],
      [40, {hold_l: 1, hold_r: 0, r: -.15, l: -.5, low: .14, hip: [44, 8, 2], chest: [20, 8, 1.14], w: .4, off: [.04, 0], free_r: [.05, 0, .45]}, {lead: 0}],
      ['back', {hold_r: 1, r: -.228, l: -.538, low: .211, hip: [56.95, 12, 2], chest: [25.8, 9, 2.32], w: .4, off: [.035, -.043]}, {lead: 0}],
      [43, {low: .25, hip: [71.85, 14, 2], off: [.035, -.096], chest: [25.15, 16, 4.72], r: -.192, l: -.5, pin_at: PULL(.0), dir: lie(END, -16)}, {lead: 0}], [45, {low: .06, hip: [24.3, 0, 1.68], chest: [23.5, 6.22, -3.12], w: .5, off: [.135, .25], r: .022, l: -.289, pin_at: PULL(.52), dir: [.20, -.70, -.66]}, {lead: 0}], [46, {hold_l: 1, free_l: [.1, .05, .45]}],
      [46.8, {low: .08, off: [0, 0], hip: [5.6, 2, 0], chest: [12.8, 2, 0], pin_at: [.482, 1.327, .011], dir: [.384, -.068, -.8], r: -.004, l: -.35, hold_l: 0}, {lead: 0}], [49, {low: .08, off: [.014, -.025], hip: [12.5, 2, 0], chest: [0, 2, -4.8], pin_at: [.42, 1.527, .19], dir: [.477, .879, -.6], r: -.172, l: -.7}, {lead: 0}], [50.4, {free_l: [0, -.1, .45]}], [51.3, {hip: [-24, 2, 0], chest: [-8, -.2, 0], pin_at: [-.292, 1.97, .275], dir: [.02, .95, -.043]}, {lead: 0}],
      [50.8, {hold_l: 0}], [52.4, {hold_l: 1}], [53.5, {pin: 1, pin_at: [-.552, 1.679, .134], dir: [-.457, .866, -.203], r: -.30, l: -.80}],
    ],
  },
});
