// Minecraft item models (cuboid elements) -> quads, as an item_display draws them (blocks about the display's origin, turned half round about Y).
import path from 'node:path';
const V = (f, a, b) => ({
  down: [[a[0], a[1], b[2]], [a[0], a[1], a[2]], [b[0], a[1], a[2]], [b[0], a[1], b[2]]],
  up: [[a[0], b[1], a[2]], [a[0], b[1], b[2]], [b[0], b[1], b[2]], [b[0], b[1], a[2]]],
  north: [[b[0], b[1], a[2]], [b[0], a[1], a[2]], [a[0], a[1], a[2]], [a[0], b[1], a[2]]],
  south: [[a[0], b[1], b[2]], [a[0], a[1], b[2]], [b[0], a[1], b[2]], [b[0], b[1], b[2]]],
  west: [[a[0], b[1], a[2]], [a[0], a[1], a[2]], [a[0], a[1], b[2]], [a[0], b[1], b[2]]],
  east: [[b[0], b[1], b[2]], [b[0], a[1], b[2]], [b[0], a[1], a[2]], [b[0], b[1], a[2]]],
})[f];
const N = {down: [0, -1, 0], up: [0, 1, 0], north: [0, 0, -1], south: [0, 0, 1], west: [-1, 0, 0], east: [1, 0, 0]};
const D = Math.PI / 180;
function rotor(r) {
  if (!r) return null;
  const rx = a => { const c = Math.cos(a), s = Math.sin(a); return ([x, y, z]) => [x, y * c - z * s, y * s + z * c]; };
  const ry = a => { const c = Math.cos(a), s = Math.sin(a); return ([x, y, z]) => [x * c + z * s, y, -x * s + z * c]; };
  const rz = a => { const c = Math.cos(a), s = Math.sin(a); return ([x, y, z]) => [x * c - y * s, x * s + y * c, z]; };
  let f;
  if (r.axis) f = {x: rx, y: ry, z: rz}[r.axis](r.angle * D);
  else { const a = rx((r.x || 0) * D), b = ry((r.y || 0) * D), c = rz((r.z || 0) * D); f = v => c(b(a(v))); }        // Rz * Ry * Rx
  if (!r.rescale) return f;
  const k = [[1, 0, 0], [0, 1, 0], [0, 0, 1]].map(e => 1 / Math.max(...f(e).map(Math.abs)));
  return v => f([v[0] * k[0], v[1] * k[1], v[2] * k[2]]);
}
export function bakeElements(els, texOf) {
  const out = [];
  for (const e of els) {
    const R = rotor(e.rotation), O = e.rotation ? e.rotation.origin : [0, 0, 0];
    for (const [f, F] of Object.entries(e.faces)) {
      const uv = F.uv || [0, 0, 16, 16], q = (F.rotation || 0) / 90;
      const P = V(f, e.from, e.to).map(p => { if (R) { const d = R([p[0] - O[0], p[1] - O[1], p[2] - O[2]]); p = [d[0] + O[0], d[1] + O[1], d[2] + O[2]]; } return p; });
      let n = N[f]; if (R) { n = R(n); const L = Math.hypot(...n); n = n.map(x => x / L); }
      // in the display: centred, then turned 180 degrees about Y
      const pos = P.map(p => [-(p[0] / 16 - .5), p[1] / 16 - .5, -(p[2] / 16 - .5)]), nor = [-n[0], n[1], -n[2]];
      const UV = [0, 1, 2, 3].map(i => { const j = (i + q) % 4; return [uv[j === 0 || j === 1 ? 0 : 2] / 16, uv[j === 0 || j === 3 ? 1 : 3] / 16]; });
      out.push({pos, nor, uv: UV, tex: texOf(F.texture), shade: e.shade !== false, tint: F.tintindex != null, light: e.light_emission || 0});
    }
  }
  return out;
}
export const texFile = (rp, id) => { const [ns, p] = id.includes(':') ? id.split(':') : ['minecraft', id]; return path.join(rp, 'assets', ns, 'textures', p + '.png'); };
