#!/usr/bin/env python3
"""라이덴의 효과와 소리(모듈 boss/raiden 의 fx/**)를 만든다. 이름 · 매크로 값 · 소리는 `tools/mboss_raiden/api.py` 8장의 약속이다.

쓰는 것 (여기의 것만 지우고 다시 쓴다)
  데이터팩    data/rlk/function/boss/raiden/fx/{p,snd,e}/** 와 fx/clear
  리소스팩    assets/rlk/font/mboss_rd.json, assets/rlk/textures/font/mboss_rd/{trail,water}.png: 창이 지나온 자리의 그림(놓는 일은 `mboss_raiden/trail.py`), 물의 그림

- 싸움터(일심정토)의 바닥은 단단한 바닥에 얕게 깔린 물이다(바닥 위 .02칸). 딛고 찍고 긁고 떨어질 때 이는 것은 모두 물이다: 물 위에 눕는 가는 물결, 옆에서 본 튀는 물(둘은 글꼴의 그림),
  날아 떨어지는 물방울. 물결은 반듯한 원이 아니고 넓어지며 끊기고 옅어진다.
- 물건으로 만든다: 물방울과 불티는 바닐라 블록을 아주 작게 줄인 item_display 하나씩이고, 포물선으로 날아 떨어진다. 스스로 빛나는 것은 불티뿐이다. 입자는 쓰지 않는다(어두운 하늘 아래에서 물보다 어둡다).
- 한 번에 큰 것은 막은 자리의 불티 8개까지, 모두 합쳐 60개쯤을 넘지 않는다.
- 시계는 fx/e/world 하나다: 효과가 있는 동안만 1틱 schedule 로 저를 다시 부르고, 세계가 멈춘 틱(#btHold cb)에는 쉰다. 남은 틱은 엔티티의 점수(모듈의 점수판)로 세고, 각 조각이 갈 자리는 조각의 data 에 적혀 있다.
  두 틱 넘는 움직임은 끝나는 때를 PortalCooldown 에 적는다(퍼펙트 닷지의 느린 화면이 읽는다: player/def/beat/st/left).
- 새 점수판은 만들지 않는다: 엔티티의 점수는 모듈의 것, 셈에 쓰는 이름은 #rdf… tmp 이다.

실행: python3 tools/build_raiden_fx.py --skip-rp | --resourcepack <풀어 놓은 리소스팩> [--datapack <데이터팩>]
"""
import argparse
import json
import math
import shutil
import struct
import sys
import zlib
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))
import mboss_lib as L  # noqa: E402
from mboss_raiden import api, trail as T  # noqa: E402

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
                      'scoreboard players operation #s cb /= #rdfN tmp', 'function rlk:player/def/fx/g/tell_v1'])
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
    return out, inner


# =====================================================================================================================
# 4. 시계
def engine():
    of = lambda k: f"@e[type=minecraft:{'text' if k in CARDS else 'item'}_display,tag={CLASS[k]}"      # noqa: E731
    tx, any_ = f'@e[type=minecraft:text_display,tag={TR}', f'@e[tag={FX}'
    steps = sorted({(n, k) for _s, st in KINDS.values() for _t, n, k in st})
    out = {
        'born': ['# 방금 부른 조각(@s 없음, 부른 자리와 방향): 몸이 보는 쪽으로 돌리고(카메라 쪽으로 서는 그림은 두고) 수명을 적고 시계를 돌린다', f'execute rotated ~ 0 run tp {any_},tag={NEW},tag=!{CLASS["jet"]}] ~ ~ ~ ~ ~',
                 *[f'scoreboard players set {of(k)},tag={NEW}] {O} {s}' for k, (s, _st) in KINDS.items()], f'tag {any_},tag={NEW}] remove {NEW}', f'schedule function {FN}e/world 1t replace'],
        'tr': ['# 창이 지나온 자리의 새 조각(아직 글자가 없다): 나오기를 기다리는 점수', f'scoreboard players set {tx},tag={NEW}] {O} {T.SPARE}', f'tag {tx},tag={NEW}] remove {NEW}', f'schedule function {FN}e/world 1t replace'],
        'world': ['# 라이덴의 효과의 시계: 하나라도 있는 동안 틱의 끝에 한 번. 세계가 멈춘 틱에는 쉰다', f'execute unless entity {any_},limit=1] run return 0',
                  '# 퍼펙트로 막힌 타의 궤적은 그 틱에 거두고, 이어 나올 조각도 일곱 틱 동안 펴지 않는다(다음 타의 첫 조각은 여덟 틱 뒤에나 불린다): 접점의 빛(화면 효과 parry)이 옅은 막을 단단한 것처럼 비추어 주황빛 종이 띠가 된다',
                  f'execute if score #btK cb matches 1 if score #btA cb matches ..7 run kill {tx}]',
                  f'execute if score #btHold cb matches 1 run return run schedule function {FN}e/world 1t replace',
                  f'scoreboard players remove {any_}] {O} 1', f'kill {any_},scores={{{O}=..0}}]', '# 나오지 못한 궤적(그 사이에 패턴이 끊겼다)', f'kill {tx},scores={{{O}={T.LIFE + 5}..{T.SPARE - T.LEAD - 3}}}]',
                  '# 조각의 걸음', f'execute if entity {any_},tag=!{TR},limit=1] run function {FN}e/fly', f'schedule function {FN}e/world 1t replace'],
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
    assert tuple(fx) == tuple(api.FX), set(fx) ^ set(api.FX)
    out = {f'p/{n}': [HEAD, f'# {d}', *body] for n, (d, body) in fx.items()}
    out.update({f'e/{n}': [HEAD, *([] if b[0].startswith('#') else ['# 안에서만 부른다']), *b] for n, b in {**inner, **engine()}.items()})
    for n, layers in api.SOUNDS.items():
        out[f'snd/{n}'] = [HEAD, *[L.sound(*x) for x in layers]]
    for i, p in enumerate(api.NOTES, 1):
        out[f'snd/note/{i}'] = [HEAD, '# 이어 막은 음', L.sound('block.note_block.harp', 0.45, p, source='player')]
    out['clear'] = [HEAD, '# 라이덴의 효과를 모두 지운다: 조각 · 궤적 · 예고의 별. 시계도 멈춘다(새 효과는 저마다 시계를 다시 돌린다)', f'kill @e[tag={FX}]', f'schedule clear {FN}e/world', 'function rlk:player/def/fx/g/clear_w']
    assert set(api.FX_FIXED) == {'clear'}
    return out


# =====================================================================================================================
# 5. 그림. 창이 지나온 자리: 한 글자는 64×64 텍셀이고 위 가장자리가 끝이 간 길, 아래가 자루 쪽이다. 너비 방향이 지나간 방향이라 줄이 조각에서 조각으로 이어진다
CELL, COLS = 64, 5
RIM, FILM, FAR = (252, 249, 255), (224, 218, 250), (152, 146, 214)      # 날에 되비친 하늘: 테두리의 줄, 얇은 막, 막의 안쪽(그의 연보라)


def smooth(a, b, x):
    t = min(1.0, max(0.0, (x - a) / (b - a)))
    return t * t * (3 - 2 * t)


def mix(a, b, u):
    return tuple(x + (y - x) * u for x, y in zip(a, b))


def grain(seed, n):
    """0 ~ 1 의 부드러운 결: 너비를 n 마디로 나눈 값 사이를 잇는다"""
    r = rolls(seed)
    v = [next(r) for _ in range(n + 2)]

    def at(w):
        i, t = divmod(w * n, 1)
        return mix((v[int(i)],), (v[int(i) + 1],), smooth(0, 1, t))[0]
    return at


GRAINS = grain(5, 13), grain(8, 31)


def film(w, butt):
    """지나간 면의 결. w = 0 끝이 간 길 .. 1 안쪽: (색, 막의 진하기, 테두리까지 겹친 진하기). 가는 밝은 줄 하나, 그 안으로 스러지는 빛, 안으로 갈수록 옅은 막"""
    at, wide = (0.060, 0.040) if butt else (0.030, 0.022)
    core, glow = math.exp(-((w - at) / wide) ** 2), 0.55 * math.exp(-max(0.0, w - at) / 0.075) if w > at - 0.02 else 0.0
    body = 0.50 * (1 - w) ** 1.55 * (0.60 + 0.75 * (0.62 * GRAINS[0](w) + 0.38 * GRAINS[1](w))) if w > 0.03 else 0.0
    a = min(1 - (1 - body) * (1 - 0.75 * glow) * (1 - 0.90 * core), 0.75)
    col = mix(mix(FILM, FAR, min(1.0, 1.25 * w)), RIM, max(core, 0.7 * glow))
    return (mix(col, FAR, 0.35), 0.72 * body, 0.72 * a) if butt else (col, body, a)


def paint(name):
    """한 글자의 텍셀: CELL 줄의 RGBA. 조각마다의 진하기와 옅어지는 일은 디스플레이의 불투명도가 맡는다. 불투명도가 반(FULL)까지뿐이므로 텍셀은 그 갑절로 적는다"""
    rim, name = name.startswith('rim_'), name.removeprefix('rim_')
    butt, share, top = name.startswith('butt_'), int(name.rsplit('fan', 1)[1]) / 100 if 'fan' in name else 0.0, T.FULL / 255
    rows = []
    for j in range(CELL):
        w = (j + 0.5) / CELL                                        # 0 = 바깥 가장자리
        half = 0.5 * (1 - share * w)                                # 부채꼴: 안쪽이 좁다
        if name == 'air':                                           # 찌르기: 날의 양옆에 남는 가는 줄 넷
            col, a = FILM, max(al * math.exp(-((w - at) / wide) ** 2) for at, wide, al in ((0.07, 0.022, 0.75), (0.21, 0.014, 0.45), (0.80, 0.014, 0.40), (0.93, 0.022, 0.70)))
            a = 1 - math.sqrt(1 - a)                                # 두 번 겹치면 a 가 된다
        elif name.endswith('wall'):                                 # 선 띠: 가운데의 밝은 줄과 그 둘레의 옅은 빛
            c = abs(w - 0.5)
            col, a = mix(FILM, RIM, math.exp(-(c / 0.13) ** 2)), (0.70 * math.exp(-(c / 0.11) ** 2) + 0.22 * math.exp(-(c / 0.26) ** 2)) * (0.72 if butt else 1)
            a = 1 - math.sqrt(1 - min(a, 0.75))
        else:
            col, a, both = film(w, butt)
            a = min(a, top)
            a = 1 - (1 - both) / (1 - a) if rim else a
        px = (*(round(v) for v in col), round(255 * min(a / top, 1.0)))
        rows.append([px if a > 0.02 and abs((i + 0.5) / CELL - 0.5) <= half else (0, 0, 0, 0) for i in range(CELL)])
    if not any(row[-1][3] for row in rows):
        rows[0][-1] = (*FAR, 1)                                    # 클라이언트는 마지막으로 그려진 칸까지를 글자의 너비로 잰다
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
    d = a / 'textures/font' / name
    d.mkdir(parents=True, exist_ok=True)
    pics = {'trail': sheet(T.CP, CELL, COLS, paint), 'water': sheet(WCP, WCELL, WCOLS, paint_water)}
    for old in d.iterdir():
        if old.stem not in pics or old.suffix != '.png':
            old.unlink()
    for n, (data, _chars) in pics.items():
        (d / f'{n}.png').write_bytes(data)
    font = {'providers': [{'type': 'space', 'advances': {chr(T.GAP): T.BACKSTEP}}] + [{'type': 'bitmap', 'file': f'rlk:font/{name}/{n}.png', 'ascent': T.PX // 2 - 2, 'height': T.PX, 'chars': chars} for n, (_data, chars) in pics.items()]}
    (a / 'font' / f'{name}.json').write_text(json.dumps(font, indent=1) + '\n', encoding='utf-8')
    return len(T.CP) + len(WCP)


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
        msg += f', 글자 {write_resources(a.resourcepack)} ({api.FONT})'
    if not (T._SRC[0] or api.track()):
        msg += '. 창의 자리 표가 아직 없다: 궤적은 비어 있다'
    print(msg)


if __name__ == '__main__':
    main()
