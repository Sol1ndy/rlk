// The player avatar's own motions (the avatar rig lane, 12-22): ready stance, run, air, the four-hit combo, the guard,
// the put-away and the flinch. Original keys written for this pack: channel tracks for the pose solver of the cutscene actor
// (tools/player_motion/cine/lib.mjs: ST(r, u, f) = the avatar's right, up, forward; the origin at its feet), so a hand and a foot
// are placed in blocks and the joints follow. tools/build_player_runtime.mjs compiles the result.
//
// What the runtime does with a clip (tools/dev/plan/split/avatar.md):
//   frames     the whole body, the feet planted: shown while no movement key is held
//   upper      head, body, arms and weapon over the hip height LEGS_HIP: shown while the legs run (loco `legs`; `pace` while F is held), so a
//              guard or a flinch never makes a walking avatar slide on planted feet
//   far        a cut that goes the full step or the long one: whole poses of its first ticks (STEP); fly: a cut off the ground
// All have one pose per tick. hit_ticks / chain_tick: the blade reaches the front on the hit tick; the next hit may start from the
// chain tick. combat/request reads the same numbers as constants of load.mcfunction (the builder checks that they are equal).
import {Tracks, solve, shoulders, lowest, REST, SWORD, SK, HIP_Y} from '../cine/lib.mjs';

export const norm = v => { const m = Math.hypot(...v); return v.map(x => x / m); };
export const cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
export const add = (a, b) => a.map((x, i) => x + b[i]);
export const mix = (a, b, u) => a.map((x, i) => x + (b[i] - x) * u);
// the grip at `hilt`, the blade along `dir`, its edge toward `edge` (the way it cuts)
export const hold = (hilt, dir, edge = [0, -1, 0]) => { const d = norm(dir); return {hR: hilt, bd: d, bn: norm(cross(d, edge)), wR: 1, ws: 1}; };
// The sword arm on the move hangs from its shoulder: dir = where the hand is from there (right, up, forward), elbow = the elbow's inner angle
// (180 = straight). Never under 120 degrees while it walks, turns or jumps (the user, 12-22): a sharply bent arm looks stiff.
const hang = (c, dir, elbow) => add(shoulders({...REST, ...c}).R, norm(dir).map(x => x * Math.sqrt(SK.armU ** 2 + SK.fore ** 2 - 2 * SK.armU * SK.fore * Math.cos(elbow * Math.PI / 180))));
const round = x => Math.round(x * 1e5) / 1e5;
const tidy = pose => Object.fromEntries(Object.entries(pose).map(([k, v]) => [k, v.map(round)]));

// ---- one pose per tick from a track; `loop`: solved twice round so the first tick already has its predecessor -------------------
// It begins with the face of the blade that the ready stance shows (`ready`, set by build): both faces look alike, but the blend from one
// clip into the next would roll the sword half a turn in the hand.
//   from   the solver's history to begin with instead (a clip that follows another one: `hists` of that clip at its tick)
//   rest   t -> true: the hip is moved up or down until the lowest corner of the body lies on the floor (a figure that lies or gets up)
// Returns the frames; `hists` = the history of every tick.
let ready = null;
export function bake(tr, len, {loop = false, from = null, rest = null} = {}) {
  const out = [];
  let hist = from || ready;
  out.hists = [];
  for (let pass = loop ? 0 : 1; pass < 2; pass++) for (let t = 0; t <= len; t++) {
    let c = tr.sample(t);
    if (rest?.(t)) c = {...c, hip: [c.hip[0], onFloor(c, hist), c.hip[2]]};
    const s = solve(c, 0, hist);
    hist = s.hist;
    if (pass === 1) { out.push({tick: t, pose: tidy(s.pose), short: s.info.short}); out.hists.push(hist); }
  }
  return out;
}
function onFloor(c, hist) {
  let lo = c.hip[1] - .5, hi = c.hip[1] + .5;
  for (let i = 0; i < 22; i++) { const m = (lo + hi) / 2; if (lowest(solve({...c, hip: [c.hip[0], m, c.hip[2]]}, 0, hist).pose).body >= -1e-3) hi = m; else lo = m; }
  return hi;
}

// ============================================================ stances ============================================================
// The ready stance: the left shoulder leads, the knees soft, the sword at the right hip with its point ahead, the free hand half
// raised. The blade always leaves the fist ahead of the arm, at rest, on the run and in the air: a blade that points back along a bent
// forearm looks like a reverse grip.
export const LEGS_HIP = .70;                     // the hip height of the running legs under an `upper` pose
export const READY = {
  ...REST, fL: [-.14, 0, .17], fR: [.16, 0, -.17], kL: [-.25, 0, 1], kR: [.45, 0, 1],
  hip: [0, -.045, 0], rot: [0, 24, 0], tor: [-5, 4, 0], head: [2, -26, 0],
  aL: [24, 0, 20, 52], ...hold([.47, .90, .18], [.52, .10, .85], [.4, -1, .1]), pR: [.7, -.3, -.7],
};
// the sword on the back: standing easy
export const EASY = {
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
// the sword arm of the run: it swings a little against the right leg, the elbow opens as it swings back
function carry(a, lean) {
  const s = Math.sin(a + .9), c = Math.cos(a), swing = (14 + 16 * s) * Math.PI / 180;
  return {dir: [.24 - .10 * lean, -Math.cos(swing), Math.sin(swing)], elbow: 134 - 7 * s, blade: [.46 - .20 * lean + .05 * c, .20 + .05 * lean + .05 * Math.cos(2 * a) + .04 * s, .84]};
}
// flat: the hip at LEGS_HIP on every tick (the legs under an upper pose)
// lean: -1 / 1 = the run while the body turns to its left / right: it tips into the turn, the head looks ahead into it, the outer arm
// swings wide
function run({drawn, flat = false, lean = 0}) {
  const L = RUN.len, tr = new Tracks(L, REST);
  for (let t = 0; t <= L; t++) {
    const a = 2 * Math.PI * (t - RUN.stand / 2) / L;                 // 0 = the middle of the right foot's stand
    const [fr, ur] = footAt(t), [fl, ul] = footAt(t - L / 2);
    const bob = Math.cos(2 * a), s = Math.sin(a), c = Math.cos(a);
    const hipU = flat ? LEGS_HIP - HIP_Y : .702 - .030 * bob - HIP_Y;
    const yaw = -9 * Math.sin(a + .9);                                // the hip of the leg that swings forward leads
    const body = {
      hip: [flat ? 0 : .018 * c + .035 * lean, hipU - .012 * Math.abs(lean), 0], rot: [flat ? 0 : -7, flat ? 0 : yaw, flat ? 0 : 1.6 * c + 9 * lean],
      tor: [-8 - 1.5 * bob, -2.1 * yaw + (drawn ? 6 : 0) + 9 * lean, -1.6 * c + 5 * lean]}, k = carry(a, lean);
    tr.at(t, {
      fR: [.095, ur, fr], fL: [-.095, ul, fl], kR: [.10, 0, 1], kL: [-.10, 0, 1],
      ...body, head: [11 + 1.2 * bob, 1.0 * yaw - (drawn ? 5 : 0) + 20 * lean, -7 * lean],
      aL: [6 - (40 - 10 * lean) * Math.sin(a + .9), 0, 11 + 16 * Math.max(0, lean), 62 + 14 * Math.sin(a + .9)],
      ...(drawn
        ? {...hold(hang(body, k.dir, k.elbow), k.blade, [.5, -1, .2]), pR: [.4, -.2, -.9]}
        : {aR: [6 + (40 + 10 * lean) * Math.sin(a + .9), 0, -11 + 16 * Math.min(0, lean), 62 - 14 * Math.sin(a + .9)]}),
    }, 'l');
  }
  return {length: L, tr};
}

// ====================================================== the steps of the guard ======================================================
// F is held (player/def/hold): half the walking speed. The run played at half its pace would show every pose twice; these are steps of their own, calm, long and low, one frame a
// tick, under the same hips as the legs of the run (flat). One foot always stands, and the edge of its sole that touches the ground (the heel, from tick 2 on the toes) stays where
// it is: the shin has no ankle, it leans over the foot, so the middle of the sole is put `roll` further ahead.
export const PACE = {len: 16, speed: RUN.speed / 2, stand: 8.4, reach: .43};
function pace() {
  const {len: L, speed, stand, reach} = PACE, tr = new Tracks(L, REST), ROLL = .09, HEEL = -.028, off = reach - speed * stand + ROLL, w = L - stand;
  const roll = p => { if (p < 2) return HEEL * (1 - p / 2); const x = Math.min(1, (p - 2) / 5.5); return ROLL * x * x * (3 - 2 * x); };
  const P = [[stand - 1, off + speed, 0], [stand, off, 0], [stand + .22 * w, off + .02, .055], [stand + .50 * w, -.02, .10], [stand + .78 * w, .35, .075], [stand + .93 * w, .46, .02], [L, reach + HEEL, 0],
    [L + 1, reach + HEEL / 2 - speed, 0]];
  const foot = t => { const p = ((t % L) + L) % L; if (p <= stand) return [reach - speed * p + roll(p), 0]; const [f, u] = spline(P, p); return [f, Math.max(0, u)]; };
  for (let t = 0; t <= L; t++) {
    const [fr, ur] = foot(t), [fl, ul] = foot(t - L / 2);
    tr.at(t, {hip: [0, LEGS_HIP - HIP_Y, 0], fR: [.115, ur, fr], fL: [-.115, ul, fl], kR: [.22, 0, 1], kL: [-.22, 0, 1]}, 'l');
  }
  return {length: L, tr};
}

// ========================================================= turning round =========================================================
// A movement key for the other way (char/motion/turn: 115 degrees and more). The body does not spin over running feet: the outer foot
// is set down ahead and stays there, the hips sink and swing over it, the head is first, the blade last, the inner foot lands in the new
// direction on tick 2, and the run goes on from that foot on tick 5.
//   yaw    how much of the turn is done on each tick (the runtime turns the rig by it; the feet are placed for half a turn)
//   from   what the body did before: run = it ran the other way (the speed of view/steer), stand = it stood (view/start_slow),
//          go = it already went that way with its front elsewhere (after a guard, a dodge or a skill)
//   path   the body's way from the tick before the key, blocks in the old direction
//   plant  the outer foot in the old frame (r = out to its side) and until when it stands; swing: where the inner foot starts, its height
//   hip, lean   how low the hips are, and how far the body tips against the old way (degrees), by tick
export const TURN = {yaw: [.11, .31, .58, .80, .92, .98, 1], poses: 5, land: 2};
const sum = v => { let x = 0; return v.map(d => (x += d)); };
const ROUND = {
  run: {path: sum([.108, 0, -.108, -.216, -.216]), plant: [-.02, .35], until: 2.2, swing: [-.10, -.28, .14], hip: [-.120, -.172, -.160, -.120, -.085], lean: [9, 15, 16, 11, 5]},
  stand: {path: sum([-.069, -.095, -.143, -.203, -.216]), plant: {R: [.14, .17], L: [.16, -.17]}, until: {R: 1.3, L: 2.0}, swing: {R: [-.16, -.17, 0], L: [-.14, .17, 0]}, hip: [-.080, -.120, -.125, -.100, -.080], lean: [4, 9, 11, 8, 4]},
  go: {path: sum([-.216, -.216, -.216, -.216, -.216]), plant: [.06, -.16], until: 1.0, swing: [-.10, -.10, .10], hip: [-.085, -.110, -.110, -.095, -.080], lean: [2, 6, 8, 6, 3]},
};
const smooth = x => { x = Math.max(0, Math.min(1, x)); return x * x * (3 - 2 * x); };
const pivot = ([r, f], deg) => { const y = deg * Math.PI / 180; return [r * Math.cos(y) + f * Math.sin(y), -r * Math.sin(y) + f * Math.cos(y)]; };
// from: ROUND; to: 'L' / 'R', the way it turns; made for a turn to the left (outer foot = right) and mirrored for the other one
function round180(from, to, drawn, runs) {
  const P = ROUND[from], m = to === 'L' ? 1 : -1, pick = v => (v.L ? v[to] : v), {land, poses} = TURN;
  const along = (v, t) => { const at = i => (i < 0 ? 0 : v[Math.min(i, v.length - 1)]), i = Math.floor(t); return at(i) + (at(i + 1) - at(i)) * (t - i); };
  const yaw = t => -180 * along(TURN.yaw, t), B = t => along(P.path, t), local = (p, t) => pivot([p[0], p[1] - B(t)], -yaw(t));
  const plant = pick(P.plant), until = pick(P.until), swing = pick(P.swing), phase = t => 6 + t - land;      // of a run whose left foot landed on tick `land`
  const step = pivot([-.095, RUN.reach], -180), ahead = [step[0], step[1] + B(land)], clampT = x => Math.max(-45, Math.min(45, x));
  const outer = t => {
    const p = local(plant, t), face = clampT(-60 - yaw(t));
    if (t <= until) return {p, u: 0, face};
    const x = smooth((t - until) / 2.6), [f, u] = footAt(phase(t));
    return {p: mix(p, [.095, f], x), u: u * x + .05 * Math.sin(Math.PI * Math.min(1, x)), face: face * (1 - x)};
  };
  const inner = t => {
    if (t >= land) return {p: local(ahead, t), u: 0, face: clampT(-180 - yaw(t))};
    const x = (t + 1) / (land + 1), p1 = local(ahead, land), side = -.06 * Math.sin(Math.PI * x);
    return {p: add(mix(swing.slice(0, 2), p1, smooth(x)), [side, 0]), u: swing[2] * (1 - x) + .13 * Math.sin(Math.PI * x), face: -45 * x};
  };
  const W = [0, 0, .12, .5, .85];                                    // how much of the run's own pose there is
  const upper = to === 'L'
    ? {aL: [[34, 0, 16, 72], [14, 0, 40, 64], [-6, 0, 46, 50], [-22, 0, 30, 52], [-20, 0, 18, 58]], aR: [[-10, 0, -26, 40], [10, 0, -44, 36], [30, 0, -46, 44], [34, 0, -30, 60], [30, 0, -18, 66]],
      arm: [[.26, -1, .20, 132], [.42, -1, .06, 137], [.54, -1, -.06, 141], [.44, -1, .06, 138], [.30, -1, .20, 134]], blade: [[.58, .20, .78], [.86, .12, .48], [.95, .06, .30], [.84, .12, .50], [.60, .20, .76]]}
    : {aL: [[-10, 0, 26, 40], [12, 0, 44, 36], [32, 0, 46, 44], [34, 0, 30, 60], [30, 0, 18, 66]], aR: [[34, 0, -16, 72], [14, 0, -40, 64], [-6, 0, -46, 50], [-22, 0, -30, 52], [-20, 0, -18, 58]],
      arm: [[.20, -1, .30, 131], [.12, -1, .42, 129], [.10, -1, .46, 128], [.14, -1, .38, 129], [.20, -1, .28, 131]], blade: [[.34, .28, .88], [.10, .32, .92], [.02, .32, .93], [.20, .30, .90], [.40, .25, .87]]};
  const HEAD = [-34, -42, -34, -18, -6], CHEST = [-9, -15, -13, -7, -2];
  let hist = null;
  return [...Array(poses).keys()].map(t => {
    const o = outer(t), i = inner(t), w = W[t], ph = (to === 'L' ? 0 : 6) + phase(t), base = runs.tr.sample(((ph % 12) + 12) % 12);
    const [lr, lf] = pivot([0, -P.lean[t]], -yaw(t)).map((v, k) => (k ? v : m * v)), knee = f => { const v = pivot([0, 1], f); return [v[0], 0, v[1]]; };
    const flip = ({p, u, face}, k) => ({p: [m * p[0], u, p[1]], k: (([r, z, f]) => [m * r, z, f])(knee(face + k))}), A = flip(o, 4), I = flip(i, -4);
    const own = {
      hip: [0, P.hip[t], 0], rot: [-lf - 3, 0, lr], tor: [-.55 * lf - 5, m * CHEST[t], .4 * lr], head: [.9 * lf + 6, m * HEAD[t], -.8 * lr], aL: upper.aL[t],
      ...(drawn ? {...hold([0, 0, 0], upper.blade[t], [.4, -1, .1]), pR: [.4, -.2, -.9]} : {aR: upper.aR[t]}),
    };
    const c = {...base};
    for (const [ch, v] of Object.entries(own)) c[ch] = typeof v === 'number' ? v + (base[ch] - v) * w : mix(v, base[ch], w);
    if (drawn) { const k = carry(2 * Math.PI * (ph - RUN.stand / 2) / RUN.len, 0), a = mix(upper.arm[t], [...k.dir, k.elbow], w); c.hR = hang(c, a.slice(0, 3), a[3]); }
    const [R, L] = to === 'L' ? [A, I] : [I, A];
    const s = solve({...c, fR: R.p, fL: L.p, kR: R.k, kL: L.k}, 0, hist);
    hist = s.hist;
    return {tick: t, pose: tidy(s.pose), short: s.info.short, body: B(t), yaw: m * yaw(t)};
  });
}

// ============================================================== air ==============================================================
// 12 ticks = a jump (0.42 b a tick): the push, the tuck at the top, the legs reaching for the ground; a longer fall keeps the last pose
function air({drawn}) {
  const L = 12, tr = new Tracks(L, REST), up = -.02;
  const out = (rot, tor, dir, elbow, blade) => hold(hang({hip: [0, up, 0], rot, tor}, dir, elbow), blade, [.4, -1, .1]);      // the sword arm goes out to the side
  const arms = drawn
    ? [out([-5, 0, 0], [-5, 0, 0], [.34, -1, .14], 134, [.54, .16, .82]), out([-3, 0, 0], [-7, 4, 0], [.74, -.82, .12], 138, [.62, .28, .73]), out([-2, 0, 0], [-7, 3, 0], [.92, -.72, .10], 140, [.66, .30, .69])]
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
export const back = (tr, t, ease = 'io') => tr.at(t, {...READY, wL: 0, two: 0}, ease);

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
  tr.at(12, {...hold([.58, .88, .06], [.96, -.12, -.10], [.2, -1, -.2]), pR: [.8, -.3, -.5]}, 'io');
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
  tr.at(21, {hip: [0, -.07, .01], rot: [0, 20, 0], fR: [.16, 0, -.18], ...hold([.46, .90, .26], [.50, -.06, .86], [1, .8, 0]), pR: [.7, -.35, -.6]}, 'io');
  // the blade rolls on evenly while it is brought back: the ready stance with the other face, which looks the same (bn turned round)
  tr.at(L, {...READY, bn: READY.bn.map(x => -x), wL: 0, two: 0}, 'io');
  return {L, tr};
}

// ====================================================== the step of a cut =======================================================
// A cut goes forward by itself. A held movement key does not walk the body while it cuts: it says which way the next cut goes
// (combat/face). How far it goes depends on what stands in front (combat/lunge): not at all, the short step the standing cut was made
// for, the full step (the user, 12-24: about .6 blocks), or a long one toward an enemy out of reach. For these two the feet are planned on
// the ground: the back foot swings through to its place ahead, the front foot stands until its leg is stretched and is drawn after it.
// From tick `feet` on they stand as in the standing cut. The fourth cut leaps: its feet are off the ground while it goes.
//   go     blocks: the short step, the full one, the long one
//   way    how much of it is done by each tick of the clip (char/motion/lunge moves the body by it)
//   lead   the foot that swings first: from tick 0 until it lands [full, long]; the other one: [lifts, lands] of both
//   high   how high the two swings go, blocks
//   sink   how much lower the hips are in the middle of the step, and how far the body leans into it (degrees) [full, long]
//   side   the third cut: its feet go round the body, the lead foot as in the standing cut, the other one through this place
const GO = [.3, .6, 1.2];
export const STEP = {
  physical_1: {go: GO, way: [0, .36, .64, .82, .93, 1], feet: 7, lead: ['R', 2.5, 3.1], then: [[2.6, 5], [1.5, 5]], high: [.09, .06], sink: [.030, .060], lean: [2, 5]},
  physical_2: {go: GO, way: [0, .36, .64, .82, .93, 1], feet: 7, lead: ['L', 2.5, 3.1], then: [[2.6, 5], [1.5, 5]], high: [.09, .06], sink: [.030, .060], lean: [2, 5]},
  physical_3: {go: GO, way: [0, .26, .52, .74, .88, .96, 1], feet: 8, lead: ['R', 3.8, 3.6], then: [[3, 5.6], [1.9, 5.6]], high: [.12, .10], sink: [.020, .045], lean: [1, 3], side: [-.32, -.06]},
  physical_4: {go: GO, way: [0, .14, .39, .65, .87, 1]},
};
const along = (v, t) => { const at = i => v[Math.max(0, Math.min(i, v.length - 1))], i = Math.floor(t); return at(i) + (at(i + 1) - at(i)) * (t - i); };
// ticks 0..feet-1 of a cut that goes `far` (1 the full step, 2 the long one): whole poses
function stepped(tr, name, far) {
  const P = STEP[name], D = P.go[far], k = far - 1, [lead, ...land] = P.lead, tB = land[k], [tA, tC] = P.then[k], other = lead === 'R' ? 'L' : 'R';
  const gone = t => D * along(P.way, t), bell = t => Math.sin(Math.PI * Math.min(1, t / (P.feet - 1))) ** 1.2, end = side => tr.val('f' + side, P.feet), start = side => tr.val('f' + side, 0);
  // a foot that stands on the ground at `p` (blocks from where the body began), seen from the body at t
  const on = ([r, , f], t) => [r, 0, f - gone(t)], ahead = ([r, u, f]) => [r, u, f + D], mix3 = (a, b, x) => a.map((v, i) => v + (b[i] - v) * x);
  const first = t => {
    const to = on(ahead(end(lead)), t);
    if (t >= tB) return to;
    const x = t / tB, up = P.high[0] * Math.sin(Math.PI * x ** .85);
    if (P.side) { const c = tr.val('f' + lead, t), p = mix3([c[0], 0, c[2]], to, smooth(x)); return [p[0], Math.max(up, Math.min(c[1], up + .06)) * (x > 0 ? 1 : 0), p[2]]; }
    const p = mix3(on(start(lead), t), to, smooth(x));
    return [p[0], up, p[2]];
  };
  const second = t => {
    const from = on(start(other), t), to = on(ahead(end(other)), t);
    if (t <= tA) return from;
    if (t >= tC) return to;
    const x = (t - tA) / (tC - tA), s = smooth(x), p = mix3(from, to, s), up = P.high[1] * Math.sin(Math.PI * x);
    if (P.side) { const b = 2 * s * (1 - s); p[0] += (P.side[0] - (from[0] + to[0]) / 2) * b; p[2] += (P.side[1] - (from[2] + to[2]) / 2) * b; }
    return [p[0], up, p[2]];
  };
  let hist = ready;
  return [...Array(P.feet).keys()].map(t => {
    const c = tr.sample(t), w = bell(t), f = {[lead]: first(t), [other]: second(t)};
    const s = solve({...c, hip: [c.hip[0], c.hip[1] - P.sink[k] * w, c.hip[2]], rot: [c.rot[0] - P.lean[k] * w * Math.cos(c.rot[1] * Math.PI / 180), c.rot[1], c.rot[2]], fR: f.R, fL: f.L}, 0, hist);
    hist = s.hist;
    return {tick: t, pose: tidy(s.pose), short: s.info.short};
  });
}
// Off the ground (a cut after a jump, or over an edge): the legs fly, and go round with the turn of the hips.
//   hip      how much of the standing cut's crouch is kept, by tick
//   lR, lL   the legs (thigh x, y, z and the knee)
const FLY = {
  physical_1: {hip: () => .5, lR: [44, 0, -5, 66], lL: [-8, 0, 5, 50]},
  physical_2: {hip: () => .5, lR: [-8, 0, -5, 50], lL: [44, 0, 5, 66]},
  physical_3: {hip: () => .5, lR: [36, 0, -6, 72], lL: [-14, 0, 24, 42]},
  physical_4: {hip: t => (t < 6 ? .65 : Math.max(.25, .65 - (t - 6) * .07)), lR: [48, 0, -5, 86], lL: [-10, 0, 5, 70]},
};
// the leap of the fourth cut in the air: the right knee up
const LEAP = new Tracks(5, {lR: [30, 0, -5, 70], lL: [-6, 0, 5, 30]});
LEAP.at(1, {lR: [44, 0, -5, 78], lL: [-20, 0, 5, 30]}, 'l').at(2, {lR: [62, 0, -5, 88], lL: [-22, 0, 5, 58]}, 'l');
LEAP.at(3, {lR: [62, 0, -5, 78], lL: [-16, 0, 5, 64]}, 'l').at(4, {lR: [46, 0, -5, 38], lL: [-26, 0, 6, 34]}, 'l');
const turn = ([r, f], deg) => { const y = deg * Math.PI / 180; return [r * Math.cos(y) + f * Math.sin(y), -r * Math.sin(y) + f * Math.cos(y)]; };
// the legs' yaw under a pelvis at yaw y: less than half of its swing left and right, all of a full turn
const under = y => (y < 60 ? .45 * y : y > 300 ? 360 + .45 * (y - 360) : 27 + (y - 60) * 1.275);
// ticks 0..to-1: upper = the body over the hips, air = the legs
function offGround(tr, name, to) {
  const plan = FLY[name], T = [...Array(to).keys()];
  const hip = t => { const [r, u, f] = tr.val('hip', t); return [r, u < -.055 ? -.055 + plan.hip(t) * (u + .055) : u, f]; };
  let hist = null;
  const upper = T.map(t => { const s = solve({...tr.sample(t), hip: hip(t)}, 0, hist); hist = s.hist; return {tick: t, pose: tidy(s.pose)}; });
  const air = T.map(t => {
    // the solver's channels with the pelvis at the legs' yaw y (the hip's offset is written in that frame)
    const c = tr.sample(t), y = under(c.rot[1]), [r, u, f] = hip(t), h = turn([r, f], c.rot[1] - y), leap = name === 'physical_4' && t < 5;
    return {tick: t, pose: tidy(solve({...c, rot: [c.rot[0], y, c.rot[2]], hip: [h[0], u, h[1]], lfR: 1, lfL: 1, lR: leap ? LEAP.val('lR', t) : plan.lR, lL: leap ? LEAP.val('lL', t) : plan.lL}, 0).pose)};
  });
  return {upper, air};
}

// ============================================================ the guard ===========================================================
// The sword is up on the first tick and stays for the parry window (#parW1 10 or 11 ticks), then drops back
function guard() {
  const L = 14, G = {
    ...READY, fL: [-.16, 0, .20], fR: [.18, 0, -.22], hip: [0, -.12, -.04], rot: [0, 12, 0], tor: [-2, 0, 0], head: [2, -10, 0],
    ...hold([.33, 1.13, .40], [-.66, .72, .22], [.3, .2, 1]), pR: [1, -.7, -.1], wL: 1, hL: [.02, 1.42, .44], pL: [-1, -.6, 0]};
  const tr = new Tracks(L, G);
  tr.at(1, {hip: [0, -.14, -.05], ...hold([.32, 1.16, .39], [-.67, .72, .20], [.3, .2, 1]), hL: [.01, 1.45, .43]}, 'o');
  tr.at(9, {hip: [0, -.135, -.048], ...hold([.32, 1.15, .39], [-.67, .72, .20], [.3, .2, 1]), hL: [.01, 1.44, .43]}, 'l');
  tr.hold(9, 'wL', 'aL', 'fR', 'fL', 'rot', 'tor', 'head', 'pR');
  tr.at(11, {wL: .3, rot: [0, 16, 0], tor: [-4, 2, 0], head: [2, -16, 0], ...hold([.46, 1.02, .26], [.62, .16, .76], [1, -.4, 0]), pR: [.8, -.4, -.4]}, 'io');
  tr.at(13, {wL: 0, ...hold([.49, .93, .21], [.58, .08, .81], [.7, -.8, 0])}, 'l');
  return {L, tr: back(tr, L)};
}
// a block of the 2nd / 1st stage: the blow pushes the guard in, the body gives and stands again
function guardHit() {
  const L = 11, tr = new Tracks(L, {
    ...READY, fL: [-.16, 0, .16], fR: [.18, 0, -.30], hip: [0, -.15, -.14], rot: [6, 16, 0], tor: [9, 2, 0], head: [-9, -14, 0],
    ...hold([.31, 1.17, .22], [-.58, .80, -.16], [.3, .2, 1]), pR: [1, -.7, -.1], wL: 1, hL: [.02, 1.46, .22], pL: [-1, -.6, 0]});
  tr.at(2, {hip: [0, -.17, -.17], rot: [7, 17, 0], tor: [11, 3, 0], ...hold([.31, 1.14, .18], [-.55, .80, -.24], [.3, .2, 1]), hL: [.01, 1.42, .16]}, 'o');
  tr.at(6, {hip: [0, -.11, -.05], rot: [0, 18, 0], tor: [-3, 2, 0], head: [2, -18, 0], wL: .2, ...hold([.44, 1.04, .30], [.30, .50, .81], [1, -.4, 0]), pR: [.8, -.5, -.3]}, 'io');
  tr.at(8, {wL: 0, ...hold([.48, .96, .24], [.46, .26, .85], [.7, -.8, 0])}, 'l');
  return {L, tr: back(tr, L)};
}

// the guard held (player/def/hold): from the raised blade of the guard (its tick GUARD_TO) down into one that can be held. Seen from behind, the blade lies across the body and
// shows beside the left shoulder, the pommel beside the right arm; the feet stay where the guard put them. From tick GUARD_IN on it goes round: she breathes, the point sways
// by a finger's breadth.
export const GUARD_TO = 9, GUARD_IN = 10;
const HELD = {hip: [0, -.150, -.045], rot: [0, 16, 0], tor: [-3, 1, 0], head: [3, -15, 0], hR: [.40, 1.01, .38], dir: [-.86, .50, .07], hL: [.03, 1.225, .385]};
const held = (k = 0, s = 0, s2 = 0) => ({
  hip: add(HELD.hip, [.002 * s, -.014 * k, 0]), rot: HELD.rot, tor: add(HELD.tor, [-.8 * s, .3 * s, 0]), head: add(HELD.head, [.5 * s, -.3 * s, 0]),
  ...hold(add(HELD.hR, [.002 * s, -.010 * k + .004 * s, 0]), add(HELD.dir, [.006 * s, .012 * s2, .008 * s]), [.3, .2, 1]), pR: [1, -.7, -.1], wL: 1, hL: add(HELD.hL, [.001 * s, -.010 * k + .005 * s + .004 * s2, 0]), pL: [-1, -.6, 0]});
function guardHold() {
  const L = GUARD_IN + 40, tr = new Tracks(L, guard().tr.sample(GUARD_TO));
  tr.at(GUARD_IN, held(), 'io');
  for (let t = 1; t <= 40; t++) { const a = 2 * Math.PI * t / 40; tr.at(GUARD_IN + t, held((1 - Math.cos(a)) / 2, Math.sin(a), Math.sin(a + .9) - Math.sin(.9)), 'l'); }
  return {L, tr};
}
// F is let go: the blade comes round the front to the ready stance
function guardDown() {
  const L = 5, tr = new Tracks(L, {...READY, fL: [-.16, 0, .20], fR: [.18, 0, -.22], ...held()});
  tr.at(2, {hip: [0, -.115, -.03], rot: [0, 19, 0], tor: [-4, 2, 0], head: [2, -19, 0], wL: .2, ...hold([.46, .99, .31], [.02, .36, .93], [1, -.4, 0]), pR: [.8, -.4, -.4]}, 'l');
  tr.at(4, {wL: 0, ...hold([.48, .92, .20], [.47, .13, .87], [.7, -.8, 0])}, 'l');
  return {L, tr: back(tr, L)};
}

// ============================================================= flinch =============================================================
function flinch() {
  const L = 9, tr = new Tracks(L, {
    ...READY, fL: [-.14, 0, .14], fR: [.17, 0, -.26], hip: [0, -.09, -.06], rot: [6, 34, 0], tor: [13, 12, 4], head: [-14, -30, -6],
    aL: [-24, 0, 52, 30], ...hold([.52, .98, -.12], [.80, -.22, .56], [.4, -1, .1]), pR: [.75, -.3, -.6]});
  tr.at(2, {hip: [0, -.12, -.08], rot: [7, 36, 0], tor: [16, 14, 5], head: [-10, -34, -6], aL: [-30, 0, 58, 26], ...hold([.53, .95, -.18], [.86, -.30, .41], [.4, -1, .1])}, 'o');
  return {L, tr: back(tr, L)};
}

// ============================================================= dodges =============================================================
// The body's own move is player/dodge/speed: a twist 0.4 b in 3 ticks, a step 1.6 b in 5, the one that evaded a blow 1.62 b in 4 (the held way, else back).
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
// a direction held (the heading is the way it goes): a low step, the back leg straight, the sword held out at the side
function lunge() {
  const L = 10, tr = new Tracks(L, {
    ...READY, fL: [-.11, .15, .26], fR: [.12, .01, -.46], kL: [-.15, 0, 1], kR: [.2, 0, 1], hip: [0, -.13, .05], rot: [-20, 4, 0], tor: [-10, 6, 0], head: [22, -8, 0],
    aL: [40, 0, 24, 70], ...hold([.54, .86, .04], [.80, .02, .60], [.2, -1, .1]), pR: [.8, .3, -.6]});
  tr.at(1, {hip: [0, -.21, .08], fL: [-.11, .05, .48], fR: [.13, .02, -.56], rot: [-30, 4, 0], tor: [-14, 8, 0], head: [34, -10, 0], aL: [-36, 0, 30, 26], ...hold([.60, .78, .06], [.93, -.02, .36], [.2, -1, .1])}, 'l');
  tr.at(3, {hip: [0, -.25, .08], fL: [-.11, 0, .47], fR: [.13, .01, -.58], rot: [-32, 4, 0], tor: [-14, 8, 0], head: [36, -10, 0], aL: [-46, 0, 30, 18], ...hold([.61, .75, .05], [.95, .02, .30], [.2, -1, .1])}, 'o');
  tr.at(5, {hip: [0, -.22, .05], fL: [-.12, 0, .36], fR: [.14, .02, -.50], rot: [-22, 8, 0], tor: [-12, 8, 0], head: [26, -14, 0], aL: [-20, 0, 28, 30], ...hold([.57, .82, .08], [.86, .04, .50], [.2, -1, .1])}, 'io');
  tr.at(7, {hip: [0, -.13, .02], fL: [-.13, 0, .24], fR: [.15, .07, -.30], rot: [-8, 16, 0], tor: [-8, 6, 0], head: [10, -22, 0], ...hold([.50, .90, .16], [.62, .12, .77], [.4, -1, .1])}, 'io');
  return {L, tr: back(tr, L)};
}
// the dodge that avoided a blow (facing the attacker): one hop straight back, the landing low with the sword held out
function backstep() {
  const L = 11, tr = new Tracks(L, {
    ...READY, fL: [-.15, .06, .34], fR: [.17, .03, .16], hip: [0, -.13, 0], rot: [8, 6, 0], tor: [6, 6, 0], head: [-8, -12, 0],
    aL: [50, 0, 30, 50], ...hold([.46, 1.00, .12], [.76, -.16, .40], [.4, -1, .1]), pR: [.8, -.3, -.4]});
  tr.at(1, {hip: [0, .06, -.04], fL: [-.15, .20, .30], fR: [.18, .26, .16], rot: [9, 8, 0], tor: [4, 8, 0], head: [-8, -16, 0], aL: [30, 0, 70, 30], ...hold([.58, 1.22, .04], [.92, .18, .06], [0, -1, .5])}, 'l');
  tr.at(2, {hip: [0, .09, -.04], fL: [-.16, .22, .24], fR: [.18, .22, .02], aL: [20, 0, 84, 20], ...hold([.60, 1.30, .02], [.94, .30, .14], [.1, -.6, .8])}, 'l');
  tr.at(4, {hip: [0, -.20, -.02], fL: [-.17, 0, .26], fR: [.21, 0, -.28], kR: [.6, 0, 1], rot: [-4, 24, 0], tor: [-14, 10, 0], head: [12, -34, 0], aL: [44, 0, 56, 36], ...hold([.60, .96, .02], [.92, .10, .36], [.3, -1, .1])}, 'l');
  tr.at(6, {hip: [0, -.22, -.02], tor: [-15, 10, 0], ...hold([.60, .93, .02], [.90, .04, .42], [.3, -1, .1])}, 'o');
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
//   left   the same for a cut to the left of the screen: the plane of `end` would be seen from its edge there (a line), so it lies flatter
//   steps  one per tick from `at`: [degrees turned along the cut from the pose above, radius factor]; gone after the last
export const TRAILS = {
  physical_1: {at: 1, c: [.08, 1.20, .26], r: 1.95, out: [.10, .10, 1], end: [-1.74, 1.00, -.20], left: [-1.74, .22, -.20], steps: [[-88, .86], [0, 1], [9, 1.05], [15, 1.07]]},
  physical_2: {at: 1, c: [.10, 1.20, .26], r: 1.95, out: [-.05, .06, 1], end: [1.70, -.92, -.30], left: [1.70, -.20, -.30], steps: [[-88, .86], [0, 1], [9, 1.05], [15, 1.07]]},
  physical_3: {at: 2, c: [0, 1.06, 0], r: 2.15, out: [-.951, .03, .309], end: [.309, .05, .951], steps: [[-88, .92], [0, 1], [84, 1.03], [130, 1.05]]},
  physical_4: {at: 4, c: [.06, 1.16, .30], r: 2.10, out: [.12, .62, 1], end: [-.62, -1.10, .72], steps: [[-80, .88], [0, 1], [8, 1.05], [13, 1.07], [16, 1.08]]},
};

// ============================================================= output =============================================================
const F = fr => fr.map(({tick, pose}) => ({tick, pose}));
const UPPER = {shift: [0, LEGS_HIP - .75, 0]};
export function build() {
  ready = null;
  ready = {Qw: solve(idle(READY, {drawn: true}).tr.sample(0), 0, null).hist.Qw};
  const report = [];
  const clip = (name, make, meta) => {
    const {L, tr} = make(), frames = bake(tr, L);
    frames.forEach(f => { for (const [k, v] of Object.entries(f.short)) if (v > .06) report.push(`${name} t${f.tick}: ${k} ${v.toFixed(3)} b short`); });
    return [name, {length: L, ...meta, frames: F(frames), upper: frames.map(({tick, pose}) => ({tick, pose: {...pose, ...UPPER}})),
      ...(STEP[name] ? {step: STEP[name], far: STEP[name].feet ? [1, 2].map(k => stepped(tr, name, k)) : null, fly: to => offGround(tr, name, to)} : {})}];
  };
  const loop = (def, opt = {}) => ({length: def.length, loop: opt.loop !== false, frames: F(bake(def.tr, def.length, {loop: opt.loop !== false}))});
  const clips = Object.fromEntries([
    clip('physical_1', cut1, {hit_ticks: [2], chain_tick: 6}),
    clip('physical_2', cut2, {hit_ticks: [2], chain_tick: 6}),
    clip('physical_3', cut3, {hit_ticks: [3], chain_tick: 7}),
    clip('physical_4', cut4, {hit_ticks: [5], chain_tick: 13}),
    clip('guard', guard, {into: [['guard_hold', 0, GUARD_TO + 1]]}), clip('guard_hit', guardHit, {into: [['guard_hold', 3, 6]]}), clip('flinch', flinch, {}),
    clip('guard_hold', guardHold, {into: [['guard_down', 0, GUARD_IN + 40], ['guard_hit', 0, GUARD_IN + 40]]}), clip('guard_down', guardDown, {}),
    clip('dash', twist, {}), clip('dash_l', lunge, {}), clip('dash_b', backstep, {}),
    clip('sheathe', sheathe, {weapon_state: 'sheathe', attach: 10}),
  ]);
  const locomotion = {
    idle: loop(idle(READY, {drawn: true})), idle_s: loop(idle(EASY, {drawn: false})),
    walk: loop(run({drawn: true})), walk_s: loop(run({drawn: false})), legs: loop(run({drawn: false, flat: true})), pace: loop(pace()),
    ...Object.fromEntries(['', '_s'].flatMap(s => [['l', -1], ['r', 1]].map(([n, lean]) => [`walk_${n}${s}`, loop(run({drawn: !s, lean}))]))),
    air: loop(air({drawn: true}), {loop: false}), air_s: loop(air({drawn: false}), {loop: false}),
  };
  // turning round: turns[from + to + (_s)] = the poses of ticks 0..4
  const turns = Object.fromEntries(['', '_s'].flatMap(s => Object.keys(ROUND).flatMap(from => ['L', 'R'].map(to => [`${from}_${to.toLowerCase()}${s}`, round180(from, to, !s, run({drawn: !s}))]))));
  return {sheath: BACK, clips, locomotion, turns, report};
}
