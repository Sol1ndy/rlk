"""북(실드)의 셈(api2 3 · 6장). 북 하나 = 1000. 그 북이 친 마디를 맞춰 막을 때마다 SHARE 만큼 찢어지고(번개가 칼에서 북으로 돌아간다), 때려서는 HALF 까지만 깎인다(CHIP; 실드를 깎는 스킬은 한도가 없다).
다 깎이면 그 틱에 하던 것이 끝나고 북이 터진다: 40틱 휘청이는 동안 고리가 한 칸 돈다(28틱). 그동안 맞은 것은 올라오는 북의 몫이다: 막대는 맞는 틱에 바로 줄고, 가죽은 그 북이 맨 위에 걸리는 틱에 한꺼번에 찢어진다.
걸리기 전에는 터지지 않으므로 DRUM - 1 에서 멎는다. 깎인 것은 다시 차지 않는다.

맞은 것은 플레이어의 틱에 세워 두고(drum/hit: #hitn #chip #chf #skc) 같은 틱의 p2/tick 이 셈한다.
"""
import math

from . import api, api2
from .body import within
from .lib import OBJ, CY, PLAYER, sset, add, sop, fn, iff, ret, gate, put, call, num, snd2, rig2, play2, sunk, spot, stand
from .p1 import MET, clash
from .react import tail

SCORES = {'#chf': '이 틱에 깎은 양 가운데 한도에 걸리지 않는 것(실드 브레이커 · 듀얼 브레이커)', '#wt': '박자가 멎어 있을 남은 틱(lib.stand): 북의 마디에서 퍼펙트가 아닌 타 뒤, 사라지는 박자의 빈 박 뒤'}
TIDS = f'{api2.PAT2[api2.DRUMS[0]].tid}..{api2.PAT2[api2.DRUMS[-1]].tid}'          # 북의 마디의 번호
TOP = spot('p2_idle', 0, 'top', (0.0, 4.3, -0.9))        # 맨 위의 북(몸에서 본 자리)
TAG = f'{api.TAG}dr'                                     # 번개가 돌아갈 북의 자리에 서는 표식(p/<키>/r 이 만들고 p/<키>/home 이 지운다)
MARK = f'@e[type=minecraft:marker,tag={TAG},limit=1]'
BAND = 0.6                                               # 돌아가는 번개의 길이를 아바타의 거리 이만큼마다 바꾼다: 0.25칸 안으로 맞는다
BANDS = [round(api2.BODY_RULE + BAND * k, 1) for k in range(1, 7)]
LENS = (3.5, 2.55)                                       # 플레이의 카메라: 플레이어의 눈에서 시선의 뒤로 이만큼, 바닥에서의 높이(칸)
FORE = 2.9                                               # 북으로 돌아가는 번개와 터지는 번개는 북과 카메라를 잇는 줄 위에서 이만큼 앞에 그린다: 화면에서는 북에 겹쳐 보이고, 오른쪽에서 벤 거인의 팔이 북 앞을 가로막아도 가려지지 않는다
CLOSE = ((4.5, 1.0), (6.0, 1.7), (7.5, 2.3))             # (카메라에서 북까지, 당기는 길이): 가까이 있는 북은 덜 당긴다. 그대로 당기면 번개가 카메라 코앞에 놓여 화면만 한 네모 조각이 된다
SHED = 1.0                                               # 떨어지는 가죽은 그보다 이만큼 뒤에서 시작한다: 플레이어의 머리 위로 쏟아지지 않는다
STRIP = 250                                              # 이만큼 깎일 때마다 가죽이 한 줄 찢어진다(api2.tear)
SHIELD, BURSTS, MULTI = 3, '5..8', 250                   # #id sk: 실드 브레이커(이어 쓰면 듀얼 브레이커), 버스트 스킬. 듀얼 브레이커는 두 번 차므로 한 번에 반씩


def at_top(cmd, top=TOP):
    """맨 위의 북이 있는 자리에서(@s = 몸). 부품은 몸의 발밑에 서고 갑주가 가라앉은 만큼 낮다: 북의 수를 묻지 않아도 된다."""
    return f'execute at {api.PART_UUID.format(api2.ARMOR_NN["drum"])} rotated as @s rotated ~ 0 positioned ^{num(top[0])} ^{num(top[1])} ^{num(top[2])} run {cmd}'


def fore(top, d):
    """아바타가 d 칸에 있을 때 카메라 쪽으로 당긴 표식의 자리(몸에서 본)"""
    eye = (0.0, LENS[1], d + LENS[0])
    far = math.dist(top, eye)
    k = next((s for m, s in CLOSE if far <= m), FORE) / far
    return tuple(a + (b - a) * k for a, b in zip(top, eye))


def mark(*tags):
    return 'summon minecraft:marker ~ ~ ~ {Tags:[' + ','.join(f'"{t}"' for t in (TAG, *tags, 'rlk_room', 'rlk_mb_aux')) + ']}'


def build(W):
    w, chip, n = W.w, api2.CHIP, len(api2.DRUMS)
    assert chip['dual'] == 2 * MULTI and set(api2.FREE) == {'shield', 'dual'}
    w('drum/hit', [
        '# 맞았다(on_hit, @s = 몸): 세워만 둔다. 평타는 맞을 때마다, 스킬은 한 번 쓸 때 한 번(#cs sk 로 안다), 듀얼 브레이커는 찰 때마다', add('#hitn'), f'execute if score #basic tmp matches 1 run return run {add("#chip", chip["basic"])}',
        'execute unless score #skillDmg tmp matches 1 run return 0', sset('#skc', 1), f'execute if score #id sk matches {SHIELD} if score #st sk matches 1 run return run {add("#chf", MULTI)}',
        f'execute if score #cst {OBJ} = {api2.CAST} run return 0', f'scoreboard players operation #cst {OBJ} = {api2.CAST}', f'execute if score #id sk matches {SHIELD} run return run {add("#chf", chip["shield"])}',
        f'execute if score #id sk matches {BURSTS} run return run {add("#chip", chip["burst"])}', add('#chip', chip['beta'])])
    w('drum/chips', [
        f'# 이 틱에 때려서 깎은 양을 지금 북에서 뺀다(@s = 몸): #chip 은 북 하나에서 {api2.HALF}까지, #chf 는 한도 없이. 다섯째 북 뒤에는 셀 북이 없다', iff('#dk', f'{n}..', 'return 0'),
        sset('#t', api2.HALF), sop('#t', '-=', '#dch'), sop('#chip', '<', '#t'), sop('#dch', '+=', '#chip'), sop('#dp', '+=', '#chip'), sop('#dp', '+=', '#chf'), sset('#chip', 0), sset('#chf', 0),
        f'# 고리가 도는 동안(#dst 5) 맞은 것은 올라오는 북의 몫이다. 아직 걸리지 않은 북은 터질 수 없다: {api2.DRUM - 1} 에서 멎는다', iff('#dst', 5, iff('#dp', f'{api2.DRUM}..', sset('#dp', api2.DRUM - 1))), fn('drum/torn')])
    steps = [(k, api2.tear(k * STRIP - 1)) for k in range(1, api2.DRUM // STRIP + 1)]
    assert all(api2.tear(x) == s for k, s in steps for x in (k * STRIP - STRIP + 1, min(k * STRIP, api2.DRUM - 1))) and api2.tear(0) == 's0'
    w('drum/torn', [
        f'# 깎인 양(#dp)만큼 찢어져 보인다(@s = 몸): {STRIP} 마다 한 줄, 다 깎이면 터진다', iff('#dst', 5, 'return 0'), ret('#dp', f'{api2.DRUM}..', fn('drum/burst')), sset('#t', 0),
        *[iff('#dp', f'{k * STRIP - STRIP + 1}..', sset('#t', k)) for k, _ in steps], f'execute unless score #t {OBJ} = #dst {OBJ} run {fn("drum/tear")}'])
    w('drum/tear', ['# 가죽이 한 줄 더 찢어진다(@s = 몸, #t = 찢어진 줄). 막아서 찢은 것이면 그 틱의 북이 있는 자리에 표식이 서 있다(p/<키>/r): 치고 난 북은 쉴 때보다 앞으로 나와 있다', sop('#dst', '=', '#t'), *[iff('#dst', k, rig2(f'model/drum/{s}')) for k, s in steps],
                    f'execute if entity {MARK} at {MARK} rotated as @s rotated ~ 0 positioned ^ ^ ^-{num(SHED)} run return run {fn("drum/strip")}', at_top(fn('drum/strip'))])
    w('drum/strip', ['# 찢어진 줄이 떨어진다(@s = 몸, 북의 자리에서)', fn('fx/p2/tear'), fn('fx/snd/p2/tear')])
    lens = f'execute as {PLAYER} at @s anchored eyes positioned ^ ^ ^-{num(LENS[0])}'
    pull = lambda k: f'facing entity {MARK} feet positioned as {MARK} run return run tp {MARK} ^ ^ ^-{num(k)}'      # noqa: E731
    w('drum/fore', ['# 북의 자리에 선 표식을 카메라 쪽으로 당긴다(누가 부르든 같다): 카메라에서 북을 보는 줄 위에 그대로 있다. 가까운 북은 덜 당긴다',
                    *[f'{lens} if entity {MARK[:-1]},distance=..{num(m)}] {pull(k)}' for m, k in CLOSE], f'{lens} {pull(FORE)}'])
    w('drum/crack', ['# 터진 북의 번개(@s = 몸). 막아서 터뜨렸으면 표식이 이미 서 있고, 때려서 터뜨렸으면 여기서 세웠다가 치운다',
                     f'execute unless entity {MARK} run {fn("drum/crack_at")}', f'execute at {MARK} run {fn("fx/p2/crack")}', f'kill @e[type=minecraft:marker,tag={TAG}x]'])
    w('drum/crack_at', ['# 때려서 터뜨린 북의 자리에 표식을 세우고 당긴다(@s = 몸)', at_top(mark(f'{TAG}x'), spot('p2_burst', 0, 'top', TOP)), fn('drum/fore')])
    w('drum/burst', [
        '# 북이 터졌다(@s = 몸): 하던 것은 여기서 끝난다. 넘친 몫은 버리고, 휘청이는 동안 고리가 한 칸 돈다', fn('core/pat/cut'), *[sset(k, 0) for k in ('#dp', '#dch', '#dtr', '#nx', '#gv')],
        *[at_top(fn(f), spot('p2_burst', 0, 'top', TOP)) for f in ('fx/p2/burst', 'fx/snd/p2/burst')], fn('drum/crack'), add('#dk'), sset('#dst', 5), sop('#fo', '=', '#dk'), sop('#fo', '+=', '#dk'), sset('#opn', api2.BURST_LEN), *tail('p2_burst'), play2('p2_burst'), rig2('model/drum/rim'),
        *[iff('#dk', k, rig2(f'sink/{k}')) for k in range(1, n)], iff('#dk', n - 1, fn('p2/calm')), iff('#dk', n, fn('out/start'))])
    w('drum/due', ['# 끊겼다(@s = 몸, p2/pause · reload): 친 타의 결과를 아직 읽지 않았으면 지금 센다. 결과는 타격 다음 틱에 읽는데 퍼펙트의 멈춤 동안 끊기면 그 틱이 오지 않는다',
                   *[ret('#pat', api2.PAT2[k].tid, fn(f'drum/due/{k}')) for k in api2.DRUMS]])
    for k in api2.DRUMS:
        w(f'drum/due/{k}', [f'# {api2.PAT2[k].name}', *[ret('#pt', t, fn(f'p/{k}/r/{i}')) for i, t in enumerate(api2.hit_ticks(k), 1)]])
    w('drum/click', [
        '# 고리가 한 칸 돌아 걸린다(@s = 몸): 다음 북이 맨 위에 온다. 부품의 회전은 이 틱에 0 으로 돌아가고 모델이 그 그림으로 바뀐다. 도는 동안 맞은 만큼 이 틱에 찢어진다', iff('#dk', f'{n}..', 'return 0'), sset('#dst', 0), snd2('notch', sunk(TOP)),
        rig2('model/drum/s0'), *[iff('#dk', k, rig2(f'model/drums/n{k}')) for k in range(1, n)], fn('drum/torn')])


def result(W, key, i, t, y):
    """북의 마디에서 i 째 타의 결과(타격 다음 틱): p/<키>/r/<i> 는 이 타에 북이 터져 마디가 끝났으면 1 을 돌려준다. y = 칼이 부딪치는 높이."""
    w, name, n = W.w, api2.PAT2[key].name, api2.DRUMS.index(key)
    in_time, top = f'{api2.SHARE_FROM}..3', sunk(spot(api2.PAT2[key].clip, t + 1, 'top', TOP), n)
    last, full = i == len(api2.HITS2[key]), api2.DRUM
    held = [] if key not in api2.WHOLE else [iff('#dp', f'{full - 1}..', sset('#dp', full))] if last else [iff('#dp', f'{full}..', sset('#dp', full - 1))]
    w(f'p/{key}/r/{i}', [
        f'# {name}: {i}째 타의 결과(@s = 몸, 타격 다음 틱). 맞춰 막았으면 북이 {api2.SHARE[key]} 찢어진다. 너무 일찍 누른 막기(1)는 번개를 돌려보내지 못한다. 표식은 이 틱에 북이 있는 자리에 서서 카메라 쪽으로 당겨진다(drum/fore). 터뜨린 번개는 끊기(core/pat/cut) 뒤에 그린다',
        *([f'# 이 북은 마지막 타에서야 터진다: 그 앞에서 다 깎이면 {full - 1} 에서 기다리고, 마지막 타는 놓쳤어도 터뜨린다'] if held else []), fn('core/ev'), sop('#t5', '=', '#res'), iff('#t5', in_time, put(top, mark())), iff('#t5', in_time, fn('drum/fore')), iff('#t5', in_time, add('#dp', api2.SHARE[key])), *held, fn('drum/torn') if held and last else iff('#t5', in_time, fn('drum/torn')), iff('#t5', '1..3', fn(f'p/{key}/met/{i}')), iff('#t5', in_time, fn(f'p/{key}/home/{i}')),
        iff('#pat', 0, 'return 1'), *(() if last else ('# 퍼펙트가 아니면 갑주가 스스로 그만큼 멎는다: 다음 타는 막든 맞든 들은 박에 온다', stand('#t5'))), 'return fail'])
    far = lambda d: math.dist(fore(top, d), (0.0, y, d - MET))      # noqa: E731   아바타가 d 칸에 있을 때 부딪친 자리에서 표식까지
    lines = []
    for a, b in zip((0, *BANDS), (*BANDS, None)):
        d = (a or b - BAND) / 2 + (b or a + BAND) / 2
        lines.append(gate(f'at @s positioned ~ {CY} ~ if entity {within(a + 0.001 if a else 0, b or 99)} {clash(y)} facing entity {MARK} feet', call('fx/p2/home', dict(l=round(far(d) * 10)))))
    w(f'p/{key}/home/{i}', [
        f'# {name}: {i}째 타의 번개가 칼에서 북으로 돌아간다(@s = 몸): 북의 자리에 선 표식 쪽으로 긋는다. 길이는 아바타의 거리로 안다({num(BAND)}칸마다)',
        *lines, gate(clash(y), fn('fx/snd/p2/home')), f'execute at {MARK} rotated as @s rotated ~ 0 run {fn("fx/p2/zap")}', f'kill {MARK}'])
