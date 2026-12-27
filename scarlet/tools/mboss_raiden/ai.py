"""다음에 무엇을 할지: 쉬는 동안의 걸음, 패턴 고르기, 시작할 자리로 순간이동, 물러나는 순간이동, 욕심의 대답(흘려내기).

처음 아홉은 api.FIRST 의 차례다. 그 뒤로는 거리에 따른 무게(api.WEIGHTS)로 고른다: 방금 쓴 것은 빼고, 멀리서 쏘는 둘(api.RANGED)은 잇달아 나오지 않는다.
#nx = 고른 패턴의 번호. 시작할 수 있는 거리(Pat.rng)면 그 틱에 시작하고, 아니면(또는 언제나 그런 패턴이면) Pat.pre 로 순간이동한다: 번개가 꽂히는 틱(BLINK_LEAD)이 패턴의 0틱이다.
패턴이 끝나면 api.OUT 의 확률로 순간이동해 물러난다. 잇달아 두 번은 물러나지 않는다. 물러난 뒤에는 몸이 보인 틱부터 REST_OUT 만 쉰다.
"""
from . import api, blink
from .body import within
from .lib import OBJ, CY, CLIPS, AVATAR, PLAYER, BEAT_OFF, BESIDE, WIDE, REST_NEW, TURN, AT, CM, sset, add, sop, fn, iff, ret, gate, fx, landings, num, volt_ticks
from .react import tail, cid

TIDS = {k: [api.TID[x] for x in api.FAMILY.get(k, (k,))] for k in api.OUT}          # 고를 때 하나로 세는 것끼리
STILL, LEFT, RIGHT, WALK, OFF = range(5)                                            # #mv: 앞의 셋은 플레이어의 둘레에서, 뒤의 둘은 거리를 맞추러
CLOSE, CLOSE_TO = 5.0, 3.2           # 쉬는 동안 이보다 멀면 이만큼까지 걸어온다
SIDE, BACK_V = 0.10, 0.10
OVER, BACK_TO, LOST = 12, 33, 55     # 둘레를 도는 각도(도. 카메라의 줄에서): 줄을 이만큼 넘어 돌아오면 되돌아 나가고, 돌아올 때는 여기서 서고, 서 있다가도 이만큼 벌어지면 돌아온다
OUT_FROM = 6.0                       # 이미 이보다 멀면 물러나지 않는다
LOW = '_low'                         # 낮은 자세로 나타나는 패턴(클립이 그 자세에서 시작한다): 언제나 순간이동으로 시작하는 것
STAND = {'duo': 1, 'ankle1': 2, 'ankle2': 2}         # 앞(front)에 나타나며 시작할 때 어느 쪽에 서는가(blink.go 의 i). 두 번씩 베기는 화면의 오른쪽에서만 네 타가 다 보이고, 발목 쓸기는 클립이 스스로 반 칸 비켜서므로 카메라의 줄에 선다


def build(W):
    w = W.w
    resting(w)
    walking(w)
    going(w)
    picking(w)
    starting(w)
    leaving(w)
    greed(w)


def resting(w):
    w('ai/rest_new', [
        f'# 패턴 뒤의 쉼을 시작한다(@s = 몸): {api.REST[0]} ~ {api.REST[1]}틱', f'execute store result score #rec {OBJ} run random value {api.REST[0]}..{api.REST[1]}',
        sset('#stg', 0), sset('#mv', REST_NEW)])
    w('ai/rest', [
        '# 패턴도 빈틈도 아닌 틱(@s = 몸): 순간이동 중이면 그 일을, 아니면 클립의 나머지(#stg)를 마저 보고, 걷고, 쉼이 끝나면 다음 패턴으로 간다',
        ret('#bk', '1..', fn('ai/blink')), iff('#rec', '1..', add('#rec', -1)), iff('#stg', '1..', add('#stg', -1)),
        ret('#lock', 1, fn('ai/still')), f'execute if score #rec {OBJ} matches ..0 run return run {fn("ai/go")}',
        ret('#stg', '1..', fn('ai/tail')), fn('ai/walk')])
    w('ai/still', [
        '# 시험의 멈춤(@s = 몸): 서서 플레이어를 본다', ret('#stg', '1..', fn('ai/tail')), TURN, f'execute unless score #mv {OBJ} matches {STILL} run {fn(f"ai/m/{STILL}")}'])
    w('ai/tail', ['# 클립의 나머지를 보는 틱(@s = 몸). 순간이동해 와서 내려앉는 동안에는 눈이 플레이어를 떠나지 않는다', iff('#ok', cid('arrive'), TURN), fn('core/opn/on')])
    w('ai/blink', [
        '# 패턴 없이 순간이동하는 틱(@s = 몸): 번개가 꽂히는 틱에 기다리던 패턴을 시작하거나 내려앉는 클립을 튼다',
        ret('#bk', 1 + api.BLINK_LEAD, fn('ai/land')), iff('#stg', '1..', add('#stg', -1)), iff('#stg', '1..', fn('core/opn/on'))])
    w('ai/land', ['# 기다리던 패턴(#nx)이 있으면 시작하고, 없으면 내려앉는다(@s = 몸)', ret('#nx', '1..', fn('ai/start')),
                  *tail('arrive'), sset('#mv', REST_NEW), api.play('arrive'), volt_ticks('arrive').get(0)])


def walking(w, root='ai', of='', play=api.play):
    """쉬는 동안의 걸음: <root>/{walk,m,f,side,round,r}. of 는 그 페이즈의 클립의 앞말, play 는 그 리그를 트는 줄"""
    clips = {STILL: 'idle', WALK: 'walk', LEFT: 'side_l', RIGHT: 'side_r', OFF: 'walk_b'}
    side = lambda x: [f'execute {AT} positioned ^{num(x)} ^ ^ if function rlk:mboss/mv/ok run tp @s ~ ~ ~']      # noqa: E731
    step = {WALK: [sset('#v', CM(api.WALK_SPEED)), fn('core/go/to')], OFF: [sset('#v', CM(BACK_V)), fn('core/go/from')], LEFT: side(SIDE), RIGHT: side(-SIDE)}
    for i, c in clips.items():
        c = of + c
        w(f'{root}/m/{i}', [f'# 걸음을 바꾼다(@s = 몸): {c}', sset('#mv', i), play(c)])
        if i != STILL:          # 리그는 모듈보다 뒤에 돈다: 몸의 시계는 이 틱에 보일 클립의 틱보다 하나 작다. 되풀이하는 클립은 5틱부터 돌고, 0 ~ 4틱은 한 바퀴 뒤의 끝에 붙어 있다
            n = CLIPS[c][0]
            w(f'{root}/f/{i}', [f'# {c} 의 한 틱(@s = 몸): 걸음, 발이 닿는 틱마다 이는 물결', *step[i],
                            *[gate(f'if score @s {api.RIG_OBJ}T matches {k}', fx('foot', p, r=r)) for t, p, r in landings(c) for k in [t - 1] * (t > 4) + [t + n - 1] * (t < 6)]])
    w(f'{root}/walk', [
        f'# 쉬는 동안의 걸음(@s = 몸): {num(CLOSE)}칸보다 멀면 다가서고, {num(api.NEAR)}칸보다 가까우면 물러서고, 그 사이에서는 플레이어의 둘레를 천천히 돈다. 멀리 옮기는 것은 순간이동의 일이다',
        TURN, f'execute if score #mv {OBJ} matches {STILL}..{RIGHT} at @s positioned ~ {CY} ~ if entity {within(api.NEAR, CLOSE)} run return run {fn(f"{root}/round")}', fn('core/dist'),
        f'execute if score #d {OBJ} matches {CM(CLOSE)}.. unless score #mv {OBJ} matches {WALK} run {fn(f"{root}/m/{WALK}")}',
        f'execute if score #d {OBJ} matches ..{CM(api.NEAR) - 1} unless score #mv {OBJ} matches {OFF} run {fn(f"{root}/m/{OFF}")}',
        f'execute if score #mv {OBJ} matches {WALK} if score #d {OBJ} matches ..{CM(CLOSE_TO)} run {fn(f"{root}/side")}',
        f'execute if score #mv {OBJ} matches {OFF} if score #d {OBJ} matches {CM(api.FAR)}.. run {fn(f"{root}/side")}',
        iff('#mv', REST_NEW, fn(f'{root}/side')), ret('#mv', f'{STILL}..{RIGHT}', fn(f'{root}/round')), ret('#mv', WALK, fn(f'{root}/f/{WALK}')), fn(f'{root}/f/{OFF}')])
    around(w, root)


def beside(deg, way):
    """execute 의 조건(@s = 몸): 아바타에서 볼 때 그녀가 카메라의 줄에서 way(1 = 화면의 오른쪽, -1 = 왼쪽)로 deg 도보다 더 비켜서 있다. deg 는 0보다 작아도 된다.
    거기서부터 반 바퀴가 다 맞으므로, 등 뒤로 돌아간 그녀를 반대쪽으로 보지 않으려면 (0, way) 를 함께 건다.
    그녀에게서 아바타 쪽으로 10칸, 거기서 그 각도에 수직으로 10칸 간 자리가 그녀에게서 10√2칸 안인가로 안다: 각도를 셈하지도 저장소를 읽지도 않는다."""
    return f'at @s facing entity {AVATAR} feet rotated ~ 0 positioned ^ ^ ^10 rotated as {PLAYER} rotated ~{way * (deg + 90)} 0 positioned ^ ^ ^10 if entity @s[distance=..14.142]'


def around(w, root='ai', beside_=BESIDE, wide=WIDE, over=OVER, back_to=BACK_TO, lost=LOST):
    """플레이어의 둘레를 도는 걸음. 바로 앞에 서면 아바타의 등에 가리므로, 도는 쪽은 언제나 카메라의 줄에서 벗어나는 쪽이다. 플레이어를 보고 선 그녀의 왼쪽(side_l)이 화면의 오른쪽이다.
    <root>/m/<i>(걸음을 바꾼다)와 <root>/f/<i>(그 걸음의 한 틱)는 부르는 쪽이 만든다."""
    go = lambda i, *when: f'execute {" ".join(beside(*c) for c in when)} run return run {fn(f"{root}/m/{i}")}'      # noqa: E731
    w(f'{root}/side', [f'# 돌기 시작한다(@s = 몸): 카메라의 줄에서 {wide}도 넘게 벌어졌으면 줄 쪽으로, 아니면 지금 있는 쪽으로 더 벗어난다. 바로 그 줄에 있으면 아무 쪽으로나',
                       go(RIGHT, (wide, 1), (0, 1)), go(LEFT, (wide, -1)), go(LEFT, (1, 1)), go(RIGHT, (1, -1)),
                       f'execute store result score #t {OBJ} run random value 0..1', iff('#t', 0, f'return run {fn(f"{root}/m/{LEFT}")}'), fn(f'{root}/m/{RIGHT}')])
    w(f'{root}/round', [
        f'# 둘레에 있는 틱(@s = 몸): 돌거나, 서서 기다린다. 서 있다가 줄에서 {beside_}도 안으로 들어오거나(카메라가 따라왔다) {lost}도 넘게 벌어지면 다시 돈다',
        ret('#mv', LEFT, fn(f'{root}/r/left')), ret('#mv', RIGHT, fn(f'{root}/r/right')), go(RIGHT, (lost, 1), (0, 1)), go(LEFT, (lost, -1)),
        f'execute {beside(-beside_, 1)} {beside(-beside_, -1)} run {fn(f"{root}/side")}'])
    for name, i, back, way in (('left', LEFT, RIGHT, 1), ('right', RIGHT, LEFT, -1)):
        say = '오른쪽' if way > 0 else '왼쪽'
        w(f'{root}/r/{name}', [f'# 화면의 {say}으로 도는 틱(@s = 몸): {wide}도에서 선다', go(STILL, (wide, way), (0, way)), f'execute {beside(over, -way)} run return run {fn(f"{root}/r/{name}_in")}', fn(f'{root}/f/{i}')])
        w(f'{root}/r/{name}_in', [f'# 줄의 반대편에서 줄 쪽으로 도는 틱(@s = 몸): {beside_}도 안이면 되돌아 나가고, {back_to}도까지 돌아왔으면 선다', go(back, (-beside_, way)), go(STILL, (-back_to, way)), fn(f'{root}/f/{i}')])


# ------------------------------------------------------------------------------------------------------------- 시작할 자리로
def going(w):
    tos, rows = {}, []
    for p in api.PATTERNS:
        if not p.pre:
            continue                                   # 어디에서나 시작한다
        i = STAND.get(p.key, 0)
        name = p.pre + LOW * p.always + f'_{i}' * (i > 0)
        tos[name] = (p.pre, i, 'low' if p.always else 'guard')
        lo, hi = CM(p.rng[0]), CM(p.rng[1])
        rows.append(ret('#nx', p.tid, fn(f'ai/to/{name}')) if p.always else
                    f'execute if score #nx {OBJ} matches {p.tid} unless score #d {OBJ} matches {f"{lo}.." if lo else ".."}{hi} run return run {fn(f"ai/to/{name}")}')
    w('ai/go', [
        '# 쉼이 끝났다(@s = 몸): 다음 패턴을 고르고, 시작할 수 있는 거리면 바로, 아니면 그 자리로 순간이동하면서 시작한다', fn('core/dist'), iff('#nx', '..0', fn('ai/pick')), *rows, fn('ai/start')])
    for name, (spot, i, into) in tos.items():
        w(f'ai/to/{name}', [f'# 고른 패턴을 시작할 자리({spot})로 순간이동한다(@s = 몸): ai/blink 가 번개가 꽂히는 틱에 시작한다', sset('#stg', 0), *blink.go(spot, i, out='guard', into=into)])


def picking(w):
    keys, near, mid = list(api.WEIGHTS), *(CM(b) for b in api.BANDS)
    nx = lambda k: fn('ai/ankle') if k in api.FAMILY else sset('#nx', api.TID[k])      # noqa: E731
    w('ai/pick', [
        '# 다음 패턴을 고른다(#nx; @s = 몸, #d = 거리): 시험의 되풀이, 첫 차례, 그 뒤로는 무게', sset('#fs', 0),
        'execute if score #mbLock mb matches 1.. run return run ' + sop('#nx', '=', '#mbLock', 'mb'),
        ret('#sq', f'..{len(api.FIRST) - 1}', fn('ai/first')), fn('ai/weigh')])
    w('ai/first', ['# 처음 아홉의 차례. 시작할 때(ai/start) 하나 나아간다', sset('#fs', 1), *[iff('#sq', i, nx(k)) for i, k in enumerate(api.FIRST)]])
    bands = {'near': (f'..{near}', f'{num(api.BANDS[0])}칸까지'), 'mid': (f'{near + 1}..{mid}', f'{num(api.BANDS[1])}칸까지'), 'far': (f'{mid + 1}..', '그보다 멀 때')}
    for i, (b, (_, say)) in enumerate(bands.items()):
        w(f'ai/w/{b}', [f'# 무게: {say}', *[sset(f'#w_{k}', api.WEIGHTS[k][i]) for k in keys]])
    shots = [t for k in api.RANGED for t in TIDS[k]]
    w('ai/weigh', [
        f'# 무게로 고른다: 방금 쓴 것은 빼고, 방금 것이 멀리서 쏘는 것({" · ".join(api.RANGED)})이면 그 둘을 다 뺀다',
        *[iff('#d', r, fn(f'ai/w/{b}')) for b, (r, _) in bands.items()],
        *[iff('#last', t, sset(f'#w_{k}', 0)) for k in keys for t in (shots if k in api.RANGED else TIDS[k])],
        sset('#sum', 0), *[sop('#sum', '+=', f'#w_{k}') for k in keys],
        f'execute store result score #r {OBJ} run random value 0..9999', sop('#r', '%=', '#sum'),
        *[c for k in keys for c in (sop('#r', '-=', f'#w_{k}'), iff('#r', '..-1', f'return run {nx(k)}'))]])
    one, two = (api.TID[k] for k in api.FAMILY['ankle'])
    w('ai/ankle', ['# 발목 쓸기: 싸움에서 처음은 한 번, 그 뒤로는 둘 가운데 하나', iff('#an', 0, f'return run {sset("#nx", one)}'),
                   f'execute store result score #t {OBJ} run random value 0..1', sset('#nx', one), iff('#t', 1, sset('#nx', two))])


def starting(w):
    w('ai/start', [
        '# 고른 패턴(#nx)을 시작한다(@s = 몸, #pt 0): 같은 틱의 rig/tick 이 클립의 0틱을 보인다', iff('#fs', 1, add('#sq')), sset('#fs', 0),
        sop('#pat', '=', '#nx'), sop('#last', '=', '#nx'), sset('#nx', 0), *[sset(k, 0) for k in ('#rec', '#stg', '#opn', '#pt', '#n', '#pf', '#nt', '#left')], sset('#mv', REST_NEW), sset('#res', -1),
        api.volt('off'), fn('core/ev0'), *[ret('#pat', p.tid, fn(f'core/start/{p.key}')) for p in api.PATTERNS], sset('#pat', 0)])
    for p in api.PATTERNS:
        w(f'core/start/{p.key}', [
            f'# 패턴 {p.tid} {p.name}(@s = 몸): {p.clip} 을 튼다', add('#an') if p.key in api.FAMILY['ankle'] else None,
            '# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다' if p.tempo else None,
            BEAT_OFF if p.tempo else None, api.play(p.clip), fn(f'p/{p.key}/start')])


# ------------------------------------------------------------------------------------------------------------- 물러나기
def leaving(w):
    w('ai/leave', [
        '# 패턴이 끝났거나 빈틈이 끝난 틱(@s = 몸): 번개로 물러날지 정한다. 바로 앞에 물러났으면, 싸움의 첫 패턴 뒤면, 이미 멀면 물러나지 않는다', ret('#ow', 1, sset('#ow', 0)),
        iff('#lock', 1, 'return 0'), iff('#sq', '..1', 'return 0'), fn('core/dist'), iff('#d', f'{CM(OUT_FROM) + 1}..', 'return 0'),
        f'execute store result score #r {OBJ} run random value 1..100', *[iff('#last', t, add('#r', -api.OUT[k])) for k in api.OUT if api.OUT[k] for t in TIDS[k]],
        '# 뽑은 수에서 그 패턴의 확률(%)을 뺐다: 0 이하면 물러난다. 확률이 없는 패턴에서는 1 이상 그대로다', iff('#r', '..0', fn('ai/out'))])
    w('ai/out', [
        f'# 번개로 물러난다(@s = 몸): 몸이 보인 뒤 {api.REST_OUT[0]} ~ {api.REST_OUT[1]}틱이면 다음 패턴이다. 빈틈에서 막 일어나는 중이면(#stg) 낮은 허물을 남긴다',
        sset('#ow', 1), sset('#nx', 0), f'execute store result score #rec {OBJ} run random value {api.REST_OUT[0]}..{api.REST_OUT[1]}',
        ret('#stg', '1..', fn(f'ai/out{LOW}')), *blink.go('mid', out='guard', into='low')])
    w(f'ai/out{LOW}', ['# 빈틈의 자세에서 물러난다(@s = 몸)', sset('#stg', 0), *blink.go('mid', out='low', into='low')])


# ------------------------------------------------------------------------------------------------------------- 욕심의 대답
def greed(w):
    w('ai/greed', [
        '# 콤보의 넷째 타가 들어왔다(on_hit, @s = 몸): 쉬거나 걷는 동안이면 창으로 흘리고 옆에서 되받는다. 같은 타의 incoming 이 피해를 0으로 하고, 같은 틱의 core/fight 가 시작한다',
        *[iff(k, '1..', 'return 0') for k in ('#pat', '#opn', '#bk', '#gr', '#lock')],
        '# 비틀거리거나 움찔하는 동안에는 흘리지 못한다. 빈틈이 닫히고 자세를 되찾는 동안에는 흘린다: 욕심이란 빈틈이 닫힌 뒤까지 콤보를 이어 넣는 것이다',
        *[f'execute if score #stg {OBJ} matches 1.. if score #ok {OBJ} matches {cid(c)} run return 0' for c in ('stagger', 'flinch')],
        f'execute store result score #r {OBJ} run random value 1..100', iff('#r', f'..{api.GREED["chance"]}', sset('#tu', 1))])
    w('ai/turn', ['# 넷째 타를 흘린 틱(@s = 몸): 흘려내기가 바로 시작한다', sset('#tu', 0), sset('#gr', api.GREED['cool']), sset('#fs', 0), sset('#nx', api.TID['turn']), fn('ai/start')])
