"""2페이즈에서 다음에 무엇을 할지: 쉬는 동안의 움직임, 차례, 시작할 자리로 순간이동, 시험 번호.

차례(api2.ORDER2)는 사이 패턴과 북이 번갈아 온다. #fo = 다음 것. 북을 찢지 못했으면 사이 패턴 하나를 무게(WEIGHTS2)로 골라 지난 뒤 같은 북이 다시 오고, 때려서 먼저 찢었으면 그 북의 마디는 오지 않는다:
북이 터지는 틱에 #fo = 2 x #dk 이므로(drum/burst) #fo - 2 x #dk 는 0 = 사이 패턴 차례, 1 = 북 차례, 2 = 북이 살아남았다.
#nx = 고른 패턴의 번호. START_MAX 보다 멀면 갑주째 순간이동해 와서 시작한다: 번개가 꽂히는 틱(BLINK_LEAD)이 패턴의 0틱이다.
"""
from . import api, api2, blink, drum, p2
from .ai import LEFT, RIGHT, STILL, around
from .lib import OBJ, CM, AT, BODY, BEAT_OFF, NEW_DIST, REST_NEW, L, sset, add, sop, fn, iff, ret, num, rig2, play2, snd2, sunk
from .p2 import FIGHT, FRESH, TURN2
from .react import cid

SIDE = 0.12                                          # 쉬는 동안 플레이어의 둘레를 도는 빠르기(칸/틱)
AROUND = dict(beside_=10, wide=20, over=5, back_to=16, lost=35)          # 도는 각도(도, 카메라의 줄에서): 갑주가 커서 이만큼만 비켜서도 아바타에 가리지 않는다
MOVING = 8                                           # 이보다 빨리 미끄러지면(1/100칸/틱) 기우는 클립을 튼다
HUM = 5                                              # 쉼이 이만큼 남았을 때 남은 북이 낮게 운다
FILL = tuple(api2.WEIGHTS2)
FAR = [f'{a}..{b}' if a < b else f'{a}' for a, b, _ in p2.runs({p.tid: 1 for p in api2.PATTERNS2 if p.pre})]          # 앞(front2)에서 시작하는 패턴의 번호


def build(W):
    resting(W.w)
    picking(W.w)
    starting(W.w)
    tests(W.w)


def resting(w):
    w('ai2/rest', [
        '# 패턴도 빈틈도 아닌 틱(@s = 몸): 순간이동해 오는 중이면 그 일을, 아니면 클립의 나머지(#stg)를 마저 보고, 쉼이 끝나면 다음 패턴으로 간다', ret('#bk', '1..', fn('ai2/blink')),
        iff('#rec', '1..', add('#rec', -1)), iff('#stg', '1..', add('#stg', -1)), iff('#rec', HUM, snd2('hum', sunk(drum.TOP))), ret('#lock', 1, fn('ai2/still')),
        iff('#rec', '..0', f'return run {fn("ai2/go")}'), ret('#stg', '1..', fn('p2/opn/on')), fn('ai2/walk')])
    w('ai2/blink', ['# 순간이동해 오는 틱(@s = 몸): 번개가 꽂히는 틱에 기다리던 패턴을 시작한다', iff('#bk', 1 + api.BLINK_LEAD, iff('#nx', '1..', fn('ai2/start')))])
    w('ai2/still', ['# 시험의 멈춤(@s = 몸): 떠서 플레이어를 본다', ret('#stg', '1..', fn('p2/opn/on')), TURN2, fn('p2/glide/hold'), fn('ai2/lean')])
    w('ai2/walk', [f'# 쉬는 동안의 움직임(@s = 몸): {num(api2.NEAR)} ~ {num(api2.FAR)}칸을 지키고, 그 안에서는 플레이어의 둘레를 천천히 돈다', TURN2, fn('p2/glide/keep'), fn('ai2/lean'),
                   f'execute unless score #gv {OBJ} matches 0 run return 0', ret('#mv', REST_NEW, fn('ai2/side')), fn('ai2/round')])
    w('ai2/lean', ['# 미끄러지는 쪽으로 기우는 클립(@s = 몸). 이미 돌고 있으면 그대로', *[
        f'execute if score #gv {OBJ} matches {r} unless score @s {api.RIG_OBJ}C matches {cid(c)} run {play2(c)}' for r, c in ((f'{MOVING}..', 'p2_fwd'), (f'..{-MOVING}', 'p2_back'), (f'{1 - MOVING}..{MOVING - 1}', 'p2_idle'))]])
    around(w, 'ai2', **AROUND)
    for i, x, say in ((STILL, 0, '선다'), (LEFT, SIDE, '제 왼쪽으로(화면의 오른쪽)'), (RIGHT, -SIDE, '제 오른쪽으로(화면의 왼쪽)')):
        w(f'ai2/m/{i}', [f'# 둘레를 도는 걸음을 바꾼다(@s = 몸): {say}', sset('#mv', i)])
        if x:
            w(f'ai2/f/{i}', [f'# {say} 미끄러지는 한 틱(@s = 몸)', f'execute {AT} positioned ^{num(x)} ^ ^ if function rlk:mboss/mv/ok run tp @s ~ ~ ~'])


def picking(w):
    tid = {k: p.tid for k, p in api2.PAT2.items()}
    lo, hi = min(tid.values()), max(tid.values())
    w('ai2/go', [
        f'# 쉼이 끝났다(@s = 몸): 다음 패턴을 고르고, {num(api2.START_MAX)}칸 안이면 바로, 더 멀면 순간이동해 와서 시작한다', fn('core/dist'), iff('#nx', '..0', fn('ai2/pick')),
        *[f'execute if score #d {OBJ} matches {CM(api2.START_MAX) + 1}.. if score #nx {OBJ} matches {r} run return run {fn("ai2/near")}' for r in FAR], fn('ai2/start')])
    w('ai2/near', ['# 고른 패턴을 시작할 자리로 순간이동한다(@s = 몸): ai2/blink 가 번개가 꽂히는 틱에 시작한다', sset('#stg', 0), sset('#gv', 0), *blink.go('front2', out=blink.ARMOR, into=blink.ARMOR)])
    w('ai2/pick', [
        '# 다음 패턴을 고른다(#nx; @s = 몸). #fs = 시작할 때 #fo 를 어떻게 하는가: 1 = 하나 나아간다, 2 = 같은 북 앞으로 되돌린다, 0 = 그대로(시험)', sset('#fs', 0),
        f'execute if score #mbLock mb matches {lo}..{hi} run return run {sop("#nx", "=", "#mbLock", "mb")}', sop('#t', '=', '#fo'), sop('#t', '-=', '#dk'), sop('#t', '-=', '#dk'), ret('#t', '..1', fn('ai2/next')), sset('#fs', 2), fn('ai2/weigh')])
    w('ai2/next', ['# 처음의 차례에서 다음 것. 그 사이 패턴이 방금 쓴 것이면(살아남은 북 앞에 골랐는데 거기서 북이 찢어졌다) 다른 것을 고른다', sset('#fs', 1), *[iff('#fo', i, sset('#nx', tid[k])) for i, k in enumerate(api2.ORDER2)],
                  f'execute if score #nx {OBJ} = #lf {OBJ} run {fn("ai2/weigh")}'])
    w('ai2/weigh', [
        '# 살아남은 북의 앞에 올 사이 패턴을 무게로 고른다: 방금 쓴 것(#lf)은 뺀다', *[sset(f'#w_{k}', v) for k, v in api2.WEIGHTS2.items()], *[iff('#lf', tid[k], sset(f'#w_{k}', 0)) for k in FILL], sset('#sum', 0), *[sop('#sum', '+=', f'#w_{k}') for k in FILL],
        f'execute store result score #r {OBJ} run random value 0..9999', sop('#r', '%=', '#sum'), *[c for k in FILL for c in (sop('#r', '-=', f'#w_{k}'), iff('#r', '..-1', f'return run {sset("#nx", tid[k])}'))]])


def starting(w):
    w('ai2/start', [
        '# 고른 패턴(#nx)을 시작한다(@s = 몸, #pt 0): 같은 틱의 rig2/tick 이 클립의 0틱을 보인다', iff('#fs', 1, add('#fo')), iff('#fs', 2, add('#fo', -1)), sset('#fs', 0), sop('#pat', '=', '#nx'),
        *[sset(k, 0) for k in ('#nx', '#rec', '#stg', '#opn', '#pt', '#n', '#pf', '#nt', '#left')], sset('#mv', REST_NEW), sset('#res', -1), fn('core/ev0'), *[ret('#pat', p.tid, fn(f'core/start/{p.key}')) for p in api2.PATTERNS2], sset('#pat', 0)])
    for p in api2.PATTERNS2:
        w(f'core/start/{p.key}', [
            f'# 패턴 {p.tid} {p.name}(@s = 몸): {p.clip} 을 튼다', add('#dtr') if p.key in api2.DRUMS else sset('#lf', p.tid),
            '# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다' if p.tempo else None, BEAT_OFF if p.tempo else None, play2(p.clip), fn(f'p/{p.key}/start')])


# ------------------------------------------------------------------------------------------------------------- 시험
def tests(w):
    first, n = min(t for t, say in api2.TESTS2.items() if '북 0' in say), len(api2.DRUMS)
    d0 = api2.PAT2[api2.DRUMS[0]].tid
    w('test/two', [
        '# 2페이즈의 시험(@s = 몸, #tst = api2.TESTS2 와 PATTERNS2 의 번호). 1페이즈에서 부르면 장면 없이 넘어온다', iff('#tst', 70, f'return run {fn("test/scene")}'), iff('#tst', f'{first}..{first + n - 1}', f'return run {fn("test/enter")}'),
        iff('#ph', api.PH['p1'], fn('test/first')), f'execute unless score #ph {OBJ} matches {FIGHT} run return 0', iff('#tst', 79, f'return run {fn("test/tear")}'), iff('#tst', 69, f'return run {fn("test/reel")}'), fn('test/play')])
    w('test/scene', ['# 갑주를 입는 장면부터(@s = 몸): 1페이즈에서만. 체력이 바닥에 닿은 것과 같다', iff('#ph', api.PH['p1'], fn('test/floor'))])
    w('test/first', ['# 찢어진 북 0 으로', sop('#t5', '=', '#tst'), sset('#tst', first), fn('test/enter'), sop('#tst', '=', '#t5')])
    w('test/enter', [
        f'# 장면 없이 2페이즈로(@s = 몸): 찢어진 북의 수 = #tst - {first}. 이미 2페이즈면 그 북부터 다시', f'execute unless score #ph {OBJ} matches {api.PH["p1"]} unless score #ph {OBJ} matches {FIGHT} run return 0',
        'execute if score @s grgT matches 1.. run function rlk:bal/grog/end', iff('#kd', '1..', fn('core/kd/end')), fn('core/pat/cut'), f'scoreboard players operation @s mhpC = #floor {OBJ}', sset('#kd', 0), sset('#skd', 0),
        sop('#dk', '=', '#tst'), add('#dk', -first), sop('#fo', '=', '#dk'), sop('#fo', '+=', '#dk'), sset('#ph', p2.ARMOR), fn('p2/alone')])
    w('test/tear', ['# 지금 북을 찢는다(@s = 몸). 고리가 도는 동안에는 걸려 있는 북이 없다', iff('#dst', 5, 'return 0'), add('#chf', api2.DRUM), fn('drum/chips')])
    w('test/reel', ['# 스킬에 맞은 것과 같다(@s = 몸)', sset('#skc', 1), fn('p2/skill')])
    w('test/play', [
        '# 패턴 #tst 를 지금 시작한다(@s = 몸). 북의 마디면 그 북이 칠 차례여야 한다: 아니면 거기까지 찢어진 것으로 하고 셈을 처음으로', fn('p2/halt'), sset('#fs', 0), NEW_DIST, sop('#t5', '=', '#tst'), add('#t5', -d0),
        iff('#t5', f'0..{n - 1}', f'execute unless score #t5 {OBJ} = #dk {OBJ} run {fn("test/drum")}'), sop('#nx', '=', '#tst'), fn('ai2/go')])
    w('test/drum', ['# 찢어진 북 #t5 개로(@s = 몸)', sop('#tst', '=', '#t5'), add('#tst', first), fn('test/enter'), sop('#tst', '=', '#t5'), add('#tst', d0)])
