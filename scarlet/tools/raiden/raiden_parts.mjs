// The meshes of a phase, put together out of its modules: the skin body and everything laid over it or beside it (build_raiden.mjs bakes them, build_raiden_rig.mjs measures them).
import path from 'node:path';
import {mesh} from './raiden_kit.mjs';
import {skinBody} from './raiden_skin.mjs';
const here = path.dirname(new URL(import.meta.url).pathname);
export const FILES = {1: ['raiden_p1_body.mjs', 'raiden_spear.mjs'], 2: ['raiden_p2_arm.mjs', 'raiden_p2_glaive.mjs', 'raiden_p2_arms.mjs', 'raiden_p2_hands.mjs', 'raiden_p2_halo.mjs', 'raiden_p2_body.mjs'], 3: ['raiden_p3_body.mjs', 'raiden_p3_disc.mjs', 'raiden_p3_arms.mjs', 'raiden_p3_blade.mjs']};
// -> {name: {mesh, scale}}. scale = how much larger the display draws the model (a model box reaches 1.5 blocks from its origin at the most): what a module says, else what the mesh needs
// face: her head with another face (raiden_skin.mjs FACES)
export async function assemble(ph, skin = 'skin.png', face = null) {
  const parts = skinBody(skin, face), scale = {}, got = {}, P = {};
  // a module gives {parts: {name: mesh}, scale: {name: k}}; a mesh for a part of the body is laid over it
  for (const f of FILES[ph]) { const r = (await import(path.join(here, f))).models(ph, skin); for (const [n, q] of Object.entries(r.parts)) got[n] = got[n] ? mesh().add(got[n], q) : q; Object.assign(scale, r.scale || {}); }
  for (const [n, q] of Object.entries(got)) parts[n] = parts[n] ? mesh().add(parts[n], q) : q;
  for (const [n, m] of Object.entries(parts)) { let k = scale[n]; if (!k) { const R = Math.max(...m.f.flatMap(f => f.P.flat().map(Math.abs))); k = R <= 1.35 ? 1 : R <= 2 ? 1.5 : R <= 2.7 ? 2 : 3; } P[n] = {mesh: m, scale: k}; }
  return P;
}
