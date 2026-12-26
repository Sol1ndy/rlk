// 홍련 before the gate and in 일심정토: op_d, op_d2 (scene d), op_g (into the vortex), op_e, op_e2 (the entrance): tools/story/scene_{d,g,e}.py. Flow clips: every channel has its own row of keys.
// Where she walks the scene moves her body along the way that stands here too (come, off): her soles are given in the world and stay where they come down.
import {ways} from './scarlet_op_walk.mjs';
export default (KIT, LEN) => {
  const {BASE, nF, nH, nP} = KIT, {KF, merge, EASY, GOING, stride} = ways(KIT);
  const one = (name, from, ...layers) => ({name, keys: merge([[KF(0, from)], ...layers, [KF(LEN[name], {})]]), base: BASE, flow: true, denseKeys: [], blend: 1, frame: 'clip', soles: 'floor'});          // blend 1: each of them begins under a cut (engine.py)
  const r3 = x => +x.toFixed(3), soft = u => { u = Math.max(0, Math.min(1, u)); return u * u * (3 - 2 * u); }, mix = (a, b, u) => a.map((x, i) => r3(x + (b[i] - x) * u));
  // the soles of a walk along way(t) (how far ahead of her clip's place she is): a side = [[how far out, ahead, where it stands first], [t0, t1, out, ahead, height] of every step]
  const tread = (way, side, [first, ...steps]) => t => {
    let [x, f] = first, h = 0;
    for (const [t0, t1, x1, f1, up = .11] of steps) { if (t <= t0) break; const u = Math.min(1, (t - t0) / (t1 - t0)), s = u - .75 * Math.sin(2 * Math.PI * u) / (2 * Math.PI); x += (x1 - x) * s; f += (f1 - f) * s; h = u < 1 ? up * Math.sin(Math.PI * u ** .8) : 0; }
    return nF(side, r3(x), r3(h), r3(-(f - way(t))));
  };

  // ---- d: the last three steps up to her place (0-26, the way of scene_d.py: COME), 「여길세」 28, a look at him 46-120, the lightning at the wrist 154-160 and the right hand closing over it, the gate again 176 ----
  const come = t => t < 12 ? -1.9 + .1 * t : t < 26 ? -.7 + .1 * (t - 12) - .05 * (t - 12) ** 2 / 14 : 0;
  const L = tread(come, 'L', [[.10, -1.56], [5, 17, .165, .07]]), Rr = tread(come, 'R', [[-.10, -2.20], [0, 8, -.10, -.80], [14, 26, -.155, .15]]);
  const arrive = T => Array.from({length: 27}, (_, t) => {                                                          // from tick T on
    const k = 1 - soft((t - 14) / 12), c = Math.cos(Math.PI * t / 8.7), s = Math.sin(Math.PI * t / 8.7);          // c = 1: the left foot has just come down in front of her
    return KF(T + t, {fL: L(t), fR: Rr(t), pos: mix(EASY.pos, nP(.012 * s, -.05 - .014 * Math.cos(2 * Math.PI * (t - 1) / 8.7), .01), k), rot: mix(EASY.rot, [-3, 5 * c, 1.2 * s], k), tor: mix(EASY.tor, [-4, -7 * c, -3], k),
      head: mix([5, -5, 1], [5, -4 + 2 * c, 0], k), aL: mix(EASY.aL, [11 - 7 * c, 3, .94], k)}, 'l');
  });
  const WRIST = {plL: nH(.15, 1.11, -.31), plR: nH(.09, 1.16, -.32)}, ARMS = {pL: [1, -.5, .35], pR: [1, -.5, .2]};       // the left forearm across before her, as one looks at a watch
  // the right hand between the scabbard's throat (0) and the left wrist (1), over the hilt in a low arc and round her body. As long as it holds the scabbard by half (hsR .5) the scabbard hangs still (an arm that has let go
  // pushes it aside: scarlet_pose.mjs, scabArm): the place that hsR takes back is laid on top
  const THROAT = nH(-.28, .847, -.028);
  const over = (t0, t1, a, b, to = WRIST.plR) => Array.from({length: t1 - t0 + 1}, (_, i) => {
    const u = a + (b - a) * soft(i / (t1 - t0)), at = THROAT.map((x, k) => x + (to[k] - x) * u + [0, .10, -.10][k] * Math.sin(Math.PI * u)), held = u < .55;
    return KF(t0 + i, u < 1e-6 ? {hsR: 1, plwR: 0, plR: at.map(r3)} : {hsR: held ? .5 : 0, plwR: 1, plR: at.map((x, k) => r3(held ? 2 * x - THROAT[k] : x))}, 'l');
  });
  const COME = {...EASY, ...arrive(0)[0][1]};
  const d = [
    arrive(0),
    [KF(26, {pos: EASY.pos}), KF(31, {pos: nP(.05, -.022, .058)}), KF(42, {pos: nP(.045, -.008, .055)}), KF(70, {pos: nP(.05, -.01, .058)}), KF(100, {pos: nP(.04, -.008, .052)}), KF(140, {pos: nP(.045, -.008, .055)}), KF(166, {pos: nP(.045, -.02, .058)}), KF(190, {pos: EASY.pos})],
    [KF(26, {rot: EASY.rot}), KF(44, {rot: EASY.rot}), KF(56, {rot: [0, -12, 2.8]}), KF(118, {rot: [0, -11, 2.6]}), KF(134, {rot: [0, -5, 2.4]}), KF(200, {rot: [0, -6, 2.5]})],
    [KF(26, {tor: EASY.tor}), KF(36, {tor: [-1, 1, -5]}), KF(45, {tor: [-2, 0, -5]}), KF(59, {tor: [-3, -16, -4]}), KF(88, {tor: [-1.6, -17, -4.4]}), KF(118, {tor: [-3.4, -15, -4]}), KF(136, {tor: [-4, 0, -4]}), KF(152, {tor: [-6, -3, -3]}), KF(168, {tor: [-7, -4, -2]}), KF(186, {tor: [-3, -1, -4]})],
    [KF(26, {head: [5, -5, 1]}), KF(38, {head: [11, -5, 1]}), KF(46, {head: [9, -5, 1]}), KF(60, {head: [-1, -46, 2]}), KF(92, {head: [1, -48, 1]}), KF(118, {head: [0, -46, 2]}), KF(134, {head: [2, -6, 1]}), KF(142, {head: [1, -4, 1]}), KF(154, {head: [-17, -9, 2]}), KF(168, {head: [-20, -10, 3]}),
      KF(174, {head: [-18, -9, 3]}), KF(186, {head: [4, -5, 1]})],
    [KF(26, {aL: EASY.aL}), KF(40, {aL: [12, 4, .94]}), KF(70, {aL: [9, 3, .95]}), KF(136, {aL: [11, 3, .94]}), KF(140, {plwL: 0, plL: WRIST.plL}), KF(153, {plwL: 1, pL: ARMS.pL})],
    // the wrist jerks under the flickers; then the hand closes over it and presses it down
    [KF(153, {plL: WRIST.plL}, 'l'), KF(155, {plL: nH(.165, 1.13, -.30)}, 'l'), KF(156, {plL: nH(.146, 1.105, -.31)}, 'l'), KF(158, {plL: nH(.16, 1.125, -.305)}, 'l'), KF(160, {plL: WRIST.plL}, 'l'), KF(169, {plL: nH(.15, 1.06, -.30)}), KF(200, {plL: nH(.15, 1.05, -.30)})],
    [KF(155, {pR: EASY.pR}), KF(164, {pR: ARMS.pR})], over(156, 166, 0, 1), [KF(169, {plR: nH(.09, 1.11, -.31)}), KF(200, {plR: nH(.09, 1.10, -.31)})],
  ];
  // ---- d2: from there; the hand goes back to the scabbard 0-14; she turns to him, feet and all, 2-18: 「... 마음 단단히 먹게」 6, a nod 38-52, the gate again 58-76: op_stand's pose ----
  const HELD = {...EASY, rot: [0, -6, 2.5], tor: [-3, -1, -4], head: [4, -5, 1], plL: nH(.15, 1.05, -.30), plwL: 1, plR: nH(.09, 1.10, -.31), plwR: 1, hsR: 0, ...ARMS};
  // where her feet stand when she faces him: as far before the hip joints as in op_stand, the toes round with the hips; the free foot first, then the one that has the weight
  const TO = {fL: nF('L', .23, 0, .03), kL: [.42, 0, -.9], fR: nF('R', -.05, 0, -.215), kR: [-.1, 0, -1]}, lift = (a, b, h) => a.map((x, i) => r3((x + b[i]) / 2 + (i === 1 ? h : 0)));
  const d2 = [
    [KF(3, {pR: HELD.pR}), KF(12, {pR: EASY.pR})], over(2, 13, 1, 0, HELD.plR),
    [KF(3, {plwL: 1, pL: HELD.pL}), KF(18, {plwL: 0, aL: [16, 4, .92], pL: EASY.pL}), KF(34, {aL: EASY.aL})],
    [KF(2, {rot: HELD.rot}), KF(17, {rot: [0, -34, 2.6]}), KF(57, {rot: [0, -33, 2.6]}), KF(75, {rot: EASY.rot})],
    [KF(2, {fR: EASY.fR, kR: EASY.kR}), KF(6, {fR: lift(EASY.fR, TO.fR, .05)}), KF(10, {fR: TO.fR, kR: TO.kR}), KF(67, {fR: TO.fR, kR: TO.kR}), KF(71, {fR: lift(EASY.fR, TO.fR, .05)}), KF(75, {fR: EASY.fR, kR: EASY.kR})],
    [KF(10, {fL: EASY.fL, kL: EASY.kL}), KF(14, {fL: lift(EASY.fL, TO.fL, .05)}), KF(18, {fL: TO.fL, kL: TO.kL}), KF(58, {fL: TO.fL, kL: TO.kL}), KF(62, {fL: lift(EASY.fL, TO.fL, .05)}), KF(66, {fL: EASY.fL, kL: EASY.kL})],
    [KF(3, {tor: HELD.tor}), KF(20, {tor: [-3, -19, -4]}), KF(40, {tor: [-5, -19, -4]}), KF(60, {tor: [-3, -18, -4]}), KF(76, {tor: EASY.tor})],
    [KF(4, {head: HELD.head}), KF(17, {head: [2, -50, 2]}), KF(38, {head: [3, -51, 2]}), KF(44, {head: [-8, -50, 2]}), KF(52, {head: [2, -50, 2]}), KF(60, {head: [2, -48, 2]}), KF(75, {head: EASY.head})],
    [KF(18, {pos: nP(.055, .006, -.002)}), KF(38, {pos: nP(.045, -.002, .004)}), KF(57, {pos: nP(.055, .006, 0)}), KF(76, {pos: EASY.pos})],
  ];
  // ---- g: on into the vortex (0.15 b a tick: scene_g.py), under way already; her eyes come from him to what lies ahead ----
  const on = stride({T: 12, v: .15, stand: 4.6, reach: .34, wide: .09, air: [[.18, -.46, .11], [.44, -.17, .18], [.72, .22, .13], [.9, .37, .04]], hip: -.048, bob: .014, sway: .014, lean: -2, chest: -3, turn: 5, twist: 8, arm: [11, 8, 3, .94]});
  const g = Array.from({length: LEN.op_g + 1}, (_, t) => { const p = on(t + 10), k = 1 - soft((t - 5) / 13); return KF(t, {...p, head: [r3(p.head[0] + 5), r3(p.head[1] - 40 * k), 0]}, 'l'); });
  // ---- e: the same three steps 6-32, the voice at 28: her head comes up to 라이덴, the weight settles ----
  const e = [
    arrive(6),
    [KF(32, {pos: EASY.pos}), KF(37, {pos: nP(.05, -.022, .058)}), KF(50, {pos: nP(.045, -.008, .055)}), KF(84, {pos: nP(.05, -.01, .058)}), KF(114, {pos: nP(.04, -.008, .052)}), KF(140, {pos: EASY.pos})],
    [KF(32, {tor: EASY.tor}), KF(42, {tor: [-1, 0, -5]}), KF(56, {tor: [-3, 1, -5]})],
    [KF(32, {head: [5, -5, 1]}), KF(35, {head: [5, -5, 1]}), KF(44, {head: [-1, -4, 1]}), KF(56, {head: [0, -4, 1]})],
    [KF(32, {aL: EASY.aL}), KF(48, {aL: [12, 4, .94]}), KF(70, {aL: [9, 3, .95]})],
  ];
  // ---- e2: she looks at him (not seen before 64), one nod 67-79, her eyes stay on him; from 80 on she is petals (scene_e.py) ----
  const TO_HIM = {...EASY, rot: [0, -15, 2.7], tor: [-3, -19, -4], head: [0, -42, 2]};
  const e2 = [
    [KF(30, {pos: nP(.05, -.01, .058)}), KF(60, {pos: nP(.042, -.008, .053)}), KF(72, {pos: nP(.044, -.016, .056)}), KF(84, {pos: EASY.pos})],
    [KF(66, {tor: TO_HIM.tor}), KF(72, {tor: [-6, -19, -4]}), KF(81, {tor: TO_HIM.tor})],
    [KF(67, {head: TO_HIM.head}), KF(72, {head: [-13, -42, 2]}), KF(80, {head: [1, -42, 2]})],
  ];
  return [one('op_d', COME, ...d), one('op_d2', HELD, ...d2), one('op_g', {...GOING, ...g[0][1]}, g), one('op_e', COME, ...e), one('op_e2', TO_HIM, ...e2)];
};
