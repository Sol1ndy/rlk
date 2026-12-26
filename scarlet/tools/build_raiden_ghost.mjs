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
//   걸음    (raiden_ghost_lib.mjs) 조각은 디스플레이 N 개에 이웃끼리 다른 것에 들도록 나누어 담는다. 디스플레이마다 가는 곳이 다르다. 조각 사이의 번개(seam)가 디스플레이 하나.
//           디스플레이는 앞으로 할 일을 틱마다 한 칸씩 data.n 에 지니고 태어난다. 시계(ghost/tick)는 맨 앞 칸을 제 몸에 합치고 버린다. 다 쓰면 지운다: 목숨을 세는 곳은 이 목록 하나다.
//   시계    부른 틱의 끝에도 한 번 돈다(#tick 안에서 부른 schedule 1t 는 그 틱의 끝에 온다). 그래서 목록의 첫 칸은 비어 있다. 허물이 하나도 없으면 멎는다. 화면이 멎은 틱(#btHold)에는 쉰다.
//           칸마다 남은 틱을 interpolation_duration 에 다시 적는다: 아이템이 바뀌면 클라이언트는 지금 보이는 자세에서 다시 세기 시작하기 때문이다
import {API, CLIPS, tickOf} from './raiden/raiden_clips.mjs';
import {assemble} from './raiden/raiden_parts.mjs';
import {png} from './raiden/raiden_kit.mjs';
import {Rng, jag, Canvas, taper, card, itemFile} from './raiden/raiden_volt.mjs';
import {TAG, NEW, CLOCK, CALL, WAY, cutter, wear, twin, bodily, veil, tree, workshop} from './raiden_ghost_lib.mjs';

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
const N = WAY.length, ARMOR = '40..57', INNER = 'rlk:boss/raiden/ghost2/body/';               // 갑주를 입은 동안(api2.CLIPS2 의 번호)의 몸은 그 안에 떠 있다: guard 로 부르면 그쪽(build_raiden_ghost2.mjs)이 맡는다. 부른 이가 몸을 띄워 불러도 발밑에 세운다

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

const w = workshop({dp: DP, rp: RP, dir: 'raiden/ghost', root: 'boss/raiden/ghost', head: '# tools/build_raiden_ghost.mjs 가 쓴다. 손으로 고치지 않는다'}), slice = cutter(await assemble(1), N), made = [], say = [];
// 자세 하나를 자르고 모델을 쓴다. 이미 쓴 자세와 같으면 그것을 쓴다. 돌려주는 것 = {p 이름, G 놓이는 틀}
function cast([c, at], p = `${c}_${at}`) {
  const pose = CLIPS[c].todo ? CLIPS.idle.sample(0) : CLIPS[c].sample(tickOf(c, at)), was = twin(made, pose); if (was) return was;
  const {G, n} = wear(w, p, slice(pose), N), m = {p, pose, G, of: `${c} ${at}`}; made.push(m); say.push(`${p} ${n}`); return m;
}
let calls = 0;
for (const [way, names] of Object.entries(AT)) for (const [name, g] of Object.entries(GENERAL)) if (names[name]) {          // 그 길로 부르는 이가 없는 이름은 만들지 않는다
  const rest = cast(g, name), S = names[name].map(x => [API.clips[x[0]].id, tickOf(...x) - LEAD[way], cast(x)]).sort((a, b) => a[0] - b[0] || a[1] - b[1]);
  calls = Math.max(calls, N + 3 + tree(w, way, {S, most: MOST - N - 3, rest, lines: m => [...bodily('rlk:raiden/ghost/', way, m), veil(way, m), ...CALL], top: `${way}/${name}`, at: `${way}/at`, name, who: '몸이'}));
  if (name === 'guard') w.fns[`${way}/${name}`].splice(3, 0, `execute if score @s rdRigC matches ${ARMOR} at @s run return run function ${INNER}${way}`);
}
for (const n of Object.keys(SEAMS)) { const s = seam(n), id = `rlk:raiden/ghost/seam_${n}`; w.ids.push(id); w.out(`textures/raiden/ghost/seam_${n}.png`, png(s.w, s.h * FRAMES, s.px)); w.out(`textures/raiden/ghost/seam_${n}.png.mcmeta`, {animation: {frametime: 1, width: s.w, height: s.h, frames: [0, 2, 1, 3]}}); w.out(`models/item/raiden/ghost/seam_${n}.json`, {textures: {0: id, particle: id}, elements: s.elements}); w.out(`items/raiden/ghost/seam_${n}.json`, itemFile(`rlk:item/raiden/ghost/seam_${n}`)); }
const ALL = `@e[type=minecraft:item_display,tag=${TAG}]`;
w.fn('tick', '# 모든 허물의 한 시계. 허물이 있는 동안에만 돈다', `tag @e[type=minecraft:item_display,tag=${NEW}] remove ${NEW}`, `execute if score #btHold cb matches 1 run return run schedule function ${CLOCK} 1t replace`, `execute as ${ALL} unless data entity @s data.n[0] run kill @s`, `execute as ${ALL} run data modify entity @s {} merge from entity @s data.n[0]`, `execute as ${ALL} run data remove entity @s data.n[0]`, `execute if entity ${ALL} run schedule function ${CLOCK} 1t replace`);
w.fn('clear', '# 허물을 모두 지우고 시계를 멈춘다', `kill ${ALL}`, `schedule clear ${CLOCK}`);
const wrote = w.close();
console.log(`자세(조각/면): ${say.join(', ')}`); console.log(`허물: 자세 ${made.length}, 부를 때 명령 ${calls} 까지(디스플레이 ${N + 1}), 틱마다 ${w.fns.tick.filter(x => !x.startsWith('#')).length}, ${wrote}`);
