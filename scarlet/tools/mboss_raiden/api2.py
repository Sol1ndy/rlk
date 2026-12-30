"""라이덴 2페이즈(번개 갑주, 실드 = 북 다섯)의 약속표. `api.py`(1페이즈)의 신원 · 이름 · 순간이동 · 번개를 그대로 잇고, 여기에는 2페이즈에만 있는 것을 적는다.

설계는 `tools/dev/plan/raiden/design.md` 4.4, 무엇이 보이는가는 `tools/dev/plan/raiden/motion2.md` 이다.
읽어 들여도 아무 파일도 쓰지 않는다. 아래쪽 검사(`_check`)는 읽을 때마다 돈다.

    python3 tools/mboss_raiden/api2.py --check     표의 검사
    python3 tools/mboss_raiden/api2.py --clips     클립의 이름 · 길이 · 이벤트 · 타를 JSON 으로 (자세 계산기와 리그 생성기가 읽는다)
    python3 tools/mboss_raiden/api2.py --table     설계의 표와 견줄 수 있게 북소리와 타격의 틱을 적는다

단위는 api.py 와 같다: 거리는 칸, 시간은 틱(0.05초), 각도는 도. 패턴의 틱 `#pt` = 보이는 클립의 틱.
"""
from collections import namedtuple
from itertools import accumulate
from pathlib import Path
import json
import sys

try:
    from . import api
except ImportError:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import api

CUE, CUE_V, GROUP = api.CUE, api.CUE_V, api.GROUP

# =====================================================================================================================
# 1. 페이즈와 자리
PH2 = {'armor': 3, 'p2': 4, 'out': 5}       # `#ph rdm`: 갑주를 입는 동안(이야기의 장면 c) · 싸움 · 갑주가 벗겨지는 동안
D = 4.2                                     # 클립은 플레이어가 앞 4.2칸에 서 있다고 두고 쓴다
NEAR, FAR = 3.6, 4.8                        # 이어 치는 동안의 거리: 이보다 가까우면 물러나고 멀면 다가선다
GLIDE_F, GLIDE_B, GLIDE_A = 0.60, 0.35, 0.20          # 떠서 미끄러지는 빠르기의 한도(앞, 뒤)와 한 틱에 바뀌는 한도(칸/틱). 걸음이 없으므로 STILL2 가 아닌 틱에는 언제나 움직일 수 있다
TURN2 = 12                                  # 한 틱에 도는 한도(도). 잠근 틱부터 타격까지는 돌지 않는다
LOCK2, LOCK2_IN = 5, 3                      # 겨눔을 잠그는 틱(타격 앞): 앞 타에서 GROUP 틱 넘게 떨어진 타, 묶음 안의 타. 잠근 뒤에는 돌지 않고, 그 순간의 빠르기를 넘지 않고 미끄러져 온다
START_MAX = 6.5                             # 이보다 멀면 갑주째 순간이동으로(SPOTS2['front2']) 다가와서 시작한다
FLOAT = 1.05                                # 쉴 때 라이덴의 발 높이
SINK = 0.10                                 # 북이 하나 찢어질 때마다 갑주 전체가 이만큼 가라앉는다(모듈이 부품의 자리를 내린다). 넷이면 0.4칸
BODY_RULE = 2.0                             # 몸과 아바타가 이보다 가까워지지 않는다

# =====================================================================================================================
# 2. 부품 34 (그림자 하나 더). 몸 14는 1페이즈의 부품을 그대로 쓰고(같은 UUID, 모델만 rlk:raiden/p2/…), 갑주 17과 번개 3은 새로 세운다
BODY_PARTS = ('pelvis', 'torso', 'head', 'arm_r', 'fore_r', 'arm_l', 'fore_l', 'thigh_r', 'shin_r', 'thigh_l', 'shin_l', 'braid', 'tl_l', 'tl_r')
ARMOR_PARTS = ('halo', 'disc', 'drums', 'drum', 'g_sode', 'g_upper', 'g_fore', 'g_hand', 'glaive', 'ra1_up', 'ra1_fo', 'ra2_up', 'ra2_fo', 'ra3_up', 'ra3_fo', 'gh_l', 'gh_r')
PARTS2 = BODY_PARTS + ARMOR_PARTS
ARMOR_NN = {n: 0x10 + i for i, n in enumerate(ARMOR_PARTS)}
# 번개: 언월도와 두 큰 손에 붙은 가는 번개. 붙은 부품과 똑같은 자리 · 회전 · 크기로 움직인다(동작의 부품이 아니다: 리그가 붙은 부품의 키를 그대로 쓴다)
VOLT_PARTS = {'v_g': 'glaive', 'v_l': 'gh_l', 'v_r': 'gh_r'}
VOLT_NN = {n: 0x21 + i for i, n in enumerate(VOLT_PARTS)}
# 북: 고리 위의 자리(slot)는 34도씩이고 slot 0 이 맨 위, + 가 그녀의 왼쪽이다. 북 n 개가 찢어졌을 때 slot 0 에 지금 칠 북, +1 … +(4−n) 에 남은 북, −1 … −n 에 빈 테가 있다.
# `drum` = slot 0 의 북 하나(맞을 때 떨리고 찢어지는 것), `drums` = 나머지 전부. 고리가 한 칸 도는 동작은 클립이 두 부품을 34도 돌리고,
# 끝난 틱에 회전을 0 으로 되돌리면서 모델을 다음 것으로 바꾼다: 같은 그림이라 바뀐 것이 보이지 않는다.
SLOT = 34.0
MODELS2 = {
    'drum': ('s0', 's1', 's2', 's3', 's4', 'rim'),                 # 멀쩡함, 한 줄 … 네 줄 찢어짐, 빈 테
    'drums': ('n0', 'n1', 'n2', 'n3', 'n4'),                       # n<k> = k 개가 찢어진 뒤. 북이 좌우로 둘씩 선 모습(sym)은 모델만 세워 볼 때의 것이다(raiden_parts.mjs)
    'gh_l': ('open', 'mid', 'knife', 'plant'),                     # 편 손, 바뀌는 사이, 손날, 땅을 짚은 손
    'gh_r': ('open', 'mid', 'knife', 'plant'),
}

# =====================================================================================================================
# 3. 북의 마디. 치는 마디(첫 타에서부터의 틱)를 적으면 들려주는 마디는 거기서 나온다(HEARD). 마지막 북에서 두 박을 쉬고 곧바로 친다. 다음 북일수록 어렵고, 다섯째는 치면서 점점 빨라진다
# 퍼펙트 패링은 세계를 api.HOLD 틱 멈춘다. 북의 마디에서는 퍼펙트가 아닌 타 뒤에도 갑주가 그만큼 멎는다(lib.stand). 그래서 막든 맞든 치는 박의 사이는 표의 틱 + HOLD 이고, 북은 처음부터 그 사이로 들려준다
FIRST_D = 8                                 # 첫 북소리의 틱: 그 앞은 북채를 드는 동안
RHYTHM = {
    'drum1': (0, 12, 24),                                           # 쿵 · 쿵 · 쿵
    'drum2': (0, 10, 15, 25),                                       # 쿵 · 쿵쿵 · 쿵
    'drum3': (0, 8, 16, 24, 32),                                    # 쿵쿵쿵쿵쿵
    'drum4': (0, 10, 15, 25, 35, 40, 50),                           # 쿵 쿵딱 쿵 쿵딱 쿵
    'drum5': (0, 10, 19, 27, 34, 40, 45, 50),                       # 쿵 · 쿵 · 쿵 쿵 딱 쿵쿵쿵 (점점 빨라진다)
}
SPEEDS = 10, 21                             # 난이도의 빠르기(%, diff/apply 의 #qk opt): 극한이 아닌 것, 극한
EVEN = 35                                   # 박마다 모듈이 난이도의 빠르기의 셈(#mbQkN mb, %)을 이 값 + 한 틱의 몫으로 되돌린다: 박과 박 사이가 가장 가까운 틱 수로 떨어지는 값
GRACE = 1                                   # 첫 타는 두 박을 쉰 자리보다 이만큼(진짜 틱) 늦게 온다. 들은 박을 이어 그 박에 꼭 맞춰 누른 F 는 소리와 키가 지나온 만큼 늦게 닿는다: 그만큼 기다려 준다


def flow(gap, q, start=EVEN):
    """start 로 되돌린 틱에서 표의 gap 틱 뒤까지의 진짜 틱 수(q = 난이도의 빠르기, %). 멈춤은 세지 않는다"""
    return next(n for n in range(gap + 1) if n + max(0, start + (n + 2) * q) // 100 >= gap)


def beat(gap, q):
    """치는 박과 박 사이의 진짜 틱(멈춤까지). F 의 쿨타임보다 짧아지지 않는다"""
    return max(flow(gap, q), api.PAR_GAP - api.HOLD) + api.HOLD


def left(gap, q, want):
    """표의 gap 틱이 진짜 want 틱으로 흐르도록 되돌리는 값: EVEN 이 맞으면 EVEN, 아니면 맞는 값들의 가운데"""
    fit = [v for v in range(-160, 96) if flow(gap, q, v) == want]
    return EVEN if EVEN in fit else fit[len(fit) // 2]


def steps(ticks):
    return [b - a for a, b in zip(ticks, ticks[1:])]


def heard(gap):
    """치는 사이 -> 같은 박을 들려주는 사이(표의 틱)"""
    return round(beat(gap, SPEEDS[0]) * (1 + SPEEDS[0] / 100))


HEARD = {k: tuple(accumulate(map(heard, steps(ts)), initial=0)) for k, ts in RHYTHM.items()}
# 원본(raiden/clips2)의 열쇠가 적힌 마디(북과 타격의 틱, 북소리에서 같은 박의 타격까지): 자세 계산기는 이 틱으로 클립을 만들고, 게임에는 위의 마디로 늘여 튼다(api.WRITTEN 과 같은 뜻)
DRAWN = {'drum1': ((0, 12, 24), 48), 'drum2': ((0, 10, 15, 25), 45), 'drum3': ((0, 8, 16, 24, 32), 48), 'drum4': ((0, 8, 13, 21, 29, 34, 42), 58), 'drum5': ((0, 10, 19, 27, 34, 40, 45, 50), 66)}
# 무엇이 치는가: g 언월도 (right 오른쪽 위에서 왼쪽 아래로 · left 왼쪽에서 오른쪽으로 되돌아 · top 머리 위에서 곧게) · l r 왼 · 오른 큰 손의 손날 · b 하늘에서 떨어지는 벼락.
# 언월도의 타와 타 사이는 10틱 이상(좌우로 되돌아 베기만 하는 네 번 베기는 9틱 이상), 같은 손의 타와 타 사이는 18틱 이상이다. 벼락의 박에는 북을 치지 않고 두 북채를 맞부딪친다(딱): 듣고 어느 박이 벼락인지 안다
G_R, G_L, G_T, H_L, H_R, SKY = ('g', 'right'), ('g', 'left'), ('g', 'top'), ('l', 'chop'), ('r', 'chop'), ('b', 'sky')
WHO = {
    'drum1': (G_R, G_L, G_T),
    'drum2': (G_R, H_L, H_R, G_T),
    'drum3': (G_R, H_L, G_L, H_R, G_T),
    'drum4': (G_R, H_L, SKY, G_L, H_R, SKY, G_T),
    'drum5': (G_R, H_L, G_L, H_R, SKY, H_L, H_R, G_T),
}


# =====================================================================================================================
# 4. 클립: 이름 -> (길이, 되풀이 또는 None, {이벤트: 틱})
# d1 d2 … 맨 위의 북을 치는(벼락의 박이면 북채를 맞부딪치는) 틱, h1 h2 … 타격, s<i> 금빛 별의 틱(타격 7틱 앞, 앞 타에서 GROUP 틱 넘게 떨어진 타에만 있다. 그 틱에 칠 것이 보이는 자리에 있어야 한다),
# v1 보라 별(타격 12틱 앞), b1 a1 갑주째 사라지는 틱과 다시 보이는 틱, f t 창이 생기는 · 던지는 틱, w 번개 고리가 퍼지기 시작하는 틱, open · back 빈틈의 처음과 끝, end 자세를 추스르기 시작하는 틱.
def _stars(hits):
    return {f's{i}': t - CUE for i, t in enumerate(hits, 1) if i == 1 or t - hits[i - 2] >= GROUP}


def _drum(drums, rest, blows):
    """북소리의 틱(첫 북에서부터), 마지막 북에서 첫 타까지, 타격의 틱(첫 타에서부터)"""
    ds = [FIRST_D + t for t in drums]
    hs = [ds[-1] + rest + t for t in blows]
    return (hs[-1] + 28, None, {'up': 4, **{f'd{i}': t for i, t in enumerate(ds, 1)}, **_stars(hs), **{f'h{i}': t for i, t in enumerate(hs, 1)}, 'end': hs[-1] + 10})


CLIPS2 = {
    'p2_idle': (64, (0, 64), {}),
    'p2_fwd': (32, (0, 32), {}),                                   # 앞으로 미끄러진다
    'p2_back': (32, (0, 32), {}),                                  # 뒤로 물러난다
    # 갑주를 입는다(이야기의 장면 c, 1010 ~ 1100; 같은 표가 tools/story/clips/c3.json 에 있다): 번개 기둥이 그녀를 때리고(0), 그 뒤로 번개 한 줄에 한 조각씩. ring 고리와 원반 · drums 북 · arm1 ~ 3 가는 팔 ·
    # sode fore fist 큰 팔이 어깨에서 손으로 · left right 큰 손. reach 부터 큰 팔이 하늘로 뻗고, bolt 에 주먹으로 떨어진 번개가 언월도가 되고, blow 에 내려친 날이 물 위에서 멈춘다
    'p2_armor': (90, None, {'ring': 8, 'drums': 17, 'arm1': 24, 'arm2': 26, 'arm3': 28, 'sode': 33, 'fore': 35, 'fist': 37, 'left': 43, 'right': 45, 'reach': 50, 'bolt': 60, 'blow': 71}),
    **{f'p2_{k}': _drum(HEARD[k], 2 * heard(ts[1] - ts[0]), ts) for k, ts in RHYTHM.items()},
    'p2_burst': (48, None, {'pop': 0, 'turn': 16, 'click': 28, 'back': 40}),      # 북이 터진다: 40틱 휘청하고 고리가 한 칸 돈다
    # 빠르게 네 번 베기
    'p2_cuts': (71, None, {**_stars((16, 25, 34, 45)), 'h1': 16, 'h2': 25, 'h3': 34, 'h4': 45, 'end': 55}),
    # 갑주째 사라졌다가 옆에서 나타나 크게 베기, 세 번
    'p2_blinks': (88, None, {'b1': 3, 'a1': 8, 's1': 13, 'h1': 20, 'b2': 23, 'a2': 28, 's2': 33, 'h2': 40, 'b3': 43, 'a3': 48, 's3': 53, 'h3': 60, 'end': 70}),
    # 물러나 번개 창 다섯 자루, 파고들어 내려찍기
    'p2_spears': (118, None, {'b1': 2, 'a1': 7, 'f1': 9, 'f2': 11, 'f3': 13, 'f4': 15, 'f5': 17, 't1': 26, 't2': 36, 't3': 46, 't4': 56, 't5': 66, 'b2': 73, 'a2': 78, 's1': 83, 'h1': 90, 'end': 102}),
    # 큰 두 손이 양옆에서 덮치기(막을 수 없다), 이어서 내려찍기
    'p2_clap': (68, None, {'v1': 12, 'h1': 24, 's2': 33, 'h2': 40, 'end': 52}),
    # 물 위로 둥글게 퍼지는 번개 두 겹(막을 수 없다)
    'p2_rings': (62, None, {'v1': 8, 'w1': 20, 'v2': 22, 'w2': 34, 'end': 44}),
    # 빈틈: 위에서 내려친 언월도가 튕겼다 · 옆으로 벤 언월도가 튕겼다
    'p2_top_open': (46, None, {'open': 2, 'back': 36}),
    'p2_side_open': (46, None, {'open': 2, 'back': 36}),
    'p2_reel': (32, None, {'back': 24}),                           # 스킬에 끊기거나 넉다운 스킬에 맞았을 때(넘어지지 않는다)
}
SCENE2 = api.story_clips('p2_')             # 이야기의 장면이 쓰는 갑주의 클립: 위의 표에 있는 이름은 같은 표여야 하고(_check), 없는 이름은 장면만의 것이다. p2_out 은 api3.OUT3 의 것이다
CLIPS2.update({k: v for k, v in SCENE2.items() if k not in CLIPS2 and k != 'p2_out'})
FIRST_ID2 = len(api.CLIPS)                  # 리그의 클립 번호는 1페이즈에 이어진다
PINS2 = {}                                  # 큰 손이 땅에 박혀 세상에 멈춰 서 있는 틱: {클립: ((부품, 처음, 끝), …)}
# 몸이 자리를 옮기지 않는 틱
WRITTEN2 = {'p2_cuts': (65, {'h1': 16, 'h2': 23, 'h3': 30, 'h4': 39, 'end': 49}), 'p2_spears': (100, {'b1': 2, 'a1': 7, 'f1': 9, 'f2': 11, 'f3': 13, 'f4': 15, 'f5': 17, 't1': 26, 't2': 32, 't3': 38, 't4': 44, 't5': 50, 'b2': 55, 'a2': 60, 'h1': 72, 'end': 84}), **{f'p2_{k}': _drum(ts, gap - ts[-1], ts)[::2] for k, (ts, gap) in DRAWN.items()}}      # 원본의 길이와 이벤트(api.WRITTEN)
STILL2 = {'p2_burst': ((0, 40),), 'p2_top_open': ((0, 36),), 'p2_side_open': ((0, 36),), 'p2_rings': ((12, 40),), 'p2_reel': ((8, 24),), 'p2_armor': ((0, 90),)}


def ev(clip, event):
    ln, _loop, evs = CLIPS2[clip]
    return ln if event == 'len' else evs[event]


# =====================================================================================================================
# 5. 타격. by: 무엇이 치는가(3장), kind: 어떻게. b 의 판정은 타격 앞 틱에 플레이어가 선 자리에 놓는다
Hit2 = namedtuple('Hit2', 'clip event by kind shape dims dmg kb mode strong lock', defaults=('F', 0, LOCK2))
PCT2 = {**api.PCT, 6: 44, 13: 87}            # 처음 정한 최대 체력의 % -> 계수(지금은 그 약 1.2배를 잃는다: api.POWER). 한 타의 피해는 1페이즈와 같은 자로 잰다(패턴이 난이도의 빠르기로 돌므로 처음 적은 수의 약 7할)
SLASH, WIDE, CHOP, HAND, BOLT = ('sector', (6.6, 70)), ('sector', (6.8, 85)), ('line', (6.6, 3.0)), ('sector', (6.0, 55)), ('disc', (1.4,))
END = api.END


def _h2(clip, *rows):
    """rows: (이벤트, 무엇이 어떻게, 모양 또는 None, %[, 넘어뜨리는가]). 앞 타에 이어진 타는 늦게 잠그고, 마지막 타만 밀어낸다"""
    out, prev = [], -99
    for i, (e, (by, kind), shape, pct, *strong) in enumerate(rows, 1):
        t = CLIPS2[clip][2][e]
        shape = shape or {'l': HAND, 'r': HAND, 'b': BOLT}.get(by) or (CHOP if kind == 'top' else SLASH)
        out.append(Hit2(clip, e, by, kind, *shape, PCT2[pct], END if i == len(rows) else 0, 'F', *(strong or (0,)), LOCK2 if t - prev >= GROUP else LOCK2_IN))
        prev = t
    return out


HITS2 = {
    **{k: _h2(f'p2_{k}', *[(f'h{i}', w, None, 7 if i == len(ws) else {'g': 6, 'b': 4}.get(w[0], 5)) for i, w in enumerate(ws, 1)]) for k, ws in WHO.items()},
    'cuts': _h2('p2_cuts', ('h1', G_R, None, 5), ('h2', G_L, None, 5), ('h3', G_R, None, 5), ('h4', G_T, None, 8)),
    'blinks': _h2('p2_blinks', ('h1', G_R, WIDE, 7), ('h2', G_L, WIDE, 7), ('h3', G_R, WIDE, 10)),
    'spears': _h2('p2_spears', ('h1', G_T, None, 10, 1)),
    'clap': [Hit2('p2_clap', 'h1', 'lr', 'clap', 'band', (8.0, 2.0), PCT2[8], 0, 'S', 0, 10), *_h2('p2_clap', ('h2', G_T, None, 8))],
    'rings': [],
}
CLAP_AT = D                                 # 두 손바닥이 만나는 곳(몸 앞): 판정 band (너비, 앞뒤 두께)의 가운데
# 던지는 번개 창: api.SHOTS 와 같은 틀. at = 갑주 둘레의 자리(그녀의 왼쪽, 위, 앞): 11칸 밖에서도 다섯이 저마다 보이게 갑주의 바깥으로 벌려 띄운다. 멀리(SPOTS2['far2'])서 던져 5 ~ 6틱에 닿는다
SHOTS2 = {'spears': {'n': 5, 'at': ((3.3, 4.0, .4), (-3.3, 4.0, .4), (2.1, 5.5, .4), (-2.1, 5.5, .4), (0.0, 6.4, .4)), 'speed': 1.8, 'half': 0.9, 'y': 1.25, 'life': 14, 'dmg': PCT2[4], 'kb': 0, 'mode': 'F', 'lock': 1, 'flare': 4}}
# 퍼지는 번개 고리: 떠나는 틱 w<i> 에 몸 앞 at 의 자리에서 반지름 from 으로 생겨 틱마다 speed 씩 넓어진다. 고리의 선(± half)이 지나는 틱에 한 번 맞는다. 막을 수 없다: 닿을 때 닷지한다
RINGS2 = {'rings': {'on': ('w1', 'w2'), 'at': (0.0, 0.0, 1.2), 'from': 0.4, 'speed': 0.8, 'half': 0.45, 'to': 17.0, 'dmg': PCT2[6], 'kb': END, 'mode': 'S'}}

# =====================================================================================================================
# 6. 북(실드)의 셈. 북 하나 = 1000
DRUM = 1000
SHARE = {'drum1': 340, 'drum2': 250, 'drum3': 200, 'drum4': 150, 'drum5': 125}     # 그 북이 친 마디의 한 타를 **맞춰** 막을 때마다. 다 막으면 북 하나
SHARE_FROM = 2                              # 이 등급부터(2 늦지 않게 누름, 3 퍼펙트). 너무 일찍 누른 막기(1)는 피해만 줄이고 번개를 돌려보내지 못한다
CHIP = {'basic': 30, 'perfect': 50, 'beta': 150, 'burst': 300, 'shield': 400, 'dual': 500}     # 평타 한 번, 다른 패턴의 퍼펙트 패링, 다른 베타 스킬, 버스트 스킬, 실드 브레이커, 듀얼 브레이커
HALF = 500                                  # 북 하나에서 CHIP 으로 깎이는 양의 한도: 때리기만 해서는 절반까지다
FREE = ('shield', 'dual')                   # 한도에 걸리지 않는 것: 실드를 깎는 스킬
WHOLE = ('drum5',)                          # 때려 둔 몫과 합해 마디의 가운데서 다 깎여도 마지막 타에서야 터지는 북: 점점 빨라지는 끝까지 친다. 다른 북은 다 깎이는 타에서 바로 터진다


def tear(done):
    """깎인 양 -> drum 의 모델: 250 마다 한 줄이 더 찢어지고, 다 깎이면 빈 테만 남는다"""
    return 'rim' if done >= DRUM else f's{max(0, -(-done // 250))}'


STARS = {'drum1': 'all', 'drum2': 'all', 'drum3': 'first', 'drum4': 'first', 'drum5': 'first'}  # 별: 셋째 북부터는 마디의 첫 타에만. 같은 북이 세 번째 올 때는 다시 타마다(이벤트 s<i> 가 있는 타). 다른 패턴은 타마다
HANG = {('cuts', 4): 39}                    # 별이 뜨는 틱에 날이 아직 올라가고 있는 타: 별은 날이 이 틱에 머무는 자리에 뜬다. 뒤따라온 날이 거기서 멎는다

# =====================================================================================================================
# 7. 패턴. tid 는 시험 번호이기도 하다. win: 빈틈을 주는 조건(api.py 와 같은 말). 'tear' = 그 북이 다 찢어짐
Pat2 = namedtuple('Pat2', 'key tid name clip win open rng pre')
PATTERNS2 = [
    *[Pat2(f'drum{i}', 10 + i, f'북 {i}', f'p2_drum{i}', 'tear', 'p2_burst', (0.0, START_MAX), 'front2') for i in range(1, 6)],
    Pat2('cuts', 16, '빠르게 네 번 베기', 'p2_cuts', 'last', 'p2_top_open', (0.0, START_MAX), 'front2'),
    Pat2('blinks', 17, '사라졌다가 옆에서 세 번', 'p2_blinks', 'last', 'p2_side_open', (0.0, 60.0), None),
    Pat2('spears', 18, '번개 창 다섯, 내려찍기', 'p2_spears', 'last', 'p2_top_open', (0.0, 60.0), None),
    Pat2('clap', 20, '두 손으로 덮치기, 내려찍기', 'p2_clap', 'last', 'p2_top_open', (0.0, START_MAX), 'front2'),
    Pat2('rings', 21, '퍼지는 번개 두 겹', 'p2_rings', None, None, (0.0, START_MAX), 'front2'),
]
PAT2 = {p.key: p for p in PATTERNS2}
DRUMS = tuple(RHYTHM)
OPEN_LEN2 = {'cuts': 34, 'blinks': 34, 'spears': 34, 'clap': 34}
BURST_LEN = 40
REST2 = (8, 14)                             # 빈틈 없이 끝난 패턴 뒤에 쉬는 틱
REST_OPEN2 = 8                              # 빈틈이나 터진 북 뒤에 쉬는 틱
ORDER2 = ('cuts', 'drum1', 'rings', 'drum2', 'blinks', 'drum3', 'clap', 'drum4', 'spears', 'drum5')       # 처음의 차례. 북을 못 찢었으면 다른 패턴 하나 뒤에 같은 북이 다시 온다
WEIGHTS2 = {'cuts': 3, 'blinks': 3, 'clap': 3, 'spears': 2, 'rings': 2}                                    # 다시 오는 북의 앞에서 고르는 무게(방금 쓴 것은 0)

# =====================================================================================================================
# 8. 순간이동과 움직임. 순간이동의 차례는 api.BLINK 그대로다(0 갈라짐 · 1 감춤 · 2 번개 · 3 옮김 · 5 보임). 각도는 화면(플레이어가 보는 쪽)에서, + 가 화면의 오른쪽
SPOTS2 = {
    'front2': (4.2, ('her', 30)),
    'side_r': (4.4, (56, 48, 64)),              # 옆: 화면의 너비의 74 % 쯤에 선다. 갑주와 빈틈의 자세가 화면에 다 들고, 플레이어의 등에 가리지 않는다. 셋 다 설 수 없으면(경기장의 끝) blink.py 가 거기서부터 가까운
    'side_l': (4.4, (-56, -48, -64)),           # 쪽으로 찾아간다. 화면의 반대쪽은 적지 않는다: 오른쪽에서 벨 언월도는 왼쪽에 서면(왼쪽의 것은 오른쪽에 서면) 화면 밖에 있다가 카메라를 지나온다
    'far2': (11.0, ('her', 24)),
    'kneel': (3.6, (-28, 36, -44)),             # 무릎 꿇는 자리: 화면의 가운데면 플레이어의 등에 가려 머리만 보인다. 왼쪽부터 본다. 지금은 쓰는 곳이 없다(싸움의 끝은 이야기의 장면 h 다)
}
BLINKS2 = {'p2_blinks': {'b1': 'side_r', 'b2': 'side_l', 'b3': 'side_r'}, 'p2_spears': {'b1': 'far2', 'b2': 'front2'}}
# 패턴의 틱마다 거리를 지키는 방식. keep: NEAR ~ FAR 를 지킨다(멀면 D 까지 다가서고 가까우면 D 까지 물러난다) · come: 멀면 다가서기만 하고 물러나지 않는다 · hold: 서 있는다. 적지 않은 틱은 keep
# 북을 듣는 동안에는 물러나지 않는다: 때려도 좋은 시간이다
MOVE2 = {**{k: ((0, FIRST_D + HEARD[k][-1] + 2, 'come'),) for k in DRUMS}, 'spears': ((0, 74, 'hold'),)}

# =====================================================================================================================
# 9. 부르는 이름
# 점수 (목표 rdm). 1페이즈의 #pat #pt #res #pf #nt #n #opn #rec #lock #d #bk #gone … 는 같은 뜻으로 그대로 쓴다
FP2 = {
    '#dk': '찢어진 북의 수(0 ~ 5). 지금 북 = #dk + 1', '#dp': '지금 북에서 깎인 양(0 ~ 1000. 1페이즈의 거리 점수는 #dpr 이다)', '#dch': '지금 북에서 때려서 깎은 양(0 ~ 500)',
    '#dtr': '지금 북의 마디를 시작한 수(셋째부터 별이 타마다)', '#dst': '보이는 가죽의 상태(0 ~ 4 찢어진 줄, 5 빈 테)', '#chip': '이 틱에 때려서 깎은 양', '#hitn': '이 틱에 맞은 수(쇳소리)',
    '#cst': '셈에 넣은 마지막 스킬(#cs sk)', '#fo': '처음의 차례에서 다음 것(0 ~ 9, 10 = 끝)', '#lf': '마지막에 쓴 사이 패턴', '#gv': '미끄러지는 빠르기(1/100칸, 앞이 +)', '#at': '쓰지 않는다(갑주를 벗는 장면의 틱은 이야기의 시계 #stT st 다)',
}
CAST = '#cs sk'                             # 스킬을 한 번 쓸 때마다 1씩 는다(player/sk/begin). 여러 번 맞히는 스킬을 한 번만 센다. 후속타는 새로 쓴 것이라 따로 센다
# 때려서 깎는 양의 자리: 평타 = 맞을 때마다, 실드 브레이커 = 400, 듀얼 브레이커(#st sk 1) = 맞을 때마다 250, 다른 베타 · 버스트 스킬 = 한 번 쓸 때 한 번

RIG2_ROOT = 'boss/raiden/rig2'              # 둘째 리그. 목표(rdRigC rdRigT rdRigQ… rdRigO rdRigS)는 첫째와 함께 쓴다: 한 번에 하나만 산다
RIG2_CALLS = {
    'init': '목표를 만든다', 'armor': '1페이즈의 리그에서 넘어온다: 창과 그 번개를 치우고, 몸 14의 모델을 바꾸고, 갑주 17과 번개 3을 크기 0 으로 세운다(북은 s0, n0)', 'spawn': '부품을 쉬는 자세로 한꺼번에 세운다(시험, /reload 뒤)',
    'tick': '한 틱', 'follow_now': '몸이 순간 이동했다', 'lead': '느린 화면이 부른다: 지금 자리(부른 쪽의 자리와 방향)로 부품을 보낸다',
    'kill': '부품을 치운다', 'uninstall': '목표와 저장소까지', 'hide': '안 보이게', 'unhide': '다시 보이게',
}
RIG2_MACRO = {'outline': '{c, t}: 두 큰 손에만 윤곽선(막을 수 없는 덮치기)', 'outline_g': '{c, t}: 언월도와 그 주먹에만 윤곽선(막을 수 없는 고리)'}
# play/<클립> · sink/<0 ~ 4>(갑주 전체를 SINK 씩 내린다. 그림자는 바닥에) · model/drum/<상태> · model/drums/<상태> (MODELS2) · volt/<부품>/<세기>(v_g v_l v_r, api.VOLTS 의 off low high). 큰 손의 모양은 클립이 스스로 한다
TRACK2 = 'tools/raiden2_track.json'         # {"schema": 1, "clips": {<클립>: {"len", "f0", <이름>: [[x, y, z] 틱마다]}}}: 화면에 보이는 자리. 이름은 points2 의 것(tip base butt edge fist blade palm_l palm_r knife_l knife_r stick1 stick2 head chest top)
#                                             그리고 gt gq = 언월도의 자리와 회전, lt lq rt rq = 큰 손의 자리와 회전. 가라앉은 만큼은 들어 있지 않다


def _volt2(key):
    """북의 마디에서 번개가 붙는 틱: 치는 것마다 10틱 앞부터 기고 3틱 앞부터 튄다. (부품, 처음, 끝, 세기)"""
    out = []
    for h in HITS2[key]:
        t, part = ev(h.clip, h.event), {'g': 'v_g', 'l': 'v_l', 'r': 'v_r'}.get(h.by)
        out += [(part, t - 10, t - 4, 'low'), (part, t - 3, t + 3, 'high')] if part else []
    return tuple(out)


# 언월도와 큰 손의 번개: 클립마다 (부품, 처음 틱, 끝 틱, 세기). 그 밖의 틱은 off. 뒤의 줄이 이긴다
VOLT2 = {**{f'p2_{k}': _volt2(k) for k in HITS2 if k not in ('clap', 'rings')},
         'p2_clap': (('v_l', 6, 16, 'low'), ('v_r', 6, 16, 'low'), ('v_l', 17, 27, 'high'), ('v_r', 17, 27, 'high'), ('v_g', 28, 36, 'low'), ('v_g', 37, 43, 'high')),
         'p2_rings': (('v_g', 6, 17, 'low'), ('v_g', 18, 23, 'high'), ('v_g', 24, 31, 'low'), ('v_g', 32, 37, 'high'))}

# 효과와 소리 (boss/raiden/fx/p2/<이름>, boss/raiden/fx/snd/p2/<이름>): 부르는 자리와 방향에서 난다. 1페이즈의 것(api.FX, api.SOUNDS: bolt sky burst arc cut crack lance lance_hit thud wind sparks …)도 그대로 쓴다. 바닥은 물이다
FX2 = {
    'home': ('l',),               # 막아 낸 번개가 북으로 돌아간다: 부른 자리(부딪친 칼)에서 보는 쪽(맨 위의 북)으로 l(10분의 1칸)만큼 이어진 굵은 번개. 3 ~ 4틱
    'zap': (),                    # 그 번개가 북에 닿아 가죽 위로 튄다. 5틱
    'tear': (),                   # 가죽이 한 줄 찢어진다: 맨 위의 북 앞에서 가죽 조각 몇 개가 떨어진다
    'burst': (),                  # 가죽이 터진다: 조각과 끈이 앞으로 쏟아진다
    'crack': (),                  # 터진 북의 테에서 번개가 사방으로 갈라진다(당겨 놓은 표식에서: drum.FORE)
    'beat': (),                   # 들려주는 마디에서 북채가 가죽을 친 자리: 가죽 위로 번개가 달린다. 4틱
    'spear': ('i',),              # 떠 있는 번개 창: 1페이즈의 lance 를 크게. 던질 때 모듈이 제 크기로 줄인다(proj.SHRINK)
    'metal': (),                  # 갑주에 칼이 부딪친 불티(작게)
    'thread': (),                 # 벼락이 떨어질 자리에 하늘에서 먼저 내려오는 가는 실 한 가닥. 7틱
    'gust': (),                   # 큰 날이 지나간 바람에 밀리는 물
    'clap': (),                   # 두 손바닥이 만나 튀는 번개와 물보라
    'ring': (),                   # 퍼지는 번개 고리: 한 번 부르면 RINGS2 의 빠르기로 스스로 퍼지다 사라진다
}
THREAD_TAG = 'rlk_rd_th'                   # 벼락에 앞서 내려온 실: 벼락이 꽂힐 때까지 플레이어를 따라다닌다
GHOST2 = {'out': (), 'in': (), 'clear': ()}               # 갑주째 사라지고 나타나는 허물 (boss/raiden/ghost2/**): 갑주의 큰 조각들이 가로로 갈라져 흩어진다 · 모인다. 라이덴의 몸은 1페이즈의 허물(ghost guard)을 함께 부른다
SOUNDS2 = {
    'don': '북: 낮고 크고 짧다. 다섯 북의 높이가 조금씩 다르다(don {p}, p = 1 ~ 5)', 'clack': '두 북채를 맞부딪친다(딱): 벼락의 박', 'tear': '가죽이 찢어진다', 'burst': '북이 터진다: 이 페이즈에서 가장 큰 소리. 부른 다음 틱에 난다',
    'home': '번개가 북으로 튕겨 간다: 짧은 전기 소리와, 두 틱 뒤에 북이 우는 소리', 'metal': '갑주를 때린 쇳소리(살 소리를 덮는다)', 'swing_g': '언월도가 난다(낮은 바람)', 'swing_g_big': '내려찍기와 크게 베기',
    'swing_h': '큰 손이 난다', 'strike_g': '언월도가 막혔다', 'strike_h': '큰 손이 막혔다', 'ring': '고리가 퍼진다', 'clap': '두 손이 부딪친다', 'notch': '고리가 한 칸 걸린다(철컥)', 'reel': '갑주가 휘청한다',
    'hum': '쉬는 동안 남은 북이 하나씩 낮게 운다(아주 작게)', 'wind': '넷째 북이 터진 뒤의 바람(292틱. 290틱마다 다시 부르고, 끝나는 모든 길에서 stopsound 로 끈다)',
}
TESTS2 = {70: '갑주를 입는 장면부터', 71: '2페이즈, 찢어진 북 0', 72: '찢어진 북 1', 73: '찢어진 북 2', 74: '찢어진 북 3', 75: '찢어진 북 4', 79: '지금 북을 찢는다', 69: '스킬에 맞음(p2_reel)'}
# 2페이즈 패턴의 번호(PATTERNS2 의 tid)를 1페이즈에서 부르면 71 을 먼저 한다


# =====================================================================================================================
# 10. 검사
def pulses(key):
    """북의 마디에서 난이도의 빠르기의 셈을 되돌리는 (틱, SPEEDS 마다의 값): 들려주는 박마다, 쉬는 두 박의 처음과 가운데(GRACE), 치는 박마다(마지막 타는 빼고). 같은 간격은 언제나 같은 틱 수로 흐른다: 고른 박은 고르게, 치는 마디는 들려준 마디와 똑같이 온다"""
    evs, gaps = CLIPS2[PAT2[key].clip][2], steps(RHYTHM[key])
    ds, hs = ([evs[f'{c}{i}'] for i in range(1, len(gaps) + 2)] for c in 'dh')
    told, struck = ([tuple(left(f(g), q, beat(g, q) - less) for q in SPEEDS) for g in gaps] for f, less in ((heard, 0), (int, api.HOLD)))
    return (*zip(ds, told), (ds[-1], told[0]), (ds[-1] + heard(gaps[0]), tuple(left(heard(gaps[0]), q, beat(gaps[0], q) + GRACE) for q in SPEEDS)), *zip(hs, struck))


def close_dodges2():
    """닷지로만 피하는 것이 너무 가까이 잇달아 오는 곳 [(패턴의 이름, 앞의 틱, 뒤의 틱, 가장 작은 q)] (api.tight): 그 사이에서는 난이도의 빠르기가 쉰다"""
    out = []
    for k, clip in {p.key: p.clip for p in PATTERNS2}.items():
        ts = sorted([ev(h.clip, h.event) for h in HITS2.get(k, ()) if h.mode == 'S'] + [ev(clip, e) for e in RINGS2.get(k, {'on': ()})['on']])
        out += [(k, *x) for x in api.tight(ts)]
    return out


def hit_ticks(key):
    return tuple(ev(h.clip, h.event) for h in HITS2[key])


def _check():
    assert all(CLIPS2[PAT2[k].clip][2][f's{i}'] < t < CLIPS2[PAT2[k].clip][2][f'h{i}'] for (k, i), t in HANG.items())
    assert set(HITS2) == set(PAT2) and set(WHO) == set(RHYTHM) == set(SHARE) == set(STARS)
    assert not set(CLIPS2) & set(api.CLIPS)
    assert not {p.tid for p in PATTERNS2} & (set(api.TESTS) | {0}) and len({p.tid for p in PATTERNS2}) == len(PATTERNS2)
    for name, (ln, loop, evs) in CLIPS2.items():
        assert all(0 <= t < ln for t in evs.values()), f'클립 {name}: 이벤트가 길이 밖'
        assert loop is None or loop == (0, ln), name
    for p in PATTERNS2:
        ts, hs, evs = hit_ticks(p.key), HITS2[p.key], CLIPS2[p.clip][2]
        assert p.clip in CLIPS2 and (p.open is None) == (p.win is None) and (p.open is None or p.open in CLIPS2)
        assert all(beat(g, q) >= api.PAR_GAP for g in steps(ts) for q in SPEEDS) if p.key in RHYTHM else all(g >= api.GAP_MIN for g in steps(ts)), f'{p.key}: 타 사이가 너무 짧다'
        assert not ts or ts[0] >= api.TELL_MIN, p.key
        g = [t for t, h in zip(ts, hs) if h.by == 'g']
        assert all(b - a >= (9 if p.key == 'cuts' else 10) for a, b in zip(g, g[1:])), f'{p.key}: 언월도가 너무 자주 친다'
        for side in 'lr':
            q = [t for t, h in zip(ts, hs) if h.by == side]
            assert all(b - a >= 18 for a, b in zip(q, q[1:])), f'{p.key}: 같은 손이 너무 자주 친다'
        for i, (h, t) in enumerate(zip(hs, ts), 1):
            if h.mode == 'S':
                assert evs.get(f'v{i}') == t - CUE_V and t >= api.TELL_BIG, f'{p.key} {i}: 보라 별'
            else:
                assert evs.get(f's{i}') == (t - CUE if i == 1 or t - ts[i - 2] >= GROUP else None), f'{p.key} {i}: 금빛 별'
            assert h.dmg in PCT2.values() and (not h.strong or t >= api.TELL_BIG)
        blinks = [(evs[b], evs['a' + b[1:]]) for b in BLINKS2.get(p.clip, {})]
        for b, a in blinks:
            assert a - b == api.BLINK['show'] and all(t <= b or t >= a + api.SEEN_MIN for t in ts), f'{p.key}: 다시 보이고 나서 타격까지'
        if p.key in OPEN_LEN2:
            o = CLIPS2[p.open][2]
            assert o['back'] - o['open'] == OPEN_LEN2[p.key], f'{p.key}: 빈틈의 길이'
    for k, ticks in RHYTHM.items():
        evs, hs = CLIPS2[f'p2_{k}'][2], hit_ticks(k)
        ds = [evs[f'd{j}'] for j in range(1, len(ticks) + 1)]
        assert len(ds) == len(hs) == len(WHO[k]) and steps(hs) == steps(ticks), f'{k}: 북과 타격의 마디가 다르다'
        assert api.TELL_MIN <= hs[0] - ds[-1] <= 36, f'{k}: 마지막 북에서 첫 타까지'
        assert SHARE[k] * len(hs) >= DRUM > SHARE[k] * (len(hs) - 1), k
        assert WHO[k][-1] == G_T
        for i, q in enumerate(SPEEDS):          # 난이도마다 들려준 마디의 진짜 틱 = 치는 마디의 진짜 틱, 그 사이는 두 박과 GRACE
            rows, n = pulses(k), len(ticks) - 1
            real = [flow(b - a, q, v[i]) for (a, v), (b, _) in zip(rows, (*rows[1:], (hs[-1], 0)))]
            told, struck = real[:n], [x + api.HOLD for x in real[-n:]]
            assert told == struck == [beat(g, q) for g in steps(ticks)] and sum(real[n:-n]) == 2 * told[0] + GRACE, f'{k}: 난이도의 빠르기로 도는 박 {q} %: {real}'
    s, evs = SHOTS2['spears'], CLIPS2['p2_spears'][2]
    assert len(s['at']) == s['n'] and all(evs[f't{i}'] - evs[f'f{i}'] >= 14 for i in range(1, s['n'] + 1))
    assert all(evs[f't{i + 1}'] - evs[f't{i}'] >= api.THROW_GAP for i in range(1, s['n'])), '던지는 창의 사이가 너무 짧다'
    assert evs['h1'] - evs[f't{s["n"]}'] - s['life'] - 1 >= api.GAP_MIN, '가장 늦게 닿는 창과 내려찍기의 사이가 너무 짧다'
    for w, v in zip(RINGS2['rings']['on'], ('v1', 'v2')):
        assert CLIPS2['p2_rings'][2][w] - CLIPS2['p2_rings'][2][v] == CUE_V
    assert set(ORDER2) == set(PAT2) and [k for k in ORDER2 if k in DRUMS] == list(DRUMS) and set(WEIGHTS2) == set(PAT2) - set(DRUMS)
    assert not set(FP2) & set(api.FP) and not set(TESTS2) & (set(api.TESTS) | {p.tid for p in PATTERNS2})
    assert all(m in ('keep', 'come', 'hold') and 0 <= a < b <= CLIPS2[PAT2[k].clip][0] for k, rows in MOVE2.items() for a, b, m in rows)
    assert all(part in VOLT_PARTS and 0 <= a <= b < CLIPS2[c][0] and lv in api.VOLTS for c, rows in VOLT2.items() for part, a, b, lv in rows)
    assert all(e in CLIPS2[c][2] and spot in SPOTS2 for c, row in BLINKS2.items() for e, spot in row.items())
    for clip, row in SCENE2.items():
        assert clip == 'p2_out' or row == CLIPS2[clip], f'{clip}: tools/story/clips/*.json 과 다르다'
    for clip, rows in STILL2.items():
        assert clip in CLIPS2 and all(0 <= a < b <= CLIPS2[clip][0] for a, b in rows), clip
    for clip, rows in PINS2.items():
        assert all(n in PARTS2 and 0 <= a < b <= CLIPS2[clip][0] for n, a, b in rows), clip


_check()

if __name__ == '__main__':
    if '--clips' in sys.argv:
        print(json.dumps({'d': D, 'float': FLOAT, 'slot': SLOT, 'parts': PARTS2, 'body': BODY_PARTS, 'armor': ARMOR_NN, 'volt': {n: [VOLT_NN[n], c] for n, c in VOLT_PARTS.items()}, 'models': MODELS2, 'first': FIRST_ID2,
                          'pins': PINS2, 'still': STILL2, 'written': api.written(CLIPS2, WRITTEN2),
                          'hits': {h.clip: [[g.event, g.by, g.kind, g.mode] for g in hs if g.by in 'glr'] for hs in HITS2.values() for h in hs[:1]},      # 무기와 손의 타만. 벼락과 두 손의 덮치기는 bolts · claps 에
                          'bolts': {h.clip: [g.event for g in hs if g.by == 'b'] for hs in HITS2.values() for h in hs[:1]}, 'claps': {'p2_clap': ['h1']}, 'gone': {c: [[b, 'a' + b[1:]] for b in row] for c, row in BLINKS2.items()},
                          'open_of': {p.open: p.clip for p in reversed(PATTERNS2) if p.key in OPEN_LEN2},
                          'clips': {k: {'id': FIRST_ID2 + i, 'len': v[0], 'loop': list(v[1]) if v[1] else None, 'events': v[2]} for i, (k, v) in enumerate(CLIPS2.items())}}, ensure_ascii=False))
    elif '--table' in sys.argv:
        for p_ in PATTERNS2:
            e = CLIPS2[p_.clip][2]
            print(f'{p_.tid:3d} {p_.key:7s} {p_.name}: 북 {[t for k, t in e.items() if k[0] == "d" and k[1:].isdigit()]} 타격 {[f"{h.by}{t}" for h, t in zip(HITS2[p_.key], hit_ticks(p_.key))]} 길이 {CLIPS2[p_.clip][0]}')
    elif '--check' in sys.argv:
        print(f'라이덴 2페이즈의 약속표: 패턴 {len(PATTERNS2)}, 클립 {len(CLIPS2)}, 타격 {sum(map(len, HITS2.values()))}, 부품 {len(PARTS2)} + 번개 {len(VOLT_PARTS)}: 맞음')
    else:
        print(__doc__)
