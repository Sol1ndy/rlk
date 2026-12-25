// node tools/raiden/viewer/mkpage.mjs <bundle> <out.html>: the viewer as one file (positions in 1/8192 b, texels as whole numbers; the shader is the game's include)
import fs from 'node:fs';
import path from 'node:path';
const HERE = path.dirname(new URL(import.meta.url).pathname), [b, out] = process.argv.slice(2), H = JSON.parse(fs.readFileSync(b + '.json')), bin = fs.readFileSync(b + '.bin'), [aw, ah] = H.atlas;
const INFO = {p2: {label: '2페이즈', title: '번개 갑주', dist: 13.6, at: [-.35, 2.46, 0], man: [1.9, 0, 3.0], side: -3.4}, p3: {label: '3페이즈', title: '일심 · 다섯 손, 한 자루', dist: 11.4, at: [-.25, 2.42, 0], man: [1.9, 0, 1.4], side: 4.1}, both: {label: '나란히', title: '', dist: 18, at: [0, 2.5, 0], man: [1.6, 0, 3.0]}};
const V = [], M = []; let off = 0;
for (const m of H.models) { const P = []; for (const p of m.parts) { const a = new Float32Array(bin.buffer, bin.byteOffset + p.off, p.n * 36), o = Buffer.alloc(p.n * 48);
    // (the scale of the part goes into its pose: positions stay small)
    for (let q = 0; q < p.n; q++) { const T = []; for (let k = 0; k < 4; k++) { const i = (q * 4 + k) * 9; T.push([a[i + 6] * aw, a[i + 7] * ah]); }
      for (let k = 0; k < 4; k++) { const i = (q * 4 + k) * 9, w = (q * 4 + k) * 12; for (let c = 0; c < 3; c++) { const v = Math.round(a[i + c] * 8192); if (Math.abs(v) > 32767) throw new Error(p.name + ' too big'); o.writeInt16LE(v, w + c * 2); }
        o.writeUInt16LE(Math.round(T[k][0]), w + 8); o.writeUInt16LE(Math.round(T[k][1]), w + 10); } }
    V.push(o); P.push({name: p.name, off, n: p.n, keys: p.keys}); off += o.length; } M.push({m, P}); }
const verts = off, K = []; let ko = verts;
// (loop: seconds; a key every five ticks)
const models = M.map(({m, P}) => { const steps = m.steps, a = new Float32Array(steps * P.length * 10); P.forEach((p, i) => { const k = m.keys[p.name]; for (let s = 0; s < steps; s++) a.set(k[s], (s * P.length + i) * 10); }); const o = {id: m.id, ...INFO[m.id], steps, loop: steps / 4, keys: ko, side: INFO[m.id].side || 0, parts: P.map(({keys, ...r}) => r)}; K.push(Buffer.from(a.buffer)); ko += a.byteLength; return o; });
// both side by side: the parts of the two in one figure, their keys moved apart
if (models.length > 1) { const steps = Math.max(...models.map(m => m.steps)), all = models.flatMap((m, i) => m.parts.map((p, j) => ({p, key: K[i], n: m.parts.length, j, dx: m.side, own: m.steps}))), a = new Float32Array(steps * all.length * 10); all.forEach((q, i) => { const k = new Float32Array(q.key.buffer, q.key.byteOffset, q.key.length / 4); for (let s = 0; s < steps; s++) { const r = (s % q.own * q.n + q.j) * 10; a.set(k.subarray(r, r + 10), (s * all.length + i) * 10); a[(s * all.length + i) * 10] += q.dx; } });
  K.push(Buffer.from(a.buffer)); models.push({id: 'both', ...INFO.both, steps, loop: steps / 4, keys: ko, parts: all.map(q => q.p)}); ko += a.byteLength; }
const data = {verts, models, bin: Buffer.concat([...V, ...K]).toString('base64'), png: fs.readFileSync(b + '.png').toString('base64')};
let page = fs.readFileSync(path.join(HERE, 'page.html'), 'utf8'); const shade = fs.readFileSync(path.join(HERE, '../raiden.glsl'), 'utf8');
page = page.replace('/*DATA*/null', () => JSON.stringify(data)).replace("/*SHADE*/''", () => JSON.stringify(shade).replace(/</g, '\\u003c'));
fs.writeFileSync(out, page); console.log(out, (page.length / 1024 | 0) + ' KB', models.map(m => `${m.id} ${m.parts.length} parts ${m.parts.reduce((s, p) => s + p.n, 0)} faces`).join(', '));
