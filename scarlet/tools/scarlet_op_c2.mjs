// 홍련 in the stand-off and the change (tools/story/scene_c2.py), under 라이덴's words (scene_c5.py) and on through the coming of the armour (scene_c3.py): op_c2, 232 .. 1100 of scene c.
// Written in the scene's own ticks, but for what comes behind the words: that is in ticks that count 510 less (behind(…); the scene's 952 is 442 there).
// She comes out of the petals at 234 with the right hand at the brim of her hat and the left forearm with the sealed wrist held to her body: she cannot fight. Flow clips: every channel has its own row of keys.
//   234-258  she straightens, the head comes up from under the brim to 라이덴
//   306-352  her eyes go with the lightning over the water, up to 라이덴, and at 「분위기가 바뀌고 있네」 to the player; from 352 on up at 라이덴
//   500-590  the pillar and the strikes: the head behind the brim, a jerk at each; between them she works her way half a step forward, before the player; then up at what stands there; the burst of the water (571) hits her from the front
//            and pushes her back a little. As the clip leaves her (AFTER), op_c4 takes her over
import {ways} from './scarlet_op_walk.mjs';
const WORDS = 510;                                                      // how long the block is that begins at 442
// what op_c2 and op_c4 share. one(name, from, t0, rows): a clip whose rows are written in the scene's ticks; row(ch, [t, value, ease], …)
export const kit = (KIT, LEN) => {
  const {BASE, nF, nP} = KIT, {KF, merge, EASY} = ways(KIT);
  const one = (name, from, t0, ...rows) => ({name, keys: merge([[KF(0, from)], ...rows.map(r => r.map(([t, ...k]) => [t - t0, ...k])), [KF(LEN[name], {})]]), base: BASE, flow: true, denseKeys: [], blend: 1, frame: 'clip', soles: 'floor'});
  const row = (ch, ...ks) => ks.map(([t, v, e]) => KF(t, {[ch]: v}, e));
  // the right hand at the brim; the left forearm across the body, the wrist against it
  const HELD = {...EASY, hsR: 0, hR: 'brim', bwR: 1, bzR: 30, pR: [.8, -.2, .3], aR: [128, 32, .9], aL: [30, -16, .70], pL: [.35, -.5, .8]};
  // against the wind: the left foot ahead, the right one back, bent, the hat pulled down before the brow
  const LEAN = {pos: nP(.01, -.085, .03), rot: [-7, -9, 1], tor: [-17, 4, -3], fL: nF('L', .185, 0, -.25), fR: nF('R', -.27, 0, .20), kL: [.20, 0, -1], kR: [-.7, 0, -.8], hatT: [-9, 4, .02], aL: [44, -20, .66]};
  const A = .46, AFTER = {pos: nP(.01, -.09, .09 - A), fL: nF('L', .19, 0, -.08 - A), fR: nF('R', -.29, 0, .43 - A)};       // A: so far she has come forward by then
  return {one, row, nF, nP, EASY, HELD, LEAN, A, AFTER};
};
export default (KIT, LEN) => {
  const {one, row, nF, nP, EASY, HELD, LEAN, A, AFTER} = kit(KIT, LEN);
  const fL = nF('L', .185, 0, -.25 - A), fR = nF('R', -.27, 0, .20 - A);
  const UP = nP(.045, -.008, .055), step = (ch, a, b, from, to, h) => row(ch, [a, from], [(a + b) / 2, from.map((x, i) => (x + to[i]) / 2 + (i === 1 ? h : 0))], [b, to]);
  const jerks = [[508, 5], [517, 5], [525, 4], [529, 4], [534, 4], [538, 5], [544, 7]];
  // 442 .. 952, 라이덴's words, in the scene's own ticks. 577: a look at the sea that gets up, then against the wind of it, the hat held down; 722: the world turns over, she stands fast; 847: upright beside the player, a look at him at 896
  const FL = EASY.fL, FR = EASY.fR, gusts = [663, 675, 684, 695], jolt = t => [[t, LEAN.tor], [t + 2, [LEAN.tor[0] - 4, 5, -4]]];
  const words = [
    row('pos', [472, nP(.044, -.012, .056)], [520, nP(.050, -.010, .058)], [570, nP(.042, -.010, .054)], [624, nP(.047, -.014, .056)], [640, nP(.02, -.075, .04)], [656, LEAN.pos], [701, LEAN.pos], [716, nP(.02, -.06, .04)], [752, nP(.055, -.08, .04)], [778, nP(-.02, -.09, .04)], [806, nP(.02, -.06, .04)], [846, nP(.022, -.058, .042)], [847, UP, 'l'], [878, nP(.050, -.013, .058)], [912, nP(.042, -.009, .054)], [946, UP]),
    row('tor', [470, [-2, 1, -4.4]], [576, [-3, 1, -4.4]], [600, [-3, 7, -4]], [628, [-4, 7, -4]], [648, LEAN.tor], ...gusts.flatMap(jolt), [701, LEAN.tor], [704, [-21, 5, -3]], [720, [-9, 3, -3]], [752, [-9, 3, 5]], [778, [-10, 3, -9]], [806, [-7, 3, -3]], [846, [-7, 3, -3]], [847, [-3, 1, -4.4], 'l'], [882, [-1.4, 1, -4.4]], [896, [-3, -4, -4]], [922, [-3, -4, -4]], [944, [-2, 1, -4.4]]),
    row('head', [472, [8, 0, 1]], [582, [8, 0, 1]], [598, [5, 34, 1]], [622, [9, 34, 1]], [640, [2, 3, 2]], ...gusts.flatMap(t => [[t, [1, 2, 2]], [t + 2, [-5, 3, 3]]]), [701, [1, 2, 2]], [706, [-8, 3, 3]], [720, [8, 0, 1]], [752, [8, 0, -3]], [778, [9, 0, 5]], [806, [7, 0, 1]], [846, [7, 0, 1]], [847, [8, 0, 1], 'l'], [884, [8, 0, 1]], [898, [1, -26, -2]], [920, [1, -27, -2]], [940, [8, 0, 1]]),
    // (the roll is 5 degrees less than LEAN's: the lens would look along the brim, and the hat would have none)
    row('hatT', [628, [0, 0, 0]], [646, [-9, -1, .02]], [701, [-9, -1, .02]], [720, [-3, -3, .01]], [846, [-3, -3, .01]], [847, [0, 0, 0], 'l'], [950, [0, 0, 0]]),
    row('aL', [472, [31, -16, .70]], [628, [30, -16, .70]], [650, LEAN.aL], [701, LEAN.aL], [722, [38, -18, .68]], [846, [38, -18, .68]], [847, [30, -15, .71], 'l'], [900, [33, -16, .69]], [946, [30, -15, .71]]),
    row('rot', [628, EASY.rot], [646, LEAN.rot], [701, LEAN.rot], [720, [-3, -5, 1]], [846, [-3, -5, 1]], [847, EASY.rot, 'l'], [950, EASY.rot]),
    step('fR', 636, 644, FR, LEAN.fR, .05), step('fL', 647, 653, FL, LEAN.fL, .03), row('fR', [846, LEAN.fR], [847, FR, 'l']), row('fL', [846, LEAN.fL], [847, FL, 'l']),
    row('kR', [636, EASY.kR], [644, LEAN.kR], [846, LEAN.kR], [847, EASY.kR, 'l']), row('kL', [647, EASY.kL], [653, LEAN.kL], [846, LEAN.kL], [847, EASY.kL, 'l']),
  ];
  const behind = rows => rows.map(r => r.map(([t, ...k]) => [t > 442 ? t + WORDS : t, ...k]));
  return [one('op_c2', {...HELD, pos: nP(.045, -.055, .06), tor: [-13, 2, -4], head: [-17, 0, 2], hatT: [-6, 4, .03]}, 232, ...behind([
    row('pos', [234, nP(.045, -.055, .06)], [251, UP], [276, nP(.05, -.010, .058)], [304, nP(.041, -.008, .053)], [330, nP(.048, -.012, .056)], [356, nP(.043, -.009, .054)], [384, nP(.05, -.012, .058)], [412, nP(.041, -.009, .053)], [440, nP(.049, -.012, .057)], [470, nP(.044, -.012, .056)], [499, nP(.046, -.014, .057)],
      [505, LEAN.pos], [513, LEAN.pos], [521, nP(.01, -.19, .02 - A * .55)], [531, nP(.01, -.085, .03 - A)], [548, nP(.01, -.075, .03 - A)], [564, nP(.015, -.055, .035 - A)], [570, nP(.01, -.10, .02 - A)], [574, nP(.01, -.11, .13 - A)], [580, nP(.01, -.10, .10 - A)], [590, AFTER.pos]),
    row('tor', [237, [-13, 2, -4]], [255, [-4, 2, -5]], [276, [-2.6, 1.6, -5.2]], [300, [-4.6, 2.4, -4.8]], [324, [-3, 1, -5]], [331, [-3, 1, -5]], [342, [-5, -9, -4]], [352, [-4, -9, -4]], [366, [-3, 0, -4]], [396, [-1.6, 1, -4.4]], [420, [-4, 2, -4.6]], [446, [-2, 1, -4.4]], [472, [-1, 1, -4]], [499, [-2, 1, -4]],
      [504, LEAN.tor], ...jerks.flatMap(([t, d]) => [[t, LEAN.tor], [t + 2, [LEAN.tor[0] - d, 4, -3]]]), [552, [-9, 3, -3]], [565, [-6, 3, -3]], [570, [-15, 4, -3]], [573, [4, 5, -4], 'l'], [580, [-19, 4, -3]], [590, [-15, 4, -3]]),
    row('head', [240, [-17, 0, 2]], [257, [1, 0, 1]], [280, [-1, 3, 1]], [298, [-4, 12, 1]], [307, [-10, 22, 1]], [317, [-9, 6, 0]], [325, [-4, -5, 0]], [331, [2, -1, 1]], [335, [2, -1, 1]], [342, [4, -29, -3]], [351, [4, -31, -3]], [364, [3, -1, 1]], [396, [8, -1, 1]], [430, [8, 0, 1]], [456, [9, 0, 1]], [476, [13, 0, 1]], [499, [13, 0, 1]],
      [504, [-6, 4, 2]], ...jerks.flatMap(([t, d]) => [[t, [2, 2, 2]], [t + 2, [2 - 2 * d, 3, 3]]]), [554, [20, 0, 1]], [566, [22, 0, 1]], [571, [8, 2, 2]], [574, [-12, 6, 3]], [582, [6, 2, 2]], [590, [10, 1, 1]]),
    row('hatT', [241, [-6, 4, .03]], [257, [0, 0, 0]], [499, [0, 0, 0]], [505, LEAN.hatT], [548, LEAN.hatT], [556, [2, 1, 0]], [568, [2, 1, 0]], [574, [-12, 5, .03]], [590, LEAN.hatT]),
    row('aL', [240, HELD.aL], [262, [33, -16, .69]], [300, [29, -15, .71]], [330, [32, -16, .69]], [360, [29, -15, .71]], [420, [33, -16, .69]], [499, [30, -15, .71]], [506, LEAN.aL], [590, LEAN.aL]),
    row('rot', [499, EASY.rot], [505, LEAN.rot], [552, [-4, -8, 1.5]], [566, [-4, -8, 1.5]], [574, [-3, -9, 1]], [582, LEAN.rot]),
    step('fR', 500, 506, EASY.fR, LEAN.fR, .05), step('fL', 507, 512, EASY.fL, LEAN.fL, .03), row('kR', [500, EASY.kR], [506, LEAN.kR]), row('kL', [507, EASY.kL], [512, LEAN.kL]),
    step('fL', 514, 521, LEAN.fL, fL, .05), step('fR', 522, 530, LEAN.fR, fR, .05), step('fR', 571, 575, fR, AFTER.fR, .04), step('fL', 573, 578, fL, AFTER.fL, .02),
  ]), ...words)];
};
