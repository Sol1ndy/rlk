"""소용돌이로 던진 칼(p3_gate_a · p3_gate_b): 큰 칼을 제 앞의 소용돌이로 던져 넣으면, 플레이어의 둘레에 열린 소용돌이에서 돌며 나와 그를 지나 맞은편의 소용돌이로 사라진다. 세 번 지나가고 나면 순간이동해 와서 그 칼을 받아 벤다. 자리는 api3.GATE3 이다.

나오는 소용돌이와 들어가는 소용돌이는 한 마커(플레이어의 앞 PASS 칸)의 양쪽이고, 겨눔이 잠길 때까지 함께 따라간다. 판정은 그의 발밑에 놓인다. 칼은 세 틱에 그 거리를 간다(p3/fly: 표식과 그림).
홍련이 곁에 있으면(#alG 1) 둘째와 셋째는 뒤에서 오고 그녀가 등 뒤에서 쳐 낸다: 그때는 판정도 별도 없고, 칼은 그녀의 칼에서 튕겨 온 데로 돌아간다. 없으면 셋 다 플레이어의 것이다.
"""
import math

from . import ally, api, api3, blink, p1, p3
from .lib import AVATAR, CLIPS, CY, OBJ, PB, PLAYER, fn, iff, gate, num, here, snd3, spot, sset
from .thrust import AHEAD, Vent, opens

G = api3.GATE3
KEEP = (7.0, 8.0, 5.5)                       # 던지기 앞에 맞추는 거리: 여기로, 이보다 멀면, 이보다 가까우면
TOUCH = 1.2                                  # 그녀의 칼이 받는 자리: 클립의 틀의 가운데에서
BACK = 0.5                                   # 튕겨 돌아가는 빠르기(칸/틱)
SMALL, WHOLE = 0.3, 3.36                     # 칼의 크기: 소용돌이의 면에서는 작고, 온 크기는 raiden_fx/p3.py 의 thrown 의 것이다
GROW = {-2: 1.3, -1: 2.6, 0: WHOLE, 1: 2.6, 2: SMALL}      # 타격에서 센 틱마다의 크기: 칼의 가운데가 원판에서 나온 만큼만 커진다. 더 크면 도는 칼의 끝이 원판의 뒤로 삐져나온다
HERS = {-2: 0.5, -1: 0.9, 0: 1.3, 1: 0.9, 2: SMALL}        # 홍련이 막는 것: 그녀의 칼에서 멎을 때에도 끝이 그녀의 몸에 닿지 않는다
LOOK = f'rotated as {PLAYER} rotated ~ 0'
PASS = 0.85                                  # 칼은 플레이어의 앞(카메라가 보는 쪽) 이만큼을 지난다: 몸을 뚫지 않고, 불티도 그의 칼이 있는 앞에서 튄다
PAST = f'at {AVATAR} positioned ~ {CY} ~ {LOOK} positioned ^ ^ ^{num(PASS)}'
LEFT = f'at {ally.TO} positioned ^{num(ally.SIDE - G["her_left"][0])} ^ ^{num(ally.BACK + G["her_left"][1])}'          # 그녀가 왼쪽에서 받는 것을 재는 자리
OWN_TAG = 'rlk_rd_go'
OWN = f'@e[type=minecraft:item_display,tag=rlk_rd_vx,tag={OWN_TAG}]'


def build(W):
    x, y, z = G['own']
    W.w('p/p3_gate/own', ['# 제 소용돌이가 걸음을 따라온다(@s = 몸)', f'execute {here(G["own"])} rotated ~{-round(math.degrees(math.atan2(x, z)))} 0 run tp {OWN} ~ ~ ~ ~ ~'])
    for key in ('gate_a', 'gate_b'):
        pattern(W, key)


def pattern(W, key):
    p, at = api3.PAT3[key], G['at'][key]
    pb, hits, ticks, e = PB(f'p3_{key}', W, p, api3.MOVES3[key]), api3.HITS3[key], api3.hit_ticks(key), CLIPS[p.clip][2]
    pb.gone = [(e['b1'], e['a1'])]
    pb.at(0, fn(f'ally/part/{key}'))
    p1.keep(W, pb.key, *KEEP)
    p1.stride(pb, *pb.moves[0], 'keep')
    p1.moves(pb, hits, ticks)
    p1.aim(pb, [(e['th'], 1), (ticks[3], hits[3].lock)])
    p3.charge(pb)
    throw(pb, e['th'])
    for i in (1, 2, 3):
        flight(pb, W, i, Vent(pb.key, f'h{i}', *at[f'h{i}'], G['y'], level=True, base=PAST), hits[i - 1], ticks[i - 1], e)
        if i == api3.ALLY3['take'][key][0]:
            pb.at(ticks[i - 1] - G['open'] - 1, fn('ally/again'))
        if i in api3.ALLY3['take'][key]:
            to = G['her'][key][f'h{i}']
            hers(pb, W, i, Vent(pb.key, f'g{i}', *to, G['y'], hers=True, level=True, base=LEFT if to[0] < 0 else None), ticks[i - 1])
    p3.strike(pb, W, 4, hits[3], ticks[3], api3.D3)
    p3.outcome(pb, ticks[3] + 1)
    way = api3.BLINKS3[p.clip]['b1']
    *go, off = blink.go(way, out=blink.FIVE, into=blink.FIVE)
    # 홍련이 곁에 있으면 그녀는 화면의 오른쪽으로 돌아온다: 라이덴은 설 수 있으면 왼쪽에 나타난다
    pb.at(e['b1'], go, iff('#alG', 1, f'execute at {AVATAR} positioned ~ {CY} ~ {LOOK} rotated ~-{blink.LEAST[way]} 0 positioned ^ ^ ^{num(blink.SPOTS[way][0])} if function rlk:mboss/mv/ok run {sset("#bkI", 3)}'), off)
    p3.handover(pb)
    p1.water(pb, ((e['th'], e['a1']),))
    pb.at(pb.len, f'kill {p3.PAT_M}', fn('p3/end'))
    pb.write()


def throw(pb, th):
    """제 앞의 소용돌이가 열리고, 칼이 손을 떠나 그 안으로 사라진다"""
    x, y, z = G['own']
    look = f'rotated ~{-round(math.degrees(math.atan2(x, z)))} 0'
    pb.at(G['first'], f'execute {here(G["own"])} {look} run {fn("fx/p3/vortex")} {{t:{G["gone"] + 1}}}', f'tag @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=!{OWN_TAG}] add {OWN_TAG}', snd3('vortex_open', G['own']))
    pb.rng(G['first'] + 1, th, fn('p/p3_gate/own'))
    grip = spot(pb.clip, th - 1, 'grip', (-0.4, 1.3, 0.9))
    dx, dy, dz = (b - a for a, b in zip(grip, G['own']))
    pb.at(th, p3.launch(f'{here(grip)} rotated ~{-round(math.degrees(math.atan2(dx, dz)))} {-round(math.degrees(math.atan2(dy, math.hypot(dx, dz))))}', fn('fx/p3/thrown')), snd3('throw', grip))
    pb.rng(th + 1, G['gone'] - 1, f'execute as {p3.FLYER} at @s run {fn("p3/fly")} {{d:{num(math.dist(grip, G["own"]) / (G["gone"] - th))}}}')
    pb.at(G['gone'] - 1, swell(SMALL))
    pb.at(G['gone'], *gone(), snd3('vortex_shut', G['own']))


def swell(k, first=False):
    """칼이 한 틱에 이 크기가 된다. first: 던져진 틱이라 아직 보이지 않는다"""
    return f'data merge entity {p3.SWORD[:-1]},limit=1] {{{"" if first else "start_interpolation:0,interpolation_duration:1,"}transformation:{{scale:[{k:g}f,{k:g}f,{k:g}f]}}}}'


def sizes(sub, t, table):
    for d, k in table.items():
        sub.at(t + d, swell(k))


def gone():
    return [f'kill {p3.FLYER}', f'kill {p3.SWORD}']


def flight(pb, W, i, v, h, t, e):
    """플레이어의 것 하나. 그녀가 막는 것이면(#alG 1) 열리지 않는다"""
    mine = (lambda *c: [iff('#alG', 0, x) for x in flat(c)]) if i > 1 else (lambda *c: flat(c))
    n, o, call = G['fly'], t - G['open'], lambda what: fn(f'p/{pb.key}/{what}/{v.ev}')
    sub = Mine(pb, mine)
    opens(sub, W, v, t)
    far = G['at'][pb.p.key][f'h{i}'][1]
    sub.at(t - G['exit'], [gate(v.back, c) for c in (f'{fn("fx/p3/vortex")} {{t:{G["exit"] + n}}}', fn('fx/snd/p3/vortex_open'))])
    sub.at(e[f's{i}'], [gate(f'{v.at} positioned ^ ^ ^{num(AHEAD)}', c) for c in (api.STAR, api.STAR_SND)])
    sub.at(t - n, p3.launch(v.at, fn('fx/p3/thrown')), swell(SMALL, True), gate(v.at, fn('fx/snd/p3/fly')))
    sizes(sub, t, GROW)
    sub.rng(t - n + 1, t + n - 1, f'execute as {p3.FLYER} at @s run {fn("p3/fly")} {{d:{num(far / n)}}}')
    sub.at(t, f'execute as {p3.SWORD} if data entity @s item{{count:3}} run scoreboard players add @s {OBJ} 1')          # 도는 것이 한 틱 기다린다: 퍼펙트로 막혀 세상이 멎는 동안 칼은 늘 화면을 가로질러 누워 있다
    feet = f'at {v.mark} {LOOK} positioned ^ ^ ^-{num(PASS)}'
    sub.at(t - 1, p1.lay(pb.key, h, where=feet))
    sub.at(t, [gate(f'{feet} positioned ~ ~{num(p1.ARC_TOP)} ~', c) for c in (api.snd('zap'), api.fx('arc', r=p1.ARC))])
    sub.before(t + 1, fn('core/ev'), iff('#res', '1..3', fn(f'p/{pb.key}/met/{i}')))
    p1.met(pb, W, i, 0, False, p3.STRUCK, f'at {v.mark} positioned ~ ~{num(G["y"])} ~')
    sub.at(t + n, gone())


def hers(pb, W, i, v, t):
    """그녀가 등 뒤에서 쳐 내는 것"""
    sub, n = Mine(pb, lambda *c: [iff('#alG', 1, x) for x in flat(c)]), G['fly']
    opens(pb, W, v, t)
    far = G['her'][pb.p.key][f'h{i}'][1]
    sub.at(t - n, p3.launch(v.at, fn('fx/p3/thrown')), swell(SMALL, True), gate(v.at, fn('fx/snd/p3/fly')))
    sizes(sub, t, HERS)
    sub.rng(t - n + 1, t, f'execute as {p3.FLYER} at @s run {fn("p3/fly")} {{d:{num((far - TOUCH) / n)}}}')
    sub.at(t, [f'execute at {p3.FLYER} run {c}' for c in (fn('fx/p3/ally_block'), fn('fx/snd/p3/ally_block'))])
    sub.rng(t + 1, t + n - 1, f'execute as {p3.FLYER} at @s run {fn("p3/fly")} {{d:-{num(BACK)}}}')
    sub.at(t + n, gone())


def flat(c):
    out = []
    for x in c:
        out += flat(x) if isinstance(x, (list, tuple)) else [x]
    return [x for x in out if x]


class Mine:
    """줄마다 조건을 붙이는 PB"""

    def __init__(self, pb, cond):
        self.pb, self.cond, self.key = pb, cond, pb.key

    def at(self, t, *c):
        self.pb.at(t, self.cond(*c))

    def before(self, t, *c):
        self.pb.before(t, self.cond(*c))

    def rng(self, a, b, c):
        for x in self.cond(c):
            self.pb.rng(a, b, x)
