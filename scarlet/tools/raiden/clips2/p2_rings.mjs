// She stands the glaive upright before her, the blade up and a little over to her right so that her face stays free, lifts it and strikes the water with the butt end, twice (20 · 34); the lightning runs from there to all sides. The second time she draws it higher and all of her goes down with it.
// Lifted, the shaft leans out to her right, its butt end to her left: so the blade swings upright into the strike and he sees it come. It falls ever faster and stands dead in the water; what goes on is the armour that hangs over it.
// It is no blow at him: she floats upright behind the shaft and looks at him. What tells him the time is the whole armour: it rises with the shaft, the great hands and the thin arms with it, and all of them are thrown apart in the tick of the strike.
export default ({home, add, mul, sub, lerp}) => {
  const L0 = {lead: 0}, unit = v => mul(v, 1 / Math.hypot(...v)), G = (l, r) => ({gh_l: l, gh_r: r}), gh = (at, dir, roll) => G({at, dir, roll}, {at: [-at[0] - .42, at[1], at[2] - .22], dir: [-dir[0], dir[1]], roll});
  // the glaive by the place of its butt end over the water before her (y over it, x to her left) and by how many degrees it leans over to her right; UP: how far it is held above the butt end
  const LEAN = 19.3, UP = 2.6, shaft = (y, x = 0, lean = LEAN) => { const a = lean * Math.PI / 180, d = unit([-Math.sin(a), Math.cos(a), -.03]); return {g_at: add([x, y, 1.2], mul(d, UP)), g_dir: d, g_s: 6.5 - UP, g_go: 0}; };
  const ROOT = [[[.52, 3.38, -.37], 1.54], [[.72, 3.07, -.36], 1.54], [[.68, 2.70, -.345], 1.25]], arm = (i, U, W) => ({['ra' + i]: {at: add(ROOT[i - 1][0], add(mul(unit(U), 1.2), mul(unit(W), ROOT[i - 1][1]))), el: unit(sub(unit(U), unit(W)))}});
  const RAISED = {...arm(1, [.30, .95, .05], [.06, .99, .10]), ...arm(2, [.75, .65, 0], [.42, .90, .10]), ...arm(3, [.93, .35, .10], [.68, .67, .30])}, THROWN = {...arm(1, [.62, .78, .08], [.74, .60, .30]), ...arm(2, [.93, .22, .30], [.93, .02, .36]), ...arm(3, [.88, -.30, .36], [.90, -.22, .38])};
  // one strike: H = its tick, up = when the shaft is at its highest: y over the water, x to her left, leaning by `lean`; deep = how far the butt end goes under, k = how strong
  const strike = (H, up, [y, x, lean], deep, k) => { const w = u => shaft(lerp(y, deep, u), lerp(x, 0, u), lerp(lean, LEAN, u)); return [[up, w(.05), {...L0, stop: true}], [H - 2.4, w(-.03), L0], [H - 1, w(.40), L0], [H, {...w(1), g_edge: 'left'}, {...L0, snap: ['g_at', 'g_dir']}], [H + 1.3, shaft(deep - .04), L0], [H + 2.6, shaft(deep + .02), L0],
    [H - 3, {root: [3, -4.5 * k, 1.5], off: [0, .18 * k, -.10 * k]}, {...L0, stop: true}], [H - .4, {root: [5, 5.5 * k, 2], off: [0, -.21 * k, .11 * k]}, {...L0, snap: true}], [H + 1.4, {root: [5, 4.5 * k, 2], off: [0, -.17 * k, .09 * k]}, L0], [H + 5, {root: [4, -.5, 1.5], off: [0, .03, .01]}, {...L0, soft: 2}], [H + .4, {ring: -5 * k}], [H + 1.8, {ring: 3.4 * k}], [H + 4, {ring: -1.4 * k}], [H + 6, {ring: 0}],
    [H - 3, {...gh([2.55, 1.05 + .50 * k, .05], [54, 15], 4), ...RAISED, nod: [0, -4 * k, 0]}], [H - 3.6, {her_l: [.46, .02, .28]}], [H + .3, {...gh([2.75 + .1 * k, .56, .32], [56, -3], 24), nod: [0, 5 * k, 0]}], [H + .8, {her_l: [.52, -.40, .20]}], [H + 1, THROWN], [H + 4, {...gh([2.66, .78, .28], [54, 2], 20), nod: [0, 0, 0]}]]; };
  return {p2_rings: {dig: [[5, 'end+7', -.5]], keys: [
    [4.4, {g_at: [-2.30, 2.42, 1.42], g_dir: [56, 32], g_s: 4.0, g_go: .5}, L0], [6.2, {g_at: [-1.55, 2.80, 1.40], g_dir: [24, 66], g_s: 3.9}, L0], [8.4, shaft(.22), L0], [8, {g_edge: 'left'}], [44, {g_edge: 'left'}],
    // (heaved up with the whole armour: it dips to the side of the weapon, comes up with it and over to the other side)
    [3.2, {root: [-3.4, 3.2, -4], off: [-.05, -.08, .06]}, L0], [7.4, {root: [5.5, -4.5, 3.5], off: [.05, .11, -.08]}, L0], [12.5, {root: [3, -1.5, 1.2], off: [0, .06, -.02]}, L0], [2.6, {gh_l: [1.70, .62, .46], gh_r: [-2.66, .58, .04]}], [8, {...gh([2.36, .92, .22], [48, 6], 18)}], [7, {ra1: 'fan', ra2: 'fan', ra3: 'fan'}],
    ...strike(20, 14.5, [1.45, .30, 40], -.12, 1), ...strike(34, 29, [1.88, .48, 53], -.26, 1.5),
    // then she leans on it: the shaft springs back a little and sinks over to her right, the armour comes up and lets itself down once more. It is drawn straight up out of the water before it is carried away
    [39, shaft(-.24, 0, 17), L0], [44, shaft(-.24, 0, 23.5)], [47.6, shaft(.34, -.45, 15)], [39.5, {root: [3.5, -2.2, 1.4], off: [0, .09, -.03], ...gh([2.60, .92, .22], [52, 6], 14)}, L0], [44, {root: [2.5, 2.2, .6], off: [0, -.08, .05], ...gh([2.45, .70, .36], [48, 1], 22)}, L0], [43, {ra1: 'fan', ra2: 'fan', ra3: 'fan', her_l: 'auto'}],
    // (on the way home the armour goes on a little past its rest and comes back with the weapon, not before it)
    ['end+9', {root: [-2.2, -2.4, -1.6], off: [-.02, .08, -.05], nod: [0, -2, 0]}], ['end+17', {root: [0, 0, 0], off: [0, 0, 0], nod: [0, 0, 0]}],
    ['end+6', {gh_r: [-2.95, .72, -.12]}],
    ...home('end', 18, {g_at: [-2.05, 2.92, 1.50], g_dir: [57, 50]}),
  ]}};
};
