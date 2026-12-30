// The motion of 라이덴 in the first phase: clips out of keys. Names, lengths, loops, events and the windows of movement come from tools/mboss_raiden/api.py and are never typed a second time.
//   export CLIPS = {name: {len, loop, events, todo?, cuts?, hidden: [[first, last tick], …], sample(t) -> {part: {t, q, s}}}} (t real, 0..len, loops wrap), points(parts) -> {tip, base, butt, edge, hand_r, hand_l, head, chest}
//   look at a clip:  node tools/raiden/viewer/clip.mjs <clip> <out.png> …      check it:  node tools/raiden/raiden_clips.mjs --check [--soft] [names]
//   try one out without touching the files:  RAIDEN_DRAFT=/tmp/x.mjs before either of them (x.mjs is written like a file of clips/ and wins over it)
//
// ==== HOW A CLIP IS WRITTEN ====
// clips/<file>.mjs:  export default ({wind, cut, lunge, back, guard, GUARD, …}) => ({ <clip>: {feet: […], keys: […], …}, … })      A clip that nobody has written stands in the guard, breathes and has todo: true.
//
// KEYS     keys: [ [tick, {channel: value, …}, {options}], … ]   in the order of time.
//   tick: a number or an event of the clip with a distance: 'h1', 'h1+4', 's2-1', 'len'. A key names only the channels that change there: every channel has its own row of keys, and the others run on past it.
//   A KEY IS NOT A STOP. Every channel runs through its keys on a smooth curve (monotone: it never goes beyond a value nobody wrote; where the direction of a value turns round it rests by itself).
//   Before the first key a channel starts from the guard at tick 0, after the last one it comes back to the guard at the end (`from` / `to` say otherwise). A loop starts and ends with its own first key: there every channel with
//   two or more keys needs one at tick 0.
//   options  stop: true | 'dir' | ['dir', 'at']   the channel comes to rest on this key
//            snap: the same way of writing        it goes through the key as fast as it can: the blade in a hit. Without an `edge` in the key, a snapped `dir` turns the sharp edge into the cut by itself (from 2 ticks before to 2 behind).
//            over: [.1, 4]                        it shoots over the value by a tenth of the way it has come, and settles on it 4 ticks later ([.1, 4, {dir: [0, 4]}]: and there by so much beside it, here 4 degrees up: the point springs back)
//            hold: 6 | until: 'h1-4'              a wound-up pose: on the key it has done all but `drift` (.06) of the way, it goes on winding to the full value for so long (or until that tick), and rests there.
//                                                 The hips and the chest let go 1.5 ticks before that end, the hands .5 (loose: 0 = all at once, 2 = earlier still, {hip: 4, dir: 3} = so many ticks before the end, each channel by itself)
//            creep: {chest: [6, 0, 0], …}         with hold / until, in place of `drift`: the key is reached in full, and from there the channel goes on by so much until it lets go (`dir`: by so many degrees of yaw and pitch).
//                                                 most: ['h1-7.5', .75] = three quarters of it by that tick. out: {hip: [14, 0, 0], …} = the whole creep by that tick, and from there on so far beyond it, without a stop, into the blow
//            soft: 2                              this key gives way to any key of the channel that comes less than 2 ticks behind it
//            lead: 0 | {chest: 3, at: 0}          by how many ticks a channel reaches this key EARLIER than its tick. By itself: hip low w off 2, chest 1.5, at 1, all others 0. So hips go before the chest, the chest before the
//                                                 hands, the hands before the blade. A number is for these six; a negative one lags. For a whole clip: lead: {…} beside `keys`.
//
// CHANNELS (frame of the clip: +X her LEFT, +Y up, +Z to the player, blocks, the origin on the floor between her feet; the eyes of the player are at [0, 1.6, 2.3])
//   hip   [turn, lean, tilt]   the pelvis, degrees. turn: + = to her left. lean: + = bent to the player, tilt: + = to her left: both in the frame of the clip, whatever the turn
//   chest [turn, lean, tilt]   the chest AGAINST the hips: they are added (the chest stands at hip + chest). Up to 45 of turn looks well.
//   low   how much lower than upright the hips are (.08 guard, .2 to .25 a deep cut, .34 sitting, .33 one knee on the floor, .62 lying). She is never higher than her legs allow, whatever is written.
//   w     where the weight is between the feet: 0 = over the LEFT foot, 1 = over the RIGHT one. off [x, z]: the hips moved from there. The place of the hips comes from the feet alone, so she never floats beside her legs.
//         While a foot is in the air the weight goes over the other one by itself.
//   air   everything (feet too) so high above the floor: a jump
//   at    [x, y, z] the right hand's grip, from the middle between the shoulders in the frame of the CHEST (x + = to her left, z = in front of the chest): it goes along with the body
//   dir   where the point of the spear is: [yaw, pitch] in the frame of the CLIP, or a way [x, y, z]. yaw 0 = to the player, -90 = to her right, 90 = to her left; pitch 90 = straight up.
//         It goes the short way between two keys; more than 170 degrees needs a key in between.
//   edge  where the sharp side looks: 'fwd' 'back' 'up' 'down' 'left' 'right', a way [x, y, z], or 'cut' = into the movement. Only needed where it matters: in between it goes along with the shaft.
//   r, l  the places of the right and the left hand on the shaft: +1.6 the point, .58 where the blade begins, 0 the middle, -1.6 the iron cap. Hands slide when these change. They must be .3 to 1 apart.
//   hold_r, hold_l   1 = the hand is on the shaft, 0 = it has let go and is at free_r / free_l ([x, y, z] in the frame of the chest, like `at`). In between it is on its way. 3 ticks are enough for letting go or taking hold.
//   el_r, el_l       [x, y, z] pushes an elbow that way (frame of the chest); [0, 0, 0] = it lies as an elbow does
//   pin   1 = the spear has left her (it stands on the floor, falls, flies): the place `pin_s` of its shaft (-1.6 = the cap) is at the point `pin_at` [x, y, z] of the clip's frame, `dir` turns it about that point, and hands that
//         hold take hold where it is, if their arms are long enough. size: 0 = the spear is gone.
//   look  1 = the head turns to `eyes` (a point; by itself those of the player), up to 72 degrees against the chest; 0 = it goes with the chest. nod [turn, lean, tilt]: added to it.
//   The plait and the tails of the bow hang and swing by themselves.
//
// FEET     feet: [ ['r' | 'l', from, to, [x, z, yaw] | 'guard', {lift: .16, late: 1.25, via: [x, z]}], … ]
//   A foot moves only in its steps, and comes down on the tick `to`. yaw + = the toes to her left. lift: how high; via: it goes round something on its way (blocks to the side in the middle of the step).
//   A foot on the floor never moves: when the leg leans it rolls over the edge of its sole. All steps before the last hit + 4 lie inside the windows of api.MOVES, at least one in each; the guard is taken up again behind it.
//   feet: stride({v: [x, z], duty: .56, lift: .12, l: [x, z, yaw], r: […], lands: {l: 0, r: .5}})   walking in a loop: the body goes v blocks a tick, so a foot on the floor runs back with exactly -v around its place; duty: the part of
//   the loop it is down; lands: where in the loop it comes down
//
// BESIDE THEM   from: ['step', 'h3'] = starts in the pose of another clip at that tick (feet, spear, swinging plait and all), or {channels} (foot_l / foot_r: [x, z, yaw]); to: {channels} = ends there instead of in the guard
//   turns: -1    she ends a whole turn further (hip turns run on to -360 - 28, feet to 'guard' too, `dir` yaws may go on past -180)
//   cuts: [t]    between t - 1 and t the pose jumps (no blending in the game)         dig: [[t0, t1, depth]]   there the blade may go into the floor so deep (the rig builder accepts it as well)
//   free: ['h2'] this hit is not checked (nothing strikes there)                      far: true / long: true   her body may leave her place / the point may go further than 3.75
//   blend: 1     so many ticks lead from what is on the screen into the clip (the rig builder's own number without it); 1 for a clip that begins under a cut
//   parts: [{feet, keys}, {from: {channels}, feet, keys}, …]    a clip in which she vanishes (events b1/a1, b2/a2, …): one part more than there are pairs. Every part is written like a clip of its own, with the ticks and events of the
//                whole clip; `from` = the pose in which she comes back ({channels}, foot_l / foot_r: [x, z, yaw]). From b+1 to a-1 nobody sees her; the pose jumps two ticks before a, so she is already in motion when she is seen again:
//                let the keys of a part begin at 'a1-2'. A part that is not the last one holds the pose of its last keys to its end (it does not go back to the guard).
//   draft: t -> [x, y, z]     a wind on the plait and the tails (frame of the clip, blocks a tick²; their weight is .045): with a push upwards they rise behind her; {braid, tl_l, tl_r}: one for each. Nothing else feels it
//   raw: true    the grip stays exactly where it is written. Otherwise it is moved aside, as little and as smoothly as will do, where the shaft would run through her between two keys. The check says by how much: more than .25 = better keys are wanted. A pinned spear is never moved aside.
//
// HELPERS (they give keys and steps; the last arguments change channels and options)   MOVE[kind] has the poses {wind, hit, end}; kinds: over_r over_l top flat_r flat_l low_r low_l thrust full
//   wind(tick, kind, 'h1', {channels}, {options})   wound up on this tick, 10 ticks before the hit or earlier. She goes on winding until the foot leaves the floor (`creep`); while the foot swings the hips and the chest begin to turn and the blade stays behind (`out`);
//                                                   then all lets go (table GO; loose: {dir: 3.2} changes one of them). Thrusts wait until 4 ticks before the hit. The edge named there stays until the blade is let go: the player sees the flat of it.
//   ...cut('h1', kind, {hit}, {end}, {options})     the hit, and where the blade runs to behind it (4 ticks). Then the body runs on by itself until h+7 (lower, chest and head further down) and the point springs up a little; the way back belongs into your next keys:
//                                                   hips at h+6 at the earliest, chest h+7, hands and blade h+8. Your own keys always win over this; run: false = without it; a `nod` in {end} = the head is yours
//   lunge('r', 'h1', to?, {…})   the step from 8 to 2 ticks before the hit          back('l', t0, t1, to?, {…})   the half step back in between          guard(tick)   every channel of the guard
//   These helpers have the times of a heavy blow. Quick blows are written with plain keys (or a helper of your own in your file): the wound-up pose 5 to 7 ticks before the hit, `snap: 'dir'` at the hit, the run-out 2 to 3 ticks behind it.
//   So a cut is three lines:  feet: [back('r', 44, 54), lunge('l', 'h2')],  keys: [wind(54, 'over_l', 'h2'), ...cut('h2', 'over_l')]
//
// The check goes by the rules of motion.md (tools/dev/plan/raiden). For every blow it prints its size and its tempo: the way of the tip since the blow before (against her body), when it starts, how many ticks the swing takes, how fast it is.
// Ticks behind a fault: the worst one, and the run of ticks. --soft: also what one hardly sees.
import path from 'node:path';
import {execFileSync} from 'node:child_process';
import {existsSync} from 'node:fs';
import {pathToFileURL} from 'node:url';
import {add, sub, mul, unit, len, cross, dot, qa, qr, D, clamp, lerp, smooth} from './raiden_kit.mjs';
import {SK} from './raiden_rig.mjs';
import {written, clocks, played, rows, seenAt} from './retime.mjs';
import {PARTS, HANG, EYES, TIP, BASE, BUTT, way, angles, solveFull, solve1, points, swing, push, lowBlade, gap, corners, soleCorners, qangle, qc} from './raiden_pose.mjs';
export {points, solve1};
const HERE = path.dirname(new URL(import.meta.url).pathname);
export const API = JSON.parse(execFileSync('python3', [path.join(HERE, '../mboss_raiden/api.py'), '--clips'], {env: {...process.env, PYTHONDONTWRITEBYTECODE: '1'}, maxBuffer: 1 << 26}).toString());
// The sources are made, and checked, in the ticks they were written for (SRC); CLIPS holds them in the ticks of the game (API): retime.mjs
const SRC = written(API), CLK = clocks(API);

// ---- the guard and the channels --------------------------------------------------------------------------------------------------------------------------
export const GUARD = {
  hip: [-28, 2, 0], chest: [-12, 3, -3], low: .08, w: .5, off: [0, 0], air: 0, at: [-.09, -.01, .35], dir: way(-114, 60), edge: [.4, 0, .9], r: -.30, l: -.80, hold_r: 1, hold_l: 1, free_r: [-.45, -.42, .12], free_l: [.45, -.42, .12],
  el_r: [0, 0, 0], el_l: [0, 0, 0], pin: 0, pin_at: [0, 0, .7], pin_s: BUTT, size: 1, look: 1, eyes: EYES, nod: [0, 0, 0], foot_l: [.17, .27, 2], foot_r: [-.18, -.31, -55],
};
const LEAD = {hip: 2, low: 2, w: 2, off: 2, air: 0, chest: 1.5, at: 1}, LOOSE = {hip: 1.5, low: 1.5, w: 1.5, off: 1.5, chest: 1.5, at: .5, r: .5, l: .5}, SCALAR = new Set(['low', 'w', 'air', 'r', 'l', 'hold_r', 'hold_l', 'look', 'pin', 'pin_s', 'size']), KNOWN = new Set([...Object.keys(GUARD), 'edge']);
const EDGE = {fwd: [0, 0, 1], back: [0, 0, -1], up: [0, 1, 0], down: [0, -1, 0], left: [1, 0, 0], right: [-1, 0, 0]};

// ---- curves ------------------------------------------------------------------------------------------------------------------------------------------------
// numbers: a monotone cubic over uneven times (no overshoot that nobody wrote); a key passes with the speed its neighbours give it
const slopes = (T, V, F, per) => { const n = T.length, m = new Array(n).fill(0), d = i => (V[i + 1] - V[i]) / (T[i + 1] - T[i]);
  for (let i = 0; i < n; i++) { let a, b, h0, h1; if (i > 0 && i < n - 1) { a = d(i - 1); b = d(i); h0 = T[i] - T[i - 1]; h1 = T[i + 1] - T[i]; } else if (per && n > 2) { a = d(n - 2); b = d(0); h0 = T[n - 1] - T[n - 2]; h1 = T[1] - T[0]; } else continue;
    if (F[i]?.stop || a * b <= 0) continue; const s = Math.sign(a), A = Math.abs(a), B = Math.abs(b); m[i] = s * (F[i]?.snap ? Math.min(2 * Math.max(A, B), 3 * Math.min(A, B)) : 3 * (h0 + h1) / ((2 * h1 + h0) / A + (h1 + 2 * h0) / B)); }
  return m; };
const seek = (T, t) => { let a = 0, b = T.length - 1; while (b - a > 1) { const m = a + b >> 1; if (T[m] <= t) a = m; else b = m; } return a; };
function numbers(T, V, F, per) {                                                           // V: lists of numbers
  if (T.length < 2) return () => V[0]; const k = V[0].length, M = [...Array(k).keys()].map(c => slopes(T, V.map(v => v[c]), F, per));
  return t => { const i = seek(T, t), h = T[i + 1] - T[i], u = clamp((t - T[i]) / h), u2 = u * u, u3 = u2 * u, a = 2 * u3 - 3 * u2 + 1, b = u3 - 2 * u2 + u, c = 3 * u2 - 2 * u3, d = u3 - u2; return V[0].map((_, j) => a * V[i][j] + b * h * M[j][i] + c * V[i + 1][j] + d * h * M[j][i + 1]); };
}
// ways: the same on the sphere (a Bezier curve of great circles); a turn is never cut short through the middle
const log = (a, b) => { const c = clamp(dot(a, b), -1, 1), v = sub(b, mul(a, c)), l = len(v); return l < 1e-9 ? [0, 0, 0] : mul(v, Math.acos(c) / l); }, exp = (a, v) => { const l = len(v); return l < 1e-9 ? a : unit(add(mul(a, Math.cos(l)), mul(v, Math.sin(l) / l))); };
export const slerp = (a, b, u) => exp(a, mul(log(a, b), u));
function ways(T, V, F, per) {
  if (T.length < 2) return () => V[0]; const n = T.length, M = V.map((p, i) => { let a, b, h0, h1; if (i > 0 && i < n - 1) { h0 = T[i] - T[i - 1]; h1 = T[i + 1] - T[i]; a = mul(log(p, V[i - 1]), -1 / h0); b = mul(log(p, V[i + 1]), 1 / h1); } else if (per && n > 2) { h0 = T[n - 1] - T[n - 2]; h1 = T[1] - T[0]; a = mul(log(p, V[n - 2]), -1 / h0); b = mul(log(p, V[1]), 1 / h1); } else return [0, 0, 0];
    const A = len(a), B = len(b); if (F[i]?.stop || A < 1e-9 || B < 1e-9) return [0, 0, 0]; const turn = Math.max(0, (1 + dot(a, b) / A / B) / 2), dir = add(mul(a, 1 / A), mul(b, 1 / B)); if (len(dir) < 1e-6) return [0, 0, 0];
    return mul(unit(dir), turn * (F[i]?.snap ? Math.min(2 * Math.max(A, B), 3 * Math.min(A, B)) : 3 * (h0 + h1) / ((2 * h1 + h0) / A + (h1 + 2 * h0) / B))); });
  return t => { const i = seek(T, t), h = T[i + 1] - T[i], u = clamp((t - T[i]) / h), a = V[i], d = V[i + 1], b = exp(a, mul(M[i], h / 3)), c = exp(d, mul(M[i + 1], -h / 3)), s = slerp, ab = s(a, b, u), bc = s(b, c, u), cd = s(c, d, u); return s(s(ab, bc, u), s(bc, cd, u), u); };
}

// ---- feet ----------------------------------------------------------------------------------------------------------------------------------------------------
// A step from where the foot stands to `to` [x, z, yaw]: it leaves the floor softly, swings, and comes down on the tick t1 with its weight. `via` [x, z]: it goes round something on its way (blocks, in the middle of the step).
const arc = (u, k) => { const v = Math.pow(u, k); return 4 * v * (1 - v); }, ease = u => { const v = Math.pow(u, .9); return v * v * v * (v * (6 * v - 15) + 10); };
function footTrack(first, steps) {
  const L = steps.slice().sort((a, b) => a.t0 - b.t0); let p = first; for (const s of L) { s.from = p; p = s.to; }
  return t => { let p = first; for (const s of L) { if (t >= s.t1) { p = s.to; continue; } if (t <= s.t0) break; const u = (t - s.t0) / (s.t1 - s.t0), e = ease(u), b = 16 * u * u * (1 - u) * (1 - u);
    return {p: [lerp(s.from[0], s.to[0], e) + s.via[0] * b, s.lift * arc(u, s.late), lerp(s.from[1], s.to[1], e) + s.via[1] * b, lerp(s.from[2], s.to[2], e)], down: false, u}; } return {p: [p[0], 0, p[1], p[2]], down: true}; };
}
// Walking in a loop: the floor runs back under her with -v while a foot is down, exactly. duty: the part of the loop a foot is down; lands: the place in the loop (0..1) at which each foot comes down.
export function stride({v, duty = .6, lift = .13, l, r, lands = {l: 0, r: .5}, late = 1.05}) {
  return {stride: true, v, make: (n, T) => { const b = n === 'l' ? l : r; return t => { const f = (((t / T - lands[n]) % 1) + 1) % 1, half = duty * T / 2, at = s => [b[0] - v[0] * s, b[1] - v[1] * s]; if (f < duty) { const [x, z] = at(f * T - half); return {p: [x, 0, z, b[2]], down: true}; }
    const u = (f - duty) / (1 - duty), h = (1 - duty) * T, A = at(half), B = at(-half), u2 = u * u, u3 = u2 * u, c = [2 * u3 - 3 * u2 + 1, u3 - 2 * u2 + u, 3 * u2 - 2 * u3, u3 - u2], q = i => c[0] * A[i] + (c[1] + c[3]) * h * -v[i] + c[2] * B[i]; return {p: [q(0), lift * arc(u, late), q(1), b[2]], down: false, u}; }; }};
}

// ---- a clip out of its keys ------------------------------------------------------------------------------------------------------------------------------------
const full = (k, v) => k === 'dir' ? (v.length === 2 ? way(...v) : unit(v)) : k.startsWith('el_') && !v ? [0, 0, 0] : v;
const tickOf = (name, x) => tickIn(SRC, name, x), tickPlayed = (name, x) => tickIn(API, name, x);              // for the sources; for all who ask for a clip of CLIPS
export {tickPlayed as tickOf};
function tickIn(A, name, x) { if (typeof x === 'number') return x; const c = A.clips[name], m = /^([a-z]+\d*e?)([+-][\d.]+)?$/.exec(x); if (!m || (m[1] !== 'len' && !(m[1] in c.events))) throw new Error(`${name}: no tick "${x}"`); return (m[1] === 'len' ? c.len : c.events[m[1]]) + +(m[2] || 0); }
const made = new Map();
function make(name, def) {
  const c = SRC.clips[name], N = c.len, at = x => tickOf(name, x), per = !!c.loop, first = {...GUARD, ...(def.from ? Array.isArray(def.from) ? stateAt(...def.from) : def.from : {})}, last = per ? null : {...GUARD, ...(def.to || {})}, tr = {}, lead = {...LEAD, ...(def.lead || {})};
  if (last && def.turns) { last.hip = add(last.hip, [360 * def.turns, 0, 0]); }
  for (const k of KNOWN) if (!k.startsWith('foot')) tr[k] = {T: per ? [] : [0], V: per ? [] : [full(k, first[k])], F: [{}]};
  const put = (k, t, v, f = {}) => { t = Math.min(t, N - .5); const q = tr[k], n = q.T.length - 1; for (let j = n; j > 0 && q.F[j].soft && t < q.T[j] + q.F[j].soft; j--) { q.T.pop(); q.V.pop(); q.F.length = j; } const z = q.T.length ? q.T[q.T.length - 1] : -1; if (t <= z + 1e-6) t = z + .5; q.T.push(t); q.V.push(v); q.F[q.T.length - 1] = f; };     // (a soft key, like the end of an overshoot or of a hold, gives way to a key that comes too close behind it)
  const mixv = (k, a, b, u) => k === 'dir' ? slerp(a, b, u) : typeof b === 'number' ? lerp(a, b, u) : b.map((x, i) => lerp(a[i], x, u)), edges = [];
  for (const [tk, ch, o = {}] of def.keys || []) {
    const T = at(tk), on = (f, k) => f === true || f === 1 || (Array.isArray(f) && f.includes(k)) || f === k;
    for (const [k, v0] of Object.entries(ch)) {
      if (!KNOWN.has(k) || k.startsWith('foot')) throw new Error(`${name} @${tk}: no channel "${k}"`); if (k === 'edge') { edges.push([T, v0]); continue; }
      const v = full(k, v0), q = tr[k], prev = q.V.length ? q.V[q.V.length - 1] : v, ld = typeof o.lead === 'number' ? (k in LEAD ? o.lead : 0) : o.lead?.[k] ?? lead[k] ?? 0, t = per && T === 0 ? 0 : Math.max(per ? 0 : .5, T - ld), F = {stop: on(o.stop, k), snap: on(o.snap, k), ...(o.soft ? {soft: o.soft} : {})}, plus = c => k === 'dir' ? way(...add([...angles(v), 0], [...c, 0]).slice(0, 2)) : typeof c === 'number' ? v + c : add(v, c);
      if (o.over) { const [a, n, c] = o.over; put(k, t, k === 'dir' ? exp(v, mul(log(v, prev), -a)) : mixv(k, prev, v, 1 + a), F); put(k, t + n, c?.[k] ? plus(c[k]) : v, {soft: 3}); }
      else if (o.hold || o.until !== undefined) { const end = o.until !== undefined ? at(o.until) : T + o.hold, go = typeof o.loose === 'object' ? o.loose[k] ?? 0 : (o.loose ?? 1) * (LOOSE[k] || 0), c = o.creep?.[k], x = o.out?.[k], [m, part] = o.most ? [at(o.most[0]), o.most[1]] : [-1, 0], off = Math.max(t + 1, end - go), times = (c, n) => typeof c === 'number' ? c * n : c.map(x => x * n);
        // (creep: it goes on by so much from the value of the key, `most`: most of it until that tick, `out`: and from there back the other way; drift: it has not quite reached the value on the key)
        put(k, t, c === undefined ? mixv(k, prev, v, 1 - (o.drift ?? .06)) : v, F); if (c !== undefined && m > t + .9 && m < off - .9) put(k, m, plus(times(c, x ? 1 : part)));
        put(k, off, c === undefined ? v : plus(x && m > t + .9 ? add([...c, 0], [...x, 0]).slice(0, c.length) : c), {stop: !x, soft: .5}); if (k === 'dir' && ch.edge) edges.push([off, 'keep']); }
      else put(k, t, v, F);
    }
    if (o.snap && ch.dir && !ch.edge) edges.push([T, 'cut']);
  }
  // the place where the spear stands does not wander while nobody looks at it: it is there before its first key and stays after its last one
  if (!per) for (const k of ['pin_at', 'pin_s']) { const q = tr[k]; if (q.T.length < 2) continue; if (first.pin < .01) q.V[0] = q.V[1]; if (!def.to || !(k in def.to)) last[k] = q.V[q.V.length - 1]; }
  const C = {}; for (const [k, q] of Object.entries(tr)) { if (k === 'edge') continue; if (per) { if (!q.T.length) { q.T = [0]; q.V = [full(k, first[k])]; } if (q.T.length > 1) { if (q.T[0] > 0) throw new Error(`${name}: a loop needs a key at 0 for ${k}`); q.T.push(N); q.V.push(q.V[0]); q.F[q.T.length - 1] = q.F[0]; } } else if (q.T.length > 1 || JSON.stringify(q.V[0]) !== JSON.stringify(full(k, last[k]))) { while (q.T.length > 1 && q.T[q.T.length - 1] >= N - .4) { q.T.pop(); q.V.pop(); } q.F.length = q.T.length; q.T.push(N); q.V.push(full(k, last[k])); }
    const list = SCALAR.has(k) ? q.V.map(v => [v]) : q.V, f = k === 'dir' ? ways(q.T, list, q.F, per) : numbers(q.T, list, q.F, per); C[k] = SCALAR.has(k) ? t => f(t)[0] : f; }
  // the edge: at the anchors as it is named (`cut` = it leads the movement), between them it is carried along with the shaft and turned over by what is missing
  const RES = 8, W = [...Array(N * RES + 1).keys()].map(i => C.dir(i / RES)), flat = (d, e) => { const v = sub(e, mul(d, dot(e, d))); return len(v) < .05 ? null : unit(v); }, moving = t => flat(C.dir(t), sub(C.dir(Math.min(N, t + .1)), C.dir(Math.max(0, t - .1)))), speed = t => len(log(C.dir(clamp(t - .25, 0, N)), C.dir(clamp(t + .25, 0, N)))) / D * 2;
  const named = (t, e) => { const d = C.dir(t); return e === 'cut' ? moving(t) : flat(d, Array.isArray(e) ? e : EDGE[e]) || flat(d, [0, 0, 1]) || flat(d, [0, 1, 0]); }, A = [];
  A.push([0, named(0, (edges.find(e => e[0] === 0 && e[1] !== 'cut') || [0, first.edge])[1])]); for (const [t, e] of edges) if (e === 'keep') A.push([t, 'keep']); else for (const x of e === 'cut' ? [-2, -1, 0, 1, 2] : [0]) if (t + x > 0 && t + x < N && (x === 0 || speed(t + x) > 9)) { const v = named(t + x, e); if (v) A.push([t + x, v]); }
  A.sort((a, b) => a[0] - b[0]); A.push(per ? [N, A[0][1]] : [N, named(N, last.edge)]);
  const E = new Array(W.length), carry = (e, d) => unit(sub(e, mul(d, dot(e, d))));
  for (let j = 0; j + 1 < A.length; j++) { const [ta, ea] = A[j], tb = A[j + 1][0], a = Math.round(ta * RES), b = Math.round(tb * RES), Q = []; let eb = A[j + 1][1], e = ea; for (let i = a; i <= b; i++) { e = carry(e, W[i]); Q.push(e); } if (eb === 'keep') eb = A[j + 1][1] = Q[Q.length - 1]; const n = W[b], miss = Math.atan2(dot(cross(Q[Q.length - 1], eb), n), dot(Q[Q.length - 1], eb)); for (let i = a; i <= b; i++) { const u = b > a ? (i - a) / (b - a) : 1; E[i] = qr(qa(W[i], miss / D * u * u * (3 - 2 * u)), Q[i - a]); } }
  const edge = t => { const x = clamp(t, 0, N) * RES, i = Math.min(W.length - 2, Math.floor(x)), d = C.dir(t); return carry(add(mul(E[i], 1 - x + i), mul(E[i + 1], x - i)), d); };
  // the feet, and the weight between them: while one is in the air she leans over the other
  const steps = def.feet?.stride ? [] : (def.feet || []).map(([foot, a, b, to, o = {}]) => ({foot, t0: at(a), t1: at(b), to: to === 'guard' ? GUARD['foot_' + foot].map((x, i) => i === 2 ? x + 360 * (def.turns || 0) : x) : to, lift: o.lift ?? .16, late: o.late ?? 1.25, via: o.via || [0, 0]}));
  const foot = Object.fromEntries(['l', 'r'].map(n => [n, def.feet?.stride ? def.feet.make(n, N) : footTrack(first['foot_' + n], steps.filter(s => s.foot === n))]));
  const base = def.feet?.stride ? [(def.feet.make('l', N), 0), 0] : null, home = [lerp(GUARD.foot_l[0], GUARD.foot_r[0], .5), lerp(GUARD.foot_l[1], GUARD.foot_r[1], .5)];
  let ease = null, eased = null; const digs = (def.dig || []).map(([a, b, d = .3]) => [at(a), at(b), d]);
  const state = t => {
    const s = {}; for (const k of Object.keys(C)) s[k] = C[k](t); if (ease) s.at = add(s.at, ease(t)); const L = foot.l(t), Rr = foot.r(t); s.edge = edge(t); s.down = {l: L.down, r: Rr.down}; s.foot_l = L.p; s.foot_r = Rr.p; let w = s.w; for (const q of steps) if (t > q.t0 && t < q.t1) { const u = (t - q.t0) / (q.t1 - q.t0); w += (q.foot === 'l' ? 1 : -1) * .14 * 16 * u * u * (1 - u) * (1 - u); }
    s.pos = base ? [home[0] + s.off[0], home[1] + s.off[1]] : [lerp(L.p[0], Rr.p[0], w) + s.off[0], lerp(L.p[2], Rr.p[2], w) + s.off[1]]; return s; };
  const pose = t => { const s = state(t); return {...s, high: .75 - s.low + s.air, foot_l: [s.foot_l[0], s.foot_l[1] + s.air, s.foot_l[2], s.foot_l[3]], foot_r: [s.foot_r[0], s.foot_r[1] + s.air, s.foot_r[2], s.foot_r[3]]}; };
  // what the author's keys do not see: between two good poses the shaft may cut a corner through her. The place of the grip is moved aside by a soft track, as little and as smoothly as will do (`raw`: leave it)
  if (!def.raw) {
    const K = 2, n = N * K, B = [...Array(n + 1).keys()].map(i => { const t = i / K, p = pose(t), o = solveFull(p).parts, M = add(o.torso.t, qr(o.torso.q, [0, SK.shY, 0])); return {o, pin: p.pin > .02, d: p.dir, q: o.torso.q, G: add(M, qr(o.torso.q, p.at)), r: p.r, floor: digs.reduce((m, [a, b, d]) => t >= a && t <= b ? Math.min(m, .01 - d) : m, .05), hands: [[p.r, add(M, qr(o.torso.q, [-SK.shX, 0, 0])), p.hold_r], [p.l, add(M, qr(o.torso.q, [SK.shX, 0, 0])), p.hold_l]]}; });
    let X = B.map(() => [0, 0, 0]), any = false; const end = i => !per && (i === 0 || i === n);
    for (let k = 0; k < 90; k++) {
      const P = B.map((b, i) => { if (end(i) || b.pin || (k && !any)) return null; const f = push(b.o, sub(add(b.G, qr(b.q, X[i])), mul(b.d, b.r)), b.d, b.hands, b.floor); return f && qr(qc(b.q), f); }); if (!k) any = P.some(Boolean); if (!any) break;
      X = X.map((x, i) => P[i] ? add(x, mul(P[i], .8)) : x);
      for (const w of [.5, .5]) X = X.map((x, i) => { if (end(i)) return x; const a = X[i ? i - 1 : n - 1], b = X[i < n ? i + 1 : 1]; return mul(add(mul(x, 1 - w), mul(add(a, b), w / 2)), .994); }); if (per) X[n] = X[0];
    }
    if (any) { const T = X.map((_, i) => i / K), f = numbers(T, X, [], per); ease = f; eased = X; }
  }
  // the plait and the tails: swung through the whole clip once, a quarter of a tick at a time
  const Q = 4; let H = null, swingEnd = null; const ropes = () => { if (H) return H; H = []; const st = {}, one = i => swing(solveFull(pose(i / Q)).parts, st, 1 / Q, def.draft?.(i / Q));
    if (Array.isArray(def.from)) { const [n, e] = def.from, m = made.get(n); Object.assign(st, m.ropeState(tickOf(n, e))); }
    else { const o = solveFull(pose(0)).parts; for (let i = 0; i < 160; i++) swing(o, st, 1 / Q); }
    if (per) for (let k = 0; k < 40; k++) { const was = HANG.map(n => st[n].p); for (let i = 0; i < N * Q; i++) one(i); if (k > 1 && HANG.every((n, j) => len(sub(st[n].p, was[j])) < 2e-4)) break; }
    const S = []; for (let i = 0; i <= N * Q; i++) { H.push(one(i)); S.push(structuredClone(st)); } if (per) H[N * Q] = H[0]; swingEnd = S; return H; };
  const wrap = t => per ? ((t % N) + N) % N : clamp(t, 0, N), rope = t => { const h = ropes(), x = t * Q, i = Math.min(h.length - 2, Math.floor(x)), f = x - i; return Object.fromEntries(HANG.map(n => [n, unit(add(mul(h[i][n], 1 - f), mul(h[i + 1][n], f)))])); };
  const solved = t => { t = wrap(t); return solveFull({...pose(t), hang: rope(t)}); };
  return {len: N, loop: c.loop, events: c.events, ...(def.todo ? {todo: true} : {}), ...(def.blend === undefined ? {} : {blend: def.blend}), ...(def.cuts ? {cuts: def.cuts.map(at)} : {}), ...(digs.length ? {buried: digs.map(d => d.slice(0, 2))} : {}), sample: t => solved(t).parts, solved, state: t => state(wrap(t)), pose: t => pose(wrap(t)), ropeState: t => { ropes(); return structuredClone(swingEnd[Math.round(t * Q)]); }, steps, def, eased: () => eased, dir: C.dir};
}
// A clip in which she vanishes: every part is a clip of its own over the whole length; the pose jumps from one to the next two ticks before she is seen again.
const pairs = c => Object.keys(c.events).filter(k => /^b\d$/.test(k)).sort().map(k => [c.events[k], c.events['a' + k.slice(1)]]);
function joined(name, def) {
  const c = SRC.clips[name], B = pairs(c), cut = B.map(([, a]) => a - 2), {parts, ...all} = def; if (parts.length !== B.length + 1) throw new Error(`${name}: ${B.length} times she vanishes, so ${B.length + 1} parts are wanted, there are ${parts.length}`);
  const ends = d => { const o = {}; for (const [, ch] of d.keys || []) Object.assign(o, ch); if (!Array.isArray(o.edge) && !EDGE[o.edge]) delete o.edge; return o; };
  const M = parts.map((d, i) => make(name, {...all, ...d, ...(i < B.length ? {to: {...(d.from && !Array.isArray(d.from) ? d.from : {}), ...ends(d), ...(d.to || {})}} : {})})), of = t => M[cut.filter(x => t >= x - 1e-6).length];
  return {len: c.len, loop: null, events: c.events, ...(def.blend === undefined ? {} : {blend: def.blend}), cuts: [...cut, ...(all.cuts || []).map(x => tickOf(name, x))], buried: M.flatMap(m => m.buried || []), sample: t => of(t).sample(t), solved: t => of(t).solved(t), state: t => of(t).state(t), pose: t => of(t).pose(t),
    ropeState: t => of(t).ropeState(t), steps: M.flatMap((m, i) => m.steps.filter(s => s.t0 < (cut[i] ?? 1e9) && s.t1 > (cut[i - 1] ?? -1))), eased: () => { const E = M.map(m => m.eased()); return [...Array(c.len * 2 + 1).keys()].map(i => E[M.indexOf(of(i / 2))]?.[i] || [0, 0, 0]); }, def: {...all, from: parts[0].from ?? all.from, dig: parts.flatMap(d => d.dig || [])}};
}
function stateAt(name, e) { const m = made.get(name); if (!m) throw new Error(`clip ${name} is not there yet`); const t = tickOf(name, e), s = m.state(t); return {...s, foot_l: [s.foot_l[0], s.foot_l[2], s.foot_l[3]], foot_r: [s.foot_r[0], s.foot_r[2], s.foot_r[3]]}; }

// ---- helpers for the authors --------------------------------------------------------------------------------------------------------------------------------------
// Poses that were tried out: every one is reachable and clear of her body. `wind`: the blade is drawn back, `hit`: the blade is in the player at that tick, `end`: where it runs to four ticks later.
// over_r / over_l: slanting down from over her right / left shoulder; top: the same from over her brow, with all her weight; flat_r / flat_l: wide and flat from her right / left, chest high; low_r / low_l: sitting, along the floor;
// thrust: straight ahead with the LEFT hand in front (l > r: the hands have changed places on the shaft; that change is made with the spear upright beside her right side), full: the same to the end of the shaft.
export const MOVE = {
  over_r: {wind: {low: .11, hip: [-36, -2, -6], chest: [-27, -4, -7], w: .8, off: [-.02, 0], at: [-.36, .28, .42], dir: [-114, 28], edge: [-.55, -.38, .74], r: -1.0, l: -1.42},
    hit: {low: .17, hip: [24, 11, 3], chest: [24, 15, 4], w: .54, off: [0, 0], at: [-.16, -.06, .47], dir: [-4, 0], r: -1.08, l: -1.45}, end: {low: .18, hip: [38, 11, 4], chest: [40, 15, 9], w: .58, at: [-.21, -.12, .51], dir: [48, -8], r: -1.22, l: -1.52}},
  over_l: {wind: {low: .11, hip: [36, -2, 6], chest: [40, -4, 9], w: .2, off: [.02, 0], at: [-.05, .19, .34], dir: [128, 62], edge: [.68, -.05, .73], r: -1.0, l: -1.36},
    hit: {low: .17, hip: [-2, 11, -2], chest: [15, 15, -4], w: .46, off: [0, 0], at: [-.18, -.04, .47], dir: [-3, 2], r: -1.20, l: -1.53}, end: {low: .18, hip: [-26, 12, -5], chest: [-18, 14, -8], w: .42, at: [-.27, -.10, .53], dir: [-60, -6], r: -1.21, l: -1.51}},
  top: {wind: {low: .03, hip: [-34, -8, -5], chest: [-24, -10, -8], w: .8, off: [-.02, -.02], at: [-.20, .46, .34], dir: [-122, 74], edge: [-.69, -.06, .72], r: -1.0, l: -1.40},
    hit: {low: .23, hip: [17, 16, 1], chest: [25, 18, 3], w: .56, off: [0, 0], at: [-.15, .02, .50], dir: [-11, 14], r: -1.05, l: -1.43}, end: {low: .31, hip: [24, 17, 2], chest: [36, 20, 4], w: .60, at: [-.18, .01, .52], dir: [21, -12], r: -1.14, l: -1.48}},
  flat_r: {wind: {low: .14, hip: [-46, 2, -4], chest: [-30, 2, -6], w: .75, off: [-.04, 0], at: [-.42, .02, .50], dir: [-128, 5], edge: [-.64, -.52, .57], r: -.95, l: -1.38},
    hit: {low: .20, hip: [20, 8, 2], chest: [24, 8, 2], w: .62, off: [0, 0], at: [-.03, -.04, .52], dir: [-5, -2], r: -1.20, l: -1.50}, end: {low: .20, hip: [48, 6, 3], chest: [34, 8, 4], w: .62, at: [0, .05, .52], dir: [118, 3], r: -1.24, l: -1.52}},
  flat_l: {wind: {low: .12, hip: [44, 2, 4], chest: [34, 2, 6], w: .22, off: [.04, 0], at: [.10, .02, .46], dir: [130, 5], edge: [.55, -.51, .66], r: -.90, l: -1.32},
    hit: {low: .20, hip: [6, 8, -2], chest: [26, 8, -3], w: .38, off: [0, 0], at: [0, -.06, .50], dir: [5, -2], r: -1.20, l: -1.50}, end: {low: .20, hip: [-34, 8, -4], chest: [-14, 10, -7], w: .38, at: [-.30, -.04, .46], dir: [-112, 3], r: -1.22, l: -1.51}},
  low_r: {wind: {low: .34, hip: [-44, 10, -6], chest: [-24, 16, -8], w: .75, off: [-.04, 0], at: [-.41, -.20, .55], dir: [-112, -11], edge: [-.33, -.38, .86], r: -1.11, l: -1.49},
    hit: {low: .36, hip: [14, 18, 0], chest: [20, 24, 0], w: .55, off: [0, 0], at: [-.14, -.20, .56], dir: [-4, -7], r: -1.22, l: -1.51}, end: {low: .34, hip: [46, 14, 3], chest: [34, 18, 5], w: .60, at: [0, -.12, .54], dir: [104, -10], r: -1.24, l: -1.52}},
  low_l: {wind: {low: .34, hip: [46, 12, 4], chest: [34, 14, 6], w: .28, off: [.04, 0], at: [.02, -.12, .52], dir: [116, -11], edge: [.38, -.38, .84], r: -1.02, l: -1.42},
    hit: {low: .36, hip: [6, 18, 0], chest: [26, 24, 0], w: .45, off: [0, 0], at: [-.06, -.22, .54], dir: [4, -7], r: -1.22, l: -1.51}, end: {low: .34, hip: [-34, 14, -4], chest: [-16, 18, -6], w: .40, at: [-.30, -.18, .54], dir: [-104, -10], r: -1.22, l: -1.51}},
  thrust: {wind: {low: .13, hip: [-58, -2, -5], chest: [-30, -5, -7], w: .68, off: [0, -.04], at: [-.52, .24, .24], dir: [-12, -5], r: -.85, l: -.25},
    hit: {low: .16, hip: [-42, 8, -2], chest: [-18, 9, -3], w: .46, off: [0, 0], at: [-.26, .05, .35], dir: [2, -5], r: -1.05, l: -.66}, end: {low: .19, hip: [-32, 14, -1], chest: [-10, 16, -1], w: .36, at: [-.18, -.06, .33], dir: [3, -5], r: -1.20, l: -.75}},
  full: {wind: {low: .11, hip: [-64, -5, -6], chest: [-32, -9, -8], w: .80, off: [0, -.06], at: [-.54, .22, .24], dir: [-12, -4], r: -.45, l: .15},
    hit: {low: .18, hip: [-38, 12, -1], chest: [-8, 12, -2], w: .42, off: [0, 0], at: [-.08, .07, .38], dir: [8, -5], r: -1.15, l: -.70}, end: {low: .23, hip: [-18, 20, 0], chest: [13, 20, 0], w: .28, at: [.05, .03, .31], dir: [1, -5], r: -1.55, l: -1.25}},
};
const move = kind => { if (!MOVE[kind]) throw new Error(`no move "${kind}" (${Object.keys(MOVE).join(' ')})`); return MOVE[kind]; };
// wind(t, kind, 'h1'): she is wound up at t and goes on winding a little until she lets go for the hit. cut('h1', kind): two keys, the hit and the end. lunge('r', 'h1'): the foot that comes down two ticks before the hit, pointing at the player. back('l', t0, t1): the half step back while she winds up: that foot is turned out with the hips, so the legs are not twisted.
// The last arguments change channels of the pose (and options of the key), as everywhere.
const before = (h, n) => typeof h === 'number' ? h - n : `${h}${n < 0 ? '+' + -n : '-' + n}`, THRUST = /^(thrust|full)$/;
// How a cut lets go, in ticks before the hit: the weight first (it goes over slowly, or the hips drop into a hole between the feet), the hands and the blade slowly, and behind them, all at once, the hips and the chest: they are nearly through when the blade arrives.
// The blade has the longest way and is the only one that is fastest AT the hit. The foot comes down 2 ticks before it, and she sinks onto it until the hit.
const GO = {hip: 3.2, w: 8, off: 8, low: 2.2, chest: 2.8, at: 4.6, r: 4.4, l: 4.4, dir: 4.2};
// How the wound-up pose goes on, most of it before the foot leaves the floor; k = the side (-1 over the right, 1 over the left shoulder). OUT: while the pelvis travels forward the blade is held outside, or its point drifts inward and makes a hook at the top of the cut.
const creep = (kind, k = /_l$/.test(kind) ? 1 : -1, low = kind[0] === 'l') => THRUST.test(kind) ? {} : {low: low ? .02 : .05, hip: [2 * k, 0, 0], chest: [(low ? 5 : 9) * k, low ? -1 : -2, 1.5 * k], at: [.02 * k, .02, low ? 0 : -.02], dir: kind === 'top' ? [8 * k, -9] : [(low ? 6 : 9) * k, kind === 'over_l' ? -4 : 0]};
const out = (kind, k = /_l$/.test(kind) ? 1 : -1) => THRUST.test(kind) ? undefined : {hip: [-16 * k, 0, 0], chest: [-8 * k, 0, 0], dir: [-6 * k, 0]};
export const wind = (t, kind, hit, ch = {}, o = {}) => { const v = {...move(kind).wind, ...ch}, c = {...creep(kind), ...(o.creep || {})}; return [t, v, {...(THRUST.test(kind) ? {until: before(hit, 4), drift: .08} : {until: hit, most: [before(hit, 7.5), .75], out: out(kind)}), ...o, ...(THRUST.test(kind) || typeof o.loose === 'number' ? {} : {loose: {...GO, ...o.loose}}), creep: Object.fromEntries(Object.entries(c).filter(([k]) => k in v))}]; };
// Behind the cut the body runs on: lower and further over until 7 ticks after the hit, the head last; the point springs up a little. The way back begins in the hips and the weight (h+6), then the chest (h+7), the hands and the blade (h+8). All of this gives way to a key of your own that comes earlier.
export const cut = (hit, kind, ch = {}, end = {}, {over, run = true, ...o} = {}) => { const s = THRUST.test(kind), e = {...move(kind).end, ...end}, h = n => before(hit, -n), k = Math.sign(move(kind).end.hip[0]), pick = L => Object.fromEntries(Object.entries(e).filter(([c]) => L.includes(c)));
  if (s) return [[hit, {...move(kind).hit, edge: 'down', ...ch}, {snap: ['at', 'r', 'l', 'chest'], lead: {hip: 1, low: 1, w: 1, off: 1, chest: .5, at: 0}, ...o}], [h(2), e, {stop: true}]];
  const first = [hit, {...move(kind).hit, ...ch}, {snap: 'dir', lead: {hip: .5, w: 2, off: 2, low: 0, chest: -.5, at: 0}, ...o}], lead = {hip: 1, w: 0, off: 0, low: 0, chest: .5, at: 0}; if (!run) return [first, [h(4), e, {over: over || [.08, 4], lead}]];
  const body = ['low', 'hip', 'chest', 'w', 'off'], deep = e.low > .3 ? .015 : .035, B = {low: e.low + deep, hip: add(e.hip, [2 * k, 1, 0]), chest: add(e.chest, [2 * k, 4, 0])}, rest = Object.keys(e).filter(c => !body.includes(c));
  return [first, [h(4), pick(body), {lead}], [h(4), pick(rest), {over: over || [.08, 4, {dir: [0, 4]}], lead}], [h(7), B, {soft: 2, lead: {hip: 1, low: 0, chest: 0}}], ...('nod' in e ? [] : [[h(3), {nod: [0, 0, 0]}], [h(8), {nod: [0, 5, 0]}, {soft: 2}], [h(14), {nod: [0, 0, 0]}, {soft: 2}]])]; };
const PLANT = {r: [-.14, .50, -4], l: [.14, .50, 4]}, BACK = {r: [-.26, -.46, -46], l: [.26, -.46, 42]};
export const lunge = (foot, hit, to = PLANT[foot], o = {}) => [foot, before(hit, 8), before(hit, 2), to, {lift: .22, ...o}], back = (foot, t0, t1, to = BACK[foot], o = {}) => [foot, t0, t1, to, {lift: .17, ...o}];
// the guard as a key: guard(t)
export const guard = (t, ch = {}, o = {}) => { const {foot_l, foot_r, eyes, edge, pin, pin_at, pin_s, size, ...g} = GUARD; return [t, {...g, ...ch}, o]; };
export const KIT = {GUARD, MOVE, wind, cut, lunge, back, guard, way, angles, stride, add, sub, mul, lerp, smooth, EYES};

// ---- all clips ------------------------------------------------------------------------------------------------------------------------------------------------------
const FILES = ['base', 'arrive', 'tri', 'duo', 'stab', 'flash', 'pass', 'drop', 'cast', 'wave', 'ankle', 'turn', 'react', 'down', 'op_a', 'op_e', 'op_c1', 'op_c2', 'op_h2'], defs = {};
for (const f of FILES) { const p = path.join(HERE, 'clips', f + '.mjs'); if (!existsSync(p)) continue; const m = await import(pathToFileURL(p).href); for (const [n, d] of Object.entries(m.default(KIT))) { if (!API.clips[n]) throw new Error(`clips/${f}.mjs: the contract has no clip "${n}"`); defs[n] = d; } }
if (process.env.RAIDEN_DRAFT) Object.assign(defs, (await import(pathToFileURL(path.resolve(process.env.RAIDEN_DRAFT)).href)).default(KIT));         // trying a clip out without touching the files: RAIDEN_DRAFT=/tmp/x.mjs
const breath = N => { const n = Math.max(1, Math.round(N / 40)), k = []; for (let i = 0; i < n * 2; i++) k.push([(i + 1) * N / (n * 2 + 1), i % 2 ? {low: .06, chest: GUARD.chest} : {low: .07, chest: add(GUARD.chest, [0, 1.5, 0])}]); return k; };
const unseen = (A, n) => pairs(A.clips[n]).map(([b, a]) => [b + 1, a - 1]);
export const CLIPS = {};
{ const order = [], seen = new Set(), visit = n => { if (seen.has(n)) return; seen.add(n); const f = defs[n]?.from; if (Array.isArray(f)) visit(f[0]); order.push(n); }; Object.keys(API.clips).forEach(visit);
  for (const n of order) { const per = API.clips[n].loop; const c = defs[n]?.parts ? joined(n, defs[n]) : make(n, defs[n] || {todo: true, keys: per ? [[0, {low: .06, chest: GUARD.chest}], [SRC.clips[n].len / 2, {low: .07, chest: add(GUARD.chest, [0, 1.5, 0])}]] : breath(SRC.clips[n].len)}); c.hidden = unseen(SRC, n); made.set(n, c); }
  for (const n of Object.keys(API.clips)) CLIPS[n] = CLK[n] ? {...played(made.get(n), CLK[n], API.clips[n]), hidden: unseen(API, n)} : made.get(n); }

// ---- one pose by itself, and what is wrong with it --------------------------------------------------------------------------------------------------------------------
// still({channels}): the guard with these channels changed (foot_l / foot_r as [x, z, yaw]); the edge as a name or a way
export function still(ch) {
  const s = {...GUARD, ...ch}, d = full('dir', s.dir), e = s.edge, f = v => { const w = sub(v, mul(d, dot(v, d))); return len(w) < .05 ? null : unit(w); }, F = n => [s['foot_' + n][0], s.air, s['foot_' + n][1], s['foot_' + n][2]];
  return solveFull({...s, dir: d, el_r: s.el_r || [0, 0, 0], el_l: s.el_l || [0, 0, 0], edge: f(Array.isArray(e) ? e : EDGE[e] || EDGE.fwd) || f([0, 1, 0]) || f(EDGE.fwd), foot_l: F('l'), foot_r: F('r'), high: .75 - s.low + s.air, pos: [lerp(s.foot_l[0], s.foot_r[0], s.w) + s.off[0], lerp(s.foot_l[1], s.foot_r[1], s.w) + s.off[1]]});
}
const along = (o, s) => add(o.spear.t, qr(o.spear.q, [0, s, 0]));
// the faults of a single pose: [what, how bad (number), where]. dig: how deep the spear may go into the floor; soft: also what one hardly sees (the shaft along a forearm, in the side of an upper arm)
export function inspect(o, I, {dig = 0, soft = false} = {}) {
  const L = [], say = (w, v, x = '') => L.push([w, v, x]);
  for (const n of ['r', 'l']) {
    const h = I['hand_' + n], N = n === 'r' ? 'right' : 'left', H = points(o)['hand_' + n]; if (h.off > .03) say(`${N} hand off the shaft`, h.off, `arm ${h.d.toFixed(2)}`); if (h.bend > 134) say(`${N} elbow folded`, h.bend);
    if (h.hold < .98 && h.miss > .03) say(`${N} free hand out of reach`, h.miss); const g = gap(o, 'torso', H); if (g < .035) say(`${N} hand in the chest`, g); if (gap(o, 'head', H) < .035) say(`${N} hand in the head`, gap(o, 'head', H)); if (gap(o, 'pelvis', H) < .035) say(`${N} hand in the hips`, gap(o, 'pelvis', H));
    let w = 9; for (let i = 0; i <= 5; i++) w = Math.min(w, gap(o, 'torso', add(o['fore_' + n].t, qr(o['fore_' + n].q, [0, -.33 * i / 5, 0])))); if (w < -.03) say(`${N} forearm through the chest`, w); if (soft && h.hold > .98 && h.along < 10) say(`${N} forearm lies along the shaft`, h.along);
    const G = I['leg_' + n]; if (G.miss > .01) say(`${N} leg out of reach`, G.miss); if (G.bend > 138) say(`${N} knee folded`, G.bend);
    const hip = Math.acos(clamp(dot(qr(o.pelvis.q, [0, 1, 0]), qr(o['thigh_' + n].q, [0, 1, 0])), -1, 1)) / D, back = dot(qr(o['thigh_' + n].q, [0, -1, 0]), qr(o.pelvis.q, [0, 0, 1])); if (hip > 115) say(`${N} hip bent`, hip); if (back < -.80) say(`${N} leg too far back in the hip`, back);
  }
  if (Math.abs(I.neck) > 74) say('neck', I.neck); if (I.bow > 62) say('waist bent', I.bow);
  { const q = qr(qc(o.pelvis.q), qr(o.torso.q, [0, 0, 1])), a = Math.atan2(q[0], q[2]) / D; if (Math.abs(a) > 55) say('waist twisted', a); }
  // the shaft and the blade against the boxes of the body
  for (const [n, name] of [['torso', 'chest'], ['pelvis', 'hips'], ['head', 'head'], ['thigh_l', 'left thigh'], ['thigh_r', 'right thigh'], ['shin_l', 'left shin'], ['shin_r', 'right shin'], ['arm_l', 'left upper arm'], ['arm_r', 'right upper arm']]) {
    let w = 9, at = 0; for (let s = BUTT; s <= TIP + .001; s += .04) { const g = gap(o, n, along(o, s)); if (g < w) { w = g; at = s; } } if (w < (n.startsWith('arm') ? soft ? -.03 : -.095 : .015)) say(`spear in the ${name}`, w, `s ${at.toFixed(2)}`); }
  { let w = 9, x = ''; for (const n of PARTS) { if (n === 'spear' || HANG.includes(n)) continue; for (const p of corners(o, n)) if (p[1] < w) { w = p[1]; x = n; } } if (w < -.01) say('under the floor', w, x); const s = Math.min(along(o, TIP)[1], along(o, BUTT)[1] - .035 * Math.hypot(...[0, 2].map(i => qr(o.spear.q, [0, 1, 0])[i])), lowBlade(k => along(o, k), qr(o.spear.q, [0, 0, 1])[1]) + .01); if (s < -.01 - dig) say('spear under the floor', s); }
  return L;
}
// the place for the right hand nearest to `near` (frame of the chest) at which both hands reach the shaft and the shaft passes the body: for the sketches of the viewer
export function findGrip(ch, near) {
  const cost = at => { const {parts: o, info: I} = still({...ch, at}); let c = 1.2 * len(sub(at, near)) + 3 * I.pull; for (const [, v] of inspect(o, I)) c += .6; let w = 9; for (const n of ['torso', 'head', 'pelvis', 'thigh_l', 'thigh_r']) for (let s = BUTT; s <= TIP; s += .08) w = Math.min(w, gap(o, n, along(o, s))); c += 4 * Math.max(0, .06 - w);
    for (const n of ['r', 'l']) if (I['hand_' + n].hold > .9) { const b = I['hand_' + n].bend; c += .004 * Math.max(0, b - 95) + .02 * Math.max(0, 25 - I['hand_' + n].along) / 5; } return c; };
  let best = near, c0 = cost(near); for (const h of [.10, .05, .025]) for (let k = 0; k < 6; k++) { let b = best, c = c0; for (const x of [-1, 0, 1]) for (const y of [-1, 0, 1]) for (const z of [-1, 0, 1]) { const q = [best[0] + x * h, best[1] + y * h, best[2] + z * h], w = cost(q); if (w < c - 1e-6) { c = w; b = q; } } if (b === best) break; best = b; c0 = c; }
  return best.map(x => Math.round(x * 1000) / 1000);
}

// ---- the check: node tools/raiden/raiden_clips.mjs --check [--soft] [names] ----------------------------------------------------------------------------------------------
// One line for a clip, one for every fault (the worst tick of a run of ticks, with a number to steer by). Exit 1 if a clip that somebody has written has a fault.
const dist = (a, b) => len(sub(a, b)), f2 = x => (x < 0 ? '' : '+') + x.toFixed(2), BODY = PARTS.filter(n => n !== 'spear' && !HANG.includes(n));
export function check(name, soft = false) {
  const c = made.get(name), N = c.len, ev = seenAt(API, name, CLK[name]), gone = t => c.hidden.some(([a, b]) => t > a - 1 && t < b + 1), dash = API.dash?.[name], by = API.by?.[name] || {}, hits = Object.entries(ev).filter(([k]) => /^h\d$/.test(k)), stars = Object.entries(ev).filter(([k]) => /^[sv]\d$/.test(k)), out = [], runs = new Map();
  const say = (t, w, v, x = '') => { if (gone(t)) return; const k = w, L = runs.get(k) || runs.set(k, []).get(k), r = L[L.length - 1]; if (r && t - r.b <= 1.01) { r.b = t; if (Math.abs(v - r.ok) > Math.abs(r.v - r.ok)) { r.v = v; r.at = t; r.x = x; } } else L.push({a: t, b: t, at: t, v, x, ok: /in the|through|under|along/.test(w) ? .5 : 0}); };
  const S = [], P = [], digs = (c.def.dig || []).map(([a, b, d = .3]) => [tickOf(name, a), tickOf(name, b), d]), H = i => S[i * 2]; for (let i = 0; i <= N * 2; i++) { const r = c.solved(i / 2); S.push(r); P.push(points(r.parts)); }
  const tip = t => points(c.sample(t)).tip, blade = (o, s) => along(o, s);
  for (let i = 0; i <= N * 2; i++) { const t = i / 2, dig = digs.reduce((m, [a, b, d]) => t >= a && t <= b ? Math.max(m, d) : m, 0); for (const [w, v, x] of inspect(S[i].parts, S[i].info, {dig, soft})) say(t, w, v, x); const st = c.state(t); if (Math.hypot(...st.pos) > .62 && !c.def.far) say(t, 'body away from its place', Math.hypot(...st.pos)); }
  // a foot on the floor keeps the edge it stands on
  for (const n of ['l', 'r']) for (let i = 0; i < N * 2; i++) { const a = c.state(i / 2), b = c.state(i / 2 + .5); if (!a.down[n] || !b.down[n] || gone(i / 2) || gone(i / 2 + .5) || a.air > .03 || b.air > .03) continue; const v = c.def.feet?.stride ? c.def.feet.v : [0, 0], A = S[i].info['leg_' + n].sole, B = S[i + 1].info['leg_' + n].sole, fa = a['foot_' + n], fb = b['foot_' + n], m = Math.hypot(fb[0] - fa[0] + v[0] / 2, fb[2] - fa[2] + v[1] / 2); if (m > .005) say(i / 2, `${n === 'l' ? 'left' : 'right'} foot slides`, m);
    const low = Math.min(...soleCorners(S[i].parts, n).map(p => p[1])); if (low > .01 + a.air) say(i / 2, `${n === 'l' ? 'left' : 'right'} foot above the floor`, low); }
  const mv = API.moves[name] && rows(API.moves[name], CLK[name]), end = hits.length ? hits[hits.length - 1][1] + 4 : 0; if (mv) for (const s of c.steps) if (s.t0 < end && !mv.some(([a, b]) => s.t0 >= a - .01 && s.t1 <= b + .01)) out.push(`step ${s.foot} ${s.t0}..${s.t1} outside MOVES`); if (mv) for (const [a, b] of mv) if (!c.def.feet?.stride && !c.steps.some(s => s.t0 >= a - .01 && s.t1 <= b + .01) && ![...Array(Math.round((b - a) * 2) + 1).keys()].every(i => gone(a + i / 2) || c.state(a + i / 2).air > .03 || i === 0 || i === Math.round((b - a) * 2))) out.push(`no step in the move ${a}..${b} (and her feet are not off the floor)`);
  for (let t = 0; t < N; t++) for (const n of [...BODY, 'spear']) { const a = qangle(H(t).parts[n].q, H(t + 1).parts[n].q); if (a > 60 && !(c.cuts || []).includes(t + 1) && !gone(t + 1)) say(t, `${n} turns`, a); }
  // the ends
  const G = still({}).parts, off = (o, q) => Math.max(...[...BODY, 'spear'].map(n => dist(o[n].t, q[n].t) + qangle(o[n].q, q[n].q) * .01)); if (c.loop) { const e = off(H(0).parts, H(N).parts); if (e > .01) out.push(`the loop does not close: ${e.toFixed(3)}`); }
  else { const a = Array.isArray(c.def.from) ? made.get(c.def.from[0]).sample(tickOf(...c.def.from)) : c.def.from ? null : G, e = a ? off(H(0).parts, a) : 0, g = c.def.to ? 0 : off(H(N).parts, G); if (e > .02) out.push(`the first pose is off by ${e.toFixed(3)}`); if (g > .02) out.push(`the last pose is not the guard: ${g.toFixed(3)}`); }
  // the hits, the stars. `at`: where the player stands (blocks before her): the module carries her past them in a dash, and lets her fall just before them
  const [lo, hi] = name.startsWith('ankle') ? [.05, .5] : [.6, 1.6], stand = dash ? dash.stop + .1 : 2.3, info = [], v = [], u = [], rel = t => { const [x, z] = c.state(t).pos; return sub(tip(t), [x, 0, z]); }, R = [...Array(N + 1).keys()].map(rel), w = []; for (let t = 1; t <= N; t++) { v[t] = dist(P[t * 2].tip, P[t * 2 - 2].tip); u[t] = dist(P[t * 2].butt, P[t * 2 - 2].butt); w[t] = dist(R[t], R[t - 1]); }
  hits.forEach(([k, h], i) => {
    // struck with the iron cap at the lower end (api.BY): its own speed and place count, not those of the point
    const cap = by[k] === 'butt', V = cap ? u : v, S1 = cap ? [BUTT, -.9] : [.55, 1.6]; let best = h, m = 0; for (let t = Math.max(1, h - 6, (hits[i - 1]?.[1] ?? -9) + 3); t <= Math.min(N, h + 5, (hits[i + 1]?.[1] ?? 999) - 3); t++) if (V[t] > m && !gone(t) && !gone(t - 1)) { m = V[t]; best = t; } let near = 9, at = null, atT = 0; for (let t = h - 1; t <= h + 1; t += .1) { const o = c.sample(t); for (let s = S1[0]; s <= S1[1] + .001; s += .05) { const p = blade(o, s), d = Math.hypot(Math.max(0, Math.abs(p[0]) - .25), Math.max(0, lo - p[1], p[1] - hi), Math.max(0, Math.abs(p[2] - stand) - (cap ? .25 : .15))); if (d < near) { near = d; at = p; atT = t; } } }
    if (c.def.free?.includes(k)) return;
    // the size and the tempo: since the blow before, or since she is seen again
    const back = Math.max(0, ...hits.slice(0, i).map(x => x[1]), ...c.hidden.map(x => x[1] + 1).filter(x => x < h)), gap = h - back, first = !hits.some(x => x[1] < h && h - x[1] < 8); let length = 0, go = -1, lull = 99, lullT = 0; for (let t = back + 1; t <= h; t++) { length += w[t]; if (go < 0 && dist(R[t], R[back]) > .25) go = t - back; }
    for (let t = Math.max(back + 1, h - 9); t <= h - 2; t++) if (w[t] < lull) { lull = w[t]; lullT = t; } let on = h; while (on > back && w[on] > .3 * m) on--; const limit = Math.min(11, 6 + .35 * gap), tail = V[Math.min(N, h + 1)], least = by[k] === 'thrust' ? 1 : cap ? 1.3 : 1.7;
    info.push(`${k} ${h}: ${gap} ticks, the tip goes ${length.toFixed(1)} b (at most ${limit.toFixed(1)}), off at +${go}, slowest ${lull.toFixed(2)} at ${lullT}, swing ${h - on} ticks, fastest at ${best} (${m.toFixed(2)} a tick), behind it ${[1, 2, 3, 4].map(j => (V[h + j] || 0).toFixed(1)).join(' ')}, nearest to the player ${at ? at.map(f2).join(' ') : '-'} at ${atT.toFixed(1)}`);
    if (Math.abs(best - h) > 1) out.push(`${k}: the blade is fastest at ${best} (${m.toFixed(2)}), the hit is at ${h} (${V[h].toFixed(2)})`);
    if (name === 'drop') { const q = P[h * 2].tip; if (q[1] > -.15 || q[2] < .3 || q[2] > 1.6) out.push(`${k}: the point is not in the floor before her (${q.map(f2).join(' ')})`); } else if (near > .12) out.push(`${k}: the blade misses the player by ${near.toFixed(2)} (nearest ${at.map(f2).join(' ')} at ${atT.toFixed(1)})`);
    if (length > limit) out.push(`${k}: too big: the tip goes ${length.toFixed(1)} b since ${back} (at most ${limit.toFixed(1)})`); if (go > 3) out.push(`${k}: starts too late: the tip stands still for ${go - 1} ticks after ${back}`); if (m < least && name !== 'drop') out.push(`${k}: weak: ${m.toFixed(2)} a tick at its fastest (at least ${least})`);
    if (first && gap >= 12 && lull > 1) out.push(`${k}: nothing is wound up: between ${Math.max(back + 1, h - 9)} and ${h - 2} the tip is never slower than ${lull.toFixed(2)} a tick`); if (tail < .12 && name !== 'drop' && !gone(h + 1)) out.push(`${k}: the blade stops dead`); });
  for (const [k, t] of Object.entries(ev).filter(([k]) => /^[tw]\d$/.test(k))) { const g = i => dist(points(c.sample(i)).hand_l, points(c.sample(i - 1)).hand_l); info.push(`${k} ${t}: tip ${P[t * 2].tip.map(f2).join(' ')}, a tick ${[-2, -1, 0, 1].map(j => v[t + j].toFixed(2)).join(' ')}; left hand a tick ${[-2, -1, 0, 1].map(j => g(t + j).toFixed(2)).join(' ')}`); }
  for (const [k, t] of stars) { const o = c.sample(t), L = [.8, 1.1, 1.4, 1.6].map(s => blade(o, s)), ok = L.some(p => p[1] >= 2 || Math.abs(p[0]) >= .9); info.push(`${k} ${t}: tip ${L[3].map(f2).join(' ')}`); if (!ok) out.push(`${k}: the blade is hidden behind the player (${L[2].map(f2).join(' ')})`); }
  if (!c.def.long && name !== 'drop') { let z = 0, at = 0; for (let i = 0; i <= N * 2; i++) if (P[i].tip[2] > z && !gone(i / 2)) { z = P[i].tip[2]; at = i / 2; } if (z > 3.75) out.push(`the tip goes ${z.toFixed(2)} forward at ${at}`); }
  { const X = c.eased() || []; let m = 0, at = 0; X.forEach((x, i) => { if (len(x) > m) { m = len(x); at = i / 2; } }); if (m > .02) info.push(`grip moved aside by up to ${m.toFixed(2)} at ${at}`); }
  for (const [w, L] of runs) for (const r of L) out.push(`${w} ${r.v.toFixed(2)}${r.x ? ' ' + r.x : ''} at ${r.at}${r.b > r.a ? ` (${r.a}..${r.b})` : ''}`);
  return {out, info};
}
if (process.argv[1] && path.resolve(process.argv[1]) === new URL(import.meta.url).pathname) {
  const a = process.argv.slice(2), names = a.filter(x => !x.startsWith('--')); if (!a.includes('--check')) { console.log('node tools/raiden/raiden_clips.mjs --check [--soft] [names]'); process.exit(0); }
  let bad = 0; for (const n of names.length ? names : Object.keys(CLIPS)) { const c = CLIPS[n]; if (!c) { console.log('no clip ' + n); bad++; continue; } if (c.todo && !names.length) { console.log(`${n.padEnd(11)} todo`); continue; } const r = check(n, a.includes('--soft')); if (r.out.length && !c.todo) bad++; console.log(`${n.padEnd(11)} ${c.todo ? 'todo ' : ''}${r.out.length ? r.out.length + ' faults' : 'good'}`); if (names.length) for (const x of r.info) console.log('  . ' + x); for (const x of r.out) console.log('    ' + x); }
  process.exit(bad ? 1 : 0);
}
