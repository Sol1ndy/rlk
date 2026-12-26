// 라이덴의 날에 도는 번개(부위 volt)의 모델과 텍스처. build_raiden_rig.mjs 가 --resourcepack 과 함께 부른다(buildVolt). 붓(Rng, jag, Canvas)과 판(card)은 build_raiden_ghost.mjs 도, 두 가지 그림(crawl, coil)은 2페이즈의 raiden2_volt.mjs 도 쓴다.
//
// 틀은 창의 것 그대로다: 원점 = 자루 한가운데, +Y = 창끝 쪽(날 뿌리 .56, 끝 1.6), +Z = 날이 선 쪽, +X = 넓적한 옆면, 단위 블록. 리그는 volt 에 창과 똑같은 변환을 보내고 배율만 SCALE 로 한다
// (모델은 원점에서 1.5블록까지만 닿는데 lance 는 5.1 까지 나간다).
// 그림은 전부 빛의 판이다: 색조 CARD = 아이템 셰이더(tools/scarlet_item.vsh, fsh)가 아는 표시. 어떤 빛에서도 제 밝기로 보이고, 모서리로 서면 사라진다. 그래서 축을 지나는 판 여럿을 엇갈려 세운다.
// 획은 오프닝의 번개(tools/op_fx/paint.py)와 같다: 거의 흰 심지, 둘레 한 텍셀이 보라, 부드러운 번짐은 없다. 깜박임은 텍스처의 애니메이션이라 명령이 들지 않는다. 리그가 바꾸는 것은 아이템 모델 하나뿐이다.
//   off    아무것도 그리지 않는다
//   low    머리카락 같은 줄기 한둘이 자루 끝 한 뼘에서 날을 타고 기어오른다
//   high   날 전체를 줄기가 감고, 가는 가지가 .35블록까지 튀었다가 사라진다
//   lance  창끝에서 3.4블록 앞까지 줄기 셋이 감기며 뻗고, 길을 따라 곁가지가 벌어진다. 물러선 아바타에게까지 닿는 찌르기다
//   lance_near  아바타가 LANCE_NEAR 보다 가까울 때 lance 대신 쓰는 모델(고르는 것은 rig/volt/lance). 줄기가 가늘고 2.3블록에서 끝난다: 가까우면 창끝은 이미 아바타를 지났고 그 앞은 렌즈의 바로 곁이라,
//          거기까지 뻗은 줄기는 굵은 계단으로 보인다
//          창끝이 보는 이를 겨눌 때에는 축에 선 판이 모두 모서리로 서므로, 비스듬히 벌어진 판(가까운 모델은 축에 가로놓인 판도)이 그 자리를 채운다
import fs from 'node:fs';
import path from 'node:path';
import {add, sub, mul, dot, cross, len, unit, png, D} from './raiden_kit.mjs';

export const SCALE = 4, LEVELS = ['off', 'low', 'high', 'lance'], LANCE_NEAR = 4.8, CARD = 0xFFFDFC, voltItem = l => `rlk:raiden/volt/${l}`;

// ---- 붓 ------------------------------------------------------------------------------------------------------------------------------------------------------------
export const Rng = seed => { let s = seed >>> 0; return (a = 0, b = 1) => { s = (s + 0x6D2B79F5) | 0; let t = Math.imul(s ^ (s >>> 15), 1 | s); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return a + (b - a) * (((t ^ (t >>> 14)) >>> 0) / 4294967296); }; };
// p0 에서 p1 까지 꺾인 길(가운데를 밀어내기를 되풀이한다). rough: 밀림이 토막 길이의 몇 배인가. far: 처음 두 번의 밀림(길 전체가 휘는 정도)만 따로 정한다. 작게 주면 곧게 가면서도 잘게 꺾인다
export function jag(p0, p1, rough, rnd, depth = 4, far = rough) {
  let P = [p0, p1]; const all = Math.hypot(p1[0] - p0[0], p1[1] - p0[1]);
  for (let d = 0, amp; d < depth; d++) P = (amp = all * (d < 2 ? far : rough) * .52 ** d, P).flatMap((a, i) => { if (!i) return [a]; const o = P[i - 1], x = a[0] - o[0], y = a[1] - o[1], l = Math.hypot(x, y) || 1, k = rnd(-1, 1) * amp, s = rnd(.36, .64); return [[o[0] + x * s - y / l * k, o[1] + y * s + x / l * k], a]; });
  return P;
}
export const RAMP = [[0, [0x7E, 0x52, 0xDC]], [.35, [0xB0, 0x84, 0xFF]], [.7, [0xE4, 0xD2, 0xFF]], [1, [0xFF, 0xF8, 0xFF]]];
export const shade = (t, ramp = RAMP) => { const x = Math.max(0, Math.min(1, t)), i = Math.max(1, ramp.findIndex(r => r[0] >= x)), [a, p] = ramp[i - 1], [b, q] = ramp[i], u = (x - a) / (b - a); return p.map((v, k) => v + (q[k] - v) * u); };
// 불투명도 a 와 희기 t 두 장. 획은 겹쳐 놓인다
export class Canvas {
  constructor(w, h) { this.w = w; this.h = h; this.a = new Float64Array(w * h); this.t = new Float64Array(w * h); }
  over(i, al, wh) { if (al <= 0) return; const a = this.a[i] * (1 - al) + al; this.t[i] = (this.t[i] * this.a[i] * (1 - al) + wh * al) / a; this.a[i] = a; }
  // 꺾은 줄. half: 점마다의 반 두께(텍셀), fade: 점마다의 진하기. 한 텍셀보다 가는 줄은 끊기지 않고 옅어진다. box: [x0, y0, x1, y1] 그 칸 밖에는 그리지 않는다
  stroke(P, half, al = 1, wh = 1, fade = null, box = [0, 0, this.w, this.h]) {
    const m = Math.max(...half) + 1.5, C = new Map();
    for (let i = 0; i + 1 < P.length; i++) {
      const [x0, y0] = P[i], [x1, y1] = P[i + 1], dx = x1 - x0, dy = y1 - y0, ll = dx * dx + dy * dy, xa = Math.max(box[0], Math.floor(Math.min(x0, x1) - m)), xb = Math.min(box[2], Math.ceil(Math.max(x0, x1) + m)), ya = Math.max(box[1], Math.floor(Math.min(y0, y1) - m)), yb = Math.min(box[3], Math.ceil(Math.max(y0, y1) + m));
      for (let y = ya; y < yb; y++) for (let x = xa; x < xb; x++) {
        const X = x + .5 - x0, Y = y + .5 - y0, t = ll ? Math.max(0, Math.min(1, (X * dx + Y * dy) / ll)) : 0, d = Math.hypot(X - dx * t, Y - dy * t), w = half[i] + (half[i + 1] - half[i]) * t, f = fade ? fade[i] + (fade[i + 1] - fade[i]) * t : 1, c = Math.max(0, Math.min(1, w + .5 - d)) * Math.min(1, w * 2 + .25) * f;
        if (c > 0) { const k = y * this.w + x; if (c > (C.get(k) || 0)) C.set(k, c); } } }
    for (const [k, c] of C) this.over(k, c * al, wh); return this;
  }
  // 번개는 보라다: 흰 줄 둘레의 한 텍셀(rim 의 진하기). 칸을 넘지 않는다
  flesh(rim = .9, wh = .32) {
    const {w, h, a, t} = this, L = a.map((v, i) => (t[i] > .55 ? v : 0)), g = (x, y) => (x < 0 || y < 0 || x >= w || y >= h ? 0 : L[y * w + x]);
    for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) { const i = y * w + x, m = Math.max(L[i], g(x - 1, y), g(x + 1, y), g(x, y - 1), g(x, y + 1), .6 * Math.max(g(x - 1, y - 1), g(x + 1, y - 1), g(x - 1, y + 1), g(x + 1, y + 1))), r = rim * m * (1 - L[i]); if (r <= .02) continue; const n = 1 - (1 - a[i]) * (1 - r); t[i] = (t[i] * a[i] * (1 - r) + wh * r) / n; a[i] = n; }
    return this;
  }
  rgba(ramp = RAMP) { const o = Buffer.alloc(this.w * this.h * 4); for (let i = 0; i < this.a.length; i++) { if (this.a[i] < .1) continue; const c = shade(this.t[i], ramp); o.set([...c.map(v => Math.min(255, Math.round(v / 5) * 5)), Math.round(Math.round(Math.min(1, this.a[i]) * 31) / 31 * 255)], i * 4); } return o; }
}
// 양 끝(또는 끝 하나)이 가늘어지는 반 두께
export const taper = (n, w0, w1, tip = .25, root = 0) => Array.from({length: n}, (_, i) => { const u = i / (n - 1); return Math.max(.16, (w0 + (w1 - w0) * u) * Math.min(1, (1 - u) / tip + .12, root ? u / root + .12 : 1)); });

// ---- 판 ------------------------------------------------------------------------------------------------------------------------------------------------------------
const r4 = v => { const x = Math.round(v * 1e4) / 1e4; return x === 0 ? 0 : x; };
// 네모 한 장: 가운데 o, 앞에서 보아 오른쪽 반 변 x, 위 반 변 y(블록), uv = [왼, 위, 오른, 아래] 0..1. two: 뒤에서도 보인다
export function card(o, x, y, uv, scale, two = true) {
  const k = 16 / scale, md = v => [-v[0], v[1], -v[2]], r = unit(x), u = unit(y), n = cross(r, u), hw = len(x) * k, hh = len(y) * k, O = [8 - o[0] * k, 8 + o[1] * k, 8 - o[2] * k].map(r4), X = mul(md(r), -1), U = md(u), Z = mul(md(n), -1);      // 도는 틀의 세 기둥: e_x -> -r, e_y -> u, e_z -> -n
  const by = Math.asin(Math.max(-1, Math.min(1, -X[2]))), flat = Math.cos(by) < 1e-5, ax = flat ? (X[2] < 0 ? Math.atan2(U[0], U[1]) : Math.atan2(-U[0], U[1])) : Math.atan2(U[2], Z[2]), az = flat ? 0 : Math.atan2(X[1], X[0]);
  const from = [O[0] - hw, O[1] - hh, O[2]].map(r4), to = [O[0] + hw, O[1] + hh, O[2]].map(r4), w = uv.map(v => Math.round(v * 16e5) / 1e5); if ([...from, ...to].some(v => v < -16 || v > 32)) throw new Error(`판이 모델 자리(-16..32) 밖이다: ${from} ${to}`);
  const el = {from, to, shade: false, faces: {north: {uv: w, texture: '#0', tintindex: 0}, ...(two ? {south: {uv: [w[2], w[1], w[0], w[3]], texture: '#0', tintindex: 0}} : {})}}, a = {x: r4(ax / D), y: r4(by / D), z: r4(az / D)};
  if (a.x || a.y || a.z) el.rotation = {origin: O, ...a}; return el;
}

// ---- 세 그림 ------------------------------------------------------------------------------------------------------------------------------------------------------
// 단계마다 한 장의 시트. cells: {이름: [가로, 세로(텍셀)]} 를 한 줄로 놓는다. draw(붓판, 칸 -> 그 칸의 [x0, y0, x1, y1], k) 가 k 번째 그림을 그린다. cards(칸 -> uv) 가 판들을 준다. order: [[그림, 틱], …] 불규칙한 차례
const PX = 64, PL = 60, TWIST = 38;                                                                                              // 1블록의 텍셀 수: 날 둘레, lance
const up = [0, 1, 0], at = (deg, r) => [Math.cos(deg * D) * r, 0, Math.sin(deg * D) * r];
// 축을 지나는 판: 각도 deg 쪽으로 반 폭 hw, y0 ~ y1. off: 판의 앞쪽으로 이만큼 띄운다(날의 옆면 바로 앞)
const upright = (deg, hw, y0, y1, uv, off = 0) => { const x = at(deg, hw), n = unit(cross(x, up)); return card(add([0, (y0 + y1) / 2, 0], mul(n, off)), x, [0, (y1 - y0) / 2, 0], uv, SCALE); };

// 날의 가운데 줄(창의 틀에서 z)과 반 폭: raiden_spear.mjs 의 날은 가볍게 휘어서 자루의 축보다 날 쪽에 있다. 넓적한 면 앞의 판에서 줄기는 이 줄을 따라 날을 넘나든다
export const line = L => y => { const i = Math.max(1, Math.min(L.length - 1, L.findIndex(b => b[0] >= y) < 0 ? L.length - 1 : L.findIndex(b => b[0] >= y))), [a, p] = L[i - 1], [b, q] = L[i]; return p + (q - p) * Math.max(0, Math.min(1, (y - a) / (b - a))); };      // [[y, 값], …] 을 잇는 꺾은 줄
const mid = line([[.3, 0], [.56, .010], [.7, .024], [.9, .040], [1.1, .049], [1.3, .035], [1.45, .004], [1.6, -.035], [1.9, -.12]]);
const LY = 1.42;
// 찌르기 앞의 번개. end · half: 줄기 셋이 끝나는 높이와 반 두께(뿌리, 끝. 텍셀)이고, 그림마다 셋이 판 셋을 돌아가며 맡는다. forks · last: 줄기마다의 곁가지 수와 가지가 나는 마지막 자리(길이의 몫). wild: 길 전체의 휨.
// side: 벌어지는 가지의 굵기의 배수. pairs: 벌어지는 가지의 짝들, stars: 축에 가로놓인 판 [높이, 칸, 반 변]
function thrust({y1, end, half, forks, last, wild, side: thick, pairs, stars = []}) {
  const h = Math.round((y1 - LY) * PL), cells = {a: [48, h], b: [48, h], c: [48, h], f: [48, 96], g: [48, 96], ...(stars.length ? {s: [48, 48], t: [48, 48]} : {})};
  return {
    n: 6, cells, order: [[0, 1], [3, 1], [1, 1], [4, 1], [2, 1], [5, 1], [3, 1], [0, 1], [4, 1], [2, 1], [1, 1], [5, 1]],
    draw(cv, box, k) {
      ['a', 'b', 'c'].forEach((n, j) => { const B = box(n), X = v => (B[0] + B[2]) / 2 + v * PL, Y = v => B[3] - (v - LY) * PL, r = Rng(7300 + k * 211 + j * 6007), e = (j + k) % 3, [w0, w1] = half[e], P = jag([X(0), Y(1.5)], [X(r(-.05, .05)), Y(end[e])], .24, r, 5, wild).map(([x, y]) => [Math.max(B[0] + 2, Math.min(B[2] - 2, x)), y]), N = P.length - 1;
        for (let b = 0; b < forks; b++) { const i = Math.round(N * r(.06, last)), g = r() < .5 ? -1 : 1, l = r(.35, .75) * PL, q = jag(P[i], [P[i][0] + g * l * r(.28, .5), P[i][1] - l], .16, r, 4); cv.stroke(q, taper(q.length, w0 * .56, .32), .95, .95, null, B); }
        cv.stroke(P, taper(N + 1, w0, w1, .12), 1, 1, null, B); });
      // 앞으로 벌어지는 가지: 칸의 아래 가운데가 뿌리다
      ['f', 'g'].forEach((n, j) => { const B = box(n), r = Rng(8800 + k * 307 + j * 71), P = jag([(B[0] + B[2]) / 2, B[3] - 1], [(B[0] + B[2]) / 2 + r(-.18, .18) * PL, B[1] + r(.05, .35) * PL], .13, r, 4); for (let b = 0; b < 2; b++) { const i = Math.round((P.length - 1) * r(.2, .65)), g = r() < .5 ? -1 : 1, q = jag(P[i], [P[i][0] + g * r(.13, .25) * PL, P[i][1] - r(.2, .45) * PL], .18, r, 3); cv.stroke(q, taper(q.length, .5 * thick, .28 * thick), .95, .95, null, B); } cv.stroke(P, taper(P.length, .95 * thick, .4 * thick), 1, 1, null, B); });
      // 축에 가로놓인 판(TWIST 만큼 기울어 있어서 옆에서도 금 하나로 보이지 않는다): 가운데에서 사방으로 꺾여 나가는 가지
      if (stars.length) ['s', 't'].forEach((n, j) => { const B = box(n), r = Rng(9900 + k * 401 + j * 83), cx = (B[0] + B[2]) / 2, cy = (B[1] + B[3]) / 2, m = 4 + (k + j) % 2, a0 = r(0, 360); for (let b = 0; b < m; b++) { const a = (a0 + b * 360 / m + r(-24, 24)) * D, l = r(.18, .37) * PL, q = jag([cx + r(-1, 1), cy + r(-1, 1)], [cx + Math.cos(a) * l, cy + Math.sin(a) * l], .22, r, 3); cv.stroke(q, taper(q.length, .9, .35), 1, 1, null, B); } });
      cv.flesh(); },
    cards: uv => { const out = [0, 60, 120].map((d, i) => upright(d, .4, LY, y1, uv('abc'[i])));
      // 가지는 축에서 갈라져 앞으로 가며 25~36도로 벌어진다(싸움의 렌즈에서는 아바타가 줄기를 가리므로 그 양옆과 위로 나오는 이 가지들이 보인다). 짝마다 판 둘을 제 길을 축으로 엇갈려 세운다: 하나만 세우면 모서리로 보일 때 곧은 금이 된다. 홀수째 짝은 그림을 뒤집어 쓴다
      pairs.forEach(([d, y, out1, l], i) => { const o = at(d, 1), dir = unit(add(mul(o, out1), up)), flat = unit(cross(dir, o)); for (const [n, turn] of [['f', 45], ['g', -45]]) { const w = (turn + i * 13) * D, s = add(mul(flat, Math.cos(w)), mul(cross(dir, flat), Math.sin(w))), [u0, v0, u1, v1] = uv(n); out.push(card(add([0, y, 0], mul(dir, l)), mul(s, l / 2), mul(dir, l), i & 1 ? [u1, v0, u0, v1] : [u0, v0, u1, v1], SCALE)); } });
      stars.forEach(([y, n, r], i) => { const w = (i & 1 ? -TWIST : TWIST) * D; out.push(card([0, y, 0], mul(at(35 * i, 1), r), mul(add(mul(at(35 * i + 90, 1), Math.cos(w)), mul(up, Math.sin(w))), r), uv(n), SCALE)); }); return out; },
  };
}
// 날을 타는 두 그림. o: px 1블록의 텍셀 수, y0 ~ y1 판이 덮는 높이, hw 판의 반 폭, lean 판마다의 줄기가 따르는 가운데 줄(높이 -> 옆으로 얼마), from · to 판마다 줄기의 두 끝, depth 꺾임의 잘기, cards(칸 -> uv) 판들
const cellsOf = ({px, y0, y1, hw, lean}) => Object.fromEntries(lean.map((_, j) => ['abcd'[j], [Math.round(2 * hw * px), Math.round((y1 - y0) * px)]]));
export const crawl = o => { const {px, y0, lean, from, to, depth = 4, cards} = o, bend = (j, h) => lean[j](y0 + h / px) * px; return {
  n: 12, cells: cellsOf(o), order: [[0, 1], [1, 1], [2, 2], [3, 1], [6, 1], [7, 1], [5, 1], [4, 2], [8, 1], [9, 1], [10, 1], [11, 2], [2, 1], [3, 1], [7, 2], [1, 1], [9, 1], [5, 1]], cards,
  // 한 줄기가 네 그림에 걸쳐 기어오른다: 길은 그대로이고 보이는 토막이 위로 간다
  draw(cv, box, k) { lean.forEach((_, j) => {
    const B = box('abcd'[j]), go = k + j * 2, run = Math.floor(go / 4) % 3, step = go % 4, rnd = Rng(4100 + run * 37 + j * 911), X = v => (B[0] + B[2]) / 2 + v * px, Y = v => B[3] - (v - y0) * px, P = jag([X(rnd(-.03, .03)), Y(from[j])], [X(rnd(-.02, .02)), Y(to[j])], .26, rnd, depth, .05).map(([x, y]) => [x + bend(j, B[3] - y), y]), N = P.length - 1, u0 = [-.05, .12, .34, .58][step], u1 = [.46, .68, .90, 1.05][step];
    const f = P.map((_, i) => { const u = i / N; return u < u0 || u > u1 ? 0 : Math.min(1, (u - u0) / .16 + .1, (u1 - u) / .07 + .25); }), r2 = Rng(9000 + k * 131 + j * 17);
    cv.stroke(P.map(([x, y]) => [x + r2(-.5, .5), y]), P.map((_, i) => .42 + .22 * f[i]), 1, 1, f, B);
    // 앞 끝에서 갈라지는 아주 짧은 가지 하나
    const i = Math.max(1, Math.min(N - 1, Math.round(Math.min(.97, u1 - .06) * N))), g = r2() < .5 ? -1 : 1, q = jag(P[i], [P[i][0] + g * r2(3, 5.5), P[i][1] - r2(2, 6)], .2, r2, 2); cv.stroke(q, taper(q.length, .45, .3), .95, .95, null, B); }); cv.flesh(); },
}; };
// leap: 튀는 가지가 나는 높이(y 에서 h 만큼), 옆으로 reach, 위로 rise, 가장 높은 곳 top
export const coil = o => { const {px, y0, lean, from, to, depth = 4, leap, cards} = o, bend = (j, h) => lean[j](y0 + h / px) * px; return {
  n: 12, cells: cellsOf(o), order: [[0, 1], [1, 1], [2, 1], [6, 2], [7, 1], [3, 1], [4, 1], [5, 2], [10, 1], [11, 1], [8, 1], [9, 1], [1, 1], [2, 2], [7, 1], [8, 1], [4, 1], [5, 1], [0, 2], [11, 1]], cards,
  // 판마다 날을 감는 줄기 하나와 튀는 가지 하나. 가지는 두 그림을 산다: 처음에는 온전하고, 다음에는 바깥쪽부터 꺼져 뿌리 쪽만 이어진 줄로 남는다(점선으로 흩어지지 않는다)
  draw(cv, box, k) { lean.forEach((_, j) => {
    const B = box('abcd'[j]), X = v => (B[0] + B[2]) / 2 + v * px, Y = v => B[3] - (v - y0) * px, r = Rng(5200 + k * 101 + j * 7919), main = jag([X(r(-.05, .05)), Y(from[j])], [X(r(-.03, .03)), Y(to[j])], .26, r, depth, .055).map(([x, y]) => [x + bend(j, B[3] - y), y]);
    for (const age of [1, 0]) {
      const n = (k - age + 12) % 12, q = Rng(6100 + n * 389 + j * 53), y = leap.y + ((n * 5 + j * 3) % 8 + q(0, 1)) / 8 * leap.h, g = (n >> 1 ^ j) & 1 ? 1 : -1, reach = q(...leap.reach), rise = q(...leap.rise), x0 = bend(j, (y - y0) * px) / px, P = jag([X(x0 + g * .02), Y(y)], [X(x0 + g * (.03 + reach)), Y(Math.min(leap.top, y + rise))], .26, q, 3, .14), N = P.length - 1;
      if (age) { const Q = P.slice(0, Math.max(3, Math.ceil(N * .6) + 1)); cv.stroke(Q, taper(Q.length, .52, .30, .3), 1, .95, null, B); continue; }
      cv.stroke(P, taper(N + 1, .62, .36, .2), 1, 1, null, B); const i = Math.round(N * q(.35, .6)), z = jag(P[i], [P[i][0] + g * q(2, 6), P[i][1] + (rise > .14 ? 1 : -1) * q(7, 13)], .16, q, 2); cv.stroke(z, taper(z.length, .44, .26), .95, .95, null, B); }
    cv.stroke(main, main.map((_, i) => .60 + .22 * Math.sin(i * .9 + k * 2 + j)), 1, 1, main.map((_, i) => Math.min(1, i / 3 + .2, (main.length - 1 - i) / 3 + .2)), B); }); cv.flesh(); },
}; };
const LOW = {y0: .30, y1: 1.80, hw: .1875}, HIGH = {y0: .25, y1: 2.0, hw: .5}, both = y => -mid(y), none = () => 0;
const LEVEL = {
  low: crawl({px: PX, ...LOW, lean: [mid, both, none], from: [.36, .36, .36], to: [1.66, 1.66, 1.66],
    cards: uv => [upright(90, LOW.hw, LOW.y0, LOW.y1, uv('a'), .036), upright(-90, LOW.hw, LOW.y0, LOW.y1, uv('b'), .036), upright(0, LOW.hw, LOW.y0, LOW.y1, uv('c'))]}),
  high: coil({px: PX, ...HIGH, lean: [mid, both, none, none], from: [.40, .40, .52, .52], to: [1.68, 1.68, 1.68, 1.68], leap: {y: .60, h: .95, reach: [.20, .38], rise: [-.06, .34], top: 1.95},
    cards: uv => [upright(90, HIGH.hw, HIGH.y0, HIGH.y1, uv('a'), .036), upright(-90, HIGH.hw, HIGH.y0, HIGH.y1, uv('b'), .036), upright(28, HIGH.hw, HIGH.y0, HIGH.y1, uv('c')), upright(-28, HIGH.hw, HIGH.y0, HIGH.y1, uv('d'))]}),
  // 가지의 짝: [각도, 뿌리의 높이, 앞으로 1에 옆으로 얼마, 반 길이]
  lance: thrust({y1: 5.02, end: [4.94, 4.5, 3.8], half: [[1.75, .85], [1.3, .65], [1.05, .55]], forks: 4, last: .86, wild: .05, side: 1.2,
    pairs: [[20, 1.56, .55, .6], [140, 1.66, .50, .6], [262, 1.86, .46, .6], [75, 2.35, .66, .55], [200, 2.85, .72, .5], [320, 3.35, .72, .5]]}),
  lance_near: thrust({y1: 3.94, end: [3.86, 3.3, 2.6], half: [[1.25, .45], [1.0, .5], [.8, .5]], forks: 3, last: .6, wild: .035, side: 1,
    pairs: [[20, 1.56, .55, .6], [140, 1.66, .50, .6], [262, 1.86, .46, .6]], stars: [[1.8, 's', .28], [2.35, 't', .34]]}),
};

// 시트 한 벌: {w, h, n, px(그림들을 아래로 이은 것), order, elements}
export function sheet(L) {
  const names = Object.keys(L.cells), x = {}, y = {}; let cx = 0, h = 0, w = 0;
  // 높은 칸부터 한 줄로, 그 뒤의 낮은 칸들은 위아래로 포갠다
  for (const n of names) { const [a, b] = L.cells[n], top = Math.max(...names.map(q => L.cells[q][1])); if (b === top || !h) { x[n] = cx; y[n] = 0; cx += a; h = Math.max(h, b); w = cx; } else { let col = names.find(q => x[q] !== undefined && x[q] >= w - a && y[q] + L.cells[q][1] + b <= h && L.cells[q][1] !== top && !names.some(z => x[z] === x[q] && y[z] >= y[q] + L.cells[q][1])); if (col) { x[n] = x[col]; y[n] = y[col] + L.cells[col][1]; } else { x[n] = w; y[n] = 0; w += a; } } }
  const W = Math.ceil(w / 16) * 16, H = Math.ceil(h / 16) * 16, frames = Array.from({length: L.n}, (_, k) => { const cv = new Canvas(W, H); L.draw(cv, n => [x[n], y[n], x[n] + L.cells[n][0], y[n] + L.cells[n][1]], k);
    for (const n of names) { const [a, b] = L.cells[n]; for (let j = 0; j < b; j++) for (let i = 0; i < a; i++) if (!i || !j || i === a - 1 || j === b - 1) cv.a[(y[n] + j) * W + x[n] + i] = 0; }      // 칸의 둘레 한 텍셀은 비운다: 판의 모서리가 옆 칸의 그림(가지의 뿌리)을 집어 허공에 점을 찍지 않게
    return cv.rgba(); });
  const uv = n => [x[n] / W, y[n] / H, (x[n] + L.cells[n][0]) / W, (y[n] + L.cells[n][1]) / H];
  return {w: W, h: H, n: L.n, px: Buffer.concat(frames), order: L.order, elements: L.cards(uv)};
}
export const itemFile = (model, tint = CARD) => ({model: {type: 'minecraft:model', model, tints: [{type: 'minecraft:constant', value: tint}]}});
// 아이템 아틀라스에 없는 것만 더한다(이 빌더의 것만 건드린다). gone: 이제 쓰지 않는 것
export function atlas(rp, ids, gone = []) { const f = path.join(rp, 'assets/minecraft/atlases/items.json'), a = JSON.parse(fs.readFileSync(f, 'utf8')), was = JSON.stringify(a); a.sources = a.sources.filter(s => !gone.includes(s.resource)); a.sources.push(...ids.filter(id => !a.sources.some(s => s.resource === id)).map(resource => ({type: 'minecraft:single', resource}))); if (JSON.stringify(a) !== was) fs.writeFileSync(f, JSON.stringify(a, null, 2) + '\n'); }
export const save = (f, x) => { fs.mkdirSync(path.dirname(f), {recursive: true}); const b = Buffer.isBuffer(x) ? x : Buffer.from(typeof x === 'string' ? x : JSON.stringify(x)); if (!fs.existsSync(f) || !fs.readFileSync(f).equals(b)) fs.writeFileSync(f, b); };

// 시트 s 를 그림 · 모델 · 아이템으로 적는다: rlk:<dir>/<name>. models: {이름: 판들} 이면 한 그림을 나눠 쓰는 모델 여럿
export function write(rp, dir, name, s, models = {[name]: s.elements}) {
  const A = path.join(rp, 'assets/rlk'), id = `rlk:${dir}/${name}`, t = path.join(A, `textures/${dir}/${name}.png`);
  save(t, png(s.w, s.h * s.n, s.px)); save(t + '.mcmeta', {animation: {frametime: 1, width: s.w, height: s.h, frames: s.order.map(([index, time]) => (time === 1 ? index : {index, time}))}});
  for (const [m, elements] of Object.entries(models)) { save(path.join(A, `models/item/${dir}/${m}.json`), {textures: {0: id, particle: id}, elements}); save(path.join(A, `items/${dir}/${m}.json`), itemFile(`rlk:item/${dir}/${m}`)); }
  return id;
}

export function buildVolt(rp) {
  const A = path.join(rp, 'assets/rlk'), ids = [], say = [];
  for (const l of [...LEVELS, 'lance_near']) {
    if (l === 'off') { save(path.join(A, 'items/raiden/volt/off.json'), {model: {type: 'minecraft:empty'}}); continue; }
    const s = sheet(LEVEL[l]); ids.push(write(rp, 'raiden/volt', l, s));
    say.push(`${l} ${s.elements.length} cards, ${s.w}x${s.h} x ${s.n}, a round of ${s.order.reduce((a, o) => a + o[1], 0)} ticks`);
  }
  atlas(rp, ids); console.log(`volt: ${say.join('; ')}`);
}
