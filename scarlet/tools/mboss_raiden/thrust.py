"""소용돌이의 창(리그의 arm/t1 ~ t3, 홍련이 막는 것은 t1s ~ t3s)과, 그것으로 하는 패턴 `등을 맞대고`(p3_round). 자리와 틱은 api3 의 ROUND3 · THRUST3 와 클립의 이벤트다. 시계의 창은 자리가 정해져 있어 clock.py 가 따로 부른다.

창 하나: 타격의 12틱 앞에 소용돌이가 열리고, 8틱 앞에 창이 나오기 시작하고, 2틱 앞에 소리가 난다. 플레이어의 것은 겨눔이 잠길 때(5틱 앞)까지 마커와 함께 플레이어를 따라가고, 그의 앞에 별이 뜬다.
홍련의 것은 그녀가 막을 자리에서 잰 곳에 서고(따라가지 않는다), 그녀의 칼에서 멎는다: 판정도 별도 없다. 그녀가 막을 수 없으면(#alG 0) 열리지도 않는다.
"""
import math

from . import ally, api, api3, p1, p3
from .lib import CY, AVATAR, PLAYER, CLIPS, PB, TURN, fn, iff, gate, num, here, rig3
from .rift import CHEST, OUTSIDE, ROOT, SHOW, VORTEX

S, OPEN, LOCK = api3.THRUST3, api3.ROUND3['open'], api3.ROUND3['lock']
OWN = api3.RIFT3['own']
AHEAD = 0.7                                  # 별은 소용돌이의 앞 이만큼에 뜬다: 돌아가는 원판이 별을 자르지 않게
EDGEWISE = 38                                # 홍련의 왼쪽 소용돌이를 카메라 쪽으로 돌리는 각도(던진 칼의 것)
AFTER = 8                                    # 제 소용돌이는 그 손의 마지막 창 뒤로 이만큼 더 열려 있다: 팔이 돌아올 때까지


class Vent:
    """소용돌이 하나: 마커(플레이어의 발밑, 홍련의 것은 그녀의 클립의 틀)와 마커에서 본 자리."""

    def __init__(self, key, ev, angle, far, high, hers=False, level=False, base=None):
        self.key, self.ev, self.angle, self.hers, self.tag = key, ev, angle, hers, f'rlk_rd_tv_{ev}'
        self.base = base or (ally.FRAME if hers else f'at {AVATAR} positioned ~ {CY} ~')          # 마커가 서는 자리
        self.mark = f'@e[type=minecraft:marker,tag={self.tag},limit=1]'
        self.out = f'positioned ^ ^ ^{num(far)}'
        self.turn = f' rotated ~-{EDGEWISE} ~' if hers and level and angle < 0 else ''          # 그림만 돌린다: 칼이 나오는 쪽 그대로면 이 원판은 화면에서 옆으로 선 줄이 된다
        self.at = f'at {self.mark} {self.out} positioned ~ {num(CY + high)} ~ rotated ~180 {0 if level else round(math.degrees(math.atan2(high - CHEST, far)))}'
        self.back = f'at {self.mark} positioned ^ ^ ^{num(-far)} positioned ~ {num(CY + high)} ~ rotated ~ 0'          # 플레이어를 지나 맞은편


def only(v, *cmds):
    """그녀의 것이면 그녀가 막을 수 있을 때만"""
    return [iff('#alG', 1, c) if v.hers and c else c for c in cmds]


def vent(w, v, arm=''):
    """그 소용돌이의 세 함수: open(자리를 잡는다) · show(열린다) · follow(따라간다)"""
    base = f'p/{v.key}/{{}}/{v.ev}'
    turn = lambda a: f'rotated ~{num(a)} 0 run tp @s ~ ~ ~ ~ ~'      # noqa: E731
    w(base.format('open'), [
        f'# {"그녀가 막을 것이 나올 자리: 그녀의 틀에서" if v.hers else "카메라가 보는 쪽에서"} {num(v.angle)}도(@s = 몸)' + ('' if v.hers else '. 경기장 밖이면 반대쪽'),
        f'execute {v.base} run summon minecraft:marker ~ ~ ~ {{Tags:["{api.TAGS["pat"]}","{v.tag}","rlk_room","rlk_mb_aux"]}}', f'execute as {v.mark} at @s rotated as {ally.TO if v.hers else PLAYER} {turn(v.angle)}',
        '' if v.hers else f'execute as {v.mark} at @s {v.out} {OUTSIDE} at @s {turn(-2 * v.angle or 180)}'])
    w(base.format('show'), ['# 소용돌이가 열린다(@s = 몸)', *[gate(v.at + v.turn, c) for c in (f'{fn("fx/p3/vortex")} {{t:{SHOW}}}', f'tag {VORTEX},distance=..0.2] add {v.tag}', fn('fx/snd/p3/vortex_open'))]])
    if not v.hers:
        w(base.format('follow'), ['# 겨눔이 잠길 때까지(@s = 몸): 플레이어를 따라간다. 방향은 열릴 때의 것 그대로다', f'execute {v.base} run tp {v.mark} ~ ~ ~',
                                  *[gate(v.at, f'tp {who}] ~ ~ ~ ~ ~') for who in (f'{VORTEX},tag={v.tag}', arm and f'@e[type=minecraft:item_display,tag=rlk_rd_arm_{arm}') if who]])


def opens(pb, W, v, t, arm=''):
    """열리는 틱부터 닫힐 때까지"""
    vent(W.w, v, arm)
    call, o = lambda what: fn(f'p/{v.key}/{what}/{v.ev}'), t - OPEN      # noqa: E731
    pb.at(o, only(v, call('open'), call('show')))
    if v.hers:
        pb.rng(o + 1, o + SHOW - 1, iff('#alG', 1, f'execute as {VORTEX},tag={v.tag}] run {fn("ally/veil")}'))
    else:
        pb.rng(o + 1, t - LOCK, call('follow'))
    pb.at(o + SHOW, gate(v.at, fn('fx/snd/p3/vortex_shut')))


def spear(pb, W, v, t, i):
    """i 째(1부터) 창이 t 틱에 닿는다. 판정과 결과는 부른 쪽의 것이다"""
    arm = f't{(i - 1) % 3 + 1}' + ('s' if v.hers else '')
    opens(pb, W, v, t, arm)
    pb.at(t - S['hit'], only(v, gate(v.at, rig3(f'arm/{arm}'))))
    pb.at(t - p1.CUE_SWING, only(v, gate(v.at, fn('fx/snd/p3/thrust'))))
    if v.hers:
        pb.at(t, only(v, *[gate(f'{v.at} positioned ^ ^ ^{num(S["short"])}', c) for c in (fn('fx/p3/ally_block'), fn('fx/snd/p3/ally_block'))]))


def own(pb, uses, first=None):
    """라이덴의 검은 팔이 창을 밀어 넣는 제 소용돌이: 그 손의 첫 창의 12틱 앞에 열려 마지막 창 뒤에 닫힌다. uses = {손: (첫 타, 마지막 타)}"""
    for hand, (a, b) in uses.items():
        o = max(1, a - OPEN) if first is None else first
        pb.at(o, own_at(hand, b + AFTER - o))


def own_at(hand, t):
    x, y, z = (b - a for a, b in zip(ROOT[hand], OWN[hand]))
    return f'execute {here(OWN[hand])} rotated ~{-round(math.degrees(math.atan2(x, z)))} {-round(math.degrees(math.atan2(y, math.hypot(x, z))))} run {fn("fx/e/p3/vortex_own")} {{t:{t}}}'


def spans(clip):
    """{손: (첫 타, 마지막 타)}"""
    out = {}
    for t, by in api3._thrusts(clip):
        out[by] = (out.get(by, (t,))[0], t)
    return out


# --------------------------------------------------------------------------------------------------------------- 플레이어의 타, 그녀의 막기
def taken(pb, W, i, v, h, t, last):
    """플레이어의 창 하나의 별 · 판정 · 결과"""
    evs = CLIPS[pb.clip][2]
    if f's{i}' in evs:
        pb.at(evs[f's{i}'], [gate(f'{v.at} positioned ^ ^ ^{num(AHEAD)}', c) for c in (api.STAR, api.STAR_SND)])
    pb.at(t - 1, p1.lay(pb.key, h, where=f'at {v.mark} rotated ~180 0', kbdir=1), 'function rlk:mboss/opts_reset')
    pb.at(t, [gate(f'at {v.mark} positioned ~ ~{num(p1.ARC_TOP)} ~', c) for c in (api.snd('zap_big' if last else 'zap'), api.fx('arc', r=p1.ARC))])
    pb.before(t + 1, fn('core/ev'), iff('#res', '1..3', fn(f'p/{pb.key}/met/{i}')))
    p1.met(pb, W, i, 0, last, p3.STRUCK, f'at {AVATAR} rotated as {v.mark} rotated ~ 0 positioned ^ ^1.3 ^{num(p1.MET)}')


def guards(pb, W, key, ticks):
    """플레이어의 타와 같은 틱에 옆에서 온 창 하나를 그녀가 막는다(api3.ALLY3['guard'])"""
    right, ahead, high = api3.ALLY3['from']
    for n, (i, clip) in enumerate(sorted(api3.ALLY3['guard'].get(key, {}).items()), 1):
        t, v = ticks[i - 1], Vent(pb.key, f'a{i}', math.degrees(math.atan2(right, ahead)), math.hypot(right, ahead), high, hers=True)
        pb.at(t - OPEN, fn('ally/ask'))
        pb.at(t - S['hit'], fn(f'ally/guard/{clip}'))
        spear(pb, W, v, t, n)


# --------------------------------------------------------------------------------------------------------------- 등을 맞대고
def build(W):
    p, r = api3.PAT3['round'], api3.ROUND3['at']
    pb, hits, evs = PB('p3_round', W, p, ()), api3.HITS3['round'], CLIPS[p.clip][2]
    order = sorted((t, e) for e, t in evs.items() if e in r)
    pb.at(0, fn('ally/part/round'))
    pb.rng(1, order[0][0] - OPEN - 1, TURN)          # 첫 소용돌이가 열린 뒤로는 돌지 않는다: 제 소용돌이가 그 자리에 서 있다
    p3.charge(pb)
    own(pb, spans(p.clip))
    for i, (t, e) in enumerate(order, 1):
        v = Vent(pb.key, e, *r[e], hers=e[0] == 'g')
        if v.hers:
            pb.at(t - OPEN - 1, fn('ally/again'))
        spear(pb, W, v, t, i)
        if not v.hers:
            n = int(e[1:])
            taken(pb, W, n, v, hits[n - 1], t, n == len(hits))
    p3.outcome(pb, order[-1][0] + 1)
    p3.handover(pb)
    p1.water(pb, ((order[0][0] - OPEN, order[-1][0] + AFTER),))
    pb.at(pb.len, f'kill {p3.PAT_M}', fn('p3/end'))
    pb.write()
