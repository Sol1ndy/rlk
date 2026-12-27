// p3_star: five times she runs through him, from another side and with another hand each time, five bodies that have nothing in common; then she falls out of the sky upon the point of her sword and the star bursts. Six parts, for she vanishes five times
export default ({cut, wind, give, home}) => {
  // a run is one long lunge: she stands ready with her feet far apart, and in the three ticks in which the module carries her past him her body goes over from the back foot to the front one, a little off the water. t = the tick of the blow: poses around it
  const L0 = {lead: 0}, runs = (t, L) => L.map(([d, p]) => [t + d, p, L0]);
  return {p3_star: {parts: [
    // 1, her right hand: at the very end of the handle, so that the level blade waits a whole arm further out; it slides up the handle as she swings. Her left arm points at him and keeps the way free for the handle
    {raw: true, feet: [['r', 1.5, 7, [-.22, -.76, -36], {lift: .10}], ['l', 0, 3.5, [.26, -.12, 6], {lift: .07}]],
      keys: [give(4, 'r', {at: [-.78, 1.34, -.10]}), [6, {at: [-1.02, 1.47, -.42], dir: [-95, 52]}, L0], [7, {at: [-1.27, 1.42, -.52], dir: [-90, 34]}, L0], [9, {in: [['r', -.7, undefined, {slide: [4.5, 9]}]]}], [15, {in: [['r', -.36, undefined, {slide: [12.2, 15]}]]}],
        cut('h1', 'side', {up: 7.5, body: false, s: -.7, wind: {at: [-1.69, 1.22, -.62], dir: [-84, 10]}, via: {at: [-1.37, 1.24, -.21], dir: [-55, 4]}, hit: {at: [-.39, 1.18, -.03], dir: [27, 0]}, end: {at: [.04, 1.08, .86], dir: [78, -3]}}),
        ...runs(16, [
          [-11.5, {hip: [-16, 1, -1], chest: [-12, -1, -2], low: .05, w: .50}], [-8, {hip: [-29, 3, -2], chest: [-20, 1, -4], low: .15, w: .68, l: [.56, -.12, .24]}],
          [-4.5, {hip: [-36, 9, -3], chest: [-22, 5, -5], low: .34, w: .76, l: [.60, -.08, .06]}],
          [-3, {hip: [-32, 13, -3], chest: [-19, 8, -4], low: .33, w: .66, air: 0}],
          [-2, {hip: [-21, 17, -2], chest: [-13, 11, -3], low: .30, w: .44, air: .08, l: [.60, -.09, .06]}],
          [-1, {hip: [-6, 18, 0], chest: [-3, 11, 0], low: .27, w: .28, air: .12}],
          [0, {hip: [11, 16, 2], chest: [11, 10, 3], low: .25, w: .19, air: .10, l: [.61, -.12, .02]}],
          [1, {hip: [25, 14, 4], chest: [23, 9, 5], low: .26, w: .18, air: .08, l: [.62, -.16, -.04]}]])]},
    // 2, a3 with the level blade at the height of her shoulders: she hangs forward under it, both of her own arms stream behind her
    {start: {...wind('side', 'a3'), hip: [34, 8, 3], chest: [22, 3, 5], low: .24, w: .18, off: [0, 0], r: [-.30, -.10, .54], l: [.55, -.20, -.40], foot_r: [-.20, .10, -8], foot_l: [.28, -.56, 34]}, in: [['a3', 0]],
      keys: [cut('h2', 'side', {up: 9, body: false}), ...runs(30, [
        [-4.5, {hip: [40, 14, 5], chest: [26, 9, 6], low: .33, w: .12}],
        [-3, {hip: [37, 18, 4], chest: [24, 12, 5], low: .29, w: .28, air: 0, r: [-.34, -.12, .52], l: [.55, -.18, -.42]}],
        [-2, {hip: [24, 26, 2], chest: [16, 16, 3], low: .22, w: .56, air: .14, r: [-.44, -.16, .40]}],
        [-1, {hip: [6, 29, 0], chest: [2, 18, 0], low: .20, w: .80, air: .20, r: [-.56, -.16, .12], l: [.54, -.10, -.50]}],
        [0, {hip: [-11, 25, -2], chest: [-12, 16, -3], low: .20, w: .92, air: .16, r: [-.60, -.12, -.18], l: [.52, -.06, -.54]}],
        [1, {hip: [-24, 20, -4], chest: [-24, 14, -5], low: .22, w: .95, air: .10, r: [-.54, -.10, -.42]}]])]},
    // 3, a2 with the point at the water: she crouches deep and comes up with the blade, bent back in the end, her left arm thrown up
    {start: {...wind('low', 'a2'), at: [-1.10, 1.14, .62], dir: [-110, -16], hip: [-34, 12, -7], chest: [-18, 10, -9], low: .32, w: .78, off: [0, 0], r: [-.40, -.42, .30], l: [.34, -.36, .42], foot_l: [.24, .10, 10], foot_r: [-.30, -.56, -40]}, in: [['a2', 0]],
      keys: [cut('h3', 'low', {up: 8.5, body: false, wind: {at: [-1.10, 1.14, .62], dir: [-110, -16]}, via: {dir: [-62, -15], at: [-1.58, 1.16, .92]}}), ...runs(43, [
        [-4.5, {hip: [-40, 17, -8], chest: [-20, 15, -10], low: .41, w: .84}],
        [-3, {hip: [-36, 20, -6], chest: [-18, 16, -8], low: .40, w: .72, air: 0, l: [.36, -.40, .38], r: [-.42, -.42, .28]}],
        [-2, {hip: [-23, 20, -3], chest: [-12, 12, -5], low: .34, w: .46, air: .07, l: [.46, -.34, .34]}],
        [-1, {hip: [-6, 14, 0], chest: [0, 4, 0], low: .26, w: .22, air: .14, l: [.58, -.18, .24]}],
        [0, {hip: [11, 7, 2], chest: [12, -5, 4], low: .20, w: .10, air: .16, l: [.64, .02, .06]}],
        [1, {hip: [24, 2, 4], chest: [22, -12, 6], low: .18, w: .06, air: .14, l: [.60, .16, -.14]}]])]},
    // 4, her left hand, slanting down: she leaps with the sword upright beside her and comes down with it
    {start: {...wind('high', 'l'), hip: [28, 6, 3], chest: [22, 0, 6], low: .20, w: .24, off: [0, 0], r: [-.44, -.04, .46], foot_r: [-.22, .10, -8], foot_l: [.28, -.50, 30]}, in: [['l', 0]],
      keys: [cut('h4', 'high', {up: 7.5, body: false, via: {at: [.90, 1.98, .20], dir: [28, 45]}, hit: {at: [.60, 1.62, .50], dir: [-21, -30]}}), ...runs(55, [
        [-4.5, {hip: [32, 13, 4], chest: [25, 6, 7], low: .36, w: .16}],
        [-3, {hip: [29, 10, 3], chest: [23, 0, 6], low: .24, w: .34, air: .04}],
        [-2, {hip: [18, 4, 1], chest: [16, -4, 3], low: .24, w: .58, air: .40}],
        [-1, {hip: [3, 8, 0], chest: [3, 3, 0], low: .28, w: .78, air: .52, r: [-.58, .12, .24]}],
        [0, {hip: [-11, 15, -2], chest: [-10, 12, -4], low: .22, w: .88, air: .30, r: [-.63, .10, .0]}],
        [1, {hip: [-22, 17, -3], chest: [-20, 16, -6], low: .26, w: .92, air: .10, r: [-.60, .0, -.20]}]])]},
    // 5, a1 over the disc: she stands tall and takes aim along her left arm, then dives under the falling blade
    {start: {...wind('top', 'a1'), hip: [-12, 0, 0], chest: [-10, -8, 2], low: .14, w: .74, off: [0, 0], l: [.20, .06, .60], r: [-.56, -.16, -.40], foot_l: [.22, -.03, 6], foot_r: [-.26, -.68, -30]}, in: [['a1', 0]],
      keys: [cut('h5', 'top', {up: 6.5, body: false, hit: {dir: [2, -17], at: [-.06, 2.30, .20]}}), ...runs(66, [
        [-4.5, {hip: [-16, 4, 0], chest: [-12, -6, 2], low: .24, w: .82}],
        [-3, {hip: [-14, 9, 0], chest: [-11, -2, 2], low: .24, w: .68, air: 0, l: [.22, .06, .59], r: [-.56, -.16, -.40]}],
        [-2, {hip: [-8, 16, 0], chest: [-6, 7, 1], low: .22, w: .42, air: .10, l: [.36, .08, .50]}],
        [-1, {hip: [-1, 22, 0], chest: [0, 16, 1], low: .22, w: .20, air: .14, l: [.52, .04, .32]}],
        [0, {hip: [5, 24, 1], chest: [5, 22, 3], low: .24, w: .09, air: .10, l: [.62, -.02, .04], r: [-.56, -.10, -.44]}],
        [1, {hip: [8, 25, 2], chest: [8, 25, 4], low: .30, w: .06, air: .06, l: [.60, -.06, -.20], r: [-.52, -.08, -.50]}]])]},
    // 6: she hangs above the water a moment, both hands on the handle, the point just over the surface; falls faster and faster, drives the blade in to the guard, sinks on it with her whole weight and is thrown up a little by the burst. The disc is sent after her a tick early (`disc_off`): left alone it hangs nearly two blocks over her when she lands, like this it comes down with the burst. Then she levers it out to her right, her hand sliding down to the end of the handle, and a3 takes it from her
    {dig: [[66, 98, 4]], start: {at: [-.06, 2.02, .53], dir: [64, -83], edge: [1, 0, 0], air: 2.12, hip: [-3, 2, 0], chest: [-11, -4, 0], low: .24, w: .5, foot_l: [.28, .09, 14], foot_r: [-.22, -.38, -14]}, in: [['r', .34], ['l', .60]],
      keys: [...[[70, 2.12], [72.5, 2.18], [74, 2.10], [75, 1.89], [76, 1.47], [77, .83], [77.5, .43], [78, 0]].map(([t, air]) => [t, {air}, L0]), [70, {edge: [1, 0, 0]}], [86, {edge: [1, 0, 0]}], ...[[72.5, 0], [74, -.3], [75, -.6], [76, -.95], [77, -1.1], [78, -.6], [79, -.2], [80, 0]].map(([t, y]) => [t, {disc_off: [0, y, 0]}, L0]), 
        [72, {at: [-.06, 2.06, .53], hip: [-4, 0, 0], chest: [-12, -7, 0], low: .20}, L0], [74, {dir: [64, -83]}, L0], [75, {at: [-.10, 2.10, .58], dir: [85, -84.5]}, L0], [77, {at: [-.10, 1.78, .62], dir: [97, -84.5], hip: [-2, 5, 0], chest: [-8, 0, 0], low: .10, nod: [0, 6, 0]}, L0], [78, {at: [-.10, 1.54, .66], dir: [110, -81.5], hip: [0, 9, 0], chest: [0, 6, 0], low: .22}, L0],
        [79.5, {at: [-.10, 1.40, .68], dir: [120, -80], hip: [0, 14, 0], chest: [0, 11, 0], low: .39, nod: [0, 12, 0]}, L0], [81, {at: [-.10, 1.46, .68], hip: [0, 11, 0], chest: [0, 7, 0], low: .33}, L0], [82.5, {nod: [0, -6, 0]}, L0], [86, {at: [-.10, 1.42, .68], dir: [120, -80], hip: [0, 13, 0], chest: [0, 10, 0], low: .37, w: .5, nod: [0, -4, 0]}, L0],
        [87, {in: ['r']}], [91, {in: [['r', -.35, undefined, {slide: [87.5, 91]}]]}], [88.8, {at: [-.46, 1.36, .40], dir: [-122, -46], hip: [-14, 6, -2], chest: [-12, 3, -3], low: .24}, L0], [90.8, {at: [-1.26, 1.46, .16], dir: [-97, 8], hip: [-14, 2, -1], chest: [-12, 0, -2], low: .10, l: [.44, -.42, .24], nod: [0, 0, 0]}, L0], home(89.5, 8.5)],
      feet: [['l', 87, 92, 'rest'], ['r', 91, 96, 'rest']]},
  ]}};
};
