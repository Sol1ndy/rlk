"""싸움의 끝(#ph 9)과, 갑주를 입은 채 쓰러지는 것(시험의 kill). 갑주가 벗겨지는 장면은 strip.py 다.

시계의 셋째 빈틈에서 체력이 바닥에 닿거나 그 빈틈이 끝나면(p3/floor_hit · clock/back) end/start 가 모든 것을 거두고 이야기의 장면 h 를 부른다. 그녀도 리그도 카메라도 그때부터 장면의 것이다(story/scene_h1.py · scene_h2.py: 마지막 결투, 대화, 균열). 장면은 검은 화면에서 끝나고,
flow/op/done_h 가 싸움을 접는다(core/over → flow/door/won).
"""
from . import ally, api, api3
from .lib import NS, CY, sset, add, fn, in_scene, snd2, rig2, rig3, play2, to_scene
from .react import tail

OVER = api3.PH3['over']                     # `#ph`: 싸움의 끝. 장면 h 가 도는 동안
LOW = 19                                    # p2_reel 에서 가장 깊이 숙인 틱: 여기서 멎는다
DOWN, FALL = 12, 0.65                       # 내려앉는 틱과 깊이(칸): 네 북만큼 가라앉은(0.4) 발이 물에 닿는다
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
    w('end/start', ['# 마지막 빈틈이 끝났거나 체력이 마지막 바닥에 닿았다(@s = 몸, p3/floor_hit · clock/back): 싸움이 여기서 끝난다. 모든 것을 거두고, 음악이 멎고, 이야기의 장면 h 가 시작된다. 홍련은 장면의 첫 그림까지 곁에 서 있다(end/scene)', *to_scene('h', OVER, sset('#due', 0), fn('clock/off'), fn('ally/cam/off'))])
    w('end/scene', ['# 장면 h 가 도는 한 틱(@s = 몸, p3/hook): 장면의 첫 틱까지만 리그를 돌린다(그 뒤로는 장면이 돌린다). 장면이 시작되지 못했거나 멈췄으면 싸움을 그대로 접는다', *in_scene(f'schedule function {NS}core/over 1t replace'),
                    '# 홍련도 체력바와 함께 거둔다: 장면은 그녀를 새로 세운다', f'execute if score #stPre st matches 3 run {fn("ally/off")}', f'execute if score #stT st matches ..-1 as {ally.AL} at @s run {fn("ally/live")}', f'execute if score #stT st matches ..-1 run {rig3("tick")}'])
