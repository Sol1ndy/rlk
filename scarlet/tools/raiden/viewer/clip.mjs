// Pictures of a clip of the first phase without the game: a sheet of frames (needs Playwright with Chromium; PLAYWRIGHT=<folder of the module> if node does not find it).
// node tools/raiden/viewer/clip.mjs <clip> <out.png> [--t 0:118:4 | --t 26,30,34 | --t h1-4:h1+4:1] [--cam fight|side|front|top|q|back, several with commas] [--cell 360x360] [--cols 8] [--shift 0] [--trail 6] [--zoom 1] [--clean 1]
//   fight  what the player sees in play: the lens stands 2.7 over the floor, 3.5 behind the avatar, and looks 5.6 degrees down, field of view 70. The avatar (grey, with a sword) stands at z 2.3 and covers her up to a height of 1.3 there
//   side   from her right (the player is on the right of the picture), front, back, top (the player at the bottom), q = three-quarter from her front right
//   --play 1: she also moves as in the fight. The avatar stands still and looks ahead; where she vanishes and comes back, she stands at the place the module will give her (beside the avatar, far away, in the air), and dashes and falls carry her. Ticks on which nobody sees her
//   are left empty and are marked `gone`. Without it every clip is shown in one place, 2.3 before the avatar.
// --t: ticks (real numbers), events of the clip with + and -, from:to:step, or several of these with commas. --shift: added to every tick (.5 = between the ticks). --trail: how many ticks of the way of the tip are drawn. --zoom 2: twice as near. --clean: no floor, no writing.
// Instead of a clip a file x.mjs may be given, `export default [{name, ...channels}, ...]`: every entry is drawn as one still pose (the guard with these channels changed; feet as foot_l / foot_r: [x, z, yaw]), and what is wrong with it is printed. `near: [x, y, z]` instead of `at`: the nearest place of the right hand that works is looked for and printed. For finding the keys of a clip.
// The models are made once and kept in the temporary folder until one of their sources changes. In the corner of a frame: the tick, and the event at that tick.
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import crypto from 'node:crypto';
import {createRequire} from 'node:module';
import {mesh, box, bakeParts, png, M} from '../raiden_kit.mjs';
import {bakeElements} from './bake.mjs';
import {pack} from './pack.mjs';
import {API, CLIPS, points, tickOf, still, inspect, findGrip} from '../raiden_clips.mjs';
const A = process.argv.slice(2), O = {}, S = []; for (let i = 0; i < A.length; i++) if (A[i].startsWith('--')) O[A[i].slice(2)] = A[++i]; else S.push(A[i]);
const [clip, out] = S, HERE = path.dirname(new URL(import.meta.url).pathname), SKETCH = clip?.endsWith('.mjs') ? (await import(path.resolve(clip))).default : null, C = SKETCH ? {len: 0, loop: null, events: {}} : CLIPS[clip]; if (!C || !out) { console.log(`clip.mjs <clip> <out.png> …; clips: ${Object.keys(CLIPS).join(' ')}`); process.exit(1); }
const [cw, ch] = (O.cell || '360x360').split('x').map(Number), ss = +(O.ss || 2), trail = +(O.trail ?? 6), cams = (O.cam || 'fight').split(','), zoom = +(O.zoom || 1), shift = +(O.shift || 0);
const tk = x => /^[a-z]/.test(x) ? tickOf(clip, x) : +x, T = String(O.t || `0:${C.len}:4`).split(',').flatMap(s => { if (!s.includes(':')) return [tk(s)]; const [a, b, k] = s.split(':'), L = []; for (let t = tk(a); t <= tk(b) + 1e-6; t += +(k || 4)) L.push(t); return L; }).map(t => t + shift);

// ---- the models: her 15 parts, baked as the generator bakes them ----------------------------------------------------------------------------------------------
const srcs = fs.readdirSync(path.join(HERE, '..')).filter(f => /^(raiden_(kit|skin|wear|spear|blade|parts|p1_body)|mats)\.mjs$|^skin\.png$/.test(f)).map(f => path.join(HERE, '..', f)), key = crypto.createHash('md5').update(srcs.map(f => f + fs.statSync(f).mtimeMs).join('|') + '3').digest('hex').slice(0, 12), B = path.join(os.tmpdir(), 'raiden_clip_' + key);
if (!fs.existsSync(B + '.done')) {
  let P; try { P = await (await import('../raiden_parts.mjs')).assemble(1); if (!P.spear) throw new Error('no spear'); } catch (e) {
    // the spear is not there yet: a plain one of the same size
    console.log('stand-in for the spear:', e.message); const {skinBody} = await import('../raiden_skin.mjs'), {plait, hairpin, bow, tail} = await import('../raiden_wear.mjs'), flat = (c, m = M.cloth) => () => ({c, m, w: 2}), t = tail(.42, .062, {lift: .05}), b = skinBody('skin.png');
    b.head.add(hairpin()); b.pelvis.add(bow()); P = Object.fromEntries(Object.entries({...b, braid: plait('skin.png'), tl_l: t, tl_r: t}).map(([n, m]) => [n, {mesh: m, scale: 1}]));
    P.spear = {scale: 2, mesh: mesh().add(box([-.035, -1.6, -.035], [.035, .6, .035], flat([52, 40, 44], M.lacquer)), box([-.012, .6, -.05], [.012, 1.5, .02], flat([120, 126, 138], M.steel)), box([-.008, .6, .02], [.008, 1.6, .06], flat([214, 220, 230], M.steel)))};
  }
  const rp = B + '_rp', r = bakeParts(P, 'rlk:p1', {width: 768}), dir = path.join(rp, 'assets/rlk/textures'); fs.mkdirSync(dir, {recursive: true}); fs.writeFileSync(path.join(dir, 'p1.png'), png(r.sheet.w, r.sheet.h, r.sheet.px));
  pack([{id: 'p1', rp, parts: Object.entries(r.models).map(([n, m]) => ({name: n, t: [0, 0, 0], q: [0, 0, 0, 1], s: [P[n].scale, P[n].scale, P[n].scale], mark: true, quads: bakeElements(m.elements, () => m.textures[0])}))}], B); fs.rmSync(rp, {recursive: true, force: true}); fs.writeFileSync(B + '.done', '');
}
const head = JSON.parse(fs.readFileSync(B + '.json')), names = head.models[0].parts.map(p => p.name), scale = Object.fromEntries(head.models[0].parts.map(p => [p.name, p.s[0]]));

// ---- where she stands (--play) -----------------------------------------------------------------------------------------------------------------------------------------
// place(t): [x, z, yaw] of her body in the picture, the avatar at [0, 2.3], looking to -z. A spot is a distance and an angle on the screen (+ to the right of the picture = +x here, as in SPOTS of the contract); she looks at the avatar.
const play = +(O.play || 0), gone = t => (C.hidden || []).some(([a, b]) => t > a - 1 && t < b + 1), spot = (d, deg) => { const a = deg * Math.PI / 180; return [Math.sin(a) * d, 2.3 - Math.cos(a) * d, -deg]; }, E = C.events, base = {cast: spot(10.5, 0), wave: spot(7.5, 0), pass: spot(7.5, 0)}[clip] || spot(2.4, 0);
const seen = {flash: [spot(2.7, 80)], cast: [spot(2.6, 0)], turn: [spot(2.7, 80)], pass: [spot(7.5, -42), spot(7.5, 42), spot(4.6, 0)], drop: [spot(3, 0)]}[clip] || [], D3 = API.dash?.[clip];
const place = t => { const pairs = Object.entries(E).filter(([k]) => /^a\d$/.test(k)).map(([, a]) => a).sort((a, b) => a - b), n = pairs.filter(a => t >= a - 2).length; let q = n ? seen[n - 1] : base;
  if (D3) { const h = Object.entries(E).filter(([k, x]) => /^h\d$/.test(k) && x >= (n ? pairs[n - 1] : 0)).map(([, x]) => x).sort((a, b) => a - b)[0]; if (h && t > h - D3.ticks) { const u = Math.min(1, (t - h + D3.ticks) / D3.ticks), e = spot(D3.stop, -q[2]); q = [q[0] + (e[0] - q[0]) * u, q[1] + (e[1] - q[1]) * u, q[2]]; } }
  if (clip === 'drop' && t > E.fall) { const u = Math.min(1, (t - E.fall) / (E.h1 - E.fall)), e = spot(1.9, 0); q = [q[0] + (e[0] - q[0]) * u, q[1] + (e[1] - q[1]) * u, q[2]]; } return q; };
const put = (p, t) => { if (!play) return p; const [x, z, yaw] = place(t), a = yaw * Math.PI / 180, c = Math.cos(a), s = Math.sin(a); return [x + p[0] * c + p[2] * s, p[1], z - p[0] * s + p[2] * c]; }, turnBy = (q, t) => { const a = place(t)[2] * Math.PI / 360, s = Math.sin(a), c = Math.cos(a), [x, y, z, w] = q; return [c * x + s * z, c * y + s * w, c * z - s * x, c * w - s * y]; };
// ---- the frames ------------------------------------------------------------------------------------------------------------------------------------------------
const evs = Object.entries(C.events), dress = o => names.map(n => o[n] && {t: o[n].t, q: o[n].q, s: o[n].s.map(x => x * scale[n])}), frames = SKETCH ? SKETCH.map((ch, i) => {
  if (ch.near) { ch = {...ch, at: findGrip(ch, ch.near)}; console.log(`${ch.name || i}: at [${ch.at}]`); } const r = still(ch), P = points(r.parts), I = r.info, f = v => v.map(x => x.toFixed(2)).join(' '); console.log(`${ch.name || i}: tip ${f(P.tip)}, butt ${f(P.butt)}, hand r ${f(P.hand_r)}, l ${f(P.hand_l)}, elbows ${I.hand_r.bend | 0} ${I.hand_l.bend | 0}, pulled ${I.pull.toFixed(2)}, sunk ${I.sunk.toFixed(2)}, soles ${I.leg_l.tilt | 0} ${I.leg_r.tilt | 0}, neck ${I.neck | 0}`);
  for (const [w, v, x] of inspect(r.parts, r.info)) console.log(`   !! ${w} ${v.toFixed(2)} ${x}`); return {t: i, poses: dress(r.parts), way: [], label: ch.name || String(i), ev: ''}; }) : T.map(t => { const o = C.sample(t), way = []; for (let k = trail * 4; k >= 0; k--) { const u = t - k / 4; if ((C.loop || u >= 0) && !gone(u) && !(C.hidden || []).some(([a, b]) => u < a && t > b)) { const p = points(C.sample(u)); way.push(put(p.tip, u)); } }
  if (gone(t)) return {t, poses: names.map(() => null), way: [], label: `${+t.toFixed(2)} gone`, ev: ''};
  return {t, poses: dress(play ? Object.fromEntries(Object.entries(o).map(([n, x]) => [n, {...x, t: put(x.t, t), q: turnBy(x.q, t)}])) : o), way, label: `${+t.toFixed(2)}`, ev: evs.filter(([, e]) => Math.abs(e - t) < .3).map(([n]) => n).join(' ')}; });
// the player's own view (tools/mboss_lib.py CAM_HOME_*): they sit on a small seat over the head of the avatar, the lens 3.5 behind that eye, 5.6 degrees down
const pitch = 5.625 * Math.PI / 180, eye = [0, 2.25625 + 1.62 * .0625, 2.3], CAM = {
  fight: {eye: [0, eye[1] + 3.5 * Math.sin(pitch), eye[2] + 3.5 * Math.cos(pitch)], at: eye, fov: 70 / zoom, man: true}, side: {eye: [-9 / zoom, 1.5, .55], at: [0, 1.3, .55], fov: 34, man: true}, front: {eye: [0, 1.6, 9 / zoom], at: [0, 1.35, 0], fov: 32}, back: {eye: [0, 1.6, -9 / zoom], at: [0, 1.35, 0], fov: 32, man: true},
  top: {eye: [0, 10 / zoom, .61], at: [0, 0, .6], fov: 34, man: true}, q: {eye: [-5.6 / zoom, 2.6, 6.2 / zoom], at: [0, 1.2, .3], fov: 34}};
const views = cams.flatMap(c => { if (!CAM[c]) throw new Error('no camera ' + c); return frames.map((f, i) => ({f: i, cam: CAM[c], name: c})); }), cols = +(O.cols || Math.min(8, frames.length)), rowsOf = Math.ceil(frames.length / cols), rows = rowsOf * cams.length, W = cw * cols, H = ch * rows;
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
  quad(floor, [-6, 0, -6], [-6, 0, 8], [6, 0, 8], [6, 0, -6], [.50, .53, .50]); for (let i = -6; i <= 8; i++) { if (i <= 6) ln([i, 0, -6], [i, 0, 8], i ? .008 : .016, [.36, .39, .37]); ln([-6, 0, i], [6, 0, i], i ? .008 : .016, [.36, .39, .37]); }
  { const k = .9375 / 16, z = 2.3, g = [.52, .54, .58], q = (a, b, c) => cube(man, [a[0] * k, a[1] * k, z + a[2] * k], [b[0] * k, b[1] * k, z + b[2] * k], c); q([-4, 0, -2], [-.1, 12, 2], g); q([.1, 0, -2], [4, 12, 2], g); q([-4, 12, -2], [4, 24, 2], [.60, .62, .66]); q([-8, 12, -2], [-4.1, 24, 2], g); q([4.1, 12, -2], [8, 24, 2], g); q([-4, 24, -4], [4, 32, 4], [.66, .67, .70]); q([5.6, 11, -14], [6.4, 13, -1], [.34, .36, .42]); }
  const vaos = [floor, man].map(L => { const v = gl.createVertexArray(); gl.bindVertexArray(v); const b = gl.createBuffer(); gl.bindBuffer(gl.ARRAY_BUFFER, b); gl.bufferData(gl.ARRAY_BUFFER, new Float32Array(L), gl.STATIC_DRAW); gl.enableVertexAttribArray(0); gl.vertexAttribPointer(0, 3, gl.FLOAT, false, 24, 0); gl.enableVertexAttribArray(1); gl.vertexAttribPointer(1, 3, gl.FLOAT, false, 24, 12); gl.bindVertexArray(null); return [v, L.length / 6]; });
  const x2 = document.getElementById('d').getContext('2d'); x2.scale(ss, ss);
  views.forEach((v, i) => {
    const block = Math.floor(i / n), j = i % n, c = j % cols, r = block * rowsOf + Math.floor(j / cols), F = frames[v.f], cam = v.cam, at = {w: cw * ss, h: ch * ss, x: c * cw * ss, y: (rows - 1 - r) * ch * ss};
    G.draw(head.models[0], cam, {...at, bg: [.62, .66, .70], poses: F.poses}); const VP = M4.mul(M4.persp(cam.fov, cw / ch, .05, 200), M4.look(cam.eye, cam.at, [0, 1, 0]));
    gl.useProgram(P); gl.disable(gl.CULL_FACE); gl.uniformMatrix4fv(gl.getUniformLocation(P, 'm'), false, VP); vaos.forEach(([a, k], q) => { if (q === 0 && clean) return; if (q === 1 && !cam.man) return; gl.bindVertexArray(a); gl.drawArrays(gl.TRIANGLES, 0, k); }); gl.bindVertexArray(null);
    const pr = p => { const h = [0, 1, 3].map(k => VP[k] * p[0] + VP[4 + k] * p[1] + VP[8 + k] * p[2] + VP[12 + k]); return h[2] < .1 ? null : [c * cw + (h[0] / h[2] * .5 + .5) * cw, r * ch + (.5 - h[1] / h[2] * .5) * ch]; };
    x2.save(); x2.beginPath(); x2.rect(c * cw, r * ch, cw, ch); x2.clip(); const W = F.way.map(pr); for (let k = 1; k < W.length; k++) if (W[k] && W[k - 1]) { x2.strokeStyle = `rgba(200,30,40,${.15 + .75 * k / W.length})`; x2.lineWidth = 1.6; x2.beginPath(); x2.moveTo(...W[k - 1]); x2.lineTo(...W[k]); x2.stroke(); }
    if (!clean) { x2.font = '600 15px sans-serif'; x2.fillStyle = '#111'; x2.fillText(F.label, c * cw + 6, r * ch + 17); if (F.ev) { x2.fillStyle = '#b00018'; x2.fillText(F.ev, c * cw + 44, r * ch + 17); } x2.strokeStyle = 'rgba(0,0,0,.35)'; x2.lineWidth = 1; x2.strokeRect(c * cw + .5, r * ch + .5, cw - 1, ch - 1); } x2.restore();
  });
  gl.finish();
}, {head, bin: fs.readFileSync(B + '.bin').toString('base64'), png: fs.readFileSync(B + '.png').toString('base64'), frames, views, cw, ch, cols, rows, rowsOf, ss, shade: fs.readFileSync(HERE + '/../raiden.glsl', 'utf8'), clean: !!O.clean, n: frames.length});
await p.screenshot({path: out}); await b.close(); console.log(out, W + 'x' + H, frames.length + ' frames');
