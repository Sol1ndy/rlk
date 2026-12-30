"""라이덴 보스전(모듈 `boss/raiden`)의 약속표. 모듈 · 리그 · 효과 · 시험이 모두 이 파일을 읽는다.

설계는 `tools/dev/plan/raiden/design.md` 4장이고, 여기에는 그 설계를 게임의 틱 · 모양 · 이름으로 옮긴 표만 있다.
읽어 들여도 아무 파일도 쓰지 않는다. 아래쪽 검사(`_check`)는 읽을 때마다 돈다.

    python3 tools/mboss_raiden/api.py --check     표의 검사, 리그 목록이 있으면 그것과도 견준다
    python3 tools/mboss_raiden/api.py --clips     클립의 이름 · 길이 · 이벤트를 JSON 으로 (리그 생성기가 읽는다)
    python3 tools/mboss_raiden/api.py --table     설계의 표와 견줄 수 있게 타격의 틱을 적는다

단위: 거리는 칸, 시간은 틱(0.05초), 각도는 도. 패턴의 틱 `#pt` = 보이는 클립의 틱이다(패턴이 먼저 돌고 리그가 뒤에 돈다).
여기에 있는 것은 1페이즈(체력 100 ~ 60 %)의 표와 세 페이즈가 함께 쓰는 이름이다. 2페이즈의 표는 api2.py, 3페이즈의 표는 api3.py 에 있다.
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
HP = 5300                         # 최대 체력
FLOOR_P1 = 600                    # 1페이즈의 바닥(최대 체력의 천분율)
PH = {'intro': 0, 'p1': 1, 'death': 11}                     # `#ph rdm`. 3 ~ 9 는 2 · 3페이즈가 쓴다(api2.PH2 · api3.PH3)
HEIGHT = 2.0                      # 몸의 키(칸)
SPEAR = {'len': 3.2, 'blade': 1.0}                          # 창: 전체 길이, 그 가운데 날. 원점은 자루의 가운데

# =====================================================================================================================
# 2. 빠르기와 거리
HOLD = 5                          # 퍼펙트 패링이 세계를 멈추는 틱(player/def/beat/p/clock)
PAR_GAP = 10                      # F 의 쿨타임(diff/apply 의 #parGap): 헛누른 F 가 다시 눌리기까지의 틱. 막은 F 는 바로 다시 눌린다
GAP_MIN = 9                       # 이어 치는 타 사이의 가장 짧은 틱: 진짜 틱으로 보통 8, 극한 7 이상이고, 퍼펙트 패링의 멈춤을 더하면 F 의 쿨타임보다 짧지 않다. 그래서 모든 타를 퍼펙트로 막을 수 있다
GROUP = 10                        # 앞 타에서 이만큼 떨어진 타는 새 묶음의 처음이다: 금빛 별이 뜬다. 묶음 안의 타에는 별이 없다(칼이 곧 신호다)
LOCK, LOCK_IN = 5, 3              # 겨눔을 잠그는 틱(타격 앞): 묶음의 첫 타, 묶음 안의 타 (타마다 다른 것은 Hit.lock)
THROW_GAP = 10                    # 던지는 창과 창 사이의 가장 짧은 틱: 마주 걸어오는 사람에게는 뒤의 창이 짧게 날아 닿는 사이가 한 틱쯤 줄므로 GAP_MIN 보다 하나 길다
CUE = 7                           # 금빛 별은 타격 이만큼 앞에 소리 없이 뜬다
CUE_V = 12                        # 보라 별(막을 수 없음)은 타격(땅의 번개는 떠나는 틱) 이만큼 앞에 뜬다
TELL_MIN, TELL_BIG = 12, 20       # 첫 움직임이나 도착을 알리는 번개부터 타격까지: 보통, 넘어뜨리는 것
SEEN_MIN = 10                     # 순간이동한 몸이 다시 보이고 나서 타격까지
QUIET = 10                        # 타격 앞 이만큼에는 때를 알려 주는 소리를 넣지 않는다(도착의 번개 소리는 그보다 앞이다)
REST = (8, 14)                    # 패턴이 끝난 뒤에 쉬는 틱 (가장 짧게, 가장 길게)
REST_OPEN = 8                     # 빈틈을 보인 뒤에 쉬는 틱
REST_OUT = (3, 6)                 # 순간이동으로 물러난 뒤 다음 패턴까지
# 자리: 이어 치는 동안의 거리
NEAR, FAR = 2.2, 2.8              # 이보다 가까우면 물러서고 멀면 다가선다
STEP, BACK, LUNGE = 0.55, 0.25, 0.45     # 다가서는 · 물러서는 빠르기, 잠근 뒤 타격까지 내딛는 빠르기의 한도 (칸/틱). 모자란 거리만큼만 간다
LUNGE_STOP = 2.4                  # 내딛다가 이 거리에서 멈춘다
TURN = 18                         # 한 틱에 도는 각도
BODY = {'rule': 1.4, 'stop': 1.6, 'push': 0.25, 'near': 1.75}            # 몸과 아바타의 거리 (홍련의 규칙과 같다)
BODY_TAG = 'rlk_bodyr'            # 몸에 다는 태그: 플레이어 쪽의 1.4칸 규칙이 듣는다
WALK_SPEED = 0.12                 # 쉬는 동안의 걸음. 멀리 옮길 때는 걷지 않고 순간이동한다

# =====================================================================================================================
# 3. 클립: 이름 -> (길이, (되풀이의 처음, 끝) 또는 None, {이벤트: 틱})
# 이벤트의 뜻: h1 h2 … 타격의 틱, s1 s2 … 금빛 별이 뜨는 틱(번호는 타격의 번호. 그 틱에 날이 보이는 자리에 있어야 한다), v1 v2 … 보라 별이 뜨는 틱,
# b1 b2 … 사라지기 시작하는 틱(이 틱까지 옛 자리의 자세가 보인다), a1 a2 … 새 자리에서 다시 보이는 첫 틱(= b + BLINK['show']): 그 사이에는 몸이 보이지 않으므로 자세가 이어지지 않아도 된다.
# t1 … 번개 창을 던지는 틱, f1 … 번개 창이 생기는 틱, w1 … 땅의 번개가 떠나는 틱, end 마지막 타에서 흐르던 몸이 돌아서기 시작하는 틱, open 빈틈을 보이기 시작하는 틱, back 빈틈이 끝나는 틱.
CLIPS = {
    # 서 있기와 걷기
    'idle': (56, (0, 56), {}),
    'walk': (14, (0, 14), {'step1': 0, 'step2': 7}),            # 앞으로 0.12칸/틱
    'walk_b': (14, (0, 14), {'step1': 0, 'step2': 7}),          # 뒤로 0.10칸/틱
    'side_l': (14, (0, 14), {'step1': 0, 'step2': 7}),          # 라이덴의 왼쪽으로 0.10칸/틱
    'side_r': (14, (0, 14), {'step1': 0, 'step2': 7}),
    'arrive': (14, None, {}),                                   # 패턴 없이 순간이동해 온 자리에서 자세를 바로 잡는다
    'intro': (20, None, {}),                                    # 서 있던 라이덴이 창을 바로 잡는다
    # 1 빠르게 세 번 베기
    'tri': (49, None, {'s1': 7, 'h1': 14, 'h2': 23, 's3': 28, 'h3': 35, 'end': 40}),
    'tri_open': (36, None, {'open': 2, 'back': 26}),
    # 2 두 번, 쉼, 두 번 (날 다음에 자루 끝)
    'duo': (63, None, {'s1': 7, 'h1': 14, 'h2': 23, 's3': 33, 'h3': 40, 'h4': 49, 'end': 54}),
    'duo_open': (36, None, {'open': 2, 'back': 26}),
    # 3 연속 찌르기: 짧게 네 번, 다 뺐다가 깊게 한 번. full = 다 뺀 틱
    'stab': (70, None, {'s1': 7, 'h1': 14, 'h2': 23, 'h3': 32, 'h4': 41, 'full': 50, 's5': 49, 'h5': 56, 'end': 61}),
    'stab_open': (44, None, {'open': 2, 'back': 34}),
    # 4 파고들어 세 번, 사라졌다가 옆에서 한 번
    'flash': (64, None, {'s1': 7, 'h1': 14, 'h2': 23, 'h3': 32, 'b1': 35, 'a1': 40, 's4': 45, 'h4': 52, 'end': 57}),
    'flash_open': (36, None, {'open': 2, 'back': 28}),
    # 5 지나가며 베기 세 번
    'pass': (68, None, {'s1': 9, 'h1': 16, 'b1': 17, 'a1': 22, 's2': 25, 'h2': 32, 'b2': 33, 'a2': 38, 's3': 41, 'h3': 48, 'b3': 49, 'a3': 54, 'end': 58}),
    'pass_open': (46, None, {'open': 2, 'back': 36}),
    # 6 머리 위에서 내려꽂기: 14틱에 공중에서 보이고 24틱까지 떠 있다. free = 박힌 날을 뽑는 틱
    'drop': (56, None, {'b1': 4, 'a1': 14, 's1': 21, 'fall': 24, 'h1': 28, 'free': 40, 'end': 44}),
    'drop_open': (52, None, {'open': 2, 'back': 42}),
    # 7 번개 창 세 자루, 이어서 파고들기
    'cast': (73, None, {'f1': 5, 'f2': 7, 'f3': 9, 't1': 17, 't2': 27, 't3': 37, 'b1': 44, 'a1': 49, 's1': 54, 'h1': 61, 'end': 66}),
    # 8 바닥을 달리는 번개: 두 번 긁어 올린다
    'wave': (48, None, {'v1': 4, 'w1': 16, 'v2': 18, 'w2': 30, 'end': 36}),
    # 9 발목 쓸기: 한 번, 두 번
    'ankle1': (34, None, {'v1': 4, 'h1': 16, 'end': 22}),
    'ankle2': (48, None, {'v1': 4, 'h1': 16, 'v2': 17, 'h2': 29, 'end': 35}),
    'ankle_open': (40, None, {'open': 2, 'short': 20, 'back': 30}),
    # 10 흘려내고 옆으로: g = 칼을 받아 흘리는 틱
    'turn': (44, None, {'g': 1, 'b1': 3, 'a1': 8, 's1': 13, 'h1': 20, 'h2': 29, 'end': 34}),
    'turn_open': (36, None, {'open': 2, 'back': 26}),
    # 맞았을 때
    'flinch': (10, None, {}),                                   # 셋 가운데 마지막만 퍼펙트로 막혔을 때 (지나가며 베기)
    'stagger': (14, None, {}),                                  # 스킬에 맞아 패턴이 끊겼을 때
    'kd_fly': (26, None, {'off': 2, 'land': 11, 'still': 25}),  # 넉다운: 뒤로 날아가 등으로 떨어진다(길은 모듈이 옮긴다)
    'down': (40, (0, 40), {}),                                  # 누워 있다
    'rise': (20, None, {}),                                     # 누운 자세에서 일어난다
    'grog_in': (12, None, {}),                                  # 균형이 무너진다: 한쪽 무릎을 꿇고 창에 매달린다
    'grog': (40, (0, 40), {}),
    'grog_out': (20, None, {}),
    'yield': (70, None, {'fly': 4, 'knee': 22, 'look': 40}),    # 무릎을 짚고 올려다본다(창은 4틱에 하늘로 튕긴다). 싸움의 끝은 이야기의 장면 h 가 그린다: 지금은 트는 곳이 없다
}


def story_clips(first):
    """이야기의 장면(tools/story)에서만 쓰는 클립 가운데 이름이 first(op_ 첫 리그 · p2_ 갑주 · p3_ 다섯 손)로 시작하는 것 {이름: (길이, 되풀이, 사건의 틱)}: 표는 tools/story/clips/*.json, 동작은 tools/raiden/clips · clips2 · clips3"""
    out = {}
    for p in sorted((_TOOLS / 'story/clips').glob('*.json')):
        for k, (ln, lp, ev) in json.loads(p.read_text(encoding='utf-8')).get('rd', {}).items():
            if k.startswith(first):
                out[k] = (ln, tuple(lp) if lp else None, ev)
    return out


CLIPS.update(story_clips('op_'))
CLIP_ORDER = tuple(CLIPS)
# 원본(raiden/clips)의 열쇠가 적힌 틱: (길이, 이벤트). 타와 타 사이를 GAP_MIN 까지 벌린 클립만 여기에 있다. 자세 계산기는 이 틱으로 클립을 만들고, 게임에는 위의 표의 틱으로 늘여 튼다(raiden/retime.mjs):
# 베는 빠르기는 그린 그대로이고 두 타 사이의 겨누는 시간만 길어진다. 별은 적지 않는다(written)
WRITTEN = {
    'tri': (42, {'h1': 14, 'h2': 20, 'h3': 28, 'end': 33}),
    'duo': (52, {'h1': 14, 'h2': 19, 'h3': 33, 'h4': 38, 'end': 43}),
    'stab': (56, {'h1': 14, 'h2': 19, 'h3': 24, 'h4': 29, 'full': 36, 'h5': 42, 'end': 47}),
    'flash': (56, {'h1': 14, 'h2': 19, 'h3': 24, 'b1': 27, 'a1': 32, 'h4': 44, 'end': 49}),
    'turn': (40, {'g': 1, 'b1': 3, 'a1': 8, 'h1': 20, 'h2': 25, 'end': 30}),
    'cast': (64, {'f1': 5, 'f2': 7, 'f3': 9, 't1': 17, 't2': 24, 't3': 31, 'b1': 35, 'a1': 40, 'h1': 52, 'end': 57}),
}


def written(clips, table):
    """--clips 에 싣는 꼴: {이름: {len, events, (moves)}}. 이벤트의 이름은 클립과 같고, 별은 그 타의 CUE 틱 앞이다"""
    return {n: {'len': ln, 'events': {e: evs[e] if e in evs else evs['h' + e[1:]] - CUE for e in clips[n][2]}, **({'moves': mv[0]} if mv else {})} for n, (ln, evs, *mv) in table.items()}


# 발을 옮기는 틱(처음, 끝): 클립은 이 동안 발을 떼어 걸음을 내딛고, 모듈은 이 동안에만 몸을 민다(그 밖에는 두 발이 땅에 박혀 있다).
# 클립은 제자리에 선 플레이어를 두고 쓴다. 모듈의 이동은 거기에 더해진다. 지나가며 베기 · 내려꽂기의 몸은 모듈이 따로 옮긴다(DASH, DROP).
MOVES = {
    'tri': ((0, 6), (8, 13), (15, 22), (24, 34)),
    'duo': ((0, 6), (8, 13), (15, 22), (25, 33), (34, 39), (41, 48)),
    'stab': ((0, 6), (8, 13), (15, 22), (24, 31), (33, 40), (43, 50), (52, 55)),
    'flash': ((0, 6), (8, 13), (15, 22), (24, 31), (41, 46), (47, 51)),
    'pass': ((0, 7), (13, 15), (24, 28), (29, 31), (40, 44), (45, 47)),
    'drop': ((0, 4), (6, 13), (14, 27)),
    'cast': ((0, 5), (50, 55), (56, 60)),
    'wave': ((0, 7), (9, 15), (18, 23), (25, 29)),
    'ankle1': ((0, 6), (8, 14)),
    'ankle2': ((0, 6), (8, 14), (18, 25)),
    'turn': ((9, 13), (14, 19), (21, 28)),
}
MANIFEST = _TOOLS / 'raiden_rig_manifest.json'                  # 리그 생성기가 쓴다
TRACK = _TOOLS / 'raiden_blade_track.json'                      # 리그 생성기가 쓴다: 창의 두 끝이 틱마다 있는 자리


def ev(clip, event):
    """클립의 이벤트 틱. 'len' 은 길이."""
    ln, _loop, evs = CLIPS[clip]
    return ln if event == 'len' else evs[event]

# =====================================================================================================================
# 4. 타격, 던지는 창, 바닥을 달리는 번개
# clip · event: 타격의 틱을 정하는 클립의 이벤트.  shape · dims: 판정의 모양(판정은 몸의 발밑에서 보는 쪽으로 놓는다)
#   sector(반지름, 반각)  line(길이, 너비)  disc(반지름)
# dmg: 틀의 계수(%). 아래 PCT 로 옮긴 값.  kb: 밀어냄(이어지는 타 0, 마지막과 한 방 3)
# mode: F = 막는다, S = 막을 수 없고 피한다.  strong: 1 = 넘어뜨린다.  lock: 겨눔을 잠그는 틱(타격 앞).
Hit = namedtuple('Hit', 'clip event shape dims dmg kb mode strong lock', defaults=('F', 0, LOCK))
# PCT: 처음 정한 세기(최대 체력의 %, 보통 난이도) -> 계수. 12-27까지는 268에서 6 · 9 · 11 · 13 · 18 · 22 · 25 · 27 을 잃었다. 12-29(사용자: 「보스 공격력 좀 올려」)부터는 그 약 1.2배다(POWER):
# 등록부의 atk 12 · dmgMul 196 · atkMul 120 으로 6 · 11 · 13 · 15 · 22 · 27 · 31 · 34. 열쇠는 처음의 이름 그대로 둔다. 내림이 두 번이라 계수와 배수를 함께 골랐다(5 의 계수만 40 -> 38)
PCT = {2: 21, 3: 27, 4: 34, 5: 38, 7: 47, 8: 58, 9: 65, 10: 70}
POWER = 120                      # 처음 정한 세기의 몇 %인가(시험이 견준다)
CUT = ('sector', (3.6, 75))
JAB = ('line', (4.1, 1.8))
LANCE = ('line', (7.5, 1.8))                                                 # 깊은 찌르기: 날 끝에서 번개가 3.5칸 더 뻗는다
SWEEP = ('sector', (3.9, 100))
END = 3                                                                      # 마지막 타의 밀어냄


def _h(clip, *rows):
    """rows: (이벤트, 모양, %, 잠그는 틱[, 밀어냄])"""
    return [Hit(clip, r[0], *r[1], PCT[r[2]], r[4] if len(r) > 4 else 0, 'F', 0, r[3]) for r in rows]


HITS = {
    'tri': _h('tri', ('h1', CUT, 4, LOCK), ('h2', CUT, 4, LOCK_IN), ('h3', CUT, 7, 4, END)),
    'duo': _h('duo', ('h1', CUT, 4, LOCK), ('h2', CUT, 3, LOCK_IN), ('h3', CUT, 4, LOCK), ('h4', CUT, 7, LOCK_IN, END)),
    'stab': _h('stab', ('h1', JAB, 3, LOCK), ('h2', JAB, 3, 2), ('h3', JAB, 3, 2), ('h4', JAB, 3, 2), ('h5', LANCE, 8, LOCK, END)),
    'flash': _h('flash', ('h1', CUT, 3, LOCK), ('h2', CUT, 3, LOCK_IN), ('h3', CUT, 4, LOCK_IN), ('h4', CUT, 7, LOCK, END)),
    'pass': _h('pass', *[(f'h{i}', ('line', (9.0, 2.4)), 5, 4, END if i == 3 else 0) for i in (1, 2, 3)]),        # 판정은 길의 처음(DASH)에서 길을 따라 놓는다
    'drop': [Hit('drop', 'h1', 'disc', (3.0,), PCT[9], END, 'F', 1, 6)],                                           # 판정은 떨어지는 자리에 놓는다
    'cast': _h('cast', ('h1', CUT, 7, LOCK, END)),
    'wave': [],
    'ankle1': [Hit('ankle1', 'h1', *SWEEP, PCT[7], END, 'S')],
    'ankle2': [Hit('ankle2', 'h1', *SWEEP, PCT[7], 0, 'S'), Hit('ankle2', 'h2', *SWEEP, PCT[7], END, 'S')],
    'turn': _h('turn', ('h1', CUT, 5, LOCK), ('h2', CUT, 7, LOCK_IN, END)),
}
# 무엇으로 치는가 (적지 않은 타 = 날로 벤다): 'butt' 자루 끝의 쇠 마개, 'thrust' 날로 찌른다. 클립의 검사와 자취(trail)가 읽는다
BY = {'duo': {'h2': 'butt', 'h4': 'butt'}, 'stab': {f'h{i}': 'thrust' for i in range(1, 6)}}
# 던지는 번개 창. 생기는 틱 f<i>, 던지는 틱 t<i>. at: 떠 있는 자리(라이덴의 왼쪽, 위, 앞). 던지기 lock 틱 앞까지 창끝이 플레이어를 따라간다. 막을 수 있다: 금빛 별은 던지는 틱에 그 창에 뜬다
SHOTS = {'cast': {'n': 3, 'at': ((1.15, 2.35, .1), (-1.15, 2.35, .1), (0.0, 2.95, -.1)), 'speed': 1.8, 'half': 0.9, 'y': 1.25, 'life': 14, 'dmg': PCT[4], 'kb': 0, 'mode': 'F', 'lock': 1, 'flare': 4}}
# 바닥을 달리는 번개. 떠나는 틱 w<i> 마다 부채꼴의 각도들(라이덴이 보는 쪽에서). 막을 수 없다: 갈래 사이로 비키거나 닷지한다
LINES = {'wave': {'fan': {'w1': (-20, 0, 20), 'w2': (-10, 10)}, 'speed': 1.1, 'half': 0.8, 'from': 1.6, 'len': 17.0, 'dmg': PCT[7], 'kb': END, 'mode': 'S', 'lock': 3}}

# =====================================================================================================================
# 5. 순간이동과 몸이 가는 길
# 부른 틱을 0으로: 0 = 허물어지는 몸을 그 자리에 놓는다, hide = 몸을 감춘다, bolt = 도착할 자리에 번개가 꽂힌다, move = 몸의 자리를 옮긴다(도착하는 허물도 여기서 놓는다), show = 몸이 다시 보인다
BLINK = {'hide': 1, 'bolt': 2, 'move': 3, 'show': 5}
BLINK_LEAD = 2                    # 패턴 앞의 순간이동에서는 이 틱(= 번개가 꽂히는 틱)에 패턴의 0틱이 시작한다: 몸은 패턴의 3틱에 보인다
# 도착할 자리: 플레이어에서의 거리와, 화면(플레이어가 보는 쪽)에서의 각도(+ 는 화면의 오른쪽). 'her' = 지금 라이덴이 있는 쪽을 그 범위 안으로 당긴 각도.
# 설 수 없는 자리(rlk:mboss/mv/ok)면 각도를 넓혀 가며 다음 자리를 찾고, 끝내 없으면 제자리에서 다시 나타난다. 화면 밖(±95도 밖)으로는 가지 않는다
SPOTS = {
    'front': (2.6, ('her', 40)),  # 앞: 지금 있는 쪽, 화면의 ±40도 안
    'side': (2.7, (80, -80)),     # 옆: 지금 있는 쪽의 반대편부터
    'mid': (7.5, ('her', 28)),
    'far': (10.5, ('her', 22)),
    'lane': (7.5, (0, -42, 42)),  # 지나가며 베기의 처음 자리: 첫 번 · 둘째 · 셋째
    'stop': (4.6, ('her', 40)),   # 셋째를 지나간 뒤에 멎는 자리
    'above': (3.0, ('her', 50)),  # 내려꽂기: 떠 있는 자리의 발밑
}
BLINKS = {'flash': {'b1': 'side'}, 'pass': {'b1': 'lane', 'b2': 'lane', 'b3': 'stop'}, 'drop': {'b1': 'above'}, 'cast': {'b1': 'front'}, 'turn': {'b1': 'side'}}
# 지나가며 베기: 타격 3틱 앞부터 타격 틱까지 길의 처음에서 플레이어의 바로 앞(stop 칸)까지 달린다. 길은 lock 틱 앞에 잠근다. 지나간 자리의 번개는 플레이어의 뒤로 past 칸 더 이어진다
DASH = {'ticks': 3, 'stop': 1.5, 'past': 5.0}
# 내려꽂기: 떠 있는 높이(클립의 air), 떨어지는 틱(fall ~ h1), 떨어지는 자리는 플레이어의 앞 land 칸. b1 다음 틱부터 h1 까지는 맞지 않는다
DROP = {'air': 3.8, 'land': 1.9}

# tid: `#pat rdm` 의 번호이자 시험 번호.  clip: 처음에 트는 클립.  win: 빈틈을 주는 조건
#   'last' 마지막 타를 퍼펙트로 막음 · 'all' 모든 타를 퍼펙트로 막음(마지막만이면 flinch) · 'dodge' 마지막 쓸기를 피함(퍼펙트 닷지면 길게) · None 없음
# open: 빈틈의 클립.  rng: 시작할 수 있는 거리(가까운 끝, 먼 끝).  pre: 그 밖이면 먼저 순간이동할 자리(SPOTS).  always: 거리와 상관없이 순간이동으로 시작한다
Pat = namedtuple('Pat', 'key tid name clip win open rng pre always')
PATTERNS = [
    Pat('tri', 1, '빠르게 세 번 베기', 'tri', 'last', 'tri_open', (0.0, 3.8), 'front', False),
    Pat('duo', 2, '두 번, 쉼, 두 번', 'duo', 'last', 'duo_open', (0.0, 3.8), 'front', False),
    Pat('stab', 3, '연속 찌르기', 'stab', 'last', 'stab_open', (0.0, 4.4), 'front', False),
    Pat('flash', 4, '파고들어 세 번, 옆에서 한 번', 'flash', 'last', 'flash_open', (0.0, 60.0), 'front', True),
    Pat('pass', 5, '지나가며 베기 세 번', 'pass', 'all', 'pass_open', (6.0, 9.0), 'mid', False),
    Pat('drop', 6, '머리 위에서 내려꽂기', 'drop', 'last', 'drop_open', (0.0, 60.0), None, False),
    Pat('cast', 7, '번개 창 세 자루, 파고들기', 'cast', 'last', 'flash_open', (8.5, 12.5), 'far', False),
    Pat('wave', 8, '바닥을 달리는 번개', 'wave', None, None, (5.5, 10.0), 'mid', False),
    Pat('ankle1', 9, '발목 쓸기', 'ankle1', 'dodge', 'ankle_open', (0.0, 3.8), 'front', False),
    Pat('ankle2', 62, '발목 쓸기 (두 번)', 'ankle2', 'dodge', 'ankle_open', (0.0, 3.8), 'front', False),
    Pat('turn', 10, '흘려내고 옆에서', 'turn', 'last', 'turn_open', (0.0, 60.0), None, False),
]
PAT = {p.key: p for p in PATTERNS}
KEYS = tuple(PAT)
TID = {p.key: p.tid for p in PATTERNS}
FAMILY = {'ankle': ('ankle1', 'ankle2')}                                      # 고를 때는 하나로 센다. 처음은 한 번, 그 뒤로는 둘 가운데 하나
FIRST = ('tri', 'cast', 'duo', 'pass', 'ankle', 'stab', 'drop', 'flash', 'wave')              # 처음 아홉의 차례
# 그 뒤의 무게 (가까움 4.5칸까지, 중간 9칸까지, 멂). 방금 쓴 것은 0. 멀리서 쏘는 둘(RANGED)은 잇달아 나오지 않는다
WEIGHTS = {'tri': (4, 1, 0), 'duo': (4, 1, 0), 'stab': (3, 2, 1), 'flash': (2, 4, 4), 'pass': (1, 4, 3), 'drop': (2, 3, 2), 'cast': (2, 2, 4), 'wave': (1, 3, 3), 'ankle': (3, 0, 0)}
BANDS = (4.5, 9.0)
RANGED = ('cast', 'wave')
# 패턴이 끝난 뒤 이 확률(%)로 순간이동해 물러난다(SPOTS['mid']). 잇달아 두 번은 물러나지 않는다. 물러난 뒤에는 REST_OUT 만 쉰다
OUT = {'tri': 45, 'duo': 45, 'stab': 35, 'flash': 35, 'pass': 0, 'drop': 30, 'cast': 25, 'wave': 0, 'ankle': 35, 'turn': 60}
OPEN_LEN = {'tri': 24, 'duo': 24, 'stab': 32, 'flash': 26, 'pass': 34, 'drop': 40, 'cast': 26, 'wave': None, 'ankle1': (18, 28), 'ankle2': (18, 28), 'turn': 24}      # 빈틈(틱)
# 욕심: 콤보의 넷째 타가 들어오면(빈틈 · 그로기 · 넉다운 · 패턴이 도는 중에 넣은 것은 세지 않는다) 이 확률로 `turn` 이 바로 시작한다. 한 번 나오면 cool 틱 동안 다시 나오지 않는다
GREED = {'chance': 60, 'cool': 200}

# 이어지는 음: 한 패턴 안에서 퍼펙트로 막을 때마다 다음 음을 낸다(플레이어 갈래의 소리 블록)
NOTES = (0.667, 0.749, 0.841, 1.0, 1.122, 1.335, 1.498, 1.682)

# =====================================================================================================================
# 6. 모듈의 가짜 이름(점수판 rdm). 여기에 없는 `#이름 rdm` 을 쓰면 생성기가 멈춘다. 만드는 사람이 lib.FP_EXTRA 에 더해 쓴다
FP = {
    '#clk': '싸움의 틱', '#ph': '페이즈', '#pat': '도는 패턴의 번호(0 = 없음)', '#pt': '패턴의 틱(시작한 틱 0)', '#done': '패턴이 끝났다',
    '#rec': '쉬는 틱', '#opn': '빈틈의 남은 틱(0 = 아님)', '#lock': '1 = 다음 패턴을 고르지 않는다(시험)',
    '#n': '이 패턴에서 판정이 난 타의 수', '#pf': '이 패턴에서 퍼펙트로 막은 수', '#nt': '이어진 음의 차례', '#res': '방금 난 결과(0 맞음 · 1 · 2 · 3 막음 · 4 피함 · 5 퍼펙트 닷지)',
    '#gr': '흘려내기가 다시 나올 수 있을 때까지의 틱', '#sq': '첫 차례에서 다음 것(0 ~ 8, 9 = 끝)', '#last': '바로 앞 패턴의 번호',
    '#an': '발목 쓸기를 쓴 수', '#kd': '넉다운의 틱', '#skc': '스킬이 끊는다', '#skd': '스킬이 넘어뜨린다',
    # 순간이동(blink.py). 바깥에서는 읽기만 한다
    '#bk': '순간이동의 시계(0 = 아님, 1 = 부른 틱)', '#bs': '도착할 자리의 종류(SPOTS 의 차례 1 ~)', '#gone': '1 = 몸이 감춰져 있다(맞지 않는다)',
}
EXTRA_FP = ()

# =====================================================================================================================
# 7. 리그의 부르는 말 (모두 @s = 몸, 그 발밑). 몸 11 + 땋은 머리 + 매듭 두 끈 + 창 + 날의 번개 = 부품 16, 그림자 하나
PARTS = ('pelvis', 'torso', 'head', 'arm_r', 'fore_r', 'arm_l', 'fore_l', 'thigh_r', 'shin_r', 'thigh_l', 'shin_l', 'braid', 'tl_l', 'tl_r', 'spear', 'volt')
RIG_CALLS = ('init', 'spawn', 'tick', 'follow_now', 'share', 'kill', 'uninstall', 'hide', 'unhide', 'volt/off', 'volt/low', 'volt/high', 'volt/lance')
#   init       점수판을 만든다            spawn       부품을 (다시) 세우고 idle 을 건다
#   tick       한 틱: 없어진 부품 다시 세움, 몸 따라가기, 클립의 한 틱
#   follow_now 몸이 훅 안에서 순간 이동한 틱에 부품을 그 자리로 옮긴다
#   share      느린 화면(player/def/beat/st)이 읽는 이름으로 앞 자리와 지금 자리를 옮겨 적는다: #mv #px #py #pz #pw hrRigQ, @s hrRigQx hrRigQy hrRigQz hrRigQw
#   volt/<세기>    창의 날에 붙은 번개(부품 volt: 창과 같은 자세로 움직이고, 세기에 따라 다른 모델의 그림이 바뀐다)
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
# 8. 효과와 소리. fx/p/<이름> 은 부르는 자리와 방향에 나온다(tools/build_raiden_fx.py). 매크로 값은 정수, 거리는 10분의 1칸
FX = {
    'star_v': (),                 # 보라 별: 막을 수 없는 타의 예고. 부른 자리에 그대로(p1.sign_at: 앞손 옆의 자루, 높이 1.3칸)
    # 물
    'foot': ('r',),               # 발을 디딘 자리에서 번지는 물결. r = 넓이
    'stamp': (),                  # 창 자루로 바닥을 찍음: 자루 밑에서 튀는 물
    'sparks': ('n',),             # 쇠가 부딪친 불티. n = 개수
    'scrape': (),                 # 날이 바닥을 긁는 한 틱: 뒤로 낮게 튀는 불티와 갈라지는 물
    'stuck': (),                  # 날이 바닥에 박힘: 솟는 물줄기와 물결
    'thud': ('r',),               # 몸이나 창이 바닥에 떨어짐
    'wind': (),                   # 크게 휘두른 창이 일으킨 바람에 밀리는 물(바닥에만)
    # 번개
    'arc': ('r',),                # 부른 자리의 둘레(반지름 r)에 잠깐 튀는 가는 번개 한두 가닥. 3 ~ 4틱. 거듭 부른다
    'burst': ('r',),              # 부른 자리에서 사방으로 갈라져 나가는 번개(반지름 r). 4 ~ 5틱. 타격이 닿았거나 막혔을 때
    'cut': ('a',),                # 큰 타의 날에서 갈라져 나가는 번개: 부른 방향으로, 굴림 a 도(정수). 4틱
    'bolt': (),                   # 하늘에서 바닥의 이 자리에 꽂히는 가는 번개. 도착할 자리를 알리고, 큰 타에 곁들인다. 5 ~ 6틱, 바닥에 짧은 금
    'sky': (),                    # 하늘에서 꽂히는 굵은 번개와 바닥에서 튀는 갈래: 내려꽂기. 9 ~ 10틱
    'rise': (),                   # 바닥에서 하늘로 치솟는 번개: 위로 사라질 때. 6틱
    'crack': ('r',),              # 바닥에 유리 금처럼 갈라지는 번개(반지름 r). 8틱
    'streak': ('l',),             # 부른 자리에서 보는 쪽으로 l 만큼 이어진 가로 번개(몸이 지나간 길, 높이 1.1칸). 6틱에 흐려진다
    'slash': ('a',),              # 지나가며 벤 자리: 가는 초승달과 갈래, 굴림 a 도. 5틱
    'run': (),                    # 바닥을 달리는 번개의 한 마디(진행 방향으로 1.1칸, 높이 1.2칸). 7틱. 매 틱 머리의 자리에서 부른다
    'lance': ('i',),              # 번개 창 하나(길이 3.5칸)를 부른 자리와 방향에 세운다: 5틱에 자라고 스스로 일렁인다. 태그 rlk_rd_lc 와 rlk_rd_lc<i>. 모듈이 tp 로 옮기고 kill 하면 없어진다
    'lance_hit': (),              # 창이 부딪쳐 흩어진다. 5틱
}
FX_FIXED = ('clear',)             # fx/clear: 라이덴의 효과를 모두 지운다
LANCE_TAG = 'rlk_rd_lc'
# 순간이동의 허물: boss/raiden/ghost/** 는 tools/build_raiden_ghost.mjs 가 쓴다. 부른 자리(두 발 사이의 바닥)와 방향에 나온다. p = 자세의 이름
GHOST = {'out': ('p',), 'in': ('p',), 'clear': ()}                         # out: 7틱에 걸쳐 가로로 갈라져 흩어진다. in: 거꾸로 4틱에 모여 몸이 된다. clear: 모두 지운다
GHOST_POSES = ('guard', 'low', 'dash', 'air')                                # 선 자세, 벤 뒤의 낮은 자세, 앞으로 뻗어 달리는 자세, 공중에서 창을 아래로 겨눈 자세(이것은 모일 때만 있다: 공중에서 사라지는 때가 없다)
STAR = 'function rlk:boss/scarlet/fx/p/glint {c:2}'            # 금빛 별(막을 수 있음)과 그 도우미 소리(간고등어 · 쉬움에서만): 모든 보스가 같은 신호를 쓴다
STAR_SND = 'function rlk:boss/scarlet/fx/snd/parry_cue'
# 창의 날에 붙은 번개(리그의 부품 volt. 창과 똑같이 움직인다): rig/volt/<세기>. 표는 클립마다 (처음 틱, 끝 틱, 세기)이고 그 밖의 틱은 off.
#   low 가는 번개 한두 가닥이 기어 다닌다 · high 날 전체에서 튄다(큰 타의 앞뒤) · lance 날 끝에서 앞으로 3.5칸 뻗는다(깊은 찌르기의 3틱)
VOLTS = ('off', 'low', 'high', 'lance')
VOLT = {
    'arrive': ((0, 8, 'low'),),
    'tri': ((2, 32, 'low'), (33, 38, 'high')),
    'duo': ((2, 12, 'low'), (13, 24, 'high'), (25, 38, 'low'), (39, 52, 'high')),
    'stab': ((2, 42, 'low'), (43, 54, 'high'), (55, 57, 'lance'), (58, 61, 'low')),
    'flash': ((2, 12, 'low'), (13, 35, 'high'), (40, 49, 'low'), (50, 55, 'high')),
    'pass': ((2, 12, 'low'), (13, 17, 'high'), (22, 28, 'low'), (29, 33, 'high'), (38, 44, 'low'), (45, 49, 'high'), (54, 62, 'low')),
    'drop': ((0, 4, 'high'), (14, 22, 'low'), (23, 33, 'high'), (34, 42, 'low')),
    'cast': ((2, 43, 'low'), (49, 58, 'low'), (59, 64, 'high')),
    'wave': ((2, 13, 'low'), (14, 18, 'high'), (19, 27, 'low'), (28, 32, 'high')),
    'ankle1': ((2, 13, 'low'), (14, 18, 'high')),
    'ankle2': ((2, 13, 'low'), (14, 18, 'high'), (19, 26, 'low'), (27, 31, 'high')),
    'turn': ((0, 3, 'high'), (8, 17, 'low'), (18, 31, 'high')),
}
SOUNDS = {                        # fx/snd/<이름>: ((소리, 크기, 높이), …). 모두 바닐라의 소리
    'foot': (('entity.iron_golem.step', 0.6, 0.8), ('entity.skeleton_horse.step_water', 0.45, 0.945)),
    'draw': (('block.chain.hit', 0.5, 1.2), ('item.armor.equip_chain', 0.25, 1.4)),
    'stamp': (('item.trident.hit_ground', 0.7, 0.8), ('block.heavy_core.place', 0.7, 0.7), ('entity.skeleton_horse.gallop_water', 0.5, 0.9)),
    'swing': (('item.spear.attack', 0.7, 1.15),),
    'swing_big': (('item.spear.attack', 0.8, 0.85), ('entity.ender_dragon.flap', 0.3, 1.3)),
    'thrust': (('item.spear.attack', 0.7, 1.35),),
    'strike': (('block.anvil.land', 0.3, 1.5),),
    'scrape': (('block.grindstone.use', 0.35, 0.8), ('entity.boat.paddle_water', 0.36, 1.12)),
    'stuck': (('item.trident.hit_ground', 0.8, 0.7), ('block.heavy_core.place', 0.8, 0.7), ('entity.player.splash', 0.35, 1.0)),
    'pull': (('item.trident.return', 0.4, 0.8), ('entity.boat.paddle_water', 0.4, 1.2)),
    'ring': (('block.anvil.land', 0.5, 1.2), ('item.trident.hit', 0.6, 0.9)),
    'creak': (('block.wood.step', 0.6, 0.6),),
    'catch': (('block.chain.hit', 0.6, 1.1),),
    'thud': (('entity.ravager.step', 0.7, 0.7), ('entity.player.splash', 0.36, 0.84)),
    # 번개
    'charge': (('block.amethyst_block.resonate', 0.6, 1.8), ('entity.bee.sting', 0.25, 2.0)),           # 날에 번개가 붙는다: 패턴의 처음
    'zap': (('entity.lightning_bolt.impact', 0.16, 1.9),),                                               # 작은 번개: 묶음 안의 타
    'zap_big': (('entity.lightning_bolt.impact', 0.35, 1.5), ('item.trident.thunder', 0.18, 1.6)),        # 큰 타
    'blink_out': (('item.trident.throw', 0.6, 1.45), ('entity.lightning_bolt.impact', 0.14, 2.0)),
    'blink_in': (('entity.ender_dragon.flap', 0.22, 1.75), ('entity.lightning_bolt.impact', 0.22, 1.7)),
    'sky': (('entity.lightning_bolt.thunder', 0.5, 1.3), ('entity.lightning_bolt.impact', 0.7, 1.1), ('item.trident.thunder', 0.4, 1.0)),
    'rise': (('item.trident.riptide_1', 0.5, 1.6), ('entity.lightning_bolt.impact', 0.25, 1.6)),
    'lance_form': (('block.amethyst_block.resonate', 0.5, 1.4),),
    'lance': (('item.trident.throw', 0.8, 1.2), ('entity.lightning_bolt.impact', 0.2, 1.8)),
    'lance_hit': (('item.trident.hit', 0.7, 1.4), ('entity.lightning_bolt.impact', 0.3, 1.6)),
    'run': (('entity.lightning_bolt.impact', 0.4, 0.9), ('item.trident.riptide_2', 0.4, 1.2)),
    'turn': (('block.anvil.land', 0.35, 1.7), ('entity.lightning_bolt.impact', 0.35, 1.6)),
}


def fx_real():
    return (L.FN / ROOT / 'fx' / 'p').is_dir()


def fx(name, **a):
    """효과를 부르는 한 줄(자리는 부르는 쪽이 정한다). 아직 만들지 않았으면 빈 글."""
    assert name in FX and tuple(sorted(a)) == tuple(sorted(FX[name])), (name, a)
    args = (' {' + ','.join(f'{k}:{int(v)}' for k, v in a.items()) + '}') if a else ''
    return f'function {NS}fx/p/{name}{args}' if (L.FN / ROOT / 'fx/p' / f'{name}.mcfunction').exists() else ''


def ghost(call, **a):
    """순간이동의 허물을 부르는 한 줄(자리와 방향은 부르는 쪽이 정한다). 아직 만들지 않았으면 빈 글."""
    assert call in GHOST and tuple(sorted(a)) == tuple(sorted(GHOST[call])) and a.get('p', 'guard') in GHOST_POSES, (call, a)
    f = f'{call}/{a["p"]}' if a else call
    return f'function {NS}ghost/{f}' if (L.FN / ROOT / 'ghost' / f'{f}.mcfunction').exists() else ''


def volt(level):
    """창의 날에 붙은 번개의 세기를 바꾸는 한 줄(@s = 몸)."""
    assert level in VOLTS, level
    return rig(f'volt/{level}')


def snd(name):
    """소리를 내는 한 줄. 부른 자리에서 난다."""
    assert name in SOUNDS or name.startswith('note/'), name
    return f'function {NS}fx/snd/{name}' if (L.FN / ROOT / 'fx/snd' / f'{name}.mcfunction').exists() else ''

# =====================================================================================================================
# 9. 시험 명령 (rlk:boss/test/pattern {id:N})
TESTS = {**{p.tid: p.key for p in PATTERNS}, 19: 'groggy', 39: 'knockdown', 40: 'skill cancel', 60: 'floor (60 %)', 98: 'blink', 99: 'hold (toggle)'}


# =====================================================================================================================
# 10. 검사
def hit_ticks(key):
    return tuple(ev(h.clip, h.event) for h in HITS[key])


DODGE_WAIT = 12                 # 퍼펙트 닷지 뒤로 맞지 않는 세계의 틱 열하나(player/def/beat/d/clock)가 지난 첫 틱


def tight(ts):
    """닷지로만 피하는 것들이 닿는(떠나는) 틱 ts 가운데, 난이도의 빠르기(+q %)로는 퍼펙트 닷지 뒤로 맞지 않는 동안에 둘째가 와 버리는 곳 [(앞의 틱, 뒤의 틱, 그렇게 되는 가장 작은 q)]"""
    out = [(a, b, next((q for q in range(1, 31) if (b - a) * 100 // (100 + q) < DODGE_WAIT), None)) for a, b in zip(ts, ts[1:])]
    return [x for x in out if x[2]]


def close_dodges():
    """그 사이에서는 빠르기가 쉰다 [(패턴, 앞의 틱, 뒤의 틱, 가장 작은 q)]: 발목 쓸기 둘, 바닥을 달리는 번개 둘"""
    return [(p, *x) for p in PATTERNS for x in tight([t for t, h in zip(hit_ticks(p.key), HITS[p.key]) if h.mode == 'S'] + [ev(p.clip, e) for e in LINES.get(p.key, {'fan': {}})['fan']])]


def star_tick(key, i):
    """i 번째(1부터) 타의 별이 뜨는 틱. 묶음 안의 타면 None."""
    h = HITS[key][i - 1]
    return CLIPS[h.clip][2].get(f'{"s" if h.mode == "F" else "v"}{i}')


def _check():
    assert set(HITS) == set(KEYS) == set(OPEN_LEN)
    assert len(set(TID.values())) == len(TID)
    for name, (ln, loop, evs) in CLIPS.items():
        assert all(0 <= t < ln for t in evs.values()), f'클립 {name}: 이벤트가 길이 밖'
        assert loop is None or loop == (0, ln), name
        for e, t in evs.items():
            if e[0] == 'b' and e[1:].isdigit():
                assert evs[f'a{e[1:]}'] == t + BLINK['show'] or name == 'drop', f'{name} {e}: 다시 보이는 틱이 다르다'
        assert all(0 <= a <= b < ln and v in VOLTS for a, b, v in VOLT.get(name, ())), f'{name}: 날의 번개'
    assert set(VOLT) == {p.clip for p in PATTERNS} | {'arrive'}
    assert {k for k, v in CLIPS.items() if 'b1' in v[2]} == set(BLINKS) and all(set(v) == {e for e in CLIPS[k][2] if e[0] == 'b' and e[1:].isdigit()} and set(v.values()) <= set(SPOTS) for k, v in BLINKS.items())
    for k, s in SHOTS.items():
        assert all(ev(k, f't{i + 1}') - ev(k, f't{i}') >= THROW_GAP for i in range(1, s['n'])), f'{k}: 던지는 창의 사이가 너무 짧다'
        assert hit_ticks(k)[0] - ev(k, f't{s["n"]}') - s['life'] - 1 >= GAP_MIN, f'{k}: 가장 늦게 닿는 창과 이어지는 타의 사이가 너무 짧다'          # 물러나는 사람에게는 창이 수명을 다해서야 닿는다
    for p in PATTERNS:
        ts, evs = hit_ticks(p.key), CLIPS[p.clip][2]
        seen = [(t + BLINK['bolt'], evs[f'a{e[1:]}']) for e, t in evs.items() if e[0] == 'b' and e[1:].isdigit()]          # 번개가 꽂히는 틱, 몸이 보이는 틱
        for i, (h, t) in enumerate(zip(HITS[p.key], ts), 1):
            gap = t - (ts[i - 2] if i > 1 else -99)
            assert gap >= GAP_MIN and GAP_MIN * 100 // 121 + HOLD >= PAR_GAP, f'{p.key} {i}: 앞 타와 {gap}틱'
            assert (star_tick(p.key, i) == t - (CUE if h.mode == 'F' else CUE_V)) if gap >= GROUP else star_tick(p.key, i) is None, f'{p.key} {i}: 별의 틱'
            tell = t if i == 1 else gap
            for bolt, a in seen:
                if a < t and not any(a < x < t for x in ts):
                    tell = t - bolt
                    assert t - a >= SEEN_MIN, f'{p.key} {i}: 다시 보이고 {t - a}틱 만에 친다'
            assert tell >= (TELL_BIG if h.strong else TELL_MIN) or gap < GROUP + 4, f'{p.key} {i}: 예비 동작 {tell}틱'
            assert h.dmg in PCT.values() and 0 < h.lock < min(gap, t), f'{p.key} {i}'
        for i, (e, fan) in enumerate(LINES.get(p.key, {'fan': {}})['fan'].items(), 1):
            assert evs[f'v{i}'] == evs[e] - CUE_V, f'{p.key} {e}: 보라 별의 틱'
        want = OPEN_LEN[p.key]
        assert (p.win is None) == (p.open is None) == (want is None), p.key
        if p.open:
            o = CLIPS[p.open][2]
            got = (o['short'] - o['open'], o['back'] - o['open']) if isinstance(want, tuple) else o['back'] - o['open']
            assert got == want, f'{p.key}: 빈틈 {got}, 표 {want}'
        mv = MOVES[p.clip]
        assert all(0 <= a < b <= CLIPS[p.clip][0] for a, b in mv) and all(b <= c for (_, b), (c, _) in zip(mv, mv[1:])), p.key
        assert not any(a < h <= b for a, b in mv for h in ts), f'{p.key}: 타격 틱에 몸이 움직인다'
        assert p.pre is None or p.pre in SPOTS and p.rng[0] <= SPOTS[p.pre][0] <= p.rng[1], f'{p.key}: 순간이동한 자리가 시작할 거리 밖이다'
    assert set(MOVES) == {p.clip for p in PATTERNS}
    fams = {k for k in KEYS if not any(k in v for v in FAMILY.values())} | set(FAMILY)
    assert set(WEIGHTS) == set(FIRST) == fams - {'turn'} and set(OUT) == fams and set(RANGED) <= fams
    assert all(sum(w[b] for w in WEIGHTS.values()) >= 8 for b in range(3))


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
                          'written': written(CLIPS, WRITTEN), 'volts': VOLTS, 'ghosts': GHOST_POSES, 'dash': {'pass': DASH}, 'blink': BLINK, 'by': BY,
                          'clips': {k: {'id': i, 'len': v[0], 'loop': list(v[1]) if v[1] else None, 'events': v[2]} for i, (k, v) in enumerate(CLIPS.items())}},
                         ensure_ascii=False))
    elif '--table' in sys.argv:
        for p_ in PATTERNS:
            e_ = CLIPS[p_.clip][2]
            print(f'{p_.tid:3d} {p_.key:7s} {p_.name}: 타격 {hit_ticks(p_.key)} 빈틈 {OPEN_LEN[p_.key]}' + ''.join(f' · {k} {t}' for k, t in e_.items() if k[0] in 'btw' and k[1:].isdigit()))
    elif '--check' in sys.argv:
        if rig_real():
            check_manifest(json.loads(MANIFEST.read_text(encoding='utf-8')))
        print(f'라이덴의 약속표: 패턴 {len(PATTERNS)}, 클립 {len(CLIPS)}, 타격 {sum(map(len, HITS.values()))}, 리그 {"있음" if rig_real() else "없음"}: 맞음')
    else:
        print(__doc__)
