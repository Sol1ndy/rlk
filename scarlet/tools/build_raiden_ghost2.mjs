#!/usr/bin/env node
// 갑주를 입은 라이덴이 순간이동할 때 남는 허물: 갑주의 boss/raiden/ghost2/{out,in,clear} 와 그 안의 몸 ghost2/body/{out,in}, 그 모델 · 텍스처
//   node tools/build_raiden_ghost2.mjs --datapack <데이터팩> --resourcepack <리소스팩> [--clips <파일>]
//
// 걸음 · 시계 · 색 · 번개는 1페이즈의 허물(build_raiden_ghost.mjs 의 머리)과 같다. 다른 것:
//   갑주    큰 조각 여덟(BIG)만 남는다. 조각은 제 긴 축을 가로질러 한 번만 자른다: 모델은 자세와 상관없이 하나이고, 자세마다의 함수가 그 순간의 자리에 놓는다. 후광은 납작한 그림 한 장이다(고리의 구멍이 비어 보인다).
//           흩어지는 쪽은 앞에서 본 화면에서 그 조각의 긴 축에 수직이다: 옆으로 누운 언월도의 토막은 위아래로, 선 팔의 토막은 양옆으로 갈라진다
//   몸      1페이즈처럼 자세마다 자른다. 모듈은 이것을 따로 부르지 않는다: 두 페이즈가 같이 부르는 ghost/{out,in}/guard 가 갑주를 입은 클립이면 여기로 넘긴다(1페이즈의 자세는 창을 들고 땅에 서 있어서, 갑주 안에 떠 있는 빈손의 몸과 겹치지 않는다)
//   높이    북이 찢어진 만큼 갑주도 몸도 낮게 선다. 큰 손은 땅에 그대로다(rig2/sink)
//   수      둘을 합쳐 디스플레이 MOST 개까지다. 몸은 작고 갑주 한가운데에 있어서 조각을 담는 디스플레이가 넷이면 되고, 제 번개는 없다(뒤의 후광에서 튄다)
import path from 'node:path';
import {pathToFileURL} from 'node:url';
import {execFileSync} from 'node:child_process';
import {assemble} from './raiden/raiden_parts.mjs';
import {bakeFace, add, sub, mul, dot, qm, qr, qa, clamp} from './raiden/raiden_kit.mjs';
import {shade} from './raiden/raiden_volt.mjs';
import {NEW, INK, WAY, cutter, pack, wear, twin, tf, shard, spark, CALL, bodily, tree, workshop} from './raiden_ghost_lib.mjs';

const arg = n => { const i = process.argv.indexOf('--' + n); return i < 0 ? null : process.argv[i + 1]; }, DP = arg('datapack'), RP = arg('resourcepack'), HERE = path.dirname(new URL(import.meta.url).pathname);
if (!DP || !RP) { console.error('--datapack <폴더> --resourcepack <폴더> [--clips <파일>]'); process.exit(2); }
const API = JSON.parse(execFileSync('python3', [path.join(HERE, 'mboss_raiden/api2.py'), '--clips'], {env: {...process.env, PYTHONDONTWRITEBYTECODE: '1'}}).toString()), {CLIPS2} = await import(pathToFileURL(path.resolve(arg('clips') || path.join(HERE, 'raiden/raiden2_clips.mjs'))).href);

// 사라지고 나타나는 순간의 자세: 순간이동하는 두 클립의 틱(계약의 gone)과, 감춰진 채로 시작하는 클립(SPOTS2 의 front2 에 나타나는 패턴)의 3틱. 그 밖의 순간에는 서 있는 자세다
const NEAR = ['p2_drum1', 'p2_drum2', 'p2_drum3', 'p2_drum4', 'p2_drum5', 'p2_cuts', 'p2_clap', 'p2_rings'], gone = i => Object.entries(API.gone).flatMap(([c, l]) => l.map(e => [c, e[i]]));
const AT = {out: gone(0), in: [...gone(1), ...NEAR.map(c => [c, 3])]}, LEAD = {out: 1, in: 3}, ASK = 4, tick = (c, at) => (typeof at === 'number' ? at : API.clips[c].events[at]);     // LEAD: build_raiden_ghost.mjs. ASK: 부를 때 묻는 수의 한도
// 큰 조각: n 디스플레이의 수, up 그 조각의 긴 축이 위를 보게 세우는 회전, item 모양이 여럿인 것의 모양(순간이동하는 틱의 큰 손은 늘 펴져 있다)
const PALM = qa('x', -90), BIG = {halo: {n: 3}, g_sode: {n: 2}, g_upper: {n: 2}, g_fore: {n: 2}, g_hand: {n: 1}, glaive: {n: 3}, gh_l: {n: 2, up: PALM, state: 'open'}, gh_r: {n: 2, up: PALM, state: 'open'}}, LACED = ['halo', 'g_upper', 'g_fore'], HER = 4, MOST = 24;      // LACED: 번개가 튀는 조각, HER: 몸의 디스플레이
const BAND = .25, TEX = 1 / 16, SLIM = .5, FAR = 1.2;                             // 조각의 높이, 텍셀(칸), 다 흩어졌을 때 가늘어진 만큼, 몸의 허물보다 멀리 흩어지는 배수
const STEP = 6, GROUND = 'rlk_rd_ghl';                                             // rig2 의 #y rdRigY 가 북 하나에 이만큼 간다(.1칸). GROUND: 땅에 그대로 있는 조각의 꼬리표

const w = workshop({dp: DP, rp: RP, dir: 'raiden/ghost2', root: 'boss/raiden/ghost2', head: '# tools/build_raiden_ghost2.mjs 가 쓴다. 손으로 고치지 않는다'}), MESH = await assemble(2), say = [], unturn = q => [-q[0], -q[1], -q[2], q[3]], O = [0, 0, 0], I = [0, 0, 0, 1];
// 납작한 그림: 앞(+z)에서 본 조각의 밝기를 보랏빛으로 옮기고 높이 BAND 의 띠로 자른다. 비어 있는 곳은 비어 있다
function flat(mesh, n) {
  const F = mesh.f.map(f => bakeFace(f)).filter(Boolean).map(b => ({b, o: add(b.o, add(mul(b.R, b.cx), mul(b.Up, b.cy)))})), P = mesh.f.flatMap(f => f.P), lo = [0, 1, 2].map(i => Math.min(...P.map(p => p[i]))), hi = [0, 1, 2].map(i => Math.max(...P.map(p => p[i]))), W = Math.ceil((hi[0] - lo[0]) / TEX), rows = Math.round(BAND / TEX), top = Math.ceil(hi[1] / BAND), m = top - Math.floor(lo[1] / BAND), cx = (lo[0] + hi[0]) / 2, z = (lo[2] + hi[2]) / 2;
  const L = Array.from({length: m * rows}, () => new Float32Array(W).fill(-1)), Z = L.map(() => new Float32Array(W).fill(-9)), at = i => cx + (i + .5 - W / 2) * TEX, up = j => top * BAND - (j + .5) * BAND / rows;
  for (const {b, o} of F) { if (Math.abs(b.n[2]) < .05) continue; const e = (Math.abs(b.R[0]) * b.w + Math.abs(b.Up[0]) * b.h) / 2, h = (Math.abs(b.R[1]) * b.w + Math.abs(b.Up[1]) * b.h) / 2;
    for (let j = Math.max(0, Math.floor((top * BAND - o[1] - h) * rows / BAND)); j < L.length && up(j) > o[1] - h; j++) for (let i = Math.max(0, Math.floor((o[0] - e - at(0)) / TEX)); i < W && at(i) < o[0] + e; i++) {
      const p = [at(i), up(j), 0], d = (dot(b.n, sub(o, p))) / b.n[2], v = sub([p[0], p[1], d], o), x = dot(v, b.R) / b.w + .5, y = .5 - dot(v, b.Up) / b.h; if (x < 0 || x >= 1 || y < 0 || y >= 1 || d <= Z[j][i]) continue; const k = (Math.floor(y * b.Ht) * b.Wt + Math.floor(x * b.Wt)) * 4; if (b.px[k + 3] < 128) continue;
      Z[j][i] = d; L[j][i] = (.3 * b.px[k] + .59 * b.px[k + 1] + .11 * b.px[k + 2]) / 255; } }
  const cells = [], boxes = []; for (let j = 0; j < m; j++) { const px = Buffer.alloc(W * (rows + 1) * 4); let any = false;
    for (let y = 0; y <= rows; y++) for (let i = 0; i < W; i++) { const r = L[j * rows + Math.max(0, y - 1)], v = r[i]; if (v < 0) continue; any = true; const t = .07 + .78 * clamp((v - .06) / .66) ** .85, rim = !(r[i - 1] >= 0) || !(r[i + 1] >= 0); px.set([...shade(y === 0 ? clamp(t * .3 + .68) : clamp(t + (y === 1 ? .16 : 0) + (rim ? .12 : 0)), INK).map(Math.round), Math.round((y === 0 ? .84 : rim || y === 1 ? .74 : .64) * 255)], (y * W + i) * 4); }
    if (any) { cells.push({w: W, h: rows + 1, px}); boxes.push({o: [cx, (top - j - .5) * BAND, z], X: [1, 0, 0], Y: [0, 1, 0], Z: [0, 0, 1], h: [W * TEX / 2, BAND / 2, 0], k: j % n, f: {north: cells.length - 1, south: cells.length - 1}}); } }
  return {boxes, sheet: pack(cells, W + 2)};
}
const PIECE = Object.fromEntries(Object.entries(BIG).map(([name, {n, up = I, state}]) => { const {mesh} = MESH[state ? `${name}_${state}` : name], cut = name === 'halo' ? flat(mesh, n) : cutter({[name]: {mesh}}, n, BAND)({[name]: {t: O, q: up, s: [1, 1, 1]}}), {G, n: text} = wear(w, name, cut, n, TEX); say.push(`${name} ${text}`); return [name, {G, n, back: unturn(up), boxes: cut.boxes}]; }));

// 갑주 한 자세의 줄
const armour = (way, {pose}) => {
  const seat = name => { const {G, back} = PIECE[name], {t, q, s} = pose[name], r = qm(q, back); return {r, s: s[0], o: add(t, qr(r, [0, G.mid * s[0], 0]))}; };
  const shards = Object.keys(BIG).flatMap((name, i) => { const {G, n} = PIECE[name], {r, s, o} = seat(name), a = qr(r, [0, 1, 0]), l = Math.hypot(a[0], a[1]), side = l < .35 ? [1, 0] : [a[1] / l, -a[0] / l];
    return Array.from({length: n}, (_, k) => { const [x, y, z, turn] = WAY[(i * 2 + k) % 6].map((v, j) => (j < 3 ? v * FAR : v)), line = shard(way, `rlk:raiden/ghost2/${name}`, k, n, u => { const S = G.S * s, thin = S * (1 - SLIM * u); return tf(add(o, [side[0] * x * u, side[1] * x * u + y * u * u, -z * u]), qm(qa('y', turn * u), r), [thin, S, thin]); }); return name.startsWith('gh_') ? line.replace(`"${NEW}"`, `"${NEW}","${GROUND}"`) : line; }); });
  const laces = LACED.map(name => { const {boxes} = PIECE[name], {r, s, o} = seat(name), e = [0, 1, 2].map(j => (Math.max(...boxes.map(b => b.o[j] + b.h[j])) - Math.min(...boxes.map(b => b.o[j] - b.h[j]))) * s); return spark(way, u => tf(add(o, [0, 0, -.2 * u]), r, name === 'halo' ? [e[0] * 1.05, e[1] * .85, .5] : [e[0] / .7 * (1 + .25 * u), e[1] / 1.1, e[2] / .7 * (1 + .25 * u)])); });
  return [...shards, ...laces];
};
// 부르는 줄의 끝: 부른 자리에 놓는다. 가라앉은 갑주는 그만큼 아래에
const DONE = [CALL[0], `execute if score #y rdRigY matches ${STEP / 2}.. run function ${w.ns}sunk`, CALL[1]];
w.fn('sunk', '# 북이 찢어져 가라앉은 갑주의 허물: 이 틱에 세운 조각을 북 하나에 .1칸씩 내린다. 큰 손은 땅에 그대로다', ...[1, 2, 3, 4].map(k => `execute if score #y rdRigY matches ${k * STEP - STEP / 2}..${k < 4 ? k * STEP + STEP / 2 - 1 : ''} run tp @e[type=minecraft:item_display,tag=${NEW},tag=!${GROUND}] ~ ~-0.${k} ~ ~ 0`));
// 부품 keys 의 자세를 찾는 함수: 이미 쓴 자세와 같으면 그것을 쓴다. more: 자세마다 따로 만드는 것
const poses = (keys, more) => { const made = []; return ([c, at]) => {
  const all = CLIPS2[c].sample(tick(c, at)), pose = Object.fromEntries(keys.map(n => [n, all[n]])), was = twin(made, pose); if (was) return was;
  const p = `${c}_${at}`, m = {p, pose, of: `${c} ${at}`, ...more?.(p, pose)}; made.push(m); return m; }; };
// 갑주와 그 안의 몸. 몸은 1페이즈처럼 자세마다 자른다
const BODY = API.body, slice = cutter(Object.fromEntries(BODY.map(n => [n, MESH[n]])), HER), told = []; let count = 0;
for (const [part, who, find, lines] of [['', '갑주가', poses(Object.keys(BIG)), armour], ['body/', '몸이', poses(BODY, (p, pose) => { const {G, n} = wear(w, p, slice(pose), HER); say.push(`${p} ${n}`); return {G}; }), (way, m) => bodily('rlk:raiden/ghost2/', way, m, HER)]]) {
  const rest = find(['p2_idle', 0]), n = lines('out', rest).length; let asked = 0; count += n;
  for (const [way, l] of Object.entries(AT)) { const S = l.map(x => [API.clips[x[0]].id, tick(...x) - LEAD[way], find(x)]).sort((a, b) => a[0] - b[0] || a[1] - b[1]); asked = Math.max(asked, tree(w, way, {S, most: ASK, rest, lines: m => [...lines(way, m), ...DONE], top: part + way, at: `${part}at/${way}`, name: way, who})); }
  told.push(`${who} 디스플레이 ${n}, 부를 때 명령 ${n + DONE.length + asked} 까지`);
}
w.fn('clear', '# 허물을 모두 지운다: 꼬리표도 시계도 1페이즈의 허물과 하나다', 'function rlk:boss/raiden/ghost/clear');
const wrote = w.close(); console.log(`조각(상자/면): ${say.join(', ')}`); console.log(`허물. ${told.join('. ')}. ${wrote}`); if (count > MOST) { console.error(`디스플레이 ${MOST}개까지다`); process.exit(1); }
