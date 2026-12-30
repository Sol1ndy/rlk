// The player's figure in the farewell before the gate (tools/story/scene_i.py): out of the vortex, over the stones, and turned to 홍련; the hand that waves her thanks aside; the eyes on her sword; a hand
// lifted when she goes. op_i2 is the end of the scene, where a skip lands: the vortex goes out behind him and he turns round to the road. The ticks of op_i are the scene's (it begins with BEGIN.av), the spots the world's; his place
// (and the stage) is where he stands from 87 on, turned south, on the bed of the water: a stone is STEP higher.
import {gaze} from '../../scarlet_op_b1.mjs';
import {Rows, HIM, HER, FALLS, BEGIN, STAND, STEP, FLOOR, beside, foot, gait, phase, under} from '../../scarlet_op_i.mjs';

export default ({REST, PLAY_EASY, HIP_Y, SK, A, q, mul, rot, add, mix, step}, LEN) => {
  const E = PLAY_EASY, [X0, Z0] = HIM(STAND), DEG = Math.PI / 180, smooth = u => u * u * (3 - 2 * u), st = ([x, y, z]) => [X0 - x, y, z - Z0], w = (x, y, z) => st([x, y - FLOOR, z]);
  const her = (t, up = 1.62) => { const [x, z] = HER(t || STAND); return st([x, up + STEP, z]); }, GATE = w(890.5, 204.6, 102.5);

  const knees = deg => { const a = deg * DEG, k = r => [r * Math.cos(a) + Math.sin(a), 0, -r * Math.sin(a) + Math.cos(a)]; return {kR: k(.06), kL: k(-.06)}; };      // the knees point where the hips do (the poles are the stage's)

  // the foot that is left behind comes off the floor when the leg is stretched: its target stays within the leg's reach
  const trail = (c, foot, m) => { const J = add(add(add(A(c.root), [0, HIP_Y, 0]), rot(q([0, c.rot[1], 0]), A(c.hip))), rot(q(c.rot), [m, 0, 0])), d = add(A(foot), J.map(v => -v)), l = Math.hypot(...d); return l > REACH ? A(add(J, d.map(v => v * REACH / l))) : foot; }, REACH = SK.thigh + SK.shin - .004;

  const op_i = tr => {
    const s = new Rows({hip: [0, 0, 0], rot: [-3, 0, 0], tor: [-4, 0, 0], head: [0, 0, 0], look: w(890.4, 202, 118), aR: E.aR, aL: E.aL, hR: [.42, .85, .2], wR: 0, pR: [.6, -.6, -.4], strut: 1, br: 0});
    // ---- the feet: out of the vortex, round to her; half a step back from her sword; round after her when she goes past him
    const g = gait(HIM, FALLS.av[0], 'L'), P = 112, S = 1042, at = (t, out, ahead) => beside(HIM(t), out, ahead);
    const L = foot(at(27, .1, 0), [...g.L, [88, 95, at(100, .13, .03), .06], [101, 108, at(P, .13, .05), .05], [558, 565, at(P, .15, .0), .04], [742, 749, at(P, .13, .05), .04], [1027, 1035, at(1036, .13, .03), .06], [1040, 1047, at(S, .13, .05), .05]]);
    const R = foot(at(27, -.1, -.35), [...g.R, [94, 102, at(P, -.14, -.04), .06], [335, 342, at(P, -.16, -.13), .05], [402, 409, at(P, -.14, -.04), .05], [807, 813, at(P, -.17, -.24), .05], [947, 955, at(P, -.14, -.04), .05], [1018, 1027, at(1030, -.14, 0), .06], [1034, 1041, at(S, -.14, -.04), .05]]);
    const up = under(L, R), ph = phase(FALLS.av[0]);
    // ---- 28-112 the breath goes out; he looks round for her and turns
    s.at(72, {strut: 1, look: w(890.4, 202, 118)}).at(81, {look: w(892.6, 202.1, 111.9)}).at(88, {strut: 0}).at(90, {look: w(892.6, 202.35, 110.1)}).at(100, {look: her(100)}).at(78, {tor: [-4, 0, 0], rot: [-3, 0, 0], hip: [0, 0, 0], br: 0}).at(92, {tor: [2, 6, 0]}).at(106, {tor: [-5, -4, 0], rot: [0, 0, 0], hip: [.01, 0, .01], br: 1}).at(116, {tor: [-1, -4, 0], hip: E.hip});
    s.at(128, {head: [0, 0, 0]}).at(135, {head: [-10, 0, 0]}).at(146, {head: [0, 0, 0]});                                  // (her nod is answered)
    // ---- 169 her eyes go to the gate, his go after them; back
    s.hold(186, 'look', 'tor').at(201, {look: GATE, tor: [-1, -16, 0]}).hold(220, 'look', 'tor').at(236, {look: her(236), tor: [-1, -3, 0]}); s.hold(196, 'hip', 'rot').at(214, {hip: [-.03, -.008, 0], rot: [0, -3, 1.6]});
    // ---- 258 the hand that is free again; her bow: too much of it, a step back, the hands come up
    s.hold(270, 'look').at(282, {look: her(0, 1.24)}).hold(314, 'look').at(324, {look: her(0)}); s.hold(288, 'hip', 'rot', 'tor').at(300, {tor: [-6, -3, 0], hip: [0, -.008, .02], rot: [0, 0, 0]}).hold(330, 'hip', 'rot', 'tor', 'aL').at(344, {tor: [4, -3, 0], hip: [.02, -.012, -.05], rot: [2, 0, 0], aL: [26, 0, 14, 44]});
    s.at(338, {wR: 0, hR: [.40, .95, .30]}).at(350, {wR: 1, hR: [.30, 1.16, .40]}).at(340, {look: her(0)}).at(352, {look: her(0, 1.35)}).hold(362, 'look', 'aL').at(374, {look: her(0)}).at(378, {aL: E.aL});
    // ---- 381 「친구에 대한 호의로 생각해 줘」: he waves it aside, looks away, a shrug
    s.hold(376, 'hR', 'tor', 'hip', 'rot').at(385, {hR: [.18, 1.22, .50]}).at(392, {hR: [.56, 1.18, .44]}).at(396, {hR: [.58, 1.16, .43]}).at(402, {hR: [.24, 1.22, .50]}).at(409, {hR: [.62, 1.14, .42]}).at(418, {hR: [.60, 1.08, .36]}).at(430, {hR: [.45, .92, .2]}).hold(416, 'wR').at(434, {wR: 0});
    s.at(396, {tor: [-1, 4, 0], hip: [.03, -.006, 0], rot: [0, 4, -1.6]}).hold(386, 'look', 'head').at(399, {look: w(891.6, 201.9, 113.6), head: [0, 0, 4]}).hold(420, 'look', 'head').at(434, {look: her(0), head: [0, 0, 0]}).hold(446, 'head').at(454, {head: [2, 0, -6]}).at(468, {head: [1, 0, -5]}).hold(424, 'tor', 'aL').at(431, {tor: [3, 0, 0], aL: [10, 0, 18, 30]}).at(442, {tor: [-3, -2, 0], aL: E.aL});
    // ---- 474 she laughs: he breathes easier, the weight goes over; 612 she looks away, he watches her; her nod
    s.hold(488, 'head').at(500, {head: [0, 0, 0]}).hold(530, 'head').at(546, {head: [0, 0, 0]}); s.hold(550, 'hip', 'rot', 'tor').at(570, {hip: [-.03, -.008, .005], rot: [0, -4, 1.8], tor: [-1, 0, -1]}); s.hold(688, 'head').at(695, {head: [-9, 0, 0]}).at(706, {head: [0, 0, 0]});
    s.hold(738, 'hip', 'rot', 'tor').at(756, {hip: E.hip, rot: [0, 2, 0], tor: [-1, -2, 0]});
    // ---- 800 a click: his eyes go down to her sword, half a step back, the hand on its way to his own
    s.hold(800, 'look', 'hip', 'rot', 'tor', 'aL', 'head').at(805, {look: her(0, .95)}).at(813, {hip: [-.02, -.05, -.09], rot: [1, 10, 0], tor: [-7, -6, 0], aL: [26, 0, 14, 34]}).hold(822, 'look').at(829, {look: her(0)}); s.hold(806, 'hR').at(808, {hR: [.45, .95, .15], wR: 0}).at(818, {hR: [.56, 1.22, .20], wR: 1, pR: [.9, -.4, -.3]});
    s.hold(845, 'hR').at(868, {hR: [.55, 1.16, .22]}).hold(876, 'look').at(888, {look: GATE}).hold(898, 'look').at(912, {look: her(0)}).hold(926, 'look').at(930, {look: her(0, 1.0)}).hold(936, 'look').at(946, {look: her(0)});
    s.hold(888, 'hip', 'rot', 'tor', 'aL', 'hR', 'wR', 'pR').at(903, {hR: [.47, .9, .18]}).at(908, {wR: 0}).at(904, {aL: E.aL}).hold(932, 'hip', 'rot', 'tor').at(944, {tor: [3, -3, 0]}).at(958, {hip: E.hip, rot: [0, 2, 0], tor: [-3, -2, 0]}); s.hold(966, 'head').at(973, {head: [-8, 0, 0]}).at(984, {head: [0, 0, 0]});
    // ---- 1000 she goes past him: the eyes, the shoulders, the feet
    s.hold(1000, 'look'); for (let t = 1002; t <= 1056; t += 2) s.at(t, {look: her(t)}, 'l'); s.hold(1000, 'tor', 'hip', 'rot').at(1020, {tor: [-1, 14, 0]}).at(1044, {tor: [-1, 5, 0], hip: E.hip, rot: [0, 0, 0]});
    s.hold(1082, 'hip', 'rot').at(1100, {hip: [-.03, -.008, 0], rot: [0, -2, 1.7]}).hold(1104, 'head').at(1118, {head: [2, 0, 6]}).hold(1136, 'head').at(1152, {head: [0, 0, 0]}); s.hold(1168, 'hip', 'rot').at(1186, {hip: E.hip, rot: [0, 3, 0]}); s.hold(1208, 'head').at(1215, {head: [-9, 0, 0]}).at(1226, {head: [0, 0, 0]});
    // ---- 1241 「잘 있게」: a hand lifted; then only petals: his eyes go with them, to the north
    s.at(1262, {hR: [.44, 1.0, .22], pR: [.6, -.7, -.3]}).hold(1262, 'wR').at(1272, {wR: 1, hR: [.44, 1.42, .30]}).at(1278, {hR: [.50, 1.45, .28]}).at(1284, {hR: [.40, 1.45, .30]}).at(1290, {hR: [.48, 1.45, .28]}).at(1298, {hR: [.44, 1.42, .30]}).hold(1312, 'hR').at(1334, {hR: [.46, 1.12, .26]});
    s.hold(1312, 'look', 'tor').at(1317, {look: her(0 + 1312, 1.7)}).at(1327, {look: w(890.2, 202.9, 111.6)}).at(1334, {look: w(888.2, 203.3, 111.6), tor: [2, 6, 0]});

    for (let i = 0; i <= LEN.op_i; i++) {
      const t = BEGIN.av + i, {look, strut: W, br, hR, ...c} = s.get(t), [x, z, yaw] = HIM(t), p = ph(t), osc = (a, n = 1) => W * Math.cos(Math.PI * n * (p - a)), y = yaw * DEG;
      c.root = [...st([x, 0, z])]; c.root[1] = up(t);
      c.hip = [c.hip[0] + .018 * -osc(.5), c.hip[1] - W * .05 + .016 * osc(.5, 2), c.hip[2]];
      c.rot = [c.rot[0], c.rot[1] + yaw + 5 * osc(0), c.rot[2]]; c.tor = [c.tor[0], c.tor[1] - 9 * osc(.1), c.tor[2]];
      c.aL = [c.aL[0] - 15 * osc(.1), c.aL[1], c.aL[2], c.aL[3] + 5 * W]; c.aR = [c.aR[0] + 15 * osc(.1), c.aR[1], c.aR[2], c.aR[3] + 5 * W];
      c.fL = st(L(t)); c.fR = st(R(t)); c.br = br; Object.assign(c, knees(c.rot[1])); for (const [k, m] of [['fR', -SK.hipJ], ['fL', SK.hipJ]]) c[k] = trail(c, c[k], m);
      const [r, u, f] = hR; c.hR = [c.root[0] + r * Math.cos(y) + f * Math.sin(y), u + c.root[1], c.root[2] - r * Math.sin(y) + f * Math.cos(y)];
      const body = mul(q(c.rot), q(c.tor)), neck = add(add(add(A(c.root), [0, HIP_Y, 0]), rot(q([0, c.rot[1], 0]), A(c.hip))), rot(body, [0, SK.neck, 0]));
      c.head = add(gaze(body, neck, A(look)), c.head);
      tr.at(i, {...(i ? {} : REST), ...c}, 'l');
    }
  };

  // ---- op_i2 (it begins with a cut; he stands on the great stone, his place turned north): where she was there are petals; behind him the light goes: the head, the shoulders, the feet; the pose of play from 84 on
  const op_i2 = tr => {
    const back = 178;
    tr.at(0, {...REST, ...E, br: 1, rot: [0, back, 0], tor: [1, -4, 0], head: [12, -10, 0], fR: [-.13, 0, .03], fL: [.13, 0, -.04], aR: [10, 0, -10, 24]}, 'l');
    tr.at(0, knees(back), 'l').hold(24, 'kR', 'kL'); for (let t = 26; t <= 56; t += 2) tr.at(t, knees(t <= 40 ? back + (78 - back) * smooth((t - 24) / 16) : 78 + (E.rot[1] - 78) * smooth((t - 40) / 16)), 'l');
    tr.hold(9, 'head', 'tor', 'rot', 'hip').at(18, {head: [4, -58, 0]}).at(24, {tor: [-1, -26, 0]}, 'io').at(40, {rot: [0, 78, 0], hip: [-.01, -.02, 0]}, 'io').at(56, {rot: E.rot, hip: E.hip}, 'io').at(36, {head: [3, -52, 0]}, 'io').at(56, {head: [7, -4, 0]}, 'io').hold(30, 'tor').at(58, {tor: E.tor}, 'io');
    step(tr, 'L', 18, 27, [.02, .16], .07); step(tr, 'R', 27, 36, [.06, -.15], .07); step(tr, 'L', 36, 45, [E.fL[0], E.fL[2]], .07); step(tr, 'R', 45, 53, [E.fR[0], E.fR[2]], .06);
    tr.hold(20, 'aR').at(40, {aR: E.aR}, 'io'); tr.hold(62, 'head').at(76, {head: [11, -2, 0]}, 'io').at(90, {head: E.head}, 'io'); tr.hold(70, 'br').at(88, {br: 0}, 'io'); tr.hold(60, 'kR', 'kL').at(84, {kR: REST.kR, kL: REST.kL}, 'io');
  };
  return {
    op_i: {build: op_i, back: 0, far: true, slow: null, steps: []},
    op_i2: {build: op_i2, back: 0, far: true, slow: null, steps: [], handback: [LEN.op_i2 - 5, LEN.op_i2]},
  };
};
