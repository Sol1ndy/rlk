"""3페이즈에서 다음에 무엇을 할지: 쉬는 동안의 걸음, 패턴 고르기, 시작할 자리로 순간이동, 물러나는 순간이동, 욕심의 대답, 시험 번호. 걸음과 길은 1페이즈(ai.py)와 같다.

처음 다섯은 api3.FIRST3 의 차례다(#sq). 그 뒤로는 무게(api3.WEIGHTS3)로 고른다: 방금 쓴 것(#lf)은 빼고, 멀리서 쏘는 것들(api3.RANGED3)은 잇달아 나오지 않는다. 봉인이 풀린 뒤(#sld 1, 35 % 아래)에는 #sq 가 10 부터 다시 세어 처음 둘이 api3.AFTER3 이고,
그 뒤로 pass 는 pass7, hide 는 hide2 가 된다. 바닥에 닿았으면(#due) 도는 것이 끝난 다음 틱에 봉인이 풀리는 장면이나 마지막 시계가 먼저다.
#nx = 고른 패턴의 번호, #fs 1 = 시작할 때 차례가 하나 나아간다.
"""
from . import ally, api, api3, blink, p2, p3
from .ai import OUT_FROM, STILL, walking
from .lib import OBJ, CM, NEW_DIST, REST_NEW, TURN, sset, add, sop, fn, iff, ret, play3, volt_ticks
from .p3 import FIGHT, TID, TURN6
from .react import cid, tail

FIVE = dict(out=blink.FIVE, into=blink.FIVE)
FIRST = len(api3.FIRST3)
BROKEN = 10                          # #sq: 봉인이 풀렸다(seal/begin). 여기부터 api3.AFTER3 의 차례다
TIDS = {k: [TID[x] for f in ((k, 'hide2') if k == 'hide' else (k,)) for x in api3.FAMILY3.get(f, (f,))] for k in (*api3.WEIGHTS3, 'catch')}          # 고를 때 하나로 세는 것끼리


def build(W):
    w = W.w
    resting(w)
    walking(w, 'ai3', 'p3_', play3)
    going(w)
    picking(w)
    starting(w)
    leaving(w)
    greed(w)
    tests(w)


def resting(w):
    w('ai3/rest_new', [f'# 패턴 뒤의 쉼을 시작한다(@s = 몸): {api3.REST3[0]} ~ {api3.REST3[1]}틱', f'execute store result score #rec {OBJ} run random value {api3.REST3[0]}..{api3.REST3[1]}', sset('#stg', 0), sset('#mv', REST_NEW)])
    w('ai3/rest', [
        '# 패턴도 빈틈도 아닌 틱(@s = 몸): 순간이동 중이면 그 일을, 아니면 클립의 나머지(#stg)를 마저 보고, 걷고, 쉼이 끝나면 다음 패턴으로 간다. 바닥에 닿았으면 클립이나 쉼 가운데 먼저 끝나는 때에 바로 이어 간다', ret('#bk', '1..', fn('ai3/blink')),
        *[iff(k, '1..', add(k, -1)) for k in ('#rec', '#stg')], *[f'execute if score #due {OBJ} matches 1.. if score {k} {OBJ} matches ..0 run return run {fn("ai3/due")}' for k in ('#stg', '#rec')], ret('#lock', 1, fn('ai3/still')), ret('#rec', '..0', fn('ai3/go')),
        ret('#stg', '1..', fn('ai3/tail')), fn('ai3/walk')])
    w('ai3/due', ['# 체력이 바닥에 닿은 뒤의 첫 빈 틱(@s = 몸): 35 % 의 봉인이 풀리는 장면, 10 % 의 마지막 시계', ret('#due', 2, fn('clock/start')), fn('seal/start')])
    w('ai3/still', ['# 시험의 멈춤(@s = 몸): 서서 플레이어를 본다', ret('#stg', '1..', fn('ai3/tail')), TURN, f'execute unless score #mv {OBJ} matches {STILL} run {fn(f"ai3/m/{STILL}")}'])
    w('ai3/tail', ['# 클립의 나머지를 보는 틱(@s = 몸). 내려앉거나 처음의 손들이 떨어지는 동안에는 눈이 플레이어를 떠나지 않는다', iff('#ok', cid('p3_arrive'), TURN), iff('#ok', cid('p3_ready'), TURN6), fn('p3/opn/on')])
    w('ai3/blink', ['# 순간이동하는 틱(@s = 몸): 번개가 꽂히는 틱에 기다리던 것을 시작한다', ret('#bk', 1 + api.BLINK_LEAD, fn('ai3/land')), iff('#stg', '1..', add('#stg', -1)), iff('#stg', '1..', fn('p3/opn/on'))])
    w('ai3/land', [
        '# 기다리던 패턴(#nx)이 있으면 시작하고, 없으면 내려앉는다(@s = 몸). 시계에서는 소용돌이들이 열리거나 다음 바퀴다. 바닥에 닿았으면 기다리던 것은 버린다', iff('#due', 0, f'execute if score #nx {OBJ} matches 1.. run return run {fn("ai3/start")}'),
        ret('#ph', p3.CLOCK, fn('clock/land')), *tail('p3_arrive'), sset('#mv', REST_NEW), play3('p3_arrive'), volt_ticks('p3_arrive').get(0)])


# ------------------------------------------------------------------------------------------------------------- 시작할 자리로
def going(w):
    to = {p.tid: (p.pre, p.rng) for p in api3.PATTERNS3 if p.pre}
    span = lambda r: f'{CM(r[0]) if r[0] else ""}..{CM(r[1])}'      # noqa: E731
    w('ai3/go', [
        '# 쉼이 끝났다(@s = 몸): 다음 패턴을 고르고, 시작할 수 있는 거리면 바로, 아니면 그 자리로 순간이동하면서 시작한다', fn('core/dist'), iff('#nx', '..0', fn('ai3/pick')),
        *[f'execute if score #nx {OBJ} matches {a}{f"..{b}" if b > a else ""} unless score #d {OBJ} matches {span(rng)} run return run {fn(f"ai3/to/{name}")}' for a, b, (name, rng) in p2.runs(to)], fn('ai3/start')])
    for name in dict.fromkeys(n for n, _ in to.values()):
        w(f'ai3/to/{name}', [f'# 고른 패턴을 시작할 자리({name})로 순간이동한다(@s = 몸): ai3/blink 가 번개가 꽂히는 틱에 시작한다', sset('#stg', 0), *blink.go(name, **FIVE)])


def picking(w):
    keys, once = list(api3.WEIGHTS3), api3.FAMILY3
    nx = lambda k: fn(f'ai3/{k}') if k in once else sset('#nx', TID[k])      # noqa: E731
    again = p2.runs(dict.fromkeys((t for k in keys for t in TIDS[k]), 0))
    w('ai3/pick', [
        '# 다음 패턴을 고른다(#nx; @s = 몸): 시험의 되풀이, 첫 차례(봉인이 풀린 뒤에는 그 처음 둘), 그 뒤로는 무게', sset('#fs', 0), *[f'execute if score #mbLock mb matches {a if a == b else f"{a}..{b}"} run return run {sop("#nx", "=", "#mbLock", "mb")}' for a, b, _ in again],
        ret('#sq', f'..{FIRST - 1}', fn('ai3/first')), ret('#sq', f'{BROKEN}..{BROKEN + len(api3.AFTER3) - 1}', fn('ai3/after')), fn('ai3/weigh')])
    w('ai3/after', ['# 봉인이 풀린 뒤의 처음 둘', sset('#fs', 1), *[iff('#sq', BROKEN + i, nx(k)) for i, k in enumerate(api3.AFTER3)]])
    w('ai3/first', ['# 처음 다섯의 차례. 시작할 때(ai3/start) 하나 나아간다', sset('#fs', 1), *[iff('#sq', i, nx(k)) for i, k in enumerate(api3.FIRST3)]])
    shots = [t for k in api3.RANGED3 for t in TIDS[k]]
    ban = lambda ts, k: [iff('#lf', a if a == b else f'{a}..{b}', sset(f'#w_{k}', 0)) for a, b, _ in p2.runs(dict.fromkeys(ts, 0))]      # noqa: E731
    w('ai3/weigh', [
        f'# 무게로 고른다: 방금 쓴 것은 빼고, 방금 것이 멀리서 쏘는 것({" · ".join(api3.RANGED3)})이면 그것들을 다 뺀다', *[sset(f'#w_{k}', api3.WEIGHTS3[k][0]) for k in keys],
        *[iff('#sld', 1, sset(f'#w_{k}', b)) for k, (a, b) in api3.WEIGHTS3.items() if a != b], *[x for k in keys for x in ban(shots if k in api3.RANGED3 else TIDS[k], k)],
        sset('#sum', 0), *[sop('#sum', '+=', f'#w_{k}') for k in keys], f'execute store result score #r {OBJ} run random value 0..9999', sop('#r', '%=', '#sum'), *[c for k in keys for c in (sop('#r', '-=', f'#w_{k}'), iff('#r', '..-1', f'return run {nx(k)}'))]])
    w('ai3/pass', ['# 다섯 손으로 다섯 번. 35 % 아래에서는 일곱 번', sset('#nx', TID['pass']), iff('#sld', 1, sset('#nx', TID['pass7']))])
    w('ai3/gate', ['# 소용돌이로 던진 칼: 오른쪽부터와 왼쪽부터 가운데 하나', f'execute store result score #t {OBJ} run random value 1..{len(once["gate"])}', *[iff('#t', i, sset('#nx', TID[k])) for i, k in enumerate(once['gate'], 1)]])
    w('ai3/hide', [
        '# 엇박: 싸움에서 처음은 언제나 둘째(b), 그 뒤로는 셋 가운데 방금 것(#hdl)을 뺀 둘에서 하나. 35 % 아래에서는 두 번 벤다', sset('#t', 2), f'execute if score #hdn {OBJ} matches 1.. store result score #t {OBJ} run random value 1..2', iff('#hdn', '1..', sop('#t', '+=', '#hdl')),
        iff('#t', '4..', add('#t', -3)), *[iff('#t', i, sset('#nx', TID[k])) for i, k in enumerate(once['hide'], 1)], *[iff('#sld', 1, iff('#t', i, sset('#nx', TID[k]))) for i, k in enumerate(once['hide2'], 1)]])


def starting(w):
    w('ai3/start', [
        '# 고른 패턴(#nx)을 시작한다(@s = 몸, #pt 0): 같은 틱의 rig3/tick 이 클립의 0틱을 보인다', iff('#fs', 1, add('#sq')), sset('#fs', 0), sop('#pat', '=', '#nx'), sop('#last', '=', '#nx'),
        *[sset(k, 0) for k in ('#nx', '#rec', '#stg', '#opn', '#pt', '#n', '#pf', '#nt', '#left')], sset('#mv', REST_NEW), sset('#res', -1), fn('p3/volts_off'), fn('core/ev0'), *[ret('#pat', t, fn(f'core/start/p3_{k}')) for k, t in TID.items()], sset('#pat', 0)])
    weighed = {t for k in api3.WEIGHTS3 for t in TIDS[k]}
    turn = {k: i for f in ('hide', 'hide2') for i, k in enumerate(api3.FAMILY3[f], 1)}
    for p in api3.PATTERNS3:
        w(f'core/start/p3_{p.key}', [
            f'# 패턴 {p.tid} {p.name}(@s = 몸): {p.clip} 을 튼다', sset('#lf', p.tid) if p.tid in weighed else '', [add('#hdn'), sset('#hdl', turn[p.key])] if p.key in turn else '', play3(p.clip), fn(f'p/p3_{p.key}/start')])


# ------------------------------------------------------------------------------------------------------------- 물러나기
def leaving(w):
    w('ai3/leave', [
        '# 패턴이 끝났거나 빈틈이 끝난 틱(@s = 몸): 번개로 물러날지 정한다. 바로 앞에 물러났으면, 싸움의 첫 패턴 뒤면, 바닥에 닿았으면, 이미 멀면 물러나지 않는다', ret('#ow', 1, sset('#ow', 0)), iff('#lock', 1, 'return 0'), iff('#sq', '..1', 'return 0'), iff('#due', '1..', 'return 0'),
        fn('core/dist'), iff('#d', f'{CM(OUT_FROM) + 1}..', 'return 0'), f'execute store result score #r {OBJ} run random value 1..100', *[iff('#last', t, add('#r', -c)) for k, c in api3.OUT_CHANCE3.items() if c for t in TIDS[k]],
        '# 뽑은 수에서 그 패턴의 확률(%)을 뺐다: 0 이하면 물러난다. 확률이 없는 패턴에서는 1 이상 그대로다', iff('#r', '..0', fn('ai3/out'))])
    w('ai3/out', [f'# 번개로 물러난다(@s = 몸): 몸이 보인 뒤 {api.REST_OUT[0]} ~ {api.REST_OUT[1]}틱이면 다음 패턴이다', sset('#ow', 1), sset('#nx', 0), sset('#stg', 0), f'execute store result score #rec {OBJ} run random value {api.REST_OUT[0]}..{api.REST_OUT[1]}', *blink.go('mid', **FIVE)])


# ------------------------------------------------------------------------------------------------------------- 욕심의 대답
def greed(w):
    w('ai3/greed', [
        '# 콤보의 넷째 타가 들어왔다(p3/hit, @s = 몸): 쉬거나 걷는 동안이면 빈손을 편다. 이 타는 그대로 들어가고, 같은 틱의 p3/state 가 시작한다', *[iff(k, '1..', 'return 0') for k in ('#pat', '#opn', '#bk', '#gr3', '#lock', '#rdy', '#due')],
        '# 비틀거리거나 움찔하는 동안에는 펴지 못한다', *[f'execute if score #stg {OBJ} matches 1.. if score #ok {OBJ} matches {cid(c)} run return 0' for c in ('p3_stagger', 'p3_flinch')],
        f'execute store result score #r {OBJ} run random value 1..100', iff('#r', f'..{api3.GREED3["chance"]}', sset('#tu', 2))])
    w('ai3/turn', ['# 칼 잡는 손이 바로 시작한다(@s = 몸)', sset('#tu', 0), sset('#gr3', api3.GREED3['cool']), sset('#fs', 0), sset('#nx', TID['catch']), fn('ai3/start')])


# ------------------------------------------------------------------------------------------------------------- 시험
def tests(w):
    four = min(t for t, say in p2.api2.TESTS2.items() if '북 0' in say) + 4
    down = lambda k: [sset('#t', api3.MARK[k]), fn('p3/level'), f'scoreboard players operation @s mhpC = #t2 {OBJ}']      # noqa: E731
    laps = [p.tid for p in api3.PATTERNS3 if p.win == 'lap']
    w('test/three', [
        '# 3페이즈의 시험(@s = 몸, #tst = api3.TESTS3 와 PATTERNS3 의 번호). 다른 페이즈에서 부르면 장면 없이 넘어온다. 장면이 도는 동안에는 듣지 않는다', *[iff('#ph', n, 'return 0') for n in (p2.ARMOR, p3.SEAL, p3.OVER, api.PH['death'])], ret('#tst', 80, fn('test/shed')), ret('#tst', 81, fn('test/third')),
        f'execute unless score #ph {OBJ} matches {FIGHT} run {fn("test/third")}', *[ret('#tst', t, fn(f'test/{k}')) for t, k in ((83, 'low'), (84, 'last'), (85, 'ally'), (TID['seal'], 'seal'))],
        *[iff('#tst', t, sset('#lap', i)) for i, t in enumerate(laps, 1)], ret('#tst', f'{laps[0]}..{laps[-1]}', fn('test/clock')), iff('#tst', 86, sset('#lap', 0)), ret('#tst', 86, fn('test/clock')),
        '# 등을 맞대고 하는 패턴에는 홍련이 있어야 한다', iff('#tst', TID['round'], iff('#sld', 0, fn('test/ally'))), fn('test/act')])
    w('test/shed', ['# 갑주가 벗겨지는 장면부터(@s = 몸): 마지막 북이 터진 것과 같다. 1 · 2페이즈에서', f'execute unless score #ph {OBJ} matches {api.PH["p1"]} unless score #ph {OBJ} matches {p2.FIGHT} run return 0', sset('#tst', four), fn('test/enter'), fn('test/tear')])
    calm = ['execute if score @s grgT matches 1.. run function rlk:bal/grog/end', iff('#kd', '1..', fn('core/kd/end')), fn('core/pat/cut')]
    w('test/third', ['# 장면 없이 3페이즈의 처음으로(@s = 몸). 이미 3페이즈면 처음부터 다시', *calm, fn('p2/still'), fn('p3/alone')])
    fresh = ['execute if score @s grgT matches 1.. run return 0', iff('#kd', '1..', 'return 0'), fn('core/pat/cut'), *[sset(k, 0) for k in ('#rdy', '#opn', '#stg', '#rec', '#nx', '#fs', '#due')], NEW_DIST]
    w('test/low', ['# 체력을 35 % 로(@s = 몸): 봉인이 풀리기 전으로. 하던 것이 끝난 다음 틱에 장면 j 가 시작된다', fn('ally/off'), sset('#sld', 0), sset('#due', 0), sset('#sq', FIRST), fn('p3/floor'), *down('seal'), 'scoreboard players set #mbFloorHit mb 1'])
    w('test/seal', ['# 봉인이 풀린 뒤의 한 번(@s = 몸): 장면 없이', *calm, *fresh[3:], sset('#sld', 0), *down('seal'), sset('#ph', p3.SEAL), fn('seal/alone')])
    w('test/ally', ['# 봉인이 풀린 바로 뒤(@s = 몸): 장면도 그 뒤의 한 번도 없이 홍련과 함께', *calm, *fresh[3:], sset('#sld', 1), sset('#sq', BROKEN), *down('seal'), fn('p3/floor'), 'scoreboard players set #mbFloorHit mb 0', fn('ally/spawn'), sset('#rec', api3.REST3[1]), sset('#mv', REST_NEW)])
    w('test/clock', ['# 마지막 10 % 의 시계(@s = 몸, #lap = 이 바퀴부터, 0 = 처음부터)', *calm, *fresh[3:], sset('#sld', 1), *down('clock'), 'scoreboard players set #mbFloorHit mb 0', f'execute unless entity {ally.AL} run {fn("ally/spawn")}', fn('clock/start')])
    w('test/last', ['# 싸움의 끝으로(@s = 몸): 시계의 셋째 빈틈이 끝난 것과 같다. 장면 h 가 시작된다', *calm, sset('#sld', 1), sset('#ph', p3.CLOCK), sset('#lap', 3), fn('p3/floor'), 'scoreboard players operation @s mhpC = #mbFloor mb', fn('end/start')])
    w('test/act', ['# 패턴 #tst 를 지금 시작한다(@s = 몸). 시작할 거리 밖이면 순간이동부터: 싸움에서와 같은 길이다', *fresh, sop('#nx', '=', '#tst'), fn('ai3/go')])
    w('test/blink3', ['# 순간이동(@s = 몸): 가까이 있으면 물러나고, 멀리 있으면 앞으로 온다', *fresh, fn('core/dist'), iff('#d', '..500', f'return run {fn("ai3/out")}'), sset('#rec', api3.REST3[0]), *blink.go('front', **FIVE)])
