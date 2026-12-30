"""다섯째 북이 터진 뒤(#ph 5): 이야기의 장면 f 가 도는 동안. 그녀도 리그도 카메라도 장면의 것이다(story/scene_f1.py · scene_f2.py: 전투, 대화, 갑주가 벗겨지는 클립 p2_out, 3페이즈의 첫 자세).
장면의 끝이 flow/op/done_f 로 3페이즈의 싸움(p3/begin)을 부른다. 음악은 장면의 마지막 부분부터 3페이즈의 것이 흐른다.

여기에 있는 것: 장면을 부르는 out/start(drum/burst 의 마지막 줄), 장면이 도는 한 틱 out/scene, 싸움이 장면에 넘기는 리그 out/rig(장면이 처음부터 다시 돌 때 엔진이 부른다),
그리고 p2_out(api3.OUT3)의 틱마다 물과 부스러기와 소리(FX_OUT · SOUNDS_OUT)를 놓는 out/ev/<틱>. 장면에서 그 클립을 쓰면 엔진이 그 틱에 스스로 부른다(story/api.py 의 OUT_EV).
"""
from story import api as ST

from . import api2, api3
from .lib import L, call, fn, in_scene, iff, music_from, put, rig2, spot, sset, to_scene

OUT = api2.PH2['out']
CLIP, LEN, EV = api3.OUT3
SHAFT, FALL_AT, FEET = (0.0, 1.6, 1.4), (-1.4, 0.0, 2.6), (0.0, 0.0, 0.1)          # 자리 표에 이 클립이 없을 때: 자루가 부러지는 자리, 날이 떨어지는 자리, 두 발이 닿는 자리
SHUT, FRONT = (0.0, 0.0, 0.6), (0.0, 1.9, 1.0)                  # 닫힌 두 손의 아래, 갑주의 앞면의 가운데
CUT_AT = (0.0, 2.4, 0.6)                                       # 잘린 면의 가운데
PIECES = ((-1.9, 0.0, 0.5), (1.2, 0.0, 0.9), (-0.5, 0.0, -1.3))          # 윗부분의 조각이 물에 드는 자리: 금의 낮은 쪽(그녀의 오른쪽)으로 미끄러진다
BLADE_R, KNOT_R, PIECE_R = 14, 6, 16                            # 물이 튀는 넓이(10분의 1칸): 날, 매듭, 떨어진 조각


def fxo(name, at, floor=True, **a):
    assert name in api3.FX_OUT, name
    return put(at, call(f'fx/out/{name}', a), floor)


def sndo(name, at):
    assert name in api3.SOUNDS_OUT, name
    return put(at, fn(f'fx/snd/out/{name}'))


def events():
    """{클립의 틱: 줄들}. 닫힌 두 손 안에서 몸이 셋째 리그로 넘어가는 것(strip)과 조각이 떨어져 나가는 틱의 rig2/shed 는 엔진의 일이다"""
    blade, shaft = spot(CLIP, EV['blade'], 'blade', FALL_AT), spot(CLIP, EV['snap'], 'grip', SHAFT)
    out = {EV['snap']: [fxo('snap', shaft, False), sndo('snap', shaft)], EV['blade']: [fxo('splash', blade, r=BLADE_R), sndo('blade', blade)], EV['feet']: [fxo('feet', FEET), sndo('feet', FEET)], EV['shut']: [fxo('shut', SHUT), sndo('shut', FRONT)],
           EV['cut']: [fxo('line', FRONT, False), sndo('slash', FRONT)], EV['slip']: [fxo('slide', CUT_AT, False), sndo('slide', CUT_AT)],
           EV['bare']: [*[fxo('splash', p, r=PIECE_R) for p in PIECES[:2]], sndo('crash', PIECES[0])], EV['bare'] + api3.OUT_SINK: [put(p, fn('fx/out/sink'), True) for p in PIECES]}
    for e, (at, wet, down) in api3.OUT_ROPES.items():          # 첫 매듭은 둘째 끈이 풀리는 틱에 물에 닿는다
        out.setdefault(EV[e], []).extend((fxo('rope', at, False), sndo('rope', at)))
        out.setdefault(wet, []).append(fxo('splash', down, r=KNOT_R))
    return out


def build(W):
    w, ev = W.w, events()
    assert tuple(sorted(ev)) == ST.OUT_EV, f'story/api.py: OUT_EV = {tuple(sorted(ev))}'
    w('out/start', ['# 다섯째 북이 터졌다(@s = 몸, drum/burst 의 마지막 줄): 2페이즈가 여기서 끝난다. 모든 것을 거두고, 바람과 음악이 멎고, 이야기의 장면 f 가 시작된다. 장면의 끝이 flow/op/done_f 로 3페이즈(p3/begin)를 부른다',
                    *to_scene('f', OUT, sset('#gv', 0), fn('p2/still'))])
    w('out/scene', ['# 장면 f 가 도는 한 틱(@s = 몸, p2/hook): 장면의 첫 틱까지만 리그를 돌린다(그 뒤로는 장면이 돌린다). 장면이 시작되지 못했거나 멈췄으면 바로 3페이즈의 싸움으로', *in_scene(fn('p3/alone')),
                    f'execute if score #stT st matches ..-1 run {rig2("tick")}', *music_from(ST.LAND_F, L.music(1))])
    w('out/rig', ['# 싸움이 장면에 넘기는 리그(@s = 몸, at 그 자리; 장면이 처음부터 다시 돌 때): 북 다섯이 다 찢어지고 넷만큼 가라앉은 갑주', rig2('spawn'), *[rig2(f'model/drum/{api2.MODELS2["drum"][-1]}'), rig2(f'model/drums/n{len(api2.DRUMS) - 1}')], rig2(f'sink/{len(api2.DRUMS) - 1}'),
                    'scoreboard players operation #y rdRigY = #gy rdRigY', rig2('follow_now')])          # (이미 그만큼 내려가 있다: 다시 도는 장면의 첫 1초에 가라앉아 보이지 않게)
    for t, lines in ev.items():
        names = [k for k, v in EV.items() if v == t] + ['매듭이 물에 닿는다'] * any(t == r[1] for r in api3.OUT_ROPES.values()) + ['조각이 다 가라앉았다'] * (t == EV['bare'] + api3.OUT_SINK)
        w(f'out/ev/{t}', [f'# 갑주가 벗겨지는 클립의 {t}틱(@s = 몸, at 그 자리): {", ".join(names)}', *lines])
