"""틀이 부르는 훅과 싸움의 한 틱, 패턴의 시작과 끝, 등장, 1페이즈의 끝(60 %), 쓰러짐, 시험 명령.

싸움의 한 틱(core/fight)의 차례: 바닥 · 스킬의 끊기 → 순간이동(core/blink/tick) → 할 일 하나(core/state: 흘려내기의 시작, 넉다운, 패턴, 빈틈, 쉼) → 날아가는 것(proj/tick) → 몸의 규칙.
리그는 그 뒤에 돈다. 끊기는 길(스킬, 넉다운, 그로기, 60 %, 플레이어의 죽음 · 일시 정지, /reload, 쓰러짐, 시험)은 모두 core/pat/cut 을 지난다.
"""
from . import api, blink
from . import body as B
from .lib import (OBJ, NS, PH, BODY, L, BEAT_ON, CONSTS, NEW_DIST, PROTECT, REST_NEW, CM, sset, add, sop, fn, iff, ret, fx, snd, spot, landings, fx_clear)
import help_lib as H

YIELD_END = api.CLIPS['yield'][0] + 20      # 무릎 꿇는 클립이 끝나고 이만큼 더 있다가 싸움이 끝난다
STORY = 'execute if score #flBs fl matches 1 run '      # 스토리의 싸움(문을 지나 들어왔다)이면. 끝을 맺는 것은 flow/door 의 일이다: 이 폴더는 스토리와 함께 온다
FIRST_REST = 20                             # 등장 뒤 첫 패턴까지 쉬는 틱
MID = 5.0                                   # 시험의 순간이동: 이보다 가까우면 물러나고 멀면 다가온다
ALL_TAGS = sorted({*api.TAGS.values(), api.LANCE_TAG, blink.TAG, 'rlk_rd_bx', 'rlk_rd_pr'})
KEEP = {'#d', '#res', '#mv', '#dx', '#dz', '#v', '#cap', '#to', '#t2', '#t3', '#t5', '#sum', '#r', '#floor', '#bx', '#bz'}          # 처음 값이 따로 있거나, 쓰기 직전에 셈하는 것


def zero():
    """싸움이 시작될 때 0이 되는 점수: 셈에만 쓰는 것과 상수를 뺀 모두(blink · proj · p1 의 SCORES 도)."""
    from .lib import FP
    return sorted(k for k in FP if k not in KEEP and not k.startswith(('#c1', '#c2', '#c3', '#c5', '#cn', '#w_', '#bx_', '#kdx', '#kdz')))


def build(W):
    hooks(W)
    fight(W)
    ending(W)
    tests(W)


def hooks(W):
    w = W.w
    w('init', ['# 점수판과 상수', f'scoreboard objectives add {OBJ} dummy', *[sset(f'#c{c}', c) for c in CONSTS], sset('#cn1000', -1000)])
    w('spawn', [
        '# 경기장의 가운데 표식에서: 몸을 부른다. 체력바는 등장이 끝날 때 나온다',
        'function rlk:mboss/body', f'execute as {BODY} at @s run {fn("core/setup")}', 'function rlk:mboss/bars_off'])
    w('core/setup', [
        '# 새 몸(@s, at 그 자리)', 'scoreboard players set #mbNpOwn mb 1', f'tag @s add {api.BODY_TAG}', fn('init'), fn('core/vars'), api.rig('init'), api.rig('spawn')])
    w('core/vars', ['# 싸움의 점수를 처음으로', *[sset(k, 0) for k in zero()], sset('#d', 100), NEW_DIST, sset('#res', -1), sset('#mv', REST_NEW), BEAT_ON])
    w('intro_tick', [
        '# 등장: 창을 바로 잡는 20틱(@s = 몸, #mbT = 1 부터)', '# 입장 장면(rlk:story/e)이 도는 동안에는 등장이 시작되지 않는다: 몸과 시각은 장면이 갖는다', 'execute if score #stOn st matches 1 run scoreboard players set #mbT mb 0',
        'execute if score #stOn st matches 1 run return run ' + api.rig('tick'), 'execute if score #mbT mb matches 1 run ' + fn('core/intro/begin'),
        f'execute if score #mbT mb matches {api.CLIPS["intro"][0]}.. run {fn("core/intro/done")}', api.rig('tick')])
    w('core/intro/begin', ['# 플레이어를 보고 창을 잡는다(@s = 몸)', 'function rlk:mboss/mv/face', api.play('intro'), snd('draw', (0.0, 1.2, 0.3))])
    w('core/intro/done', [
        '# 등장이 끝났다: 1페이즈(@s = 몸). 여러 번 불러도 한 번만 한다', f'execute unless score #ph {OBJ} matches {PH["intro"]} run return 0',
        sset('#ph', PH['p1']), 'function rlk:mboss/intro_end', 'function rlk:mboss/bars_on', fn('core/floor'), sset('#rec', FIRST_REST), sset('#stg', 0), sset('#mv', REST_NEW),
        L.music(1)])
    w('core/floor', [
        f'# 1페이즈의 바닥: 최대 체력의 {api.FLOOR_P1 / 10:g}%. 넘치는 피해는 틀이 버린다', sop('#floor', '=', '@s', 'mhpM'), sset('#t', api.FLOOR_P1),
        sop('#floor', '*=', '#t'), sop('#floor', '/=', '#c1000'), f'scoreboard players operation #mbFloor mb = #floor {OBJ}'])
    w('tick', [
        '# 싸움의 한 틱(@s = 몸): 모듈이 먼저, 리그가 뒤에 돈다', iff('#ph', PH['intro'], fn('core/intro/done')),
        iff('#ph', PH['p1'], fn('core/fight')), iff('#ph', PH['yield'], fn('core/yield/tick')), api.rig('tick'),
        # 패턴의 빠르기(mboss/quick): 공격이 도는 틱마다 청한다. 순간이동의 틱들은 모으기만(2: 허물과 몸이 한 틱씩 맞물린다). 닷지로만 피하는 타가 잇달아 오는 사이는
        # 표의 틱 그대로 돈다(0): 피한 닷지의 재사용 대기 12틱(load 의 #dashCoolHitT)보다 짧아지면 둘째 타를 피할 수 없다
        iff('#pat', '1..', 'scoreboard players set #mbQk mb 1'), iff('#bk', '1..', 'execute if score #mbQk mb matches 1 run scoreboard players set #mbQk mb 2'),
        *[iff('#pat', p.tid, iff('#pt', f'{a}..{b - 1}', f'execute if score #qk opt matches {q}.. run scoreboard players set #mbQk mb 0')) for p, a, b, q in api.close_dodges()]])
    w('on_hit', [
        '# 플레이어의 타격이 들어왔다(combat/apply 한가운데, @s = 몸): 점수만 세운다',
        'execute if score @s grgT matches 1.. run return 0',
        f'execute if score #skillDmg tmp matches 1 run return run {fn("core/skc/hit")}',
        iff('#kd', '1..', 'return 0'),
        f'execute if score #basic tmp matches 1 if entity @a[tag=player,scores={{atkStep=3}},limit=1] run {fn("ai/greed")}'])
    w('incoming', ['# 들어오는 피해(@s = 몸, on_hit 다음, 바닥보다 먼저): 흘려낸 타는 들어가지 않는다', iff('#tu', 1, 'scoreboard players set #dmg tmp 0')])
    w('bars', ['# 체력바: 싸움이 시작될 때 차오른다', 'execute if score #mbSt mb matches 1 if score #mbT mb matches ..29 run function rlk:mboss/bars_ramp'])
    w('pause', [
        '# 플레이어가 죽었거나 나갔다(@s = 몸): 하던 것을 거둔다. 돌아오면 쉬는 데부터 다시 싸운다', fn('core/pat/cut'), sset('#opn', 0), sset('#nx', 0), iff('#rec', f'..{api.REST[0] - 1}', sset('#rec', api.REST[0])), sset('#mv', REST_NEW)])
    w('resume', ['# 다시 싸운다(@s = 몸): 멈춘 동안의 결과는 버린다', fn('core/ev0')])
    w('reload', [
        '# /reload 뒤(@s = 몸): 리그를 다시 세우고 하던 것을 처음부터', fn('init'), api.rig('init'), api.rig('spawn'), 'scoreboard players set #mbNpOwn mb 1', sset('#lock', 0),
        fn('core/pat/cut'),
        iff('#ph', PH['yield'], f'return run {fn("core/yield/show")}'), iff('#ph', PH['death'], f'return run {api.play("down")}' if api.play('down') else ''),
        'execute if score @s grgT matches 1.. run return 0',
        iff('#kd', '1..', fn('core/kd/end')), sset('#opn', 0), sset('#nx', 0), sset('#rec', api.REST[0]), sset('#stg', 0), sset('#mv', REST_NEW)])


def leave(W):
    """싸움이 끝날 때와 팩을 걷을 때. 저장소에 적은 이름을 모두 지우므로 다른 함수를 다 쓴 뒤에 부른다."""
    w = W.w
    kills = [f'kill @e[tag={t}]' for t in ALL_TAGS]
    clear = [BEAT_ON, f'schedule clear {NS}core/over', 'scoreboard players set #mbNpOwn mb 0', 'scoreboard players set #mbBalOff mb 0', 'kill @e[type=minecraft:marker,tag=rlk_mb_hz]', fn('proj/clear'), api.ghost('clear'), fx_clear()]
    drop = [f'data remove storage {api.STORE} {k}' for k in W.stores()]
    body = lambda c: f'execute as {BODY} at @s run {c}' if c else ''      # noqa: E731
    w('cleanup', ['# 싸움이 끝났다(부른 쪽이 누구든, 여러 번 불러도 같다): 라이덴의 것을 하나도 남기지 않는다', *clear, body(api.rig('kill')), *kills,
                  f'scoreboard players reset * {OBJ}', *drop])
    w('uninstall', ['# 팩을 걷는다', *clear, body(api.rig('kill')), api.rig('uninstall'), *kills, f'scoreboard objectives remove {OBJ}', *drop])


def fight(W):
    w = W.w
    w('core/fight', [
        '# 1페이즈의 한 틱(@s = 몸)', add('#clk'),
        'execute if score #mbFloorHit mb matches 1 run return run ' + fn('core/yield/start'),
        *[iff(k, '1..', add(k, -1)) for k in ('#kdRe', '#gr')], iff('#skc', 1, fn('core/skc/go')),
        f'execute if score #inv {OBJ} matches 1.. if score #bk {OBJ} matches 0 run {fn("core/blink/inv")}', iff('#bk', '1..', fn('core/blink/tick')),
        fn('core/state'), iff('#pj', '1..', f'execute at @s run {fn("proj/tick")}'),
        '# 감춰진 채 순간이동이 멎어 있는 일은 없다. 그래도 그렇게 되면 이 틱에 돌아온다', f'execute if score #gone {OBJ} matches 1 if score #bk {OBJ} matches 0 run {fn("core/blink/off")}',
        ret('#free', '1..', fn('core/free')), iff('#gone', 0, f'execute at @s run {fn("core/body")}')])
    w('core/state', [
        '# 흘려내기의 시작, 넉다운, 패턴, 빈틈, 쉼 가운데 하나(@s = 몸)', ret('#tu', 1, fn('ai/turn')), ret('#kd', '1..', fn('core/kd/tick')), ret('#pat', '1..', fn('core/pat/tick')),
        ret('#opn', '1..', fn('core/opn/tick')), fn('ai/rest')])
    w('core/pat/tick', ['# 도는 패턴의 한 틱(@s = 몸): #pt = 이 틱에 보일 클립의 틱', add('#pt'),
                        *[ret('#pat', p.tid, fn(f'p/{p.key}/tick')) for p in api.PATTERNS], fn('core/pat/off')])
    w('core/pat/off', ['# 패턴을 놓는다(제 끝이든 끊김이든): 퍼펙트의 멈춤이 다시 켜지고 날의 번개가 꺼진다', BEAT_ON, *[sset(k, 0) for k in ('#pat', '#pt', '#left')], api.volt('off')])
    w('core/pat/end', ['# 패턴이 끝까지 갔다(@s = 몸): 쉬거나 번개로 물러난다', fn('core/pat/off'), fn('ai/rest_new'), fn('ai/leave')])
    w('core/pat/cut', [
        '# 하던 것을 이 자리에서 끊는다(@s = 몸). 끊기는 길은 모두 여기를 지난다: 오지 않을 타격의 판정과 표식, 날아가던 것, 순간이동, 효과를 이 틱에 치운다. 하던 것이 없어도 된다',
        fn('core/pat/off'), fn('proj/clear'), fn('core/blink/off'), f'kill @e[type=minecraft:marker,tag={api.TAGS["pat"]}]', f'kill @e[tag={api.TAGS["trail"]}]', fx_clear(),
        'function rlk:player/def/fx/g/clear_w', fn('core/ev0'), sset('#res', -1), sset('#tu', 0), 'function rlk:mboss/mv/stop'])
    B.build(W)


def ending(W):
    w = W.w
    y = api.CLIPS['yield'][2]
    knee = spot('yield', y['knee'], 'chest', (0.0, 0.0, 0.3))
    w('core/yield/start', [
        f'# 체력이 {api.FLOOR_P1 / 10:g}%에 닿았다(@s = 몸): 1페이즈가 여기서 끝난다. 모든 것을 거두고, 더는 다치지 않고, 무릎을 꿇는다. 2페이즈는 나중에 이 자리에서 시작한다',
        'scoreboard players set #mbFloorHit mb 0', fn('core/pat/cut'), 'kill @e[type=minecraft:marker,tag=rlk_mb_hz]', f'tag @s add {PROTECT}', 'tag @s remove rlk_bal_pend',
        'scoreboard players set #mbBalOff mb 1', sset('#ph', PH['yield']),
        *[sset(k, 0) for k in ('#opn', '#rec', '#stg', '#nx', '#kd', '#kdm', '#skc', '#skd')], fn('core/yield/show')])
    w('core/yield/grog', ['# 그로기 중에 바닥에 닿았다(@s = 몸): 그로기를 끝내고 같은 길로 간다', 'function rlk:bal/grog/end', fn('core/yield/start'), api.rig('tick')])
    w('core/yield/show', ['# 무릎 꿇는 장면을 처음부터(@s = 몸)', sset('#yt', 0), api.play('yield')])
    w('core/yield/tick', [
        '# 무릎 꿇는 장면의 한 틱(@s = 몸, #yt = 클립의 틱)', add('#yt'), iff('#yt', y['fly'], fn('core/yield/fly')),
        *[iff('#yt', t, fx('foot', p, r=r)) for t, p, r in landings('yield')], iff('#yt', y['knee'], fx('thud', knee, r=8)), iff('#yt', y['knee'], snd('thud', knee)),
        '# 스토리에서는 그녀가 빈 하늘을 보는 동안 화면이 어두워진다', iff('#yt', api.CLIPS['yield'][0], STORY + 'function rlk:flow/door/fade'),
        iff('#yt', YIELD_END, f'schedule function {NS}core/over 1t replace')])
    w('core/yield/fly', ['# 창이 하늘로 튕긴다(@s = 몸)', fx('sparks', (0.0, 1.5, 0.8), False, n=18), snd('ring', (0.0, 1.5, 0.8)), snd('strike', (0.0, 1.5, 0.8))])
    w('core/over', ['# 1페이즈까지의 싸움이 끝났다(예약, 부르는 이 없음): 이긴 것으로 치지 않고 거둔다. 스토리에서는 flow/door/won 이 거두고 이어 간다',
                    'execute if score #mbTest mb matches 1 run return run function rlk:mboss/test/end',
                    STORY + 'return run function rlk:flow/door/won', 'function rlk:mboss/cleanup'])
    w('death_start', [
        '# 쓰러진다(@s = 몸): 넉다운처럼 뒤로 넘어진다. 틀이 단 꼬리표(맞지 않는다)는 끊는 길에서 떨어지므로 다시 단다', fn('core/pat/cut'), f'tag @s add {PROTECT}', *[sset(k, 0) for k in ('#opn', '#rec', '#stg', '#kd', '#skc', '#skd')],
        'scoreboard players set #mbFloor mb 0', sset('#ph', PH['death']), sset('#yt', 0), fn('core/kd/throw')])
    w('death_tick', ['# 쓰러지는 틱(@s = 몸)', add('#yt'), add('#clk'), iff('#kdm', '1..', fn('core/kd/path')), iff('#yt', api.CLIPS['kd_fly'][0], api.play('down')), api.rig('tick')])


def tests(W):
    w = W.w
    w('test', [
        '# {id} 시험 명령(rlk:boss/test/pattern)', f'$scoreboard players set #tst {OBJ} $(id)', f'execute as {BODY} at @s run {fn("test/run")}',
        '# 명령은 틱의 밖에서 돈다: 방금 튼 클립의 0틱을 바로 보인다',
        f'execute as {BODY} at @s if score @s {api.RIG_OBJ}T matches -1 run {api.rig("tick")}' if api.rig_real() else ''])
    names = {'groggy': 'groggy', 'knockdown': 'kd', 'skill cancel': 'skc', 'floor (60 %)': 'floor', 'blink': 'blink', 'hold (toggle)': 'hold'}
    go = {t: 'go' if v in api.PAT else names[v] for t, v in api.TESTS.items()}
    w('test/run', [
        '# @s = 몸, #tst = 시험 번호', iff('#tst', 99, f'return run {fn("test/hold")}'), 'execute if score #mbSt mb matches 0 run ' + fn('core/intro/done'),
        f'execute unless score #ph {OBJ} matches {PH["p1"]} run return 0', *[ret('#tst', t, fn(f'test/{f}')) for t, f in sorted(go.items()) if f != 'hold']])
    w('test/hold', ['# 다음 패턴을 고르지 않는다 / 다시 고른다', iff('#lock', 1, f'return run {sset("#lock", 0)}'), sset('#lock', 1)])
    busy = ['execute if score @s grgT matches 1.. run return 0', iff('#kd', '1..', 'return 0')]
    fresh = [*busy, fn('core/pat/cut'), *[sset(k, 0) for k in ('#opn', '#stg', '#rec', '#nx', '#fs')], NEW_DIST]
    w('test/go', ['# 패턴 #tst 를 지금 시작한다(@s = 몸). 시작할 거리 밖이거나 언제나 순간이동으로 시작하는 패턴이면 순간이동부터: 싸움에서와 같은 길이다', *fresh, sop('#nx', '=', '#tst'), fn('ai/go')])
    w('test/blink', ['# 순간이동(@s = 몸): 가까이 있으면 물러나고, 멀리 있으면 앞으로 온다. 부를 때마다 번갈아 간다', *fresh, fn('core/dist'), iff('#d', f'..{CM(MID)}', f'return run {fn("ai/out")}'), sset('#rec', api.REST[0]),
                     *blink.go('front', out='guard', into='low')])
    w('test/groggy', ['# 균형을 무너뜨린다(@s = 몸)', 'function rlk:bal/hit {n:12}'])
    w('test/kd', ['# 넉다운(@s = 몸)', *busy, sset('#kdRe', 0), sset('#skc', 1), sset('#skd', 1)])
    w('test/skc', ['# 스킬이 끊는다(@s = 몸)', *busy, sset('#skc', 1)])
    w('test/floor', ['# 체력을 1페이즈의 바닥으로(@s = 몸)', f'scoreboard players operation @s mhpC = #floor {OBJ}', 'scoreboard players set #mbFloorHit mb 1'])
    cmd = lambda i: f'/function rlk:boss/test/pattern {{id:{i}}}'      # noqa: E731
    ko = {'groggy': '그로기', 'kd': '넉다운', 'skc': '스킬로 끊기', 'floor': '체력 60% (1페이즈의 끝)', 'blink': '순간이동 (물러남 / 앞으로)', 'hold': '다음 패턴 멈춤 / 다시'}
    w('test/help', ['# 시험 번호의 목록', H.head('/function rlk:boss/test/pattern {id:…}', '라이덴의 시험 번호'),
                    *[H.row(cmd(t), t, api.PAT[v].name if v in api.PAT else ko[go[t]]) for t, v in sorted(api.TESTS.items())]])
