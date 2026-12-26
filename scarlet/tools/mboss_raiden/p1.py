"""1페이즈의 패턴 열하나(api.PATTERNS). 타격 · 거리 · 틱은 모두 api 의 표에서 온다. 여기에는 그 표를 틱마다의 명령으로 푸는 일과, 패턴마다 다른 소리와 물만 있다.

한 패턴의 틱: 앞 타의 결과를 읽고(타격 다음 틱) → 겨눔이 잠기지 않았으면 플레이어 쪽으로 돌고 → 발을 떼는 틱이면 다가서거나 물러서고 → 별 · 소리 · 판정 · 창이 지나온 자리.
"""
from . import api
from .lib import (OBJ, BEAT_ON, PURPLE, TURN, PB, GROUND, sset, add, fn, iff, ret, gate, hazard, fx, snd, put, spot, blade_at, sign_at, have_track, touch, way, landings)

CUE_SWING = 3                               # 휘두르는 소리: 타격 이만큼 앞, 날을 던지는 틱
SKIM = 0.25                                 # 바닥에 닿은 끝이 이보다 빨리 지나가면(칸/틱) 물이 그쪽으로 튄다. 느리면 닿은 자리에 물결만 인다
PARRY_AT = (0.0, 1.25, 1.5)                 # 자리 표가 없을 때 쇠가 부딪치는 자리
FRONT = (0.0, 0.0, 0.4)                     # 내딛은 발
SWING = {                                   # 타마다 휘두르는 소리
    'step': ('swing', 'swing', 'swing_big'), 'back': ('swing', 'swing', 'swing', 'swing_big'), 'long': ('thrust', 'thrust', 'thrust', 'thrust'),
    'wheel_a': ('swing',) * 4, 'wheel_b': ('swing',) * 5, 'wheel_c': ('swing',) * 4, 'fall': ('swing_big',), 'ankle1': ('swing',), 'ankle2': ('swing', 'swing'),
    'drag': ('swing', 'swing_big'), 'block': ('swing', 'swing', 'swing')}
BIG = {'step': (3,), 'back': (4,), 'long': (4,), 'fall': (1,), 'ankle1': (1,), 'ankle2': (1, 2), 'drag': (1, 2)}          # 바닥의 물이 쓸리는 타
COUNT_AT = {'tap': 'tip', 'lay': 'tip', 'draw': 'tip', 'turn': 'hand_r', 'stamp': 'butt', 'guard': 'hand_l', 'shove': 'hand_l'}           # 세는 소리가 나는 자리


def build(W):
    for p in api.PATTERNS:
        pattern(W, p)
        W.w(f'core/hz/{p.key}', [f'# 방금 만든 판정(@s)에 {p.name}의 꼬리표를 단다', f'tag @s add {api.TAGS["pat"]}', f'tag @s add {api.TAGS["pat"]}_{p.key}'])


def pattern(W, p):
    key, clip = p.key, p.clip
    pb, hits, ticks = PB(key, W), api.HITS[p.key], api.hit_ticks(p.key)
    evs, last = api.CLIPS[clip][2], ticks[-1]
    # --- 겨눔: 타격 lock 틱 앞까지 돌고, 타격이 지나갈 때까지 선다. 마지막 타 뒤로는 돌지 않는다(쉬는 동안 다시 돈다)
    prev = 0
    for h, t in zip(hits, ticks):
        pb.rng(prev + 1, t - h.lock, TURN)
        prev = t
    moves(pb, key, clip, hits, ticks)
    # --- 세는 소리, 발을 디딜 때마다 이는 물결
    for t, name in p.counts.items():
        end = COUNT_AT.get(name)
        pb.at(t, snd(name, spot(clip, t, end, (0.0, 0.3, 1.0)) if end else FRONT))
    for t, at, r in landings(clip):
        pb.at(t, fx('foot', at, r=r))
    # --- 타마다: 별, 휘두르는 소리, 판정, 창이 지나온 자리, 결과
    for i, (h, t) in enumerate(zip(hits, ticks), 1):
        star = t - (api.CUE if h.mode == 'F' else api.CUE_V)
        assert star in evs.values(), (key, i, star)
        at = blade_at(clip, star)
        if h.mode == 'F':
            pb.at(star, put(at, api.STAR), put(at, api.STAR_SND))
        else:
            pb.at(star, fx('star_v', sign_at(clip, star), False), api.rig('outline', c=PURPLE, t=8))
        pb.at(t - CUE_SWING, snd(SWING[key][i - 1], spot(clip, t - CUE_SWING, 'tip', (0.0, 1.6, 0.6))))
        if key == 'block' and i > 1:
            pb.at(t - 1, hazard(key, h, api.BLOCK_GREEDY, f'if score #bh {OBJ} matches 2..'), hazard(key, h, None, f'unless score #bh {OBJ} matches 2..'))
        else:
            pb.at(t - 1, hazard(key, h))
        if t == last and p.tempo:
            pb.at(t, BEAT_ON)
        if i in BIG.get(key, ()):
            pb.at(t, fx('wind', (0.0, 0.0, 1.2)))
        pb.trail(f'h{i}')
        contact(pb, W, key, clip, i, h, t)
        pb.before(t + 1, fn('core/ev'), iff('#res', '1..3', fn(f'p/{key}/met/{i}')) if h.mode == 'F' else '')
    water(pb)
    outcome(pb, p, len(hits), last)
    EXTRA.get(key, lambda pb, W: None)(pb, W)
    pb.at(pb.len, fn('core/pat/end'))
    pb.write()


def moves(pb, key, clip, hits, ticks):
    """발을 떼는 틱(api.MOVES)에만 자리를 옮긴다. 창 (a, b) 에서 옮기는 틱은 a+1 ~ b."""
    wins = api.MOVES[clip]
    before_hit = {max((w for w in wins if w[1] < t), key=lambda w: w[1]) for t in ticks}
    lock_of = lambda t: next((k - h.lock for h, k in zip(hits, ticks) if k - h.lock < t <= k), None)      # noqa: E731
    for w in wins:
        a, b = w
        if key == 'drag' and a == 0:
            pb.before(1, sset('#left', DRAG_RUN))
            pb.rng(1, DRAG_RUN, fn('core/go/run'))
            a = DRAG_RUN
            pb.before(a + 1, sset('#left', b - a))
            pb.rng(a + 1, b, fn('core/go/last'))
            continue
        if key == 'long' and a == api.LONG_BACK['from']:
            pb.at(a, fn('core/dist'))
            pb.before(a + 1, sset('#left', b - a))
            pb.rng(a + 1, min(b, api.LONG_BACK['to']), fn('core/go/draw'))
            continue
        # 한 틱 앞에 거리를 재어 두면 첫 걸음부터 플레이어의 빠르기를 안다
        pb.at(a, fn('core/dist'))
        pb.before(a + 1, sset('#left', b - a))
        free = [t for t in range(a + 1, b + 1) if lock_of(t) is None]
        held = [t for t in range(a + 1, b + 1) if lock_of(t) is not None]
        if free:
            pb.rng(free[0], free[-1], fn('core/go/last' if w in before_hit else 'core/go/in'))
        if held:
            pb.rng(held[0], held[-1], fn('core/go/lunge'))


DRAG_RUN = 4 * api.BEAT                     # 끌고 달려오기: 처음 네 박에 다 온다


def contact(pb, W, key, clip, i, h, t):
    """막힌 타(다음 틱): 쇳소리와 불티."""
    if h.mode != 'F':
        return
    tip, base = spot(clip, t, 'tip', PARRY_AT), spot(clip, t, 'base', PARRY_AT)
    end = 'butt' if clip.startswith('wheel') and spot(clip, t, 'butt', (0, 0, -1))[2] > tip[2] else 'tip'
    p = spot(clip, t, end, PARRY_AT) if end == 'butt' else tuple(0.5 * a + 0.5 * b for a, b in zip(tip, base))
    p = (p[0], max(0.5, p[1]), min(p[2], 2.0))
    W.w(f'p/{key}/met/{i}', [f'# {pb.p.name}: {i}째 타가 막혔다(@s = 몸, 타격 다음 틱)', snd('strike', p), fx('sparks', p, False, n=10 if t < api.hit_ticks(key)[-1] else 16)])


def outcome(pb, p, n, last):
    """마지막 타의 다음 틱: 빈틈을 보이는가."""
    go = f'return run {fn(f"core/opn/{p.key}")}'
    if p.win == 'all':
        pb.before(last + 1, gate(f'if score #res {OBJ} matches 3 if score #pf {OBJ} matches {n}..', go), iff('#res', 3, f'return run {fn("core/flinch")}'))
    elif p.win == 'last':
        pb.before(last + 1, iff('#res', 3, go))
    else:
        pb.before(last + 1, iff('#res', 4, go), iff('#res', 5, f'return run {fn(f"core/opn/{p.key}_long")}'))


def scrape(p, yaw=0):
    """물에 든 날이 yaw 쪽으로 지나간다."""
    return put(p, gate(f'rotated ~{yaw} ~', api.fx('scrape')) if yaw else api.fx('scrape'), True)


def water(pb):
    """창의 두 끝이 바닥의 물에 닿는 때. 쓰러지는 창과, 끌고 달려오는 동안과 그 마지막 타는 EXTRA 의 것이다."""
    if not have_track() or pb.key == 'fall':
        return
    for end in ('tip', 'butt'):
        wet = fast = 0                      # 닿은 지, 빨리 지나가는 지 몇 틱째
        for t in range(*((DRAG_RUN + 1, pb.ev('h2')) if pb.key == 'drag' else (4, pb.len))):
            p, (v, yaw) = spot(pb.clip, t, end), way(pb.clip, t, end)
            wet = wet + 1 if p[1] <= GROUND else 0
            fast = fast + 1 if wet and v >= SKIM else 0
            pb.at(t, scrape(p, yaw) if fast % 2 else fx('foot', p, r=5) if wet == 1 else '')


# --- 패턴마다 다른 것 -----------------------------------------------------------------------------------------------------------
def plant(pb, event):
    """크게 내려친 날이 바닥에 박힌다: 타격의 몇 틱 뒤, 날의 끝이 닿는 틱에. 그 타가 막혀 빈틈을 보이면 여기까지 오지 않는다."""
    t = (touch(pb.clip, pb.ev(event)) or [pb.ev(event) + 2])[0]
    p = spot(pb.clip, t, 'tip', (0.0, 0.0, 3.0))
    pb.at(t, fx('stuck', p), snd('stuck', p))


def x_fall(pb, W):
    pb.at(pb.ev('c1'), fx('stamp', spot('fall', pb.ev('c1'), 'butt', (0.0, 0.0, 0.7))))
    pb.at(pb.ev('c2'), fx('stamp', spot('fall', pb.ev('c2'), 'butt', (0.0, 0.0, 0.7))))
    pb.at(pb.ev('let'), snd('creak', (0.0, 1.0, 0.7)))
    pb.at(pb.ev('grab'), snd('catch', spot('fall', pb.ev('grab'), 'hand_r', (0.0, 1.6, 1.0))))
    plant(pb, 'h1')


def x_drag(pb, W):
    tail = lambda t: spot('drag', t, 'tip', (-0.9, 0.0, -1.9))      # noqa: E731
    wet = [t for t in range(1, DRAG_RUN + 1) if tail(t)[1] <= 0.16]          # 끌리는 날은 걸음마다 조금씩 들린다
    for t in wet[::2]:
        pb.at(t, scrape(tail(t)))
    for t in (wet[0], 15, 29, 43):
        pb.at(t, snd('scrape', tail(t)))
    plant(pb, 'h2')


def x_block(pb, W):
    e = api.CLIPS['block'][2]
    hold = (0.0, 1.35, 0.6)
    pb.at(e['c1'], fx('sparks', spot('block', e['c1'], 'hand_l', hold), False, n=6))
    pb.at(e['o1'], sset('#bh', 0))
    pb.at(e['o2'], sset('#bh', 0))
    W.w('p/block/struck', [
        '# 막고 한 번씩을 하는 라이덴이 맞았다(on_hit, @s = 몸): 가슴이 열린 동안이면 세고, 아니면 자루로 받은 것으로 보인다',
        iff('#pt', f'{e["o1"]}..{e["o1e"]}', f'return run {fn("p/block/open")}'), iff('#pt', f'{e["o2"]}..{e["o2e"]}', f'return run {fn("p/block/open")}'),
        iff('#pt', f'..{e["h3"]}', sset('#gd', 1))])
    W.w('p/block/open', [
        f'# 열린 가슴에 들어갔다: 한 번 열릴 때의 첫 타만 균형 {api.BLOCK_PIP}칸을 깎는다. 두 번이 넘으면 다음 타가 세진다',
        add('#bh'), iff('#bh', 1, sset('#bp', 1))])
    W.w('p/block/guard', ['# 자루로 받았다(@s = 몸): 그림과 소리뿐이고 피해는 그대로 들어간다', sset('#gd', 0), snd('guard', hold), fx('sparks', hold, False, n=6)])
    W.w('p/block/pip', ['# 열린 가슴의 첫 타(@s = 몸)', sset('#bp', 0), f'function rlk:bal/hit {{n:{api.BLOCK_PIP}}}'])


EXTRA = {'fall': x_fall, 'drag': x_drag, 'block': x_block}
