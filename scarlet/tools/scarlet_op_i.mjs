// 홍련's farewell before the gate: op_i (tools/story/scene_i.py), written in the ticks of the scene: the clip begins with BEGIN.hr, when she comes out of the vortex.
// Her way over the ground is in tools/story/i.json, the scene moves her body along it; a foot stands on a spot of the world and is brought into her frame tick by tick. The body goes along the bed of the
// water (`floor`), so that a foot between the stones stands in it: a stone is STEP higher. The player's clip (player_motion/cine/op_i.mjs) uses the same helpers.
import fs from 'node:fs';
import {SK, HIP_Y} from './scarlet_pose.mjs';
import {q, mul, rot, add} from './mboss_rig_math.mjs';
import {euler} from './player_motion/cine/lib.mjs';

export const PLACES = JSON.parse(fs.readFileSync(new URL('./story/i.json', import.meta.url), 'utf8')), FLOOR = PLACES.floor, STEP = 201.008 - FLOOR;
const DEG = Math.PI / 180;
export const clamp = (x, a, b) => Math.max(a, Math.min(b, x)), sm = u => { const x = clamp(u, 0, 1); return x * x * (3 - 2 * x); }, mix = (a, b, u) => a.map((x, i) => x + (b[i] - x) * u);

// Channels with keys of their own: at(tick, {channel: value}, ease). A run of keys flows (cubic, never past a key), between two equal keys it rests; 'l': straight, 'o' quick and then slower. hold: as it is until then
export class Rows {
  constructor(start) { this.k = Object.fromEntries(Object.entries(start).map(([n, v]) => [n, [[0, [v].flat(), 'l']]])); this.one = Object.entries(start).filter(([, v]) => typeof v === 'number').map(([n]) => n); }
  at(t, set, ease = 'c') {
    for (const [n, v] of Object.entries(set)) { const ks = this.k[n], last = ks?.[ks.length - 1]; if (!ks) throw new Error(`no channel ${n}`); if (t < last[0]) throw new Error(`${n}: a key at ${t} after ${last[0]}`);
      const key = [t, [v].flat(), ease]; if (key[1].length !== ks[0][1].length) throw new Error(`${n} at ${t}: ${v}`); if (t === last[0]) ks[ks.length - 1] = key; else ks.push(key); }
    return this;
  }
  hold(t, ...ns) { for (const n of ns) this.at(t, {[n]: this.k[n].at(-1)[1]}); return this; }
  mv(t0, t1, set, ease = 'c') { return this.hold(t0, ...Object.keys(set)).at(t1, set, ease); }
  val(n, t) {
    const ks = this.k[n]; let i = ks.length - 1; while (i > 0 && ks[i][0] > t) i--;
    const a = ks[i], b = ks[i + 1]; if (!b) return a[1];
    const h = b[0] - a[0], u = clamp((t - a[0]) / h, 0, 1), z = ks[i - 1], d = ks[i + 2], slope = (p, r, j) => (r[1][j] - p[1][j]) / (r[0] - p[0]);
    if (b[2] === 'l') return mix(a[1], b[1], u);
    if (b[2] === 'o') return mix(a[1], b[1], 1 - (1 - u) ** 2);
    const lean = (p, r, s, j, l) => { if (!p || !s || l === 'l') return 0; const s0 = slope(p, r, j), s1 = slope(r, s, j); return s0 * s1 <= 0 ? 0 : 2 * s0 * s1 / (s0 + s1); };
    return a[1].map((x, j) => { const y = b[1][j], m0 = lean(z, a, b, j, a[2]) * h, m1 = lean(a, b, d, j, d?.[2]) * h; return (2 * u ** 3 - 3 * u * u + 1) * x + (u ** 3 - 2 * u * u + u) * m0 + (3 * u * u - 2 * u ** 3) * y + (u ** 3 - u * u) * m1; });
  }
  get(t) { return Object.fromEntries(Object.keys(this.k).map(n => { const v = this.val(n, t); return [n, this.one.includes(n) ? v[0] : v]; })); }
}
// a way of the table: tick -> [x, z, yaw] (the curve of scene_i.py)
export const wayOf = who => { const r = new Rows({p: PLACES[who][0].slice(1)}); r.k.p = PLACES[who].map(([t, ...v]) => [t, v, 'c']); return t => r.val('p', t); };
// how high a sole stands at a spot of the ground: on a stone, or in the water
export const onStone = (x, z) => PLACES.stones.some(([cx, cz, a, b]) => Math.abs((x - cx) / a) ** 2.6 + Math.abs((z - cz) / b) ** 2.6 < 1);
export const spot = (x, z) => [x, onStone(x, z) ? STEP : 0, z];
// a spot beside a body: `out` to its left (+) or right (-), `ahead` of it
export const beside = ([x, z, yaw], out, ahead) => { const s = Math.sin(yaw * DEG), c = Math.cos(yaw * DEG); return spot(x + out * c - ahead * s, z + out * s + ahead * c); };
// a foot: where it stands first, then its steps [leaves, lands, spot, lift]: up at once and down late, over what lies between
export const foot = (from, steps) => t => { let a = from; for (const [t0, t1, b, lift = .07] of steps) { if (t <= t0) break;
  if (t < t1) { const u = (t - t0) / (t1 - t0), k = sm(u), v = mix(a, b, k); v[1] = a[1] + (b[1] - a[1]) * sm(b[1] > a[1] ? u * 1.7 : u * 1.7 - .7) + lift * Math.sin(Math.PI * u) ** .7; return v; } a = b; } return a; };
// the steps of a walk along `way`: a foot comes down at every tick of `falls`, the first one is `first`, w beside the line, where the body is in the middle of its stand
export const gait = (way, falls, first, w = .1, air = .42, lift = .1) => { const out = {L: [], R: []}, p = i => falls[Math.min(i + 1, falls.length - 1)] - falls[Math.max(0, Math.min(i, falls.length - 2))];
  falls.forEach((t, i) => { const side = (i % 2 === 0) === (first === 'L') ? 'L' : 'R', cyc = 2 * p(i), dur = Math.round(cyc * air); out[side].push([t - dur, t, beside(way(t + (cyc - dur) / 2), side === 'L' ? w : -w, 0), lift]); }); return out; };
// where a walk is, in steps: whole numbers = a foot comes down, even ones = the first foot of the list
export const phase = falls => t => { let i = 0; while (i < falls.length - 2 && falls[i + 1] <= t) i++; return i + (t - falls[i]) / (falls[i + 1] - falls[i]); };
// how high the hips have to be: over the lower one of the two feet, or where it goes down next
export const under = (L, R) => { const low = t => Math.min(L(t)[1] > STEP ? STEP : L(t)[1], R(t)[1] > STEP ? STEP : R(t)[1]); return t => { let s = 0; for (let k = -4; k <= 4; k++) s += low(t + k); return s / 9; }; };

export const HER = wayOf('hr'), HIM = wayOf('av');
export const BEGIN = {hr: PLACES.hr[0][0], av: PLACES.av[0][0]};
export const STAND = 200;                                       // a tick at which the two stand and talk
export const FALLS = {hr: [[41, 47, 53, 59, 65, 71, 77, 84, 91], [1008, 1014, 1021, 1028, 1035, 1042]], av: [[27, 33, 39, 45, 51, 57, 63, 69, 76, 83]]};

export default ({SHEATHED, ST, FULL, Keys, clip, nP, nF, nH}, LEN) => {
  const near = (t, [X, Y, Z]) => { const [x, z, y] = HER(t), c = Math.cos(y * DEG), s = Math.sin(y * DEG); return [(X - x) * c + (Z - z) * s, Y, (X - x) * s - (Z - z) * c]; };      // a spot of the world (Y over the bed) in her frame [left, up, back]
  const w = (x, y, z) => [x, y - FLOOR, z];                         // a point of the world, its height over the bed
  const PUT = {}, put = (t, o) => { PUT[t] = {...PUT[t], ...o}; }, blink = (t, to = 'calm', n = 2) => { put(t, {face: 'closed'}); put(t + n, {face: to}); };
  // what she looks at
  const him = (t, up = 1.62) => { const [x, z] = HIM(t || STAND); return [x, up + STEP, z]; }, GATE = w(890.5, 204.6, 102.5), SOUTH = w(890.6, 201.9, 118), GORGE = w(884, 208, 98), ASIDE = w(890.4, 201.6, 115.5);
  const s = new Rows({hip: [0, -.03, .02], rot: [-2, 0, 0], tor: [-3, 0, 0], head: [0, 0, 0], look: SOUTH, wl: 1, aL: [10, 3, .95], aR: [6, 10, .9], pL: [.3, -.3, .9], pR: [.55, -.35, .75], hsR: 1, hiL: 0, bwR: 0, hatT: [0, 0, 0], sh: 1, shW: 0,
    hL: [.15, 1.1, -.31], wL: 0, br: 0, strut: 1});
  const EASY = {hip: [.045, -.008, .055], rot: [0, -5, 2.5], tor: [-3, 2, -5], aL: [10, 3, .95], aR: [6, 10, .9], pL: [.3, -.3, .9]};       // op_stand's pose (tools/scarlet_op_walk.mjs): the weight on the left leg
  const OTHER = {hip: [-.04, -.010, .05], rot: [0, 6, -2.2], tor: [-3, -3, 4]};                                                          // and on the right one

  // ---- the feet: out of the vortex; round to him; the few steps past him to the great stone; half round; round to him
  const g = gait(HER, FALLS.hr[0], 'L', .1, .54), h = gait(HER, FALLS.hr[1], 'R', .1, .54), at = (t, out, ahead) => beside(HER(t), out, ahead), A = 112, D = 1056, E = 1150, F = 1254;
  const FL = [...g.L, [97, 104, at(A, .165, .07), .06], [170, 177, at(A, .19, .02), .04], [250, 257, at(A, .165, .07), .03], ...h.L, [1046, 1053, at(D, .165, .06), .05], [1138, 1146, at(E, .17, .05), .06], [1238, 1245, at(F, .165, .06), .06]];
  const FR = [...g.R, [103, 110, at(A, -.155, .15), .06], [177, 184, at(A, -.17, -.02), .04], [243, 250, at(A, -.155, .15), .04], ...h.R, [1052, 1059, at(D, -.155, .13), .05], [1146, 1154, at(E, -.16, .13), .06], [1245, 1253, at(F, -.155, .13), .06]];
  const L = foot(at(41, .1, 0), FL.sort((a, b) => a[0] - b[0])), R = foot(at(41, -.1, -.3), FR.sort((a, b) => a[0] - b[0])), up = under(L, R);

  // ---- 42-112 out of the light, on over the stones; she stops, a long breath goes out, and she turns to him
  s.at(80, {strut: 1, look: SOUTH}).at(96, {strut: 0, look: him(100)}); s.at(84, {hip: [0, -.03, .02], rot: [-2, 0, 0], tor: [-3, 0, 0], br: 0}).at(98, {hip: [.01, -.014, .05], tor: [1, 4, 0], rot: [0, 0, 0]}).at(110, {hip: [.03, -.012, .055], rot: [0, -3, 1.6], tor: [-6, 3, -3], br: 1});
  // 「낭자, 수고 많았네」: a slow nod
  s.at(112, {head: [0, 0, 0]}).at(120, {head: [-11, 0, 1]}).at(131, {head: [0, 0, 1]}); s.at(134, {...pick(EASY, 'hip', 'rot', 'tor')}); put(128, {face: 'closed'}); put(131, {face: 'smile'});
  // ---- 169 「오해를 푼 것 같아 다행이구만」: over the right shoulder to the gate; a breath of relief; to him again
  s.hold(164, 'look', 'rot', 'tor', 'hip').at(184, {look: GATE}).at(180, {rot: [0, 12, -1], tor: [-2, 14, 0], hip: [-.02, -.01, .05]}); s.hold(206, 'look', 'rot', 'tor', 'hip').at(214, {tor: [2, 13, 1]}).at(226, {tor: [-6, 8, 1]}).at(224, {look: him(224), rot: [0, 6, -2]}); s.at(244, {...pick(EASY, 'hip', 'rot', 'tor')});
  blink(186); blink(216, 'smile', 3);
  // ---- 258 「내가 힘을 쓸 수 없는 상황에서 …」: the left hand comes up, closes, opens: nothing holds it any more
  const PALM = [.21, 1.20 + STEP, -.45];
  s.hold(256, 'look', 'aL', 'pL', 'wL', 'head', 'tor', 'rot', 'hip').at(268, {look: him(0, 1.5)}).at(276, {wL: 1, hL: PALM, pL: [.3, -1, .3]}).at(278, {tor: [-7, 4, -2], rot: [0, -4, 1.5], head: [0, 0, 0]}); put(262, {face: 'calm'}); blink(300);
  s.hold(268, 'look').at(279, {look: w(890.95, 202.22, 109.0)}); put(286, {hL: 'grip'}); put(294, {hL: 'open'}); put(303, {hL: 'grip'}); put(311, {hL: 'open'});
  const SHUT = {hL: [.18, 1.15 + STEP, -.37], pL: [.3, -1, .3]}, WIDE = {hL: [.26, 1.25 + STEP, -.50], pL: [.85, -.8, .2]};
  s.hold(284, 'hL', 'pL').at(289, SHUT).hold(292, 'hL', 'pL').at(298, WIDE).hold(301, 'hL', 'pL').at(306, SHUT).hold(308, 'hL', 'pL').at(315, WIDE); s.hold(312, 'look').at(322, {look: him(0)});
  s.hold(320, 'hL', 'wL', 'pL').at(333, {wL: 0, pL: EASY.pL, aL: EASY.aL});
  // 「도와주어 정말 고맙네」: the right hand holds the hat, and she bows
  s.hold(316, 'hsR', 'aR', 'pR', 'bwR').at(320, {hsR: 0}).at(323, {aR: [40, 34, .9], pR: [.8, -.2, .3]}).at(330, {aR: [104, 40, .88]}).at(335, {bwR: 1, aR: [128, 32, .9]}); put(318, {hR: 'open'}); put(331, {hR: 'brim'});
  s.hold(326, 'tor', 'rot', 'hip', 'head', 'hatT').at(346, {tor: [-23, 1, 0], rot: [-7, -2, 0], hip: [0, -.03, .085], head: [-16, 0, 0], hatT: [-7, 5, .04]}); put(339, {face: 'closed'});
  s.hold(357, 'tor', 'rot', 'hip', 'head', 'hatT').at(374, {tor: [-3, 3, -2], rot: [0, -3, 1.4], hip: [.03, -.012, .055], head: [0, 0, 0], hatT: [0, 0, 0]}); s.hold(340, 'look').at(350, {look: w(890.6, 201.1, 109)}).at(368, {look: him(0)}); put(366, {face: 'smile'});
  s.hold(370, 'bwR', 'aR').at(377, {bwR: 0, aR: [92, 44, .88]}).at(388, {aR: EASY.aR, pR: [.55, -.35, .75]}).hold(382, 'hsR').at(392, {hsR: 1}); put(376, {hR: 'open'}); put(391, {hR: 'grip'}); put(382, {face: 'calm'});
  // ---- 381 his answer: the head comes up, a little aside; she did not expect that
  s.at(392, {...pick(EASY, 'hip', 'rot', 'tor')}); s.hold(420, 'head').at(434, {head: [3, 0, -7]}).at(462, {head: [3, 0, -7]}); blink(432);
  // ---- 474 「훗, 그런가?」: eyes shut, a laugh that stays in the shoulders; 「그렇게 말할 줄은 몰랐는데」 the head to the other side
  put(470, {face: 'closed'}); put(497, {face: 'smile'}); s.at(472, {head: [2, 0, -5]}).at(480, {head: [-9, 0, 2]}).at(500, {head: [1, 0, 6]}).at(526, {head: [2, 0, 7]}).at(536, {head: [-5, -11, 4]}).at(545, {head: [-6, 9, 3]}).at(554, {head: [-4, -6, 3]}).at(566, {head: [0, 0, 3]});
  s.hold(472, 'tor', 'hip', 'rot').at(476, {tor: [-6, 3, -4]}).at(480, {tor: [-2, 3, -4]}).at(485, {tor: [-6.5, 3, -3]}).at(490, {tor: [-3, 2, -2]}); s.at(506, {...pick(OTHER, 'hip', 'rot', 'tor')}); put(531, {face: 'closed'}); put(556, {face: 'smile'}); s.hold(544, 'hip', 'rot', 'tor').at(564, {...pick(EASY, 'hip', 'rot'), tor: [-1, 3, -4]});
  // ---- 598 「낭자가 '친구에 대한 호의'라고 했으니」: she looks aside, over the water; 「기쁘게 받는 걸로 함세」: a hand on the chest, a nod
  s.hold(592, 'look', 'hip', 'rot', 'tor').at(612, {look: ASIDE}).at(614, {rot: [0, -6, 1.5], tor: [-3, -10, -2], hip: [.03, -.010, .055]}); s.hold(652, 'look', 'hip', 'rot', 'tor').at(664, {look: him(0)}).at(672, {...pick(EASY, 'hip', 'rot'), tor: [-4, 4, -3]}); blink(608, 'calm', 3); blink(654, 'smile', 3);
  s.hold(650, 'wL', 'hL', 'pL', 'aL').at(652, {hL: [.09, 1.09 + STEP, -.42]}).at(660, {hL: [.06, 1.13 + STEP, -.34]}).at(668, {wL: 1, hL: [.02, 1.16 + STEP, -.24], pL: [1, -.5, .3]}); s.hold(674, 'head', 'tor').at(684, {head: [-13, 0, 2], tor: [-8, 4, -2]}).at(697, {head: [0, 0, 2], tor: [-3, 3, -4]}); put(680, {face: 'closed'}); put(692, {face: 'smile'});
  s.hold(702, 'wL', 'pL').at(718, {wL: 0, pL: EASY.pL}); s.hold(692, 'hL');
  // ---- 734 「사실은 지금 낭자에게 …」: the smile goes, the chin comes down; the left hand on the hilt; the thumb pushes the sword out
  put(738, {face: 'closed'}); put(741, {face: 'calm'}); s.hold(732, 'head', 'hip', 'rot', 'tor').at(752, {head: [-5, 0, 0], hip: [.01, -.014, .055], rot: [0, 2, .4], tor: [-6, 5, -1]});
  s.hold(752, 'hiL', 'aL').at(759, {aL: [32, 2, .92]}).at(767, {hiL: 1}).at(774, {aL: [10, 4, .95]}); put(766, {hL: 'grip'}); blink(778);
  s.hold(799, 'sh', 'shW').at(800, {shW: 1}, 'l').at(803, {sh: .88}, 'o'); put(799, {hold: 0}); put(800, {sword: 'hand', hold: 1}); s.hold(790, 'hip', 'rot', 'tor', 'head').at(806, {hip: [0, -.04, .06], rot: [-3, 8, 0], tor: [-9, 8, 0], head: [-6, 0, 0]}).at(845, {hip: [0, -.046, .06], rot: [-3, 9, 0], tor: [-10, 8, 0], head: [-7, 0, 0]});
  // ---- 861 「때와 장소가 맞지 않는 것 같으니」: she sees where they stand: the gate, the rocks; the sword goes home; 「아쉽지만 다음을 기약하겠네」
  s.hold(860, 'look', 'hip', 'rot', 'tor', 'head').at(873, {look: GATE}).at(885, {look: GATE}).at(901, {look: GORGE}).at(906, {look: GORGE}).at(914, {look: w(889.6, 202.75, 107.9)}).at(922, {look: w(890.75, 201.85, 109.1)}).at(934, {look: w(890.75, 201.85, 109.1)}).at(946, {look: him(0)}); s.at(874, {head: [0, 0, 0]}).at(884, {rot: [-1, 8, 0], tor: [-3, 12, 1], hip: [0, -.012, .055]}).at(904, {tor: [-3, 4, 0]}).at(920, {rot: [0, 0, 0], tor: [-6, 2, 0]});
  blink(890); s.hold(926, 'sh').at(931, {sh: 1}, 'o').hold(931, 'shW').at(932, {shW: 0}, 'l'); put(931, {hold: 1}); put(932, {sword: 'sheathed', hold: 0}); s.hold(934, 'hiL', 'aL').at(937, {aL: [30, 6, .92]}).at(942, {hiL: 0}).at(954, {aL: EASY.aL}); put(941, {hL: 'open'});
  s.hold(930, 'hip', 'rot', 'tor', 'head').at(941, {tor: [1, 2, -1]}).at(956, {...pick(EASY, 'hip', 'rot'), tor: [-7, 2, -4]}).at(975, {tor: EASY.tor}); s.at(944, {head: [0, 0, 0]}).at(953, {head: [-2, -7, 2]}).at(961, {head: [-2, 6, 2]}).at(970, {head: [0, 0, 2]}); put(944, {face: 'closed'}); put(951, {face: 'smile'}); blink(984, 'calm');
  // ---- 1000 「그리고 이건 내 느낌이네만」: past him to the great stone, the back to the gate; 「우린 곧 또 보게 될 것 같다네」: the hand goes to the brim and draws the hat down over the eyes
  s.hold(992, 'look', 'hip', 'rot', 'tor').at(1012, {look: w(891.6, 202.0, 116)}); s.at(1007, {hip: [0, -.03, .02], rot: [-2, 0, 0], tor: [-3, 0, 0], head: [0, 0, 0], strut: 0, br: 1}).at(1013, {strut: 1}).at(1034, {strut: 1, hip: [0, -.03, .02], rot: [-2, 0, 0], tor: [-3, 0, 0]}).at(1046, {strut: 0});
  s.at(1058, {...pick(EASY, 'hip', 'rot', 'tor')}); s.hold(1050, 'look').at(1070, {look: w(891.0, 202.2, 119)});
  s.hold(1056, 'hsR', 'aR', 'pR', 'bwR').at(1060, {hsR: 0}).at(1064, {aR: [40, 34, .9], pR: [.8, -.2, .3]}).at(1071, {aR: [104, 40, .88]}).at(1077, {bwR: 1, aR: [128, 32, .9]}); put(1058, {hR: 'open'}); put(1072, {hR: 'brim'});
  s.hold(1078, 'head', 'hatT', 'tor').at(1090, {head: [-9, 0, 2], hatT: [-10, 4, .02]}).at(1088, {tor: [-6, 2, -4]}); put(1084, {face: 'closed'}); put(1090, {face: 'smile'}); blink(1112, 'smile');
  s.hold(1122, 'head', 'hatT', 'bwR', 'aR', 'pR', 'tor').at(1134, {head: [0, 0, 0], hatT: [0, 0, 0], tor: EASY.tor}).at(1130, {bwR: 0, aR: [92, 44, .88]}).at(1131, {aR: EASY.aR, pR: [.55, -.35, .75]}, 'l').hold(1130, 'hsR').at(1131, {hsR: 1}, 'l'); put(1129, {hR: 'open'}); put(1131, {hR: 'grip'});          // (under the cut)
  // ---- 1135 「그땐 기꺼이 친구에 대한 호의를 베풀도록 함세」: half round, over the shoulder to him
  s.hold(1130, 'look').at(1150, {look: him(1150)}); s.hold(1136, 'hip', 'rot').at(1154, {hip: [-.02, -.012, .052], rot: [0, 10, -1.6], tor: [-3, 16, 1]}); blink(1172, 'smile');
  s.hold(1164, 'look').at(1178, {look: w(886.5, 202.0, 112.0)}).hold(1190, 'look').at(1202, {look: him(1202)}); s.hold(1168, 'hip', 'rot', 'tor').at(1188, {hip: [.03, -.010, .052], rot: [0, 4, 1.6], tor: [-1, 9, -2]}).at(1206, {hip: [.02, -.010, .052], rot: [0, 12, 1.2], tor: [-5, 18, -1]});
  s.hold(1204, 'head').at(1212, {head: [-11, 0, 3]}).at(1224, {head: [1, 0, 4]}); put(1148, {face: 'closed'}); put(1151, {face: 'smile'}); put(1208, {face: 'closed'}); put(1219, {face: 'smile'});
  // ---- 1241 「그럼 낭자, 잘 있게」: all the way round, the hand to the hat, a small bow; still in it she goes
  s.hold(1232, 'hip', 'rot', 'tor', 'head').at(1250, {hip: [.03, -.012, .055], rot: [0, 0, 1], tor: [-3, 4, -2], head: [0, 0, 1]});
  s.hold(1254, 'hsR', 'aR', 'pR', 'bwR').at(1258, {hsR: 0}).at(1262, {aR: [40, 34, .9], pR: [.8, -.2, .3]}).at(1269, {aR: [104, 40, .88]}).at(1275, {bwR: 1, aR: [128, 32, .9]}); put(1256, {hR: 'open'}); put(1270, {hR: 'brim'});
  s.hold(1276, 'tor', 'head', 'hatT').at(1290, {tor: [-13, 3, 0], head: [-13, 0, 2], hatT: [-8, 6, .05]}); put(1284, {face: 'closed'}); s.hold(1299, 'tor', 'head', 'hatT').at(1312, {tor: [-4, 3, -2], head: [0, 0, 2], hatT: [-2, 2, .02]}); put(1306, {face: 'smile'});

  // how high the hips can be over a foot that stands: a leg does not get longer. The limit comes and goes by .018 a tick, so that she sinks into a long step and rises out of it. A foot stands from the tick in which it comes down until the one in which it leaves
  const down = f => t => { const a = f(t); return [-.05, .05].some(k => { const b = f(t + k); return Math.hypot(a[0] - b[0], a[1] - b[1], a[2] - b[2]) < 1e-6; }); }, dL = down(L), dR = down(R);
  const over = t => Math.min(...[[L, dL, .11], [R, dR, -.11]].map(([f, on, x]) => { if (!on(t)) return 9; const [a, y, b] = near(t, f(t)); return y + Math.sqrt(Math.max(.2, .56 - (a - x) ** 2 - b * b)); }));
  const reach = t => { let m = 9; for (let k = -7; k <= 7; k++) m = Math.min(m, over(t + k) + .018 * Math.abs(k)); return m - HIP_Y; };
  const strut = FALLS.hr.map(phase), osc = (ph, a, n = 1) => Math.cos(Math.PI * n * (ph - a));
  const pose = t => {
    const v = s.get(t), k = t < 500 ? 0 : 1, ph = strut[k](t) + k, W = v.strut, b = v.br * Math.sin(2 * Math.PI * t / 72);         // (ph even: the left foot has just come down)
    const high = v.hip[1] + up(t) + W * (-.022 + .016 * osc(ph, .5, 2)) + .002 * b, hip = [v.hip[0] + W * .016 * osc(ph, .5), W ? high - Math.min(1, 2 * W) * Math.max(0, high - reach(t)) : high, v.hip[2]], rt = [v.rot[0] - W, v.rot[1] + W * 5 * osc(ph, 0), v.rot[2] + W * 1.3 * osc(ph, .5)], tor = [v.tor[0] + b, v.tor[1] - W * 8 * osc(ph, .1), v.tor[2]];
    const y = rt[1] * DEG, own = P => { const dx = P[0] - hip[0], dz = P[2] - hip[2]; return [dx * Math.cos(y) - dz * Math.sin(y), P[1], dx * Math.sin(y) + dz * Math.cos(y)]; };           // from her frame to the frame of her hips
    const P = mul(q([0, rt[1], 0]), q([rt[0], 0, rt[2]])), C = mul(P, q(tor)), neck = add(add([hip[0], HIP_Y + hip[1], hip[2]], rot(P, SK.waist)), rot(C, SK.neckB)), iC = [-C[0], -C[1], -C[2], C[3]];
    const d = near(t, v.look).map((x, i) => x - neck[i] - rot(C, [0, .17, 0])[i]), n = Math.hypot(...d), e = euler(mul(iC, mul(q([0, Math.atan2(-d[0], -d[2]) / DEG, 0]), q([Math.asin(d[1] / n) / DEG, 0, 0]))), [0, 0, 0]);
    const head = [clamp(e[0], -42, 45), clamp(e[1], -74, 74), clamp(e[2], -25, 25)].map((x, i) => x * v.wl + v.head[i]);
    return {pos: nP(...hip), rot: rt, tor, head, fL: nF('L', ...own(near(t, L(t)))), fR: nF('R', ...own(near(t, R(t)))), aL: [v.aL[0] - W * 9 * osc(ph, .15), v.aL[1] + .5 * b, v.aL[2]], aR: v.aR, pL: v.pL, pR: v.pR, plL: nH(...own(v.hL)), plwL: v.wL,
      hiL: v.hiL, hsR: v.hsR, bwR: v.bwR, bzR: 30, hatT: v.hatT, sh: v.sh, shW: v.shW, kL: [.2, 0, -1], kR: [-.22, 0, -1]};
  };
  const keys = Keys(), base = FULL({...ST, ...SHEATHED, hR: 'grip', face: 'calm'});
  for (let i = 0; i <= LEN.op_i; i++) keys.k(i, {...(i ? {} : base), ...pose(BEGIN.hr + i), ...PUT[BEGIN.hr + i]}, 'l');
  return [clip('op_i', keys, {blend: 1, flow: true, denseKeys: [], cuts: [800 - BEGIN.hr]})];          // (the sword leaves the scabbard: the scabbard takes its new place in the same tick)
};
function pick(o, ...ns) { return Object.fromEntries(ns.map(n => [n, o[n]])); }
