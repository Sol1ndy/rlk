// The player avatar's own motions (Lumine; the avatar rig lane, 12-22): ready stance, run, air, the four-hit combo, the guard,
// the put-away and the flinch. Original keys written for this pack: channel tracks for the pose solver of the cutscene actor
// (tools/player_motion/cine/lib.mjs: ST(r, u, f) = the avatar's right, up, forward; the origin at its feet), so a hand and a foot
// are placed in blocks and the joints follow. tools/build_player_runtime.mjs compiles the result.
//
// What the runtime does with a clip (tools/dev/plan/split/avatar.md):
//   frames     the whole body, the feet planted: shown while no movement key is held
//   upper      head, body, arms and weapon over the hip height LEGS_HIP: shown while the legs run (loco `legs`), so a hit, a guard
//              or a flinch never makes a walking avatar slide on planted feet
// Both have one pose per tick. hit_ticks / chain_tick: the blade reaches the front on the hit tick; the next hit may start from the
// chain tick. combat/request reads the same numbers as constants of load.mcfunction (the builder checks that they are equal).
import {Tracks, solve, REST, SWORD, HIP_Y} from '../cine/lib.mjs';

const norm = v => { const m = Math.hypot(...v); return v.map(x => x / m); };
const cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const add = (a, b) => a.map((x, i) => x + b[i]);
const mix = (a, b, u) => a.map((x, i) => x + (b[i] - x) * u);
// the grip at `hilt`, the blade along `dir`, its edge toward `edge` (the way it cuts)
const hold = (hilt, dir, edge = [0, -1, 0]) => { const d = norm(dir); return {hR: hilt, bd: d, bn: norm(cross(d, edge)), wR: 1, ws: 1}; };
const round = x => Math.round(x * 1e5) / 1e5;
const tidy = pose => Object.fromEntries(Object.entries(pose).map(([k, v]) => [k, v.map(round)]));

// ---- one pose per tick from a track; `loop`: solved twice round so the first tick already has its predecessor -------------------
function bake(tr, len, {loop = false} = {}) {
  const out = [];
  let hist = null;
  for (let pass = loop ? 0 : 1; pass < 2; pass++) for (let t = 0; t <= len; t++) {
    const s = solve(tr.sample(t), 0, hist);
    hist = s.hist;
    if (pass === 1) out.push({tick: t, pose: tidy(s.pose), short: s.info.short});
  }
  return out;
}

// ============================================================ stances ============================================================
// The ready stance: the left shoulder leads, the knees soft, the sword low at the right with its point behind (the first cut rises
// from there), the free hand half raised.
export const LEGS_HIP = .70;                     // the hip height of the running legs under an `upper` pose
const READY = {
  ...REST, fL: [-.14, 0, .17], fR: [.16, 0, -.17], kL: [-.25, 0, 1], kR: [.45, 0, 1],
  hip: [0, -.045, 0], rot: [0, 24, 0], tor: [-5, 4, 0], head: [2, -26, 0],
  aL: [24, 0, 20, 52], ...hold([.47, .87, -.08], [.50, -.42, -.76], [1, -.2, .5]), pR: [.75, -.3, -.6],
};
// the sword on the back: standing easy
const EASY = {
  ...REST, fL: [-.125, 0, .05], fR: [.135, 0, -.04], hip: [.012, -.004, 0], rot: [0, 5, 0], tor: [-1, 0, 0], head: [1, -5, 0],
  aR: [5, 0, -9, 15], aL: [3, 0, 9, 12],
};

function idle(base, {drawn}) {
  const L = 40, tr = new Tracks(L, base);
  for (let t = 1; t <= L; t++) {
    const a = 2 * Math.PI * t / L, s = Math.sin(a), c = Math.cos(a) - 1;
    tr.at(t, {
      hip: add(base.hip, [.003 * s, -.007 * s, 0]), tor: add(base.tor, [.9 * s, .6 * s, 0]), head: add(base.head, [-.5 * s, -.6 * s, 0]),
      aL: add(base.aL, [1.6 * s, 0, .8 * s, 1.5 * s]),
      ...(drawn ? {hR: add(base.hR, [.004 * s, -.010 * s, .003 * c])} : {aR: add(base.aR, [-1.2 * s, 0, -.7 * s, 1.2 * s])}),
    }, 'l');
  }
  return {length: L, tr};
}

// ============================================================== run ==============================================================
// 12 ticks a cycle at the avatar's walking speed (0.216 b a tick, one frame a tick); a foot stands for STAND ticks and moves back
// under the body by exactly the ground's speed, so it does not slide.
export const RUN = {len: 12, speed: .216, stand: 3.2, reach: .30};
const spline = (P, x) => {                       // Catmull-Rom through [x, ...values]
  let i = 1;
  while (i < P.length - 2 && P[i + 1][0] <= x) i++;
  const [a, b, c, d] = [P[i - 1], P[i], P[i + 1], P[i + 2]], h = c[0] - b[0], u = (x - b[0]) / h;
  return b.slice(1).map((v, k) => {
    k++;
    const m0 = (c[k] - a[k]) / (c[0] - a[0]) * h, m1 = (d[k] - b[k]) / (d[0] - b[0]) * h;
    return (2 * u ** 3 - 3 * u ** 2 + 1) * b[k] + (u ** 3 - 2 * u ** 2 + u) * m0 + (-2 * u ** 3 + 3 * u ** 2) * c[k] + (u ** 3 - u ** 2) * m1;
  });
};
function footAt(p) {                             // p in ticks since this foot landed -> [f, u]
  const {len, speed, stand, reach} = RUN, off = reach - speed * stand;
  p = ((p % len) + len) % len;
  if (p <= stand) return [reach - speed * p, 0];
  const w = len - stand, P = [
    [stand - 1, off + speed, 0], [stand, off, 0], [stand + .20 * w, off - .13, .17], [stand + .46 * w, -.16, .33], [stand + .72 * w, .30, .25],
    [stand + .90 * w, .40, .07], [len, reach, 0], [len + 1, reach - speed, 0]];
  const [f, u] = spline(P, p);
  return [f, Math.max(0, u)];
}
// flat: the hip at LEGS_HIP on every tick (the legs under an upper pose)
function run({drawn, flat = false}) {
  const L = RUN.len, tr = new Tracks(L, REST);
  for (let t = 0; t <= L; t++) {
    const a = 2 * Math.PI * (t - RUN.stand / 2) / L;                 // 0 = the middle of the right foot's stand
    const [fr, ur] = footAt(t), [fl, ul] = footAt(t - L / 2);
    const bob = Math.cos(2 * a), s = Math.sin(a), c = Math.cos(a);
    const hipU = flat ? LEGS_HIP - HIP_Y : .702 - .030 * bob - HIP_Y;
    const yaw = -9 * Math.sin(a + .9);                                // the hip of the leg that swings forward leads
    tr.at(t, {
      fR: [.095, ur, fr], fL: [-.095, ul, fl], kR: [.10, 0, 1], kL: [-.10, 0, 1],
      hip: [flat ? 0 : .018 * c, hipU, 0], rot: [flat ? 0 : -7, flat ? 0 : yaw, flat ? 0 : 1.6 * c],
      tor: [-8 - 1.5 * bob, -2.1 * yaw + (drawn ? 6 : 0), -1.6 * c], head: [11 + 1.2 * bob, 1.0 * yaw - (drawn ? 5 : 0), 0],
      aL: [6 - 40 * Math.sin(a + .9), 0, 11, 62 + 14 * Math.sin(a + .9)],
      ...(drawn
        ? {...hold([.46 + .015 * c, .92 + .018 * bob, -.16 + .06 * Math.sin(a + .9)], [.46 + .05 * c, -.26 + .05 * bob, -.85], [1, 0, .5]), pR: [.8, -.2, -.6]}
        : {aR: [6 + 40 * Math.sin(a + .9), 0, -11, 62 - 14 * Math.sin(a + .9)]}),
    }, 'l');
  }
  return {length: L, tr};
}

// ============================================================== air ==============================================================
// 12 ticks = a jump (0.42 b a tick): the push, the tuck at the top, the legs reaching for the ground; a longer fall keeps the last pose
function air({drawn}) {
  const L = 12, tr = new Tracks(L, REST), up = -.02;
  const arms = drawn
    ? [hold([.50, .98, -.16], [.55, -.20, -.81]), hold([.56, 1.12, -.10], [.72, .02, -.70]), hold([.54, 1.16, -.06], [.74, .10, -.67])]
    : [{aR: [-18, 0, -26, 40]}, {aR: [8, 0, -48, 38]}, {aR: [12, 0, -58, 30]}];
  const legs = {lfR: 1, lfL: 1};
  tr.at(0, {...legs, hip: [0, up, 0], lR: [34, 0, -3, 46], lL: [-20, 0, 3, 22], rot: [-5, 0, 0], tor: [-5, 0, 0], head: [6, 0, 0], aL: [38, 0, 26, 46], ...arms[0]}, 'l');
  tr.at(4, {lR: [52, 0, -4, 78], lL: [-6, 0, 4, 52], rot: [-3, 0, 0], tor: [-7, 4, 0], head: [6, -4, 0], aL: [30, 0, 46, 40], ...arms[1]}, 'io');
  tr.at(8, {lR: [36, 0, -4, 60], lL: [4, 0, 4, 44], rot: [-2, 0, 0], tor: [-7, 3, 0], head: [2, -3, 0], aL: [22, 0, 58, 34], ...arms[2]}, 'io');
  tr.at(12, {lR: [22, 0, -4, 34], lL: [-2, 0, 4, 26], rot: [-3, 0, 0], tor: [-8, 2, 0], head: [-2, -2, 0], aL: [18, 0, 62, 30], ...arms[2]}, 'io');
  return {length: L, tr};
}

// ============================================================ the combo ===========================================================
// Every cut lands within 2-5 ticks of the click; the blade passes the front on the hit tick and slows down after it, so the eye
// reads the cut from the wind-up and the held end.
const back = (tr, t, ease = 'io') => tr.at(t, {...READY, wL: 0, two: 0}, ease);

// 1: from low at the right, up across to high at the left; the right foot steps in
function cut1() {
  const L = 17, tr = new Tracks(L, {
    ...READY, fL: [-.13, 0, .20], fR: [.18, 0, -.20], hip: [.01, -.10, -.02], rot: [0, 42, 0], tor: [-10, 14, 0], head: [6, -52, 0],
    aL: [46, 0, 18, 58], ...hold([.47, .84, -.26], [.42, -.34, -.84], [1, 0, 0]), pR: [.7, -.2, -.7]});
  tr.at(1, {hip: [0, -.11, .03], rot: [0, 22, 0], tor: [-11, 4, 0], head: [6, -24, 0], fR: [.16, .07, .06], ...hold([.60, .86, .16], [.86, -.38, .34], [0, .3, 1])}, 'l');
  tr.at(2, {hip: [0, -.09, .06], rot: [0, -8, 0], tor: [-8, -10, 0], head: [5, 18, 0], fR: [.13, .03, .27], fL: [-.13, 0, .02], ...hold([.24, 1.12, .55], [.10, .16, .98], [-1, .7, 0])}, 'l');
  tr.at(3, {hip: [-.01, -.075, .05], rot: [0, -30, 0], tor: [-4, -22, 0], head: [4, 48, 0], fR: [.12, 0, .29], fL: [-.14, 0, -.14], aL: [-20, 0, 34, 40], ...hold([-.16, 1.40, .46], [-.70, .56, .44], [-1, .5, -.6])}, 'l');
  tr.at(4, {hip: [-.012, -.07, .04], rot: [0, -38, 0], tor: [-2, -27, 0], head: [4, 60, 0], fL: [-.15, 0, -.18], aL: [-34, 0, 36, 34], ...hold([-.36, 1.49, .30], [-.86, .50, -.12], [-1, .3, -1]), pR: [.2, -.6, .7]}, 'l');
  tr.at(7, {hip: [-.012, -.065, .035], rot: [0, -40, 0], tor: [-2, -28, 0], head: [4, 62, 0], ...hold([-.39, 1.50, .24], [-.80, .52, -.30], [-1, .3, -1])}, 'o');
  tr.at(10, {rot: [0, -20, 0], tor: [-4, -12, 0], head: [3, 30, 0], aL: [0, 0, 26, 44], ...hold([-.12, 1.22, .46], [-.55, .38, .74], [1, -.4, 0])}, 'io');
  tr.at(13, {hip: [0, -.055, .01], rot: [0, 6, 0], tor: [-5, 2, 0], head: [2, -8, 0], fR: [.15, .03, .02], ...hold([.34, .96, .34], [.52, -.24, .82], [1, -.4, 0]), pR: [.6, -.4, -.4]}, 'io');
  return {L, tr: back(tr, L)};
}
// 2: back down from high at the left to low at the right; the left foot steps in
function cut2() {
  const L = 14, tr = new Tracks(L, {
    ...READY, fL: [-.15, 0, -.18], fR: [.12, 0, .28], hip: [-.01, -.085, .02], rot: [0, -44, 0], tor: [2, -26, 0], head: [2, 64, 0],
    aL: [-20, 0, 30, 46], ...hold([-.36, 1.58, .22], [-.52, .74, -.42], [-.3, .3, 1]), pR: [.3, -.5, .8]});
  tr.at(1, {hip: [0, -.10, .04], rot: [0, -26, 0], tor: [-6, -16, 0], head: [5, 40, 0], fL: [-.14, .07, .04], ...hold([-.20, 1.54, .46], [-.62, .56, .55], [.6, -.4, .6])}, 'l');
  tr.at(2, {hip: [.005, -.11, .07], rot: [0, 6, 0], tor: [-13, 4, 0], head: [8, -8, 0], fL: [-.13, .02, .25], fR: [.13, 0, .03], aL: [30, 0, 24, 60], ...hold([.16, 1.16, .60], [-.05, .02, 1], [.8, -.6, 0]), pR: [.6, -.5, .2]}, 'l');
  tr.at(3, {hip: [.01, -.115, .06], rot: [0, 32, 0], tor: [-13, 16, 0], head: [8, -44, 0], fL: [-.13, 0, .27], fR: [.15, 0, -.14], aL: [40, 0, 30, 56], ...hold([.48, .90, .38], [.72, -.36, .60], [.7, -.6, -.7])}, 'l');
  tr.at(4, {hip: [.012, -.11, .05], rot: [0, 42, 0], tor: [-11, 20, 0], head: [7, -58, 0], fR: [.16, 0, -.19], ...hold([.58, .80, .10], [.86, -.38, -.34], [-.2, -.3, -1]), pR: [.8, -.3, -.4]}, 'l');
  tr.at(7, {hip: [.012, -.10, .045], rot: [0, 44, 0], tor: [-10, 20, 0], head: [7, -60, 0], ...hold([.56, .80, -.02], [.68, -.36, -.64], [-.2, -.3, -1])}, 'o');
  return {L, tr: back(tr, L)};
}
// 3: on with the turn of 2, once round to its right; the blade comes out of the turn from the left, level
function cut3() {
  const L = 16, D = Math.PI / 180;
  // yaw, the blade's angle to the body's right (+ = ahead of it, clockwise), the grip's distance, heights, the feet's circle
  const T = [
    {y: 62, b: -34, d: .50, u: .92, hu: -.13, lean: -12, bu: -.10, lift: 0},
    {y: 142, b: -38, d: .54, u: .98, hu: -.10, lean: -10, bu: -.06, lift: .10},
    {y: 226, b: -26, d: .58, u: 1.06, hu: -.09, lean: -8, bu: 0, lift: .14},
    {y: 292, b: -4, d: .62, u: 1.10, hu: -.11, lean: -11, bu: .02, lift: .05},
    {y: 346, b: 26, d: .60, u: 1.06, hu: -.11, lean: -11, bu: -.04, lift: 0},
    {y: 378, b: 48, d: .57, u: .98, hu: -.10, lean: -9, bu: -.14, lift: 0},
    {y: 388, b: 58, d: .55, u: .92, hu: -.095, lean: -8, bu: -.22, lift: 0},
  ];
  const at = k => {
    const {y, b, d, u, hu, lean, bu, lift} = k, a = y * D, w = (y + b) * D;
    const dir = [Math.cos(w), bu, -Math.sin(w)], tan = [-Math.sin(w), 0, -Math.cos(w)];
    const place = (r, f, h = 0) => [r * Math.cos(a) + f * Math.sin(a), h, -r * Math.sin(a) + f * Math.cos(a)];
    return {rot: [0, y, 0], hip: [0, hu, 0], tor: [lean, 4, 0], head: [6, y < 200 ? -30 : Math.max(-70, 360 - y - 4), 0],
      fL: place(-.10, .06), fR: place(.17, -.06, lift), kL: [...place(-.2, 1)], kR: [...place(.2, 1)],
      ...hold([d * Math.cos(w), u, -d * Math.sin(w)], dir, tan), pR: place(.6, -.8, -.5), aL: [10, 0, 62, 40]};
  };
  const tr = new Tracks(L, {...READY, ...at(T[0])});
  T.slice(1).forEach((k, i) => tr.at(i + 1, at(k), 'l'));
  tr.at(8, {rot: [0, 390, 0], hip: [0, -.09, 0], fL: [-.13, 0, .19], fR: [.17, 0, -.18]}, 'o');
  const end = {...READY, rot: [0, 384, 0]};
  tr.at(L, end, 'io');
  return {L, tr};
}
// 4: a hop, both hands, straight down; the end is held (the only long recovery of the combo)
function cut4() {
  const L = 26, tr = new Tracks(L, {
    ...READY, fL: [-.14, 0, .18], fR: [.18, 0, -.20], hip: [0, -.17, -.02], rot: [0, 30, 0], tor: [-14, 8, 0], head: [10, -36, 0],
    aL: [60, 0, 10, 80], ...hold([.50, 1.04, .10], [.72, .42, -.55], [0, 1, 0]), pR: [.9, -.2, -.4], two: 0});
  // the leap: the knees come up, the blade goes over the right shoulder
  const leap = {lfR: 1, lfL: 1};
  tr.at(1, {hip: [0, -.01, .02], rot: [0, 22, 0], tor: [0, 6, 0], head: [2, -26, 0], lfR: .7, lfL: .7, lR: [-16, 0, -5, 40], lL: [40, 0, 5, 62], ...hold([.36, 1.50, .16], [.46, .80, -.38], [0, .4, -1]), two: .6, pL: [-1, 0, .4], pR: [1, 0, .1]}, 'l');
  tr.at(2, {hip: [0, .17, .03], rot: [2, 14, 0], tor: [9, 4, 2], head: [-6, -16, 0], ...leap, lR: [-18, 0, -5, 66], lL: [58, 0, 5, 84], ...hold([.24, 1.90, .20], [.50, .40, -.77], [0, -.6, -1]), two: 1}, 'l');
  tr.at(3, {hip: [0, .22, .04], rot: [2, 10, 0], tor: [12, 2, 2], head: [-6, -10, 0], lR: [-12, 0, -5, 70], lL: [60, 0, 5, 80], ...hold([.21, 1.97, .20], [.52, .30, -.80], [0, -.8, -1])}, 'l');
  tr.at(4, {hip: [0, .06, .10], rot: [-6, -2, 0], tor: [-14, -2, 0], head: [12, 4, 0], lfR: .4, lfL: .4, lR: [-26, 0, -6, 30], lL: [44, 0, 5, 40], fL: [-.15, 0, .40], fR: [.18, 0, -.32], ...hold([.10, 1.72, .62], [.20, .74, .64], [-.2, -.7, .8])}, 'l');
  tr.at(5, {hip: [0, -.22, .10], rot: [-6, -10, 0], tor: [-32, -6, 0], head: [28, 16, 0], lfR: 0, lfL: 0, fL: [-.16, 0, .42], fR: [.18, 0, -.32], kL: [-.2, 0, 1], kR: [.4, 0, 1], ...hold([-.06, .96, .80], [-.30, -.10, .95], [-.4, -1, -.1])}, 'l');
  tr.at(6, {hip: [0, -.255, .10], rot: [-6, -18, 0], tor: [-35, -12, 0], head: [30, 30, 0], ...hold([-.20, .76, .70], [-.62, -.30, .72], [-.4, -1, -.1])}, 'l');
  tr.at(8, {hip: [0, -.245, .10], rot: [-6, -20, 0], tor: [-34, -13, 0], ...hold([-.24, .76, .64], [-.72, -.28, .62], [-.4, -1, -.1])}, 'o');
  tr.at(12, {hip: [0, -.22, .09], rot: [-5, -18, 0], tor: [-30, -11, 0], head: [26, 28, 0], ...hold([-.22, .78, .64], [-.68, -.26, .68], [-.4, -1, -.1]), two: 1}, 'io');
  tr.at(17, {hip: [0, -.13, .04], rot: [-2, 10, 0], tor: [-14, 2, 0], head: [10, -12, 0], fL: [-.14, 0, .26], fR: [.17, .05, -.20], ...hold([.34, .92, .46], [.44, -.24, .86], [1, -.3, 0]), two: 0, aL: [40, 0, 18, 60], pR: [.7, -.4, -.4]}, 'io');
  tr.at(21, {hip: [0, -.07, .01], rot: [0, 20, 0], fR: [.16, 0, -.18], ...hold([.52, .90, .14], [.86, -.28, .10], [1, -.3, 0]), pR: [.8, -.3, -.5]}, 'io');
  return {L, tr: back(tr, L)};
}

// ============================================================ the guard ===========================================================
// The sword is up on the first tick and stays for the parry window (#parW1 10 ticks), then drops back
function guard() {
  const L = 14, G = {
    ...READY, fL: [-.16, 0, .20], fR: [.18, 0, -.22], hip: [0, -.12, -.04], rot: [0, 12, 0], tor: [-2, 0, 0], head: [2, -10, 0],
    ...hold([.33, 1.13, .40], [-.66, .72, .22], [.3, .2, 1]), pR: [1, -.7, -.1], wL: 1, hL: [.02, 1.42, .44], pL: [-1, -.6, 0]};
  const tr = new Tracks(L, G);
  tr.at(1, {hip: [0, -.14, -.05], ...hold([.32, 1.16, .39], [-.67, .72, .20], [.3, .2, 1]), hL: [.01, 1.45, .43]}, 'o');
  tr.at(9, {hip: [0, -.135, -.048], ...hold([.32, 1.15, .39], [-.67, .72, .20], [.3, .2, 1]), hL: [.01, 1.44, .43]}, 'l');
  tr.hold(9, 'wL', 'aL', 'fR', 'fL', 'rot', 'tor', 'head', 'pR');
  tr.at(11, {wL: .3, rot: [0, 16, 0], tor: [-4, 2, 0], head: [2, -16, 0], ...hold([.46, 1.02, .26], [.62, .16, .76], [1, -.4, 0]), pR: [.8, -.4, -.4]}, 'io');
  tr.at(13, {wL: 0, ...hold([.52, .90, .06], [.88, -.32, -.20], [1, -.4, 0])}, 'l');
  return {L, tr: back(tr, L)};
}
// a block of the 2nd / 1st stage: the blow pushes the guard in, the body gives and stands again
function guardHit() {
  const L = 11, tr = new Tracks(L, {
    ...READY, fL: [-.16, 0, .16], fR: [.18, 0, -.30], hip: [0, -.15, -.14], rot: [6, 16, 0], tor: [9, 2, 0], head: [-9, -14, 0],
    ...hold([.31, 1.17, .22], [-.58, .80, -.16], [.3, .2, 1]), pR: [1, -.7, -.1], wL: 1, hL: [.02, 1.46, .22], pL: [-1, -.6, 0]});
  tr.at(2, {hip: [0, -.17, -.17], rot: [7, 17, 0], tor: [11, 3, 0], ...hold([.31, 1.14, .18], [-.55, .80, -.24], [.3, .2, 1]), hL: [.01, 1.42, .16]}, 'o');
  tr.at(6, {hip: [0, -.11, -.05], rot: [0, 18, 0], tor: [-3, 2, 0], head: [2, -18, 0], wL: .2, ...hold([.44, 1.04, .30], [.30, .50, .81], [1, -.4, 0]), pR: [.8, -.5, -.3]}, 'io');
  tr.at(8, {wL: 0, ...hold([.53, .92, .06], [.88, -.26, -.20], [1, -.4, 0])}, 'l');
  return {L, tr: back(tr, L)};
}

// ============================================================= flinch =============================================================
function flinch() {
  const L = 9, tr = new Tracks(L, {
    ...READY, fL: [-.14, 0, .14], fR: [.17, 0, -.26], hip: [0, -.09, -.06], rot: [6, 34, 0], tor: [13, 12, 4], head: [-14, -30, -6],
    aL: [-24, 0, 52, 30], ...hold([.50, .98, -.22], [.66, -.10, -.74], [1, -.2, .5]), pR: [.75, -.3, -.6]});
  tr.at(2, {hip: [0, -.12, -.08], rot: [7, 36, 0], tor: [16, 14, 5], head: [-10, -34, -6], aL: [-30, 0, 58, 26], ...hold([.50, .96, -.28], [.64, -.16, -.75], [1, -.2, .5])}, 'o');
  return {L, tr: back(tr, L)};
}

// ============================================================= dodges =============================================================
// The body's own move is player/dodge/speed: a twist 0.4 b in 3 ticks, a step 1.6 b in 5, a back-step 2.7 b in 4.
// no direction held: the shoulders slip past the blow
function twist() {
  const L = 8, tr = new Tracks(L, {
    ...READY, fL: [-.15, 0, .18], fR: [.18, 0, -.16], hip: [-.05, -.11, 0], rot: [-2, -6, -4], tor: [-6, -30, -5], head: [4, 34, 4],
    aL: [30, 0, 34, 70], ...hold([.36, 1.00, .30], [.70, -.10, .70], [1, 0, 0])});
  tr.at(1, {hip: [-.09, -.15, .01], rot: [-3, -18, -7], tor: [-8, -44, -8], head: [6, 56, 6], aL: [-20, 0, 44, 50], ...hold([.10, 1.10, .48], [.30, .10, .95], [1, 0, 0])}, 'l');
  tr.at(3, {hip: [-.09, -.15, .02], rot: [-3, -20, -7], tor: [-8, -46, -8], ...hold([.06, 1.10, .48], [.22, .12, .97], [1, 0, 0])}, 'o');
  tr.at(6, {hip: [-.02, -.09, 0], rot: [0, 10, 0], tor: [-5, -8, 0], head: [2, 0, 0], ...hold([.50, .94, .20], [.86, -.24, .44], [1, 0, 0])}, 'io');
  return {L, tr: back(tr, L)};
}
// a direction held (the heading is the way it goes): a low step, the back leg straight, the sword trailing
function lunge() {
  const L = 10, tr = new Tracks(L, {
    ...READY, fL: [-.11, .15, .26], fR: [.12, .01, -.46], kL: [-.15, 0, 1], kR: [.2, 0, 1], hip: [0, -.13, .05], rot: [-20, 4, 0], tor: [-10, 6, 0], head: [22, -8, 0],
    aL: [40, 0, 24, 70], ...hold([.50, .82, -.06], [.44, -.10, -.89], [1, 0, .4]), pR: [.8, .3, -.6]});
  tr.at(1, {hip: [0, -.21, .08], fL: [-.11, .05, .48], fR: [.13, .02, -.56], rot: [-30, 4, 0], tor: [-14, 8, 0], head: [34, -10, 0], aL: [-36, 0, 30, 26], ...hold([.52, .72, .02], [.42, .02, -.91], [1, 0, .4])}, 'l');
  tr.at(3, {hip: [0, -.25, .08], fL: [-.11, 0, .47], fR: [.13, .01, -.58], rot: [-32, 4, 0], tor: [-14, 8, 0], head: [36, -10, 0], aL: [-46, 0, 30, 18], ...hold([.52, .69, .00], [.40, .06, -.91], [1, 0, .4])}, 'o');
  tr.at(5, {hip: [0, -.22, .05], fL: [-.12, 0, .36], fR: [.14, .02, -.50], rot: [-22, 8, 0], tor: [-12, 8, 0], head: [26, -14, 0], aL: [-20, 0, 28, 30], ...hold([.51, .76, -.04], [.44, -.10, -.89], [1, 0, .4])}, 'io');
  tr.at(7, {hip: [0, -.13, .02], fL: [-.13, 0, .24], fR: [.15, .07, -.30], rot: [-8, 16, 0], tor: [-8, 6, 0], head: [10, -22, 0], ...hold([.49, .88, -.18], [.46, -.26, -.85], [1, -.1, .5])}, 'io');
  return {L, tr: back(tr, L)};
}
// the dodge that avoided a blow (facing the attacker): one hop straight back, the landing low with the sword held out
function backstep() {
  const L = 11, tr = new Tracks(L, {
    ...READY, fL: [-.15, .06, .34], fR: [.17, .03, .16], hip: [0, -.13, 0], rot: [8, 6, 0], tor: [6, 6, 0], head: [-8, -12, 0],
    aL: [50, 0, 30, 50], ...hold([.46, 1.00, .12], [.76, -.16, .40], [1, -.2, 0]), pR: [.8, -.3, -.4]});
  tr.at(1, {hip: [0, .06, -.04], fL: [-.15, .20, .30], fR: [.18, .26, .16], rot: [9, 8, 0], tor: [4, 8, 0], head: [-8, -16, 0], aL: [30, 0, 70, 30], ...hold([.58, 1.22, .04], [.92, .18, .06], [0, 0, 1])}, 'l');
  tr.at(2, {hip: [0, .09, -.04], fL: [-.16, .22, .24], fR: [.18, .22, .02], aL: [20, 0, 84, 20], ...hold([.60, 1.30, 0], [.92, .32, -.10], [0, 0, 1])}, 'l');
  tr.at(4, {hip: [0, -.20, -.02], fL: [-.17, 0, .26], fR: [.21, 0, -.28], kR: [.6, 0, 1], rot: [-4, 24, 0], tor: [-14, 10, 0], head: [12, -34, 0], aL: [44, 0, 56, 36], ...hold([.60, .96, -.10], [.86, .12, -.44], [0, 0, 1])}, 'l');
  tr.at(6, {hip: [0, -.22, -.02], tor: [-15, 10, 0], ...hold([.60, .93, -.12], [.84, .04, -.50], [0, 0, 1])}, 'o');
  return {L, tr: back(tr, L)};
}

// ============================================================ put away ============================================================
// the blade is flicked out, turned behind the hip and left on the back (BACK is the mount; tick 10)
export const BACK = {offset: [-.33, -.42, .23], euler: [6, 0, -116], scale: .94};
function sheathe() {
  const L = 17, tr = new Tracks(L, READY);
  tr.at(4, {hip: [0, -.02, 0], rot: [0, 16, 0], tor: [-2, 0, 0], head: [6, -10, 0], ...hold([.56, 1.02, .22], [.50, .10, .86]), pR: [.8, -.4, -.4], fL: [-.13, 0, .10], fR: [.14, 0, -.10], aL: [10, 0, 14, 30]}, 'io');
  tr.at(7, {rot: [0, 12, 0], tor: [-1, 8, 0], head: [10, -24, 0], ...hold([.55, 1.06, -.02], [.40, -.62, -.68], [0, 0, -1])}, 'io');
  tr.at(10, {rot: [0, 10, 0], tor: [-1, 14, 0], head: [8, -24, 0], ...hold([.40, 1.06, -.26], [-.80, -.36, -.48], [0, 0, -1]), pR: [.9, .2, -.6]}, 'io');
  tr.hold(11, 'wR', 'hR'); tr.at(L, {wR: 0, ws: 0}, 'io');
  tr.at(L, {...EASY, wR: 0, ws: 0}, 'io');
  return {L, tr};
}

// ========================================================== slash trails ==========================================================
// The trail of a cut: a half ring (the crescent card of tools/build_player_runtime.mjs) in the plane of the blade's path.
//   at     the clip tick it appears on (one tick before the hit)
//   c, r   the ring's centre [r, u, f] from the feet and its outer radius (blocks)
//   out    the way its apex points; end = the way its bright end points (where the cut ends)
//   steps  one per tick from `at`: [degrees turned along the cut from the pose above, radius factor]; gone after the last
export const TRAILS = {
  physical_1: {at: 1, c: [.08, 1.20, .26], r: 1.95, out: [.10, .10, 1], end: [-1.74, 1.00, -.20], steps: [[-88, .86], [0, 1], [9, 1.05], [15, 1.07]]},
  physical_2: {at: 1, c: [.10, 1.20, .26], r: 1.95, out: [-.05, .06, 1], end: [1.70, -.92, -.30], steps: [[-88, .86], [0, 1], [9, 1.05], [15, 1.07]]},
  physical_3: {at: 2, c: [0, 1.06, 0], r: 2.15, out: [-.951, .03, .309], end: [.309, .05, .951], steps: [[-88, .92], [0, 1], [84, 1.03], [130, 1.05]]},
  physical_4: {at: 4, c: [.06, 1.16, .30], r: 2.10, out: [.12, .62, 1], end: [-.62, -1.10, .72], steps: [[-80, .88], [0, 1], [8, 1.05], [13, 1.07], [16, 1.08]]},
};

// ============================================================= output =============================================================
const F = fr => fr.map(({tick, pose}) => ({tick, pose}));
const UPPER = {shift: [0, LEGS_HIP - .75, 0]};
export function build() {
  const report = [];
  const clip = (name, make, meta) => {
    const {L, tr} = make(), frames = bake(tr, L);
    frames.forEach(f => { for (const [k, v] of Object.entries(f.short)) if (v > .06) report.push(`${name} t${f.tick}: ${k} ${v.toFixed(3)} b short`); });
    return [name, {length: L, ...meta, frames: F(frames), upper: frames.map(({tick, pose}) => ({tick, pose: {...pose, ...UPPER}}))}];
  };
  const loop = (def, opt = {}) => ({length: def.length, loop: opt.loop !== false, frames: F(bake(def.tr, def.length, {loop: opt.loop !== false}))});
  const clips = Object.fromEntries([
    clip('physical_1', cut1, {hit_ticks: [2], chain_tick: 6}),
    clip('physical_2', cut2, {hit_ticks: [2], chain_tick: 6}),
    clip('physical_3', cut3, {hit_ticks: [3], chain_tick: 7}),
    clip('physical_4', cut4, {hit_ticks: [5], chain_tick: 13}),
    clip('guard', guard, {}), clip('guard_hit', guardHit, {}), clip('flinch', flinch, {}),
    clip('dash', twist, {}), clip('dash_l', lunge, {}), clip('dash_b', backstep, {}),
    clip('sheathe', sheathe, {weapon_state: 'sheathe', attach: 10}),
  ]);
  const locomotion = {
    idle: loop(idle(READY, {drawn: true})), idle_s: loop(idle(EASY, {drawn: false})),
    walk: loop(run({drawn: true})), walk_s: loop(run({drawn: false})), legs: loop(run({drawn: false, flat: true})),
    air: loop(air({drawn: true}), {loop: false}), air_s: loop(air({drawn: false}), {loop: false}),
  };
  return {sheath: BACK, clips, locomotion, report};
}
