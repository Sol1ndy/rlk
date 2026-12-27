// The lightning of phase 2 (parts v_g, v_l, v_r): on the blade of the glaive and on the two great hands. Models and textures; build_raiden_rig2.mjs calls buildVolt2 together with --resourcepack.
//
// The brush, the cards and the two pictures are those of phase 1 (raiden_volt.mjs, crawl and coil), with the measures of what they run on: thin strands with a nearly white core and one violet texel round it, no soft
// light. They flicker by the animation of the texture; the rig only changes the item.
//   low    one strand on every side creeps towards the point
//   high   a strand on every side all along, and thin branches that leap off and die within two pictures
// The rig sends a lightning exactly the transformation of the part it rides on, with a scale of its own (SCALE). So the frames are those of the parts:
//   glaive   origin = its grip, +Y = the point (the blade: 2.45 .. 4.91), +Z = the edge of the blade, +X = the flat; the blade bends back behind the shaft at its point
//   hand     origin = its middle, +Z = the finger tips, +Y = the palm, x = across the fingers; the edge of the little finger, which strikes, is at -.44 on her left hand. The right hand is its mirror image and has the same pictures.
//            Straight fingers (`knife`) and spread ones (`plant`) wear the same cards: they lie as close as the wider one of the two allows
import path from 'node:path';
import {add, mul} from './raiden_kit.mjs';
import {crawl, coil, sheet, write, card, line, atlas, save} from './raiden_volt.mjs';

export const SCALE = {v_g: 4, v_l: 1, v_r: 1}, LEVELS = ['off', 'low', 'high'], voltItem = (n, l) => (l === 'off' ? 'rlk:raiden/volt/off' : `rlk:raiden/volt2/${n.slice(2)}_${l}`);

// ---- the glaive -------------------------------------------------------------------------------------------------------------------------------------------------------------
const D = Math.PI / 180, mid = line([[2.3, 0], [2.6, .006], [3, .036], [3.4, .06], [3.8, .075], [4, .063], [4.2, .035], [4.4, -.03], [4.6, -.13], [4.8, -.27], [4.95, -.45]]), back = y => -mid(y), none = () => 0;      // (the middle of the blade: z over y)
const upright = (deg, {hw, y0, y1}, uv, off = 0) => { const c = Math.cos(deg * D), s = Math.sin(deg * D); return card([-s * off, (y0 + y1) / 2, c * off], [c * hw, 0, s * hw], [0, (y1 - y0) / 2, 0], uv, SCALE.v_g); };      // (as in phase 1: a card through the axis, or `off` in front of a flat)
const GL = {px: 40, y0: 2.3, y1: 5.1, hw: .6}, GH = {px: 40, y0: 2.2, y1: 5.2, hw: .9}, FLAT = .05;
// the two pictures of a long blade, for whatever cards wear them (the great sword of phase 3 does too: raiden_volt3.mjs). frame: the measures of the cards on the glaive
export const LONG = {frame: {low: GL, high: GH},
  low: cards => crawl({...GL, lean: [mid, back, none], from: [2.45, 2.6, 2.5], to: [4.86, 4.8, 4.3], depth: 5, cards}),
  high: cards => coil({...GH, lean: [mid, back, none, none], from: [2.4, 2.4, 2.5, 2.6], to: [4.88, 4.88, 4.35, 4.3], depth: 5, leap: {y: 2.6, h: 2.1, reach: [.28, .55], rise: [-.1, .55], top: 5.1}, cards})};

// ---- the hands: a card lies along the fingers, from [y, z] to [y, z] beside the hand; `out` = across the fingers -----------------------------------------------------------------------
const laid = ({hw}, [x0, y0, z0], [x1, y1, z1], across, uv, side) => { const m = v => [side * v[0], v[1], v[2]], a = [x0, y0, z0], b = [x1, y1, z1]; return card(m(mul(add(a, b), .5)), m(mul(across, hw)), m(mul(add(b, mul(a, -1)), .5)), uv, SCALE.v_l); };
const HL = {px: 50, y0: -.08, y1: 1.28, hw: .3}, HH = {px: 50, y0: -.08, y1: 1.28, hw: .5};
// over the back of the hand, over the fingers on the palm's side, along the striking edge; `high` has one more, upright on the back of the hand
const cards = (o, side) => uv => [laid(o, [0, -.26, o.y0], [0, -.14, o.y1], [1, 0, 0], uv('a'), side), laid(o, [0, .24, o.y0], [0, .13, o.y1], [1, 0, 0], uv('b'), side), laid(o, [-.5, 0, o.y0], [-.46, 0, o.y1], [0, 1, 0], uv('c'), side), ...(o === HH ? [laid(o, [.1, 0, o.y0], [.1, 0, o.y1], [0, -1, 0], uv('d'), side)] : [])];
const ring = line([[0, -.2], [.5, -.14], [1.15, .02]]), fore = line([[.4, .16], [1.15, .1]]), above = line([[0, .27], [.6, .2], [1.15, .13]]);

export function buildVolt2(rp) {
  const S = {
    g_low: LONG.low(uv => [upright(90, GL, uv('a'), FLAT), upright(-90, GL, uv('b'), FLAT), upright(0, GL, uv('c'))]),
    g_high: LONG.high(uv => [upright(90, GH, uv('a'), FLAT), upright(-90, GH, uv('b'), FLAT), upright(28, GH, uv('c')), upright(-28, GH, uv('d'))]),
    hand_low: crawl({...HL, lean: [ring, fore, none], from: [0, .42, .02], to: [1.12, 1.16, .92], cards: cards(HL, 1)}),
    hand_high: coil({...HH, lean: [ring, fore, none, above], from: [-.02, .4, 0, .1], to: [1.14, 1.18, .94, 1.16], leap: {y: .2, h: .8, reach: [.14, .28], rise: [-.05, .24], top: 1.24}, cards: cards(HH, 1)}),
  }, ids = [], say = [];
  for (const [n, L] of Object.entries(S)) {
    const s = sheet(L), l = n.split('_')[1], o = l === 'low' ? HL : HH;
    ids.push(write(rp, 'raiden/volt2', n, s, n.startsWith('hand') ? {[`l_${l}`]: s.elements, [`r_${l}`]: sheet({...L, cards: cards(o, -1)}).elements} : undefined));
    say.push(`${n} ${s.elements.length} cards, ${s.w}x${s.h} x ${s.n}`);
  }
  save(path.join(rp, 'assets/rlk/items/raiden/volt/off.json'), {model: {type: 'minecraft:empty'}}); atlas(rp, ids); console.log(`volt2: ${say.join('; ')}`);
}
