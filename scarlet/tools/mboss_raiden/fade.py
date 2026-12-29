"""사라지는 박자(#ph 7, 체력 10 % 아래)와 빈손의 라이덴(#ph 8). 표는 api3 의 ROUNDS · FADE_HAND · FADE_LOST · FADE 다.

다섯 손이 다섯 박을 하나씩 맡는다. 한 판의 타를 모두 막으면(타격 앞 7틱 안에 새로 눌렀으면 막은 것이다: 틀의 #res 2 · 3) 그 판의 손이 플레이어 앞으로 늘어지고, 그 손을 한 번 베면 손이 떨어지고 그 박이 빈다. 놓친 판은 될 때까지 다시 온다.
라이덴은 손이 늘어져 있는 동안만 맞고, 그때도 피해는 들어가지 않는다: 체력은 손을 벨 때만 준다(fade/level). 다섯째 판의 한 번을 막으면 마지막 칼이 원판에 꽂히고(p3_last) 빈손이 된다. 다음 한 칼이 싸움을 끝낸다(p3/hits → end/start).
빈 박에 누른 F 는 아무 값도 치르지 않는다: 그 박이 지나면 막은 것처럼 패링의 쿨타임이 끝난다(fade/free). 그러지 않으면 전의 박자대로 빈 박에도 누르는 사람이 다음 박의 F 를 잃는다. 두드리는 사람(한 박에 둘 넘게 누른다: #parF cb)은 그러지 않고, 막아도 1단계뿐이라(player/def/strict) 판을 해내지 못한다.
#hnd = 떨어진 손의 수 = 이번 판의 번호 - 1, #rok = 이 판에서 막은 타의 수, #hng 1 = 손이 늘어져 있다.
"""
from . import api, api2, api3, p1, p3
from .lib import OBJ, BAL_HID, PLAYER, PROTECT, CLIPS, PB, TURN, sset, add, sop, fn, iff, ret, spot, fx3, snd3, rig3, play3, volt_ticks, stand
from .p3 import BARE, FADE, TID, TURN6
from .react import cid, tail

STEPS = ((5, 19), (22, 28), (31, 37), (40, 46), (49, 55))          # 발을 떼는 틱: 박과 박의 사이에 하나씩, 걷는 플레이어를 놓치지 않는다
STAND = 44                                   # 마지막 판에서 칼이 움직이기 시작하는 틱(클립의 wind): 그때까지는 서서 천천히 돌기만 한다
FREE = 3                                     # 빈 박의 뒤 이 틱에 빈 박의 F 를 잊는다(fade/free): 늦게 누른 것까지. 다음 박의 퍼펙트의 창은 그 뒤에 열린다
MADE = '2..3'                                # 막은 것으로 치는 결과: 7틱 안에 누른 막기와 퍼펙트. 더 일찍 누른 막기는 피해만 줄인다
CUT_AT = 70                                  # 잘리는 소리가 나는 자리를 읽는 틱: 손이 다 늘어졌을 때


def build(W):
    for n in range(1, len(api3.ROUNDS) + 1):
        beats(W, n)
    between(W.w)
    hands(W.w)
    bare(W.w)


# --------------------------------------------------------------------------------------------------------------- 한 판
def beats(W, n):
    p = api3.PAT3[f'fade{n}']
    evs, hits, ticks, final = CLIPS[p.clip][2], api3.HITS3[p.key], api3.hit_ticks(p.key), n == len(api3.ROUNDS)
    pb = PB(f'p3_{p.key}', W, p, ((STAND, STEPS[-1][1]),) if final else STEPS)
    if final:
        pb.rng(1, STAND - 1, TURN6)
        pb.rng(STAND, ticks[0] - hits[0].lock, TURN)
    else:
        p1.aim(pb, [(t, h.lock) for h, t in zip(hits, ticks)])
        p3.charge(pb)
    p1.moves(pb, hits, ticks)
    for t in api3.BEATS:          # 비는 박에도: 모든 박의 사이가 같은 틱 수로 흐른다
        pb.at(t, f'scoreboard players set #mbQkN mb {api2.EVEN}', *[f'{c}scoreboard players operation #mbQkN mb += #qk opt' for c in ('', 'execute if score #mbQk mb matches 1 run ')])
        if t not in ticks:
            pb.at(t + FREE, fn('fade/free'))
            pb.before(t + 1, stand())          # 빈 박도 막은 박만큼 길다: 박은 고르게 이어진다
    for i, (h, t) in enumerate(zip(hits, ticks), 1):
        p3.strike(pb, W, i, h, t)
        pb.before(t + 1, iff('#res', MADE, f'return run {fn("fade/last")}' if final else add('#rok')), stand('#res') if t < api3.BEATS[-1] else '', 'scoreboard players set #parF cb 0')
    p3.handover(pb, loud=False)
    p1.water(pb, ((0, api3.QUIET3[p.clip][1]),) if final else ())
    if not final:
        hand, (drop, back) = api3.FADE_LOST[n - 1][0], api3.FADE['open']
        pb.at(drop, iff('#rok', f'{len(hits)}..', fn(f'p/{pb.key}/hang')))
        pb.at(api3.FADE['again'], iff('#res', MADE, iff('#rok', f'..{len(hits) - 1}', fn('fade/next'))))          # 놓쳤지만 마지막 타는 막았다
        pb.at(back, sset('#hng', 0), f'tag @s add {PROTECT}')
        W.w(f'p/{pb.key}/hang', [f'# {p.name}: 다 막았다(@s = 몸). 손({hand})이 플레이어 앞으로 늘어진다: {back - drop}틱 동안 라이덴에게 닿는 한 칼이 그 손을 자른다', sset('#hng', 1), f'tag @s remove {PROTECT}', rig3(f'play/hang_{hand}')])
    pb.at(pb.len, fn('fade/next'))
    pb.write()


# --------------------------------------------------------------------------------------------------------------- 판과 판의 사이
def between(w):
    halt = [fn('core/pat/cut'), f'tag @s add {PROTECT}', *[sset(k, 0) for k in ('#hng', '#nx', '#stg')]]
    w('fade/start', ['# 10 % 에 닿은 뒤의 첫 빈 틱(@s = 몸, ai3/due): 플레이어의 눈앞, 화면의 가운데에서 오른쪽에 나타난다. 왼쪽에서는 늘어진 손이 그의 머리에 가린다', fn('core/pat/cut'), fn('fade/enter'), fn('ai3/to/front_right')])
    w('fade/enter', [
        '# 사라지는 박자로(@s = 몸): 이제부터 라이덴은 맞지 않고 끊기지 않으며 균형도 없다', sset('#ph', FADE), f'tag @s add {PROTECT}', *[f'tag @s remove {t}' for t in (BAL_HID, 'rlk_bal_pend')], *[f'scoreboard players set @s {k} 0' for k in ('balMax', 'bal', 'balT', 'balF')],
        'data remove storage rlk:bal brow', 'scoreboard players set #mbBalOff mb 1', *[sset(k, 0) for k in ('#hnd', '#hng', '#rok', '#due', '#rdy', '#nx', '#rec', '#stg', '#opn', '#kd', '#kdm', '#skc', '#skd', '#tu', '#hitn', '#fs')], fn('fade/level')])
    w('fade/in', ['# 다섯 손이 다시 칼을 잡는다(@s = 몸)', *tail('p3_fade_in'), play3('p3_fade_in'), volt_ticks('p3_fade_in').get(0)])
    w('fade/state', [
        '# 판이 돌고 있지 않은 틱(@s = 몸): 순간이동, 빈손, 클립의 나머지, 다음 판', ret('#bk', '1..', fn('ai3/blink')), iff('#stg', '1..', add('#stg', -1)), ret('#ph', BARE, fn('fade/bare')), ret('#stg', '1..', fn('fade/tail')), fn('fade/round')])
    w('fade/free', ['# 빈 박이 지났다(@s = 몸): 전의 박자대로 빈 박에도 누른 F 는 막은 F 와 같다. 패링의 쿨타임이 여기서 끝나고(parLk: player/def/press) 다음 박의 F 를 받는다. 이 박에 둘 넘게 눌렀으면(#parF cb: 두드리기) 아니다',
                    'execute if score #parF cb matches 2.. run return run scoreboard players set #parF cb 0', 'scoreboard players set #parF cb 0', 'scoreboard players set #parB cb 0', 'scoreboard players set #parN cb 0',
                    'execute store result score #now cb run time query gametime', 'scoreboard players operation #now cb -= #btAdj cb', f'execute as {PLAYER} if score @s parLk > #now cb run scoreboard players operation @s parLk = #now cb'])
    w('fade/tail', ['# 클립의 나머지(@s = 몸). 떨어질 조각이 자리를 지키도록 마지막 칼 뒤로는 돌지 않는다', f'execute unless score #ok {OBJ} matches {cid("p3_last")} run {TURN6}', fn('p3/opn/on')])
    w('fade/round', ['# 다음 판(@s = 몸): 떨어진 손의 수가 판을 정한다. 너무 멀면 앞으로 순간이동해서 시작한다', *[sset(k, 0) for k in ('#hng', '#rok', '#fs')], f'tag @s add {PROTECT}', sset('#nx', TID['fade1']), sop('#nx', '+=', '#hnd'), fn('ai3/go')])
    w('fade/next', ['# 한 판이 끝났다(@s = 몸): 같은 틱에 다음 판이 시작된다. 놓쳤으면 같은 판이다', fn('core/pat/off'), fn('fade/round')])
    w('fade/pause', ['# 플레이어가 죽었거나 나갔다(@s = 몸, p3/pause): 하던 판은 버리고 손을 다시 모은다. 마지막 칼이 꽂히는 중이면 그대로 간다', f'execute if score #stg {OBJ} matches 1.. if score #ok {OBJ} matches {cid("p3_last")} run return 0', *halt, fn('fade/in')])
    w('fade/reload', ['# /reload 뒤(@s = 몸): 새로 선 리그가 하던 판을 처음부터. 마지막 칼 뒤였으면 바로 빈손으로', ret('#ph', BARE, fn('fade/bare_now')),
                      f'execute if score #stg {OBJ} matches 1.. if score #ok {OBJ} matches {cid("p3_last")} run return run {fn("fade/bare_now")}', *halt, fn('fade/in')])


# --------------------------------------------------------------------------------------------------------------- 늘어진 손
def hands(w):
    lost, (drop, back) = [h for h, _beat in api3.FADE_LOST], api3.FADE['open']
    w('fade/cut', ['# 늘어진 손에 한 칼이 닿았다(@s = 몸, p3/hits): 손이 떨어지고 그 박이 빈다', sset('#hng', 0), f'tag @s add {PROTECT}', *[iff('#hnd', i, fn(f'fade/off/{h}')) for i, h in enumerate(lost)], add('#hnd'), fn('fade/level')])
    for h in lost:
        at = lambda t: spot(f'p3_fade{lost.index(h) + 1}', t, 'hang', (-0.6, 1.8, 1.7))      # noqa: E731,B023
        w(f'fade/off/{h}', [f'# 손({h})이 떨어진다(@s = 몸): 조각은 다음 틱부터 보이고 손은 그동안에도 움직이므로 두 틱 뒤의 자리에 놓는다(자리 표의 hang)', rig3(f'hand/{h}/off'), *[iff('#pt', f'{t}..{t + 1}', fx3('cut', at(t + 2), False)) for t in range(drop, back + 1, 2)], snd3('cut', at(CUT_AT))])
    w('fade/hands', ['# 새로 선 리그에서 이미 떨어진 손을 없앤다(@s = 몸)', *[iff('#hnd', f'{i}..', rig3(f'hand/{h}/off')) for i, h in enumerate(lost, 1)]])
    top, step = api3.FADE['hp'][0], api3.FADE['cut']
    w('fade/level', [f'# 체력(@s = 몸): {top / 10:g}% 에서 떨어진 손마다 {step / 10:g}%', sset('#t', -step), sop('#t', '*=', '#hnd'), add('#t', top), fn('p3/level'), f'scoreboard players operation @s mhpC = #t2 {OBJ}', f'scoreboard players operation #mbFloor mb = #t2 {OBJ}'])


# --------------------------------------------------------------------------------------------------------------- 마지막 한 번과 빈손
def bare(w):
    w('fade/last', ['# 마지막 한 번을 막았다(@s = 몸): 칼이 손을 떠나 원판의 틈에 꽂힌다(소리와 조각은 p3/opn/k/p3_last)', fn('core/pat/off'), f'kill {p3.PAT_M}', *tail('p3_last'), play3('p3_last'), snd3('away', (0.0, 1.6, 0.8))])
    w('fade/empty', ['# 빈손이다(@s = 몸): 이제 어떤 타격이든 닿으면 싸움이 끝난다', sset('#ph', BARE), f'tag @s remove {PROTECT}'])
    w('fade/bare', ['# 빈손으로 서 있는 틱(@s = 몸): 갈라진 원판이 떨어지는 것까지 보고, 그 뒤로는 서 있는다. 돌지 않는다: 떨어진 조각과 칼이 그 자리에 있다', ret('#stg', '1..', fn('p3/opn/on')), f'execute unless score @s {api.RIG_OBJ}C matches {cid("p3_bare")} run {play3("p3_bare")}'])
    w('fade/bare_now', ['# 장면 없이 빈손으로(@s = 몸)', sset('#stg', 0), fn('fade/empty'), play3('p3_bare')])
    w('fade/test', [
        '# 시험(@s = 몸, test/three): 손 #t5 개가 떨어진 판부터, 86 이면 빈손부터', 'execute if score @s grgT matches 1.. run function rlk:bal/grog/end', iff('#kd', '1..', fn('core/kd/end')), fn('core/pat/cut'), f'execute at @s run {rig3("spawn")}',
        fn('fade/enter'), sop('#hnd', '=', '#t5'), fn('fade/hands'), fn('fade/level'), iff('#tst', 86, 'function rlk:mboss/music/stop'), ret('#tst', 86, fn('fade/bare_now')), fn('fade/round')])
