// Gone, and there again beside him with the weapon already up, three times: from the right of his picture (8 · 20 · 23), from the left (28 · 40 · 43), once more from the right (48 · 60), wound up deeper and run out farther.
// She does not stop behind a blow: she is gone in the middle of the sweep, and where she comes back the blade stands on the side it has gone to. What hangs on her still trails to the place she comes from.
export default ({home, KEEP}) => {
  const L0 = {lead: 0}, plus = (v, d) => v.map((x, i) => x + (d?.[i] || 0));
  // the sweeps, a tick at a time: [ticks behind the hit, way of the blade, fist]. The fist goes first, the blade lags, whips round and rises again on the other side.
  // (from her left it is wound up steeply and beside her: a flat shaft would lie over her face)
  const RIGHT = [[-5, [-88, 45], [-3.24, 3.52, .40]], [-4, [-85, 45], [-3.10, 3.36, .66]], [-3, [-72, 40], [-2.76, 3.06, .98]], [-2, [-50, 26], [-2.22, 2.68, 1.24]], [-1, [-23, 8], [-1.55, 2.27, 1.38]], [0, [6, -9], [-.82, 1.95, 1.38]],
    [1, [36, -15], [-.08, 1.80, 1.36]], [2, [62, -12], [.48, 1.80, 1.30]], [3, [83, -4], [.86, 1.90, 1.20]], [4, [99, 5], [1.05, 2.05, 1.08]]];
  const LEFT = [[-5, [94, 51], [1.12, 3.14, 1.34]], [-4, [91, 50], [1.02, 3.04, 1.42]], [-3, [78, 43], [.72, 2.83, 1.52]], [-2, [57, 26], [.22, 2.52, 1.57]], [-1, [32, 7], [-.38, 2.19, 1.54]], [0, [5, -9], [-1.03, 1.93, 1.46]],
    [1, [-25, -13], [-1.70, 1.84, 1.40]], [2, [-53, -8], [-2.26, 1.93, 1.36]], [3, [-76, 4], [-2.64, 2.12, 1.26]], [4, [-93, 15], [-2.85, 2.38, 1.12]]];
  // (the last one runs out low, the fist under her chin: he sees her face over the arm of the giant for as long as she stays there)
  const DEEP = [[-5, [-112, 49], [-3.32, 3.80, .10]], [-4, [-108, 49], [-3.16, 3.58, .46]], [-3, [-93, 43], [-2.78, 3.20, .86]], [-2, [-66, 28], [-2.20, 2.75, 1.20]], [-1, [-33, 9], [-1.52, 2.30, 1.40]], [0, [3, -9], [-.80, 1.95, 1.42]],
    [1, [37, -15], [-.02, 1.78, 1.40]], [2, [66, -11.5], [.58, 1.74, 1.31]], [3, [89, -3], [.95, 1.72, 1.17]], [4, [105, 6], [1.12, 1.70, 1.05]], [5, [114, 13], [1.18, 1.69, .98]], [6, [119, 16], [1.2, 1.70, .94]], [7.5, [120, 16], [1.18, 1.69, .94]], [10, [113, 8], [1.06, 1.66, 1.02]]];
  // the great hands keep the balance: the one on the side of the weapon goes up with it, the other sinks; at the blow the first one falls, the other makes room for what comes over it
  const HAND = {l: {up: {at: [2.50, 1.80, -.40], dir: [58, 16], roll: -9}, down: {at: [2.05, 1.05, -.10], dir: [70, 12], roll: 24}, out: {at: [2.45, 1.14, -.75], dir: [84, 10], roll: 12}},
    r: {up: {at: [-2.95, 1.86, -.70], dir: [-52, 16], roll: -9}, down: {at: [-2.55, 1.08, -.40], dir: [-66, 12], roll: 24}, out: {at: [-3.25, 1.12, -1.10], dir: [-80, 10], roll: 12}}};
  // her own right hand, from the middle between her shoulders: wound up, at the hit, run out
  const HERS = {r: [[-.48, .02, .26], [-.20, -.14, .52], [.08, -.24, .46]], l: [[.16, -.20, .48], [-.18, -.16, .50], [-.42, -.32, .34]]};
  // (wound up on her left the elbow of the giant arm is held high: lower down the forearm lies over her face; for the same reason the fist comes from above there and not from below)
  // one visit: a, H = the ticks at which she is seen and strikes; n = the side of the weapon; way = the table; at = how far from the wound-up pose she still is when she is seen ([way of the blade, fist]); from = where she comes from (her frame); twist = the flat of the blade is turned to him until it falls
  // body: the armour [turn, lean, tilt] and its place when she is seen, wound up, at the hit, run out
  const visit = ({a, H, n, way, at, from, twist, s, end = s + .45, body: [B0, B1, B2, B3]}) => { const [, d0, f0] = way[0], f = n === 'l' ? 'r' : 'l', gh = (x, y) => ({['gh_' + n]: HAND[n][x], ['gh_' + f]: HAND[f][y]}), k = [];
    k.push([a - 1, {g_dir: plus(d0, at[0]), g_at: plus(f0, at[1]), g_s: s, g_go: 0}, L0], [a + 4, {g_dir: plus(d0, at[0].map(x => -x * .04)), g_at: plus(f0, [0, -.06, .06])}, L0]);
    for (const [u, g_dir, g_at] of way) k.push([H + u, {g_dir, g_at}, L0]);
    k.push([H, {g_s: s + .4}], [H + 2.5, {g_s: end}], [a - 1, {g_edge: ['as', H, twist]}], [H - 5, {g_edge: ['as', H, twist]}], [H - 1.5, {g_edge: ['as', H, 0]}], [H, {g_edge: 'cut'}], [H + 1.5, {g_edge: 'cut'}], [H + 4.5, {g_edge: KEEP}]);
    k.push([a - 3, {root: B0[0], off: plus(B0[1], from)}, L0], [a - .5, {root: B0[0], off: B0[1]}, L0], [H - 6.5, {root: B1[0], off: B1[1]}, {...L0, stop: true}], [H - .7, {root: B2[0], off: B2[1]}, L0], [H + 3.5, {root: B3[0], off: B3[1]}, L0]);
    if (n === 'l') k.push([a - 5, {g_el: 'auto'}], [a - 4, {g_el: [-.6, .8, .1]}], [H - 3, {g_el: [-.6, .8, .1]}], [H + 1, {g_el: 'auto'}]);
    k.push([a, {nod: [0, 0, 0]}], [H - 6, {nod: [0, -5, 0]}], [H - .5, {nod: [0, 7, 0]}], [H + 4, {nod: [0, 2, 0]}], [a - 1, gh('down', 'up')], [H - 7, gh('up', 'down')], [H - 3.5, gh('up', 'down')], [H + 3, gh('down', 'out')]);
    HERS[n].forEach((her_r, i) => k.push([H + [-7, .8, 4][i], {her_r}]));
    return k; };
  return {p2_blinks: {keys: [
    [2.7, {root: [-6, -9, -3], off: [-.05, -.19, -.36], g_at: [-3.2, 2.02, .55], g_dir: [50, -13], gh_l: {at: [1.35, .86, .30]}, gh_r: {at: [-2.15, .84, .20]}}, L0], [4, {off: [-.05, -.17, -.42]}, L0],
    ...visit({a: 8, H: 20, n: 'r', way: RIGHT, at: [[16, -10], [-.06, -.50, .36]], from: [-.9, .1, .6], twist: -58, s: 4.2, body: [[[-6, -2, -3], [-.10, .02, .12]], [[-16, -6, -7], [-.09, .11, -.20]], [[7, 8, 3], [.05, -.06, .32]], [[14, 5, 6], [.14, -.09, .24]]]}),
    ...visit({a: 28, H: 40, n: 'l', way: LEFT, at: [[-22, 8], [-.30, .16, .10]], from: [.3, .1, 1.0], twist: 58, s: 4.0, end: 5.0, body: [[[5, -2, 3], [.08, .02, .12]], [[15, -6, 7], [.08, .11, -.20]], [[-7, 8, -3], [-.05, -.06, .32]], [[-14, 5, -6], [-.14, -.09, .24]]]}),
    ...visit({a: 48, H: 60, n: 'r', way: DEEP, at: [[22, -8], [-.02, -.50, .52]], from: [-.3, .1, 1.0], twist: -50, s: 4.2, body: [[[-9, -3, -4], [-.12, .02, .12]], [[-21, -9, -9], [-.12, .13, -.30]], [[9, 11, 4], [.07, -.08, .40]], [[19, 5, 8], [.16, -.12, .22]]]}),
    // (the thin arms are thrown open when she comes from her right and draw in before the blow; the blade passes in front of them)
    [4, {ra3: 'fan'}], [7, {ra1: 'fan', ra2: 'fan', ra3: 'fold'}], [16, {ra1: 'fold', ra2: 'fold'}], [42, {ra1: 'fold', ra2: 'fold'}], [47, {ra1: 'fan', ra2: 'fan'}], [56, {ra1: 'fold', ra2: 'fold'}], [68, {ra1: 'fold', ra2: 'fold', ra3: 'fold'}],
    // (the elbow: held back while the fist flies past her, or it would have to hurry in the blow; then in front of her on the way home, clear of the halo)
    [59.4, {g_el: 'auto'}], [60.8, {g_el: [-.8, -.55, .25]}], [62.5, {g_el: 'auto'}], [66, {g_el: 'auto'}], [69.5, {g_el: [-.3, -.4, .85]}], [73, {g_el: [-.3, -.4, .85]}], [76, {g_el: 'auto'}],
    // (on the way home the armour goes on a little past its rest and comes back with the weapon, not before it)
    ['end+8.5', {root: [-2.4, -2.2, -1.8], off: [-.03, .07, -.05], nod: [0, -2, 0]}], ['end+16', {root: [0, 0, 0], off: [0, 0, 0], nod: [0, 0, 0]}],
    ...home('end', 17, {g_at: [-1.5, 1.98, 1.72], g_dir: [90, -1]}),
  ]}};
};
