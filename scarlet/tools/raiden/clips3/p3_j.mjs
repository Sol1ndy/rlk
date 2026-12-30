// p3_j: scene j (tools/story/scene_j.py, 0 .. 240), the clip in the scene's ticks. 0-66 she puts him into a corner from far away: what goes into the vortices beside her comes out of others round him. a3 drives the sword into the first one (its blow at 14), a1 and a2 go
// into theirs after it (30, 43), then she strikes the air with her own palms (54, 63: two great ones come out beside him). 62-80 the sword comes out again and goes up before her; one hand after the other takes the handle (GRIPS), all of it leans back over her right
// shoulder and the great cut of the opening sends the wave off (113). From 128 on she stands in that cut, all five hands on the handle, and presses. p3_j2 (50): the same; its last pose is the one in which p3_seal begins
import {SEAL0, SEAL_IN} from './p3_seal.mjs';
const L0 = {lead: 0}, STOP = {stop: true, lead: 0};
export const BLOWS = [14, 30, 43, 54, 63], GRIPS = [84, 87.5, 91, 94, 97];
// the end of the great cut: she leans on the handle with all five hands (the first pose of p3_seal)
const {foot_l, foot_r, edge: EDGE, nod: NOD, ...LEAN} = SEAL0;
export const PRESS = LEAN, FEET = {l: foot_l, r: foot_r};
const HANDS = [['r', -.3], ['l', -.6], ['a3', .1, undefined, {out: 3}], ['a2', .4, 45, {lead: .01}], ['a1', .7]];
export default ({VORTEX, UNDER, add, sub, mul, unit, clamp}) => {
  const ROOT = {a1: [-.12, 3.15, -.6], a2: [-.44, 2.17, -.6], a3: [.56, 2.38, -.6]}, IN = 1.6;
  // a black arm in its vortex, its closed hand d blocks behind the middle; how much of it is outside (2 = all, 0 = the upper arm); the sword towards the middle of a vortex: all three as in p3_rift
  const arm = (k, d) => { const u = unit(sub(VORTEX[k], ROOT[k])); return {[k]: ['palm', {at: add(VORTEX[k], mul(u, d)), look: unit(sub([0, 0, 1], mul(u, u[2]))), fingers: u, fist: 1}]}; }, row = (k, t, ...L) => L.map((d, i) => [t + i, arm(k, d)]);
  const out = (k, t, ...L) => L.map((v, i) => [t + i, Object.fromEntries(['up', 'fo', 'ha'].map((p, j) => { const s = clamp(v + 1 - j, 0, 1); return [`size.p${k}_${p}`, s && [1, s, 1]]; }))]);
  const blade = (k, t, ...L) => L.flatMap((at, i) => { const v = sub(VORTEX[k], at), s = clamp(.3 * Math.hypot(...v) - .14, 0, 1); return [[t + i, {at, dir: unit(v)}, L0], [t + i, {'size.blade': s && [1, s, 1]}]]; }), LINE = unit([.78, -.42, -.46]), BACK = unit([.62, -.20, -.76]), way = (d, L = LINE) => sub(VORTEX.a3, mul(L, d));
  // his side of it strikes: the arm jerks further in and her shoulder goes after it (s: 1 = to her left)
  const pull = (k, t, s) => [[t - 1.5, arm(k, 1)], [t, {...arm(k, IN), chest: [-10 * s, 4, 9 * s], hip: [-6 * s, 3, 4 * s], low: .06}, {snap: true, lead: 0}], [t + 4, {...arm(k, IN), chest: [0, 2, 0], hip: [0, 1, 0], low: .02}, L0]];
  // a hand closes on the handle at g: the sword jerks up and stands a little straighter, her knees give under it
  const grip = (g, held, [x, y, z], [yaw, pitch], turn, tilt, deep = .10) => [[g, {in: held}, {off: 0}], [g - .4, {at: 'keep', dir: 'keep', low: 'keep', chest: 'keep'}, L0], [g + .8, {at: [x, y + .13, z], dir: [yaw, pitch + 4], low: -.04, chest: [turn, -7, tilt], gap: .06}, L0], [g + 2.2, {at: [x, y, z], dir: [yaw, pitch], low: deep, chest: [turn * .6, 0, tilt * .6], gap: .03}, L0]];
  const [r, l, a3, , a1] = HANDS, a2 = ['a2', .4], [g1, g2, g3, g4, g5] = GRIPS;
  const swing = [
    [109.9, {at: [-.61, 1.69, .50], dir: [-83, 25], hip: [-13, 2, -2], chest: [-10, 0, -1], low: .16, w: .53, off: [.01, .11]}], [111, {at: [-.29, 1.40, .91], dir: [-37, 6], hip: [-6, 6, 0], chest: [-6, 10, 0], low: .20, w: .38, off: [-.03, .07]}],
    [112, {at: [.01, 1.34, 1.19], dir: [22, -2], hip: [2, 8, 0], chest: [0, 10, 2], low: .20, w: .32, off: [-.029, .065]}], [113, {at: [.51, 1.16, .91], dir: [64, -12], hip: [14, 6, 2], chest: [6, 6, 6], low: .24, w: .28, off: [-.04, .068]}],
    [114, {at: [.73, 1.11, .83], dir: [80, -13.5], hip: [25, 8, 4], chest: [16, 6, 6], low: .265, w: .26, off: [-.024, .057]}], [116, {at: [.75, 1.11, .82], dir: [84, -13.5], hip: [28, 8, 4], chest: [18, 6, 6], low: .27, w: .25, off: [0, .04]}], [128, PRESS]].map(([t, c]) => [t, c, L0]);
  // she presses: her weight comes and goes on the handle, slowly and little
  const press = (a, b) => { const L = []; for (let t = a, i = 0; t < b; t += 11, i++) L.push([t, {...PRESS, low: PRESS.low + (i % 2 ? .012 : 0), chest: [PRESS.chest[0], PRESS.chest[1] + (i % 2 ? 1.6 : 0), PRESS.chest[2]], hip: [PRESS.hip[0], PRESS.hip[1] + (i % 2 ? .8 : 0), PRESS.hip[2]]}, L0]); return [...L, [b, PRESS, STOP]]; };
  const held = {raw: true, far: true, last: true, blend: 1};
  return {
    p3_j: {...held, alone: true, start: {at: [-1.02, 3.22, 1.15], dir: [86, 34], hip: [10, 2, 2], chest: [13, 3, 4], w: .42, low: .04}, in: [['a3', 0, -26.867, {out: 1}]], to: {...PRESS, foot_l: FEET.l, foot_r: FEET.r, gap: .02, edge: EDGE, nod: NOD},
      feet: [['r', 24, 28, [-.24, -.12, -14], {lift: .05}], ['l', 48, 52, [.19, .16, 6], {lift: .06}], ['l', 72, 77, [.14, .12, 8], {lift: .05}], ['r', 74, 79, [-.12, .12, -8], {lift: .05}], ['r', 98, 103, [-.30, -.46, -46], {lift: .08}], ['r', 110.5, 114.5, [-.20, .28, 16], {lift: .05}], ['l', 121, 126, FEET.l, {lift: .04}], ['r', 116, 120, FEET.r, {lift: .04}]],
      keys: [
        // ---- 0-14 the sword goes into the vortex at her left, point first, and a3 after it
 [4, {hip: [6, 2, 4], chest: [10, 4, 7], w: .34, low: .06}], [9, {hip: [1, 1, 1], chest: [2, 2, 2], w: .46, low: .02}],
        ...blade('a3', 3, ...[2.7, 1.95, 1.2, .5].map(d => way(d))), [7, {'size.blade': [0, 0, 0]}], [6.6, {in: []}, {off: 0}], [7, {at: VORTEX.a3, dir: LINE}, L0], [9, {at: [4, 4, 0]}, L0], [52, {at: [4, 4, 0]}, L0],
        ...row('a3', 7, .5, IN, IN), ...out('a3', 6, 2, 1.32, .24, -.04, -.03), ...pull('a3', 14, 1), ...row('a3', 19, IN, IN),
        // ---- a2 on her right (its blow at 30), a1 over her head (43)
        [8, {a2: 'keep'}], [12, arm('a2', -.35)], ...row('a2', 17, -.45, -.35, .3, IN, IN), ...out('a2', 17, 2, 1.72, .75, .35, .3), ...pull('a2', 30, -1), ...row('a2', 34, IN, .8, .3, -.2, -.45), ...out('a2', 33, .3, .3, 1.2, 1.8, 2, 2), [46, {a2: 'lie'}],
        [18, {a1: 'keep'}], [22, {a1: ['road', {at: [1, 2.5, .3], el: [.6, .7, .1]}]}], [27, arm('a1', -.3)], ...row('a1', 30, -.4, -.3, .3, IN, IN), ...out('a1', 30, 2, 1.51, .62, .23, 0), ...pull('a1', 43, 0), ...row('a1', 47, IN, .8, .3, -.2, -.5), ...out('a1', 46, 0, 0, .9, 1.6, 2, 2), [60, {a1: 'lie'}],
        // ---- 46-66 her own palms: two great ones strike beside him
        [40, {l: 'keep', r: 'keep'}], [48, {l: [.70, .04, .34], r: [-.76, .04, .34], chest: [-12, -4, 0], hip: [-6, -1, 0], low: .02}], [50.6, {r: [-.82, .10, .20], chest: [-17, -6, 0], hip: [-9, -2, 0], low: .02}], [52.4, {r: [-.62, .12, .48]}, L0],
        [54, {r: [-.06, .02, .60], l: [.64, -.02, .10], chest: [12, 8, 2], hip: [8, 4, 0], low: .11, stiff: 1}, {lead: {hip: 1, low: 0, chest: .5}}], [58, {r: [-.08, -.02, .59], l: [.80, .06, .06], chest: [14, 8, 2], hip: [9, 4, 0], low: .10}],
        [59.6, {l: [.82, .10, .18], chest: [17, 2, 0], hip: [9, 1, 0], low: .06}], [61.4, {l: [.62, .12, .48], r: [-.40, -.02, .46]}, L0], [63, {l: [.06, .02, .60], r: [-.60, -.06, .10], chest: [-13, 9, -2], hip: [-8, 5, 0], low: .13, stiff: 1}, {lead: {hip: 1, low: 0, chest: .5}}], [67, {l: [.08, -.02, .59], r: [-.62, -.16, .16], chest: [-14, 9, -2], hip: [-8, 5, 0], low: .12}],
        // ---- 60-80 a3 comes back out of the vortex with the sword, brings it round before her and sets it upright
        [58, arm('a3', IN)], [61, arm('a3', IN)], ...out('a3', 58, -.03, -.03, -.03, .24, 1.32, 2, 2), [61, {at: way(.02, BACK), dir: BACK}, L0], [61, {'size.blade': [0, 0, 0]}], [61.6, {in: [['a3', 0, -26.867, {lead: 1}]]}, {off: 0}], ...blade('a3', 62, ...[.5, 1.1, 1.7, 2.2].map(d => way(d, BACK))), [67, {'size.blade': [1, 1, 1]}, STOP],
        [69, {at: [.10, 2.30, 1.55], dir: [60, 50]}, L0], [73, {at: [-.18, 1.92, 1.05], dir: [0, 70]}, L0], [78, {at: [-.32, 1.74, .68], dir: [-50, 70], hip: [0, 0, 0], chest: [0, -2, 0], low: 0, w: .5, off: [0, 0]}, L0],
        [72, {stiff: 0}], [80, {r: [-.62, -.16, .34], l: [.56, -.10, .40], at: [-.29, 1.77, .63], dir: [-66, 70]}, L0],
        // ---- 84-97 five hands
        ...grip(g1, [r, ['a3', .1]], [-.24, 1.84, .60], [-66, 73], 5, -2), [g1 + 2, {in: [r]}], [g1 + 3.4, {a3: ['road', {at: [.86, 1.95, .62], el: [.7, -.7, -.2]}]}],
        ...grip(g2, [r, l], [-.17, 1.92, .59], [-66, 77], -3, 2), ...grip(g3, [r, l, a3], [-.13, 2.00, .59], [-66, 81], 3, 2), ...grip(g4, [r, l, a3, a2], [-.08, 2.03, .56], [-66, 85], -3, 3), ...grip(g5, [r, l, a3, a2, a1], [-.04, 2.07, .55], [-66, 89], 0, 0, .12),
        // ---- 98-109 back over her right shoulder, the right foot behind her; there it hangs and only sinks on by a hand
        [100, {at: [-.36, 2.07, .50], dir: [-116, 79], hip: [-10, -2, -1], chest: [-12, -9, 0], low: .02}, L0], [101.5, {at: [-.52, 2.06, .34], dir: [-130, 72], hip: [-13, -2, -2], chest: [-10, -9, 0], low: .05, w: .60, off: [0, .14]}, L0], [103.2, {at: [-.58, 2.00, .06], dir: [-142, 62], hip: [-19, -1, -4], chest: [-13, -11, 1], low: .09, w: .67, off: [.05, .16]}, L0],
        [105, {at: [-.61, 1.96, -.10], dir: [-148, 54], hip: [-21, 0, -5], chest: [-14, -12, 1], low: .115, w: .73, off: [.08, .08], edge: [-.88, -.03, .47], gap: .12, el_a1: [.19, .84, .51], el_a2: [-.80, .17, -.58]}, L0], [107.6, {at: [-.62, 1.91, -.21], dir: [-151, 49], hip: [-23, 0, -5], chest: [-15, -12, 1], low: .13, w: .75, off: [.08, .055], gap: .15, el_a1: 'keep', el_a2: 'keep', edge: 'keep'}, L0],
        ...swing, [110, {edge: [-.26, -.72, .65], el_a1: [.25, .88, .42], el_a2: [-.84, .50, -.20]}], [111, {edge: [.07, -.98, .19], el_a1: [.04, .83, .55], el_a2: [-.76, .65, .03]}], [112, {el_a1: [.12, .86, .49], el_a2: [-.48, .85, .22]}], [113, {edge: [-.17, -.98, -.12], el_a1: [.22, .77, .60], el_a2: [.08, .97, .24]}], [114, {gap: .03, el_a1: 'auto', el_a2: [.37, .93, -.07]}], [115, {edge: [-.24, -.97, .02]}, STOP], [116, {el_a2: [.45, .80, -.35]}], [124, {el_a2: 'auto'}], [128, {gap: .02, edge: EDGE, nod: NOD}], [126, {in: SEAL_IN}, {off: 0}],
        [110.98, {in: [r, l, a3, a1]}, {off: 0}], [110.99, {in: HANDS}],
        ...press(139, 240)]},
    p3_j2: {...held, start: {...PRESS, foot_l: FEET.l, foot_r: FEET.r, gap: .02, edge: EDGE, nod: NOD}, to: {...PRESS, foot_l: FEET.l, foot_r: FEET.r, gap: .02, edge: EDGE, nod: NOD}, in: SEAL_IN, keys: [[0, {edge: EDGE, nod: NOD}], ...press(0, 50).slice(1)]},
  };
};
