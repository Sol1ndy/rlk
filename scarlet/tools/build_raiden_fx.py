#!/usr/bin/env python3
"""라이덴의 효과와 소리(모듈 boss/raiden 의 fx/**)를 만든다. 이름 · 매크로 값 · 소리는 `tools/mboss_raiden/api.py` 8장의 약속이다.
번개는 `tools/raiden_fx/`(paint 가닥을 텍셀로 · bolts 번개마다의 그림과 모델과 명령 · sounds 계약의 표에서 바꾼 소리), 창이 지나온 자리를 놓는 일은 `tools/mboss_raiden/trail.py` 에 있다.
2페이즈의 것(p2/**, snd/p2/**: 약속은 `api2.py` 9장)은 `tools/raiden_fx/p2.py`, 언월도와 큰 손이 지나온 자리는 `tools/mboss_raiden/trail2.py` 에 있다.
3페이즈의 것(p3/**, snd/p3/**, 갑주가 벗겨지는 장면의 out/**, snd/out/**: 약속은 `api3.py` 의 FX3 · SOUNDS3 · FX_OUT · SOUNDS_OUT)은 `tools/raiden_fx/p3.py`, 큰 칼과 빈손이 지나온 자리는 `tools/mboss_raiden/trail3.py` 에 있다.

쓰는 것 (여기의 것만 지우고 다시 쓴다)
  데이터팩    data/rlk/function/boss/raiden/fx/{p,p2,p3,out,snd,e}/** 와 fx/clear
  리소스팩    assets/rlk/font/{mboss_rd,mboss_rd_p2,mboss_rd_p3}.json, assets/rlk/textures/font/mboss_rd/{trail,water,trail2,trail3}.png: 창이 지나온 자리의 그림, 물의 그림, 언월도와 큰 손이, 큰 칼이 지나온 자리의 그림
              assets/rlk/{items,models/item,textures}/mboss_rd/**: 번개의 아이템 정의 · 모델 · 그림. assets/minecraft/atlases/items.json 에는 제 그림의 줄만 넣고 뺀다

- 싸움터(일심정토)의 바닥은 단단한 바닥에 얕게 깔린 물이다(바닥 위 .02칸). 딛고 찍고 긁고 떨어질 때 이는 것은 모두 물이다: 물 위에 눕는 가는 물결, 옆에서 본 튀는 물(둘은 글꼴의 그림),
  날아 떨어지는 물방울. 물결은 반듯한 원이 아니고 넓어지며 끊기고 옅어진다.
- 물건으로 만든다: 물방울과 불티는 바닐라 블록을 아주 작게 줄인 item_display 하나씩이고, 포물선으로 날아 떨어진다. 스스로 빛나는 것은 불티뿐이다. 입자는 쓰지 않는다(어두운 하늘 아래에서 물보다 어둡다).
- 번개는 아이템 하나가 한 장이다: 가지 모양은 엔티티마다 다르고 스스로 튀며(아이템 정의의 compass), 나이는 아이템의 개수로 넘긴다(한 번에 명령 하나).
- 한 번에 큰 것은 막은 자리의 불티 8개까지, 모두 합쳐 60개쯤을 넘지 않는다.
- 시계는 fx/e/world 하나다(3페이즈가 오프닝에서 가져온 글꼴의 그림에만 fx/e/p3/clock 이 더 있다): 효과가 있는 동안만 1틱 schedule 로 저를 다시 부르고, 세계가 멈춘 틱(#btHold cb)에는 쉰다. 남은 틱은 엔티티의 점수(모듈의 점수판)로 세고, 각 조각이 갈 자리는 조각의 data 에 적혀 있다.
  두 틱 넘는 움직임은 끝나는 때를 PortalCooldown 에 적는다(퍼펙트 닷지의 느린 화면이 읽는다: player/def/beat/st/left).
- 새 점수판은 만들지 않는다: 엔티티의 점수는 모듈의 것, 셈에 쓰는 이름은 #rdf… tmp 이다.

실행: python3 tools/build_raiden_fx.py --skip-rp | --resourcepack <풀어 놓은 리소스팩> [--datapack <데이터팩>]
"""
import argparse
import functools
import json
import math
import re
import shutil
import struct
import sys
import zlib
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))
import mboss_lib as L  # noqa: E402
from mboss_raiden import api, api2, api3, trail as T, trail2 as T2, trail3 as T3  # noqa: E402
from raiden_fx import bolts as V, p2 as P2, p3 as P3, sounds  # noqa: E402

FN = f'{api.NS}fx/'
O, FX, TR, NEW = api.OBJ, api.TAGS['fx'], api.TAGS['trail'], T.NEW
HEAD = '# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.'
num, _fl = T.num, T._fl
HOT, WARM = 'ochre_froglight', 'shroomlight'       # 불티: 막 튄 것, 식는 것
BRIGHT, BLUE = 'snow_block', 'light_blue_concrete_powder'      # 물방울: 하늘을 비추는 것, 바닥의 물빛인 것
LEVEL = 0.045                                      # 물결이 눕는 높이: 물 위
SIGN = 80                                          # 보라 별의 크기(홍련의 것의 몇 %)


# =====================================================================================================================
# 1. 날아가는 조각. 갈래마다 걸음의 길이가 같다: 갈래 -> (수명의 처음 점수, ((점수, 걸음의 틱, 다음 자세의 이름), …))
# 부른 틱의 끝에 시계가 한 번 돌아 점수가 하나 준다. 그다음 틱에 첫 걸음이 시작한다(클라이언트가 처음 모습을 안 뒤)
KINDS = {
    'drop': (10, ((8, 2, 'a'), (6, 2, 'b'), (4, 2, 'c'), (2, 2, 'd'))),      # 물방울: 여덟 틱을 날아 물에 떨어진다
    'hot': (8, ((6, 1, 'a'), (5, 2, 'b'), (3, 3, 'c'))),                     # 불티: 한 틱에 튀어 나가고 식으며 떨어진다
    'jet': (10, ((8, 2, 'a'), (6, 3, 'b'), (3, 3, 'c'))),                    # 튀는 물(그림): 솟고, 끊어지고, 방울이 되어 떨어진다
    'flat': (16, ((14, 5, 'a'), (9, 9, 'b'))),                               # 물 위에 눕는 그림: 넓어지며 옅어진다
}
CARDS = ('jet', 'flat')                            # 글꼴의 그림(text_display). 나머지는 item_display
CLASS = {k: f'{api.TAG}f_{k}' for k in KINDS}


def rolls(seed):
    """0 ~ 1 의 정해진 수"""
    s = seed * 7919 + 12345
    while True:
        s = (s * 1103515245 + 12345) & 0x7fffffff
        yield s / 0x80000000


def _tf(p, q, s):
    return f'{{translation:{_fl(p)},left_rotation:{_fl(q)},scale:{_fl(s)},right_rotation:[0f,0f,0f,1f]}}'


def _item(block):
    return f'item:{{id:"minecraft:{block}",count:1}}'


def _born(kind, what, first, steps, bright):
    data = ','.join(f'{k}:{{start_interpolation:0,interpolation_duration:{n},{body}}}' for (_t, n, k), body in zip(KINDS[kind][1], steps))
    return (f'summon minecraft:{what} ~ ~ ~ {{Tags:["' + '","'.join((FX, CLASS[kind], NEW, 'rlk_room', 'rlk_mb_aux')) + f'"],brightness:{{{bright}}},view_range:1f,shadow_radius:0f,'
            f'teleport_duration:0,{first},data:{{{data}}}}}')


def drop(yaw, out, high, size, seed, block=BRIGHT):
    """물방울 하나: 부른 쪽의 앞에서 yaw 도(+ = 왼쪽)로 out 칸을 날아 물에 떨어진다. high = 가장 높을 때. 길을 따라 길쭉하고, 꼭대기에서는 둥글다"""
    r = rolls(seed)
    d = (math.sin(math.radians(yaw)), math.cos(math.radians(yaw)))
    x, thin = (d[1], 0.0, -d[0]), 0.7 + 0.3 * next(r)

    def at(u, k):
        rise = 4 * high * (1 - 2 * u)
        z = T.unit((d[0] * out, rise, d[1] * out))
        long = size * k * (1 + 1.4 * min(1.0, abs(rise) / 2.4))
        return f'transformation:{_tf((d[0] * out * u, 0.03 + 4 * high * u * (1 - u), d[1] * out * u), T.quat(x, T.cross(z, x), z), (size * k * thin, size * k * thin, long))}'
    return _born('drop', 'item_display', f'item_display:"none",{_item(block)},{at(0, 0.5)}', (at(0.25, 1), at(0.5, 0.95), at(0.75, 0.85), at(1, 0.6)), 'sky:15,block:13')


def spark(yaw, el, far, long, seed, drop=0.30):
    """불티 하나: 가는 막대가 yaw · el 쪽으로 far 칸을 튀어 나가고, 휘어 떨어지며 짧아진다"""
    r = rolls(seed)
    y, e = math.radians(yaw), math.radians(el)
    v = (math.sin(y) * math.cos(e), math.sin(e), math.cos(y) * math.cos(e))
    thick = 0.016 + 0.010 * next(r)

    def at(u, k, w):
        p = (v[0] * far * u, v[1] * far * u - drop * u * u, v[2] * far * u)
        z = T.unit((v[0] * far, v[1] * far - 2 * drop * u, v[2] * far))      # 길을 따라 눕는다
        x = T.unit(T.cross((0.0, 1.0, 0.0), z)) if abs(z[1]) < 0.98 else (1.0, 0.0, 0.0)
        return f'transformation:{_tf(p, T.quat(x, T.cross(z, x), z), (thick * w, thick * w, long * k))}'
    return _born('hot', 'item_display', f'item_display:"none",{_item(HOT)},{at(0.02, 0.25, 1)}', (at(0.34, 1.0, 1), at(0.70, 0.7, 0.8), f'{at(1.0, 0.12, 0.3)},{_item(WARM)}'), 'sky:15,block:15')


# =====================================================================================================================
# 2. 글꼴의 그림: 물 위에 눕는 것(물결 · 날이 가른 자국 · 바람에 밀린 물)과 튀는 물. 뒤의 숫자는 나이다
WATER = ('ring_0', 'ring_1', 'foam_0', 'foam_1', 'cut_0', 'cut_1', 'push_0', 'push_1', *(f'jet{v}_{f}' for v in range(2) for f in range(3)))
WCP = {n: 0xE100 + i for i, n in enumerate(WATER)}
CLEAR = 26                                         # 눕는 그림은 불투명도 127 에서 시작해 여기까지 옅어진다(이보다 옅으면 그려지지 않는다. 128 이 넘는 값은 음수라 사이를 잇지 못한다)


def _card(kind, states, more):
    """그림 한 장. states: 처음 모습과 걸음마다의 (그림, 가운데, 너비, 높이, 불투명도)"""
    def look(g, c, x, y, op):
        return f'text_opacity:{op}b,text:{{text:"",extra:[{{text:"{chr(WCP[g])}",font:"{api.FONT}",color:"white"}}]}},transformation:{T._xf(*T.card(c, x, y))}'
    first, *steps = (look(*x) for x in states)
    return _born(kind, 'text_display', f'{more},background:0,shadow:0b,see_through:0b,line_width:1000,interpolation_duration:0,{first}', steps, 'sky:15,block:13')


def flat(name, w, h=None, go=0.0, grow=(0.3, 0.68), start=0.0):
    """물 위에 눕는 그림: 너비 w, 앞뒤 h 까지 넓어지며 앞으로 go 칸 밀려 간다. 그림의 위가 앞이다"""
    h = h or w
    at = lambda g, k, u, op: (f'{name}_{g}', (0.0, LEVEL, start + go * u), (-w * k, 0.0, 0.0), (0.0, 0.0, h * k), op)      # noqa: E731
    return _card('flat', (at(0, grow[0], 0, 127), at(0, grow[1], 0.55, 104), at(1, 1, 1, CLEAR)), 'billboard:"fixed"')


def jet(v, w, h):
    """튀는 물: 옆에서 본 그림이 카메라 쪽으로 선다"""
    at = lambda f, kw, kh: (f'jet{v}_{f}', (0.0, h * kh / 2, 0.0), (w * kw, 0.0, 0.0), (0.0, h * kh, 0.0), -2)      # noqa: E731
    return _card('jet', (at(0, 0.7, 0.45), at(0, 0.9, 0.9), at(1, 1, 1), at(2, 1.1, 0.95)), 'billboard:"vertical"')


# =====================================================================================================================
# 3. 효과. 이름 -> (설명, 줄)
BORN = f'function {FN}e/born'
CLOCK = f'schedule function {FN}e/world 1t replace'
TURNS = ('', 'rotated ~117 ~ ', 'rotated ~-126 ~ ')      # 부를 때마다 돌려 놓는다: 같은 그림이 잇달아 보이지 않는다


def sized(name, sizes):
    """r(10분의 1칸)에 따라 셋 가운데 하나를, 부를 때마다 다른 쪽으로 돌려 부른다. sizes: ((r 의 범위, 줄), …)"""
    return ([f'$scoreboard players set #rdfR tmp $(r)', 'scoreboard players add #rdfV tmp 1', 'execute unless score #rdfV tmp matches 0..2 run scoreboard players set #rdfV tmp 0',
             *[f'execute if score #rdfV tmp matches {i} {t}run function {FN}e/{name}' for i, t in enumerate(TURNS)]],
            {name: [*[f'execute if score #rdfR tmp matches {rng} run function {FN}e/{name}_{i}' for i, (rng, _) in enumerate(sizes)], BORN], **{f'{name}_{i}': rows for i, (_, rows) in enumerate(sizes)}})


def effects():
    out, inner = {}, {}
    out['star_v'] = (f'보라 별: 막을 수 없는 타의 예고. 부른 자리(앞손 옆의 자루, 높이 1.3칸)에 그대로 뜬다(그림은 모든 보스가 쓰는 예고의 별과 같다. 고리의 반지름이 {1.55 * SIGN / 100:.1f}칸이 되게 조금 줄인다: 물에 덜 잘린다)',
                     ['function rlk:player/def/fx/g/size', f'scoreboard players set #rdfN tmp {SIGN}', 'scoreboard players operation #s cb *= #rdfN tmp', 'scoreboard players set #rdfN tmp 100',
                      'scoreboard players operation #s cb /= #rdfN tmp', 'scoreboard players set #btCue cb 2', 'kill @e[type=minecraft:text_display,tag=rlk_cb_air]', 'function rlk:player/def/fx/g/tell_v1'])      # 앞 타를 퍼펙트로 막은 번개가 아직 공중에 있으면 거둔다(금빛 별과 같다): 별이 그 빛에 묻힌다. 2 = 바닥의 금빛 줄도 더 긋지 않는다
    a, more = sized('foot', (
        ('..5', [flat('ring', 0.95)]),
        ('6..8', [flat('ring', 1.35), jet(0, 0.42, 0.26), drop(152, 0.34, 0.17, 0.030, 11)]),
        ('9..', [flat('ring', 1.75), jet(1, 0.62, 0.38), drop(152, 0.46, 0.24, 0.036, 12), drop(-118, 0.38, 0.20, 0.030, 13, BLUE), drop(34, 0.40, 0.17, 0.028, 14)])))
    out['foot'] = ('발이나 창의 끝이 물에 닿음. {r} = 넓이(10분의 1칸): 5 까지는 물결뿐이고, 넘으면 물이 튄다. 닿은 자리의 바닥에서 부른다', a)
    inner.update(more)
    out['stamp'] = ('창 자루로 바닥을 찍음: 자루를 타고 좁게 솟는 물과 물결. 찍은 자리에서 부른다', [
        flat('ring', 1.55), jet(1, 0.46, 0.62), drop(38, 0.42, 0.34, 0.036, 21), drop(-74, 0.36, 0.28, 0.032, 22, BLUE), drop(171, 0.32, 0.30, 0.028, 23), BORN])
    fan = ((62, 34, 0.86, 0.26), (-48, 52, 0.74, 0.22), (118, 18, 0.70, 0.20), (-101, 30, 0.92, 0.28), (16, 66, 0.62, 0.18), (-150, 44, 0.66, 0.20), (84, 58, 0.58, 0.16), (-20, 12, 0.72, 0.19))
    out['sparks'] = ('쇠가 부딪친 불티. {n} = 개수(8까지). 부딪친 자리에서 부른다: 양옆과 위로 치우쳐 튀고 떨어진다', [
        '$scoreboard players set #rdfN tmp $(n)', *[f'execute if score #rdfN tmp matches {i}.. run {spark(*f, 30 + i)}' for i, f in enumerate(fan, 1)], BORN])
    out['scrape'] = ('물에 든 날이 지나가는 한 틱: 갈라진 자국과 양옆으로 튀는 물. 날이 닿은 자리에서, 날이 가는 쪽을 보고 부른다. 세 모양이 번갈아 나온다', [
        'scoreboard players add #rdfV tmp 1', 'execute unless score #rdfV tmp matches 0..2 run scoreboard players set #rdfV tmp 0',
        *[f'execute if score #rdfV tmp matches {i} run function {FN}e/scrape_{i}' for i in range(3)], BORN])
    for i, (y, o, h) in enumerate(((38, 0.70, 0.32), (-52, 0.60, 0.38), (24, 0.84, 0.26))):
        inner[f'scrape_{i}'] = [flat('cut', 0.70 + 0.08 * i, 1.6, 0.12, (0.55, 0.85), -0.45), jet(i % 2, 0.95 + 0.10 * i, 0.42 - 0.04 * i), drop(y, o, h, 0.040, 60 + i), drop(-1.6 * y, o * 0.7, h * 0.8, 0.030, 63 + i, BLUE)]
    out['stuck'] = ('날이 바닥에 박힘: 높이 솟는 물, 흰 거품, 큰 물결. 박힌 자리에서, 몸이 보는 쪽을 보고 부른다', [
        flat('ring', 3.0), flat('foam', 1.7, grow=(0.35, 0.8)), jet(0, 1.5, 1.35), jet(1, 1.0, 0.7), drop(24, 1.10, 0.95, 0.046, 71), drop(-52, 0.92, 0.72, 0.040, 72, BLUE), drop(96, 0.76, 0.84, 0.038, 73),
        drop(-138, 0.58, 0.60, 0.034, 74), drop(60, 0.68, 0.42, 0.030, 75, BLUE), drop(-14, 0.86, 0.50, 0.032, 76), BORN])
    side = lambda x, *k: f'execute positioned ^{T.num(x)} ^ ^ run {jet(*k)}'      # noqa: E731
    a, more = sized('thud', (
        ('..9', [flat('ring', 1.9), jet(0, 0.85, 0.42), drop(88, 0.56, 0.24, 0.036, 81), drop(-96, 0.50, 0.20, 0.032, 82, BLUE)]),
        ('10..', [flat('ring', 3.2), flat('foam', 2.0, grow=(0.4, 0.8)), side(0.42, 0, 1.15, 0.70), side(-0.42, 1, 1.05, 0.58), drop(70, 0.95, 0.44, 0.042, 83), drop(-82, 0.88, 0.38, 0.038, 84),
                  drop(160, 0.70, 0.34, 0.034, 85, BLUE), drop(-20, 0.78, 0.30, 0.032, 86)])))
    out['thud'] = ('몸이 물에 떨어짐. {r} = 넓이(10분의 1칸). 떨어진 자리에서 부른다', a)
    inner.update(more)
    out['wind'] = ('크게 휘두른 창이 일으킨 바람: 앞의 물이 활처럼 밀려 간다. 발밑에서 부른다', [
        flat('push', 3.0, 1.3, 1.3, (0.62, 0.86), 0.6), BORN])
    # sky 는 늘 stuck · thud 와 같은 틱에 불린다(내려꽂기): 거품과 알갱이는 그 둘의 것으로 넉넉하다. 여기서 더하면 한 틱에 살아 있는 조각이 60을 넘는다
    out.update(V.effects(CLOCK, inner, [flat('ring', 3.4), jet(0, 1.3, 1.05), jet(1, 0.9, 0.6), BORN]))
    assert set(out) == set(api.FX), set(out) ^ set(api.FX)
    return out, inner


# =====================================================================================================================
# 4. 시계
def engine():
    of = lambda k: f"@e[type=minecraft:{'text' if k in CARDS else 'item'}_display,tag={CLASS[k]}"      # noqa: E731
    tx, any_ = f'@e[type=minecraft:text_display,tag={TR}', f'@e[tag={FX}'
    volt = f'@e[type=minecraft:item_display,tag={V.CARD}'
    steps = sorted({(n, k) for _s, st in KINDS.values() for _t, n, k in st})
    out = {
        'born': ['# 방금 부른 조각(@s 없음, 부른 자리와 방향): 몸이 보는 쪽으로 돌리고(카메라 쪽으로 서는 그림은 두고) 수명을 적고 시계를 돌린다', f'execute rotated ~ 0 run tp {any_},tag={NEW},tag=!{CLASS["jet"]}] ~ ~ ~ ~ ~',
                 *[f'scoreboard players set {of(k)},tag={NEW}] {O} {s}' for k, (s, _st) in KINDS.items()], f'tag {any_},tag={NEW}] remove {NEW}', f'schedule function {FN}e/world 1t replace'],
        'tr': ['# 창이 지나온 자리의 새 조각(아직 글자가 없다): 나오기를 기다리는 점수', f'scoreboard players set {tx},tag={NEW}] {O} {T.SPARE}', f'tag {tx},tag={NEW}] remove {NEW}', f'schedule function {FN}e/world 1t replace'],
        'world': ['# 라이덴의 효과의 시계: 하나라도 있는 동안 틱의 끝에 한 번. 세계가 멈춘 틱에는 쉰다', f'execute unless entity {any_},limit=1] run return 0',
                  '# 퍼펙트로 막혀 세계가 멈춘 타의 궤적(막 · 테두리의 번개 · cut · slash)은 그 틱에 거둔다. 두 틱 안에 펴려고 불러 둔 조각도 함께: 접점의 빛(화면 효과 parry)이 옅은 막을 단단한 것처럼 비추어 주황빛 종이 띠가 된다',
                  '# 세계가 다시 간 뒤에 부르는 조각은 그 빛이 꺼진 뒤에 펴진다: 그대로 둔다(이어 치는 다음 타의 것이다)',
                  f'execute if score #btK cb matches 1 if score #btA cb matches ..5 run kill @e[tag={TR}]',
                  f'# 바닥을 달리는 번개가 플레이어를 지났다(가는 쪽의 뒤로 50칸에서 잰다): 여기서부터 카메라까지는 3.5칸뿐이라 반으로 낮고 가늘게', f'execute as {volt},tag={V.LOW},tag={V.FRESH}] at @s positioned ^ ^ ^-50 if entity @e[tag=rlk_body,limit=1,distance=..50] run data modify entity @s transformation.scale set value [0.5f,0.5f,1f]',
                  f'tag {volt},tag={V.FRESH}] remove {V.FRESH}', f'execute if score #btHold cb matches 1 run return run schedule function {FN}e/world 1t replace',
                  f'scoreboard players remove {any_}] {O} 1', '# 번개: 이 모습의 틱이 다한 것을 다음 모습으로', f'execute as {volt},scores={{{O}=..0}}] run function {FN}e/next', f'kill {any_},scores={{{O}=..0}}]', '# 나오지 못한 궤적(그 사이에 패턴이 끊겼다)', f'kill {tx},scores={{{O}={T.LIFE + 5}..{T.SPARE - T.LEAD - 3}}}]',
                  '# 조각의 걸음', f'execute if entity {any_},tag=!{TR},tag=!{V.CARD},limit=1] run function {FN}e/fly', f'schedule function {FN}e/world 1t replace'],
        'next': ['# @s = 번개 한 장: 다음 모습을 덮어쓰고 그 틱을 적는다. 이번 틱에 부른 것은 점수가 −1 이다: 처음 모습의 틱만 적는다', f'execute unless score @s {O} matches -1 run data modify entity @s {{}} merge from entity @s data.n',
                 f'execute store result score @s {O} run data get entity @s data.w'],
        'fly': ['# 물과 불티의 이번 걸음. #rdfC = 라이덴의 클립의 틱(끝나는 때의 도장)', 'scoreboard players set #rdfC tmp 0',
                f'execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run scoreboard players operation #rdfC tmp = @s {api.RIG_OBJ}T',
                *[f'execute as {of(k)},scores={{{O}={s}}}] run function {FN}e/{key}{n}' for k, (_s, st) in KINDS.items() for s, n, key in st]],
    }
    for n, k in steps:
        stamp = ['scoreboard players operation #rdfE tmp = #rdfC tmp', f'scoreboard players add #rdfE tmp {n}', 'execute store result entity @s PortalCooldown int 1 run scoreboard players get #rdfE tmp'] if n > 1 else []
        out[f'{k}{n}'] = [f'# @s = 조각: {n}틱 동안 다음 모습으로', *stamp, f'data modify entity @s {{}} merge from entity @s data.{k}']
    return out


def functions():
    fx, inner = effects()
    here = sys.modules[__name__]
    fx2, snd2 = P2.effects(here, inner), P2.sounds(here, inner)
    fx3, snd3, fxo, sndo = P3.effects(here, inner), P3.sounds(here, inner), P3.out_effects(here, inner), P3.out_sounds(here)
    for table, says in ((fx, api.FX), (fx2, api2.FX2), (fx3, api3.FX3), (fxo, {k: re.findall(r'\{(\w+)\}', v) for k, v in api3.FX_OUT.items()})):
        assert {k for f in table.values() for ln in f[1] for k in re.findall(r'\$\((\w+)\)', ln)} <= {k for v in says.values() for k in v}
    out = {f'{d}/{n}': [HEAD, f'# {says}', *body] for d, table in (('p', fx), ('p2', fx2), ('p3', fx3), ('out', fxo)) for n, (says, body) in table.items()}
    out.update({f'e/{n}': [HEAD, *([] if b[0].startswith('#') else ['# 안에서만 부른다']), *b] for n, b in {**inner, **engine()}.items()})
    for n, layers in sounds.table(api).items():
        out[f'snd/{n}'] = [HEAD, *[L.sound(*x) for x in layers]]
    for d, table, says in (('p2', snd2, api2.SOUNDS2), ('p3', snd3, api3.SOUNDS3), ('out', sndo, api3.SOUNDS_OUT)):
        out.update({f'snd/{d}/{n}': [HEAD, f'# {says[n]}', *rows] for n, rows in table.items()})
    for i, p in enumerate(api.NOTES, 1):
        out[f'snd/note/{i}'] = [HEAD, '# 이어 막은 음', L.sound('block.note_block.harp', 0.45, p, source='player')]
    out['clear'] = [HEAD, '# 라이덴의 효과를 모두 지운다: 조각 · 궤적 · 예고의 별. 시계도 멈춘다(새 효과는 저마다 시계를 다시 돌린다)', f'kill @e[tag={FX}]', f'kill @e[type=minecraft:item_display,tag={api.LANCE_TAG}]', f'schedule clear {FN}e/world', 'function rlk:player/def/fx/g/clear_w', f'kill @e[tag={P3.LIVE}]', f'schedule clear {P3.FN}clock']
    assert set(api.FX_FIXED) == {'clear'}
    return out


# =====================================================================================================================
# 5. 그림. 창이 지나온 자리: 한 글자는 64×64 텍셀이고 위 가장자리가 끝이 간 길, 아래가 자루 쪽이다. 너비 방향이 지나간 방향이라 줄이 조각에서 조각으로 이어진다
# 흐린 막이 아니라 줄이다: 끝이 간 길의 흰 테두리와 그것을 싼 진한 보라, 안으로 갈수록 드물고 옅은 보랏빛 줄들. 사이는 비었고 줄의 가장자리는 딱딱하다
# 바닥의 물이 밝은 하늘빛이라 옅은 보라는 파랑으로, 흰빛은 물빛으로 보인다: 보라는 붉은 쪽으로 진하게 쓴다
CELL, COLS = 64, 6
RIM, PALE_V, LILAC, VIOLET, DUSK = (255, 248, 255), (234, 204, 255), (202, 136, 255), (166, 72, 246), (128, 44, 220)
# 결: (바깥 가장자리에서의 깊이(텍셀) 처음, 끝, 빛깔, 막의 진하기, 테두리까지 겹친 진하기)
GRAIN = ((0, 2.4, RIM, 0.50, 0.75), (2.4, 5.8, VIOLET, 0.50, 0.75), (5.8, 7.6, DUSK, 0.44, 0.60), (10.4, 12.0, PALE_V, 0.50, 0.60), (12.0, 14.6, VIOLET, 0.48, 0.64), (19.4, 20.8, LILAC, 0.46, 0.50), (20.8, 22.8, VIOLET, 0.44, 0.52),
         (28.6, 30.8, VIOLET, 0.46, 0.46), (38.0, 39.8, VIOLET, 0.38, 0.38), (47.4, 49.0, DUSK, 0.32, 0.32), (56.6, 58.0, DUSK, 0.24, 0.24))
GRAIN_BUTT = ((0, 3.4, PALE_V, 0.48, 0.66), (3.4, 9, VIOLET, 0.46, 0.62), (17, 21, VIOLET, 0.42, 0.46), (33, 36.4, DUSK, 0.34, 0.34), (48, 51, DUSK, 0.24, 0.24))
# 선 띠: 막이 아니라 가닥이다(가득 채우면 카메라 앞에서 유리관이 된다). 길 = 처음 0 에서 끝 1 까지의 (자리, 가운데에서 벗어난 만큼): 두 끝은 0 이라 다음 조각과 이어진다. 위에 적은 것이 앞선다
JAG = ((0, 0), (0.13, 0.045), (0.31, -0.040), (0.46, 0.055), (0.66, -0.050), (0.84, 0.030), (1, 0))
SIDE = ((0, 0), (0.20, -0.035), (0.42, 0.040), (0.62, -0.020), (0.83, 0.035), (1, 0))
WALLS = ((0.0, 0.062, JAG, RIM, 0.80, ((0, 1),)), (0.0, 0.125, JAG, VIOLET, 0.80, ((0, 1),)),      # (가운데에서 떨어진 곳, 반 두께, 길, 빛깔, 진하기, 이어진 곳)
         (-0.345, 0.034, SIDE, LILAC, 0.66, ((0, 0.41), (0.53, 1))), (-0.345, 0.075, SIDE, VIOLET, 0.64, ((0, 0.41), (0.53, 1))),
         (0.36, 0.050, SIDE, VIOLET, 0.62, ((0.10, 0.62), (0.76, 0.95))))
AIR = ((0.030, 0.075, RIM, 0.70), (0.075, 0.120, VIOLET, 0.66), (0.225, 0.260, VIOLET, 0.55), (0.745, 0.780, VIOLET, 0.50), (0.885, 0.925, VIOLET, 0.62), (0.925, 0.965, PALE_V, 0.64))      # 찌르기의 바람 줄


def smooth(a, b, x):
    t = min(1.0, max(0.0, (x - a) / (b - a)))
    return t * t * (3 - 2 * t)


def mix(a, b, u):
    return tuple(x + (y - x) * u for x, y in zip(a, b))


def bend(way, u):
    """꺾인 길 way 의 u 에서의 값"""
    (a, p), (b, q) = next((k for k in zip(way, way[1:]) if u <= k[1][0]), way[-2:])
    return p + (q - p) * (u - a) / (b - a)


def paint(name):
    """한 글자의 텍셀: CELL 줄의 RGBA. 조각마다의 진하기와 옅어지는 일은 디스플레이의 불투명도가 맡는다. 불투명도가 반(FULL)까지뿐이므로 텍셀은 그 갑절로 적는다"""
    rim, name = name.startswith('rim_'), name.removeprefix('rim_')
    butt, top = name.startswith('butt_'), T.FULL / 255
    fan = re.fullmatch(r'fan(\d+)_(\d+)', name.removeprefix('butt_'))
    share, half = (int(fan[1]) / 100, math.radians(int(fan[2]) / 2)) if fan else (0.0, 0.0)
    twice = lambda a: 1 - math.sqrt(1 - a)                          # 두 번 겹치면 a 가 된다      # noqa: E731

    def at(x, w):
        """x = 가운데에서 -0.5 ~ 0.5, w = 위에서 0 ~ 1 -> (빛깔, 진하기)"""
        if name == 'air':
            return next(((c, twice(a)) for p, q, c, a in AIR if p <= w < q), None)
        if name.endswith('wall'):
            u = x + 0.5
            return next(((c, twice(a * (0.8 if butt else 1))) for mid, half, bow, c, a, on in WALLS if any(p <= u <= q for p, q in on)
                         and abs(w - 0.5 - mid - bend(bow, u)) < half), None)
        if fan:                                                     # 도는 점에서 본 자리: 바깥 가장자리는 활처럼 굽었고 양옆은 도는 점으로 모인다
            X, Y = x * 2 * math.sin(half), 1 - w * share
            if abs(math.atan2(X, Y)) > half + 0.6 / CELL * 2 * half:
                return None
            w = (1 - math.hypot(X, Y)) / share
        if not 0 <= w <= 1:
            return None
        hit = next((g for g in (GRAIN_BUTT if butt else GRAIN) if g[0] <= w * CELL < g[1]), None)
        if not hit:
            return None
        _p, _q, col, a, both = hit
        return col, 1 - (1 - both) / (1 - a) if rim else a
    rows = []
    for j in range(CELL):
        row = [at((i + 0.5) / CELL - 0.5, (j + 0.5) / CELL) for i in range(CELL)]
        rows.append([(*(round(v) for v in p[0]), round(255 * min(p[1] / top, 1.0))) if p and p[1] > 0.02 else (0, 0, 0, 0) for p in row])
    if not any(row[-1][3] for row in rows):
        rows[0][-1] = (*DUSK, 1)                                   # 클라이언트는 마지막으로 그려진 칸까지를 글자의 너비로 잰다
    return rows


def png(w, h, raw):
    def chunk(t, d):
        return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d))
    return b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0)) + chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b'')


# --- 물의 그림. 하늘을 비추는 밝은 줄과 그 곁의 어두운 골. 넓어질수록 줄은 가늘어지고 토막토막 끊긴다
WCELL, WCOLS = 128, 4
FOAM, PALE, DEEP = (240, 250, 251), (186, 230, 238), (30, 104, 132)


def waves(seed, *harm):
    """둘레를 도는 고르지 않은 값 −1 ~ 1: 몇 번 굽이치는 물결들의 합"""
    r = rolls(seed)
    w = [(n, 0.6 + 0.4 * next(r), 6.283 * next(r)) for n in harm]
    top = sum(k for _n, k, _p in w)
    return lambda t: sum(k * math.sin(n * t + p) for n, k, p in w) / top


class Paint:
    """한 글자의 그림. 자리는 −1 ~ 1 (오른쪽 · 위), 겹치는 곳에는 더 진한 것이 남는다"""

    def __init__(self):
        self.px = [[(0, 0, 0, 0.0)] * WCELL for _ in range(WCELL)]

    def dot(self, i, j, col, a):
        if 0 <= i < WCELL and 0 <= j < WCELL and a > self.px[j][i][3]:
            self.px[j][i] = (*col, min(a, 1.0))

    def field(self, f):
        """f(x, y) -> [(색, 진하기), …]"""
        for j in range(WCELL):
            for i in range(WCELL):
                for col, a in f((i + 0.5) / WCELL * 2 - 1, 1 - (j + 0.5) / WCELL * 2):
                    self.dot(i, j, col, a)

    def blob(self, x, y, r, col, a):
        """반지름 r(칸이 아니라 텍셀)의 방울"""
        cx, cy = (x + 1) / 2 * WCELL, (1 - y) / 2 * WCELL
        for j in range(int(cy - r - 1), int(cy + r + 2)):
            for i in range(int(cx - r - 1), int(cx + r + 2)):
                self.dot(i, j, col, a * min(1.0, max(0.0, r + 0.5 - math.hypot(i + 0.5 - cx, j + 0.5 - cy))))

    def rows(self):
        out = [[(*c[:3], round(255 * c[3])) if c[3] > 0.04 else (0, 0, 0, 0) for c in row] for row in self.px]
        out[0][-1] = out[0][-1] if out[0][-1][3] else (*DEEP, 1)          # 글자의 너비(paint 와 같다)
        return out


def line(d, half, a):
    """줄 하나: 가운데가 밝고, 안쪽(d < 0)에 어두운 골이 붙는다"""
    return [(FOAM, a * math.exp(-(d / half) ** 2)), (DEEP, 0.55 * a * math.exp(-((d + 2.3 * half) / (1.3 * half)) ** 2))]


def paint_water(name):
    kind, f = name.rsplit('_', 1)
    f, p = int(f), Paint()
    if kind == 'ring':
        shape, seen, inner = waves(11, 2, 3), waves(12, 1, 2, 3, 5), waves(13, 1, 2, 4)
        half = (0.032, 0.019)[f]

        def at(x, y):
            t, d = math.atan2(y, x), math.hypot(x, y)
            r = 0.86 * (1 + 0.045 * shape(t))
            a = (0.35 + 0.65 * smooth(-0.5, 0.2, seen(t))) if f == 0 else smooth(-0.35, 0.25, seen(t))
            return line(d - r, half * (0.75 + 0.35 * seen(t + 1)), a) + line(d - 0.56 * r * (1 + 0.05 * inner(t)), half * 0.8, (0.6, 0.5)[f] * smooth(-0.1, 0.5, inner(t + 2)))
        p.field(at)
    elif kind == 'foam':                                            # 크게 맞은 자리의 흰 물: 가운데에서 밖으로 흩어지는 거품
        r, lobes = rolls(17), waves(18, 3, 5, 7)
        for _ in range((420, 300)[f]):
            t, far = 6.283 * next(r), next(r) ** 0.6
            d = far * (0.62 + 0.30 * lobes(t)) * (0.8, 1.0)[f]
            p.blob(d * math.cos(t), d * math.sin(t), (0.8 + 2.6 * next(r) * (1.15 - far)) * (1.0, 0.75)[f], FOAM if next(r) < 0.6 else PALE, (1.0 - 0.45 * far) * (1.0, 0.8)[f])
    elif kind == 'cut':                                             # 위(앞)로 모이는 두 줄과 그 사이의 거품
        bend, seen = waves(21, 1, 2), waves(22, 2, 3, 7)

        def at(x, y):
            out = []
            for sd in (-1, 1):
                mid = sd * (0.10 + 0.54 * smooth(1.0, -1.0, y)) + 0.05 * bend(2.5 * y + sd)
                a = smooth(0.98, 0.7, y) * smooth(-1.0, -0.4, y) * (1 if f == 0 else smooth(-0.3, 0.3, seen(3 * y + 2 * sd)))
                out += line((x - mid) * sd, (0.050, 0.030)[f], a)
            return out
        p.field(at)
        r = rolls(23 + f)
        for _ in range((26, 16)[f]):
            y = 0.8 - 1.6 * next(r)
            p.blob((next(r) - 0.5) * (0.2 + 0.45 * (0.9 - y)), y, 0.8 + 1.3 * next(r), FOAM, 0.75)
    elif kind == 'push':                                            # 앞으로 굽은 활 넷
        bend, seen = waves(31, 2, 3), waves(32, 1, 2, 3)

        def at(x, y):
            out = []
            for k in range(4):
                mid = 0.86 - 0.42 * k - (0.52 - 0.08 * k) * x * x + 0.06 * bend(2.2 * x + 2 * k)
                a = (1.0, 0.75, 0.55, 0.35)[k] * smooth(0.97 - 0.12 * k, 0.5 - 0.1 * k, abs(x)) * (0.45 + 0.55 * smooth(-0.4, 0.2, seen(2.5 * x + 1.7 * k)) if f == 0 else smooth(-0.2, 0.35, seen(2.5 * x + 1.7 * k)))
                out += line(y - mid, (0.036, 0.022)[f], a)
            return out
        p.field(at)
    else:                                                           # 튀는 물: 밑에서 벌어지는 얇은 막의 가장자리에서 물줄기들이 솟는다. 나이가 들면 끊기고, 끝에는 방울만 남는다
        v0 = int(kind[3:])
        r, n = rolls(41 + 7 * v0), 15 + 2 * v0
        now, long = (0.40, 0.64, 0.92)[f], (0.40, 0.17, 0.04)[f]
        for i in range(n):
            lean = math.radians(-60 + 120 * (i + 0.7 * next(r)) / (n - 0.3))
            v, fat, late = (0.70 + 0.30 * abs(math.sin(lean))) * (0.62 + 0.52 * next(r)), 1.0 + 1.1 * next(r), 0.09 * next(r)
            at = lambda q: ((0.20 + 0.95 * v * q) * math.sin(lean), -0.96 + 5.4 * v * q * math.cos(lean) - 3.4 * q * q)      # noqa: E731
            for k in range(41):
                x, y = at(max(0.0, now - late - long * k / 40))
                if y > -0.98:
                    p.blob(x, y, fat * (1 - 0.55 * k / 40) * (1, 0.95, 0.85)[f] + 0.7, PALE, 0.62 - 0.30 * k / 40)
                    if k < (14, 24, 40)[f]:
                        p.blob(x, y, fat * (1 - 0.55 * k / 40) * (1, 0.95, 0.85)[f], FOAM, 0.95)
            for _ in range((1, 2, 2)[f]):                           # 줄기에서 떨어져 나온 잔방울
                x, y = at(max(0.0, now - late - 0.04 - 0.25 * next(r)))
                p.blob(x + 0.10 * (next(r) - 0.5), max(-0.93, y + 0.18 * (next(r) - 0.5)), 0.5 + 0.7 * next(r), FOAM, 0.9)
        if f == 0:                                                  # 벌어지는 막
            p.field(lambda x, y: [(PALE, 0.42 * smooth(1.0, 0.8, abs(x) / (0.22 + 0.22 * (y + 1))) * smooth(-0.38, -0.69, y))])
        elif f == 1:                                                # 가라앉는 물
            p.field(lambda x, y: [(PALE, 0.5 * smooth(1.0, 0.2, (x / 0.5) ** 2 + ((y + 1) / 0.13) ** 2))])
    return p.rows()


def sheet(cps, cell, cols, draw):
    """글자들을 cols 개씩 늘어놓은 그림(PNG)과 글꼴에 적는 줄"""
    names = list(cps)
    n = -(-len(names) // cols)
    px = [[(0, 0, 0, 0)] * (cols * cell) for _ in range(n * cell)]
    for i, name in enumerate(names):
        x0, y0 = i % cols * cell, i // cols * cell
        for y, row in enumerate(draw(name)):
            px[y0 + y][x0:x0 + cell] = row
    chars = [''.join(chr(cps[names[k]]) if (k := j * cols + i) < len(names) else '\0' for i in range(cols)) for j in range(n)]
    return png(cols * cell, n * cell, b''.join(b'\0' + bytes(v for p in row for v in p) for row in px)), chars


def write_resources(rp):
    a, name = Path(rp) / 'assets/rlk', api.FONT.split(':')[1]
    glyphs = {'trail': sheet(T.CP, CELL, COLS, paint), 'water': sheet(WCP, WCELL, WCOLS, paint_water)}
    font = {'providers': [{'type': 'space', 'advances': {chr(T.GAP): T.BACKSTEP}}] + [{'type': 'bitmap', 'file': f'rlk:font/{name}/{n}.png', 'ascent': T.PX // 2 - 2, 'height': T.PX, 'chars': chars} for n, (_data, chars) in glyphs.items()]}
    out = {a / f'textures/font/{name}/{n}.png': data for n, (data, _chars) in glyphs.items()} | {a / f'font/{name}.json': json.dumps(font, indent=1) + '\n'}
    for n, cps, own, letter in (('trail2', T2.CP2, T2.FONT2, P2.letter), ('trail3', T3.CP3, T3.FONT3, P3.letter)):      # 2 · 3페이즈의 궤적은 제 글꼴을 쓴다: 1페이즈의 글꼴은 그대로다
        data, chars = sheet(cps, CELL, COLS, functools.partial(letter, sys.modules[__name__]))
        out[a / f'textures/font/{name}/{n}.png'] = data
        out[a / f'font/{own.split(":")[1]}.json'] = json.dumps({'providers': [font['providers'][0], {**font['providers'][1], 'file': f'rlk:font/{name}/{n}.png', 'chars': chars}]}, indent=1) + '\n'
    P3.PAGE[0] = a / 'textures/op/place.png'
    for f, v in {**V.resources(), **P3.resources()}.items():
        out[a / f] = v if isinstance(v, str) else png(v[0], v[1], b''.join(b'\0' + v[2][i:i + 4 * v[0]] for i in range(0, len(v[2]), 4 * v[0])))
    for d in (f'textures/font/{name}', f'textures/{name}', f'models/item/{name}', f'items/{name}'):
        for p in sorted((a / d).rglob('*'), reverse=True):
            if p.is_file() and p not in out:
                p.unlink()
            elif p.is_dir() and not any(p.iterdir()):
                p.rmdir()
    new = 0
    for p, v in out.items():
        v = v.encode() if isinstance(v, str) else v
        if not p.is_file() or p.read_bytes() != v:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_bytes(v)
            new += 1
    atlas = Path(rp) / 'assets/minecraft/atlases/items.json'        # 아이템의 그림은 아틀라스에 적은 것만 실린다: 제 이름의 것만 고친다
    j = json.loads(atlas.read_text(encoding='utf-8'))
    mine, rest = [{'type': 'minecraft:single', 'resource': f'{V.NS}{n}'} for n in V.PICS], [s for s in j['sources'] if not str(s.get('resource', '')).startswith(V.NS)]
    if [s for s in j['sources'] if s not in rest] != mine:
        j['sources'] = rest + mine
        atlas.write_text(json.dumps(j, indent=2), encoding='utf-8')
        new += 1
    return f'글자 {len(T.CP) + len(WCP)} + {len(T2.CP2)} + {len(T3.CP3)} ({api.FONT}), 번개 그림 {len(V.PICS)} · 모델 {sum(m[1] * m[2] for m in V.MODELS.values())} · 아이템 정의 {len(V.MODELS)} ({V.NS}*), 바뀐 파일 {new}'


def write_functions(dp):
    d = Path(dp) / 'data/rlk/function' / api.ROOT / 'fx'
    files = {d / f'{n}.mcfunction': '\n'.join(rows) + '\n' for n, rows in functions().items()}
    stale = [p for p in d.rglob('*') if p.is_file() and p not in files] if d.is_dir() else []
    for p in stale:
        p.unlink()
    for p, text in files.items():
        p.parent.mkdir(parents=True, exist_ok=True)
        if not p.exists() or p.read_text(encoding='utf-8') != text:
            p.write_text(text, encoding='utf-8')
    for p in sorted((x for x in d.rglob('*') if x.is_dir()), reverse=True):
        if not any(p.iterdir()):
            shutil.rmtree(p)
    return len(files), len(stale)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--resourcepack', help='풀어 놓은 리소스팩(assets/...)')
    ap.add_argument('--datapack', default=str(HERE.parent), help='데이터팩(data/...)')
    ap.add_argument('--skip-rp', action='store_true', help='데이터팩의 함수만 쓴다')
    a = ap.parse_args()
    if not a.skip_rp and not a.resourcepack:
        ap.error('--resourcepack 이나 --skip-rp 가 있어야 한다')
    n, old = write_functions(a.datapack)
    msg = f'라이덴의 효과: 함수 {n} (낡은 것 {old} 지움), 효과 {len(api.FX)}, 소리 {len(api.SOUNDS)} + 음 {len(api.NOTES)}'
    if not a.skip_rp:
        msg += f'. 리소스팩: {write_resources(a.resourcepack)}'
    if not (T._SRC[0] or api.track()):
        msg += '. 창의 자리 표가 아직 없다: 궤적은 비어 있다'
    print(msg)


if __name__ == '__main__':
    main()
