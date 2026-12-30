"""소용돌이의 손(p3_rift): 라이덴의 검은 팔 셋이 제 옆의 소용돌이로 하나씩 들어가고, 플레이어의 오른쪽 · 왼쪽 · 앞 위에 열린 소용돌이에서 나와 벤다. 마지막은 양옆에서 나오는 두 손바닥이다(막을 수 없다).
자리 · 틱은 api3.RIFT3 와 클립 p3_rift 의 이벤트다. 팔은 리그의 것(rig3/arm)이라 스스로 나와서 베고 들어가고, 소용돌이는 효과의 것(fx/p3/vortex)이라 스스로 닫힌다.

소용돌이마다 마커가 하나 플레이어의 발밑에 선다. 열리는 틱에 카메라가 보는 쪽에서 정한 각도로 돌려 놓고, 그 뒤로는 돌지 않는다. 겨눔이 잠길 때까지 마커가 플레이어를 따라가고, 소용돌이와 팔은 마커에서 잰 같은 자리로 함께 간다.
판정도 마커의 자리다. 셋째를 퍼펙트로 막으면 두 손바닥은 나오지 않는다: 붙들린 팔에 끌려 라이덴이 플레이어 앞으로 떨어진다(p3/opn/rift).
"""
import math

from . import api, api3, p1, p3
from .lib import CY, ARENA_M, AVATAR, PLAYER, CLIPS, PB, PURPLE, TURN, fn, iff, gate, num, here, rig3

R, SHOW = api3.RIFT3, api3.RIFT3['open'] + api3.RIFT3['shut']
ROOT = {'a1': (-0.12, 3.15, -0.6), 'a2': (-0.44, 2.17, -0.6), 'a3': (0.56, 2.38, -0.6)}          # 검은 팔이 원판에서 나오는 자리: 여기서 제 소용돌이로 곧게 들어간다
BACK = {'a1': 24, 'a2': 20, 'a3': 20}        # 라이덴 쪽의 소용돌이가 닫힐 때까지의 틱: 팔이 돌아올 때까지. 칼을 쥔 a1 이 가장 늦다
OUTSIDE = f'unless entity {ARENA_M[:-1]},distance=..25.3]'          # 이보다 먼 곳에는 열지 않는다: 경기장의 끝이다
CHEST = 1.1                                  # 팔이 겨누는 높이: 플레이어의 가슴
AHEAD = 0.7                                  # 별은 소용돌이의 앞 이만큼에 뜬다: 돌아가는 원판이 별을 자르지 않게
VORTEX = '@e[type=minecraft:item_display,tag=rlk_rd_vx'


class Hole:
    """플레이어의 둘레에 열리는 소용돌이 하나: 이름(rig3/arm/<이름>), 마커, 마커에서 본 쪽(out), 가운데의 자리말(at: 플레이어의 가슴을 본다)."""

    def __init__(self, name, angle, far, high):
        self.name, self.angle, self.tag = name, angle, f'rlk_rd_rf_{name}'
        self.mark = f'@e[type=minecraft:marker,tag={self.tag},limit=1]'
        self.out = f'positioned ^ ^ ^{num(far)}'
        self.at = f'at {self.mark} {self.out} positioned ~ {num(CY + high)} ~ rotated ~180 {round(math.degrees(math.atan2(high - CHEST, far)))}'


HOLES = {h: [Hole(n, *at) for n, at in zip((h,) if len(ats) == 1 else (f'{h}r', f'{h}l'), ats)] for h, ats in R['at'].items()}          # h4 는 오른쪽 · 왼쪽의 두 손바닥이다


def build(W):
    p, evs = api3.PAT3['rift'], CLIPS['p3_rift'][2]
    pb, hits, ticks = PB('p3_rift', W, p, ()), api3.HITS3['rift'], api3.hit_ticks('rift')
    pb.rng(1, evs['o1'] - 1, TURN)          # 첫 소용돌이가 열린 뒤로는 돌지 않는다: 제 소용돌이가 그 자리에 서 있다
    p3.charge(pb)
    for i, (h, t) in enumerate(zip(hits, ticks), 1):
        blow(pb, W, evs, i, h, t)
    p3.outcome(pb, ticks[2] + 1)
    p3.handover(pb)
    p1.water(pb, ((evs['o1'], ticks[2] + R['open']),))
    p3.beside(pb, W, 'rift', ticks)
    pb.at(pb.len, f'kill {p3.PAT_M}', fn('p3/end'))
    pb.write()


def hole(w, h, pair):
    turn = lambda a: f'rotated ~{a or ""} 0 run tp @s ~ ~ ~ ~ ~'      # noqa: E731
    w(f'p/p3_rift/open/{h.name}', [
        f'# 플레이어의 {"오른쪽" if h.angle > 0 else "왼쪽" if h.angle else "앞 위"}, 카메라가 보는 쪽에서 {abs(h.angle)}도(@s = 몸). 경기장 밖이면 {"끝을 따라(p/p3_rift/along)" if pair else "반대쪽"}',
        f'execute at {AVATAR} positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:["{api.TAGS["pat"]}","{h.tag}","rlk_room","rlk_mb_aux"]}}', f'execute as {h.mark} at @s rotated as {PLAYER} {turn(h.angle)}',
        '' if pair else f'execute as {h.mark} at @s {h.out} {OUTSIDE} at @s {turn(-2 * h.angle or 180)}'])
    w(f'p/p3_rift/show/{h.name}', ['# 소용돌이와 그 안의 팔(@s = 몸)', *[gate(h.at, c) for c in (f'{fn("fx/p3/vortex")} {{t:{SHOW}}}', f'tag {VORTEX},distance=..0.2] add {h.tag}', rig3(f'arm/{h.name}'))]])
    w(f'p/p3_rift/follow/{h.name}', ['# 겨눔이 잠길 때까지(@s = 몸): 플레이어를 따라간다. 방향은 열릴 때의 것 그대로다', f'execute at {AVATAR} positioned ~ {CY} ~ run tp {h.mark} ~ ~ ~',
                                     *[gate(h.at, f'tp {who}] ~ ~ ~ ~ ~') for who in (f'{VORTEX},tag={h.tag}', f'@e[type=minecraft:item_display,tag=rlk_rd_arm_{h.name}')]])


def blow(pb, W, evs, i, h, t):
    """i 째 타 하나: 열리고, 따라가고, 별, 소리, 판정, 결과."""
    o, holes, palm = t - R['open'], HOLES[h.event], h.mode == 'S'
    one, call = holes[0], lambda what: [fn(f'p/{pb.key}/{what}/{x.name}') for x in holes]      # 소리는 하나에서만 난다
    for x in holes:
        hole(W.w, x, palm)
    along = [gate(f'at {x.mark} {x.out} {OUTSIDE}', fn(f'p/{pb.key}/along')) for x in holes if palm]
    pb.at(o, call('open'), along, call('show'), gate(one.at, fn('fx/snd/p3/vortex_open')))
    for c in call('follow'):
        pb.rng(o + 1, t - R['lock'], c)
    pb.at(t - p1.CUE_SWING, gate(one.at, fn(f'fx/snd/p3/{"palm" if palm else "swing"}')))
    pb.at(o + SHOW, gate(one.at, fn('fx/snd/p3/vortex_shut')))
    pb.at(t - 1, p1.lay(pb.key, h, where=f'at {one.mark}', **({'kbdir': 2} if palm else {})))
    pb.at(t, [gate(f'at {one.mark} positioned ~ ~{num(p1.ARC_TOP)} ~', c) for c in (api.snd('zap_big' if palm else 'zap'), api.fx('arc', r=p1.ARC))])
    pb.before(t + 1, fn('core/ev'))
    if palm:
        W.w(f'p/{pb.key}/along', ['# 두 손바닥 가운데 하나라도 경기장 밖에서 나오게 되면(@s = 몸) 둘 다 경기장의 끝을 따라 양옆에서 나온다',
                                  *[f'execute as {x.mark} at @s facing entity {ARENA_M} feet rotated ~{a} 0 run tp @s ~ ~ ~ ~ ~' for x, a in zip(holes, (90, -90))]])
        pb.at(evs[f'v{i}'], [gate(x.at, api.fx('star_v')) for x in holes], rig3('outline', c=PURPLE, t=p1.SIGNS))
        pb.before(t + 1, iff('#res', '0..2', gate(p1.clash(1.3), fn('fx/snd/p3/strike_palm'))))
        return
    hand = R['by'][h.event]
    x, y, z = (b - a for a, b in zip(ROOT[hand], R['own'][hand]))
    pb.at(o, f'execute {here(R["own"][hand])} rotated ~{-round(math.degrees(math.atan2(x, z)))} {-round(math.degrees(math.atan2(y, math.hypot(x, z))))} run {fn("fx/p3/vortex")} {{t:{BACK[hand]}}}')
    pb.at(evs[f's{i}'], [gate(f'{one.at} positioned ^ ^ ^{num(AHEAD)}', c) for c in (api.STAR, api.STAR_SND)])
    p1.trail(pb, h.event)
    pb.before(t + 1, iff('#res', '1..3', fn(f'p/{pb.key}/met/{i}')))
    p1.met(pb, W, i, 0, i == 3, p3.STRUCK, f'at {AVATAR} rotated as {one.mark} rotated ~ 0 positioned ^ ^1.3 ^{num(p1.MET)}')
