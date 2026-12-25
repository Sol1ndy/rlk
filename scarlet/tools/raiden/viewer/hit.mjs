// node tools/raiden/viewer/hit.mjs <phase> [--f 0,.25,.5,.75] [--all] [--part a,b] [--min n]: which parts pass through each other in the stance (every face against every face of the other parts, in the world, at the given moments of the breathing loop).
// One line for a pair: how many pairs of faces cross, the longest crossing in blocks, the box in the world where it happens. Pairs that meet in a joint on purpose are left out; --all shows them too.
import path from 'node:path';
import fs from 'node:fs';
const here = path.dirname(new URL(import.meta.url).pathname), K = path.join(here, '..'), arg = (n, d) => { const i = process.argv.indexOf(n); return i < 0 ? d : process.argv[i + 1]; };
const {add, sub, mul, dot, cross, len, qr, mesh} = await import(path.join(K, 'raiden_kit.mjs')), {skinBody} = await import(path.join(K, 'raiden_skin.mjs')), RIG = await import(path.join(K, 'raiden_rig.mjs'));
const ph = +process.argv[2], F = arg('--f', '0,.25,.5,.75').split(',').map(Number), all = process.argv.includes('--all'), part = arg('--part', '').split(',').filter(Boolean), min = +arg('--min', 1);
for (const kv of arg('--set', '').split(';').filter(Boolean)) { const [k, v] = kv.split('='); RIG['P' + ph][k] = JSON.parse(v); } if (ph === 2) RIG.P2.gE = RIG.bend(RIG.P2.gS, RIG.P2.gH, RIG.P2.gP, ...RIG.P2.gL);   // --set "pole=[-0.1,-1,-0.4];sock=0.55": another number of the rig, for a trial
const FILES = {2: ['arm', 'glaive', 'arms', 'hands', 'halo', 'body'], 3: ['body', 'disc', 'arms', 'blade']};
const J = {3: 'yoke:pa1_up yoke:pa2_up yoke:pa3_up yoke:torso yoke:disc_a yoke:disc_b disc_a:disc_b pa1_up:pa1_fo pa2_up:pa2_fo pa3_up:pa3_fo pa1_fo:pa1_ha pa2_fo:pa2_ha pa3_fo:pa3_ha pa3_ha:blade'}[ph] || 'g_upper:g_sode g_upper:g_fore g_fore:g_hand g_hand:glaive ra1_up:ra1_fo ra2_up:ra2_fo ra3_up:ra3_fo halo:ra1_up halo:ra2_up halo:ra3_up halo:g_upper halo:torso';
const joint = new Set((J + ' torso:pelvis torso:head torso:arm_l torso:arm_r arm_l:fore_l arm_r:fore_r pelvis:thigh_l pelvis:thigh_r thigh_l:shin_l thigh_r:shin_r head:braid pelvis:tl_l pelvis:tl_r torso:tl_l torso:tl_r tl_l:tl_r thigh_l:thigh_r torso:so_l torso:so_r arm_l:so_l arm_r:so_r').split(' ').flatMap(p => [p, p.split(':').reverse().join(':')]));
const P = skinBody('skin.png'); for (const f of FILES[ph]) { const q = path.join(K, `raiden_p${ph}_${f}.mjs`); if (!fs.existsSync(q)) continue; for (const [n, m] of Object.entries((await import(q)).models(ph).parts)) P[n] = P[n] ? mesh().add(P[n], m) : m; }
const tri = (a, b, T) => { const d = sub(b, a), e1 = sub(T[1], T[0]), e2 = sub(T[2], T[0]), h = cross(d, e2), A = dot(e1, h); if (Math.abs(A) < 1e-12) return null; const s = sub(a, T[0]), u = dot(s, h) / A; if (u < 0 || u > 1) return null; const q = cross(s, e1), v = dot(d, q) / A; if (v < 0 || u + v > 1) return null; const t = dot(e2, q) / A; return t < 0 || t > 1 ? null : add(a, mul(d, t)); };
const out = {};
for (const f of F) {
  const S = RIG['solve' + ph](RIG['pose' + ph](f)), L = [];
  for (const [n, m] of Object.entries(P)) { const s = S[n]; if (!s) continue; for (const q of m.f) { let p = q.P; if (q.poly) { const [a, b, , d] = p; p = q.poly.map(([u, v]) => add(a, add(mul(sub(d, a), u), mul(sub(b, a), v)))); } p = p.map(v => add(s.t, qr(s.q, [v[0] * s.s[0], v[1] * s.s[1], v[2] * s.s[2]]))); const T = []; for (let i = 1; i + 1 < p.length; i++) T.push([p[0], p[i], p[i + 1]]); L.push({n, p, T, lo: [0, 1, 2].map(k => Math.min(...p.map(v => v[k]))), hi: [0, 1, 2].map(k => Math.max(...p.map(v => v[k])))}); } }
  L.sort((a, b) => a.lo[0] - b.lo[0]);
  for (let i = 0; i < L.length; i++) for (let j = i + 1; j < L.length && L[j].lo[0] <= L[i].hi[0]; j++) {
    const a = L[i], b = L[j]; if (a.n === b.n || a.lo[1] > b.hi[1] || b.lo[1] > a.hi[1] || a.lo[2] > b.hi[2] || b.lo[2] > a.hi[2]) continue;
    const key = [a.n, b.n].sort().join(' x '); if (!all && joint.has(a.n + ':' + b.n)) continue; if (part.length && !part.includes(a.n) && !part.includes(b.n)) continue;
    const X = []; for (const [p, T] of [[a.p, b.T], [b.p, a.T]]) p.forEach((v, k) => { const w = p[(k + 1) % p.length]; for (const t of T) { const x = tri(v, w, t); if (x) { X.push(x); break; } } });
    if (X.length < 2) continue; let l = 0; for (const p of X) for (const q of X) l = Math.max(l, len(sub(p, q))); if (l < .012) continue;
    const o = out[key] ??= {n: {}, l: 0, lo: [9, 9, 9], hi: [-9, -9, -9]}; o.n[f] = (o.n[f] || 0) + 1; o.l = Math.max(o.l, l); for (const p of X) for (let k = 0; k < 3; k++) { o.lo[k] = Math.min(o.lo[k], p[k]); o.hi[k] = Math.max(o.hi[k], p[k]); }
  }
}
const rows = Object.entries(out).map(([k, o]) => [k, Math.max(...Object.values(o.n)), o]).filter(r => r[1] >= min).sort((a, b) => b[1] - a[1]);
for (const [k, n, o] of rows) console.log(k.padEnd(20), String(n).padStart(4), 'faces, longest', o.l.toFixed(2), ' world', o.lo.map(v => v.toFixed(2)).join(' '), '..', o.hi.map(v => v.toFixed(2)).join(' '));
console.log(rows.length, 'pairs of parts pass through each other at phase', ph);
