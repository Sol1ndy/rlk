#!/usr/bin/env node
// 다섯 손의 라이덴이 순간이동할 때 남는 허물: boss/raiden/ghost3/{out,in,clear} 와 그 모델 · 텍스처
//   node tools/build_raiden_ghost3.mjs --datapack <데이터팩> --resourcepack <리소스팩> [--clips <파일>]        (클립을 고쳤으면 리그 다음에 부른다)
//
// 자세 · 모양 · 색 · 걸음 · 시계 · 번개는 1페이즈의 허물(build_raiden_ghost.mjs 의 머리)과 같다. 다른 것:
//   무엇    몸과 큰 칼만 남는다. 검은 팔과 원판은 번개로 흩어진다(모듈이 같은 틱에 부르는 fx/burst). 칼이 손을 떠나 있거나 소용돌이에 든 동안의 자세에는 칼이 없다
//   이름    길마다 하나다. 어느 자세인지는 부른 이(@s = 몸)의 리그가 보이는 클립으로만 고른다
//   그림    모든 자세가 한 장(raiden/ghost3/all)을 나눠 쓴다. tools/dev/atlas_px.py 가 아이템 아틀라스가 넘친다고 하면 그 너비 WIDE 를 바꾼다
import path from 'node:path';
import {pathToFileURL} from 'node:url';
import {execFileSync} from 'node:child_process';
import {assemble} from './raiden/raiden_parts.mjs';
import {CALL, WAY, cutter, share, wear, twin, bodily, veil, tree, workshop} from './raiden_ghost_lib.mjs';

const arg = n => { const i = process.argv.indexOf('--' + n); return i < 0 ? null : process.argv[i + 1]; }, DP = arg('datapack'), RP = arg('resourcepack'), HERE = path.dirname(new URL(import.meta.url).pathname);
if (!DP || !RP) { console.error('--datapack <폴더> --resourcepack <폴더> [--clips <파일>]'); process.exit(2); }
const API = JSON.parse(execFileSync('python3', [path.join(HERE, 'mboss_raiden/api3.py'), '--clips'], {env: {...process.env, PYTHONDONTWRITEBYTECODE: '1'}}).toString()), {CLIPS3} = await import(pathToFileURL(path.resolve(arg('clips') || path.join(HERE, 'raiden/raiden3_clips.mjs'))).href);

// 사라지고 나타나는 순간의 자세: 순간이동하는 세 클립의 틱(계약의 gone)과, 감춰진 채로 시작하는 클립(계약의 pre 가 있는 패턴)의 3틱. 그 밖의 순간에는 서 있는 자세다
const gone = i => Object.entries(API.gone).flatMap(([c, l]) => l.map(e => [c, e[i]])), NEAR = Object.keys(API.clips).filter(c => /^p3_(pass7?|empty|throw|rift|hide2?_[abc]|star|gate|round|ring)$/.test(c)), AT = {out: gone(0), in: [...gone(1), ...NEAR.map(c => [c, 3])]};
// 부르는 때의 rdRigT 는 자세의 틱보다 이만큼 앞이다(build_raiden_ghost.mjs). 별의 짧은 순간이동은 보이기 한 틱 앞에 모은다
const LEAD = {out: () => 1, in: c => (c === 'p3_star' ? 2 : 3)}, ASK = 5, N = WAY.length, KEYS = [...API.body, 'blade'], tick = (c, at) => (typeof at === 'number' ? at : API.clips[c].events[at]);      // ASK: 부를 때 묻는 수의 한도

const WIDE = 1024;
const w = workshop({dp: DP, rp: RP, dir: 'raiden/ghost3', root: 'boss/raiden/ghost3', head: '# tools/build_raiden_ghost3.mjs 가 쓴다. 손으로 고치지 않는다'}), MESH = await assemble(3), slice = cutter(Object.fromEntries(KEYS.map(n => [n, MESH[n]])), N), made = [], say = [];
function cast([c, at]) {
  const all = CLIPS3[c].sample(tick(c, at)), pose = Object.fromEntries(KEYS.map(n => [n, all[n]])), was = twin(made, pose); if (was) return was;
  const m = {p: `${c}_${at}`, pose, cut: slice(pose), of: `${c} ${at}`}; made.push(m); return m;
}
const rest = cast(['p3_idle', 0]), ways = Object.entries(AT).map(([way, l]) => [way, l.map(x => [API.clips[x[0]].id, tick(...x) - LEAD[way](x[0]), cast(x)]).sort((a, b) => a[0] - b[0] || a[1] - b[1])]);
const pic = share(made.map(m => m.cut), WIDE, 'all'); for (const m of made) { const {G, n} = wear(w, m.p, m.cut, N); m.G = G; say.push(`${m.p} ${n}`); }
const asked = Math.max(...ways.map(([way, S]) => tree(w, way, {S, most: ASK, rest, lines: m => [...bodily('rlk:raiden/ghost3/', way, m), veil(way, m), ...CALL], top: way, at: `at/${way}`, name: way, who: '몸과 칼이'})));
w.fn('clear', '# 허물을 모두 지운다: 꼬리표도 시계도 1페이즈의 허물과 하나다', 'function rlk:boss/raiden/ghost/clear');
const wrote = w.close(); console.log(`자세(조각/면): ${say.join(', ')}`); console.log(`허물: 자세 ${made.length}, 그림 ${pic.w}x${pic.h}, 디스플레이 ${N + 1}, 부를 때 명령 ${N + 1 + CALL.length + asked} 까지, ${wrote}`);
