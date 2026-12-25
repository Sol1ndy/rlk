// The skills and the knockdown as clips of the avatar (tools/dev/plan/split/skills.md §4 and §10.3: names, ids, hit ticks, lengths). The keys are in
// skills_cut.mjs (the ready stance, the thrusts, the slashes), skills_kick.mjs (the kicks, the waves, the knockdown) and skills_burst.mjs; here they become one
// pose per tick. tools/build_player_runtime.mjs compiles the result next to the clips of moves.mjs.
//
// An entry of `clips`: {name, make, hit_ticks, from, into, gone, jump}
//   make()     {L, tr, rest}: the last tick, the channel tracks (cine/lib.mjs), rest(t) = the figure is set down on the floor on these ticks
//   from       [clip, tick]: it follows that clip, so it begins with the face of the blade that clip shows on that tick (else the sword would
//              roll half a turn in the hand); the clip must stand earlier in the list
//   into       [[clip, first, last], ...]: the clips that may take over between these ticks (the builder checks the sword's roll there)
//   gone       [first, last]: the ticks on which nothing of her is to be seen; the tick after them shows her again
//   jump       [first, to]: tick `to` may follow any tick from `first` on, not only the one before it (player/sk sets the clip's clock)
import {bake, LEGS_HIP} from './moves.mjs';
import {clips as cuts} from './skills_cut.mjs';
import {clips as kicks} from './skills_kick.mjs';
import {clips as bursts} from './skills_burst.mjs';

export function buildSkills() {
  const clips = {}, hists = {}, report = [], UPPER = {shift: [0, LEGS_HIP - .75, 0]};
  for (const {name, make, hit_ticks, from, into, loop, gone, jump} of [...cuts, ...kicks, ...bursts]) {
    const {L, tr, rest} = make();
    if (from && !hists[from[0]]) throw new Error(`${name}: the clip before it (${from[0]}) must stand earlier in the list`);
    const frames = bake(tr, L, {loop, rest, from: from ? hists[from[0]][from[1]] : null});
    hists[name] = frames.hists;
    frames.forEach(f => { for (const [k, v] of Object.entries(f.short)) if (v > .06) report.push(`${name} t${f.tick}: ${k} ${v.toFixed(3)} b short`); });
    clips[name] = {length: L, hit_ticks, into: into || [], ...(gone && {gone}), ...(jump && {jump}), frames: frames.map(({tick, pose}) => ({tick, pose})), upper: frames.map(({tick, pose}) => ({tick, pose: {...pose, ...UPPER}}))};
  }
  return {clips, report};
}
// for the preview tools (the interface of moves.mjs build())
export async function build() { const m = await import('./moves.mjs'); m.build(); return buildSkills(); }
