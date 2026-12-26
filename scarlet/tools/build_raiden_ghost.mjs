#!/usr/bin/env node
// 라이덴이 순간이동할 때 남는 허물: boss/raiden/ghost/{out,in}/<자세>, ghost/clear, ghost/tick 과 그 모델 · 텍스처.
//   node tools/build_raiden_ghost.mjs --datapack <데이터팩> --resourcepack <리소스팩>        (클립을 고쳤으면 리그 다음에 부른다)
//
// 전 맵의 순간이동과 같은 생각이다: 몸이 얇은 가로 조각으로 나뉘어 왼쪽 오른쪽으로 번갈아 흩어지고, 조각 사이로 번개가 튄다.
//   자세    부르는 이름은 넷(api.GHOST_POSES)이고, 그 안에서 부른 이(@s = 몸)의 리그가 보이는 클립(rdRigC, rdRigT)을 읽어 그 순간의 자세를 고른다(AT). 흩어질 때는 방금 보던 몸이 그대로 갈라지고,
//           모일 때는 모인 조각이 진짜 몸에 꼭 겹쳤다가 벗겨진다. 표에 없는 클립이거나 손으로 부르면 그 이름의 일반 자세(GENERAL)다
//   모양    클립의 그 틱에 선 몸(살갗 · 머리 · 창)을 높이 BAND 마다 자른다. 부품의 상자마다 그 높이의 단면을 감싸는 네모 하나가 조각이 된다. 창은 제 축을 따라 자른다.
//   색      조각의 옆면은 제 스킨의 그 자리 밝기를 보랏빛으로 옮긴 것(반투명)이고, 위 가장자리는 희다. 잘린 면은 어둡고 테두리만 희다. 색조는 아이템 셰이더(tools/scarlet_item.fsh)의 「빛나는 몸」
//           표시다: 붉은 칸의 아래 세 비트가 흩어진 정도이고, 셰이더가 그만큼 위로 오르는 알갱이로 지운다(0 온전함 .. 6 거의 없음)
//   걸음    조각은 디스플레이 N 개에 이웃끼리 다른 것에 들도록 나누어 담는다. 디스플레이마다 가는 곳이 다르다. 조각 사이의 번개(seam)가 디스플레이 하나.
//           디스플레이는 앞으로 할 일을 틱마다 한 칸씩 data.n 에 지니고 태어난다. 시계(ghost/tick)는 맨 앞 칸을 제 몸에 합치고 버린다. 다 쓰면 지운다: 목숨을 세는 곳은 이 목록 하나다.
//   시계    부른 틱의 끝에도 한 번 돈다(#tick 안에서 부른 schedule 1t 는 그 틱의 끝에 온다). 그래서 목록의 첫 칸은 비어 있다. 허물이 하나도 없으면 멎는다. 화면이 멎은 틱(#btHold)에는 쉰다.
//           칸마다 남은 틱을 interpolation_duration 에 다시 적는다: 아이템이 바뀌면 클라이언트는 지금 보이는 자세에서 다시 세기 시작하기 때문이다
import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';
import {bakeFace, add, sub, mul, dot, cross, len, unit, qr, qa, png, clamp, D} from './raiden/raiden_kit.mjs';
import {assemble} from './raiden/raiden_parts.mjs';
import {API, CLIPS, tickOf} from './raiden/raiden_clips.mjs';
import {Rng, jag, Canvas, taper, shade, card, itemFile, atlas, save} from './raiden/raiden_volt.mjs';

const arg = n => { const i = process.argv.indexOf('--' + n); return i < 0 ? null : process.argv[i + 1]; }, DP = arg('datapack'), RP = arg('resourcepack');
if (!DP || !RP) { console.error('--datapack <폴더> --resourcepack <폴더>'); process.exit(2); }

// 자세 = [클립, 그 틱]. 아직 쓰지 않은 클립(todo)은 서 있는 자세다
const GENERAL = {guard: ['idle', 0], low: ['tri', 'h3+3'], dash: ['pass', 'h1'], air: ['drop', 'a1']};
// 길 -> 이름 -> 그 이름으로 부르는 때의 정확한 자세. out: 사라지는 틱 b 와, 빈틈이 끝나 물러나는 틱 back. in: 다시 보이는 틱 a 와, 감춰진 채로 시작한 클립의 3틱(번개가 꽂히는 틱이 0틱이다)
const AT = {
  out: {guard: [['cast', 'b1'], ['drop', 'b1']], dash: [['pass', 'b1'], ['pass', 'b2'], ['pass', 'b3']],
    low: [['flash', 'b1'], ['turn', 'b1'], ...['tri', 'duo', 'stab', 'flash', 'drop', 'turn'].map(c => [`${c}_open`, 'back'])]},
  in: {guard: ['tri', 'duo', 'stab', 'pass', 'cast', 'wave', 'ankle1', 'ankle2'].map(c => [c, 3]), dash: [], air: [],
    low: [['arrive', 3], ['flash', 3], ['flash', 'a1'], ['cast', 'a1'], ['turn', 'a1'], ['pass', 'a1'], ['pass', 'a2'], ['pass', 'a3']]}};
const LEAD = {out: 1, in: 3}, MOST = 14;                                           // 부르는 때의 rdRigT 는 자세의 틱보다 이만큼 앞이다(모듈은 리그보다 먼저 돈다). 부르는 틱의 명령의 한도
const N = 7, BAND = .125, TEX = 1 / 32, CUT = .16;                                 // 조각을 담는 디스플레이의 수, 조각의 높이, 텍셀, 창을 자르는 길이(칸)
const TAG = 'rlk_rd_gh', NEW = 'rlk_rd_ghn', FN = 'rlk:boss/raiden/ghost/', ID = 'rlk:raiden/ghost/', VIEW = 2;
const glow = g => 0xF8FDFB + (g << 16);                                            // 빛나는 몸(초록의 아래 비트 5, 파랑의 아래 비트 3) + 흩어진 정도 g
// 디스플레이 k 의 길: [옆(칸, 이웃끼리 반대쪽), 위, 뒤, 도는 각도]
const WAY = [[-.46, .10, .16, -9], [.68, .04, .30, 7], [-.58, .20, .42, 12], [1.02, .10, .22, -8], [-.80, .02, .52, 9], [.50, .26, .14, 13], [-1.18, .14, .34, -6]];
const SLIM = .44, FAT = .02;                                                                  // 다 흩어졌을 때 몸의 축 쪽으로 줄어든 만큼. 조각은 몸보다 이만큼(칸) 두껍다: 진짜 몸과 겹치는 틱에 소매와 머리의 겉층까지 덮는다

// ---- 몸을 자른다 ----------------------------------------------------------------------------------------------------------------------------------------------------
// 부품 -> 덩이들. 덩이 = 꼭짓점으로 이어진 면들(상자 하나, 자루의 마디 하나). 반 넘게 빈 덩이(스킨의 겉층)와 아주 작은 장식은 조각을 만들지 않는다. 색을 읽는 면에는 모두 남는다
const body = {};
for (const [name, {mesh}] of Object.entries(await assemble(1))) {
  const F = mesh.f.map(f => ({P: f.P, b: bakeFace(f)})), up = F.map((_, i) => i), root = i => (up[i] === i ? i : (up[i] = root(up[i]))), seen = new Map(), g = new Map();
  F.forEach((f, i) => f.P.forEach(p => { const k = p.map(x => Math.round(x * 5e3)).join(); if (seen.has(k)) up[root(i)] = root(seen.get(k)); else seen.set(k, i); }));
  F.forEach((f, i) => { const r = root(i); if (!g.has(r)) g.set(r, []); g.get(r).push(f); });
  const lumps = [...g.values()].filter(L => { let a = 0, n = 0; for (const {b} of L) { if (!b) { n += 8; continue; } for (let i = 3; i < b.px.length; i += 4) { n++; if (b.px[i] > 127) a++; } } const P = L.flatMap(f => f.P), s = [0, 1, 2].map(i => Math.max(...P.map(p => p[i])) - Math.min(...P.map(p => p[i]))).sort((x, y) => y - x); return a > n * .5 && s[0] * s[1] > .008; });
  body[name] = {lumps, faces: F.filter(f => f.b)};
}
const clip = (P, k, v, side) => P.flatMap((p, i) => { const q = P[(i + 1) % P.length], a = (p[k] - v) * side, b = (q[k] - v) * side, o = a >= 0 ? [p] : []; return a * b < 0 ? [...o, p.map((x, j) => x + (q[j] - x) * a / (a - b))] : o; }), band = (P, k, lo, hi) => { const q = clip(P, k, lo, 1); return q.length ? clip(q, k, hi, -1) : q; };
// 점들(x, z)을 감싸는 가장 작은 네모: {c, phi, a, b}. 네모의 가로축은 (cos phi, sin phi)
function wrap(pts) {
  const P = [...pts].sort((a, b) => a[0] - b[0] || a[1] - b[1]), turnL = (o, a, b) => (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0]), half = Q => { const h = []; for (const p of Q) { while (h.length > 1 && turnL(h.at(-2), h.at(-1), p) <= 1e-9) h.pop(); h.push(p); } h.pop(); return h; }, H = [...half(P), ...half([...P].reverse())];
  let best = null; for (let i = 0; i < H.length; i++) { const p = H[i], q = H[(i + 1) % H.length], l = Math.hypot(q[0] - p[0], q[1] - p[1]); if (l < 1e-4) continue; const u = [(q[0] - p[0]) / l, (q[1] - p[1]) / l], v = [-u[1], u[0]], A = H.map(r => r[0] * u[0] + r[1] * u[1]), B = H.map(r => r[0] * v[0] + r[1] * v[1]), a0 = Math.min(...A), a1 = Math.max(...A), b0 = Math.min(...B), b1 = Math.max(...B), s = (a1 - a0) * (b1 - b0);
    if (!best || s < best.s - 1e-9) { const m = (a0 + a1) / 2, n = (b0 + b1) / 2; best = {s, c: [u[0] * m + v[0] * n, u[1] * m + v[1] * n], phi: Math.atan2(u[1], u[0]), a: (a1 - a0) / 2, b: (b1 - b0) / 2}; } } return best;
}
// 자세 -> {box: 조각들, faces: 색을 읽는 면들}. 조각 = {o 가운데, X Y Z 세 축, h 반 변 셋, k 디스플레이, lie: 창의 조각}
function slice(pose) {
  const boxes = [], faces = [], put = n => { const {t, q, s} = pose[n]; return p => add(t, qr(q, [p[0] * s[0], p[1] * s[1], p[2] * s[2]])); };
  for (const [n, {lumps, faces: F}] of Object.entries(body)) { if (!pose[n] || pose[n].s[0] < .05) continue;
    const at = put(n), {q, s} = pose[n]; for (const {b} of F) faces.push({b, o: at(add(b.o, add(mul(b.R, b.cx), mul(b.Up, b.cy)))), R: qr(q, b.R), U: qr(q, b.Up), n: qr(q, b.n), w: b.w * s[0], h: b.h * s[0]});
    if (n === 'spear') {
      const Y = qr(q, [0, 1, 0]), steep = Math.abs(Y[1]) > .5, all = lumps.flat().map(f => f.P), lo = Math.min(...all.flat().map(p => p[1])), hi = Math.max(...all.flat().map(p => p[1])), m = Math.round((hi - lo) / CUT);
      for (let i = 0; i < m; i++) { const y0 = lo + (hi - lo) * i / m, y1 = lo + (hi - lo) * (i + 1) / m, V = all.flatMap(P => band(P, 1, y0, y1)); if (V.length < 3) continue; const e = [0, 2].map(j => [Math.min(...V.map(p => p[j])), Math.max(...V.map(p => p[j]))]), o = at([(e[0][0] + e[0][1]) / 2, (y0 + y1) / 2, (e[1][0] + e[1][1]) / 2]);
        boxes.push({o, X: qr(q, [1, 0, 0]), Y, Z: qr(q, [0, 0, 1]), h: [Math.max(.02, (e[0][1] - e[0][0]) / 2), (y1 - y0) / 2, Math.max(.02, (e[1][1] - e[1][0]) / 2)], k: ((steep ? Math.floor(o[1] / BAND) : i * 3) % N + N) % N, lie: true}); }
      continue; }
    for (const L of lumps) { const Q = L.map(f => f.P.map(at)), ys = Q.flat().map(p => p[1]); for (let j = Math.floor(Math.min(...ys) / BAND + .02); j * BAND < Math.max(...ys) - .012; j++) {
      const V = Q.flatMap(P => band(P, 1, j * BAND, (j + 1) * BAND)); if (V.length < 3) continue; const w = wrap(V.map(p => [p[0], p[2]])); if (!w || Math.max(w.a, w.b) < .03) continue;
      // 가운데 높이의 단면에서 다시 잰다: 기운 팔다리가 한 조각 안에서 옆으로 간 만큼은 조각에 넣지 않는다(다음 조각이 이어받는다)
      const mid = Q.flatMap(P => band(P, 1, (j + .3) * BAND, (j + .7) * BAND)), r = mid.length > 2 ? wrap(mid.map(p => [p[0], p[2]])) || w : w;
      boxes.push({o: [r.c[0], (j + .5) * BAND, r.c[1]], X: [Math.cos(r.phi), 0, Math.sin(r.phi)], Y: [0, 1, 0], Z: [-Math.sin(r.phi), 0, Math.cos(r.phi)], h: [Math.max(.02, r.a), BAND / 2, Math.max(.02, r.b)], k: (j % N + N) % N, j}); } }
  }
  // 다른 조각 안에 다 들어가는 것은 버린다(스킨의 속층, 머리에 박힌 장식)
  const inside = (p, b, m = 0) => { const d = sub(p, b.o); return Math.abs(dot(d, b.X)) <= b.h[0] + m && Math.abs(dot(d, b.Z)) <= b.h[2] + m && Math.abs(dot(d, b.Y)) <= b.h[1] + m + 1e-6; }, corners = b => [[1, 1], [1, -1], [-1, 1], [-1, -1]].map(([x, z]) => add(b.o, add(mul(b.X, b.h[0] * x), mul(b.Z, b.h[2] * z)))), size = b => b.h[0] * b.h[2], keep = [];
  for (const b of boxes.sort((a, c) => size(c) - size(a))) if (b.lie || !keep.some(c => !c.lie && c.j === b.j && corners(b).every(p => inside(p, c, .035)))) keep.push(b);
  return {boxes: keep, faces, inside};
}

// ---- 색: 조각의 면에서 몸 쪽으로 쏜 줄이 처음 닿은 텍셀의 밝기를 보랏빛으로 옮긴다 ----------------------------------------------------------------------------------------------------
const INK = [[0, [0x1C, 0x0E, 0x48]], [.3, [0x43, 0x26, 0x92]], [.65, [0x8E, 0x68, 0xE2]], [1, [0xEE, 0xE4, 0xFF]]];
function look(faces, p, d) {
  let best = .24, L = -1; const from = sub(p, mul(d, .1));
  for (const f of faces) { const c = dot(f.n, d); if (Math.abs(c) < 1e-4 || (c > 0 && !f.b.two)) continue; const t = dot(f.n, sub(f.o, from)) / c; if (t < 0 || t >= best) continue; const v = sub(add(from, mul(d, t)), f.o), x = dot(v, f.R) / f.w + .5, y = .5 - dot(v, f.U) / f.h; if (x < 0 || x >= 1 || y < 0 || y >= 1) continue;
    const i = (Math.floor(y * f.b.Ht) * f.b.Wt + Math.floor(x * f.b.Wt)) * 4, q = f.b.px; if (q[i + 3] < 128) continue; best = t; L = (.3 * (q[i] & 248) + .59 * (q[i + 1] & 248) + .11 * (q[i + 2] & 248)) / 255; }
  return L;
}
const SIDES = [['north', 2, 1, 0, 1], ['south', 2, -1, 0, -1], ['west', 0, 1, 2, -1], ['east', 0, -1, 2, 1]];          // [모델의 면, 그 면이 보는 축과 부호, 그림의 오른쪽이 가는 축과 부호]
function sheetOf(name, {boxes, faces, inside}) {
  const cells = [], uniq = new Map(), cell = (w, h, f) => { const px = Buffer.alloc(w * h * 4); let any = false; for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) { const c = f(x, y); if (!c) continue; any = true; px.set([...shade(c[0], INK).map(v => Math.round(v)), Math.round(c[1] * 255)], (y * w + x) * 4); } if (!any) return -1; const key = w + ':' + px.toString('latin1'); if (!uniq.has(key)) { uniq.set(key, cells.length); cells.push({w, h, px}); } return uniq.get(key); };
  for (const b of boxes) { const A = [b.X, b.Y, b.Z], near = faces.filter(f => len(sub(f.o, b.o)) < len(b.h) + Math.hypot(f.w, f.h) / 2 + .12), rows = Math.max(2, Math.round(b.h[1] * 2 / TEX)); b.f = {};      // 옆면의 그림은 한 줄이 더 있다: 맨 위 = 얇아진 조각의 흰 가장자리
    for (const [side, ax, sg, rx, rs] of SIDES) { const n = mul(A[ax], sg), r = mul(A[rx], rs), cols = Math.max(1, Math.round(b.h[rx] * 2 / TEX)), at = (x, y) => add(add(b.o, mul(n, b.h[ax] + .004)), add(mul(r, ((x + .5) / cols * 2 - 1) * b.h[rx]), mul(b.Y, (1 - (y + .5) / rows * 2) * b.h[1])));
      // 이웃한 상자 속에 묻힌 면은 그리지 않는다
      let deep = 0; for (let x = 0; x < cols; x++) if (boxes.some(c => c !== b && !c.lie && inside(at(x, rows / 2 - .5), c))) deep++; if (deep > cols * .85) continue;
      const k = cell(cols, rows + 1, (x, y) => { const L = look(near, at(x, Math.max(0, y - 1)), mul(n, -1)); if (L < 0) return null; const t = .04 + .78 * clamp((L - .06) / .66) ** .85 + (ax === 2 ? .03 : -.05), rim = x === 0 || x === cols - 1; return y === 0 ? [clamp(t * .3 + .68), .84] : [clamp(t + (y === 1 ? .16 : y === rows ? -.05 : 0) + (rim ? .12 : 0)), rim || y === 1 ? .74 : .64]; }); if (k >= 0) b.f[side] = k; }
    const cw = Math.max(1, Math.round(b.h[0] / TEX)), ch = Math.max(1, Math.round(b.h[2] / TEX)), k = cell(cw, ch, (x, y) => (x === 0 || y === 0 || x === cw - 1 || y === ch - 1 ? [.84, .76] : [.10, .66])); b.f.up = b.f.down = k; }
  const order = cells.map((_, i) => i).sort((a, b) => cells[b].h - cells[a].h || cells[b].w - cells[a].w), W = 128; let x = 0, y = 0, row = 0; for (const i of order) { const c = cells[i]; if (x + c.w + 2 > W) { x = 0; y += row; row = 0; } c.x = x + 1; c.y = y + 1; x += c.w + 2; row = Math.max(row, c.h + 2); }
  const H = Math.ceil((y + row) / 16) * 16, S = Buffer.alloc(W * H * 4); for (const c of cells) for (let j = -1; j <= c.h; j++) for (let i = -1; i <= c.w; i++) { const s = (clamp(j, 0, c.h - 1) * c.w + clamp(i, 0, c.w - 1)) * 4; c.px.copy(S, ((c.y + j) * W + c.x + i) * 4, s, s + 4); }
  return {w: W, h: H, px: S, cells};
}
// 조각의 상자 -> 모델의 상자. mid: 모델의 가운데 높이, S: 디스플레이의 배율. thin: 얇아진 조각(위 가장자리의 흰 줄과 그 아래 한 줄만 남는다)
const rd = n => v => { const x = Math.round(v * n) / n; return x === 0 ? 0 : x; }, r4 = rd(1e4), r3 = rd(1e3), r2 = rd(1e2);
function elements(boxes, sh, mid, S, thin) {
  const K = 16 / S, md = v => [-v[0], v[1], -v[2]]; return boxes.map(b => {
    const w = b.h.map((v, i) => (i === 1 ? v : v + (b.lie ? FAT / 2 : FAT))), h = thin ? (b.lie ? [w[0] * .6, w[1], w[2] * .6] : [w[0], w[1] * .34, w[2]]) : w, O = md(sub(b.o, [0, mid, 0])).map(v => r3(8 + v * K)), from = O.map((v, i) => r3(v - h[i] * K)), to = O.map((v, i) => r3(v + h[i] * K)); if ([...from, ...to].some(v => v < -16 || v > 32)) throw new Error(`조각이 모델 자리(-16..32) 밖이다: ${from} ${to}`);
    const X = mul(md(b.X), -1), U = md(b.Y), Z = mul(md(b.Z), -1), by = Math.asin(clamp(-X[2], -1, 1)), flat = Math.cos(by) < 1e-5, ax = flat ? (X[2] < 0 ? Math.atan2(U[0], U[1]) : Math.atan2(-U[0], U[1])) : Math.atan2(U[2], Z[2]), az = flat ? 0 : Math.atan2(X[1], X[0]);
    const el = {from, to, shade: false, faces: {}}, a = {x: r2(ax / D), y: r2(by / D), z: r2(az / D)}; if (a.x || a.y || a.z) el.rotation = {origin: O, ...a};
    for (const [side, k] of Object.entries(b.f)) { const c = sh.cells[k], cap = side === 'up' || side === 'down', v0 = cap || thin ? 0 : 1, v1 = !cap && thin && !b.lie ? 2 : c.h; el.faces[side] = {uv: [c.x / sh.w, (c.y + v0) / sh.h, (c.x + c.w) / sh.w, (c.y + v1) / sh.h].map(v => r3(v * 16)), texture: '#0', tintindex: 0}; } return el; }).filter(e => Object.keys(e.faces).length);
}

// ---- 조각 사이의 번개: 몸을 두른 네 장의 판(앞 뒤 왼 오른. 그림이 저마다 달라서, 맞은편 판이 비쳐 보여도 좌우가 맞선 무늬가 되지 않는다). 세 단계: a 잘린 자리를 따라 가늘게 · b 벌어진 틈으로 길게 튀고 갈라진다 · c 두엇만 남는다 ---------------------------------------------------------
const PX = 40, SW = 1.4, SH = 2.2, SEAMS = {a: {n: 5, w: [.30, .44], th: .46, amp: .08, fork: .2}, b: {n: 4, w: [.40, .66], th: .62, amp: .12, fork: .8}, c: {n: 3, w: [.24, .44], th: .46, amp: .09, fork: .7}}, FRAMES = 4;
function seam(name) {
  const s = SEAMS[name], w = Math.round(SW * PX / 8) * 8, h = Math.round(SH * PX / 8) * 8, W = w * 4, px = [];
  for (let k = 0; k < FRAMES; k++) { const cv = new Canvas(W, h); for (const j of [0, 1, 2, 3]) { const B = [j * w, 0, (j + 1) * w, h], r = Rng(3100 + name.charCodeAt(0) * 977 + k * 131 + j * 17), cx = (j + .5) * w;
    for (let i = 0; i < s.n; i++) { const y = h * (.07 + .86 * (i + r(.2, .8)) / s.n), l = r(...s.w) * PX, m = r(-.1, .1) * PX, one = r() < .3 ? r(.3, .6) : 1, g = r() < .5 ? -1 : 1, P = jag([cx + m - g * l, y + r(-3, 3)], [cx + m + g * l * (2 * one - 1), y + r(-3, 3)], .24, r, 4, s.amp), n = P.length - 1;
      if (r() < s.fork) { const q = Math.round(n * r(.3, .8)), z = jag(P[q], [P[q][0] + g * r(5, 13), P[q][1] + (r() < .5 ? -1 : 1) * r(5, 14)], .2, r, 3); cv.stroke(z, taper(z.length, s.th * .75, .26), .95, .95, null, B); }
      cv.stroke(P, P.map((_, u) => Math.max(.2, s.th * Math.min(1, u / n * 5 + .3, (1 - u / n) * 4 + .2))), 1, 1, null, B); } } cv.flesh(); px.push(cv.rgba()); }
  const uv = j => [j / 4, 0, (j + 1) / 4, 1], up = [0, SH / 2, 0], d = .31;
  return {w: W, h, px: Buffer.concat(px), elements: [[[0, 0, d], [SW / 2, 0, 0], 0], [[0, 0, -d], [-SW / 2, 0, 0], 2], [[d, 0, 0], [0, 0, -SW / 2], 1], [[-d, 0, 0], [0, 0, SW / 2], 3]].map(([o, x, j]) => card(o, x, up, uv(j), 2))};
}

// ---- 걸음 --------------------------------------------------------------------------------------------------------------------------------------------------------------
const f = v => `${r4(v)}f`, tf = (t, q, s) => `transformation:{translation:[${t.map(f)}],left_rotation:[${q.map(f)}],scale:[${s.map(f)}]${s.full ? ',right_rotation:[0f,0f,0f,1f]' : ''}}`;
const model = id => `item:{components:{"minecraft:item_model":"${ID}${id}"}}`;
// 자세 p 의 조각 k 가 g 만큼 지워진 모습. thin: 얇아진 조각. 자세마다 아이템 하나이고 custom_model_data 의 수가 조각을 고른다: 0 .. N-1 온전한 것, N .. 2N-1 얇아진 것
const piece = (k, g, thin, p) => `item:{components:{${p ? `"minecraft:item_model":"${ID}${p}",` : ''}"minecraft:custom_model_data":{floats:[${k + (thin ? N : 0)}f],colors:[${glow(g)}]}}}`;
// 디스플레이 k 가 u 만큼(0 온전함 .. 1 다 흩어짐) 간 자리
const away = (k, u, G) => { const [x, y, z, a] = WAY[k], s = G.S * (1 - SLIM * u); return tf([x * u, G.mid + y * u * u, -z * u], qa('y', a * u), [s, G.S, s]); };
const veil = (G, u) => tf([G.c[0], G.c[1], G.c[2] - .14 * u], [0, 0, 0, 1], [2 * G.e[0] * (1 + .34 * u), 2 * G.e[1], 2 * G.e[2] * (1 + .34 * u)]);
// out: 부른 틱에는 보이지 않는다(진짜 몸이 아직 있다). 1틱에 온전한 모습으로 나와 바로 갈라지고, 5틱에 얇아지고, 7틱까지 알갱이가 되어 없어진다. [첫 모습, [틱마다 할 일]]
// 걸음은 모두 한 틱짜리다: 퍼펙트 닷지의 느린 화면(player/def/beat/st)은 한 틱짜리 움직임만 도장 없이 늘일 수 있고(늘이면서 길이를 바꿔 적으므로 걸음마다 1을 다시 적는다), 돌진의 타를 피한 바로 다음 틱이 사라지는 틱이다
const ONE = 'interpolation_duration:1';
const OUT = {
  slice: (p, k, G) => [`${piece(k, 0, 0, p)},view_range:0f,interpolation_duration:0,${away(k, 0, G)}`, ['', `view_range:${VIEW}f,${ONE},${away(k, .23, G)}`, `${ONE},${away(k, .46, G)}`, `${ONE},${away(k, .62, G)}`, `${piece(k, 1)},${ONE},${away(k, .78, G)}`, `${piece(k, 2, 1)},${ONE},${away(k, .86, G)}`, `${piece(k, 4, 1)},${ONE},${away(k, .93, G)}`, `${piece(k, 5, 1)},${ONE},${away(k, 1, G)}`]],
  seam: G => [`${model('seam_a')},view_range:0f,interpolation_duration:0,${veil(G, 0)}`, ['', `view_range:${VIEW}f,${ONE},${veil(G, .25)}`, `${ONE},${veil(G, .5)}`, `${model('seam_b')},${ONE},${veil(G, .75)}`, `${ONE},${veil(G, 1)}`, `${model('seam_c')},interpolation_duration:0`]],
};
// in: 부른 틱에 흩어진 채로 나와, 다음 틱에 한 틱 만에 모인다. 진짜 몸이 보이는 틱(부른 뒤 2틱)에 온전하고, 그 뒤 두 틱 안에 없어진다
const IN = {
  slice: (p, k, G) => [`${piece(k, 2, 1, p)},view_range:${VIEW}f,interpolation_duration:0,${away(k, .8, G)}`, ['', `${piece(k, 0)},interpolation_duration:1,${away(k, 0, G)}`, 'interpolation_duration:0', `${piece(k, 4)},interpolation_duration:0`]],
  seam: G => [`${model('seam_b')},view_range:${VIEW}f,interpolation_duration:0,${veil(G, 1)}`, ['', `${model('seam_a')},interpolation_duration:1,${veil(G, .1)}`, `${model('seam_c')},interpolation_duration:0`]],
};
const born = ([first, n]) => `summon minecraft:item_display ~ ~ ~ {Tags:["${TAG}","${NEW}","rlk_room","rlk_mb_aux"],brightness:{block:15,sky:15},teleport_duration:0,shadow_radius:0f,${first.replace('item:{', 'item:{id:"minecraft:paper",count:1,').replace(/(scale:\[[^\]]*\])/, '$1,right_rotation:[0f,0f,0f,1f]')},data:{n:[${n.map(x => `{${x}}`)}]}}`;

const HEAD = '# tools/build_raiden_ghost.mjs 가 쓴다. 손으로 고치지 않는다', fns = {}, fn = (n, ...l) => (fns[n] = [HEAD, ...l]), say = [], A = path.join(RP, 'assets/rlk'), files = new Set(), out = (p, x) => { const file = path.join(A, p); files.add(file); save(file, x); }, ids = [];
// 자세 하나를 자르고 모델을 쓴다. 이미 쓴 자세와 같으면(두 클립이 같은 몸짓을 나눠 쓴다) 그것을 쓴다. 돌려주는 것 = {p 이름, G 놓이는 틀}
const made = [], turned = (a, b) => 2 * Math.acos(Math.min(1, Math.abs(a.reduce((s, v, i) => s + v * b[i], 0)))) / D;
function cast([c, at], p = `${c}_${at}`) {
  const pose = CLIPS[c].todo ? CLIPS.idle.sample(0) : CLIPS[c].sample(tickOf(c, at)), twin = made.find(m => Object.entries(pose).every(([n, v]) => len(sub(v.t, m.pose[n].t)) < .015 && Math.abs(v.s[0] - m.pose[n].s[0]) < .01 && turned(v.q, m.pose[n].q) < 1.5)); if (twin) return twin;
  const cut = slice(pose), sh = sheetOf(p, cut), V = cut.boxes.flatMap(b => [-1, 1].flatMap(x => [-1, 1].flatMap(y => [-1, 1].map(z => add(b.o, add(mul(b.X, x * (b.h[0] + FAT)), add(mul(b.Y, y * b.h[1]), mul(b.Z, z * (b.h[2] + FAT)))))))));
  const ys = V.map(v => v[1]), mid = r4((Math.min(...ys) + Math.max(...ys)) / 2), S = r4(Math.max(...cut.boxes.flatMap(b => b.o.map((v, i) => Math.abs(v - (i === 1 ? mid : 0)) + b.h[i] + (i === 1 ? 0 : FAT)))) / 1.5 + .002), tex = `${ID}${p}`;
  const flesh = cut.boxes.filter(b => !b.lie), e = [0, 1, 2].map(i => { const v = flesh.flatMap(b => [b.o[i] - (i === 1 ? b.h[1] : Math.min(b.h[0], b.h[2])), b.o[i] + (i === 1 ? b.h[1] : Math.min(b.h[0], b.h[2]))]); return [Math.min(...v), Math.max(...v)]; }), G = {mid, S, c: e.map(([a, b]) => (a + b) / 2), e: [clamp((e[0][1] - e[0][0]) / .95, .8, 1.3), clamp((e[1][1] - e[1][0]) / 2.05, .6, 1.2), clamp((e[2][1] - e[2][0]) / .8, .8, 1.5)]};
  ids.push(tex); out(`textures/raiden/ghost/${p}.png`, png(sh.w, sh.h, sh.px)); let quads = 0; const tints = [{type: 'minecraft:custom_model_data', index: 0, default: glow(0)}], entries = [];
  for (const t of ['', 't']) for (let k = 0; k < N; k++) { const els = elements(cut.boxes.filter(b => b.k === k), sh, mid, S, !!t), m = `item/raiden/ghost/${p}/${k}${t}`; if (!t) quads += els.reduce((a, x) => a + Object.keys(x.faces).length, 0); out(`models/${m}.json`, {textures: {0: tex, particle: tex}, elements: els}); entries.push({threshold: entries.length, model: {type: 'minecraft:model', model: `rlk:${m}`, tints}}); }
  out(`items/raiden/ghost/${p}.json`, {model: {type: 'minecraft:range_dispatch', property: 'minecraft:custom_model_data', index: 0, entries, fallback: entries[0].model}});
  const m = {p, pose, G, of: `${c} ${at}`}; made.push(m); say.push(`${p} ${cut.boxes.length}/${quads}`); return m;
}
// 부르는 틱에 물음 b 번 안에 자세를 고르는 길. S = [[클립 번호, 부르는 때의 틱, 자세], …](번호와 틱의 차례), 물음 = 번호나 틱의 구간 하나. rest: 어느 것도 아닐 때의 자세(null 이면 마지막 하나가 맡는다).
// rest 가 있으면 틱의 끝도 묻는다: 그 클립이 다 끝나 서 있는 그녀가 물러날 때에는 일반 자세가 맞다
function choose(S, b, rest) {
  if (!S.length || (S.length === 1 && !rest)) return {ask: [], last: rest || S[0][2]}; if (!b) return null;
  for (let n = S.length - (rest ? 0 : 1); n; n--) for (let i = 0; i + n <= S.length; i++) {
    const A = S.slice(i, i + n), R = [...S.slice(0, i), ...S.slice(i + n)], lo = A[0][0], hi = A.at(-1)[0], one = S[0][0] === S.at(-1)[0]; let c = null;
    if (!R.some(r => r[0] >= lo && r[0] <= hi)) c = `score @s rdRigC matches ${lo === hi ? lo : `${lo}..${hi}`}${rest ? ` if score @s rdRigT matches ..${Math.max(...A.map(x => x[1])) + 4}` : ''}`; else if (one && !rest && i === 0) c = `score @s rdRigT matches ..${Math.floor((A.at(-1)[1] + R[0][1]) / 2)}`;
    if (!c) continue; const a = choose(A, b - 1, null), r = a && choose(R, b - 1, rest); if (r) return {ask: [{c, to: a}, ...r.ask], last: r.last}; }
  return null;
}
const LIFE = {out: [OUT, '제자리에 남아 갈라져 흩어진다. 부른 다음 틱부터 7틱'], in: [IN, '흩어진 조각이 모여 온전해진다: 부른 뒤 2틱에 온전하고(진짜 몸이 보이는 틱) 그 뒤 2틱 안에 없어진다']}, FOOT = '부른 자리 = 두 발 사이의 바닥, 부른 방향 = 몸의 방향'; let calls = 0;
const born9 = (way, m) => [...Array.from({length: N}, (_, k) => born(LIFE[way][0].slice(m.p, k, m.G))), born(LIFE[way][0].seam(m.G)), `tp @e[type=minecraft:item_display,tag=${NEW}] ~ ~ ~ ~ 0`, `schedule function ${FN}tick 1t replace`];
for (const [way, names] of Object.entries(AT)) for (const [name, g] of Object.entries(GENERAL)) {
  const rest = cast(g, name), S = (names[name] || []).map(x => [API.clips[x[0]].id, tickOf(...x) - LEAD[way], cast(x)]).sort((a, b) => a[0] - b[0] || a[1] - b[1]), most = MOST - N - 3, tree = choose(S, most, rest); if (!tree) throw new Error(`${way}/${name}: 물음 ${most}번 안에 ${S.length + 1}가지를 고를 수 없다`);
  let n = 0; const at = m => { const f = `${way}/at/${m.p}`; if (!fns[f]) fn(f, `# ${m.of} 의 몸이 ${LIFE[way][1]}. ${FOOT}`, ...born9(way, m)); return f; };
  const write = (f, {ask, last}, top) => { const to = ask.map(({to: x}) => { if (!x.ask.length) return at(x.last); const g = `${way}/at/_${name}${++n}`; write(g, x); return g; }); fn(f, top ? `# ${name}: @s 의 리그가 보이는 클립을 읽어 그 순간의 자세를 고른다. 어느 것도 아니면 ${last.of}` : `# ${name}: 물음의 이어짐`, `# 고른 몸이 ${LIFE[way][1]}. ${FOOT}`, ...ask.map(({c}, i) => `execute if ${c} run return run function ${FN}${to[i]}`), ...born9(way, last)); }, deep = ({ask}) => Math.max(ask.length, ...ask.map((x, i) => i + 1 + deep(x.to)));
  write(`${way}/${name}`, tree, true); calls = Math.max(calls, deep(tree) + N + 3);
}
for (const n of Object.keys(SEAMS)) { const s = seam(n), id = `${ID}seam_${n}`; ids.push(id); out(`textures/raiden/ghost/seam_${n}.png`, png(s.w, s.h * FRAMES, s.px)); out(`textures/raiden/ghost/seam_${n}.png.mcmeta`, {animation: {frametime: 1, width: s.w, height: s.h, frames: [0, 2, 1, 3]}}); out(`models/item/raiden/ghost/seam_${n}.json`, {textures: {0: id, particle: id}, elements: s.elements}); out(`items/raiden/ghost/seam_${n}.json`, itemFile(`rlk:item/raiden/ghost/seam_${n}`)); }
const ALL = `@e[type=minecraft:item_display,tag=${TAG}]`;
fn('tick', '# 모든 허물의 한 시계. 허물이 있는 동안에만 돈다', `tag @e[type=minecraft:item_display,tag=${NEW}] remove ${NEW}`, `execute if score #btHold cb matches 1 run return run schedule function ${FN}tick 1t replace`, `execute as ${ALL} unless data entity @s data.n[0] run kill @s`, `execute as ${ALL} run data modify entity @s {} merge from entity @s data.n[0]`, `execute as ${ALL} run data remove entity @s data.n[0]`, `execute if entity ${ALL} run schedule function ${FN}tick 1t replace`);
fn('clear', '# 허물을 모두 지우고 시계를 멈춘다', `kill ${ALL}`, `schedule clear ${FN}tick`);

// 이 빌더의 폴더 안에서 이제 쓰지 않는 것을 지운다
const walk = d => (fs.existsSync(d) ? fs.readdirSync(d, {withFileTypes: true}).flatMap(e => (e.isDirectory() ? walk(path.join(d, e.name)) : [path.join(d, e.name)])) : []), root = path.join(DP, 'data/rlk/function/boss/raiden/ghost'), want = new Set(Object.keys(fns).map(n => path.join(root, n + '.mcfunction'))); let gone = 0;
for (const [n, l] of Object.entries(fns)) save(path.join(root, n + '.mcfunction'), l.join('\n') + '\n');
for (const d of [root, ...['textures', 'items', 'models/item'].map(x => path.join(A, x, 'raiden/ghost'))]) for (const x of walk(d)) if (!want.has(x) && !files.has(x)) { fs.rmSync(x); gone++; }
atlas(RP, ids);
const size = [...files].reduce((a, x) => a + fs.statSync(x).size, 0);
console.log(`자세(조각/면): ${say.join(', ')}`); console.log(`허물: 자세 ${made.length}, 함수 ${Object.keys(fns).length}, 부를 때 명령 ${calls} 까지(디스플레이 ${N + 1}), 틱마다 ${fns.tick.filter(x => !x.startsWith('#')).length}, 리소스팩의 파일 ${files.size} (${Math.round(size / 1024)} kB), 지운 것 ${gone}`);
