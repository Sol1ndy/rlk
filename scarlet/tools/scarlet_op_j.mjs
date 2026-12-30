// 홍련 in scene j (tools/story/scene_j.py), in the scene's ticks: op_j begins at 127, op_j2 at 240 (50 ticks). Out of the petals from his right side, over the water and between him and the great wave (132): the left forearm with the bound wrist takes its edge, the right
// hand holds the scabbard at its throat; it pushes her half a block back, her heels plough the water, and she stands. 160-192 the lightning on her wrist tears; it bursts and throws the wave a hand's breadth back. The hand opens before her face, closes, goes down to the
// hilt (203), draws, and the blade takes the edge (208). Then both hands on the hilt: she holds it, and that is all she can do (SEAL0, the last pose: al_seal begins in it).
// Her body goes along the table in tools/story/j.json, the scene moves it; what touches something is a spot of the world here and is brought into her frame tick by tick (as in scarlet_op_h1.mjs)
import fs from 'node:fs';
import {q as quat, mul, rot} from './mboss_rig_math.mjs';
import {Rows, gaze} from './scarlet_op_b1.mjs';
const J = JSON.parse(fs.readFileSync(new URL('./story/j.json', import.meta.url), 'utf8')), T0 = 127, CUT = 240, END = 290, BURST = 192, DRAW = 204, MEET = 208;
const DEG = Math.PI / 180, clamp = (x, a, b) => Math.max(a, Math.min(b, x)), len = v => Math.hypot(...v), norm = v => v.map(x => x / len(v)), sub = (a, b) => a.map((x, i) => x - b[i]), add = (a, b) => a.map((x, i) => x + b[i]), mulv = (a, k) => a.map(x => x * k), cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const line = (R, t) => { let i = 0; while (i < R.length - 2 && R[i + 1][0] <= t) i++; const [a, ...p] = R[i], [b, ...q] = R[i + 1], u = clamp((t - a) / (b - a), 0, 1); return p.map((x, j) => x + (q[j] - x) * u); };
// (the corners of the table are rounded a little, here and in the scene, but for the tick in which she comes against the wave)
export const way = t => { const v = [-1, 0, 1].map(d => line(J.hr, t < 132 ? Math.min(132, t + d) : Math.max(132, t + d))), [x, y, z] = [0, 1, 2].map(j => (v[0][j] + 2 * v[1][j] + v[2][j]) / 4); return {x, y, z}; };
// she always looks north: her left is west. A spot of the world beside her place; the way back into her frame (left, up, back)
const beside = ({x, z}, left, ahead, up = 0) => [x - left, 201 + up, z - ahead], near = ({x, y, z}, P) => [x - P[0], P[1] - y, P[2] - z];
const within = (chest, neck, to, most = 64 * DEG) => { const f = rot(chest, [0, 0, -1]), d = to.map((x, i) => x - neck[i]), a = Math.atan2(-f[0], -f[2]), b = Math.atan2(-d[0], -d[2]) - a, y = a + clamp(b - 2 * Math.PI * Math.round(b / 2 / Math.PI), -most, most), r = Math.hypot(d[0], d[2]); return [neck[0] - r * Math.sin(y), to[1], neck[2] - r * Math.cos(y)]; };

export default ({SHEATHED, ST, FULL, Keys, clip, nP, nF, nH, kOf, blade}, LEN) => {
  const SHE = [281.2, 202.5, 436.2], spot = (T, left, ahead) => beside(way(T), left, ahead), hand = (T, left, up, ahead) => beside(way(T), left, ahead, up);
  const s = new Rows({hip: [0, -.12, 0], rot: [-28, 6, 0], tor: [-14, 6, 0], head: [0, 0, 0], look: [281.0, 202.0, 442], wl: 1, lf: 1, L: spot(127, .16, .30), R: spot(127, -.2, -.5), legL: [10, .02, .8], legR: [-46, .02, .95],
    aL: [70, 20, .7], aR: [-50, 40, .93], pL: [.3, -.7, -.7], pR: [.7, -.6, .3], kL: [.16, 0, -1], kR: [-.28, 0, -1], hL: hand(132, .32, 1.52, .56), wL: 0, G: [.30, .9, -.3], B: [.3, .9, -.2], E: [0, 0, -1], gR: 0, hsR: 0, hiL: 0, sh: 1, shW: 0,
    hatT: [0, 0, 0], hairS: 1, skW: 1, br: 0});
  for (const r of Object.values(s.k)) r[0][0] = T0;
  const put = {[T0]: {face: 'calm', sword: 'sheathed', hold: 0, hL: 'grip', hR: 'open'}};
  // ---- 127-132 through the air, low, the body ahead of the legs; the left forearm comes up before her, the right hand goes to the scabbard
  s.at(130, {rot: [-14, 20, 0], tor: [-10, 8, 0], legL: [54, .02, .78], legR: [-40, .04, .97], aR: [20, 14, .9]});
  s.at(131, {wL: 1}).hold(128, 'hsR').at(131, {hsR: 1}); put[130] = {hR: 'grip'}; s.at(131, {L: spot(131.4, .18, .42), R: spot(131.4, -.20, -.52)}, 'l').hold(130, 'lf').at(131.6, {lf: 0}, 'l');
  // ---- 132-150 against it: the knees give, the whole body goes back behind the arm; the feet are pushed over the water with her
  for (let t = 131; t <= 152; t++) s.at(t, {L: spot(t, .18, .40), R: spot(t, -.20, -.52), hL: hand(t, .32, 1.50 + (t === 133 ? -.02 : 0), t === 131 ? .50 : .55)}, 'l');
  s.at(132, {hip: [0, -.18, .02], rot: [-8, 26, 0], tor: [-8, 4, 0], head: [0, 0, 0]}).at(134, {hip: [0, -.30, .10], rot: [-4, 30, 0], tor: [-2, 6, 0], head: [-6, 0, 0], hairS: 1, skW: 1}).at(138, {hip: [0, -.28, .05], rot: [-6, 30, 0], tor: [-6, 6, 0], head: [0, 0, 0]}).at(146, {hip: [0, -.25, 0], rot: [-8, 30, 0], tor: [-7, 6, 0], hairS: .6, skW: .6});
  // ---- 150-190 she stands under it: a slow breath, the arm trembles (in `pose`), the eyes go to the wrist (166)
  s.hold(131, 'look').at(133, {look: SHE}).hold(158, 'look').at(166, {look: hand(166, .36, 1.42, .66)}); s.at(158, {hip: [0, -.26, .005], tor: [-6, 6, 0]}).at(172, {hip: [0, -.245, -.005], tor: [-8, 6, 0], hairS: .4, skW: .4}).at(184, {hip: [0, -.255, 0], tor: [-7, 5, 0]});
  s.hold(191, 'L', 'R', 'hL', 'hip', 'rot', 'tor', 'head', 'look', 'pL');
  // ---- 192-203 it bursts: the arm flies up and back, the wave a hand's breadth away from her; the open hand before her eyes; it closes; down to the hilt, the hips turn in under it
  s.at(BURST + 2, {hL: hand(BURST + 2, .36, 1.62, .28), hip: [0, -.22, .04], tor: [-4, 0, 0], rot: [-8, 24, 0], head: [-5, 0, 0]}).at(BURST + 5, {hL: hand(BURST + 5, .25, 1.55, .40), tor: [-9, 4, 0], hip: [0, -.21, .02], look: hand(BURST + 5, .25, 1.62, .42), head: [0, 0, 0]}).hold(BURST + 8, 'hL', 'look');
  put[BURST + 1] = {hL: 'open'}; put[BURST + 8] = {hL: 'grip'}; s.at(BURST + 9.6, {hL: hand(BURST + 9.6, .42, 1.22, .56)}).hold(BURST + 9, 'wL', 'aL').at(BURST + 11, {wL: 0, aL: [40, -30, .8]}).hold(BURST + 8, 'hiL').at(DRAW - 1, {hiL: 1}); s.at(BURST + 11, {look: SHE});
  s.at(DRAW - 1, {hip: [0, -.30, .02], rot: [-10, 34, 0], tor: [-12, 18, 0], pL: [.9, -.4, .1]});
  // ---- 204-216 the draw, from her right hip up across the edge: 208 it stands on it. Then the right hand comes to the hilt, she gives way half a step and holds
  put[DRAW - 1] = {hold: 0}; put[DRAW] = {sword: 'hand', hold: 1, hL: 'grip'}; s.hold(DRAW - 1, 'hiL').at(DRAW, {hiL: 0}, 'l'); s.k.shW = [[T0, [0], 'l', 0], [DRAW - 1, [0], 'l', 0], [DRAW, [1], 'l', 0], [DRAW + 1.4, [0], 'l', 0]]; s.k.sh = [[T0, [1], 'l', 0], [DRAW, [.85], 'l', 0], [DRAW + 1.4, [0], 'l', 0]];
  // the blade across the edge: P the place where they touch (her left, up, ahead), along: so far from the grip
  const on = (T, [l, u, f], Bd, along) => { const b = norm(Bd), P = [l, u, -f]; return {G: sub(P, mulv(b, along)), B: b}; };
  s.at(DRAW, {G: [-.24, .98, -.36], B: [-.50, -.36, .70], E: [0, .8, .4]}).at(DRAW + 1.6, {G: [-.10, 1.04, -.62], B: [-.86, -.10, -.36], E: [.2, 0, -1]}).at(DRAW + 3, {G: [.10, 1.06, -.62], B: [-.30, .50, -.80], E: [.6, .4, -.6]});
  const HOLD = [.36, .90, -.24];
  s.at(MEET, {...on(MEET, [.24, 1.56, .78], HOLD, .62), E: [0, 0, -1], hip: [0, -.22, .02], rot: [-10, 4, 0], tor: [-14, -8, 0], aR: [30, 20, .8], hairS: .8, skW: .8});
  s.hold(DRAW + 1, 'hsR').at(DRAW + 3, {hsR: 0}).hold(MEET - 2, 'gR').at(MEET + 3, {gR: 1}); put[MEET + 1] = {hR: 'grip'};
  s.at(MEET + 3, {...on(MEET + 3, [.34, 1.60, .78], HOLD, .64), hip: [0, -.34, .08], rot: [-6, 2, 0], tor: [-12, -12, 0], head: [-3, 0, 0]}).at(MEET + 8, {...on(MEET + 8, [.38, 1.63, .79], HOLD, .64), hip: [0, -.32, .04], rot: [-10, 0, 0], tor: [-18, -12, 0], head: [0, 0, 0]});
  s.at(MEET - 3, {L: spot(191, .18, .40), R: spot(191, -.20, -.52)}).at(MEET + 1, {R: spot(214, -.24, -.50)}, 'c', .05).at(MEET, {}).at(MEET + 2, {L: spot(212, .20, .34)}); for (let t = MEET + 3; t <= 220; t++) s.at(t, {L: spot(t, .20, .34), R: spot(t, -.24, -.50)}, 'l');
  // ---- 220-290 she holds: it presses, she gives a hand's breadth and takes it back (small: the pose stays the same); from 268 on SEAL0
  const LAST = {...on(290, [.38, 1.63, .79], HOLD, .64), hip: [0, -.33, .03], rot: [-11, 0, 0], tor: [-19, -12, 0], head: [0, 0, 0], hairS: .4, skW: .4};
  s.at(228, {hip: [0, -.345, .055], tor: [-16, -12, 0], hairS: .4, skW: .4}).at(238, LAST).at(250, {hip: [0, -.35, .05], tor: [-17, -12, 1]}).at(262, LAST).hold(290, 'hip', 'tor');
  s.hold(234, 'E').at(246, {E: [1, 0, -.3]});                              // the lens of play stands behind him: with the edge straight ahead the blade was a hair there. It turns about itself while the lens goes round her (SEAL0 ends the same way)

  // the way of the blade and its edge, as in scarlet_op_h1.mjs: between two keys far apart it goes evenly over the great circle; the edge goes with it and turns about the blade no faster than ROLL a tick
  const ROLL = 42 * DEG, dot = (a, b) => a.reduce((x, y, i) => x + y * b[i], 0), about = (v, n, a) => { const c = Math.cos(a), k = Math.sin(a), d = dot(v, n) * (1 - c), x = cross(n, v); return v.map((y, i) => y * c + x[i] * k + n[i] * d); };
  const wayOfBlade = t => { const ks = s.k.B; let i = ks.length - 1; while (i > 0 && ks[i][0] > t) i--; const a = norm(ks[i][1]), b = ks[i + 1] && norm(ks[i + 1][1]); if (!b) return a; const w = Math.acos(clamp(dot(a, b), -1, 1)); if (w < 60 * DEG) return norm(s.val('B', t)); return about(a, norm(cross(a, b)), w * clamp((t - ks[i][0]) / (ks[i + 1][0] - ks[i][0]), 0, 1)); };
  const flat = (e, b) => sub(e, mulv(b, dot(e, b))), EDGE = [];
  for (let t = T0; t <= END; t++) {
    const b = wayOfBlade(t), want = flat(s.val('E', t), b); if (t === T0 || t === DRAW) { EDGE[t] = norm(want); continue; }
    const was = wayOfBlade(t - 1), n = cross(was, b), k = len(n), e = norm(flat(k > 1e-6 ? about(EDGE[t - 1], mulv(n, 1 / k), Math.atan2(k, dot(was, b))) : EDGE[t - 1], b)); EDGE[t] = len(want) < .15 ? e : about(e, b, clamp(Math.atan2(dot(cross(e, want), b), dot(e, want)), -ROLL, ROLL));
  }
  // how high the hips can be over the feet that stand: a leg does not get longer. The limit comes and goes by .02 a tick
  const room = t => { const c = s.get(t), W = way(t), y = c.rot[1] * DEG; if (c.lf > .5) return 9; return Math.min(...[['L', 1], ['R', -1]].map(([side, k]) => { const [a, up, b] = near(W, c[side]); return up + Math.sqrt(Math.max(.16, .555 - (a - c.hip[0] - k * .125 * Math.cos(y)) ** 2 - (b - c.hip[2] - k * .125 * Math.sin(y)) ** 2)) - .765625; })); };
  const ROOM = []; for (let t = T0; t <= END; t++) ROOM[t] = room(t);
  const low = t => { let m = 9; for (let k = -14; k <= 14; k++) if (ROOM[t + k] !== undefined) m = Math.min(m, ROOM[t + k] + .02 * Math.abs(k)); return m; };
  // the force that goes through her: a fine shaking of the arm and the breast, from the tick it holds her on
  const shake = t => { const k = t < 133 || (t > BURST && t < MEET) ? 0 : t < BURST ? 1 + .8 * clamp((t - 176) / 14, 0, 1) : t < 268 ? 1 : 1; return [Math.sin(t * 2.3) * k, Math.sin(t * 3.1 + 1) * k]; };
  const pose = t => {
    const c = {...s.get(t), B: wayOfBlade(t), E: EDGE[t]}, W = way(t); if (c.lf < .5) c.hip = [c.hip[0], Math.min(c.hip[1], low(t)), c.hip[2]];
    const [q1, q2] = shake(t), y = c.rot[1] * DEG, hip = [c.hip[0], c.hip[1], c.hip[2]], tor = [c.tor[0] + .5 * q1, c.tor[1] + .4 * q2, c.tor[2]], G = add(c.G, [.004 * q1, .005 * q2, 0]);
    const own = P => { const dx = P[0] - hip[0], dz = P[2] - hip[2]; return [dx * Math.cos(y) - dz * Math.sin(y), P[1], dx * Math.sin(y) + dz * Math.cos(y)]; };          // from her frame into the frame of her hips
    const P = mul(quat([0, c.rot[1], 0]), quat([c.rot[0], 0, c.rot[2]])), C = mul(P, quat(tor)), w = rot(P, [0, .1875, 0]), n = rot(C, [0, .5625, 0]), neck = [0, 1, 2].map(i => hip[i] + (i === 1 ? .765625 : 0) + w[i] + n[i]);
    const leg = (side, [a, out, k]) => { const l = .765625 * k; return [side * (.125 + out), .765625 - l * Math.cos(a * DEG), -l * Math.sin(a * DEG)]; }, sole = (side, at, air) => { const a = own(near(W, at)), e = leg(side, air); return a.map((x, i) => x + (e[i] - x) * c.lf); };
    const hilt = sub(G, mulv(norm(c.B), .17)), hL = add(near(W, c.hL), [.003 * q1, .005 * q2, 0]);
    return {pos: c.lf > 0 ? hip.map(x => x / kOf(c.lf)) : nP(...hip), rot: c.rot, tor, head: gaze(C, neck, within(C, neck, near(W, c.look))).map((x, i) => x * c.wl + c.head[i]), lf: c.lf, fL: nF('L', ...sole(1, c.L, c.legL)), fR: nF('R', ...sole(-1, c.R, c.legR)),
      aL: c.aL, aR: c.aR, pL: c.pL, pR: c.pR, kL: c.kL, kR: c.kR, plL: nH(...own(hL)), plwL: c.wL, plR: nH(...own(hilt)), plwR: c.gR, hiL: c.hiL, hsR: c.hsR, sh: c.sh, shW: c.shW, bwL: 0, bwR: 0, hatT: c.hatT, hairS: c.hairS, skW: c.skW, ...blade(G, c.B, {pos: hip, yaw: c.rot[1], edge: c.E})};
  };
  const base = FULL({...ST, ...SHEATHED}), part = (name, a) => { const keys = Keys(), had = Object.assign({}, ...Object.keys(put).filter(t => t <= a).sort((x, z) => x - z).map(t => put[t])); for (let t = a; t <= a + LEN[name]; t++) keys.k(t - a, {...(t === a ? {...base, ...had} : {}), ...pose(Math.min(END, t)), ...(t > a ? put[t] : {})}, 'l');
    return clip(name, keys, {blend: 1, flow: true, denseKeys: [], root: t => { const W = way(Math.min(END, t + a)); return {p: [280.5 - W.x, W.y - 201, W.z - 440.5], yaw: 180}; }}); };
  return [part('op_j', T0), part('op_j2', CUT)];
};
