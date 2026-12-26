// 홍련 in the first half of scene b (tools/story/scene_b1.py): out of the crack, the fall, the hand held out, the greeting, the walk round the player, the hairpin.
// Written in the scene's own ticks; the clip begins when she is first seen (story/b1.json: from). Her way over the ground is in that file too: the scene moves her body along it, and
// here a foot is put on a spot of the ground and brought into her frame tick by tick, so what stands stands. The player's clip (player_motion/cine/op_b1.mjs) uses the same helpers.
import fs from 'node:fs';
import {euler} from './player_motion/cine/lib.mjs';
import {q as quat, mul, rot} from './mboss_rig_math.mjs';

export const B1 = JSON.parse(fs.readFileSync(new URL('./story/b1.json', import.meta.url), 'utf8')), T0 = B1.from;
const DEG = Math.PI / 180, mix = (a, b, u) => a.map((x, i) => x + (b[i] - x) * u), clamp = (x, a, b) => Math.max(a, Math.min(b, x));
// a table [[tick, ...values], ...]: straight from row to row
export const along = (rows, t) => { let i = 0; while (i < rows.length - 2 && rows[i + 1][0] <= t) i++; const [a, ...p] = rows[i], [b, ...q] = rows[i + 1]; return mix(p, q, clamp((t - a) / (b - a), 0, 1)); };
// her body in tick t, right, up, ahead of the player's place: after the fall the corners of the table are rounded (as in scene_b1.py)
export const way = t => { const n = t < B1.still ? 0 : B1.soft, v = [0, 0, 0, 0]; for (let k = -n; k <= n; k++) along(B1.way, t + k).forEach((x, i) => { v[i] += x / (2 * n + 1); }); return {p: v.slice(0, 3), yaw: v[3]}; };
// a spot beside a body: `out` to its left (+) or right (-), `ahead` of it
export const beside = ({p, yaw}, out, ahead, h = 0) => { const s = Math.sin(yaw * DEG), c = Math.cos(yaw * DEG); return [p[0] - out * c + ahead * s, h, p[2] + out * s + ahead * c]; };

// Channels with keys of their own. A run of keys flows (cubic, never past a key); between two equal keys it rests. ease 'l': straight.
export class Rows {
  constructor(start) { this.k = Object.fromEntries(Object.entries(start).map(([n, v]) => [n, [[T0, [v].flat(), 'l', 0]]])); this.one = Object.entries(start).filter(([, v]) => typeof v === 'number').map(([n]) => n); }
  at(t, set, ease = 'c', arc = 0) {
    for (const [n, v] of Object.entries(set)) { const ks = this.k[n]; if (!ks) throw new Error(`no channel ${n}`); if (t < ks[ks.length - 1][0]) throw new Error(`${n}: a key at ${t} after ${ks[ks.length - 1][0]}`);
      const key = [t, [v].flat(), ease, arc]; if (key[1].length !== ks[0][1].length) throw new Error(`${n} at ${t}: ${v}`); if (t === ks[ks.length - 1][0]) ks[ks.length - 1] = key; else ks.push(key); }
    return this;
  }
  hold(t, ...ns) { for (const n of ns) this.at(t, {[n]: this.val(n, t)}); return this; }
  mv(t0, t1, set, ease = 'c', arc = 0) { return this.hold(t0, ...Object.keys(set)).at(t1, set, ease, arc); }
  val(n, t) {
    const ks = this.k[n]; let i = ks.length - 1; while (i > 0 && ks[i][0] > t) i--;
    const a = ks[i], b = ks[i + 1]; if (!b) return a[1];
    const h = b[0] - a[0], u = clamp((t - a[0]) / h, 0, 1), z = ks[i - 1], d = ks[i + 2], slope = (p, q, j) => (q[1][j] - p[1][j]) / (q[0] - p[0]);
    const lean = (p, q, r, j, l) => { if (!p || !r || l === 'l') return 0; const s0 = slope(p, q, j), s1 = slope(q, r, j); return s0 * s1 <= 0 ? 0 : 2 * s0 * s1 / (s0 + s1); };
    return a[1].map((x, j) => { const y = b[1][j]; let v = x + (y - x) * u;
      if (b[2] === 'c') { const m0 = lean(z, a, b, j, a[2]) * h, m1 = lean(a, b, d, j, d?.[2]) * h; v = (2 * u ** 3 - 3 * u * u + 1) * x + (u ** 3 - 2 * u * u + u) * m0 + (3 * u * u - 2 * u ** 3) * y + (u ** 3 - u * u) * m1; }
      return j === 1 && b[3] ? v + b[3] * 4 * u * (1 - u) : v; });
  }
  get(t) { return Object.fromEntries(Object.keys(this.k).map(n => { const v = this.val(n, t); return [n, this.one.includes(n) ? v[0] : v]; })); }
}
// The head's angles on a chest turned `chest` (neck: where it sits) so that the face looks at `to` (all in the figure's frame, +X its left, -Z ahead), within what a neck can do; roll: the head tipped to its right
export function gaze(chest, neck, to, roll = 0) {
  const up = rot(chest, [0, .17, 0]), d = to.map((x, i) => x - neck[i] - up[i]), n = Math.hypot(...d), iq = [-chest[0], -chest[1], -chest[2], chest[3]];
  const e = euler(mul(iq, mul(mul(quat([0, Math.atan2(-d[0], -d[2]) / DEG, 0]), quat([Math.asin(d[1] / n) / DEG, 0, 0])), quat([0, 0, roll]))), [0, 0, 0]);
  return [clamp(e[0], -42, 48), clamp(e[1], -78, 78), clamp(e[2], -25, 25)];
}
// the feet of a walk: {side: [[t0, t1, spot], ...]} for footfalls at the ticks `falls`, the first one with `first`; w = the width between them. A foot comes down where the body will be in the middle of its stand
export function gait(falls, first, w = .1, air = .42) {
  const out = {L: [], R: []}, p = i => falls[Math.min(i + 1, falls.length - 1)] - falls[Math.max(0, Math.min(i, falls.length - 2))];
  falls.forEach((t, i) => { const side = (i % 2 === 0) === (first === 'L') ? 'L' : 'R', cyc = 2 * p(i), dur = Math.round(cyc * air); out[side].push([t - dur, t, beside(way(t + (cyc - dur) / 2), side === 'L' ? w : -w, 0)]); });
  return out;
}

export default ({SHEATHED, ST, FULL, Keys, clip, nP, nF, nH, toRig}, LEN) => {
  const EYES = [0, 1.66, .2];                                    // the player's eyes, standing
  const s = new Rows({hip: [0, 0, 0], rot: [-8, 0, 0], tor: [-6, 8, 0], head: [0, 0, 0], look: [-.4, 2, 2.2], wl: 1, L: [0, 0, 0], R: [0, 0, 0], lf: 1, aL: [120, 30, .9], aR: [-30, 14, .9], hR: B1.fall[0].slice(1), wR: 1,
    pL: [.9, -.5, .2], pR: [.55, -.35, .75], bwL: 1, bwR: 0, hiL: 0, hatT: [0, 0, 0], br: 0, airL: [.12, .17, -.07], airR: [-.13, .33, .12]});
  // the pelvis `y` lower than on straight legs, so far behind a foot (`ahead` of her place) that its shin stands upright: there is no ankle, only then the sole lies flat
  const sit = (x, y, ahead = 0) => [x, y, Math.sqrt(Math.max(0, .1406 - (.375 + y) ** 2)) - ahead];
  const put = {58: {face: 'calm', hL: 'brim', hR: 'open'}};      // what switches: face, hands
  const foot = (side, t0, t1, ref, out, ahead, lift = .07) => s.mv(t0, t1, {[side]: beside(way(ref), side === 'L' ? out : -out, ahead)}, 'c', lift);
  const walk = (falls, first, lift, w) => { for (const [side, list] of Object.entries(gait(falls, first, w))) for (const [a, b, spot] of list) s.mv(a, b, {[side]: spot}, 'c', lift); };

  // ---- 58-88 the fall: her hand on the hat, the player at her right hand; the legs come down under her, she lands deep and slides half a step ----
  for (const [t, ...p] of B1.fall) s.at(t, {hR: p}, 'l');
  s.at(66, {airL: [.12, .2, -.1], airR: [-.13, .28, .1], rot: [-4, 0, 0], tor: [-4, 8, 0]}).at(73, {airL: [.16, .03, -.12], airR: [-.17, .05, .08], rot: [-2, 0, 0], tor: [-6, 6, 0]});
  s.at(69, {wR: 1}).at(73, {wR: 0, aR: [-24, 34, .9]});
  for (const t of [74, 76, 78, 81]) s.at(t, {L: beside(way(t), .17, .29), R: beside(way(t), -.18, -.33)}, 'l');
  s.at(72, {lf: 1}).at(74, {lf: 0}, 'l').at(73, {hip: [0, 0, 0]}).at(76, {hip: [0, -.27, .02]}, 'l').at(78, {hip: [0, -.41, .03]}).at(82, {hip: [0, -.385, .03]}).at(88, {hip: [0, -.33, .04]});
  s.at(76, {tor: [-18, 6, 0], rot: [-4, 0, 0], head: [0, 0, 0]}).at(79, {tor: [-32, 5, 2], head: [-6, 0, 0]}).at(84, {tor: [-26, 7, 1], head: [0, 0, 0]}).at(88, {tor: [-21, 6, 0]});
  s.at(77, {aR: [-6, 44, .92]}).at(81, {aR: [38, 22, .93]}).at(88, {aR: [30, 14, .92]});
  s.at(66, {look: [-.5, .4, 2.4]}).at(82, {look: [-1.1, .1, 2.6]});
  // ---- 84-118 is anything coming after them? round over the left shoulder to the sky they fell out of, half risen; then the breath goes out ----
  // (the points lie on one round way about her head, as far apart as the ticks: it is a turn of 140 degrees, and with fewer of them the head was up within two ticks)
  s.at(86, {look: [-2.0, -.06, 3.2]}).at(90, {look: [-2.8, 1.1, 2.5]}).at(94, {look: [-2.8, 2.5, .9]}).at(98, {look: [-1.65, 3.6, -.1]}).at(103, {look: [-.5, 5.2, -.6]}).at(105, {look: [-.5, 5.2, -.6]}).at(117, {look: [-2.2, .9, .3]}).at(119, {look: [-2.2, .8, .3]});
  foot('L', 88, 95, 104, .15, 0); foot('R', 95, 103, 105, .16, .05);
  s.at(97, {hip: [.01, -.14, .16], tor: [-4, -10, 0]}).at(104, {hip: sit(.02, -.02), tor: [5, -12, 0]}).at(113, {hip: sit(.03, -.028), tor: [-9, -6, 1], rot: [-2, 0, 0], head: [-7, 0, 2]}).at(120, {hip: sit(.03, -.01), tor: [-5, -4, 0], head: [0, 0, 0]});
  s.hold(103, 'bwL').at(122, {bwL: 0}).at(103, {aL: [80, 60, .92]}).at(114, {aL: [40, 34, .92]}).at(124, {aL: [8, 9, .96], pL: [.55, -.35, .75]});      // (the hand stays on the hat until the head comes down again)
  put[106] = {face: 'closed', hL: 'open'}; put[117] = {face: 'calm'};
  s.hold(97, 'aR').at(104, {aR: [2, 15, .95]}).at(113, {aR: [9, 8, .97]});
  // ---- 119-250 to the player: the eyes first, then the feet; she bends down and holds out her hand, and waits ----
  const SIT = [.06, 1.0, -.34];
  s.at(128, {look: SIT}); foot('L', 121, 130, 142, .14, -.02); foot('R', 130, 139, 142, .15, .03);
  s.at(132, {hip: sit(0, -.035), tor: [-6, -10, 0]}).at(141, {hip: sit(0, -.01, -.02), tor: [-7, 2, 0]});
  foot('R', 144, 152, 156, .16, .2); foot('L', 150, 157, 156, .16, -.17);
  s.at(158, {hip: sit(0, -.13, .2), tor: [-26, -20, 0]}).at(166, {hip: sit(0, -.14, .2), tor: [-29, -22, 0]});
  s.at(146, {aR: [14, 8, .95], pR: [.5, -.8, .3], hR: [-.1, .6, .7]}).hold(146, 'wR').at(156, {wR: 1}).at(163, {hR: [-.01, .86, .21]});
  s.at(146, {aL: [6, 9, .96]}).at(162, {aL: [22, 8, .93]});
  s.at(192, {hR: [-.01, .86, .21], hip: sit(0, -.14, .2), tor: [-29, -22, 0]}).at(200, {hR: [-.01, .93, .2], hip: sit(.02, -.125, .2), tor: [-27, -20, -1]}).at(209, {hR: [-.01, .86, .21], hip: sit(.02, -.14, .2), tor: [-29, -21, -1]});
  s.at(192, {head: [0, 0, 0]}).at(204, {head: [0, 0, -8]}).at(226, {head: [0, 0, -7]}).at(238, {head: [0, 0, 0]});
  put[230] = {face: 'smile'};
  // ---- 250-290 the pull: her weight goes down and back, the player comes up on her arm; she lets go ----
  for (const [t, ...p] of B1.pull) s.at(t, {hR: p});
  s.at(249, {hip: sit(.01, -.14, .2), tor: [-29, -22, 0]}).at(256, {hip: sit(0, -.17, .2), tor: [-31, -20, 0]}).at(264, {hip: [0, -.13, .17], tor: [-12, -24, 0]}).at(273, {hip: sit(0, -.03, .02), tor: [2, -28, 0]}).at(281, {hip: sit(0, -.012, .02), tor: [-3, -24, 0]}).at(290, {hip: sit(0, -.012, .02), tor: [-3, -8, 0]});
  foot('L', 250, 256, 273, .17, -.16, .05); foot('R', 260, 268, 276, .15, .06, .06);
  s.at(256, {look: SIT}).at(276, {look: EYES}); s.hold(250, 'aL').at(262, {aL: [4, 30, .92]}).at(282, {aL: [2, 10, .96]});
  s.hold(287, 'wR').at(297, {wR: 0, aR: [16, 11, .95], pR: [.55, -.35, .75]});
  // ---- 288-362 a step back, the hand to the brim, a bow of the head: her name ----
  foot('L', 286, 293, 300, .14, -.03); foot('R', 292, 299, 300, .15, .04);
  s.at(300, {hip: sit(.01, -.008, -.03), tor: [-4, 3, 0]});
  s.hold(301, 'aR', 'pR').at(306, {aR: [32, 32, .93]}).at(310, {aR: [62, 44, .9], pR: [.8, -.2, .3]}).at(314, {aR: [104, 40, .88]}).at(318, {aR: [128, 32, .9]}).hold(312, 'bwR').at(318, {bwR: 1});
  put[314] = {hR: 'brim'}; put[320] = {face: 'closed'}; put[338] = {face: 'smile'};
  s.hold(314, 'tor', 'head', 'hatT', 'hip').at(326, {tor: [-14, 1, 0], head: [-15, 0, 2], hatT: [-8, 8, .06], hip: sit(0, -.02, -.03)}).at(333, {tor: [-14, 1, 0], head: [-15, 0, 2], hatT: [-8, 8, .06], hip: sit(0, -.02, -.03)});
  s.at(345, {tor: [-4, 4, 0], head: [0, 0, 0], hatT: [0, 0, 0], hip: sit(.02, -.008, -.03)});
  s.hold(344, 'aR', 'bwR').at(350, {bwR: 0, aR: [92, 44, .88]}).at(361, {aR: [9, 9, .96], pR: [.55, -.35, .75]}); put[349] = {hR: 'open'}; put[372] = {face: 'calm'};
  // ---- 366-450 she listens: the weight on the left leg, the left hand finds the sword ----
    s.hold(368, 'hip', 'rot', 'tor').at(382, {hip: sit(.05, -.008, -.03), rot: [-1, -5, 2.6], tor: [-3, 6, -5]}).at(420, {hip: sit(.05, -.008, -.03), rot: [-1, -5, 2.6], tor: [-3, 6, -5]}).at(436, {hip: sit(.03, -.01, -.03), rot: [-1, -2, 1.2], tor: [-5, 5, -2]});
  foot('R', 371, 379, 382, .17, .07, .04);
  s.hold(384, 'hiL', 'aL').at(390, {aL: [26, 26, .88]}).at(396, {hiL: 1});
  // ---- 452-528 the name: her head tips, she looks for it in the sky, comes back ----
  s.hold(456, 'head', 'look', 'tor').at(467, {head: [2, 0, -14], tor: [-3, 3, -2]}).at(484, {head: [2, 0, -14], look: EYES}).at(494, {look: [-1.6, 2.5, -1], head: [0, 0, -9]}).at(509, {look: [-1.5, 2.5, -1], head: [0, 0, -9]}).at(519, {look: EYES, head: [-7, 0, 0]}).at(528, {head: [0, 0, 0], tor: [-4, 6, 0]});
  s.hold(484, 'hip', 'rot').at(500, {hip: sit(-.01, -.01, -.03), rot: [-1, 3, -1]}).at(530, {hip: sit(.01, -.012, -.03), rot: [0, 0, 0]});
  // ---- 534-648 round the player: a stroll, the eyes stay; behind the right shoulder she stops and looks at the sword on the back ----
  walk([545, 554, 563, 572, 581, 590, 599, 608], 'L', .06, .09); foot('L', 612, 619, 626, .14, 0, .05); foot('R', 618, 626, 626, .16, .06, .05);
  for (let t = 540; t <= 612; t += 1) { const a = 2 * Math.PI * (t - 545) / 18, k = Math.min(1, (t - 540) / 8, (612 - t) / 8);
    s.at(t, {hip: [.018 * k * Math.sin(a), -.022 - k * (.008 - .012 * Math.cos(2 * a)), .03], rot: [-2 * k, -4 * k * Math.cos(a), 1.4 * k * Math.sin(a)], tor: [-4, 6 + k * (14 + 5 * Math.cos(a)), 0], aR: [9 - 13 * k * Math.cos(a - .3), 8, .96]}, 'l'); }
  s.hold(556, 'look').at(586, {look: [.06, 1.72, .05]}).at(600, {look: [.1, 1.5, -.2]}).at(612, {look: [.14, 1.45, -.24]}).at(630, {look: [-.1, 1.05, -.24]}).at(641, {look: [.05, 1.6, -.1]}).at(650, {look: [.02, 1.6, -.15]});
  put[568] = {face: 'smile'}; put[618] = {face: 'calm'};
  s.at(624, {hip: sit(.03, -.03), rot: [-1, 0, 1.5], tor: [-14, 2, 2], head: [0, 0, 7]}).at(634, {hip: sit(.03, -.03), rot: [-1, 0, 1.5], tor: [-14, 0, 2], head: [0, 0, 7]}).at(645, {hip: sit(0, -.012), rot: [0, 0, 0], tor: [-4, 6, 0], head: [0, 0, 0]});
  s.at(622, {aR: [10, 9, .96]});
  // ---- 648-832 on behind the back; the hairpin stops her: the finger comes up to it, does not touch it, and goes down again ----
  walk([657, 666, 675, 684, 693], 'R', .06, .09); foot('L', 694, 702, 706, .15, -.04, .05); foot('R', 701, 709, 710, .16, .1, .05);
  for (let t = 652; t <= 692; t += 1) { const a = 2 * Math.PI * (t - 666) / 18, k = Math.min(1, (t - 652) / 8, (692 - t) / 8);
    s.at(t, {hip: [.018 * k * Math.sin(a), -.022 - k * (.008 - .012 * Math.cos(2 * a)), .04], rot: [-2 * k, -4 * k * Math.cos(a), 1.4 * k * Math.sin(a)], tor: [-4, 6 + k * (14 + 5 * Math.cos(a)), 0], aR: [9 - 11 * k * Math.cos(a - .3), 8, .96]}, 'l'); }
  const PIN = [.17, 1.86, -.27];
  s.at(664, {look: [0, 1.6, -.15]}).at(678, {look: [0, 1.84, -.3]}).at(700, {look: PIN}).at(708, {look: [-.12, 1.66, .1]}).at(734, {look: [-.12, 1.66, .1]}).at(742, {look: PIN});
  s.at(708, {hip: sit(.03, -.012, -.04), rot: [0, -3, 1.5], tor: [-6, 0, -2], head: [0, 0, 0]}).at(734, {hip: sit(.03, -.012, -.04), rot: [0, -3, 1.5], tor: [-6, 0, -2], head: [0, 0, 0]}).at(752, {hip: sit(.01, -.02, -.04), rot: [-5, -24, 0], tor: [-7, 0, 1], head: [0, 0, 5]});
  s.hold(738, 'aR', 'pR').at(738, {hR: [-.45, 1.2, -.86]}).at(746, {hR: [-.27, 1.6, -.73], pR: [.6, -.8, .3]}).at(754, {hR: [-.14, 1.8, -.64]}).hold(738, 'wR').at(747, {wR: 1});
  s.at(774, {hR: [-.14, 1.8, -.64]}).at(784, {hR: [-.05, 1.84, -.71]}).at(794, {hR: [-.12, 1.79, -.64]}).at(812, {hR: [-.12, 1.79, -.64]}).at(824, {hR: [-.45, 1.25, -.86]});
  s.hold(812, 'wR', 'aR').at(828, {wR: 0, aR: [9, 9, .96]});
  s.at(776, {tor: [-7, 0, 1], hip: sit(.01, -.02, -.04)}).at(788, {tor: [-6, 2, 1], hip: sit(.02, -.026, -.04)}).at(812, {tor: [-7, 0, 1], hip: sit(.01, -.02, -.04)}).hold(812, 'rot', 'head').at(826, {tor: [-3, 0, 0], hip: sit(.01, -.012, -.04), rot: [0, 0, 0], head: [0, 0, 0]});
  put[818] = {face: 'smile'};
  // ---- 832-900 pleased; she gives the pin room, and stands as the second half finds her ----
  foot('R', 832, 840, 850, .14, -.05, .05); foot('L', 840, 848, 858, .14, -.03, .05); foot('R', 848, 856, 866, .16, .12, .05); foot('L', 856, 863, 866, .155, 0, .04);
  s.at(836, {look: PIN}).at(848, {look: [.05, 1.68, .1]}).at(884, {look: [.05, 1.68, .1]}).at(897, {look: [.1, 1.66, .3]});
  s.at(850, {hip: [0, -.025, .06], tor: [-3, 4, 0]}).at(870, {hip: [.055, -.012, .06], rot: [-1, -5, 2.6], tor: [-3, 6, -5], head: [0, 0, 1]});
  put[882] = {face: 'calm'};

  const chest = c => mul(mul(quat([0, c.rot[1], 0]), quat([c.rot[0], 0, c.rot[2]])), quat(c.tor));
  const pose = t => {
    const c = s.get(t), W = way(t), yaw = c.rot[1] * DEG, b = c.br * Math.sin(2 * Math.PI * t / 74), hip = [c.hip[0], c.hip[1] + .003 * b, c.hip[2]], tor = [c.tor[0] + .9 * b, c.tor[1], c.tor[2]];
    const own = S => { const [x, y, z] = toRig(W, S), dx = x - hip[0], dz = z - hip[2]; return [dx * Math.cos(yaw) - dz * Math.sin(yaw), y, dx * Math.sin(yaw) + dz * Math.cos(yaw)]; };      // a point of the stage in her pelvis' frame
    const pelvis = mul(quat([0, c.rot[1], 0]), quat([c.rot[0], 0, c.rot[2]])), C = mul(pelvis, quat(tor)), w = rot(pelvis, [0, .1875, 0]), n = rot(C, [0, .5625, 0]), neck = [0, 1, 2].map(i => hip[i] + (i === 1 ? .765625 : 0) + w[i] + n[i]);
    const g = gaze(C, neck, toRig(W, c.look)), sole = side => mix(own(c[side]), c['air' + side], c.lf);
    return {pos: nP(...hip), rot: c.rot, tor, head: g.map((x, i) => x * c.wl + c.head[i]), fL: nF('L', ...sole('L')), fR: nF('R', ...sole('R')), lf: c.lf, aL: c.aL, aR: c.aR, plR: nH(...own(c.hR)), plwR: c.wR, pL: c.pL, pR: c.pR,
      bwL: c.bwL, bzL: 50, bwR: c.bwR, bzR: 30, hiL: c.hiL, hatT: c.hatT};
  };
  const keys = Keys(), base = FULL({...ST, ...SHEATHED});
  s.at(100, {br: 0}).at(120, {br: 1});
  for (let t = T0; t <= T0 + LEN.op_b1; t++) keys.k(t - T0, {...(t === T0 ? base : {}), ...pose(t), ...put[t]}, 'l');
  return [clip('op_b1', keys, {blend: 1, flow: true, denseKeys: [], root: t => way(t + T0)})];      // (a row in every tick says how she moves, not that the rig needs a key in every tick)
};
