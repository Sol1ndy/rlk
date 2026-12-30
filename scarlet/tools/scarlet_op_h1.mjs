// 홍련 in the last fight (tools/story/scene_h1.py), in the scene's ticks; her clip begins at 45, when the petals bring her: her blade takes the thrust that comes from behind him (48), sword in the left hand. Back to back with him (52 .. 71); beside him over the water,
// hers are the blades from her right (79, 98) and the low one she goes over (87); with him on 라이덴's blade (118), over the wide cut (134), against the one that comes back (142); under the blow out of the air (157), which throws her back; from there she gets up,
// and at the end she stands beside him. Her body goes along the table in tools/story/h1.json, the scene moves it; what touches something is a spot of the world here and is brought into her frame tick by tick.
import fs from 'node:fs';
import {q as quat, mul, rot} from './mboss_rig_math.mjs';
import {Rows, gaze} from './scarlet_op_b1.mjs';
const H = JSON.parse(fs.readFileSync(new URL('./story/h1.json', import.meta.url), 'utf8')), T0 = H.hr[0][0], BLADES = Object.fromEntries(H.blades.map(([t, v, p]) => [t, [v, p]]));
// 라이덴's blade in the world: the grip and the way of the steel (out of p3_h1: when that clip changes, these numbers have to be read again)
const HER = /*HER*/{117: [[279.58,202.72,441.42],[0.306,0.139,0.942]], 118: [[279.72,202.7,441.52],[0.845,0.087,0.528]], 119: [[279.72,202.685,441.464],[0.87,0.072,0.488]], 120: [[279.72,202.677,441.432],[0.872,0.07,0.484]], 121: [[279.722,202.671,441.42],[0.87,0.073,0.487]], 122: [[279.725,202.666,441.41],[0.868,0.078,0.491]], 123: [[279.729,202.662,441.404],[0.865,0.082,0.495]], 124: [[279.736,202.66,441.4],[0.863,0.086,0.498]], 125: [[279.773,202.666,441.421],[0.876,0.089,0.474]], 126: [[279.96,202.699,441.53],[0.944,0.094,0.315]], 133: [[280.66,202.5,441.62],[0.615,-0.035,0.788]], 134: [[280.26,202.48,441.62],[-0.139,-0.052,0.989]], 135: [[279.848,202.526,441.375],[-0.776,-0.006,0.631]], 140: [[279.58,202.66,441.1],[-0.843,0.105,0.527]], 141: [[279.84,202.62,441.44],[-0.499,0.07,0.864]], 142: [[280.1,202.62,441.6],[-0.104,0.07,0.992]], 143: [[280.113,202.623,441.626],[-0.082,0.075,0.994]], 144: [[280.119,202.633,441.638],[-0.072,0.081,0.994]], 145: [[280.086,202.681,441.592],[-0.11,0.171,0.979]], 146: [[279.934,202.856,441.338],[-0.281,0.529,0.801]], 156: [[281.173,204.495,441.386],[-0.101,0.62,0.778]], 157: [[281.24,203.12,441.48],[-0.035,-0.139,0.99]], 158: [[281.258,202.685,441.514],[-0.03,-0.4,0.916]], 159: [[281.26,202.605,441.52],[-0.031,-0.438,0.898]], 160: [[281.26,202.586,441.52],[-0.031,-0.438,0.898]]}/*END*/;
const DEG = Math.PI / 180, clamp = (x, a, b) => Math.max(a, Math.min(b, x)), len = v => Math.hypot(...v), norm = v => v.map(x => x / len(v)), sub = (a, b) => a.map((x, i) => x - b[i]), add = (a, b) => a.map((x, i) => x + b[i]), mulv = (a, k) => a.map(x => x * k), cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const line = (R, t) => { let i = 0; while (i < R.length - 2 && R[i + 1][0] <= t) i++; const [a, ...p] = R[i], [b, ...q] = R[i + 1], u = clamp((t - a) / (b - a), 0, 1); return p.map((x, j) => x + (q[j] - x) * u); };
// (the corners of the table are rounded a little, here and in the scene; where the picture is cut they stay)
export const way = t => { const cut = t >= 166, side = k => (cut ? Math.max(166, k) : Math.min(165, k)), v = [-1, 0, 1].map(d => line(H.hr, side(t + d))); const [x, y, z, yaw] = [0, 1, 2, 3].map(j => (v[0][j] + 2 * v[1][j] + v[2][j]) / 4); return {x, y, z, yaw}; };
const beside = ({x, z, yaw}, left, ahead, up = 0) => { const c = Math.cos(yaw * DEG), s = Math.sin(yaw * DEG); return [x + left * c - ahead * s, 201 + up, z + left * s + ahead * c]; };
const turned = (yaw, [X, Y, Z]) => { const c = Math.cos(yaw * DEG), s = Math.sin(yaw * DEG); return [X * c + Z * s, Y, X * s - Z * c]; }, near = ({x, y, z, yaw}, P) => turned(yaw, sub(P, [x, y, z]));          // her frame: left, up, back
const within = (chest, neck, to, most = 64 * DEG) => {
  const f = rot(chest, [0, 0, -1]), d = to.map((x, i) => x - neck[i]), a = Math.atan2(-f[0], -f[2]), b = Math.atan2(-d[0], -d[2]) - a, y = a + clamp(b - 2 * Math.PI * Math.round(b / 2 / Math.PI), -most, most), r = Math.hypot(d[0], d[2]);
  return [neck[0] - r * Math.sin(y), to[1], neck[2] - r * Math.cos(y)];
};

export default ({SHEATHED, ST, FULL, Keys, clip, nP, nF, nH, kOf, blade}, LEN) => {
  const HIM = [280.5, 202.5, 460.9], SHE = [280.5, 202.6, 441.2], SEA = [280.6, 202.0, 470], spot = (T, left, ahead) => beside(way(T), left, ahead);
  const s = new Rows({hip: [0, -.12, 0], rot: [-10, 0, 0], tor: [-8, -20, 0], head: [0, 0, 0], look: [280.5, 202.6, 464], wl: 1, lf: 0, L: spot(45, .2, -.2), R: spot(45, -.2, .4), legL: [0, .02, .95], legR: [0, .02, .95],
    aL: [60, 10, .9], aR: [-30, 40, .92], pL: [.7, -.6, .3], pR: [-.7, -.6, .3].map(Math.abs), kL: [.2, 0, -1], kR: [-.24, 0, -1], hR: spot(45, -.4, .1), wR: 0, G: [.52, 1.12, .22], B: [.62, -.10, .70], E: [0, -1, 0], gR: 0,
    bwL: 0, hatT: [0, 0, 0], hairS: .8, skW: .8, br: 0, scHip: [0, 0]});
  for (const r of Object.values(s.k)) r[0][0] = T0;
  const put = {[T0]: {face: 'calm', sword: 'hand', hold: 1, hL: 'grip', hR: 'open'}}, step = (side, t0, t1, to, lift = .07) => s.mv(t0, t1, {[side]: to}, 'c', lift);
  // her blade on another (a point O of it, its way S; `at` the place on it), `along` from her grip, `gap` between the middles
  const meet = (t, [O, S], at, B, along, side = 1, gap = .06) => { const W = way(t), b = norm(B), d = norm(S), n = mulv(norm(cross(turned(W.yaw, d), b)), gap * side); return {G: sub(add(near(W, add(O, mulv(d, at))), n), mulv(b, along)), B: b}; }, steel = t => [BLADES[t][0], sub(BLADES[t][1], BLADES[t][0])];

  // ---- 45-52 out of the petals from his right side, the whole body one turn into the cut: from low at her left up across the thrust
  s.at(46.4, {G: [.44, 1.02, -.16], B: [.60, -.16, -.40], tor: [-14, -4, 0], rot: [-12, -6, 0], hip: [0, -.18, 0]});
  s.at(48, {...meet(48, steel(48), 1.72, [-.38, .52, -.76], .74, 1), E: [-.3, .8, .3], tor: [-12, 22, 0], rot: [-10, 6, 0], hip: [0, -.20, 0], aR: [-50, 50, .95]});
  s.at(49.6, {G: [-.12, 1.52, -.44], B: [-.72, .66, -.10], E: [-.6, .5, .5], tor: [-4, 30, 0], hip: [0, -.16, 0]});
  s.at(52, {G: [-.10, 1.50, -.40], B: [-.78, .56, .16], E: [-.5, -.2, .8], tor: [-1, 30, 0], rot: [-4, 6, 0], hip: [0, -.10, .01], aR: [-30, 34, .95], hairS: .5, skW: .5});
  step('L', 45.2, 48, spot(49.4, .24, -.22), .09); step('R', 45.4, 47.6, spot(49.4, -.22, .22), .06); step('R', 50, 53, spot(55, -.18, .20), .04); step('L', 53, 56, spot(56, .18, -.06), .04); s.hold(71.4, 'L', 'R');
  // ---- 52-71 back to back: the blade sinks in a wide bow to her left; she breathes; the eyes go over the right shoulder to him, then ahead again, and to 라이덴
  s.at(56, {G: [.34, 1.22, -.44], B: [.10, .30, -.95], E: [.4, -.8, 0], tor: [-3, 10, 0], rot: [-2, 2, 0], hip: [0, -.07, .01], aR: [-6, 16, .96], hairS: .2, skW: .2, br: 1});
  s.at(61, {G: [.46, .98, -.26], B: [.34, -.50, -.72], E: [.3, -.7, .5], tor: [-2, 2, 0], hip: [0, -.05, .01], aR: [4, 11, .96]});
  s.hold(55, 'look').at(58.5, {look: HIM}).hold(64, 'look').at(66.5, {look: [279, 202.5, 466]}).hold(68.5, 'look');
  s.at(67, {G: [.47, .96, -.24], B: [.36, -.54, -.70], tor: [-4, 4, 0], hip: [0, -.07, .01]});
  s.at(70.6, {G: [.48, .92, -.06], B: [.46, -.50, -.30], tor: [-12, -14, 0], hip: [0, -.18, .02], rot: [-4, 0, 0], aR: [30, 20, .9], br: 0});
  // ---- 71-109 round to her left over the ball of the foot and off beside him; the feet of the run are in `foot` below
  s.at(71.4, {look: [285, 202.6, 455]}).at(74, {look: SHE}); step('L', 71.4, 74.6, beside(way(75), .10, .30), .07); s.hold(72.6, 'R').at(75.8, {R: beside(way(76), -.10, .02, .40)});
  // (from the run on until she is down again the two spots go along under her: a foot that comes out of the air is beside her)
  const under = (a, b, l, r) => { for (let t = a; t <= b; t++) s.at(t, {L: beside(way(t), .22, l, way(t).y - 201), R: beside(way(t), -.22, r, way(t).y - 201)}, 'l'); }; under(76, 117, .24, -.30);
  s.at(74, {G: [.44, .84, .20], B: [.40, -.30, .60], E: [0, -.9, -.4], tor: [-16, -8, 0], rot: [-12, 0, 0], hip: [0, -.16, 0], aR: [-10, 26, .9], hairS: .8, skW: .8});
  const trail = (t, o = {}) => s.at(t, {G: [.46, .86, .26], B: [.34, -.22, .88], E: [.1, -.95, -.2], tor: [-12, -12, 0], rot: [-23, 0, 0], hip: [0, -.14, 0], aR: [-30, 24, .92], ...o});
  trail(76.4); s.at(77.6, {G: [.36, .92, -.24], B: [.62, -.20, -.52], tor: [-14, 0, 0]});
  // 79: across her breast from the left to the right and on, high round over the head, back to her left
  s.at(79, {...meet(79, steel(79), 2.67, [-.62, .46, -.62], .74, 1), E: [-.6, .3, .4], tor: [-10, 26, 0], rot: [-18, 4, 0], aR: [-60, 46, .95]});
  s.at(80.6, {G: [-.26, 1.36, -.40], B: [-.82, .46, .26], E: [-.3, .2, .9], tor: [-6, 34, 0]}).at(82.6, {G: [-.06, 1.70, -.26], B: [-.16, .72, .66], E: [.5, .3, .8], tor: [-8, 14, 0], rot: [-20, 0, 0], aR: [-20, 30, .92]});
  // 87: up, over the low one, and down on it from the air
  s.at(84.6, {G: [.24, 1.72, -.14], B: [.30, .84, .40], E: [0, .3, 1], tor: [-4, -10, 0], rot: [-10, 0, 0]}).hold(84, 'lf').at(85.2, {lf: 1}, 'l').at(85.4, {legL: [70, .04, .70], legR: [-20, .04, .72]});
  s.at(87, {G: [.22, 1.08, -.52], B: [-.34, -.62, -.70], E: [0, -.7, .7], tor: [-26, 8, 0], rot: [-16, 0, 0], legL: [52, .06, .62], legR: [-44, .05, .74], aR: [-64, 60, .95], hairS: 1, skW: 1});
  s.at(88.8, {G: [.30, .88, -.20], B: [-.20, -.80, .50], E: [0, -.5, -.8], tor: [-22, 4, 0], legL: [30, .03, .86], legR: [-34, .03, .84]}).hold(90, 'lf').at(91, {lf: 0}, 'l');
  trail(92.4, {hairS: .8, skW: .8}); s.at(95.4, {G: [.50, .98, .12], B: [.80, .10, .30], tor: [-10, -26, 0], rot: [-20, 0, 0], aR: [30, 20, .9]});
  // 98: level, with the whole back; it runs out far to her right
  s.at(98, {...meet(98, steel(98), 2.70, [-.70, .20, -.68], .78, 1), E: [-.6, 0, .6], tor: [-14, 24, 0], rot: [-18, 6, 0], aR: [-60, 50, .96]}).at(99.8, {G: [-.34, 1.10, -.30], B: [-.92, -.10, .30], E: [-.2, 0, 1], tor: [-10, 38, 0]});
  s.at(102.4, {G: [-.10, 1.42, -.34], B: [-.42, .84, .24], E: [.3, .3, .9], tor: [-12, 20, 0], rot: [-21, 0, 0], aR: [-20, 30, .93]}); trail(107);
  // ---- 109-125 the leap, the blade over her head, down on 라이덴's beside his
  s.hold(109, 'lf').at(110.6, {lf: 1}, 'l').at(110, {legL: [56, .02, .74], legR: [-46, .02, .97], rot: [-12, 0, 0]}).at(111.2, {legL: [80, .03, .68]});
  s.at(112.6, {G: [.30, 1.60, .16], B: [.40, .52, .76], E: [.3, .8, -.4], tor: [6, -24, 0], rot: [4, 0, 0], aR: [60, 50, .92], legL: [70, .04, .66], legR: [-50, .05, .80]});
  s.at(115.6, {G: [.22, 1.78, -.04], B: [.24, .90, .36], E: [0, .4, .9], tor: [6, -14, 0], rot: [2, 0, 0], legL: [40, .05, .70], legR: [-40, .06, .74], hairS: 1, skW: 1});
  const hers = t => HER[t], ON = [.10, .42, -.90];
  s.at(118, {...meet(118, hers(118), 2.85, ON, .82, -1), E: [0, -.9, -.4], tor: [-20, 4, 0], rot: [-8, 0, 0], hip: [0, -.10, 0], aR: [-50, 56, .95], legL: [30, .04, .92], legR: [-30, .05, .90]}).at(118.6, {lf: 0}, 'l');
  s.at(120, {...meet(120, hers(120), 2.85, ON, .80, -1), tor: [-26, 6, 0], hip: [0, -.26, -.02]}).at(124.6, {...meet(124, hers(124), 2.85, ON, .80, -1), tor: [-24, 6, 0], hip: [0, -.24, -.04], hairS: .4, skW: .4});
  // the ground under them: the feet are put down where the body will be
  s.at(118, {L: spot(119, .22, .30), R: spot(119, -.22, -.44)}, 'l').hold(125, 'L', 'R');
  for (let t = 126; t <= 130; t++) s.at(t, {L: spot(t, .20, .24), R: spot(t, -.22, -.40)}, 'l');
  s.at(126.8, {G: [.34, 1.52, -.30], B: [.30, .92, .20], E: [0, .3, .9], tor: [6, -6, 0], rot: [4, 0, 0], hip: [0, -.12, .06], aR: [40, 50, .94]});
  // ---- 130-138 over the wide cut: off both feet, once round, the knees drawn up; the blade goes round with her
  s.at(130, {G: [.52, 1.00, .06], B: [.76, -.34, .30], E: [.2, -.9, 0], tor: [-20, -18, 0], rot: [-6, 0, 0], hip: [0, -.28, 0], aR: [30, 40, .94]});
  s.hold(130.6, 'lf').at(131.6, {lf: 1}, 'l').at(131.4, {legL: [10, .03, .94], legR: [-16, .03, .96]});
  s.at(134, {G: [.44, 1.30, -.34], B: [.72, .42, -.46], E: [0, .8, .5], tor: [-14, -8, 0], rot: [-10, 0, 10], legL: [86, .08, .46], legR: [66, .10, .48], aR: [70, 80, .94], hairS: 1, skW: 1}).at(136.4, {G: [.50, 1.34, .06], B: [.66, .60, .40], tor: [-6, -26, 0], rot: [-4, 0, 0], legL: [30, .06, .84], legR: [-10, .06, .88]});
  s.hold(137.2, 'lf').at(138, {lf: 0}, 'l').at(137, {L: spot(139, .24, .20), R: spot(139, -.22, -.42)}, 'l'); step('L', 138.6, 141.4, spot(142, .26, .30), .06);
  s.at(139, {hip: [0, -.26, 0], tor: [-18, -20, 0]});
  const TOP = [.86, .34, -.36];
  s.at(142, {...meet(142, hers(142), 2.05, TOP, .86, -1), E: [.4, .2, -.9], tor: [-14, -18, 0], rot: [-6, -6, 0], hip: [.02, -.22, 0], aR: [-40, 40, .95], hairS: .5, skW: .5}).at(144.8, {...meet(145, hers(145), 2.05, TOP, .84, -1), tor: [-18, -16, 0], hip: [.02, -.27, 0]});
  // ---- 146-157 she is gone; 홍련 has it first: her head goes up (150), she steps under it before him and lays the blade over them both, the right hand behind it
  s.at(147, {G: [.40, 1.24, -.44], B: [.30, .40, -.86], E: [.3, -.8, 0], tor: [-14, -4, 0], hip: [0, -.18, 0], aR: [10, 20, .95], rot: [-4, 0, 0]}).hold(145, 'look').at(147.6, {look: [280, 202.4, 441]}).at(149.4, {look: [281.5, 205.6, 442.6]}).hold(157, 'look');
  step('L', 146, 149, spot(150, .20, .18), .05); step('R', 147, 150.4, spot(154, -.20, -.10), .05); step('L', 152, 155, spot(157, .22, .34), .06); step('R', 153.6, 156.4, spot(157, -.24, -.44), .05);
  s.at(152, {G: [.44, 1.16, -.36], B: [.10, .30, -.94], tor: [2, 0, 0], hip: [0, -.12, 0]}).at(155, {G: [.48, 1.50, -.34], B: [-.86, .30, -.40], E: [0, .8, -.6], tor: [4, 2, 0], hip: [0, -.14, 0]});
  const brace = (t, u, along, tor) => { const m = meet(t, hers(t), u, [-.97, .10, -.20], along, -1); s.at(t, {...m, E: [0, .9, -.4], tor}); s.at(t, {hR: add([way(t).x, way(t).y, way(t).z], (([l, up, b]) => { const y = way(t).yaw * DEG; return [l * Math.cos(y) + b * Math.sin(y), up, l * Math.sin(y) - b * Math.cos(y)]; })(add(m.G, add(mulv(m.B, .95), [0, -.06, .04]))))}); };
  s.at(155.4, {hR: spot(157, -.35, .3).map((x, i) => (i === 1 ? 202.5 : x))}); s.hold(154, 'wR').at(155.4, {wR: 1}); brace(157, 2.36, .50, [6, 2, 0]); s.at(157, {hip: [0, -.26, .02], rot: [2, 0, 0], aR: [40, 40, .9]});
  put[155] = {hR: 'open'}; s.hold(157.4, 'L', 'R'); under(158, 161, .30, -.40);
  // ---- 158-166 it throws her: the body goes ahead of the limbs, both feet trail; down, low, far back over the water
  s.hold(157.4, 'lf').at(158.4, {lf: 1}, 'l').at(158.4, {legL: [36, .03, .92], legR: [20, .03, .94], wR: .2, G: [.30, 1.56, -.44], B: [-.70, .66, .10], tor: [8, 0, 0], rot: [14, 0, 0], hip: [0, -.12, .04], hairS: 1, skW: 1}).at(159.4, {wR: 0});
  s.at(160.4, {G: [.50, 1.40, -.26], B: [.40, .84, .30], E: [0, .4, .9], rot: [30, 0, 6], tor: [-14, -10, 0], legL: [70, .06, .74], legR: [40, .06, .70], aR: [70, 70, .93], look: SHE});
  s.at(163.4, {G: [.56, .96, -.02], B: [.80, .10, .20], rot: [4, 0, 0], tor: [-30, -10, 0], hip: [0, -.30, .02], legL: [40, .04, .84], legR: [-20, .04, .84], aR: [20, 30, .95]}).hold(162.6, 'lf').at(163.6, {lf: 0}, 'l');
  for (let t = 162; t <= 165; t++) s.at(t, {L: spot(t, .24, .34), R: spot(t, -.24, -.46)}, 'l');
  // ---- 166-219 (another picture) far behind him, down on one knee, the right hand in the water; she lifts her head, gets up, and when he goes into the vortex she runs
  const LOW = {G: [.54, .66, -.14], B: [.72, -.22, -.44], E: [.2, -.9, 0], rot: [-8, 0, 0], tor: [-34, 6, 6], hip: [0, -.40, .02], aR: [44, 14, .95], hairS: .2, skW: .2, lf: 0, hatT: [0, 0, 0]};
  s.at(166, {...LOW, L: spot(166, .20, .26), R: spot(166, -.20, -.40), look: [280.5, 201.6, 446]}, 'l').at(169, {L: spot(172, .20, .30), R: spot(172, -.20, -.36)}).at(174, {...LOW, tor: [-36, 6, 6]}).at(176, {look: [280.5, 201.8, 446]}).at(179, {look: [280.4, 202.3, 455]}).hold(196, 'look').at(200, {look: SHE});
  s.at(186, {tor: [-30, 4, 3], hip: [0, -.36, .02]}).at(192, {G: [.50, .92, -.16], B: [.50, -.36, -.66], tor: [-16, 2, 0], hip: [0, -.18, .02], rot: [-6, 0, 0], aR: [20, 18, .95]}).at(200, {G: [.46, .98, -.22], B: [.30, -.20, -.86], tor: [-14, 0, 0], hip: [0, -.15, 0]});
  step('R', 188, 193, spot(196, -.18, -.20), .05); step('L', 196, 201, spot(204, .16, .20), .05); step('R', 201, 206, spot(208.2, -.16, .02), .06);
  // ---- 220-250 the last steps to his side, slower and slower; she stands, the point low at her left
  s.at(220, {G: [.46, .92, -.10], B: [.30, -.52, -.74], E: [.2, -.8, .5], rot: [-4, 0, 0], tor: [-6, 2, 0], hip: [0, -.07, 0], aR: [-8, 13, .96], hairS: .4, skW: .4});
  // a foot comes down every four ticks, the other one leaves then; it stands where she is in the middle of its stand
  const FALLS = [206, 210, 214.5, 218.5, 222.5, 226.5, 230.5, 234.5, 239, 242.5];
  FALLS.slice(1).forEach((t, i) => { const side = i % 2 ? 'R' : 'L', next = FALLS[i + 2], k = side === 'L' ? 1 : -1; step(side, FALLS[i], t, t < 239 ? beside(way((t + next) / 2), .15 * k, .02) : beside(way(243), .15 * k, side === 'L' ? .05 : -.03), t < 234 ? .09 : .05); });
  s.at(232, {tor: [-4, -2, 0], aR: [8, 11, .97]}).at(243, {G: [.47, .90, -.10], B: [.30, -.66, -.68], rot: [-1, 0, 0], tor: [-2, 3, 0], hip: [0, -.012, .012], aR: [2, 10, .97], hairS: .1, skW: .1, br: 1});

  // The way of the blade: between two keys far apart it goes evenly over the great circle (component by component it would whip round in the middle). The edge goes with it and turns about the blade towards the keys' own edge, no faster than ROLL a tick:
  // a client that glides from tick to tick takes the short way round, so nothing may turn by more than a third of a circle in one
  const ROLL = 42 * DEG, dot = (a, b) => a.reduce((x, y, i) => x + y * b[i], 0), about = (v, n, a) => { const c = Math.cos(a), k = Math.sin(a), d = dot(v, n) * (1 - c), x = cross(n, v); return v.map((y, i) => y * c + x[i] * k + n[i] * d); };
  const wayOfBlade = t => {
    const ks = s.k.B; let i = ks.length - 1; while (i > 0 && ks[i][0] > t) i--;
    const a = norm(ks[i][1]), b = ks[i + 1] && norm(ks[i + 1][1]); if (!b) return a;
    const w = Math.acos(clamp(dot(a, b), -1, 1)); if (w < 60 * DEG) return norm(s.val('B', t));
    return about(a, norm(cross(a, b)), w * clamp((t - ks[i][0]) / (ks[i + 1][0] - ks[i][0]), 0, 1));
  };
  const flat = (e, b) => sub(e, mulv(b, dot(e, b))), EDGE = [];
  for (let t = T0; t <= 250; t++) {
    const b = wayOfBlade(t), want = flat(s.val('E', t), b); if (t === T0) { EDGE[t] = norm(want); continue; }
    const was = wayOfBlade(t - 1), n = cross(was, b), k = len(n), e = norm(flat(k > 1e-6 ? about(EDGE[t - 1], mulv(n, 1 / k), Math.atan2(k, dot(was, b))) : EDGE[t - 1], b));
    EDGE[t] = len(want) < .15 ? e : about(e, b, clamp(Math.atan2(dot(cross(e, want), b), dot(e, want)), -ROLL, ROLL));
  }

  // the run: where a foot is beside her, tick by tick (that of the player's clip, three ticks beside his)
  const STRIDE = [[.32, 0], [-.08, 0], [-.48, .02], [-.66, .3], [-.42, .46], [.02, .42], [.4, .34], [.52, .16]], R0 = 76, R1 = 110;
  const foot = (side, t, c) => { if (t < R0 || t > R1) return c[side]; const S = STRIDE[((side === 'R' ? t + 1 : t + 5) % 8 + 8) % 8]; return beside(way(t), side === 'L' ? .10 : -.10, S[0], S[1] + way(t).y - 201); };
  // how high the hips can be over the feet that stand: a leg does not get longer. The limit comes and goes by .02 a tick, so that she sinks into a long step and rises out of it
  const room = t => { const c = s.get(t), W = way(t), y = c.rot[1] * DEG; if (c.lf > .5) return 9; return Math.min(...[['L', 1], ['R', -1]].map(([side, k]) => {
    const [a, up, b] = near(W, foot(side, t, c)); return up + Math.sqrt(Math.max(.16, .555 - (a - c.hip[0] - k * .125 * Math.cos(y)) ** 2 - (b - c.hip[2] - k * .125 * Math.sin(y)) ** 2)) - .765625; })); };
  const ROOM = []; for (let t = T0; t <= 250; t++) ROOM[t] = room(t);
  const low = t => { let m = 9; for (let k = -14; k <= 14; k++) { const u = t + k; if (u < T0 || u > 250 || (t < 166) !== (u < 166)) continue; m = Math.min(m, ROOM[u] + .02 * Math.abs(k)); } return m; };
  const pose = t => {
    const c = {...s.get(t), B: wayOfBlade(t), E: EDGE[t]}, W = way(t), run = t >= R0 && t < R1 && c.lf < .5; if (run) { const a = Math.cos(((t + 1) % 8 + .6) / 4 * Math.PI); c.hip = [c.hip[0], c.hip[1] - .04 * a * a, c.hip[2]]; c.tor = [c.tor[0], c.tor[1] + 5 * a, c.tor[2]]; }
    if (c.lf < .5) c.hip = [c.hip[0], Math.min(c.hip[1], low(t)), c.hip[2]];
    const y = c.rot[1] * DEG, b = c.br * Math.sin(2 * Math.PI * t / 70), hip = [c.hip[0], c.hip[1] + .003 * b, c.hip[2]], tor = [c.tor[0] + b, c.tor[1], c.tor[2]];
    const own = P => { const dx = P[0] - hip[0], dz = P[2] - hip[2]; return [dx * Math.cos(y) - dz * Math.sin(y), P[1], dx * Math.sin(y) + dz * Math.cos(y)]; };          // from her frame into the frame of her hips
    const P = mul(quat([0, c.rot[1], 0]), quat([c.rot[0], 0, c.rot[2]])), C = mul(P, quat(tor)), w = rot(P, [0, .1875, 0]), n = rot(C, [0, .5625, 0]), neck = [0, 1, 2].map(i => hip[i] + (i === 1 ? .765625 : 0) + w[i] + n[i]);
    const leg = (side, [a, out, k]) => { const l = .765625 * k; return [side * (.125 + out), .765625 - l * Math.cos(a * DEG), -l * Math.sin(a * DEG)]; };
    const sole = (side, at, air) => { const a = own(near(W, at)), e = leg(side, air); return a.map((x, i) => x + (e[i] - x) * c.lf); };
    const d = c.B.map(v => v / Math.hypot(...c.B)), hilt = c.G.map((x, i) => x - .17 * d[i]);                      // the right hand below the left one on the hilt
    const hR = c.gR > 0 ? own(hilt) : own(near(W, c.hR)), wR = Math.max(c.gR, c.wR);
    return {pos: c.lf > 0 ? hip.map(x => x / kOf(c.lf)) : nP(...hip), rot: c.rot, tor, head: gaze(C, neck, within(C, neck, near(W, c.look))).map((x, i) => x * c.wl + c.head[i]), lf: c.lf, fL: nF('L', ...sole(1, foot('L', t, c), c.legL)), fR: nF('R', ...sole(-1, foot('R', t, c), c.legR)),
      aL: c.aL, aR: c.aR, pL: c.pL, pR: c.pR, kL: c.kL, kR: c.kR, plR: nH(...hR), plwR: wR, bwL: c.bwL, bzL: 50, hatT: c.hatT, hairS: c.hairS, skW: c.skW, scHip: c.scHip, ...blade(c.G, c.B, {pos: hip, yaw: c.rot[1], edge: c.E})};
  };
  const keys = Keys(), base = FULL({...ST, ...SHEATHED}), END = 250;
  for (let t = T0; t <= T0 + LEN.op_h1; t++) keys.k(t - T0, {...(t === T0 ? base : {}), ...pose(Math.min(END, t)), ...put[t]}, 'l');
  return [clip('op_h1', keys, {blend: 1, cuts: [166 - T0], flow: true, denseKeys: [], root: t => { const W = way(Math.min(END, t + T0)); return {p: [280.5 - W.x, W.y - 201, W.z - 440.5], yaw: W.yaw}; }})];
};
