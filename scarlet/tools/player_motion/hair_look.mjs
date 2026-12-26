// What the ponytail (hair.mjs) and the hairpin look like: boxes at the skin's own scale (1 px = 1/16 b), painted in the free corner of the skin's picture with the skin's own hair colours.
// Called by build_player_rig.mjs. Model frame like the body's parts: +X her right, +Y up, +Z her back; a link hangs down from its joint [8, 8, 8].
import {LINKS} from './hair.mjs';
import {readPng} from '../raiden/raiden_kit.mjs';
import {png, noise2, hex} from '../weapon_paint.mjs';

// the free field of a slim skin's picture: the hair's back (BACK wide) and its side (EDGE wide), one row per px from the tie to the tip
const AT = [54, 16], BACK = 5, EDGE = 4, ROWS = 26;
const PX = LINKS.map(l => l * 16), START = PX.map((_, i) => PX.slice(0, i).reduce((a, b) => a + b, 0));
const uv = (x0, y0, x1, y1) => [x0, y0, x1, y1].map(v => +(v / 4).toFixed(4));
// a box of a link: x0 .. x1 and z0 .. z1 off its middle, y from the joint downward
function strand(link, x0, x1, z0, z1, y0, y1) {
  const top = AT[1] + 1 + START[link] + y0, low = AT[1] + 1 + START[link] + y1, bx = AT[0] + BACK / 2, ex = AT[0] + BACK + EDGE / 2, f = u => ({uv: u, texture: '#skin', tintindex: 0});
  const T = Math.max(AT[1], top), B = Math.min(AT[1] + ROWS, low);
  return {from: [8 + x0, 8 - y1, 8 + z0].map(v => +v.toFixed(3)), to: [8 + x1, 8 - y0, 8 + z1].map(v => +v.toFixed(3)), faces: {
    south: f(uv(bx + x0, T, bx + x1, B)), north: f(uv(bx - x0, T, bx - x1, B)), east: f(uv(ex + z1, T, ex + z0, B)), west: f(uv(ex + z0, T, ex + z1, B)),
    up: f(uv(bx + x0, T, bx + x1, T + .5)), down: f(uv(bx + x0, B - .5, bx + x1, B))}};
}
// Each link lies over the next one like a layer of hair: its lower ends reach past the joint, uneven, and hide it.
export const linkModels = () => [
  [strand(0, -1.7, 1.7, -1.4, 1.3, -1, 2), strand(0, -2.3, 2.3, -1.7, 1.7, 1.4, 8.3), strand(0, -2.2, -.9, -1.5, 1.6, 8, 9.6), strand(0, -1, .7, -1.5, 1.6, 8, 10.3), strand(0, .6, 2.2, -1.5, 1.6, 8, 9.2)],
  [strand(1, -2, 2, -1.45, 1.45, -1.2, 8.3), strand(1, -1.95, -.7, -1.3, 1.35, 8, 9.9), strand(1, -.8, 1, -1.3, 1.35, 8, 9.3), strand(1, .9, 1.95, -1.3, 1.35, 8, 10.4)],
  [strand(2, -1.85, 1.85, -1.2, 1.2, -1.2, 3.4), strand(2, -1.75, -.6, -1, 1, 3.3, 5.2), strand(2, -.7, .7, -1.05, 1.05, 3.3, 6.2), strand(2, .6, 1.7, -.95, .95, 3.3, 5.8),
    strand(2, -1.35, -.65, -.6, .6, 5.1, 6.6), strand(2, -.55, .25, -.7, .7, 6.1, 8.7), strand(2, .2, .6, -.6, .6, 6.1, 7.5), strand(2, .8, 1.35, -.55, .55, 5.7, 7.7)]];

// ---- the hairpin: her sword, small and black, stuck through the hair at the back of the head (all skins) ----
// Its own frame: +X the pommel, -X the point, the edge below. Painted from six dots of the skin's empty corner.
const STEEL = {dark: [56, 0], flat: [57, 0], edge: [58, 0], wrap: [59, 0], band: [60, 0], bar: [61, 0]}, INK = {dark: '#131418', flat: '#1f2228', edge: '#868d99', wrap: '#0b0c0e', band: '#363a42', bar: '#2a2d34'};
const TURN = {x: 0, y: -14, z: 22.5};
const PIN = [                                                                // [x from, to, half height (or [low, high]), half depth, colour]
  [-7.1, -6.2, [-.42, .06], .16, 'flat'], [-6.3, 2.6, [-.42, .5], .2, 'flat'], [-6.7, 2.6, [-.62, -.4], .12, 'edge'], [2.5, 3.15, 1.6, .62, 'bar'],
  [3.1, 3.9, .5, .5, 'wrap'], [3.85, 4.15, .52, .52, 'band'], [4.1, 4.9, .5, .5, 'wrap'], [4.85, 5.15, .52, .52, 'band'], [5.1, 5.7, .5, .5, 'wrap'], [5.65, 6.5, .78, .78, 'bar']];
const dot = ([x, y]) => uv(x + .25, y + .25, x + .75, y + .75);
const SIDES = ['north', 'south', 'east', 'west', 'up', 'down'];
const pin = at => PIN.map(([x0, x1, h, d, c]) => { const [lo, hi] = Array.isArray(h) ? h : [-h, h]; return {from: [at[0] + x0, at[1] + lo, at[2] - d].map(v => +v.toFixed(3)), to: [at[0] + x1, at[1] + hi, at[2] + d].map(v => +v.toFixed(3)),
  rotation: {origin: at, ...TURN}, faces: Object.fromEntries(SIDES.map(n => [n, {uv: dot(STEEL[c]), texture: '#skin', tintindex: 0}]))}; });
// The lock of hair it goes through: from, to (px of the head's model: it grows out of the head's back, z 12) and where that lock is on the skin's picture (its face to the back).
const LOCK = {
  rapi: {at: [8, 10.6, 13.5], boxes: [[[6.2, 9.2, 11.9], [9.8, 12.0, 14.3], [26, 11.5]]]},
  '2b': {at: [8, 13.2, 13.5], boxes: [[[6.2, 11.8, 11.9], [9.8, 14.6, 14.3], [26, 9.5]]]},
  eve: {at: [8, 14.3, 14.1], boxes: [[[6.1, 12.9, 11.9], [9.9, 15.7, 15.1], null], [[6.5, 12.5, 14.2], [9.5, 15.1, 16.1], null]]}};
export function headBoxes(k) {
  const {at, boxes} = LOCK[k];
  return [...boxes.map(([from, to, spot]) => {
    const w = to[0] - from[0], h = to[1] - from[1], d = to[2] - from[2], [u, v] = spot || [AT[0] + (BACK - w) / 2, AT[1] + 3], f = (...r) => ({uv: uv(...r), texture: '#skin', tintindex: 0});
    return {from, to, faces: {south: f(u, v, u + w, v + h), east: f(u + w - d, v, u + w, v + h), west: f(u, v, u + d, v + h), up: f(u, v, u + w, v + d), down: f(u, v + h - d, u + w, v + h)}};
  }), ...pin(at)];
}

// ---- the picture ----
// Her skin as it comes has the ponytail drawn flat on the back, off to one side, and light spots where it is tied: they go, and the hair of the boxes above is painted in.
const FLAT = [[60, 8, 4, 8], [32, 9, 1, 7], [41, 0, 2, 1], [35, 36, 5, 6]], SPOTS = [[8, 0, 4, 2], [28, 8, 4, 2]], HAIR = [24, 10, 8, 5];      // x, y, w, h
export function paintSkin(file, {hair}) {
  const {w, h, px} = readPng(file), at = (x, y) => (y * w + x) * 4, get = (x, y) => [...px.subarray(at(x, y), at(x, y) + 4)], put = (x, y, c) => px.set([c[0], c[1], c[2], c[3] ?? 255].map(Math.round), at(x, y));
  const light = c => .3 * c[0] + .59 * c[1] + .11 * c[2], each = ([x, y, a, b], f) => { for (let j = 0; j < b; j++) for (let i = 0; i < a; i++) f(x + i, y + j); };
  for (const [n, [x, y]] of Object.entries(STEEL)) put(x, y, hex(INK[n]));
  if (!hair) return png(w, h, Buffer.from(px));
  const tones = []; each(HAIR, (x, y) => { const c = get(x, y); if (light(c) < 110) tones.push(c); }); tones.sort((a, b) => light(a) - light(b));
  const tone = v => { const p = Math.max(0, Math.min(1, v)) * (tones.length - 1), i = Math.min(tones.length - 2, Math.floor(p)); return tones[i].map((c, j) => c + (tones[i + 1][j] - c) * (p - i)); };
  each([AT[0], AT[1], BACK + EDGE, ROWS], (x, y) => { if (get(x, y)[3]) throw new Error(`${file}: the hair's field is not free at ${x}, ${y}`); });
  for (const r of FLAT) each(r, (x, y) => put(x, y, [0, 0, 0, 0]));
  const n = noise2(7);
  for (const r of SPOTS) each(r, (x, y) => { if (light(get(x, y)) > 110) put(x, y, tone(.35 + .4 * n(x * 1.7, y * 1.7))); });
  // smooth strands from the tie to the tip, a broad sheen where the hair bends over
  const strand = [.40, .66, .50, .74, .36, .30, .56, .44, .62], bump = (y, m, s) => Math.exp(-(((y - m) / s) ** 2));
  each([0, 0, BACK + EDGE, ROWS], (x, y) => put(AT[0] + x, AT[1] + y, tone(strand[x] + .5 * (n(x * 3.1, y * .23) - .5) + .26 * bump(y, 6, 2.6) + .14 * bump(y, 15, 3) - .2 * bump(y, 0, 1.4) - .012 * Math.max(0, y - 18))));
  return png(w, h, Buffer.from(px));
}
