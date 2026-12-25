// parts json ({rp, parts:[{name,item,t,q,s,bright,tint,quads}]}) -> bundle for the viewer: one atlas (png) + vertex arrays per part
import fs from 'node:fs';
import {texFile} from './bake.mjs';
import {sheet} from './atlas.mjs';
import {png} from '../raiden_kit.mjs';
export function pack(models, out) {                       // models: [{id, rp, parts, anim?}]
  const files = [], index = new Map();
  for (const m of models) for (const p of m.parts) for (const q of p.quads) { const f = texFile(m.rp, q.tex); if (!index.has(f)) { index.set(f, files.length); files.push(f); } q.f = index.get(f); }
  const {size, rects, px} = sheet(files); fs.writeFileSync(out + '.png', png(size[0], size[1], px));
  const head = {atlas: size, models: []}, chunks = []; let off = 0;
  for (const m of models) {
    const M = {id: m.id, parts: [], ...(m.anim ? {anim: m.anim} : {}), ...(m.meta || {})};
    for (const p of m.parts) {
      const n = p.quads.length, a = new Float32Array(n * 4 * 9);       // pos3 nor3 uv2 flag
      p.quads.forEach((q, i) => {
        const r = rects[q.f], w = r[2], h = r[3]; const cu = (q.uv[0][0] + q.uv[2][0]) / 2, cv = (q.uv[0][1] + q.uv[2][1]) / 2;
        for (let k = 0; k < 4; k++) {
          const u = q.uv[k][0] + (cu - q.uv[k][0]) * 2e-3, v = q.uv[k][1] + (cv - q.uv[k][1]) * 2e-3;
          a.set([...q.pos[k], ...q.nor, (r[0] + u * w) / size[0], (r[1] + v * h) / size[1], q.tint ? (p.mark ? 2 : 1) : 0], (i * 4 + k) * 9);
        }
      });
      const b = Buffer.from(a.buffer); chunks.push(b);
      M.parts.push({name: p.name, item: p.item, t: p.t, q: p.q, s: p.s, bright: p.bright ?? 15, tint: p.tint || null, off, n}); if (p.keys) { (M.keys ??= {})[p.name] = p.keys; M.steps = p.keys.length; } off += b.length;
    }
    head.models.push(M);
  }
  fs.writeFileSync(out + '.json', JSON.stringify(head)); fs.writeFileSync(out + '.bin', Buffer.concat(chunks));
  return head;
}
