// The player's figure in the second half of scene b (tools/story/scene_b2.py): he listens to 홍련, walks up beside her, watches her go; when the lightning has thrown her he runs to her. op_b3 is the
// end of the scene, where a skip lands: his word to her, then the pose of play. The ticks are the scene's (op_b2 begins at 900, op_b3 at 1870), the spots are the world's.
import {way} from '../../scarlet_op_b2.mjs';

export default ({REST, PLAY_EASY, step}, LEN) => {
  const E = PLAY_EASY, yaw = 176.5 * Math.PI / 180, S = Math.sin(yaw), C = Math.cos(yaw), T0 = 900;
  const st = (X, Y, Z) => [-(X - 901.5) * C - (Z - 602.5) * S, Y - 201, -(X - 901.5) * S + (Z - 602.5) * C];                                   // a spot of the world seen from his place
  const her = (t, up = 1.62) => { const [x, z] = way(t); return st(x, 201 + up, z); };
  const mix = (a, b, u) => a.map((x, i) => x + (b[i] - x) * u), A = st(902.1, 201, 599.5), B = st(900.65, 201, 593.3), NEAR = mix(A, B, .11);
  // on the way from P to Q in the ticks t0 .. t1: speeds up and slows down over `a` ticks, even between them
  const go = (P, Q, t0, t1, a) => t => { const L = t1 - t0, x = Math.max(0, Math.min(L, t - t0)), v = 1 / (L - a); return mix(P, Q, x < a ? v * x * x / 2 / a : x > L - a ? 1 - v * (L - x) ** 2 / 2 / a : v * (x - a / 2)); };
  const at = (P, deg, out, ahead) => { const w = deg * Math.PI / 180; return [P[0] + out * Math.cos(w) + ahead * Math.sin(w), P[2] - out * Math.sin(w) + ahead * Math.cos(w)]; };       // beside P, turned `deg` to the right

  // ---- standing at her side, turned to her (she stands to his right ahead): the end of op_b2, the start of op_b3
  const TO_HER = 34, toHer = P => ({root: P, fR: [at(P, TO_HER, .14, -.04)[0], 0, at(P, TO_HER, .14, -.04)[1]], fL: [at(P, TO_HER, -.125, .07)[0], 0, at(P, TO_HER, -.125, .07)[1]], hip: [.02, -.01, 0], rot: [0, TO_HER, 0], tor: [-3, 12, 0], aR: [8, 0, -10, 18], aL: [10, 0, 9, 20]});

  const op_b2 = tr0 => {
    const tr = {at: (t, o, e, arc) => (tr0.at(t - T0, o, e, arc), tr), mv: (a, b, o, e, arc) => (tr0.mv(a - T0, b - T0, o, e, arc), tr), hold: (t, ...n) => (tr0.hold(t - T0, ...n), tr)};
    const foot = (s, t0, t1, to, lift) => step(tr, s, t0, t1, to, lift), track = (t0, t1, d, up) => { for (let t = t0; t <= t1; t += d) tr.at(t, {look: her(t, up)}, 'l'); };
    tr.at(900, {...REST, ...E, br: 1, wl: 1, look: [-.1, 1.7, 3]}, 'l');
    // ---- 900-1146 she goes past him on the left; he hears her out, his eyes go up the road with hers
    tr.hold(908, 'look').at(916, {look: [-2, 1.68, 2]}).at(926, {look: [-2.2, 1.64, .5]}).at(938, {look: her(941)}); track(942, 1002, 2);          // (a neck does not turn past the shoulder: the head waits for her there)
    tr.mv(930, 950, {tor: [-1, -9, 0], rot: [0, 1, 0]}).mv(958, 986, {tor: E.tor, rot: E.rot});
    tr.mv(1022, 1044, {hip: [.035, -.006, 0], rot: [0, 6, -1.6]}); tr.hold(1080, 'look').at(1096, {look: st(900.6, 204.2, 575)}); tr.hold(1130, 'look').at(1144, {look: her(1144)});
    // ---- 1146-1196 up beside her
    const w = go([0, 0, 0], A, 1146, 1190, 8), n = [['R', 1155], ['L', 1162], ['R', 1169], ['L', 1176], ['R', 1183]];
    for (let t = 1146; t <= 1190; t++) tr.at(t, {root: w(t)}, 'l');
    n.forEach(([s, T]) => foot(s, T - 7, T, at(w(T + 3.5), 0, s === 'R' ? .1 : -.1, .02), .09)); foot('L', 1183, 1190, at(A, 0, -.125, .05), .07); foot('R', 1190, 1197, at(A, 0, .135, -.04), .05);
    tr.hold(1144, 'hip', 'rot', 'tor', 'aR', 'aL');
    for (let t = 1146; t <= 1194; t += 2) {                          // c = 1: the left foot has come down in front
      const a = Math.PI * (t - 1162) / 7, c = Math.cos(a), k = Math.min(1, (t - 1144) / 8, (1196 - t) / 8);
      tr.at(t, {hip: [.012 - .018 * Math.sin(a) * k, -.004 - (.052 + .014 * Math.cos(2 * a)) * k, 0], rot: [0, 5 - 5 * k + 5 * c * k, 0], tor: [-1 - 2 * k, -9 * c * k, 0], aL: [3 - 17 * c * k, 0, 9, 12 + 4 * k], aR: [5 + 15 * c * k, 0, -9, 15]}, 'l');
    }
    tr.at(1200, {hip: E.hip, rot: E.rot, tor: E.tor, aR: E.aR, aL: E.aL}, 'o').at(1214, {tor: [-1, -14, 0], rot: [0, -2, 0]});
    // ---- 1196-1390 beside her: to her, up the road with her, to her again; a nod; he lets her go
    tr.hold(1150, 'look').at(1170, {look: [.4, 1.7, 9]}); tr.hold(1190, 'look').at(1204, {look: her(1204)}); tr.hold(1236, 'look').at(1250, {look: st(900.8, 202.2, 586)}).mv(1240, 1258, {tor: [-4, 0, 0], rot: [0, 3, 0]});
    tr.mv(1282, 1300, {hip: [-.03, -.008, 0], rot: [0, 2, 1.5]}); tr.hold(1322, 'look').at(1334, {look: her(1334)}).mv(1326, 1342, {tor: [-2, -13, 0]}); tr.hold(1346, 'look').at(1351, {look: her(1351, 1.1)}).at(1358, {look: her(1358, 1.45)}); tr.hold(1389, 'look'); track(1390, 1402, 1, 1.3);
    tr.mv(1392, 1402, {tor: [-6, -2, 0], hip: [0, -.02, .02]}, 'o');
    // ---- 1441 the flash: an arm before the face, half a step back (nobody sees it but in the corner of an eye); then he stands and cannot believe it
    foot('R', 1442, 1449, at(A, 0, .17, -.26), .05); tr.mv(1441, 1446, {tor: [6, -14, 0], rot: [4, 8, 0], hip: [.02, -.05, -.05], aL: [96, 0, -24, 62], look: st(901.4, 201.5, 589)}, 'o');
    tr.mv(1462, 1484, {tor: [-6, 0, 0], rot: [-2, 4, 0], aL: [14, 0, 10, 24], look: st(902.5, 201.5, 591.4)});
    // ---- 1512-1552 she moves: three careful steps nearer, his eyes come up with her; there he waits, it may not be over
    const c = go(A, NEAR, 1512, 1552, 10); for (let t = 1512; t <= 1552; t++) tr.at(t, {root: c(t)}, 'l');
    foot('R', 1512, 1521, at(A, -6, .12, .3), .06); foot('L', 1527, 1537, at(NEAR, -10, -.12, .14), .06); foot('R', 1544, 1552, at(NEAR, -10, .15, -.12), .05);
    tr.hold(1508, 'look', 'hip', 'tor', 'aL').at(1536, {look: her(1536, 1.1), tor: [-11, -5, 0], hip: [.01, -.05, 0], aL: [26, 0, 12, 40]}).at(1558, {look: her(1558, 1.5), tor: [-8, 0, 0], hip: [0, -.03, .02], aL: [16, 0, 10, 28]});
    // ---- 1630-1680 the run: a foot every four ticks, the last two brake; turned to her when he stands
    const r = go(NEAR, B, 1630, 1664, 6), f = [['L', 1634], ['R', 1638], ['L', 1642], ['R', 1646], ['L', 1650], ['R', 1654], ['L', 1658]];
    for (let t = 1630; t <= 1664; t++) tr.at(t, {root: r(t)}, 'l');
    foot('L', 1629, 1634, at(r(1635), -6, -.09, .02), .12); foot('R', 1632, 1638, at(r(1639), -6, .09, .02), .26); for (const [s, T] of f.slice(2)) foot(s, T - 6, T, at(r(T + 1), -6, s === 'R' ? .09 : -.09, .02), .3);
    foot('R', 1656, 1664, at(B, 6, .16, .24), .2); foot('L', 1663, 1671, at(B, TO_HER, -.125, .07), .1); foot('R', 1671, 1679, at(B, TO_HER, .14, -.04), .07);
    tr.hold(1628, 'hip', 'rot', 'tor', 'aL', 'aR').at(1634, {hip: [0, -.06, .04], rot: [-14, -4, 0], tor: [-10, 0, 0]});
    for (let t = 1636; t <= 1660; t++) { const a = Math.PI * (t - 1642) / 4, c = Math.cos(a), k = Math.min(1, (1664 - t) / 6); tr.at(t, {hip: [0, -.07 - .025 * Math.cos(2 * a), 0], rot: [-13 * k, -4 + 7 * c * k, 0], tor: [-7, -14 * c * k, 0], aL: [6 - 44 * c * k, 0, 9, 62], aR: [6 + 44 * c * k, 0, -9, 62]}, 'l'); }
    const P = toHer(B);
    tr.at(1666, {hip: [0, -.09, .05], rot: [-2, 12, 0], tor: [-18, 10, 0], aL: [38, 0, 16, 40], aR: [30, 0, -14, 34]}, 'o').at(1678, {hip: [.01, -.04, .03], rot: [-1, TO_HER, 0], tor: [-14, 13, 0], aL: [52, 0, 10, 28], aR: [16, 0, -12, 26]});
    tr.hold(1600, 'look').at(1632, {look: her(1632)}); track(1634, 1690, 2, 1.55);
    // ---- 1680-1870 she smiles it away: the hand comes down; he looks on while she stoops for her sword, reaches out, and lets her do it
    tr.hold(1704, 'tor', 'aL', 'aR', 'hip', 'rot').at(1722, {tor: P.tor, hip: P.hip, rot: P.rot, aL: P.aL, aR: P.aR});
    tr.hold(1768, 'look'); for (let t = 1770; t <= 1822; t += 2) { const [x, z] = way(t), d = Math.min(1, Math.max(0, (t - 1780) / 16), Math.max(0, (1822 - t) / 16)); tr.at(t, {look: st(x, 202.55 - .75 * d * d * (3 - 2 * d), z)}, 'l'); }
    tr.mv(1786, 1800, {tor: [-13, 14, 0], hip: [.03, -.03, .03], aR: [36, 0, -8, 30]}).hold(1806, 'tor', 'hip', 'aR').at(1822, {tor: P.tor, hip: P.hip, aR: P.aR}); tr.mv(1822, 1834, {look: st(902.5, 202.1, 592.3)}).hold(1850, 'look').at(1864, {look: her(1864, 1.6)});
  };

  // ---- op_b3 (it begins with a cut): the face comes round from her to the road, and to the lens before him; a nod; the shoulders and the feet follow; the pose of play from 1915 on
  const op_b3 = tr => {
    tr.at(0, {...REST, ...E, ...toHer([0, 0, 0]), br: 1, wl: 1, look: [1.2, 1.6, 1.6]}, 'l');
    tr.at(11, {look: [.15, 1.66, 3]}).at(15, {look: [.1, 1.2, 3]}).at(22, {look: [.1, 1.68, 3]}); tr.hold(28, 'look').at(38, {look: [.5, 1.75, 6]}); tr.hold(32, 'wl').at(42, {wl: 0});
    tr.hold(6, 'tor').at(24, {tor: E.tor}); tr.hold(14, 'rot', 'hip', 'aR', 'aL').at(34, {rot: E.rot, hip: E.hip, aR: E.aR, aL: E.aL}); tr.hold(30, 'br').at(44, {br: 0});
    step(tr, 'L', 16, 23, [E.fL[0], E.fL[2]], .05); step(tr, 'R', 25, 32, [E.fR[0], E.fR[2]], .05);
  };
  return {
    op_b2: {build: op_b2, back: 0, far: true, slow: null, steps: []},
    op_b3: {build: op_b3, back: 0, steps: [], handback: [LEN.op_b3 - 5, LEN.op_b3]},
  };
};
