// The lightning of phase 3 (parts v_h, v_b): round the hand that strikes next, and along the great sword. Models and one texture sheet a level; build_raiden_rig3.mjs calls buildVolt3 together with --resourcepack.
//
// The brush, the cards and the two pictures are those of phase 1 (raiden_volt.mjs, crawl and coil): thin strands with a nearly white core and one violet texel round it, no soft light. They flicker by the animation of the
// texture; the rig only changes the item.
//   low    one strand on every side creeps towards the finger tips, towards the point. On a hand only the arms that come out of the vortices wear it (raiden_rift3.mjs), so there is none of the shape o
//   high   a strand on every side all along, and thin branches that leap off and die within two pictures
// v_b rides on the great sword. Its blade is the one of the glaive (raiden_blade.mjs), a little smaller: it wears the pictures of phase 2 (raiden/volt2/g_low, g_high), only the cards stand elsewhere.
// v_h rides on the display of a hand, in two shapes with the same pictures, because the two kinds of hands have frames of their own:
//   k      a black hand: origin = the wrist, -Y = the fingers, +Z = the back of the hand. A fist and an open palm wear the same cards
//   o      her own hand: the display is the forearm, origin = the elbow, the middle of the hand at -.33 on its axis
import path from 'node:path';
import {crawl, coil, sheet, write, card, atlas, save, itemFile} from './raiden_volt.mjs';
import {LONG} from './raiden2_volt.mjs';

export const SCALE = {v_h: 1, v_b: 4}, LEVELS = ['off', 'low', 'high'], SHAPES = {low: ['k'], high: ['k', 'o']}, voltItem = (n, l, shape = 'k') => (l === 'off' ? 'rlk:raiden/volt/off' : `rlk:raiden/volt3/${n === 'v_b' ? 'b' : shape}_${l}`);

const D = Math.PI / 180;
// ---- the sword: from a place on the glaive's axis to the same place of this blade (frame of the part: grip at 0, steel from 1.07 to 3.59) ----
const K = .94, up = y => 1.1 + (y - 2.3) * K, FLAT = .05;
const along = (deg, {hw, y0, y1}, uv, off = 0) => { const c = Math.cos(deg * D), s = Math.sin(deg * D), a = up(y0), b = up(y1); return card([-s * off, (a + b) / 2, c * off], [c * hw * K, 0, s * hw * K], [0, (b - a) / 2, 0], uv, SCALE.v_b); };

// ---- the hands: y counts from the wrist towards the finger tips. A card stands beside the hand (`off` away from its axis) or goes through it ----
const HL = {px: 44, y0: -.22, y1: .78, hw: .36}, HH = {px: 44, y0: -.52, y1: 1.16, hw: .76}, SHIFT = {k: 0, o: -.10};
const round = (o, shape) => (deg, uv, off = 0) => { const c = Math.cos(deg * D), s = Math.sin(deg * D); return card([-s * off, SHIFT[shape] - (o.y0 + o.y1) / 2, c * off], [c * o.hw, 0, s * o.hw], [0, (o.y0 - o.y1) / 2, 0], uv, SCALE.v_h); };
const none = () => 0, wave = k => y => k * Math.sin((y + .1) * 5);
const low = shape => uv => { const at = round(HL, shape); return [at(0, uv('a'), .17), at(180, uv('b'), .17), at(90, uv('c'))]; }, high = shape => uv => { const at = round(HH, shape); return [at(12, uv('a'), .16), at(192, uv('b'), .16), at(68, uv('c')), at(-52, uv('d'))]; };

export function buildVolt3(rp) {
  const S = {
    h_low: [low, crawl({...HL, lean: [wave(.06), wave(-.06), wave(.13)], from: [-.12, -.06, -.14], to: [.62, .66, .58], depth: 4, cards: low('k')})],
    h_high: [high, coil({...HH, lean: [wave(.08), wave(-.08), wave(.15), wave(-.15)], from: [-.16, -.10, -.18, -.12], to: [.66, .70, .62, .66], leap: {y: -.02, h: .5, reach: [.30, .58], rise: [-.12, .36], top: 1.12}, cards: high('k')})],
  }, ids = [], say = [];
  for (const [n, [cards, L]] of Object.entries(S)) {
    const s = sheet(L), l = n.slice(2); ids.push(write(rp, 'raiden/volt3', n, s, Object.fromEntries(SHAPES[l].map(k => [`${k}_${l}`, sheet({...L, n: 0, cards: cards(k)}).elements])))); say.push(`${n} ${s.elements.length} cards, ${s.w}x${s.h} x ${s.n}`);
  }
  for (const [l, cards] of [['low', g => uv => [along(90, g, uv('a'), FLAT), along(-90, g, uv('b'), FLAT), along(0, g, uv('c'))]], ['high', g => uv => [along(90, g, uv('a'), FLAT), along(-90, g, uv('b'), FLAT), along(28, g, uv('c')), along(-28, g, uv('d'))]]]) {
    const tex = `rlk:raiden/volt2/g_${l}`, elements = sheet({...LONG[l](cards(LONG.frame[l])), n: 0}).elements, A = path.join(rp, 'assets/rlk');
    save(path.join(A, `models/item/raiden/volt3/b_${l}.json`), {textures: {0: tex, particle: tex}, elements}); save(path.join(A, `items/raiden/volt3/b_${l}.json`), itemFile(`rlk:item/raiden/volt3/b_${l}`)); say.push(`b_${l} ${elements.length} cards`);
  }
  atlas(rp, ids); console.log(`volt3: ${say.join('; ')}`);
}
