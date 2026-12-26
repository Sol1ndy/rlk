// 홍련 in scene a (tools/story/scene_a.py), in the scene's ticks: sword first out of the crack (631), her blade against the wave (636 .. 649: it pushes her back over the water), she turns it aside and up; the look over
// her shoulder, his hand, and without a stop low into a run (689), off the ground (704) and stretched out into the crack, him behind her by the hand. Her body goes along the table in tools/story/a.json, the scene moves it; what touches something is a spot of the world here and is brought into her frame tick by tick.
import fs from 'node:fs';
import {q as quat, mul, rot} from './mboss_rig_math.mjs';
import {Rows, gaze, along} from './scarlet_op_b1.mjs';
export const A = JSON.parse(fs.readFileSync(new URL('./story/a.json', import.meta.url), 'utf8')), T0 = A.from;
const DEG = Math.PI / 180;
// how far ahead of her middle the wave's edge stands while her blade holds it (1.4 above the water): the wave and the blade both follow it
export const edge = t => along(A.edge, t)[0], EDGE_UP = 1.4;
export const way = t => { const [x, y, z, yaw] = along(A.way, t); return {x, y, z, yaw}; };
const beside = ({x, z, yaw}, left, ahead, up = 0) => { const c = Math.cos(yaw * DEG), s = Math.sin(yaw * DEG); return [x + left * c - ahead * s, 201 + up, z + left * s + ahead * c]; };
const near = ({x, y, z, yaw}, [X, Y, Z]) => { const c = Math.cos(yaw * DEG), s = Math.sin(yaw * DEG); return [(X - x) * c + (Z - z) * s, Y - y, (X - x) * s - (Z - z) * c]; };          // her frame: left, up, back

// a neck turns so far and no further: what lies behind her she looks at as far round as that goes, at its own height (near a quarter turn `gaze` alone would tip the head instead)
const within = (chest, neck, to, most = 64 * DEG) => {
  const f = rot(chest, [0, 0, -1]), d = to.map((x, i) => x - neck[i]), a = Math.atan2(-f[0], -f[2]), b = Math.atan2(-d[0], -d[2]) - a, y = a + Math.max(-most, Math.min(most, b - 2 * Math.PI * Math.round(b / 2 / Math.PI))), r = Math.hypot(d[0], d[2]);
  return [neck[0] - r * Math.sin(y), to[1], neck[2] - r * Math.cos(y)];
};

export default ({SHEATHED, ST, FULL, Keys, clip, nP, nF, nH, kOf, blade}, LEN) => {
  const HIM = [281.2, 202.25, 493.1], WAVE = [280.5, 202.35, 484], CRACK = [298, 202.8, 487.3], HAND = [281.08, 202.0, 492.6];
  const s = new Rows({hip: [0, 0, 0], rot: [-24, 0, 0], tor: [-8, -18, 0], head: [0, 0, 0], look: WAVE, wl: 1, lf: 1, L: beside(way(636), .17, .30), R: beside(way(636), -.18, -.44), legL: [34, .02, .84], legR: [-34, .02, .95],
    aL: [60, 10, .9], aR: [-40, 40, .92], pL: [.7, -.6, .3], pR: [.7, -.6, .3], kL: [.12, 0, -1], kR: [-.14, 0, -1], hR: beside(way(684), -.4, .1, 1), wR: 0, G: [.22, 1.16, -.46], B: [.16, .20, -.97], E: [0, -.6, -.8], gR: 0,
    bwL: 0, hatT: [0, 0, 0], hairS: .7, skW: .8, br: 0, scHip: [0, 0]});
  const put = {630: {face: 'calm', sword: 'hand', hold: 1, hL: 'grip', hR: 'open'}};
  const step = (side, t0, t1, spot, lift = .07) => s.mv(t0, t1, {[side]: spot}, 'c', lift);

  // ---- 630-636 out of the crack: the point first, the body behind it like one line; the feet come down under her as the blade turns up across the wave
  s.at(632, {G: [.20, 1.18, -.50], B: [.14, .22, -.97], rot: [-30, 0, 0], tor: [-10, -20, 0], legL: [52, .02, .78], legR: [-42, .02, .96]});
  s.at(634, {G: [.12, 1.16, -.50], B: [.34, .62, -.70], rot: [-20, 0, 0], tor: [-12, -10, 0], legL: [48, .02, .86], legR: [-30, .02, .94], aR: [30, 30, .85], gR: 0});
  s.at(636, {G: [.06, 1.04, -.50], B: [.42, .86, -.28], E: [0, 0, -1], rot: [-15, 6, 0], tor: [-10, -4, 0], hip: [0, -.17, .02], gR: 1}).at(634.6, {lf: 1}).at(635.6, {lf: 0}, 'l');
  put[634] = {hR: 'grip'};
  // ---- 636-649 the wave: it knocks the chest back and the heels over the water; she sinks, gets her weight behind the blade again, arms and back in one line with the hind leg, and holds
  for (let t = 636; t <= 652; t++) s.at(t, {L: beside(way(t), .18, .34), R: beside(way(t), -.20, -.56)}, 'l');
  s.at(638, {G: [.05, 1.06, -.36], B: [.44, .88, -.06], rot: [-3, 8, 0], tor: [5, -6, 0], hip: [0, -.24, .05], head: [8, 0, 0], hairS: 1, skW: 1, hatT: [9, 0, .02]});
  s.at(642, {G: [.05, 1.04, -.44], B: [.44, .88, -.12], rot: [-17, 6, 0], tor: [-13, -4, 0], hip: [0, -.31, .05], head: [2, 0, 0], hatT: [11, 0, .03]});
  s.at(648, {G: [.05, 1.05, -.50], B: [.43, .88, -.20], rot: [-26, 3, 0], tor: [-19, -8, 0], hip: [0, -.33, .02], hatT: [11, 0, .03]});
  // ---- 649-656 aside and up: legs, hips, chest and at last the arm; the right hand lets go
  s.hold(646, 'pL').at(650, {pL: [.35, -.9, .2]}).hold(666, 'pL').at(672, {pL: [.7, -.6, .3]}).hold(649, 'gR').at(652, {gR: 0}).at(651, {G: [.30, 1.40, -.56], B: [.66, .74, -.12], E: [.5, 0, -.8], rot: [-14, -6, 0], tor: [-10, 12, 0], hip: [0, -.24, .01], aR: [40, 30, .9]});
  s.at(653, {G: [.62, 1.60, -.32], B: [.84, .54, .06], E: [.6, -.4, -.3], rot: [-5, -15, 2], tor: [-1, 28, 0], hip: [.03, -.19, .03], aR: [12, 40, .93], hatT: [4, 0, .01]});
  s.at(656, {G: [.70, 1.55, -.16], B: [.88, .42, .22], rot: [-2, -18, 2], tor: [3, 34, 0], hip: [.03, -.18, .03], aR: [-34, 36, .95], hairS: .8, skW: .7});
  put[650] = {hR: 'open'};
  // ---- 656-668 what is left of it goes by; the blade sinks in a wide bow beside her, she draws the back foot up
  s.at(661, {G: [.82, 1.28, -.20], B: [.86, .02, -.51], E: [.3, -.9, .2], rot: [-1, -12, 1], tor: [0, 22, 0], hip: [.01, -.10, .03], aR: [-14, 22, .96], hairS: .4, skW: .3});
  step('R', 658, 665, beside(way(666), -.15, -.06), .05); step('L', 662, 669, beside(way(670), .15, .06), .04);
  s.at(667, {G: [.56, .98, -.12], B: [.42, -.42, -.80], E: [-.3, -.8, .3], rot: [-1, -4, 0], tor: [-3, 6, 0], hip: [0, -.02, .02], aR: [6, 12, .96], hairS: .1, skW: .1, hatT: [0, 0, 0], br: 1});
  // ---- 661-684 over the right shoulder: the eyes, then the chest, then the feet
  s.hold(660, 'look').at(665, {look: [284.6, 202.3, 489.6]}).at(670, {look: HIM}).at(673, {tor: [-4, 26, 0], rot: [-1, 8, 0], hip: [-.02, -.014, .02]});
  step('R', 667, 674, beside(way(675), -.15, .02), .05); step('L', 673, 679, beside(way(684), .16, .20), .05); step('R', 677, 683, beside(way(684), -.17, -.12), .04);
  s.at(684, {rot: [-4, 6, 0], tor: [-14, 24, 0], hip: [0, -.06, .06], G: [.46, .94, .06], B: [.16, -.52, .84], E: [0, -.8, -.5]});          // (the blade sinks behind her: from there it may be gone at 682)
  // ---- 682-698 (another picture) the sword is at her hip again; his hand
  put[681] = {hold: 1}; put[682] = {sword: 'sheathed', hold: 0, hL: 'open', hR: 'open'}; put[689] = {hR: 'grip'};
  s.at(681, {aL: [6, 10, .95]}).hold(676, 'aR', 'wR').at(682, {wR: 1}).at(676, {hR: beside(way(684), -.42, .02, .95)}).at(683, {hR: [281.02, 202.16, 492.40]});
  for (const [t, x, y, z, up = 0] of A.hold) if (t >= 688 && t <= 714) s.at(t, {hR: [x, y - up, z]});          // (up: so much the solver lifts her body in the air)
  // ---- 689-704 her weight goes to the crack, low, the arm with his hand stays behind: he is dragged up. Left, right, deep on both feet (699), and off the left foot (704.3)
  s.hold(688, 'rot', 'tor', 'hip', 'aL', 'legL', 'legR', 'hairS', 'skW', 'hatT').at(692, {rot: [-8, 6, 0], tor: [-12, 30, 0], hip: [0, -.12, .02]}).at(695, {rot: [-14, 4, 0], tor: [-16, 42, 0], hip: [0, -.24, 0]}).hold(693, 'look').at(695, {look: [282.9, 202.5, 492.6]}).at(697, {look: [285, 202.55, 491.5]}).at(701, {look: CRACK});
  s.at(699.5, {rot: [-19, 0, 0], tor: [-35, 44, 0], hip: [0, -.35, .02], aL: [-48, 20, .93]}).at(702.5, {rot: [-22, 0, 0], tor: [-23, 44, 0], hip: [0, -.19, 0], aL: [-8, 20, .9]});
  step('L', 689, 692.5, [281.45, 201, 491.62], .07); step('R', 693.4, 696.5, [282.34, 201, 491.70], .10); step('L', 698.6, 702.4, [283.50, 201, 491.42], .16);
  s.hold(697, 'kR').at(699.5, {kR: [-.8, 0, -.7]}).at(701, {kR: [-.8, 0, -.7]}).at(703, {kR: [-.14, 0, -1]});          // (at the lowest the right knee opens outward: else it meets the floor and the foot comes off it)
  // the scabbard keeps out of his way: straight back while they are low, then its end swings over to her left and up (channel values that leave the solver's guards at rest)
  s.hold(693, 'scHip').at(698, {scHip: [0, 22]}).at(701, {scHip: [0, 30]}).at(703, {scHip: [-5, 42]}, 'l').at(704, {scHip: [-15, 60]}, 'l').at(705, {scHip: [-24, 74]}, 'l').at(706, {scHip: [-30, 81]}, 'l');
  // ---- 704-713 the leap: one long line from the hat to the feet, both legs stay stretched behind her; the free arm swings up and takes the hat
  s.at(706, {pL: [.9, -.5, .2]}).at(704.5, {rot: [-28, 0, 0], tor: [-10, 46, 0], hip: [0, -.05, 0], legL: [-38, .02, 1], legR: [-60, .03, .97], aL: [34, 58, .92], hairS: .4, skW: .4}).hold(704, 'lf').at(705.2, {lf: 1}, 'l');
  s.at(707, {rot: [-42, 0, 0], tor: [-14, 46, 0], legL: [-50, .02, .98], legR: [-63, .03, .97], aL: [36, 128, .9], hatT: [6, 0, .02], hairS: 1, skW: 1}).at(710, {rot: [-54, 0, 0], tor: [-14, 44, 0], legL: [-57, .02, .96], legR: [-60, .03, .96], hatT: [9, 0, .03]});
  s.at(713, {rot: [-58, 0, 0], tor: [-12, 40, 0], legL: [-60, .02, .96], legR: [-58, .03, .96]}).hold(705.5, 'bwL').at(708, {bwL: 1});
  put[707] = {hL: 'brim'}; put[711] = {sword: 'gone'};          // (the hilt is through the crack: from the side one would see its end beside the crack's edge)

  const pose = t => {
    const c = s.get(t), W = way(t), on = Math.max(0, Math.min(1, t - 635, 651 - t));
    if (on) c.G = [c.G[0], c.G[1], c.G[2] + on * (c.B[2] / c.B[1] * (c.G[1] - EDGE_UP) - edge(t) - c.G[2])];          // while it holds the wave the blade stands at its edge
    const y = c.rot[1] * DEG, b = c.br * Math.sin(2 * Math.PI * t / 70), hip = [c.hip[0], c.hip[1] + .003 * b, c.hip[2]], tor = [c.tor[0] + b, c.tor[1], c.tor[2]];
    const own = P => { const dx = P[0] - hip[0], dz = P[2] - hip[2]; return [dx * Math.cos(y) - dz * Math.sin(y), P[1], dx * Math.sin(y) + dz * Math.cos(y)]; };          // from her frame into the frame of her hips
    const P = mul(quat([0, c.rot[1], 0]), quat([c.rot[0], 0, c.rot[2]])), C = mul(P, quat(tor)), w = rot(P, [0, .1875, 0]), n = rot(C, [0, .5625, 0]), neck = [0, 1, 2].map(i => hip[i] + (i === 1 ? .765625 : 0) + w[i] + n[i]);
    const leg = (side, [a, out, k]) => { const l = .765625 * k; return [side * (.125 + out), .765625 - l * Math.cos(a * DEG), -l * Math.sin(a * DEG)]; };
    const sole = (side, spot, air) => { const a = own(near(W, spot)), b = leg(side, air); return a.map((x, i) => x + (b[i] - x) * c.lf); };
    const d = c.B.map(v => v / Math.hypot(...c.B)), hilt = c.G.map((x, i) => x - .17 * d[i]);                      // the right hand below the left one on the hilt
    const hR = c.gR > 0 ? own(hilt) : own(near(W, c.hR)), wR = Math.max(c.gR, c.wR);
    return {pos: c.lf > 0 ? hip.map(x => x / kOf(c.lf)) : nP(...hip), rot: c.rot, tor, head: gaze(C, neck, within(C, neck, near(W, c.look))).map((x, i) => x * c.wl + c.head[i]), lf: c.lf, fL: nF('L', ...sole(1, c.L, c.legL)), fR: nF('R', ...sole(-1, c.R, c.legR)),
      aL: c.aL, aR: c.aR, pL: c.pL, pR: c.pR, kL: c.kL, kR: c.kR, plR: nH(...hR), plwR: wR, bwL: c.bwL, bzL: 50, hatT: c.hatT, hairS: c.hairS, skW: c.skW, scHip: c.scHip, ...(t < 682 ? blade(c.G, c.B, {pos: hip, yaw: c.rot[1], edge: c.E}) : {})};
  };
  const keys = Keys(), base = FULL({...ST, ...SHEATHED});
  for (let t = T0; t <= T0 + LEN.op_a; t++) keys.k(t - T0, {...(t === T0 ? base : {}), ...pose(t), ...put[t]}, 'l');
  return [clip('op_a', keys, {blend: 1, cuts: [682 - T0], flow: true, denseKeys: [], root: t => { const W = way(t + T0); return {p: [280.5 - W.x, W.y - 201, W.z - 440.5], yaw: W.yaw}; }})];
};
