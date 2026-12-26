"""날아가는 것: 던지는 번개 창(`cast`, 2페이즈의 `spears`)과 바닥을 달리는 번개(`wave`), 물 위로 퍼지는 번개 고리(`rings`). 수는 모두 api.SHOTS · LINES, api2.SHOTS2 · RINGS2 에 있다.

틀에는 움직이는 판정이 없다. 그래서 날아가는 것마다 표식 하나가 틱마다 제 길을 한 걸음 가고, 플레이어가 다음 걸음에 쓸릴 자리에 들면 그 발밑에 tell 1 의 작은 원을
한 번만 놓는다. 패링과 닷지는 다른 타와 똑같이 틀이 판정한다. 판정을 놓은 틱을 t 라 하면 t+1 에 치고, 결과는 t+2 에 읽는다(#pr).
퍼펙트 닷지의 창이 열려 있으면 닷지를 시작한 자리(rlk_dgo)로도 잰다: 닿기 직전에 비킨 것은 다른 타와 마찬가지로 퍼펙트 닷지다.

틀이 부르는 것    proj/tick (@s = 몸, #pj 가 1 이상인 동안 틱마다, 패턴의 틱 뒤에) · proj/clear (아무 때나, 여러 번 불러도 같다)
패턴이 부르는 것  proj/lance/form/<i> · proj/lance/throw/<i> (i = 0 ~; 2페이즈의 창은 proj/spear/) · proj/line/<w1 · w2> · proj/ring/start (모두 @s = 몸)
창은 표식과 그림(fx/p/lance 의 디스플레이, 태그 rlk_rd_lc)이 늘 같은 자리에 있다. 바닥의 번개는 머리의 표식만 달리고, 그림은 머리가 지나는 자리마다 fx/p/run 이 새로 놓는다.
고리는 가운데의 표식 하나가 제 걸음을 세고 있을 뿐이고, 퍼지는 그림은 fx/p2/ring 이 스스로 한다. 고리의 선이 다음 틱에 플레이어를 지나면 그 발밑에 판정을 놓고 표식은 없어진다: 한 번만 맞는다.
"""
import math

from raiden_fx.bolts import SPEAR

from . import api, api2
from .lib import OBJ, CY, AVATAR, ARENA_M, BODY, L, sset, add, sop, fn, iff, gate, here, num, call, fx_clear, fx2, snd2, sunk

SCORES = {'#pj': '날아가는 것의 수(1 이상이면 proj/tick 이 돈다)', '#pr': '날아가는 것이 친 결과를 읽을 때까지의 틱',
          '#pg1': '바닥의 번개 첫 부채의 판정 묶음', '#pg2': '바닥의 번개 둘째 부채의 판정 묶음'}
SHOT, LINE = api.SHOTS['cast'], api.LINES['wave']
SPEARS, RINGS = api2.SHOTS2['spears'], api2.RINGS2['rings']
assert all(SPEARS[k] == SHOT[k] for k in ('speed', 'half', 'y', 'life', 'kb', 'mode', 'lock')), '두 페이즈의 창은 같은 길을 간다: 나는 것과 닿는 것을 함께 쓴다'
FANS = tuple(LINE['fan'])                   # 부채가 떠나는 이벤트의 차례
AV = 0.3                                    # 아바타의 반지름(칸): 틀의 판정도 이만큼 넓게 잰다
BEHIND = 0.9                                # 머리가 막 지나간 자리에 뛰어들어도 맞는다(칸): 마주 달려오면 한 틱에 두 걸음만큼 가까워져 앞자리만 재면 지나쳐 버린다
SPOT_R = 0.6                                # 놓는 원의 반지름: 판정을 만든 다음 틱의 걸음(0.3칸 아래)으로는 벗어나지 못한다
AIM = 0.342                                 # 떠 있는 창이 한 틱에 도는 한도 = asin(이 값) = 20도. 두 방향을 이 비로 섞는다
CHEST = SHOT['y']
SHRINK = f'{{transformation:{{scale:[{SPEAR}f,{SPEAR}f,{SPEAR}f]}},start_interpolation:0,interpolation_duration:5}}'      # 2페이즈의 창이 떠날 때: 닿을 때(5 ~ 6틱)는 1페이즈의 크기다
EDGE = api.WALK                             # 경기장의 끝: 날아가는 것은 여기까지 간다

PJ = f'{api.TAG}pj'                         # 날아가는 것의 표식 전부
LANCE, LINE_T = f'{api.TAG}pl', f'{api.TAG}pg'
FLY = f'{api.TAG}pf'                        # 움직이는 것 (떠 있는 창에는 없다)
DONE = f'{api.TAG}pd'                       # 제 판정을 이미 놓았다
WAIT = f'{api.TAG}pw'                       # 놓은 판정의 결과를 기다린다
NEW = f'{api.TAG}pn'
HZ = f'{api.TAG}ph'                         # 날아가는 것이 놓은 판정
RING = f'{api.TAG}po'                       # 번개 고리의 가운데. 점수 = 떠난 지 몇 걸음
RING_IN = 0.3                               # 고리의 선 안쪽으로 이만큼 더 맞는다(칸): 고리 쪽으로 마주 달려온 사람을 지나치지 않는다
PIC = api.LANCE_TAG
STARTED = '@e[type=minecraft:interaction,tag=rlk_dgo,limit=1]'      # 닷지를 시작한 자리 (player/def/dodge_stamp)


def sel(*tags, **k):
    """표식을 고르는 말. '!' 로 시작하는 태그는 없는 것"""
    return '@e[type=minecraft:marker,' + ','.join([f'tag={t}' for t in tags] + [f'{a}={b}' for a, b in k.items()]) + ']'


def mark(*tags):
    return 'summon minecraft:marker ~ ~ ~ {Tags:[' + ','.join(f'"{t}"' for t in (PJ, *tags, 'rlk_room', 'rlk_mb_aux')) + ']}'


def reach(speed, half):
    """플레이어의 가슴께에서 이만큼 안에 있는 것만 자세히 잰다: 다음 걸음에 쓸리는 네모의 먼 귀 + 높이의 차이"""
    return num(math.hypot(speed, half + AV, 1.25) + 0.05, 2)


def pieces():
    """바닥의 번개 한 갈래의 걸음 수와 마지막 걸음의 길이(칸)"""
    n = math.ceil(LINE['len'] / LINE['speed'] - 1e-9)
    return n, LINE['len'] - (n - 1) * LINE['speed']


def build(W):
    w = W.w
    evs, first = api.CLIPS['cast'][2], api.hit_ticks('cast')[0]
    assert evs[f't{SHOT["n"]}'] + SHOT['life'] + 2 < first and not api.HITS['wave'], '창의 결과를 읽는 틱이 패턴의 타와 겹친다'
    w('proj/tick', [
        '# 날아가는 것의 한 틱(@s = 몸, 패턴의 틱 뒤): 앞서 친 것의 결과, 떠 있는 창, 한 걸음, 플레이어가 다음 걸음에 쓸리는가',
        iff('#pr', '1..', fn('proj/wait')),
        *[iff('#ph', ph, f'execute if entity {sel(LANCE, "!" + FLY, limit=1)} run {fn(f"proj/{name}/hang")}') for ph, name in ((api.PH['p1'], 'lance'), (api2.PH2['p2'], 'spear'))],
        f'execute as {sel(LANCE, FLY)} at @s run {fn("proj/lance/go")}',
        f'execute as {sel(LINE_T)} at @s run {fn("proj/line/go")}',
        iff('#pat', api2.PAT2['rings'].tid, f'execute as {sel(RING)} at @s run {fn("proj/ring/go")}'),
        *[f'execute {who} positioned ~ {num(CY + CHEST)} ~ as {sel(t, FLY, "!" + DONE, distance=".." + r)} at @s run {fn(f)}'
          for who, f in ((f'at {AVATAR}', 'proj/near'), (f'if score #dgEnd cb > #now cb at {STARTED}', 'proj/near_dg'))
          for t, r in ((LANCE, reach(SHOT['speed'], SHOT['half'])), (LINE_T, reach(LINE['speed'], LINE['half'])))],
        f'execute store result score #pj {OBJ} if entity {sel(PJ)}',
        f'execute if score #pj {OBJ} matches 0 if score #pr {OBJ} matches 1.. run {sset("#pj", 1)}'])
    w('proj/clear', [
        '# 창과 바닥의 번개를 판정과 그림까지 하나도 남기지 않고 치운다(부르는 이가 누구든, 없을 때 불러도 된다)',
        f'kill {sel(PJ)}', f'kill {sel(HZ)}', f'kill @e[tag={PIC}]', fx_clear(), sset('#pj', 0), sset('#pr', 0)])
    judge(w)
    lances(w)
    hung(w, 'lance', SHOT, SHOT['at'], lambda i: api.fx('lance', i=i))
    hung(w, 'spear', SPEARS, [sunk(at) for at in SPEARS['at']], lambda i: call('fx/p2/spear', dict(i=i)), SHRINK)
    lines(w)
    rings(w)


# ----------------------------------------------------------------------------------------------------------------- 닿는가
def judge(w):
    side = lambda half: f'-{int(round((half + AV) * 1000))}..{int(round((half + AV) * 1000))}'      # noqa: E731
    ahead = lambda far: f'{-int(BEHIND * 1000)}..{int(round(far * 1000)) - 1}'                      # noqa: E731
    _n, rest = pieces()
    w('proj/in', [
        '# @s = 날아가는 것(그 자리와 방향). #mbPX #mbPZ 의 자리가 다음 걸음에 쓸리면 1: 앞으로 한 걸음, 옆으로 반너비와 아바타의 반지름까지',
        'execute unless function rlk:mboss/mv/local run return fail',
        f'execute if entity @s[tag={LANCE}] if score #mbLs mb matches {side(SHOT["half"])} if score #mbLf mb matches {ahead(SHOT["speed"])} run return 1',
        f'execute if entity @s[tag={LANCE}] run return fail',
        f'execute unless score #mbLs mb matches {side(LINE["half"])} run return fail',
        f'# 마지막 걸음은 {num(rest)}칸뿐이다', f'execute if score @s {OBJ} matches 0 unless score #mbLf mb matches {ahead(rest)} run return fail',
        f'execute if score #mbLf mb matches {ahead(LINE["speed"])} run return 1', 'return fail'])
    put = lambda who: f'execute if function {api.NS}proj/in at {who} rotated as @s rotated ~ 0 positioned ~ {CY} ~ run {fn("proj/strike")}'      # noqa: E731
    w('proj/near', ['# @s = 플레이어 가까이 온 것(그 자리와 방향)', put(AVATAR)])
    w('proj/near_dg', [
        '# @s = 닷지를 시작한 자리 가까이 온 것: 다음 틱에도 퍼펙트 닷지의 창이 열려 있을 때만 부른다. 그 자리를 플레이어의 자리로 읽게 하고, 끝나면 되돌린다',
        *[f'execute store result score #mbP{a} mb run data get entity {STARTED} Pos[{i}] 1000' for a, i in (('X', 0), ('Z', 2))],
        'execute store result score #mbPlG mb run time query gametime', put(STARTED), 'scoreboard players set #mbPlG mb -1'])
    w('proj/strike', [
        '# @s = 치는 것, 맞을 자리의 바닥에서 그것이 가는 쪽으로: 판정을 놓는다. 다음 틱에 치고, 그다음 틱에 결과를 읽는다',
        f'tag @s add {DONE}', sset('#pr', 2), f'execute if entity @s[tag={LANCE}] run return run {fn("proj/lance/strike")}', fn('proj/line/strike')])
    w('proj/wait', [
        '# 친 것의 결과를 읽는다(@s = 몸). 한 틱에 두 번 읽지 않는다: 창과 바닥의 번개는 패턴의 타와 다른 틱에 친다',
        add('#pr', -1), iff('#pr', '1..', 'return 0'), fn('core/ev'), f'execute as {sel(WAIT)} at @s run {fn("proj/lance/end")}'])
    for key in ('cast', 'wave', 'spears', 'rings'):
        w(f'proj/hz/{key}', ['# 방금 놓은 판정(@s)에 꼬리표를 단다', fn(f'core/hz/{key}'), f'tag @s add {HZ}'])


def disc(key, spec, *more):
    """맞을 자리의 바닥에서 부른다. 밀어냄은 날아가던 쪽으로"""
    return [*L.hz_opts(kb=spec['kb'], kbdir=1, el=0, noparry=1 if spec['mode'] == 'S' else 0), *more, L.hz_disc(SPOT_R, 1, spec['dmg']),
            f'execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run {fn(f"proj/hz/{key}")}']


# ----------------------------------------------------------------------------------------------------------------- 번개 창
AT_CHEST = f'positioned ~ ~-{num(CHEST)} ~ facing entity {AVATAR} feet positioned as @s'            # 가슴으로 가는 방향 = 창에서 그만큼 내려간 자리에서 발로 가는 방향


def hung(w, name, spec, ats, pic, go=''):
    """떠 있는 동안의 창(proj/<name>/form · hang · throw/<i>): 자리(ats, 몸에서 본)와 수와 그림(pic)이 페이즈마다 다르다. go = 던질 때 그림에 합치는 것."""
    for i, at in enumerate(ats):
        me = sel(f'{LANCE}{i}', '!' + FLY, limit=1)
        w(f'proj/{name}/form/{i}', [
            f'# {i + 1}째 번개 창이 머리 위에 생긴다(@s = 몸)', f'execute {here(at)} run {mark(LANCE, f"{LANCE}{i}")}', f'execute as {me} at @s {AT_CHEST} run tp @s ~ ~ ~ ~ ~',
            gate(f'at {me}', pic(i)), gate(f'at {me}', api.snd('lance_form')), add('#pj')])
        w(f'proj/{name}/throw/{i}', [f'# {i + 1}째 창을 던진다(@s = 몸)' + (': 크게 떠 있던 그림이 날아가며 제 크기로 줄어든다' if go else ''), go and f'data merge entity @e[tag={PIC}{i},limit=1] {go}', f'execute as {me} at @s run {fn("proj/lance/throw")}'])
    w(f'proj/{name}/hang', [
        '# 떠 있는 창(@s = 몸): 몸을 따라다니며, 한 틱에 20도까지 돌아 플레이어의 가슴을 겨눈다',
        *[f'execute {here(at)} run tp {sel(f"{LANCE}{i}", "!" + FLY, limit=1)} ~ ~ ~' for i, at in enumerate(ats)],
        f'execute as {sel(LANCE, "!" + FLY)} at @s {AT_CHEST} positioned ^ ^ ^-{num(AIM)} rotated as @s positioned ^ ^ ^-1 facing entity @s feet positioned as @s run tp @s ~ ~ ~ ~ ~',
        *[f'execute at {sel(f"{LANCE}{i}", "!" + FLY, limit=1)} run tp @e[tag={PIC}{i},distance=..6] ~ ~ ~ ~ ~' for i in range(spec['n'])]])


def lances(w):
    step = num(SHOT['speed'])
    pics = f'@e[tag={PIC},distance=..0.3]'                                                          # 한 창의 그림은 표식과 같은 자리에 있다
    w('proj/lance/throw', [
        '# @s = 떠 있던 창(그 자리와 방향): 금빛 별이 뜨고, 이 틱의 가슴을 향해 떠난다. 이 틱부터 날아간다',
        f'execute positioned ^ ^ ^0.9 run {api.STAR}', api.STAR_SND, api.snd('lance'), f'execute {AT_CHEST} run tp @s ~ ~ ~ ~ ~',
        f'scoreboard players set @s {OBJ} {SHOT["life"]}', f'tag @s add {FLY}'])
    w('proj/lance/go', [
        f'# 날아가는 창의 한 틱(@s = 창, 그 자리와 방향): {step}칸. @s {OBJ} = 남은 걸음. 친 창은 결과를 읽을 때까지 그 자리에 선다',
        f'execute if entity @s[tag={WAIT}] run return 0',
        f'scoreboard players remove @s {OBJ} 1', f'execute if score @s {OBJ} matches ..-1 run return run {fn("proj/lance/break")}',
        f'tp {pics} ^ ^ ^{step} ~ ~', f'tp @s ^ ^ ^{step}',
        '# 경기장의 끝이나 바닥에 닿았다', f'execute at @s unless entity {ARENA_M[:-1]},distance=..{num(EDGE)}] run return run {fn("proj/lance/break")}',
        f'execute store result score #t {OBJ} run data get entity @s Pos[1] 10', iff('#t', f'..{int(CY * 10 + 2)}', fn('proj/lance/break'))])
    w('proj/lance/break', ['# 창이 흩어진다(@s = 창)', gate('at @s', api.fx('lance_hit')), f'execute at @s run kill {pics}', 'kill @s'])
    w('proj/lance/strike', ['# @s = 창, 맞을 자리의 바닥', f'tag @s add {WAIT}', iff('#ph', api2.PH2['p2'], f'return run {fn("proj/spear/strike")}'), *disc('cast', SHOT)])
    w('proj/spear/strike', ['# @s = 2페이즈의 창, 맞을 자리의 바닥', *disc('spears', SPEARS)])
    hit = f'execute at {AVATAR} positioned ~ {num(CY + CHEST)} ~ facing entity @s feet positioned ^ ^ ^0.6 rotated as @s'     # 플레이어 앞, 창이 온 쪽
    w('proj/lance/end', [
        '# 창이 친 결과(@s = 창, 그 자리와 방향): 막혔거나 맞았으면 부서지고, 피했으면 가던 길을 간다',
        f'tag @s remove {WAIT}', f'execute unless score #res {OBJ} matches 0..3 run return 0',
        *[iff('#res', '1..3', gate(hit[8:], c)) for c in (api.snd('strike'), api.fx('sparks', n=5), api.fx('burst', r=6))],
        gate(hit[8:], api.snd('lance_hit')), fn('proj/lance/break')])


# ----------------------------------------------------------------------------------------------------------------- 바닥의 번개
def lines(w):
    n, _rest = pieces()
    v = LINE['speed']
    for k, e in enumerate(FANS, 1):
        w(f'proj/line/{e}', [
            f'# 바닥의 번개가 떠난다(@s = 몸): {" · ".join(map(str, LINE["fan"][e]))}도. 한 부채는 한 번만 맞는다(한 묶음). 같은 틱의 첫 걸음에 {num(LINE["from"])}칸 앞에 온다',
            L.GRP_NEW, sop(f'#pg{k}', '=', '#mbGrp', 'mb'),
            *[f'execute at @s rotated as @s rotated ~{a} 0 positioned ^ ^ ^{num(LINE["from"] - v)} positioned ~ {CY} ~ run {mark(LINE_T, f"{LINE_T}{k}", FLY, NEW)}' for a in LINE['fan'][e]],
            f'execute as {sel(NEW)} at @s facing entity {BODY} feet rotated ~180 0 run tp @s ~ ~ ~ ~ ~',
            f'scoreboard players set {sel(NEW)} {OBJ} {n}', f'tag {sel(NEW)} remove {NEW}', add('#pj', len(LINE['fan'][e]))])
    w('proj/line/go', [
        f'# 달리는 번개의 한 틱(@s = 머리, 그 자리와 방향): {num(v)}칸. @s {OBJ} = 남은 걸음. 경기장의 끝에서 사라진다',
        f'scoreboard players remove @s {OBJ} 1', f'execute if score @s {OBJ} matches ..-1 run return run kill @s', f'tp @s ^ ^ ^{num(v)}',
        f'execute at @s unless entity {ARENA_M[:-1]},distance=..{num(EDGE)}] run return run kill @s', gate('at @s', api.fx('run'))])
    w('proj/line/strike', [
        '# @s = 번개의 머리, 맞을 자리의 바닥', *disc('wave', LINE, *[f'execute if entity @s[tag={LINE_T}{k}] run scoreboard players operation #hzGrp mb = #pg{k} {OBJ}' for k in range(1, len(FANS) + 1)])])


# ----------------------------------------------------------------------------------------------------------------- 번개 고리
def rings(w):
    v, half, first = RINGS['speed'], RINGS['half'], RINGS['from']
    n = math.ceil((RINGS['to'] - first) / v)                    # 다 퍼질 때까지의 걸음
    size = lambda j: (max(0.0, first + v * (j + 1) - half - RING_IN) if j else 0.0, min(first + v * (j + 1), RINGS['to']) + half)      # noqa: E731   j 걸음에 재는 거리: 다음 틱의 선이 지나는 너비
    w('proj/ring/start', [
        '# 번개 고리가 떠난다(@s = 몸): 언월도의 자루가 찍은 자리에서. 같은 틱의 proj/tick 이 첫 걸음을 잰다',
        f'execute {here(RINGS["at"], True)} run {mark(RING, NEW)}', f'scoreboard players set {sel(NEW)} {OBJ} -1', f'tag {sel(NEW)} remove {NEW}', add('#pj'),
        fx2('ring', RINGS['at']), snd2('ring', RINGS['at'])])
    w('proj/ring/go', [
        f'# 퍼지는 고리의 한 틱(@s = 고리의 가운데, 그 자리): 한 틱에 {num(v)}칸. 점수 = 떠난 지 몇 걸음', f'scoreboard players add @s {OBJ} 1',
        *[f'execute if score @s {OBJ} matches {i * 5}..{min(n - 1, i * 5 + 4)} run return run {fn(f"proj/ring/b/{i}")}' for i in range((n - 1) // 5 + 1)], 'kill @s'])
    for i in range((n - 1) // 5 + 1):
        w(f'proj/ring/b/{i}', [
            f'# {" ~ ".join(map(str, sorted({i * 5, min(n - 1, i * 5 + 4)})))}걸음(@s = 고리의 가운데): 다음 틱에 선이 플레이어를, 또는 퍼펙트 닷지의 창이 열린 동안이면 닷지를 시작한 자리를 지나는가',
            *[f'execute {who}if score @s {OBJ} matches {j} at {at} if entity @s[distance={num(size(j)[0]) if size(j)[0] else ""}..{num(size(j)[1])}] run return run {fn("proj/ring/hit")}'
              for j in range(i * 5, min(n, i * 5 + 5)) for who, at in (('', AVATAR), ('if score #dgEnd cb > #now cb ', STARTED))]])
    w('proj/ring/hit', ['# 고리가 다음 틱에 지난다(@s = 고리의 가운데, 여기 = 맞을 자리): 바깥쪽으로 밀어내는 판정 하나', f'execute positioned ~ {CY} ~ facing entity @s feet rotated ~180 0 run {fn("proj/ring/strike")}', 'kill @s'])
    w('proj/ring/strike', ['# 맞을 자리의 바닥, 고리가 퍼지는 쪽으로: 다음 틱에 치고, 그다음 틱에 결과를 읽는다', sset('#pr', 2), *disc('rings', RINGS)])
