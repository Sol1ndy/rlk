// 라이덴's own body: a Minecraft skin (64 x 64, slim arms, both layers) on the boxes of a player, cut at the waist, the elbows and the knees, as 홍련's body is.
// One skin pixel = 1/16 block; nothing is stretched. The skin lies in skin.png (the user's, from the old map, never edited): another skin of the same kind may be put in its place.
// Every part is given in its own frame (D-frame of raiden_kit.mjs, the joint at the origin).
import path from 'node:path';
import {mesh, box, readPng, M} from './raiden_kit.mjs';
const HERE = path.dirname(new URL(import.meta.url).pathname), Q = 1 / 16;
// the places of the boxes on the skin: [u, v, width, height, depth, u and v of the outer layer]
const UV = {head: [0, 0, 8, 8, 8, 32, 0], body: [16, 16, 8, 12, 4, 16, 32], arm_r: [40, 16, 3, 12, 4, 40, 32], arm_l: [32, 48, 3, 12, 4, 48, 48], leg_r: [0, 16, 4, 12, 4, 0, 32], leg_l: [16, 48, 4, 12, 4, 0, 48]};
const SIDES = ['front', 'back', 'left', 'right', 'up', 'down'], cl = (x, n) => Math.min(n - 1, Math.max(0, Math.floor(x + 1e-6)));
const sheet = new Map(), skin = f => { if (!sheet.has(f)) { const s = readPng(path.resolve(HERE, f)); if (s.w !== 64 || s.h !== 64) throw new Error(`${f}: ${s.w} x ${s.h}, a skin has 64 x 64`); sheet.set(f, s); } return sheet.get(f); };
// the pixel (column, row) of a side of the box, columns from left to right as one looks at that side; the top and the underside with the front at the lower edge
const pixel = (S, [u, v, w, , d], side, col, row) => { const x = u + {right: 0, front: d, left: d + w, back: 2 * d + w, up: d, down: d + w}[side] + col, y = v + (side === 'up' || side === 'down' ? row : d + row), i = (y * 64 + x) * 4; return S.px[i + 3] < 128 ? null : [S.px[i], S.px[i + 1], S.px[i + 2]]; };
// the same on the inner layer, which has no holes: an empty pixel takes the colour of the nearest one on its side
const solid = (S, k, side, col, row) => { const [, , w, h, d] = k, nx = side === 'left' || side === 'right' ? d : w, ny = side === 'up' || side === 'down' ? d : h; let best = null, far = 1e9; for (let y = 0; y < ny; y++) for (let x = 0; x < nx; x++) { const r = (x - col) ** 2 + (y - row) ** 2, c = r < far && pixel(S, k, side, x, y); if (c) { best = c; far = r; } } return best; };
// the rows a..b of a box, hung so that row `top` lies at the joint; wide = how much it stands proud of the player's box (pixels), so that two boxes of a joint never share a plane
function limb(S, kind, a, b, top, wide = 0) {
  const K = UV[kind], [, , w, h, d] = K, m = mesh(16);
  for (const [k, e] of [[K, 0], [[K[5], K[6], w, h, d], kind === 'head' ? .5 : .25]]) {
    const at = e ? pixel : solid, X = (w / 2 + e + wide) * Q, Z = (d / 2 + e + wide) * Q, y1 = (top - a + (a ? 0 : e)) * Q, y0 = (top - b - (b < h ? 0 : e)) * Q, P = {};
    for (const s of SIDES) P[s] = c => {
      const x = cl((c.p[0] + X) / (2 * X) * w, w), z = cl((c.p[2] + Z) / (2 * Z) * d, d), y = a + cl((y1 - c.p[1]) / (y1 - y0) * (b - a), b - a); let t;
      if (s === 'up' ? a > 0 : s === 'down' && b < h) { if (e) return {a: false}; t = at(S, k, z >= d / 2 ? 'front' : 'back', z >= d / 2 ? x : w - 1 - x, s === 'up' ? a : b - 1); t = t && t.map(q => q * .8); }        // the cut of a joint: the colour of the pixels around it, a little darker
      else t = at(S, k, s, s === 'left' ? d - 1 - z : s === 'right' ? z : s === 'back' ? w - 1 - x : x, s === 'up' || s === 'down' ? z : y);
      return t ? {c: t, m: M.cloth, w: 0} : {a: false}; };
    const bx = box([-X, y0, -Z], [X, y1, Z], P, {ppb: 16}); bx.f.forEach((f, i) => { const s = SIDES[i]; f.cells = [s === 'left' || s === 'right' ? d : w, s === 'up' || s === 'down' ? d : b - a]; }); m.add(bx);
  }
  return m;
}
// Her eyes are part of the picture. The other faces are the same picture with the lids drawn over them, out of its own pixels: in the rows 4-6 of the front of the head the skin of the brow comes down over the eye and the lashes lie under it.
// row: [the outer pixel of each eye (columns 1 and 6), the inner one (2 and 5)], each [column, row] of the open face. half = on the way between the two
export const FACES = {closed: {4: [[3, 4], [3, 4]], 5: [[5, 3], [3, 4]], 6: [[6, 3], [0, 5]]}, half: {4: [[3, 4], [3, 4]], 5: [[0, 5], [1, 4]]}};
const lids = (S, rows) => { const px = Uint8Array.from(S.px), at = (x, y) => ((8 + y) * 64 + 8 + x) * 4; for (const [y, q] of Object.entries(rows)) for (const x of [1, 2, 5, 6]) { const c = q[x === 2 || x === 5 ? 1 : 0]; px.set(S.px.subarray(at(...c), at(...c) + 4), at(x, +y)); } return {...S, px}; };
export function skinBody(file, face = null) {
  const S = skin(file), J = .02, o = {head: limb(face ? lids(S, FACES[face]) : S, 'head', 0, 8, 8, J), torso: limb(S, 'body', 0, 9, 9), pelvis: limb(S, 'body', 9, 12, 12, -J)};
  for (const s of ['l', 'r']) { o['arm_' + s] = limb(S, 'arm_' + s, 0, 6, 2); o['fore_' + s] = limb(S, 'arm_' + s, 6, 12, 6, J); o['thigh_' + s] = limb(S, 'leg_' + s, 0, 6, 0, -2 * J); o['shin_' + s] = limb(S, 'leg_' + s, 6, 12, 6, J); }
  return o;
}
// the tones of the hair on that skin, from dark to light: from the back of the head, where nothing but hair is drawn (the plait is made of them)
export function hairTones(file, n = 6) {
  const S = skin(file), L = [], lum = c => c[0] * .3 + c[1] * .59 + c[2] * .11; for (let y = 1; y < 7; y++) for (let x = 0; x < 8; x++) { const c = pixel(S, UV.head, 'back', x, y); if (c) L.push(c); }
  L.sort((a, b) => lum(a) - lum(b)); return [...Array(n).keys()].map(i => L[Math.round((L.length - 1) * (.04 + .92 * i / (n - 1)))]);
}
