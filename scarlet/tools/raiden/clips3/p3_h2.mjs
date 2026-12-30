// p3_h2: the end of the last fight (tools/story/scene_h2.py, 250 .. 324). She stands as the last cut has left her, bent over the great sword, its point in the water. Her two hands open; the sword slides out of them along its own length into the water, the handle last.
// Then nothing holds the disc and the black hands any more: they go to ash one after the other, from the hands inwards (the ash is the scene's: tools/op_fx/effects_h2.py; without the yoke each half of the disc has the seats of its arms on itself and takes them away with it), and she rises out of the weight, her head still bowed. Tick 74 is the first pose of op_h2
const L0 = {lead: 0}, STOP = {stop: true, lead: 0}, gone = (n, a, b) => [[a, {['size.' + n]: 1}, STOP], [(a + b) / 2, {['size.' + n]: .8}, L0], [b, {['size.' + n]: 0}, STOP]];
const D = Math.PI / 180, YAW = -18, along = (at, d, p, y = YAW) => [at[0] + d * Math.sin(y * D) * Math.cos(p * D), at[1] + d * Math.sin(p * D), at[2] + d * Math.cos(y * D) * Math.cos(p * D)];
const GRIP = [-.02, 1.12, .74], limp = (at, el) => ['hang', {at, el}];
const A1 = [.95, .95, .55], A2 = [-1.15, .62, .30], A3 = [1.05, .55, -.35], EL3 = [.9, .4, .1];          // (where the last pose of p3_h1 has them, elbows too)
// the way of the sword: tick, how far it has slid ahead, how steep it lies. It starts slowly, tips over the edge of its own weight and is gone within a second
const SLIDE = [[16, 0, -19], [20, .10, -20], [24, .42, -22], [28, 1.05, -25], [32, 2.0, -28], [36, 3.2, -31], [41, 4.9, -34]];
const PARTS = ['so_l', 'so_r', 'pa1_up', 'pa1_fo', 'pa1_ha', 'pa2_up', 'pa2_fo', 'pa2_ha', 'pa3_up', 'pa3_fo', 'pa3_ha', 'disc_a', 'disc_b', 'yoke', 'blade'];
const NOTHING = Object.fromEntries(PARTS.map(n => ['size.' + n, 0]));
export default () => ({p3_h2: {
  blend: 1,          // the clip begins on a picture cut (scene h, 250): the first pose stands there at once
  to: {...NOTHING, in: [], at: along(GRIP, 4.9, -34), dir: [YAW, -34], hip: [0, 0, 0], chest: [0, 3, 0], low: -.02, w: .5, off: [0, 0], look: 0, nod: [0, 17, 0]},
  start: {a1: limp(A1, [.7, .5, .5]), a2: limp(A2, [-.6, .3, .6]), a3: limp(A3, [.7, .2, -.4]), el_a3: EL3, at: GRIP, dir: [YAW, -19], edge: 'left', hip: [-4, 9, 0], chest: [-3, 20, -2], low: .07, w: .46, off: [0, -.02], look: 0, nod: [2, 20, 0], foot_l: [.17, .22, 6], foot_r: [-.18, -.16, -22]}, in: [['r', -.05], ['l', -.38]], alone: true, raw: true, far: true, last: true, dig: [[0, 74, 5]],
  keys: [
    [0, {a1: limp(A1, [.7, .5, .5]), a2: limp(A2, [-.6, .3, .6]), a3: limp(A3, [.7, .2, -.4]), el_a3: EL3}], [60, {el_a3: EL3}],
    // a breath with the whole weight on the sword; then the fingers
    [8, {chest: [-3, 22, -2], low: .085, nod: [2, 21, 0]}, L0], ['let', {in: []}, {off: 0}],
    ...SLIDE.map(([t, d, p]) => [t, {at: along(GRIP, d, p), dir: [YAW, p]}, t === 16 ? STOP : L0]), [41, {'size.blade': 1}, STOP], [41.5, {'size.blade': 0}, STOP],
    // the hands stay where they were, open, and sink
    [16.5, {r: {clip: [-.10, 1.12, .66]}, l: {clip: [.12, 1.02, .58]}}, L0], [26, {r: {clip: [-.20, 1.06, .62]}, l: {clip: [.22, .98, .58]}}, L0], [46, {r: 'down', l: 'down'}, L0],
    [22, {chest: [-3, 18, -1], hip: [-3, 8, 0], low: .06, nod: [1, 24, 0]}, L0], [40, {chest: [-1, 14, 0], hip: [-2, 5, 0], low: .04, nod: [0, 24, 0]}, L0],
    // what she carried at her back goes: she straightens under it
    [58, {chest: [0, 5, 0], hip: [0, 1, 0], low: -.01, nod: [0, 19, 0], w: .5, off: [0, 0]}, L0], [73, {a1: limp(A1, [.7, .5, .5]), a2: limp(A2, [-.6, .3, .6]), a3: limp(A3, [.7, .2, -.4])}, L0], [73, {chest: [0, 3, 0], hip: [0, 0, 0], low: -.02, nod: [0, 17, 0]}, L0],
    ...gone('pa2_ha', 40, 43), ...gone('pa3_ha', 42, 45), ...gone('pa1_ha', 44, 47), ...gone('pa2_fo', 43, 46), ...gone('pa3_fo', 45, 48), ...gone('pa1_fo', 47, 50), ...gone('pa2_up', 46, 49), ...gone('pa3_up', 48, 51), ...gone('pa1_up', 50, 53),
    ...gone('so_l', 50, 54), ...gone('so_r', 52, 56), ...gone('disc_a', 48, 54), ...gone('disc_b', 52, 60), [46, {'size.yoke': 1}, STOP], [46.5, {'size.yoke': 0}, STOP], [47, {gap: .02}, STOP], [51, {gap: .22}, L0],
  ],
}});
