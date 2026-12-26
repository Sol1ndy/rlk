// 홍련 in the second half of scene b (tools/story/scene_b2.py): op_b2 (tick 0 = tick 900 of the scene) and op_b3 (tick 0 = 1870, where a skip lands). Every tick in this file is the scene's.
// Her body goes along the table in tools/story/b2.json, the scene moves it. What touches something is a spot of the world here (a foot, a hand on the ground, on the sword that lies there) and is
// brought into her frame tick by tick, so that it stays where it is while her body goes on over it.
import fs from 'node:fs';
import {accumulate, sampleClip} from './scarlet_clips.mjs';
import {SK, HIP_Y, bladeQ} from './scarlet_pose.mjs';
import {SWORD} from './scarlet_geometry.mjs';
import {q, mul, rot, add, times} from './mboss_rig_math.mjs';
import {euler} from './player_motion/cine/lib.mjs';
const B2 = JSON.parse(fs.readFileSync(new URL('./story/b2.json', import.meta.url), 'utf8')), DEG = Math.PI / 180, Y0 = 201;

const sm = u => { const x = Math.max(0, Math.min(1, u)); return x * x * (3 - 2 * x); }, clamp = (x, a) => Math.max(-a, Math.min(a, x));
// a row of keys [[tick, value, ease], …] as a function of the tick: the curve of a flow clip's channel (tools/scarlet_clips.mjs), still before its first and after its last key
const curve = row => { const t0 = row[0][0], zero = {v: typeof row[0][1] === 'number' ? 0 : row[0][1].map(() => 0)}, c = {keys: row.map(([t, v, e]) => [t - t0, {v}, e || 'c']), flow: true};
  if (row.length < 2) return () => row[0][1];
  const ks = accumulate(c, zero); return t => sampleClip(c, t - t0, ks, zero).v; };
export const way = curve(B2.way.map(([t, ...v]) => [t, v]));                 // tick -> [x, z, yaw]

export default ({SHEATHED, ST, FULL, Keys, clip, nP, nF, nH, kOf, blade}, LEN) => {
  // a spot of the world in her frame [left, up, back], and a spot beside her in the world
  const near = (t, [X, Y, Z]) => { const [x, z, y] = way(t), c = Math.cos(y * DEG), s = Math.sin(y * DEG); return [(X - x) * c + (Z - z) * s, Y - Y0, (X - x) * s - (Z - z) * c]; };
  const beside = (t, left, ahead, up = 0) => { const [x, z, y] = way(t), c = Math.cos(y * DEG), s = Math.sin(y * DEG); return [x + left * c - ahead * s, Y0 + up, z + left * s + ahead * c]; };
  // a foot: where it stands first, then its steps [leaves, lands, spot, lift]: up at once and down late
  const foot = (from, steps) => t => { let a = from; for (const [t0, t1, b, lift = .07] of steps) { if (t <= t0) break; if (t < t1) { const u = (t - t0) / (t1 - t0), k = sm(u); return a.map((x, i) => x + (b[i] - x) * k + (i === 1 ? lift * Math.sin(Math.PI * u) ** .7 : 0)); } a = b; } return a; };
  // a leg that rides the body (in the air, lying): its angle before the straight body, how far out, how far stretched
  const leg = (s, [a, out, c]) => { const l = (SK.thigh + SK.shin) * c; return [s * (.125 + out), HIP_Y - l * Math.cos(a * DEG), -l * Math.sin(a * DEG)]; };
  // the poses in the order of the ticks: at(tick, {channel: value, …}, ease); still(tick, …): these channels stay as they were up to here
  const rows = {}, at = (t, o, e) => { for (const n in o) (rows[n] ||= []).push([t, o[n], e]); }, still = (t, ...names) => names.forEach(n => rows[n].push([t, rows[n].at(-1)[1]]));
  const make = (name, t0, extra = {}) => {
    const keys = Keys(), start = {...FULL({...ST, ...SHEATHED, face: 'calm'}), ...Object.assign({}, ...Object.entries(PUT).filter(([k]) => +k < t0).map(([, v]) => v))};
    const pose = t => {
      const v = Object.fromEntries(Object.entries(row).map(([n, f]) => [n, f(t)])); for (const [n, d] of Object.entries(alive(t))) v[n] = v[n].map((x, i) => x + d[i]);
      const y = v.rot[1] * DEG, lf = v.lf, hip = v.hip;
      const own = P => { const dx = P[0] - hip[0], dz = P[2] - hip[2]; return [dx * Math.cos(y) - dz * Math.sin(y), P[1], dx * Math.sin(y) + dz * Math.cos(y)]; };      // from her frame to the frame of her hips
      const P = mul(q([0, v.rot[1], 0]), q([v.rot[0], 0, v.rot[2]])), C = mul(P, q(v.tor)), R = [hip[0], HIP_Y + hip[1], hip[2]], neck = add(add(R, rot(P, SK.waist)), rot(C, SK.neckB));
      // the eyes on a point of the world, as far as a neck turns
      const d = near(t, v.look).map((x, i) => x - neck[i] - rot(C, [0, .17, 0])[i]), n = Math.hypot(...d), iC = [-C[0], -C[1], -C[2], C[3]];
      const g = euler(mul(iC, mul(q([0, Math.atan2(-d[0], -d[2]) / DEG, 0]), q([Math.asin(d[1] / n) / DEG, 0, 0]))), [0, 0, 0]), head = [clamp(g[0], 45), clamp(g[1], 76), clamp(g[2], 25)].map((x, i) => x * v.wl + v.head[i]);
      const sole = (s, f, l) => { const a = own(near(t, f(t))), b = leg(s, l); return lf <= 0 ? a : lf >= 1 ? b : a.map((x, i) => x + (b[i] - x) * lf); };
      const o = {pos: lf > 0 ? hip.map(x => x / kOf(lf)) : nP(...hip), rot: v.rot, tor: v.tor, head, lf, fL: nF('L', ...sole(1, feet.L, v.legL)), fR: nF('R', ...sole(-1, feet.R, v.legR)), aL: v.aL, aR: v.aR, pL: v.pL, pR: v.pR, kL: v.kL, kR: v.kR,
        hiL: v.hiL, hsR: v.hsR, sh: v.sh, shW: v.shW, plR: nH(...own(near(t, v.hR))), plwR: v.wR, scHip: v.scHip, hatT: v.hatT, hairS: v.hairS, skW: v.skW};
      if (v.wH > 0) {                                                       // the right hand on the hilt while the blade goes into the scabbard at her hip
        const Q = mul(P, mul(q([v.scHip[0], v.scHip[1], 0]), bladeQ(SK.scabHipDir, [0, 1, 0]))), H = add(add(R, rot(P, SK.scabHip)), rot(Q, [0, v.sh * (SWORD.tip - SWORD.guard) - SWORD.tip - .06, 0])), a = own(near(t, v.hR));
        o.plR = nH(...a.map((x, i) => x + (own(H)[i] - x) * v.wH)); }
      if (t >= 1394 && t <= 1440) Object.assign(o, blade(v.G, v.B, {pos: hip, yaw: v.rot[1], edge: v.E}));
      return o;
    };
    for (let t = t0; t <= t0 + LEN[name]; t++) keys.k(t - t0, {...(t === t0 ? start : {}), ...pose(t), ...PUT[t]}, 'l');
    return clip(name, keys, extra);
  };

  // ---- where she looks
  const HIM = [901.5, 202.66, 602.5], ROAD = [900.6, 202.2, 588], FAR = [900.6, 206, 560], HIM2 = [902.1, 202.6, 599.5], THEM = [900.8, 202.2, 585], HIM3 = [901, 202.55, 593], NEAR = [900.4, 201.6, 591], SWORD_LIES = [901.95, 201.05, 592.15];

  // ---- 900-1002 past him to the front of the road, the smile goes: a foot comes down every nine ticks where her body is in the middle of its stand
  const strut = t => sm((t - 903) / 9) * (1 - sm((t - 986) / 13)), osc = (t, a, n = 1) => Math.cos(Math.PI * n * (t - a) / 9), step = (T, s) => [T - 8, T, beside(T + 5, s * .095, 0), .075];
  const FL = [beside(900, .155, 0), [step(920, 1), step(938, 1), step(956, 1), step(974, 1), [984, 992, beside(1002, .15, 0), .06]]], FR = [beside(900, -.16, .12), [step(911, -1), step(929, -1), step(947, -1), step(965, -1), step(983, -1), [992, 1000, beside(1002, -.15, .11), .06]]];
  const PUT = {906: {face: 'smile'}, 957: {face: 'closed'}, 959: {face: 'calm'}};
  at(900, {look: HIM, wl: 1, head: [0, 0, 1], hip: [.055, -.012, .06], rot: [-1, -5, 2.6], tor: [-3, 6, -5], aL: [7, 9, .96], aR: [9, 9, .96], pL: [.55, -.35, .75], pR: [.55, -.35, .75], kL: [.12, 0, -1], kR: [-.12, 0, -1], hiL: 1, hsR: 0, sh: 1, shW: 0, wH: 0, wR: 0, hR: [902, 201, 592],
    lf: 0, legL: [0, 0, .97], legR: [0, 0, .97], scHip: [0, 0], hatT: [0, 0, 0], hairS: 0, skW: 0, G: [.34, .95, -.4], B: [.45, .42, -.79], E: [0, -1, 0], br: .7});
  still(904, 'hip', 'rot', 'tor', 'hiL'); at(913, {hip: [0, -.03, .03], rot: [-2, 0, 0], tor: [-4, 0, 0], aR: [7, 9, .96], hiL: 0, head: [0, 0, 0]}); at(908, {aL: [32, 2, .92]}); at(918, {aL: [7, 9, .96]}); still(926, 'look'); at(946, {look: ROAD}); at(974, {look: [900.4, 201.5, 592]});
  still(988, 'hip', 'rot', 'tor'); at(1002, {look: [900.4, 201.9, 590]}); at(1004, {hip: [.05, -.012, .055], rot: [-1, -4, 2.5], tor: [-3, 5, -4.5]});
  // ---- 1002-1150 she stands: a slow shake of the head, the eyes down in thought, then far up the road
  still(1006, 'head'); at(1013, {head: [-1, -7, 0]}); at(1021, {head: [-1, 7, 0]}); at(1029, {head: [-1, -5, 0]}); at(1037, {head: [0, 0, 0]}); at(1056, {look: NEAR}); at(1078, {look: FAR}); Object.assign(PUT, {1046: {face: 'closed'}, 1048: {face: 'calm'}, 1118: {face: 'closed'}, 1120: {face: 'calm'}});
  // ---- 1150-1262 he comes to her right side: she looks at him, nods; then the eyes stay on the road and the smile goes
  still(1150, 'hip', 'rot', 'tor'); still(1154, 'look'); at(1170, {look: HIM2}); at(1174, {hip: [-.03, -.014, .05], rot: [-1, 13, -1.6], tor: [-3, 20, 2]}); still(1208, 'head'); at(1214, {head: [-9, 0, 2]}); at(1221, {head: [0, 0, 1]}); still(1206, 'look', 'tor', 'rot'); at(1222, {look: THEM}); at(1226, {rot: [-1, 3, -1.6], tor: [-3, 2, 3], head: [0, 0, 0]});   // (she turns while she says it: the lens sees the smile)
  Object.assign(PUT, {1198: {face: 'closed'}, 1200: {face: 'smile'}, 1235: {face: 'closed'}, 1237: {face: 'calm'}});
  // ---- 1262-1390 the chin points at them; the hands go to the sword, the thumb pushes it out; the low stance; stone
  still(1250, 'hip', 'rot'); still(1266, 'head'); at(1274, {head: [6, 0, 0]}); at(1284, {head: [0, 0, 0]}); at(1276, {hip: [.02, -.014, .045], rot: [-1, -2, 1.2], tor: [-6, 2, -2]}); still(1290, 'hiL', 'aL'); at(1303, {hiL: 1}); at(1297, {aL: [32, 2, .92]}); at(1312, {aL: [7, 9, .96]}); still(1292, 'hsR'); at(1306, {hsR: 1});   // (the hand goes round before the body)
  still(1322, 'look'); at(1333, {look: [902.6, 202.3, 597]}); still(1346, 'look'); at(1358, {look: THEM}); still(1339, 'sh', 'shW'); at(1340, {shW: 1}, 'l'); at(1342, {sh: .94}, 'o'); still(1318, 'tor'); at(1344, {hip: [.02, -.02, .05], rot: [-1, 0, .5], tor: [-5, 6, -1]});
  FR[1].push([1350, 1361, beside(1002, -.2, -.56), .05]); FL[1].push([1359, 1366, beside(1002, .17, .24), .03]);
  at(1368, {hip: [0, -.29, .15], rot: [-9, 24, 0], tor: [-17, 13, -3]}); at(1388, {hip: [0, -.31, .16], rot: [-10, 25, 0], tor: [-18, 14, -3]});
  Object.assign(PUT, {1302: {hL: 'grip', hR: 'grip'}, 1340: {sword: 'hand', hold: 1}, 1377: {face: 'closed'}, 1379: {face: 'calm'}});
  // ---- 1390-1402 the explosion: she sinks once more, then nothing but speed; the blade comes out in the run
  at(1390, {hip: [0, -.37, .13], rot: [-18, 20, 0], tor: [-20, 12, -2]}); at(1391.4, {hip: [0, -.3, .02], rot: [-34, 6, 0], tor: [-10, 0, 0]}); at(1393, {hip: [0, -.12, -.04], rot: [-40, 0, 0], tor: [-8, -8, 0]}); at(1401, {hip: [0, -.1, -.02], rot: [-34, -8, 0], tor: [-8, -26, 0]});
  FL[1].push([1390.4, 1393.6, beside(1393.6, .1, .35), .18], [1395, 1399.6, beside(1399.6, .1, .35), .3]); FR[1].push([1391, 1396.6, beside(1396.6, -.1, .35), .35]);
  still(1391, 'lf', 'sh', 'aR', 'hairS', 'skW'); at(1393, {lf: 1, hairS: -.8, skW: .8, legL: [80, 0, .8], legR: [-36, 0, .96], G: [.40, .95, -.3], B: [.45, .42, -.79]}); at(1396, {legL: [-34, 0, .94], legR: [78, 0, .8], sh: 0}, 'c'); at(1397, {B: [.95, .3, -.3]}, 'l'); at(1398, {B: [.85, .2, .5]}, 'l'); at(1399, {legL: [80, 0, .8], legR: [-40, 0, .94], G: [.50, .98, .1], B: [.40, .10, .8]});
  still(1394, 'hsR'); at(1394, {aR: [40, 20, .9]}); at(1396, {hsR: 0}); still(1395, 'shW'); at(1398, {shW: 0}); still(1401, 'look'); PUT[1396] = {hR: 'open'};
  // ---- 1402-1440 slow: five ticks of the stride last thirty-eight
  at(1402, {look: [900.6, 202.4, 585.4], hip: [0, -.07, 0], rot: [-25, -8, 2], tor: [-9, -30, 2], legL: [80, 0, .88], legR: [-44, 0, .93], aR: [64, 14, .9], G: [.50, .97, .30], B: [.20, .10, .97]}, 'l');
  at(1440, {look: [900.6, 202.4, 585.4], hip: [0, -.14, 0], rot: [-22, -2, 1], tor: [-11, -18, 1], legL: [72, 0, .95], legR: [-50, 0, .84], aR: [50, 16, .92], G: [.56, .93, .20], B: [.34, .02, .94]}); still(1440, 'wl', 'head', 'aL', 'hiL', 'scHip', 'hatT', 'hairS', 'skW');
  // ---- 1441-1467 the blast at the left hand throws her back and round; hips, shoulders, heels on the ground, a yard of sliding (on her back the solver lays her on the floor: hip -.86, pitch over 73)
  PUT[1441] = {sword: 'gone', hold: 0, hL: 'open'}; PUT[1453] = {face: 'closed'};
  [0, .06, .118, .15, .158, .141, .1, .034, -.056, -.17, -.31, -.47, -.7, -.86].forEach((y, i) => at(1441 + i, {hip: [0, y, 0]}, 'l'));
  at(1441, {rot: [-8, 0, 0], tor: [8, -26, 0], aL: [-60, 60, .97], aR: [70, 30, .9], legL: [60, 0, .9], legR: [-20, 0, .88], head: [-16, 6, 0], wl: .4, hiL: 0}, 'l'); at(1442, {rot: [6, 0, -2], tor: [10, -34, 0], aL: [-70, 80, .98], aR: [86, 36, .92], legL: [52, 0, .92], legR: [4, 0, .9], head: [-24, 6, 0], wl: 0});
  at(1444, {rot: [22, 0, -4], tor: [-8, -20, 0], aL: [10, 100, .96], legL: [46, 0, .93], legR: [24, 0, .9], head: [-26, 4, 0], hairS: .5, skW: -.4, scHip: [0, -20]}); at(1447, {rot: [36, 0, -5], tor: [-26, -8, 2], aL: [76, 62, .95], aR: [84, 36, .94], legL: [40, 0, .92], legR: [30, 0, .9], hatT: [-12, 4, 0]});
  at(1450, {rot: [46, 0, -5], tor: [-26, -4, 2], aL: [84, 46, .95], aR: [20, 46, .95], legL: [38, 0, .92], legR: [32, 0, .9], scHip: [0, -60], head: [-24, 4, 0]}); at(1452, {rot: [56, 0, -4], tor: [-22, 0, 2], aR: [-20, 40, .94], legL: [44, .01, .9], legR: [36, .02, .9], head: [-30, 0, 0]});
  at(1454, {rot: [76, 0, -3], tor: [-18, 0, 0], legL: [46, .02, .84], legR: [38, .03, .86], aL: [72, 50, .95], head: [-14, 0, 0], hairS: -.2, skW: .2}); at(1457, {rot: [80, 0, -2], tor: [-20, -4, 0], legL: [28, .03, .84], legR: [24, .05, .9], head: [-26, -4, 0]}); at(1460, {aL: [30, 44, .95], hairS: 0, skW: 0});
  at(1461, {rot: [76, 0, -2], tor: [-22, -6, 2], legL: [6, .03, .72], legR: [10, .06, .96]}); at(1467, {rot: [75, 0, -3], tor: [-24, -8, 4], legL: [4, .03, .64], legR: [11, .07, .96], aL: [-16, 26, .95], head: [-14, -20, -4]});
  still(1452, 'wR'); at(1457, {wR: 1}); at(1449, {hR: beside(1467, -.52, -.66, .03)}); still(1449, 'br'); at(1470, {br: 2.4});

  // ---- 1498-1546 she stirs, props herself on the left hand: it gives way; up over the right knee
  still(1498, 'rot', 'tor', 'head', 'aL', 'hip', 'legL', 'legR', 'look', 'wl', 'scHip', 'hatT', 'wR', 'hR'); Object.assign(PUT, {1502: {face: 'calm'}, 1514: {face: 'closed'}, 1520: {face: 'calm'}});
  at(1500, {look: beside(1500, .5, .1, .2)}); at(1508, {aL: [-30, 14, .8], head: [-4, -10, -4]}); at(1512, {tor: [-34, -10, -4], wl: .6, head: [0, 0, 0], aL: [-34, 14, .93]}); at(1516, {tor: [-26, -14, -12], aL: [-22, 30, .7], head: [-12, 0, -6]});
  still(1518, 'rot', 'hip', 'legL', 'legR', 'lf', 'scHip', 'hatT', 'wR'); at(1522, {tor: [-38, 0, 2], head: [0, 0, 0], look: beside(1512, .1, 1.6, .4)}); at(1527, {rot: [36, 2, 0], hip: [.02, -.62, .02]}); at(1536, {rot: [2, 4, 0], hip: [.02, -.25, .04], lf: 0, hatT: [0, 0, 0], aL: [10, 10, .92], tor: [-30, 4, 4]}); at(1526, {wR: 0, aR: [50, 10, .84]}); at(1530, {wl: .9});
  at(1522, {scHip: [-14, -65]}); at(1527, {scHip: [-32, -48]}); at(1531, {scHip: [-24, -29]}); at(1537, {scHip: [0, 0]});               // the scabbard swings back over the ground while the hips come up, under the hand that has let go of it
  FL[1].push([1505, 1517, beside(1500, .15, .49), .04], [1560, 1568, beside(1572, .15, .03), .05]); FR[1].push([1506, 1517, beside(1500, -.18, .72), .02], [1520, 1535, beside(1538, -.13, -.30, .15), .02], [1545, 1552, beside(1556, -.17, .02), .06], [1553, 1560, beside(1565, -.2, -.14), .07]);
  still(1524, 'kR'); at(1534, {kR: [-.12, -.25, -1]}); still(1546, 'kR'); at(1552, {kR: [-.12, 0, -1]}); at(1541, {aR: [44, 6, .84], aL: [20, 6, .94]});
  // ---- 1546-1646 up, a step to catch herself; the left wrist comes up before her eyes, the right hand holds the arm
  still(1546, 'rot', 'hip', 'tor', 'aL', 'aR', 'wl'); at(1556, {rot: [-10, 0, 0], hip: [0, -.09, .02], tor: [-24, 0, 0], aL: [30, 4, .94], aR: [30, 14, .9]}); at(1564, {rot: [0, 0, 4], hip: [-.03, -.1, .03], tor: [-8, 0, 6]}); at(1576, {rot: [-2, -3, -1], hip: [.03, -.04, .05], tor: [-9, -6, -2], aL: [70, -14, .86], aR: [58, -26, .84]});
  still(1552, 'look'); at(1570, {look: beside(1572, .42, .6, 1.2), wl: 1});
  Object.assign(PUT, {1592: {hL: 'grip'}, 1599: {hL: 'open'}, 1612: {hL: 'grip'}, 1617: {hL: 'open'}});
  // ---- 1646-1770 he comes running: she turns to him, step by step; a wry smile over the hand that does not obey
  still(1646, 'look', 'rot', 'tor', 'hip', 'aL', 'aR', 'br'); at(1658, {look: [901.6, 202.5, 597]}); at(1684, {look: HIM3, rot: [-1, -4, 2], tor: [-7, 4, -3], hip: [.04, -.02, .055], aL: [44, -14, .74], aR: [34, -18, .8], br: 1.3});
  FL[1].push([1650, 1658, beside(1668, .15, 0), .05], [1669, 1676, beside(1684, .15, 0), .05]); FR[1].push([1659, 1667, beside(1677, -.15, .05), .05], [1677, 1684, beside(1688, -.15, .1), .05]);
  still(1700, 'look', 'head'); at(1712, {look: beside(1700, .2, 1.25, 1.1)}); still(1722, 'look'); at(1734, {look: HIM3}); at(1716, {head: [-3, 6, 0]}); at(1726, {head: [-3, -6, 0]}); at(1738, {head: [0, 0, 2]}); Object.assign(PUT, {1696: {face: 'smile'}, 1727: {face: 'closed'}, 1730: {face: 'smile'}});
  // ---- 1770-1821 two steps to the sword, down on the right knee, the right hand takes it out of the grass
  still(1768, 'look', 'rot', 'tor', 'hip', 'aL', 'aR', 'head', 'br', 'hR'); at(1780, {look: SWORD_LIES, head: [0, 0, 0]}); FR[1].push([1770, 1778, beside(1784, -.15, .1), .06], [1784, 1794, beside(1800, -.14, -.28, .15), .02], [1808, 1817, beside(1821, -.16, .02), .05]); FL[1].push([1778, 1786, beside(1800, .14, .26), .06]);
  at(1786, {rot: [-4, 0, 0], tor: [-14, 0, 0], hip: [0, -.08, .03]}); at(1797, {rot: [-14, 0, 6], tor: [-52, 6, 16], hip: [0, -.255, .06], aL: [40, -10, .72], kR: [-.12, -.25, -1]}); still(1784, 'kR'); still(1788, 'wR'); at(1786, {hR: beside(1800, -.4, .4, .5)}); at(1800, {hR: SWORD_LIES, wR: 1}); still(1805, 'hR', 'rot', 'tor', 'hip', 'kR');
  at(1814, {kR: [-.12, 0, -1]}); at(1821, {rot: [-3, 0, 0], tor: [-16, 6, 4], hip: [0, -.05, .05], hR: beside(1821, -.42, .34, .95), aL: [36, -12, .72], look: [901.2, 201.2, 592]}, 'l');
  // ---- 1822-1870 (another picture) into the scabbard at the wrong hip for this hand: slowly, home with a click
  PUT[1822] = {sword: 'hand', hold: 0, hR: 'grip'}; PUT[1858] = {sword: 'sheathed'};
  FR[1].push([1821, 1822, beside(1870, -.15, .1), 0]); FL[1].push([1821, 1822, beside(1870, .15, .02), 0]);
  still(1821, 'sh', 'shW', 'wH'); at(1822, {rot: [-4, -8, 2], tor: [-18, -34, 8], hip: [.03, -.03, .05], sh: .62, shW: 1, wH: 1, look: beside(1870, -.4, .3, .8), hR: beside(1870, -.4, .3, .8)}, 'l');
  at(1838, {sh: .8, tor: [-16, -26, 6]}); at(1844, {sh: .82}); at(1856, {sh: 1, rot: [-3, -6, 2], tor: [-10, -10, 2]}, 'o'); still(1862, 'wH', 'shW', 'rot', 'tor', 'look'); at(1870, {wH: 0, look: HIM3, rot: [-1, -4, 2.5], tor: [-4, 3, -4], aL: [40, -14, .74]}); at(1863, {shW: 0});
  // ---- 1870-1930 (op_b3) his word: a nod; then she turns to the road, eyes, hips, foot by foot, the bad arm close to her; at the end she stands as in op_stand (tools/scarlet_op_walk.mjs), which goes on from here
  still(1872, 'wR', 'hsR'); at(1886, {wR: 0, hsR: 1}); still(1887, 'head'); at(1894, {head: [-9, 0, 2]}); at(1903, {head: [0, 0, 1.5]}); still(1900, 'look', 'hip', 'rot', 'tor', 'aL', 'aR', 'pL', 'kR', 'br'); at(1918, {look: [900.6, 202.4, 578]});
  FR[1].push([1904, 1911, beside(1915, -.14, .08), .05], [1919, 1926, beside(1930, -.096, .108), .04]); FL[1].push([1910, 1919, beside(1930, .2155, 0), .06]);
  at(1912, {hip: [0, -.03, .05], rot: [-1, 0, 0], tor: [-5, 12, -1]}); still(1914, 'wl'); at(1926, {hip: [.045, -.008, .055], rot: [0, -5, 2.5], tor: [-3, 2, -5], aL: [10, 3, .95], aR: [6, 10, .9], pL: [.3, -.3, .9], kR: [-.25, 0, -1], br: 0}); at(1928, {wl: 0, head: [0, 1, 1.5]});
  Object.assign(PUT, {1882: {face: 'closed'}, 1884: {face: 'smile'}, 1915: {face: 'closed'}, 1917: {face: 'calm'}});
  // the sway of the walk; the breath: slow and small, after the fall deep and fast, then quieter and quieter
  const breath = t => { const u = Math.max(0, t - 1460), n = t / 66 + (u < 300 ? u * (1 - u / 600) : 150) / 60; return Math.sin(2 * Math.PI * n); };
  const alive = t => { const w = strut(t), b = breath(t) * row.br(t); return {hip: [w * .018 * osc(t, 925), w * (-.014 + .018 * osc(t, 925, 2)) - .0015 * b, 0], rot: [0, w * 5 * osc(t, 920), w * 1.4 * osc(t, 925)], tor: [b, -w * 9 * osc(t, 920.5), 0], head: [-.7 * b, 0, 0], aL: [-w * 11 * osc(t, 921), .6 * b, -.01 * w], aR: [w * 13 * osc(t, 921), .6 * b, -.01 * w]}; };
  const row = Object.fromEntries(Object.entries(rows).map(([n, r]) => [n, curve(r)])), feet = {L: foot(...FL), R: foot(...FR)};
  return [make('op_b2', 900, {blend: 1, cuts: [502, 541, 922]}), make('op_b3', 1870, {blend: 1})];
};
