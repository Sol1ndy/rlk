"""라이덴 보스전(모듈 `boss/raiden`)의 약속표. 모듈 · 리그 · 효과 · 시험이 모두 이 파일을 읽는다.

설계는 `tools/dev/plan/raiden/design.md` 4장이고, 여기에는 그 설계를 게임의 틱 · 모양 · 이름으로 옮긴 표만 있다.
읽어 들여도 아무 파일도 쓰지 않는다. 아래쪽 검사(`_check`)는 읽을 때마다 돈다.

    python3 tools/mboss_raiden/api.py --check     표의 검사, 리그 목록이 있으면 그것과도 견준다
    python3 tools/mboss_raiden/api.py --clips     클립의 이름 · 길이 · 이벤트를 JSON 으로 (리그 생성기가 읽는다)
    python3 tools/mboss_raiden/api.py --table     설계의 표와 견줄 수 있게 타격의 틱을 적는다

단위: 거리는 칸, 시간은 틱(0.05초), 각도는 도. 패턴의 틱 `#pt` = 보이는 클립의 틱이다(패턴이 먼저 돌고 리그가 뒤에 돈다).
지금 만드는 것은 1페이즈(체력 100 ~ 60 %)이다. 2 · 3페이즈의 표는 그때 더한다.
"""
from collections import namedtuple
from pathlib import Path
import json
import sys

_TOOLS = Path(__file__).resolve().parents[1]
if str(_TOOLS) not in sys.path:
    sys.path.insert(0, str(_TOOLS))
import mboss_lib as L  # noqa: E402

# =====================================================================================================================
# 1. 신원과 이름
ID, N = 'raiden', 22
ROOT = 'boss/raiden'
NS = f'rlk:{ROOT}/'
OBJ = 'rdm'                       # 모듈의 점수판. `rd` 는 모델 보기 명령(rlk:raiden/show)의 것이라 쓰지 않는다
RIG_OBJ = 'rdRig'                 # 리그의 점수판은 모두 이 앞머리로 시작한다(rdRigC 클립, rdRigT 틱 …)
STORE = 'rlk:rdm'                 # 모듈의 저장소
FONT = 'rlk:mboss_rd'             # 라이덴의 효과가 쓰는 글꼴
TAG = 'rlk_rd_'                   # 라이덴이 만드는 태그의 앞머리 (`rlk_raiden` 은 모델 보기의 것)
TAGS = {
    'part': 'rlk_rd_part',        # 리그의 부품 전부. 부품마다 rlk_rd_<부품>
    'pat': 'rlk_rd_p',            # 패턴이 만든 판정 · 표식. 패턴마다 rlk_rd_p_<키>
    'fx': 'rlk_rd_fx',            # 효과의 카드와 조각
    'trail': 'rlk_rd_tr',         # 창이 지나온 자리
    'lock': 'rlk_rd_lock',        # 겨눔을 잠근 자리의 표식
}
PART_UUID = '524c4b4d-5242-4100-8000-0000000000{:02x}'     # 리그의 부품. 그림자는 0x40
SHADOW_NN = 0x40
ARENA = 'rd_plane'                # 일심정토: 가운데 280 · 201 · 440, 걷는 반지름 25. 바닥은 발목 아래의 잔잔한 물
CX, CY, CZ, WALK = 280, 201, 440, 25.0
HP = 3700                         # 최대 체력
FLOOR_P1 = 600                    # 1페이즈의 바닥(최대 체력의 천분율)
PH = {'intro': 0, 'p1': 1, 'yield': 2, 'death': 11}         # `#ph rdm`. 3 ~ 10 은 2 · 3페이즈가 쓴다
HEIGHT = 2.0                      # 몸의 키(칸)
SPEAR = {'len': 3.2, 'blade': 1.0}                          # 창: 전체 길이, 그 가운데 날. 원점은 자루의 가운데

# =====================================================================================================================
# 2. 박자
BEAT = 14                         # 한 박
EARLY = 2                         # 세는 움직임과 소리는 박보다 이만큼 먼저 온다. 들은 박자대로 누르면 퍼펙트의 창(타격 앞 0 ~ 3틱) 한가운데다
LOCK = 7                          # 겨눔은 타격 이만큼 앞에서 잠근다 (타마다 다른 것은 Hit.lock)
CUE = 7                           # 금빛 별은 타격 이만큼 앞에 소리 없이 뜬다
CUE_V = 12                        # 보라 별(막을 수 없음)은 타격 이만큼 앞에 뜬다
QUIET = 10                        # 타격 앞 이만큼에는 세는 소리를 넣지 않는다
TELL_MIN, TELL_BIG = 12, 20       # 첫 움직임부터 타격까지: 보통 · 큰 것과 막을 수 없는 것
REST = (24, 30)                   # 이어 치는 패턴 뒤에 쉬는 틱 (가장 짧게, 가장 길게)
REST_OPEN = 12                    # 빈틈을 보인 뒤에 쉬는 틱
RHYTHM_MAX = 2                    # 박자 패턴은 잇달아 이만큼까지
# 자리: 이어 치는 동안의 거리
NEAR, FAR = 2.0, 2.5              # 이보다 가까우면 물러서고 멀면 다가선다
STEP, BACK, LUNGE = 0.48, 0.15, 0.34     # 다가서는 · 물러서는 빠르기, 잠근 뒤 타격까지 내딛는 빠르기의 한도 (칸/틱). 모자란 거리만큼만 간다
LUNGE_STOP = 2.2                  # 내딛다가 이 거리에서 멈춘다
TURN = 13                         # 한 틱에 도는 각도: 2.2칸에서 옆으로 도는 플레이어를 물레의 타마다 따라잡는다
START_MAX = 3.6                   # 이보다 멀면 먼저 달려가서(run) 시작한다
START_WAIT = 120                  # 달려가는 틱의 한도: 플레이어보다 빨라서 여기까지 오지 않는다. 길이 막혀 넘으면 그 자리에서 시작한다
HOP_NEAR = 1.7                    # 이보다 가까우면 물러 뛰고(hop) 시작한다
BODY = {'rule': 1.4, 'stop': 1.6, 'push': 0.25, 'near': 1.75}            # 몸과 아바타의 거리 (홍련의 규칙과 같다)
BODY_TAG = 'rlk_bodyr'            # 몸에 다는 태그: 플레이어 쪽의 1.4칸 규칙이 듣는다
WALK_SPEED, RUN_SPEED = 0.12, 0.42

# =====================================================================================================================
# 3. 클립: 이름 -> (길이, (되풀이의 처음, 끝) 또는 None, {이벤트: 틱})
# 이벤트의 뜻: c1 c2 … 세는 움직임이 바닥 · 끝에 닿는 틱(소리도 이 틱), h1 h2 … 타격의 틱, s1 s2 … 별이 뜨는 틱(그 틱에 날이 보이는 자리에 있어야 한다),
# open 빈틈을 보이기 시작하는 틱, back 빈틈이 끝나는 틱.
CLIPS = {
    # 서 있기와 걷기
    'idle': (56, (0, 56), {}),
    'walk': (14, (0, 14), {'step1': 0, 'step2': 7}),            # 앞으로 0.12칸/틱
    'walk_b': (14, (0, 14), {'step1': 0, 'step2': 7}),          # 뒤로 0.10칸/틱
    'side_l': (14, (0, 14), {'step1': 0, 'step2': 7}),          # 라이덴의 왼쪽으로 0.10칸/틱
    'side_r': (14, (0, 14), {'step1': 0, 'step2': 7}),
    'run': (10, (0, 10), {'step1': 0, 'step2': 5}),             # 앞으로 0.42칸/틱
    'hop': (12, None, {'off': 2, 'land': 9}),                   # 2 ~ 8틱에 뒤로 0.2칸/틱
    'intro': (20, None, {}),                                    # 서 있던 라이덴이 창을 바로 잡는다
    # 1 큰 걸음 베기
    'step': (118, None, {'c1': 6, 'c2': 20, 's1': 29, 'h1': 36, 's2': 57, 'h2': 64, 's3': 85, 'h3': 92, 'end': 104}),
    'step_open': (36, None, {'open': 2, 'back': 27}),
    # 2 되돌려 베기
    'back': (118, None, {'c1': 6, 'c2': 20, 's1': 29, 'h1': 36, 's2': 43, 'h2': 50, 's3': 71, 'h3': 78, 's4': 85, 'h4': 92, 'end': 104}),
    'back_open': (42, None, {'open': 2, 'back': 32}),
    # 3 길어지는 찌르기
    'long': (122, None, {'c1': 8, 'c2': 22, 's1': 31, 'h1': 38, 's2': 45, 'h2': 52, 's3': 59, 'h3': 66, 'full': 84, 's4': 87, 'h4': 94, 'end': 108}),
    'long_open': (48, None, {'open': 2, 'back': 37}),
    # 4 물레: 반 바퀴가 한 박이다. tops = 다음에 내려올 끝이 꼭대기에 오는 틱(타격 7틱 앞)
    'wheel_a': (120, None, {'c1': 8, 'c2': 22, 's1': 31, 'h1': 38, 'rest1': 52, 's2': 59, 'h2': 66, 's3': 73, 'h3': 80, 's4': 87, 'h4': 94, 'end': 106}),
    'wheel_b': (120, None, {'c1': 8, 'c2': 22, 's1': 31, 'h1': 38, 's2': 45, 'h2': 52, 's3': 59, 'h3': 66, 's4': 73, 'h4': 80, 's5': 87, 'h5': 94, 'end': 106}),
    'wheel_c': (120, None, {'c1': 8, 'c2': 22, 's1': 31, 'h1': 38, 's2': 45, 'h2': 52, 's3': 59, 'h3': 66, 'rest1': 80, 's4': 87, 'h4': 94, 'end': 106}),
    'wheel_open': (42, None, {'open': 2, 'back': 32}),
    # 5 쓰러지는 창
    'fall': (94, None, {'c1': 8, 'c2': 22, 'let': 36, 'grab': 54, 's1': 59, 'h1': 66, 'end': 80}),
    'fall_open': (54, None, {'open': 2, 'back': 42}),
    # 6 발목 베기: 한 번 쓸기, 두 번 쓸기
    'ankle1': (64, None, {'c1': 8, 'c2': 22, 'v1': 26, 'h1': 38, 'end': 50}),
    'ankle2': (92, None, {'c1': 8, 'c2': 22, 'v1': 26, 'h1': 38, 'v2': 54, 'h2': 66, 'end': 78}),
    'ankle_open': (44, None, {'open': 2, 'short': 22, 'back': 32}),
    # 7 끌고 달려오기
    'drag': (120, None, {'c1': 8, 'c2': 22, 'c3': 36, 'c4': 50, 's1': 59, 'h1': 66, 'top': 74, 's2': 87, 'h2': 94, 'end': 106}),
    'drag_open': (44, None, {'open': 2, 'back': 32}),
    # 8 막고 한 번씩: o1 ~ o1e, o2 ~ o2e = 가슴이 열려 있는 동안
    'block': (120, None, {'c1': 8, 'c2': 22, 's1': 31, 'h1': 38, 'o1': 42, 'o1e': 56, 's2': 59, 'h2': 66, 'o2': 70, 'o2e': 84, 's3': 87, 'h3': 94, 'end': 106}),
    'block_open': (36, None, {'open': 2, 'back': 27}),
    # 맞았을 때
    'flinch': (10, None, {}),                                   # 마지막 타만 퍼펙트로 막혔을 때
    'stagger': (14, None, {}),                                  # 스킬에 맞아 패턴이 끊겼을 때
    'kd_fly': (26, None, {'off': 2, 'land': 11, 'still': 25}),  # 넉다운: 뒤로 날아가 등으로 떨어진다(길은 모듈이 옮긴다)
    'down': (40, (0, 40), {}),                                  # 누워 있다
    'rise': (20, None, {}),                                     # 누운 자세에서 일어난다
    'grog_in': (12, None, {}),                                  # 균형이 무너진다: 한쪽 무릎을 꿇고 창에 매달린다
    'grog': (40, (0, 40), {}),
    'grog_out': (20, None, {}),
    'yield': (70, None, {'fly': 4, 'knee': 22, 'look': 40}),    # 60 %: 창이 하늘로 튕기고 떨어지지 않는다. 무릎을 짚고 올려다본다
}
# 이야기의 장면(tools/story)에서만 쓰는 클립: 길이와 사건의 틱은 tools/story/clips/*.json, 동작은 tools/raiden/clips/op_*.mjs
for _f in ('a', 'de'):
    _p = _TOOLS / 'story/clips' / f'{_f}.json'
    for _k, (_ln, _lp, _ev) in (json.loads(_p.read_text(encoding='utf-8')).get('rd', {}) if _p.exists() else {}).items():
        CLIPS[_k] = (_ln, tuple(_lp) if _lp else None, _ev)
CLIP_ORDER = tuple(CLIPS)
# 몸이 자리를 옮길 수 있는 틱(처음, 끝): 클립은 이 동안 발을 떼어 걸음을 내딛고, 모듈은 이 동안에만 몸을 민다(그 밖에는 두 발이 땅에 박혀 있다).
# 클립은 제자리에 선 플레이어를 두고 쓴다: 클립 안에서 몸은 쉬는 박에 반 걸음 물러섰다가 다음 타에 내딛어 제자리로 온다. 모듈의 이동은 거기에 더해진다.
MOVES = {
    'step': ((0, 6), (10, 20), (26, 34), (44, 54), (56, 62), (72, 82), (84, 90)),
    'back': ((0, 6), (10, 20), (27, 34), (40, 48), (55, 68), (69, 76), (82, 90)),
    'long': ((0, 8), (12, 21), (30, 36), (43, 50), (57, 64), (70, 84), (87, 93)),
    'wheel_a': ((0, 8), (12, 21), (28, 36), (42, 51), (55, 64), (70, 78), (84, 92)),
    'wheel_b': ((0, 8), (12, 21), (28, 36), (42, 50), (56, 64), (70, 78), (84, 92)),
    'wheel_c': ((0, 8), (12, 21), (28, 36), (42, 50), (56, 64), (70, 79), (84, 92)),
    'fall': ((0, 7), (11, 20), (58, 64)),
    'ankle1': ((0, 7), (11, 20)),
    'ankle2': ((0, 7), (11, 20), (46, 53)),
    'drag': ((0, 64), (70, 80), (86, 92)),
    'block': ((0, 7), (15, 21), (30, 36), (58, 64), (86, 92)),
}
MANIFEST = _TOOLS / 'raiden_rig_manifest.json'                  # 리그 생성기가 쓴다
TRACK = _TOOLS / 'raiden_blade_track.json'                      # 리그 생성기가 쓴다: 창의 두 끝이 틱마다 있는 자리


def ev(clip, event):
    """클립의 이벤트 틱. 'len' 은 길이."""
    ln, _loop, evs = CLIPS[clip]
    return ln if event == 'len' else evs[event]


# =====================================================================================================================
# 4. 타격
# clip · event: 타격의 틱을 정하는 클립의 이벤트.  shape · dims: 판정의 모양(판정은 몸의 발밑에서 보는 쪽으로 놓는다)
#   sector(반지름, 반각)  line(길이, 너비)  disc(반지름)
# dmg: 틀의 계수(%). 설계의 「최대 체력의 몇 %」를 아래 PCT 로 옮긴 값.  kb: 밀어냄(이어지는 타 0, 마지막과 한 방 3)
# mode: F = 막는다, S = 막을 수 없고 피한다.  strong: 1 = 넘어뜨린다.  lock: 겨눔을 잠그는 틱(타격 앞).
# tell: 이 타의 예비 동작이 시작하는 틱
Hit = namedtuple('Hit', 'clip event shape dims dmg kb mode strong lock tell', defaults=('F', 0, LOCK, 0))
PCT = {8: 56, 9: 62, 10: 68, 12: 81, 15: 99, 16: 105, 22: 142}              # 최대 체력의 % -> 계수 (보통 난이도, 등록부의 atk 12 · dmgMul 135 · atkMul 145)
CUT = ('sector', (3.6, 75))
WIDE = ('sector', (3.6, 85))
END = 3                                                                      # 마지막 타의 밀어냄


def _wheel(clip, n):
    return [Hit(clip, f'h{i}', 'sector', (3.2, 50), PCT[8], END if i == n else 0, tell=8) for i in range(1, n + 1)]


HITS = {
    'step': [Hit('step', 'h1', *CUT, PCT[10], 0, tell=0), Hit('step', 'h2', *CUT, PCT[10], 0, tell=40),
             Hit('step', 'h3', *CUT, PCT[10], END, tell=68)],
    'back': [Hit('back', 'h1', *WIDE, PCT[9], 0, tell=0), Hit('back', 'h2', *WIDE, PCT[9], 0, tell=38),
             Hit('back', 'h3', *WIDE, PCT[9], 0, tell=54), Hit('back', 'h4', *WIDE, PCT[9], END, tell=80)],
    'long': [Hit('long', 'h1', 'line', (3.9, 2.0), PCT[8], 0, lock=4, tell=0), Hit('long', 'h2', 'line', (3.9, 2.0), PCT[8], 0, lock=4, tell=40),
             Hit('long', 'h3', 'line', (3.9, 2.0), PCT[8], 0, lock=4, tell=54), Hit('long', 'h4', 'line', (6.0, 2.0), PCT[16], END, lock=5, tell=68)],
    'wheel_a': _wheel('wheel_a', 4),
    'wheel_b': _wheel('wheel_b', 5),
    'wheel_c': _wheel('wheel_c', 4),
    'fall': [Hit('fall', 'h1', 'line', (4.2, 2.0), PCT[22], END, 'F', 1, 5, 36)],
    'ankle1': [Hit('ankle1', 'h1', 'sector', (3.9, 100), PCT[15], END, 'S', 0, LOCK, 8)],
    'ankle2': [Hit('ankle2', 'h1', 'sector', (3.9, 100), PCT[15], 0, 'S', 0, LOCK, 8),
               Hit('ankle2', 'h2', 'sector', (3.9, 100), PCT[15], END, 'S', 0, LOCK, 42)],
    'drag': [Hit('drag', 'h1', 'sector', (3.6, 70), PCT[12], 0, tell=0), Hit('drag', 'h2', 'line', (4.2, 2.0), PCT[15], END, tell=68)],
    'block': [Hit('block', 'h1', *CUT, PCT[12], 0, tell=8), Hit('block', 'h2', *CUT, PCT[12], 0, tell=42),
              Hit('block', 'h3', *CUT, PCT[12], END, tell=70)],
}
BLOCK_GREEDY = PCT[15]            # 막고 한 번씩: 열린 가슴을 두 번 이상 베면 다음 타의 계수가 이 값이다


# =====================================================================================================================
# 5. 패턴
# tid: `#pat rdm` 의 번호이자 시험 번호.  clip: 처음에 트는 클립.  win: 빈틈을 주는 조건
#   'all' 모든 타를 퍼펙트로 막음 · 'last' 마지막 타를 퍼펙트로 막음 · 'dodge' 마지막 쓸기를 피함(퍼펙트 닷지면 길게)
# open: 빈틈의 클립.  rhythm: 박자 패턴인가.  rng: 시작할 수 있는 거리(가까운 끝, 먼 끝).  tempo: 이어 치는 동안 퍼펙트 패링의 멈춤을 끄는가(`#btOn tmp 0`)
# counts: 세는 소리 {틱: 소리 이름}
Pat = namedtuple('Pat', 'key tid name clip win open rhythm rng tempo counts')


def _counts(clip, **snd):
    return {ev(clip, e): s for e, s in snd.items()}


PATTERNS = [
    Pat('step', 1, '큰 걸음 베기', 'step', 'all', 'step_open', True, (0.0, 8.0), True, _counts('step', c1='foot', c2='foot')),
    Pat('back', 2, '되돌려 베기', 'back', 'all', 'back_open', True, (0.0, 8.0), True, _counts('back', c1='draw', c2='draw')),
    Pat('long', 3, '길어지는 찌르기', 'long', 'last', 'long_open', True, (0.0, 8.0), True, _counts('long', c1='tap', c2='tap')),
    Pat('wheel_a', 4, '물레', 'wheel_a', 'all', 'wheel_open', True, (0.0, 8.0), True, _counts('wheel_a', c1='turn', c2='turn', rest1='turn')),
    Pat('fall', 5, '쓰러지는 창', 'fall', 'last', 'fall_open', False, (0.0, 8.0), False, _counts('fall', c1='stamp', c2='stamp')),
    Pat('ankle1', 6, '발목 베기', 'ankle1', 'dodge', 'ankle_open', False, (0.0, 4.5), False, _counts('ankle1', c1='tap', c2='lay')),
    Pat('drag', 7, '끌고 달려오기', 'drag', 'last', 'drag_open', False, (8.0, 14.0), True, _counts('drag', c1='heavy', c2='heavy', c3='heavy', c4='heavy')),
    Pat('block', 8, '막고 한 번씩', 'block', 'last', 'block_open', True, (0.0, 4.5), True, _counts('block', c1='guard', c2='shove')),
    Pat('wheel_b', 42, '물레 (다섯 번)', 'wheel_b', 'all', 'wheel_open', True, (0.0, 8.0), True, _counts('wheel_b', c1='turn', c2='turn')),
    Pat('wheel_c', 43, '물레 (셋째 뒤에 쉼)', 'wheel_c', 'all', 'wheel_open', True, (0.0, 8.0), True, _counts('wheel_c', c1='turn', c2='turn', rest1='turn')),
    Pat('ankle2', 62, '발목 베기 (두 번)', 'ankle2', 'dodge', 'ankle_open', False, (0.0, 4.5), True, _counts('ankle2', c1='tap', c2='lay')),
]
PAT = {p.key: p for p in PATTERNS}
KEYS = tuple(PAT)
TID = {p.key: p.tid for p in PATTERNS}
FAMILY = {'wheel': ('wheel_a', 'wheel_b', 'wheel_c'), 'ankle': ('ankle1', 'ankle2')}        # 고를 때는 하나로 센다. 첫 번 a · 1, 둘째 번 b · 2, 그 뒤는 물레만 셋 가운데 하나, 발목은 늘 두 번
FIRST = ('step', 'back', 'ankle', 'long', 'wheel', 'fall')                                    # 처음 여섯의 차례
# 그 뒤의 무게 (가까움 4.5칸까지, 중간 8칸까지, 멂). 방금 쓴 것은 0. 박자 패턴이 RHYTHM_MAX 번 이어졌으면 박자 패턴은 모두 0
WEIGHTS = {'step': (3, 4, 0), 'back': (3, 2, 0), 'long': (3, 4, 0), 'wheel': (3, 3, 0), 'fall': (3, 2, 0), 'ankle': (3, 0, 0), 'drag': (0, 0, 1)}
BANDS = (4.5, 8.0)
DRAG = {'from': 8.0, 'to': 12.0, 'walk_from': 14.0, 'max': 0.40}     # 8 ~ 12칸이면 달려온다. 14칸보다 멀면 12칸까지 걸어온 뒤. 달리는 빠르기의 한도(칸/틱)
OPEN_LEN = {'step': 25, 'back': 30, 'long': 35, 'wheel_a': 30, 'wheel_b': 30, 'wheel_c': 30, 'fall': 40, 'ankle1': (20, 30), 'ankle2': (20, 30), 'drag': 30, 'block': 25}   # 설계의 빈틈(틱)
# 욕심: 콤보의 넷째 타가 두 번 잇달아 들어오면 다음은 `block`. 빈틈 · 그로기 · 넉다운 · `block` 이 열어 준 가슴에 넣은 것은 세지 않는다. 패턴이 끝날 때마다 0
GREED = {'need': 2, 'wait': 4}                                        # wait: 욕심으로 부를 때 쉬는 틱
BLOCK_PIP = 1                                                         # 열린 가슴을 한 번 베면 깎이는 균형(한 번 열릴 때 한 번)
LONG_BACK = {'from': 70, 'to': 86, 'dist': 4.6, 'speed': 0.17}        # 길어지는 찌르기: 쉬는 박에 이 거리까지 물러선 뒤 마지막을 찌른다
FALL_FREE = (36, 48)                                                  # 쓰러지는 창: 손을 놓은 동안. 때려도 패턴이 그대로다

# 이어지는 음: 한 패턴 안에서 퍼펙트로 막을 때마다 다음 음을 낸다(플레이어 갈래의 소리 블록)
NOTES = (0.667, 0.749, 0.841, 1.0, 1.122, 1.335, 1.498, 1.682)

# =====================================================================================================================
# 6. 모듈의 가짜 이름(점수판 rdm). 여기에 없는 `#이름 rdm` 을 쓰면 생성기가 멈춘다. 만드는 사람이 EXTRA_FP 에 더해 쓴다
FP = {
    '#clk': '싸움의 틱', '#ph': '페이즈', '#pat': '도는 패턴의 번호(0 = 없음)', '#pt': '패턴의 틱(시작한 틱 0)', '#done': '패턴이 끝났다',
    '#rec': '쉬는 틱', '#opn': '빈틈의 남은 틱(0 = 아님)', '#lock': '1 = 다음 패턴을 고르지 않는다(시험)',
    '#n': '이 패턴에서 판정이 난 타의 수', '#pf': '이 패턴에서 퍼펙트로 막은 수', '#nt': '이어진 음의 차례', '#res': '방금 난 결과(0 맞음 · 1 · 2 · 3 막음 · 4 피함 · 5 퍼펙트 닷지)',
    '#gr': '욕심의 셈', '#sq': '첫 차례에서 다음 것(0 ~ 5, 6 = 끝)', '#rh': '잇달아 쓴 박자 패턴의 수', '#last': '바로 앞 패턴의 번호',
    '#wh': '물레를 쓴 수', '#an': '발목 베기를 쓴 수', '#kd': '넉다운의 틱', '#skc': '스킬이 끊는다', '#skd': '스킬이 넘어뜨린다',
}
EXTRA_FP = ()

# =====================================================================================================================
# 7. 리그의 부르는 말 (모두 @s = 몸, 그 발밑). 몸 11 + 땋은 머리 + 매듭 두 끈 + 창 = 부품 15, 그림자 하나
PARTS = ('pelvis', 'torso', 'head', 'arm_r', 'fore_r', 'arm_l', 'fore_l', 'thigh_r', 'shin_r', 'thigh_l', 'shin_l', 'braid', 'tl_l', 'tl_r', 'spear')
RIG_CALLS = ('init', 'spawn', 'tick', 'follow_now', 'share', 'kill', 'uninstall', 'hide', 'unhide')
#   init       점수판을 만든다            spawn       부품을 (다시) 세우고 idle 을 건다
#   tick       한 틱: 없어진 부품 다시 세움, 몸 따라가기, 클립의 한 틱
#   follow_now 몸이 훅 안에서 순간 이동한 틱에 부품을 그 자리로 옮긴다
#   share      느린 화면(player/def/beat/st)이 읽는 이름으로 앞 자리와 지금 자리를 옮겨 적는다: #mv #px #py #pz #pw hrRigQ, @s hrRigQx hrRigQy hrRigQz hrRigQw
#   hide · unhide  부품을 감춘다 · 다시 보인다           kill · uninstall  부품을 지운다 · 점수판까지
RIG_MACRO = {'outline': ('c', 't')}                       # 몸의 윤곽선: 색(10진수), 틱. 막을 수 없는 공격의 보라 별과 함께 쓴다


def rig_real():
    return MANIFEST.exists()


def rig(call, **macro):
    """리그를 부르는 한 줄. 리그가 아직 없으면 빈 글(부르는 쪽이 버린다)."""
    assert call in RIG_CALLS or call in RIG_MACRO or call.split('/')[0] == 'play', call
    if not rig_real():
        return ''
    args = (' {' + ','.join(f'{k}:{v}' for k, v in macro.items()) + '}') if macro else ''
    return f'function {NS}rig/{call}{args}'


def play(clip):
    """clip 을 0틱부터 튼다: 같은 게임 틱의 rig/tick 이 0틱을 보인다. 지금 보이는 자세에서 이어진다."""
    assert clip in CLIPS, clip
    return rig(f'play/{clip}')


def clip_id(clip):
    return CLIP_ORDER.index(clip)


def track():
    """창의 자리 표(없으면 None). 틀은 TRACK_DOC."""
    return json.loads(TRACK.read_text(encoding='utf-8')) if TRACK.exists() else None


TRACK_DOC = """tools/raiden_blade_track.json
{"schema": 1, "clips": {"<클립>": {"len": 118, "f0": 3,
   "tip":  [[왼, 위, 앞], …],   날 끝           "base": […]  날의 밑(자루와 만나는 곳)      "butt": […]  자루의 다른 끝
   "edge": [[x, y, z], …],      날카로운 쪽을 보는 방향(길이 1)
   "hand_r": […], "hand_l": […], "head": […] 머리 꼭대기, "chest": […]
   "sp": […], "sq": […]         창 부품의 자리와 회전(디스플레이의 translation · left_rotation 그대로)
   "feet": [[틱, 'l'|'r', 왼, 앞, 들었던 높이], …]   발을 디딘 때와 자리(물결을 놓는 데 쓴다)
}}}
목록의 i 번째 = 클립의 i 틱에 화면에 보이는 자세(디스플레이의 보간까지 셈한 것). 모두 len + 1 개. 자리는 몸의 발에서 잰 칸이고 +왼쪽 · +위 · +앞이라 ^왼 ^위 ^앞 에 그대로 쓴다.
f0 = 앞 클립에서 이어지는 첫 키가 끝나는 틱: 그 앞의 자리는 믿지 않는다."""

# =====================================================================================================================
# 8. 효과와 소리 (tools/build_raiden_fx.py 가 쓴다). fx/p/<이름> 은 부르는 자리와 방향에 나온다. 매크로 값은 정수, 거리는 10분의 1칸
FX = {
    'star_v': (),                 # 보라 별: 막을 수 없는 타의 예고. 부른 자리에 그대로(p1.sign_at: 앞손 옆의 자루, 높이 1.3칸)
    'foot': ('r',),               # 발을 디딘 자리에서 번지는 물결. r = 넓이
    'stamp': (),                  # 창 자루로 바닥을 찍음: 자루 밑에서 튀는 물
    'sparks': ('n',),             # 쇠가 부딪친 불티. n = 개수
    'scrape': (),                 # 날이 바닥을 긁는 한 틱: 뒤로 낮게 튀는 불티와 갈라지는 물
    'stuck': (),                  # 날이 바닥에 박힘: 솟는 물줄기와 물결
    'thud': ('r',),               # 몸이나 창이 바닥에 떨어짐
    'wind': (),                   # 크게 휘두른 창이 일으킨 바람에 밀리는 물(바닥에만)
}
FX_FIXED = ('clear',)             # fx/clear: 라이덴의 효과를 모두 지운다
STAR = 'function rlk:boss/scarlet/fx/p/glint {c:2}'            # 금빛 별(막을 수 있음)과 그 도우미 소리(쉬움에서만): 모든 보스가 같은 신호를 쓴다
STAR_SND = 'function rlk:boss/scarlet/fx/snd/parry_cue'
SOUNDS = {                        # fx/snd/<이름>: ((소리, 크기, 높이), …). 모두 바닐라의 소리
    'foot': (('entity.iron_golem.step', 0.6, 0.8), ('entity.skeleton_horse.step_water', 0.45, 0.945)),
    'heavy': (('entity.ravager.step', 0.7, 0.8), ('entity.skeleton_horse.step_water', 0.54, 0.81)),
    'tap': (('item.trident.hit', 0.5, 1.2),),
    'draw': (('block.chain.hit', 0.5, 1.2), ('item.armor.equip_chain', 0.25, 1.4)),
    'turn': (('item.spear.attack', 0.35, 1.25), ('block.chain.hit', 0.35, 1.5)),
    'stamp': (('item.trident.hit_ground', 0.7, 0.8), ('block.heavy_core.place', 0.7, 0.7), ('entity.skeleton_horse.gallop_water', 0.5, 0.9)),
    'lay': (('item.trident.hit', 0.5, 0.9), ('entity.boat.paddle_water', 0.45, 1.28)),
    'guard': (('item.spear_wood.hit', 0.7, 0.9), ('block.anvil.land', 0.2, 1.6)),
    'shove': (('entity.iron_golem.attack', 0.5, 0.9), ('item.spear_wood.hit', 0.6, 0.7)),
    'swing': (('item.spear.attack', 0.7, 0.9),),
    'swing_big': (('item.spear.attack', 0.8, 0.7), ('entity.ender_dragon.flap', 0.35, 0.9)),
    'thrust': (('item.spear.attack', 0.7, 1.15),),
    'strike': (('block.anvil.land', 0.3, 1.5),),
    'scrape': (('block.grindstone.use', 0.35, 0.8), ('entity.boat.paddle_water', 0.36, 1.12)),
    'stuck': (('item.trident.hit_ground', 0.8, 0.7), ('block.heavy_core.place', 0.8, 0.7), ('entity.player.splash', 0.35, 1.0)),
    'pull': (('item.trident.return', 0.4, 0.8), ('entity.boat.paddle_water', 0.4, 1.2)),
    'ring': (('block.anvil.land', 0.5, 1.2), ('item.trident.hit', 0.6, 0.9)),
    'creak': (('block.wood.step', 0.6, 0.6),),
    'catch': (('block.chain.hit', 0.6, 1.1),),
    'thud': (('entity.ravager.step', 0.7, 0.7), ('entity.player.splash', 0.36, 0.84)),
}


def fx_real():
    return (L.FN / ROOT / 'fx' / 'p').is_dir()


def fx(name, **a):
    """효과를 부르는 한 줄(자리는 부르는 쪽이 정한다). 아직 만들지 않았으면 빈 글."""
    assert name in FX and tuple(sorted(a)) == tuple(sorted(FX[name])), (name, a)
    args = (' {' + ','.join(f'{k}:{int(v)}' for k, v in a.items()) + '}') if a else ''
    return f'function {NS}fx/p/{name}{args}' if fx_real() else ''


def snd(name):
    """소리를 내는 한 줄. 부른 자리에서 난다."""
    assert name in SOUNDS or name.startswith('note/'), name
    return f'function {NS}fx/snd/{name}' if fx_real() else ''


# =====================================================================================================================
# 9. 시험 명령 (rlk:boss/test/pattern {id:N})
TESTS = {**{p.tid: p.key for p in PATTERNS}, 19: 'groggy', 39: 'knockdown', 40: 'skill cancel', 60: 'floor (60 %)', 99: 'hold (toggle)'}


# =====================================================================================================================
# 10. 검사
DESIGN = {                        # design.md 4.3 의 타격 틱. 패턴의 틱 = 앞에 자세를 잡는 틱(PRE) + EARLY + 이 값
    'step': (34, 62, 90), 'back': (34, 48, 76, 90), 'long': (28, 42, 56, 84), 'wheel_a': (28, 56, 70, 84), 'wheel_b': (28, 42, 56, 70, 84),
    'wheel_c': (28, 42, 56, 84), 'fall': (56,), 'ankle1': (28,), 'ankle2': (28, 56), 'drag': (56, 84), 'block': (28, 56, 84)}
PRE = {'step': 0, 'back': 0, 'long': 8, 'wheel_a': 8, 'wheel_b': 8, 'wheel_c': 8, 'fall': 8, 'ankle1': 8, 'ankle2': 8, 'drag': 8, 'block': 8}


def hit_ticks(key):
    return tuple(ev(h.clip, h.event) for h in HITS[key])


def _check():
    assert set(HITS) == set(KEYS) == set(DESIGN) == set(PRE) == set(OPEN_LEN)
    assert len(set(TID.values())) == len(TID)
    for name, (ln, loop, evs) in CLIPS.items():
        assert all(0 <= t < ln for t in evs.values()), f'클립 {name}: 이벤트가 길이 밖'
        assert loop is None or loop == (0, ln), name
    for p in PATTERNS:
        ts = hit_ticks(p.key)
        assert ts == tuple(PRE[p.key] + EARLY + d for d in DESIGN[p.key]), f'{p.key}: 타격 {ts} 가 설계와 다르다'
        assert all(b - a >= BEAT for a, b in zip(ts, ts[1:])), p.key
        for t, s in p.counts.items():
            assert s in SOUNDS, s
            assert not any(h - QUIET < t < h for h in ts) or p.key == 'back', f'{p.key}: 세는 소리 {t} 가 타격 바로 앞'
        assert len([t for t in p.counts if t < ts[0]]) >= 2, f'{p.key}: 첫 타 앞의 세는 움직임이 둘보다 적다'
        evs = CLIPS[p.clip][2]
        for i, (h, t) in enumerate(zip(HITS[p.key], ts), 1):
            big = h.mode == 'S' or h.strong
            assert t - h.tell >= (TELL_BIG if big else TELL_MIN), f'{p.key} {i}: 예비 동작이 짧다'
            star = [e for e in evs if evs[e] == t - (CUE if h.mode == 'F' else CUE_V) and e[0] == ('s' if h.mode == 'F' else 'v')]
            assert star, f'{p.key} {i}: 별의 이벤트가 없다'
            assert h.dmg in PCT.values()
        o = CLIPS[p.open][2]
        want = OPEN_LEN[p.key]
        got = (o['short'] - o['open'], o['back'] - o['open']) if isinstance(want, tuple) else o['back'] - o['open']
        assert got == want, f'{p.key}: 빈틈 {got}, 설계 {want}'
        mv = MOVES[p.clip]
        assert all(0 <= a < b <= CLIPS[p.clip][0] for a, b in mv) and all(b <= c for (_, b), (c, _) in zip(mv, mv[1:])), p.key
        assert not any(a < h <= b for a, b in mv for h in ts), f'{p.key}: 타격 틱에 몸이 움직인다'
    assert set(MOVES) == {p.clip for p in PATTERNS}
    assert set(FIRST) <= set(WEIGHTS) | set(FAMILY) and set(WEIGHTS) == set(FIRST) | {'drag'}


_check()


def check_manifest(m):
    """리그 생성기의 목록이 이 표와 같은가: 부품의 차례, 클립의 이름 · 번호 · 길이 · 되풀이 · 이벤트, 부르는 말."""
    assert m.get('schema') == 1 and m.get('id') == ID, '리그 목록: schema 1, id raiden'
    assert [p['name'] for p in m['parts']] == list(PARTS), '리그 목록: 부품이 다르다'
    for i, (name, (ln, loop, evs)) in enumerate(CLIPS.items()):
        c = m['clips'].get(name)
        assert c, f'리그 목록: 클립 {name} 이 없다'
        got = (c['id'], c['len'], tuple(c['loop']) if c.get('loop') else None, c.get('events', {}))
        assert got == (i, ln, loop, evs), f'리그 목록: 클립 {name} = {got}, 약속 {(i, ln, loop, evs)}'
    assert set(RIG_CALLS) <= set(m['calls']) and set(RIG_MACRO) <= set(m.get('macro_calls', {})), '리그 목록: 부르는 말이 모자라다'
    return True


if __name__ == '__main__':
    if '--clips' in sys.argv:
        print(json.dumps({'id': ID, 'ns': NS, 'root': ROOT, 'obj': RIG_OBJ, 'parts': PARTS, 'uuid': PART_UUID, 'shadow': SHADOW_NN, 'tag': TAG,
                          'moves': {k: [list(x) for x in v] for k, v in MOVES.items()}, 'calls': RIG_CALLS, 'macro_calls': {k: list(v) for k, v in RIG_MACRO.items()},
                          'clips': {k: {'id': i, 'len': v[0], 'loop': list(v[1]) if v[1] else None, 'events': v[2]} for i, (k, v) in enumerate(CLIPS.items())}},
                         ensure_ascii=False))
    elif '--table' in sys.argv:
        for p_ in PATTERNS:
            print(f'{p_.tid:3d} {p_.key:8s} {p_.name}: 세는 틱 {sorted(p_.counts)} 타격 {hit_ticks(p_.key)} 빈틈 {OPEN_LEN[p_.key]}')
    elif '--check' in sys.argv:
        if rig_real():
            check_manifest(json.loads(MANIFEST.read_text(encoding='utf-8')))
        print(f'라이덴의 약속표: 패턴 {len(PATTERNS)}, 클립 {len(CLIPS)}, 타격 {sum(map(len, HITS.values()))}, 리그 {"있음" if rig_real() else "없음"}: 맞음')
    else:
        print(__doc__)
