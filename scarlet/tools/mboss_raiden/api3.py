"""라이덴 3페이즈(다섯 손, 큰 칼 한 자루)의 약속표. `api.py`(1페이즈)의 신원 · 이름 · 순간이동 · 번개와 `api2.py`(2페이즈)의 셈을 잇고, 여기에는 3페이즈에만 있는 것을 적는다.

설계는 `tools/dev/plan/raiden/design.md` 4.5, 무엇이 보이는가는 `tools/dev/plan/raiden/motion3.md` 이다.
읽어 들여도 아무 파일도 쓰지 않는다. 아래쪽 검사(`_check`)는 읽을 때마다 돈다.

    python3 tools/mboss_raiden/api3.py --check     표의 검사
    python3 tools/mboss_raiden/api3.py --clips     클립의 이름 · 길이 · 이벤트 · 타를 JSON 으로 (자세 계산기와 리그 생성기가 읽는다)
    python3 tools/mboss_raiden/api3.py --table     설계의 표와 견줄 수 있게 타격의 틱을 적는다

단위는 api.py 와 같다: 거리는 칸, 시간은 틱(0.05초), 각도는 도. 패턴의 틱 `#pt` = 보이는 클립의 틱.
"""
from collections import namedtuple
from pathlib import Path
import json
import sys

try:
    from . import api, api2
except ImportError:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import api
    import api2

CUE, CUE_V, GROUP = api.CUE, api.CUE_V, api.GROUP

# =====================================================================================================================
# 1. 페이즈와 자리. 2페이즈의 `out`(5, 갑주가 벗겨진다)이 끝나면 `p3` 이다
PH3 = {'p3': 6, 'clock': 7, 'seal': 8, 'over': 9}      # `#ph rdm`: 싸움 · 마지막 10 %의 시계 · 봉인이 풀리는 장면(j)이 도는 동안 · 끝의 장면(h)이 도는 동안(out.py). 죽음은 11
D3 = 2.4                                    # 클립은 플레이어가 앞 2.4칸에 서 있다고 두고 쓴다(FAR3 의 클립만 다르다)
FAR3 = {'p3_throw': 7.5, 'p3_rift': 6.5, 'p3_star': 7.5, 'p3_gate': 7.0, 'p3_round': 6.5, 'p3_seal': 14.0, 'p3_ring': 6.5, **{f'p3_lap{n}': 6.5 for n in (1, 2, 3)}}     # 멀리서 하는 클립: 플레이어까지의 거리(p3_throw 의 둘째 · 넷째 타와 p3_gate 의 넷째 타는 D3)
# 이어 치는 동안의 거리와 도는 한도(NEAR FAR STEP BACK LUNGE TURN BODY)는 1페이즈의 것 그대로다. 걷는 일은 거의 없다: 멀면 순간이동한다
MARK = {'seal': 350, 'clock': 100}          # 최대 체력의 천분율: 봉인이 풀리는 장면 · 마지막 시계. 두 곳에서는 넘치는 피해를 버린다
READY = {'len': 40, 'more': 130}            # 시작할 때 다섯 손이 제자리로 가는 동안 가만히 서 있고 받는 피해가 이만큼(%)
OPEN_MORE = 150                             # 빈틈에서 받는 피해가 이만큼(%): 아무 때나 베는 것보다 막아서 연 빈틈에 베는 것이 빠르다
PIPS3 = 20                                  # 균형치의 칸

# =====================================================================================================================
# 2. 부품 29 (그림자 하나 더). 몸 14는 1페이즈의 부품을 그대로 쓰고(같은 UUID, 모델만 rlk:raiden/p3/…), 등 뒤의 것 15와 번개 2는 새로 세운다
BODY_PARTS = api2.BODY_PARTS
BACK_PARTS = ('so_l', 'so_r', 'yoke', 'disc_a', 'disc_b', 'pa1_up', 'pa1_fo', 'pa1_ha', 'pa2_up', 'pa2_fo', 'pa2_ha', 'pa3_up', 'pa3_fo', 'pa3_ha', 'blade')
PARTS3 = BODY_PARTS + BACK_PARTS
BACK_NN = {n: 0x24 + i for i, n in enumerate(BACK_PARTS)}       # 갑주(0x10 ~ 0x20)와 그 번개(0x21 ~ 0x23)의 다음
# 다섯 손. 검은 세 팔은 금빛 원판의 멍에에서 나온다(앞에서 본 각도: 0 = 그녀의 왼쪽, 90 = 위): a1 위 102도, a2 그녀의 오른쪽 아래 222도, a3 그녀의 왼쪽 −18도. r l 은 그녀 자신의 손이다
HANDS = ('a1', 'a2', 'a3', 'l', 'r')
MODELS3 = {f'pa{i}_ha': ('rest', 'grip', 'palm') for i in (1, 2, 3)}     # 쉬는 손(원판 위에 편 손), 자루를 쥔 손, 앞으로 편 손바닥(빈손의 타, 칼 잡는 손)
HOLD = 'a3'                                 # 쉴 때 칼을 든 손: 칼은 그녀의 오른쪽에 곧게 서 있다
# 번개. v_h = 다음에 벨 손(VOLT3 의 follow 에 적힌 손의 부품)에 붙어 그 부품과 똑같은 자리 · 회전으로 움직인다: 클립마다 따라가는 손이 바뀐다. v_b = 칼에 붙은 번개
VOLT_PARTS3 = {'v_h': None, 'v_b': 'blade'}
VOLT_NN3 = {'v_h': 0x33, 'v_b': 0x34}
HAND_PART = {'a1': 'pa1_ha', 'a2': 'pa2_ha', 'a3': 'pa3_ha', 'l': 'fore_l', 'r': 'fore_r'}
SPARK = 8                                   # 벨 손의 번개는 타격 이만큼 앞에 튄다: 읽는 법은 이것 하나다

# =====================================================================================================================
# 3. 클립: 이름 -> (길이, 되풀이 또는 None, {이벤트: 틱})
# h1 h2 … 타격, s<i> 금빛 별(타격 7틱 앞, 앞 타에서 GROUP 틱 넘게 떨어진 타에만), v<i> 보라 별과 노란 고리(막을 수 없음, 타격 12틱 앞), b<i> a<i> 사라지는 틱과 다시 보이는 틱,
# th<i> 칼을 던지는 틱, o<i> 소용돌이가 열리는 틱, open · back 빈틈의 처음과 끝, end 자세를 추스르기 시작하는 틱.
def _seq(hits, dodge=(), after=6, tail=18, **more):
    """hits: 타격의 틱들, dodge: 그 가운데 막을 수 없는 타의 차례(1부터)"""
    e = {}
    for i, t in enumerate(hits, 1):
        if i in dodge:
            e[f'v{i}'] = t - CUE_V
        elif i == 1 or t - hits[i - 2] >= GROUP:
            e[f's{i}'] = t - CUE
        e[f'h{i}'] = t
    e['end'] = hits[-1] + after
    e.update(more)
    return (hits[-1] + tail, None, e)


PASS = (18, 30, 41, 51, 60)                 # 다섯 손으로 다섯 번: 12 · 11 · 10 · 9
PASS7 = (18, 29, 39, 48, 57, 66, 75)        # 35 % 아래: 일곱 번. 11 · 10 · 9 · 9 · 9 · 9
HIDE = {'a': 43, 'b': 52, 'c': 60}          # 엇박의 셋째 타. 칼이 원판 뒤로 사라지고(HIDE_AT) 벨 손에 번개가 튈 때까지 6 · 15 · 23틱. 가장 이른 번개(35)까지 여섯 클립은 똑같은 그림이고, 거기서 `_b` 와 `_c` 는 칼을 아주 거둬들인다
HIDE_AT = 29                                # 칼이 다 숨은 틱
STAR = (16, 30, 43, 55, 66)                 # 다섯 줄의 별: 가로지르는 틱. 사이가 14 · 13 · 12 · 11
STAR_BURST = 80                             # 별이 터지는 틱
STAR_SHOW = 3                               # 별의 순간이동은 짧다: 사라지는 틱 b 에서 3틱 뒤에 보인다(b · 번개 +1 · 옮김 +2 · 보임 +3)
# 창이 나오는 소용돌이의 박자(round 와 시계): 라이덴의 검은 세 손이 돌아가며(THRUST_BY) 제 소용돌이로 찌르고, 찌른 창은 플레이어 둘레의 소용돌이에서 나온다
LEAD = 8                                    # 시계의 빛이 소용돌이에 닿고 나서 창이 닿을 때까지의 틱 = THRUST3['hit']
LAPS = (11, 10, 9)                          # 시계의 세 바퀴: 빛이 한 자리를 가는 틱. 창도 이 사이로 온다. 한 바퀴 = 12자리
THRUST_BY = ('a3', 'a2', 'a1')              # 찌르는 손의 차례


def _lap(d):
    """시계의 한 바퀴: 빛은 플레이어의 뒤 여섯 자리(g1 … g6: 홍련이 막는다)를 지나 앞 여섯 자리(h1 … h6: 플레이어가 막는다)를 간다. 끝난 다음 틱이 다음 바퀴의 0틱이다. 별은 앞의 첫 창에만 뜬다"""
    hs = [LEAD + d * j for j in range(12)]
    return (12 * d, None, {**{f'g{i}': t for i, t in enumerate(hs[:6], 1)}, 's1': hs[6] - CUE, **{f'h{i}': t for i, t in enumerate(hs[6:], 1)}})


def _hide(t, twice, at=HIDE_AT, second=24, more=9):
    return _seq((14, second, t) + ((t + more,) if twice else ()), hide=at, show=t - SPARK)


CLIPS3 = {
    # 서 있기와 걷기: 발과 몸은 1페이즈와 같은 걸음이고, 등 뒤의 원판과 팔과 칼이 늦게 따라온다
    'p3_idle': (56, (0, 56), {}),
    'p3_walk': (14, (0, 14), {'step1': 0, 'step2': 7}),
    'p3_walk_b': (14, (0, 14), {'step1': 0, 'step2': 7}),
    'p3_side_l': (14, (0, 14), {'step1': 0, 'step2': 7}),
    'p3_side_r': (14, (0, 14), {'step1': 0, 'step2': 7}),
    'p3_arrive': (14, None, {}),                                   # 패턴 없이 순간이동해 온 자리에서 자세를 바로 잡는다
    # 갑주가 벗겨진 안에서 다섯 손이 한 자루를 쥐고 서 있다. 손이 하나씩 떨어져 원판으로 돌아간다. go = 싸움이 시작된다
    'p3_ready': (READY['len'], None, {'let1': 10, 'let2': 16, 'let3': 22, 'let4': 28, 'go': 38}),
    # 다섯 손으로 다섯 번 · 일곱 번
    'p3_pass': _seq(PASS),
    'p3_pass7': _seq(PASS7),
    'p3_pass_open': (46, None, {'open': 2, 'back': 36}),
    # 칼과 빈손: 칼은 막고(1 · 3) 빈손은 피한다(2 · 4)
    'p3_empty': _seq((16, 30, 42, 56), dodge=(2, 4)),
    'p3_empty_open': (46, None, {'open': 2, 'back': 36}),
    # 던지고 따라가기: h1 h3 = 날아간 칼이 닿는 틱. b1 ~ a1 머리 위로, fall 떨어지기 시작, b2 ~ a2 다시 멀리, b3 ~ a3 바로 앞으로
    'p3_throw': _seq((18, 32, 50, 62), th1=13, b1=15, a1=20, fall=28, b2=34, a2=39, th2=45, b3=47, a3=52),
    'p3_throw_open': (46, None, {'open': 2, 'back': 36}),
    # 소용돌이의 손: o1 o2 o3 소용돌이가 열린다(그 12틱 뒤가 그 손의 타), h4 = 양옆에서 덮치는 두 손바닥
    'p3_rift': _seq((20, 30, 40, 54), dodge=(4,), o1=8, o2=18, o3=28),
    # 셋째를 퍼펙트로 막았다: 붙들린 팔에 끌려 라이덴이 제 소용돌이로 빨려 들어가고(0 ~ drag), 플레이어 앞의 소용돌이에서 떨어져 나와(out) 엎어진다
    'p3_rift_open': (60, None, {'drag': 3, 'out': 5, 'open': 10, 'back': 50}),
    # 엇박: 두 번 베고 칼을 원판 뒤로 숨긴다. hide 칼이 사라진다, show 벨 손에 번개가 튄다. 35 % 아래에서는 숨겼다가 두 번(hide2)
    **{f'p3_hide_{k}': _hide(t, False) for k, t in HIDE.items()},
    **{f'p3_hide2_{k}': _hide(t, True) for k, t in HIDE.items()},
    'p3_hide_open': (42, None, {'open': 2, 'back': 32}),
    # 칼 잡는 손(욕심): palm ~ palme 검은 손바닥이 펴져 있다. 그동안 평타가 들어오면 p3_caught 로, 아니면 38에 찌른다
    'p3_catch': _seq((38,), palm=11, palme=26),
    'p3_caught': _seq((16,), tail=20, grab=0, free=18),
    'p3_catch_open': (46, None, {'open': 2, 'back': 36}),
    # 소용돌이로 던진 칼: o1 o2 o3 플레이어 둘레의 소용돌이가 열린다(그 12틱 뒤가 그 타), th 칼이 손을 떠나 라이덴 앞의 소용돌이로 들어간다, b1 ~ a1 돌아온 칼을 쥐고 바로 앞으로
    'p3_gate': _seq((22, 34, 45, 63), th=13, o1=10, o2=22, o3=33, b1=48, a1=53),
    # 등을 맞대고: 아홉 틱마다 창 하나. h1 … h4 는 플레이어 앞의 소용돌이에서, 그 사이의 g1 g2 g3 는 뒤에서 나와 홍련이 막는다
    'p3_round': _seq((20, 38, 56, 74), g1=29, g2=47, g3=65),
    # 봉인이 풀린 바로 뒤: 장면 j 가 끝난 자리에서 이어진다. 라이덴은 멀리서 검기를 밀고 홍련이 받치고 있다. h1 = 플레이어가 함께 가르는 틱
    'p3_seal': _seq((30,), after=8, tail=22),
    'p3_seal_open': (72, None, {'open': 2, 'down': 14, 'loop': 34, 'back': 62}),
    # 다섯 줄의 별: 가로지르며 다섯 번, 마지막 뒤에 멈춰 서서 칼끝을 물에 꽂는다(plant). h6 = 별이 터진다(닷지)
    'p3_star': _seq(STAR + (STAR_BURST,), dodge=(6,), after=8, **{f'b{i}': t + 1 for i, t in enumerate(STAR, 1)}, **{f'a{i}': t + 1 + STAR_SHOW for i, t in enumerate(STAR, 1)}, plant=STAR_BURST - 2),
    'p3_star_open': (46, None, {'open': 2, 'back': 36}),
    # 마지막 10 %의 시계: 소용돌이 열두 개가 둘레에 차례로 열리고(open 부터 2틱에 하나, set 에 다 섰다), 세 바퀴를 돈다. 바퀴는 끊기지 않고 이어질 수 있게 첫 자세와 끝 자세가 같다
    'p3_ring': (40, None, {'open': 8, 'set': 34}),
    **{f'p3_lap{n}': _lap(d) for n, d in enumerate(LAPS, 1)},
    # 맞았을 때 (1페이즈와 같은 뜻과 길이)
    'p3_flinch': (10, None, {}),
    'p3_stagger': (14, None, {}),
    'p3_kd_fly': (26, None, {'off': 2, 'land': 11, 'still': 25}),
    'p3_down': (40, (0, 40), {}),
    'p3_rise': (20, None, {}),
    'p3_grog_in': (12, None, {}),
    'p3_grog': (40, (0, 40), {}),
    'p3_grog_out': (20, None, {}),
}
SCENE3 = api.story_clips('p3_')             # 이야기의 장면이 쓰는 다섯 손의 클립: 위의 표에 있는 이름은 같은 표여야 하고(_check), 없는 이름은 장면만의 것이다
CLIPS3.update({k: v for k, v in SCENE3.items() if k not in CLIPS3})
FIRST_ID3 = api2.FIRST_ID2 + len(api2.CLIPS2)
# 원본(raiden/clips3)의 열쇠가 적힌 틱: (길이, 이벤트, 발을 옮기는 틱). 자세 계산기는 이 틱으로 클립을 만들고, 게임에는 위의 표의 틱으로 늘여 튼다(api.WRITTEN 과 같은 뜻)
WRITTEN3 = {
    'p3_pass': (*_seq((18, 28, 37, 45, 52))[::2], ((0, 8), (11, 17), (21, 27), (30, 36), (39, 44), (47, 51))),
    'p3_pass7': (*_seq((18, 27, 35, 42, 48, 54, 60))[::2], ((0, 8), (11, 17), (21, 26), (29, 34), (37, 41), (44, 47), (50, 53), (56, 59))),
    **{f'p3_{"hide2" if two else "hide"}_{k}': (*_hide(t, two, 27, 22, 7)[::2], ((0, 6), (8, 13), (16, 21), (25, t - 9), (t - 7, t - 1), *(((t + 2, t + 6),) if two else ()))) for k, t in (('a', 41), ('b', 50), ('c', 58)) for two in (False, True)},
}

# 갑주가 벗겨지는 클립 (`#ph` 5: 이야기의 장면 f 의 1085 ~ 1211틱, tools/story/scene_f2.py. 체력은 60 % 그대로, 무적). 2페이즈의 리그가 클립 `p2_out` 으로 그리고, `bare` 틱부터 이 페이즈의 리그가 장면의 클립 p3_f3 으로 이어받는다(그 끝이 p3_ready 의 첫 자세다)
#   pop 클립의 처음이다(다섯째 북은 장면 f 가 시작되기 바로 앞에 터졌고 바람과 음악도 그때 멎었다) · snap 언월도의 자루가 금 고리에서 부러진다 · blade 날이 물에 떨어진다 · rope1 rope2 밧줄이 끊어진다 · feet 발이 처음으로 물에 닿는다
#   reach ~ shut 큰 두 손이 양옆에서 와서 감싸 닫힌다 · strip 닫힌 손 안에 이 페이즈의 리그를 세운다 · cut 비스듬한 금 하나가 갑주 전체를 지난다 · slip 윗부분이 미끄러지기 시작한다 · bare 다섯 손이 칼을 쥐고 선 모습이 드러난다
OUT3 = ('p2_out', 126, {'pop': 0, 'snap': 16, 'blade': 26, 'rope1': 36, 'rope2': 44, 'feet': 52, 'reach': 58, 'shut': 78, 'strip': 90, 'cut': 108, 'slip': 114, 'bare': 126})
OUT_ROPES = {'rope1': ((-1.20, 2.00, -.14), 44, (-1.59, 0, .13)), 'rope2': ((.92, 1.49, -.15), 51, (1.27, 0, -.22))}      # 끊어지는 자리(클립의 칸) · 매듭이 물에 닿는 틱 · 그 자리(작은 splash 하나씩)
OUT_CUT = 35.0                              # 금의 기울기(도, 앞에서 보아): 갈라진 원판의 금과 같다(raiden_rig.mjs P3.cut)
OUT_SINK = 24                               # bare 뒤에 남은 조각이 물에 가라앉아 사라질 때까지의 틱. 리그가 아니라 조각마다 마지막 움직임 하나로 간다(rig2/shed)
# 이 장면에만 있는 모델과 부품: 부러진 자루, 떨어지는 날, 감싸 쥔 두 손, 금에서 갈린 반쪽들. 새 부품은 그 틱까지 크기 0 이다. 원판은 cut 틱에 이 페이즈의 disc_a · disc_b 로 바뀐다(맞붙은 채로, 그 뒤 12틱에 제자리로)
OUT_MODELS = {'glaive': ('whole', 'stump'), 'gh_l': ('bent1', 'bent2', 'mid', 'shell', 'shell_lo'), 'gh_r': ('bent1', 'bent2', 'mid', 'shell', 'shell_lo'), 'halo': ('whole', 'torn1', 'torn2', 'lo'), 'drum': ('rim',), 'drums': ('n4',)}
OUT_NN = {'g_blade': 0x35, 'gh_l2': 0x36, 'gh_r2': 0x37, 'halo2': 0x38, 'knot_r': 0x39, 'knot_l': 0x3A}      # knot_r · knot_l: 밧줄이 끊어질 때(rope1 · rope2) 고리에서 떨어지는 매듭. 물에 가라앉은 뒤 50틱 · 58틱에 치운다
OUT_CALLS = {'shed': '2페이즈의 리그가 손을 뗀다(bare 틱): 남은 조각마다 물속으로 가라앉는 마지막 움직임 하나를 주고 OUT_SINK 틱 뒤에 스스로 사라지게 한다. 몸 14 는 rig3/strip 이 이미 넘겨받았다'}
FX_OUT = {'snap': '자루가 부러진다: 나뭇조각과 금 조각 몇 개, 끊어진 자루에서 번개 한 줄기', 'splash': '{r} 큰 것이 물에 떨어진다(날, 조각)', 'rope': '밧줄이 끊어진다: 떨어지는 매듭은 부품(knot_r · knot_l)이 그리므로, 끊어진 자리에서 지푸라기 몇 가닥만 흩어진다. 불꽃은 없다', 'feet': '발에서 물결 하나가 퍼진다', 'shut': '두 손이 닫힌 바람에 물이 바깥으로 밀린다',
          'line': '갑주를 지나는 가는 금(한 틱, 보라빛 번개 한 줄)', 'slide': '잘린 면을 따라 떨어지는 부스러기', 'sink': '조각이 가라앉은 자리의 거품과 물결'}
SOUNDS_OUT = {'snap': '굵은 자루가 부러진다', 'blade': '날이 물에 떨어진다', 'rope': '밧줄이 끊어진다', 'feet': '맨발이 물에 닿는다(아주 작게, 그러나 들린다: 다른 소리가 없다)', 'shut': '큰 두 손이 닫힌다(둔하고 낮게)', 'slash': '한 번의 칼(짧고 마른 소리)', 'slide': '윗부분이 미끄러진다', 'crash': '물에 떨어진다'}

# 발을 옮기는 틱(1페이즈의 MOVES 와 같다): 이 동안에만 발을 떼고, 모듈은 이 동안에만 몸을 민다
MOVES3 = {
    'pass': ((0, 8), (11, 17), (21, 29), (32, 40), (43, 50), (53, 59)),
    'pass7': ((0, 8), (11, 17), (21, 28), (31, 38), (41, 47), (50, 56), (59, 65), (68, 74)),
    'empty': ((0, 7), (10, 15), (18, 28), (33, 41), (45, 54)),
    'throw': ((5, 12), (52, 61)),
    'rift': (),
    'gate_a': ((5, 12), (53, 62)), 'gate_b': ((5, 12), (53, 62)),
    'round': (),
    **{f'{f}_{k}': ((0, 6), (8, 13), (16, 23), (27, HIDE[k] - 9), (HIDE[k] - 7, HIDE[k] - 1), *(((HIDE[k] + 2, HIDE[k] + 8),) if f == 'hide2' else ())) for f in ('hide', 'hide2') for k in HIDE},
    'catch': ((0, 7), (28, 37)),
    'star': ((0, 7),),
}
STILL3 = {'p3_ready': ((0, 38),), 'p3_seal_open': ((0, 62),), 'p3_rift_open': ((5, 50),), 'p3_rift': ((0, 58),), 'p3_round': ((0, 78),), 'p3_seal': ((0, 38),), 'p3_ring': ((0, 40),), **{f'p3_lap{n}': ((0, 12 * d),) for n, d in enumerate(LAPS, 1)}}


def ev(clip, event):
    ln, _loop, evs = CLIPS3[clip]
    return ln if event == 'len' else evs[event]


# =====================================================================================================================
# 4. 타격. by: 칼(또는 빈 손바닥)을 든 손. kind: 어떻게
#   칼: high 위에서 비스듬히 · side 옆에서 가로로 · low 아래에서 올려 · top 머리 위에서 곧게 · thrust 찌르기 · fly 던진 칼 · dash 지나가며 · wave 날린 검기 · spear 소용돌이에서 찔러 나오는 창(by = 제 소용돌이로 찌르는 검은 손).  빈손: palm 옆에서 안으로 후려친다 · clap 두 손바닥이 양옆에서 · burst 물 위의 별
Hit3 = namedtuple('Hit3', 'clip event by kind shape dims dmg kb mode strong lock', defaults=('F', 0, api.LOCK))
PCT3 = {**api2.PCT2, 18: 112, 20: 130}      # 처음 정한 최대 체력의 % -> 계수(지금은 그 약 1.2배를 잃는다: api.POWER)
CUT, WIDE, LINE, PALM = ('sector', (3.7, 75)), ('sector', (4.0, 90)), ('line', (4.6, 2.0)), ('sector', (3.4, 70))
END = api.END
# 칼이 흐르는 차례: 한 타가 끝난 곳에서 다음 손이 받는다. r 오른쪽 위에서 왼쪽 아래로 → a3 왼쪽에서 받아 오른쪽으로 → a2 오른쪽 아래에서 받아 왼쪽 위로 → l 왼쪽 위에서 오른쪽 아래로 → a1 이 뒤로 한 바퀴 돌아 온 칼을 머리 위에서 곧게
FLOW = (('r', 'high'), ('a3', 'side'), ('a2', 'low'), ('l', 'high'), ('a1', 'top'))
FLOW7 = (('r', 'high'), ('a3', 'side'), ('a2', 'low'), ('l', 'high'), ('r', 'low'), ('a3', 'side'), ('a1', 'top'))


def _run(clip, flow, pct, last, shape=None):
    out, prev = [], -99
    for i, (by, kind) in enumerate(flow, 1):
        t, end = CLIPS3[clip][2][f'h{i}'], i == len(flow)
        out.append(Hit3(clip, f'h{i}', by, kind, *(shape or (LINE if kind == 'top' else CUT)), PCT3[last if end else pct], END if end else 0, 'F', 0, api.LOCK if t - prev >= GROUP else api.LOCK_IN))
        prev = t
    return out


HIDE_BY = {'a': ('a2', 'side', 'a3'), 'b': ('a3', 'side', 'a2'), 'c': ('a1', 'high', 'r')}       # 숨긴 칼을 들고 나오는 손, 꼴, 두 번일 때 되돌아 베는 손


def _hidden(k, twice):
    c = f'p3_hide{"2" if twice else ""}_{k}'
    by, kind, then = HIDE_BY[k]
    hs = [Hit3(c, 'h1', 'r', 'high', *CUT, PCT3[4], 0), Hit3(c, 'h2', 'a3', 'side', *CUT, PCT3[4], 0), Hit3(c, 'h3', by, kind, *WIDE, PCT3[7 if twice else 10], 0 if twice else END)]
    return hs + ([Hit3(c, 'h4', then, 'side', *WIDE, PCT3[7], END, 'F', 0, api.LOCK_IN)] if twice else [])


HITS3 = {
    'pass': _run('p3_pass', FLOW, 4, 7),
    'pass7': _run('p3_pass7', FLOW7, 4, 7),
    'empty': [Hit3('p3_empty', 'h1', 'r', 'high', *CUT, PCT3[6], 0), Hit3('p3_empty', 'h2', 'a3', 'palm', *PALM, PCT3[7], 0, 'S'),
              Hit3('p3_empty', 'h3', 'r', 'side', *CUT, PCT3[6], 0), Hit3('p3_empty', 'h4', 'a2', 'palm', *PALM, PCT3[7], END, 'S')],
    'throw': [Hit3('p3_throw', 'h1', 'r', 'fly', 'fly', (1.1,), PCT3[5], 0), Hit3('p3_throw', 'h2', 'a1', 'top', 'disc', (2.8,), PCT3[8], 0, 'F', 0, 6),
              Hit3('p3_throw', 'h3', 'r', 'fly', 'fly', (1.1,), PCT3[5], 0), Hit3('p3_throw', 'h4', 'r', 'side', *WIDE, PCT3[7], END)],
    'rift': [Hit3('p3_rift', 'h1', 'a3', 'side', 'rift', (2.2,), PCT3[5], 0), Hit3('p3_rift', 'h2', 'a2', 'side', 'rift', (2.2,), PCT3[5], 0),
             Hit3('p3_rift', 'h3', 'a1', 'top', 'rift', (2.2,), PCT3[5], 0), Hit3('p3_rift', 'h4', 'l', 'clap', 'rift', (2.6,), PCT3[8], END, 'S')],
    **{f'{f}_{k}': _hidden(k, f == 'hide2') for f in ('hide', 'hide2') for k in HIDE},
    'catch': [Hit3('p3_catch', 'h1', 'r', 'thrust', *LINE, PCT3[10], END)],
    'caught': [Hit3('p3_caught', 'h1', 'a1', 'top', *LINE, PCT3[10], END)],
    **{f'gate_{k}': [*(Hit3('p3_gate', f'h{i}', 'r', 'fly', 'rift', (2.2,), PCT3[5], 0) for i in (1, 2, 3)), Hit3('p3_gate', 'h4', 'r', 'side', *WIDE, PCT3[7], END)] for k in 'ab'},
    'round': [Hit3('p3_round', f'h{i}', THRUST_BY[2 * (i - 1) % 3], 'spear', 'rift', (2.2,), PCT3[7 if i == 4 else 5], END if i == 4 else 0) for i in (1, 2, 3, 4)],
    'seal': [Hit3('p3_seal', 'h1', 'r', 'wave', 'wave', (5.0,), PCT3[20], END, 'F', 1, 10)],
    **{f'lap{n}': [Hit3(f'p3_lap{n}', f'h{i}', THRUST_BY[(i + 5) % 3], 'spear', 'rift', (2.6,), PCT3[5], 0) for i in range(1, 7)] for n in (1, 2, 3)},
    'star': [Hit3('p3_star', f'h{i}', by, 'dash', 'line', (9.0, 2.4), PCT3[5], 0, 'F', 0, 4) for i, by in enumerate(('r', 'a3', 'a2', 'l', 'a1'), 1)] + [Hit3('p3_star', 'h6', 'r', 'burst', 'disc', (4.5,), PCT3[8], END, 'S', 0, 10)],
}
STARS3 = {f'lap{n}': 'first' for n in (1, 2, 3)}      # 이 패턴들은 별이 첫 타에만 뜬다: 박자는 도는 빛이 알려 준다. 적지 않은 것은 s<i> 가 있는 타마다

# 던진 칼: 던지는 틱 th<i> 에 손을 떠나 ticks 틱 만에 플레이어에 닿는다(빠르기 = 거리 ÷ ticks, 한도 cap). 옆으로 돌며 날고, 닿거나 지나치면 번개가 되어 up 칸 위로 튀어 오른다. 리그의 blade 는 th<i> ~ a<다음> 동안 감춰져 있다
FLY3 = {'throw': {'on': ('th1', 'th2'), 'hit': ('h1', 'h3'), 'ticks': 5, 'cap': 2.4, 'y': 1.25, 'half': 1.1, 'lock': 1, 'up': 3.0}}
# 소용돌이의 손: 라이덴은 6.5칸 앞에(SPOTS3 의 away) 선 채로 검은 팔을 몸 옆과 머리 위의 작은 소용돌이(own)에 넣고, 팔은 플레이어 둘레의 소용돌이(at)에서 나온다. 각도는 화면에서(+ 오른쪽), 자리는 플레이어에서(각도, 거리, 높이). 옆의 둘은 칼날이 그를 지나고 손과 자루는 옆에 남을 만큼 멀다. 잠그기 전까지 플레이어를 따라간다
RIFT3 = {'r': 0.8, 'open': 12, 'shut': 6, 'lock': 5, 'at': {'h1': ((62, 3.1, 2.4),), 'h2': ((-62, 3.1, 1.7),), 'h3': ((0, 1.6, 3.2),), 'h4': ((78, 1.6, 1.3), (-78, 1.6, 1.3))},
         'by': {'h1': 'a3', 'h2': 'a2', 'h3': 'a1', 'h4': ('a3', 'a2')}, 'pull': 'h3',
         'own': {'a1': (-.05, 4.35, .05), 'a2': (-1.75, 2.05, .25), 'a3': (1.80, 2.05, .25)}}      # 라이덴 쪽의 소용돌이 셋: 그 팔이 들어가는 자리(그녀에서, 클립의 칸). 리그 · 효과 · 클립이 함께 쓴다(round 와 시계도)
# 소용돌이로 던진 칼: 칼은 라이덴 앞의 소용돌이(own, 1틱에 열린다)로 들어가 gone 에 사라지고, 타마다 플레이어 둘레의 소용돌이(at: 그의 앞 gate.py 의 PASS 칸에서 잰 화면의 각도, 거리)에서 fly 틱 앞에 나와 그의 앞을 지나 맞은편 소용돌이로 들어간다. own 은 높이 떠 있다: 카메라의 줄에 와도 그의 머리 위로 보인다.
# 들어오는 소용돌이는 타의 open 틱 앞, 맞은편은 exit 틱 앞에 열리고, 둘 다 lock 틱 앞까지 플레이어를 따라간다. 막힌 칼도 멈추지 않는다: 불티만 튀고 맞은편으로 들어간다. b 는 왼쪽과 오른쪽이 바뀐 것이다
# her: 같은 타를 홍련이 막을 때의 소용돌이(각도, 거리). 그녀의 클립의 틀에서 재고(ally.FRAME), 왼쪽(-)의 것은 her_left 만큼 옮긴 데서 잰다: 화면의 가장자리에 열리고, 그녀의 칼이 받는 자리는 클립의 것 그대로다
GATE3 = {'own': (-1.5, 2.4, 1.7), 'first': 1, 'gone': 16, 'y': 1.5, 'open': RIFT3['open'], 'exit': 6, 'lock': RIFT3['lock'], 'fly': 3,
         'at': {'gate_a': {'h1': (80, 3.4), 'h2': (-100, 3.0), 'h3': (100, 3.0)}, 'gate_b': {'h1': (-80, 3.4), 'h2': (100, 3.0), 'h3': (-100, 3.0)}},
         'her': {'gate_a': {'h2': (-95, 2.4), 'h3': (135, 2.4)}, 'gate_b': {'h2': (135, 2.4), 'h3': (-95, 2.4)}}, 'her_left': (.34, -.74)}
# 등을 맞대고: 창이 나오는 소용돌이(플레이어에서 화면의 각도, 거리, 높이). h 는 플레이어가, g 는 홍련이 막는다. 플레이어의 것은 높이 떠 있다: 원판이 뒤에 선 라이덴도 옆의 홍련도 가리지 않고, 창끝(3.4칸)은 그의 가슴 0.4칸 앞에서 멎는다. 마지막은 머리 위 앞에서 내려찌른다
ROUND3 = {'at': {'h1': (-42, 3.0, 3.4), 'g1': (140, 2.6, 1.8), 'h2': (42, 3.0, 3.4), 'g2': (-140, 2.6, 1.8), 'h3': (-42, 3.0, 3.4), 'g3': (140, 2.6, 1.8), 'h4': (0, 2.9, 3.6)}, 'open': RIFT3['open'], 'lock': RIFT3['lock']}
# 시계: 소용돌이 n 개가 반지름 r 로 선다. 첫 자리(k = 0)는 시작할 때 카메라가 보는 쪽에서 오른쪽으로 first 도, 그다음은 시계 방향으로 step 도씩. 높이는 맨 앞이 y[0], 맨 뒤가 y[1](뒤의 것도 화면에 보이게). 빛은 k = back 에서 시작해 한 바퀴를 돈다
# 바퀴마다 need 타 이상 막으면(막기 둘째 단계 · 퍼펙트 패링 · 퍼펙트 닷지) 라이덴이 제 소용돌이에서 끌려 나온다. 그 빈틈에서 받는 피해가 more(%), 체력은 floor(천분율)까지만 내려간다. 셋째 빈틈에서 체력이 바닥에 닿은 타, 또는 그 빈틈의 끝이 끝의 장면을 부른다
CLOCK3 = {'n': 12, 'first': 15, 'step': 30, 'back': 3, 'r': 3.4, 'y': (2.2, 3.6), 'stay': 0.5, 'need': 5, 'more': 300, 'floor': (66, 33, 10), 'stand': (6.8, 20)}
# 오프닝의 검기: 장면 j 에서 라이덴이 날렸고, 홍련이 왼손과 칼로 받치고 있다. h1 에 2단계 이상으로 막으면 둘로 갈라져 양옆으로 지나가고, 그러지 못했으면(1단계 · 맞음 · 닷지) 플레이어를 지나간 뒤 홍련이 혼자 가른다
WAVE3 = {'seal': {'on': None, 'hit': 'h1', 'half': 5.0, 'keep': 24, 'hold': 2.6}}      # hold: 네 번 밀고 들어온 검기가 24틱부터 플레이어 앞 이만큼에 있다. 처음은 seal.py 의 HOLD(2.9칸)다
# 다섯 줄의 별: 가로지르기의 처음 자리(플레이어에서 화면의 각도, 거리). 지나간 자리마다 물 위에 가는 번개 한 줄(길이 len, 플레이어의 자리를 가운데로)이 남고, 다섯째 뒤 v6 부터 밝아져 h6 에 한꺼번에 터진다. 가운데 = 다섯 줄이 만난 자리(지금 플레이어의 자리를 v6 에 잠근다)
# 다섯째 뒤 a5 에는 물 위 fall 칸에 칼끝을 아래로 한 채 나타나 떨어지며 plant 에 꽂는다(높이는 클립이 그린다). v6 의 보라 별은 아직 몸이 없는 그 자리, 칼끝이 나타날 곳에 뜬다
STAR3 = {'at': (0, -42, 42, -21, 21), 'd': 7.5, 'len': 16.0, 'stop': 1.5, 'past': 5.0, 'ticks': 3, 'fall': 2.0}
DROP3 = {'air': 1.2, 'land': api.DROP['land']}      # p3_throw 의 내려찍기: 나타날 때의 발의 높이(클립의 `air`, 머리는 3.4칸쯤: 더 높으면 감은 칼과 금빛 별이 화면 위로 나간다)와 떨어지는 자리

# =====================================================================================================================
# 5. 패턴. tid 는 시험 번호이기도 하다. win: 빈틈을 주는 조건. 'last' 마지막 타를 퍼펙트로 · 'all' 네 번을 다 맞춤(칼은 퍼펙트 패링, 손바닥은 퍼펙트 닷지) · 'third' 셋째를 퍼펙트로 · 'burst' 별을 퍼펙트 닷지 · 'skill' 베타 스킬로 끊음 · 'lap' 한 바퀴를 막음(CLOCK3)
# pre: 시작하기 전에 순간이동할 자리(api.SPOTS 와 아래 SPOTS3). always: 거리와 상관없이 순간이동으로 시작한다
Pat3 = namedtuple('Pat3', 'key tid name clip win open rng pre always')
PATTERNS3 = [
    Pat3('pass', 31, '다섯 손으로 다섯 번', 'p3_pass', 'last', 'p3_pass_open', (0.0, 3.8), 'front', False),
    Pat3('pass7', 32, '다섯 손으로 일곱 번', 'p3_pass7', 'last', 'p3_pass_open', (0.0, 3.8), 'front', False),
    Pat3('empty', 33, '칼과 빈손', 'p3_empty', 'all', 'p3_empty_open', (0.0, 3.8), 'front', False),
    Pat3('throw', 34, '던지고 따라가기', 'p3_throw', 'last', 'p3_throw_open', (6.0, 9.0), 'mid', False),
    Pat3('rift', 35, '소용돌이의 손', 'p3_rift', 'third', 'p3_rift_open', (5.5, 7.5), 'away', False),
    Pat3('hide_a', 36, '엇박 (이르게)', 'p3_hide_a', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False),
    Pat3('hide_b', 41, '엇박', 'p3_hide_b', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False),
    Pat3('hide_c', 42, '엇박 (늦게)', 'p3_hide_c', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False),
    Pat3('hide2_a', 43, '엇박 두 번 (이르게)', 'p3_hide2_a', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False),
    Pat3('hide2_b', 46, '엇박 두 번', 'p3_hide2_b', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False),
    Pat3('hide2_c', 47, '엇박 두 번 (늦게)', 'p3_hide2_c', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False),
    Pat3('catch', 37, '칼 잡는 손', 'p3_catch', 'skill', 'p3_catch_open', (0.0, 4.5), None, False),
    Pat3('caught', 38, '붙잡힌 칼', 'p3_caught', None, None, (0.0, 4.5), None, False),
    Pat3('gate_a', 48, '소용돌이로 던진 칼', 'p3_gate', 'last', 'p3_throw_open', (5.5, 8.0), 'away', False),
    Pat3('gate_b', 49, '소용돌이로 던진 칼 (반대로)', 'p3_gate', 'last', 'p3_throw_open', (5.5, 8.0), 'away', False),
    Pat3('round', 56, '등을 맞대고', 'p3_round', 'last', 'p3_rift_open', (5.5, 7.5), 'away', False),
    Pat3('seal', 44, '봉인이 풀린 뒤의 한 번', 'p3_seal', 'last', 'p3_seal_open', (0.0, 60.0), None, False),
    Pat3('star', 45, '다섯 줄의 별', 'p3_star', 'burst', 'p3_star_open', (6.0, 9.0), 'mid', False),
    *[Pat3(f'lap{n}', 50 + n, f'시계 {n}바퀴', f'p3_lap{n}', 'lap', None, (0.0, 60.0), None, False) for n in (1, 2, 3)],
]
PAT3 = {p.key: p for p in PATTERNS3}
FAMILY3 = {'pass': ('pass', 'pass7'), 'hide': ('hide_a', 'hide_b', 'hide_c'), 'hide2': ('hide2_a', 'hide2_b', 'hide2_c'), 'gate': ('gate_a', 'gate_b')}
# 고를 때는 하나로 센다. 봉인이 풀린 뒤에는 pass → pass7, hide → hide2. 엇박은 처음이 언제나 b, 그 뒤는 셋 가운데 하나(방금 것은 빼고). gate 는 둘 가운데 하나
OPEN_LEN3 = {'pass': 34, 'pass7': 34, 'empty': 34, 'throw': 34, 'rift': 40, **{f'{f}_{k}': 30 for f in ('hide', 'hide2') for k in HIDE}, 'catch': 34, 'seal': 60, 'star': 34, 'gate_a': 34, 'gate_b': 34, 'round': 40}
WAIT_OPEN = {'seal': {'near': 3.6, 'most': 60, 'loop': (14, 34)}}     # 멀리서 휘청한 라이덴은 플레이어가 near 칸 안에 올 때까지(길어야 most 틱) loop 의 자세를 되풀이하고, 그때부터 나머지 빈틈이 흐른다
FIRST3 = ('pass', 'gate', 'empty', 'rift', 'hide')       # 처음 다섯의 차례
AFTER3 = ('round', 'star')                  # 봉인이 풀린 뒤 처음 둘의 차례
WEIGHTS3 = {'pass': (3, 3), 'gate': (3, 2), 'empty': (3, 2), 'throw': (2, 1), 'rift': (2, 2), 'hide': (3, 3), 'star': (0, 3), 'round': (0, 4)}       # 그 뒤의 무게 (봉인이 풀리기 전, 풀린 뒤). 방금 쓴 것은 0
RANGED3 = ('gate', 'throw', 'rift', 'star', 'round')      # 잇달아 나오지 않는다
OUT_CHANCE3 = {'pass': 40, 'empty': 30, 'throw': 25, 'gate': 25, 'rift': 0, 'hide': 35, 'star': 0, 'round': 0, 'catch': 40}                  # 패턴이 끝난 뒤 이 확률(%)로 물러난다(api.OUT 과 같다)
REST3 = (6, 10)                             # 빈틈 없이 끝난 패턴 뒤에 쉬는 틱
GREED3 = {'chance': 60, 'cool': 400}        # 욕심: 콤보의 넷째 타가 들어오면 이 확률로 catch 가 바로 시작한다
SEAL3 = {'pips': 3}                         # 봉인이 풀린 뒤의 한 번을 퍼펙트로 막으면 균형 세 칸(2단계로 막으면 빈틈만 온다). 한 번뿐이고 스킬이 끊지 못한다
CATCH3 = {'palm': (11, 26), 'at': 1.42, 'hold': 16}       # 손바닥이 펴져 있는 틱, 라이덴의 왼쪽으로 떨어진 거리, 붙잡힌 뒤 타격까지
# 홍련(봉인이 풀린 뒤부터 시계의 끝까지 함께 싸운다). 클립은 tools/story/clips/al.json, 동작은 tools/scarlet_op_al.mjs. 표식은 카메라가 보는 쪽을 보고(소용돌이로 던진 칼과 등을 맞대고에서는 거기서 왼쪽으로 조금 돈 쪽: ally.py 의 FRAMES, 시계에서는 고리의 가운데에서 뒤를 본다), 바깥을 보는 몸은 클립이 그린다
# home: 화면에서 플레이어의 오른쪽과 뒤로 떨어진 칸(거기에 라이덴이 있거나 설 수 없으면 라이덴 쪽에서 본 오른쪽, 그다음은 왼쪽, 경기장의 끝을 등지고 있으면 옆: 왼쪽과 옆에서는 막지 않고 서 있기만 한다). 플레이어가 near 넘게 움직였거나 보는 쪽이 turn 도 넘게 돌았으면 al_step 으로 곁에 다시 선다(패턴 가운데에는 방향이 60도 안으로 바뀌었을 때만). far 보다 멀어졌거나 카메라 앞을 가리면 꽃잎으로 옮겨 선다
# guard: 그 타와 같은 틱에 옆에서 온 창 하나를 그녀가 막는다: 그 타의 12틱 앞에 그녀가 설 자리를 정하고(ally/ask), 8틱 앞에 이 클립을 틀고 창(arm/t<i>s)을 부른다. 창은 그 자리에서 본 그녀의 클립의 틀에서 from(플레이어가 서 있을 자리의 오른쪽 · 앞 · 높이)에 나온다. round 와 시계의 g<i> 도 그녀가 막는다(al_round, al_lap<n>)
# take: 플레이어의 것이 아니라 그녀가 막는 타(판정이 없다). away: 이 패턴 동안은 꽃잎으로 사라져 있다
# cut: 패턴의 끝을 퍼펙트로 막으면 빈틈의 at 틱에 라이덴을 한 번 벤다(al_dash; 최대 체력의 천분율 hp, 체력의 바닥 아래로는 내려가지 않는다)
ALLY3 = {'home': (2.2, 1.0), 'near': 1.2, 'turn': 35, 'far': 4.0, 'from': (3.7, .4, 2.2), 'aim': 1.1,
         'guard': {'pass7': {3: 'al_b1', 6: 'al_b2'}, 'empty': {1: 'al_b2', 3: 'al_b3'}, 'hide2_a': {2: 'al_b1'}, 'hide2_b': {2: 'al_b3'}, 'hide2_c': {2: 'al_b2'}},
         'take': {'gate_a': (2, 3), 'gate_b': (2, 3)}, 'away': ('rift', 'star'), 'cut': {'at': 10, 'hp': 10}}
AL3 = {k: (n, tuple(loop) if loop else None, ev_) for k, (n, loop, ev_) in json.loads((Path(__file__).resolve().parents[1] / 'story/clips/al.json').read_text(encoding='utf-8'))['hr'].items()}      # 홍련의 클립: 길이, 되풀이, 이벤트
CAM3 = {'play': 3.5, 'ally': 4.5, 'clock': 6.0, 'step': 0.1}      # 플레이 카메라의 거리(칸)와 한 틱에 바뀌는 몫. 싸움을 떠나는 길마다 play 로 돌려놓는다

# =====================================================================================================================
# 6. 순간이동. 차례는 api.BLINK 그대로다(별의 넷만 STAR_SHOW). 각도는 화면에서, + 가 오른쪽. 화면의 가운데 줄에서 LEAST(blink.py)보다 가까이 서지 않는다: 아바타가 가린다
SPOTS3 = {
    'away': (6.5, ('her', 22)),             # 소용돌이의 손, 소용돌이로 던진 칼, 등을 맞대고
}
BLINKS3 = {'p3_throw': {'b1': 'above', 'b2': 'mid', 'b3': 'front'}, 'p3_gate': {'b1': 'front'}, 'p3_star': {**{f'b{i}': 'star' for i in (1, 2, 3, 4)}, 'b5': 'stop'}}     # star = STAR3['at'] 의 다음 자리

# =====================================================================================================================
# 7. 부르는 이름
FP3 = {
    '#sld': '1 = 봉인이 풀렸다: 체력 35 % 아래, 홍련이 함께 싸운다', '#lap': '시계의 바퀴(1 2 3, 0 = 아직)', '#rok': '이 바퀴에서 막은 타의 수', '#hdn': '엇박을 쓴 수', '#hdl': '방금 쓴 엇박(1 2 3)', '#cgt': '1 = 이 손바닥에 칼이 잡혔다', '#own': '멀리서 휘청한 라이덴이 기다린 틱',
    '#rfx': '소용돌이가 겨눈 자리 x(백분의 1칸)', '#rfz': '소용돌이가 겨눈 자리 z', '#stx': '별의 가운데 x(백분의 1칸)', '#stz': '별의 가운데 z', '#gr3': '칼 잡는 손이 다시 나올 수 있을 때까지의 틱',
}
RIG3_ROOT = 'boss/raiden/rig3'              # 셋째 리그(부품 29 + 번개 2). 목표는 앞의 둘과 함께 쓴다: 한 번에 하나만 산다
RIG3_CALLS = {**{k: v for k, v in api2.RIG2_CALLS.items() if k != 'armor'}, 'strip': '2페이즈의 리그에서 넘어온다: 몸 14의 모델을 바꾸고 등 뒤의 것 15와 번개 2를 p3_ready 의 자세로 세운다'}
RIG3_MACRO = {'outline': '{c, t}: 칠 빈손에만 윤곽선(막을 수 없는 빈손의 타)'}
# play/<클립> · volt/v_b/<off low high> · volt/v_h/<off high>(따라가는 손은 클립이 정한다). 검은 손의 모습(MODELS3)은 클립이 스스로 바꾼다
# arm/<h1|h2|h3|h4r|h4l>: 소용돌이에서 나오는 팔. 부르는 자리(소용돌이의 가운데)와 방향(플레이어 쪽)에 아래팔 · 손 · 칼(h4 는 손바닥)을 세우고, 스스로 RIFT3 의 틱에 맞춰 나와서 베고 들어간다. arm/<t1|t2|t3>: 소용돌이에서 곧게 찔러 나오는 창(아래팔 · 손 · 1페이즈의 창, THRUST3 의 틱). 셋을 돌려 쓴다. arm/clear 로 치운다
ARM3 = {'len': 22, 'out': 3, 'hit': 12, 'in': 16}          # 소용돌이가 열린 틱부터: 팔이 나오기 시작 · 타격 · 들어가기 시작
THRUST3 = {'len': 14, 'out': 2, 'hit': LEAD, 'in': 10, 'reach': 3.4, 'short': 1.9}      # 찌르는 창: 부른 틱부터. reach = 창끝이 타격의 틱에 소용돌이에서 나와 있는 길이(칸). 시계의 반지름이다. arm/t<i>s 는 홍련이 막는 창이다: short 까지만 나온다(그 끝이 그녀의 칼에 걸린다)
TRACK3 = 'tools/raiden3_track.json'         # 화면에 보이는 자리(raiden2_track 과 같은 꼴). 이름: tip base butt grip (칼), palm_a1 palm_a2 palm_a3 palm_l palm_r head chest


def _volt3(key):
    """벨 손의 번개: 타마다 SPARK 틱 앞부터 1틱 앞까지, 두 타가 겹치면 앞의 것을 자른다. 칼의 번개: 타의 3틱 앞부터 2틱 뒤까지 튀고 그 사이는 기어 다닌다. (부품, 따라가는 손 또는 None, 처음, 끝, 세기)"""
    hs = [(ev(h.clip, h.event), h) for h in HITS3[key] if h.kind not in ('fly', 'wave', 'burst', 'clap', 'spear')]
    if not hs:
        return ()
    out = [('v_b', None, 2, hs[-1][0] + 5, 'low')]
    for i, (t, h) in enumerate(hs):
        t0, t1 = max(2, t - SPARK), t - 1 if h.kind != 'palm' else t + 2
        out.append(('v_h', h.by, max(t0, hs[i - 1][0]) if i else t0, t1, 'high'))
        if h.kind != 'palm':
            out.append(('v_b', None, t - 3, t + 2, 'high'))
    return tuple(out)


def _thrusts(clip):
    """창을 찌르는 틱과 손: 플레이어의 것(h)과 홍련의 것(g)을 한 줄로"""
    ts = sorted(t for k, t in CLIPS3[clip][2].items() if k[0] in 'gh' and k[1:].isdigit())
    return [(t, THRUST_BY[i % 3]) for i, t in enumerate(ts)]


def _volt_spears(clip):
    """찌를 손의 번개: 찌르기의 SPARK 틱 앞부터 1틱 앞까지. 앞의 것과 겹치면 뒤의 것이 이긴다"""
    ts = _thrusts(clip)
    return (('v_b', None, 0, CLIPS3[clip][0] - 1, 'low'), *(('v_h', by, max(0, t - SPARK), t - 1, 'high') for t, by in ts))


# 번개: 클립마다 (부품, 따라가는 손, 처음 틱, 끝 틱, 세기). 그 밖의 틱은 off. 뒤의 줄이 이긴다. 칼이 손을 떠나 있거나 숨은 동안의 v_b 는 리그가 칼과 함께 감춘다
VOLT3 = {**{HITS3[k][0].clip: _volt3(k) for k in HITS3 if k not in ('throw', 'rift', 'gate_a', 'gate_b', 'round', 'seal', 'lap1', 'lap2', 'lap3')},
         'p3_throw': (('v_b', None, 2, 12, 'low'), ('v_h', 'r', 5, 12, 'high'), ('v_b', None, 20, 28, 'low'), ('v_h', 'a1', 24, 31, 'high'), ('v_b', None, 29, 34, 'high'), ('v_b', None, 39, 44, 'low'), ('v_h', 'r', 39, 44, 'high'),
                      ('v_h', 'r', 54, 61, 'high'), ('v_b', None, 52, 58, 'low'), ('v_b', None, 59, 64, 'high')),
         'p3_rift': (('v_b', None, 2, 7, 'low'), ('v_h', 'a3', 4, 9, 'high'), ('v_h', 'a2', 14, 19, 'high'), ('v_h', 'a1', 24, 29, 'high')),
         'p3_gate': (('v_b', None, 2, 12, 'low'), ('v_h', 'r', 5, 12, 'high'), ('v_b', None, 53, 59, 'low'), ('v_h', 'r', 55, 62, 'high'), ('v_b', None, 60, 65, 'high')),
         'p3_round': _volt_spears('p3_round'), **{f'p3_lap{n}': _volt_spears(f'p3_lap{n}') for n in (1, 2, 3)}, 'p3_ring': (('v_b', None, 0, 39, 'low'),),
         'p3_seal': (('v_b', None, 0, 32, 'high'), ('v_b', None, 33, 51, 'low')),
         'p3_ready': (('v_b', None, 0, 38, 'low'),), 'p3_arrive': (('v_b', None, 0, 8, 'low'),)}

# 효과와 소리 (boss/raiden/fx/p3/<이름>, boss/raiden/fx/snd/p3/<이름>): 부르는 자리와 방향에서 난다. 1페이즈의 것(api.FX, api.SOUNDS)도 그대로 쓴다. 바닥은 물이다
FX3 = {
    'vortex': ('t',),             # 작은 보라색 소용돌이(반지름 RIFT3['r']): 부른 자리에서 보는 쪽을 향해 선다. 4틱에 열리고 t 틱 뒤에 4틱에 걸쳐 닫힌다. 일심정토로 통하는 문의 소용돌이와 같은 그림
    'thrown': (),                 # 옆으로 돌며 나는 큰 칼. 태그 rlk_rd_tb. 모듈이 tp 로 옮기고 kill 하면 없어진다
    'bounce': (),                 # 칼이 번개가 되어 위로 튀어 오른다. 5틱
    'charge': (),                 # 칼에 떨어지는 번개(오프닝의 그림). 지금은 부르는 곳이 없다
    'pillar': (),                 # 하늘까지 선 보라색 빛기둥(오프닝의 것과 같은 그림) 18틱. 지금은 부르는 곳이 없다
    'wave': (),                   # 오프닝의 거대한 검기. 태그 rlk_rd_wv. 모듈이 옮긴다
    'wave_split': (),             # 플레이어 앞에서 둘로 갈라져 양옆으로 지나간다
    'trace': ('i',),              # 별의 한 줄: 부른 자리(플레이어의 자리)와 방향으로 물 위에 가늘게 남는다. 태그 rlk_rd_st
    'star': (),                   # 다섯 줄이 한꺼번에 터진다: 줄마다 번개가 솟고 가운데가 가장 높다
    'pass': (),                   # 칼이 손을 옮긴다: 작은 불티
    'ring': ('i',),               # 시계의 소용돌이 i(0 ~ 11): 부른 자리에서 보는 쪽을 향해 열려 ring_shut 까지 돈다. 태그 rlk_rd_rg, rlk_rd_rg<i>
    'ring_flare': ('i',),         # 빛이 닿은 소용돌이가 한 번 밝아진다
    'ring_shut': (),              # 열두 개가 함께 닫힌다
    'light': (),                  # 시계를 도는 보라색 빛. 태그 rlk_rd_lt. 모듈이 tp 로 옮긴다(teleport_duration 은 모듈이 적는다)
    'ally_block': (),             # 홍련의 칼이 막은 자리: 쇠의 불티와 붉은 꽃잎 몇 장
    'ally_cut': (),               # 홍련이 벤 자국: 붉은 칼자국 하나
}
GHOST3 = {'out': (), 'in': (), 'clear': ()}               # 순간이동의 허물 (boss/raiden/ghost3/**): 몸과 칼만 가로로 갈라져 흩어진다 · 모인다. 검은 팔과 원판은 번개로 흩어진다(fx burst)
SOUNDS3 = {
    'pass': '칼이 손을 옮긴다(쇠, 작게)', 'swing': '큰 칼이 난다', 'swing_big': '마지막 타', 'palm': '번개를 쥔 빈손이 난다', 'strike': '큰 칼이 막혔다', 'strike_palm': '빈손이 스쳤다', 'grab': '칼을 붙잡혔다', 'bend': '손이 꺾인다',
    'throw': '칼을 던진다', 'fly': '돌며 나는 칼', 'bounce': '칼이 번개로 튄다', 'vortex_open': '소용돌이가 열린다', 'vortex_shut': '닫힌다', 'grip': '손이 자루를 쥔다(다섯 번, 점점 낮게, 번개와 함께). 지금은 부르는 곳이 없다', 'pillar': '빛기둥. 지금은 부르는 곳이 없다',
    'wave': '거대한 검기가 떠난다. 지금은 부르는 곳이 없다', 'wave_run': '검기가 물을 가르며 온다', 'wave_split': '검기가 갈라진다', 'trace': '물 위에 남는 번개', 'star': '별이 터진다',
    'thrust': '소용돌이에서 창이 찔러 나온다(짧고 마르게)', 'ring_open': '시계의 소용돌이 하나가 열린다(열두 번, 점점 높게)', 'ring_shut': '열두 개가 함께 닫힌다', 'lap': '한 바퀴를 다 막았다(낮은 종 하나)',
    'ally_in': '홍련이 꽃잎에서 내려선다', 'ally_out': '꽃잎이 되어 사라진다', 'ally_block': '홍련의 칼이 막는다', 'ally_cut': '홍련이 벤다',
}
TESTS3 = {80: '갑주가 벗겨지는 장면부터', 81: '3페이즈의 처음', 83: '체력 35 %(봉인이 풀리는 장면부터)', 84: '싸움의 끝(마지막 결투의 장면부터)', 85: '봉인이 풀린 바로 뒤(장면 없이, 홍련과 함께)', 86: '마지막 10 %의 시계'}
# 3페이즈 패턴의 번호(PATTERNS3 의 tid)를 다른 페이즈에서 부르면 81 을 먼저 한다


# =====================================================================================================================
# 8. 검사
def hit_ticks(key):
    return tuple(ev(h.clip, h.event) for h in HITS3[key])


def _check():
    assert set(HITS3) == set(PAT3)
    assert not set(CLIPS3) & (set(api.CLIPS) | set(api2.CLIPS2))
    nn = [*BACK_NN.values(), *VOLT_NN3.values(), *OUT_NN.values()]
    assert len(set(nn)) == len(nn) and not set(nn) & {*api2.ARMOR_NN.values(), *api2.VOLT_NN.values(), api.SHADOW_NN} and max(nn) < api.SHADOW_NN
    used = set(api.TESTS) | {p.tid for p in api.PATTERNS} | set(api2.TESTS2) | {p.tid for p in api2.PATTERNS2} | {0}
    assert not {p.tid for p in PATTERNS3} & used and not set(TESTS3) & (used | {p.tid for p in PATTERNS3})
    assert len({p.tid for p in PATTERNS3}) == len(PATTERNS3)
    for name, (ln, loop, evs) in CLIPS3.items():
        assert all(0 <= t < ln for t in evs.values()), f'클립 {name}: 이벤트가 길이 밖'
        assert loop is None or loop == (0, ln), name
    for p in PATTERNS3:
        ts, hs, evs = hit_ticks(p.key), HITS3[p.key], CLIPS3[p.clip][2]
        assert p.clip in CLIPS3 and (p.open is None or p.open in CLIPS3)
        assert all(b - a >= api.GAP_MIN for a, b in zip(ts, ts[1:])) and ts[0] >= api.TELL_MIN, p.key
        for i, (h, t) in enumerate(zip(hs, ts), 1):
            if h.mode == 'S':
                assert evs.get(f'v{i}') == t - CUE_V and t >= api.TELL_BIG, f'{p.key} {i}: 보라 별'
            else:
                assert evs.get(f's{i}') == (t - CUE if i == 1 or t - ts[i - 2] >= GROUP and STARS3.get(p.key) != 'first' else None), f'{p.key} {i}: 금빛 별'
            assert h.dmg in PCT3.values() and h.by in HANDS and (not h.strong or t >= api.TELL_BIG)
        far = p.key in ('star',)
        for b, a in ((evs[k], evs['a' + k[1:]]) for k in BLINKS3.get(p.clip, {})):
            assert a - b == (STAR_SHOW if far else api.BLINK['show']), f'{p.key}: 순간이동의 틱'
            assert all(t <= b or t >= a + (7 if far else api.SEEN_MIN) for t in (t for t, h in zip(ts, hs) if h.kind not in ('fly', 'burst'))), f'{p.key}: 다시 보이고 나서 타격까지'
        if p.key in OPEN_LEN3:
            o = CLIPS3[p.open][2]
            assert o['back'] - o['open'] == OPEN_LEN3[p.key], f'{p.key}: 빈틈'
    for k, rows in MOVES3.items():
        p = PAT3[k]
        assert all(0 <= a < b <= CLIPS3[p.clip][0] for a, b in rows) and all(b <= c for (_a, b), (c, _d) in zip(rows, rows[1:])), k
        assert not any(a < t <= b - 1 for a, b in rows for t in hit_ticks(k)), f'{k}: 타격 틱에 발을 뗀다'
    for n, d in enumerate(LAPS, 1):
        ln, _l, evs = CLIPS3[f'p3_lap{n}']
        ts = [t for t, _by in _thrusts(f'p3_lap{n}')]
        assert ln == 12 * d and len(ts) == CLOCK3['n'] and all(b - a == d for a, b in zip(ts, ts[1:])) and ts[0] == LEAD == THRUST3['hit'] and d >= api.GAP_MIN, f'시계 {n}바퀴'
        assert [by for (_t, by), g in zip(_thrusts(f'p3_lap{n}')[6:], HITS3[f'lap{n}']) if by != g.by] == []
    ts = _thrusts('p3_round')
    assert all(b[0] - a[0] == 9 for a, b in zip(ts, ts[1:])) and [by for _t, by in ts[::2]] == [g.by for g in HITS3['round']] and set(ROUND3['at']) == {k for k in CLIPS3['p3_round'][2] if k[0] in 'gh'}, '등을 맞대고'
    evs = CLIPS3['p3_gate'][2]
    assert all(evs[f'h{i}'] - evs[f'o{i}'] == GATE3['open'] for i in (1, 2, 3)) and evs['th'] < GATE3['gone'] < evs['h1'] - GATE3['fly'] and {tuple(v) for v in GATE3['at'].values()} == {('h1', 'h2', 'h3')}, '소용돌이로 던진 칼'
    assert all(1 <= i <= len(HITS3[k]) for rows in (ALLY3['guard'], ALLY3['take']) for k, v in rows.items() for i in v) and 300 >= MARK['clock'] > CLOCK3['floor'][0] and list(CLOCK3['floor']) == sorted(CLOCK3['floor'], reverse=True)
    assert all(AL3[c][2]['hit'] == THRUST3['hit'] for rows in ALLY3['guard'].values() for c in rows.values()) and AL3['al_dash'][2]['cut'] == ALLY3['cut']['at'], '홍련의 막기와 한 칼'
    assert all(AL3[f'al_{c[3:]}'][0] == CLIPS3[c][0] and all(CLIPS3[c][2][k] == t for k, t in AL3[f'al_{c[3:]}'][2].items()) for c in ('p3_round', 'p3_lap1', 'p3_lap2', 'p3_lap3')), '홍련의 클립의 틱이 라이덴의 것과 다르다'
    assert all((AL3[f'al_{k}'][0], AL3[f'al_{k}'][2]) == (CLIPS3['p3_gate'][0], {f'h{i}': CLIPS3['p3_gate'][2][f'h{i}'] for i in ALLY3['take'][k]}) for k in ('gate_a', 'gate_b')) and AL3['al_seal'][2]['hit'] == CLIPS3['p3_seal'][2]['h1'], '홍련의 클립의 틱이 라이덴의 것과 다르다'
    f, evs = FLY3['throw'], CLIPS3['p3_throw'][2]
    assert all(evs[h] - evs[t] == f['ticks'] for t, h in zip(f['on'], f['hit']))
    evs = CLIPS3['p3_rift'][2]
    assert all(evs[f'h{i}'] - evs[f'o{i}'] == RIFT3['open'] == ARM3['hit'] for i in (1, 2, 3)) and set(RIFT3['at']) == set(RIFT3['by']) == {h.event for h in HITS3['rift']}
    assert len(STAR3['at']) == len(STAR) and set(FIRST3) | set(AFTER3) <= set(WEIGHTS3) == set(OUT_CHANCE3) - {'catch'} and all(WEIGHTS3[k][0] == 0 for k in AFTER3)
    assert not set(FP3) & (set(api.FP) | set(api2.FP2))
    assert all(part in VOLT_PARTS3 and (who in HANDS if part == 'v_h' else who is None) and 0 <= a <= b < CLIPS3[c][0] and lv in api.VOLTS for c, rows in VOLT3.items() for part, who, a, b, lv in rows)
    out, ln, evs = OUT3
    ts = list(evs.values())
    assert out not in CLIPS3 and out not in api2.CLIPS2 and ts == sorted(set(ts)) and ts[-1] == ln, '넘어오는 장면의 틱'
    assert all(row == CLIPS3[clip] for clip, row in SCENE3.items()) and api2.SCENE2.get(out, (ln, None, evs)) == (ln, None, evs), 'tools/story/clips/*.json 과 다르다'
    assert set(OUT_MODELS) <= set(api2.PARTS2) and not set(OUT_NN) & (set(api2.PARTS2) | set(PARTS3))
    assert not set(FX_OUT) & set(FX3)
    assert all(clip in CLIPS3 and all(0 <= a < b <= CLIPS3[clip][0] for a, b in rows) for clip, rows in STILL3.items())


_check()

if __name__ == '__main__':
    if '--clips' in sys.argv:
        print(json.dumps({'d': D3, 'far': FAR3, 'parts': PARTS3, 'body': BODY_PARTS, 'back': BACK_NN, 'volt': {n: [VOLT_NN3[n], c] for n, c in VOLT_PARTS3.items()}, 'models': MODELS3, 'first': FIRST_ID3, 'hold': HOLD, 'still': STILL3, 'moves': {PAT3[k].clip: v for k, v in MOVES3.items()}, 'written': api.written(CLIPS3, WRITTEN3),
                          'out': {'clip': OUT3[0], 'len': OUT3[1], 'events': OUT3[2], 'cut': OUT_CUT, 'models': OUT_MODELS, 'parts': OUT_NN}, 'arm': ARM3, 'thrust': THRUST3,
                          'gone': {c: [[b, 'a' + b[1:]] for b in row] for c, row in BLINKS3.items()},
                          'hits': {hs[0].clip: [[g.event, g.by, g.kind, g.mode] for g in hs] for hs in HITS3.values()},
                          'open_of': {p.open: p.clip for p in reversed(PATTERNS3) if p.open},
                          'clips': {k: {'id': FIRST_ID3 + i, 'len': v[0], 'loop': list(v[1]) if v[1] else None, 'events': v[2]} for i, (k, v) in enumerate(CLIPS3.items())}}, ensure_ascii=False))
    elif '--table' in sys.argv:
        for p_ in PATTERNS3:
            print(f'{p_.tid:3d} {p_.key:9s} {p_.name}: 타격 {[f"{h.by}{t}{chr(39) if h.mode == chr(83) else str()}" for h, t in zip(HITS3[p_.key], hit_ticks(p_.key))]} 길이 {CLIPS3[p_.clip][0]}')
    elif '--check' in sys.argv:
        print(f'라이덴 3페이즈의 약속표: 패턴 {len(PATTERNS3)}, 클립 {len(CLIPS3)}, 타격 {sum(map(len, HITS3.values()))}, 부품 {len(PARTS3)} + 번개 {len(VOLT_PARTS3)}: 맞음')
    else:
        print(__doc__)
