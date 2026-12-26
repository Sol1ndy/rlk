// What 라이덴 wears in phase 1 over her skin: the plait, the hairpin, the bow at her back with its two tails, all as in phase 2. No armour yet.
import {plait, hairpin, bow, tail} from './raiden_wear.mjs';
export function models(phase, skin = 'skin.png') {
  if (phase !== 1) return {parts: {}};
  const t = tail(.42, .062, {lift: .05});
  return {parts: {head: hairpin(), braid: plait(skin), pelvis: bow(), tl_l: t, tl_r: t}};
}
