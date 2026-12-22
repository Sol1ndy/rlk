// The player's sword (12-22d; the user: a simpler shape than the winged one it had). A plain straight sword: a flat double-edged
// blade with bright edges and one thin line down the middle, a bar for a guard, a wrapped grip, a small block for a pommel.
// Flat tones only. Another sword: change this file, run build_player_rig.mjs on a copy of the resource pack and ship that pack.
//
// Model frame (the motions, the slash trails and the checks rely on it: SWORD in player_motion/cine/lib.mjs): grip [8,8,8], the
// blade along +Y from y 11 to 31.8, broad faces to +-Z, edges at +-X, the pommel's centre at y 1.9.
import {paintedBox, card} from './weapon_faces.mjs';
import {hex, TRANSPARENT} from './weapon_paint.mjs';

const HALF = 1.05, ROOT = 11, TIP = 31.8, POINT = .14;       // half width at the root, both ends, the share of the length that is the point
const width = t => (t < 1 - POINT ? 1 - .1 * t : (1 - .1 * (1 - POINT)) * (1 - t) / POINT);     // along the blade: t 0 root .. 1 tip
const EDGE = '#f6fafd', LIT = '#9fb1ca', DIM = '#7f93b0', LINE = '#7cc4f5';

function blade(u, v) {
  const t = 1 - v, x = (u - .5) * 2, w = width(t), ax = Math.abs(x);
  if (ax > w) return TRANSPARENT;
  if (w - ax < .26) return hex(EDGE);
  if (ax < .12 * Math.min(1, (.78 - t) * 14)) return hex(LINE);      // the line ends in a point before the tip
  return hex(x < 0 ? LIT : DIM);
}
const flat = c => () => hex(c);
const grip = (u, v) => hex((v * 5) % 1 < .16 ? '#46526c' : '#232b3c');
// sprite: [width, height, painter]; written and put in the atlas with the other weapons' (weapon_paint.mjs)
export const playerSwordSprites = () => ({ps_blade: [48, 512, blade], ps_side: [8, 8, flat('#93a4bc')], ps_grip: [8, 64, grip],
  ps_front: [8, 8, flat('#4a5670')], ps_end: [8, 8, flat('#343e54')], ps_top: [8, 8, flat('#6d7c98')]});

export function buildPlayerSword() {
  const whole = s => ({sprite: s, uv: [0, 0, 1, 1]});
  const block = (from, to) => paintedBox(from, to, {front: whole('ps_front'), side: whole('ps_end'), cap: whole('ps_top')});
  const face = {sprite: 'ps_blade', u: ['x', 8 - HALF, 8 + HALF], v: ['y', TIP, ROOT]}, at = z => card([8 - HALF, ROOT], [8 + HALF, TIP], z, 'ps_blade');
  return [
    // the outline is the alpha-cut card on each broad face; the core between them is the raised middle and gives the thickness
    paintedBox([7.5, ROOT, 7.7], [8.5, 28.3, 8.3], {front: face, side: whole('ps_side'), cap: whole('ps_side')}), at(7.87), at(8.13),
    block([5.4, 10.3, 7.25], [10.6, 11.3, 8.75]),                                                                  // guard
    paintedBox([7.48, 2.6, 7.48], [8.52, 10.3, 8.52], {front: whole('ps_grip'), side: whole('ps_grip'), cap: whole('ps_end')}),
    block([7.2, 1.15, 7.2], [8.8, 2.65, 8.8])];                                                                    // pommel
}
