// Pictures of a clip of the third phase without the game: a sheet of frames (needs Playwright with Chromium; PLAYWRIGHT=<folder of the module> if node does not find it).
// node tools/raiden/viewer/clip3.mjs <clip> <out.png> [--t 0:146:4 | --t 26,30,34 | --t h1-4:h1+4:1] [--cam fight|side|front|top|q|ql|back, several with commas] [--cell 400x225] [--cols 6] [--shift 0] [--trail 6] [--zoom 1] [--clean 1]
//   fight  what the player sees in play: the lens stands 2.7 over the floor, 3.48 behind the avatar, and looks 5.6 degrees down, field of view 70, 16:9. The avatar (grey, with a sword) stands at z 2.4
//   side   from her right (the player is on the right of the picture), 11 b wide. front, back, top (the player at the bottom), q = three-quarter from her front right, ql = from her front left
//   --at x,y,z: this camera looks at that place (with --zoom: a detail)
// --t: ticks (real numbers), events of the clip with + and -, from:to:step, or several of these with commas. --shift: added to every tick (.5 = between the ticks). --trail: how many ticks of the way of the sword's tip (red) and of the middles of
// open black hands (blue) are drawn. --zoom 2: twice as near. --clean: no floor, no writing. A red frame = the tick of a hit, a yellow one = the tick of a star.
// Instead of a clip a file x.mjs may be given, `export default [{name, ...channels}, ...]`: every entry is drawn as one still pose (the quiet stance with these channels changed), and what is wrong with it is printed.
// The models are made once and kept in the temporary folder until one of their sources changes. If they cannot be made (somebody is writing on them) the last ones that could be made are taken.
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import crypto from 'node:crypto';
import {createRequire} from 'node:module';
import {bakeParts, png} from '../raiden_kit.mjs';
import {bakeElements} from './bake.mjs';
import {pack} from './pack.mjs';
import {CLIPS3, points3, tickOf, still, inspect} from '../raiden3_clips.mjs';
const A = process.argv.slice(2), O = {}, S = []; for (let i = 0; i < A.length; i++) if (A[i].startsWith('--')) O[A[i].slice(2)] = A[++i]; else S.push(A[i]);
const [clip, out] = S, HERE = path.dirname(new URL(import.meta.url).pathname), SKETCH = clip?.endsWith('.mjs') ? (await import(path.resolve(clip))).default : null, C = SKETCH ? {len: 0, loop: null, events: {}} : CLIPS3[clip]; if (!C || !out) { console.log(`clip3.mjs <clip> <out.png> …; clips: ${Object.keys(CLIPS3).join(' ')}`); process.exit(1); }
const [cw, ch] = (O.cell || '400x225').split('x').map(Number), trail = +(O.trail ?? 6), cams = (O.cam || 'fight').split(','), zoom = +(O.zoom || 1), shift = +(O.shift || 0);
const tk = x => /^[a-z]/.test(x) ? tickOf(clip, x) : +x, T = String(O.t || `0:${C.len}:4`).split(',').flatMap(s => { if (!s.includes(':')) return [tk(s)]; const [a, b, k] = s.split(':'), L = []; for (let t = tk(a); t <= tk(b) + 1e-6; t += +(k || 4)) L.push(t); return L; }).map(t => t + shift);

// ---- the models: all parts and all their states, baked as the generator bakes them, once ---------------------------------------------------------------------------
const srcs = fs.readdirSync(path.join(HERE, '..')).filter(f => /^(raiden_(kit|skin|wear|blade|parts|rig|p3_\w+)|mats)\.mjs$|^skin\.png$/.test(f)).map(f => path.join(HERE, '..', f)), key = crypto.createHash('md5').update(srcs.map(f => f + fs.statSync(f).mtimeMs).join('|') + '3').digest('hex').slice(0, 12), DIR = os.tmpdir(); let B = path.join(DIR, 'raiden3_clip_' + key);
if (!fs.existsSync(B + '.done')) try {
  const P = await (await import('../raiden_parts.mjs')).assemble(3), rp = B + '_rp', r = bakeParts(P, 'rlk:p3', {width: 1024}), dir = path.join(rp, 'assets/rlk/textures'); fs.mkdirSync(dir, {recursive: true}); fs.writeFileSync(path.join(dir, 'p3.png'), png(r.sheet.w, r.sheet.h, r.sheet.px));
  pack([{id: 'p3', rp, parts: Object.entries(r.models).map(([n, m]) => ({name: n, t: [0, 0, 0], q: [0, 0, 0, 1], s: [P[n].scale, P[n].scale, P[n].scale], mark: true, quads: bakeElements(m.elements, () => m.textures[0])}))}], B); fs.rmSync(rp, {recursive: true, force: true}); fs.writeFileSync(B + '.done', '');
  // two bundles are kept, no more
  const old = fs.readdirSync(DIR).filter(f => /^raiden3_clip_\w+\.done$/.test(f)).map(f => [f.slice(0, -5), fs.statSync(path.join(DIR, f)).mtimeMs]).sort((a, b) => b[1] - a[1]).slice(2); for (const [f] of old) for (const e of ['.done', '.bin', '.json', '.png']) fs.rmSync(path.join(DIR, f + e), {force: true});
} catch (e) { const L = fs.readdirSync(DIR).filter(f => /^raiden3_clip_\w+\.done$/.test(f)).map(f => [f, fs.statSync(path.join(DIR, f)).mtimeMs]).sort((a, b) => b[1] - a[1]); if (!L.length) throw e; B = path.join(DIR, L[0][0].slice(0, -5)); console.log('the models cannot be made now (' + e.message.slice(0, 90) + '): the last good ones are shown'); }
const head = JSON.parse(fs.readFileSync(B + '.json')), names = head.models[0].parts.map(p => p.name), have = new Set(names), scale = Object.fromEntries(head.models[0].parts.map(p => [p.name, p.s[0]])), STATE = /^(pa[123]_ha)_(\w+)$/;
// which mesh stands for a black hand: the one of its shape
const HA = ['pa1_ha', 'pa2_ha', 'pa3_ha'], dress = (o, it) => { const m = {}; for (const k of HA) { const n = `${k}_${it[k]}`; m[have.has(n) ? n : k] = k; } return names.map(n => { const k = m[n] || (STATE.test(n) || HA.includes(n) ? null : n), p = k && o[k]; return p && p.s[0] > 1e-4 ? {t: p.t, q: p.q, s: p.s.map(x => x * scale[n])} : null; }); };

// ---- the frames ------------------------------------------------------------------------------------------------------------------------------------------------
const evs = Object.entries(C.events), frames = SKETCH ? SKETCH.map((ch, i) => {
  const r = still(ch), P = points3(r.parts, r.items), I = r.info, f = v => v.map(x => x.toFixed(2)).join(' '); console.log(`${ch.name || i}: tip ${f(P.tip)}, butt ${f(P.butt)}, ${Object.entries(I.arms).filter(([, a]) => a.pl.lie < .9).map(([k, a]) => `${k} bend ${a.wrist | 0} fold ${a.inside | 0}`).join(', ')}`);
  for (const [w, v, x] of inspect(r)) console.log(`   !! ${w} ${v.toFixed(2)} ${x}`); return {t: i, poses: dress(r.parts, r.items), ways: [], label: ch.name || String(i), ev: ''}; }) : T.map(t => { const o = C.sample(t), it = C.items(t), W = {tip: [], a1: [], a2: [], a3: []};
  for (let k = trail * 4; k >= 0; k--) { const u = t - k / 4; if (!C.loop && u < 0) continue; const i2 = C.items(u), p = points3(C.sample(u), i2); W.tip.push(p.tip); for (const h of ['a1', 'a2', 'a3']) if (i2[`p${h}_ha`] === 'palm') W[h].push(p['palm_' + h]); }
  return {t, poses: dress(o, it), ways: [[W.tip, '200,30,40'], ...['a1', 'a2', 'a3'].map(h => [W[h], '30,60,190'])], label: `${+t.toFixed(2)}`, ev: evs.filter(([, e]) => Math.abs(e - t) < .3).map(([n]) => n).join(' ')}; });
// the player's own view (tools/mboss_lib.py CAM_HOME_*): they sit on a small seat over the head of the avatar, the lens 3.48 behind that eye, 5.6 degrees down
const pitch = 5.625 * Math.PI / 180, PZ = 2.4, eye = [0, 2.25625 + 1.62 * .0625, PZ], wide = (d, f) => ({fov: 2 * Math.atan(d * ch / cw / 2 / f) * 180 / Math.PI}), CAM = {
  fight: {eye: [0, eye[1] + 3.5 * Math.sin(pitch), eye[2] + 3.5 * Math.cos(pitch)], at: eye, fov: 70 / zoom, man: true}, side: {eye: [-20, 2.75, 1.0], at: [0, 2.75, 1.0], ...wide(11 / zoom, 20), man: true}, front: {eye: [0, 2.75, 20], at: [0, 2.75, 0], ...wide(11 / zoom, 20)}, back: {eye: [0, 2.75, -20], at: [0, 2.75, 0], ...wide(11 / zoom, 20)},
  top: {eye: [0, 22, 1.01], at: [0, 0, 1.0], ...wide(12 / zoom, 22), man: true}, q: {eye: [-10.5, 5.2, 10.8], at: [0, 2.5, .4], ...wide(10.5 / zoom, 15.8), man: true}, ql: {eye: [10.5, 5.2, 10.8], at: [0, 2.5, .4], ...wide(10.5 / zoom, 15.8), man: true}};
if (O.at) for (const c of cams) { const p = O.at.split(',').map(Number), k = CAM[c]; if (c === 'fight') k.at = p; else { const d = [0, 1, 2].map(i => p[i] - k.at[i]); k.eye = k.eye.map((x, i) => x + d[i]); k.at = p; } }
const views = cams.flatMap(c => { if (!CAM[c]) throw new Error('no camera ' + c); return frames.map((f, i) => ({f: i, cam: CAM[c], name: c})); }), cols = +(O.cols || Math.min(6, frames.length)), rowsOf = Math.ceil(frames.length / cols), rows = rowsOf * cams.length, W = cw * cols, H = ch * rows, ss = Math.min(+(O.ss || 2), 8000 / W, 8000 / H);
const {chromium} = createRequire(import.meta.url)(process.env.PLAYWRIGHT || (() => { try { createRequire(import.meta.url).resolve('playwright'); return 'playwright'; } catch { return '/opt/node22/lib/node_modules/playwright'; } })());
const b = await chromium.launch({args: ['--use-gl=angle', '--use-angle=swiftshader', '--enable-unsafe-swiftshader', '--ignore-gpu-blocklist']}), p = await b.newPage({viewport: {width: W, height: H}});
p.on('console', m => { if (!/GL Driver/.test(m.text())) console.log('page:', m.text()); }); p.on('pageerror', e => console.log('page error:', e.message));
await p.setContent(`<body style="margin:0;background:#999"><canvas id=c width=${W * ss} height=${H * ss} style="position:absolute;left:0;top:0;width:${W}px;height:${H}px"></canvas><canvas id=d width=${W * ss} height=${H * ss} style="position:absolute;left:0;top:0;width:${W}px;height:${H}px"></canvas><script>${fs.readFileSync(HERE + '/gl.js', 'utf8')}</script></body>`);
await p.evaluate(async ({head, bin, png, frames, views, cw, ch, cols, rows, rowsOf, ss, shade, clean, n}) => {
  const raw = atob(bin), u = new Uint8Array(raw.length); for (let i = 0; i < raw.length; i++) u[i] = raw.charCodeAt(i); const img = await createImageBitmap(await (await fetch('data:image/png;base64,' + png)).blob(), {premultiplyAlpha: 'none', colorSpaceConversion: 'none'});
  const G = makeGL(document.getElementById('c'), head, u.buffer, img, {shade}), gl = G.gl, sh = (t, s) => { const x = gl.createShader(t); gl.shaderSource(x, s); gl.compileShader(x); return x; }, P = gl.createProgram();
  gl.attachShader(P, sh(gl.VERTEX_SHADER, '#version 300 es\nlayout(location=0) in vec3 a; layout(location=1) in vec3 c; uniform mat4 m; out vec3 k; void main(){ k=c; gl_Position=m*vec4(a,1.); }')); gl.attachShader(P, sh(gl.FRAGMENT_SHADER, '#version 300 es\nprecision mediump float; in vec3 k; out vec4 o; void main(){ o=vec4(k,1.); }')); gl.linkProgram(P);
  const quad = (L, a, b, c, d, k) => { for (const v of [a, b, c, a, c, d]) L.push(...v, ...k); };
  const cube = (L, lo, hi, k) => { const [x, y, z] = lo, [X, Y, Z] = hi, c = f => k.map(v => v * f); quad(L, [x, y, Z], [X, y, Z], [X, Y, Z], [x, Y, Z], c(.8)); quad(L, [X, y, z], [x, y, z], [x, Y, z], [X, Y, z], c(.8)); quad(L, [X, y, Z], [X, y, z], [X, Y, z], [X, Y, Z], c(.62)); quad(L, [x, y, z], [x, y, Z], [x, Y, Z], [x, Y, z], c(.62)); quad(L, [x, Y, Z], [X, Y, Z], [X, Y, z], [x, Y, z], c(1)); quad(L, [x, y, z], [X, y, z], [X, y, Z], [x, y, Z], c(.5)); };
  // the floor with a line at every block (thicker through her feet), the player in grey: a body of 1.8 blocks (as large as a player is drawn) with a sword at the right side
  const floor = [], man = [], ln = (a, b, w, k) => a[0] === b[0] ? quad(floor, [a[0] - w, .002, a[2]], [a[0] - w, .002, b[2]], [a[0] + w, .002, b[2]], [a[0] + w, .002, a[2]], k) : quad(floor, [a[0], .002, a[2] - w], [a[0], .002, a[2] + w], [b[0], .002, a[2] + w], [b[0], .002, a[2] - w], k);
  quad(floor, [-9, 0, -8], [-9, 0, 9], [9, 0, 9], [9, 0, -8], [.50, .53, .50]); for (let i = -9; i <= 9; i++) { ln([i, 0, -8], [i, 0, 9], i ? .008 : .016, [.36, .39, .37]); if (i >= -8) ln([-9, 0, i], [9, 0, i], i ? .008 : .016, [.36, .39, .37]); }
  { const k = .9375 / 16, z = 2.4, g = [.52, .54, .58], q = (a, b, c) => cube(man, [a[0] * k, a[1] * k, z + a[2] * k], [b[0] * k, b[1] * k, z + b[2] * k], c); q([-4, 0, -2], [-.1, 12, 2], g); q([.1, 0, -2], [4, 12, 2], g); q([-4, 12, -2], [4, 24, 2], [.60, .62, .66]); q([-8, 12, -2], [-4.1, 24, 2], g); q([4.1, 12, -2], [8, 24, 2], g); q([-4, 24, -4], [4, 32, 4], [.66, .67, .70]); q([5.6, 11, -14], [6.4, 13, -1], [.34, .36, .42]); }
  const vaos = [floor, man].map(L => { const v = gl.createVertexArray(); gl.bindVertexArray(v); const b = gl.createBuffer(); gl.bindBuffer(gl.ARRAY_BUFFER, b); gl.bufferData(gl.ARRAY_BUFFER, new Float32Array(L), gl.STATIC_DRAW); gl.enableVertexAttribArray(0); gl.vertexAttribPointer(0, 3, gl.FLOAT, false, 24, 0); gl.enableVertexAttribArray(1); gl.vertexAttribPointer(1, 3, gl.FLOAT, false, 24, 12); gl.bindVertexArray(null); return [v, L.length / 6]; });
  const x2 = document.getElementById('d').getContext('2d'); x2.scale(ss, ss);
  views.forEach((v, i) => {
    const block = Math.floor(i / n), j = i % n, c = j % cols, r = block * rowsOf + Math.floor(j / cols), F = frames[v.f], cam = v.cam, at = {w: cw * ss, h: ch * ss, x: c * cw * ss, y: (rows - 1 - r) * ch * ss};
    G.draw(head.models[0], cam, {...at, bg: [.62, .66, .70], poses: F.poses}); const VP = M4.mul(M4.persp(cam.fov, cw / ch, .05, 200), M4.look(cam.eye, cam.at, [0, 1, 0]));
    gl.useProgram(P); gl.disable(gl.CULL_FACE); gl.uniformMatrix4fv(gl.getUniformLocation(P, 'm'), false, VP); vaos.forEach(([a, k], q) => { if (q === 0 && clean) return; if (q === 1 && !cam.man) return; gl.bindVertexArray(a); gl.drawArrays(gl.TRIANGLES, 0, k); }); gl.bindVertexArray(null);
    const pr = p => { const h = [0, 1, 3].map(k => VP[k] * p[0] + VP[4 + k] * p[1] + VP[8 + k] * p[2] + VP[12 + k]); return h[2] < .1 ? null : [c * cw + (h[0] / h[2] * .5 + .5) * cw, r * ch + (.5 - h[1] / h[2] * .5) * ch]; };
    x2.save(); x2.beginPath(); x2.rect(c * cw, r * ch, cw, ch); x2.clip(); for (const [way, rgb] of F.ways) { const W = way.map(pr); for (let k = 1; k < W.length; k++) if (W[k] && W[k - 1]) { x2.strokeStyle = `rgba(${rgb},${.12 + .7 * k / W.length})`; x2.lineWidth = 1.5; x2.beginPath(); x2.moveTo(...W[k - 1]); x2.lineTo(...W[k]); x2.stroke(); } }
    if (!clean) { x2.font = '600 15px sans-serif'; x2.fillStyle = '#111'; x2.fillText(F.label, c * cw + 6, r * ch + 17); if (F.ev) { x2.fillStyle = '#b00018'; x2.fillText(F.ev, c * cw + 44, r * ch + 17); } const hit = /\bh\d/.test(F.ev), star = /\b[sv]\d/.test(F.ev), e = hit || star ? 1.5 : .5; x2.strokeStyle = hit ? '#c00020' : star ? '#e0b000' : 'rgba(0,0,0,.35)'; x2.lineWidth = hit || star ? 3 : 1; x2.strokeRect(c * cw + e, r * ch + e, cw - 2 * e, ch - 2 * e); } x2.restore();
  });
  gl.finish();
}, {head, bin: fs.readFileSync(B + '.bin').toString('base64'), png: fs.readFileSync(B + '.png').toString('base64'), frames, views, cw, ch, cols, rows, rowsOf, ss, shade: fs.readFileSync(HERE + '/../raiden.glsl', 'utf8'), clean: !!O.clean, n: frames.length});
await p.screenshot({path: out}); await b.close(); console.log(out, W + 'x' + H, frames.length + ' frames');
