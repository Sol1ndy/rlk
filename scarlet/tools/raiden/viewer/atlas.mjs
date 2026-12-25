// The textures of the models on one sheet for the viewer: reads PNG files of 8 bits (RGB, RGBA, grey, palette), lays them one under the other with a texel between.
import fs from 'node:fs';
import zlib from 'node:zlib';
export function readPng(file) {
  const b = fs.readFileSync(file); let p = 8, w = 0, h = 0, type = 6, pal = null, clear = null; const data = [];
  while (p < b.length) { const n = b.readUInt32BE(p), t = b.toString('latin1', p + 4, p + 8), d = b.subarray(p + 8, p + 8 + n); p += n + 12;
    if (t === 'IHDR') { w = d.readUInt32BE(0); h = d.readUInt32BE(4); type = d[9]; if (d[8] !== 8 || d[12]) throw new Error(file + ': only 8 bits, not interlaced'); } else if (t === 'PLTE') pal = d; else if (t === 'tRNS') clear = d; else if (t === 'IDAT') data.push(d); }
  const raw = zlib.inflateSync(Buffer.concat(data)), k = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[type], row = w * k, px = new Uint8Array(w * h * 4), cur = new Uint8Array(row * h);
  for (let y = 0; y < h; y++) { const f = raw[y * (row + 1)]; for (let x = 0; x < row; x++) {
    const v = raw[y * (row + 1) + 1 + x], a = x >= k ? cur[y * row + x - k] : 0, u = y ? cur[(y - 1) * row + x] : 0, c = x >= k && y ? cur[(y - 1) * row + x - k] : 0, e = a + u - c, pa = Math.abs(e - a), pb = Math.abs(e - u), pc = Math.abs(e - c);
    cur[y * row + x] = v + (f === 1 ? a : f === 2 ? u : f === 3 ? a + u >> 1 : f === 4 ? (pa <= pb && pa <= pc ? a : pb <= pc ? u : c) : 0); } }
  for (let i = 0; i < w * h; i++) { const s = cur.subarray(i * k, i * k + k); px.set(type === 6 ? s : type === 2 ? [s[0], s[1], s[2], 255] : type === 3 ? [pal[s[0] * 3], pal[s[0] * 3 + 1], pal[s[0] * 3 + 2], clear && s[0] < clear.length ? clear[s[0]] : 255] : [s[0], s[0], s[0], type === 4 ? s[1] : 255], i * 4); }
  return {w, h, px};
}
export function sheet(files) {
  const I = files.map(readPng), W = Math.max(...I.map(i => i.w)) + 2, H = I.reduce((s, i) => s + i.h + 2, 0), px = Buffer.alloc(W * H * 4), rects = []; let y = 1;
  for (const i of I) { for (let r = 0; r < i.h; r++) px.set(i.px.subarray(r * i.w * 4, (r + 1) * i.w * 4), ((y + r) * W + 1) * 4); rects.push([1, y, i.w, i.h]); y += i.h + 2; }
  return {size: [W, H], rects, px};
}
