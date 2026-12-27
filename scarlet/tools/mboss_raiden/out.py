"""싸움의 끝(#ph 9)과, 갑주를 입은 채 쓰러지는 것(시험의 kill). 갑주가 벗겨지는 장면은 strip.py 다.

빈손의 라이덴(#ph 8)에게 닿은 마지막 한 칼이 end/start 를 부른다. 화면이 하얀 한 박자 동안 리그가 첫 것으로 바뀌고, 가까이 있으면 플레이어의 등에 가리지 않는 자리(api2.SPOTS2 의 kneel)로 비켜선다. 그녀는 무릎을 꿇고 빈 하늘을
올려다본다(클립 yield, 창은 보이지 않는다). 거기서 스토리의 화면은 어두워지고, 시험의 싸움에서는 그녀가 번개로 떠난다. #at = 그 칼이 닿은 틱부터 센 틱 = 클립의 틱.
"""
from . import api, api2, api3, blink
from .lib import NS, CY, CM, AVATAR, PROTECT, CLIPS, sset, add, fn, iff, fx, snd, snd2, snd3, rig2, rig3, play2, landings, spot
from .react import tail

OVER = api3.PH3['over']                     # `#ph`: 마지막 한 칼 뒤
LOW = 19                                    # p2_reel 에서 가장 깊이 숙인 틱: 여기서 멎는다
DOWN, FALL = 12, 0.65                       # 내려앉는 틱과 깊이(칸): 네 북만큼 가라앉은(0.4) 발이 물에 닿는다
FADE, LEAVE, END = 50, 66, 78               # 스토리에서 화면이 어두워지기 시작하는 틱(18틱 걸린다), 시험의 싸움에서 그녀가 떠나는 틱, 끝
SPEAR = '@e[type=minecraft:item_display,tag=rlk_rd_spear,limit=1]'          # 첫 리그의 창: 마지막에는 빈손이다
STORY = 'execute if score #flBs fl matches 1 run '      # 스토리의 싸움(문을 지나 들어왔다)이면. 끝을 맺는 것은 flow/door 의 일이다: 이 폴더는 스토리와 함께 온다


def build(W):
    fall(W)
    ending(W)


def fall(W):
    w = W.w
    w('out/down', ['# 갑주를 입은 채 쓰러진다(@s = 몸, death_start): 힘이 풀려 내려앉는다', *tail('p2_reel'), play2('p2_reel'), snd2('reel'), f'execute at @s positioned ~ {CY - FALL:g} ~ run function rlk:mboss/mv/glide {{t:{DOWN}}}'])
    w('out/fall', ['# 그 한 틱(@s = 몸, death_tick): 가장 숙인 자세에서 멎는다', add('#clk'), f'execute if score @s {api.RIG_OBJ}T matches {LOW}.. run return 0', rig2('tick')])


def ending(W):
    w = W.w
    knee = CLIPS['yield'][2]['knee']
    at = spot('yield', knee, 'chest', (0.0, 0.0, 0.3))
    w('end/start', [
        '# 마지막 한 칼이 닿았다(@s = 몸, p3/tick): 느린 화면이 돌고 있으면 끝내고, 하얀 화면 아래에서 빈손의 그녀가 선다', 'function rlk:player/def/beat/end', snd3('last'), sset('#ph', OVER), sset('#at', 0), f'tag @s add {PROTECT}',
        *[sset(k, 0) for k in ('#opn', '#rec', '#stg', '#nx', '#pat', '#hitn', '#skc', '#skd')], 'function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:3,out:6}', 'function rlk:mboss/bars_off', fn('end/aside'), f'execute at @s run {fn("end/body")}'])
    see = f'facing entity {AVATAR} feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~'
    w('end/aside', [f'# 플레이어를 보고 선다(@s = 몸): {api2.START_MAX:g}칸 안이면 화면에서 그의 옆자리로 비켜서, 멀리 있으면 가리지 않으니 그 자리에서', f'execute at @s {see}', fn('core/dist'), iff('#d', f'{CM(api2.START_MAX) + 1}..', 'return 0'),
                    sset('#bs', blink.SPOT['kneel']), sset('#bkI', 0), fn('core/blink/pick'), f'execute at {blink.MARK} {see}', f'kill {blink.MARK}'])
    w('end/body', ['# 빈손의 그녀(@s = 몸, at 그 자리): 첫 리그로. 창은 보이지 않는다', rig3('kill'), api.rig('spawn'), f'data merge entity {SPEAR} {{view_range:0f}}', api.play('yield')])
    w('end/tick', [
        '# 마지막 한 칼 뒤의 한 틱(@s = 몸, p3/hook): 무릎을 꿇고, 올려다본다', add('#clk'), add('#at'),
        *[iff('#at', t, fx('foot', p, r=r)) for t, p, r in landings('yield')], iff('#at', knee, fx('thud', at, r=8)), iff('#at', knee, snd('thud', at)),
        iff('#at', FADE, STORY + 'function rlk:flow/door/fade'), iff('#at', f'{LEAVE}..{LEAVE + 1}', STORY.replace(' if ', ' unless ') + fn('end/leave')), iff('#at', END, f'schedule function {NS}core/over 1t replace'), api.rig('tick')])
    w('end/leave', ['# 시험의 싸움에서는 화면이 어두워지지 않는다: 순간이동처럼 허물어져 번개로 떠난다(@s = 몸)', *[iff('#at', LEAVE, x) for x in (*blink.shed('out', 'low'), snd('blink_out'))],
                    *[iff('#at', LEAVE + 1, x) for x in (api.rig('hide'), fx('rise'), snd('rise'))]])
    w('end/reload', ['# /reload 뒤(@s = 몸): 무릎을 꿇는 데부터. 화면이 벌써 어두워지고 있으면 시계는 그대로 간다: 검은 화면이 다시 처음부터 덮이지 않게', f'execute unless score #at rdm matches {FADE}.. run scoreboard players set #at rdm 0', api.rig('init'), f'execute at @s run {fn("end/body")}'])
