// The player's figure in the first half of scene b (tools/story/scene_b1.py): pulled out of the crack by the hand, a bad landing, two nods, up on 홍련's hand; the name; the eyes that follow
// her round; the fingertips on the hairpin. Written in the scene's own ticks (the clip begins at T0), with the helpers of 홍련's clip, whose way and hands it needs.
import {T0, B1, Rows, along, beside, gaze, way} from '../../scarlet_op_b1.mjs';

export default ({PLAY_EASY, REST, HIP_Y, SK, A, q, mul, rot, add, mix, groundHip}, LEN) => {
  const E = PLAY_EASY, at = (yaw, out, ahead) => beside({p: [0, 0, 0], yaw}, out, ahead);
  const PROP = [.79, .11, -.7];                                  // where the right hand holds the body up as long as it sits
  const s = new Rows({root: [.2, 4.6, -1.7], hip: [0, 0, 0], rot: [-16, -8, 0], tor: [-8, 0, 0], head: [0, 0, 0], look: [0, 2.6, 1.6], fR: [.28, 0, .02], fL: [0, 0, -.1], kR: E.kR, kL: E.kL, lR: [30, 0, 4, 55], lL: [-8, 0, -4, 35], lfR: 1, lfL: 1,
    aR: [50, 0, -50, 30], aL: [60, 0, 20, 20], hR: PROP, hL: B1.fall[0].slice(1), wR: 0, wL: 1, pR: [.5, -.4, -.8], pL: [-.5, -.4, -.8], br: 0, seat: 0, on: [.2, .33, -.27], won: 0, eyes: 1});
  // standing with the body turned `yaw`: there is no ankle, a sole only lies flat under an upright shin, so the hips stay a little behind the feet
  const LOW = .003, stand = yaw => ({L: at(yaw, .13, .058), R: at(yaw, -.135, .058)});
  const step = (side, t0, t1, spot, lift = .06) => s.mv(t0, t1, {['f' + side]: spot}, 'c', lift);

  // ---- 58-100 out of the crack behind her, let go in the air; the feet touch two ticks after hers, the knees give: down over the right hip, the hand catches it, the left leg flies up.
  // (The sword lies across the back, its point out to the left: a body tipped to its right keeps it off the ground.)
  for (let t = 61; t <= 76; t++) { const u = (t - 60) / 16; s.at(t, {root: [.2 - .06 * u, 4.6 * (1 - u * u), -.12 - 1.58 * (1 - u) ** 2.45]}, 'l'); }
  for (const [t, ...p] of B1.fall) s.at(t, {hL: p}, 'l');
  s.at(65, {rot: [-10, -8, 0]}).at(66, {lR: [46, 0, 4, 62], lL: [10, 0, -4, 52]}).at(72, {lR: [30, 0, 4, 34], lL: [24, 0, -4, 30]}).at(76, {lR: [16, 0, 3, 20], lL: [20, 0, -3, 24]});
  s.at(70, {rot: [4, -6, 0], wL: 1}).at(73, {wL: 0, aL: [96, 0, 20, 22]}).at(64, {aR: [60, 0, -56, 30]}).at(73, {aR: [84, 0, -78, 18]});
  s.at(74, {lfR: 1, lfL: 1}).at(76, {lfR: 0, lfL: 0, rot: [12, -4, 0], tor: [-14, 0, 0]}, 'l');
  s.at(76, {hip: [0, -.03, 0]}).at(78, {hip: [0, -.2, 0], root: [.16, 0, -.2]}, 'l').at(80, {hip: [0, -.45, 0], root: [.2, 0, -.37]}, 'l').at(82, {hip: [0, -.62, 0], root: [.22, 0, -.5]}, 'l').at(80, {seat: 0}).at(82, {seat: 1});
  s.at(78, {rot: [12, -4, 6], tor: [-16, 0, 4]}).at(80, {rot: [14, -5, 14], tor: [-20, 0, 8]}).at(82, {rot: [18, -6, 18]}).at(85, {rot: [22, -6, 19], tor: [-9, 0, 9]}).at(94, {rot: [12, -5, 13], tor: [-10, 0, 9]}).at(103, {rot: [11, -4, 13], tor: [-13, 0, 9]});
  s.at(78, {aR: [30, 0, -70, 20], aL: [78, 0, 14, 22]}).hold(78, 'wR').at(78, {hR: PROP}).at(82, {wR: 1}, 'l').at(85, {aL: [112, 0, 16, 14]}).at(95, {aL: [40, 0, 14, 44]});
  s.hold(80, 'fR', 'fL').at(85, {fR: [.27, .16, .22], fL: [-.04, .3, .06]}).at(91, {fR: [.27, 0, .2], fL: [-.1, 0, -.1]}, 'c');
  s.hold(78, 'kR', 'kL').at(84, {kR: [.25, 1, .3], kL: [-.2, 1, .3]});
  s.at(66, {look: [0, .4, 1.4]}).at(76, {look: [0, 1, 1.8]}).at(84, {look: [0, 1.6, 1.6]}).at(93, {look: [.1, .2, .5]});
  // ---- 94-140 dazed: the left hand on the brow, a shake of the head; then up to the voice, the hand down on the knee ----
  s.hold(95, 'wL', 'won').at(95, {hL: [-.2, .8, 0]}).at(106, {won: 1, wL: 1, pL: [-.25, -1, .35]});
  s.at(102, {look: [.1, .15, .6]}).at(107, {look: [.42, .2, .6]}).at(112, {look: [-.2, .2, .6]}).at(117, {look: [.24, .2, .6]}).at(121, {look: [.06, .2, .7]});
  s.at(127, {look: [.06, .5, .9]}).at(136, {look: [.06, 1.7, 1.15]}).hold(124, 'won', 'hL').at(124, {hL: [-.135, .505, -.19]}).at(137, {won: 0});
  s.at(124, {tor: [-13, 0, 9], rot: [11, -4, 13]}).at(138, {tor: [-5, 2, 9], rot: [9, -3, 12]});
  // ---- 150-250 her hand; her face; two nods; her own hand goes out to it ----
  s.hold(152, 'look').at(166, {look: [.05, .95, .4]}).at(176, {look: [.05, .95, .4]}).at(188, {look: [.06, 1.5, .55]}).at(250, {look: [.06, 1.5, .55]});
  for (const [t, x] of [[197, 0], [202, -18], [209, 1], [213, 1], [218, -17], [226, 0]]) s.at(t, {head: [x, 0, 0]});
  s.hold(224, 'tor', 'rot', 'hR').at(238, {hR: [.24, .62, -.02], tor: [-20, -12, 0], rot: [6, -3, 2], pR: [.6, -.7, -.2]}).at(248, {hR: B1.pull[0].slice(1)});
  // ---- 250-300 up: she gathers herself, the arm takes the load, the hips come over the feet, a small step to find her balance ----
  for (const [t, ...p] of B1.pull) s.at(t, {hR: p});
  s.at(230, {root: [.13, 0, -.55]}).at(248, {root: [.11, 0, -.5]}).at(257, {root: [.09, 0, -.49]}).at(262, {root: [.08, 0, -.44]}).at(266, {root: [.07, 0, -.33]}).at(270, {root: [.05, 0, -.18]}).at(275, {root: [.03, 0, -.03]}).at(280, {root: [.02, 0, .04]}).at(287, {root: [.01, 0, .02]}).at(297, {root: [0, 0, 0]});
  s.hold(255, 'hip', 'seat').at(259, {seat: 0, hip: [0, -.58, 0]}).at(262, {hip: [0, -.51, 0]}).at(266, {hip: [0, -.34, 0]}).at(270, {hip: [0, -.17, 0]}).at(275, {hip: [0, -.05, 0]}).at(280, {hip: [0, -.008, 0]}).at(286, {hip: [0, -.016, 0]}).at(297, {hip: [.012, LOW, 0]});
  s.at(248, {rot: [5, 0, 0], tor: [-25, -18, 0]}).at(257, {rot: [2, 0, 0], tor: [-24, -20, 0]}).at(265, {rot: [-4, 0, 0], tor: [-20, -22, 0]}).at(272, {rot: [-3, 2, 0], tor: [-11, -24, 0]}).at(280, {rot: [0, 3, 0], tor: [0, -24, 0]}).at(286, {rot: [0, 4, 0], tor: [-3, -20, 0]}).at(297, {rot: E.rot, tor: E.tor});
  step('R', 246, 253, [.15, 0, -.08], .04); step('L', 254, 259, [-.12, 0, 0], .03); step('L', 274, 281, stand(5).L); step('R', 283, 290, stand(5).R);
  s.hold(250, 'kR', 'kL').at(262, {kR: E.kR, kL: E.kL}); s.hold(254, 'hL', 'wL').at(266, {wL: 0, aL: [6, 0, 34, 34]}).at(276, {aL: [22, 0, 26, 26]}).at(290, {aL: E.aL});
  s.at(262, {look: [.06, 1.55, .6]}).at(276, {look: [.06, 1.72, .95]});
  s.hold(287, 'wR').at(299, {wR: 0, aR: [14, 0, -10, 20]}).at(310, {aR: E.aR});
  // ---- 300-440 her bow is answered with a nod; the name, the hand on the chest ----
  s.at(300, {look: [.02, 1.7, 1.2]}).at(326, {look: [.02, 1.6, 1.1]}).at(345, {look: [.02, 1.7, 1.2]});
  s.hold(330, 'head', 'tor').at(337, {head: [-12, 0, 0], tor: [-5, 0, 0]}).at(349, {head: [0, 0, 0], tor: E.tor});
  s.hold(376, 'hR', 'wR', 'pR').at(376, {hR: [.3, 1, .3]}).at(389, {wR: 1, hR: [.03, 1.2, .25], pR: [.8, -.7, -.1]}).at(424, {hR: [.03, 1.2, .25], wR: 1}).at(440, {wR: 0, hR: [.3, .95, .3]});
  s.hold(378, 'head', 'tor').at(394, {tor: [-2, -4, 0]}).at(402, {head: [-8, 0, 0]}).at(412, {head: [0, 0, 0]}).at(424, {tor: [-2, -4, 0]}).at(438, {tor: E.tor});
  // ---- 440-540 she listens: the weight goes over, the chin comes up at 'a name I seem to know' ----
  s.hold(462, 'hip', 'rot').at(480, {hip: [.028, .008, 0], rot: [0, 6, -1.6]}).at(492, {head: [0, 0, 0]}).at(501, {head: [5, 0, 4]}).at(520, {head: [5, 0, 4]}).at(531, {head: [0, 0, 0]});
  s.at(520, {hip: [.028, .008, 0], rot: [0, 6, -1.6]}).at(536, {hip: [.012, LOW, 0], rot: E.rot});
  // ---- 540-648 the eyes go with her, then the shoulders, then the feet: she is behind the right shoulder now ----
  s.hold(540, 'look'); for (let t = 542; t <= 612; t += 2) { const {p} = way(t); s.at(t, {look: [p[0], 1.68, p[2]]}, 'l'); }
  s.hold(556, 'tor').at(584, {tor: [-1, 26, 0]}); s.hold(570, 'rot', 'hip').at(592, {rot: [0, 40, 0], hip: [.01, LOW, 0]});
  step('R', 571, 579, stand(40).R); step('L', 582, 590, stand(40).L);
  // ---- 632-700 'fell?': the head comes back, then the feet; the eyes on the ground, thinking; then round to the other shoulder, where she turns up ----
  s.at(632, {look: [way(620).p[0], 1.68, way(620).p[2]], tor: [-1, 26, 0]}).at(646, {look: [.9, 1.2, 1.3]}).at(657, {look: [-.15, 1.12, 1.5]}).at(674, {look: [-.25, 1.18, 1.5]}).at(685, {look: [-.9, 1.55, 1]}).at(700, {look: [-1.4, 1.66, -.9]});
  s.at(638, {rot: [0, 40, 0], hip: [.01, LOW, 0]}).at(664, {rot: [0, -4, 0], hip: [.012, LOW, 0]}).at(654, {tor: [-3, 6, 0]}).at(674, {tor: [-3, 0, 0]}).at(692, {tor: [-1, -20, 0]});
  step('L', 642, 650, stand(-4).L); step('R', 653, 661, stand(-4).R);
  // ---- 706-832 the hairpin: she turns the back of the head to the finger, the eyes try to follow it ----
  s.at(728, {look: [-1.4, 1.66, -.9], tor: [-1, -20, 0]}).at(744, {look: [-1.1, 1.72, 1.25], tor: [-1, -6, 0]}).at(770, {look: [-1.1, 1.72, 1.25]}).at(782, {look: [-1.2, 1.95, 1.1]}).at(806, {look: [-1.2, 1.95, 1.1]});
  // ---- 830-900 the fingertips on the pin; at rest again ----
  const HANGS = [.416, .826, .21];                               // the right hand at rest: from there it goes round the shoulder's outside, up to the pin, and back
  s.at(820, {hR: HANGS, on: [-.29, .38, .36]}).hold(820, 'wR').at(822, {wR: 1}, 'l').at(822, {hR: HANGS, pR: [.6, -.7, -.2]}).at(831, {hR: [.64, 1.16, .2]}).at(839, {hR: [.6, 1.66, .06], pR: [.9, -.3, .1]}).at(850, {hR: [.42, 1.88, -.1]});
  s.hold(836, 'won').at(850, {won: 1, on: [-.29, .38, .36]}).at(860, {on: [-.33, .44, .42]}).at(866, {on: [-.33, .44, .42], won: 1, hR: [.42, 1.88, -.1], pR: [.9, -.3, .1]});
  s.at(876, {won: 0, hR: [.6, 1.5, .1]}).at(883, {hR: [.6, 1.1, .16], pR: [.6, -.7, -.2]}).at(891, {hR: [.456, .82, .104], wR: 1}).at(893, {wR: 0, aR: E.aR}, 'l');
  s.at(830, {look: [-1.1, 1.7, 1.25], tor: [-1, -6, 0]}).at(846, {look: [-1.2, 1.55, .9], head: [0, 0, 5]}).at(862, {look: [-1.4, 1.66, -.2], head: [0, 0, 5]}).at(880, {look: [-1.2, 1.66, .6], head: [0, 0, 0]}).at(897, {look: [-.1, 1.7, 3]}).hold(884, 'eyes').at(898, {eyes: 0});
  s.at(868, {tor: [-1, -8, 0]}).at(890, {tor: E.tor}).at(868, {rot: [0, -4, 0], hip: [.012, LOW, 0]}).at(890, {rot: E.rot, hip: E.hip});
  step('L', 872, 879, E.fL, .04); step('R', 880, 887, E.fR, .04);
  s.at(120, {br: 0}).at(140, {br: 1});

  const build = tr => {
    for (let t = T0; t <= T0 + LEN.op_b1; t++) {
      const {look, eyes, seat, on, won, ...c} = s.get(t);
      if (seat > 0) c.hip = [c.hip[0], c.hip[1] + (groundHip({...REST, ...c}) + .012 - c.hip[1]) * seat, c.hip[2]];
      const body = mul(q(c.rot), q(c.tor)), neck = add(add(add(A(c.root), [0, HIP_Y, 0]), rot(q([0, c.rot[1], 0]), A(c.hip))), rot(body, [0, SK.neck, 0]));
      c.head = mix(E.head, add(gaze(body, neck, A(look)), c.head), eyes);
      if (won > 0) { const h = on[0] > 0 ? 'hL' : 'hR'; c[h] = mix(c[h], A(add(neck, rot(mul(body, q(c.head)), on))), won); }
      tr.at(t - T0, c, 'l');
    }
  };
  return {op_b1: {build, back: 0, cuts: [], slides: [[74 - T0, 92 - T0]], steps: [], handback: [LEN.op_b1], far: true, slow: null}};
};
