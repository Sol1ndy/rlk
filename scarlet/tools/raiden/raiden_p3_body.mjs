// What 라이덴 wears in phase 3 over her skin: the plait, the horns, two short shoulder plates, the bow at her back with two longer tails.
import {plait, horns, sode, bow, tail, mirror} from './raiden_wear.mjs';
export function models(phase, skin = 'skin.png') {
  if (phase !== 3) return {parts: {}};
  const so = sode(), t = tail(.62, .072, {lift: .06});
  return {parts: {head: horns(), braid: plait(skin), so_l: so, so_r: mirror(so), pelvis: bow(), tl_l: t, tl_r: t}};
}
