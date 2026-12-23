// The beta skills' kicks and waves, and the knockdown: 실드 브레이커 (sk3), 듀얼 브레이커 (sk3c, it branches off sk3 at tick 7), 쇼크 웨이브 (sk4),
// 크로스 웨이브 (sk4b); thrown on the back (kd_fall), lying (kd_lie), the slow (kd_up) and the quick (kd_kip) way up.
// Channels and helpers: ../cine/lib.mjs, moves.mjs; the table of ticks: tools/dev/plan/split/skills.md §4.
import {Tracks, REST, SK, HIP_Y, BOX, A, q, rot, mul, euler, shoulders, solve, frames, corners} from '../cine/lib.mjs';
import {basisQ} from '../../mboss_rig_math.mjs';
import {READY, hold, norm, add, cross, mix} from './moves.mjs';

const {head, ...STAND} = READY;                   // the ready stance; the head gets its last key after `gaze`
const conj = Q => [-Q[0], -Q[1], -Q[2], Q[3]], within = (x, m) => Math.max(-m, Math.min(m, x));
// The head turns to the target ahead on the ticks a..b (keyed on every one of them), as far as the neck goes. The solver's own `look` leaves the
// head's top in line with the chest; here it comes half way back to upright, so a deep lean does not lay the head on the shoulder.
function gaze(tr, a, b, level = .5, to = [0, 1.4, 6]) {
  for (let t = a; t <= b; t++) {
    const c = tr.sample(t), Qb = mul(q(c.rot), q(c.tor)), up = rot(Qb, [0, 1, 0]);
    const neck = add(add(rot(q([0, c.rot[1], 0]), A(c.hip)), [0, HIP_Y, 0]), rot(Qb, [0, SK.neck + .25, 0]));
    const Z = norm(neck.map((x, i) => x - A(to)[i])), X = norm(cross(mix(up, [0, 1, 0], level), Z));
    const [x, y, z] = euler(mul(conj(Qb), basisQ(X, cross(Z, X), Z)));
    tr.at(t, {head: [within(x, 50), within(y, 80), within(z, 40)]}, 'l');
  }
}
// The figure is set down on the ticks a..b until the lowest corner of the head, the trunk or a leg that goes by its angles lies on the floor. It moves
// `root`, so the keys of the hips stay what they are.
function settle(tr, a, b, ease = 'l') {
  for (let t = a; t <= b; t++) {
    const c = tr.sample(t), f = frames(solve({...c, root: [0, 0, 0]}, 0).pose), on = ['head', 'body', ...(c.lfR > .5 ? ['right_leg', 'right_shin'] : []), ...(c.lfL > .5 ? ['left_leg', 'left_shin'] : [])];
    tr.at(t, {root: [0, -Math.min(...on.flatMap(n => corners(BOX[n]).map(v => f[n].t[1] + rot(f[n].q, v)[1]))), 0]}, ease);
  }
}
// where the hand is (the right one: the grip) when the arm leaves its shoulder of the body pose c along `dir`, the elbow open to `elbow` degrees
const reach = (c, dir, elbow, side = 'R') => add(shoulders({...REST, ...c})[side], norm(dir).map(x => x * Math.sqrt(SK.armU ** 2 + SK.fore ** 2 - 2 * SK.armU * SK.fore * Math.cos(elbow * Math.PI / 180))));
// The sword hand swings round the shoulder over the rows K = [tick, arm, elbow, blade, edge]: the arm and the blade turn and the elbow opens in one curve
// through all of them, at rest on the first and the last (keys from hand to hand would cut the corner, fold the arm on the way and stop at every row).
// The keys of the body come before it. Side 'L': the free hand, rows [tick, arm, elbow].
function swing(tr, K, side = 'R') {
  const P = K.map(([, arm, elbow, blade = [0, 0, 1], edge = [0, 1, 0]]) => [...norm(arm), elbow, ...norm(blade), ...norm(edge)]), T = K.map(k => k[0]);
  const V = P.map((p, i) => p.map((x, j) => i && i < P.length - 1 ? (P[i + 1][j] - P[i - 1][j]) / (T[i + 1] - T[i - 1]) : 0));
  for (let i = 0; i < P.length - 1; i++) for (let t = T[i] + 1, h = T[i + 1] - T[i]; t <= T[i + 1]; t++) {
    const u = (t - T[i]) / h, w = 1 - u, v = P[i].map((x, j) => w * w * ((1 + 2 * u) * x + u * h * V[i][j]) + u * u * ((3 - 2 * u) * P[i + 1][j] - w * h * V[i + 1][j]));
    const hand = reach(tr.sample(t), v.slice(0, 3), v[3], side);
    tr.at(t, side === 'R' ? hold(hand, v.slice(4, 7), v.slice(7)) : {hL: hand}, 'l');
  }
}
// the ready stance's sword arm as such a row
const home = t => {
  const d = READY.hR.map((x, i) => x - shoulders(READY).R[i]), n = Math.hypot(...d);
  return [t, d, Math.acos((SK.armU ** 2 + SK.fore ** 2 - n * n) / (2 * SK.armU * SK.fore)) * 180 / Math.PI, READY.bd, cross(READY.bn, READY.bd)];
};
// a direction [right, up, forward] of the chest's own frame, in the stage frame
const ofChest = (c, v) => A(rot(mul(q(c.rot), q(c.tor)), A(v)));
// the sword goes with the body (a flip): K = [tick, blade, edge] in the chest's own frame, straight from one to the next
function carried(tr, K) {
  for (let t = K[0][0], i = 0; t <= K.at(-1)[0]; t++) {
    while (i < K.length - 2 && K[i + 1][0] <= t) i++;
    const [a, d0, e0] = K[i], [b, d1, e1] = K[i + 1], u = (t - a) / (b - a), c = {rot: tr.val('rot', t), tor: tr.val('tor', t)};
    const d = norm(ofChest(c, mix(d0, d1, u)));
    tr.at(t, {bd: d, bn: norm(cross(d, ofChest(c, mix(e0, e1, u))))}, 'l');
  }
}
// a foot is lifted at t0 and set down at [r, f] on t1
const step = (tr, side, t0, t1, [r, f], h = .06) => tr.mv(t0, t1, {['f' + side]: [r, 0, f]}, 'io', {['f' + side]: [0, h, 0]});

export {swing, home, step};     // for skills_burst.mjs

// ============================================================ the kicks ===========================================================
// The somersault kick, one row per tick: from the take-off on row 0 the right leg whips from behind her past the target's chest (row 3) straight up over
// the head while the trunk still follows, the left one trails; the body goes once round backward, and the feet reach the floor on the tick after the
// last row.
//   u, f        the hips over the floor (offset) and ahead      x, z   the pelvis back and to the side      y   the yaw      tx, hx   the chest, the head
//   R, L        the kicking and the other leg: the thigh from the pelvis, the knee, the thigh turned out      a, b   the free arm, the sword arm (from the chest)
const KICK = [
  {u: .02, f: .04, x: -4, z: -2, y: 14, tx: -18, hx: 18, R: [19, 64, 0], L: [-8, 4], a: [44, 0, 28, 26], b: [10, 0, -52, 22]},
  {u: .28, f: .09, x: 4, z: -6, y: 6, tx: -12, hx: 6, R: [44, 34, 4], L: [-26, 14], a: [66, 0, 48, 20], b: [8, 0, -70, 16]},
  {u: .48, f: .14, x: 15, z: -10, y: 2, tx: -4, hx: -12, R: [58, 10, 10], L: [-31, 20], a: [62, 0, 70, 16], b: [0, 0, -80, 14]},
  {u: .62, f: .16, x: 29, z: -13, y: 0, tx: 3, hx: -31, R: [66, 0, 16], L: [-34, 26], a: [36, 0, 82, 14], b: [-6, 0, -84, 12]},
  {u: .72, f: .14, x: 46, z: -13, y: 0, tx: 6, hx: -38, R: [94, 0, 18], L: [-40, 32], a: [14, 0, 88, 12], b: [-10, 0, -88, 12]},
  {u: .78, f: .09, x: 71, z: -12, y: 0, tx: 8, hx: -28, R: [106, 0, 14], L: [-32, 42], a: [4, 0, 88, 14], b: [-10, 0, -88, 12]},
  {u: .82, f: .02, x: 107, z: -9, y: 0, tx: 6, hx: -2, R: [92, 6, 8], L: [-6, 58], a: [6, 0, 84, 18], b: [-8, 0, -86, 14]},
  {u: .83, f: -.05, x: 152, z: -6, y: 1, tx: -4, hx: 18, R: [72, 26, 2], L: [16, 70], a: [18, 0, 76, 28], b: [-2, 0, -82, 16]},
  {u: .78, f: -.10, x: 203, z: -3, y: 3, tx: -16, hx: 26, R: [61, 54, 0], L: [34, 76], a: [32, 0, 66, 40], b: [4, 0, -78, 20]},
  {u: .60, f: -.12, x: 255, z: 0, y: 6, tx: -25, hx: 32, R: [53, 60, 0], L: [48, 68], a: [40, 0, 58, 42], b: [6, 0, -74, 24]},
  {u: .33, f: -.10, x: 305, z: 0, y: 10, tx: -30, hx: 40, R: [36, 40, 0], L: [46, 50], a: [40, 0, 54, 38], b: [8, 0, -70, 26]},
];
// the second one of the double: higher and slower; upside down she hangs with the arms wide and one leg straight up, the other stretched behind it
const HIGH = [
  {u: .02, f: .04, x: -4, z: -2, y: 14, tx: -18, hx: 18, R: [19, 64, 0], L: [-8, 4], a: [44, 0, 28, 26], b: [10, 0, -52, 22]},
  {u: .33, f: .09, x: 4, z: -6, y: 6, tx: -12, hx: 6, R: [44, 34, 4], L: [-26, 14], a: [66, 0, 48, 20], b: [8, 0, -70, 16]},
  {u: .60, f: .14, x: 15, z: -10, y: 2, tx: -4, hx: -12, R: [58, 10, 10], L: [-31, 20], a: [62, 0, 70, 16], b: [0, 0, -80, 14]},
  {u: .83, f: .16, x: 29, z: -13, y: 0, tx: 3, hx: -31, R: [66, 0, 16], L: [-34, 24], a: [36, 0, 82, 12], b: [-6, 0, -84, 12]},
  {u: 1.02, f: .15, x: 45, z: -14, y: 0, tx: 6, hx: -38, R: [95, 0, 18], L: [-42, 26], a: [12, 0, 88, 10], b: [-10, 0, -88, 10]},
  {u: 1.17, f: .12, x: 65, z: -14, y: 0, tx: 9, hx: -32, R: [110, 0, 17], L: [-48, 28], a: [0, 0, 90, 8], b: [-10, 0, -90, 8]},
  {u: 1.27, f: .08, x: 89, z: -13, y: 0, tx: 12, hx: -14, R: [102, 0, 14], L: [-48, 32], a: [-6, 0, 90, 8], b: [-10, 0, -90, 8]},
  {u: 1.32, f: .03, x: 115, z: -11, y: 0, tx: 12, hx: 4, R: [84, 2, 10], L: [-42, 38], a: [-8, 0, 88, 8], b: [-8, 0, -88, 8]},
  {u: 1.33, f: -.01, x: 143, z: -9, y: 0, tx: 8, hx: 18, R: [68, 10, 6], L: [-28, 48], a: [-6, 0, 86, 10], b: [-6, 0, -86, 10]},
  {u: 1.29, f: -.05, x: 172, z: -7, y: 1, tx: 1, hx: 24, R: [58, 26, 3], L: [-8, 60], a: [2, 0, 82, 16], b: [-2, 0, -84, 12]},
  {u: 1.20, f: -.09, x: 202, z: -5, y: 3, tx: -9, hx: 24, R: [54, 44, 0], L: [14, 68], a: [14, 0, 76, 24], b: [2, 0, -81, 15]},
  {u: 1.06, f: -.13, x: 232, z: -3, y: 5, tx: -17, hx: 20, R: [54, 56, 0], L: [34, 70], a: [26, 0, 69, 32], b: [4, 0, -78, 18]},
  {u: .87, f: -.16, x: 261, z: -1, y: 8, tx: -23, hx: 17, R: [54, 58, 0], L: [48, 68], a: [34, 0, 62, 36], b: [6, 0, -75, 21]},
  {u: .63, f: -.17, x: 290, z: 0, y: 11, tx: -28, hx: 17, R: [50, 50, 0], L: [56, 58], a: [40, 0, 55, 34], b: [6, 0, -72, 23]},
  {u: .34, f: -.12, x: 319, z: 0, y: 14, tx: -32, hx: 22, R: [32, 32, 0], L: [54, 36], a: [42, 0, 46, 28], b: [6, 0, -70, 24]},
];
// the rows as keys from tick t0 on, `foot` = where the left sole leaves the ground on row 0; the sword arm is held out to the side and the blade goes on along it
function somersault(tr, t0, rows, foot) {
  tr.hold(t0 - 1, 'lfR', 'lfL', 'aR');
  rows.forEach(({u, f, x, y, z, tx, hx, R: r, L: l, a, b}, k) => tr.at(t0 + k, {
    hip: [0, u, f], rot: [x, y, z], tor: [tx, 0, 0], head: [hx, 0, 0], lR: [r[0], r[2], -10, r[1]], lL: [l[0], 0, 4, l[1]], lfR: 1, lfL: k ? 1 : 0, aL: [...a], aR: [...b], wR: 0}, 'l'));
  tr.at(t0, {fL: foot}, 'l');
  carried(tr, [[t0, [.86, -.10, -.30], [.2, -1, 0]], [t0 + 2, [.95, .10, .10], [0, -.4, 1]], [t0 + 3, [.94, .20, .26], [0, 0, 1]], [t0 + rows.length - 1, [.92, .10, .38], [0, -.3, 1]]]);
}
const PUSH = [-.15, .10, -.27];                  // the left foot when she jumps from a stand: the leg stretched behind her, the toe just off the ground
// the sword on the right: the hand along `dir` from the shoulder of the body as it is on tick t, the blade on outward
const aside = (tr, t, dir, elbow, blade, ease = 'l') => tr.at(t, hold(reach(tr.sample(t), dir, elbow), blade, [.3, -1, .1]), ease);

// the trunk of the ready stance: `swing` asks for the body's keys first
const UP = {hip: STAND.hip, rot: STAND.rot, tor: STAND.tor};

function sk3() {
  const L = 36, c0 = {hip: [0, -.17, -.02], rot: [-6, 34, 0], tor: [-20, 10, 0]};
  const tr = new Tracks(L, {...READY, ...c0, fL: [-.16, 0, .22], fR: [.22, 0, -.26], aL: [34, 0, 14, 60], aR: [-14, 0, -40, 26], ...hold(reach(c0, [.60, -.76, -.06], 134), [.82, -.18, .38], [.3, -1, .1]), pR: [.7, .1, -.7]});
  tr.at(3, {hip: [0, -.30, -.03], rot: [-13, 40, 0], tor: [-33, 12, 0], aL: [46, 0, 8, 44]}, 'o');
  tr.at(7, {hip: [0, -.35, -.04], rot: [-16, 44, 0], tor: [-39, 13, 0], aL: [52, 0, 4, 34]}, 'io');
  // The push: player/sk/s3 starts the body's step on tick 8, and it goes .267 b forward on each of the ticks 9 - 11. The left foot stays on the ground until
  // 9, so it falls back under her by as much, and leaves the ground stretched behind her; the right one is drawn up.
  tr.at(8, {hip: [0, -.34, 0], rot: [-17, 39, 0], tor: [-38, 12, 0], aL: [52, 0, 10, 30]}, 'l');
  tr.hold(8, 'fL', 'fR');
  tr.at(9, {hip: [0, -.17, .03], rot: [-10, 27, 0], tor: [-28, 8, 0], fL: [-.16, 0, -.047], fR: [.19, .20, -.42], aL: [44, 0, 20, 28]}, 'l');
  aside(tr, 3, [.62, -.68, -.40], 134, [.88, -.24, -.10], 'o'); aside(tr, 7, [.62, -.62, -.48], 136, [.86, -.24, -.28], 'io'); aside(tr, 8, [.64, -.64, -.42], 140, [.88, -.24, -.24]);
  aside(tr, 9, [.66, -.74, -.12], 150, [.90, -.24, -.24]); tr.hold(9, 'wR', 'pR');
  gaze(tr, 0, 9, .8);
  somersault(tr, 10, KICK, PUSH);
  // the landing: down on both feet, wide; the legs take it up; then she straightens and draws the feet in
  tr.at(21, {hip: [0, -.07, -.06], rot: [340, 14, 0], tor: [-28, 4, 0], lfR: 0, lfL: 0, fL: [-.23, 0, .23], fR: [.33, 0, -.32], aL: [36, 0, 56, 32]}, 'l'); aside(tr, 21, [.84, -.54, .02], 151, [.96, -.24, .14]);
  tr.at(22, {hip: [0, -.26, -.06], rot: [342, 17, 0], tor: [-34, 5, 0], aL: [34, 0, 50, 34]}, 'l');
  tr.at(24, {hip: [0, -.40, -.05], rot: [343, 20, 0], tor: [-39, 6, 0], aL: [34, 0, 40, 34]}, 'o');
  tr.at(27, {hip: [0, -.37, -.04], rot: [345, 20, 0], tor: [-36, 6, 0], aL: [32, 0, 36, 38]}, 'io');
  aside(tr, 22, [.82, -.55, .02], 146, [.96, -.08, .20]); aside(tr, 24, [.80, -.60, -.06], 142, [.95, -.16, .16], 'o');
  tr.at(31, {hip: [0, -.18, 0], rot: [353, 23, 0], tor: [-18, 5, 0]}, 'io'); tr.at(L, {...UP, rot: [360, 24, 0]}, 'io');
  swing(tr, [[24, [.80, -.60, -.06], 142, [.95, -.16, .16], [.3, -1, .1]], [31, [.60, -.78, .08], 135, [.78, -.10, .60], [.3, -1, .1]], home(L)]);
  step(tr, 'R', 26, 31, [.16, -.17], .27); step(tr, 'L', 30, 34, [-.14, .17], .20);
  tr.at(L, {...STAND, rot: [360, 24, 0]}, 'io');
  gaze(tr, 21, L - 4, .8);
  return {L, tr: tr.at(L, {head}, 'io')};
}

function sk3c() {
  const L = 64, tr = new Tracks(L, sk3().tr.sample(7));
  // the gathering: the free hand comes to the chest, the head goes down, she breathes in; then the look goes up and the weight forward
  tr.at(4, {hip: [0, -.375, -.05], rot: [-18, 46, 0], tor: [-44, 14, 0], head: [-10, -18, 0], aL: [56, 0, -26, 112]}, 'io');
  tr.at(10, {hip: [0, -.345, -.05], rot: [-17, 47, 0], tor: [-38, 15, 0], head: [-14, -16, 0], aL: [60, 0, -28, 118]}, 'io');
  tr.at(14, {hip: [0, -.390, -.02], rot: [-23, 43, 0], tor: [-46, 13, 0], aL: [58, 0, -4, 72]}, 'io');
  aside(tr, 4, [.60, -.60, -.52], 134, [.85, -.22, -.34], 'io'); aside(tr, 10, [.62, -.56, -.54], 136, [.84, -.19, -.38], 'io'); aside(tr, 14, [.52, -.58, -.62], 138, [.76, -.20, -.58], 'io');
  // the dash: the right leg drives, the left foot lands far ahead on 17 and the body goes over it
  tr.hold(14, 'fL', 'fR');
  tr.at(15, {hip: [0, -.31, .08], rot: [-36, 28, 0], tor: [-30, 8, 0], fL: [-.15, .22, .32], fR: [.21, .10, -.60], aL: [14, 0, 20, 50]}, 'l');
  tr.at(16, {hip: [0, -.26, .10], rot: [-40, 16, 0], tor: [-24, 5, 0], fL: [-.14, .16, .52], fR: [.18, .24, -.60], aL: [-20, 0, 30, 34]}, 'l');
  tr.at(17, {hip: [0, -.21, .09], rot: [-26, 14, 0], tor: [-23, 4, 0], fL: [-.14, 0, .43], fR: [.17, .28, -.42], aL: [8, 0, 32, 32]}, 'l');
  aside(tr, 15, [.48, -.50, -.72], 144, [.68, -.14, -.72]); aside(tr, 16, [.56, -.44, -.70], 150, [.72, -.10, -.69]);
  aside(tr, 17, [.66, -.62, -.42], 152, [.84, -.14, -.50]); tr.hold(17, 'wR', 'pR');
  gaze(tr, 13, 17, .8);
  somersault(tr, 18, KICK, [-.15, 0, -.05]);
  // down, and from the same bend of the knees up again
  tr.at(29, {hip: [0, -.08, -.05], rot: [340, 16, 0], tor: [-28, 4, 0], lfR: 0, lfL: 0, fL: [-.16, 0, .22], fR: [.24, 0, -.28], aL: [36, 0, 52, 34], aR: [-14, 0, -40, 26]}, 'l'); aside(tr, 29, [.80, -.58, -.06], 149, [.95, -.26, .06]);
  tr.at(30, {hip: [0, -.26, -.04], rot: [341, 24, 0], tor: [-35, 6, 0], aL: [34, 0, 40, 34]}, 'l');
  tr.at(32, {hip: [0, -.35, 0], rot: [343, 35, 0], tor: [-38, 11, 0], aL: [50, 0, 14, 32]}, 'io');
  tr.hold(32, 'fL', 'fR');
  tr.at(33, {hip: [0, -.17, .03], rot: [350, 26, 0], tor: [-28, 8, 0], fL: [-.16, 0, -.047], fR: [.19, .20, -.42], aL: [44, 0, 20, 28]}, 'l');
  aside(tr, 30, [.76, -.62, -.16], 142, [.94, -.14, 0]); aside(tr, 31, [.70, -.64, -.31], 140, [.92, -.20, -.14]); aside(tr, 32, [.64, -.64, -.42], 140, [.88, -.24, -.24]);
  aside(tr, 33, [.66, -.74, -.12], 150, [.90, -.24, -.24]); tr.hold(33, 'wR', 'pR');
  gaze(tr, 29, 33, .8);
  somersault(tr, 34, HIGH.map(r => ({...r, x: r.x + 360})), PUSH);
  // the landing, low, one hand by the floor, the sword out to the side
  tr.at(49, {hip: [0, -.08, -.06], rot: [700, 16, 0], tor: [-34, 5, 0], lfR: 0, lfL: 0, fL: [-.18, 0, .21], fR: [.30, 0, -.35], aL: [46, 0, 32, 24]}, 'l'); aside(tr, 49, [.82, -.55, -.08], 150, [.96, -.18, -.02]);
  tr.at(50, {hip: [0, -.29, -.06], rot: [700, 20, 0], tor: [-42, 7, 0], aL: [68, 0, 18, 34]}, 'l');
  tr.at(52, {hip: [0, -.42, -.05], rot: [700, 26, 0], tor: [-49, 9, 0], aL: [88, 0, 10, 45]}, 'o');
  tr.at(55, {hip: [0, -.41, -.05], rot: [700, 27, 0], tor: [-47, 9, 0], aL: [84, 0, 10, 46]}, 'io');
  aside(tr, 50, [.82, -.54, -.18], 146, [.97, -.04, -.10]); aside(tr, 52, [.78, -.50, -.40], 144, [.90, -.14, -.42], 'o');
  tr.at(60, {hip: [0, -.20, 0], rot: [712, 25, 0], tor: [-22, 6, 0], aL: [36, 0, 18, 46]}, 'io'); tr.at(L, {...UP, rot: [720, 24, 0]}, 'io');
  swing(tr, [[52, [.78, -.50, -.40], 144, [.90, -.14, -.42], [.3, -1, .1]], [55, [.78, -.51, -.38], 143, [.90, -.14, -.39], [.3, -1, .1]], [60, [.62, -.76, .02], 136, [.82, -.10, .54], [.3, -1, .1]], home(L)]);
  step(tr, 'R', 54, 59, [.16, -.17], .28); step(tr, 'L', 58, 62, [-.14, .17], .20);
  tr.at(L, {...STAND, rot: [720, 24, 0]}, 'io');
  gaze(tr, 49, L - 4, .8);
  return {L, tr: tr.at(L, {head}, 'io')};
}

// ============================================================ the waves ===========================================================
// A cut's key: the body (c: hip, rot, tor, more), the arm from the shoulder and its elbow, the blade and the way it cuts.
const cutting = tr => (t, c, arm, elbow, blade, edge, ease = 'l') => tr.at(t, {...c, ...hold(reach(c, arm, elbow), blade, edge)}, ease);
// Two cuts with the feet changing places under them: the left foot stands ahead for the upward one, goes back while the blade comes round over the
// head, and the right one steps in with the downward one.
function sk4() {
  const L = 36, c0 = {hip: [.02, -.15, -.03], rot: [-2, 44, 0], tor: [-16, 16, 4]};
  const tr = new Tracks(L, {...READY, ...c0, fL: [-.14, 0, .17], fR: [.22, 0, -.24], aL: [46, 0, -6, 60], ...hold(reach(c0, [.36, -.80, -.42], 126), [.55, -.24, -.80], [1, 0, 0]), pR: [.7, 0, -.7]}), cut = cutting(tr);
  cut(2, {hip: [.05, -.28, -.05], rot: [-6, 55, 0], tor: [-30, 18, 6], aL: [62, 0, -20, 50]}, [.34, -.76, -.55], 126, [.36, -.22, -.91], [1, 0, 0], 'o');
  cut(3, {hip: [.05, -.30, -.05], rot: [-6, 57, 0], tor: [-32, 19, 6]}, [.36, -.76, -.54], 126, [.40, -.23, -.89], [1, 0, 0]);
  cut(4, {hip: [.04, -.26, -.01], rot: [-5, 42, 0], tor: [-28, 13, 4]}, [.76, -.64, .02], 134, [.86, -.24, -.44], [.4, .3, 1]);
  cut(5, {hip: [.02, -.19, .04], rot: [-4, 16, 0], tor: [-21, 2, 0], aL: [30, 0, 10, 46]}, [.82, -.36, .48], 142, [.80, -.06, .60], [-.6, .6, .5]);
  cut(6, {hip: [0, -.12, .07], rot: [-2, -10, 0], tor: [-10, -15, -2], aL: [-8, 0, 36, 40]}, [.26, .08, .96], 148, [-.10, .28, .95], [-1, .7, 0]);
  cut(7, {hip: [0, -.07, .06], rot: [0, -28, 0], tor: [-1, -27, -3], aL: [-30, 0, 46, 34]}, [-.42, .54, .72], 154, [-.80, .53, .28], [-1, .5, -.8]);
  cut(8, {hip: [-.01, -.05, .04], rot: [0, -34, 0], tor: [4, -31, -3], aL: [-38, 0, 46, 34]}, [-.52, .80, .28], 158, [-.90, .42, -.12], [-.6, .3, -1]);
  // round over the head; the hand turns the blade no further than the second cut needs (both faces look the same, so it may lead with either edge)
  cut(9, {hip: [0, -.045, .02], rot: [0, -20, 0], tor: [6, -18, -2], aL: [-24, 0, 44, 38]}, [-.22, .94, .26], 156, [-.72, .60, -.34], [.14, -.36, -.92]);
  cut(10, {hip: [.01, -.045, -.01], rot: [1, -2, 0], tor: [8, -4, 0], aL: [4, 0, 40, 44]}, [.06, .96, .28], 150, [-.32, .76, -.57], [0, -.6, -.8]);
  cut(11, {hip: [.02, -.05, -.03], rot: [1, 16, 0], tor: [8, 8, 2], aL: [32, 0, 34, 48]}, [.36, .90, .16], 142, [.24, .78, -.58], [-.25, -.53, -.81]);
  cut(12, {hip: [.02, -.075, -.03], rot: [0, 28, 0], tor: [6, 15, 3], aL: [46, 0, 28, 46]}, [.62, .76, .10], 134, [.66, .60, -.45], [-.37, -.26, -.89]);
  cut(13, {hip: [.01, -.13, .04], rot: [-3, 10, 0], tor: [-8, 4, 0], aL: [22, 0, 28, 40]}, [.58, .56, .60], 140, [.56, .54, .63], [-.4, -.8, .6]);
  cut(14, {hip: [0, -.22, .09], rot: [-6, -13, 0], tor: [-24, -9, 0], aL: [-8, 0, 26, 32]}, [.02, .06, 1], 150, [-.14, .02, .99], [-1, -.7, 0]);
  cut(15, {hip: [-.01, -.285, .11], rot: [-8, -28, 0], tor: [-32, -16, 0], aL: [-32, 0, 24, 26]}, [-.66, -.04, .75], 156, [-.72, -.46, .52], [-1, -.6, -.6]);
  cut(16, {hip: [-.01, -.31, .11], rot: [-8, -34, 0], tor: [-34, -19, 0], aL: [-50, 0, 20, 20]}, [-.90, .02, .42], 160, [-.80, -.55, .22], [-.6, -.5, -1]);
  cut(19, {hip: [-.01, -.32, .11], rot: [-8, -36, 0], tor: [-35, -20, 0], aL: [-56, 0, 18, 18]}, [-.97, .05, .22], 160, [-.81, -.58, .05], [-.6, -.5, -1], 'o');
  cut(24, {hip: [-.01, -.30, .10], rot: [-8, -34, 0], tor: [-33, -19, 0], aL: [-50, 0, 18, 22]}, [-.95, .02, .28], 158, [-.81, -.57, .09], [-.6, -.5, -1], 'io');
  tr.at(29, {hip: [0, -.15, .02], rot: [-4, -4, 0], tor: [-16, -8, 0], aL: [0, 0, 24, 40], pR: [.6, -.4, -.4]}, 'io'); tr.at(L, UP, 'io');
  swing(tr, [[24, [-.95, .02, .28], 158, [-.81, -.57, .09], [-.6, -.5, -1]], [29, [-.24, -.80, .55], 142, [-.24, -.24, .94], [-.15, -.95, -.28]], home(L)]);
  step(tr, 'L', 8, 11, [-.15, -.22], .22); step(tr, 'R', 11, 14, [.17, .32], .20);
  step(tr, 'R', 24, 29, [.16, -.17], .25); step(tr, 'L', 28, 33, [-.14, .17], .24);
  tr.at(L, STAND, 'io');
  gaze(tr, 0, L - 5);
  return {L, tr: tr.at(L, {head}, 'io')};
}
// The one from below: out of the held end of sk4 (so it begins low on the left, on the same feet) the blade runs along the floor through the front and
// tears straight up on her right side; she comes up out of the crouch with it, the free arm thrown back, and stands open under the raised sword.
function sk4b() {
  const L = 32, c0 = {hip: [0, -.28, .08], rot: [-7, -24, 0], tor: [-35, -16, 0]};
  const tr = new Tracks(L, {...READY, ...c0, fL: [-.15, 0, -.22], fR: [.17, 0, .32], aL: [-24, 0, 24, 36], ...hold(reach(c0, [-.66, -.50, .56], 148), [-.76, -.36, .54], [-.6, 0, -.8]), pR: [.6, -.5, -.2]}), cut = cutting(tr);
  cut(1, {hip: [0, -.295, .07], rot: [-8, -27, 0], tor: [-38, -18, 0], aL: [-28, 0, 24, 34]}, [-.70, -.56, .46], 148, [-.80, -.34, .50], [-.6, .3, -.8]);
  cut(2, {hip: [0, -.28, .08], rot: [-8, -15, 0], tor: [-43, -11, 0], aL: [0, 0, 24, 40]}, [-.36, -.84, .42], 146, [-.52, -.25, .81], [-1, .2, -.4]);
  cut(3, {hip: [0, -.255, .10], rot: [-9, -3, 0], tor: [-45, -5, 0], aL: [30, 0, 22, 42]}, [-.02, -.92, .40], 146, [-.14, -.17, .97], [-1, 0, -.1]);
  cut(4, {hip: [0, -.225, .12], rot: [-8, 8, 0], tor: [-36, 1, 0], aL: [40, 0, 24, 40]}, [.30, -.72, .63], 146, [.30, .02, .95], [-1, -.3, .3]);
  cut(5, {hip: [0, -.15, .13], rot: [-4, 15, 0], tor: [-20, 5, 0], aL: [18, 0, 32, 34]}, [.42, -.05, .90], 150, [.46, .46, .76], [-.6, -1, .6]);
  cut(6, {hip: [0, -.08, .13], rot: [0, 18, 0], tor: [-3, 6, 0], aL: [-14, 0, 42, 28]}, [.32, .66, .68], 155, [.34, .88, .33], [0, -.3, 1]);
  cut(7, {hip: [0, -.05, .12], rot: [4, 18, 0], tor: [9, 6, 0], aL: [-40, 0, 50, 22]}, [.18, .94, .30], 160, [.12, .99, -.02], [0, 0, 1]);
  cut(8, {hip: [0, -.045, .11], rot: [6, 18, 0], tor: [13, 6, 0], aL: [-50, 0, 52, 20]}, [.12, .99, .08], 164, [.04, .96, -.27], [0, .2, 1]);
  cut(11, {hip: [0, -.05, .11], rot: [6, 18, 0], tor: [14, 6, 0], aL: [-52, 0, 52, 22]}, [.12, .99, .04], 164, [.06, .93, -.36], [0, .3, 1], 'o');
  // down again on the right side; on the way the hand turns the blade on, so that it lies as it did before the first cut (the builder refuses a sword
  // that rolls half a turn between two motions)
  tr.at(19, {hip: [0, -.05, .03], rot: [0, 22, 0], tor: [-6, 5, 0], aL: [4, 0, 32, 42]}, 'io'); tr.at(25, {pR: READY.pR}, 'io'); tr.at(L, UP, 'io');
  swing(tr, [[11, [.12, .99, .04], 164, [.06, .93, -.36], [0, .3, 1]], [14, [.66, .74, .12], 154, [.76, .62, -.20], [.3, -.1, 1]], [17, [.97, .04, .22], 146, [.96, -.24, .16], [-.3, -.8, .5]],
    [20, [.72, -.64, .26], 138, [.76, -.46, .46], [-.4, -.9, -.2]], [25, [.56, -.80, .20], 132, [.60, -.08, .79], [.1, -1, -.2]], home(L)]);
  step(tr, 'R', 12, 17, [.16, -.17], .20); step(tr, 'L', 17, 21, [-.14, .17], .20);
  tr.at(L, STAND, 'io');
  gaze(tr, 0, L - 5);
  return {L, tr: tr.at(L, {head}, 'io')};
}

// ========================================================== the knockdown =========================================================
// On the back, the feet toward the target, one knee up, the sword flat on the floor beside her. The four clips meet in this pose.
// The hands are held in space there: the chest breathes, the sword does not move.
const FLAT = {ws: 1, bd: norm([.62, -.09, .78]), bn: [0, 1, 0]};
const LIE = {...READY, rot: [90, 0, 0], hip: [0, -.6245, .22], tor: [-11, 0, 0], head: [-3, 0, 0], lfR: 1, lfL: 1, lR: [2, 0, -6, 4], lL: [44, 0, 6, 90],
  hR: [.85, .165, -.12], pR: [0, -1, 0], wR: 1, hL: [-.73, .165, 0], pL: [-.6, -.4, -.7], wL: 1, ...FLAT};
// Thrown by a blow on the chest: the chest goes first, the head, the arms and the legs trail behind it. One row per tick up to the fall on tick 8.
//   u, x, y   the hips' height (offset) and the body's turn back and to the side      tx, hx   the chest, the head      R, L, a, b   as in KICK      d   the blade
const THROWN = [
  {u: -.07, x: 8, y: 16, tx: 12, hx: -26, R: [0, 0], L: [0, 0], a: [44, 0, 34, 30], b: [40, 0, -30, 30], d: [.55, .30, .78]},
  {u: .02, x: 18, y: 12, tx: 14, hx: -32, R: [12, 28], L: [28, 22], a: [66, 0, 46, 24], b: [52, 0, -44, 26], d: [.58, .46, .67]},
  {u: .09, x: 31, y: 8, tx: 10, hx: -34, R: [24, 34], L: [38, 24], a: [78, 0, 54, 20], b: [58, 0, -54, 22], d: [.62, .56, .55]},
  {u: .12, x: 45, y: 5, tx: 4, hx: -32, R: [32, 38], L: [44, 28], a: [80, 0, 60, 18], b: [56, 0, -60, 20], d: [.66, .60, .45]},
  {u: .08, x: 58, y: 2, tx: -1, hx: -28, R: [36, 42], L: [46, 34], a: [74, 0, 64, 16], b: [48, 0, -64, 18], d: [.70, .56, .44]},
  {u: -.03, x: 69, y: 1, tx: -5, hx: -24, R: [38, 46], L: [46, 42], a: [62, 0, 66, 16], b: [38, 0, -66, 16], d: [.72, .46, .52]},
  {u: -.21, x: 79, y: 0, tx: -8, hx: -20, R: [38, 48], L: [46, 50], a: [48, 0, 68, 14], b: [28, 0, -66, 14], d: [.71, .32, .62]},
  {u: -.43, x: 87, y: 0, tx: -10, hx: -14, R: [36, 46], L: [46, 58], a: [32, 0, 68, 14], b: [16, 0, -66, 12], d: [.68, .16, .72]},
  {u: -.625, x: 90, y: 0, tx: -11, hx: -4, R: [32, 42], L: [46, 64], a: [14, 0, 66, 12], b: [4, 0, -64, 10], d: [.65, .03, .76]},
];
function kdFall() {
  const L = 14, tr = new Tracks(L, {...READY, ws: 1, wR: 0, hL: LIE.hL, pL: LIE.pL});
  THROWN.forEach(({u, x, y, tx, hx, R: r, L: l, a, b, d}, t) => tr.at(t, {
    hip: [0, u, -.04 + .26 * t / 8], rot: [x, y, 0], tor: [tx, 0, 0], head: [hx, 0, 0], lR: [r[0], 0, -8, r[1]], lL: [l[0], 0, 8, l[1]], lfR: t ? 1 : 0, lfL: t ? 1 : 0, aL: [...a], aR: [...b],
    bd: norm(d), bn: norm(mix(READY.bn, [0, 1, 0], t / 8))}, 'l'));
  tr.at(8, {hR: LIE.hR, pR: LIE.pR, wR: 0, wL: 0}, 'l');
  // the bounce: the chest once more off the floor; the arms and the legs come down one after the other
  tr.at(9, {hip: [0, -.570, .22], tor: [-17, 0, 0], head: [4, 0, 0], wR: 1, wL: 1, lR: [20, 0, -7, 26], lL: [50, 0, 7, 84], ...FLAT}, 'l');
  tr.at(9, {hL: reach(tr.sample(9), [-.79, -.04, .61], 158, 'L'), hR: [.825, .165, -.135]}, 'l');
  tr.at(10, {hip: [0, -.588, .22], tor: [-16, 0, 0], head: [6, 0, 0], hL: LIE.hL, lR: [8, 0, -6, 10], lL: [46, 0, 6, 90]}, 'l');
  tr.at(12, LIE, 'l'); tr.at(L, LIE, 'l');
  return {L, tr};
}
// shallow breathing: the chest alone; the hips, the legs and the sword do not move at all
function kdLie() {
  const L = 40, tr = new Tracks(L, LIE);
  for (let t = 1; t <= L; t++) { const s = (1 - Math.cos(2 * Math.PI * t / L)) / 2; tr.at(t, {tor: [-11 - 2.6 * s, 0, 0], head: [-3 + 3.6 * s, 0, 0]}, 'l'); }
  return {L, tr};
}
function kdUp() {
  const L = 38, tr = new Tracks(L, {...LIE, fL: [-.18, 0, .76], kL: [-.35, 0, 1]});
  // the head comes up, the left foot is drawn in; over to the left side; up on the free hand, the right leg folds under her
  tr.at(3, {head: [-26, 0, 0], tor: [-15, 0, 0], rot: [90, 0, -3]}, 'io');
  tr.at(4, {lfL: 0}, 'l'); tr.mv(1, 7, {fL: [-.18, 0, .40]}, 'io', {fL: [0, .05, 0]});
  tr.at(9, {rot: [80, 0, -34], tor: [-24, 0, -8], head: [-16, 10, 10], hip: [0, 0, .18], lR: [30, 0, -10, 56]}, 'io');
  tr.at(13, {lR: [36, 0, -26, 112]}, 'io');
  tr.at(15, {rot: [46, 2, -34], tor: [-16, 2, -8], head: [6, 0, 14], hip: [0, 0, .13], lR: [32, 0, -32, 136]}, 'io');
  // the hips come up over the right knee; she kneels, her weight on the other leg; up
  tr.at(17, {lR: [26, 0, -26, 146]}, 'l');
  tr.at(20, {rot: [18, 10, -21], tor: [-24, 3, -6], head: [20, -10, 10], hip: [0, 0, .09], lR: [22, 0, -16, 130]}, 'io');
  tr.at(24, {rot: [2, 18, -8], tor: [-35, 4, -2], head: [32, -20, 4], hip: [0, 0, .05], lR: [-4, 0, -6, 92]}, 'io');
  settle(tr, 0, 15); settle(tr, 24, 24, 'io');
  tr.hold(24, 'lfR', 'fL', 'fR');
  tr.at(27, {rot: [-6, 21, -2], tor: [-38, 5, 0], head: [34, -24, 0], hip: [0, -.22, .04], root: [0, 0, 0], lR: [6, 0, -12, 88]}, 'io');
  tr.at(32, {rot: [-4, 24, 0], tor: [-18, 4, 0], head: [14, -26, 0], hip: [0, -.11, 0]}, 'io'); tr.at(L, UP, 'io');
  // the toes of the right foot stay where they are until the left one is back under her
  tr.hold(27, 'lfR'); tr.at(27, {fR: [.09, 0, -.38]}, 'l'); tr.at(30, {lfR: 0}, 'io');
  step(tr, 'L', 27, 31, [-.14, .17], .18); step(tr, 'R', 30, 34, [.16, -.17], .20);
  // the arms: the left hand is set down flat behind her side (the wrist comes down as the forearm rises), bears her until 17, pushes off and goes to the
  // knee; the sword is drawn along with its point near the floor
  tr.at(6, {hL: [-.86, .145, -.20], pL: [-.8, .3, -.6]}, 'io'); tr.at(9, {hL: [-.86, .125, -.20]}, 'l');
  tr.at(16, {hL: [-.86, .06, -.20]}, 'l'); tr.at(17, {hL: [-.86, .105, -.20]}, 'l'); tr.hold(17, 'pL', 'wL'); tr.at(21, {pL: [-.9, 0, -.4]}, 'io');
  swing(tr, [[17, [-.42, -.82, -.37], 143], [20, [-.56, -.78, -.28], 150], [23, [-.34, -.87, -.36], 131], [27, [-.36, -.81, -.47], 116]], 'L');
  tr.hold(27, 'pL', 'wL');
  tr.at(32, {aL: [22, 0, 18, 54], wL: 0}, 'io'); tr.at(L, {aL: READY.aL}, 'io');
  tr.at(3, {hR: [.81, .175, -.13]}, 'io'); tr.at(6, hold(reach(tr.sample(6), [.72, -.62, .32], 150), [.60, -.10, .79], [.1, 0, -1]), 'i');
  swing(tr, [[6, [.72, -.62, .32], 150, [.60, -.10, .79], [.1, 0, -1]], [9, [.50, -.80, .30], 147, [.58, -.13, .80], [.1, 0, -1]],
    [15, [.42, -.80, .42], 143, [.46, -.24, .85], [.1, 0, -1]], [20, [.36, -.86, .36], 138, [.38, -.27, .89], [.1, 0, -1]],
    [27, [.28, -.94, .16], 134, [.42, -.20, .88], [.1, 0, -1]], [32, [.20, -.92, .30], 134, [.50, -.04, .86], [.55, -.75, -.30]], home(L)]);
  tr.at(12, {pR: [.7, -.3, -.7]}, 'io');
  tr.at(L, READY, 'io');
  return {L, tr};
}
// The knees to the chest and up on the shoulders, the legs whip over and down, the body follows them: one row per tick from the push on tick 4
//   u, f, x, y, tx, hx, R, L, a, b   as in KICK      d   the blade
const KIP = [
  {u: -.13, f: .12, x: 114, y: 0, tx: -10, hx: -34, R: [40, 14], L: [44, 14], a: [4, 0, 58, 14], b: [-2, 0, -62, 10], d: [.70, -.02, .71]},
  {u: -.02, f: .14, x: 84, y: 0, tx: 2, hx: -20, R: [16, 6], L: [22, 6], a: [26, 0, 66, 18], b: [6, 0, -68, 12], d: [.79, .07, .61]},
  {u: .05, f: .14, x: 56, y: 1, tx: 12, hx: -26, R: [-6, 18], L: [2, 16], a: [46, 0, 66, 22], b: [16, 0, -68, 16], d: [.85, .13, .51]},
  {u: .04, f: .11, x: 30, y: 5, tx: 9, hx: -20, R: [-18, 34], L: [-4, 26], a: [48, 0, 60, 26], b: [18, 0, -52, 26], d: [.83, .07, .55]},
  {u: .01, f: .06, x: 9, y: 11, tx: -6, hx: -2, R: [5, 58], L: [24, 40], a: [40, 0, 50, 34], b: [16, 0, -36, 38], d: [.77, .00, .64]},
];
function kdKip() {
  const L = 16, tr = new Tracks(L, LIE);
  tr.at(1, {rot: [97, 0, 0], tor: [-17, 0, 0], head: [-24, 0, 0], lR: [54, 0, -5, 84], lL: [70, 0, 5, 100]}, 'l');
  tr.at(2, {rot: [113, 0, 0], tor: [-13, 0, 0], head: [-40, 0, 0], lR: [92, 0, -5, 92], lL: [96, 0, 5, 94]}, 'l');
  tr.at(3, {rot: [126, 0, 0], hip: [0, -.40, .14], tor: [-10, 0, 0], head: [-50, 0, 0], lR: [78, 0, -5, 48], lL: [82, 0, 5, 48]}, 'l');
  settle(tr, 0, 3);
  // the hands press on the floor and are drawn along a little with the shoulders
  tr.at(1, {hR: [.845, .165, -.14], hL: [-.735, .165, -.02]}, 'l'); tr.at(2, {hR: [.84, .165, -.17], hL: [-.72, .165, -.04]}, 'l');
  tr.at(3, {hR: [.84, .17, -.15], hL: [-.73, .18, -.03], pL: [-.2, -1, -.2]}, 'l');
  tr.hold(3, 'pR', 'wR', 'bd', 'bn', 'lfR', 'lfL', 'wL');
  tr.at(4, {root: [0, 0, 0]}, 'l');
  KIP.forEach(({u, f, x, y, tx, hx, R: r, L: l, a, b, d}, k) => tr.at(4 + k, {
    hip: [0, u, f], rot: [x, y, 0], tor: [tx, 0, 0], head: [hx, 0, 0], lR: [r[0], 0, -5, r[1]], lL: [l[0], 0, 5, l[1]], lfR: 1, lfL: 1, aL: [...a], aR: [...b], wR: 0, wL: 0,
    bd: norm(d), bn: norm(mix([0, 1, 0], READY.bn, k / 5))}, 'l'));
  tr.at(9, {rot: [-4, 16, 0], hip: [0, -.20, .01], tor: [-22, 4, 0], head: [18, -18, 0], lfR: 0, lfL: 0, fL: [-.16, 0, .20], fR: [.20, 0, -.22], pR: READY.pR}, 'l');
  tr.at(11, {rot: [-6, 20, 0], hip: [0, -.29, 0], tor: [-28, 5, 0], head: [24, -23, 0], aL: [40, 0, 26, 44]}, 'o'); tr.at(L, UP, 'io');
  aside(tr, 9, [.46, -.82, .34], 141, [.70, -.04, .71]);
  swing(tr, [[9, [.46, -.82, .34], 141, [.70, -.04, .71], [.3, -1, .1]], [11, [.38, -.89, .26], 135, [.62, -.02, .78], [.3, -1, .1]], home(L)]);
  tr.at(L, READY, 'io');
  return {L, tr};
}

export const clips = [
  {name: 'sk3', make: sk3, hit_ticks: [13], into: [['sk3c', 7, 7]]},
  {name: 'sk3c', make: sk3c, hit_ticks: [21, 37], from: ['sk3', 7]},
  {name: 'sk4', make: sk4, hit_ticks: [6, 14], into: [['sk4b', 18, 36]]},
  {name: 'sk4b', make: sk4b, hit_ticks: [6], from: ['sk4', 18]},
  {name: 'kd_fall', make: kdFall, into: [['kd_lie', 14, 14]]},
  {name: 'kd_lie', make: kdLie, loop: true, from: ['kd_fall', 14], into: [['kd_up', 0, 40], ['kd_kip', 0, 40]]},
  {name: 'kd_up', make: kdUp, from: ['kd_lie', 0]},
  {name: 'kd_kip', make: kdKip, from: ['kd_lie', 0]},
];
