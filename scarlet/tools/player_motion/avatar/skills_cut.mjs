// The beta skills' cuts and thrusts: the ready stance (sk_ready), 트리플렛 (sk1) and 쿼드러플렛 (sk1b), 슬래시 (sk2) and 크레센트 슬래시 (sk2b).
// Channels and helpers: ../cine/lib.mjs, moves.mjs; the table of ticks: tools/dev/plan/split/skills.md §4.
import {Tracks, REST, CHANNELS, solve, shoulders, euler, mul, q} from '../cine/lib.mjs';
import {READY, hold, back, add, norm} from './moves.mjs';

const D = Math.PI / 180;
// a direction: degrees clockwise from the target (seen from above), degrees over the horizon
const ray = (az, el = 0) => [Math.sin(az * D) * Math.cos(el * D), Math.sin(el * D), Math.cos(az * D) * Math.cos(el * D)];
const cw = az => ray(az + 90), ccw = az => ray(az - 90);          // the way a level cut goes at that azimuth
const FLAT = [1, 0, 0];                         // the edge of a thrust: the broad face up, so the camera behind sees the blade
const NECK = 78;                                // how far the head turns on the chest
// the head upright, its face to `az`, or as far that way as the neck goes
const gaze = (rot, tor, az = 0) => {
  const chest = rot[1] + tor[1], b = mul(q(rot), q(tor));
  return euler(mul([-b[0], -b[1], -b[2], b[3]], q([0, Math.max(chest - NECK, Math.min(chest + NECK, az)), 0])), [0, az - chest, 0]);
};
const reach = (c, side, arm, r) => add(shoulders({...REST, ...c})[side], norm(arm).map(x => x * r));
// one pose of the body with the sword: the right hand `r` blocks from its shoulder along `arm` (.594 = the arm is straight)
const pose = (hip, rot, tor, arm, r, blade, edge = [0, -1, 0], face = 0) =>
  ({hip, rot, tor, head: gaze(rot, tor, face), ...hold(reach({hip, rot, tor}, 'R', arm, r), blade, edge)});
// the same with the sword in the left hand, by the ways of its upper arm and of its forearm: the arm goes by its angles, for the solver lets an elbow
// come round by 40 degrees a tick. free = the right hand without the sword: the way from its shoulder, the distance (none: both hands are at the hilt)
const poseL = (hip, rot, tor, up, fore, blade, edge, free, face = 0) => {
  const {bd, bn} = hold([0, 0, 0], blade, edge), c = {hip, rot, tor}, hL = add(reach(c, 'L', up, .25), norm(fore).map(x => x * .34375));
  const p = solve({...REST, ...c, hL, pL: place(-rot[1], up[0], up[2], up[1]), wL: 1}, 0).pose;
  return {...c, head: gaze(rot, tor, face), aL: [...p.left_arm, p.left_elbow[0]], hR: free ? reach(c, 'R', ...free) : hL, wR: 1, bd, bn, ws: 1, lh: free ? 1 : 0};
};
// a place of the pelvis' frame (turned by `yaw`) in the world, and back with -yaw; a place on the floor by azimuth and distance
const place = (yaw, r, f, u = 0) => { const a = yaw * D; return [r * Math.cos(a) + f * Math.sin(a), u, -r * Math.sin(a) + f * Math.cos(a)]; };
const polar = (az, r, u = 0) => [r * Math.sin(az * D), u, r * Math.cos(az * D)];
// the feet by tick: [tick, left, right], null = no key. A foot's height is the middle of its sole: under a leaning shin that is .1 to .2 over the
// floor while the toe still touches it, so a foot in the air stands higher than that in the tables.
// The avatar itself moves on some ticks (player/sk/s1, s2: go_step, from the tick after the call; the ticks and the way are noted at each clip).
// The places here are seen from it, so on such a tick a foot that stands goes back by as much as the avatar goes forward, and the pelvis hangs
// back at first: it takes off slower than the avatar does
const feet = (tr, rows) => rows.forEach(([t, fL, fR]) => tr.at(t, {...(fL && {fL}), ...(fR && {fR})}, 'l'));
// every channel stays as it is until tick t (a key that is there already keeps its ease)
const keep = (tr, t, but = []) => tr.hold(t, ...CHANNELS.filter(c => !but.includes(c) && tr.k[c].at(-1).t < t));
// the legs of a whirl, from tick a to tick b (after all other keys): the solver lets a knee come round by 40 degrees a tick and would leave it behind the
// body, so on these ticks the legs are solved without the tick before and go by their angles
const whirl = (tr, a, b) => {
  tr.hold(a - 1, 'lfL', 'lfR');
  for (let t = a; t <= b; t++) {
    const p = solve({...tr.sample(t), lfL: 0, lfR: 0}, 0).pose;
    tr.at(t, {lL: [...p.left_leg, -p.left_knee[0]], lR: [...p.right_leg, -p.right_knee[0]], lfL: 1, lfR: 1}, 'l');
  }
  tr.at(b + 1, {lfL: 0, lfR: 0}, 'l');
};
// up from a lunge at tick t: the front foot draws in, the rear foot follows, the sword arm comes home last
const rise = (tr, t, L) => {
  keep(tr, t);
  tr.at(t + 5, {kL: READY.kL, ...pose([0, -.17, -.02], [-4, 14, 0], [-11, 0, 0], [.22, -.60, .72], .53, ray(12, 4), [.4, -1, .1]), aL: [-4, 0, 30, 36]}, 'io');
  const at = f => add(tr.val('fL', t).map((x, i) => x + ([-.14, 0, .18][i] - x) * f), [0, .32 * f * (1 - f) + .05 * Math.sin(Math.PI * f), 0]);
  feet(tr, [[t + 1, at(.24)], [t + 2, at(.62)], [t + 3, at(.90)], [t + 4, [-.14, 0, .18], tr.val('fR', t)],
    [t + 5, null, [.15, .24, -.50]], [t + 6, null, [.15, .25, -.38]], [t + 7, null, [.16, .21, -.25]], [t + 8, null, READY.fR]]);
  keep(tr, t + 5, ['fR']);
  return {L, tr: back(tr, L)};
};

export {ray, cw, ccw, gaze, reach, place, polar, feet, whirl};     // for skills_burst.mjs

// ======================================================= the common ready pose =======================================================
function ready() {
  const L = 14, tr = new Tracks(L, {...READY, ...pose([0, -.09, -.02], [0, 29, 0], [-7, 14, 0], [.50, -.86, -.04], .54, ray(20, 3), [.4, -1, 0]), aL: [22, 0, 52, 38]});
  tr.at(1, {...pose([0, -.125, -.03], [0, 32, 0], [-9, 21, 0], [.54, -.82, -.06], .52, ray(11, 2), [.8, -.8, 0]), aL: [14, 0, 72, 28]}, 'l');
  tr.at(3, {...pose([0, -.15, -.04], [0, 34, 0], [-10, 25, 0], [.55, -.80, -.10], .51, ray(7, 1), FLAT), aL: [6, 0, 82, 18]}, 'o');
  tr.at(8, {...pose([0, -.165, -.045], [0, 34, 0], [-11, 28, 0], [.55, -.80, -.14], .51, ray(6, 0), FLAT), aL: [3, 0, 85, 20]}, 'io');
  tr.hold(9, ...CHANNELS);
  return {L, tr: back(tr, L)};
}

// ============================================================ 트리플렛 ============================================================
function triplet() {
  const L = 38, tr = new Tracks(L, {...READY, fL: [-.13, .18, .26], fR: [.17, 0, -.22],
    ...pose([0, -.13, -.05], [0, 46, 0], [-6, 22, 0], [.25, -.95, -.05], .52, ray(48, 2), [.5, -.8, 0]), aL: [20, 0, 74, 26], pR: [.6, .1, -.8]});
  tr.at(2, {...pose([0, -.17, -.08], [0, 52, 0], [-8, 28, 0], [.12, -.95, -.10], .54, ray(72, 0)), aL: [10, 0, 82, 18]}, 'o');
  tr.at(4, {...pose([0, -.185, -.085], [0, 51, 0], [-9, 31, 0], [.10, -.95, -.12], .54, ray(75, -2)), aL: [10, 0, 82, 18]}, 'io');
  // tak: the hip, the chest, the arm; the elbow goes back between the two
  tr.at(5, {...pose([0, -.16, -.03], [-3, 28, 0], [-10, 20, 0], [.42, -.66, .34], .50, ray(32, 0), [.7, -.7, 0]), aL: [4, 0, 62, 36]}, 'l');
  tr.at(6, {...pose([0, -.17, .08], [-6, 8, 0], [-12, -24, 0], [.05, -.03, 1], .59, ray(-6, 1), FLAT), aL: [-34, 0, 46, 40]}, 'l');
  tr.at(7, {...pose([0, -.16, .06], [-5, 14, 0], [-10, -6, 0], [.22, -.44, .84], .52, ray(0, 2), FLAT), aL: [-14, 0, 48, 44]}, 'l');
  tr.at(8, {...pose([0, -.16, .02], [-3, 26, 0], [-9, 16, 0], [.42, -.82, .26], .49, ray(9, 3), FLAT), aL: [-4, 0, 56, 42]}, 'l');
  tr.at(9, {...pose([0, -.15, .10], [-6, 4, 0], [-14, -30, 0], [.08, .06, 1], .59, ray(-5, 4), FLAT), aL: [-24, 0, 52, 38]}, 'l');
  tr.at(10, {...pose([0, -.15, .09], [-6, 7, 0], [-13, -24, 0], [.10, -.02, 1], .575, ray(-3, 3), FLAT), aL: [-24, 0, 52, 40]}, 'l');
  // the sword is drawn far back, the weight goes onto the rear leg
  tr.at(11, {...pose([0, -.16, .04], [-4, 24, 0], [-11, -4, 0], [.36, -.48, .70], .53, ray(15, 1), [.8, -.6, 0]), aL: [-14, 0, 56, 38]}, 'l');
  tr.at(12, {...pose([0, -.19, -.03], [-2, 42, 0], [-11, 14, 0], [.34, -.90, .02], .53, ray(48, -4), [.4, -.9, 0]), aL: [4, 0, 68, 30]}, 'l');
  tr.at(13, {...pose([0, -.23, -.08], [0, 51, 0], [-12, 24, 0], [-.04, -.94, -.26], .55, ray(80, -10)), aL: [6, 0, 80, 20]}, 'l');
  tr.at(14, {...pose([0, -.255, -.11], [0, 54, 0], [-13, 28, 0], [-.38, -.84, -.36], .57, ray(98, -14)), aL: [6, 0, 86, 14]}, 'l');
  // and she springs in: the rear leg pushes the hip off while the sword is still behind
  tr.at(15, {...pose(place(-46, -.05, -.23, -.245), [-3, 46, 0], [-14, 37, 0], [-.42, -.84, -.38], .575, ray(101, -15)), aL: [2, 0, 84, 16]}, 'l');
  tr.at(16, {...pose(place(-33, -.02, -.09, -.19), [-7, 33, 0], [-16, 28, 0], [.32, -.84, -.12], .53, ray(62, -6), [.4, -.9, 0]), aL: [0, 0, 66, 26]}, 'l');
  tr.at(17, {...pose([0, -.17, .05], [-10, 13, 0], [-18, 2, 0], [.30, -.56, .62], .51, ray(18, 1), [.8, -.6, 0]), aL: [-14, 0, 60, 18]}, 'l');
  tr.at(18, {...pose([0, -.28, .14], [-12, -4, 0], [-20, -24, 0], [.05, .06, 1], .594, ray(-3, 3), FLAT), aL: [-26, 0, 62, 10]}, 'l');
  tr.at(19, {...pose([0, -.325, .16], [-13, -6, 0], [-22, -28, 0], [.05, .04, 1], .594, ray(-3, 1), FLAT), aL: [-32, 0, 62, 6]}, 'l');
  tr.at(21, {...pose([0, -.305, .15], [-12, -5, 0], [-20, -26, 0], [.05, .05, 1], .594, ray(-3, 3), FLAT), aL: [-28, 0, 62, 8]}, 'io');
  tr.at(25, {...pose([0, -.295, .145], [-12, -4, 0], [-19, -24, 0], [.06, .04, 1], .588, ray(-3, 2), FLAT), aL: [-26, 0, 60, 12]}, 'io');
  // the avatar: .15 on 5 and 6, .4 on 15, 16 and 17
  feet(tr, [
    [1, [-.135, .15, .33], [.17, 0, -.22]], [2, [-.14, 0, .35], null], [4, [-.14, 0, .35], [.17, 0, -.22]],
    [5, [-.135, .16, .43], [.17, 0, -.37]], [6, [-.13, 0, .42], [.17, .20, -.42]], [7, [-.13, 0, .42], [.17, .21, -.36]], [8, [-.13, 0, .42], [.17, 0, -.31]],
    [14, [-.13, 0, .42], [.17, 0, -.31]], [15, [-.13, .21, .17], [.17, 0, -.71]], [16, [-.13, .20, .41], [.16, .24, -.57]], [17, [-.13, .13, .57], [.15, .22, -.55]], [18, [-.13, 0, .54], [.15, 0, -.56]]]);
  return rise(tr, 25, L);
}

// =========================================================== 쿼드러플렛 ===========================================================
function quad() {
  const L = 36, tr = new Tracks(L, {...READY, fL: [-.13, .06, .44], fR: [.15, .04, -.52], kL: [-.2, .3, 1],
    ...pose([.01, -.20, .08], [-6, 22, 0], [-14, 6, 0], [.26, -.92, -.06], .53, ray(48, -2), [.5, -.8, 0]), aL: [-4, 0, 62, 26], pR: [.6, .1, -.8]});
  // the avatar goes .12 on 5 to 14, .08 on 15, .04 on 16 and, with an enemy close in front, back .2 on 2 and 3 first (player/sk/s1/tick2, slide);
  // it stays on the floor, the leap is in the rig
  // the 3rd thrust is drawn back: a low hop (backwards if the enemy is close), both feet are pulled in under her, she sinks onto the left one
  tr.at(1, {...pose([.02, -.22, -.02], [-7, 36, 0], [-14, 18, 3], [-.20, -.86, -.38], .565, ray(78, -3), [.4, -.9, 0]), aL: [8, 0, 78, 14], fL: [-.13, .12, .20], fR: [.15, .08, -.47]}, 'l');
  tr.at(2, {...pose([.02, -.29, -.13], [-9, 45, 0], [-18, 25, 6], [-.46, -.68, -.50], .585, ray(93, 1)), aL: [14, 0, 88, 6], fL: [-.13, .09, -.02], fR: [.15, .10, -.44]}, 'l');
  tr.at(3, {...pose([.02, -.32, -.17], [-10, 48, 0], [-20, 28, 8], [-.52, -.62, -.52], .59, ray(97, 5)), aL: [16, 0, 90, 4], fL: [-.13, 0, -.08], fR: [.15, .05, -.42]}, 'l');
  // off the left foot, the right knee drives up
  tr.at(4, {...pose([.02, -.05, -.11], [-3, 49, 0], [-9, 28, 10], [-.53, -.60, -.54], .59, ray(98, 9)), aL: [14, 0, 92, 4], fL: [-.13, 0, -.08], fR: [.16, .36, -.05]}, 'l');
  tr.hold(4, 'fL', 'fR', 'lfL', 'lfR');
  // [tick, pelvis up fwd, rot, tor, right thigh fwd out knee, left the same, sword arm, its length, blade, left arm]
  const AIR = [
    [5, [.23, -.06], [2, 51, -3], [-2, 28, 10], [58, 10, 78], [-20, 3, 4], [-.54, -.58, -.55], .59, ray(98, 13), [12, 0, 94, 4]],
    [6, [.53, -.02], [5, 53, -4], [2, 28, 11], [80, 13, 82], [-16, 3, 8], [-.54, -.57, -.56], .59, ray(98, 16), [12, 0, 95, 4]],
    [7, [.75, .01], [6, 54, -5], [4, 29, 11], [88, 15, 78], [-13, 4, 12], [-.54, -.57, -.56], .59, ray(98, 18), [12, 0, 95, 4]],
    [8, [.88, .03], [6, 55, -5], [4, 30, 11], [90, 16, 68], [-12, 4, 15], [-.54, -.57, -.56], .59, ray(98, 20), [12, 0, 95, 4]],
    [9, [.93, .05], [4, 55, -5], [2, 31, 11], [90, 16, 56], [-16, 4, 15], [-.54, -.57, -.56], .59, ray(98, 21), [12, 0, 95, 4]],
    [10, [.87, .07], [-2, 52, -3], [-4, 32, 9], [86, 14, 44], [-24, 4, 13], [-.52, -.61, -.54], .59, ray(97, 17), [8, 0, 92, 6]],
    [11, [.66, .10], [-9, 32, 0], [-12, 22, 4], [70, 8, 32], [-34, 4, 11], [.12, -.92, -.10], .55, ray(62, 4), [-6, 0, 74, 14]],
    [12, [.32, .17], [-16, 8, 0], [-21, -2, 0], [54, 2, 22], [-42, 4, 9], [.24, -.44, .82], .53, ray(14, -1), [-24, 0, 63, 12]],
  ];
  for (const [t, [u, f], rot, tor, R, l, arm, r, blade, aL] of AIR)
    tr.at(t, {...pose([.02, u, f], rot, tor, arm, r, blade, t === 11 ? [.9, -.5, 0] : t === 12 ? [.9, -.4, 0] : [0, -1, 0]), lR: [R[0], 0, -R[1], R[2]], lL: [l[0], 0, l[1], l[2]], lfR: 1, lfL: 1, aL}, 'l');
  // the right foot comes down as the blade is out full length; the left leg is still stretched behind her
  tr.at(13, {...pose([0, -.12, .25], [-18, -12, 0], [-25, -26, 0], [.05, .03, 1], .594, ray(-3, -4), FLAT), aL: [-38, 0, 60, 6], lfR: 0, lfL: 0, fR: [.16, 0, .66], fL: [-.14, .22, -.46], kR: [.2, .2, 1], kL: [-.2, 0, 1]}, 'l');
  tr.at(14, {...pose([0, -.27, .285], [-19, -14, 0], [-26, -29, 0], [.05, .02, 1], .594, ray(-3, -3), FLAT), aL: [-44, 0, 60, 4], fL: [-.14, .09, -.42]}, 'l');
  tr.at(15, {...pose([0, -.355, .30], [-19, -14, 0], [-26, -30, 0], [.05, .04, 1], .594, ray(-3, 0), FLAT), aL: [-46, 0, 61, 4], fL: [-.14, 0, -.38]}, 'l');
  tr.at(17, {...pose([0, -.39, .30], [-18, -13, 0], [-25, -29, 0], [.05, .06, 1], .594, ray(-3, 2), FLAT), aL: [-44, 0, 62, 4]}, 'o');
  tr.at(21, {...pose([0, -.37, .29], [-16, -11, 0], [-22, -26, 0], [.05, .07, 1], .588, ray(-3, 3), FLAT), aL: [-36, 0, 62, 8]}, 'io');
  keep(tr, 21);
  // up: she pushes herself off the right foot, the left one comes in under her, then the right side goes back with the sword
  tr.at(23, {...pose([0, -.25, .24], [-12, -4, 0], [-18, -18, 0], [.12, -.16, .98], .57, ray(0, 4), [.8, -.6, 0]), aL: [-26, 0, 50, 18]}, 'l');
  tr.at(26, {...pose([0, -.16, .12], [-6, 6, 0], [-12, -4, 0], [.24, -.60, .72], .53, ray(11, 5), [.4, -1, .1]), aL: [-6, 0, 32, 34]}, 'l');
  feet(tr, [[22, [-.14, .22, -.30]], [23, [-.14, .28, -.10]], [24, [-.14, .16, .08]], [25, [-.14, 0, .17], [.16, 0, .66]],
    [26, null, [.17, .14, .58]], [27, null, [.18, .20, .38]], [28, null, [.18, .20, .12]], [29, null, [.17, .13, -.08]], [30, null, READY.fR]]);
  keep(tr, 26, ['fR', 'fL']);
  tr.at(31, {kL: READY.kL, kR: READY.kR}, 'io');
  return {L, tr: back(tr, L)};
}

// ============================================================= 슬래시 =============================================================
function slash() {
  const L = 36, tr = new Tracks(L, {...READY, fL: [-.18, .20, -.08], fR: [.15, .13, .08], kR: [.8, 0, .6], kL: [-.7, 0, .7],
    ...pose([0, -.16, 0], [0, -10, 0], [-10, -20, 4], [-.30, -.70, .55], .52, ray(-20, 50), cw(-20)), aL: [40, 0, 10, 80], pR: [.8, -.4, -.2], pL: [-.8, -.2, -.5]});
  // the sword to the left hip, both hands at the hilt; still
  feet(tr, [[1, [-.22, .22, -.18], [.14, .14, .16]], [2, [-.24, 0, -.28], [.14, 0, .20]]]);
  tr.at(2, {...pose(place(38, .04, -.03, -.27), [-4, -38, 0], [-26, -23, 5], ray(-146, -30), .52, ray(-112, 66), cw(-112)), two: .7}, 'l');
  tr.at(3, {...pose(place(46, .055, -.045, -.32), [-5, -46, 0], [-32, -25, 6], ray(-157, -22), .50, ray(-136, 67), cw(-136)), two: 1}, 'o');
  tr.at(7, {...pose(place(49, .06, -.05, -.345), [-6, -49, 0], [-34, -26, 6], ray(-160, -21), .50, ray(-142, 68), cw(-142))}, 'io');
  tr.hold(7, 'kR', 'kL', 'two');
  // round on the right foot, once; the blade comes out of the turn from the left, level. The avatar goes .3 on 11 and 12
  // tick, hip (its place, height), pelvis, chest on it, lean; the arm's way, height, reach; the blade's way, height; the face; the free arm
  const T = [
    [8, [.05, .02], -.31, -38, -34, -31, -122, -30, .53, -130, 64, 0, [30, 0, 6, 92]],
    [9, [.07, .11], -.20, 14, -38, -14, -62, -36, .555, -56, 46, 4, [20, 0, 20, 80]],
    [10, [.08, .12], -.13, 94, -30, -10, 42, -26, .565, 58, 26, 36, [8, 0, 40, 60]],
    [11, [.09, .0], -.10, 180, -20, -8, 152, -16, .578, 168, 13, 130, [-4, 0, 60, 36]],
    [12, [.07, -.08], -.12, 262, -12, -8, 262, -10, .588, 268, 5, 230, [-12, 0, 74, 18]],
    [13, [.03, 0], -.17, 322, 4, -8, 361, -8, .592, 360, 0, 326, [-20, 0, 80, 10]],
    [14, [.03, -.02], -.215, 350, 20, -9, 420, -15, .592, 424, -8, 358, [-26, 0, 74, 8]],
    [15, [.03, -.03], -.245, 361, 30, -11, 453, -25, .59, 467, -16, 360, [-30, 0, 67, 8]],
    [16, [.03, -.03], -.265, 366, 35, -13, 470, -32, .585, 490, -21, 360, [-32, 0, 62, 8]],
    [18, [.03, -.03], -.275, 369, 38, -14, 479, -36, .58, 502, -23, 360, [-32, 0, 58, 10]],
    [25, [.03, -.03], -.26, 368, 36, -13, 477, -36, .575, 500, -22, 360, [-28, 0, 56, 14]],
  ];
  for (const [t, [r, f], u, y, c, lean, az, el, s, b, bel, face, aL] of T)
    tr.at(t, {...pose(place(-y, r, f, u), [0, y, 0], [lean, c, 0], ray(az, el), s, ray(b, bel), cw(b), face), aL, two: t < 9 ? .8 : 0}, t < 18 ? 'l' : t < 20 ? 'o' : 'io');
  feet(tr, [
    [8, [-.24, 0, -.28], [.14, 0, .20]], [9, polar(-104, .36, .23), [.14, 0, .20]], [10, polar(-16, .34, .20), [.14, 0, .20]], [11, [.36, .18, .02], [.14, 0, -.10]],
    [12, [.11, .20, -.53], [.15, .12, -.36]], [13, [-.44, 0, -.50], [.25, .21, .04]], [14, [-.44, 0, -.50], [.30, 0, .15]]]);
  tr.at(10, {kR: [.3, 0, 1], kL: [-.5, 0, .8]}, 'l'); tr.hold(12, 'kR', 'kL'); tr.at(14, {kR: [.7, 0, .7], kL: [-.5, 0, .8]}, 'l');
  whirl(tr, 9, 14);
  // home: the rear foot steps up, the other one steps back behind it
  keep(tr, 25);
  feet(tr, [[26, [-.42, .24, -.44]], [27, [-.36, .25, -.28]], [28, [-.28, .22, -.09]], [29, [-.20, .14, .09]], [30, READY.fL, [.30, 0, .15]],
    [31, null, [.28, .13, .11]], [32, null, [.23, .17, .01]], [33, null, [.18, .18, -.10]], [34, null, READY.fR]]);
  tr.at(31, {kL: READY.kL, ...pose([0, -.13, 0], [0, 378, 0], [-7, 16, 0], [.62, -.78, .02], .55, ray(420, -8), cw(420), 360), aL: [6, 0, 40, 34]}, 'io');
  tr.hold(30, 'kR'); tr.at(34, {kR: READY.kR}, 'l');
  keep(tr, 31, ['fR', 'kR']);
  return {L, tr: tr.at(L, {...READY, rot: [0, READY.rot[1] + 360, 0]}, 'io')};
}

// ========================================================= 크레센트 슬래시 =========================================================
function crescent() {
  // the arm of a pose by its two bones, the blade; the edge leads to the left
  const left = (hip, y, c, lean, up, fore, b, free, face) => poseL(hip, [0, y, 0], [lean, c, 0], ray(...up), ray(...fore), ray(...b), ccw(b[0]), free && [ray(...free), free[2] ?? .575], face);
  const L = 38, tr = new Tracks(L, {...READY, fL: [-.20, .20, .10], fR: [.20, .18, -.15], kL: [-.7, 0, .7], kR: [.7, 0, .7], pR: [.7, -.2, -.6],
    ...pose([0, -.20, -.01], [0, 34, 0], [-10, 28, 0], [.42, -.80, .24], .53, ray(126, -16), ccw(126)), aL: left([0, -.20, -.01], 34, 28, -10, [50, -40], [118, -30], [126, -16]).aL});
  // the left hand takes the hilt before the chest the other way round: the forearm lies across, the blade comes out under the little finger and runs
  // away below the elbow. The body coils round the sword; the free hand drops past the hip and stretches out behind
  // tick, height of the hip, pelvis, chest on it, lean; the upper arm, the forearm, the blade; the free arm
  const C = [
    [2, -.27, 44, 42, -14, [80, -20], [166, -22], [115, -17]],
    [3, -.30, 49, 53, -16, [99, -13], [183, -15], [111, -17], [60, -62, .50]],
    [4, -.32, 52, 59, -17, [108, -8], [193, -11], [108, -17], [170, -78, .53]],
    [5, -.335, 53, 62, -17, [112, -5], [197, -9], [104, -17], [205, -48, .56]],
    [6, -.342, 54, 63, -18, [114, -4], [199, -8], [101, -17], [213, -24]],
    [8, -.35, 54, 64, -18, [115, -3], [200, -8], [100, -17], [218, -7, .59]],
  ];
  feet(tr, [[1, [-.20, .21, .19], [.19, .18, -.21]], [2, [-.19, 0, .25], [.19, 0, -.27]]]);
  tr.at(2, {kL: [-.95, 0, .3], kR: [.7, 0, .7]}, 'l');
  for (const [t, u, ...at] of C) tr.at(t, left([0, u, -.01], ...at), t < 8 ? 'l' : 'o');
  tr.hold(8, 'fL', 'fR', 'kL', 'kR'); tr.at(9, {pR: [.7, -.6, -.2]}, 'l').at(10, {kL: [-.5, 0, .9]}, 'l');
  // round on the left foot, once; the blade goes ahead of the fist, the arm opens in the turn and folds again at its end. The avatar goes .2 on 9 and 10
  // tick, hip (ahead of the avatar, height), pelvis, chest on it, lean; the upper arm, the forearm, the blade; the free arm; the face; the foot that stands, the foot that goes round
  const T = [
    [9, -.08, -.30, 34, 67, -16, [101, -6], [185, -10], [87, -14], [205, -8], 0, [-.19, 0, .05], polar(136, .34, .20)],
    [10, -.06, -.21, 3, 65, -12, [62, -8], [146, -10], [46, -7], [165, -10], 0, [-.19, 0, -.15], polar(88, .34, .17)],
    [11, 0, -.13, -37, 57, -9, [5, -9], [82, -6], [-19, 0], [118, -12], 0, [-.19, 0, -.15], polar(38, .34, .18)],
    [12, 0, -.09, -84, 50, -7, [-58, -8], [10, -4], [-92, 1], [60, -14], -10, [-.06, .15, -.03], polar(-18, .33, .20)],
    [13, 0, -.08, -134, 44, -6, [-121, -8], [-60, -4], [-163, 1], [0, -16], -50, [.03, 0, .03], polar(-72, .32, .19)],
    [14, 0, -.08, -183, 39, -6, [-176, -9], [-117, -5], [-221, 1], [-58, -18], -125, [.03, 0, .03], polar(-124, .32, .17)],
    [15, 0, -.11, -227, 35, -8, [-222, -11], [-156, -6], [-261, 0], [-110, -22], -210, [.03, 0, .03], polar(-168, .34, .15)],
    [16, 0, -.17, -265, 30, -10, [-258, -13], [-184, -8], [-290, -2], [-152, -26], -290, [.03, 0, .03], [.26, 0, -.29]],
    [17, 0, -.225, -294, 25, -12, [-286, -13], [-210, -9], [-311, -4], [-182, -30], -340, [-.12, .22, .16], [.26, 0, -.29]],
    [18, 0, -.255, -309, 23, -13, [-299, -12], [-229, -9], [-325, -5], [-198, -32], -358, [-.22, 0, .25], [.26, 0, -.29]],
  ];
  for (const [t, f, u, y, c, lean, up, fore, b, free, face, fL, fR] of T) tr.at(t, {...left(place(-y, 0, f, u), y, c, lean, up, fore, b, free, face), fL, fR}, 'l');
  tr.at(20, left([0, -.27, 0], -317, 23, -14, [-304, -11], [-238, -9], [-333, -5], [-202, -33], -360), 'o');
  tr.at(24, left([0, -.25, 0], -319, 24, -13, [-305, -12], [-239, -10], [-334, -4], [-203, -36, .57], -360), 'io');
  tr.hold(13, 'pR'); tr.at(17, {pR: [0, -.6, -.8]}, 'l');           // the free elbow falls behind the arm, so the hand can swing forward from it
  whirl(tr, 9, 18);
  keep(tr, 24);
  // the right hand comes to the hilt, takes it, and the left one lets go
  tr.at(26, {hR: [.44, .72, .0], pR: [.2, -.6, -.8]}, 'l');
  tr.hold(27, 'lh'); tr.at(28, {...left([0, -.15, 0], -321, 22, -10, [-285, -16], [-244, -20], [-333, 4], null, -360), pR: [.5, -.5, -.7]}, 'io');
  feet(tr, [[27, [-.22, 0, .25]], [28, [-.20, .15, .23]], [29, [-.16, .14, .19]], [30, READY.fL, [.26, 0, -.29]], [31, null, [.24, .19, -.27]], [32, null, [.20, .20, -.22]], [33, null, READY.fR]]);
  keep(tr, 29, ['fL', 'fR']);
  // the hilt keeps clear of the chest on its way; the other face: the shorter way for the edge
  return {L, tr: tr.at(L, {...READY, bn: READY.bn.map(x => -x), rot: [0, READY.rot[1] - 360, 0]}, 'io', {hR: [.08, 0, -.03]})};
}

export const clips = [
  {name: 'sk_ready', make: ready, into: [['sk1', 0, 14], ['sk2', 0, 14], ['sk3', 0, 14], ['sk4', 0, 14]]},
  {name: 'sk1', make: triplet, hit_ticks: [6, 9, 18], into: [['sk1b', 21, 38]]},
  {name: 'sk1b', make: quad, hit_ticks: [13], from: ['sk1', 21]},
  {name: 'sk2', make: slash, hit_ticks: [13], into: [['sk2b', 19, 36]]},
  {name: 'sk2b', make: crescent, hit_ticks: [11], from: ['sk2', 19]},
];
