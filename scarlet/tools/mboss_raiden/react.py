"""맞고 막히고 끊겼을 때: 타격의 결과와 이어지는 음, 빈틈, 플레이어의 스킬(끊기 · 넉다운), 균형(그로기).

타격은 타격의 게임 틱에 판정되고(mboss/hz/all 은 모듈의 틱 뒤에 돈다) 그 결과는 다음 틱의 처음에 읽는다. 플레이어의 칼은 모듈보다 먼저 돌므로
on_hit 은 점수만 세우고, 할 일은 같은 틱의 core/fight 가 한다.
"""
from . import api, api2, api3
from .lib import OBJ, CY, CM, AVATAR, CID, CLIPS, IN_FIVE, REST_NEW, PH, rig3, either, sset, add, sop, fn, iff, ret, gate, fx, snd, spot, blade_at, have_track, contacts, landings, num, volt_ticks

STAGGER = api.CLIPS['stagger'][0]
FLY, RISE = api.CLIPS['kd_fly'][0], api.CLIPS['rise'][0]
KD = 94                                     # 넉다운: 넘어진 틱부터 다시 선 틱까지
KD_REFUSE, KD_AGAIN = 240, 2                # 일어난 뒤 다시 넘어지지 않는 틱, 누운 채 다시 맞아 시간을 처음부터 세는 수
KD_REST = 12                                # 일어선 뒤와 그로기 뒤에 쉬는 틱
KD_STEPS = 12                               # 날아가는 길(반 칸씩)
# 맞은 지 k 틱에 와 있는 자리(길의 천분율): 10틱까지 난다, 11틱에 등이 닿는다, 24틱까지 미끄러진다
KD_PATH = (0, 66, 132, 198, 264, 330, 396, 462, 528, 594, 660, 697, 733, 770, 806, 843, 876, 905, 930, 952, 969, 983, 992, 998, 1000)
LIE = KD - FLY                              # 다 떨어져 멈춘 때의 #kd
GROG = 100                                  # 그로기의 길이(balance 의 표가 정한다: #grg3 bal). 여기서는 넉다운에 겹쳤을 때만 쓴다
MULTI = 8                                   # 여러 번 맞히는 스킬의 번호(#id sk): 비틀거리는 클립을 타마다 다시 틀지 않는다
CANCEL = 'execute at @s run function rlk:player/sk/fx/cancel'
KNEE = 9                                    # 그로기의 첫 클립에서 무릎이 바닥에 닿는 틱
DODGED = 13                                 # 타격 이만큼 앞의 닷지까지를 그 타를 피한 것으로 친다
BURST, BURST_LOW = 9, 0.5                   # 튕겨 나간 날에서 갈라지는 번개의 반지름(10분의 1칸)과 가장 낮은 자리(칸): 바닥에 박힌 날에서는 물 위로 올라온다
FLUNG = {p.open for p in api.PATTERNS if p.open and p.win != 'dodge'}      # 막혀서 창이 튕겨 나가는 빈틈의 클립
STUCK = 0.25                                # 날의 끝이 한 틱에 이보다 빨리 내려와 바닥에 닿으면 박힌다. 느리면 끌린다
DRUM_TIDS = f'{api2.PAT2[api2.DRUMS[0]].tid}..{api2.PAT2[api2.DRUMS[-1]].tid}'      # 북의 마디의 번호
PROBE = 'rlk_rd_pr'
PROBE_M = f'@e[type=minecraft:marker,tag={PROBE},limit=1]'


def cid(clip):
    return CID[clip]


def tail(clip):
    """방금 튼 클립을 끝까지 본다: 걷지 않는 틱(#stg), 그동안의 소리와 물(core/opn/on, 2페이즈는 p2/opn/on)이 읽는 클립과 그 틱."""
    return [sset('#stg', CLIPS[clip][0]), sset('#ok', cid(clip)), sset('#ot', 0)]


def build(W):
    results(W)
    openings(W)
    skills(W)
    knockdown(W)
    balance(W)


# --------------------------------------------------------------------------------------------------------------- 타격의 결과
CLEAR_EV = [f'scoreboard players set {k} mb 0' for k in ('#mbHitEv', '#mbDodgeEv', '#mbDodgeOk')]


def results(W):
    w = W.w
    w('core/ev0', ['# 틀이 적어 둔 타격의 결과를 버린다', *CLEAR_EV])
    w('core/ev', [
        '# 앞 틱에 난 타격의 결과를 #res 로 읽는다: 0 맞음 · 1 · 2 막음 · 3 퍼펙트 패링 · 4 피함 · 5 퍼펙트 닷지, -1 닿지 않음 (@s = 몸)',
        sset('#res', -1), add('#n'),
        gate('if score #mbHitEv mb matches 1..', sset('#res', 0)),
        gate('if score #mbHitEv mb matches 1.. if score #parT tmp matches 1..2', sop('#res', '=', '#parT', 'tmp')),
        '# 넘어졌다가 일어나는 동안의 무적으로 지나간 타는 피한 것이 아니다(#res -1)',
        gate('if score #mbDodgeEv mb matches 1.. unless entity @a[tag=player,scores={dashInvT=1..}]', sset('#res', 4)),
        gate('if score #mbDodgeOk mb matches 1.. if score #pdg tmp matches 1', sset('#res', 5)),
        gate('if score #mbDodgeOk mb matches 1.. if score #parT tmp matches 3', sset('#res', 3)),
        *CLEAR_EV,
        f'# 보스의 타격은 퍼펙트 닷지로만 판정을 비켜 간다. 일찍 닷지해서 사거리를 벗어난 것({DODGED}틱 안)도 피한 것으로 친다',
        iff('#res', -1, fn('core/away')),
        ret('#res', '3', fn('core/note')),
        sset('#nt', 0)])
    w('core/away', [
        '# 타격이 닿지 않았다: 닷지로 벗어난 것이면 #res 4', sop('#t', '=', '#now', 'cb'),
        f'execute as @a[tag=player,limit=1] run {sop("#t", "-=", "@s", "dgAt")}', iff('#t', f'0..{DODGED}', sset('#res', 4))])
    w('core/note', [
        f'# 퍼펙트로 막았다: 한 패턴 안에서 이어질 때마다 다음 음을 낸다 ({len(api.NOTES)}음까지)',
        add('#pf'), add('#nt'), iff('#nt', f'{len(api.NOTES) + 1}..', sset('#nt', len(api.NOTES))),
        *[iff('#nt', i, gate(f'at {AVATAR}', api.snd(f'note/{i}'))) for i in range(1, len(api.NOTES) + 1)],
        '# 2페이즈: 북의 마디가 아닌 패턴의 퍼펙트는 지금 북을 조금 깎는다(p2/tick 이 이 틱에 센다)',
        iff('#ph', api2.PH2['p2'], f'execute unless score #pat {OBJ} matches {DRUM_TIDS} run {add("#chip", api2.CHIP["perfect"])}')])
    w('core/flinch', [
        '# 셋을 다 막아야 하는 패턴에서 마지막 타만 퍼펙트로 막혔다(@s = 몸): 움찔하고 쉰다', fn('core/pat/off'), fn('ai/rest_new'),
        *tail('flinch'), api.play('flinch')])


# --------------------------------------------------------------------------------------------------------------- 빈틈
FAR_HAND, NEAR_HAND = 0.3, 0.12             # 왼손이 자루에서 이만큼 떨어졌다가 이 안으로 돌아오면 다시 쥔 것이다(칸)
PALM = 0.16                                 # 손이 이보다 낮으면 바닥을 짚은 것이다
PUSHED = {'pass_open': (0.25, 0.2, 0.16, 0.13, 0.1, 0.06)}         # 막힌 자리에서 뒤로 밀리는 길(1틱부터, 칸/틱): 0.9칸
CREAK = {'drop_open': (17, 39)}             # 박힌 창을 잡아당기는 틱: 처음에는 안 빠지고 두 번째에 빠진다


def grabs(clip):
    """왼손이 놓쳤던 자루를 다시 쥐는 틱들. 자리 표가 없으면 []."""
    out, away = [], False
    for t in range(api.CLIPS[clip][0]) if have_track(clip) else ():
        a, b, p = (spot(clip, t, e) for e in ('butt', 'base', 'hand_l'))
        ab, ap = [y - x for x, y in zip(a, b)], [y - x for x, y in zip(a, p)]
        k = min(1.0, max(0.0, sum(x * y for x, y in zip(ab, ap)) / (sum(x * x for x in ab) or 1)))
        off = sum((y - k * x) ** 2 for x, y in zip(ab, ap)) ** 0.5
        if away and off <= NEAR_HAND:
            out.append(t)
        away = off > (NEAR_HAND if away else FAR_HAND)
    return out


def palms(clip):
    """손으로 바닥을 짚는 틱과 자리 [(틱, 자리)]. 바닥에 붙어 시작하는 것은 세지 않는다."""
    ys = {e: [spot(clip, t, e, (0, 1, 0)) for t in range(api.CLIPS[clip][0])] for e in ('hand_l', 'hand_r')}
    return [(t, p[t]) for p in ys.values() for t in range(1, len(p)) if p[t][1] <= PALM < p[t - 1][1]][:2]


def floor_ticks(clip, end, low=0.0, least=0.0):
    """창의 끝(tip 날 · butt 자루)이 바닥에 닿고 떨어지는 때의 물과 소리. 처음부터 닿아 있던 것이면 떨어지는 때만, 날이 두 번째로 닿을 때는 스치기만 한다. low = 자리 표보다 가라앉아 있는 높이, least = 이보다 느리게 닿으면(칸/틱) 넘긴다."""
    out = []
    for i, (t, v, off) in enumerate(contacts(clip, end, low)):
        hard = 'stamp' if end == 'butt' else 'stuck' if v >= STUCK and not i else ''
        if t > 2 and v >= least:
            p = spot(clip, t, end)
            out += [(t, fx(hard, p)), (t, snd(hard, p))] if hard else [(t, fx('foot', p, r=5)), (t, snd('scrape', p))]
        if off and end == 'tip':
            out += [(off, fx('foot', spot(clip, off, end), r=5)), (off, snd('pull', spot(clip, off, end)))]
    return out


def open_ticks(clip):
    """끝까지 보는 클립(빈틈 · 움찔 · 비틀거림 · 내려앉음)의 틱마다 나는 소리와 물, 날의 번개. 발을 디디고, 창의 두 끝이 바닥에 닿고, 손이 자루를 다시 쥐는 때는 자리 표에서 읽는다."""
    out = [(t, fx('foot', p, r=r)) for t, p, r in landings(clip)] + floor_ticks(clip, 'tip') + floor_ticks(clip, 'butt')
    out += [(t, snd('catch', spot(clip, t, 'hand_l'))) for t in grabs(clip)] + [(t, c) for t, p in palms(clip) for c in (fx('foot', p, r=5), snd('foot', p))]
    out += [(t, snd('creak', spot(clip, t, 'hand_r', (0.0, 1.0, 0.8)))) for t in CREAK.get(clip, ())] + [(t, c) for t, c in volt_ticks(clip).items() if t]
    if clip in FLUNG:
        t = api.ev(clip, 'open')
        x, y, z = blade_at(clip, t)
        out.append((t, fx('burst', (x, max(y, BURST_LOW), z), False, r=BURST)))
    push = PUSHED.get(clip, ())
    if push:
        out += [(1, snd('scrape')), (4, snd('scrape'))] + [(t, fx('scrape')) for t in range(1, len(push), 2)]
    return [*[iff('#ot', t, sset('#v', CM(v))) for t, v in enumerate(push, 1)], iff('#ot', f'1..{len(push)}', fn('core/go/from')) if push else '',
            *[iff('#ot', t, c) for t, c in sorted(out, key=lambda x: x[0])]]


def openings(W):
    w = W.w
    for key, p in api.PAT.items():
        if not p.open:
            continue
        want, first = api.OPEN_LEN[key], api.ev(p.open, 'open')
        for i, ln in enumerate(want if isinstance(want, tuple) else (want,)):
            w(f'core/opn/{key}{"_long" if i else ""}', [
                f'# {p.name}의 빈틈 {ln}틱(@s = 몸, 타격 다음 틱): 패턴과 이미 친 판정을 놓고 {p.open} 을 튼다. #opn = 빈틈의 남은 틱',
                fn('core/pat/off'), f'kill @e[type=minecraft:marker,tag={api.TAGS["pat"]}]', sset('#opn', first + ln), *tail(p.open), sset('#mv', REST_NEW), api.play(p.open),
                # 쇠가 부딪힌 자리의 불꽃과 번개는 패턴이 그린다. 날의 번개는 창이 튕겨 나간 틱에 거기서 갈라진다(open_ticks). 피한 창은 쇠에 닿지 않았다
                snd('ring', (0.0, 1.4, 1.2)) if p.open in FLUNG else ''])
    clips = [*dict.fromkeys(p.open for p in api.PATTERNS if p.open), 'flinch', 'stagger', 'arrive']
    for c in clips:
        w(f'core/opn/k/{c}', [f'# {c} 의 소리와 물(@s = 몸, #ot = 클립의 틱)', *open_ticks(c)])
    w('core/opn/on', ['# 끝까지 보는 클립(tail)의 이번 틱의 소리와 물(@s = 몸): 빈틈과, 그 뒤 클립의 나머지를 보는 쉼이 부른다', add('#ot'), *[iff('#ok', cid(c), fn(f'core/opn/k/{c}')) for c in clips]])
    w('core/opn/tick', [
        '# 빈틈의 한 틱(@s = 몸): 라이덴은 아무것도 하지 않는다. 끝나면 짧게 쉬거나 번개로 물러난다',
        fn('core/opn/on'), add('#opn', -1), add('#stg', -1), iff('#opn', '..0', fn('core/opn/end'))])
    w('core/opn/end', [
        '# 빈틈이 끝났다(@s = 몸). 클립의 나머지(#stg)는 쉬면서 마저 본다. 발목 쓸기의 빈틈에서는 물러나지 않는다', sset('#opn', 0), sset('#rec', api.REST_OPEN),
        *[iff('#last', api.TID[k], 'return 0') for k in api.FAMILY['ankle']], fn('ai/leave')])


# --------------------------------------------------------------------------------------------------------------- 스킬
def skills(W):
    w = W.w
    rest = STAGGER + api.REST_OPEN
    w('core/skc/hit', [
        '# 스킬에 맞았다(on_hit, @s = 몸): 끊기(#skc)와 넉다운(#skd)을 이 틱의 core/fight 에 맡긴다. 센 쪽이 남는다', sset('#skc', 1),
        f'execute if score #skDown tmp matches 1.. unless score #skd {OBJ} >= #skDown tmp run {sop("#skd", "=", "#skDown", "tmp")}'])
    wait = iff('#rec', f'..{rest - 1}', sset('#rec', rest))
    w('core/skc/go', [
        '# 이 틱에 스킬에 맞았다(@s = 몸): 도는 패턴을 끊고 비틀거린다. 넉다운시키는 스킬이면 넘어진다. 빈틈 중이면 빈틈이 그대로 간다',
        sop('#t5', '=', '#skd'), sset('#skc', 0), sset('#skd', 0),
        f'execute unless score #ph {OBJ} matches {PH["p1"]} run return 0',
        ret('#kd', '1..', fn('core/kd/again')),
        ret('#t5', '2..', fn('core/kd/start')),
        f'execute if score #t5 {OBJ} matches 1 unless score #kdRe {OBJ} matches 1.. run return run {fn("core/kd/start")}',
        iff('#opn', '1..', 'return 0'),
        f'execute if score #id sk matches {MULTI} if score #pat {OBJ} matches 0 if score #stg {OBJ} matches {STAGGER - 3}..{STAGGER} run return run {fn("core/skc/more")}',
        '# 쉬던 중이라도 끊는다: 막 사라지려던 참이거나 앞 패턴의 번개가 아직 달리고 있으면 그것도 여기서 끝난다', iff('#pat', '1..', CANCEL), fn('core/pat/cut'),
        sset('#nx', 0), sset('#mv', REST_NEW), wait, *tail('stagger'), api.play('stagger')])
    w('core/skc/more', ['# 여러 번 맞히는 스킬의 다음 타(@s = 몸): 클립은 그대로 두고 시계만 다시 센다', wait, sset('#stg', STAGGER)])


def knockdown(W):
    w = W.w
    w('core/kd/start', [
        f'# 넉다운(@s = 몸): 아바타 반대쪽으로 날아가 등으로 떨어진다. #kd = 다시 설 때까지 남은 틱({KD})',
        iff('#pat', '1..', CANCEL), fn('core/pat/cut'), sset('#opn', 0), sset('#nx', 0), sset('#rec', 0), sset('#stg', 0), sset('#kda', 0), sset('#kd', KD + 1),
        fn('core/kd/throw'), f'execute at @s positioned ~ {CY} ~ run function rlk:player/sk/fx/down'])
    w('core/kd/throw', [
        f'# 날아갈 길을 잰다(@s = 몸): 아바타와 몸을 잇는 선을 따라 아바타 반대쪽으로 {num(KD_STEPS / 2)}칸, 반 칸씩 재어 설 수 없는 자리의 앞에서 끝난다',
        *[f'execute store result score #kd{a}0 {OBJ} run data get entity @s Pos[{i}] 1000' for i, a in ((0, 'x'), (2, 'z'))],
        *[sop(f'#kd{a}1', '=', f'#kd{a}0') for a in 'xz'],
        f'kill @e[type=minecraft:marker,tag={PROBE}]',
        f'execute at {AVATAR} facing entity @s feet rotated ~ 0 positioned as @s positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:["{PROBE}","rlk_room","rlk_mb_aux"]}}',
        f'execute at {AVATAR} facing entity @s feet rotated ~ 0 positioned as @s run tp {PROBE_M} ~ {CY} ~ ~ 0',
        sset('#kds', 0), f'execute as {PROBE_M} at @s run {fn("core/kd/probe")}',
        *[f'execute if entity {PROBE_M} store result score #kd{a}1 {OBJ} run data get entity {PROBE_M} Pos[{i}] 1000' for i, a in ((0, 'x'), (2, 'z'))],
        f'kill @e[type=minecraft:marker,tag={PROBE}]', sset('#kdm', 1), *either('kd_fly')])
    w('core/kd/probe', [
        '# 길을 재는 표식이 반 칸 나간다(@s = 표식, 그 자리와 방향)',
        iff('#kds', f'{KD_STEPS}..', 'return 0'), 'execute positioned ^ ^ ^0.5 unless function rlk:mboss/mv/ok run return 0',
        'tp @s ^ ^ ^0.5', add('#kds'), f'execute at @s run {fn("core/kd/probe")}'])
    land = api.ev('kd_fly', 'land')
    back = (0.0, 0.2, -0.4)
    w('core/kd/path', [
        '# 날아가는 길의 한 틱(@s = 몸): 다음 틱에 와 있을 자리 = 처음 자리 + 길 x 천분율. 멈춘 틱이 끼어도 길은 같다',
        iff('#kdm', '..4', 'function rlk:mboss/mv/turn {max:45}'),
        sset('#t', 1000), *[iff('#kdm', k, sset('#t', v)) for k, v in enumerate(KD_PATH) if 0 < v < 1000],
        *[c for a, t in (('x', '#t2'), ('z', '#t3')) for c in (
            sop(t, '=', f'#kd{a}1'), sop(t, '-=', f'#kd{a}0'), sop(t, '*=', '#t'), sop(t, '/=', '#c1000'), sop(t, '+=', f'#kd{a}0'))],
        'execute at @s run function rlk:mboss/mv/glide {t:1}',
        *[f'scoreboard players operation @s mbMv{A}1 = {t} {OBJ}' for A, t in (('X', '#t2'), ('Z', '#t3'))],
        iff('#kdm', land + 1, fx('thud', back, r=13)), iff('#kdm', land + 1, snd('thud', back)),
        *[iff('#kdm', land + d, fx('foot', back, r=8)) for d in (4, 7)],
        add('#kdm'), iff('#kdm', f'{len(KD_PATH)}..', sset('#kdm', 0))])
    w('core/kd/tick', [
        f'# 넉다운의 한 틱(@s = 몸): 떨어짐 {FLY}틱, 누움, 남은 {RISE}틱에 일어남. 누워 있는 동안에도 맞는다',
        add('#kd', -1), iff('#kdm', '1..', fn('core/kd/path')),
        *[iff('#kd', n, c) for n, clip in ((LIE, 'down'), (RISE, 'rise')) for c in either(clip)], *[iff('#kd', RISE - t, fx('foot', p, r=r)) for t, p, r in landings('rise')],
        iff('#kd', '..0', fn('core/kd/end'))])
    w('core/kd/end', [
        '# 일어섰다(@s = 몸): 짧게 쉬고 다시 싸운다. 한동안은 넉다운에도 끊기기만 한다',
        sset('#kd', 0), sset('#kdm', 0), sset('#kdRe', KD_REFUSE), fn('core/ev0'), sset('#rec', KD_REST), sset('#stg', 0), sset('#mv', REST_NEW)])
    w('core/kd/again', [
        f'# 넉다운 중에 또 강제 넉다운에 맞았다(@s = 몸). 넘어지는 중이면 그대로, 누워 있으면 누운 시간을 처음부터({KD_AGAIN}번까지), 일어나는 중이면 다시 넘어진다',
        f'execute unless score #t5 {OBJ} matches 2.. run return 0', iff('#kd', f'{LIE + 1}..', 'return 0'), ret('#kd', f'..{RISE - 5}', fn('core/kd/start')),
        iff('#kd', f'..{RISE}', 'return 0'), iff('#kda', f'{KD_AGAIN}..', 'return 0'), add('#kda'), sset('#kd', LIE)])


# --------------------------------------------------------------------------------------------------------------- 균형
def balance(W):
    w = W.w
    gin, gout = api.CLIPS['grog_in'][0], api.CLIPS['grog_out'][0]
    w('bal_ok', [
        '# 지금 그로기가 시작되어도 되는가(@s = 몸): 1 · 3페이즈의 싸움에서만, 일어나는 중이 아닐 때. 3페이즈의 처음과 봉인이 풀린 뒤의 한 번은 끊기지 않는다',
        f'execute unless score #ph {OBJ} matches {PH["p1"]} unless score #ph {OBJ} matches {api3.PH3["p3"]} run return fail', iff('#rdy', '1..', 'return fail'),
        iff('#pat', api3.PAT3['seal'].tid, 'return fail'), 'execute if entity @s[tag=rlk_mb_inv] run return fail',
        iff('#kd', f'1..{RISE}', 'return fail'),
        '# 3페이즈에서 막아서 무너뜨렸으면 멎어 있는 동안은 기다린다: 물음은 한 번 거절되고(꼬리표 rlk_bal_pend), 세상이 다시 가는 첫 틱에 시작된다. 바로 시작하면 막은 팔과 소용돌이가 그 틱에 사라진다',
        iff('#ph', api3.PH3['p3'], iff('#skc', 0, 'execute unless entity @s[tag=rlk_bal_pend] run return fail')), 'return 1'])
    w('bal_on', [
        '# 균형이 무너졌다(@s = 몸): 패턴도 빈틈도 끊고 무릎을 꿇는다. 넘어지는 중이면 누운 채로 이어 간다. 넉다운시키는 타가 무너뜨렸으면 넘어진다',
        sop('#t5', '=', '#skd'), sset('#skc', 0), sset('#skd', 0), fn('core/pat/cut'), *[sset(k, 0) for k in ('#opn', '#stg', '#nx', '#rec')],
        f'execute if score #kd {OBJ} matches ..0 if score #t5 {OBJ} matches 1.. run {fn("core/kd/floor")}',
        f'execute if score #kd {OBJ} matches 1.. run return 0', *either('grog_in')])
    w('core/kd/floor', ['# 넉다운시키는 타가 균형을 무너뜨렸다(@s = 몸): 날아가 누운 채로 그로기를 보낸다', sset('#kd', KD), fn('core/kd/throw'), f'scoreboard players set @s grgT {GROG + FLY - gin}'])
    now = lambda cond, clip: [gate(cond, c) for c in either(clip)]      # noqa: E731
    ram, knee = next((t for t, _v, _off in contacts('grog_in', 'butt') if t), KNEE), spot('grog_in', KNEE, 'chest', (0.0, 0.0, 0.0))
    stick = spot('grog_in', ram, 'butt', (0.0, 0.0, 0.5))
    wet = [(GROG - t, c) for t, c in ((ram, fx('stamp', stick)), (ram, snd('stamp', stick)), (KNEE, fx('thud', knee, r=6)), (KNEE, snd('thud', knee)))]
    wet += [(n - t, fx('foot', p, r=r)) for n, c in ((GROG, 'grog_in'), (gout, 'grog_out')) for t, p, r in landings(c)]
    wet3 = [(GROG - t, c) for t, c in ((KNEE, fx('thud', (0.0, 0.0, 0.3), r=6)), (KNEE, snd('thud', (0.0, 0.0, 0.3))))] + [
        (n - t, c) for n, clip in ((GROG, 'p3_grog_in'), (gout, 'p3_grog_out')) for end in ('tip', 'butt') for t, c in floor_ticks(clip, end)]
    w('bal_tick', [
        '# 그로기의 한 틱(@s = 몸, grgT = 남은 틱)',
        add('#clk'), '# 1페이즈의 끝은 바닥에 닿으면 바로 온다. 3페이즈의 35 % 와 10 % 는 그로기가 끝난 뒤에 본다(p3/tick)', iff('#ph', PH['p1'], 'execute if score #mbFloorHit mb matches 1 run return run ' + fn('core/yield/grog')),
        fn('core/ev0'), sset('#skc', 0), sset('#skd', 0),
        iff('#kdm', '1..', fn('core/kd/path')), *now(f'if score #kd {OBJ} matches {LIE}', 'down'), iff('#kd', f'{LIE}..', add('#kd', -1)),
        *now(f'if score #kd {OBJ} matches ..0 if score @s grgT matches {gout + 1}..{GROG - gin} unless score @s {api.RIG_OBJ}C matches {cid("grog")} unless score @s {api.RIG_OBJ}C matches {cid("p3_grog")}', 'grog'),
        *now(f'if score @s grgT matches {gout} if score #kd {OBJ} matches ..0', 'grog_out'), *now(f'if score @s grgT matches {gout} if score #kd {OBJ} matches 1..', 'rise'),
        '# 자루로 짚고 무릎이 꺾이고 다시 일어서는 물과 소리',
        *[gate(f'if score @s grgT matches {n} if score #kd {OBJ} matches ..0 {on} {IN_FIVE}', c) for on, rows in (('unless', wet), ('if', wet3)) for n, c in rows],
        iff('#sld', 1, fn('ally/with')), gate(f'unless {IN_FIVE}', api.rig('tick')), gate(f'if {IN_FIVE}', rig3('tick'))])
    w('bal_off', [
        '# 그로기가 끝났다(@s = 몸): 짧게 쉬고 다시 싸운다', fn('core/ev0'), iff('#kd', '1..', sset('#kdRe', KD_REFUSE)),
        *[sset(k, 0) for k in ('#kd', '#kdm', '#skc', '#skd', '#stg')], sset('#rec', KD_REST), sset('#mv', REST_NEW)])
