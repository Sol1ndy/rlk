// The burst skills' clips: 퍼니싱 엣지 (bu1), 라이징 브레이크 (bu2), 오버 드라이브 (bu3), 템페스트 (bu4). The ticks and the places the blade has to be in at
// certain ticks (the effects are drawn there): tools/dev/plan/split/skills.md §10.3; the videos they follow: 5 to 8.
// Channels and helpers: ../cine/lib.mjs, moves.mjs, skills_cut.mjs, skills_kick.mjs.
import {Tracks, CHANNELS, REST, HIP_Y, SK, A, solve, shoulders, euler, mul, q, rot, dot, cross, slerp} from '../cine/lib.mjs';
import {READY, hold, add, norm} from './moves.mjs';
import {ray, cw, ccw, gaze, reach, place, polar, feet, whirl} from './skills_cut.mjs';
import {swing, home, step} from './skills_kick.mjs';

// the head between the line of the chest (w 0) and upright with its face to `az` (w 1)
const face = (rot, tor, az = 0, w = 1) => euler(slerp([0, 0, 0, 1], q(gaze(rot, tor, az)), w));
// An arm by angles from the chest's own frame [right, up, forward]: the way from the shoulder to the hand, how far (.594 = straight), the way the elbow points.
// In a flip these stay what they are while the body turns over.
const limb = (side, dir, r, pole) => {
  const p = solve({...REST, ['h' + side]: reach({hip: REST.hip, rot: REST.rot, tor: REST.tor}, side, dir, r), ['p' + side]: pole, ['w' + side]: 1}, 0).pose, n = side === 'R' ? 'right' : 'left';
  return [...p[n + '_arm'], p[n + '_elbow'][0]];
};
// where the elbow points in a solved pose, in that frame
const bent = (pose, side) => { const Q = q(pose[(side === 'R' ? 'right' : 'left') + '_arm']); return A(cross(rot(Q, [0, -1, 0]), rot(Q, [1, 0, 0]))); };
// an arm over rows [way, how far] in that frame, one per tick: the elbow goes on from `from` toward `to`, at most `max` degrees round the arm in a tick
const limbs = (side, rows, from, to, max = 22) => rows.map(([dir, r], i) => {
  const u = norm(dir), flat = v => { const k = dot(v, u); return norm(v.map((x, j) => x - k * u[j])); }, v = flat(from), w = cross(u, v), g = flat(to);
  const turn = Math.max(-max, Math.min(max, Math.atan2(dot(g, w), dot(g, v)) * 180 / Math.PI)) * Math.PI / 180;
  from = v.map((x, j) => x * Math.cos(turn) + w[j] * Math.sin(turn));
  return limb(side, dir, r, from);
});

// the sword arm of tick t as a row for `swing`
const row = (tr, t) => {
  const c = tr.sample(t), S = shoulders(c).R, d = c.hR.map((x, i) => x - S[i]), n = Math.min(Math.hypot(...d), .59399);
  return [t, d, Math.acos((SK.armU ** 2 + SK.fore ** 2 - n * n) / (2 * SK.armU * SK.fore)) * 180 / Math.PI, c.bd, cross(c.bn, c.bd)];
};

// The trunk by what is seen from outside: the pelvis at [right, up, forward], turned to `y`, its top leaning `deg` toward `az`; the chest the same way (both from
// the stage, not from each other); the head as in `face`. `prev` = the row before, for eulers that go on from it.
const leaning = (y, az, deg) => { const a = deg * Math.PI / 360, k = cross([0, 1, 0], A(ray(az))); return mul([...k.map(x => x * Math.sin(a)), Math.cos(a)], q([0, y, 0])); };
const conj = Q => [-Q[0], -Q[1], -Q[2], Q[3]];
const trunk = ([r, u, f], pelvis, chest, [look, w], prev = null) => {
  const P = leaning(...pelvis), rot = euler(P, prev?.rot || [0, pelvis[0], 0]), tor = euler(mul(conj(P), leaning(...chest)), prev?.tor || null);
  return {hip: place(-rot[1], r, f, u), rot, tor, head: face(rot, tor, look, w)};
};
// the way from the shoulder to a place of the stage, in the chest's frame, and how far it is (a row for `limbs`), for a body pose c
const toward = (c, side, P) => { const S = shoulders({root: [0, 0, 0], ...c})[side], d = P.map((x, i) => x - S[i]); return [A(rot(conj(mul(q(c.rot), q(c.tor))), A(d))), Math.min(Math.hypot(...d), .594)]; };
// an arm by angles: the way from the shoulder to the hand and the elbow's from the stage, for a body pose c
const hang = (c, side, dir, r, pole) => { const Q = conj(mul(q(c.rot), q(c.tor))), v = d => A(rot(Q, A(d))); return limb(side, v(norm(dir)), r, v(pole)); };

// =========================================================== 퍼니싱 엣지 ===========================================================
function bu1() {
  const L = 46, GRIP = [.35, .828, -.009], AIM = ray(53.9, -8.5);
  const body = (r, f, u, y, c, lean, bend, az, w) => ({hip: [...place(-y, r, f, u)], rot: [lean, y, 0], tor: [bend, c, 0], head: face([lean, y, 0], [bend, c, 0], az, w)});
  const tr = new Tracks(L, {...READY, ...body(-.03, -.01, -.11, 40, 2, -3, -8, 0, 1), ...hold([.43, .87, .09], ray(42, -2), [.4, -1, .1]), aL: [20, 0, 24, 48],
    fL: [-.18, 0, .20], fR: [.24, .16, -.30], kR: [.45, 0, 1], kL: [-.45, 0, 1], pR: [.3, -.3, -.9]});
  // the stance: turned to her right, wide, the sword low at the hip
  tr.at(1, {...body(-.07, -.02, -.17, 56, 4, -4, -10, 6, 1), ...hold([.39, .84, .03], ray(50, -6), [.4, -1, .1]), aL: [14, 0, 26, 46], fL: [-.25, .16, .27], fR: [.31, 0, -.42]}, 'l');
  tr.at(3, {...body(-.12, -.04, -.215, 66, 6, -7, -15, 40, .9), ...hold(GRIP, AIM, [.4, -1, .1]), aL: [8, 0, 30, 44], fL: [-.33, 0, .34]}, 'o');
  // and she folds over it, more and more, the hips going back
  tr.at(5, {...body(-.17, -.07, -.225, 68, 6, -10, -23, 50, .75), ...hold(add(GRIP, [.03, -.01, .02]), AIM, [.4, -1, .1]), aL: [12, 0, 32, 50], pR: [.5, -.3, -.8]}, 'l');
  tr.at(8, {...body(-.27, -.12, -.235, 70, 8, -16, -38, 56, .5), ...hold(add(GRIP, [.09, -.03, .07]), ray(54, -8), [.4, -1, .1]), aL: [24, 0, 34, 58], pR: [.6, -.3, -.8]}, 'io');
  tr.hold(8, 'fL', 'fR', 'kL', 'kR', 'pR');
  // the wind-up and the whirl
  // tick, pelvis (its place, height), yaw, chest on it, lean of the pelvis, of the chest; the arm's way, height, reach; the blade's way, height; the free arm.
  // (both faces of the blade look alike: it is laid over to the side from which it lies in the ready stance again at the end)
  const T = [
    [9, [-.21, -.06], -.24, 52, 2, -16, -41, 110, -41, .463, 66, -8, [20, 0, 38, 46]],
    [10, [-.12, .02], -.215, 20, -10, -18, -45, 106, -23, .56, 86, -3, [20, 0, 46, 36]],
    [11, [-.05, .07], -.15, -30, -14, -21, -48, 102, -7, .592, 97, 1, [30, 0, 52, 28]],
    [12, [.02, .10], -.21, -88, -4, -25, -46, 92, -1, .594, 84, 0, [44, 0, 58, 22]],
    [13, [-.02, .22], -.28, -155, 8, -25, -42, 12, 2, .594, 4, 0, [48, 0, 64, 16]],
    [14, [-.20, .24], -.285, -232, 14, -24, -40, -86, 1, .594, -94, 0, [44, 0, 68, 14]],
    [15, [-.24, .04], -.27, -312, 14, -24, -40, -182, 0, .594, -188, 0, [40, 0, 70, 14]],
    [16, [-.08, -.04], -.25, -386, 12, -24, -41, -266, 0, .594, -270, 0, [38, 0, 70, 14]],
    [17, [.02, .06], -.235, -450, 10, -25, -42, -334, 0, .592, -336, 0, [38, 0, 68, 16]],
    [18, [-.12, .18], -.22, -502, 8, -26, -43, -383, 0, .592, -384, 0, [38, 0, 66, 18]],
    [19, [-.30, .20], -.215, -543, 4, -27, -44, -416, 0, .59, -417, 0, [40, 0, 62, 20]],
    [20, [-.42, .19], -.205, -575, 0, -28, -45, -436, 0, .59, -437, 0, [44, 0, 58, 22]],
    [21, [-.46, .17], -.19, -598, -4, -29, -46, -445, 0, .59, -446, 1, [50, 0, 52, 22]],
    [22, [-.47, .15], -.165, -612, -6, -31, -46, -448, 1, .59, -449, 3, [58, 0, 46, 22]],
  ];
  for (const [t, [r, f], u, y, c, lean, bend, az, el, s, b, bel, aL] of T) {
    const c0 = {hip: [...place(-y, r, f, u)], rot: [lean, y, 0], tor: [bend, c, 0]}, lay = t === 9 ? .35 : t === 10 ? .7 : 1, e = ccw(b);
    tr.at(t, {...c0, head: face(c0.rot, c0.tor, y - 20, .45), ...hold(reach(c0, 'R', ray(az, el), s), ray(b, bel), [.4 * (1 - lay) + e[0] * lay, -(1 - lay), .1 * (1 - lay) + e[2] * lay]), aL}, 'l');
  }
  const P1 = [-.10, 0, .12], P2 = [-.44, 0, .10], trail = (t, h, r = .69, lag = 155) => { const [, [a, f], , y] = T[t - 9], [x, , z] = polar(y + lag, r); return [a + x, h, f + z]; };
  feet(tr, [
    [9, [-.33, 0, .34], [.31, .12, -.44]], [10, [-.28, .20, .27], trail(10, .20, .56, 120)], [11, [-.17, .17, .16], trail(11, .22, .62, 135)], [12, P1, trail(12, .22, .67, 150)],
    [13, P1, trail(13, .22)], [14, P1, trail(14, .22)], [15, P1, trail(15, .22)], [16, P1, trail(16, .22)], [17, [-.20, .20, .10], trail(17, .22)], [18, [-.35, .20, .10], trail(18, .22)],
    [19, P2, trail(19, .22)], [20, P2, trail(20, .25)], [21, P2, trail(21, .32, .68)], [22, P2, trail(22, .44, .66, 162)]]);
  tr.at(10, {kL: [0, 0, 1], kR: [.2, 0, 1]}, 'l').hold(18, 'kR').at(21, {kR: [.1, -1, .4]}, 'l');
  whirl(tr, 9, 22);
  // over the free hand and through the air: the body turns forward about its hips, toward the right of the picture, the legs split, the sword along it
  // tick, pelvis (right, height over the floor, forward), pitch, yaw, chest, head, the thighs (forward, out, the knee), the free hand (its place on the floor while she
  // stands on it, then from the shoulder) and the sword hand from the shoulder (the chest's frame, how far), the blade's way, its face
  const FLOOR = [.22, .08, .41];
  const V = [
    [23, [-.45, .67, .13], -50, -621, -42, 28, [-60, 6, 12], null, FLOOR, [[.30, -1, -.16], .59], [-.97, .11, .18], [0, .82, .57]],
    [24, [-.39, .88, .09], -85, -626, -32, 32, [-68, 4, 6], [74, 0, 4], FLOOR, [[.32, -1, -.10], .59], [-.92, .38, .10], [0, .40, .92]],
    [25, [-.26, 1.17, .05], -124, -629, -22, 34, [-68, 4, 3], [66, 0, 4], FLOOR, [[.34, -1, -.06], .59], [-.66, .75, .04]],
    [26, [-.14, 1.42, .03], -158, -630, -12, 24, [-62, 4, 2], [56, 0, 6], [[-.26, 1, .02], .592], [[.36, -1, -.04], .59], [-.28, .96, 0]],
    [27, [-.05, 1.59, .01], -183, -632, -4, 8, [-56, 4, 2], [46, 0, 12], [[-.60, .80, .02], .59], [[.38, -1, -.04], .59], [-.02, 1, 0]],
    [28, [0, 1.69, 0], -201, -634, 2, -4, [-50, 4, 4], [40, 0, 24], [[-.85, .50, .06], .59], [[.40, -1, -.04], .59], [.14, .99, 0]],
    [29, [.03, 1.73, 0], -217, -637, 6, -12, [-42, 4, 7], [38, 0, 42], [[-.97, .22, .12], .58], [[.42, -1, 0], .59], [.28, .96, 0]],
    [30, [.05, 1.71, 0], -235, -641, 6, -12, [-30, 4, 12], [44, 0, 62], [[-1, .04, .18], .58], [[.44, -1, .08], .588], [.44, .90, .03]],
    [31, [.05, 1.62, 0], -258, -648, 0, -6, [-10, 4, 24], [56, 0, 80], [[-1, -.06, .24], .57], [[.48, -.92, .22], .584], [.64, .76, .10]],
    [32, [.04, 1.46, 0], -288, -660, -10, 6, [12, 4, 38], [66, 0, 88], [[-.98, -.14, .30], .57], [[.56, -.82, .40], .58], [.84, .48, .25]],
    [33, [.02, 1.22, 0], -321, -675, -20, 16, [30, 5, 46], [62, 0, 80], [[-.94, -.24, .36], .56], [[.62, -.74, .46], .575], [.88, .12, .45]],
    [34, [.01, .89, 0], -349, -686, -30, 24, [38, 6, 54], [50, 0, 64], [[-.90, -.32, .40], .56], [[.68, -.70, .36], .57], [.82, -.14, .55]],
  ];
  const turned = ([, [r, u, f], x, y, tx]) => ({hip: place(-y, r, f, u - HIP_Y), rot: [x, y, 0], tor: [tx, 0, 0]});
  const last = solve(tr.sample(22), 0).pose, aR = limbs('R', V.map(v => v[9]), bent(last, 'R'), [.5, -.2, -.9]);
  const aL = limbs('L', V.map(v => (v[8] === FLOOR ? toward(turned(v), 'L', FLOOR) : v[8])), bent(last, 'L'), [-.3, -.4, -1]);
  tr.hold(22, 'wR', 'aR', 'aL', 'head', 'root', 'bd', 'bn').at(24, {fL: P2}, 'l');
  V.forEach((v, i) => {
    const [t, , , , , hx, R, G, , , d, n = [0, 0, 1]] = v;
    tr.at(t, {...turned(v), head: [hx, 0, 0], lR: [R[0], 0, -R[1], R[2]], lfR: 1, wR: 0, bd: norm(d), bn: norm(n), aL: aL[i], aR: aR[i]}, 'l');
    if (G) tr.at(t, {lL: [G[0], 0, G[1], G[2]], lfL: 1}, 'l');
  });
  // down, low, and up
  const low = {hip: [...place(690, 0, -.05, -.26)], rot: [-367, -693, 0], tor: [-42, 2, 0]}, deep = {hip: [0, -.40, -.08], rot: [-372, -696, 0], tor: [-55, 3, 0]};
  tr.at(35, {...low, head: [30, -10, 0], lfR: 0, lfL: 0, fL: [-.26, 0, .22], fR: [.30, 0, -.28], aL: [44, 0, 48, 30], wR: 1, ...hold(reach(low, 'R', [.80, -.60, .10], .56), ray(60, -10), [.3, -1, .1])}, 'l');
  tr.at(37, {...deep, head: [44, -14, 0], aL: [84, 0, 14, 34], ...hold(reach(deep, 'R', [.84, -.54, -.06], .57), ray(66, -6), [.3, -1, .1])}, 'o');
  tr.hold(38, 'fL', 'fR', 'hip', 'rot', 'tor', 'head', 'aL', 'hR', 'bd', 'bn', 'pR');
  step(tr, 'R', 38, 42, [READY.fR[0], READY.fR[2]], .24); step(tr, 'L', 41, 45, [READY.fL[0], READY.fL[2]], .20);
  return {L, tr: tr.at(L, {...READY, rot: [-360, READY.rot[1] - 720, 0]}, 'io')};
}

// =========================================================== 라이징 브레이크 ===========================================================
// The body itself goes up and comes down (player/sk/b2): off the floor on 4, 5 b up from 12 to 25, down from 26; frame 33 stands until the floor is there, and
// the impact (34) can also come early, from 26 on. Here are only the poses round it.
function bu2() {
  const L = 60, tr = new Tracks(L, {...READY, hip: [.02, -.16, .06], rot: [-8, 30, 0], tor: [-14, 10, 0], fL: [-.13, .18, .26], fR: [.17, 0, -.20], aL: [30, 0, 22, 60],
    ...hold([.50, .74, -.10], ray(112, -14), [.4, -1, .1]), pR: [.7, .2, -.8]});
  tr.k.head[0].v = face([-8, 30, 0], [-14, 10, 0], 4);
  // the step in (left), down over it, and off
  const low = (t, hip, rot, tor, aL, arm, r, az, el, lay) => tr.at(t, {hip, rot, tor, head: face(rot, tor, 4), aL, ...hold(reach({hip, rot, tor}, 'R', arm, r), ray(az, el), add([0, lay - 1, 0], ccw(az).map(x => x * lay)))}, 'l');
  low(1, [0, -.25, .17], [-13, 34, 0], [-22, 12, 0], [48, 0, 14, 60], [.52, -.72, -.46], .56, 142, -14, .2); tr.at(1, {fL: [-.10, 0, .34]}, 'l');
  low(2, [-.02, -.28, .31], [-16, 37, 0], [-28, 15, 0], [64, 0, 8, 56], [.46, -.62, -.62], .58, 156, -10, .5); tr.at(2, {fR: [.16, .20, -.18]}, 'l');
  low(3, [-.02, -.03, .45], [-15, 44, 0], [-12, 14, 0], [96, 0, 24, 40], [.40, -.76, -.52], .585, 164, -26, .8); tr.at(3, {fR: [.16, .36, .30]}, 'l');
  tr.hold(3, 'fL', 'kL', 'kR', 'pR');
  // up, once round to her right, the arms folded at the chest; then she tips forward and the sword stands before her
  // tick, pelvis (its yaw frame), pitch, yaw, chest (pitch, yaw), head, the thighs and knees (left, right), the free arm, the sword arm (the chest's frame), the blade from the body's front
  const U = [
    [4, [0, .02, .36], -13, 72, 0, 16, [4, -22], [-34, 4, 14], [48, 5, 74], [[-.30, .30, .90], .50], [[.42, -.84, -.42], .588], [146, -38]],
    [5, [0, .05, .20], -6, 122, 4, 12, [2, 6], [-24, 3, 24], [26, 4, 62], [[-.10, -.10, 1], .46], [[.60, -.78, -.10], .58], [108, -36]],
    [6, [0, .06, .08], 0, 174, 4, 6, [0, 26], [-13, 2, 30], [5, 3, 46], [[.24, -.30, .92], .44], [[.42, -.62, .60], .50], [64, -12]],
    [7, [0, .06, 0], 2, 222, 2, 0, [-6, 32], [-7, 2, 34], [-6, 2, 36], [[.52, -.42, .74], .42], [[-.24, -.46, .84], .42], [28, 26]],
    [8, [0, .06, -.02], -4, 260, 0, -2, [-10, 28], [-3, 2, 34], [-6, 2, 40], [[.58, -.46, .68], .41], [[-.46, -.36, .80], .40], [8, 58]],
  ];
  const off = solve(tr.sample(3), 0).pose, aL = limbs('L', U.map(v => v[9]), bent(off, 'L'), [-.8, -.5, -.3], 40), aR = limbs('R', U.map(v => v[10]), bent(off, 'R'), [.8, -.5, -.3], 40);
  tr.hold(3, 'lfL', 'lfR', 'wR', 'bd', 'bn');
  U.forEach(([t, hip, x, y, tx, ty, hd, A, B, , , [az, el]], i) => tr.at(t, {hip, rot: [x, y, 0], tor: [tx, ty, 0], head: [...hd, 0], lL: [A[0], 0, A[1], A[2]], lR: [B[0], 0, -B[1], B[2]], lfL: 1, lfR: 1,
    aL: aL[i], aR: aR[i], wR: 0, bd: ray(y + az, el), bn: ray(y + az, el + 90)}, 'l'));
  // still turning, she tips over to the left until she lies on the air, her chest toward the target, the sword upright before it, both hands at the hilt. The charge
  // (13 to 24): she hangs there, the heels up, and draws together slowly. Then she rolls up, the sword goes up past her head to her back while the body opens
  // (29), and she folds over it (33). (On the way up and down the hands part and pass the head on either side.)
  // tick, the middle of the body (right, height, forward), the pelvis (its turn; its top's way and lean) and the chest, the head (its face, how upright, how far bowed),
  // the thighs and knees (left, right), the grip, the blade's way (right, forward), its edge (0 = to the right), 0..1 the left hand at the hilt, its place without
  const C = [
    [9, [0, 1.16, .01], [288, -72, 14], [290, -70, 18], [310, .8, 0], [4, 3, 40], [2, 3, 48], [-.26, 1.26, .24], [-.36, .08], -60, .2, [-.22, 1.18, .05]],
    [10, [-.01, 1.13, .03], [308, -66, 32], [316, -66, 36], [328, .7, 0], [12, 4, 54], [10, 5, 62], [-.15, 1.20, .40], [-.24, .22], -30, .5, [-.18, 1.06, .18]],
    [11, [-.03, 1.09, .05], [322, -64, 52], [337, -64, 55], [342, .56, 0], [24, 6, 74], [22, 7, 78], [-.065, 1.125, .43], [-.14, .25], 0, .8, [-.12, .94, .28]],
    [12, [-.04, 1.04, .06], [330, -62, 70], [350, -62, 72], [352, .46, 0], [36, 7, 94], [32, 9, 92], [0, 1.06, .44], [-.05, .24], 0, 1],
    [13, [-.05, 1.00, .07], [333, -62, 81], [357, -62, 82], [358, .4, 0], [44, 8, 100], [38, 10, 96], [.05, 1.02, .44], [0, .225], 0, 1],
    [16, [-.05, .985, .07], [336, -62, 88], [361, -62, 88], [361, .37, 0], [49, 8, 107], [42, 10, 103], [.05, 1.00, .44], [0, .235], 0, 1],
    [20, [-.05, .97, .07], [339, -62, 93], [365, -62, 93], [363, .35, 0], [54, 8, 115], [40, 10, 100], [.05, 1.00, .44], [0, .235], 0, 1],
    [24, [-.05, 1.00, .07], [338, -60, 88], [361, -60, 88], [360, .38, 0], [50, 8, 108], [24, 10, 82], [.05, 1.04, .43], [0, .20], 0, 1],
    [25, [-.03, 1.08, .06], [340, -54, 72], [357, -52, 72], [358, .5, -10], [48, 8, 104], [12, 10, 66], [.38, 1.18, .32], [.02, .06], 0, 0, [-.17, 1.11, .51]],
    [26, [0, 1.12, .04], [347, -40, 53], [357, -36, 50], [358, .75, -36], [44, 7, 100], [-2, 9, 48], [.49, 1.43, -.02], [0, -.30], 0, 0, [-.55, 1.50, .35]],
    [27, [.01, 1.13, .02], [353, -20, 40], [357, -16, 32], [359, 1, -56], [40, 7, 96], [-15, 8, 33], [.28, 1.63, -.27], [-.04, -.60], 0, 0, [-.25, 1.79, -.03]],
    [28, [.01, 1.14, .08], [357, -4, 33], [358, -3, 19], [360, 1, -60], [36, 6, 94], [-26, 7, 22], [.10, 1.85, -.17], [-.03, -.79], 0, 1],
    [29, [.01, 1.15, .10], [358, -2, 29], [358, -2, 13], [360, 1, -58], [33, 6, 90], [-31, 7, 16], [.10, 1.86, -.19], [-.03, -.82], 0, 1],
    [30, [.01, 1.15, .08], [359, -1, 31], [357, -3, 25], [360, 1, -62], [36, 6, 84], [-24, 7, 26], [.23, 1.89, .08], [-.10, -.68], 0, 0, [-.34, 1.91, .18]],
    [31, [.01, 1.13, .07], [361, 1, 38], [356, -4, 42], [360, 1, -60], [44, 6, 78], [-10, 7, 40], [.31, 1.70, .45], [-.12, -.30], 20, 0, [-.40, 1.52, .57]],
    [32, [0, 1.09, .03], [364, 4, 45], [355, -5, 55], [360, 1, -50], [57, 6, 66], [4, 8, 48], [.34, 1.32, .71], [-.14, .50], 45, 0, [-.31, 1.08, .72]],
    [33, [0, 1.06, .03], [366, 6, 50], [354, -6, 63], [360, 1, -40], [66, 6, 52], [10, 9, 46], [.05, .90, .69], [0, .99], 70, 1],
  ];
  // where the elbows point (right, left; right, up, forward): before the chest while she lies, out to the sides of the head on the way up and down
  const EL = {9: [[-.43, 0, .9], [-.95, .2, .1]], 10: [[0, 0, 1], [-.86, -.4, .3]], 11: [[.1, .2, .95], [-.68, -.5, .55]], 12: [[-.3, .2, .92], [-.5, -.6, .6]], 13: [[-.45, 0, .9], [-.47, -.5, .73]],
    16: [[-.5, -.15, .85], [-.45, -.5, .74]], 20: [[-.5, -.15, .85], [-.45, -.5, .74]], 24: [[-.25, .2, .95], [-.55, -.45, .7]], 25: [[.27, .3, .91], [-.61, -.47, .63]], 26: [[.7, .3, .65], [-.73, -.56, .38]],
    27: [[.84, .54, .1], [-.93, .28, .25]], 28: [[.88, .4, -.2], [-.6, .7, -.35]], 29: [[.87, .35, -.34], [-.6, .7, -.38]], 30: [[.98, .22, 0], [-.92, .03, -.38]], 31: [[1, 0, 0], [-1, -.04, -.06]],
    32: [[.98, -.17, -.1], [-.94, -.31, .15]], 33: [[.86, -.2, .4], [-.7, -.55, .4]]};
  let c0 = {rot: [-4, 260, 0], tor: [0, -2, 0]};
  tr.hold(8, 'wL', 'two', 'hL', 'pR', 'pL');
  for (const [t, m, P, K, [look, w, bow], A, B, grip, [r, f], side, two, free] of C) {
    c0 = trunk(add(m, ray(P[1], 90 - P[2]).map((x, i) => -.35 * x - (i === 1 ? HIP_Y : 0))), P, K, [look, w], c0); c0.head = euler(mul(q(c0.head), q([bow, 0, 0])));
    const pole = (x, u, z) => place(-c0.rot[1], x, z, u), d = [r, Math.sqrt(1 - r * r - f * f), f], a = side * Math.PI / 180;
    tr.at(t, {...c0, lL: [A[0], 0, A[1], A[2]], lR: [B[0], 0, -B[1], B[2]], wR: 1, wL: 1, two, ...(free && {hL: free}), ...hold(grip, d, add([Math.cos(a), 0, 0], cross(d, [1, 0, 0]).map(x => x * Math.sin(a)))),
      pR: pole(...EL[t][0]), pL: pole(...EL[t][1])}, 'l');
  }
  // the impact: low and wide, the blade in the ground ahead; it gives, holds (40), and she draws it out and rises
  const down = (t, u, f, lean, y, bend, c, ease, grip = [.06, .63, .58], d = [-.04, -.40, .91]) => {
    const rot = [lean, y, 0], tor = [bend, c, 0];
    tr.at(t, {hip: place(-y, 0, f, u), rot, tor, head: face(rot, tor, 360, .85), ...hold(grip, d, [0, -1, -.4])}, ease);
  };
  tr.hold(33, 'lfL', 'lfR');
  down(34, -.33, -.22, -30, 377, -10, -24, 'l'); tr.at(34, {lfL: 0, lfR: 0, wL: 0, fL: [-.22, 0, .32], fR: [.42, 0, -.84], kL: [-.35, 0, 1], kR: [.5, 0, 1], pR: [.7, -.6, -.5], pL: [-.7, -.7, -.3]}, 'l');
  down(35, -.405, -.20, -34, 378, -15, -27, 'l', [.06, .615, .58]); down(37, -.38, -.20, -31, 378, -12, -26, 'o'); down(40, -.39, -.20, -31, 378, -12, -26, 'io');
  tr.hold(40, ...CHANNELS.filter(c => tr.k[c].at(-1).t < 40));
  tr.at(48, {hip: [0, -.15, -.03], rot: [-7, 382, 0], tor: [-12, 0, 0], head: [6, -20, 0]}, 'io').at(43, {aL: [44, 0, 8, 70]}, 'l').at(49, {aL: [8, 0, 32, 42]}, 'io').at(L, {hip: READY.hip, rot: [0, READY.rot[1] + 360, 0], tor: READY.tor}, 'io');
  tr.hold(41, 'two').at(44, {two: 0}, 'io');
  swing(tr, [row(tr, 40), [47, [.30, -.62, .62], 136, ray(8, -12), [0, -1, -.2]], home(56)]); tr.at(48, {pR: READY.pR}, 'io');
  feet(tr, [[41, null, [.41, .24, -.79]], [42, null, [.35, .32, -.62]], [43, null, [.28, .31, -.43]], [44, null, [.21, .25, -.27]], [45, null, [.17, .15, -.18]], [46, null, READY.fR]]);
  step(tr, 'L', 46, 51, [READY.fL[0], READY.fL[2]], .26);
  return {L, tr: tr.at(L, {...READY, rot: [0, READY.rot[1] + 360, 0]}, 'io')};
}

// =========================================================== 오버 드라이브 ===========================================================
function bu3() {
  const L = 34, tr = new Tracks(L, {...READY, pR: [.6, 0, -.8]}), edge = b => cw(b);
  // tick, pelvis (right, forward, height), yaw, chest on it, lean of the pelvis, of the chest, the chest to the side; the arm's way, height, reach; the blade's way, height; the free arm;
  // the head: its face, how upright
  const T = [
    [0, [.02, -.02], -.11, 40, 8, -2, -9, 0, 74, -62, .54, 58, -6, [14, 0, 30, 60], 6, 1],
    [1, [.04, -.04], -.20, 50, 20, -4, -16, 0, 122, -48, .57, 104, -12, [34, 0, 8, 84], 0, 1],
    [2, [-.04, -.05], -.19, 26, 26, -6, -18, 0, 128, -34, .588, 124, -8, [40, 0, -8, 92], -10, 1],
    [3, [-.13, -.09], -.13, -46, 10, -7, -14, 0, 100, -14, .592, 94, -3, [22, 0, 22, 74], -60, 1],
    [4, [-.17, -.13], -.09, -122, 12, -6, -10, 0, 10, -8, .594, 0, 0, [4, 0, 62, 40], -150, .9],
    [5, [-.18, -.14], -.075, -198, 12, -5, -8, 0, -88, -7, .594, -100, 0, [-8, 0, 78, 20], -230, .9],
    [6, [-.17, -.13], -.09, -262, 8, -5, -9, 0, -174, -8, .594, -186, -1, [-10, 0, 80, 16], -300, .9],
    [7, [-.12, -.10], -.13, -302, 2, -5, -13, 0, -234, -12, .592, -244, -4, [-6, 0, 76, 18], -346, .9],
    [8, [-.07, -.06], -.19, -318, -4, -6, -20, 0, -270, -20, .588, -276, -9, [2, 0, 68, 24], -352, 1],
  ];
  for (const [t, [r, f], u, y, c, lean, bend, tip, az, el, s, b, bel, aL, look, w] of T) {
    const c0 = {hip: [...place(-y, r, f, u)], rot: [lean, y, 0], tor: [bend, c, tip]}, lay = [.2, .5, .8][t] ?? 1, e = edge(b);
    tr.at(t, {...c0, head: face(c0.rot, c0.tor, look, w), ...hold(reach(c0, 'R', ray(az, el), s), ray(b, bel), [.4 * (1 - lay) + e[0] * lay, -(1 - lay), .1 * (1 - lay) + e[2] * lay]), aL}, 'l');
  }
  // down between bent legs, the trunk folding away to her left; the sword's point runs along the floor at her right (13 to 15)
  // tick, pelvis (right, height, forward), its turn, the way and the angle its top leans, the chest's, the head's; the grip (or the arm's way, height, reach), the blade, its
  // edge; the free arm
  const G = [
    [9, [-.05, -.26, -.05], [-330, 20, 8], [-334, 8, 30], [-350, 0, 14], [-268, -24, .585], ray(-288, -14), -309, [4, 0, 62, 28]],
    [10, [.01, -.31, -.07], [-338, 0, 8], [-344, -14, 34], [-354, -20, 22], [-264, -26, .585], ray(-297, -21), -309, [8, 0, 56, 34]],
    [11, [.07, -.33, -.08], [-345, -20, 8], [-352, -32, 39], [-358, -40, 32], [-259, -26, .58], ray(-303, -27), -309, [14, 0, 48, 42]],
    [12, [.12, -.335, -.09], [-350, -40, 8], [-357, -46, 43], [-362, -55, 42], [.52, .80, .13], ray(-306, -31), -309, [18, 0, 42, 48]],
    [13, [.15, -.335, -.09], [-353, -55, 8], [-360, -56, 45], [-365, -62, 50], [.46, .865, .03], ray(-309, -34.4), -309, [20, 0, 38, 54]],
    [14, [.17, -.335, -.09], [-355, -62, 8], [-362, -60, 46], [-367, -66, 54], [.455, .87, .05], ray(-312, -34.8), -309, [22, 0, 34, 60]],
    [15, [.21, -.31, -.06], [-359, -72, 8], [-364, -70, 45], [-369, -70, 54], [.515, .985, .06], ray(-312, -40), -312, [28, 0, 26, 70]],
  ];
  let c0 = tr.sample(8);
  for (const [t, hip, P, C, hd, g, d, e, aL] of G) {
    c0 = trunk(hip, P, C, [0, 1], c0);
    tr.at(t, {...c0, head: euler(mul(conj(leaning(...C)), leaning(...hd))), ...hold(t < 12 ? reach(c0, 'R', ray(g[0], g[1]), g[2]) : g, d, cw(e)), aL}, 'l');
  }
  // the grip is thrown up to the side and the blade hangs under it; the weight goes over onto the right leg, the trunk tips away from the arm, the head hangs (16 to 20)
  // tick, pelvis (right, height, forward), its turn, the way and the angle its top leans, the chest's, the head's; the grip, the blade, the way of its flat side; the free arm
  const H = [
    [16, [.40, -.07, .06], [-367, -82, 8], [-370, -84, 36], [-378, -75, 55], [.60, 1.87, .16], [.24, -.955, -.15], -402, [38, 0, 12, 84]],
    [17, [.43, -.065, .08], [-374, -85, 10], [-376, -95, 38], [-390, -80, 60], [.60, 1.875, .17], [.25, -.95, -.18], -406, [44, 0, 6, 92]],
    [20, [.45, -.065, .08], [-378, -85, 11], [-379, -96, 40], [-396, -80, 66], [.60, 1.87, .17], [.25, -.95, -.18], -408, [46, 0, 4, 94]],
  ];
  for (const [t, hip, P, C, hd, g, d, e, aL] of H) {
    c0 = trunk(hip, P, C, [0, 1], c0);
    tr.at(t, {...c0, head: euler(mul(conj(leaning(...C)), leaning(...hd))), ...hold(g, d, ray(e + 180)), aL}, t < 17 ? 'l' : 'o');
  }
  const P = [-.22, 0, -.16], R = [.54, 0, .06];
  feet(tr, [
    [0, [-.18, .16, .06], [.17, 0, -.18]], [1, P, [.19, 0, -.20]], [2, P, [.19, 0, -.20]], [3, P, [.24, .20, -.30]], [4, P, [.16, .32, .18]], [5, P, [-.42, .32, .10]],
    [6, P, [-.36, .30, -.42]], [7, P, [.24, .28, -.42]], [8, P, [.52, .20, -.10]], [9, P, R], [15, P, R], [16, [-.15, .20, -.15], R], [17, [-.10, 0, -.14], R], [20, [-.10, 0, -.14], R]]);
  tr.at(3, {kR: [.3, 0, 1], kL: [-.2, 0, 1]}, 'l').hold(8, 'kR', 'kL').at(10, {kR: [.7, 0, .8], kL: [-.7, .6, .7]}, 'l').hold(15, 'kR', 'kL').at(17, {kR: [.5, 0, 1], kL: [-.5, 0, .9]}, 'l').hold(20, 'kR', 'kL');
  tr.hold(8, 'pR').at(12, {pR: [.75, .6, -.25]}, 'l').hold(15, 'pR').at(16, {pR: [-.4, .5, -.8]}, 'l').hold(21, 'pR');
  whirl(tr, 3, 8);
  // the arm comes down on her right side, the blade swings up to the front; the right foot is drawn in, then the left one
  tr.at(27, {hip: [0, -.13, -.02], rot: [-2, -352, 0], tor: [-8, 2, 0], head: [4, -10, 0], aL: [4, 0, 34, 34]}, 'io'); tr.at(L, {hip: READY.hip, rot: [0, READY.rot[1] - 360, 0], tor: READY.tor}, 'io');
  swing(tr, [row(tr, 20), [23, [.86, .50, .16], 150, [.36, -.86, .36], [.35, -.30, -.85]], [27, [.84, -.46, .22], 140, [.56, -.26, .78], [0, -.95, -.25]], home(L)]);
  step(tr, 'R', 21, 26, [READY.fR[0], READY.fR[2]], .24); step(tr, 'L', 26, 31, [READY.fL[0], READY.fL[2]], .28);
  return {L, tr: tr.at(L, {...READY, rot: [0, READY.rot[1] - 360, 0]}, 'io')};
}

// ============================================================= 템페스트 =============================================================
// Held in the reverse grip (the blade leaves the little finger's side of the fist: it runs back along the forearm and past the elbow), then off in a flash; the
// ticks 28 to 58 are not shown (`gone`). She comes back over the place, falls, and cuts once round in front of her, in the plain grip.
function bu4() {
  const L = 96, tr = new Tracks(L, {...READY, pR: [.8, .2, 0]});
  // the stance: the right leg stretched far back, the trunk low over the left one, the sword across before the chest, its blade out to the right
  // tick, pelvis, its turn and lean, the chest's, the head; the grip, the blade; the free hand's way
  const S = [
    [0, [.03, -.13, -.03], [32, 10, 5], [30, 0, 14], [4, 1], [.34, .96, .26], ray(48, 4), [-.45, -.80, .10], .50],
    [1, [.08, -.19, -.09], [36, 0, 8], [28, -8, 21], [3, .9], [.20, 1.03, .34], ray(62, 6), [-.45, -.86, .08], .54],
    [2, [.12, -.225, -.11], [38, -8, 11], [27, -16, 29], [2, .75], [.08, 1.09, .375], ray(73, 7), [-.42, -.90, .05], .57],
    [3, [.14, -.24, -.11], [39, -10, 13], [26, -20, 33], [0, .65], [.03, 1.105, .385], ray(79, 7), [-.40, -.92, .04], .575],
    [14, [.14, -.26, -.12], [40, -10, 14], [24, -20, 35], [0, .62], [.02, 1.085, .38], ray(80, 6), [-.38, -.92, .02], .57],
    [25, [.14, -.245, -.115], [40, -10, 13], [23, -20, 34], [0, .65], [.02, 1.11, .39], ray(78, 8), [-.41, -.91, .03], .575],
  ];
  let c0 = null;
  for (const [t, hip, P, C, hd, grip, d, way, r] of S) {
    c0 = trunk(hip, P, C, hd, c0);
    tr.at(t, {...c0, ...hold(grip, d, [0, -1, 0]), aL: hang(c0, 'L', way, r, [-.6, -.2, -.8]), pR: [.8, [.2, .4, .4][t] ?? .3, 0]}, t < 4 ? 'l' : 'io');
  }
  feet(tr, [[0, [-.16, 0, .20], [.32, .24, -.36]], [1, [-.21, .20, .25], [.52, .24, -.54]], [2, [-.27, .19, .31], [.64, 0, -.66]], [3, [-.30, 0, .34], null]]);
  tr.hold(25, 'fL', 'kL', 'kR', 'pR').hold(26, 'fR');
  // she draws together over the back leg, and is off
  c0 = trunk([.24, -.30, -.24], [48, 0, 14], [16, -12, 42], [0, .6], c0);
  tr.at(26, {...c0, ...hold([.14, .90, .40], ray(88, 5), [0, -1, 0]), aL: hang(c0, 'L', [-.34, -.70, .55], .54, [-.8, -.3, -.4]), fL: [-.24, .20, .20], pR: place(-48, .66, .70, -.20)}, 'l');
  c0 = trunk([.10, -.13, .22], [34, 0, 38], [22, -2, 56], [0, .75], c0);
  tr.at(27, {...c0, ...hold(reach(c0, 'R', [-.10, -.55, .80], .40), ray(94, 4), [0, -1, 0]), aL: hang(c0, 'L', [-.50, -.55, -.60], .57, [-.6, .3, -.7]), fR: [.56, .22, -.36], fL: [-.16, .34, .58]}, 'l');
  tr.at(28, {hip: add(c0.hip, place(-c0.rot[1], -.04, .55, .02)), hR: add(reach(c0, 'R', [-.10, -.55, .80], .40), [-.04, .02, .55]), fR: [.52, .30, .14], fL: [-.20, .36, 1.12]}, 'l');
  // back again: from the left hip once round to the right, with everything that falls behind it
  // tick, pelvis, its turn and lean, the chest's, the head; the arm's way, height, reach, the elbow's way (right, up, forward), the blade's way, height; the free hand;
  // the thighs and knees (left, right)
  const F = [
    [59, [0, 2.50, -.04], [-24, 0, 4], [-52, -20, 10], [-6, .8], [-98, 0, .47], [-.12, .5, .86], [-146, 16], [-.62, .16, -.76], .56, [34, 6, 64], [-12, 6, 42]],
    [60, [0, 1.90, -.05], [-34, -10, 12], [-70, -30, 22], [-4, .8], [-110, -4, .48], [-.33, .5, .8], [-160, 10], [-.70, .24, -.66], .57, [62, 8, 92], [24, 7, 92]],
    [61, [0, .98, -.06], [-43, -20, 16], [-84, -36, 32], [-2, .8], [-121, -7, .50], [-.5, .4, .75], [-170, 6], [-.72, .30, -.60], .57, [66, 8, 62], [6, 8, 44]],
    [62, [.07, -.28, -.11], [-46, -30, 16], [-92, -40, 38], [0, .8], [-126, -9, .52], [-.55, .5, .65], [-168, 3], [-.66, .20, -.70], .57],
    [63, [.07, -.33, -.11], [-24, -24, 17], [-56, -34, 43], [0, .8], [-80, -10, .575], [-.1, .9, .35], [-112, 1], [-.74, .06, -.55], .57],
    [64, [.11, -.36, -.17], [2, -26, 17], [-10, -36, 48], [-2, .75], [-4, -9, .594], [0, 1, 0], [-8, 0], [-.86, -.20, .10], .56],
    [65, [.15, -.37, -.21], [11, -26, 17], [6, -37, 51], [-5, .75], [82, -10, .594], [.1, .95, -.3], [84, 0], [-.76, -.50, .30], .55],
  ];
  tr.hold(28, ...CHANNELS); c0 = null;
  for (const [t, hip, P, C, hd, [az, el, s], [x, u, z], [b, bel], way, r, A, B] of [[44, ...F[0].slice(1)], ...F]) {     // (from 44 on, not shown: the limbs have settled when she is back)
    c0 = trunk(hip, P, C, hd, c0);
    tr.at(t, {...c0, ...hold(reach(c0, 'R', ray(az, el), s), ray(b, bel), ccw(b)), aL: hang(c0, 'L', way, r, [-.4, -.2, -.9]), pR: place(-c0.rot[1], x, z, u)}, 'l');
    if (A) tr.at(t, {lL: [A[0], 0, A[1], A[2]], lR: [B[0], 0, -B[1], B[2]], lfL: 1, lfR: 1}, 'l');
  }
  tr.at(62, {lfL: 0, lfR: 0, fL: [-.28, 0, .30], fR: [.48, 0, -.56], kL: [-.3, 0, 1], kR: [.5, 0, 1]}, 'l');
  feet(tr, [[63, null, [.48, 0, -.56]], [64, null, [.52, .22, -.62]], [65, null, [.57, .22, -.70]], [66, null, [.60, 0, -.74]]]);
  // the end pose: low over the left knee, the sword out to the right and behind, her face to what is left of them
  const E = [
    [66, [.17, -.375, -.24], [15, -26, 17], [12, -37, 53], [-12, .6], [.585, .77, -.11], 134, 'l'], [67, [.17, -.385, -.24], [16, -26, 18], [14, -38, 55], [-15, .54], [.57, .745, -.10], 137, 'l'],
    [70, [.17, -.375, -.24], [15, -26, 17], [12, -37, 53], [-18, .52], [.585, .765, -.11], 134, 'io'], [78, [.17, -.36, -.23], [15, -26, 16], [10, -36, 52], [-20, .6], [.585, .77, -.11], 133, 'io'],
  ];
  for (const [t, hip, P, C, hd, grip, b, ease] of E) {
    c0 = trunk(hip, P, C, hd, c0);
    tr.at(t, {...c0, ...hold(grip, ray(b, 0), ccw(b)), aL: hang(c0, 'L', [-.58, -.62, .42], .52, [-.7, -.2, -.7]), pR: place(-c0.rot[1], .3, -.2, .94)}, ease);
  }
  // up again, the sword comes round low on her right side
  tr.hold(78, ...CHANNELS.filter(c => tr.k[c].at(-1).t < 78));
  tr.at(86, {hip: [.04, -.17, -.05], rot: [-7, 22, 2], tor: [-14, 0, 3], aL: [16, 0, 28, 38]}, 'io');
  tr.at(L, {hip: READY.hip, rot: READY.rot, tor: READY.tor, aL: READY.aL}, 'io');
  swing(tr, [row(tr, 78), [85, [.84, -.52, .06], 156, ray(104, -16), ray(14, 0)], home(L)]);
  for (const [t, look, w] of [[79, -21, .62], [80, -25, .67], [81, -30, .73], [82, -34, .80], [83, -35, .86], [84, -34, .91], [85, -31, .95], [86, -27, .97], [87, -22, 1], [88, -17, 1], [89, -12, 1], [90, -8, 1], [91, -4, 1], [92, -1, 1], [93, 1, 1], [94, 2, 1]])
    tr.at(t, {head: face(tr.sample(t).rot, tr.sample(t).tor, look, w)}, 'l');
  feet(tr, [[79, null, [.58, .22, -.73]], [80, null, [.52, .30, -.66]], [81, null, [.44, .34, -.55]], [82, null, [.34, .34, -.42]], [83, null, [.25, .30, -.29]], [84, null, [.19, .24, -.20]], [85, null, READY.fR]]);
  step(tr, 'L', 85, 90, [READY.fL[0], READY.fL[2]], .28);
  return {L, tr: tr.at(L, {...READY}, 'io')};
}

export const clips = [
  {name: 'bu1', make: bu1, hit_ticks: [13]},
  {name: 'bu2', make: bu2, hit_ticks: [34], jump: [26, 34]},
  {name: 'bu3', make: bu3, hit_ticks: [4]},
  {name: 'bu4', make: bu4, hit_ticks: [28, 31, 34, 37, 40, 43, 46, 49, 52, 55, 64], gone: [28, 58]},
];
