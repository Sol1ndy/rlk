// 홍련 at the entrance (tools/story/scene_e.py): op_e (0 .. 880) she walks in beside the player and stops a step after him, at the voice (30); listens; 689: the lightning runs over the water past her feet: the hand goes to the brim of
// her hat, the sealed wrist is drawn in to the body. op_e2: she looks at him, one nod, and goes away in petals (the scene). Flow clips: every channel has its own row of keys.
// On her way in the scene moves her body along the way that stands here too (come): her soles are given in the world and stay where they come down.
import {ways} from './scarlet_op_walk.mjs';
export const RING = 689;                                                                                     // (scene_e.py: RING)
export default (KIT, LEN) => {
  const {BASE, nF, nP} = KIT, {KF, merge, EASY} = ways(KIT);
  const one = (name, from, ...layers) => ({name, keys: merge([[KF(0, from)], ...layers, [KF(LEN[name], {})]]), base: BASE, flow: true, denseKeys: [], blend: 1, frame: 'clip', soles: 'floor'});          // blend 1: both begin under a cut (engine.py)
  const row = (ch, ...ks) => ks.map(([t, v, e]) => KF(t, {[ch]: v}, e));
  const r3 = x => +x.toFixed(3), soft = u => { u = Math.max(0, Math.min(1, u)); return u * u * (3 - 2 * u); }, mix = (a, b, u) => a.map((x, i) => r3(x + (b[i] - x) * u));
  // ---- the way in: V a tick, from 32 on slower and slower, at her place at 50 (scene_e.py: come) ----
  const V = .095, SLOW = 32, STOP = 50, come = t => t >= STOP ? 0 : t >= SLOW ? -V * (STOP - t) ** 2 / (2 * (STOP - SLOW)) : -V * (STOP - SLOW) / 2 - V * (SLOW - t);
  const FELL = [0, 8, 16, 24, 32, 41, 50], phase = t => { let i = 0; while (i < FELL.length - 2 && FELL[i + 1] <= t) i++; return i - 1 + (t - FELL[i]) / (FELL[i + 1] - FELL[i]); };          // the feet come down: right at 0, left at 8, …
  // the soles: [[how far out, ahead, where it stands first], [t0, t1, out, ahead, height] of every step]
  const tread = (side, [first, ...steps]) => t => {
    let [x, f] = first, h = 0;
    for (const [t0, t1, x1, f1, up = .11] of steps) { if (t <= t0) break; const u = Math.min(1, (t - t0) / (t1 - t0)), s = u - .75 * Math.sin(2 * Math.PI * u) / (2 * Math.PI); x += (x1 - x) * s; f += (f1 - f) * s; h = u < 1 ? up * Math.sin(Math.PI * u ** .8) : 0; }
    return nF(side, r3(x), r3(h), r3(-(f - come(t))));
  };
  const fL = tread('L', [[.10, come(-8) + .36], [-1, 8, .10, come(8) + .36], [15, 24, .12, come(24) + .36], [31, 41, .165, .07, .09]]), fR = tread('R', [[-.10, come(0) + .36], [7, 16, -.10, come(16) + .36], [23, 32, -.12, come(32) + .36], [41, 50, -.155, .15, .06]]);
  const walk = Array.from({length: STOP + 1}, (_, t) => {
    const k = 1 - soft((t - 36) / 14), a = Math.PI * phase(t), c = Math.cos(a), s = Math.sin(a);              // c = 1: the left foot has just come down in front of her
    return KF(t, {fL: fL(t), fR: fR(t), pos: mix(EASY.pos, nP(.012 * s, -.05 - .014 * Math.cos(2 * a - .7), .01), k), rot: mix(EASY.rot, [-3, 5 * c, 1.2 * s], k), tor: mix(EASY.tor, [-4, -7 * c, -3], k),
      head: mix([0, -4, 1], [5, -4 + 2 * c, 0], k), aL: mix(EASY.aL, [11 - 7 * c, 3, .94], k)}, 'l');
  });
  const R = RING, HOLDS = {pR: [.8, -.2, .3], aR: [128, 32, .9]};
  const breath = [[60, .05, .055], [84, .042, .052], [112, .05, .058], [140, .043, .053], [170, .05, .058], [200, .042, .052], [232, .05, .058], [262, .043, .053], [294, .05, .058], [324, .042, .052], [356, .05, .058], [386, .043, .053], [418, .05, .058], [448, .042, .052], [480, .05, .058], [512, .043, .053],
    [544, .05, .058], [576, .042, .052], [608, .05, .058], [640, .043, .053], [668, .05, .058]].map(([t, x, z], i) => [t, nP(x, i % 2 ? -.008 : -.012, z)]);
  const e = [
    walk,
    row('pos', ...breath, [R - 2, nP(.045, -.01, .055)], [R + 4, nP(.03, -.07, .10)], [R + 14, nP(.035, -.055, .09)], [R + 34, nP(.045, -.02, .06)], [760, nP(.045, -.01, .055)]),
    row('tor', [58, [-1, 1, -5]], [84, [-3, 2, -5]], [140, [-1.6, 1, -5]], [220, [-3.4, 2, -4.8]], [300, [-1.6, 1, -5]], [380, [-3.4, 2, -5]], [460, [-1.8, 1, -5]], [540, [-3.4, 1, -5]], [620, [-1.8, 1, -5]], [R - 4, [-3, 1, -5]], [R + 4, [-13, 5, -2]], [R + 15, [-11, 4, -3]], [R + 36, [-5, 2, -4]]),
    row('head', [56, [1, -4, 1]], [90, [1, -4, 1]], [300, [-1, -3, 1]], [519, [0, -4, 1]], [536, [0, -16, 1]], [560, [0, -5, 1]], [R - 8, [0, -4, 1]], [R - 1, [-15, -2, 1]], [R + 8, [-13, 4, 2]], [R + 14, [-10, 2, 2]], [R + 28, [3, -4, 1]]),
    row('aL', [62, [12, 4, .94]], [R - 2, [10, 3, .95]], [R + 5, [36, -18, .68]], [R + 40, [28, -14, .72]]),
    row('pL', [R - 2, EASY.pL], [R + 5, [.35, -.5, .8]]),
    // the right hand leaves the scabbard and goes up to the brim
    [KF(R - 3, {hsR: 1, bwR: 0, aR: EASY.aR, pR: EASY.pR, hatT: [0, 0, 0]}), KF(R + 1, {hsR: 0, aR: [40, 30, .8], pR: HOLDS.pR}), KF(R + 7, {bwR: 1, bzR: 30, aR: HOLDS.aR, hatT: [-7, 4, .02]}), KF(R + 20, {hatT: [-5, 3, .02]}), KF(R + 34, {hatT: [-1, 1, .01]}), KF(R + 4, {hR: 'brim'})],
  ];
  // ---- e2: she looks at him, one nod 4-14, her eyes stay on him; from 16 on she is petals (scene_e.py) ----
  const TO_HIM = {...EASY, rot: [0, -15, 2.7], tor: [-3, -19, -4], head: [0, -42, 2]};
  const e2 = [
    row('pos', [8, nP(.044, -.016, .056)], [20, EASY.pos]), row('tor', [2, TO_HIM.tor], [8, [-6, -19, -4]], [17, TO_HIM.tor]), row('head', [3, TO_HIM.head], [8, [-13, -42, 2]], [15, [1, -42, 2]]),
  ];
  return [one('op_e', {...EASY, ...walk[0][1]}, ...e), one('op_e2', TO_HIM, ...e2)];
};
