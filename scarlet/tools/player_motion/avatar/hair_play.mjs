// The ponytail in the avatar's own clips: every pose of every sheet that tools/build_player_runtime.mjs writes gets .hair (tools/player_motion/hair.mjs), from what she does in the
// world while the clip plays.
import {BACK, RUN} from './moves.mjs';
import {hang, hangLoop, chain} from '../hair.mjs';
import {add, lerp, slerp} from '../../mboss_rig_math.mjs';

// What the game does with her body while a clip plays (player/sk/**, player/kd, player/dodge): [from tick, ticks, blocks forward, up, to her left]. Her poses stay over one spot. The four
// cuts have a table of their own (moves.mjs STEP).
const WAYS = {
  dash: [[0, 3, .4]], dash_l: [[0, 5, 1.6]], dash_b: [[0, 4, -1.62]], pdodge: [[0, 4, -1.62]], pdodge_f: [[0, 4, 1.62]], pdodge_l: [[0, 4, 0, 0, 1.62]], pdodge_r: [[0, 4, 0, 0, -1.62]],
  sk1: [[5, 2, .3], [15, 3, 1.2]], sk1b: [[5, 9, 1.08], [14, 3, .24]], sk2: [[11, 2, .6]], sk2b: [[9, 2, .4]], sk3: [[9, 3, .8]], sk3c: [[15, 5, 2.4], [33, 3, .8]],
  kd_fall: [[0, 8, -2.2]], bu2: [[4, 9, 2.6, 5], [26, 8, 1.6, -5]]};
// a clip that mostly follows another one: [clip, tick]; any other begins half way between standing and running
const AFTER = {physical_2: ['physical_1', 6], physical_3: ['physical_2', 6], physical_4: ['physical_3', 7], guard_hit: ['guard', 4], pparry: ['guard', 2], guard_hold: ['guard', 9], guard_down: ['guard_hold', 30],
  sk1b: ['sk1', 21], sk2b: ['sk2', 19], sk3c: ['sk3', 7], sk4b: ['sk4', 18], kd_lie: ['kd_fall', 14], kd_up: ['kd_lie', 0], kd_kip: ['kd_lie', 0]};
const LIVELY = [3, 1.5];                                 // she keeps her head so still in a run that the tail behind it would be a board: hangLoop
export const FALL = 24, INTO = 5;                        // ticks in which the hair comes to rest when she stops (a multiple of 4), and those in which she goes over into the stance

const path = way => t => ({way: way.reduce((p, [a, n, f = 0, u = 0, l = 0]) => { const k = Math.max(0, Math.min(1, (t - a + 1) / n)); return add(p, [l * k, u * k, -f * k]); }, [0, 0, 0])});

// A clip that goes round from its tick `from` on: the hair of a round that closes, and the ticks before it go over into that.
function round(list, from, speed) {
  const ring = list.slice(from + 1);
  hangLoop(ring, {speed, rounds: 4});
  for (let t = 0; t <= from; t++) { const {pose} = list[t], u = t / from, k = u * u * (3 - 2 * u); pose.hair = chain(pose, pose.hair.map((l, j) => slerp(l.q, ring[ring.length - 1 - from + t].pose.hair[j].q, k))); }
}
// clips: {name: clip}; defs: their lines in the runtime's table; flying: the cuts off the ground; L, turns: moves.mjs locomotion and turns
export function hairOfPlay({clips, defs, flying, L, turns}) {
  // ---- the gait ----
  const S = {};
  for (const s of ['', '_s']) {
    const back = s ? BACK : null, idle = L['idle' + s].frames.slice(0, 40), run = L['walk' + s].frames.slice(0, 12), speed = RUN.speed;
    const half = run.map(({pose}) => ({pose: Object.fromEntries(Object.entries(pose).map(([k, v]) => [k, lerp(v, idle[0].pose[k], .5)]))}));
    S['stand' + s] = hangLoop(idle, {back, rounds: 3}); S['run' + s] = hangLoop(run, {back, speed}); S['half' + s] = hangLoop(half, {back, speed: speed / 2});
    // (what follows a run begins from the calm one: in play it breaks in at any step)
    for (const [lean, turn] of [['', 0], ['_l', -9], ['_r', 9]]) hangLoop(L['walk' + lean + s].frames.slice(0, 12), {back, speed, turn, lively: LIVELY});
    // she stops: she slides .12 b on (view/halt), the hair falls against her back and comes to rest
    const fall = Array.from({length: FALL}, (_, t) => ({tick: t, pose: {...idle[40 - FALL + t].pose}})), air = L['air' + s].frames;
    hang(fall, {start: S['run' + s], back, blend: INTO, way: t => ({way: [0, 0, -.12 * (1 - .38 ** (t + 1))]})}); L['idle_in' + s] = {frames: fall};
    hang(air, {start: S['run' + s], back, blend: 2, way: t => ({way: [0, .42 * (t + 1) - .035 * (t + 1) ** 2, -speed * (t + 1)]})});      // a jump: .42 b a tick at first
  }
  for (const [name, list] of Object.entries(turns)) {
    const s = name.endsWith('_s') ? '_s' : '';
    hang(list, {start: S[(name.startsWith('stand') ? 'stand' : 'run') + s], blend: 2, back: s ? BACK : null, way: t => ({way: [0, 0, -list[t].body], yaw: list[t].yaw})});
  }
  // ---- the clips ----
  const kept = {};
  for (const {name, blend, weapon, split, loop} of defs) {
    const clip = clips[name], {step, gone} = clip, from = AFTER[name], start = from ? kept[from[0]][from[1]] : weapon === 'sheathe' ? S.stand : weapon === 'keep' ? S.half_s : S.half;
    const back = weapon === 'keep' ? BACK : weapon === 'sheathe' ? t => (t >= clip.attach ? BACK : null) : null, keep = Object.values(AFTER).filter(a => a[0] === name).map(a => a[1]);
    const sheet = (list, way) => hang(list, {start, blend, back, way, keep, cuts: gone ? [gone[1] + 1] : []});
    kept[name] = sheet(clip.frames, step ? t => ({way: [0, 0, -step.go[1] * step.way[Math.min(t, step.way.length - 1)]]}) : path(WAYS[name] || []));
    // a cut changes between its sheets on any tick (it leaves the ground, its step is over): the same swing in all of them
    if (step) for (const list of [...(clip.far || []), flying[name].upper]) list.forEach(({pose}, t) => { pose.hair = chain(pose, clip.frames[t].pose.hair.map(l => l.q)); });
    else if (split) sheet(clip.upper, t => ({way: [0, 0, -RUN.speed / 2 * (t + 1)]}));
    if (loop > 1) { round(clip.frames, loop, 0); round(clip.upper, loop, RUN.speed / 2); }
  }
}
