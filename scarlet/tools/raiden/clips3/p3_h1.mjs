// p3_h1: the last fight (tools/story/scene_h1.py, 0 .. 250), the clip in the scene's ticks. There is one great sword: she thrusts it into the vortex before her, and one tick later it is out of another one beside him (STABS; two of her
// black arms are in vortices of their own and hold the others open). Then the two are there: 118 both their swords on hers, 134 a wide cut to her right, 142 back to her left, where they hold it together. She goes backwards into a vortex (146), falls out of the air
// (153) with a cut from the top (157). 166 far off again: all five hands drive the sword into the vortex before her (180), and along it he comes out of it (208). 219 is his cut. Then nothing holds: one black arm after the other falls, the point sinks into the water.
// The last pose is the first one of p3_h2. The pose jumps at 166, with the cut of the picture, and at 151, while nothing of her is seen (the picture has cut at 149, and the vortex has her). The blow at 219-220 is seen: she goes from the one pose to the other within that tick
const L0 = {lead: 0}, STOP = {stop: true, lead: 0};
export const STABS = [7, 16, 21, 25, 29, 33, 37, 40, 43, 47, 78, 82, 86, 93, 97, 101], RIFT = [-.15, 1.75, 3.15], LAST = [0, 1.62, 3.0];
const CUTS = [151, 166];
export default ({VORTEX, add, sub, mul, unit, clamp}) => {
  const ROOT = {a1: [-.12, 3.15, -.6], a2: [-.44, 2.17, -.6], a3: [.56, 2.38, -.6]};
  // a black arm in its vortex, its closed hand d blocks behind the middle; how much of it is outside (2 = all, 0 = the upper arm), as in p3_rift
  const arm = (k, d) => { const u = unit(sub(VORTEX[k], ROOT[k])); return {[k]: ['palm', {at: add(VORTEX[k], mul(u, d)), look: unit(sub([0, 0, 1], mul(u, u[2]))), fingers: u, fist: 1}]}; };
  const out = (k, t, ...L) => L.map((v, i) => [t + i, Object.fromEntries(['up', 'fo', 'ha'].map((p, j) => { const s = clamp(v + 1 - j, 0, 1); return [`size.p${k}_${p}`, s && [1, s, 1]]; })), L0]);
  // the sword towards the middle of a vortex, as long as its plane lets it be
  const into = (t, at, to = RIFT, o = {}) => { const v = sub(to, at), s = clamp(Math.hypot(...v) / 4.05, .05, 1); return [t, {at, dir: unit(v), 'size.blade': s > .985 ? [1, 1, 1] : [1, s, 1], ...o}, L0]; };
  // ---- the thrusts: back, a hand's breadth further back as she sinks into it, and in within two ticks, hips before chest before arm
  const BACK = [-.62, 1.66, -.16], IN = [-.24, 1.62, 1.02], back = {hip: [-16, 2, -2], chest: [-22, -4, -3], low: .15, w: .72, off: [.02, -.03], l: [.34, .02, .52]}, driven = {hip: [10, 8, 1], chest: [12, 12, 2], low: .20, w: .32, off: [-.02, .05], l: [.56, -.24, -.12]};
  const stabs = STABS.flatMap((t, i) => {
    const next = STABS[i + 1] ?? 999, last = STABS[i - 1] ?? -99, near = t - last < 6, k = near ? .55 : 1, mix = (a, b) => Object.fromEntries(Object.entries(a).map(([n, v]) => [n, Array.isArray(v) ? v.map((x, j) => b[n][j] + (x - b[n][j]) * k) : b[n] + (v - b[n]) * k])), wind = mix(back, driven), from = near ? add(IN, mul(sub(BACK, IN), .8)) : BACK;
    return [into(t - 2, from), [t - 2.4, wind, L0], into(t - 1, add(from, mul(sub(IN, from), .55))), [t - .4, {hip: driven.hip, low: driven.low, w: driven.w, off: driven.off}, L0], [t, {chest: driven.chest, l: driven.l}, L0], into(t, IN), ...(next - t > 6 ? [into(t + 3, add(IN, [0, 0, .06])), into(t + 6.5, add(BACK, [.06, 0, .12])), [t + 7, back, L0]] : [])];
  });
  // ---- all of her but the arms goes into a vortex at her back, or comes out of one with her feet first
  const GROUP = {top: ['head', 'arm_r', 'fore_r', 'arm_l', 'fore_l', 'so_l', 'so_r'], chest: ['torso', 'braid'], hips: ['pelvis', 'tl_l', 'tl_r'], legs: ['thigh_r', 'thigh_l', 'shin_r', 'shin_l'], disc: ['yoke', 'disc_a', 'disc_b'], arms: ['pa1_up', 'pa1_fo', 'pa1_ha', 'pa2_up', 'pa2_fo', 'pa2_ha', 'pa3_up', 'pa3_fo', 'pa3_ha']};
  const size = (g, t, ...L) => L.map((v, i) => [t + i, Object.fromEntries(GROUP[g].map(k => [`size.${k}`, v])), STOP]);
  const limp = (at, el) => ['hang', {at, el}], five = (d = 0) => [['a3', .42 + d], ['a2', .12 + d], ['r', -.18 + d], ['l', -.48 + d], ['a1', -.78 + d]];
  const E = Object.fromEntries([['at', [-.02, 1.12, .74]], ['dir', [-18, -19]], ['edge', 'left'], ['hip', [-4, 9, 0]], ['chest', [-3, 20, -2]], ['low', .07], ['w', .46], ['off', [0, -.02]], ['look', 0], ['nod', [2, 20, 0]]]);
  return {p3_h1: {
    blend: 1, cuts: CUTS, raw: true, alone: true, far: true, last: true, push: .5, dig: [[156, 165, 3], [222, 250, 5]],
    start: {...back, at: BACK, dir: unit(sub(RIFT, BACK)), foot_l: [.22, .34, 4], foot_r: [-.24, -.34, -28]}, in: [['a3', .4], ['r', -.32]],
    feet: [['l', 106, 111, [.20, .10, 6], {lift: .06}], ['r', 109, 115, [-.26, -.24, -30], {lift: .08}], ['l', 114.5, 117.5, [.20, .42, 4], {lift: .12}], ['r', 125.5, 129, [-.24, .12, -20], {lift: .08}], ['l', 131, 134, [.24, .50, 14], {lift: .08}], ['r', 138, 141.5, [-.22, .46, -10], {lift: .10}],
      ['l', 145, 147, [.16, .02, 4], {lift: .05}], ['r', 144.5, 146.5, [-.16, -.06, -6], {lift: .05}],
      ['l', 150, 151, [.18, .22, 6], {lift: 0}], ['r', 150, 151, [-.20, -.26, -8], {lift: 0}], ['l', 165, 166, [.20, .06, 4], {lift: 0}], ['r', 165, 166, [-.26, -.42, -30], {lift: 0}], ['l', 175, 179.5, [.22, .46, 4], {lift: .12}], ['r', 209.5, 214, [-.24, -.60, -26], {lift: .06}],
      ['l', 219.4, 222, [.17, .22, 6], {lift: 0}], ['r', 219.4, 222, [-.22, -.46, -26], {lift: 0}], ['r', 232, 237.5, [-.18, -.16, -22], {lift: .05}]],
    keys: [
      [0, {edge: 'up', look: 1, nod: [0, 0, 0], a1: 'keep', a2: 'keep'}],
      // ---- 0-104 the thrusts. Two black arms plunge into their vortices in the first ticks
      [0, arm('a2', -.35)], [1, arm('a2', .3)], [2, arm('a2', 1.6)], [3, arm('a2', 1.6)], ...out('a2', 0, 1.72, .75, .3, .3), [0, arm('a1', -.3)], [2, arm('a1', -.2)], [3, arm('a1', .4)], [4, arm('a1', 1.6)], [5, arm('a1', 1.6)], ...out('a1', 0, 2, 2, 1.6, .7, .1, .1),
      ...stabs,
      // the ones at 40 and 43 follow so quickly that her hand is back within a single tick: there her elbow stays out at the side, or the arm would turn half round in it
      ...[38, 41].flatMap(t => [[t - 1, {el_r: [0, 0, 0]}], [t, {el_r: [-.87, -.46, .20]}], [t + 1, {el_r: [0, 0, 0]}]]),
      // they jerk further in, one after the other, whenever the blade goes
      ...STABS.slice(1).flatMap((t, i) => [[t - 1.5, arm(i % 2 ? 'a1' : 'a2', 1.45)], [t, arm(i % 2 ? 'a1' : 'a2', 1.75), L0]]),
      // ---- 104-128 the vortices let go of the arms, the sword goes round to her right and comes straight across: both swords meet it at 118
      [104, arm('a2', 1.6)], [105, arm('a2', .8)], [106, arm('a2', 0)], ...out('a2', 104, .3, .9, 1.7, 2), [103, arm('a1', 1.6)], [105, arm('a1', .6)], [107, arm('a1', -.3)], ...out('a1', 103, .1, .5, 1.2, 1.8, 2),
      // (it comes out of the vortex in two ticks: in a single one her arm would turn half round)
      into(105, [-.47, 1.65, .24]), into(106, [-.60, 1.66, -.21]), [106, {'size.blade': [1, 1, 1]}, STOP], [108, {in: [['r', -.3], ['a3', .4]]}],
      [109, {at: [-.92, 1.78, .16], dir: [-62, 34], hip: [-22, 0, -3], chest: [-20, -6, -4], low: .10, w: .72, off: [.02, -.02], l: [.42, .04, .46]}, L0], [113.5, {at: [-1.00, 1.86, -.04], dir: [-108, 26], hip: [-32, 1, -4], chest: [-26, -4, -6], low: .17, w: .78, l: [.36, .06, .50]}, L0], [112, {in: [['r', -.3], ['a2', .3]]}],
      [115.5, {at: [-1.06, 1.78, .50], dir: [-52, 15], hip: [-12, 4, -2], chest: [-20, 2, -4], low: .18, w: .52}, L0], [117, {at: [-.92, 1.72, .92], dir: [18, 8], hip: [4, 5, 0], chest: [-6, 4, 0], low: .18, w: .42}, L0], [118, {at: [-.78, 1.70, 1.02], dir: [58, 5], hip: [14, 5, 2], chest: [6, 4, 3], low: .20, w: .36, l: [.60, .02, .34]}, L0],
      [119.5, {at: [-.78, 1.68, .94], dir: [61, 4], chest: [4, 0, 2], low: .23}, L0], [121, {in: [['r', -.3], ['a2', .3], ['a1', .62, undefined, {lead: 5}]]}], [124.5, {at: [-.76, 1.66, .90], dir: [60, 5], hip: [12, 3, 2], chest: [2, -2, 3], low: .26, w: .46, off: [0, -.02]}, L0],
      // ---- 125-134 she throws them off and turns the blade over: a wide cut back to her right, flat, breast high
      [127, {at: [-.30, 1.72, 1.10], dir: [84, 6], hip: [24, 7, 3], chest: [16, 8, 4], low: .16, w: .30, off: [0, .04], l: [.62, -.10, .14]}, L0], [129.5, {at: [.40, 1.70, .72], dir: [118, 9], hip: [32, 4, 4], chest: [28, 2, 6], low: .14, w: .26, l: [.52, -.20, .30]}, L0], [128.5, {in: [['r', -.3], ['a1', .3]]}], [126, {edge: 'keep'}], [130, {edge: 'cut'}],
      [132, {at: [.44, 1.58, .96], dir: [74, 2], hip: [18, 6, 3], chest: [20, 6, 4], low: .20, w: .42}, L0], [133, {at: [.16, 1.50, 1.12], dir: [38, -2], hip: [6, 7, 1], chest: [8, 8, 0], low: .24, w: .54}, L0], [134, {at: [-.24, 1.48, 1.12], dir: [-8, -3], hip: [-8, 7, -1], chest: [-6, 8, -3], low: .26, w: .64, l: [.56, -.02, .30]}, L0],
      [135.5, {at: [-.78, 1.56, .72], dir: [-66, 2], hip: [-22, 5, -3], chest: [-20, 5, -6], low: .24, w: .74, l: [.48, .02, .42]}, L0], [138, {at: [-.98, 1.74, .22], dir: [-102, 16], hip: [-30, 2, -4], chest: [-26, -2, -6], low: .20, w: .80, l: [.38, .02, .50]}, L0], [137, {in: [['r', -.3], ['a2', .3]]}],
      // ---- 138-146 and back to her left, rising: 142 the two hold it with crossed swords, she leans on it
      [140, {at: [-.92, 1.66, .60], dir: [-58, 6], hip: [-14, 6, -2], chest: [-18, 4, -4], low: .24, w: .56}, L0], [141, {at: [-.66, 1.62, .94], dir: [-30, 4], hip: [-4, 8, 0], chest: [-8, 7, -1], low: .26, w: .44}, L0], [142, {at: [-.40, 1.62, 1.10], dir: [-6, 4], hip: [6, 9, 1], chest: [0, 10, 1], low: .27, w: .34, l: [.60, -.04, .30]}, L0],
      [144.5, {at: [-.38, 1.64, 1.14], dir: [-4, 5], hip: [8, 11, 1], chest: [2, 13, 1], low: .24, w: .30, off: [0, .05]}, L0],
      // ---- 145-149 off again: her weight goes back, and the vortex behind her has her (all of her in the tick in which the picture cuts)
      [146.5, {at: [-.60, 1.92, .72], dir: [-24, 40], hip: [-4, -5, 0], chest: [-6, -10, 0], low: .06, w: .5, off: [0, -.10], l: [.44, .06, .44]}, L0], [149, {at: [-.55, 2.05, .30], dir: [-20, 60], hip: [-4, -8, 0], chest: [-4, -12, 0], low: .10, off: [0, -.30], l: [.36, .14, .46]}, L0],
      ...['disc', 'arms', 'chest', 'hips', 'legs', 'top'].flatMap(k => size(k, 148, 1, 0)),
      // (the hand of a1, on its way to where the sword will be, would roll half round in the last tick in which it is seen: at 147 it stays to its forearm as it was)
      [146, {'turn.pa1_ha': [0, 0, 0]}], [147, {'turn.pa1_ha': [140, -46, -8]}], [148, {'turn.pa1_ha': [140, -46, -8]}], [149, {'turn.pa1_ha': [0, 0, 0]}],
      [148, {'size.blade': [1, 1, 1]}, STOP], [149, {'size.blade': 0}, STOP], [150, {'size.blade': 0}, STOP],
      // ---- 151-157 out of the air, feet first (the scene shows her from 152 on), the sword behind her head, the last of the steel comes out of the vortex over her; it comes down with her whole weight, all but the last of it before she lands
      [150, {edge: 'keep'}], [150.5, {in: [['a1', -.2], ['r', .5]]}, {off: 0}], [151, {edge: 'fwd', at: [-.30, 3.00, .06], dir: [-150, 72], hip: [-14, 4, 0], chest: [-16, -8, -2], low: .34, w: .53, off: [.02, -.06], r: [-.40, .50, .08], l: [.42, .50, .08]}, STOP],
      ...['legs', 'hips', 'chest', 'top', 'disc', 'arms'].flatMap(k => size(k, 151, 1)), [151, {'size.blade': [1, .3, 1]}, STOP], [153, {'size.blade': [1, .3, 1]}, STOP], [154, {'size.blade': [1, .4, 1]}, STOP], [155, {'size.blade': [1, .7, 1]}, STOP], [156, {'size.blade': [1, 1, 1]}, STOP],
      [150, {air: 0}, STOP], ...[[151, 2.7], [152, 2.55], [153, 2.30], [154, 1.92], [155, 1.42], [156, .78], [157, .10], [157.5, 0]].map(([t, air]) => [t, {air}, L0]),
      [154, {at: [-.32, 3.04, .06], dir: [-140, 80], hip: [-10, 0, 0], chest: [-14, -13, -2], low: .30}, L0], [155.3, {at: [-.34, 2.94, .30], dir: [-20, 72], hip: [-2, 4, 0], chest: [-6, -4, 0]}, L0], [156.2, {at: [-.32, 2.62, .52], dir: [-6, 28], hip: [2, 8, 1], chest: [0, 8, 2], low: .14}, L0], [157, {at: [-.26, 2.02, .58], dir: [-2, -8], hip: [6, 12, 2], chest: [4, 16, 4], low: .20, w: .40, l: [.62, .10, .34]}, L0],
      [158.5, {at: [-.24, 1.62, .62], dir: [-2, -26], hip: [7, 16, 2], chest: [6, 22, 4], low: .38, l: [.70, -.10, .06]}, L0], [161, {at: [-.24, 1.58, .62], dir: [-2, -26], low: .40}, L0], [165, {at: [-.26, 1.64, .60], dir: [-3, -25], hip: [6, 13, 2], chest: [5, 18, 3], low: .34, l: [.62, -.16, .10]}, STOP],
      // ---- 166-208 five hands. She has drawn it far back to her right hip; it is still; then all of her goes behind the point. She leans on it and drives it further, twice
      [165, {edge: 'keep'}], [165.5, {in: five()}, {off: 0}], [166, {edge: 'up'}],
      into(166, [-.56, 1.10, .34], LAST, {hip: [-20, 1, -2], chest: [-20, -4, -3], low: .10, w: .66, off: [.02, -.04], nod: [0, 0, 0]}), into(175, [-.64, 1.08, .02], LAST, {hip: [-30, 3, -4], chest: [-26, -6, -5], low: .22, w: .82, off: [.05, -.12]}), into(177.4, [-.64, 1.08, 0], LAST, {hip: [-28, 4, -4]}),
      into(179, [-.42, 1.62, .62], LAST, {hip: [-4, 8, -1], chest: [-16, 4, -3], low: .20, w: .46, off: [0, 0]}), into(180, [-.14, 1.58, 1.24], LAST, {hip: [12, 12, 2], chest: [6, 14, 2], low: .20, w: .30, off: [-.01, .06]}), into(182, [-.10, 1.57, 1.34], LAST, {hip: [14, 13, 2], chest: [9, 17, 2], low: .21}),
      into(188, [-.11, 1.57, 1.28], LAST, {chest: [7, 13, 2], low: .19}), into(190, [-.09, 1.56, 1.42], LAST, {hip: [15, 15, 2], chest: [10, 20, 2], low: .23, w: .26, off: [-.01, .10]}), into(200, [-.10, 1.56, 1.38], LAST, {chest: [8, 16, 2], low: .21}),
      // ---- 200-219 something comes along the steel: it trembles, her head comes up, she tears it back; too late
      ...[[201.5, .03], [202.5, -.03], [203.5, .035], [204.5, -.035], [205.5, .04], [206.5, -.03]].map(([t, d]) => into(t, [-.10 + d * .5, 1.57 + d, 1.36], LAST)), [204, {nod: [0, 4, 0]}, L0], [208, {nod: [0, -16, 0], chest: [6, 8, 2], hip: [12, 10, 2], low: .20, off: [-.01, .06]}, L0],
      into(209, [-.12, 1.60, 1.26], LAST), into(212, [-.22, 1.66, .94], LAST, {hip: [2, 2, 0], chest: [-2, -4, 0], low: .20, w: .44, off: [0, .0]}), into(216, [-.36, 1.78, .52], LAST, {hip: [-8, -6, -1], chest: [-8, -14, -2], low: .22, w: .62, off: [.02, -.10], nod: [0, -26, 0]}), into(219, [-.40, 1.84, .42], LAST, {hip: [-10, -8, -1], chest: [-10, -17, -2], low: .24, w: .66, off: [.02, -.14], nod: [0, -30, 0]}),
      // ---- 220-250 the blow has gone through: it beats the sword down out of the thrust and throws her a foot back; five ticks she stands in it, then she sinks over the sword; one after the other the black arms let go and fall, the point goes down into the water, her head follows
      [219.4, {edge: 'keep'}], [220, {edge: 'left'}], [219.5, {in: [['r', -.05], ['l', -.38], ['a3', .42], ['a1', -.72]]}, {off: 0}], [219, {'size.blade': 'keep'}, STOP], [220, {'size.blade': [1, 1, 1]}, STOP],
      [220, {at: [-.14, 1.46, .64], dir: [-14, -2], hip: [-6, -4, 0], chest: [-8, -10, -2], low: .16, w: .60, off: [0, -.08], look: .6, nod: [0, -22, 0]}, L0], [221.4, {at: [-.10, 1.30, .70], dir: [-12, -9], hip: [-4, 2, 0], chest: [-5, 2, -2], low: .24, w: .62, off: [0, -.10], nod: [0, -12, 0]}, L0], [225.4, {at: [-.08, 1.30, .71], dir: [-11, -7], hip: [-3, 6, 0], chest: [-3, 9, -1], low: .22, w: .56, off: [0, -.06], nod: [0, 0, 0]}, L0], [229, {hip: [-2, 17, 0], chest: [-2, 30, -1], low: .27, w: .44, off: [0, 0]}, L0],
      [220, {a2: ['palm', {at: [-1.35, 2.35, .20], look: [.3, -.8, .3], fingers: [-.6, .5, .5], loose: 1}]}, STOP], [225, {a2: ['palm', {at: [-1.42, 2.12, .10], look: [.3, -.8, .3], fingers: [-.6, .4, .5], loose: 1}]}], [228.4, {a2: limp([-1.15, 1.18, .30], [-.6, .3, .6])}], [232, {a2: limp([-1.15, 1.12, .30], [-.6, .3, .6])}], [239, {a2: limp([-1.15, .62, .30], [-.6, .3, .6])}],
      [227, {in: [['r', -.05], ['l', -.38], ['a3', .42]]}], [229, {a1: limp([.95, .95, .55], [.7, .5, .5])}], [230, {in: [['r', -.05], ['l', -.38]]}], [231.6, {a3: limp([1.05, .55, -.35], [.7, .2, -.4])}],
      [230.5, {at: [-.05, 1.24, .74], dir: [-14, -8]}, L0], [234, {at: [-.03, 1.13, .74], dir: [-18, -18.5], chest: [-3, 25, -2], hip: [-4, 12, 0], low: .15, w: .44, look: .2, nod: [1, 10, 0]}, L0], [236, {at: [-.02, 1.09, .74], dir: [-18, -20], low: .13}, L0], [242, {...E, edge: undefined, low: .085, chest: [-3, 22, -2]}, L0], [250, {...E, edge: undefined}, L0],
    ].map(([t, c, o]) => [t, Object.fromEntries(Object.entries(c).filter(([, v]) => v !== undefined)), o]), to: {...E, a1: limp([.95, .95, .55], [.7, .5, .5]), a2: limp([-1.15, .62, .30], [-.6, .3, .6]), a3: limp([1.05, .55, -.35], [.7, .2, -.4]), foot_l: [.17, .22, 6], foot_r: [-.18, -.16, -22]},
  }};
};
