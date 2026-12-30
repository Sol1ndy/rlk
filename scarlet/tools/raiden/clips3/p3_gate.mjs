// p3_gate: she throws the great sword into the vortex before her and makes it come out round him three times. A black hand has it each time: it opens and points at him, turns over and closes, and the blade goes past him. After the third she is gone, and stands before him with the sword caught again
export default ({cut, wind, give, add, mul, way}) => {
  const L0 = {lead: 0}, held = (hand, dir, s = .8) => ({at: add(hand, mul(way(...dir), s)), dir}), FLAT = [.35, -.75, .56], P = (at, look, fingers, fist, el) => ['palm', {at, look, fingers, fist, el}];
  // a hand directs the flight that goes past him at h: out beside the disc (s: to which side) or above it, open and high; it waits there; then it swings down before her (the one above across the disc, the way the third flight takes) and closes on the blade that is not there
  const S_ = (s, [x, y, z]) => [x * s, y, z], leads = (k, h, s) => { const top = k === 'a1', el = top ? [.7, .1, -.4] : [.5 * s, .2, -.9], p = (at, look, fingers, fist) => ({[k]: P(S_(s, at), S_(s, look), S_(s, fingers), fist, el)});
    return (top ? [[h - 14, {[k]: 'keep'}], [h - 10.5, p([1.35, 4.35, .10], [.10, .10, .98], [.95, .20, 0], .6)], [h - 6.5, p([.72, 5.02, .05], [-.25, .20, .95], [.30, .93, -.20], 0)], [h - 4, p([.80, 5.06, -.03], [-.25, .25, .93], [.34, .91, -.25], 0)], [h - 2, p([.50, 4.98, .70], [-.55, -.25, .80], [.10, .90, .40], 0)], [h, p([-.80, 4.10, 1.25], [-.70, -.65, .25], [-.25, .10, .95], 1), L0], [h + 2.5, p([-1.05, 3.92, 1.16], [-.75, -.60, .20], [-.30, .05, .95], 1)]]
      : [[h - 14, {[k]: 'keep'}], [h - 6.5, p([2.20, 3.12, .42], [-.05, .20, .97], [.55, .82, .05], 0)], [h - 4, p([2.26, 3.22, .34], [-.05, .25, .97], [.55, .82, -.05], 0)], [h - 2, p([2.22, 2.86, .85], [-.25, -.30, .92], [.70, .55, .40], 0)], [h, p([1.72, 1.98, 1.22], [-.55, -.75, .30], [.10, .20, .95], 1), L0], [h + 2.5, p([1.62, 1.90, 1.16], [-.55, -.75, .25], [.05, .15, .95], 1)]]).concat([[h + 11, {[k]: 'lie'}]]); };
  return {p3_gate: {parts: [
    {feet: [['r', 5, 8.5, [-.34, -.28, -26], {lift: .10}], ['l', 9, 12, [.20, .32, 6], {lift: .10}]],
      keys: [give(4), [8.5, {in: [['r', -.8, undefined, {slide: [4, 8.5]}]]}], [8, {edge: FLAT}], [11, {edge: [.33, -.73, .60]}], [12, {edge: [.30, -.50, .80]}], [13, {edge: [.81, -.15, .57]}], [14.2, {...held([-.06, 1.46, .72], [34, 5]), edge: [.83, 0, -.56]}, L0],
        [13, {'size.blade': 1}, {stop: true}], [13.5, {'size.blade': 0}, {stop: true}], [13.5, {in: []}, {off: 0}],
        ...[[8.6, {...held([-.76, 1.46, -.02], [-124, 13]), hip: [-28, 2, -2], chest: [-22, 0, -5], low: .14, w: .70, off: [0, -.02], l: [.38, -.10, .50]}],
          [10.5, {...held([-.75, 1.45, -.04], [-128, 12]), hip: [-32, 4, -3], chest: [-26, 2, -6], low: .17, w: .74, l: [.42, -.10, .49]}],
          [12, {...held([-.87, 1.45, .32], [-88, 9]), hip: [-9, 5, 0], chest: [-20, 4, -4], low: .14, w: .54, l: [.46, .02, .46]}],
          [13, {...held([-.56, 1.43, .61], [-36, 3]), hip: [10, 6, 2], chest: [-9, 6, 1], low: .12, w: .38, l: [.62, -.02, .30]}],
          [14, {hip: [20, 6, 3], chest: [6, 8, 4], low: .12, w: .30, r: [-.20, .02, .58], l: [.68, -.10, .18]}], [15, {hip: [25, 6, 3], chest: [14, 9, 5], low: .14, w: .27, r: [.02, -.08, .57], l: [.68, -.18, .13]}]].map(([t, c]) => [t, c, L0]),
        // she stands behind the hand that works: her weight goes to its side while it waits, and back through the middle with the swing
        [18.5, {hip: [10, 0, 3], chest: [13, -4, 4], low: .05, w: .36, r: [-.36, -.34, .26], l: [.52, -.34, .16]}, L0], [21, {hip: [2, 2, 0], chest: [-2, 3, -2], low: .09, w: .48}, L0], [23, {hip: [0, 2, -1], chest: [-6, 4, -3], low: .09, w: .52}, L0],
        [30, {hip: [-10, 0, -3], chest: [-13, -4, -4], low: .05, w: .66, r: [-.46, -.36, .18], l: [.44, -.36, .24]}, L0], [33, {hip: [-2, 2, 0], chest: [2, 3, 2], low: .09, w: .54}, L0], [35, {hip: [0, 2, 1], chest: [5, 4, 3], low: .09, w: .5}, L0],
        [41, {hip: [0, -3, 0], chest: [0, -10, 0], low: .02, w: .5, nod: [0, -3, 0]}, L0], [44, {hip: [0, 3, 0], chest: [0, 6, 0], low: .10}, L0], [48, {hip: [0, 7, 0], chest: [0, 11, 0], low: .20, nod: [0, 3, 0]}, L0],
        ...leads('a3', 22, 1).slice(1), ...leads('a2', 34, -1), ...leads('a1', 45, 1).slice(0, -1)]},
    {start: {...wind('side', 'r'), dir: [-84, 30], low: .12, foot_l: [.16, .06, 4], foot_r: [-.36, -.32, -20]}, in: [['r', -.36]], feet: [['l', 54, 61, [.22, .48, 4], {lift: .13}], ['l', 68.5, 74.5, 'rest'], ['r', 71.5, 77.5, 'rest']],
      keys: [
        cut('h4', 'side', {up: 8, s: -.36, wind: {at: [-1.26, 1.54, .08], hip: [-30, 4, -2], chest: [-20, 1, -5], low: .28, w: .76}, via: {at: [-1.40, 1.50, .36], dir: [-50, 5]}, hit: {at: [-.72, 1.36, .30], low: .24, off: [-.03, -.30], l: [.80, -.20, .10]}, end: {hip: [28, 5, 2], chest: [28, 9, 6], low: .27, w: .30, off: [.01, -.22], l: [.34, -.26, .50]}}),
        ...[[66.8, {in: [['r', -.74, undefined, {slide: [67, 72.4]}]]}], [74.6, {in: [['a3', 0, undefined, {lead: 5.5}]]}, {off: .6}], [65, {el_a3: 'auto'}], [66, {el_a3: [.6, -1, -.25]}], [78, {el_a3: [.6, -1, -.25]}], [79, {el_a3: 'auto'}], [72, {edge: [-.88, .47, 0]}], [75.5, {edge: [-.64, -.07, .77]}],
        [70.6, {...held([-.62, 1.36, .66], [58, 40], .55), hip: [13, 4, 1], chest: [9, 6, 3], low: .20, w: .38, off: [0, -.12], l: [.44, -.12, .42]}, L0],
        [73, {...held([-.76, 1.18, .56], [0, 76], .74), hip: [2, 3, 0], chest: [-1, 4, 0], low: .12, w: .45, off: [0, -.04], l: [.54, -.24, .24]}, L0],
        [75.2, {...held([-.88, 1.10, .42], [-74, 64], .75), hip: [-7, 2, -1], chest: [-9, 2, -2], low: .06, w: .5, off: [0, 0]}, L0],
        [77.4, {at: [-1.48, 1.60, .26], dir: [-64, 76], hip: [-4, 1, 0], chest: [-5, 1, 0], low: .01, l: [.48, -.46, .12]}, L0], [79, {r: [-.45, -.44, .14]}, L0]].map(([t, ...x]) => [t + 1, ...x])]},
  ]}};
};
