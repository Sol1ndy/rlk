// Pictures of the models without the game (needs Playwright with Chromium; PLAYWRIGHT=<folder of the module> if node does not find it).
// node tools/raiden/viewer/snap.mjs <bundle without suffix> <out.png> "<model>:<yaw>,<pitch>,<dist>,<atx>,<aty>,<atz>[,fov]" ... [--cell WxH] [--cols n] [--bg r,g,b] [--gl file] [--ss 2] [--mode n]
import fs from 'node:fs';
import path from 'node:path';
import {createRequire} from 'node:module';
const {chromium} = createRequire(import.meta.url)(process.env.PLAYWRIGHT || 'playwright');
const A = process.argv.slice(2), O = {}, S = []; for (let i = 0; i < A.length; i++) if (A[i].startsWith('--')) O[A[i].slice(2)] = A[++i]; else S.push(A[i]);
const [bundle, out, ...shots] = S, HERE = path.dirname(new URL(import.meta.url).pathname), [cw, ch] = (O.cell || '520x620').split('x').map(Number), cols = +(O.cols || Math.min(4, shots.length)), ss = +(O.ss || 2);
const bg = (O.bg || '.62,.64,.68').split(',').map(Number);
const head = fs.readFileSync(bundle + '.json', 'utf8'), bin = fs.readFileSync(bundle + '.bin').toString('base64'), png = fs.readFileSync(bundle + '.png').toString('base64'), gljs = fs.readFileSync(O.gl || HERE + '/gl.js', 'utf8'), shade = fs.readFileSync(O.shade || HERE + '/../raiden.glsl', 'utf8');
const views = shots.map(s => { const [m, r] = s.split(':'), v = r.split(',').map(Number); return {m, yaw: v[0], pitch: v[1], dist: v[2], at: v.slice(3, 6), fov: v[6] || 40}; });
const rows = Math.ceil(views.length / cols), W = cw * cols, H = ch * rows;
const b = await chromium.launch({args: ['--use-gl=angle', '--use-angle=swiftshader', '--enable-unsafe-swiftshader', '--ignore-gpu-blocklist']});
const p = await b.newPage({viewport: {width: W, height: H}}); p.on('console', m => { if (!/GL Driver/.test(m.text())) console.log('page:', m.text()); }); p.on('pageerror', e => console.log('page error:', e.message));
await p.setContent(`<body style="margin:0"><canvas id=c width=${W * ss} height=${H * ss} style="width:${W}px;height:${H}px"></canvas><script>${gljs}</script></body>`);
await p.evaluate(async ({head, bin, png, views, cw, ch, cols, rows, ss, bg, mode, shade, only}) => {
  const H = JSON.parse(head); if (only) for (const m of H.models) m.parts = m.parts.filter(p => only.includes(p.name)); const raw = atob(bin), u = new Uint8Array(raw.length); for (let i = 0; i < raw.length; i++) u[i] = raw.charCodeAt(i);
  const img = await createImageBitmap(await (await fetch('data:image/png;base64,' + png)).blob(), {premultiplyAlpha: 'none', colorSpaceConversion: 'none'});
  const G = makeGL(document.getElementById('c'), H, u.buffer, img, {shade});
  views.forEach((v, i) => { const y = v.yaw * Math.PI / 180, q = v.pitch * Math.PI / 180, d = v.dist, a = v.at;
    // yaw 0 = from the front (the model looks to +Z here), positive = the camera goes to her left
    const eye = [a[0] + d * Math.cos(q) * Math.sin(y), a[1] + d * Math.sin(q), a[2] + d * Math.cos(q) * Math.cos(y)];
    const c = i % cols, r = Math.floor(i / cols); G.draw(H.models.find(m => m.id === v.m), {eye, at: a, fov: v.fov}, {w: cw * ss, h: ch * ss, x: c * cw * ss, y: (rows - 1 - r) * ch * ss, bg, mode}); });
  G.gl.finish();
}, {head, bin, png, views, cw, ch, cols, rows, ss, bg, mode: +(O.mode || 0), shade, only: O.only ? O.only.split(',') : null});
await p.screenshot({path: out}); await b.close(); console.log(out, W + 'x' + H);
