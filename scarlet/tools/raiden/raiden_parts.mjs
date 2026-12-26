// The meshes of a phase, put together out of its modules: the skin body and everything laid over it or beside it (build_raiden.mjs bakes them, build_raiden_rig.mjs measures them).
import path from 'node:path';
import {mesh} from './raiden_kit.mjs';
import {skinBody} from './raiden_skin.mjs';
const here = path.dirname(new URL(import.meta.url).pathname);
export const FILES = {1: ['raiden_p1_body.mjs', 'raiden_spear.mjs'], 2: ['raiden_p2_arm.mjs', 'raiden_p2_glaive.mjs', 'raiden_p2_arms.mjs', 'raiden_p2_hands.mjs', 'raiden_p2_halo.mjs', 'raiden_p2_body.mjs'], 3: ['raiden_p3_body.mjs', 'raiden_p3_disc.mjs', 'raiden_p3_arms.mjs', 'raiden_p3_blade.mjs']};
// -> {name: {mesh, scale}}. scale = how much larger the display draws the model (a model box reaches 1.5 blocks from its origin at the most): what a module says, else what the mesh needs
// Some parts of phase 2 have several models, named <part>_<state>. `states` of a module: {drum_s0: mesh ...}; all states of a part have one scale, so the display keeps its size when the model changes.
export const STATES = {2: {drum: ['s0', 's1', 's2', 's3', 's4', 'rim'], drums: ['sym', 'n0', 'n1', 'n2', 'n3', 'n4'], gh_l: ['open', 'mid', 'knife', 'plant'], gh_r: ['open', 'mid', 'knife', 'plant']}};
// the states that stand for the armour at rest (the show, the viewer): name of the model -> the parts whose place it takes, the first one the pose knows. The parts of the same look without states
// (`drums` with all five, `gh_l`, `gh_r`) stay in the list for everything that measures the stance; no model is written for them (build_raiden.mjs)
export const AT_REST = {2: {drum_s0: ['drum', 'drums'], drums_sym: ['drums'], gh_l_open: ['gh_l'], gh_r_open: ['gh_r']}};
// face: her head with another face (raiden_skin.mjs FACES)
export async function assemble(ph, skin = 'skin.png', face = null) {
  const parts = skinBody(skin, face), scale = {}, got = {}, P = {}, states = {};
  // a module gives {parts: {name: mesh}, scale: {name: k}}; a mesh for a part of the body is laid over it
  for (const f of FILES[ph]) { const r = (await import(path.join(here, f))).models(ph, skin); for (const [n, q] of Object.entries(r.parts)) got[n] = got[n] ? mesh().add(got[n], q) : q; Object.assign(scale, r.scale || {}); Object.assign(states, r.states || {}); }
  for (const [n, q] of Object.entries(got)) parts[n] = parts[n] ? mesh().add(parts[n], q) : q;
  const fit = L => { const R = Math.max(...L.flatMap(m => m.f.flatMap(f => f.P.flat().map(Math.abs)))); return R <= 1.35 ? 1 : R <= 2 ? 1.5 : R <= 2.7 ? 2 : 3; }, all = STATES[ph] || {};
  for (const [n, L] of Object.entries(all)) scale[n] ??= fit(L.map(s => states[`${n}_${s}`]));
  for (const [n, m] of Object.entries(parts)) P[n] = {mesh: m, scale: scale[n] || fit([m])};
  for (const [n, L] of Object.entries(all)) for (const s of L) P[`${n}_${s}`] = {mesh: states[`${n}_${s}`], scale: scale[n]};
  return P;
}
