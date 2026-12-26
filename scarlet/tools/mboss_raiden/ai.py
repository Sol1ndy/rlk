"""다음에 무엇을 할지: 쉬는 동안의 걸음, 다음 패턴의 고르기, 시작할 자리까지 달려가기.

처음 여섯은 api.FIRST 의 차례다. 그 뒤로는 거리에 따른 무게(api.WEIGHTS)로 고른다. 8칸보다 멀면 끌고 달려오기가 끼어들고, 욕심내면(#gq) 막고 한 번씩이 온다.
#nx = 고른 패턴의 번호. 물레와 발목 베기는 104 · 106 으로 두었다가 시작할 때 몇 번째인지 보고 정한다.
"""
from . import api
from .lib import OBJ, REST_NEW, TURN, AT, CM, sset, add, sop, fn, iff, ret, gate, fx, snd, landings, num

CODE = {k: api.TID[k] for k in ('step', 'back', 'long', 'fall', 'drag', 'block')} | {'wheel': 104, 'ankle': 106}
FAMS = {k: [api.TID[x] for x in api.FAMILY.get(k, (k,))] for k in api.WEIGHTS}
RHYTHM = [k for k in api.WEIGHTS if api.PAT[api.FAMILY.get(k, (k,))[0]].rhythm]
STILL, WALK, LEFT, RIGHT, RUN, HOP, COME, OFF = range(8)            # #mv
CLOSE, CLOSE_TO = 5.0, 3.2           # 쉬는 동안 이보다 멀면 이만큼까지 걸어온다
SIDE, BACK_V = 0.10, 0.10
HOP_V, HOP_T = 0.20, (2, 8)
COME_MAX = 100                       # 멀리서 걸어오는 틱의 한도


def build(W):
    w = W.w
    d = api.DRAG
    w('ai/rest_new', [
        f'# 이어 치는 패턴 뒤의 쉼을 시작한다(@s = 몸): {api.REST[0]} ~ {api.REST[1]}틱. 욕심의 대답이 기다리면 {api.GREED["wait"]}틱',
        f'execute store result score #rec {OBJ} run random value {api.REST[0]}..{api.REST[1]}', iff('#gq', 1, sset('#rec', api.GREED['wait'])),
        sset('#stg', 0), sset('#mv', REST_NEW)])
    w('ai/rest', [
        '# 패턴도 빈틈도 아닌 틱(@s = 몸): 클립의 나머지(#stg)를 마저 보고, 걷고, 쉼이 끝나면 다음 패턴으로 간다',
        iff('#gq', 1, iff('#rec', f'{api.GREED["wait"] + 1}..', sset('#rec', api.GREED['wait']))),
        iff('#rec', '1..', add('#rec', -1)), iff('#stg', '1..', add('#stg', -1)),
        ret('#lock', 1, fn('ai/still')), ret('#mv', HOP, fn('ai/hop')),
        f'execute if score #rec {OBJ} matches ..0 run return run {fn("ai/go")}',
        ret('#stg', '1..', fn('core/opn/on')), fn('ai/walk')])
    w('ai/still', [
        '# 시험의 멈춤(@s = 몸): 서서 플레이어를 본다', ret('#stg', '1..', fn('core/opn/on')), TURN, f'execute unless score #mv {OBJ} matches 0 run {fn("ai/m/0")}'])
    walking(w)
    # ------------------------------------------------------------------------------------------------- 시작할 자리로
    drag = api.TID['drag']
    w('ai/go', [
        '# 쉼이 끝났다(@s = 몸): 다음 패턴을 고르고, 시작할 수 있는 거리면 바로, 멀면 달려가서, 너무 가까우면 물러 뛴 뒤에 시작한다',
        fn('core/dist'), iff('#nx', '..0', fn('ai/pick')),
        iff('#d', f'..{CM(api.HOP_NEAR) - 1}', f'return run {fn("ai/hop0")}'),
        ret('#nx', drag, fn('ai/come')),
        iff('#d', f'..{CM(api.START_MAX)}', f'return run {fn("ai/start")}'),
        f'execute unless score #mv {OBJ} matches {RUN} run {fn("ai/run0")}',
        add('#wt', -1), iff('#wt', '..0', f'return run {fn("ai/start")}'),
        TURN, sset('#v', CM(api.RUN_SPEED)), fn('core/go/to'), fn(f'ai/f/{RUN}')])
    w('ai/run0', [f'# 멀다(@s = 몸): {num(api.START_MAX)}칸까지 달려간다. {api.START_WAIT}틱을 넘으면 그 자리에서 시작한다', sset('#wt', api.START_WAIT), fn(f'ai/m/{RUN}')])
    w('ai/come', [
        f'# 끌고 달려오기(@s = 몸): {num(d["walk_from"])}칸보다 멀면 {num(d["to"])}칸까지 걸어온 뒤에 시작한다. 그사이에 다가왔으면 다시 고른다',
        iff('#d', f'..{CM(api.PAT["drag"].rng[0]) - 101}', f'return run {fn("ai/repick")}'),
        f'execute if score #d {OBJ} matches ..{CM(d["walk_from"])} unless score #mv {OBJ} matches {COME} run return run {fn("ai/start")}',
        iff('#d', f'..{CM(d["to"])}', f'return run {fn("ai/start")}'),
        f'execute unless score #mv {OBJ} matches {COME} run {fn("ai/come0")}',
        add('#wt', -1), iff('#wt', '..0', f'return run {fn("ai/start")}'), TURN, sset('#v', CM(api.WALK_SPEED)), fn('core/go/to'), fn(f'ai/f/{WALK}')])
    w('ai/come0', ['# 멀리서 걸어오기 시작한다(@s = 몸)', sset('#wt', COME_MAX), fn(f'ai/m/{COME}')])
    w('ai/repick', ['# 고른 것을 버린다: 다음 틱에 다시 고른다', sset('#nx', 0), sset('#fs', 0), sset('#mv', REST_NEW)])
    w('ai/hop0', ['# 너무 가깝다(@s = 몸): 물러 뛴다', sset('#mt', 0), sset('#mv', HOP), api.play('hop')])
    hop = api.CLIPS['hop']
    w('ai/hop', [
        '# 물러 뛰는 틱(@s = 몸). 내려서면 바로 시작한다', add('#mt'),
        iff('#mt', f'{HOP_T[0]}..{HOP_T[1]}', fn('ai/hop_go')),
        *[iff('#mt', t, fx('foot', p, r=r)) for t, p, r in landings('hop')], iff('#mt', hop[2]['land'], snd('foot')),
        iff('#mt', f'{hop[0]}..', fn('ai/start'))])
    w('ai/hop_go', ['# 물러 뛰는 길(@s = 몸)', sset('#v', CM(HOP_V)), fn('core/go/from')])
    picking(w)
    starting(w)
    w('ai/greed', [
        f'# 콤보의 넷째 타가 들어왔다(on_hit, @s = 몸). {api.GREED["need"]}번이면 다음은 막고 한 번씩이다',
        iff('#opn', '1..', 'return 0'), iff('#pat', api.TID['block'], 'return 0'),
        '# 빈틈이 끝나고 그 클립의 나머지를 보는 동안에도 세지 않는다: 아직 주저앉아 있는 그녀를 벤 것이다', f'execute if score #stg {OBJ} matches 1.. if score #rec {OBJ} matches ..{api.REST_OPEN} run return 0',
        '# 막고 한 번씩을 막 끝낸 뒤의 쉼에서는 세지 않는다: 같은 패턴이 잇달아 나오지 않는다',
        f'execute if score #pat {OBJ} matches 0 if score #last {OBJ} matches {api.TID["block"]} run return 0',
        '# 막고 한 번씩을 하러 다가오는 중에도 세지 않는다',
        iff('#nx', api.TID['block'], 'return 0'),
        f'execute if score #pat {OBJ} matches {api.TID["fall"]} if score #pt {OBJ} matches {api.FALL_FREE[0]}..{api.FALL_FREE[1]} run return 0',
        add('#gr'), iff('#gr', f'{api.GREED["need"]}..', sset('#gq', 1))])


def walking(w):
    clips = {STILL: 'idle', WALK: 'walk', LEFT: 'side_l', RIGHT: 'side_r', RUN: 'run', COME: 'walk', OFF: 'walk_b'}
    for i, c in clips.items():
        w(f'ai/m/{i}', [f'# 걸음을 바꾼다(@s = 몸): {c}', sset('#mv', i), api.play(c)])
        if i in (WALK, LEFT, RIGHT, RUN, OFF):          # 리그는 모듈보다 뒤에 돈다: 몸의 시계는 이 틱에 보일 클립의 틱보다 하나 작다. 되풀이하는 클립은 5틱부터 돌고, 0 ~ 4틱은 한 바퀴 뒤의 끝에 붙어 있다
            n = api.CLIPS[c][0]
            w(f'ai/f/{i}', [f'# {c}: 발이 닿는 틱마다 이는 물결(@s = 몸)', *[gate(f'if score @s {api.RIG_OBJ}T matches {k}', x) for t, p, r in landings(c) for k in [t - 1] * (t > 4) + [t + n - 1] * (t < 6)
                                                                 for x in (fx('foot', p, r=r), snd('foot', p) if i == RUN else '') if x]])
    side = lambda x: f'execute {AT} positioned ^{num(x)} ^ ^ if function rlk:mboss/mv/ok run tp @s ~ ~ ~'      # noqa: E731
    w('ai/walk', [
        f'# 쉬는 동안의 걸음(@s = 몸): {num(CLOSE)}칸보다 멀면 다가서고, {num(api.NEAR)}칸보다 가까우면 물러서고, 그 사이에서는 플레이어의 둘레를 천천히 돈다',
        TURN, fn('core/dist'),
        f'execute if score #d {OBJ} matches {CM(CLOSE)}.. unless score #mv {OBJ} matches {WALK} run {fn(f"ai/m/{WALK}")}',
        f'execute if score #d {OBJ} matches ..{CM(api.NEAR) - 1} unless score #mv {OBJ} matches {OFF} run {fn(f"ai/m/{OFF}")}',
        f'execute if score #mv {OBJ} matches {WALK} if score #d {OBJ} matches ..{CM(CLOSE_TO)} run {fn("ai/side")}',
        f'execute if score #mv {OBJ} matches {OFF} if score #d {OBJ} matches {CM(api.FAR)}.. run {fn("ai/side")}',
        f'execute unless score #mv {OBJ} matches {WALK}..{RIGHT} unless score #mv {OBJ} matches {OFF} run {fn("ai/side")}',
        sset('#v', CM(api.WALK_SPEED)), iff('#mv', OFF, sset('#v', CM(BACK_V))),
        iff('#mv', WALK, fn('core/go/to')), iff('#mv', OFF, fn('core/go/from')), iff('#mv', LEFT, side(SIDE)), iff('#mv', RIGHT, side(-SIDE)),
        *[iff('#mv', i, fn(f'ai/f/{i}')) for i in (WALK, LEFT, RIGHT, OFF)]])
    w('ai/side', ['# 왼쪽이나 오른쪽으로 돌기 시작한다(@s = 몸)', f'execute store result score #t {OBJ} run random value 0..1',
                  iff('#t', 0, f'return run {fn(f"ai/m/{LEFT}")}'), fn(f'ai/m/{RIGHT}')])


def picking(w):
    near, mid = (CM(b) for b in api.BANDS)
    keys = list(api.WEIGHTS)
    zero = lambda ks: [sset(f'#w_{k}', 0) for k in ks]      # noqa: E731
    w('ai/pick', [
        '# 다음 패턴을 고른다(#nx; @s = 몸, #d = 거리): 욕심의 대답, 시험의 되풀이, 멀면 끌고 달려오기, 첫 차례, 그 뒤로는 무게',
        sset('#fs', 0),
        ret('#gq', 1, fn('ai/answer')),
        'execute if score #mbLock mb matches 1.. run return run ' + sop('#nx', '=', '#mbLock', 'mb'),
        '# 싸움의 첫 패턴은 멀어도 차례대로다: 달려가서 시작한다', iff('#sq', '..0', f'return run {fn("ai/first")}'),
        f'execute if score #d {OBJ} matches {mid + 1}.. unless score #last {OBJ} matches {api.TID["drag"]} run return run {sset("#nx", api.TID["drag"])}',
        ret('#sq', f'..{len(api.FIRST) - 1}', fn('ai/first')), fn('ai/weigh')])
    w('ai/answer', ['# 욕심의 대답: 막고 한 번씩', sset('#gq', 0), sset('#gr', 0), sset('#nx', api.TID['block'])])
    w('ai/first', ['# 처음 여섯의 차례', sset('#fs', 1), *[iff('#sq', i, sset('#nx', CODE[k])) for i, k in enumerate(api.FIRST)]])
    for i, name in enumerate(('near', 'mid')):
        w(f'ai/w/{name}', [f'# 무게: {num(api.BANDS[i])}칸까지', *[sset(f'#w_{k}', api.WEIGHTS[k][i]) for k in keys]])
    w('ai/weigh', [
        '# 무게로 고른다: 방금 쓴 것은 빼고, 박자 패턴이 이어졌으면 박자 패턴도 뺀다',
        iff('#d', f'..{near}', fn('ai/w/near')), iff('#d', f'{near + 1}..', fn('ai/w/mid')),
        *[iff('#last', t, sset(f'#w_{k}', 0)) for k in keys for t in FAMS[k]],
        iff('#rh', f'{api.RHYTHM_MAX}..', fn('ai/w/calm')),
        sset('#sum', 0), *[sop('#sum', '+=', f'#w_{k}') for k in keys],
        '# 지금의 무게로는 남는 것이 없는 때가 없다. 그래도 비면 발목 베기', iff('#sum', '..0', f'return run {sset("#nx", CODE["ankle"])}'),
        f'execute store result score #r {OBJ} run random value 0..9999', sop('#r', '%=', '#sum'),
        *[c for k in keys for c in (sop('#r', '-=', f'#w_{k}'), iff('#r', '..-1', f'return run {sset("#nx", CODE[k])}'))]])
    w('ai/w/calm', [f'# 박자 패턴이 {api.RHYTHM_MAX}번 이어졌다', *zero(RHYTHM)])


def starting(w):
    wh, an = api.FAMILY['wheel'], api.FAMILY['ankle']
    w('ai/start', [
        '# 고른 패턴(#nx)을 시작한다(@s = 몸, #pt 0): 같은 틱의 rig/tick 이 클립의 0틱을 보인다',
        iff('#nx', CODE['wheel'], fn('ai/wheel')), iff('#nx', CODE['ankle'], fn('ai/ankle')), iff('#fs', 1, add('#sq')), sset('#fs', 0),
        sop('#pat', '=', '#nx'), sop('#last', '=', '#nx'), sset('#nx', 0), sset('#rec', 0), sset('#stg', 0), sset('#mv', REST_NEW), sset('#opn', 0),
        *[sset(k, 0) for k in ('#pt', '#n', '#pf', '#nt', '#bh', '#bp', '#gd', '#left')], sset('#res', -1), fn('core/ev0'),
        *[ret('#pat', p.tid, fn(f'core/start/{p.key}')) for p in api.PATTERNS], sset('#pat', 0)])
    for p in api.PATTERNS:
        w(f'core/start/{p.key}', [
            f'# 패턴 {p.tid} {p.name}(@s = 몸): {p.clip} 을 튼다', add('#rh') if p.rhythm else sset('#rh', 0),
            '# 이어 치는 동안에는 퍼펙트 패링의 멈춤을 끈다. 마지막 타의 틱에 다시 켠다' if p.tempo else None,
            'scoreboard players set #btOn tmp 0' if p.tempo else None, api.play(p.clip), fn(f'p/{p.key}/start')])
    w('ai/wheel', ['# 물레: 처음은 쉬는 박이 있는 네 번, 둘째는 다섯 번, 그 뒤로는 셋 가운데 하나', add('#wh'),
                   iff('#wh', 1, f'return run {sset("#nx", api.TID[wh[0]])}'), iff('#wh', 2, f'return run {sset("#nx", api.TID[wh[1]])}'),
                   f'execute store result score #t {OBJ} run random value 0..2', *[iff('#t', i, sset('#nx', api.TID[k])) for i, k in enumerate(wh)]])
    w('ai/ankle', ['# 발목 베기: 처음은 한 번, 그 뒤로는 두 번', add('#an'), iff('#an', 1, f'return run {sset("#nx", api.TID[an[0]])}'), sset('#nx', api.TID[an[1]])])
