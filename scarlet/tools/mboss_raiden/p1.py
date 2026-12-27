"""1페이즈의 패턴 열하나(api.PATTERNS). 타격 · 별 · 거리 · 틱은 모두 api 의 표에서 온다. 여기에는 그 표를 틱마다의 명령으로 푸는 일과, 패턴마다 다른 것(EXTRA: 달려 지나가기, 하늘에서
떨어지기, 창 던지기, 바닥의 번개, 발목 쓸기, 흘려내기)이 있다. 날아가는 창과 바닥의 번개는 proj.py, 순간이동은 blink.py, 날의 번개(api.VOLT)는 lib.PB 의 일이다.

한 패턴의 틱: 앞 타의 결과를 읽고(타격 다음 틱) → 겨눔이 잠기지 않았으면 플레이어 쪽으로 돌고 → 발을 떼는 틱이면 다가서거나 물러서고 → 별 · 소리 · 판정 · 창이 지나온 자리 · 번개.
사라지는 틱(b)부터 새 자리로 옮겨 갈 때까지는 돌지 않고, 다시 보이는 틱(a)까지는 물도 창이 지나온 자리도 없다.
"""
import math

from . import api, blink
from .body import add_left
from .lib import (OBJ, CY, ARENA_M, AVATAR, PLAYER, L, BEAT_ON, PURPLE, TURN, PB, CM, GROUND, SHAPE, sset, add, sop, fn, iff, gate, here, fx, snd, put, num, spot, blade_at, sign_at, have_track,
                  trail_swing, way, landings, NEW_DIST)

SCORES = {}                                 # 제 점수는 없다(셈은 #t). 생성기는 있는 것으로 안다
CUE_SWING = 2                               # 휘두르는 소리: 타격 이만큼 앞, 날을 던지는 틱
SKIM = 0.25                                 # 바닥에 닿은 끝이 이보다 빨리 지나가면(칸/틱) 물이 그쪽으로 튄다. 느리면 닿은 자리에 물결만 인다
BIG = {'tri': 3, 'duo': 4, 'stab': 5, 'flash': 4, 'cast': 1, 'turn': 2}          # 번개가 날에서 크게 갈라지고 바닥의 물이 쓸리는 타. 찌르는 타에서는 물만: 날 끝에서 뻗는 번개(리그의 volt/lance)가 이미 있다
ARC, ARC_LOW = 7, 5                         # 날의 둘레에 튀는 번개의 반지름(10분의 1칸): 타격마다, 바닥을 쓰는 날 밑에서
FLOOR = 0.15                                # 바닥을 따라 튀는 번개의 높이
ARC_TOP, ARC_DROP = 0.95, 0.5               # 타격마다 튀는 번개의 가운데는 ARC_TOP 보다 높지 않게 날에서 ARC_DROP 칸까지 내린다: 높으면 카메라에서 볼 때 그 뒤에 선 라이덴의 얼굴을 덮는다
BURST, BURST_LAST = 6, 11                   # 막힌 자리에서 갈라지는 번개의 반지름: 이어지는 타, 마지막 타
SPARKS, SPARKS_LAST = 5, 8                  # 그 자리의 불티(8개까지)
CHEST, AT_HIM = 1.15, 1.2                   # 지나가며 벤 자리: 플레이어의 가슴 높이, 길의 끝에서 이 안에 있으면 그 몸에
MET = 0.6                                   # 쇠가 부딪치는 자리: 아바타에서 라이덴 쪽으로 이만큼
BESIDE = 0.55                               # 타격의 번개는 날이 플레이어를 지난 이만큼 옆에서 튄다: 아바타의 몸에 가리지 않는다
STEEP = 57                                  # 큰 타의 번개는 가로에서 이보다(도) 눕지 않는다: 라이덴이 플레이어의 비스듬히 옆에 서면 누운 번개가 그 얼굴을 덮는다
BLADE = (0.0, 1.25, 1.9)                    # 자리 표가 없을 때 타격의 날
HOW = {                                     # 패턴 안의 순간이동(api.BLINKS): 허물의 두 자세와 그 밖의 것
    ('flash', 'b1'): dict(out='low', into='low'), ('cast', 'b1'): dict(out='guard', into='low'), ('turn', 'b1'): dict(out='low', into='low'),
    ('pass', 'b1'): dict(i=1, out='dash', into='low'), ('pass', 'b2'): dict(i=2, out='dash', into='low'), ('pass', 'b3'): dict(out='dash', into='low'),
    ('drop', 'b1'): dict(out='guard', into='air', leave='rise', show=api.ev('drop', 'a1') - api.ev('drop', 'b1'), inv=api.ev('drop', 'h1') - api.ev('drop', 'a1'))}
OWN = ('pass', 'drop', 'wave')              # 발을 떼는 틱의 걸음을 스스로 정하는 패턴
APART = {'cast': (0, 5), 'p3_throw': (5, 12), 'p3_star': (0, 7)}                    # 다가서지 않고 거리를 맞추는 창(EXTRA 가 정한다)
CAST_AT, CAST_NEAR, CAST_FAR = 10.5, 9.5, 11.0        # 번개 창을 던지는 거리: 더 멀면 창이 닿기 앞에 걸어서 비키고, 더 가까우면 보고 막을 틈이 없다
PASS_AT, PASS_FAR = 6.5, 7.6                # 달려들기 전에 서는 거리: 이보다 멀면 PASS_AT 까지 다가선다. 등을 보이고 달아나도 9칸의 길 안에 든다
WAVE_AT, WAVE_NEAR, WAVE_FAR = 8.5, 8.0, 9.5          # 바닥의 번개를 보내는 거리: 가까우면 갈래 사이가 좁아 설 자리가 없다(±10도의 사이는 6.4칸부터)
SIGNS = 8                                   # 보라 윤곽선이 떠 있는 틱
RIM = 21.95                                 # 몸은 경기장의 가운데에서 22.5칸까지만 가므로(mboss/ar/rd_plane/ok) 이 밖에서는 한 걸음이 막힐 수 있다
GAP = 3                                     # 발을 떼는 창과 창의 사이가 이만큼까지면 서 있는 틱에도 거리를 잰다


def build(W):
    rim(W)
    for p in api.PATTERNS:
        pattern(W, p)
        W.w(f'core/hz/{p.key}', [f'# 방금 만든 판정(@s)에 {p.name}의 꼬리표를 단다', f'tag @s add {api.TAGS["pat"]}', f'tag @s add {api.TAGS["pat"]}_{p.key}'])


def pattern(W, p):
    key, clip = p.key, p.clip
    pb, hits, ticks = PB(key, W), api.HITS[p.key], api.hit_ticks(p.key)
    blinks = api.BLINKS.get(clip, {})
    pb.gone = [(pb.ev(b), pb.ev(f'a{b[1:]}')) for b in blinks]          # (사라지는 틱, 다시 보이는 틱)
    line = api.LINES.get(key)
    aim(pb, [(t, h.lock) for h, t in zip(hits, ticks)] or [(pb.ev(e), line['lock']) for e in line['fan']])
    if key not in OWN:
        moves(pb, hits, ticks)
    pb.at(api.VOLT[clip][0][0], snd('charge', (0.0, 1.2, 0.3)))
    for t, at, r in landings(clip):
        if not hidden(pb, t):
            pb.at(t, fx('foot', at, r=r))
    water(pb)
    for i, (h, t) in enumerate(zip(hits, ticks), 1):
        strike(pb, W, i, h, t)
    outcome(pb, p, len(hits), ticks)
    EXTRA.get(key, lambda pb, W: None)(pb, W)
    for b, where in blinks.items():
        pb.at(pb.ev(b), blink.go(where, **HOW[key, b]))
    pb.at(pb.len, fn('core/pat/end'))
    pb.write()


def hidden(pb, t):
    """몸이 없는 틱인가: 사라진 다음 틱부터 다시 보이는 틱까지(그 틱의 발과 창은 이어지지 않는 자세에서 온다)."""
    return any(b < t <= a for b, a in pb.gone)


# --------------------------------------------------------------------------------------------------------------- 겨눔과 걸음
def aim(pb, beats):
    """beats = [(치는 틱, 그 앞에서 잠그는 틱)]. 잠글 때까지 돌고, 칠 때까지 선다. 마지막 타 뒤로는 돌지 않는다(쉬는 동안 다시 돈다). 순간이동은 옮겨 간 틱에 아바타를 보게 한다."""
    prev, seen = 0, api.BLINK['show'] - api.BLINK['move']
    for t, lock in beats:
        a = prev + 1
        for b, shown in pb.gone:
            if a <= b <= t - lock:
                pb.rng(a, b - 1, TURN)
                a = shown - seen + 1
        pb.rng(a, t - lock, TURN)
        prev = t


def window(pb, a, b, *steps):
    """발을 떼는 창 (a, b) 에서 옮기는 틱은 a+1 ~ b. steps = (처음, 끝, 걸음). 한 틱 앞에 거리를 재어 두면 첫 걸음부터 플레이어의 빠르기를 안다. 앞 창이 GAP 틱 안에 끝났으면 그 사이에도 잰다: 처음부터 다시
    재는 것(core/dist0)이 이어 재는 것보다 비싸다."""
    near = max((w[1] for w in pb.moves if w[1] < a), default=-GAP - 1)
    for t in range(near + 1 if a - near <= GAP else a, a + 1):
        pb.at(t, fn('core/dist'))
    pb.before(a + 1, sset('#left', b - a))
    for t0, t1, go in steps or ((a + 1, b, None),):
        pb.rng(t0, t1, go)


def moves(pb, hits, ticks):
    """발을 떼는 틱(api.MOVES)에만 자리를 옮긴다: 겨눔을 잠그기 전에는 아바타 쪽으로, 잠근 뒤에는 보는 쪽으로."""
    wins = [w for w in pb.moves if w != APART.get(pb.key)]
    before_hit = {max((w for w in wins if w[1] < t), key=lambda w: w[1], default=None) for t in ticks}
    for w in wins:
        a, b = w
        lock = min((t - h.lock for h, t in zip(hits, ticks) if t > b), default=b)
        lock = max(a, min(b, lock)) if lock < b else b
        window(pb, a, b, (a + 1, lock, fn('core/rim/last' if w in before_hit else 'core/rim/in')), (lock + 1, b, fn('core/rim/lunge')))


def rim(W):
    """경기장의 끝에서 바깥을 보는 플레이어에게 순간이동하면 설 곳이 화면 안에 없어 4 ~ 6칸 떨어져 선다. 거기서는 곧은 걸음이 몸의 한계를 넘어 막히므로(core/go 는 서 있는다) 그 걸음을 안쪽으로 당겨
    끝을 따라 걷는다. 끝에서 먼 곳의 걸음은 core/go 의 것 그대로다."""
    at_him = f'facing entity {AVATAR} feet rotated ~ 0'
    for go, way in (('in', at_him), ('last', at_him), ('lunge', 'rotated as @s rotated ~ 0')):
        W.w(f'core/rim/{go}', [f'# 발을 떼는 틱(@s = 몸): core/go/{go}. 경기장의 끝에서 막히면 끝을 따라 걷는다',
                               f'execute at @s unless entity {ARENA_M[:-1]},distance=..{num(RIM)}] {way} if {fn("core/rim/walk")} run return 1', fn(f'core/go/{go}')])
    W.w('core/rim/walk', ['# 경기장의 끝을 따라 걷는 걸음(@s = 몸, 여기 = 몸, 방향 = 가려던 쪽). 아바타가 가깝거나 곧은 걸음이 안 막히면 아무것도 하지 않는다(실패를 돌려준다)',
                          f'execute if score #gone {OBJ} matches 1 run return fail', f'execute if entity {AVATAR[:-1]},distance=..2.81] run return fail',
                          f'execute positioned ^ ^ ^{num(api.STEP)} if function rlk:mboss/mv/ok run return fail', add_left(), NEW_DIST,
                          *[f'execute positioned ^ ^ ^0.5 facing entity {ARENA_M} feet rotated ~ 0 positioned ^ ^ ^{num(k)} if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~' for k in (0.2, 0.4)], 'return 1'])


def keep(W, key, at, far, near=None):
    """멀리서 치는 패턴의 걸음: p/<키>/in 은 발을 떼는 창에서 한 번이라도 far 칸보다 멀면 그 창이 끝날 때까지 at 칸으로 다가서고(#to. 창의 첫 틱에 0으로 한다: stride), p/<키>/keep 은 거기에 더해
    near 칸보다 가까우면 물러선다."""
    w = W.w
    w(f'p/{key}/in', [f'# 발을 떼는 틱(@s = 몸): 아바타가 {num(far)}칸보다 멀어졌으면 이 창이 끝날 때까지 {num(at)}칸으로 다가선다', fn('core/dist'),
                      iff('#d', f'{CM(far) + 1}..', sset('#to', CM(at))),
                      f'execute if score #to {OBJ} matches {CM(at)} if score #d {OBJ} matches {CM(at) + 1}.. run {fn(f"p/{key}/to")}', add_left()])
    w(f'p/{key}/to', ['# 다가서는 걸음(@s = 몸)', sset('#cap', CM(api.STEP)), fn('core/go/pace'), fn('core/go/to')])
    if near:
        w(f'p/{key}/keep', [f'# 발을 떼는 틱(@s = 몸): 아바타가 {num(near)}칸보다 가까우면 {num(at)}칸까지 물러서고, 멀면 다가선다', fn('core/dist'),
                            f'execute if score #d {OBJ} matches ..{CM(near) - 1} run {fn(f"p/{key}/from")}', fn(f'p/{key}/in')])
        w(f'p/{key}/from', ['# 물러서는 걸음(@s = 몸): 남은 길을 남은 틱으로 나눠서', sset('#v', CM(at)), sop('#v', '-=', '#d'), sop('#v', '+=', '#left'), add('#v', -1), sop('#v', '/=', '#left'),
                              f'execute if score #v {OBJ} matches {CM(api.BACK) + 1}.. run {sset("#v", CM(api.BACK))}', fn('core/go/from')])


def stride(pb, a, b, go):
    """멀리서 치는 패턴이 발을 떼는 창 하나(걸음은 keep 의 것)."""
    pb.before(a + 1, sset('#to', 0))
    window(pb, a, b, (a + 1, b, fn(f'p/{pb.key}/{go}')))


# --------------------------------------------------------------------------------------------------------------- 타격
def lay(key, h, tell=1, at=(0.0, 0.0, 0.0), where='', **more):
    """타격 h 의 판정을 몸에서 본 바닥의 자리 at(where 를 주면 그 자리말의 자리. 여럿이면 조건이 맞는 하나)에 놓는다: tell 틱 뒤에 친다. more = L.hz_opts 의 나머지(kbdir)."""
    wheres = [where or here(at, True)] if isinstance(where, str) else where
    return [*L.hz_opts(kb=h.kb, el=0, noparry=1 if h.mode == 'S' else 0, strong=h.strong or None, **more), *[f'execute {x} run {SHAPE[h.shape](*h.dims, tell, h.dmg)}' for x in wheres],
            f'execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run {fn(f"core/hz/{key}")}']


def striker(clip, h, t):
    """t 틱에 치는 것이 있는 자리: 날의 끝에서 조금 안쪽, 자루 끝의 쇠 마개(api.BY 'butt'), 찌르는 날 끝('thrust')."""
    by = api.BY.get(clip, {}).get(h.event)
    return spot(clip, t, 'butt', BLADE) if by == 'butt' else shaft(clip, t, 0.0 if by == 'thrust' else 0.3)


def shaft(clip, t, k):
    """t 틱에 날의 끝(k = 0)과 밑동(k = 1) 사이의 자리."""
    return tuple(a * (1 - k) + b * k for a, b in zip(spot(clip, t, 'tip', BLADE), spot(clip, t, 'base', BLADE)))


def passing(pb, h, t):
    """t 틱에 치는 것이 플레이어를 지나는 자리: 날에서 플레이어의 축에 가장 가까운 점(쇠 마개로 치면 마개)이 다음 자세로 가는 길에서, 축을 BESIDE 칸 벗어난 곳(그 틱의 반 안에서)."""
    butt = api.BY.get(pb.clip, {}).get(h.event) == 'butt'
    return crossing(pb.clip, t, api.DASH['stop'] + 0.1 if pb.key == 'pass' else api.LUNGE_STOP, 'butt' if butt else '')


def crossing(clip, t, ahead, end=''):
    """t 틱에 창의 날(end 를 주면 그 점)이 몸 앞 ahead 칸에 선 플레이어를 지나는 자리."""
    if end:
        a, b = (spot(clip, k, end, BLADE) for k in (t, t + 1))
    else:
        (x, _, z), (u, _, w) = shaft(clip, t, 0.0), shaft(clip, t, 1.0)
        n = (u - x) ** 2 + (w - z) ** 2
        k = min(1.0, max(0.0, ((ahead - z) * (w - z) - x * (u - x)) / n)) if n else 0.0
        a, b = shaft(clip, t, k), shaft(clip, t + 1, k)
    road = [tuple(p + (q - p) * i / 20 for p, q in zip(a, b)) for i in range(11)]
    return next((p for p in road if math.hypot(p[0], p[2] - ahead) >= BESIDE), road[-1])


def roll(clip, h, t):
    """치는 것이 t 틱에 지나가는 쪽: 0 = 라이덴의 왼쪽으로 눕혀, + = 위로 기울여 (도)."""
    a, b = striker(clip, h, t - 1), striker(clip, h, t + 1)
    return round(math.degrees(math.atan2(b[1] - a[1], b[0] - a[0]))) if have_track(clip) else 0


def steep(a):
    """같은 쪽으로, STEEP 도까지 세운 각."""
    return int(math.copysign(min(max(abs(a), STEEP), 180 - STEEP), a))


def strike(pb, W, i, h, t):
    """i 째 타 하나: 별, 휘두르는 소리, 판정, 창이 지나온 자리, 번개, 결과."""
    key, clip = pb.key, pb.clip
    star, n = api.star_tick(key, i), len(api.HITS[key])
    last, alone = i == n, star is not None and (i == n or api.star_tick(key, i + 1) is not None)          # alone = 저 혼자 한 묶음인 타
    if star is not None and h.mode == 'F':
        at = blade_at(clip, star)
        pb.at(star, put(at, api.STAR), put(at, api.STAR_SND))
    elif star is not None:
        sign(pb, star)
    by, at = api.BY.get(clip, {}).get(h.event), passing(pb, h, t)
    pb.at(t - CUE_SWING, snd('thrust' if by == 'thrust' else 'swing_big' if last or alone else 'swing', striker(clip, h, t - CUE_SWING)))
    trail(pb, h.event)
    if last and pb.p.tempo:
        pb.at(t, BEAT_ON)
    if key not in ('pass', 'drop'):                   # 달려 지나가기와 내려꽂기의 판정은 제 길과 제 자리에 놓는다(EXTRA)
        pb.at(t - 1, lay(key, h))
    if key != 'drop':                                 # 내려꽂는 타의 번개는 하늘에서 온다
        pb.at(t, snd('zap_big' if last or alone else 'zap', at), fx('arc', (at[0], max(min(at[1], ARC_TOP), at[1] - ARC_DROP), at[2]), False, r=ARC) if h.mode == 'F' else '')
    if BIG.get(key) == i:
        pb.at(t, '' if by == 'thrust' else fx('cut', at, False, a=steep(roll(clip, h, t))), fx('wind', (0.0, 0.0, 1.2)))
    pb.before(t + 1, fn('core/ev'))
    if h.mode == 'F':
        pb.before(t + 1, iff('#res', '1..3', fn(f'p/{key}/met/{i}')))
        met(pb, W, i, min(1.6, max(0.6, at[1])), last)


def clash(y):
    """쇠가 부딪치는 자리의 말(@s = 몸): 아바타의 바로 앞, 높이 y. 방향은 아바타에서 몸 쪽."""
    return f'at {AVATAR} facing entity @s feet rotated ~ 0 positioned ^ ^{num(y, 2)} ^{num(MET)}'


def met(pb, W, i, y, last, strike='', at=''):
    """막힌 타(다음 틱): 쇠가 부딪친 자리(at, 안 주면 아바타와 몸의 사이)에서 쇳소리(strike, 안 주면 창의 것)와 불티와 번개."""
    at = at or f'{clash(y)} rotated as @s rotated ~ 0'
    W.w(f'p/{pb.key}/met/{i}', [f'# {pb.p.name}: {i}째 타가 막혔다(@s = 몸, 타격 다음 틱)',
                                *[gate(at, c) for c in (strike or api.snd('strike'), api.fx('sparks', n=SPARKS_LAST if last else SPARKS), api.fx('burst', r=BURST_LAST if last else BURST))]])


def sign(pb, t):
    """막을 수 없는 타의 보라 별과 윤곽선."""
    pb.at(t, fx('star_v', sign_at(pb.clip, t), False), api.rig('outline', c=PURPLE, t=SIGNS))


def trail(pb, event):
    """창이 지나온 자리. 몸이 사라진 뒤의 조각은 놓지 않는다."""
    for t, ls in sorted(trail_swing(pb.clip, event).items()):
        if 0 <= t <= pb.len and not hidden(pb, t):
            pb.at(t, ls)


def outcome(pb, p, n, ticks):
    """마지막 타의 다음 틱: 빈틈을 보이는가."""
    if not p.win:
        return
    t, go = ticks[-1] + 1, f'return run {fn(f"core/opn/{p.key}")}'
    if p.win == 'all':
        pb.before(t, gate(f'if score #res {OBJ} matches 3 if score #pf {OBJ} matches {n}..', go), iff('#res', 3, f'return run {fn("core/flinch")}'))
    elif p.win == 'last':
        pb.before(t, iff('#res', 3, go))
    else:
        pb.before(t, iff('#res', 4, go), iff('#res', 5, f'return run {fn(f"core/opn/{p.key}_long")}'))


def scrape(p, yaw=0):
    """물에 든 날이 yaw 쪽으로 지나간다."""
    return put(p, gate(f'rotated ~{yaw} ~', api.fx('scrape')) if yaw else api.fx('scrape'), True)


def water(pb, away=()):
    """창의 두 끝이 바닥의 물에 닿는 때. 바닥에 박히는 창(내려꽂기)은 EXTRA 의 것이다. away = 창이 손에 없는 틱들 (처음, 끝)."""
    if not have_track(pb.clip) or pb.key == 'drop':
        return
    own = [pb.ev(e) for e in api.LINES.get(pb.key, {}).get('fan', ())]          # 긁어 올려 번개를 보내는 틱의 물은 x_wave 가 놓는다: 그 앞 세 틱에는 겹쳐 놓지 않는다(한꺼번에 떠 있는 디스플레이 60)
    for end in ('tip', 'butt'):
        wet = fast = 0                      # 닿은 지, 빨리 지나가는 지 몇 틱째
        for t in range(4, pb.len):
            p, (v, yaw) = spot(pb.clip, t, end), way(pb.clip, t, end)
            wet = wet + 1 if p[1] <= GROUND and not hidden(pb, t) and not any(a <= t <= b for a, b in away) else 0
            fast = fast + 1 if wet and v >= SKIM else 0
            pb.at(t, scrape(p, yaw) if fast % 2 and not any(0 < o - t <= 3 for o in own) else fx('foot', p, r=5) if wet == 1 else '')


def slash(ahead, a):
    """지나가며 벤 자리: 길의 끝에 선 플레이어의 가슴. 비켜섰으면 날이 지나간 자리에."""
    him, cut = f'{AVATAR[:-1]},distance=..{num(AT_HIM)}]', api.fx('slash', a=a)
    return [gate(f'{here((0.0, 0.0, ahead))} at {him} positioned ~ ~{num(CHEST)} ~ rotated as @s rotated ~ 0', cut),
            gate(f'{here((0.0, 0.0, ahead))} unless entity {him} positioned ~ ~{num(CHEST)} ~', cut)]


# --- 패턴마다 다른 것 -----------------------------------------------------------------------------------------------------------
def x_pass(pb, W):
    """지나가며 베기: 타격 DASH.ticks 틱 앞에 길을 놓고, 그 틱부터 타격 앞 틱까지 같은 걸음으로 아바타의 바로 앞까지 달린다(부품은 몸을 한 틱 늦게 따라가므로 타격 틱에 거기 있다)."""
    n, stop, way = api.DASH['ticks'], api.DASH['stop'] + 0.1, f'{api.STORE} dash'
    keep(W, 'pass', PASS_AT, PASS_FAR)
    line, start = api.fx('streak', l=0).split(' {')[0], f'@e[type=minecraft:marker,tag={api.TAGS["pat"]}_pass,limit=1]'
    for h, t in zip(api.HITS['pass'], api.hit_ticks('pass')):
        a, b = max((w for w in api.MOVES['pass'] if w[1] < t - n), key=lambda w: w[1])
        stride(pb, a, b, 'in')
        pb.before(t - n, lay('pass', h, n), fn('p/pass/way'))          # 걸음을 떼기 전의 자리에서: 길은 여기서 시작한다
        pb.rng(t - n, t - 1, fn('p/pass/run'))
        pb.at(t, line and f'execute at {start} rotated as {start} run {line} with storage {way}', *slash(stop, roll('pass', h, t)))
    W.w('p/pass/way', [
        f'# 달려 지나갈 길을 잰다(@s = 몸, 길의 처음): 아바타의 {num(stop)}칸 앞까지를 {n}틱에 나눠 간다(d). 지나간 자리의 번개는 아바타의 뒤로 {num(api.DASH["past"])}칸 더 간다(l, 10분의 1칸)',
        '# 몸의 규칙은 사라질 때까지 쉰다', sset('#free', n + 2), fn('core/dist'), sop('#t', '=', '#d'), add('#t', -CM(stop)), iff('#t', '..0', sset('#t', 0)),
        f'execute store result storage {way}.d double {num(0.01 / n, 7)} run scoreboard players get #t {OBJ}',
        sop('#t', '=', '#d'), add('#t', CM(api.DASH['past'])), f'execute store result storage {way}.l int 0.1 run scoreboard players get #t {OBJ}'])
    W.w('p/pass/run', ['# 달리는 한 틱(@s = 몸): 잠근 방향으로 곧게', f'function rlk:mboss/mv/step with storage {way}'])


def x_drop(pb, W):
    """내려꽂기: 하늘에서 아바타의 앞을 따라다니다가 잠근 자리로 떨어진다. 몸은 그 발밑의 바닥에 있고 높이는 클립이 만든다."""
    e, (h,), (t,) = api.CLIPS['drop'][2], api.HITS['drop'], api.hit_ticks('drop')
    lock, ok = f'@e[type=minecraft:marker,tag={api.TAGS["lock"]},limit=1]', 'if function rlk:mboss/mv/ok run'
    pb.at(e['b1'], sset('#free', t - e['b1']))
    pb.rng(e['a1'] + 1, t - h.lock, fn('p/drop/follow'))
    pb.at(t - h.lock, fn('p/drop/lock'))
    pb.at(e['fall'] - 1, f'execute at {lock} run function rlk:mboss/mv/glide {{t:{t - e["fall"]}}}', f'kill {lock}')
    side = blink.LEAST['above']
    for way, a in (('r', side), ('l', -side)):
        goal = f'at {AVATAR} rotated as {PLAYER} rotated ~{a} 0 positioned ^ ^ ^{num(api.SPOTS["above"][0])} positioned ~ {CY} ~'
        W.w(f'p/drop/follow_{way}', [
            f'# 떠 있는 한 틱(@s = 몸): 아바타의 {num(api.SPOTS["above"][0])}칸 앞, 화면의 {"오른쪽" if a > 0 else "왼쪽"}으로 {side}도 비켜선 자리로, 한 틱에 {num(api.STEP)}칸까지 따라간다',
            f'execute {goal} if entity @s[distance=..{num(api.STEP)}] {ok} return run tp @s ~ ~ ~',
            f'execute {goal} facing entity @s feet rotated ~ 0 positioned as @s positioned ^ ^ ^-{num(api.STEP)} {ok} tp @s ~ ~ ~'])
    W.w('p/drop/follow', ['# 떠 있는 한 틱(@s = 몸): 나타난 쪽(#bkA)으로 비켜선 채 따라간다. 카메라의 줄에 떨어지면 아바타의 등에 가린다', iff('#bkA', '0..', 'return run ' + fn('p/drop/follow_r')), fn('p/drop/follow_l')])
    W.w('p/drop/lock', [
        f'# 떨어질 자리를 잠근다(@s = 몸): 아바타의 {num(api.DROP["land"])}칸 앞, 지금 떠 있는 쪽. 설 수 없으면 곧게 떨어진다',
        f'execute at @s run summon minecraft:marker ~ ~ ~ {{Tags:["{api.TAGS["pat"]}","{api.TAGS["lock"]}","rlk_room","rlk_mb_aux"]}}',
        f'execute at {AVATAR} facing entity @s feet rotated ~ 0 positioned ^ ^ ^{num(api.DROP["land"])} positioned ~ {CY} ~ {ok} tp {lock} ~ ~ ~'])
    x, y, z = spot('drop', t, 'tip', (0.0, 0.0, 1.0))
    at = (x, 0.0, z) if y <= GROUND else (0.0, 0.0, 1.0)
    pb.at(t - 1, lay('drop', h, 1, at))
    pb.at(t, *[fx(k, at, **a) for k, a in (('sky', {}), ('stuck', {}), ('crack', {'r': 30}), ('thud', {'r': 13}))], *[snd(k, at) for k in ('sky', 'stuck', 'thud')])
    pb.at(e['free'], snd('pull', at), fx('foot', at, r=7))


def x_cast(pb, W):
    keep(W, 'cast', CAST_AT, CAST_FAR, CAST_NEAR)
    stride(pb, *APART['cast'], 'keep')
    for i in range(api.SHOTS['cast']['n']):
        pb.at(pb.ev(f'f{i + 1}'), fn(f'proj/lance/form/{i}'))
        pb.at(pb.ev(f't{i + 1}'), fn(f'proj/lance/throw/{i}'))


def x_wave(pb, W):
    """바닥을 달리는 번개: 긁어 올리는 틱에 갈래들이 떠난다. 갈래 사이에 설 자리가 있을 만큼 떨어져서 보낸다: 물러서는 것은 자세를 잡는 동안에만, 클립이 앞으로 걷는 동안에는 다가서기만 한다."""
    keep(W, 'wave', WAVE_AT, WAVE_FAR, WAVE_NEAR)
    for k, (a, b) in enumerate(api.MOVES['wave']):
        stride(pb, a, b, 'in' if k % 2 else 'keep')
    for i, e in enumerate(api.LINES['wave']['fan'], 1):
        t, at = pb.ev(e), (0.0, 0.0, api.LINES['wave']['from'])
        sign(pb, pb.ev(f'v{i}'))
        pb.at(t - CUE_SWING, snd('swing', spot('wave', t - CUE_SWING, 'tip', at)))
        trail(pb, e)
        pb.at(t, fn(f'proj/line/{e}'), fx('scrape', at), snd('scrape', at), snd('run', at))


def x_ankle(pb, W):
    """낮게 쓰는 날의 밑, 바닥을 따라 번개가 튄다."""
    for h, t in zip(api.HITS[pb.key], api.hit_ticks(pb.key)):
        for k in range(t - 2, t + 2):
            x, _, z = striker(pb.clip, h, k)
            pb.at(k, fx('arc', (x, FLOOR, z), False, r=ARC_LOW))


def x_turn(pb, W):
    at = (-0.1, 1.1, 0.6)                   # 가슴 앞에서 비스듬히 도는 자루가 칼을 받는 자리. 어느 자세에서든 갑자기 시작하므로 자리 표를 쓰지 않는다
    pb.at(pb.ev('g'), snd('turn', at), fx('sparks', at, False, n=SPARKS_LAST), fx('burst', at, False, r=7))


EXTRA = {'pass': x_pass, 'drop': x_drop, 'cast': x_cast, 'wave': x_wave, 'ankle1': x_ankle, 'ankle2': x_ankle, 'turn': x_turn}
