// p3_rift: she stands far off and hardly moves; her black arms go one after the other into the small vortices beside her and over her head. a3 drives the sword into the first one, point first, and the arm goes after it;
// a1 draws it out of the last one, and a3 brings it down to her side. What is inside has no size: the blade ends where the vortex stands, and so does the arm
export default ({VORTEX, UNDER, tickOf, add, sub, mul, unit, clamp}) => {
  const ROOT = {a1: [-.12, 3.15, -.6], a2: [-.44, 2.17, -.6], a3: [.56, 2.38, -.6]}, by = {lead: 0}, st = {stop: true}, T = e => tickOf('p3_rift', e), IN = 1.6;
  // a black arm, its closed hand d blocks behind the middle of its vortex (- = before it; IN = as far as it reaches), one tick after the other
  const arm = (k, d) => { const u = unit(sub(VORTEX[k], ROOT[k])); return {[k]: ['palm', {at: add(VORTEX[k], mul(u, d)), look: unit(sub([0, 0, 1], mul(u, u[2]))), fingers: u, fist: 1}]}; }, row = (k, e, ...L) => L.map((d, i) => [T(e) + i, arm(k, d)]);
  // how much of it is still outside, tick by tick: 2 = all, 1 = all but the hand, 0 = the upper arm, below that a part of the upper arm. Measured on the models: it ends in the plane of its vortex, which lies across the line from the root of the arm to its middle
  const out = (k, e, ...L) => L.map((v, i) => [T(e) + i, Object.fromEntries(['up', 'fo', 'ha'].map((p, j) => { const s = clamp(v + 1 - j, 0, 1); return [`size.p${k}_${p}`, s && [1, s, 1]]; }))]);
  // the sword is drawn into a vortex or out of it: the hand here, the blade towards the middle of the vortex and as long as its plane lets it be (it goes through aslant)
  const blade = (k, e, ...L) => L.flatMap((at, i) => { const v = sub(VORTEX[k], at), s = clamp(.3 * Math.hypot(...v) - .14, 0, 1); return [[T(e) + i, {at, dir: unit(v)}, by], [T(e) + i, {'size.blade': s && [1, s, 1]}]]; }), LINE = unit([.78, -.42, -.46]);
  // the arm on the other side strikes: hers jerks further in, and her shoulder is drawn after it (s: 1 = to her left)
  const pull = (k, e, s, o) => [[T(e) - 1.5, arm(k, 1)], [e, {...arm(k, IN), chest: [-8 * s, 3, 9 * s], hip: [-4 * s, 2, 4 * s], ...o}, {snap: true, lead: 0}], [T(e) + 4, {...arm(k, IN), chest: [0, 2, 0], hip: [0, 1, 0]}, by]];
  return {p3_rift: {keys: [
    // the sword rises from her side, tips over her head to her left and goes into the vortex, and a3 after it. Her hips and shoulders carry it over. (The turn of the fist is that of rest: written only because the hand has to let go within a tick.)
    [3, {hip: [-8, 1, -2], chest: [-10, 0, -3], w: .62, low: .02}], [8, {hip: [8, 2, 2], chest: [12, 3, 4], w: .42, low: .03}], [12, {hip: [6, 2, 4], chest: [10, 4, 7], w: .34, low: .05}], [15.5, {hip: [1, 1, 1], chest: [2, 2, 2], w: .46, low: 0}],
    [0, {in: [['a3', 0, -26.867, {out: 1}]]}], [3.5, {at: [-1.46, 2.60, .62], dir: [40, 78]}, by], [6, {at: [-1.02, 3.22, 1.15], dir: [86, 34]}, by], [8, {'size.blade': [1, 1, 1]}, st],
    ...blade('a3', 'o1+1', ...[2.7, 1.95, 1.2, .5].map(d => sub(VORTEX.a3, mul(LINE, d)))), ['o1+5', {'size.blade': [0, 0, 0]}], ['o1+4.6', {in: []}, {off: 0}], ['o1+5', {at: VORTEX.a3, dir: LINE}, by],
    // (nobody sees it now: it waits far from her, so that no arm goes out of its way)
    ['o1+7', {at: [4, 4, 0]}, by], ['h3+3', {at: [0, 7, 0], dir: [0, 90]}, by],
    ...row('a3', 'o1+5', .5, IN, IN), ...out('a3', 'o1+4', 2, 1.32, .24, -.04, -.03, -.02, -.02, -.09, -.17, -.2, -.21, -.19, -.12, .22, .7, 1.47, 1.92, 2), ...pull('a3', 'h1', 1), ...row('a3', 'h1+4', IN, .8, .3, -.2, -.45), [32, {a3: UNDER}], [37, {a3: 'lie'}],
    // a2 on her right: first the hand with the lightning, then the vortex, then it is gone
    [10, {a2: 'keep'}], [15.5, arm('a2', -.35)], ...row('a2', 'o2', -.45, -.35, .3, IN, IN), ...out('a2', 'o2', 2, 1.72, .75, .35, .35, .33, .29, .23, .17, .18, .15, -.07, -.14, -.16, -.16, -.13, -.08, .28, .69, 1.45, 1.86, 1.72, 1.89, 2), ...pull('a2', 'h2', -1), ...row('a2', 'h2+4', IN, .8, .3, -.2, -.45), ['h3', {a2: ['palm', {at: [-1.30, 2.75, .15], look: [.9, 0, .4], fingers: [-.2, .5, .8], el: [-.6, -.8, .1], fist: 1}]}], [45, {a2: 'lie'}],
    // a1 over her head: it comes back with the sword
    [17, {a1: 'keep'}], [20.5, {a1: ['road', {at: [1, 2.5, .3], el: [.6, .7, .1]}]}], [25, arm('a1', -.3)], ...row('a1', 'o3', -.4, -.3, .3, IN, IN), ...out('a1', 'o3', 2, 1.51, .62, .23, -.04, -.06, -.07, -.08, -.07, -.04, -.02, -.02, -.02, 0, 0, -.01, -.01, .32, .63, 1, 2), ...pull('a1', 'h3', 0, {chest: [0, -4, 0], hip: [0, -1, 0], low: -.03}), ...row('a1', 'h3+4', IN, .8, .3, 0),
    ['h3+6.5', {'size.blade': [0, 0, 0]}], ['h3+6.5', {in: [['a1', 0, undefined, {lead: 1, out: 3}]]}, {off: 0}], ...blade('a1', 'h3+7', [-.12, 4.27, .08], [-.50, 3.88, .24], [-1.04, 3.22, .32], [-1.46, 2.52, .30], [-1.67, 2.03, .23]), ['h3+12', {'size.blade': [1, 1, 1]}, st],
    ['h3+9.3', {in: [['a3', 0]]}, {off: .7}], ['h3+12', {a1: ['road', {at: [-.70, 3.60, .30], el: [.4, .9, 0]}]}], ['h3+17', {a1: ['road', {at: [.85, 3.80, -.05], el: [0, 1, .4]}]}], [63.5, {a1: 'lie'}],
    ['h4+.5', {at: [-1.72, 1.74, .20], dir: [-20, 86]}, by],
    // her own hands show what the two palms do beside him
    ['v4-1', {l: 'keep', r: 'keep'}], ['h4-6.5', {l: [.76, .04, .34], r: [-.76, .04, .34], chest: [0, -6, 0], hip: [0, -1, 0], low: .02}], ['h4-3.5', {l: [.80, .07, .28], r: [-.80, .07, .28], chest: [0, -8, 0], hip: [0, -2, 0], low: 0, stiff: 1}],
    ['h4', {l: [.10, -.02, .58], r: [-.10, -.02, .58], chest: [0, 9, 0], hip: [0, 4, 0], low: .10}, {snap: true, lead: {hip: 1, low: 0, chest: .5}}], ['h4+4', {l: [.10, -.08, .57], r: [-.10, -.08, .57], chest: [0, 11, 0], hip: [0, 5, 0], low: .13, stiff: 1}],
    [70, {l: 'down', r: 'down', chest: [0, 1.5, 0], hip: [0, 1, 0], low: -.027, stiff: 0}, by],
  ]}};
};
