"""3페이즈(#ph 6 싸움 · 7 사라지는 박자 · 8 빈손)의 한 틱과 패턴들. 표는 모두 api3.py 에 있다. 다음에 무엇을 할지는 ai3.py, 소용돌이의 손은 rift.py, 사라지는 박자는 fade.py, 마지막 한 칼 뒤(#ph 9)는 out.py 다.

체력은 60 % 에서 시작해 두 번 멎는다(p3/floor). 넘치는 피해는 버려지고, 도는 것이 끝난 다음 틱에 35 % 에서는 오프닝의 검기가, 10 % 에서는 사라지는 박자가 온다(#due 1 · 2, ai3/due).
한 틱의 차례(p3/tick): 바닥 · 스킬의 끊기 · 닿은 타격 → 순간이동 → 할 일 하나(p3/state) → 몸의 규칙. 리그는 그 뒤에 돈다.
칼은 한 자루고 손이 다섯이다: 벨 손에 번개가 먼저 튀고(api3.VOLT3), 칼이 손을 옮긴 틱마다 자루에서 불티가 튄다(handovers: 자리 표에서 읽는다). 막을 수 없는 것은 빈 손바닥과 물 위의 별뿐이고, 거기에는 보라 별과 그 손의 윤곽선이 뜬다.
"""
import math

from . import api, api3, blink, p1
from .lib import (OBJ, CY, L, AVATAR, PROTECT, BAL_HID, BEAT_ON, CLIPS, CM, NEW_DIST, PB, PURPLE, REST_NEW, SIGN_LOW, sset, add, sop, fn, iff, ret, gate, here, num, put, fx, snd, fx3, snd3, rig3, play3, quick, blade_at, have_track,
                  spot, volt_ticks, at_body)
from .out import OVER
from .react import BURST, BURST_LOW, CANCEL, MULTI, STAGGER, cid, floor_ticks, tail
from .strip import OUT, sunk

SCORES = {'#rdy': '3페이즈의 처음: 센 피해가 들어가고 끊기지 않는 남은 틱', '#due': '바닥에 닿았다. 다음에 움직일 수 있는 틱에 1 = 오프닝의 검기, 2 = 사라지는 박자', '#fly': '던진 칼이 닿을 때까지 남은 틱'}
FIGHT, FADE, BARE = (api3.PH3[k] for k in ('p3', 'fade', 'bare'))
STORM = 8, 64                                     # 템페스트(버스트 4): #id sk, 마지막 큰 베기의 #t sk (player/sk/b4/h_end)
TID = {k: p.tid for k, p in api3.PAT3.items()}
OPENS = {p.open: p for p in reversed(api3.PATTERNS3) if p.open}          # 빈틈의 클립 -> 그것을 여는 패턴
FLUNG = ('p3_pass_open', 'p3_throw_open', 'p3_hide_open')                # 막힌 칼이 튕겨 나가는 빈틈
LET = api3.ev('p3_ready', 'go')                                          # 처음의 손들이 떨어질 때까지: 이 동안 끊기지 않는다
(PALM0, PALM1), CATCHER = api3.CATCH3['palm'], 'a3'                      # 펴진 손바닥: 그 틱들과 그 손
HELD_ARCS = (4, 8, 12)                                                             # 붙잡힌 칼에 번개가 튀는 틱
PALM = f'{PALM0}..{PALM1 - 1}'                                           # 플레이어의 칼은 모듈보다 먼저 돈다: 그때의 #pt 는 앞 틱의 것이다
TURN6 = 'function rlk:mboss/mv/turn {max:6}'                             # 패턴이 아닌 동작을 하며 플레이어를 따라 도는 빠르기
FLYER = '@e[type=minecraft:marker,tag=rlk_rd_fl,limit=1]'               # 날아가는 것(던진 칼, 거대한 검기)의 표식: 길과 판정은 이것이 정하고 그림(SWORD · WAVE)은 따라간다
SWORD, WAVE = (f'@e[type=minecraft:item_display,tag={t}]' for t in ('rlk_rd_tb', 'rlk_rd_wv'))
PAT_M = f'@e[type=minecraft:marker,tag={api.TAGS["pat"]}]'
LOCK = f'@e[type=minecraft:marker,tag={api.TAGS["lock"]},limit=1]'       # 다섯 줄이 만나는 자리, 떨어질 자리
FLY = f'{api.STORE} fly'
STEPS = {f'{f}_{k}': ((0, 6), (8, 13), (16, 21), (25, 32), *cut) for f in ('hide', 'hide2') for k, cut in (('a', ((34, 40),)), ('b', ((32, 41), (43, 49))), ('c', ((32, 41), (41, 49), (51, 57))))}      # 엇박의 창을 잘라 셋의 걸음을 같게 한다: 한 창의 빠르기는 그 길이로 정해진다


def build(W):
    frame(W)
    begin(W)
    skills(W)
    halts(W)
    openings(W)
    W.w('p3/fly', ['# 날아가는 것의 표식(@s, at 그 자리)이 보는 쪽으로 {d} 칸 가고, 그림이 따라간다', '$tp @s ^ ^ ^$(d)', *[f'execute at @s run tp {x} ~ ~ ~ ~ ~' for x in (SWORD, WAVE)]])
    for p in api3.PATTERNS3:
        W.w(f'core/hz/p3_{p.key}', [f'# 방금 만든 판정(@s)에 {p.name}의 꼬리표를 단다', f'tag @s add {api.TAGS["pat"]}', f'tag @s add {api.TAGS["pat"]}_p3_{p.key}'])
        if p.key != 'rift' and p.win != 'round':          # rift.py · fade.py
            pattern(W, p)


def close_dodges3():
    """닷지로만 피하는 것이 잇달아 오는 곳 [(패턴의 번호, 앞의 틱, 뒤의 틱, 이 % 부터)] (api.close_dodges 와 같은 꼴). 지금 표에서는 []: 빈손 둘 사이가 26틱이고, 별과 두 손바닥은 하나뿐이다."""
    return [(p.tid, a, b, q) for p in api3.PATTERNS3 for a, b, q in api.tight([t for h, t in zip(api3.HITS3[p.key], api3.hit_ticks(p.key)) if h.mode == 'S'])]


# --------------------------------------------------------------------------------------------------------------- 한 틱
def frame(W):
    w = W.w
    w('p3/hook', ['# 3페이즈의 한 틱(@s = 몸, tick)', ret('#ph', OVER, fn('end/tick')), fn('p3/tick'), '# 빈손에 닿은 마지막 한 칼: 이 틱에 첫 리그로 바뀌었다', ret('#ph', OVER, api.rig('tick')),
                   '# 순간이동하는 동안에는 몸이 지금 있는 자리에서: 부른 자리는 옮기기 전의 것이라, 옮긴 틱에 조금이라도 돌면 리그만 옛 자리로 돌아가 거기 남는다',
                   *at_body(rig3('tick')), *quick(close_dodges3())])
    w('p3/tick', [
        '# 싸움의 한 틱(@s = 몸)', add('#clk'), f'execute if score #mbFloorHit mb matches 1 run {fn("p3/floor_hit")}', iff('#skc', 1, fn('p3/skc')), iff('#hitn', 1, fn('p3/hits')), iff('#ph', OVER, 'return 0'),
        *[iff(k, '1..', add(k, -1)) for k in ('#rdy', '#kdRe', '#gr3', '#fvw')], iff('#bk', '1..', fn('p3/blink')), fn('p3/state'),
        '# 감춰진 채 순간이동이 멎어 있는 일은 없다. 그래도 그렇게 되면 이 틱에 돌아온다', f'execute if score #gone {OBJ} matches 1 if score #bk {OBJ} matches 0 run {fn("core/blink/off")}',
        ret('#free', '1..', fn('core/free')), iff('#gone', 0, f'execute at @s run {fn("core/body")}')])
    w('p3/blink', ['# 순간이동의 한 틱(@s = 몸). 다시 보이는 틱에 #bkS 가 0이 되므로 보통 것을 먼저 본다. 사라지는 박자에서는 보여도 맞지 않는다', iff('#bkS', 0, fn('core/blink/tick')), iff('#bkS', 1, fn('core/blink/short')), iff('#ph', f'{FADE}..', f'tag @s add {PROTECT}')])
    w('p3/state', [
        '# 할 일 하나(@s = 몸): 욕심의 대답, 붙잡은 칼, 넉다운, 패턴, 빈틈, 판과 판의 사이, 쉼', ret('#tu', 2, fn('ai3/turn')), ret('#cgt', 1, fn('p3/caught')), ret('#kd', '1..', fn('core/kd/tick')), ret('#pat', '1..', fn('p3/pat')),
        ret('#opn', '1..', fn('p3/opn/tick')), ret('#ph', f'{FADE}..', fn('fade/state')), fn('ai3/rest')])
    tens = sorted({t // 10 for t in TID.values()})
    w('p3/pat', ['# 도는 패턴의 한 틱(@s = 몸): #pt = 이 틱에 보일 클립의 틱', add('#pt'), *[ret('#pat', f'{n}0..{n}9', fn(f'p3/pat/{n}')) for n in tens], fn('core/pat/off')])
    for n in tens:
        w(f'p3/pat/{n}', [f'# {n}0번대의 패턴(@s = 몸)', *[ret('#pat', t, fn(f'p/p3_{k}/tick')) for k, t in TID.items() if t // 10 == n], fn('core/pat/off')])
    w('p3/end', ['# 패턴이 빈틈 없이 끝까지 갔다(@s = 몸): 쉬거나 번개로 물러난다', fn('core/pat/off'), fn('ai3/rest_new'), fn('ai3/leave')])
    w('p3/volts_off', ['# 벨 손과 큰 칼의 번개를 끈다', *[rig3(f'volt/{p}/off') for p in api3.VOLT_PARTS3]])
    w('p3/hit', [
        '# 플레이어의 타격이 들어왔다(on_hit, @s = 몸): 점수만 세운다. 할 일은 같은 틱의 p3/tick 이 한다', ret('#ph', f'{FADE}..', sset('#hitn', 1)), 'execute if score @s grgT matches 1.. run return 0',
        f'execute if score #skillDmg tmp matches 1 run return run {fn("core/skc/hit")}', iff('#kd', '1..', 'return 0'), 'execute unless score #basic tmp matches 1 run return 0',
        f'execute if score #pat {OBJ} matches {TID["catch"]} if score #pt {OBJ} matches {PALM} run return run {sset("#cgt", 1)}', f'execute if entity @a[tag=player,scores={{atkStep=3}},limit=1] run {fn("ai3/greed")}'])
    w('p3/hits', [
        '# 피해를 주지 않는 페이즈에 닿은 타격(@s = 몸): 늘어진 손을 자르고, 빈손의 그녀에게 닿으면 싸움이 끝난다',
        '# 템페스트로 끝낼 때는 그 마지막 큰 베기가 끝낸다: 첫 검광에서 끝나면 무릎을 꿇는 그녀를 남은 검광이 가린다. 그때까지 #hitn 을 세워 두므로, 스킬이 끊기면 그 틱에 끝난다',
        f'execute if score #ph {OBJ} matches {BARE} if score #id sk matches {STORM[0]} if score #t sk matches ..{STORM[1] - 1} run return 0', sset('#hitn', 0), ret('#ph', BARE, fn('end/start')), iff('#hng', 1, fn('fade/cut'))])
    w('p3/incoming', [
        '# 들어오는 피해(@s = 몸, p3/hit 다음, 바닥보다 먼저): 처음의 손들이 떨어지는 동안과 빈틈에서는 더 들어가고, 붙잡힌 칼과 10 % 아래에서는 0 이다', sset('#t5', 100), iff('#rdy', '1..', sset('#t5', api3.READY['more'])),
        iff('#opn', '1..', sset('#t5', api3.OPEN_MORE)), iff('#cgt', 1, sset('#t5', 0)), iff('#ph', f'{FADE}..', sset('#t5', 0)), f'scoreboard players operation #dmg tmp *= #t5 {OBJ}', f'scoreboard players operation #dmg tmp /= #c100 {OBJ}'])


# --------------------------------------------------------------------------------------------------------------- 시작과 바닥
ZERO = (*api3.FP3, '#sq', '#ow', '#last', '#lf', '#fs', '#nx', '#pat', '#pt', '#opn', '#tu', '#skc', '#skd', '#hitn', '#kd', '#kdm', '#kdRe', '#kda', '#due', '#fly')


def begin(W):
    w = W.w
    w('p3/alone', ['# 장면 없이 3페이즈로(@s = 몸): 다섯 손의 리그를 세우고 바로 싸움으로', rig3('init'), f'execute at @s run {rig3("spawn")}', sset('#ph', OUT), fn('p3/begin'), f'execute at @s run {rig3("tick")}'])
    w('p3/begin', [
        '# 3페이즈의 싸움이 시작된다(@s = 몸). 갑주가 벗겨진 틱(out/bare)과 시험이 부른다: 다섯 손이 하나씩 자루에서 떨어진다', f'execute unless score #ph {OBJ} matches {OUT} run return 0', sset('#ph', FIGHT), *[sset(k, 0) for k in ZERO],
        '# 플레이어의 체력은 가득 찬 채로 시작한다(에너지는 그대로)', 'execute as @a[tag=player,scores={dead=0}] run scoreboard players operation @s curHealth = @s maxHealth',
        '# 체력은 60 %, 균형의 줄이 돌아온다', fn('core/floor'), f'scoreboard players operation @s mhpC = #floor {OBJ}', *[f'scoreboard players set @s {k} {v}' for k, v in (('balMax', api3.PIPS3), ('bal', api3.PIPS3), ('balT', 0), ('balF', 0))],
        'scoreboard players set #mbBalOff mb 0', *[f'tag @s remove {t}' for t in (PROTECT, BAL_HID, 'rlk_bal_pend')], f'tag @s add {api.BODY_TAG}', 'function rlk:bal/ui/draw', fn('p3/floor'), 'scoreboard players set #mbFloorHit mb 0',
        '# 앞 페이즈를 끝낸 타격은 불꽃을 껐다(combat/apply 의 #spk): 여기서 다시 켠다', 'scoreboard players set #spk tmp 1', NEW_DIST, sset('#mv', REST_NEW), fn('core/ev0'), BEAT_ON,
        sset('#rdy', LET), sset('#rec', LET), *tail('p3_ready'), play3('p3_ready'), volt_ticks('p3_ready').get(0), 'function rlk:mboss/music/stop', L.music(1), 'scoreboard players set #mbBarOff mb 0'])
    w('p3/level', ['# #t2 = 최대 체력의 #t 천분율(@s = 몸)', sop('#t2', '=', '@s', 'mhpM'), sop('#t2', '*=', '#t'), sop('#t2', '/=', '#c1000')])
    five, fade = (api3.MARK[k] for k in ('five', 'fade'))
    w('p3/floor', [f'# 체력이 멎는 곳(@s = 몸): 오프닝의 검기를 쓰기 전에는 {five / 10:g}%, 그 뒤로는 {fade / 10:g}%', sset('#t', five), iff('#fvn', '1..', sset('#t', fade)), fn('p3/level'), f'scoreboard players operation #mbFloor mb = #t2 {OBJ}'])
    w('p3/floor_hit', ['# 바닥에 닿았다(@s = 몸): 도는 것이 끝난 다음 틱에 ai3/due 가 이어 간다', 'scoreboard players set #mbFloorHit mb 0', iff('#ph', FIGHT, iff('#fvn', 0, sset('#due', 1))), iff('#ph', FIGHT, iff('#fvn', '1..', sset('#due', 2)))])


# --------------------------------------------------------------------------------------------------------------- 스킬, 손바닥
def skills(W):
    w = W.w
    rest = STAGGER + api.REST_OPEN
    w('p3/skc', [
        '# 이 틱에 스킬에 맞았다(@s = 몸, core/skc/hit): 1페이즈처럼 끊거나 넘어뜨린다. 처음의 손들이 떨어지는 동안과 처음 쓰는 오프닝의 검기는 끊기지 않는다. 펴진 손바닥에 들어온 베타 스킬은 그 손을 꺾는다',
        sop('#t5', '=', '#skd'), sset('#skc', 0), sset('#skd', 0), f'execute unless score #ph {OBJ} matches {FIGHT} run return 0', iff('#rdy', '1..', 'return 0'), f'execute if score #pat {OBJ} matches {TID["five"]} if score #fvn {OBJ} matches ..1 run return 0',
        ret('#kd', '1..', fn('core/kd/again')), f'execute if score #pat {OBJ} matches {TID["catch"]} if score #pt {OBJ} matches {PALM} if score #id sk matches 1..4 run return run {fn("p3/bend")}',
        ret('#t5', '2..', fn('core/kd/start')), f'execute if score #t5 {OBJ} matches 1 unless score #kdRe {OBJ} matches 1.. run return run {fn("core/kd/start")}', iff('#opn', '1..', 'return 0'),
        f'execute if score #id sk matches {MULTI} if score #pat {OBJ} matches 0 if score #stg {OBJ} matches {STAGGER - 3}..{STAGGER} run return run {fn("core/skc/more")}',
        iff('#pat', '1..', CANCEL), fn('core/pat/cut'), sset('#nx', 0), sset('#mv', REST_NEW), iff('#rec', f'..{rest - 1}', sset('#rec', rest)), *tail('p3_stagger'), play3('p3_stagger')])
    palm = spot('p3_catch', PALM0, f'palm_{CATCHER}', (0.6, 2.2, 1.3))
    w('p3/bend', ['# 펴진 손바닥에 스킬이 들어왔다(@s = 몸): 손목이 꺾이고 팔이 원판째 돌아간다', sset('#cgt', 0), CANCEL, snd3('bend', palm), fx('burst', palm, False, r=BURST), fn('p3/opn/catch')])
    w('p3/caught', ['# 펴진 손바닥이 칼을 붙잡았다(@s = 몸): 그 타는 들어가지 않고(p3/incoming), 이 틱에 되받는다', sset('#cgt', 0), fn('core/pat/off'), f'kill {PAT_M}', sset('#fs', 0), sset('#nx', TID['caught']), fn('ai3/start'),
                    f'execute as @a[tag=player,scores={{dead=0}},limit=1] run {fn("p3/held")}'])
    w('p3/held', ['# 칼이 붙잡혔다(@s = 플레이어): 휘두르던 동작이 그대로 멎고, 손이 놓을 때까지 평타는 나가지 않는다. F · Shift · 스킬은 이것을 푼다(저마다 atkCD 와 동작을 새로 쓴다)',
                  'scoreboard players set @s atkBuf 0', 'scoreboard players set @s atkHit 0', 'scoreboard players set @s comboStep 0', f'scoreboard players set @s atkCD {CLIPS["p3_caught"][2]["free"]}',
                  'function rlk:char/motion/arc/end', f'execute if score @s pmClip matches 1..4 run {fn("p3/held_pose")}'])
    w('p3/held_pose', ['# 칼을 오른쪽 앞 위로 뻗은 자세(베타 4 의 13틱을 빌린다: 날의 가운데가 검은 손에서 0.25칸)로 2틱에 가서 멎는다',
                       f'scoreboard players set @s pmHs {CLIPS["p3_caught"][2]["h1"]}', 'function rlk:char/motion/c/sk4/f/13', 'execute as @e[type=minecraft:item_display,tag=rlk_pm] run data merge entity @s {interpolation_duration:2}'])


# --------------------------------------------------------------------------------------------------------------- 죽음 · 나감 · /reload
def halts(W):
    w = W.w
    w('p3/cut', ['# 끊긴 패턴이 남긴 것(@s = 몸, core/pat/cut): 소용돌이에서 나온 팔, 날아가던 칼, 늘어진 손', rig3('arm/clear'), *[sset(k, 0) for k in ('#cgt', '#fly', '#hng')]])
    w('p3/pause', [
        '# 플레이어가 죽었거나 나갔다(@s = 몸, pause): 하던 것을 거둔다. 빈손의 그녀는 기다린다', iff('#ph', f'{BARE}..', 'return 0'), ret('#ph', FADE, fn('fade/pause')), '# 처음 쓰던 오프닝의 검기는 돌아와서 처음부터 다시 온다',
        f'execute if score #pat {OBJ} matches {TID["five"]} if score #fvn {OBJ} matches 1 run {fn("p3/unfive")}', fn('core/pat/cut'), sset('#opn', 0), sset('#nx', 0), iff('#rec', f'..{api3.REST3[0] - 1}', sset('#rec', api3.REST3[0])), sset('#mv', REST_NEW)])
    w('p3/unfive', ['# 오프닝의 검기를 쓰지 않은 것으로(@s = 몸)', sset('#fvn', 0), sset('#due', 1), fn('p3/floor')])
    w('p3/reload', [
        '# /reload 뒤(@s = 몸): 리그를 다시 세우고 하던 것을 쉬는 데부터', ret('#ph', OVER, fn('end/reload')), rig3('init'), f'execute at @s run {rig3("spawn")}', fn('fade/hands'), 'scoreboard players set #mbNpOwn mb 1', sset('#lock', 0),
        ret('#ph', f'{FADE}..', fn('fade/reload')), fn('p3/pause'), 'execute if score @s grgT matches 1.. run return 0', iff('#kd', '1..', fn('core/kd/end')), sset('#stg', 0), sset('#rdy', 0)])


# --------------------------------------------------------------------------------------------------------------- 빈틈과, 끝까지 보는 클립
def openings(W):
    w = W.w
    for clip, p in OPENS.items():
        ln = api3.OPEN_LEN3[p.key]
        w(f'p3/opn/{clip[3:-5]}', [
            f'# {p.name}의 빈틈 {ln}틱(@s = 몸, 타격 다음 틱): 패턴과 이미 친 판정을 놓고 {clip} 을 튼다. #opn = 빈틈의 남은 틱', fn('core/pat/off'), f'kill {PAT_M}', sset('#opn', api3.ev(clip, 'open') + ln), *tail(clip), sset('#mv', REST_NEW),
            sset('#own', 0) if clip == 'p3_five_open' else '', play3(clip), snd('ring', (0.0, 1.4, 1.2)) if clip in FLUNG else ''])
    clips = (*OPENS, 'p3_flinch', 'p3_stagger', 'p3_arrive', 'p3_ready', 'p3_fade_in', 'p3_last')
    for c in clips:
        w(f'p3/opn/k/{c}', [f'# {c} 의 소리와 물(@s = 몸, #ot = 클립의 틱)', *[iff('#ot', t, x) for t, x in sorted(during(c), key=lambda r: r[0])]])
    w('p3/opn/on', ['# 끝까지 보는 클립(tail)의 이번 틱(@s = 몸): 빈틈과, 그 뒤 클립의 나머지를 보는 쉼이 부른다', add('#ot'), *[iff('#ok', cid(c), fn(f'p3/opn/k/{c}')) for c in clips]])
    w('p3/opn/tick', ['# 빈틈의 한 틱(@s = 몸): 라이덴은 아무것도 하지 않는다. 끝나면 짧게 쉬거나 번개로 물러난다', fn('p3/opn/on'), add('#opn', -1), add('#stg', -1), iff('#opn', '..0', fn('p3/opn/end'))])
    w('p3/opn/end', ['# 빈틈이 끝났다(@s = 몸). 클립의 나머지(#stg)는 쉬면서 마저 본다', sset('#opn', 0), sset('#rec', api.REST_OPEN), fn('ai3/leave')])
    w('p3/flinch', ['# 넷을 다 맞춰야 하는 패턴에서 마지막 손바닥만 피했다(@s = 몸): 움찔하고 쉰다', fn('core/pat/off'), fn('ai3/rest_new'), *tail('p3_flinch'), play3('p3_flinch')])
    wait = api3.WAIT_OPEN['five']
    a, b = wait['loop']
    w('p3/opn/wait', [
        f'# 멀리서 휘청한 라이덴이 기다린다(@s = 몸, #ot {b}): 플레이어가 {num(wait["near"])}칸 안에 올 때까지, 길어야 {wait["most"]}틱(#own) 같은 자세({a} ~ {b}틱)를 되풀이한다. 그때부터 나머지 빈틈이 흐른다', fn('core/dist'),
        iff('#d', f'..{CM(wait["near"])}', 'return 0'), iff('#own', f'{wait["most"]}..', 'return 0'), f'scoreboard players remove @s {api.RIG_OBJ}T {b - a}', add('#ot', a - b), *[add(k, b - a) for k in ('#opn', '#stg', '#own')]])
    out(w)


STICK, SPLIT = (0.05, 2.53, -1.1), (0.0, 2.5, -1.03)          # 마지막 칼이 원판에 꽂히는 자리, 갈라지는 원판의 가운데(p3_last)
HALVES = ((20, (0.2, 0.0, -0.8), 12), (21, (-1.9, 0.0, -1.5), 14))          # 갈라진 원판의 두 조각이 물에 드는 (틱, 자리, 물이 튀는 넓이)


def during(clip):
    """끝까지 보는 클립의 틱마다 할 일 [(틱, 명령)]: 칼의 두 끝이 물에 닿는 때는 자리 표에서, 나머지는 그 클립만의 것이다."""
    out, e = floor_ticks(clip, 'tip') + floor_ticks(clip, 'butt', least=0.5) + [(t, c) for t, cs in volt_ticks(clip).items() if t for c in cs], CLIPS[clip][2]
    if clip in FLUNG:
        x, y, z = blade_at(clip, e['open'])
        out.append((e['open'], fx('burst', (x, max(y, BURST_LOW), z), False, r=BURST)))
    elif clip == 'p3_five_open':
        out += [(e['down'] - 3, c) for c in (fx('thud', (0.0, 0.0, 0.3), r=8), snd('thud', (0.0, 0.0, 0.3)))] + [(api3.WAIT_OPEN['five']['loop'][1], fn('p3/opn/wait'))]
    elif clip == 'p3_rift_open':
        out += [(1, fn('p3/pull/mark')), (e['out'] - 1, fn('p3/pull/out'))] + [(e['open'], c) for c in (fx('thud', (0.0, 0.0, 0.3), r=12), snd('thud', (0.0, 0.0, 0.3)))]
    elif clip == 'p3_ready':
        out += [(api3.OUT_SINK, c) for c in sunk()]
    elif clip == 'p3_last':
        out += [(e['stick'], c) for c in (fx3('stick', STICK, False), snd3('stick', STICK))] + [(e['split'], c) for c in (fx3('split', SPLIT, False), snd3('split', SPLIT))]
        out += [(t, put(at, fn('fx/out/splash') + f' {{r:{r}}}', True)) for t, at, r in HALVES] + [(HALVES[0][0], put(HALVES[0][1], fn('fx/snd/out/crash')))] + [(e['bare'], fn('fade/empty'))]
    return out


PULL_Y, PULL_BACK = 2.4, 1.2                                    # 끌려 나오는 소용돌이의 높이와, 그녀가 떨어질 자리의 뒤(원반이 그 앞으로 나온다)


def out(w):
    """소용돌이의 손의 빈틈: 붙들린 팔에 끌려 제 머리 위의 소용돌이로 빨려 들어가고, 플레이어 앞의 소용돌이에서 떨어져 나온다."""
    see = f'at {blink.MARK} positioned ~ {CY + PULL_Y:g} ~ facing entity {AVATAR} feet rotated ~ 0 positioned ^ ^ ^-{PULL_BACK}'
    w('p3/pull/mark', ['# 끌려 나올 자리를 고른다(@s = 몸): 플레이어의 앞, 화면에서 그의 옆. 거기에 소용돌이가 열린다', sset('#bs', blink.SPOT['pulled']), sset('#bkI', 0), fn('core/blink/pick'), f'execute {see} run {fn("fx/p3/vortex")} {{t:8}}', f'execute {see} run {fn("fx/snd/p3/vortex_open")}'])
    w('p3/pull/out', ['# 몸이 그 자리로 간다(@s = 몸, 이 틱의 그녀는 크기가 0 이다): 플레이어를 본다', f'execute at {blink.MARK} facing entity {AVATAR} feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~', f'kill {blink.MARK}', NEW_DIST, f'execute at @s run {rig3("follow_now")}'])


# --------------------------------------------------------------------------------------------------------------- 패턴
def pattern(W, p):
    pb, hits, ticks = PB(f'p3_{p.key}', W, p, STEPS.get(p.key, api3.MOVES3.get(p.key, ()))), api3.HITS3[p.key], api3.hit_ticks(p.key)
    pb.gone = [(pb.ev(b), pb.ev(f'a{b[1:]}')) for b in api3.BLINKS3.get(p.clip, {})]          # (사라지는 틱, 다시 보이는 틱)
    EXTRA.get(p.key, near)(pb, W, hits, ticks)
    handover(pb)
    p1.water(pb, DRY.get(p.key, ()))
    pb.at(pb.len, fn('p3/end'))
    pb.write()


DRY = {'throw': ((13, 20), (45, 52)), 'star': ((70, 98),)}          # 칼의 물을 자리 표에서 읽지 않는 틱: 손을 떠난 동안, 꽂혀 있는 동안


def near(pb, W, hits, ticks):
    """가까이에서 이어 베는 패턴: 겨눔, 발, 타마다의 것, 빈틈."""
    p1.aim(pb, [(t, h.lock) for h, t in zip(hits, ticks)])
    if pb.moves:
        p1.moves(pb, hits, ticks)
    for i, (h, t) in enumerate(zip(hits, ticks), 1):
        strike(pb, W, i, h, t)
    outcome(pb, ticks[-1] + 1)
    charge(pb)


def charge(pb):
    """벨 손에 번개가 처음 튀는 소리. 엇박에서는 숨긴 칼의 손에 튈 때 한 번 더."""
    first = next(a for part, _who, a, _b, _lv in api3.VOLT3[pb.clip] if part == 'v_h')
    for t in {first, CLIPS[pb.clip][2].get('show', first)}:
        pb.at(t, snd('charge', spot(pb.clip, t, 'grip', (0.0, 1.2, 0.3))))


# 화면(타격 · 별의 자리를 고를 때): 카메라는 아바타의 뒤 3.5칸, 바닥에서 2.7칸, 5.6도 아래를 본다. 가로와 세로의 반이 거리의 1.245 · 0.70 배다
LENS, DIP, HALF = (2.7, 3.5), math.radians(5.6), (1.245, 0.70)
SCREEN, BODY_W, BODY_H = 0.9, 0.09, 1.85          # 화면의 이 안에 있고, 아바타의 몸(반 너비, 키)에 가리지 않아야 보인다
BAR = (0.68, 0.6)                               # 화면 위의 보스 체력바: 반 너비와 아래 끝
AHEAD, ASIDE = api.LUNGE_STOP, 30                  # 가까이에서 베는 라이덴의 거리와, 카메라의 줄에서 비켜선 각도(도)


def view(p, d, a):
    """몸에서 본 자리 p 가 화면에 찍히는 자리(-1 ~ 1, 오른쪽 · 위): 라이덴이 아바타에서 d 칸, 화면의 a 도에 서서 그를 보고 있을 때. 셋째는 아바타보다 뒤에 있는가"""
    (x, y, z), s, c = p, math.sin(math.radians(a)), math.cos(math.radians(a))
    px, pz, up = d * s + x * c - z * s, d * c - x * s - z * c + LENS[1], y - LENS[0]
    deep = max(0.1, pz * math.cos(DIP) - up * math.sin(DIP))
    return px / (deep * HALF[0]), (up * math.cos(DIP) + pz * math.sin(DIP)) / (deep * HALF[1]), pz > LENS[1]


def seen(p, d, a):
    x, y, behind = view(p, d, a)
    return abs(x) <= SCREEN and abs(y) <= SCREEN and not (abs(x) < BAR[0] and y > BAR[1]) and not (behind and abs(x) < BODY_W and y < view((0.0, BODY_H, d), d, 0)[1])


DISC = (1.15, 0.95, 1.9)                        # 등 뒤의 금빛 원반: 가슴에서 위로, 뒤로, 그 반지름(별의 빛살이 온전히 보이게 0.3 더)


def covered(p, chest, d, a):
    """카메라에서 p 를 볼 때 그 앞을 원반이 가리는가(원반은 몸이 보는 쪽을 본다)"""
    eye, (up, back, r) = (LENS[1] * math.sin(math.radians(a)), LENS[0], d + LENS[1] * math.cos(math.radians(a))), DISC
    k = (eye[2] - chest[2] + back) / (eye[2] - p[2])          # 그 길이 원반의 면을 지나는 곳. 1 보다 크면 p 는 원반의 앞에 있다
    return k < 1 and math.hypot(eye[0] + (p[0] - eye[0]) * k, eye[1] + (p[1] - eye[1]) * k - chest[1] - up) < r


def star_at(clip, t, d, a):
    """금빛 별이 뜨는 자리: 날의 가운데에서 자루 쪽으로 내려가며, 그녀가 화면의 어느 쪽(±a 도)에 서 있어도 보이는 첫 자리."""
    tip, base, grip = (spot(clip, t, k, back) for k, back in (('tip', (-0.9, 2.6, -0.2)), ('base', (-0.9, 2.0, 0.3)), ('grip', (-0.5, 1.5, 0.4))))
    mix = lambda p, q, k: tuple(m + (n - m) * k for m, n in zip(p, q))      # noqa: E731
    road = [mix(tip, base, k / 20) for k in range(7, 21)] + [mix(base, grip, k / 5) for k in range(1, 6)]
    road, chest = [p for p in road if all(seen(p, d, k) for k in (a, 0, -a))], spot(clip, t, 'chest', (0.0, 1.3, 0.2))
    return next((p for p in road if not any(covered(p, chest, d, k) for k in (a, 0, -a))), road[0] if road else blade_at(clip, t))


def gold(pb, t, at):
    """막을 수 있는 타의 금빛 별과 소리."""
    pb.at(t, put(at, api.STAR), put(at, api.STAR_SND))


def purple(pb, t, at):
    """막을 수 없는 타의 보라 별과, 칠 손의 윤곽선. 별은 물에 잠기지 않는 높이에 뜬다."""
    pb.at(t, fx('star_v', (at[0], max(at[1], SIGN_LOW), at[2]), False), rig3('outline', c=PURPLE, t=p1.SIGNS))


def strike(pb, W, i, h, t, d=AHEAD, a=ASIDE):
    """i 째 타 하나: 별, 소리, 판정, 칼이 지나온 자리, 번개, 결과. d, a = 별이 뜰 때 라이덴이 선 거리와 각도"""
    key, clip, n, evs = pb.p.key, pb.clip, len(api3.HITS3[pb.p.key]), CLIPS[pb.clip][2]
    palm, last = f'palm_{h.by}' if h.kind == 'palm' else '', i == n
    big = last or h.kind == 'top'
    if f's{i}' in evs and not (api3.STARS3.get(key) == 'first' and i > 1):
        gold(pb, evs[f's{i}'], star_at(clip, evs[f's{i}'], d, a))
    if f'v{i}' in evs:
        purple(pb, evs[f'v{i}'], spot(clip, evs[f'v{i}'], palm, (1.9, 2.4, 0.6)))
    pb.at(t - p1.CUE_SWING, snd3('palm' if palm else 'swing_big' if big else 'swing', spot(clip, t - p1.CUE_SWING, palm) if palm else p1.shaft(clip, t - p1.CUE_SWING, 0.3)))
    p1.trail(pb, h.event)
    if last and pb.p.tempo:
        pb.at(t, BEAT_ON)
    pb.at(t - 1, p1.lay(pb.key, h))
    x, y, z = at = p1.crossing(clip, t, d - 0.1, palm)
    pb.at(t, snd('zap_big' if big else 'zap', at), fx('arc', (x, max(min(y, p1.ARC_TOP), y - p1.ARC_DROP), z), False, r=p1.ARC))
    if last and not palm:
        pb.at(t, fx('cut', at, False, a=p1.steep(p1.roll(clip, h, t))), fx('wind', (0.0, 0.0, 1.2)))
    pb.before(t + 1, fn('core/ev'))
    if palm:
        pb.before(t + 1, iff('#res', '0..2', gate(p1.clash(1.3), fn('fx/snd/p3/strike_palm'))), iff('#res', 5, add('#pf')))
    else:
        pb.before(t + 1, iff('#res', '1..3', fn(f'p/{pb.key}/met/{i}')))
        p1.met(pb, W, i, min(1.6, max(0.6, y)), last, STRUCK)


STRUCK = fn('fx/snd/p3/strike')


def outcome(pb, t):
    """마지막 타의 다음 틱: 빈틈을 보이는가."""
    if not pb.p.open or pb.p.win == 'skill':
        return
    go = f'return run {fn("p3/opn/" + pb.p.open[3:-5])}'
    if pb.p.win == 'all':
        n = len(api3.HITS3[pb.p.key])
        pb.before(t, gate(f'if score #res {OBJ} matches 5 if score #pf {OBJ} matches {n}..', go), iff('#res', 5, f'return run {fn("p3/flinch")}'))
    else:
        pb.before(t, iff('#res', 5 if pb.p.win == 'burst' else 3, go))


def launch(place, show):
    """날아가는 것을 place(방향까지)에 세운다: 표식과 그 그림."""
    return [f'execute {place} run {c}' for c in (f'summon minecraft:marker ~ ~ ~ {{Tags:["{api.TAGS["pat"]}","rlk_rd_fl","rlk_room","rlk_mb_aux"]}}', f'tp {FLYER} ~ ~ ~ ~ ~', show)]


GRIP = 0.2                                      # 손이 자루에서 이 안에 있으면 쥐고 있는 것이다(칸)


def handovers(clip):
    """칼이 손을 옮긴 틱들. 두 손이 함께 쥐었다가 새 손만 남으면, 새 손이 닿은 틱이 그때다. 아무도 쥐지 않은 칼(던진 것, 소용돌이 속의 것)을 집는 것은 옮긴 것이 아니다."""
    out, who, since, held = [], None, {}, set()
    for t in range(CLIPS[clip][0] if have_track(clip) else 0):
        a, b, was = spot(clip, t, 'butt'), spot(clip, t, 'base'), held
        ab = [q - p for p, q in zip(a, b)]
        held = set()
        for h in api3.HANDS:
            ah = [q - p for p, q in zip(a, spot(clip, t, f'palm_{h}'))]
            k = min(1.0, max(0.0, sum(x * y for x, y in zip(ab, ah)) / (sum(x * x for x in ab) or 1)))
            if math.dist(ah, [k * x for x in ab]) <= GRIP:
                held.add(h)
        since = {h: since.get(h, (t, bool(was))) for h in held}          # (쥔 틱, 그때 다른 손이 쥐고 있었는가)
        if len(held) == 1:
            h, = held
            if who and h != who and since[h][1]:
                out.append(since[h][0])
            who = h
    return out


def handover(pb, loud=True):
    """칼이 손을 옮긴 틱의 불티와 소리. 몸이 없는 동안, 칼을 숨긴 동안, 아무 소리도 내지 않는 틱에는 없다."""
    evs, quiet = CLIPS[pb.clip][2], api3.QUIET3.get(pb.clip, (0, -1))
    for t in handovers(pb.clip):
        if not p1.hidden(pb, t) and not evs.get('hide', 999) <= t <= evs.get('show', -1) and not quiet[0] <= t <= quiet[1]:
            at = spot(pb.clip, t, 'grip')
            pb.at(t, fx3('pass', at, False), snd3('pass', at) if loud else '')


# --- 던지고 따라가기 ---------------------------------------------------------------------------------------------------------------
THROW_AT, THROW_NEAR, THROW_FAR = 7.5, 6.0, 9.0            # 칼을 던지는 거리: 더 가까우면 물러서고 더 멀면 다가선다
FLOAT_A = 46                                    # 머리 위에 떠 있을 때 화면에서 비켜선 각도(도)


def x_throw(pb, W, hits, ticks):
    w, f, e, near_ = W.w, api3.FLY3['throw'], CLIPS['p3_throw'][2], 'positioned ~ {} ~'.format(CY)
    p1.keep(W, pb.key, THROW_AT, THROW_FAR, THROW_NEAR)
    p1.stride(pb, *pb.moves[0], 'keep')
    p1.moves(pb, hits, ticks)
    p1.aim(pb, [(e['th1'], f['lock']), (e['h2'], hits[1].lock), (e['th2'], f['lock']), (e['h4'], hits[3].lock)])
    charge(pb)
    for i, d, a in ((1, THROW_AT, 23), (3, THROW_AT, 23)):
        h, t0, t = hits[i - 1], e[f['on'][i // 2]], ticks[i - 1]
        gold(pb, e[f's{i}'], star_at(pb.clip, e[f's{i}'], d, a))
        x, _y, z = spot(pb.clip, t0 - 1, 'grip', (-0.6, 1.2, 1.0))
        at = (x, f['y'], z)
        level = f'{here(at)} facing entity {AVATAR} feet rotated ~ 0'
        p1.trail(pb, h.event)
        pb.at(t0, launch(level, fn('fx/p3/thrown')), snd3('throw', at), snd3('fly', at), sset('#fly', f['ticks']))
        pb.rng(t0 + 1, t, f'execute as {FLYER} at @s run {fn("proj/sword/fly")}')
        pb.at(t - 1, fn('proj/sword/strike'))
        pb.at(t, f'execute at {FLYER} run {fn("fx/p3/bounce")}', f'execute at {FLYER} run {fn("fx/snd/p3/bounce")}')
        pb.before(t + 1, fn('core/ev'), iff('#res', '1..3', fn(f'p/{pb.key}/met/{i}')), f'kill {FLYER}', f'kill {SWORD}')
        p1.met(pb, W, i, 0, False, STRUCK, f'at {AVATAR} rotated as {FLYER} rotated ~180 0 positioned ^ ^{num(f["y"], 2)} ^{num(p1.MET)}')
    here_, him = f'as {FLYER} at @s {near_}', f'{AVATAR[:-1]},distance=..{num(f["cap"] + 1.2)}]'
    w('proj/sword/strike', ['# 날아온 칼의 판정(@s = 몸, 닿기 한 틱 앞): 칼이 닿을 만큼 가까이 있는 아바타의 자리에, 없으면 칼이 갈 자리에', *p1.lay(pb.key, hits[0], where=[f'{here_} at {him} {near_}', f'{here_} unless entity {him} positioned ^ ^ ^{num(f["cap"])}'])])
    w('proj/sword/fly', [
        f'# 날아가는 칼의 한 틱(@s = 그 표식, at 그 자리): 플레이어를 보고, 남은 길을 남은 틱(#fly)으로 나눠 간다({num(f["cap"])}칸까지). 그의 {num(p1.MET + 0.3)}칸 앞까지', f'execute facing entity {AVATAR} feet run tp @s ~ ~ ~ ~ 0', f'execute at @s run function rlk:mboss/mv/local',
        sop('#t', '=', '#mbLf', 'mb'), add('#t', -900), sop('#t', '/=', '#fly'), iff('#t', '..199', sset('#t', 200)), iff('#t', f'{round(f["cap"] * 1000) + 1}..', sset('#t', f['cap'] * 1000)),
        f'execute store result storage {FLY}.d double 0.001 run scoreboard players get #t {OBJ}', f'execute at @s run {fn("p3/fly")} with storage {FLY}', add('#fly', -1)])
    over(pb, W, e, hits[1])
    strike(pb, W, 4, hits[3], ticks[3], api3.D3)
    outcome(pb, ticks[3] + 1)
    for b, how in (('b1', dict(leave='rise')), ('b2', {}), ('b3', {})):
        pb.at(e[b], blink.go(api3.BLINKS3[pb.clip][b], out=blink.FIVE, into=blink.FIVE, **how))


WAS = '@e[type=minecraft:marker,tag=rlk_rd_was,limit=1]'               # 두 틱 앞에 아바타가 있던 자리
LEAD = 0.9                                      # 걷고 있으면 떨어질 자리를 그쪽으로 이만큼 더 민다: 잠근 뒤 여섯 틱 동안 걷는 길(1.3칸)의 앞부분


def over(pb, W, e, h):
    """머리 위에서 내려찍기(1페이즈의 내려꽂기와 같은 길: p/drop/follow · lock): 몸은 그 발밑의 바닥에 있고 높이는 클립이 그린다."""
    t, at_him = e['h2'], f'at {AVATAR} positioned ~ {CY} ~'
    pb.at(e['b1'], sset('#free', t - e['b1']))
    pb.rng(e['a1'] + 1, t - h.lock, fn('p/drop/follow'))
    pb.at(t - h.lock - 2, f'execute {at_him} run summon minecraft:marker ~ ~ ~ {{Tags:["{api.TAGS["pat"]}","rlk_rd_was","rlk_room","rlk_mb_aux"]}}')
    pb.at(t - h.lock, fn('p/p3_throw/lock'))
    W.w('p/p3_throw/lock', ['# 떨어질 자리를 잠근다(@s = 몸). 걷고 있으면 가는 쪽으로 조금 더', fn('p/drop/lock'),
                            f'execute {at_him} unless entity {WAS[:-1]},distance=..0.25] facing entity {WAS} feet rotated ~180 0 positioned as {LOCK} positioned ^ ^ ^{num(LEAD)} if function rlk:mboss/mv/ok run tp {LOCK} ~ ~ ~', f'kill {WAS}'])
    pb.at(e['fall'] - 1, f'execute at {LOCK} run function rlk:mboss/mv/glide {{t:{t - e["fall"]}}}', f'kill {LOCK}')
    strike(pb, W, 2, h, t, api.SPOTS['above'][0], FLOAT_A)
    x, _y, z = spot(pb.clip, t, 'tip', (0.0, 0.0, 1.9))
    at = (x, 0.0, z)
    pb.at(t, fx('crack', at, r=30), fx('thud', at, r=13), snd('thud', at), snd('stuck', at))


# --- 오프닝의 검기 ----------------------------------------------------------------------------------------------------------------
WAVE_FROM, STAR_Y = (0.0, 0.0, 1.6), 2.6        # 검기가 떠나는 자리, 날아오는 검기 위에 뜨는 별의 높이


def x_five(pb, W, hits, ticks):
    w, (h,), (t,), e, f, v = W.w, hits, ticks, CLIPS['p3_five'][2], api3.FIVE3, api3.WAVE3['five']
    pb.at(0, add('#fvn'), sset('#fvw', f['again']), sset('#due', 0), fn('p3/floor'))
    p1.aim(pb, [(t, h.lock)])
    pb.at(e['b1'], blink.go('edge', out=blink.FIVE, into=blink.FIVE))
    for i in range(1, 6):
        tip = spot(pb.clip, e[f'g{i}'], 'tip', (0.0, 5.0, 0.3))
        pb.at(e[f'g{i}'], fx3('charge', tip, False), snd3('grip', tip))
    under = spot(pb.clip, e['pillar'], 'grip', (0.0, 1.8, 0.3))
    pb.at(e['pillar'], fx3('pillar', under), snd3('pillar', under))
    t0, off = e[v['on']], t + v['keep'] - 10
    pb.at(t0, launch(here(WAVE_FROM, True), fn('fx/p3/wave')), snd3('wave', WAVE_FROM), sset('#fly', t - t0))
    p1.trail(pb, h.event)
    pb.at(t0 + 2, f'execute at {FLYER} run {fn("fx/snd/p3/wave_run")}')
    pb.rng(t0 + 1, t, f'execute as {FLYER} at @s run {fn("p/p3_five/run")}')
    pb.rng(t + 1, off, f'execute as {FLYER} at @s run {fn("p3/fly")} with storage {FLY}')
    pb.at(off, f'kill {FLYER}', f'kill {WAVE}')
    w('p/p3_five/run', [
        '# 물을 가르며 오는 검기의 한 틱(@s = 그 표식, at 그 자리와 방향): 플레이어의 옆줄까지 남은 길을 남은 틱(#fly)으로 나눠 곧게 간다', 'function rlk:mboss/mv/local', sop('#t', '=', '#mbLf', 'mb'), sop('#t', '/=', '#fly'), iff('#t', '..599', sset('#t', 600)), iff('#t', '2401..', sset('#t', 2400)),
        f'execute store result storage {FLY}.d double 0.001 run scoreboard players get #t {OBJ}', f'{fn("p3/fly")} with storage {FLY}', add('#fly', -1)])
    pb.at(e['s1'], *[f'execute at {FLYER} positioned ~ ~{num(STAR_Y)} ~ run {c}' for c in (api.STAR, api.STAR_SND)])
    side = round(v['half'] * 1000) + 300
    pb.at(t - 1, *p1.lay(pb.key, h, where=f'as {FLYER} if score #mbLs mb matches -{side}..{side} at {AVATAR} rotated as @s positioned ~ {CY} ~', kbdir=1), 'function rlk:mboss/opts_reset')
    pb.at(t, f'execute at {FLYER} positioned ~ ~1.2 ~ run {api.snd("zap_big")}')
    pb.before(t + 1, fn('core/ev'), iff('#res', '1..2', fn(f'p/{pb.key}/met/1')), iff('#res', 3, f'return run {fn("p/p3_five/split")}'))
    p1.met(pb, W, 1, 0, True, STRUCK, f'at {AVATAR} rotated as {FLYER} rotated ~180 0 positioned ^ ^1.2 ^{num(p1.MET)}')
    w('p/p3_five/split', [
        '# 퍼펙트로 막은 검기가 둘로 갈라진다(@s = 몸, 타격 다음 틱): 다시 오지 않고, 멀리서 휘청한다', f'execute at {FLYER} run {fn("fx/snd/p3/wave_split")}', f'execute at {FLYER} run {fn("fx/p3/wave_split")}', sset('#fvo', 1), fn('p3/opn/five'),
        f'# 퍼펙트 패링 하나는 스스로 한 칸을 깎는다: 모두 {f["pips"]}칸. 여기서 그로기가 시작되면 빈틈은 그것이 끊는다', f'function rlk:bal/hit {{n:{f["pips"] - 1}}}'])


# --- 다섯 줄의 별 -----------------------------------------------------------------------------------------------------------------
STAR_NEAR, STAR_FAR = 6.5, 7.9                  # 첫 줄을 긋기 전에 맞추는 거리: 별의 거리(STAR3) 둘레


def x_star(pb, W, hits, ticks):
    s, e, n = api3.STAR3, CLIPS['p3_star'][2], api3.STAR3['ticks']
    p1.keep(W, pb.key, s['d'], STAR_FAR, STAR_NEAR)
    p1.stride(pb, *pb.moves[0], 'keep')
    p1.aim(pb, [(t, h.lock) for h, t in zip(hits, ticks)])
    charge(pb)
    streak, made = api.fx('streak', l=0).split(' {')[0], 'as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb at @s rotated as @s'
    for i, (h, t) in enumerate(zip(hits[:5], ticks), 1):          # 1페이즈의 지나가며 베기와 같은 길(p/pass/way · run)
        gold(pb, e[f's{i}'], star_at(pb.clip, e[f's{i}'], s['d'], 24))
        pb.at(t - p1.CUE_SWING, snd3('swing', p1.shaft(pb.clip, t - p1.CUE_SWING, 0.3)))
        pb.before(t - n, p1.lay(pb.key, h, n), fn('p/pass/way'))
        pb.rng(t - n, t - 1, fn('p/pass/run'))
        p1.trail(pb, h.event)
        x, y, z = at = p1.crossing(pb.clip, t, s['stop'] + 0.1)
        pb.at(t, f'execute {made} run {streak} with storage {api.STORE} dash', *p1.slash(s['stop'] + 0.1, p1.roll(pb.clip, h, t)), snd('zap', at), fx('arc', (x, max(min(y, p1.ARC_TOP), y - p1.ARC_DROP), z), False, r=p1.ARC),
              *[f'execute at {AVATAR} positioned ~ {CY} ~ rotated as @s rotated ~ 0 run {c}' for c in (fn('fx/p3/trace') + f' {{i:{i - 1}}}', fn('fx/snd/p3/trace'))])
        pb.before(t + 1, fn('core/ev'), iff('#res', '1..3', fn(f'p/{pb.key}/met/{i}')))
        p1.met(pb, W, i, min(1.6, max(0.6, y)), False, STRUCK)
        pb.at(e[f'b{i}'], blink.go(*(('star', i - 1) if i < 5 else ('stop', 0)), out=blink.FIVE, into=blink.FIVE, show=blink.QUICK))
    burst(pb, W, e, hits[5], ticks[5])


LINES = '@e[type=minecraft:item_display,tag=rlk_rd_st]'


def burst(pb, W, e, h, t):
    """별: 다섯째 줄 뒤에 가운데(지금 플레이어의 자리)를 잠그고, 줄들이 거기로 모여 밝아지고, 물에 꽂은 칼에서 한꺼번에 터진다."""
    v, a5, plant = e['v6'], e['a5'], e['plant']
    W.w('p/p3_star/lock', [
        '# 별의 가운데를 잠근다(@s = 몸): 지금 플레이어의 자리. 남은 줄들이 거기로 미끄러져 한 점에서 만난다', f'execute at {AVATAR} positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:["{api.TAGS["pat"]}","{api.TAGS["lock"]}","rlk_room","rlk_mb_aux"]}}',
        *[f'execute store result score {k} {OBJ} run data get entity {LOCK} Pos[{i}] 100' for k, i in (('#stx', 0), ('#stz', 2))], f'execute at {LOCK} as {LINES} run tp @s ~ ~ ~'])
    pb.at(v - 1, f'execute as {LINES} run data modify entity @s teleport_duration set value 6')
    x, y, z = spot(pb.clip, a5, 'tip', (0.0, 1.8, 0.4))
    sign = f'at {blink.MARK} facing entity {AVATAR} feet rotated ~ 0 positioned ^{num(x, 2)} ^{num(max(y, SIGN_LOW), 2)} ^{num(z, 2)}'          # 몸은 아직 없다: 칼끝이 나타날 자리
    pb.at(v, fn('p/p3_star/lock'), gate(sign, api.fx('star_v')))
    x, _y, z = spot(pb.clip, plant, 'tip', (0.0, 0.0, 0.6))
    pb.at(plant, fx('stuck', (x, 0.0, z)), snd('stuck', (x, 0.0, z)), fx('thud', (x, 0.0, z), r=9))
    pb.at(t - 1, *p1.lay(pb.key, h, where=f'at {LOCK} rotated as @s rotated ~ 0', kbdir=2))
    pb.at(t, BEAT_ON, f'execute at {LOCK} run {fn("fx/p3/star")}', f'execute at {LOCK} run {fn("fx/snd/p3/star")}')
    pb.before(t + 1, fn('core/ev'))
    outcome(pb, t + 1)
    pb.at(t + 2, f'kill {LOCK}')


# --- 칼 잡는 손 -------------------------------------------------------------------------------------------------------------------
def x_caught(pb, W, hits, ticks):
    at = spot(pb.clip, 1, f'palm_{CATCHER}', (0.6, 2.2, 1.3))          # 주먹은 다음 틱에 닫힌다
    pb.at(0, snd3('grab', at), fx('sparks', at, False, n=p1.SPARKS_LAST), fx('burst', at, False, r=7))
    for t in HELD_ARCS:                                                 # 붙잡힌 칼을 타고 번개가 튄다
        pb.at(t, fx('arc', tuple(a + d for a, d in zip(spot(pb.clip, t, f'palm_{CATCHER}', (0.6, 2.2, 1.3)), (-0.25, -0.35, 0.0))), False, r=p1.ARC_LOW))
    pb.at(ticks[0] - 1, 'execute as @a[tag=player,scores={pmClip=1..4,pmHs=1..}] run function rlk:char/motion/release')          # 내려치는 틱에는 맞은 몸짓이 나온다(char/motion/hurt)
    near(pb, W, hits, ticks)


EXTRA = {'throw': x_throw, 'five': x_five, 'star': x_star, 'caught': x_caught}
