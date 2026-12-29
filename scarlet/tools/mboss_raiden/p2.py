"""2페이즈(번개 갑주): 장면 c 에서 넘어오는 길, 싸움의 한 틱, 떠서 미끄러지는 걸음, 패턴 열(api2.PATTERNS2), 빈틈과 휘청임. 타격 · 별 · 북소리 · 거리 · 틱은 모두 api2 의 표에서 온다.
북의 셈은 drum.py, 다음에 할 일은 ai2.py, 다섯째 북 뒤는 strip.py. 1페이즈의 것(결과 읽기, 순간이동, 날아가는 것, 끊기)은 그대로 함께 쓴다.

`#ph` 3 장면 c 가 도는 동안(그녀와 리그는 장면의 것이다) · 4 싸움 · 5 다섯째 북이 터진 뒤. 체력은 1페이즈의 바닥에 서 있고(틀의 #mbFloor) 맞으면 소리와 셈만 남는다.
싸움의 한 틱(p2/tick)의 차례: 순간이동 → 할 일 하나(p2/state: 패턴, 빈틈, 쉼) → 날아가는 것 → 이 틱에 맞은 것과 퍼펙트의 셈(drum) → 몸의 규칙. 리그는 그 뒤에 돈다(p2/hook).

걸음이 없으므로 STILL2 가 아닌 틱에는 언제나 미끄러진다: 빠르기 #gv(앞이 +)는 한 틱에 GLIDE_A 까지만 바뀌고, 서야 할 틱의 앞 두 틱에 미리 줄인다. 잠근 틱(타격 앞)에는 돌지 않고 더 빨라지지 않는다: 걷는 사람은
따라가며 치지만, 그때 물러나는 닷지는 쫓지 않는다.
"""
from . import api, api2, blink, drum
from .body import sep, within
from .lib import (OBJ, CY, CM, AVATAR, ARENA_M, PROTECT, BAL_HID, REST_NEW, NEW_DIST, IN_ARMOR, PURPLE, TORN, CLIPS, L, PB, sset, add, sop, fn, iff, ret, gate, put, num, fx, snd, fx2, snd2,
                  rig2, play2, hush, sunk, spot, quick, at_body, WAIT, HELD, held)
from .p1 import CUE_SWING, SIGNS, RIM, ARC, ARC_TOP, ARC_DROP, BLADE, crossing, hidden, lay, met, trail
from .react import CANCEL, BURST, BURST_LOW, cid, tail, floor_ticks

ARMOR, FIGHT, OUT = (api2.PH2[k] for k in ('armor', 'p2', 'out'))
SCORES = {'#sct': '장면 c 의 앞 틱(#stT): 건너뛴 것을 안다', '#wnd': '넷째 북 뒤의 바람을 다시 부를 때까지 남은 틱'}
WEAPON = {'g': 'blade', 'l': 'knife_l', 'r': 'knife_r', 'lr': 'palm_l'}        # 치는 것의 자리: 자리 표(TRACK2)의 이름
SCENE_ARMOR = 500                           # 장면 c 의 이 틱에 번개 기둥이 그녀를 때린다: 둘째 리그는 여기서부터고(장면의 것) 음악도 여기서부터다
WIND = 290                                  # 넷째 북 뒤의 바람(소리 하나가 292틱)을 다시 부르는 사이
AGAIN = 3                                   # 같은 북의 마디가 세 번째 올 때부터 별이 다시 타마다 뜬다
FIRST_REST = 20                             # 장면이 끝나고 첫 패턴까지 쉬는 틱
METAL = (0.0, 1.5, 1.0)                     # 갑주를 때린 자리: 플레이어 쪽으로 한 칸 앞
SLACK = 10                                  # D 에서 이만큼 안이면(1/100칸) 다 왔다
CLACK = 7                                   # 두 북채가 부딪친 자리의 번개의 크기(10분의 1칸)
CUE_HAND = 4                                # 큰 손의 바람 소리를 부르는 틱(타격 앞): 두 틱이 지나야 커지는 소리라 언월도의 것(CUE_SWING)보다 일찍 부른다
POUND = 0.5                                 # 자루 끝이 이보다 느리게 내려오면(칸/틱) 짚은 것이지 내리친 것이 아니다: 고리가 나가는 두 번만 울린다


def torn(key):
    """그 패턴이 나올 때 찢어져 있는 북의 수: 북의 마디는 제 차례에만 온다. 사이 패턴은 언제든 오므로 가운데 값으로 친다."""
    return api2.DRUMS.index(key) if key in api2.DRUMS else TORN


def build(W):
    phase(W)
    glide(W)
    reactions(W)
    for p in api2.PATTERNS2:
        pattern(W, p)
        W.w(f'core/hz/{p.key}', [f'# 방금 만든 판정(@s)에 {p.name}의 꼬리표를 단다', f'tag @s add {api.TAGS["pat"]}', f'tag @s add {api.TAGS["pat"]}_{p.key}'])


# --------------------------------------------------------------------------------------------------------------- 넘어오는 길과 한 틱
def phase(W):
    w = W.w
    w('p2/hook', [
        '# 1페이즈 뒤의 한 틱(@s = 몸, 훅 tick): 모듈이 먼저, 리그가 뒤에 돈다. 장면이 도는 동안의 리그는 장면의 것이고, 다섯째 북 뒤의 것은 out/tick 이 돌린다', ret('#ph', ARMOR, fn('p2/scene')),
        ret('#ph', OUT, fn('out/tick')), WAIT, fn('p2/tick'), *held(*at_body(rig2('tick')), *quick([(api2.PAT2[k].tid, a, b, q) for k, a, b, q in api2.close_dodges2()]))])
    w('p2/scene', [
        '# 장면 c 가 도는 한 틱(@s = 몸): 갑주를 입기 전까지는 첫 리그를 돌리고, 입는 틱부터 이 페이즈의 음악을 건다. 장면이 시작되지 못했거나 멈췄으면 갑주를 바로 입고 싸운다',
        'execute unless score #stOn st matches 1 run return run ' + fn('p2/alone'),
        '# 장면의 첫 그림이 나가는 틱: 체력바와 플레이어의 스킬 그림을 거두고, 한 틱을 하얗게 한다(타격의 입자는 명령으로 지울 수 없어 두 틱 더 남는다). 다시 들어와 검은 화면에서 기다렸으면(#stW) 장면이 스스로 연다',
        'execute if score #stPre st matches 3 run function rlk:mboss/bars_hide',
        'execute if score #stPre st matches 3 as @a[tag=player,limit=1] run function rlk:player/sk/cut',
        'execute if score #stPre st matches 3 unless score #stW st matches 1.. run function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:1,out:2}',
        f'execute if score #stT st matches ..{SCENE_ARMOR - 2} unless {IN_ARMOR} run {api.rig("tick")}',
        '# 건너뛰면 장면이 소리를 모두 끊는다: 돌던 음악도 처음부터 다시', sop('#t', '=', '#stT', 'st'), sop('#t', '-=', '#sct'), sop('#sct', '=', '#stT', 'st'),
        f'execute unless score #t {OBJ} matches 0..1 if score #mbMusPh mb matches 1.. run function rlk:mboss/music/stop',
        f'execute if score #stT st matches {SCENE_ARMOR - 1}.. if score #mbMusPh mb matches 0 run {L.music(1)}'])
    w('p2/alone', ['# 장면 없이 갑주를 입는다(@s = 몸): 부품을 쉬는 자세로 세우고 바로 싸움으로', api.rig('kill'), rig2('init'), rig2('spawn'), fn('p2/begin'), rig2('tick')])
    w('p2/begin', [
        '# 2페이즈의 싸움이 시작된다(@s = 몸, at 그 자리). 장면 c 의 끝(flow/op/done_c)과 시험이 부른다. #dk #fo 는 부르는 쪽이 정한다(1페이즈에서 오면 0)', f'execute unless score #ph {OBJ} matches {ARMOR} run return 0',
        sset('#ph', FIGHT),
        '# 균형은 이 페이즈에 없다: 그 줄도 걷는다', *[f'scoreboard players set @s {k} 0' for k in ('balMax', 'bal', 'balT', 'balF')], 'data remove storage rlk:bal brow',
        'scoreboard players set #mbBalOff mb 1', *[f'tag @s remove {t}' for t in (PROTECT, BAL_HID, 'rlk_bal_pend')], f'tag @s add {api.BODY_TAG}',
        *[sset(k, 0) for k in ('#dp', '#dch', '#dtr', '#dst', '#lf', *FRESH)], fn('p2/still'), '# 앞서 쓴 스킬은 세지 않는다', f'scoreboard players operation #cst {OBJ} = {api2.CAST}',
        '# 1페이즈를 끝낸 타격은 불꽃을 껐다(combat/apply 의 #spk): 여기서 다시 켠다', 'scoreboard players set #spk tmp 1',
        sset('#rec', FIRST_REST), sset('#mv', REST_NEW), NEW_DIST, fn('core/ev0'),
        '# 체력바는 다음 틱의 mboss/bars 가 띄운다: 여기서 바로 띄우면 한 틱 동안 1페이즈의 그림(균형 줄)이 보인다', 'scoreboard players set #mbBarOff mb 0', fn('p2/look'),
        iff('#dk', f'..{CALM - 1}', f'execute if score #mbMusPh mb matches 0 run {L.music(1)}'), iff('#dk', f'{CALM}..', fn('p2/calm')), fn('p2/idle')])
    last = len(api2.DRUMS) - 1
    w('p2/look', [
        '# 북과 갑주의 높이를 셈대로 보인다(@s = 몸): 맨 위의 북(#dst), 나머지 북과 가라앉은 높이(#dk)', *[iff('#dst', i, rig2(f'model/drum/{s}')) for i, s in enumerate(api2.MODELS2['drum'])],
        *[iff('#dk', f'{k}{".." if k == last else ""}', rig2(x)) for k in range(last + 1) for x in (f'model/drums/n{k}', f'sink/{k}')]])
    w('p2/idle', ['# 쉬는 클립으로(@s = 몸). 이미 돌고 있으면 그대로', f'execute unless score @s {api.RIG_OBJ}C matches {cid("p2_idle")} run {play2("p2_idle")}'])
    w('p2/calm', ['# 넷째 북이 터졌다(@s = 몸): 음악이 멎고 바람만 남는다', 'function rlk:mboss/music/stop', sset('#wnd', 1)])
    w('p2/wind', ['# 바람을 되풀이해 부른다', add('#wnd', -1), iff('#wnd', '1..', 'return 0'), sset('#wnd', WIND), snd2('wind')])
    w('p2/still', ['# 바람을 끊는다: 소리 하나가 길어서 부르지 않는 것만으로는 멎지 않는다', f'execute unless score #wnd {OBJ} matches 1.. run return 0', sset('#wnd', 0), *hush('wind')])
    w('p2/tick', [
        '# 2페이즈의 한 틱(@s = 몸)', add('#clk'), 'scoreboard players set #mbFloorHit mb 0', iff('#bk', '1..', fn('core/blink/tick')), fn('p2/state'),
        iff('#pj', '1..', f'execute at @s run {fn("proj/tick")}'), f'execute if score #gone {OBJ} matches 1 if score #bk {OBJ} matches 0 run {fn("core/blink/off")}',
        iff('#hitn', '1..', fn('p2/hits')), iff('#chip', '1..', fn('drum/chips')), iff('#wnd', '1..', fn('p2/wind')),
        iff('#gone', 0, f'execute at @s positioned ~ {CY} ~ if entity {within(0, NEAR2 + 0.15)} run {fn("p2/sep/go")}')])
    w('p2/state', ['# 패턴, 빈틈, 쉼 가운데 하나(@s = 몸)', ret('#pat', '1..', fn('p2/pat')), ret('#opn', '1..', fn('p2/opn/tick')), fn('ai2/rest')])
    w('p2/pat', ['# 도는 패턴의 한 틱(@s = 몸): #pt = 이 틱에 보일 클립의 틱', ret('#wt', HELD, fn('p2/stand')), add('#pt'), *[ret('#pat', p.tid, fn(f'p/{p.key}/tick')) for p in api2.PATTERNS2], fn('core/pat/off')])
    w('p2/stand', ['# 북의 박자가 멎어 있는 틱(@s = 몸, lib.stand): 벼락에 앞서 내려온 실만 플레이어를 따라다닌다', gate(f'at {AVATAR} positioned ~ {CY} ~', f'tp @e[type=minecraft:item_display,tag={api2.THREAD_TAG}] ~ ~ ~')])
    w('p2/end', ['# 패턴이 빈틈 없이 끝까지 갔다(@s = 몸): 짧게 쉰다', fn('core/pat/off'), f'execute store result score #rec {OBJ} run random value {api2.REST2[0]}..{api2.REST2[1]}', sset('#stg', 0), sset('#mv', REST_NEW)])
    w('p2/volts_off', ['# 언월도와 두 큰 손의 번개를 끈다', *[rig2(f'volt/{p}/off') for p in api2.VOLT_PARTS]])
    w('p2/bars', [
        '# 체력바의 아래 줄(mboss/bars → bars): 북 다섯. 남은 북 x 1000 - 지금 북에서 깎인 양', 'scoreboard players set #buSubCol bu 2', f'scoreboard players set #buSubMax bu {api2.DRUM * len(api2.DRUMS)}',
        f'scoreboard players set #buSub bu {len(api2.DRUMS)}', *[f'scoreboard players operation #buSub bu {op} {k} {OBJ}' for op, k in (('-=', '#dk'), ('*=', '#c1000'), ('-=', '#dp'))]])
    w('p2/halt', ['# 하던 것을 모두 놓는다(@s = 몸): 돌던 고리는 한 칸 돈 것으로 친다', fn('core/pat/cut'), iff('#dst', 5, fn('drum/click')), *[sset(k, 0) for k in FRESH], sset('#mv', REST_NEW)])
    here = f'execute unless score #ph {OBJ} matches {FIGHT} run return 0'
    w('p2/pause', ['# 플레이어가 죽었거나 나갔다(@s = 몸). 장면은 스스로 다시 시작하고, 다섯째 북이 터진 뒤면 돌아와서 끝까지 간다', here, fn('drum/due'), here, fn('p2/halt'), sset('#rec', api2.REST2[0]), fn('p2/idle'),
                   fn('p2/still'), '# 바람은 돌아온 틱에 다시 부른다', iff('#dk', f'{CALM}..', sset('#wnd', 1))])
    w('p2/reload', [
        '# /reload 뒤(@s = 몸): 둘째 리그를 다시 세우고 하던 것을 쉬는 데부터. 장면이 돌고 있으면 장면의 것이다', rig2('init'), iff('#ph', ARMOR, 'return 0'), rig2('spawn'), 'scoreboard players set #mbNpOwn mb 1', sset('#lock', 0), fn('drum/due'),
        ret('#ph', OUT, fn('out/reload')), fn('p2/halt'), sset('#rec', api2.REST2[0]), fn('p2/look'), play2('p2_idle')])


FRESH = ('#opn', '#rec', '#stg', '#nx', '#gv', '#skc', '#hitn', '#chip', '#chf')       # 하던 것을 놓을 때 0이 되는 것
CALM = 4                                    # 이만큼 찢어지면 음악이 멎는다


# --------------------------------------------------------------------------------------------------------------- 미끄러지는 걸음
NEAR2 = api2.D - 1.2                        # 몸의 규칙이 아바타의 걸음을 재기 시작하는 거리
PUSH = 0.45                                 # 규칙보다 가까우면 한 틱에 이만큼까지 밀어낸다: 그녀 쪽으로 닷지해도(한 틱에 0.42칸) 갑주 속으로 들어가지 않는다


def glide(W):
    w, d, step = W.w, CM(api2.D), CM(api2.GLIDE_A)
    for mode, lo, calm, say in (('keep', CM(api2.GLIDE_B), (api2.NEAR, api2.FAR), '너무 멀면 다가서고 너무 가까우면 물러난다'), ('come', 0, (0, api2.FAR), '멀면 다가서기만 한다')):
        for n in (0, 2, 1) if mode == 'keep' else (0,):
            up, down = (min(x, n * step) if n else x for x in (CM(api2.GLIDE_F), lo))
            w(f'p2/glide/{mode}{n or ""}', [
                f'# {say}(@s = 몸). 서 있고 {num(calm[0])} ~ {num(calm[1])}칸이면 재지도 않는다' + (f'. {n}틱 뒤에 서야 하는 틱: 더 느리게' if n else ''),
                f'execute if score #gv {OBJ} matches 0 at @s positioned ~ {CY} ~ if entity {within(*calm)} run return 0', sset('#cap', up), sset('#t3', -down), fn('p2/glide/want')])
    w('p2/glide/want', [
        f'# {num(api2.D)}칸에 닿을 빠르기 #v(@s = 몸): 모자란 거리의 다섯째 몫에 아바타가 멀어지는 빠르기를 더한다. #t3 ~ #cap', fn('core/dist'), sop('#v', '=', '#d'), add('#v', -d), iff('#v', f'-{SLACK}..{SLACK}', sset('#v', 0)),
        sop('#v', '/=', '#c5'), sop('#v', '+=', '#dv'), sop('#v', '<', '#cap'), sop('#v', '>', '#t3'), fn('p2/glide/go')])
    w('p2/glide/lock', [
        '# 겨눔과 자리를 잠근 틱(@s = 몸): 미끄러지던 빠르기를 넘지 않는다. 서 있었으면 그대로 선다', iff('#gv', 0, 'return 0'), sset('#cap', 0), sset('#t3', 0), iff('#gv', '1..', sop('#cap', '=', '#gv')), iff('#gv', '..-1', sop('#t3', '=', '#gv')), fn('p2/glide/want')])
    w('p2/glide/hold', ['# 서 있는다(@s = 몸): 미끄러지고 있었으면 줄여서 선다', iff('#gv', 0, 'return 0'), sset('#v', 0), fn('p2/glide/go')])
    w('p2/glide/go', [
        f'# 빠르기를 #v 쪽으로 {num(api2.GLIDE_A)}칸까지 바꾸고 그만큼 간다(@s = 몸)', iff('#gone', 1, 'return 0'), sop('#t', '=', '#gv'), add('#t', step), sop('#v', '<', '#t'), add('#t', -2 * step), sop('#v', '>', '#t'), sop('#gv', '=', '#v'),
        ret('#v', '1..', fn('p2/glide/fwd')), iff('#v', 0, 'return 0'), sset('#v', 0), sop('#v', '-=', '#gv'), fn('core/go/from')])
    w('p2/glide/fwd', ['# 앞으로(@s = 몸). 경기장의 끝에서 막히면 끝을 따라간다',
                       f'execute at @s unless entity {ARENA_M[:-1]},distance=..{num(RIM)}] facing entity {AVATAR} feet rotated ~ 0 if {fn("core/rim/walk")} run return 1', fn('core/go/to')])
    sep(w, 'p2/sep', api2.BODY_RULE, NEAR2, PUSH)


def motion(pb, hits, ticks):
    """패턴의 틱마다 도는 것과 미끄러지는 것. 잠근 틱(타격 앞)과 마지막 타 뒤에 자세를 추스를 때까지는 돌지 않는다. 서는 틱: STILL2, 사라지는 틱부터 다시 보일 때까지(옮겨 간 다음 틱부터 돈다)."""
    still = {x for a, b in api2.STILL2.get(pb.clip, ()) for x in range(a + 1, b + 1)}
    lock = {x for h, t in zip(hits, ticks) for x in range(t - h.lock + 1, t + 1)}
    after = set(range(ticks[-1] + 1, pb.ev('end') + 1)) if ticks else set()
    seen = api.BLINK['show'] - api.BLINK['move']
    stop = still | {x for b, a in pb.gone for x in range(b, a)}
    rows, turn, go = api2.MOVE2.get(pb.key, ()), {}, {}
    for t in sorted(stop):
        if t - 1 not in stop:
            pb.at(t, sset('#gv', 0))
    for t in range(1, pb.len):
        if t not in still | lock | after and not any(b < t <= a - seen for b, a in pb.gone):
            turn[t] = TURN2
        if t not in stop:
            mode = 'lock' if t in lock else 'hold' if t in after else next((m for a, b, m in rows if a <= t <= b), 'keep')
            left = next((k for k in (1, 2) if t + k in stop), '')
            go[t] = fn(f'p2/glide/{mode}{left if mode in ("keep", "come") else ""}')
    for plan in (turn, go):
        for a, b, c in runs(plan):
            pb.rng(a, b, c)


TURN2 = f'function rlk:mboss/mv/turn {{max:{api2.TURN2}}}'


def runs(plan):
    """{틱: 명령} -> [(처음, 끝, 명령)]"""
    out = []
    for t, c in sorted(plan.items()):
        if out and out[-1][1:] == [t - 1, c]:
            out[-1][1] = t
        else:
            out.append([t, t, c])
    return out


# --------------------------------------------------------------------------------------------------------------- 패턴
def pattern(W, p):
    key, clip = p.key, p.clip
    pb, hits, ticks = PB(key, W), api2.HITS2[key], api2.hit_ticks(key)
    pb.gone = [(pb.ev(b), pb.ev(f'a{b[1:]}')) for b in api2.BLINKS2.get(clip, {})]          # (사라지는 틱, 다시 보이는 틱)
    motion(pb, hits, ticks)
    if key in api2.DRUMS:
        beats(pb)
    for i, (h, t) in enumerate(zip(hits, ticks), 1):
        strike(pb, W, i, h, t)
    for b, where in api2.BLINKS2.get(clip, {}).items():
        pb.at(pb.ev(b), blink.go(where, out=blink.ARMOR, into=blink.ARMOR))
    EXTRA.get(key, lambda pb: None)(pb)
    for t, c in wet(clip, torn(key)):
        if not hidden(pb, t):
            pb.at(t, c)
    pb.at(pb.len, fn('p2/end'))
    pb.write()


def wet(clip, n):
    """언월도의 두 끝이 물에 닿고 떨어지는 때의 물과 소리."""
    return floor_ticks(clip, 'tip', api2.SINK * n) + floor_ticks(clip, 'butt', api2.SINK * n, POUND)


def beats(pb):
    """들려주는 마디: 북소리와 가죽 위의 번개, 북채 소리와 북채의 불꽃. 카메라에서 북은 작아서 북채만으로는 언제 쳤는지 보이지 않는다. 치는 마디는 같은 걸음으로 와야 하고 고른 박은
    고르게 들려야 하므로, 난이도의 빠르기로 모은 몫(#mbQkN mb)을 박마다(api2.pulses) 똑같이 되돌린다. 틱의 두 번째 걸음(그때는 #mbQk 가 이미 1 이다)에서 되돌리면 그 틱의 몫은 벌써 더해진 뒤이므로 여기서 더한다."""
    n = torn(pb.key)
    for j, who in enumerate(api2.WHO[pb.key], 1):
        t = pb.ev(f'd{j}')
        p = sunk(spot(pb.clip, t, 'stick1' if who == api2.SKY else 'top', drum.TOP), n)
        pb.at(t, *((snd2('clack', p), fx('burst', p, False, r=CLACK)) if who == api2.SKY else (snd2('don', p, p=n + 1), fx2('beat', p, False))))
    fast = sum(api2.SPEEDS) // 2 + 1
    for t, (slow, quick_) in api2.pulses(pb.key):
        pb.at(t, f'scoreboard players set #mbQkN mb {slow}', f'execute if score #qk opt matches {fast}.. run scoreboard players set #mbQkN mb {quick_}' if quick_ != slow else '', *[f'{c}scoreboard players operation #mbQkN mb += #qk opt' for c in ('', 'execute if score #mbQk mb matches 1 run ')])


def strike(pb, W, i, h, t):
    """i 째 타 하나: 별, 휘두르는 소리, 판정, 지나온 자리, 번개, 결과."""
    key, clip, n, hits = pb.key, pb.clip, torn(pb.key), api2.HITS2[pb.key]
    last, big = i == len(hits), h.kind == 'top' or (h.shape, h.dims) == api2.WIDE
    at = lambda k: sunk(spot(clip, k, WEAPON[h.by], BLADE), n)      # noqa: E731
    star = CLIPS[clip][2].get(f's{i}')
    if star is not None:
        rare, place = api2.STARS.get(key) == 'first' and i > 1, at(api2.HANG.get((key, i), star))
        pb.at(star, [iff('#dtr', f'{AGAIN}..', c) if rare else c for c in (put(place, api.STAR), put(place, api.STAR_SND))])
    pb.before(t + 1, *([gate(f'if {fn(f"p/{key}/r/{i}")}', 'return 0')] if key in api2.DRUMS else [fn('core/ev')]))
    if h.by == 'b':
        y = bolt(pb, h, t)
    elif h.by == 'lr':
        y = clap(pb, h, t, at)
    else:
        x, y, z = sunk(crossing(clip, t, api2.D - 0.1, '' if h.by == 'g' else WEAPON[h.by]), n)
        lead = CUE_SWING if h.by == 'g' else CUE_HAND
        pb.at(t - lead, snd2('swing_h' if h.by != 'g' else 'swing_g_big' if big else 'swing_g', at(t - lead)))
        trail(pb, h.event)
        pb.at(t - 1, lay(key, h))
        pb.at(t, snd('zap_big' if last or big else 'zap', (x, y, z)), fx('arc', (x, max(min(y, ARC_TOP), y - ARC_DROP), z), False, r=ARC), fx2('gust') if h.by == 'g' and big else '')
    if h.mode == 'S':
        return
    y = min(1.6, max(0.6, y))
    met(pb, W, i, y, last, '' if h.by == 'b' else fn(f'fx/snd/p2/strike_{"g" if h.by == "g" else "h"}'))
    if key in api2.DRUMS:
        drum.result(W, key, i, t, y)
        return
    pb.before(t + 1, iff('#res', '1..3', fn(f'p/{key}/met/{i}')), iff('#res', 3, f'return run {fn(f"p2/opn/{key}")}') if last and pb.p.win == 'last' else '')


def bolt(pb, h, t):
    """벼락: 판정은 타격 앞 틱에 플레이어가 선 자리에 놓고, 하늘의 실은 그 앞에서 미리 내려와 판정을 놓는 틱까지 플레이어를 따라다닌다: 실이 멎은 자리가 벼락의 자리다."""
    him, mark = f'at {AVATAR} positioned ~ {CY} ~', f'at @e[type=minecraft:marker,tag={api.TAGS["pat"]}_{pb.key},scores={{mbHzT=..1}},limit=1]'       # 방금 놓은 것만: 앞 타의 판정도 몇 틱 더 남아 있다
    pb.at(t - api.CUE, gate(him, fn('fx/p2/thread')))
    pb.rng(t - api.CUE + 1, t - 1, gate(him, f'tp @e[type=minecraft:item_display,tag={api2.THREAD_TAG}] ~ ~ ~'))
    pb.at(t - 1, lay(pb.key, h, where=him))
    pb.at(t, gate(mark, api.fx('bolt')), gate(mark, api.snd('zap_big')))
    return 1.6


def clap(pb, h, t, at):
    """두 큰 손이 양옆에서 덮친다. 막을 수 없다: 보라 별과 두 손의 윤곽선."""
    wide, _ = h.dims
    v = pb.ev('v1')
    pb.at(v, fx('star_v', at(v), False), rig2('outline', c=PURPLE, t=SIGNS))
    pb.at(t - CUE_HAND, snd2('swing_h', at(t - CUE_HAND)))
    trail(pb, h.event)
    pb.at(t - 1, lay(pb.key, h, where=f'at @s rotated as @s rotated ~ 0 positioned ^{num(wide / 2)} ^ ^{num(api2.CLAP_AT)} positioned ~ {CY} ~ rotated ~90 ~'))
    l, r = at(t), sunk(spot(pb.clip, t, 'palm_r', (0.0, 1.5, api2.CLAP_AT)), torn(pb.key))
    mid = tuple((a + b) / 2 for a, b in zip(l, r))
    pb.at(t, fx2('clap', mid, False), snd2('clap', mid))
    return mid[1]


def x_spears(pb):
    for i in range(api2.SHOTS2['spears']['n']):
        pb.at(pb.ev(f'f{i + 1}'), fn(f'proj/spear/form/{i}'))
        pb.at(pb.ev(f't{i + 1}'), fn(f'proj/spear/throw/{i}'))


def x_rings(pb):
    for i, e in enumerate(api2.RINGS2['rings']['on'], 1):
        v = pb.ev(f'v{i}')
        pb.at(v, fx('star_v', sunk(spot(pb.clip, v, 'blade', BLADE)), False), rig2('outline_g', c=PURPLE, t=SIGNS))
        pb.at(pb.ev(e), fn('proj/ring/start'))


EXTRA = {'spears': x_spears, 'rings': x_rings}


# --------------------------------------------------------------------------------------------------------------- 맞음, 휘청임, 빈틈
def reactions(W):
    w, reel = W.w, api2.CLIPS2['p2_reel'][2]['back'] + api2.REST_OPEN2
    w('p2/hits', ['# 이 틱에 맞았다(@s = 몸, #hitn = 맞은 수): 살이 아니라 쇠의 소리가 난다. 깎인 양은 북으로, 스킬이면 휘청인다', sset('#hitn', 0),
                  *[f'execute at @s facing entity {AVATAR} feet rotated ~ 0 positioned ^ ^{num(METAL[1])} ^{num(METAL[2])} run {fn(x)}' for x in ('fx/p2/metal', 'fx/snd/p2/metal')],
                  fn('drum/chips'), iff('#skc', 1, fn('p2/skill'))])
    w('p2/skill', [
        '# 스킬에 맞았다(@s = 몸): 북의 마디가 아닌 패턴이나 쉬는 동안이면 끊기고 휘청인다(넘어지지는 않는다). 북의 마디는 그대로 이어지고, 빈틈과 휘청이는 동안에는 그것이 끝까지 간다', sset('#skc', 0),
        f'execute unless score #ph {OBJ} matches {FIGHT} run return 0', iff('#pat', drum.TIDS, 'return 0'), iff('#opn', '1..', 'return 0'), iff('#stg', '1..', iff('#ok', cid('p2_reel'), 'return 0')),
        iff('#pat', '1..', CANCEL), fn('p2/halt'), sset('#rec', reel), *tail('p2_reel'), play2('p2_reel'), snd2('reel')])
    for key, ln in api2.OPEN_LEN2.items():
        p = api2.PAT2[key]
        w(f'p2/opn/{key}', [
            f'# {p.name}의 빈틈 {ln}틱(@s = 몸, 타격 다음 틱): 튕긴 언월도를 되찾는 동안이다. #opn = 빈틈의 남은 틱', fn('core/pat/off'), f'kill @e[type=minecraft:marker,tag={api.TAGS["pat"]}]',
            sset('#opn', api2.ev(p.open, 'open') + ln), *tail(p.open), sset('#mv', REST_NEW), sset('#gv', 0), play2(p.open), snd('ring', (0.0, 1.4, 2.0))])
    clips = (*dict.fromkeys(p.open for p in api2.PATTERNS2 if p.open), 'p2_reel')
    for c in clips:
        t = CLIPS[c][2].get('open')
        x, y, z = sunk(spot(c, t, 'blade', BLADE)) if t else (0, 0, 0)
        out = [*wet(c, TORN), *([(t, fx('burst', (x, max(y, BURST_LOW), z), False, r=BURST))] if t else []), *([(api2.ev(c, 'click'), fn('drum/click'))] if c == 'p2_burst' else [])]
        w(f'p2/opn/k/{c}', [f'# {c} 의 소리와 물(@s = 몸, #ot = 클립의 틱)', *[iff('#ot', t, x) for t, x in sorted(out, key=lambda x: x[0])]])
    w('p2/opn/on', ['# 끝까지 보는 클립(tail)의 이번 틱(@s = 몸): 빈틈과, 그 뒤 클립의 나머지를 보는 쉼이 부른다', add('#ot'), *[iff('#ok', cid(c), fn(f'p2/opn/k/{c}')) for c in clips]])
    w('p2/opn/tick', ['# 빈틈의 한 틱(@s = 몸): 그녀는 아무것도 하지 않는다', fn('p2/opn/on'), add('#opn', -1), add('#stg', -1), iff('#opn', '..0', sset('#rec', api2.REST_OPEN2))])
