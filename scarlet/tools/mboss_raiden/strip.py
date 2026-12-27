"""갑주가 벗겨진다(#ph 5): 다섯째 북이 터진 틱(drum/burst)부터 3페이즈의 첫 틱까지. 싸움 안에서 일어난다: 카메라도 화면도 플레이어의 것이고, 라이덴은 맞지 않으며, 그녀도 아무것도 하지 않는다. 음악은 멎어 있다.

그림은 둘째 리그의 클립 p2_out(api3.OUT3) 하나가 그린다. 여기서는 그 틱에 맞춰 물과 부스러기와 소리(FX_OUT · SOUNDS_OUT)를 놓고, 닫힌 두 손 안에 셋째 리그를 세우고(strip), 조각들이 떨어져 나가는 틱(bare)에 넘겨준다(rig2/shed → p3/begin).
#at = 터진 틱부터 센 틱 = 클립의 틱.
"""
from . import api, api2, api3
from .body import within
from .lib import CY, PROTECT, sset, add, fn, iff, put, call, rig2, rig3, spot
from .p2 import NEAR2

OUT = api2.PH2['out']
CLIP, LEN, EV = api3.OUT3
SHAFT, FALL_AT, FEET = (0.0, 1.6, 1.4), (-1.4, 0.0, 2.6), (0.0, 0.0, 0.1)          # 자리 표에 이 클립이 없을 때: 자루가 부러지는 자리, 날이 떨어지는 자리, 두 발이 닿는 자리
SHUT, FRONT = (0.0, 0.0, 0.6), (0.0, 1.9, 1.0)                  # 닫힌 두 손의 아래, 갑주의 앞면의 가운데
CUT_AT = (0.0, 2.4, 0.6)                                       # 잘린 면의 가운데
PIECES = ((-1.9, 0.0, 0.5), (1.2, 0.0, 0.9), (-0.5, 0.0, -1.3))          # 윗부분의 조각이 물에 드는 자리: 금의 낮은 쪽(그녀의 오른쪽)으로 미끄러진다
BLADE_R, KNOT_R, PIECE_R = 14, 6, 16                            # 물이 튀는 넓이(10분의 1칸): 날, 매듭, 떨어진 조각
SINK = 'rlk_rd_sk'                                             # 조각이 떨어진 자리의 표식: OUT_SINK 틱 뒤 다 가라앉은 때에 거품이 인다


def fxo(name, at, floor=True, **a):
    assert name in api3.FX_OUT, name
    return put(at, call(f'fx/out/{name}', a), floor)


def sndo(name, at):
    assert name in api3.SOUNDS_OUT, name
    return put(at, fn(f'fx/snd/out/{name}'))


def sunk():
    """조각이 다 가라앉은 틱의 줄들(p3_ready 의 OUT_SINK 틱)."""
    return [f'execute at @e[type=minecraft:marker,tag={SINK}] run {fn("fx/out/sink")}', f'kill @e[type=minecraft:marker,tag={SINK}]']


def events():
    """{틱: 줄들}"""
    blade, shaft = spot(CLIP, EV['blade'], 'blade', FALL_AT), spot(CLIP, EV['snap'], 'grip', SHAFT)
    out = {EV['snap']: [fxo('snap', shaft, False), sndo('snap', shaft)], EV['blade']: [fxo('splash', blade, r=BLADE_R), sndo('blade', blade)], EV['feet']: [fxo('feet', FEET), sndo('feet', FEET)], EV['shut']: [fxo('shut', SHUT), sndo('shut', FRONT)],
           EV['strip']: [f'execute at @s run {rig3("strip")}'], EV['cut']: [fxo('line', FRONT, False), sndo('slash', FRONT)], EV['slip']: [fxo('slide', CUT_AT, False), sndo('slide', CUT_AT)]}
    for e, (at, wet, down) in api3.OUT_ROPES.items():          # 첫 매듭은 둘째 끈이 풀리는 틱에 물에 닿는다
        out.setdefault(EV[e], []).extend((fxo('rope', at, False), sndo('rope', at)))
        out.setdefault(wet, []).append(fxo('splash', down, r=KNOT_R))
    return out


def build(W):
    w, ev = W.w, events()
    w('out/start', [
        '# 다섯째 북이 터졌다(@s = 몸, drum/burst 의 마지막 줄): 모든 것이 멎고 갑주가 벗겨지기 시작한다. 이 틱의 리그가 클립의 0틱을 보인다', '# 퍼펙트 닷지의 느린 화면 안에서 터졌으면 그것부터 끝낸다: 세계가 선 틱에는 이 모듈이 돌지 않는다', 'function rlk:player/def/beat/end',
        sset('#ph', OUT), sset('#at', 0), *[sset(k, 0) for k in ('#opn', '#rec', '#stg', '#nx', '#gv', '#skc', '#skd')], fn('p2/still'), 'function rlk:mboss/music/stop', f'tag @s add {PROTECT}', 'kill @e[type=minecraft:marker,tag=rlk_mb_hz]', rig2(f'play/{CLIP}')])
    w('out/tick', ['# 갑주가 벗겨지는 한 틱(@s = 몸, p2/hook)', add('#clk'), add('#at'), iff('#at', f'{LEN}..', f'return run {fn("out/bare")}'), *[iff('#at', t, fn(f'out/ev/{t}')) for t in sorted(ev)],
                   f'execute at @s positioned ~ {CY} ~ if entity {within(0, NEAR2 + 0.15)} run {fn("p2/sep/go")}', rig2('tick')])
    for t, lines in ev.items():
        w(f'out/ev/{t}', [f'# 갑주가 벗겨지는 장면의 {t}틱(@s = 몸): {", ".join([k for k, v in EV.items() if v == t] + ["매듭이 물에 닿는다"] * any(t == r[1] for r in api3.OUT_ROPES.values()))}', *lines])
    w('out/bare', [
        '# 윗부분이 떨어져 나간다(@s = 몸): 안에서 다섯 손이 한 자루를 쥔 채 서 있다. 둘째 리그의 남은 조각은 스스로 가라앉고, 같은 틱에 셋째 리그가 p3_ready 의 0틱을 보인다', f'execute at @s run {rig2("shed")}',
        *[fxo('splash', p, r=PIECE_R) for p in PIECES[:2]], *[put(p, f'summon minecraft:marker ~ ~ ~ {{Tags:["{api.TAGS["pat"]}","{SINK}","rlk_room","rlk_mb_aux"]}}', True) for p in PIECES], sndo('crash', PIECES[0]), fn('p3/begin'), f'execute at @s run {rig3("tick")}'])
    w('out/reload', ['# /reload 뒤(@s = 몸): 장면은 접고 3페이즈의 처음부터', fn('p3/alone')])
