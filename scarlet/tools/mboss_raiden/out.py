"""다섯째 북이 터진 뒤(#ph 5): 갑주가 벗겨지고 싸움이 끝난다. 3페이즈가 생기면 out/end 의 자리에 건다. 갑주를 입은 채 쓰러지는 것(시험의 kill)도 여기 있다.

#at = 터진 틱부터 센 틱. 휘청이는 동안(BURST_LEN)은 마음껏 때려도 된다. 그 뒤로 p2_reel 의 가장 숙인 자세로 바닥까지 내려앉고, BARE 에 갑주가 번개가 되어 하늘로 돌아간다: 화면이 하얀 동안
리그가 첫 것으로 바뀌고, 가까이 있으면 플레이어의 등에 가리지 않는 자리(api2.SPOTS2 의 kneel)로 비켜선다. 맨몸의 그녀는 창을 놓치고 무릎을 꿇어 빈 하늘을 올려다본다(클립 yield). 거기서 스토리의 화면은 어두워지고, 시험의 싸움에서는 그녀가 번개로 떠난다.
"""
from . import api, api2, blink
from .lib import OBJ, NS, CY, CM, AVATAR, PROTECT, sset, add, fn, iff, fx, snd, snd2, rig2, play2, put, landings, spot
from .react import tail

LOW = 19                                    # p2_reel 에서 가장 깊이 숙인 틱: 여기서 멎는다
DOWN, FALL = 12, 0.65                       # 내려앉는 틱과 깊이(칸): 네 북만큼 가라앉은(0.4) 발이 물에 닿는다
BARE = 62                                   # 갑주가 떠난다: 이 틱이 클립 yield 의 0틱이다
FADE, LEAVE, END = BARE + 50, BARE + 66, BARE + 78          # 스토리에서 화면이 어두워지기 시작하는 틱(18틱 걸린다), 시험의 싸움에서 그녀가 떠나는 틱, 끝
STORY = 'execute if score #flBs fl matches 1 run '      # 스토리의 싸움(문을 지나 들어왔다)이면. 끝을 맺는 것은 flow/door 의 일이다: 이 폴더는 스토리와 함께 온다


def build(W):
    w, down = W.w, api2.BURST_LEN
    y, breast = {k: BARE + t for k, t in api.CLIPS['yield'][2].items()}, (0.0, 1.5, 0.8)
    knee = spot('yield', y['knee'] - BARE, 'chest', (0.0, 0.0, 0.3))
    w('out/start', ['# 다섯째 북이 터졌다(@s = 몸, drum/burst): 끝으로 간다. 바람도 멎는다', sset('#ph', api2.PH2['out']), sset('#at', 0), sset('#opn', 0), fn('p2/still')])
    w('out/tick', [
        '# 다섯째 북 뒤의 한 틱(@s = 몸)', add('#clk'), add('#at'), 'scoreboard players set #mbFloorHit mb 0', iff('#hitn', '1..', fn('p2/hits')), iff('#at', f'..{down - 1}', fn('p2/opn/on')), iff('#at', down, fn('out/down')),
        iff('#at', down + DOWN, fx('thud', (0.0, 0.0, 0.0), r=13)), iff('#at', down + DOWN, snd('thud', (0.0, 0.0, 0.0))),
        iff('#at', f'..{down}', 'return run ' + rig2('tick')), iff('#at', f'..{BARE - 1}', 'return run ' + fn('out/low')), iff('#at', BARE, fn('out/bare')), fn('out/kneel')])
    w('out/down', ['# 더는 맞지 않는다(@s = 몸): 힘이 풀려 내려앉는다', f'tag @s add {PROTECT}', *tail('p2_reel'), play2('p2_reel'), snd2('reel'), f'execute at @s positioned ~ {CY - FALL:g} ~ run function rlk:mboss/mv/glide {{t:{DOWN}}}'])
    w('out/low', ['# 내려앉는 리그의 한 틱(@s = 몸): 가장 숙인 자세에서 멎는다', f'execute if score @s {api.RIG_OBJ}T matches {LOW}.. run return 0', rig2('tick')])
    w('out/bare', [
        '# 갑주가 번개가 되어 하늘로 돌아간다(@s = 몸): 하얀 화면 아래에서 맨몸이 바닥에 선다', 'function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:3,out:6}', 'function rlk:mboss/bars_off',
        f'execute at @s run tp @s ~ {CY} ~', fn('out/aside'), put((0, 0, 0), fn('ghost2/out'), True), fx('rise'), fx('crack', r=6), snd('sky'), snd('rise'), snd2('away'), f'execute at @s run {fn("out/body")}'])
    see = f'facing entity {AVATAR} feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~'
    w('out/aside', [f'# 플레이어를 보고 선다(@s = 몸): {api2.START_MAX:g}칸 안이면 화면에서 그의 옆자리로 비켜서, 멀리 있으면 가리지 않으니 그 자리에서', f'execute at @s {see}', fn('core/dist'), iff('#d', f'{CM(api2.START_MAX) + 1}..', 'return 0'),
                    sset('#bs', blink.SPOT['kneel']), sset('#bkI', 0), fn('core/blink/pick'), f'execute at {blink.MARK} {see}', f'kill {blink.MARK}'])
    w('out/body', ['# 맨몸의 그녀(@s = 몸, at 그 자리): 첫 리그는 서면서 갑주의 부품을 지운다', api.rig('spawn'), api.play('yield')])
    w('out/kneel', [
        '# 창이 하늘로 튕기고, 무릎을 꿇고, 올려다본다(@s = 몸)', *[iff('#at', y['fly'], x) for x in (fx('sparks', breast, False, n=18), snd('ring', breast), snd('strike', breast))],
        *[iff('#at', BARE + t, fx('foot', p, r=r)) for t, p, r in landings('yield')], iff('#at', y['knee'], fx('thud', knee, r=8)), iff('#at', y['knee'], snd('thud', knee)),
        iff('#at', FADE, STORY + 'function rlk:flow/door/fade'), iff('#at', f'{LEAVE}..{LEAVE + 1}', STORY.replace(' if ', ' unless ') + fn('out/leave')), iff('#at', END, fn('out/end')), api.rig('tick')])
    w('out/leave', ['# 시험의 싸움에서는 화면이 어두워지지 않는다: 순간이동처럼 허물어져 번개로 떠난다(@s = 몸)', *[iff('#at', LEAVE, x) for x in (*blink.shed('out', 'low'), snd('blink_out'))],
                    *[iff('#at', LEAVE + 1, x) for x in (api.rig('hide'), fx('rise'), snd('rise'))]])
    w('out/end', ['# 2페이즈까지의 싸움이 끝났다(@s = 몸). 3페이즈는 여기에 건다', f'schedule function {NS}core/over 1t replace'])
    w('out/reload', ['# /reload 뒤(@s = 몸): 숙인 채로 이어 간다. 갑주가 떠난 뒤면 맨몸으로 무릎을 꿇는 데부터', iff('#at', f'{BARE + 1}..', sset('#at', BARE)), iff('#at', BARE, 'return run ' + fn('out/body')), fn('p2/look'), play2('p2_reel')])
    w('out/fall', ['# 갑주를 입은 채 쓰러지는 틱(@s = 몸, death_tick): 내려앉아(death_start → out/down) 그대로 있는다', add('#clk'), fn('out/low')])
