"""순간이동(api 5장): 라이덴이 그 자리에서 번개로 허물어지고, 갈 자리에 번개가 먼저 꽂히고, 거기서 다시 모인다. 멀리 옮길 때는 걷지 않고 언제나 이것이다.

시작하는 틱에 go(…) 의 줄을 돌린다(@s = 몸). 그 틱이 0이고, 그다음은 매 틱 core/fight 가 부르는 core/blink/tick 이 끝까지 한다(show = 다시 보이는 틱, 보통 5).

    0         허물 `out` 과 소리. 이 틱까지 진짜 몸도 보인다
    1         몸을 감춘다: 이 틱부터 맞지 않고(rlk_mb_inv) 아바타를 밀지도 않는다. 옛 자리에서 새 자리로 가는 번개(streak)나 치솟는 번개(rise)
    show - 5  갈 자리를 고른다(show 5 면 0틱)
    show - 3  그 자리에 번개가 꽂힌다
    show - 2  몸이 옮겨 가 아바타를 본다. 허물 `in`
    show      몸이 보이고 다시 맞는다. inv 를 주었으면 그만큼 더 있다가 맞는다

갈 자리는 아바타에서 재고, 각도는 카메라가 보는 쪽이 0, + 가 화면의 오른쪽이다. 플레이의 카메라는 플레이어의 시선을 그대로 따라가므로(아바타의 몸은 걷는 쪽을 본다)
`rotated as @a[tag=player]` 로 잰다. 아바타의 바로 앞(LEAST)은 그 등에 가리므로 적어도 그만큼 비켜선다. 설 수 없으면(mboss/mv/ok) 화면 안(±95도)에서 15도씩 넓혀 찾고, 다음에는 다른 거리(ELSE: 멀리 서는 자리는 더 가까이, 가까이 서는
자리는 조금 멀리)에서 찾고, 끝내 없으면 제자리로 돌아온다. 아바타는 경기장의 가운데에서 25칸 남짓까지 나가지만 라이덴은 22.5칸까지다: 끝에 선 아바타가 바깥을 보고 있으면 화면 안에는 설 곳이 없다.

끊기는 길은 모두 core/pat/cut 을 지나 core/blink/off 로 온다: 몸이 감춰지거나 맞지 않는 채로 남지 않는다.
2페이즈도 이것으로 갑주째 옮긴다: 자리는 api2.SPOTS2, 허물의 자세는 ARMOR, 감추고 보이는 리그는 그때 서 있는 것(lib.rigs). 3페이즈도 같다: 자리는 api3.SPOTS3, 허물은 FIVE.
다섯 줄의 별 안의 다섯 번은 짧다(show = QUICK, core/blink/short 를 p3/blink 가 부른다): 0 허물 · 고름, 1 감춤 · 번개, 2 옮김, 3 보임.
"""
from . import api, api2, api3
from .lib import OBJ, NS, PH, THIRD, CY, ARENA_M, AVATAR, BESIDE, BODY, PLAYER, PROTECT, BAL_HID, NEW_DIST, TORN, sset, add, sop, fn, iff, gate, put, snd, num, rigs

POSES = api.GHOST_POSES
ARMOR = 'armor'                                             # 갑주의 허물(ghost2)과, 떠 있는 높이의 그녀의 허물
LIFT = api2.FLOAT - TORN * api2.SINK                        # 그 높이(칸)
FIVE, DISC = 'five', (0.0, 2.6, -0.45)                      # 다섯 손의 허물(ghost3: 몸과 칼)과, 검은 팔과 원판이 번개로 흩어지는 자리
SHAPES = ((-2, FIVE), (-1, ARMOR), *enumerate(POSES))       # `#bkP` 의 값과 허물의 자세
SPOTS = {**api.SPOTS, **api2.SPOTS2, **api3.SPOTS3, 'star': (api3.STAR3['d'], api3.STAR3['at'][1:]), 'pulled': (2.2, ('her', 40)),
         'stand': (api3.CLOCK3['stand'][0], ('ring',)), 'pulled_ck': (2.4, (-48,))}       # star = 별의 둘째 줄부터, pulled = 제 소용돌이로 끌려 나온 자리, stand = 시계의 앞 제자리(표식 RING), pulled_ck = 시계에서 끌려 나온 자리: 카메라가 멀고 홍련이 오른쪽에 있어 화면의 왼쪽이다
SPOT = {k: i for i, k in enumerate(SPOTS, 1)}               # `#bs rdm`
SHOW, QUICK = api.BLINK['show'], api3.STAR_SHOW
BOLT, MOVE = (SHOW - api.BLINK[k] for k in ('bolt', 'move'))                     # 다시 보이기 이만큼 앞
SEEN, STEP = 94, 15                                         # 화면의 가장자리(도. 각도를 정수로 버리므로 95에서 하나 뺐다), 넓혀 가는 걸음(도)
ELSE = {**{k: (7.0, 4.5) for k in ('mid', 'far', 'lane')}, **{k: (3.3, 4.2) for k in ('front', 'side')}, 'above': (4.0,),    # 그 거리에 설 곳이 없으면 이 거리에서
        'front2': (3.6, 5.0), 'side_r': (3.8, 5.0), 'side_l': (3.8, 5.0), 'far2': (8.5, 6.5, 4.5), 'kneel': (4.2,), 'away': (5.0, 8.0), 'star': (6.5, 5.0), 'pulled': (3.0,), 'pulled_ck': (3.0,)}
LEAST = {'front': BESIDE, 'above': 44, 'stop': 22, 'mid': 18, 'far': 17, 'front2': 14, 'far2': 16, 'away': 18, 'pulled': 30}                                   # 화면의 정면에서 적어도 이만큼 비켜서는 자리(도). 정면(±3도)에 있었으면 어느 쪽인지는 그때그때 다르다
TAG = 'rlk_rd_bk'
RING_TAG = 'rlk_rd_ring'
RING = f'@e[type=minecraft:marker,tag={RING_TAG},limit=1]'      # 시계의 가운데(clock.py): 시계가 시작할 때 카메라가 보던 쪽을 본다
MARK = f'@e[type=minecraft:marker,tag={TAG},limit=1]'
STO = f'{api.STORE} bk'
SCORES = {
    '#bkL': '순간이동: 다시 보일 때까지 남은 틱', '#bkI': '순간이동: 자리의 각도 가운데 먼저 볼 것(go 의 i)', '#bkP': '순간이동: 모이는 허물의 자세(GHOST_POSES 의 차례, -1 = 갑주, -2 = 다섯 손)', '#bkS': '순간이동: 1 = 짧은 것(별의 다섯 줄)',
    '#bkE': '순간이동: 1 = 위로 치솟아 사라진다', '#bkA': '순간이동: 갈 자리의 각도(화면에서, + 오른쪽)', '#bkC': '순간이동: 경기장의 가운데가 있는 쪽의 각도(화면에서)', '#bkD': '순간이동: 가로지르는 길이',
    '#inv': '순간이동이 끝난 뒤에도 맞지 않는 남은 틱(go 의 inv)',
}


def go(spot, i=0, out='low', into='guard', show=SHOW, leave='streak', inv=0):
    """순간이동을 시작하는 틱의 줄(@s = 몸).
    spot: 갈 자리(api.SPOTS).  i: 각도가 여럿인 자리에서 먼저 볼 것(0 ~ 2). 'side' 는 언제나 지금 있는 쪽의 반대편부터다. 'front' 에서는 0 = 지금 있는 쪽으로, 1 = 화면의 오른쪽으로 비켜서고, 2 = 카메라의 줄에 서고, 3 = 화면의 왼쪽으로 비켜선다
    out · into: 흩어지는 · 모이는 허물의 자세(2페이즈는 둘 다 ARMOR, 3페이즈는 FIVE).  show: 몸이 다시 보이는 틱(QUICK 이면 짧은 것).  leave: 'streak' 새 자리로 가로지른다 · 'rise' 위로 치솟는다.  inv: 보이고 나서도 이만큼의 틱은 맞지 않는다"""
    assert spot in SPOT and {out, into} <= {ARMOR, FIVE, *POSES} and 0 <= i < 4 and inv >= 0, (spot, i, out, into, inv)
    assert leave == 'rise' and show >= SHOW or leave == 'streak' and show in (SHOW, QUICK), '자리를 늦게 고르면 1틱에 가로지를 곳을 모른다'
    return [sset('#bs', SPOT[spot]), sset('#bkI', i), sset('#bkP', next(n for n, p in SHAPES if p == into)), sset('#bkE', leave == 'rise'), sset('#bkL', show), sset('#inv', inv),
            sset('#bkS', 1) if show == QUICK else '', *shed('out', out), fn('core/blink/go')]


def shed(way, p):
    """허물 하나를 부르는 줄(way: out · in)."""
    if p == FIVE:
        return [put((0, 0, 0), fn(f'ghost3/{way}'), True), put(DISC, api.fx('burst', r=12))]
    return [put((0, 0, 0), fn(f'ghost2/{way}'), True), put((0, LIFT, 0), api.ghost(way, p='guard'))] if p == ARMOR else [put((0, 0, 0), api.ghost(way, p=p), True)]


def build(W):
    clock(W)
    places(W)


def clock(W):
    w = W.w
    pick = iff('#bkL', SHOW, fn('core/blink/pick'))
    w('core/blink/go', ['# 순간이동의 0틱(@s = 몸): blink.go 가 점수를 세우고 부른다', sset('#bk', 1), snd('blink_out'), pick, iff('#bkS', 1, fn('core/blink/pick'))])
    w('core/blink/tick', [
        '# 순간이동의 한 틱(@s = 몸, core/fight). #bk = 부른 틱을 1로 세는 시계, #bkL = 다시 보일 때까지 남은 틱', add('#bk'), add('#bkL', -1),
        iff('#bk', 1 + api.BLINK['hide'], fn('core/blink/hide')), pick, iff('#bkL', BOLT, fn('core/blink/bolt')), iff('#bkL', MOVE, fn('core/blink/move')),
        iff('#bkL', '..0', fn('core/blink/show'))])
    w('core/blink/short', [
        '# 짧은 순간이동의 한 틱(@s = 몸, p3/blink): 자리는 부른 틱에 골라 두었다', add('#bk'), iff('#bk', 2, fn('core/blink/hide')), iff('#bk', 2, fn('core/blink/bolt')), iff('#bk', 3, fn('core/blink/move')),
        iff('#bk', f'{1 + QUICK}..', fn('core/blink/show'))])
    w('core/blink/hide', [
        '# 몸이 없어진다(@s = 몸): 맞지 않고, 아바타가 비켜 갈 것도 없다. 이 사이에 닿은 번개 창을 퍼펙트 패링하면 균형치는 깎인다', *rigs('hide'), f'tag @s add {PROTECT}', f'tag @s add {BAL_HID}', f'tag @s remove {api.BODY_TAG}', sset('#gone', 1),
        iff('#bkE', 0, fn('core/blink/streak')), iff('#bkE', 1, put((0, 0, 0), api.fx('rise'), True)), iff('#bkE', 1, snd('rise'))])
    line = api.fx('streak', l=0).split(' {')[0]
    apart = lambda k, i: [f'execute store result score {k} {OBJ} run data get entity @s Pos[{i}] 100',      # noqa: E731
                          f'execute store result score #t3 {OBJ} run data get entity {MARK} Pos[{i}] 100', sop(k, '-=', '#t3'), sop(k, '*=', k)]
    w('core/blink/streak', [
        '# 옛 자리에서 새 자리로 가로지르는 번개(@s = 몸, 아직 옛 자리). #bkD = 길이(1/100칸, 부를 때는 1/10칸). 제자리로 돌아가는 것이면 없다',
        *apart('#t', 0), *apart('#t2', 2), sop('#t2', '+=', '#t'), sset('#bkD', 1000),
        *[x for _ in range(6) for x in (sop('#t', '=', '#t2'), sop('#t', '/=', '#bkD'), sop('#bkD', '+=', '#t'), sop('#bkD', '/=', '#c2'))],
        iff('#bkD', '..49', 'return 0'), sop('#bkD', '/=', '#c10'), f'execute store result storage {STO}.l int 1 run scoreboard players get #bkD {OBJ}',
        line and f'execute at @s positioned ~ {CY} ~ facing entity {MARK} feet rotated ~ 0 run {line} with storage {STO}'])
    w('core/blink/bolt', ['# 갈 자리에 번개가 꽂힌다: 어디로 가는지 여기서 보인다', gate(f'at {MARK}', api.fx('bolt')), gate(f'at {MARK}', api.snd('blink_in'))])
    w('core/blink/move', [
        '# 몸이 새 자리로 가 아바타를 본다(@s = 몸). 거리는 처음부터 다시 잰다', f'execute at {MARK} facing entity {AVATAR} feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~', f'kill @e[type=minecraft:marker,tag={TAG}]',
        NEW_DIST, *[gate('at @s', x) for x in rigs('follow_now')], *[iff('#bkP', k, x) for k, p in SHAPES for x in shed('in', p)]])
    clear = [sset('#gone', 0), sset('#bk', 0), sset('#bkL', 0), sset('#bkS', 0)]
    w('core/blink/show', [
        '# 몸이 다시 보인다(@s = 몸): 이 틱부터 맞는다. #inv 가 남았으면 그 뒤부터 맞고, 몸의 규칙이 쉬는 동안(#free)이면 아바타는 그 뒤부터 비켜 간다', *rigs('unhide'), f'tag @s remove {BAL_HID}', *clear,
        '# 감춰진 동안 모인 빠르기는 한 걸음만 남긴다. 두 걸음이면 보이자마자 다 쓰여 그 뒤의 타가 앞당겨진다', 'execute if score #mbQkN mb matches 101.. run scoreboard players set #mbQkN mb 100',
        iff('#inv', '..0', f'tag @s remove {PROTECT}'), iff('#free', '..0', f'tag @s add {api.BODY_TAG}')])
    w('core/blink/inv', ['# 보이지만 아직 맞지 않는 한 틱(@s = 몸, #inv = 남은 틱)', add('#inv', -1), iff('#inv', '..0', f'tag @s remove {PROTECT}')])
    w('core/blink/off', [
        '# 순간이동을 그 자리에서 끝낸다(@s = 몸): 보이고, 맞고, 허물은 치운다. 돌고 있지 않아도 된다. 맞지 않는 꼬리표는 싸우는 동안(1 · 2 · 3페이즈)에만 거둔다: 등장과 쓰러짐의 것은 틀의 것이고, 마지막 시계에서는 clock.py 가 정한다',
        *[iff('#gone', 1, x) for x in rigs('unhide')], f'tag @s remove {BAL_HID}', *clear, sset('#inv', 0), sset('#free', 0), f'tag @s add {api.BODY_TAG}', *[iff('#ph', n, f'tag @s remove {PROTECT}') for n in (PH['p1'], api2.PH2['p2'], api3.PH3['p3'])],
        f'kill @e[type=minecraft:marker,tag={TAG}]', api.ghost('clear'), iff('#ph', api2.PH2['p2'], fn('ghost2/clear')), iff('#ph', THIRD, fn('ghost3/clear'))])


def places(W):
    """갈 자리. 표식 하나가 아바타의 자리에서 화면의 #bkA 쪽을 보고 서 있다가, 설 수 있는 첫 자리로 간다."""
    w = W.w
    w('core/blink/pick', [
        '# 갈 자리를 고른다(@s = 몸, #bs = 자리의 종류): 표식이 거기 선다. 1 = 찾았다, 실패 = 설 곳이 없어 제자리',
        f'kill @e[type=minecraft:marker,tag={TAG}]', f'execute at {AVATAR} positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:["{TAG}","rlk_room","rlk_mb_aux"]}}',
        '# #t = 카메라가 보는 쪽(도). 라이덴이 지금 있는 쪽(#bkA)과 경기장의 가운데가 있는 쪽(#bkC)을 화면에서 잰 각도',
        f'execute as {MARK} at @s rotated as {PLAYER} run tp @s ~ ~ ~ ~ 0', f'execute store result score #t {OBJ} run data get entity {MARK} Rotation[0]',
        *[c for k, who in (('#bkA', BODY), ('#bkC', ARENA_M)) for c in (
            f'execute as {MARK} at @s facing entity {who} feet run tp @s ~ ~ ~ ~ 0', f'execute store result score {k} {OBJ} run data get entity {MARK} Rotation[0]',
            sop(k, '-=', '#t'), add(k, 540), sop(k, '%=', '#c360'), add(k, -180))],
        *[f'execute if score #bs {OBJ} matches {n} if function {NS}core/blink/to/{k} run return 1' for k, n in SPOT.items()],
        f'execute at @s run tp {MARK} ~ {CY} ~', 'return fail'])
    w('core/blink/take', ['# 이 자리로 한다', f'tp {MARK} ~ ~ ~', 'return 1'])
    w('core/blink/base', ['# 표식이 화면의 #bkA 쪽을 본다', sop('#t', '+=', '#bkA'), f'execute store result entity {MARK} Rotation[0] float 1 run scoreboard players get #t {OBJ}'])
    take = f'if function rlk:mboss/mv/ok run return run {fn("core/blink/take")}'
    ring = lambda d: f'core/blink/ring/{round(d * 10)}'      # noqa: E731
    best = {f'{-SEEN}..{SEEN}': f'facing entity {ARENA_M} feet rotated ~ 0', f'{SEEN + 1}..': f'rotated as {PLAYER} rotated ~{SEEN} 0', f'..{-SEEN - 1}': f'rotated as {PLAYER} rotated ~{-SEEN} 0'}
    for d in sorted({x for k, (d, angs) in SPOTS.items() if angs[0] != 'ring' for x in (d, *ELSE.get(k, ()))}):
        out = lambda s, a: f'execute if score #bkA {OBJ} matches {f"..{SEEN - a}" if s > 0 else f"{a - SEEN}.."} rotated ~{s * a} 0 positioned ^ ^ ^{num(d)} {take}'      # noqa: E731,B023
        w(ring(d), [f'# 표식이 보는 쪽 {num(d)}칸 앞, 설 수 없으면 두 쪽으로 {STEP}도씩 넓혀 가며 화면의 ±{SEEN}도 안에서 설 수 있는 첫 자리', f'execute positioned ^ ^ ^{num(d)} {take}',
                    '# 화면 안에서 경기장의 가운데에 가장 가까워지는 쪽에도 설 수 없으면 이 거리에는 자리가 없다',
                    *[f'execute if score #bkC {OBJ} matches {r} {way} positioned ^ ^ ^{num(d)} unless function rlk:mboss/mv/ok run return fail' for r, way in best.items()],
                    *[out(s, a) for a in range(STEP, 2 * SEEN, STEP) for s in (1, -1)], 'return fail'])
    for least in sorted(set(LEAST.values())):
        w(f'core/blink/aside/{least}', [f'# 지금 있는 쪽으로, 카메라의 줄에서 적어도 {least}도 비켜선다. 바로 그 줄(±3도)에 있었으면 아무 쪽으로나', iff('#bkA', '-3..3', f'execute store result score #bkA {OBJ} run random value 0..1'),
                                        iff('#bkA', f'1..{least - 1}', sset('#bkA', least)), iff('#bkA', f'{1 - least}..0', sset('#bkA', -least))])
    for k, (d, angs) in SPOTS.items():
        if angs[0] == 'ring':
            s = api3.CLOCK3['stand'][1]
            w(f'core/blink/to/{k}', [f'# 자리 {k}: 시계의 앞 제자리, 가운데에서 {num(d)}칸. 카메라가 보던 쪽에서 {s}도 비켜선 데부터 돌아가며 설 수 있는 첫 자리: 한 발이 그녀와 플레이어의 사이로 들어오지 않게. 1 = 찾았다',
                                     *[f'execute at {RING} rotated ~{a} 0 positioned ^ ^ ^{num(d)} {take}' for a in (s, -s, 40, -40, 65, -65, 90, -90, 120, -120, 150, -150, 180)],
                                     f'execute at {RING} facing entity {ARENA_M} feet rotated ~ 0 positioned ^ ^ ^{num(d)} run return run {fn("core/blink/take")}', 'return fail'])
            continue
        rings = [f'execute at {MARK} if function {NS}{ring(x)} run return 1' for x in (d, *ELSE.get(k, ()))]
        if angs[0] == 'her':
            lim, least = angs[1], LEAST.get(k, 0)
            aside = [iff('#bkI', 0, fn(f'core/blink/aside/{least}')), iff('#bkI', 1, iff('#bkA', f'..{least - 1}', sset('#bkA', least))), iff('#bkI', 2, sset('#bkA', 0)), iff('#bkI', 3, iff('#bkA', f'{1 - least}..', sset('#bkA', -least)))] if least else []
            w(f'core/blink/to/{k}', [f'# 자리 {k}: 아바타에서 {num(d)}칸, 지금 있는 쪽을 화면의 ±{lim}도 안으로 당긴 각도' + (f'. #bkI: 0 이면 적어도 {least}도 비켜서고, 1 이면 화면의 오른쪽으로 그만큼, 2 이면 카메라의 줄에, 3 이면 화면의 왼쪽으로 그만큼' if least else '') + '. 1 = 찾았다',
                                     iff('#bkA', f'{lim + 1}..', sset('#bkA', lim)), iff('#bkA', f'..{-lim - 1}', sset('#bkA', -lim)), *aside, fn('core/blink/base'),
                                     *rings, 'return fail'])
            continue
        side = k == 'side'                  # 화면의 오른쪽(+)에 있었으면 둘째 각도(왼쪽)부터
        w(f'core/blink/to/{k}', [
            f'# 자리 {k}: 아바타에서 {num(d)}칸, 화면의 {" · ".join(map(str, angs))}도 가운데 ' + ('지금 있는 쪽의 반대편부터' if side else '#bkI 번째부터') + '. 1 = 찾았다',
            *([sset('#bkI', 0), iff('#bkA', '0..', sset('#bkI', 1))] if side else []), *[iff('#bkI', i, sset('#bkA', a)) for i, a in enumerate(angs)], fn('core/blink/base'),
            f'execute at {MARK} positioned ^ ^ ^{num(d)} {take}',
            *[f'execute unless score #bkI {OBJ} matches {i} at {MARK} rotated as {PLAYER} rotated ~{a} 0 positioned ^ ^ ^{num(d)} {take}' for i, a in enumerate(angs)],
            *rings, 'return fail'])
