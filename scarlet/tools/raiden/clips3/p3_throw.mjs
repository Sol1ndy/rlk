// p3_throw: she throws the great sword like a discus and is where it lands: out of the air with it over her head, and once more, this time low before him with a cut as wide as she can reach. Four parts, for she vanishes three times
export default ({cut, wind, give, add, mul, way}) => {
  // her hand at the end of the handle (slot -.8): `hand` is where it is, the middle of the handle lies .8 further up
  const L0 = {lead: 0}, held = (hand, dir, s = .8) => ({at: add(hand, mul(way(...dir), s)), dir}), FLAT = [.35, -.75, .56];
  // a throw, t = the tick in which the sword leaves her hand, at its fastest: poses around that tick, the hips always a tick ahead of the shoulders. The blade shows him its flat until it goes and rolls level in the swing
  const throws = (t, L) => [...L.map(([d, p]) => [t + d, p, L0]), [t - 2, {edge: [.33, -.73, .60]}], [t - 1, {edge: [.30, -.50, .80]}], [t, {edge: [.81, -.15, .57]}], [t + 1.2, {...held([-.06, 1.46, .72], [34, 5]), edge: [.83, 0, -.56]}, L0],
    [t, {'size.blade': 1}, {stop: true}], [t + .5, {'size.blade': 0}, {stop: true}], [t + .5, {in: []}, {off: 0}]];
  return {p3_throw: {parts: [
    // the left foot goes out into the throw before the arm does
    {feet: [['r', 5, 8.5, [-.36, -.34, -30], {lift: .10}], ['l', 9, 12, [.20, .36, 6], {lift: .10}]],
      keys: [give(4), [8.5, {in: [['r', -.8, undefined, {slide: [4, 8.5]}]]}], [8, {edge: FLAT}], ...throws(13, [
        [-4.4, {...held([-.76, 1.46, -.02], [-124, 13]), hip: [-32, 2, -2], chest: [-26, 0, -5], low: .16, w: .72, off: [0, -.02], l: [.38, -.10, .50]}],
        [-2.5, {...held([-.75, 1.45, -.04], [-128, 12]), hip: [-37, 4, -3], chest: [-29, 2, -7], low: .20, w: .77, l: [.42, -.10, .49]}],
        [-1, {...held([-.87, 1.45, .32], [-88, 9]), hip: [-10, 6, 0], chest: [-23, 5, -4], low: .16, w: .54, l: [.46, .02, .46]}],
        [0, {...held([-.56, 1.43, .61], [-36, 3]), hip: [11, 7, 2], chest: [-10, 7, 1], low: .13, w: .36, l: [.62, -.02, .30]}],
        [1, {hip: [24, 7, 3], chest: [7, 9, 4], low: .14, w: .27, r: [-.20, .02, .58], l: [.68, -.10, .18]}],
        [2, {hip: [31, 7, 3], chest: [18, 11, 6], low: .17, w: .23, r: [.02, -.08, .57], l: [.68, -.18, .13]}]])]},
    // the hand has just caught the sword over her head and gives way to its weight. She sinks and bends back further with her arms beside her head; then she falls, faster and faster, her legs stretch for the water, and her right hand reaches the handle as it comes past. The blade waits out at her right: he looks up at her from the side, and behind her shoulder it would be a stub
    {start: {air: 1.26, at: [-.36, 3.05, .20], dir: [-134, 62], low: .40, hip: [-4, 14, 0], chest: [-6, 14, -1], foot_l: [.18, .22, 6], foot_r: [-.20, -.26, -8], r: [-.42, .22, .40], l: [.44, .18, .40]}, in: [['a1', -.2]], push: .4,
      keys: [
        cut('h2', 'top', {up: 10, drift: .4, fast: 3.7, keep: ['low', 'l', 'r'], wind: {at: [-.61, 2.86, .03], dir: [-106, 33]}, via: {at: [-.36, 3.06, .12], dir: [-138, 83]}, hit: {at: [-.34, 2.18, .06], dir: [-4, -17]}, end: {at: [-.40, 1.72, .34], dir: [-10, -32]}}),
        ...[[22, 1.18], [28, .98], [29, .89], [30, .69], [31, .40], [31.5, .21], [32, 0]].map(([t, air]) => [t, {air}, L0]), ...[[22, .38], [27, .32], [31, .12], [32, .18], [34, .36]].map(([t, low]) => [t, {low}, L0]),
        [22, {hip: [-10, 10, 0], chest: [-12, 8, -2]}, L0], [27, {hip: [-15, -2, 0], chest: [-17, -12, -3]}, L0], [28, {r: [-.40, .52, .06], l: [.42, .52, .06]}, L0],
        [30, {l: [.44, .56, .16]}, L0], [31.5, {in: [['a1', -.2], ['r', .5, undefined, {lead: 4}]]}], [32, {l: [.62, .04, .34]}, L0], [34, {l: [.72, -.18, .02]}, L0]]},
    // the same throw from deep down, the blade just over the water: she comes up with it, and her arm goes on upwards
    {start: {...held([-.74, 1.10, .02], [-124, -7]), edge: FLAT, hip: [-34, 9, -3], chest: [-28, 9, -7], low: .37, w: .74, l: [.26, -.04, .52], foot_l: [.20, .34, 6], foot_r: [-.36, -.36, -30]}, in: [['r', -.8]],
      keys: throws(45, [
        [-2.5, {...held([-.73, 1.07, 0], [-129, -9]), hip: [-39, 9, -4], chest: [-31, 10, -9], low: .40, w: .79, l: [.24, -.06, .54]}],
        [-1, {...held([-.87, 1.16, .32], [-88, -6]), hip: [-15, 8, 0], chest: [-25, 8, -5], low: .30, w: .55, l: [.46, -.04, .46]}],
        [0, {...held([-.57, 1.30, .61], [-36, 3]), hip: [6, 5, 3], chest: [-12, 3, 1], low: .20, w: .35, l: [.60, -.06, .33]}],
        [1, {hip: [22, 2, 4], chest: [5, -2, 6], low: .11, w: .26, r: [-.18, .20, .54], l: [.68, -.14, .19]}],
        [2, {hip: [29, 0, 4], chest: [16, -5, 8], low: .06, w: .22, r: [.06, .30, .48], l: [.67, -.24, .14]}]])},
    // the sword she has caught drags her arm out to her right and down; the longest step of all goes into the blow
    {start: {...wind('side', 'r'), dir: [-84, 30], low: .12, foot_l: [.16, .06, 4], foot_r: [-.36, -.32, -20]}, in: [['r', -.36]], feet: [['l', 53, 60.5, [.22, .48, 4], {lift: .13}], ['l', 68, 74, 'rest'], ['r', 71, 77, 'rest']],
      keys: [
        cut('h4', 'side', {up: 8, s: -.36, wind: {at: [-1.26, 1.54, .08], hip: [-30, 4, -2], chest: [-20, 1, -5], low: .28, w: .76}, via: {at: [-1.40, 1.50, .36], dir: [-50, 5]}, hit: {at: [-.72, 1.36, .30], low: .24, off: [-.03, -.30], l: [.80, -.20, .10]}, end: {hip: [28, 5, 2], chest: [28, 9, 6], low: .27, w: .30, off: [.01, -.22], l: [.34, -.26, .50]}}),
        // she raises it before her, its flat to him, and lays it out to her right, her body with it, her hand sliding to the end of the handle: there a3 has it without reaching past her, and sets it upright
        [66.8, {in: [['r', -.74, undefined, {slide: [67, 72.4]}]]}], [74.6, {in: [['a3', 0, undefined, {lead: 5.5}]]}, {off: .6}], [65, {el_a3: 'auto'}], [66, {el_a3: [.6, -1, -.25]}], [78, {el_a3: [.6, -1, -.25]}], [79, {el_a3: 'auto'}], [72, {edge: [-.88, .47, 0]}], [75.5, {edge: [-.64, -.07, .77]}],
        [70.6, {...held([-.62, 1.36, .66], [58, 40], .55), hip: [13, 4, 1], chest: [9, 6, 3], low: .20, w: .38, off: [0, -.12], l: [.44, -.12, .42]}, L0],
        [73, {...held([-.76, 1.18, .56], [0, 76], .74), hip: [2, 3, 0], chest: [-1, 4, 0], low: .12, w: .45, off: [0, -.04], l: [.54, -.24, .24]}, L0],
        [75.2, {...held([-.88, 1.10, .42], [-74, 64], .75), hip: [-7, 2, -1], chest: [-9, 2, -2], low: .06, w: .5, off: [0, 0]}, L0],
        [77.4, {at: [-1.48, 1.60, .26], dir: [-64, 76], hip: [-4, 1, 0], chest: [-5, 1, 0], low: .01, l: [.48, -.46, .12]}, L0], [79, {r: [-.45, -.44, .14]}, L0]]},
  ]}};
};
