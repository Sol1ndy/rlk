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
PH3 = {'p3': 6, 'fade': 7, 'bare': 8, 'over': 9}       # `#ph rdm`: 싸움 · 사라지는 박자 · 빈손으로 선 라이덴(다음 한 칼이 끝낸다) · 그 한 칼 뒤의 조용한 끝(out.py). 죽음은 11
D3 = 2.4                                    # 클립은 플레이어가 앞 2.4칸에 서 있다고 두고 쓴다(FAR3 의 클립만 다르다)
FAR3 = {'p3_throw': 7.5, 'p3_rift': 6.5, 'p3_five': 14.0, 'p3_star': 7.5}     # 멀리서 하는 클립: 플레이어까지의 거리(p3_throw 의 둘째 · 넷째 타는 D3)
# 이어 치는 동안의 거리와 도는 한도(NEAR FAR STEP BACK LUNGE TURN BODY)는 1페이즈의 것 그대로다. 걷는 일은 거의 없다: 멀면 순간이동한다
MARK = {'five': 350, 'fade': 100}           # 최대 체력의 천분율: 오프닝의 검기 · 사라지는 박자. 두 곳에서는 넘치는 피해를 버린다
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
ROUND = 88                                  # 사라지는 박자: 한 판
BEATS = (20, 29, 38, 47, 56)
ROUNDS = ((1, 2, 3, 4, 5), (1, 2, 3, 5), (1, 3, 5), (1, 5), (5,))       # 판마다 칼이 오는 박
OPEN_HAND = (60, 84)                        # 한 판을 다 막으면 이 동안 손 하나가 플레이어 앞으로 늘어져 있다


def _round(n):
    ts = [BEATS[k - 1] for k in ROUNDS[n - 1]]
    e = {f's{i}': t - CUE for i, t in enumerate(ts, 1)}
    e.update({f'h{i}': t for i, t in enumerate(ts, 1)})
    e.update({'drop': OPEN_HAND[0], 'back': OPEN_HAND[1]} if n < 5 else {'wind': 44, 'end': 62})
    return (ROUND, None, e)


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
    # 오프닝의 검기: g1 … g5 손이 하나씩 쥔다(그때마다 하늘에서 번개가 칼에 떨어진다), pillar ~ still 빛기둥, still ~ swing 아무 소리도 없다, h1 = 검기가 플레이어에 닿는 틱
    'p3_five': _seq((76,), after=8, tail=22, b1=1, a1=6, g1=14, g2=20, g3=26, g4=32, g5=38, pillar=39, still=56, swing=66),
    'p3_five_open': (72, None, {'open': 2, 'down': 14, 'loop': 34, 'back': 62}),
    # 다섯 줄의 별: 가로지르며 다섯 번, 마지막 뒤에 멈춰 서서 칼끝을 물에 꽂는다(plant). h6 = 별이 터진다(닷지)
    'p3_star': _seq(STAR + (STAR_BURST,), dodge=(6,), after=8, **{f'b{i}': t + 1 for i, t in enumerate(STAR, 1)}, **{f'a{i}': t + 1 + STAR_SHOW for i, t in enumerate(STAR, 1)}, plant=STAR_BURST - 2),
    'p3_star_open': (46, None, {'open': 2, 'back': 36}),
    # 사라지는 박자: 들어가기, 다섯 판, 마지막 한 번 뒤
    'p3_fade_in': (24, None, {'still': 14}),
    **{f'p3_fade{n}': _round(n) for n in (1, 2, 3, 4, 5)},
    'p3_last': (40, None, {'fly': 0, 'stick': 10, 'split': 14, 'bare': 24}),       # 마지막 한 번을 막았다: 칼이 날아가 원판의 틈에 꽂히고 원판이 갈라진다
    'p3_bare': (56, (0, 56), {}),                                                   # 빈손으로 서 있다. 다음 한 칼이 끝낸다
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
FIRST_ID3 = api2.FIRST_ID2 + len(api2.CLIPS2)
# 원본(raiden/clips3)의 열쇠가 적힌 틱: (길이, 이벤트, 발을 옮기는 틱). 자세 계산기는 이 틱으로 클립을 만들고, 게임에는 위의 표의 틱으로 늘여 튼다(api.WRITTEN 과 같은 뜻)
WRITTEN3 = {
    'p3_pass': (*_seq((18, 28, 37, 45, 52))[::2], ((0, 8), (11, 17), (21, 27), (30, 36), (39, 44), (47, 51))),
    'p3_pass7': (*_seq((18, 27, 35, 42, 48, 54, 60))[::2], ((0, 8), (11, 17), (21, 26), (29, 34), (37, 41), (44, 47), (50, 53), (56, 59))),
    **{f'p3_{"hide2" if two else "hide"}_{k}': (*_hide(t, two, 27, 22, 7)[::2], ((0, 6), (8, 13), (16, 21), (25, t - 9), (t - 7, t - 1), *(((t + 2, t + 6),) if two else ()))) for k, t in (('a', 41), ('b', 50), ('c', 58)) for two in (False, True)},
}

# 넘어오는 장면 (`#ph` 5, 싸움 안에서: 카메라가 끊기지 않고 글자도 없다. 체력은 60 % 그대로, 무적). 2페이즈의 리그가 클립 `p2_out` 으로 그리고, `bare` 틱에 이 페이즈의 리그가 p3_ready 의 0틱으로 이어받는다
#   pop 다섯째 북이 터지고 모든 소리가 멎는다 · snap 언월도의 자루가 금 고리에서 부러진다 · blade 날이 물에 떨어진다 · rope1 rope2 밧줄이 끊어진다 · feet 발이 처음으로 물에 닿는다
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
    **{f'{f}_{k}': ((0, 6), (8, 13), (16, 23), (27, HIDE[k] - 9), (HIDE[k] - 7, HIDE[k] - 1), *(((HIDE[k] + 2, HIDE[k] + 8),) if f == 'hide2' else ())) for f in ('hide', 'hide2') for k in HIDE},
    'catch': ((0, 7), (28, 37)),
    'star': ((0, 7),),
}
STILL3 = {'p3_ready': ((0, 38),), 'p3_five_open': ((0, 62),), 'p3_rift_open': ((5, 50),), 'p3_rift': ((0, 58),), 'p3_five': ((6, 84),)}


def ev(clip, event):
    ln, _loop, evs = CLIPS3[clip]
    return ln if event == 'len' else evs[event]


# =====================================================================================================================
# 4. 타격. by: 칼(또는 빈 손바닥)을 든 손. kind: 어떻게
#   칼: high 위에서 비스듬히 · side 옆에서 가로로 · low 아래에서 올려 · top 머리 위에서 곧게 · thrust 찌르기 · fly 던진 칼 · dash 지나가며 · wave 날린 검기.  빈손: palm 옆에서 안으로 후려친다 · clap 두 손바닥이 양옆에서 · burst 물 위의 별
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
    'five': [Hit3('p3_five', 'h1', 'r', 'wave', 'wave', (5.0,), PCT3[20], END, 'F', 1, 10)],
    'star': [Hit3('p3_star', f'h{i}', by, 'dash', 'line', (9.0, 2.4), PCT3[5], 0, 'F', 0, 4) for i, by in enumerate(('r', 'a3', 'a2', 'l', 'a1'), 1)] + [Hit3('p3_star', 'h6', 'r', 'burst', 'disc', (4.5,), PCT3[8], END, 'S', 0, 10)],
}
# 사라지는 박자: 박마다 맡은 손. 손을 베면 그 박이 빈다. 떨어지는 차례 = 검은 세 손, 그녀의 왼손, 마지막이 오른손
FADE_HAND = ('l', 'a2', 'a3', 'a1', 'r')    # 다섯 손이 다섯 박을 하나씩 맡는다
FADE_KIND = ('high', 'side', 'side', 'high', 'top')
FADE_LOST = (('a1', 4), ('a2', 2), ('a3', 3), ('l', 1))     # 판을 막고 벤 차례: (떨어지는 손, 비는 박). 끝까지 남는 것이 오른손과 다섯째 박이다
for _n, _ks in enumerate(ROUNDS, 1):
    HITS3[f'fade{_n}'] = [Hit3(f'p3_fade{_n}', f'h{i}', FADE_HAND[k - 1], FADE_KIND[k - 1], *(LINE if FADE_KIND[k - 1] == 'top' else CUT), PCT3[18 if _n == 5 else 8 if k == 5 else 5], END if k == 5 else 0, 'F', int(_n == 5)) for i, k in enumerate(_ks, 1)]
STARS3 = {'fade2': 'first', 'fade3': 'first', 'fade4': 'first'}      # 이 패턴들은 별이 첫 타에만 뜬다: 빈 박은 판의 처음과 손의 번개로 센다. 적지 않은 것은 s<i> 가 있는 타마다

# 던진 칼: 던지는 틱 th<i> 에 손을 떠나 ticks 틱 만에 플레이어에 닿는다(빠르기 = 거리 ÷ ticks, 한도 cap). 옆으로 돌며 날고, 닿거나 지나치면 번개가 되어 up 칸 위로 튀어 오른다. 리그의 blade 는 th<i> ~ a<다음> 동안 감춰져 있다
FLY3 = {'throw': {'on': ('th1', 'th2'), 'hit': ('h1', 'h3'), 'ticks': 5, 'cap': 2.4, 'y': 1.25, 'half': 1.1, 'lock': 1, 'up': 3.0}}
# 소용돌이의 손: 라이덴은 RIFT 칸 앞에 선 채로 검은 팔을 몸 옆의 작은 소용돌이(in)에 넣고, 팔은 플레이어 둘레의 소용돌이(at)에서 나온다. 각도는 화면에서(+ 오른쪽), 자리는 플레이어에서(각도, 거리, 높이). 잠그기 전까지 플레이어를 따라간다
RIFT3 = {'r': 0.8, 'open': 12, 'shut': 6, 'lock': 5, 'at': {'h1': ((62, 1.7, 1.7),), 'h2': ((-62, 1.7, 1.7),), 'h3': ((0, 1.6, 3.2),), 'h4': ((78, 1.6, 1.3), (-78, 1.6, 1.3))},
         'by': {'h1': 'a3', 'h2': 'a2', 'h3': 'a1', 'h4': ('a3', 'a2')}, 'pull': 'h3',
         'own': {'a1': (-.05, 4.35, .05), 'a2': (-1.75, 2.05, .25), 'a3': (1.80, 2.05, .25)}}      # 라이덴 쪽의 소용돌이 셋: 그 팔이 들어가는 자리(그녀에서, 클립의 칸). 리그 · 효과 · 클립이 함께 쓴다
# 오프닝의 검기: swing 에 칼을 떠나 h1 에 닿는다. 물을 가르며 온다. 퍼펙트면 플레이어 앞에서 둘로 갈라져 양옆으로 지나가고, 막기만 하면 피해가 줄 뿐이다
WAVE3 = {'five': {'on': 'swing', 'hit': 'h1', 'half': 5.0, 'keep': 24}}
# 다섯 줄의 별: 가로지르기의 처음 자리(플레이어에서 화면의 각도, 거리). 지나간 자리마다 물 위에 가는 번개 한 줄(길이 len, 플레이어의 자리를 가운데로)이 남고, 다섯째 뒤 v6 부터 밝아져 h6 에 한꺼번에 터진다. 가운데 = 다섯 줄이 만난 자리(지금 플레이어의 자리를 v6 에 잠근다)
# 다섯째 뒤 a5 에는 물 위 fall 칸에 칼끝을 아래로 한 채 나타나 떨어지며 plant 에 꽂는다(높이는 클립이 그린다). v6 의 보라 별은 아직 몸이 없는 그 자리, 칼끝이 나타날 곳에 뜬다
STAR3 = {'at': (0, -42, 42, -21, 21), 'd': 7.5, 'len': 16.0, 'stop': 1.5, 'past': 5.0, 'ticks': 3, 'fall': 2.0}
DROP3 = {'air': 1.2, 'land': api.DROP['land']}      # p3_throw 의 내려찍기: 나타날 때의 발의 높이(클립의 `air`, 머리는 3.4칸쯤: 더 높으면 감은 칼과 금빛 별이 화면 위로 나간다)와 떨어지는 자리

# =====================================================================================================================
# 5. 패턴. tid 는 시험 번호이기도 하다. win: 빈틈을 주는 조건. 'last' 마지막 타를 퍼펙트로 · 'all' 네 번을 다 맞춤(칼은 퍼펙트 패링, 손바닥은 퍼펙트 닷지) · 'third' 셋째를 퍼펙트로 · 'burst' 별을 퍼펙트 닷지 · 'skill' 베타 스킬로 끊음 · 'round' 한 판을 다 막음
# pre: 시작하기 전에 순간이동할 자리(api.SPOTS 와 아래 SPOTS3). always: 거리와 상관없이 순간이동으로 시작한다
Pat3 = namedtuple('Pat3', 'key tid name clip win open rng pre always tempo')
PATTERNS3 = [
    Pat3('pass', 31, '다섯 손으로 다섯 번', 'p3_pass', 'last', 'p3_pass_open', (0.0, 3.8), 'front', False, True),
    Pat3('pass7', 32, '다섯 손으로 일곱 번', 'p3_pass7', 'last', 'p3_pass_open', (0.0, 3.8), 'front', False, True),
    Pat3('empty', 33, '칼과 빈손', 'p3_empty', 'all', 'p3_empty_open', (0.0, 3.8), 'front', False, True),
    Pat3('throw', 34, '던지고 따라가기', 'p3_throw', 'last', 'p3_throw_open', (6.0, 9.0), 'mid', False, True),
    Pat3('rift', 35, '소용돌이의 손', 'p3_rift', 'third', 'p3_rift_open', (5.5, 7.5), 'away', False, True),
    Pat3('hide_a', 36, '엇박 (이르게)', 'p3_hide_a', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False, True),
    Pat3('hide_b', 41, '엇박', 'p3_hide_b', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False, True),
    Pat3('hide_c', 42, '엇박 (늦게)', 'p3_hide_c', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False, True),
    Pat3('hide2_a', 43, '엇박 두 번 (이르게)', 'p3_hide2_a', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False, True),
    Pat3('hide2_b', 46, '엇박 두 번', 'p3_hide2_b', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False, True),
    Pat3('hide2_c', 47, '엇박 두 번 (늦게)', 'p3_hide2_c', 'last', 'p3_hide_open', (0.0, 3.8), 'front', False, True),
    Pat3('catch', 37, '칼 잡는 손', 'p3_catch', 'skill', 'p3_catch_open', (0.0, 4.5), None, False, False),
    Pat3('caught', 38, '붙잡힌 칼', 'p3_caught', None, None, (0.0, 4.5), None, False, False),
    Pat3('five', 44, '오프닝의 검기', 'p3_five', 'last', 'p3_five_open', (0.0, 60.0), None, False, False),
    Pat3('star', 45, '다섯 줄의 별', 'p3_star', 'burst', 'p3_star_open', (6.0, 9.0), 'mid', False, True),
    *[Pat3(f'fade{n}', 50 + n, f'사라지는 박자 {n}', f'p3_fade{n}', 'round', None, (0.0, 3.8), 'front', False, True) for n in (1, 2, 3, 4, 5)],
]
PAT3 = {p.key: p for p in PATTERNS3}
FAMILY3 = {'pass': ('pass', 'pass7'), 'hide': ('hide_a', 'hide_b', 'hide_c'), 'hide2': ('hide2_a', 'hide2_b', 'hide2_c')}
# 고를 때는 하나로 센다. 35 % 아래에서는 pass → pass7, hide → hide2. 엇박은 처음이 언제나 b, 그 뒤는 셋 가운데 하나(방금 것은 빼고)
OPEN_LEN3 = {'pass': 34, 'pass7': 34, 'empty': 34, 'throw': 34, 'rift': 40, **{f'{f}_{k}': 30 for f in ('hide', 'hide2') for k in HIDE}, 'catch': 34, 'five': 60, 'star': 34}
WAIT_OPEN = {'five': {'near': 3.6, 'most': 60, 'loop': (14, 34)}}     # 멀리서 휘청한 라이덴은 플레이어가 near 칸 안에 올 때까지(길어야 most 틱) loop 의 자세를 되풀이하고, 그때부터 나머지 빈틈이 흐른다
FIRST3 = ('pass', 'empty', 'throw', 'rift', 'hide')      # 처음 다섯의 차례
WEIGHTS3 = {'pass': (3, 3), 'empty': (3, 2), 'throw': (2, 2), 'rift': (2, 2), 'hide': (3, 3), 'star': (0, 4)}       # 그 뒤의 무게 (35 % 까지, 35 % 아래). 방금 쓴 것은 0. 35 % 아래의 첫 패턴은 언제나 star
RANGED3 = ('throw', 'rift', 'star')         # 잇달아 나오지 않는다
OUT_CHANCE3 = {'pass': 40, 'empty': 30, 'throw': 25, 'rift': 0, 'hide': 35, 'star': 0, 'catch': 40}                  # 패턴이 끝난 뒤 이 확률(%)로 물러난다(api.OUT 과 같다)
REST3 = (6, 10)                             # 빈틈 없이 끝난 패턴 뒤에 쉬는 틱
GREED3 = {'chance': 60, 'cool': 400}        # 욕심: 콤보의 넷째 타가 들어오면 이 확률로 catch 가 바로 시작한다
FIVE3 = {'pips': 3, 'again': 500, 'most': 3, 'first_lock': True}       # 퍼펙트면 균형 세 칸. 퍼펙트로 막을 때까지 again 틱마다 다시 온다(모두 most 번까지). 처음 한 번은 스킬이 끊지 못한다
CATCH3 = {'palm': (11, 26), 'at': 1.42, 'hold': 16}       # 손바닥이 펴져 있는 틱, 라이덴의 왼쪽으로 떨어진 거리, 붙잡힌 뒤 타격까지
FADE = {'hp': (100, 20), 'cut': 20, 'open': OPEN_HAND, 'parry': 7, 'again': 63}
# fade: 체력은 손을 벨 때만 cut(천분율)씩 줄어 넷째 손에서 20(2 %)이 남는다. 라이덴은 무적이고 끊지 못한다. 타격 앞 parry 틱 안에 눌렀으면 막은 것으로 친다(더 일찍 누른 막기는 피해만 줄인다). parry 는 쉬움 · 보통의 값이다: 엔진의 둘째 단계(`#parW2`)를 그대로 쓰므로 어려움 · 극한 6, 간고등어 8 이다(diff/apply). 놓친 판(한 타라도 놓쳤거나 손을 베지 못했다)은 다시 온다.
# 놓친 판은 마지막 타를 막았으면 again 틱에 바로 다시 시작한다: 다음 판의 첫 타가 그 타의 세 박 뒤라서 박자가 이어지고, 칼이 꽂힌 채 서 있는 것을 빈틈으로 잘못 알지 않는다. 마지막 타에 맞으면 넘어지므로 ROUND 까지 기다린다
# 될 때까지 같은 판이 이어진다: 검은 세 손이 떨어지면 쉬는 자세에서 칼을 들 손이 없어 보통 패턴으로 돌아가지 못한다. 빈 박에는 번개만 늘어진 손을 지나간다

# =====================================================================================================================
# 6. 순간이동. 차례는 api.BLINK 그대로다(별의 넷만 STAR_SHOW). 각도는 화면에서, + 가 오른쪽. 화면의 가운데 줄에서 LEAST(blink.py)보다 가까이 서지 않는다: 아바타가 가린다
SPOTS3 = {
    'away': (6.5, ('her', 24)),             # 소용돌이의 손
    'edge': (14.0, ('her', 14)),            # 오프닝의 검기. 그만큼 물러날 자리가 없으면 플레이어의 앞에서 설 수 있는 가장 먼 곳(9칸보다 가까우면 반대편)
}
BLINKS3 = {'p3_throw': {'b1': 'above', 'b2': 'mid', 'b3': 'front'}, 'p3_five': {'b1': 'edge'}, 'p3_star': {**{f'b{i}': 'star' for i in (1, 2, 3, 4)}, 'b5': 'stop'}}     # star = STAR3['at'] 의 다음 자리

# =====================================================================================================================
# 7. 부르는 이름
FP3 = {
    '#hnd': '떨어진 손의 수(0 ~ 4)', '#rnd': '사라지는 박자에서 지금까지 한 판의 수', '#rok': '이 판에서 막은 타의 수', '#hng': '1 = 손이 늘어져 있다', '#hdn': '엇박을 쓴 수', '#hdl': '방금 쓴 엇박(1 2 3)',
    '#fvn': '오프닝의 검기를 쓴 수', '#fvo': '1 = 퍼펙트로 막았다(다시 오지 않는다)', '#fvw': '검기가 다시 올 때까지의 틱', '#cgt': '1 = 이 손바닥에 칼이 잡혔다', '#own': '멀리서 휘청한 라이덴이 기다린 틱',
    '#rfx': '소용돌이가 겨눈 자리 x(백분의 1칸)', '#rfz': '소용돌이가 겨눈 자리 z', '#stx': '별의 가운데 x(백분의 1칸)', '#stz': '별의 가운데 z', '#gr3': '칼 잡는 손이 다시 나올 수 있을 때까지의 틱',
}
RIG3_ROOT = 'boss/raiden/rig3'              # 셋째 리그(부품 29 + 번개 2). 목표는 앞의 둘과 함께 쓴다: 한 번에 하나만 산다
RIG3_CALLS = {**{k: v for k, v in api2.RIG2_CALLS.items() if k != 'armor'}, 'strip': '2페이즈의 리그에서 넘어온다: 몸 14의 모델을 바꾸고 등 뒤의 것 15와 번개 2를 p3_ready 의 자세로 세운다'}
RIG3_MACRO = {'outline': '{c, t}: 칠 빈손에만 윤곽선(막을 수 없는 빈손의 타)'}
# play/<클립> · hand/<손>/off (떨어진 손은 팔째로 원판에서 사라진다: 검은 팔은 물에 떨어진 채 남고, 그녀의 왼손은 몸 옆에 늘어진다) · volt/v_b/<off low high> · volt/v_h/<off high>(따라가는 손은 클립이 정한다). 검은 손의 모습(MODELS3)은 클립이 스스로 바꾼다
# arm/<h1|h2|h3|h4r|h4l>: 소용돌이에서 나오는 팔. 부르는 자리(소용돌이의 가운데)와 방향(플레이어 쪽)에 아래팔 · 손 · 칼(h4 는 손바닥)을 세우고, 스스로 RIFT3 의 틱에 맞춰 나와서 베고 들어간다. arm/clear 로 치운다
ARM3 = {'len': 22, 'out': 3, 'hit': 12, 'in': 16}          # 소용돌이가 열린 틱부터: 팔이 나오기 시작 · 타격 · 들어가기 시작
TRACK3 = 'tools/raiden3_track.json'         # 화면에 보이는 자리(raiden2_track 과 같은 꼴). 이름: tip base butt grip (칼), palm_a1 palm_a2 palm_a3 palm_l palm_r head chest


def _volt3(key):
    """벨 손의 번개: 타마다 SPARK 틱 앞부터 1틱 앞까지, 두 타가 겹치면 앞의 것을 자른다. 칼의 번개: 타의 3틱 앞부터 2틱 뒤까지 튀고 그 사이는 기어 다닌다. (부품, 따라가는 손 또는 None, 처음, 끝, 세기)"""
    hs = [(ev(h.clip, h.event), h) for h in HITS3[key] if h.kind not in ('fly', 'wave', 'burst', 'clap')]
    if not hs:
        return ()
    out = [('v_b', None, 2, hs[-1][0] + 5, 'low')]
    for i, (t, h) in enumerate(hs):
        t0, t1 = max(2, t - SPARK), t - 1 if h.kind != 'palm' else t + 2
        out.append(('v_h', h.by, max(t0, hs[i - 1][0]) if i else t0, t1, 'high'))
        if h.kind != 'palm':
            out.append(('v_b', None, t - 3, t + 2, 'high'))
    return tuple(out)


# 번개: 클립마다 (부품, 따라가는 손, 처음 틱, 끝 틱, 세기). 그 밖의 틱은 off. 뒤의 줄이 이긴다. 칼이 손을 떠나 있거나 숨은 동안의 v_b 는 리그가 칼과 함께 감춘다
VOLT3 = {**{HITS3[k][0].clip: _volt3(k) for k in HITS3 if k not in ('throw', 'rift', 'five')},
         'p3_throw': (('v_b', None, 2, 12, 'low'), ('v_h', 'r', 5, 12, 'high'), ('v_b', None, 20, 28, 'low'), ('v_h', 'a1', 24, 31, 'high'), ('v_b', None, 29, 34, 'high'), ('v_b', None, 39, 44, 'low'), ('v_h', 'r', 39, 44, 'high'),
                      ('v_h', 'r', 54, 61, 'high'), ('v_b', None, 52, 58, 'low'), ('v_b', None, 59, 64, 'high')),
         'p3_rift': (('v_b', None, 2, 7, 'low'), ('v_h', 'a3', 4, 9, 'high'), ('v_h', 'a2', 14, 19, 'high'), ('v_h', 'a1', 24, 29, 'high')),
         'p3_five': (('v_b', None, 14, 37, 'low'), ('v_b', None, 38, 70, 'high')),
         'p3_ready': (('v_b', None, 0, 38, 'low'),), 'p3_arrive': (('v_b', None, 0, 8, 'low'),)}

# 효과와 소리 (boss/raiden/fx/p3/<이름>, boss/raiden/fx/snd/p3/<이름>): 부르는 자리와 방향에서 난다. 1페이즈의 것(api.FX, api.SOUNDS)도 그대로 쓴다. 바닥은 물이다
FX3 = {
    'vortex': ('t',),             # 작은 보라색 소용돌이(반지름 RIFT3['r']): 부른 자리에서 보는 쪽을 향해 선다. 4틱에 열리고 t 틱 뒤에 4틱에 걸쳐 닫힌다. 일심정토로 통하는 문의 소용돌이와 같은 그림
    'thrown': (),                 # 옆으로 돌며 나는 큰 칼. 태그 rlk_rd_tb. 모듈이 tp 로 옮기고 kill 하면 없어진다
    'bounce': (),                 # 칼이 번개가 되어 위로 튀어 오른다. 5틱
    'charge': (),                 # 칼에 떨어지는 번개(오프닝의 검기를 모으는 다섯 번)
    'pillar': (),                 # 하늘까지 선 보라색 빛기둥(오프닝의 것과 같은 그림) 18틱
    'wave': (),                   # 오프닝의 거대한 검기. 태그 rlk_rd_wv. 모듈이 옮긴다
    'wave_split': (),             # 플레이어 앞에서 둘로 갈라져 양옆으로 지나간다
    'trace': ('i',),              # 별의 한 줄: 부른 자리(플레이어의 자리)와 방향으로 물 위에 가늘게 남는다. 태그 rlk_rd_st
    'star': (),                   # 다섯 줄이 한꺼번에 터진다: 줄마다 번개가 솟고 가운데가 가장 높다
    'pass': (),                   # 칼이 손을 옮긴다: 작은 불티
    'cut': (),                    # 늘어진 팔이 끊어진다: 검은 천 조각과 금실 몇 가닥
    'stick': (), 'split': (),     # 칼이 원판의 틈에 꽂힌다 · 원판이 갈라진다(금 조각)
}
GHOST3 = {'out': (), 'in': (), 'clear': ()}               # 순간이동의 허물 (boss/raiden/ghost3/**): 몸과 칼만 가로로 갈라져 흩어진다 · 모인다. 검은 팔과 원판은 번개로 흩어진다(fx burst)
SOUNDS3 = {
    'pass': '칼이 손을 옮긴다(쇠, 작게)', 'swing': '큰 칼이 난다', 'swing_big': '마지막 타', 'palm': '번개를 쥔 빈손이 난다', 'strike': '큰 칼이 막혔다', 'strike_palm': '빈손이 스쳤다', 'grab': '칼을 붙잡혔다', 'bend': '손이 꺾인다',
    'throw': '칼을 던진다', 'fly': '돌며 나는 칼', 'bounce': '칼이 번개로 튄다', 'vortex_open': '소용돌이가 열린다', 'vortex_shut': '닫힌다', 'grip': '손이 자루를 쥔다(다섯 번, 점점 낮게, 번개와 함께)', 'pillar': '빛기둥',
    'wave': '거대한 검기가 떠난다', 'wave_run': '검기가 물을 가르며 온다', 'wave_split': '검기가 갈라진다', 'trace': '물 위에 남는 번개', 'star': '별이 터진다', 'cut': '팔이 떨어진다', 'away': '마지막 칼이 날아간다', 'stick': '칼이 원판에 꽂힌다', 'split': '원판이 갈라진다', 'last': '빈손의 그녀를 마지막 한 칼이 벤다',
}
QUIET3 = {'p3_five': (56, 65), 'p3_fade5': (0, 48)}       # 아무 소리도 내지 않는 틱
MUSIC3 = {'fade5': 'stop'}                  # 다섯째 판에서 음악이 멎고 돌아오지 않는다
TESTS3 = {80: '갑주가 벗겨지는 장면부터', 81: '3페이즈의 처음', 83: '체력 35 %(오프닝의 검기)', 84: '체력 10 %(사라지는 박자)', 85: '손 넷이 떨어진 뒤', 86: '빈손'}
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
                assert evs.get(f's{i}') == (t - CUE if i == 1 or t - ts[i - 2] >= GROUP or p.key.startswith('fade') else None), f'{p.key} {i}: 금빛 별'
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
    assert BEATS[-1] < OPEN_HAND[0] and OPEN_HAND[1] < ROUND and [len(r) for r in ROUNDS] == [5, 4, 3, 2, 1]
    assert FADE['again'] + BEATS[0] - BEATS[-1] == 3 * (BEATS[1] - BEATS[0])
    left = {1, 2, 3, 4, 5}
    for (_h, k), r in zip(FADE_LOST, ROUNDS[1:]):
        left.discard(k)
        assert FADE_HAND[k - 1] == _h, f'{_h} 가 맡은 박이 아니다'
        assert left == set(r), f'빈 박의 차례가 판과 다르다: {left} {r}'
    assert FADE['hp'][0] - FADE['cut'] * len(FADE_LOST) == FADE['hp'][1] and FADE['hp'][0] == MARK['fade']
    f, evs = FLY3['throw'], CLIPS3['p3_throw'][2]
    assert all(evs[h] - evs[t] == f['ticks'] for t, h in zip(f['on'], f['hit']))
    evs = CLIPS3['p3_rift'][2]
    assert all(evs[f'h{i}'] - evs[f'o{i}'] == RIFT3['open'] == ARM3['hit'] for i in (1, 2, 3)) and set(RIFT3['at']) == set(RIFT3['by']) == {h.event for h in HITS3['rift']}
    assert len(STAR3['at']) == len(STAR) and set(FIRST3) == set(WEIGHTS3) - {'star'}
    assert not set(FP3) & (set(api.FP) | set(api2.FP2))
    assert all(part in VOLT_PARTS3 and (who in HANDS if part == 'v_h' else who is None) and 0 <= a <= b < CLIPS3[c][0] and lv in api.VOLTS for c, rows in VOLT3.items() for part, who, a, b, lv in rows)
    out, ln, evs = OUT3
    ts = list(evs.values())
    assert out not in CLIPS3 and out not in api2.CLIPS2 and ts == sorted(set(ts)) and ts[-1] == ln, '넘어오는 장면의 틱'
    assert set(OUT_MODELS) <= set(api2.PARTS2) and not set(OUT_NN) & (set(api2.PARTS2) | set(PARTS3))
    assert not set(FX_OUT) & set(FX3)
    assert all(clip in CLIPS3 and all(0 <= a < b <= CLIPS3[clip][0] for a, b in rows) for clip, rows in STILL3.items())


_check()

if __name__ == '__main__':
    if '--clips' in sys.argv:
        print(json.dumps({'d': D3, 'far': FAR3, 'parts': PARTS3, 'body': BODY_PARTS, 'back': BACK_NN, 'volt': {n: [VOLT_NN3[n], c] for n, c in VOLT_PARTS3.items()}, 'models': MODELS3, 'first': FIRST_ID3, 'hold': HOLD, 'still': STILL3, 'moves': {PAT3[k].clip: v for k, v in MOVES3.items()}, 'written': api.written(CLIPS3, WRITTEN3),
                          'out': {'clip': OUT3[0], 'len': OUT3[1], 'events': OUT3[2], 'cut': OUT_CUT, 'models': OUT_MODELS, 'parts': OUT_NN}, 'arm': ARM3,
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
