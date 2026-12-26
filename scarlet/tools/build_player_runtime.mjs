// The avatar rig's runtime (12-22e): char/motion/** except ride/* (build_player_rig.mjs), beat/* and death/* (build_player_beat.mjs).
// Invoked by build_player_rig.mjs. What each function does and why: tools/dev/plan/split/avatar.md.
//
// The avatar is a mannequin that shows nothing (a transparent skin, empty hands: view/spawn2) and is the gameplay body; on it rides
// a rig of 11 item displays (14 with a ponytail: a skin with "hair"). One pose is written per tick and the client interpolates over that tick. Because the client starts every
// interpolation from what it shows at that moment, a blend is only a longer duration that shrinks tick by tick (pmBlend) while the
// clip already runs: an action never waits for a blend.
//
// Sources: tools/player_motion/avatar/moves.mjs (stance, run, air, the four-hit combo, guard, flinch, dodges, put-away, trails) and the
// beat's clips (pparry, pdodge; build_player_beat.mjs). Frames are plain functions (parsed once at load), chosen by score.
//
// State, scores of the player (all generated here):
//   pmVisible 1 = the rig stands         pmClip  the clip that plays (CLIPS ids; 0 = the gait)    pmTick / pmLen its clock and last tick
//   pmOut   from this tick a held movement key ends the clip     pmLayer 1 = the legs step / fly on their own while the clip plays
//   pmLg    how far the cut goes: 0 it stays, 1 the short step (0 and 1: the standing cut), 2 the full step, 3 the long one (combat/lunge)
//   pmTrn   ticks left in which the body turns into the cut or the skill (turn/cut)
//   pmShown what the last pose was: 0 a whole clip, 1 clip over legs that run, 2 clip over the legs in the air, 3 the gait, 4 clip over the short steps of the held guard
//   pmBlend the duration of the next pose (ticks)       pmBlL the same for the legs alone       pmHs  ticks the clip is held (hit stop)
//   pmWant  the gait asked for: 0 stand, 1 run, 3 air    pmLoc the gait shown    pmRunT 0..11 the run's phase    pmAirT    pmPaceT 0..15 the phase of the held guard's steps (pace)
//   pmIdle  0..39 the stance's phase; -24..-1 = she has just stopped, her hair comes to rest (l/idle_in)
//   pmAirN  ticks off the ground     pmStall  ticks a movement key is held against a wall     pmLegY the legs' turn under the body
//   pmYV 1 = the rig turns by itself (it walks; the avatar already looks the new way: view/turn), 0 = it looks where the avatar looks
//   pmYaw / pmYawT / pmYawS  its yaw, the yaw it turns to and its last step, degrees x 100     pmYOk 1 = the displays have that yaw
//   pmTurn  1..6 it turns round (TURNS)      pmTurnT the tick of it      pmLean -1 / 1 = the run leans to its left / right
//   pmSheath 0 the sword is in the hand, 1 on the back    pmWAt which of the two the display shows    pmShT ticks until it is put away
//   pmHurtT the red flash     pmRed the red of a burst skill (tint/*)     pmArcK / pmArcT the slash trail
import fs from 'node:fs';
import path from 'node:path';
import {build, TRAILS, BACK, TURN, PACE, GUARD_IN} from './player_motion/avatar/moves.mjs';
import {buildSkills} from './player_motion/avatar/skills.mjs';
import {hairOfPlay, FALL, INTO} from './player_motion/avatar/hair_play.mjs';
import {frames, rot, lowest, bladeInBody} from './player_motion/cine/lib.mjs';
import {basisQ, cross, dot, sub, times, unit} from './mboss_rig_math.mjs';
import {WAYS} from './build_player_beat.mjs';
import {SKINS} from './build_player_cine.mjs';

export const M = 'rlk:char/motion';
export const AV = '@e[type=minecraft:mannequin,tag=rlk_av,limit=1]';
const RIG = '@e[type=minecraft:item_display,tag=rlk_pm]';
const LEGS = ['right_leg', 'right_shin', 'left_leg', 'left_shin'];
// The clips. kind of weapon: draw = in the hand (drawn at once), keep = where it is, sheathe = the put-away (on the back from `attach`).
// out = the tick from which a held movement key ends the clip (a cut roots the walk until then: player/swing/tick); split = the legs run or
// fly on their own under it (a cut: only fly); blend = ticks from the pose before into the clip.
export const CLIPS = [
  {id: 1, name: 'physical_1', out: 8, split: true, weapon: 'draw', blend: 2}, {id: 2, name: 'physical_2', out: 8, split: true, weapon: 'draw', blend: 2},
  {id: 3, name: 'physical_3', out: 9, split: true, weapon: 'draw', blend: 2}, {id: 4, name: 'physical_4', out: 15, split: true, weapon: 'draw', blend: 2},
  {id: 5, name: 'guard', out: 11, split: true, weapon: 'draw', blend: 1}, {id: 6, name: 'guard_hit', out: 7, split: true, weapon: 'draw', blend: 1},
  {id: 7, name: 'flinch', out: 4, split: true, weapon: 'keep', blend: 2},
  {id: 8, name: 'dash', out: 4, weapon: 'keep', blend: 1}, {id: 9, name: 'dash_l', out: 6, weapon: 'keep', blend: 1}, {id: 10, name: 'dash_b', out: 6, weapon: 'keep', blend: 1},
  {id: 11, name: 'pparry', out: 7, weapon: 'draw', blend: 1}, {id: 12, name: 'pdodge', out: 14, weapon: 'draw', blend: 1},
  {id: 13, name: 'sheathe', out: 1, weapon: 'sheathe', blend: 3},
  // the beta skills (player/sk) and the knockdown (player/kd): tools/dev/plan/split/skills.md §4. They root the body (char/motion/control/lock,
  // set by their own functions). hold = the last pose stays until another clip; loop = from the last pose on to pose 1 (a number: to the pose after that tick)
  {id: 14, name: 'sk_ready', out: 14, split: true, weapon: 'draw', blend: 2},
  {id: 15, name: 'sk1', out: 26, weapon: 'draw', blend: 2}, {id: 16, name: 'sk1b', out: 24, weapon: 'draw', blend: 2},
  {id: 17, name: 'sk2', out: 25, weapon: 'draw', blend: 2}, {id: 18, name: 'sk2b', out: 26, weapon: 'draw', blend: 2},
  {id: 19, name: 'sk3', out: 27, weapon: 'draw', blend: 2}, {id: 20, name: 'sk3c', out: 54, weapon: 'draw', blend: 1},
  {id: 21, name: 'sk4', out: 24, weapon: 'draw', blend: 2}, {id: 22, name: 'sk4b', out: 18, weapon: 'draw', blend: 2},
  {id: 23, name: 'kd_fall', out: 999, weapon: 'draw', blend: 1, hold: true}, {id: 24, name: 'kd_lie', out: 999, weapon: 'draw', blend: 1, loop: true},
  {id: 25, name: 'kd_up', out: 34, weapon: 'draw', blend: 1}, {id: 26, name: 'kd_kip', out: 13, weapon: 'draw', blend: 1},
  // the burst skills: skills.md §10.3
  {id: 27, name: 'bu1', out: 36, weapon: 'draw', blend: 2}, {id: 28, name: 'bu2', out: 48, weapon: 'draw', blend: 2},
  {id: 29, name: 'bu3', out: 21, weapon: 'draw', blend: 1}, {id: 30, name: 'bu4', out: 84, weapon: 'draw', blend: 2},
  // the guard held and let go (player/def/hold_up, hold_off)
  {id: 31, name: 'guard_hold', out: 999, split: true, weapon: 'draw', blend: 1, loop: GUARD_IN}, {id: 32, name: 'guard_down', out: 3, split: true, weapon: 'draw', blend: 1}];
export const ATTACKS = ['physical_1', 'physical_2', 'physical_3', 'physical_4'];
// the crescent card of the trails: a resource-pack model already in 12-13c (one quad, both faces: a half ring of radius .5 b at scale 1
// round the model's centre, its apex to the model's -Z, its bright end to -X); drawn at full brightness
const TRAIL_MODEL = 'rlk:mboss/bf_kit/cres_cyan';
// turning round (115 degrees and more): from a run the other way, from standing, or already going that way (after a guard, a dodge or a skill); to the left, to the right
const TURNS = ['run_l', 'run_r', 'stand_l', 'stand_r', 'go_l', 'go_r'];
// the other turns, degrees a tick: a share of what is left, at least / at most, and how much faster than on the tick before
const EASE = {share: 45, min: 5, max: 40, gain: 18}, LEAN = [25, 8];     // the run leans into a turn from 25 degrees to go until 8
// A cut or a skill that goes another way than the body looks: the body turns into it (turn/cut). [ticks (over when it hits at the latest), the side
// about half a turn goes to: the one the motion itself starts to, 1 = to the right]
const TURN_IN = {physical_1: [2, -1], physical_2: [2, 1], physical_3: [3, 1], physical_4: [3, -1], sk1: [3, 1], sk1b: [3, 1], sk2: [3, -1], sk2b: [3, 1], sk3: [3, 1], sk3c: [3, 1],
  sk4: [3, 1], sk4b: [3, 1], bu1: [3, 1], bu2: [3, 1], bu3: [3, -1], bu4: [3, 1]};
const TURN_SHARE = {3: 45, 2: 62};     // % of what is left that is done with 3, 2 ticks left; the last tick does the rest
const DRAWN = 100, NEAR = 40;     // ticks the sword stays in the hand after the last action; blocks within which an enemy keeps it there

export function buildRuntime({fn, dpRoot, parts, uid, poseLine, nbt, transform, handSpark, backSpark, RIDE_Y, RIDER, beat}) {
  const src = build(), skills = buildSkills(), clips = {...src.clips, ...Object.fromEntries(['pparry', 'pdodge', ...Object.values(WAYS)].map(n => [n, beat[n]])), ...skills.clips}, flying = {}, W = 'weapon', warn = [];
  const HAIR = parts.filter(n => n.startsWith('hair')), UPPER = parts.filter(n => !LEGS.includes(n)), ONE = `scoreboard players set @s`;
  const has = `if entity ${uid('body')}`, none = `unless entity ${uid('body')}`;
  const gen = '# Generated by tools/build_player_runtime.mjs (@s = the player).';
  const hand = p => transform({...p, weapon_attach: 'hand'}), onBack = p => transform({...p, weapon_attach: 'back', sheath: BACK});
  const gone = (clip, t) => !!clip.gone && t >= clip.gone[0] && t <= clip.gone[1];     // a tick that shows nothing of her (skills.mjs)
  // the perfect dodge's other ways (forward, left, right) are frames of their own under the id of pdodge
  const FRAMES = CLIPS.flatMap(c => c.name === 'pdodge' ? [c, ...Object.values(WAYS).map(name => ({...c, name}))] : [c]);
  // "score is t -> that frame" lists; the last entry also takes everything past it
  const byTick = (score, list, target) => list.map((t, i) => `execute if score @s ${score} matches ${i === list.length - 1 ? t + '..' : t} run return run function ${target(t)}`);

  // ---- checks: no body part under the floor, no blade through the body (the poses are made by hand) ----
  for (const c of FRAMES) {
    const clip = clips[c.name];
    if (!clip) throw new Error(`avatar runtime: no clip ${c.name}`);
    if (clip.frames.length !== clip.length + 1) throw new Error(`avatar clip ${c.name}: ${clip.frames.length} frames for length ${clip.length}`);
    if (c.split && clip.upper?.length !== clip.length + 1) throw new Error(`avatar clip ${c.name}: no upper frames`);
    if (ATTACKS.includes(c.name)) {                                  // the cut that goes forward (its first ticks) and the one off the ground (until `out`)
      const {way, feet, go} = clip.step, fly = flying[c.name] = clip.fly(c.out);
      if (way[0] !== 0 || way.at(-1) !== 1 || way.some((x, i) => i && x < way[i - 1]) || way.length > c.out) throw new Error(`avatar clip ${c.name}: its way must rise from 0 to 1 before the tick a key ends it`);
      if (clip.far && way.length > feet) throw new Error(`avatar clip ${c.name}: the feet stand before the step is over`);
      for (const [f, at] of [...fly.upper.map(f => [f, 'off the ground']), ...(clip.far || []).flatMap((fr, k) => fr.map(f => [f, `going ${go[k + 1]} b`]))].map(([f, w]) => [f, `avatar clip ${c.name} ${w}, t${f.tick}`])) {
        const lo = lowest(f.pose), short = Math.max(0, ...Object.values(f.short || {}));
        if (lo.sword < -.03) throw new Error(`${at}: the sword is under the floor`);
        if (bladeInBody(f.pose) > .05) throw new Error(`${at}: the blade is inside the body`);
        if (f.short && lo.body < -.03) throw new Error(`${at}: ${lo.part} is ${(-lo.body).toFixed(3)} b under the floor`);
        if (short > .08) throw new Error(`${at}: a limb is ${short.toFixed(3)} b short`);
      }
    }
    if (beat[c.name]) continue;             // checked by build_player_beat.mjs
    if (clip.gone && (c.weapon !== 'draw' || c.split || clip.gone[0] <= Math.max(2, c.blend) || clip.gone[1] >= clip.length)) throw new Error(`avatar clip ${c.name}: ticks that show nothing need a whole clip with the sword in the hand round them`);
    clip.frames.forEach(({tick, pose}) => {
      if (gone(clip, tick)) return;
      const lo = lowest(pose), inBody = bladeInBody(pose), at = `avatar clip ${c.name} t${tick}`;
      if (lo.body < -.03) throw new Error(`${at}: ${lo.part} is ${(-lo.body).toFixed(3)} b under the floor`);
      if (c.weapon === 'draw' && lo.sword < -.03) throw new Error(`${at}: the sword is ${(-lo.sword).toFixed(3)} b under the floor`);
      if (c.weapon === 'draw' && inBody > .05) throw new Error(`${at}: the blade is ${inBody.toFixed(3)} b inside the body`);
    });
  }
  [...src.report, ...skills.report].forEach(l => warn.push(l));
  hairOfPlay({clips, defs: FRAMES, flying, L: src.locomotion, turns: src.turns});
  // the numbers the hand-written combat code uses are constants of load.mcfunction: they must be the clips'
  const load = fs.readFileSync(path.join(dpRoot, 'data/rlk/function/load.mcfunction'), 'utf8').split('\n');
  ATTACKS.forEach((n, i) => { for (const [k, v] of [['#atkH', clips[n].hit_ticks[0]], ['#atkG', clips[n].chain_tick]])
    if (!load.includes(`scoreboard players set ${k}${i + 1} tmp ${v}`)) throw new Error(`load.mcfunction needs the line "scoreboard players set ${k}${i + 1} tmp ${v}" (${n} in tools/player_motion/avatar/moves.mjs)`); });

  // the ids of the actions the body turns into, as score ranges
  const turnIn = Object.keys(TURN_IN).map(n => CLIPS.find(c => c.name === n).id).sort((a, b) => a - b).reduce((l, i) => (l.length && l.at(-1)[1] === i - 1 ? l.at(-1)[1] = i : l.push([i, i]), l), []).map(([a, b]) => `${a}..${b}`);
  for (const [n, [ticks]] of Object.entries(TURN_IN)) if (clips[n].hit_ticks?.length && ticks > clips[n].hit_ticks[0]) throw new Error(`avatar clip ${n}: it hits before the body has turned`);

  // ================================================== frames ==================================================
  // a frame of a clip: every part (or the upper body's); the weapon's line follows the clip's weapon kind
  const frame = (c, pose, tick, names) => {
    const h = hand(pose), b = c.weapon === 'draw' ? null : onBack(pose), lines = names.filter(n => n !== W).map(n => poseLine(n, h[n]));
    if (c.weapon === 'draw') lines.push(poseLine(W, h[W]));
    else if (c.weapon === 'sheathe') lines.push(poseLine(W, (tick >= clips[c.name].attach ? b : h)[W]));
    else lines.push(`execute unless score @s pmSheath matches 1 run ${poseLine(W, h[W])}`, `execute if score @s pmSheath matches 1 run ${poseLine(W, b[W])}`);
    return lines;
  };
  const legs = pose => { const v = hand(pose); return LEGS.map(n => poseLine(n, v[n])).join('\n'); };
  // the ticks that show nothing: every part shrinks to nothing on the first one, and on the last one it is put where she comes back, so that it grows
  // there. The body's round shadow goes too (invisible 1 s at a time: it comes back by itself if the clip is broken off).
  const unseen = (clip, t) => {
    const [a, b] = clip.gone, shrunk = i => { const v = hand(clip.frames[i].pose); return parts.map(n => poseLine(n, {...v[n], s: [0, 0, 0]})); };
    return [...(t === a || (b + 1 - t) % 20 === 0 ? [`effect give ${AV} minecraft:invisibility 1 0 true`] : []), ...(t === a ? shrunk(t) : t === b ? shrunk(t + 1) : ['# Generated by tools/build_player_runtime.mjs: she is not to be seen.'])];
  };
  for (const c of FRAMES) {
    const clip = clips[c.name], ticks = clip.frames.map(f => f.tick);
    // A display that gets a pose it already has replays its last move on the client (any write starts the interpolation again): a part that stands
    // still is not written. Not while the clip blends in (the first poses are aimed at from somewhere else), and not in a clip whose legs may go
    // over into the run at any tick (the poses of the two layers differ).
    // Whole as well: the first pose after the ticks that show nothing, and one that need not follow the pose before it (skills.mjs: gone, jump).
    const lines = clip.frames.map(({tick, pose}) => frame(c, pose, tick, parts));
    clip.frames.forEach(({tick}, i) => {
      if (gone(clip, tick)) return fn(`c/${c.name}/f/${tick}`, unseen(clip, tick).join('\n'));
      const whole = c.split || tick <= Math.max(2, c.blend) || tick === clip.gone?.[1] + 1 || tick === clip.jump?.[1];
      const new_ = whole ? lines[i] : lines[i].filter((l, k) => l !== lines[i - 1][k]);
      fn(`c/${c.name}/f/${tick}`, new_.length ? new_.join('\n') : '# Generated by tools/build_player_runtime.mjs: nothing moves on this tick.');
    });
    fn(`c/${c.name}/f`, [gen, ...byTick('pmTick', ticks, t => `${M}/c/${c.name}/f/${t}`)].join('\n'));
    if (!c.split) continue;
    const fly = flying[c.name], sheet = (kind, list, lines) => { list.forEach(f => fn(`c/${c.name}/${kind}/${f.tick}`, lines(f))); fn(`c/${c.name}/${kind}`, [gen, ...byTick('pmTick', list.map(f => f.tick), t => `${M}/c/${c.name}/${kind}/${t}`)].join('\n')); };
    sheet('u', fly ? fly.upper : clip.upper, f => frame(c, f.pose, f.tick, UPPER).join('\n'));
    if (!fly) continue;
    // a: the legs off the ground; m, l: the whole body of the cut's first ticks when it goes the full step or the long one (after them: f)
    sheet('a', fly.air, f => legs(f.pose));
    clip.far?.forEach((list, k) => sheet('ml'[k], list, f => frame(c, f.pose, f.tick, parts).join('\n')));
  }
  // the gait: standing (one pose every 4 ticks), running (12 ticks a cycle), in the air (12 ticks, the last pose held); _s = sword on the back
  const L = src.locomotion, all = (vals, d) => parts.map(n => poseLine(n, vals[n], d)).join('\n');
  // the elbow's inner angle of the sword arm (180 = straight): at least 120 while it stands, walks, turns or jumps (the user, 12-22)
  const elbow = p => { const g = frames(p), d = dot(rot(g.right_arm.q, [0, -1, 0]), rot(g.right_forearm.q, [0, -1, 0])); return 180 - Math.acos(Math.max(-1, Math.min(1, d))) * 180 / Math.PI; };
  for (const n of ['idle', 'walk', 'walk_l', 'walk_r', 'air', ...TURNS]) for (const f of L[n]?.frames || src.turns[n])
    if (elbow(f.pose) < 120) throw new Error(`avatar ${n} t${f.tick}: the sword arm is bent to ${elbow(f.pose).toFixed(0)} degrees (at least 120)`);
  // where one motion goes over into the next the sword must not roll round in the hand (both faces look alike, the blend between them does not)
  const roll = (p, r) => {
    const A = frames(p).weapon.q, B = frames(r).weapon.q, u = rot(A, [0, 1, 0]), v = rot(B, [0, 1, 0]), c = cross(u, v), s = Math.hypot(...c), t = Math.atan2(s, dot(u, v)), y = rot(B, [1, 0, 0]);
    let x = rot(A, [1, 0, 0]);
    if (s > 1e-6) { const k = times(c, 1 / s), kx = cross(k, x), kd = dot(k, x); x = x.map((e, i) => e * Math.cos(t) + kx[i] * Math.sin(t) + k[i] * kd * (1 - Math.cos(t))); }
    return Math.abs(Math.atan2(dot(cross(x, y), v), dot(x, y)) * 180 / Math.PI);
  };
  const seam = (what, p, r) => { if (roll(p, r) > 120) throw new Error(`avatar ${what}: the sword rolls ${roll(p, r).toFixed(0)} degrees in the hand between two motions`); };
  const stand = L.idle.frames[0].pose, run0 = L.walk.frames[0].pose;
  for (const c of FRAMES) if (c.weapon === 'draw' && !c.hold && !c.loop) seam(`${c.name} into the ready stance`, clips[c.name].frames.at(-1).pose, stand);
  const again = c => (c.loop === true ? 0 : c.loop);                  // the tick after whose pose a loop goes on
  for (const c of CLIPS) if (c.loop) seam(`${c.name} round`, clips[c.name].frames.at(-1).pose, clips[c.name].frames[again(c) + 1].pose);
  for (const c of CLIPS) for (const [to, a, b] of clips[c.name].into || [])
    clips[c.name].frames.filter(f => f.tick >= a && f.tick <= b).forEach(f => seam(`${c.name} t${f.tick} into ${to}`, f.pose, clips[to].frames[0].pose));
  for (const c of CLIPS) if (clips[c.name].jump) { const [a, to] = clips[c.name].jump, fr = clips[c.name].frames; fr.slice(a, to).forEach(f => seam(`${c.name} t${f.tick} on to its t${to}`, f.pose, fr[to].pose)); }
  for (const n of ['walk_l', 'walk_r', 'air']) { seam(`run into ${n}`, run0, L[n].frames[0].pose); seam(`${n} into run`, L[n].frames.at(-1).pose, run0); }
  for (const n of TURNS) { seam(`run into turn ${n}`, run0, src.turns[n][0].pose); seam(`turn ${n} into run`, src.turns[n].at(-1).pose, run0); }
  seam('ready stance into the run', stand, run0);
  for (const s of ['', '_s']) {
    const show = s ? onBack : hand, still = L['idle' + s].frames.filter(f => f.tick % 4 === 0 && f.tick < 40);
    still.forEach(f => fn(`l/idle${s}/${f.tick}`, all(show(f.pose), 4)));
    fn(`l/idle${s}`, [gen, `execute if score @s pmIdle matches ..-1 run return run function ${M}/l/idle_in${s}`, ...still.map(f => `execute if score @s pmIdle matches ${f.tick} run return run function ${M}/l/idle${s}/${f.tick}`)].join('\n'));
    // she has just stopped: over into the stance in INTO ticks, then its poses every 4 ticks as ever and the hair on every one
    L['idle_in' + s].frames.forEach(({tick: t, pose}) => {
      const v = show(pose), body = names => names.map(n => poseLine(n, v[n], t < INTO ? INTO - t : HAIR.includes(n) ? 1 : 4));
      fn(`l/idle_in${s}/${t}`, body(t < INTO || t % 4 === 0 ? parts : HAIR).join('\n'));
    });
    fn(`l/idle_in${s}`, [gen, ...[...Array(FALL).keys()].map(t => `execute if score @s pmIdle matches ${t - FALL} run return run function ${M}/l/idle_in${s}/${t}`)].join('\n'));
    for (const lean of ['', '_l', '_r']) {
      L['walk' + lean + s].frames.slice(0, 12).forEach(f => fn(`l/run${lean}${s}/${f.tick}`, all(show(f.pose), 1)));
      fn(`l/run${lean}${s}`, [gen, ...byTick('pmRunT', [...Array(12).keys()], t => `${M}/l/run${lean}${s}/${t}`)].join('\n'));
    }
    for (const n of TURNS) {
      const fr = src.turns[n + s];
      for (const f of fr) {
        const lo = lowest(f.pose), at = `avatar turn ${n}${s} t${f.tick}`, short = Math.max(0, ...Object.values(f.short));
        if (lo.body < -.03) throw new Error(`${at}: ${lo.part} is ${(-lo.body).toFixed(3)} b under the floor`);
        if (short > .06) throw new Error(`${at}: a limb is ${short.toFixed(3)} b short`);
        if (!s && (lo.sword < -.03 || bladeInBody(f.pose) > .05)) throw new Error(`${at}: the sword is under the floor or inside the body`);
        fn(`l/turn/${n}${s}/${f.tick}`, all(show(f.pose), 1));
      }
      fn(`l/turn/${n}${s}`, [gen, ...byTick('pmTurnT', fr.map(f => f.tick), t => `${M}/l/turn/${n}${s}/${t}`)].join('\n'));
    }
    L['air' + s].frames.forEach(f => fn(`l/air${s}/${f.tick}`, all(show(f.pose), 1)));
    fn(`l/air${s}`, [gen, ...byTick('pmAirT', L['air' + s].frames.map(f => f.tick), t => `${M}/l/air${s}/${t}`)].join('\n'));
  }
  // the legs alone, under a guard or a flinch: running (flat hips at the height the upper poses stand on) and in the air
  L.legs.frames.slice(0, 12).forEach(f => fn(`l/legs/${f.tick}`, legs(f.pose)));
  fn('l/legs', [gen, ...byTick('pmRunT', [...Array(12).keys()], t => `${M}/l/legs/${t}`)].join('\n'));
  // the steps of the held guard, half as fast: a foot that stands must reach the ground
  L.pace.frames.slice(0, PACE.len).forEach(f => {
    const lo = lowest(f.pose), short = Math.max(0, ...Object.values(f.short || {}));
    if (lo.body < -.03 || short > .03) throw new Error(`avatar pace t${f.tick}: ${lo.part} is at ${lo.body.toFixed(3)} b, a leg is ${short.toFixed(3)} b short`);
    fn(`l/pace/${f.tick}`, legs(f.pose));
  });
  fn('l/pace', [gen, ...byTick('pmPaceT', [...Array(PACE.len).keys()], t => `${M}/l/pace/${t}`)].join('\n'));
  L.air.frames.forEach(f => fn(`l/legs_air/${f.tick}`, legs({...f.pose, shift: clips.guard.upper[0].pose.shift, root: [0, 0, 0]})));
  fn('l/legs_air', [gen, ...byTick('pmAirT', L.air.frames.map(f => f.tick), t => `${M}/l/legs_air/${t}`)].join('\n'));

  // ================================================== life of the rig ==================================================
  const OBJ = ['pmMoveLock', 'pmVisible', 'pmClip', 'pmTick', 'pmLen', 'pmOut', 'pmLayer', 'pmShown', 'pmBlend', 'pmBlL', 'pmHs', 'pmWant', 'pmLoc', 'pmRunT', 'pmRunC', 'pmPaceT', 'pmIdle', 'pmAirT', 'pmAirN',
    'pmStall', 'pmLegY', 'pmLg', 'pmTrn', 'pmPX', 'pmPZ', 'pmYV', 'pmYaw', 'pmYawT', 'pmYawS', 'pmYOk', 'pmTurn', 'pmTurnT', 'pmLean', 'pmSheath', 'pmWAt', 'pmShT', 'pmHurtT', 'pmRed', 'pmArcK', 'pmArcT'];
  // objectives and storage of the packs before 12-22d (the clip runtime of rig characters, the stand-in rig of the mannequin characters)
  const OLD = ['pmActive', 'pmAtkPending', 'pmAtkStep', 'pmAtkKind', 'pmStrike', 'pmSecond', 'pmThird', 'pmChain', 'pmLockUntil', 'pmChar', 'pmSpeed', 'pmAcc', 'pmStep', 'pmRigChar', 'pmLocMode', 'pmWantMode',
    'pmDir', 'pmLocT', 'pmLocAcc', 'pmLocSpeed', 'pmPosValid', 'pmWeapon', 'pmWantW', 'pmLocS', 'pmShFx', 'pmWModel', 'plActive', 'plTick', 'plClip', 'plLen', 'dmKind', 'dmChar'];
  const oldGone = [...OLD.map(o => `scoreboard objectives remove ${o}`), 'data remove storage rlk:player_motion active', 'data remove storage rlk:player_motion loco', 'data remove storage rlk:cine av',
    'kill @e[tag=rlk_pl]', 'kill @e[tag=rlk_pl_basis]'];
  fn('init', ['# Generated by tools/build_player_runtime.mjs. Called by load (no executor): the objectives; the rig is built again on the next tick.',
    ...OBJ.map(o => `scoreboard objectives add ${o} dummy`), `execute as @a[tag=player] run function ${M}/stop`, `kill @e[tag=${RIDER}]`,
    '# what an older version of the pack left in the world', ...oldGone].join('\n'));
  fn('uninstall', ['# Generated by tools/build_player_runtime.mjs. From rlk:uninstall: the displays, the death driver\'s schedule, every objective.',
    `schedule clear ${M}/death/run`, `schedule clear ${M}/ride/late`, `kill @e[tag=${RIDER}]`, 'data remove storage rlk:pm face', ...oldGone,
    ...[...OBJ, 'pbGlow', 'pbTint', 'dmOn', 'dmT'].map(o => `scoreboard objectives remove ${o}`)].join('\n'));
  fn('stop', [gen, '# The rig goes and its state is that of a new avatar (the sword on the back). char/motion/tick builds it again while the player lives.',
    `function ${M}/release`, `${ONE} pmVisible 0`, `${ONE} pmShown -1`, `${ONE} pmLoc -1`, `${ONE} pmWant 0`, `${ONE} pmBlend 0`, `${ONE} pmBlL 0`, `${ONE} pmRunT 0`, `${ONE} pmRunC 0`,
    `${ONE} pmStall 0`, `${ONE} pmAirN 0`, `${ONE} pmAirT 0`, `${ONE} pmLegY 0`, `${ONE} pmTrn 0`, `${ONE} pmSheath 1`, `${ONE} pmWAt -1`, `${ONE} pmShT 0`, `${ONE} pmHurtT 0`, `${ONE} pmRed 0`, `${ONE} pmArcT 0`, `function ${M}/turn/off`,
    '# the glow of a perfect parry / dodge went with the displays (player/def/beat/end reaches online players only)', `${ONE} pbTint 0`, `${ONE} pbGlow 0`,
    `kill ${RIG}`, `kill ${uid('arc')}`].join('\n'));
  fn('cleanup', [gen, '# Any lifecycle change (another character, the view torn down, a death without the death scene): the rig goes if it stands.',
    'execute unless score @s pmVisible matches 1 run return 0', `function ${M}/stop`].join('\n'));
  fn('stand', [gen, '# From mboss/cam/still_in (@s = the held player), a few ticks before a cutscene hands back: the hidden rig stands in the first pose of the stance, which is the last',
    '# pose of the scene\'s figure (tools/player_motion/cine/clips.mjs). pmSheath has been set: 0 the sword is in the hand, 1 on the back.',
    `function ${M}/release`, `function ${M}/turn/off`, ...['pmTrn', 'pmWant', 'pmLoc', 'pmIdle', 'pmBlend', 'pmBlL', 'pmLegY', 'pmStall', 'pmAirN', 'pmAirT'].map(o => `${ONE} ${o} 0`),
    `${ONE} pmShown 3`, `${ONE} pmShT ${DRAWN}`, `function ${M}/loco/show`, `function ${M}/yaw`].join('\n'));
  const rest = onBack(L.idle_s.frames[0].pose);
  fn('spawn', [gen, '# The displays on the avatar; the pose of this moment is written right after.',
    `kill ${RIG}`, '# (the stand-in rig of a pack before 12-22d, saved with the world: it would ride the new avatar)', 'kill @e[tag=rlk_pl]', 'kill @e[tag=rlk_pl_basis]',
    '# a new player: the sword is on the back from the start', `execute unless score @s pmSheath matches 0.. run ${ONE} pmSheath 1`,
    `execute at ${AV} run function ${M}/spawn_at with storage rlk:chars cur`,
    ...SKINS.filter(s => s.hair).map(s => `execute if data storage rlk:chars cur{k:"${s.k}"} at ${AV} run function ${M}/hair/${s.k}`),
    `${ONE} pmVisible 1`, `${ONE} pmShown -1`, `${ONE} pmLoc -1`, `${ONE} pmWAt -1`, `${ONE} pmLegY 0`, `${ONE} pmTrn 0`, `${ONE} pmHurtT 0`, `${ONE} pmRed 0`, `function ${M}/turn/off`, `function ${M}/ride/on`].join('\n'));
  // the light on her body: the sky's and a lamp's, so that she stays readable in the night of the arena (by day it changes nothing). It is the light of the figure in the
  // cutscenes (tools/build_player_cine.mjs): the one takes the other's place without a cut. The same value
  // is given back after a glow: tint/sword, tint/show here, beat/untint and beat/wglow_off in tools/build_player_beat.mjs
  const LIT = '{sky:15,block:13}';
  const summon = (n, model) => `summon minecraft:item_display ~ ~${RIDE_Y} ~ {UUID:${uid.ints(n)},Tags:["rlk_view","rlk_pet","rlk_pm","${RIDER}","${LEGS.includes(n) ? 'rlk_pm_lo' : 'rlk_pm_up'}","rlk_pm_${n}"],` +
    `NoGravity:1b,Invulnerable:1b,billboard:"fixed",item_display:"none",interpolation_duration:1,teleport_duration:1,view_range:1.5f,width:0f,height:0f,shadow_radius:0f,brightness:${LIT},transformation:${nbt(rest[n])},` +
    `item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:player_motion/${model}"}}}`;
  fn('spawn_at', [gen, '# (macro k = the skin she wears, the folder of its part models: rlk:chars cur, char/load_cur)',
    ...parts.filter(n => !HAIR.includes(n)).map(n => (n === W ? summon(n, 'weapons/sword') : '$' + summon(n, '$(k)/' + n)))].join('\n'));
  for (const {k} of SKINS.filter(s => s.hair)) fn(`hair/${k}`, [gen, '# The ponytail of this skin: three more parts of the rig.', ...HAIR.map(n => summon(n, `${k}/${n}`))].join('\n'));

  // ================================================== every tick ==================================================
  fn('tick', [gen, '# The last line of player/tick: the avatar has moved and the actions of this tick are known.',
    '# (the death motion has the rig: char/motion/death/run)',
    'execute if score @s dmOn matches 1 run return 0',
    '# (on the stage of the skill screen the player is dead for all the others, the avatar is not: settings/room/sk/on)',
    `execute if score @s dead matches 1 unless entity @s[tag=rlk_shw] run return run function ${M}/cleanup`,
    '# no avatar: developer mode',
    `execute unless entity ${AV} run return run function ${M}/cleanup`,
    `execute ${none} run function ${M}/spawn`,
    'scoreboard players set #pmHold tmp 0',
    `function ${M}/observe`, `function ${M}/sheath/tick`, `function ${M}/turn/tick`,
    'scoreboard players operation #pmC tmp = @s pmClip',
    `execute if score #pmC tmp matches 1.. run function ${M}/clip/tick`, `execute if score #pmC tmp matches 0 run function ${M}/loco/tick`,
    `function ${M}/yaw`,
    `execute if score @s pmArcT matches 1.. run function ${M}/arc/tick`, `execute if score @s pmClip matches 1..4 run function ${M}/arc/cue`,
    `execute if score @s pmHurtT matches 1.. run function ${M}/hurt/tick`,
    `schedule function ${M}/ride/late 1t`].join('\n'));
  fn('observe', [gen, '# What the legs should do (pmWant) and the run\'s phase. #inAct / #f / #s / #lk / #vJmp view come from view/move, which ran before.',
    `execute store success score #pmG tmp as ${AV} if predicate rlk:on_ground`,
    'execute if score #pmG tmp matches 1 run scoreboard players set @s pmAirN 0',
    'execute unless score #pmG tmp matches 1 run scoreboard players add @s pmAirN 1',
    '# a jump is in the air at once; a step or a ledge (under 6 ticks off the ground) is not',
    'execute if score #vJmp view matches 1 run scoreboard players set @s pmAirN 6',
    'execute if score #vJmp view matches 1 run scoreboard players set @s pmAirT -1',
    'scoreboard players set #vJmp view 0',
    `${ONE} pmWant 0`,
    'scoreboard players set #pmLY tmp 0', 'scoreboard players set #pmRev tmp 0',
    `execute if score #inAct view matches 1 run function ${M}/observe_run`,
    `execute unless score #inAct view matches 1 run scoreboard players set @s pmStall 0`,
    'execute if score @s pmAirN matches 6.. run scoreboard players set @s pmWant 3',
    '# the legs\' turn: at most 30 degrees a tick',
    `execute unless score @s pmLegY = #pmLY tmp run function ${M}/leg_turn`].join('\n'));
  fn('observe_run', [gen, '# A movement key is held: the avatar runs, unless a wall holds it (under 3 cm a tick for 4 ticks).',
    `${ONE} pmWant 1`,
    '# a cut goes by itself and the walk waits for its end (view/move): that is not a wall',
    `execute if score @s swHold matches 1 run return run ${ONE} pmStall 0`,
    '# the way since the last tick, blocks x 1000 (max + 3/8 min of the two axes); more than a block is a teleport',
    'scoreboard players operation #pmDX tmp = #ax view', 'scoreboard players operation #pmDX tmp -= @s pmPX', 'scoreboard players operation #pmDZ tmp = #az view', 'scoreboard players operation #pmDZ tmp -= @s pmPZ',
    'scoreboard players operation @s pmPX = #ax view', 'scoreboard players operation @s pmPZ = #az view',
    'execute if score #pmDX tmp matches ..-1 run scoreboard players operation #pmDX tmp *= #neg1 tmp', 'execute if score #pmDZ tmp matches ..-1 run scoreboard players operation #pmDZ tmp *= #neg1 tmp',
    'execute if score #pmDX tmp < #pmDZ tmp run scoreboard players operation #pmDX tmp >< #pmDZ tmp',
    'scoreboard players set #pmK tmp 3', 'scoreboard players operation #pmDZ tmp *= #pmK tmp', 'scoreboard players set #pmK tmp 8', 'scoreboard players operation #pmDZ tmp /= #pmK tmp',
    'scoreboard players operation #pmDX tmp += #pmDZ tmp',
    'execute if score #pmDX tmp matches 1000.. run scoreboard players set #pmDX tmp 0',
    'execute if score #pmDX tmp matches 30.. run scoreboard players set @s pmStall 0', 'execute unless score #pmDX tmp matches 30.. run scoreboard players add @s pmStall 1',
    'execute if score @s pmStall matches 4.. run scoreboard players set @s pmWant 0',
    '# locked on the aim (a guard): the body looks there and the legs turn toward the way they go; backward = the cycle reversed',
    `execute if score #lk view matches 1 run function ${M}/strafe`,
    '# the phase: one frame a tick at walking speed (and on the first ticks, before the avatar moves), slower when it is slowed: 0.2 b a frame',
    `execute if score #gdV view matches ..60 run return run function ${M}/pace`,
    'scoreboard players set #pmSt tmp 1',
    `execute if score #pmDX tmp matches 30..189 run function ${M}/run_slow`,
    'execute if score #pmRev tmp matches 1 run scoreboard players operation #pmSt tmp *= #neg1 tmp',
    'scoreboard players operation @s pmRunT += #pmSt tmp',
    'execute if score @s pmRunT matches 12.. run scoreboard players remove @s pmRunT 12', 'execute if score @s pmRunT matches ..-1 run scoreboard players add @s pmRunT 12'].join('\n'));
  fn('run_slow', [gen, 'scoreboard players set #pmSt tmp 0', 'scoreboard players operation @s pmRunC += #pmDX tmp',
    'execute if score @s pmRunC matches 200.. run scoreboard players set #pmSt tmp 1', 'execute if score @s pmRunC matches 200.. run scoreboard players remove @s pmRunC 200'].join('\n'));
  fn('pace', [gen, `# F is held (#gdV view, the speed in %: player/def/hold): half the speed, steps of their own (l/pace, ${PACE.len} ticks a cycle), one frame a tick. The run's phase goes along, the same foot ahead, so that`,
    '# each goes on from the other.',
    'scoreboard players set #pmK tmp 12', `scoreboard players set #pmN tmp ${PACE.len}`,
    'execute unless score @s pmShown matches 4 run scoreboard players operation @s pmPaceT = @s pmRunT', 'execute unless score @s pmShown matches 4 run scoreboard players operation @s pmPaceT *= #pmN tmp',
    'execute unless score @s pmShown matches 4 run scoreboard players operation @s pmPaceT /= #pmK tmp',
    'execute if score #pmRev tmp matches 0 run scoreboard players add @s pmPaceT 1', 'execute if score #pmRev tmp matches 1 run scoreboard players remove @s pmPaceT 1',
    'scoreboard players operation @s pmPaceT %= #pmN tmp',
    'scoreboard players operation @s pmRunT = @s pmPaceT', 'scoreboard players operation @s pmRunT *= #pmK tmp', 'scoreboard players operation @s pmRunT /= #pmN tmp'].join('\n'));
  fn('strafe', [gen, '# #f forward (1) / back (-1), #s left (1) / right (-1): the legs\' turn and whether they step backward.',
    ...[[1, 1, -45, 0], [0, 1, -60, 0], [-1, 1, 45, 1], [-1, 0, 0, 1], [-1, -1, -45, 1], [0, -1, 60, 0], [1, -1, 45, 0]].flatMap(([f, s, y, rev]) => {
      const cond = `execute if score #f view matches ${f} if score #s view matches ${s} run`;
      return [...(y ? [`${cond} scoreboard players set #pmLY tmp ${y}`] : []), ...(rev ? [`${cond} scoreboard players set #pmRev tmp 1`] : [])]; })].join('\n'));
  fn('leg_turn', [gen, 'scoreboard players operation #pmK tmp = #pmLY tmp', 'scoreboard players operation #pmK tmp -= @s pmLegY',
    'execute if score #pmK tmp matches 31.. run scoreboard players set #pmK tmp 30', 'execute if score #pmK tmp matches ..-31 run scoreboard players set #pmK tmp -30',
    'scoreboard players operation @s pmLegY += #pmK tmp'].join('\n'));
  // ---- turning ----
  // The avatar looks where it goes on the tick of the key (view/turn: the dodge, the next cut and the guard start from there); what is
  // seen turns after it. pmYaw is the rig's own yaw from the first step of a walk until it stands and has turned, or is locked on the aim.
  const norm = v => [`scoreboard players add ${v} 18000`, `scoreboard players operation ${v} %= #pmN tmp`, `scoreboard players remove ${v} 18000`];
  const left = '1,3,5'.split(',').map(Number), right = left.map(x => x + 1), FR = TURN.yaw, TURN_MAX = 50, share = i => Math.round(1000 * (FR[i] - (FR[i - 1] ?? 0)) / (1 - (FR[i - 1] ?? 0)));
  fn('turn/off', [gen, '# The rig looks where the avatar looks (yaw).', ...['pmYV', 'pmYawS', 'pmYOk', 'pmTurn', 'pmLean'].map(o => `${ONE} ${o} 0`)].join('\n'));
  fn('turn/tick', [gen, '# The rig\'s own yaw while it walks (view/turn sets pmYV and leaves the way in #wy view).',
    '# a cut, a skill: the body turns into it. On the tick on which a held key goes on walking (#vWk view: view/move) the run\'s own turn takes over',
    ...turnIn.map(r => `execute if score @s pmClip matches ${r} unless score #vWk view matches 1 run return run function ${M}/turn/cut`),
    '# locked on the aim, or a perfect parry / dodge: the avatar\'s look',
    `execute if score #lk view matches 1 run return run function ${M}/turn/off`, `execute if score @s pmClip matches 11..12 run return run function ${M}/turn/off`,
    'execute unless score @s pmYV matches 1 run return 0',
    'scoreboard players set #pmN tmp 36000',
    'execute if score #inAct view matches 1 run scoreboard players operation @s pmYawT = #wy view',
    '# what is left to turn, -18000..17999 (+ = to the right)',
    'scoreboard players operation #pmR tmp = @s pmYawT', 'scoreboard players operation #pmR tmp -= @s pmYaw', ...norm('#pmR tmp'),
    `execute if score @s pmClip matches 1.. run ${ONE} pmTurn 0`, `execute if score @s pmWant matches 3 run ${ONE} pmTurn 0`,
    `execute if score @s pmTurn matches 0 if score #inAct view matches 1 if score @s pmWant matches 1 if score @s pmClip matches 0 unless score #pmR tmp matches -11499..11499 run function ${M}/turn/start`,
    `execute if score @s pmTurn matches 1.. run function ${M}/turn/step`, `execute if score @s pmTurn matches 0 run function ${M}/turn/ease`,
    'scoreboard players operation @s pmYawS = #pmS tmp', 'scoreboard players operation @s pmYaw += #pmS tmp', ...norm('@s pmYaw'), 'scoreboard players operation #pmR tmp -= #pmS tmp',
    `function ${M}/turn/lean`,
    '# the key is up but 30 degrees and more are left: the feet go on stepping until it has turned',
    `execute if score @s pmWant matches 0 unless score #pmR tmp matches -2999..2999 run function ${M}/turn/feet`,
    '# it stands and has turned: the avatar\'s look again',
    `execute unless score #inAct view matches 1 if score #pmR tmp matches 0 if score @s pmTurn matches 0 run function ${M}/turn/off`].join('\n'));
  fn('turn/cut_on', [gen, '# A cut or a skill begins (clip/begin): the avatar looks its way already (combat/face); the body that is seen turns there from where it looks now.',
    `${ONE} pmTurn 0`, `${ONE} pmLean 0`, `${ONE} pmYawS 0`,
    `execute store result score @s pmYaw run data get entity ${uid('body')} Rotation[0] 100`, `function ${M}/turn/left`,
    '# under 15 degrees: at once', `execute if score #pmR tmp matches -1499..1499 run return run function ${M}/turn/off`,
    `${ONE} pmYV 1`, `${ONE} pmYOk 0`, '# in 2 or 3 ticks; about half a turn goes to the side the motion starts to (#pmTs tmp: 1 to the right, -1 to the left)', `${ONE} pmTrn 3`, 'scoreboard players set #pmTs tmp 1',
    ...Object.entries(TURN_IN).flatMap(([n, [ticks, side]]) => { const id = CLIPS.find(c => c.name === n).id; return [...(ticks === 3 ? [] : [`execute if score @s pmClip matches ${id} run ${ONE} pmTrn ${ticks}`]), ...(side > 0 ? [] : [`execute if score @s pmClip matches ${id} run scoreboard players set #pmTs tmp -1`])]; }),
    'execute if score #pmR tmp matches -13999..13999 run scoreboard players set #pmTs tmp 0'].join('\n'));
  fn('turn/left', [gen, '# What is left to turn until the rig looks where the avatar looks: #pmR tmp, degrees x 100, -18000..17999 (+ = to the right).', 'scoreboard players set #pmN tmp 36000',
    `execute store result score #pmR tmp run data get entity ${AV} Rotation[0] 100`, 'scoreboard players operation #pmR tmp -= @s pmYaw', ...norm('#pmR tmp')].join('\n'));
  fn('turn/cut', [gen, '# A tick of the turn into a cut or a skill; after it the rig looks where the avatar looks.',
    `execute unless score @s pmTrn matches 1.. run return run function ${M}/turn/off`, `function ${M}/turn/left`,
    'execute if score #pmTs tmp matches 1 if score #pmR tmp matches ..-1 run scoreboard players add #pmR tmp 36000', 'execute if score #pmTs tmp matches -1 if score #pmR tmp matches 1.. run scoreboard players remove #pmR tmp 36000', 'scoreboard players set #pmTs tmp 0',
    'scoreboard players set #pmK tmp 100', ...Object.entries(TURN_SHARE).map(([n, share]) => `execute if score @s pmTrn matches ${n} run scoreboard players set #pmK tmp ${share}`),
    'scoreboard players operation #pmS tmp = #pmR tmp', 'scoreboard players operation #pmS tmp *= #pmK tmp', 'scoreboard players operation #pmS tmp /= #100 tmp',
    'scoreboard players operation @s pmYawS = #pmS tmp', 'scoreboard players operation @s pmYaw += #pmS tmp', ...norm('@s pmYaw'), 'scoreboard players remove @s pmTrn 1'].join('\n'));
  fn('turn/feet', [gen, '# No key, still turning: the run\'s next frame (turning round has its own: turn/show).', `${ONE} pmWant 1`, 'execute if score @s pmTurn matches 1.. run return 0',
    'scoreboard players add @s pmRunT 1', `execute if score @s pmRunT matches 12.. run ${ONE} pmRunT 0`].join('\n'));
  fn('turn/ease', [gen, `# A share of what is left (${EASE.share} %), ${EASE.min}..${EASE.max} degrees, at most ${EASE.gain} faster than on the tick before: it starts and ends softly.`,
    'scoreboard players operation #pmA tmp = #pmR tmp', 'execute if score #pmA tmp matches ..-1 run scoreboard players operation #pmA tmp *= #neg1 tmp',
    'scoreboard players operation #pmS tmp = #pmA tmp', `scoreboard players set #pmK tmp ${EASE.share}`, 'scoreboard players operation #pmS tmp *= #pmK tmp', 'scoreboard players operation #pmS tmp /= #100 tmp',
    `execute if score #pmS tmp matches ..${EASE.min * 100 - 1} run scoreboard players set #pmS tmp ${EASE.min * 100}`, `execute if score #pmS tmp matches ${EASE.max * 100 + 1}.. run scoreboard players set #pmS tmp ${EASE.max * 100}`,
    `scoreboard players set #pmK tmp ${EASE.gain * 100}`,
    'execute if score #pmR tmp matches 1.. if score @s pmYawS matches 1.. run scoreboard players operation #pmK tmp += @s pmYawS', 'execute if score #pmR tmp matches ..-1 if score @s pmYawS matches ..-1 run scoreboard players operation #pmK tmp -= @s pmYawS',
    'scoreboard players operation #pmS tmp < #pmK tmp', 'scoreboard players operation #pmS tmp < #pmA tmp',
    'execute if score #pmR tmp matches ..-1 run scoreboard players operation #pmS tmp *= #neg1 tmp'].join('\n'));
  fn('turn/start', [gen, '# The other way: a motion of its own (l/turn). #tnK view (view/move): 1 it ran the other way, 2 it stood, 3 it already goes that way.',
    '# The shorter way round; near half a turn the foot that is ahead decides, because the outer foot of the turn is set down in front (standing: the left one is).',
    '# A body that already turns to one side goes on to that side.',
    'scoreboard players set #pmK tmp 2', 'execute if score #pmR tmp matches ..-1 run scoreboard players set #pmK tmp 1',
    'execute unless score #pmR tmp matches -14999..14999 run scoreboard players set #pmK tmp 2',
    ...['0..2', '9..11'].map(m => `execute unless score #pmR tmp matches -14999..14999 unless score #tnK view matches 2 if score @s pmRunT matches ${m} run scoreboard players set #pmK tmp 1`),
    ...[['..-1000', 1], ['1000..', 2]].map(([m, k]) => `execute unless score #pmR tmp matches -14999..14999 if score @s pmYawS matches ${m} run scoreboard players set #pmK tmp ${k}`),
    'scoreboard players operation @s pmTurn = #tnK view', 'scoreboard players operation @s pmTurn += @s pmTurn', 'scoreboard players remove @s pmTurn 2', 'scoreboard players operation @s pmTurn += #pmK tmp',
    `${ONE} pmTurnT -1`, '# it already turns that way: the slow first tick is left out',
    `execute if score #pmK tmp matches 1 if score @s pmYawS matches ..-1500 run ${ONE} pmTurnT 0`, `execute if score #pmK tmp matches 2 if score @s pmYawS matches 1500.. run ${ONE} pmTurnT 0`,
    `execute if score @s pmBlend matches ..1 run ${ONE} pmBlend 2`].join('\n'));
  fn('turn/step', [gen, `# The turn of this tick: ${FR.map(x => Math.round(x * 100)).join(', ')} % of it are done by tick 0, 1, ... The feet of l/turn are placed for that.`,
    'scoreboard players add @s pmTurnT 1',
    '# the way round that was chosen (what is left is near half a turn only on its first ticks); the key went back: the rest is an ordinary turn',
    ...[[left, '16500..', 'remove', '1000..'], [right, '..-16500', 'add', '..-1000']].flatMap(([ids, far, op, back]) => ids.flatMap(i => [
      `execute if score @s pmTurn matches ${i} if score @s pmTurnT matches 0 if score #pmR tmp matches ${far.replace('16500', '14000')} run scoreboard players ${op} #pmR tmp 36000`,
      `execute if score @s pmTurn matches ${i} if score @s pmTurnT matches 1 if score #pmR tmp matches ${far} run scoreboard players ${op} #pmR tmp 36000`,
      `execute if score @s pmTurn matches ${i} if score #pmR tmp matches ${back} run return run ${ONE} pmTurn 0`])),
    'scoreboard players set #pmK tmp 1000', ...FR.slice(0, -1).map((_, i) => `execute if score @s pmTurnT matches ${i} run scoreboard players set #pmK tmp ${share(i)}`),
    'scoreboard players operation #pmS tmp = #pmR tmp', 'scoreboard players operation #pmS tmp *= #pmK tmp', 'scoreboard players operation #pmS tmp /= #1000 tmp',
    '# another key while it turns: never faster than the motion itself is',
    `execute if score #pmS tmp matches ${TURN_MAX * 100 + 1}.. run scoreboard players set #pmS tmp ${TURN_MAX * 100}`, `execute if score #pmS tmp matches ..-${TURN_MAX * 100 + 1} run scoreboard players set #pmS tmp -${TURN_MAX * 100}`,
    `execute if score @s pmTurnT matches ${FR.length - 1}.. run ${ONE} pmTurn 0`].join('\n'));
  fn('turn/lean', [gen, `# The run leans into a turn from ${LEAN[0]} degrees to go until ${LEAN[1]} (loco/show); 3 ticks from one to the other.`, 'scoreboard players operation #pmK tmp = @s pmLean',
    `execute if score @s pmLean matches 0 if score #pmR tmp matches ${LEAN[0] * 100}.. run ${ONE} pmLean 1`, `execute if score @s pmLean matches 0 if score #pmR tmp matches ..-${LEAN[0] * 100} run ${ONE} pmLean -1`,
    `execute if score @s pmLean matches 1 if score #pmR tmp matches ..${LEAN[1] * 100} run ${ONE} pmLean 0`, `execute if score @s pmLean matches -1 if score #pmR tmp matches -${LEAN[1] * 100}.. run ${ONE} pmLean 0`,
    `execute unless score #inAct view matches 1 run ${ONE} pmLean 0`,
    `execute unless score @s pmLean = #pmK tmp if score @s pmTurn matches 0 if score @s pmLoc matches 1 if score @s pmBlend matches ..2 run ${ONE} pmBlend 3`].join('\n'));
  fn('turn/show', [gen, `# Ticks 0..${TURN.poses - 1} of turning round. The run goes on from the foot that lands on tick ${TURN.land}.`,
    ...TURNS.flatMap((n, i) => [`execute if score @s pmTurn matches ${i + 1} unless score @s pmSheath matches 1 run function ${M}/l/turn/${n}`, `execute if score @s pmTurn matches ${i + 1} if score @s pmSheath matches 1 run function ${M}/l/turn/${n}_s`]),
    'scoreboard players operation @s pmRunT = @s pmTurnT', `scoreboard players add @s pmRunT ${12 - TURN.land}`, ...left.map(i => `execute if score @s pmTurn matches ${i} run scoreboard players add @s pmRunT 6`),
    'scoreboard players set #pmK tmp 12', 'scoreboard players operation @s pmRunT %= #pmK tmp'].join('\n'));
  fn('yaw_own', [gen, '# The rig\'s own yaw (turn/tick), and the legs\' turn under it. Nothing to write while neither changes.',
    'execute if score @s pmYawS matches 0 if score @s pmLegY matches 0 if score @s pmYOk matches 1 run return 0', `${ONE} pmYOk 0`, `execute if score @s pmLegY matches 0 run ${ONE} pmYOk 1`,
    'execute store result storage rlk:pm yaw.u double 0.01 run scoreboard players get @s pmYaw',
    'scoreboard players operation #pmK tmp = @s pmLegY', 'scoreboard players operation #pmK tmp *= #100 tmp', 'scoreboard players operation #pmK tmp += @s pmYaw',
    'execute store result storage rlk:pm yaw.l double 0.01 run scoreboard players get #pmK tmp', `function ${M}/yaw_go with storage rlk:pm yaw`].join('\n'));
  fn('yaw_go', ['# Generated by tools/build_player_runtime.mjs (macro u, l: the yaw of the upper body and of the legs).',
    '$execute as @e[type=minecraft:item_display,tag=rlk_pm_up] run rotate @s $(u) 0', '$execute as @e[type=minecraft:item_display,tag=rlk_pm_lo] run rotate @s $(l) 0'].join('\n'));
  fn('yaw', [gen, '# The rig looks where the avatar looks (while it walks: turn/tick); the legs may be turned under it (strafing).',
    `execute if score @s pmYV matches 1 run return run function ${M}/yaw_own`,
    `execute rotated as ${AV} rotated ~ 0 as @e[type=minecraft:item_display,tag=rlk_pm_up] run rotate @s ~ 0`,
    ...[...Array(9).keys()].map(i => 15 * (i - 4)).map(y => `execute if score @s pmLegY matches ${y} rotated as ${AV} rotated ~${y || ''} 0 as @e[type=minecraft:item_display,tag=rlk_pm_lo] run rotate @s ~ 0`)].join('\n'));
  fn('blend', [gen, '# The poses of this tick are reached in pmBlend ticks instead of one (the later write of a tick wins; it is one packet).',
    ...[2, 3, 4, 5].map(d => `execute if score @s pmBlend matches ${d} as ${RIG} run data merge entity @s {interpolation_duration:${d}}`),
    'scoreboard players remove @s pmBlend 1'].join('\n'));
  fn('blend_legs', [gen, '# The legs alone take 2 ticks (a cut that starts out of the run or leaves the ground).', `${ONE} pmBlL 0`,
    'execute as @e[type=minecraft:item_display,tag=rlk_pm_lo] run data merge entity @s {interpolation_duration:2}'].join('\n'));
  fn('after', [gen, '# After a pose: the blend, and the sword when it changed hands (it jumps, it does not fly).',
    `execute if score @s pmBlend matches 2.. run function ${M}/blend`,
    `execute if score @s pmBlL matches 1.. run function ${M}/blend_legs`,
    `execute unless score @s pmWAt = @s pmSheath run function ${M}/sheath/snap`].join('\n'));

  // ---- the gait ----
  fn('loco/tick', [gen, `execute unless score @s pmLoc = @s pmWant run return run function ${M}/loco/enter`,
    `execute if score @s pmLoc matches 1 run return run function ${M}/loco/show`,
    `execute if score @s pmLoc matches 3 if score @s pmAirT matches 12.. run return 0`,
    `execute if score @s pmLoc matches 3 run scoreboard players add @s pmAirT 1`,
    `execute if score @s pmLoc matches 3 run return run function ${M}/loco/show`,
    'scoreboard players add @s pmIdle 1', `execute if score @s pmIdle matches ..-1 run return run function ${M}/loco/show`, 'execute if score @s pmIdle matches 40.. run scoreboard players set @s pmIdle 0',
    '# standing: a pose every 4 ticks', 'scoreboard players set #pmK tmp 4', 'scoreboard players operation #pmI tmp = @s pmIdle', 'scoreboard players operation #pmI tmp %= #pmK tmp',
    `execute if score #pmI tmp matches 0 run function ${M}/loco/show`].join('\n'));
  fn('loco/enter', [gen, '# The gait changes, or takes over from a clip: 5 ticks into the stance, 3 into the run, 2 into the air.',
    '# (a fall that did not begin with a jump starts at the top of the jump)',
    'execute if score @s pmWant matches 3 unless score @s pmLoc matches 3 unless score @s pmAirT matches ..-1 if score @s pmShown matches 3 run scoreboard players set @s pmAirT 5',
    'execute if score @s pmWant matches 3 run scoreboard players add @s pmAirT 1',
    'execute if score @s pmWant matches 3 if score @s pmAirT matches 13.. run scoreboard players set @s pmAirT 12',
    'execute if score @s pmWant matches 0 run scoreboard players set @s pmIdle 0',
    '# out of the gait: her hair still swings. (A clip ends in the stance, the hair at rest)', `execute if score @s pmWant matches 0 if score @s pmShown matches 3 run scoreboard players set @s pmIdle ${-FALL}`,
    'execute if score @s pmWant matches 0 if score @s pmBlend matches ..5 run scoreboard players set @s pmBlend 5',
    'execute if score @s pmWant matches 1 if score @s pmTurn matches 0 if score @s pmBlend matches ..3 run scoreboard players set @s pmBlend 3',
    'execute if score @s pmWant matches 3 if score @s pmBlend matches ..2 run scoreboard players set @s pmBlend 2',
    `scoreboard players operation @s pmLoc = @s pmWant`, `${ONE} pmShown 3`, `function ${M}/loco/show`,
    '# standing: the next pose comes 4 ticks later with a length of its own', 'execute if score @s pmLoc matches 0 run scoreboard players set @s pmBlend 0'].join('\n'));
  fn('loco/show', [gen,
    ...[['0', 'idle'], ['3', 'air']].flatMap(([m, n]) => [`execute if score @s pmLoc matches ${m} unless score @s pmSheath matches 1 run function ${M}/l/${n}`, `execute if score @s pmLoc matches ${m} if score @s pmSheath matches 1 run function ${M}/l/${n}_s`]),
    `execute if score @s pmLoc matches 1 run function ${M}/loco/run`, `function ${M}/after`].join('\n'));
  fn('loco/run', [gen, '# turning round has poses of its own; else the run, leaning into a turn',
    `execute if score @s pmTurn matches 1.. if score @s pmTurnT matches ..${TURN.poses - 1} run return run function ${M}/turn/show`,
    ...[['-1', '_l'], ['1', '_r']].flatMap(([m, n]) => [`execute if score @s pmLean matches ${m} unless score @s pmSheath matches 1 run return run function ${M}/l/run${n}`, `execute if score @s pmLean matches ${m} run return run function ${M}/l/run${n}_s`]),
    `execute unless score @s pmSheath matches 1 run return run function ${M}/l/run`, `function ${M}/l/run_s`].join('\n'));

  // ---- clips ----
  fn('clip/tick', [gen,
    '# hit stop: the clip is held',
    'execute if score @s pmHs matches 1.. run scoreboard players set #pmHold tmp 1',
    'execute if score #pmHold tmp matches 1 run scoreboard players remove @s pmHs 1',
    'execute if score #pmHold tmp matches 1 run return 0',
    ...CLIPS.filter(c => c.hold).map(c => `execute if score @s pmClip matches ${c.id} if score @s pmTick >= @s pmLen run return 0`),
    ...CLIPS.filter(c => c.loop).map(c => `execute if score @s pmClip matches ${c.id} if score @s pmTick >= @s pmLen run ${ONE} pmTick ${again(c)}`),
    'scoreboard players add @s pmTick 1',
    `execute if score @s pmTick > @s pmLen run return run function ${M}/finish`,
    '# the recovery gives way to a held movement key (or a jump)',
    `execute if score @s pmTick >= @s pmOut unless score @s pmWant matches 0 run return run function ${M}/finish`,
    `function ${M}/clip/show`].join('\n'));
  fn('clip/show', [gen, '# The pose of this tick: the whole body, or the upper body over legs that run (1; not in a cut), fly (2) or go the short steps of the held guard (4). A change between them blends over 2 ticks.',
    'scoreboard players set #pmL tmp 0',
    'execute if score @s pmLayer matches 1 if score @s pmWant matches 1 unless score @s pmClip matches 1..4 run scoreboard players set #pmL tmp 1',
    'execute if score @s pmLayer matches 1 if score @s pmWant matches 3 run scoreboard players set #pmL tmp 2',
    'execute if score #pmL tmp matches 1 if score #gdV view matches ..60 run scoreboard players set #pmL tmp 4',
    '# inside a cut the upper body is the same over both: only the legs blend, and the sword is at its pose on every tick',
    'execute unless score @s pmShown = #pmL tmp if score @s pmClip matches 1..4 if score @s pmTick matches 1.. run scoreboard players set @s pmBlL 2',
    'execute unless score @s pmShown = #pmL tmp if score @s pmClip matches 1..4 unless score @s pmTick matches 1.. if score @s pmBlend matches ..1 run scoreboard players set @s pmBlend 2',
    'execute unless score @s pmShown = #pmL tmp unless score @s pmClip matches 1..4 if score @s pmBlend matches ..1 run scoreboard players set @s pmBlend 2',
    'scoreboard players operation @s pmShown = #pmL tmp',
    `${ONE} pmLoc -1`,
    '# the put-away: the sword is on the back from its tick',
    `execute if score @s pmClip matches 13 if score @s pmTick matches ${clips.sheathe.attach} run function ${M}/sheath/on_back`,
    `execute if score #pmL tmp matches 0 run function ${M}/clip/whole`,
    `execute if score #pmL tmp matches 1.. run function ${M}/clip/upper`,
    'execute if score #pmL tmp matches 2 if score @s pmAirT matches ..11 run scoreboard players add @s pmAirT 1',
    '# a cut turns the hips: off the ground its legs go round with it (a)',
    `execute if score @s pmClip matches 1..4 if score #pmL tmp matches 1.. run function ${M}/clip/steps`,
    `execute unless score @s pmClip matches 1..4 if score #pmL tmp matches 1 run function ${M}/l/legs`,
    `execute unless score @s pmClip matches 1..4 if score #pmL tmp matches 2 run function ${M}/l/legs_air`, `execute if score #pmL tmp matches 4 run function ${M}/l/pace`,
    `function ${M}/after`].join('\n'));
  fn('clip/whole', [gen, '# a cut that goes the full step (m) or the long one (l): its first ticks',
    ...CLIPS.filter(c => clips[c.name].far).flatMap(c => ['m', 'l'].map((k, i) => `execute if score @s pmClip matches ${c.id} if score @s pmLg matches ${i + 2} if score @s pmTick matches ..${clips[c.name].step.feet - 1} run return run function ${M}/c/${c.name}/${k}`)),
    '# the perfect dodge: the way it goes (player/dodge/way)', ...Object.entries(WAYS).map(([k, n]) => `execute if score @s pmClip matches 12 if score #dgVr cb matches ${k} run return run function ${M}/c/${n}/f`),
    ...CLIPS.map(c => `execute if score @s pmClip matches ${c.id} run return run function ${M}/c/${c.name}/f`)].join('\n'));
  fn('clip/upper', [gen, ...CLIPS.filter(c => c.split).map(c => `execute if score @s pmClip matches ${c.id} run return run function ${M}/c/${c.name}/u`)].join('\n'));
  fn('clip/steps', [gen, ...ATTACKS.map(n => CLIPS.find(c => c.name === n)).map(c => `execute if score @s pmClip matches ${c.id} run return run function ${M}/c/${c.name}/a`)].join('\n'));
  // the way of a cut (combat/lunge_tick walks it): on the tick of a pose the body goes as far as the feet of that pose were planned for
  fn('lunge', [gen, '# How far the cut that plays goes on this tick of its clip: #lgD tmp, blocks x 1000 (pmLg: combat/lunge; 0 = it stays).', 'scoreboard players set #lgD tmp 0',
    ...ATTACKS.map(n => CLIPS.find(c => c.name === n)).map(c => `execute if score @s pmClip matches ${c.id} if score @s pmLg matches 1.. if score @s pmTick matches 1..${clips[c.name].step.way.length - 1} run function ${M}/lunge/${c.name}`)].join('\n'));
  for (const n of ATTACKS) {
    const {go, way} = clips[n].step;
    fn(`lunge/${n}`, [gen, `# ${go.join(' / ')} blocks (pmLg 1 / 2 / 3)`, ...go.flatMap((D, k) => way.slice(1).map((x, i) => `execute if score @s pmLg matches ${k + 1} if score @s pmTick matches ${i + 1} run return run scoreboard players set #lgD tmp ${Math.round(1000 * D * x) - Math.round(1000 * D * way[i])}`))].join('\n'));
  }
  fn('clip/begin', [gen, '# From go/<clip>: pose 0 now; the next tick shows pose 1.',
    `execute ${none} run function ${M}/spawn`, '# an action has the avatar\'s look at once. A flinch, the put-away and the ready stance go on turning; a cut and a skill turn into their way in 2 or 3 ticks',
    `execute if score @s pmTrn matches 1.. run function ${M}/turn/off`, `${ONE} pmTrn 0`,
    `execute ${[...turnIn, '7', '13..14'].map(r => `unless score @s pmClip matches ${r}`).join(' ')} run function ${M}/turn/off`, ...turnIn.map(r => `execute if score @s pmClip matches ${r} run function ${M}/turn/cut_on`),
    '# no key is held: it stands, even if the body was still turning (turn/feet)', `execute if score @s pmWant matches 1 unless score #inAct view matches 1 run ${ONE} pmWant 0`,
    'scoreboard players operation #pmWas tmp = @s pmShown', `function ${M}/clip/show`,
    '# a cut out of the run: the first pose that is sent (pose 1 when the click came between two ticks) is reached in 2 ticks by the legs',
    `execute if score #pmWas tmp matches 3 if score @s pmClip matches 1..4 if score @s pmWant matches 1 run ${ONE} pmBlL 2`, `function ${M}/yaw`].join('\n'));
  fn('release', [gen, '# The clip that plays is over (its end, or the next action): nothing else changes on the rig.',
    `${ONE} pmClip 0`, `${ONE} pmTick 0`, `${ONE} pmHs 0`, `execute if score @s pmMoveLock matches 1 run function ${M}/control/unlock`].join('\n'));
  fn('finish', [gen, '# The clip ends now and the gait takes over in the same tick.', 'execute if score @s dmOn matches 1 run return 0',
    'execute if score @s pmClip matches 0 run return 0',
    '# a cut that gives way to the run: it goes on from the foot that is ahead (the first cut: the right one)', `execute if score @s pmClip matches 1 run ${ONE} pmRunT 1`, `execute if score @s pmClip matches 2..4 run ${ONE} pmRunT 7`,
    `function ${M}/release`, `execute ${has} run function ${M}/loco/enter`].join('\n'));
  // go/<clip>: starts a clip over whatever plays
  for (const c of CLIPS) {
    const clip = clips[c.name], v = hand(clip.frames[Math.min(1, clip.length)].pose)[W], co = x => String(Math.round(x * 1000) / 1000 || 0);
    fn(`go/${c.name}`, [gen, `# ${c.name}: ${clip.length} ticks${clip.hit_ticks ? `, hits on ${clip.hit_ticks.join(', ')}${clip.chain_tick ? `, the next hit from ${clip.chain_tick}` : ''}` : ''}; ${c.hold || c.loop ? 'it stays until another clip' : `a held movement key ends it from ${c.out}`}.`,
      'execute if score @s dmOn matches 1 run return 0', `execute unless entity ${AV} run return 0`,
      `function ${M}/release`, `${ONE} pmClip ${c.id}`, `${ONE} pmLen ${clip.length}`, `${ONE} pmOut ${c.out}`, `${ONE} pmLayer ${c.split ? 1 : 0}`, `${ONE} pmBlend ${c.blend}`,
      ...(c.weapon !== 'draw' ? [] : [
        `execute if score @s pmSheath matches 1 at ${AV} rotated as ${AV} rotated ~ 0 positioned ^${co(v.t[0])} ^${co(v.t[1])} ^${co(v.t[2])} run function ${M}/sheath/fx_hand`,
        `${ONE} pmSheath 0`, `${ONE} pmShT ${DRAWN}`]),
      `function ${M}/clip/begin`, 'return 1'].join('\n'));
  }
  fn('attack', [gen, '# From combat/request: the cut of the combo step atkStep (0..3).',
    ...ATTACKS.map((n, i) => `execute if score @s atkStep matches ${i} run return run function ${M}/go/${n}`)].join('\n'));

  // ---- the dodge (player/dash_go, player/dodge/away) ----
  const args = sign => [`execute store result storage rlk:pm face.dx double ${sign * .01} run scoreboard players get @s dashUX`, `execute store result storage rlk:pm face.dz double ${sign * .01} run scoreboard players get @s dashUZ`];
  fn('dash', [gen, '# player/dash_go: #dgMv cb 1 = no direction held, a twist on the spot; 3 = a low lunge toward the dodge\'s direction (dashUX / dashUZ).',
    '# The aim lets go of the body: it looks where it goes.', 'scoreboard players set @s vAimT 0', 'scoreboard players set #lk view 0',
    `execute if score #dgMv cb matches 3 run return run function ${M}/dash_w`, `function ${M}/go/dash`].join('\n'));
  fn('dash_w', [gen, '# a low lunge that looks the way it goes (dashUX / dashUZ)', ...args(1), `function ${M}/face with storage rlk:pm face`, `function ${M}/go/dash_l`].join('\n'));
  fn('dash_b', [gen, '# player/dodge/away: a plain dodge avoided an attack. Backwards (#dgVr cb 0): a back-step that looks against the way it goes (rlk:pm face:',
    '# player/dodge/way); any other way: the low lunge.', 'scoreboard players set @s vAimT 0', 'scoreboard players set #lk view 0',
    `execute if score #dgVr cb matches 1.. run return run function ${M}/dash_w`, `function ${M}/face with storage rlk:pm face`, `function ${M}/go/dash_b`].join('\n'));
  fn('face', ['# Generated by tools/build_player_runtime.mjs (macro dx, dz: a horizontal direction): the avatar looks that way.',
    `$execute as ${AV} at @s facing ~$(dx) ~ ~$(dz) run rotate @s ~ 0`].join('\n'));

  // ---- hurt ----
  const flash = (c, sh) => `execute as ${RIG.replace(']', ',tag=!rlk_pm_weapon]')} run data merge entity @s {shadow_strength:${sh}f,item:{components:{"minecraft:custom_model_data":{colors:[${c}]}}}}`;
  fn('hurt', [gen, '# player/take_damage: a hit took health. A red breath over the body (3 ticks), and a flinch only when no action plays (a guard that is only held is none): a hit never takes the control away.',
    'execute if score @s dmOn matches 1 run return 0', 'execute unless score @s pmVisible matches 1 run return 0',
    `execute unless score @s pbTint matches 1 run function ${M}/hurt/on`,
    `execute if score @s pmClip matches 0 run return run function ${M}/go/flinch`, `execute if score @s pmClip matches 13 run return run function ${M}/go/flinch`, `execute if score @s pmClip matches 31..32 run function ${M}/go/flinch`].join('\n'));
  // (a write that is not a pose carries a changed shadow_strength: without a changed render property the client would replay the last interpolation)
  fn('hurt/on', [gen, `${ONE} pmHurtT 3`, flash(16747660, .98)].join('\n'));
  fn('hurt/tick', [gen, 'scoreboard players remove @s pmHurtT 1', 'execute if score @s pmHurtT matches 1.. run return 0',
    '# (a perfect dodge\'s crimson has the colour now: char/motion/beat/tint_off gives it back)', 'execute if score @s pbTint matches 1 run return 0', `function ${M}/tint/show`].join('\n'));
  // ---- the red of the burst skills (player/sk/b1 .. b3): pmRed 2 = red, 1 = half, 0 = none ----
  // red: she glows like a coal: every part and the sword at full brightness, coral, a red line round all of it (the colours multiply the texture: her blond hair takes a
  // rose one to come out as red as the rest). half: the light of a red-hot sword on her: the colour alone, strong on the arms that hold it, weak at the head and the feet.
  // A hit's flash has the body's colour first, a perfect dodge's crimson that of the body and the sword; they give it back (tint/show; beat/tint_off).
  // Each state has a shadow_strength of its own (see hurt/on): body 1 none, .98 hit, .97 red, .96 half, .95 crimson, .94 leaving; sword 1 none, .99 beat, .97 red,
  // .96 after it, .95 crimson, .94 leaving.
  const BODY = RIG.replace(']', ',tag=!rlk_pm_weapon]'), look = (c, sh, line) => `{${line ? `Glowing:1b,glow_color_override:${line},brightness:{sky:15,block:15}` : 'Glowing:0b'},shadow_strength:${sh}f,item:{components:{"minecraft:custom_model_data":{colors:[${c}]}}}}`;
  const rgb = (r, g, b) => r * 65536 + g * 256 + b, WHITE = 16777215, LINE = rgb(255, 68, 68);
  const over = (head, body, right, left, thigh, shin) => ({...Object.fromEntries(HAIR.map(n => [n, head])), head, body, right_arm: right, right_forearm: right, left_arm: left, left_forearm: left, right_leg: thigh, right_shin: shin, left_leg: thigh, left_shin: shin});
  const RED = over(rgb(255, 122, 146), rgb(255, 118, 122), rgb(255, 126, 130), rgb(255, 126, 130), rgb(255, 126, 132), rgb(255, 130, 136)), REDW = rgb(255, 70, 72);
  const HALF = over(rgb(255, 212, 198), rgb(255, 168, 150), rgb(255, 130, 110), rgb(255, 152, 134), rgb(255, 172, 155), rgb(255, 206, 194));
  for (const [n, k] of [['red', 2], ['half', 1], ['off', 0]])
    fn(`tint/${n}`, [gen, k ? `execute if score @s pmRed matches ${k} run return 0` : 'execute unless score @s pmRed matches 1.. run return 0',
      ...(k === 2 ? [`function ${M}/tint/blade`] : [`execute if score @s pmRed matches 2 run function ${M}/tint/sword`]),
      `${ONE} pmRed ${k}`, 'execute if score @s pmHurtT matches 1.. run return 0', 'execute if score @s pbTint matches 1 run return 0', `function ${M}/tint/show`].join('\n'));
  const CRIMSON = '# (a perfect dodge\'s crimson has it now: char/motion/beat/tint_off asks again)', FREE = 'execute if score @s pbTint matches 1 run return 0';
  fn('tint/blade', [gen, '# the sword glows red', CRIMSON, FREE, `data merge entity ${uid(W)} ${look(REDW, .97, LINE)}`].join('\n'));
  fn('tint/sword', [gen, '# the sword is not red any more (a perfect parry\'s glow keeps its brightness)', CRIMSON, FREE, `data merge entity ${uid(W)} ${look(WHITE, .96)}`,
    `execute unless score @s pbGlow matches 1 run data modify entity ${uid(W)} brightness set value ${LIT}`].join('\n'));
  fn('tint/show', [gen, '# The body\'s colour by pmRed: after tint/red, half and off, after a hit\'s flash (hurt/tick) and a perfect dodge\'s crimson (beat/tint_off).',
    `execute if score @s pmRed matches 2 run return run function ${M}/tint/hot`,
    `execute if score @s pmRed matches 1 run function ${M}/tint/warm`, `execute unless score @s pmRed matches 1 as ${BODY} run data merge entity @s ${look(WHITE, 1)}`,
    `execute as ${BODY} run data modify entity @s brightness set value ${LIT}`].join('\n'));
  fn('tint/hot', [gen, ...parts.filter(n => n !== W).map(n => `data merge entity ${uid(n)} ${look(RED[n], .97, LINE)}`)].join('\n'));
  fn('tint/warm', [gen, ...parts.filter(n => n !== W).map(n => `data merge entity ${uid(n)} ${look(HALF[n], .96)}`)].join('\n'));

  // ================================================== the sword on the back ==================================================
  fn('sheath/tick', [gen, `# ${DRAWN / 20} s after the last action the sword goes to the back: the put-away motion when standing, at once when moving. Not while an enemy is within ${NEAR} b.`,
    'execute if score @s pmSheath matches 1 run return 0', 'execute if score @s pmClip matches 1.. run return 0',
    'execute if score @s pmShT matches 1.. run scoreboard players remove @s pmShT 1', 'execute if score @s pmShT matches 1.. run return 0',
    `execute at ${AV} if entity @e[tag=rlk_mob,tag=!rlk_fl_dm,distance=..${NEAR}] run return run scoreboard players set @s pmShT 40`,
    `execute if score @s pmWant matches 0 run return run function ${M}/go/sheathe`, `function ${M}/sheath/on_back`].join('\n'));
  fn('sheath/on_back', [gen, `${ONE} pmSheath 1`, `execute at ${AV} rotated as ${AV} rotated ~ 0 run function ${M}/sheath/fx_back`].join('\n'));
  fn('sheath/snap', [gen, '# The display takes the sword\'s new place without a flight.', 'scoreboard players operation @s pmWAt = @s pmSheath', `data merge entity ${uid(W)} {interpolation_duration:0}`].join('\n'));
  fn('sheath/fx_hand', ['# Generated by tools/build_player_runtime.mjs (at the hand): the drawn sword\'s sparkle.', ...handSpark({t: [0, 0, 0]})].join('\n'));
  fn('sheath/fx_back', ['# Generated by tools/build_player_runtime.mjs (at the avatar\'s feet, its yaw): a sparkle along the blade on the back and a soft click.',
    ...backSpark(rest[W], 'sword'), 'playsound minecraft:item.armor.equip_chain player @a[tag=player] ~ ~1 ~ 0.35 1.7'].join('\n'));

  // ================================================== slash trails ==================================================
  // the display's pose of a trail step: the ring's plane from its two axes, in the display frame [left, up, forward] of the avatar's yaw
  const D = v => [-v[0], v[1], v[2]];
  const ring = (T, [turn, k]) => {
    const d0 = unit(D(T.out)), e = D(T.end), b0 = unit(sub(e, times(d0, dot(e, d0)))), a = turn * Math.PI / 180, s = 2 * T.r * k;
    const d = d0.map((x, i) => x * Math.cos(a) + b0[i] * Math.sin(a)), b = b0.map((x, i) => x * Math.cos(a) - d0[i] * Math.sin(a));
    return {t: D(T.c), q: basisQ(b, cross(d, b), d), s: [s, s, s]};
  };
  const trails = Object.entries(TRAILS).map(([name, T]) => ({name, T, id: CLIPS.find(c => c.name === name).id, poses: T.steps.map(s => ring(T, s))}));
  const lefts = trails.filter(t => t.T.left).map(({name, T, id}) => ({name: `${name}_left`, T, id: id + 10, clip: id, poses: T.steps.map(s => ring({...T, end: T.left}, s))}));
  fn('arc/cue', [gen, '# The trail of a cut appears one tick before its hit.',
    '# to the left of the screen the plane of the first two cuts is seen from its edge: they have a flatter one there', 'scoreboard players set #pmSd tmp 0',
    ...lefts.map(({clip, T}) => `execute if score @s pmClip matches ${clip} if score @s pmTick matches ${T.at} unless score #pmHold tmp matches 1 run function ${M}/arc/side`),
    ...lefts.map(({name, T, clip}) => `execute if score #pmSd tmp matches 1 if score @s pmClip matches ${clip} if score @s pmTick matches ${T.at} unless score #pmHold tmp matches 1 run return run function ${M}/arc/${name}/new`),
    ...trails.map(({name, T, id}) => `execute if score @s pmClip matches ${id} if score @s pmTick matches ${T.at} unless score #pmHold tmp matches 1 run return run function ${M}/arc/${name}/new`)].join('\n'));
  fn('arc/again', [gen, '# The way of the cut changed while its trail is out already (combat/face_late): the same trail anew, the new way.', 'scoreboard players set #pmSd tmp 0',
    `function ${M}/arc/side`,
    ...lefts.map(({name, id}) => `execute if score #pmSd tmp matches 1 if score @s pmClip matches ${id - 10} run return run function ${M}/arc/${name}/new`),
    ...trails.map(({name, id}) => `execute if score @s pmClip matches ${id} run return run function ${M}/arc/${name}/new`)].join('\n'));
  fn('arc/side', [gen, '# #pmSd tmp 1: the avatar looks to the left of the screen, 22 to 158 degrees from where the camera looks.',
    `execute store result score #pmN tmp run data get entity ${AV} Rotation[0]`, 'execute store result score #pmA tmp run data get entity @s Rotation[0]', 'scoreboard players operation #pmN tmp -= #pmA tmp',
    'execute if score #pmN tmp matches 180.. run scoreboard players remove #pmN tmp 360', 'execute if score #pmN tmp matches ..-181 run scoreboard players add #pmN tmp 360',
    'execute if score #pmN tmp matches -158..-22 run scoreboard players set #pmSd tmp 1'].join('\n'));
  fn('arc/tick', [gen, '# held with the clip (hit stop)', 'execute if score #pmHold tmp matches 1 run return 0', 'scoreboard players add @s pmArcT 1',
    ...[...trails, ...lefts].map(({name, id}) => `execute if score @s pmArcK matches ${id} run return run function ${M}/arc/${name}/step`), `function ${M}/arc/end`].join('\n'));
  fn('arc/end', [gen, `${ONE} pmArcT 0`, `kill ${uid('arc')}`].join('\n'));
  for (const {name, id, poses} of [...trails, ...lefts]) {
    fn(`arc/${name}/new`, [gen, `function ${M}/arc/end`, `${ONE} pmArcK ${id}`, `${ONE} pmArcT 1`,
      `execute at ${AV} rotated as ${AV} run summon minecraft:item_display ~ ~${RIDE_Y} ~ {UUID:${uid.ints('arc')},Tags:["rlk_view","rlk_pet","${RIDER}","rlk_pm_arc"],NoGravity:1b,Invulnerable:1b,billboard:"fixed",item_display:"none",` +
      `interpolation_duration:1,teleport_duration:1,view_range:1.5f,width:0f,height:0f,shadow_radius:0f,brightness:{sky:15,block:15},transformation:${nbt(poses[0])},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"${TRAIL_MODEL}"}}}`,
      `execute rotated as ${AV} run rotate ${uid('arc')} ~ 0`, `ride ${uid('arc')} mount ${AV}`].join('\n'));
    fn(`arc/${name}/step`, [gen, ...poses.slice(1).map((v, i) => `execute if score @s pmArcT matches ${i + 2} run return run ${poseLine('arc', v)}`), `function ${M}/arc/end`].join('\n'));
  }
  return {clips: Object.keys(clips).length, warn, lie: hand(clips.kd_lie.frames[0].pose)};
}
