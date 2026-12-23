// 그림 파일(PNG)을 쓰는 코드, 색 도우미, 그리는 함수. 플레이어의 칼(player_sword.mjs)과 보스 리그(mboss_paint_lib.mjs)가 같이 쓴다.
// Node 의 표준 모듈(zlib)만 쓰므로 `node tools/build_player_rig.mjs --resourcepack <rp>` 에 따로 설치할 것이 없다.
//
// 칼의 그림은 assets/rlk/textures/player_motion/weapons/<이름>.png 로 쓰고 assets/minecraft/atlases/items.json 에 더한다(더하기만 한다. 다른
// 항목은 그대로 둔다). 픽셀 하나를 4 x 4 번 찍어 평균을 낸다. 그리는 함수의 (u, v): u 는 그림의 왼쪽 0 → 오른쪽 1, v 는 위 0 → 아래 1.
import fs from 'node:fs';
import path from 'node:path';
import zlib from 'node:zlib';
import {playerSwordSprites} from './player_sword.mjs';

const CRC = (() => {
  const t = new Uint32Array(256);
  for (let n = 0; n < 256; n++) {
    let c = n;
    for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1;
    t[n] = c >>> 0;
  }
  return t;
})();
const crc32 = buf => {
  let c = 0xffffffff;
  for (const b of buf) c = CRC[(c ^ b) & 0xff] ^ (c >>> 8);
  return (c ^ 0xffffffff) >>> 0;
};
export function png(w, h, rgba) {
  const chunk = (type, data) => {
    const len = Buffer.alloc(4); len.writeUInt32BE(data.length);
    const td = Buffer.concat([Buffer.from(type, 'ascii'), data]);
    const crc = Buffer.alloc(4); crc.writeUInt32BE(crc32(td));
    return Buffer.concat([len, td, crc]);
  };
  const ihdr = Buffer.alloc(13);
  ihdr.writeUInt32BE(w, 0); ihdr.writeUInt32BE(h, 4); ihdr[8] = 8; ihdr[9] = 6;
  const raw = Buffer.alloc((w * 4 + 1) * h);
  for (let y = 0; y < h; y++) {
    raw[y * (w * 4 + 1)] = 0;
    rgba.copy(raw, y * (w * 4 + 1) + 1, y * w * 4, (y + 1) * w * 4);
  }
  return Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk('IHDR', ihdr),
    chunk('IDAT', zlib.deflateSync(raw, {level: 9})), chunk('IEND', Buffer.alloc(0))]);
}

// ---- small colour helpers --------------------------------------------------------------
export const hex = s => [parseInt(s.slice(1, 3), 16), parseInt(s.slice(3, 5), 16), parseInt(s.slice(5, 7), 16), 255];
export const clamp = (x, a = 0, b = 1) => Math.min(b, Math.max(a, x));
export const smooth = (e0, e1, x) => { const t = clamp((x - e0) / (e1 - e0)); return t * t * (3 - 2 * t); };
export const mix = (a, b, t) => a.map((v, i) => v + (b[i] - v) * t);
// Deterministic value noise.
export function noise2(seed) {
  const h = (x, y) => { let n = (x * 374761393 + y * 668265263 + seed * 2246822519) | 0; n = (n ^ (n >>> 13)) * 1274126177 | 0; return ((n ^ (n >>> 16)) >>> 0) / 4294967295; };
  return (x, y) => {
    const xi = Math.floor(x), yi = Math.floor(y), xf = x - xi, yf = y - yi;
    const sx = xf * xf * (3 - 2 * xf), sy = yf * yf * (3 - 2 * yf);
    const a = h(xi, yi), b = h(xi + 1, yi), c = h(xi, yi + 1), d = h(xi + 1, yi + 1);
    return a + (b - a) * sx + (c - a) * sy + (a - b - c + d) * sx * sy;
  };
}
export function fbm(seed) { const n = noise2(seed); return (x, y) => .5 * n(x, y) + .25 * n(2 * x + 7, 2 * y + 3) + .125 * n(4 * x + 1, 4 * y + 9) + .125 * n(8 * x + 5, 8 * y + 2); }

export function paint(w, h, fn, ss = 4) {
  const buf = Buffer.alloc(w * h * 4);
  for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) {
    const acc = [0, 0, 0, 0];
    for (let j = 0; j < ss; j++) for (let i = 0; i < ss; i++) {
      const c = fn((x + (i + .5) / ss) / w, (y + (j + .5) / ss) / h);
      const a = c[3] / 255;
      acc[0] += c[0] * a; acc[1] += c[1] * a; acc[2] += c[2] * a; acc[3] += a;
    }
    const o = (y * w + x) * 4, n = ss * ss;
    const alpha = acc[3] / n;
    buf[o + 3] = alpha < .5 ? 0 : 255;   // cutout: opaque or fully transparent
    for (let k = 0; k < 3; k++) buf[o + k] = Math.round(clamp(acc[3] > 0 ? acc[k] / acc[3] : 0, 0, 255));
  }
  return buf;
}

export const TRANSPARENT = [0, 0, 0, 0];

export const spriteId = name => 'rlk:player_motion/weapons/' + name;

export function paintWeaponTextures(rp) {
  const dir = path.join(rp, 'assets/rlk/textures/player_motion/weapons');
  fs.mkdirSync(dir, {recursive: true});
  // player_sword.mjs reuses the helpers above: its sprites are built here (not at module load) because the modules import each other.
  const sprites = playerSwordSprites();
  for (const [name, [w, h, fn]] of Object.entries(sprites)) fs.writeFileSync(path.join(dir, name + '.png'), png(w, h, paint(w, h, fn)));
  const atlasPath = path.join(rp, 'assets/minecraft/atlases/items.json');
  const atlas = fs.existsSync(atlasPath) ? JSON.parse(fs.readFileSync(atlasPath, 'utf8')) : {sources: []};
  const known = new Set(atlas.sources.map(s => s.sprite || s.resource));
  for (const name of Object.keys(sprites)) {
    const id = spriteId(name);
    if (!known.has(id)) atlas.sources.push({type: 'minecraft:single', resource: id});
  }
  fs.mkdirSync(path.dirname(atlasPath), {recursive: true});
  fs.writeFileSync(atlasPath, JSON.stringify(atlas, null, 2) + '\n');
  return Object.keys(sprites).length;
}
