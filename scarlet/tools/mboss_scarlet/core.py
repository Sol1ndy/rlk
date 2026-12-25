"""Core of the 홍련 (Scarlet) module on the new combat (hr_design §1; lane H1): the hooks + test/help, init (objective
hr), the phase machine intro (CS0) -> P1 -> CS1 -> lead60 -> G1 (a8) -> (gauge 0) repel -> P2 | (fail) fail-60 -> P2
-> (5 %) lead5 -> G2 (a13) -> (gauge 0) last -> the kill -> death (the ending + its tail; no coda) | (fail) the instant
death -> (revive) lead_re -> G2 again; the floors, the invulnerable windows, the repel's HP steps (#sq_sig), the 5-segment
gauge (charge, the forced rings -> ult, the under bar), the balance adapter (bal_ok / bal_on / bal_tick / bal_off: the groggy
= grog_in -> down -> kipup; #mbBalOff through the lead-ins and the gauntlets), the perfect-parry flinch, the decor props,
pause / resume / reload / cleanup (hr_design §1.5, §3.6), the kit wiring, the tests (a cutscene is skipped by its own sequence, seq.py);
the stand-ins while another lane's files are missing: rig_stub/**, the sequences core/sq/** (lane H2) and the gauntlets
core/gs/**.

#ph = api.PH. #pat = a running pattern (s3lib.TID), else 0. #sqn = the running sequence (s3lib.SEQ_ID) on the clock #sq (0
at its start, + 1 before each tick); #sqdone 1 ends it. #gk = the gauntlet of the current chain (1 G1 / 2 G2; repel or last
and lead_re {g} follow it), #gres its judge (1 deflect / 2 fail), #grs what resume does after a pause (1 lead_re {g}, 2 the
revive wait, 3 the judged deflect goes on to the repel, 4 the judged G1 fail goes on to P2, 5 a lethal fail pending, 6 CS1 ->
its end state, 7 the repel -> its end state, 8 a lead-in again from 0, 9 CS0 -> its end state). #fl the reserved floor step
(1 CS1, 2 lead5). #inv the core's invulnerable window (rlk_mb_inv = #inv or the ghost tag or A6 ticks 0-4: core/inv).
#gau the gauge (tenths of a segment). #pp a perfect parry seen this tick, #ppf the flinch it started, #ultq ult follows the
running rings, #hpp her hits that landed since the last tick. #skc #skd #sks #skf #kd #kdRe #kda 플레이어의 스킬에 대한 반응: 끊기 ·
비틀거림 · 넉다운 · 실드 게이지(skill_files; 스킬의 코어가 세우는 점수와 약속은 on_hit).
"""
import math

import help_lib as H

from . import api
from . import s3lib as S
from .s3lib import sset, sop, fn, part, placed
from . import blade as B
from . import body as BR

L, K = api.L, api.K
OBJ = api.OBJ
NS = api.NS
CY = api.CY
PH = api.PH
TID = S.TID
GAUNT = api.GAUNTLETS
SEQ_FIGHT = ('cs1', 'lead60', 'repel', 'lead5', 'lead_re', 'last')     # sequences of the fight state (#mbSt 1)
INTRO_LEN = api.SEQ_LEN['intro']
TAGS_ALL = sorted(set(api.TAGS.values()))        # I1 (s3-5): S3's extra tags are in api.TAGS now


class Ctx:
    """What the build knows: the present patterns (S3's P1 + S4's), the S4 files written, the services (S2b's)."""

    def __init__(self, pats, w4, services):
        self.pats = {p.key: p for p in pats}
        self.present = sorted(self.pats, key=lambda k: TID[k])
        self.w4 = w4
        self.services = {s.name: s for s in services}

    def written(self, W, rel):
        return (api.L.FN / f'{api.ROOT}/{rel}.mcfunction').resolve() in W.out.written

    def pat_file(self, W3, key, rel):
        W = self.w4 if key in api.P2 else W3
        return self.written(W, f'p/{key}/{rel}')


def at_body(cmd):
    return f'execute as {S.BODY} at @s run {cmd}'


def seq(ctx, name, part_, args=None):
    """S2b's seq/<name>/<part> or the core stand-in core/sq/<name>/<part> (args: the macro args of start)."""
    base = f'seq/{name}/{part_}' if name in ctx.services else f'core/sq/{name}/{part_}'
    if args:
        return fn(base) + ' {' + ','.join(f'{k}:{v}' for k, v in args.items()) + '}'
    return fn(base)


def gcall(ctx, g, part_):
    """S4's gauntlet p/<g>/<part> or the core stand-in core/gs/<g>/<part>."""
    return fn(f'p/{g}/{part_}' if g in ctx.pats else f'core/gs/{g}/{part_}')


def yaw_to(a, b):
    """The Minecraft yaw that looks from point a to point b (x, z)."""
    return round(math.degrees(math.atan2(-(b[0] - a[0]), b[2] - a[2])) % 360, 2)


def look_req(look):
    """The look request line (api.arena_look: '' until S1K's theme exists)."""
    return [x for x in (api.arena_look(look),) if x]


def warn(on):
    """The warning banner on / off ([] while api.WARN_TEXT is empty: there is none)."""
    return S.hud('warn', on=int(on))


def warn_flag(lethal):
    """#warn hr = the running gauntlet's fail is lethal; only the banner reads it."""
    return [sset('#warn', int(lethal))] if api.WARN_TEXT else []


def her_title():
    """Her names on the boss bar ([] while the registry has none)."""
    return [x for x in (L.title(*api.TITLE),) if x]


def seat_gone():
    """The seat stone goes (V2, HR-52): re-looked `bare` first, so its bottle / cup (the kit's staying items) go with it in the
    same tick; the kit itself only checks for them every 10 t (they left its per-tick prop chain)."""
    tg = api.TAGS['deco_seat_rock']
    bare = K.prop('seat_rock', look='bare')
    return ([f'execute as @e[type=minecraft:item_display,tag={tg}] run {bare}'] if bare else []) + [f'kill @e[tag={tg}]']


def seq_hold(grs):
    """After the restarts of a paused / reloaded gauntlet (#grs 1 lead_stand, 3 repel; 2 = the revive stance, no sequence).
    I1 (s3-10): a sequence (re)started outside the module tick (resume runs before it in the same game tick, /reload before
    the next one) gets its clock held one tick (#sq -1): that module tick shows clip tick 0 at #sq 0 (the sequence contract:
    #sq = the shown clip tick) instead of running the start and its tick 1 before the first rig/tick. The /reload restarts
    of CS1 / SQ1 / the lead-ins hold it the same way (core/re/*)."""
    return [f'execute if score {grs} {OBJ} matches {v} run {sset("#sq", -1)}' for v in (1, 3)]


# F1 (HR-01 / HR-07, lead decisions 11-05): what a paused / reloaded gauntlet goes on with besides the restart (#grs 1) and
# the two judged windows (#grs 2 / 3): #grs 4 = the A8 fail was judged (ULT60_LETHAL false; its 500 per-mille hit landed)
# -> P2 at once; #grs 5 = a lethal gauntlet (A13 with ULT5_LETHAL, A8 with ULT60_LETHAL) was paused after its last
# counting cut's pip window closed (strike + 1) with pips left -> the fail stays pending and lands as soon as the player is
# back and alive (core/g/fail_now: the fatal -> the revive path); before that strike the restart rule (PLAN §3.8 / §5.6).
LETHAL = {g: bool(api.ULT60_LETHAL if g == 'a8' else api.ULT5_LETHAL) for g in GAUNT}
PEND_T = {g: max(c[2] for _t, _s, _cl, c in api.SCRIPTS[g] if c) + 3 for g in GAUNT}   # the last cut's segment window is over
PLAYER_BACK = 'if entity @a[tag=player,limit=1] unless entity @a[tag=player,scores={dead=1}]'


def grs_go(reload=False):
    """The resume / reload lines of #grs 4 and 5 (a reload applies the pending fail only when the player is back and
    alive; else #grs 5 waits for the framework's resume)."""
    out = []
    if not api.ULT60_LETHAL:
        out.append(f'execute if score #grs {OBJ} matches 4 run {fn("core/p2/from_fail")}')
    if any(LETHAL.values()):
        out.append(f'execute if score #grs {OBJ} matches 5 {PLAYER_BACK + " " if reload else ""}run {fn("core/g/fail_now")}')
    return out


def build(W, ctx):
    w = W.w
    present = ctx.present
    # ---------------------------------------------------------------------------------------------- init / vars
    w('init', ['# The module objective + constants (spawn, reload; idempotent). Removed by uninstall.',
               f'scoreboard objectives add {OBJ} dummy']
      + [sset(f'#c{c}', c) for c in S.CONSTS] + [sset('#cn1', -1), sset('#cn1000', -1000)])
    consts = {f'#c{c}' for c in S.CONSTS} | {'#cn1', '#cn1000'}
    w('core/vars', ['# Every core fake player to its fight-start value (spawn).']
      + [sset(k, 0) for k in S.FP if k not in consts] + [sset('#hud', 1), sset('#mx_rep', 0)])
    # ---------------------------------------------------------------------------------------------- spawn / setup
    seat = api.SEAT_POS
    yaw_moon = yaw_to(seat, api.MOON_POS)
    w('spawn', [
        '# Hook spawn (@s = the arena marker at C of hr_field, rotated as it). The body (mboss/body: husk scale 1.0, click',
        f'# shield 1.2 x 2.4, miniboss economy, rlk_mb_inv in the intro) sits on her rock {api.xyz(seat)}',
        '# facing the moon, her back to the player arriving at start (PLAN §3.1).',
        '# F2 round 1 (V2R-02): the boss bars off from her spawn on (fight_vars has just cleared #mbBarOff; with the',
        '# framework\'s start_go show guarded by it, CS0 never shows a bar; core/intro/begin repeats it, intro/done ends it).',
        f'execute positioned {api.xyz(seat)} rotated {L.num(yaw_moon)} 0 run function rlk:mboss/body',
        at_body(fn('core/setup')), api.bars(0)])
    w('core/setup', ['# @s = the new body: module state, the floors, the rig (normal form, P1 look, the blade off), the decor props;',
                     '# she draws her own unparriable flashes (yellow / purple / blue): the framework\'s glint is off for the whole fight',
                     '# (#mbNpOwn mb 1; the cleanup hook clears it).',
                     # round X (body.py): her body keeps the body rule on the player's side too (view/body_rule, player/dodge/body)
                     f'scoreboard players set {api.NP_OWN[0]} {api.NP_OWN[1]} 1', f'tag @s add {api.BODY_TAG}', fn('init'), fn('core/vars'), fn('core/floors'), api.rig('init'), api.rig('spawn'), fn('core/looks'),
                     fn('core/deco'), 'data modify storage rlk:mboss sub set value []'])
    w('core/looks', ['# The rig looks the module owns (form, phase, blade, state) for the current phase (@s = body; reload, tests).',
                     api.rig('look/form/normal'),
                     f'execute if score #ph {OBJ} matches ..{PH["p1"]} run {api.rig("look/phase/p1")}',
                     f'execute if score #ph {OBJ} matches {PH["cs1"]}.. run {api.rig("look/phase/p2")}',
                     api.rig('look/blade/off'),
                     # round V (lane VB): while she is fought the blade wears its bright edge (look `edge`: read from every
                     # side at the fight camera's distance); the cutscenes keep `off`
                     f'execute if score #ph {OBJ} matches {PH["p1"]} run {api.rig("look/blade/edge")}',
                     f'execute if score #ph {OBJ} matches {PH["lead60"]}..{PH["a8"]} run {api.rig("look/blade/edge")}',
                     f'execute if score #ph {OBJ} matches {PH["p2"]}..{PH["a13"]} run {api.rig("look/blade/edge")}',
                     api.rig('state/normal')])
    w('core/floors', [f'# The HP floors (absolute) from her max HP (@s = body): #fl60 = {api.FLOOR_P1} per mille, #fl5 = {api.FLOOR_ULT}.']
      + S.pm_of('#fl60', '@s', 'mhpM', api.FLOOR_P1) + S.pm_of('#fl5', '@s', 'mhpM', api.FLOOR_ULT))
    deco(W)
    # ---------------------------------------------------------------------------------------------- the intro
    w('intro_tick', [
        f'# Hook intro_tick (@s = body, #mbT 1..; rlk_mb_inv): the intro (seq/intro or the stand-in, {INTRO_LEN} t) on #sq,',
        '# the look requests; the fight at its end (#sqdone) or at the framework cap.',
        f'execute if score #mbT mb matches 1 run {fn("core/intro/begin")}',
        f'execute unless score #mbT mb matches 1 run scoreboard players add #sq {OBJ} 1',
        S.gate('unless score #mbT mb matches 1', seq(ctx, 'intro', 'tick')),
        f'execute if score #sq_sig {OBJ} matches 1.. run {sset("#sq_sig", 0)}',
        f'execute if score #sqdone {OBJ} matches 1 run {fn("core/intro/done")}',
        f'execute if score #sq {OBJ} matches {INTRO_LEN + 2}.. run {fn("core/intro/done")}',
        fn('core/look'), api.rig('tick')])
    w('core/intro/begin', ['# Intro tick 0 (@s = body). F2 (HR-29): the boss bars off for CS0 (the original shows no HUD until control;',
                           '# core/intro/done brings them back).', sset('#ph', PH['intro']), sset('#sq', 0), sset('#sqdone', 0),
                           sset('#sq_sig', 0), sset('#sqn', S.SEQ_ID['intro']), sset('#inv', 1), api.bars(0),
                           seq(ctx, 'intro', 'start')])
    w('core/intro/done', [
        '# The intro is over (its end, the framework cap, a reload or a test; @s = body): the fight state, P1 with the 60 % floor,',
        '# music 1 (the end state of the full intro), the boss bars back (F2, HR-29: they fill over the first 1.5 s of the',
        '# fight, the bars hook).',
        'function rlk:mboss/intro_end',
        f'execute unless score #ph {OBJ} matches {PH["intro"]} run return 0',
        api.bars(1),
        sset('#ph', PH['p1']), sset('#sqn', 0), sset('#sq', 0), sset('#sqdone', 0), sset('#pat', 0), sset('#inv', 0),
        sset('#rp', 0), *her_title(), api.music_to(1), fn('core/floors'),
        f'scoreboard players operation #mbFloor mb = #fl60 {OBJ}',
        *seat_gone(),
        fn('core/ev0'), fn('ai/phase'), fn('core/looks'), fn('ai/rec_start'), sset('#rec', 20)])
    w('core/intro/reload', ['# /reload during the intro: straight to the end of E12 (standing, the sword drawn, the rock gone,',
                            '# music 1).',
                            seq(ctx, 'intro', 'cancel'), fn('core/intro/done')])
    gauge_files(W)
    # ---------------------------------------------------------------------------------------------- the fight tick
    w('tick', ['# Hook tick (@s = body, at it, fight state #mbSt 1): the phase machine, then the rig tick (the shown clip tick ==',
               '# the pattern / sequence clock).',
               f'execute if score #ph {OBJ} matches {PH["intro"]} run {fn("core/intro/done")}',
               fn('core/fight'), api.rig('tick'),
               # round W (lane WB): the blade's trail cards that ride her model, to it (blade.RIDE_CMD: the rig's root part); 12-22f:
               # the new ones glide with it from now on (blade.SEAT_CMD)
               B.RIDE_CMD, B.SEAT_CMD])
    amb1, amb2 = K.p('ambient_p1'), K.p('ambient_p2')
    w('core/fight', [
        '# One fight tick (@s = body): the module clock, the look requests, the floor, the state of the phase, the arena ambience,',
        '# invulnerability.',
        f'scoreboard players add #clk {OBJ} 1',
        fn('core/look'),
        f'execute if score #mbFloorHit mb matches 1 run {fn("core/floor_hit")}',
        f'execute if score #mbFloor mb matches 1.. if score @s mhpC <= #mbFloor mb run {fn("core/floor_hit")}',
        # 이 틱에 들어온 스킬(on_hit 은 점수만 세운다). 바닥에 닿았는지 본 뒤여야 넉다운을 거를 수 있고, 상태 틱보다 앞이어야 이 틱의 타격이 나가지
        # 않는다. 실드의 조각은 끊기가 카드를 치운 뒤에 낸다
        f'execute if score #kdRe {OBJ} matches 1.. run scoreboard players remove #kdRe {OBJ} 1',
        f'execute if score #skf {OBJ} matches 1.. run scoreboard players remove #skf {OBJ} 1',
        f'execute if score #skc {OBJ} matches 1 run {fn("core/skc/go")}',
        f'execute if score #sks {OBJ} matches 1.. run {fn("shield/break")}',
        fn('core/state'),
        # round X (x_brief rulings 1-2, body.py): the body rule after every move of this fight tick (P1 / P2 / the gauntlets)
        ] + [f'execute if score #ph {OBJ} matches {PH[k]} at @s run {fn("core/body")}' for k in ('p1', 'a8', 'p2', 'a13')]
      + ([fn('core/amb')] if amb1 and amb2 else [])
      + [f'execute if score #mbSt mb matches 1 run {fn("core/inv")}'])
    if amb1 and amb2:
        # I1b (request s1k-2; PLAN §6.3 / §6.4): the kit's arena ambience at each player on the module clock
        w('core/amb', [
            f'# The arena ambience (@s = body; PLAN §6.3 / §6.4): ambient_p1 every {AMB_EVERY[0]} t at each player in P1, ambient_p2',
            f'# every {AMB_EVERY[1]} t in P2 and the gauntlets; none in a sequence (it stages its own effects).',
            f'scoreboard players operation #t {OBJ} = #clk {OBJ}',
            f'execute if score #ph {OBJ} matches {PH["p1"]} run return run {fn("core/amb1")}',
            f'execute if score #ph {OBJ} matches {PH["a8"]}..{PH["a13"]} unless score #ph {OBJ} matches {PH["cs2"]} '
            f'unless score #ph {OBJ} matches {PH["lead"]} run {fn("core/amb2")}'])
        w('core/amb1', [f'# ambient_p1 at each player every {AMB_EVERY[0]} t of the module clock (#t = #clk).',
                        f'scoreboard players operation #t {OBJ} %= #c{AMB_EVERY[0]} {OBJ}',
                        f'execute if score #t {OBJ} matches 0 at @a[tag=player] rotated ~ 0 run {amb1}'])
        w('core/amb2', [f'# ambient_p2 at each player every {AMB_EVERY[1]} t of the module clock (#t = #clk).',
                        f'scoreboard players set #t2 {OBJ} {AMB_EVERY[1]}',
                        f'scoreboard players operation #t {OBJ} %= #t2 {OBJ}',
                        f'execute if score #t {OBJ} matches 0 at @a[tag=player] rotated ~ 0 run {amb2}'])
    w('core/state', [
        '# The state of the phase (@s = body).',
        f'execute if score #rp {OBJ} matches 1 run return run {fn("core/replay/tick")}',
        f'execute if score #kd {OBJ} matches 1.. run return run {fn("core/kd/tick")}',
        f'execute if score #ph {OBJ} matches {PH["p1"]} run return run {fn("core/fp")}',
        f'execute if score #ph {OBJ} matches {PH["p2"]} run return run {fn("core/fp")}',
        f'execute if score #ph {OBJ} matches {PH["a8"]} run return run {fn("core/g/tick")}',
        f'execute if score #ph {OBJ} matches {PH["a13"]} run return run {fn("core/g/tick")}',
        f'execute if score #rvw {OBJ} matches 1.. run return run {fn("core/revive/tick")}',
        f'execute if score #sqn {OBJ} matches 1.. run return run {fn("core/seq/tick")}'])
    w('core/inv', [
        '# rlk_mb_inv of the body (@s = body, after the state): the core window (#inv: CS1 -> the end of the repel / the G1',
        '# fail, lead5 -> the ending, the intro replay), the ghost form (rlk_hr_ghost), A6 ticks 0-4; else hittable (the',
        '# balance groggy and its kip-up too).',
        f'execute if score #inv {OBJ} matches 1.. run return run tag @s add rlk_mb_inv',
        f'execute if entity @s[tag={api.TAGS["ghost"]}] run return run tag @s add rlk_mb_inv',
        f'execute if score #pat {OBJ} matches {TID["a6"]} if score #pt {OBJ} matches {api.A6_TRIGGER["inv"][0]}..{api.A6_TRIGGER["inv"][1]} '
        f'run return run tag @s add rlk_mb_inv',
        'tag @s remove rlk_mb_inv'])
    w('core/floor_hit', [
        '# A hit reached the floor (#mbFloorHit, framework) or her HP sits on it (@s = body): the step is reserved for the next',
        '# decision (#fl 1 CS1 in P1, 2 lead5 in P2); a running pattern finishes first, a groggy is cut to its kip-up (bal_tick).',
        'scoreboard players set #mbFloorHit mb 0',
        f'execute unless score #fl {OBJ} matches 0 run return 0',
        f'execute if score #ph {OBJ} matches {PH["p1"]} run return run {sset("#fl", 1)}',
        f'execute if score #ph {OBJ} matches {PH["p2"]} run {sset("#fl", 2)}'])
    # ---------------------------------------------------------------------------------------------- P1 / P2
    w('core/fp', [
        '# A fight-phase tick (P1 / P2; @s = body): the phase clock, AI samples, the triggers (A6, the counter, the flinch), then',
        '# the running pattern or the recovery. F1 (HR-04): while a floor step is reserved (#fl) neither trigger starts a move',
        '# (CS1 / the A13 lead-in come at the next decision; ai/phase drops the flags at the next fight phase).',
        fn('core/ev'),
        f'scoreboard players add #ai_pht {OBJ} 1',
        f'scoreboard players operation #t {OBJ} = #clk {OBJ}',
        f'scoreboard players operation #t {OBJ} %= #c5 {OBJ}',
        f'execute if score #t {OBJ} matches 0 run {fn("ai/sample")}',
        f'execute if score #a6q {OBJ} matches 1 if score #fl {OBJ} matches 0 if function {NS}ai/a6 run return 0',
        f'execute if score #ctr {OBJ} matches 1 if score #pat {OBJ} matches 0 if score #fl {OBJ} matches 0 if function {NS}ai/counter run return 0',
        f'execute if score #flq {OBJ} matches 1 run {fn("core/flinch")}',
        f'execute if score #pat {OBJ} matches 1.. run return run {fn("core/pat_tick")}',
        f'execute if score #lock {OBJ} matches 1 run return 0',
        fn('ai/recover')])
    w('core/flinch', [f'# Every {api.COUNTER_TRIGGER["flinch_every"]}th hit taken in recovery: the flinch clip (6 t, no step).',
                      sset('#flq', 0), f'execute unless score #pat {OBJ} matches 0 run return 0', sset('#ai_fl', 6),
                      api.play('flinch')])
    w('core/hit_rec', [
        f'# A player hit on her while she recovers / idles (on_hit; scores only): the last 4 hit times (#h1..#h4); {api.COUNTER_TRIGGER["hits"]}',
        f'# in {api.COUNTER_TRIGGER["window"]} t -> the counter trigger (#ctr, resolved by the next fight tick); every {api.COUNTER_TRIGGER["flinch_every"]}th -> the flinch.',
        f'scoreboard players operation #h4 {OBJ} = #h3 {OBJ}', f'scoreboard players operation #h3 {OBJ} = #h2 {OBJ}',
        f'scoreboard players operation #h2 {OBJ} = #h1 {OBJ}', f'scoreboard players operation #h1 {OBJ} = #clk {OBJ}',
        f'scoreboard players add #hits {OBJ} 1',
        f'scoreboard players operation #t5 {OBJ} = #hits {OBJ}',
        f'scoreboard players set #t4 {OBJ} {api.COUNTER_TRIGGER["flinch_every"]}',
        f'scoreboard players operation #t5 {OBJ} %= #t4 {OBJ}',
        f'execute if score #t5 {OBJ} matches 0 run {sset("#flq", 1)}',
        f'execute if score #hits {OBJ} matches ..{api.COUNTER_TRIGGER["hits"] - 1} run return 0',
        f'scoreboard players operation #t5 {OBJ} = #clk {OBJ}',
        f'scoreboard players operation #t5 {OBJ} -= #h4 {OBJ}',
        f'execute if score #t5 {OBJ} matches ..{api.COUNTER_TRIGGER["window"]} run {sset("#ctr", 1)}'])
    pattern_files(W, ctx)
    skill_files(W)
    phase_files(W, ctx)
    seq_runner(W, ctx)
    look_files(W)
    helper_files(W)
    hooks(W, ctx)
    tests(W, ctx)
    stand_in_seqs(W, ctx)
    stand_in_gauntlets(W, ctx)
    if not api.rig_real():
        rig_stub(W)


# ================================================================================================== decor props
# I1b (request s1k-2): the arena ambience period in P1 / in P2, the down window and the gauntlets (PLAN §6.3 / §6.4)
AMB_EVERY = (10, 6)
assert AMB_EVERY[0] in S.CONSTS
# I1b: the decor props' looks per arena look (PLAN §6.3 / §6.4 / §6.5 "kit props"; core/look/go re-looks them with the job)
DECO_LOOK = {'moon': 'bud', 'crimson': 'bloom', 'dark': 'bloom'}


def deco(W):
    """core/deco (spawn): the decor props of api.deco() through the kit (fx/prop/*), each an item_display summoned at its
    point, then rotated, then given its look; tag rlk_hr_deco + rlk_hr_deco_<name>. core/deco_re (reload): the lotus
    again in the look of the phase (the seat rock only belongs to the intro). Without the kit no prop.
    I1b verification round 2 (m1): the seat rock is summoned at exactly api.SEAT_POS (api.xyz), the point her body spawns on
    and the intro finds it at; the lotus keeps its old form (the lotus points are never whole)."""
    d = api.deco()
    tg = api.TAGS['deco']

    def one(name, pt, yaw, look, exact=False):
        cmd = K.prop(name, look=look)
        if not cmd:
            return []
        t = f'rlk_hr_deco_{name}'
        at = api.xyz(pt) if exact else f'{L.num(pt[0])} {L.num(pt[1])} {L.num(pt[2])}'
        return [f'summon minecraft:item_display {at} {{Tags:{S.tags_nbt(tg, t, "rlk_hr_dnew")}}}',
                f'execute as @e[type=minecraft:item_display,tag=rlk_hr_dnew] at @s run tp @s ~ ~ ~ {L.num(yaw)} 0',
                f'execute as @e[type=minecraft:item_display,tag=rlk_hr_dnew] run {cmd}',
                'tag @e[type=minecraft:item_display,tag=rlk_hr_dnew] remove rlk_hr_dnew']

    lotus = []
    for i, p in enumerate(d['lotus']):
        lotus += one('lotus', p, (i * 47) % 360, 'bud')
    seat = d['seat_rock']
    seat_l = one('seat_rock', seat, yaw_to(seat, api.MOON_POS), 'bottle', exact=True)
    kill = [f'kill @e[type=minecraft:item_display,tag={tg}]']
    W.w('core/deco', ['# The decor props at spawn (PLAN §6.7): 8 lotus buds, the seat rock (bottle); the reeds the last fight cut stand again.']
        + kill + lotus + seat_l + ['function rlk:field/reeds/grow'])
    bloom = []
    for i, p in enumerate(d['lotus']):
        bloom += one('lotus', p, (i * 47) % 360, 'bloom')
    W.w('core/deco_re', ['# The decor props after a /reload (aux entities are gone): the lotus of the phase (a look request then sets',
                         '# it to its look, core/look/go).']
        + kill + [S.gate(f'if score #ph {OBJ} matches ..{PH["p1"]}', x) for x in lotus]
        + [S.gate(f'if score #ph {OBJ} matches {PH["cs1"]}..', x) for x in bloom])
    W.w('core/deco_seat', ['# The seat rock again (the intro replay).'] + seat_gone() + seat_l)


# ================================================================================================== patterns
def pattern_files(W, ctx):
    w = W.w
    present = ctx.present
    singles = [k for k in present if k not in GAUNT]
    pt = ['# The running pattern of a fight phase (@s = body): #pt + 1, p/<key>/tick (or the perfect-parry flinch), its end.',
          f'scoreboard players add #pt {OBJ} 1', f'execute if score #ppf {OBJ} matches 1.. run return run {fn("core/ppf")}']
    for k in singles:
        pt.append(f'execute if score #pat {OBJ} matches {TID[k]} run {fn(f"p/{k}/tick")}')
    pt.append(f'execute if score #done {OBJ} matches 1 run {fn("core/pat_end")}')
    w('core/pat_tick', pt)
    for k in singles:
        start = [f'# Start {k.upper()} {api.PATTERN_NAMES[k]} (@s = body; the AI, the triggers, tests): the clock, the no-repeat memory, the',
                 '# cooldown of the fight phase.', fn('core/stop_move'), api.rig('look/blade/edge'), sset('#pat', TID[k]), sset('#pt', 0), sset('#done', 0),
                 sset('#ppf', 0), sset('#ultq', 0),
                 sset('#hits', 0), f'scoreboard players operation #last2 {OBJ} = #last {OBJ}', sset('#last', TID[k])]
        for fp, ph in ((1, PH['p1']), (2, PH['p2'])):
            cd = api.COOLDOWN.get(k, {}).get(fp)
            if cd is not None:
                start += [f'execute if score #ph {OBJ} matches {ph} run scoreboard players operation #cd_{k} {OBJ} = #clk {OBJ}',
                          f'execute if score #ph {OBJ} matches {ph} run scoreboard players add #cd_{k} {OBJ} {cd}']
        if k == 'a6':
            for fp, ph in ((1, PH['p1']), (2, PH['p2'])):
                start += [f'execute if score #ph {OBJ} matches {ph} run scoreboard players operation #a6cd {OBJ} = #clk {OBJ}',
                          f'execute if score #ph {OBJ} matches {ph} run scoreboard players add #a6cd {OBJ} {api.A6_TRIGGER["cd"][fp]}']
            start.append('tag @s add rlk_mb_inv')
        start.append(fn(f'p/{k}/start'))
        w(f'core/start/{k}', start)
    for k in present:
        w(f'core/hz_tag/{k}', [f'# @s = a hazard of {k.upper()} just made: the pattern tags (its cancel kills it).',
                               f'tag @s add {api.TAGS["pat"]}', f'tag @s add {S.tag_p(k)}'])
    pe = ['# The pattern set #done (@s = body): the lock marker gone, on the floor; the gauge + 3 (not A6, not U); rings at a full',
          '# gauge -> ult at once, unless a floor step is reserved (#fl: HA-01, the step starts at the next decision, no ult);',
          '# mx may repeat once at <= 30 % HP; after A6 the decision at once with the far rule; else the recovery.',
          sset('#done', 0), f'scoreboard players operation #dec {OBJ} = #pat {OBJ}', sset('#pat', 0), sset('#pt', 0), sset('#ppf', 0),
          f'kill @e[type=minecraft:marker,tag={S.LOCK_T}]', fn('core/ground'), *B.end_lines(),
          f'execute unless score #dec {OBJ} matches {TID["a6"]} unless score #dec {OBJ} matches {TID["ult"]} run {fn("core/gauge/pat")}']
    if 'rings' in present and 'ult' in present:
        # HA-01 (review H-A, lead ruling): a floor reached during the forced rings ends the chain there (as mx's repeat)
        pe.append(f'execute if score #dec {OBJ} matches {TID["rings"]} if score #ultq {OBJ} matches 1 unless score #fl {OBJ} matches 1.. '
                  f'run return run {fn("core/start/ult")}')
    pe.append(sset('#ultq', 0))
    if 'mx' in present:
        pe.append(f'execute if score #dec {OBJ} matches {TID["mx"]} if function {NS}core/mx_rep run return 1')
        R = api.MX_REPEAT
        w('core/mx_rep', [
            f'# MX ended (@s = body): at <= {R["hp_pct"]} % of her HP it repeats once at once, {R["chance"]} % (the video\'s second X; the',
            '# no-repeat rule does not apply). Returns 1 when it started again.',
            f'scoreboard players operation #t4 {OBJ} = #mx_rep {OBJ}', sset('#mx_rep', 0),
            f'execute if score #t4 {OBJ} matches 1 run return fail',
            f'execute if score #fl {OBJ} matches 1.. run return fail',
            f'execute if score #lock {OBJ} matches 1 run return fail',
            f'scoreboard players operation #t {OBJ} = @s mhpC', f'scoreboard players operation #t {OBJ} *= #c100 {OBJ}',
            f'scoreboard players operation #t2 {OBJ} = @s mhpM', sset('#t3', R['hp_pct']),
            f'scoreboard players operation #t2 {OBJ} *= #t3 {OBJ}',
            f'execute if score #t {OBJ} > #t2 {OBJ} run return fail',
            f'execute store result score #t {OBJ} run random value 1..100',
            f'execute if score #t {OBJ} matches {R["chance"] + 1}.. run return fail',
            fn('core/start/mx'), sset('#mx_rep', 1), 'return 1'])
        # the first run's flag: a repeat keeps it at 1 until its own end clears it (above)
    pe += [f'execute if score #dec {OBJ} matches {TID["a6"]} run {sset("#ai_ff", 1)}',
           f'execute if score #dec {OBJ} matches {TID["a6"]} run return run {fn("ai/decide")}',
           fn('ai/rec_start')]
    w('core/pat_end', pe)
    w('core/pp', [
        f'# hr_design §1.5: a perfect parry on the running pattern\'s last / single hit (@s = body; the pattern\'s PP window): she',
        f'# flinches (clip flinch) and the pattern ends {api.PP_FLINCH} t later (core/ppf instead of its tick).',
        f'execute if score #ppf {OBJ} matches 1.. run return 0',
        sset('#ppf', api.PP_FLINCH), fn('core/stop_move'), api.play('flinch')]
      # round W: the swing's trail stops with it (the band goes, the rest fades; core/pat_end takes what is left)
      + B.stop_lines())
    w('core/ppf', ['# One tick of the perfect-parry flinch (@s = body): she turns to the player; at its end the pattern ends.',
                   f'function rlk:mboss/mv/turn {{max:{api.TRACK["deg"]}}}',
                   f'scoreboard players remove #ppf {OBJ} 1',
                   f'execute if score #ppf {OBJ} matches ..0 run {fn("core/pat_end")}'])
    cd = ['# Cancel the running pattern / gauntlet (any executor; idempotent): its own cancel (hazards, markers, props, glide).']
    for k in present:
        cd.append(f'execute if score #pat {OBJ} matches {TID[k]} run {fn(f"p/{k}/cancel")}')
    for g in GAUNT:
        if g not in ctx.pats:
            cd.append(f'execute if score #pat {OBJ} matches {TID[g]} run {gcall(ctx, g, "cancel")}')
    w('core/cancel_d', cd)
    w('core/cancel_pat0', ['# Cancel the running pattern, no recovery (A6 interrupts a windup, the groggy; @s = body).',
                           fn('core/cancel_d'), sset('#pat', 0), sset('#done', 0), sset('#pt', 0), sset('#ppf', 0), sset('#ultq', 0),
                           fn('core/stop_move'),
                           f'kill @e[type=minecraft:marker,tag={S.LOCK_T}]', fn('core/ground'), B.FOV_OFF])
    w('core/cancel_pat', ['# Cancel the running pattern, then the recovery (reload, tests; @s = body).', fn('core/cancel_pat0'),
                          fn('ai/rec_start')])
    # Balance (hr_design §1.3-1.4; lane B's hooks mboss_lib.BAL_HOOKS, registry "bal"): 12 pips, taken only in P1 / P2 (the
    # lead-ins and the gauntlets hold #mbBalOff mb 1; the cutscenes are covered by #mbSt / #mbBarOff / #mbCine). The groggy
    # (100 t, damage taken x 1.30): grog_in 12 t (she is smashed onto her back) -> down (loop) -> kipup in its last 20 t,
    # hittable all along -> 12 t recovery -> the AI.
    kip, gin = api.BAL['kip'], api.BAL['grog_in']
    GRG = 100
    air = []                                # (pattern, the #pt ticks she is out of reach or mid-strike: no break may start)
    E_ = api.ev
    # HA-05 (review H-A): a4 is airborne twice: the leap -> the landing hit, and the ring hop -> its landing (hit 2 in the air)
    for k, a, b in (('a4', E_('a4', 'leap'), E_('a4', 'hit')), ('a4', E_('a4', 'ring'), E_('a4', 'land')),
                    ('a10', E_('a10', 'spring'), E_('a10', 'hit')),
                    ('nb', E_('nb', 'leap'), E_('nb', 'land')), ('q', E_('q_grab', 'go'), None),
                    ('hcut', E_('hcut', 'go'), E_('hcut', 'cut')), ('a9', E_('a9', 'go'), E_('a9', 'cut')),
                    ('kcut', E_('kcut', 'go'), E_('kcut', 'cut')), ('blue', E_('blue', 'go'), E_('blue', 'hit')),
                    ('ult', E_('ult', 'cut1'), E_('ult', 'cut2')), ('mx', E_('mx', 'go'), E_('mx', 'x')),
                    ('a6', api.A6_TRIGGER['inv'][0], api.A6_TRIGGER['inv'][1])):
        if k in present:
            air.append((k, a, b))
    BAL_REFUSE.clear()
    for k, a, b in air:
        BAL_REFUSE.setdefault(k, []).append((a, b))
    w('bal_ok', ['# @s = body: may the balance groggy start now? (hr_design §1.3; a refused break stays pending: lane B starts it at',
                 '# the first allowed tick.)',
                 f'execute unless score #ph {OBJ} matches {PH["p1"]} unless score #ph {OBJ} matches {PH["p2"]} run return fail',
                 f'execute if score #rp {OBJ} matches 1.. run return fail',
                 f'execute if score #sqn {OBJ} matches 1.. run return fail',
                 f'execute if score #rvw {OBJ} matches 1.. run return fail',
                 f'execute if score #inv {OBJ} matches 1.. run return fail',
                 f'execute if score #fl {OBJ} matches 1.. run return fail',
                 # 스킬에 끊겨 내려오는 중 · 넉다운에서 일어나는 중(누워 있을 때는 된다: core/kd/grog)
                 f'execute if score #skf {OBJ} matches 1.. run return fail',
                 f'execute if score #kd {OBJ} matches 1..{kip} run return fail',
                 'execute if entity @s[tag=rlk_hr_ghost] run return fail',
                 'execute if entity @s[tag=rlk_mb_inv] run return fail']
      + [f'execute if score #pat {OBJ} matches {TID[k]} if score #pt {OBJ} matches {a}..{b if b is not None else ""} run return fail'
         for k, a, b in air]
      + ([f'execute if score #pat {OBJ} matches {TID["mx"]} if score #mx_pre {OBJ} matches 1.. run return fail'] if 'mx' in present else [])
      + ['return 1'])
    w('bal_on', ['# @s = body: the break. The pattern goes (hazards, locks, the ghost state, the blade look; an airborne body is put',
                 f'# on the floor), the gauge stays, the queued reactions go (core/trig0); clip grog_in ({gin} t: the guard is smashed',
                 '# open, she falls onto her back).',
                 '# 스킬의 타가 균형까지 깼으면 패턴은 스킬이 끊은 것으로 치운다(예고 카드까지). 넉다운으로 날아가거나 누워 있었으면 다시 넘어지지 않고 이어 간다(도는 패턴이',
                 '# 없으므로 치울 것도 없다: core/cancel_pat0 은 날아가는 걸음을 멈춘다). 넉다운시키는 타가 깼으면 그로기도 날아가며 시작한다: 다 떨어진 뒤의 길이는 같다.',
                 f'scoreboard players operation #t5 {OBJ} = #skd {OBJ}',
                 f'execute if score #skc {OBJ} matches 1 if score #pat {OBJ} matches 1.. run {fn("core/skc/cut")}', sset('#skf', 0),
                 f'execute unless score #kd {OBJ} matches 1.. run {fn("core/cancel_pat0")}', sset('#ai_fl', 0), fn('core/trig0'),
                 f'execute if score #kd {OBJ} matches 1.. run return run {fn("core/kd/grog")}',
                 f'execute if score #t5 {OBJ} matches 1.. run scoreboard players set @s grgT {GRG - gin + api.SKILL["fly"]}',
                 f'execute if score #t5 {OBJ} matches 1.. run return run {fn("core/kd/throw")}', api.play('grog_in')])
    w('core/trig0', ['# HA-02 (review H-A, lead ruling): the reactions queued "while she recovers" go at the groggy\'s start and end (@s any):',
                     '# the counter trigger and its hit count, the flinch, the skill trigger (on_hit feeds none of them while groggy).',
                     '# 스킬의 끊기 · 넉다운도: 균형을 깬 타의 것이 남아 있으면 그로기가 끝난 뒤에야 비틀거린다.',
                     sset('#ctr', 0), sset('#flq', 0), sset('#a6q', 0), sset('#hits', 0), sset('#skc', 0), sset('#skd', 0)])
    w('bal_tick', ['# @s = body, instead of the hook tick while groggy: the clock, the looks, the ambience; a floor reached now is',
                   f'# reserved and cuts the groggy to its kip-up (grgT {kip}), once she has fallen (a kip-up starts lying on her back: the blow that',
                   f'# breaks her may reach the floor too); down (loop) once grog_in ended, kipup in the last {kip} t;',
                   '# hittable all along. Her hits\' events are dropped (no gauge charge while groggy).',
                   f'scoreboard players add #clk {OBJ} 1', fn('core/look'),
                   f'execute if score #mbFloorHit mb matches 1 run {fn("core/floor_hit")}',
                   f'execute if score #mbFloor mb matches 1.. if score @s mhpC <= #mbFloor mb run {fn("core/floor_hit")}',
                   f'execute if score #fl {OBJ} matches 1.. if score @s grgT matches {kip + 1}..{GRG - gin} run scoreboard players set @s grgT {kip}',
                   f'execute if score #fl {OBJ} matches 1.. if score @s grgT matches {GRG - gin + 1}.. if score @s hrRigC matches {S.clip_id("down")} '
                   f'run scoreboard players set @s grgT {kip}',
                   f'execute if score #kdm {OBJ} matches 1.. run {fn("core/kd/path")}']
      + ([fn('core/amb')] if api.K.p('ambient_p1') and api.K.p('ambient_p2') else [])
      + [fn('core/inv'), fn('core/ev0'),
         f'execute if score #sks {OBJ} matches 1.. run {fn("shield/break")}',
         # 날아와 떨어졌으면(클립이 아직 kd_fly) 떨어진 자세 그대로 있다가 넉다운처럼 48틱을 남기고 down 을 20틱부터 보인다: down 의 처음은 고개가
         # 반대쪽이라, 여기서 틀면 머리가 세 틱에 홱 돌아간다. 일어나기(kipup)는 어느 쪽이든 down 의 28틱 자세에서 시작한다.
         f'execute if score @s grgT matches {GRG - gin} unless score @s hrRigC matches {S.clip_id("kd_fly")} run {api.play("down")}',
         f'execute if score @s grgT matches {api.SKILL["down"] - api.SKILL["fly"]} if score @s hrRigC matches {S.clip_id("kd_fly")} run {fn("core/kd/lie")}',
         f'execute if score @s grgT matches {kip} run {api.play("kipup")}',
         api.rig('tick')])
    w('bal_off', [f'# @s = body: the balance groggy is over: a {api.GROGGY_RECOVER}-t recovery first (nothing queued in the groggy jumps it:',
                  '# core/trig0), then the AI.', fn('core/ev0'), fn('core/trig0'),
                  fn('ai/rec_start'), sset('#rec', api.GROGGY_RECOVER)])
    # HA-04 (review H-A): /reload during the groggy respawns the rig in its idle pose: she lies in the down loop at once, or
    # kips up from the tick the groggy has reached (bal_tick plays kipup at grgT = kip; the next rig/tick advances the clip)
    w('core/grog_re', [f'# The rig was respawned during the balance groggy (@s = body; the reload hook): down (loop) at once while more than',
                       f'# {kip} t are left, else kipup from the tick it has reached (its clock hrRigT = {kip} - grgT; the next rig/tick shows',
                       '# the following tick).',
                       f'execute if score @s grgT matches {kip + 1}.. run return run {api.play("down")}',
                       sset('#t', kip), f'scoreboard players operation #t {OBJ} -= @s grgT', api.play('kipup'),
                       f'scoreboard players operation @s hrRigT = #t {OBJ}'])
    w('core/bal/floor', [
        f'# hr_design §1.3: CS1 / lead5 starts with a break pending (@s = body): the pending break is dropped and she keeps',
        f'# {api.BAL["floor_min"]} pips (she is not broken inside a cutscene and does not come out of it full).',
        'tag @s remove rlk_bal_pend',
        f'scoreboard players set @s bal {api.BAL["floor_min"]}',
        'scoreboard players operation @s balT = #rd3 bal', 'scoreboard players set @s balF 0', 'function rlk:bal/ui/draw'])
    w('core/bal/repel', [
        f'# hr_design §1.3: after the repel (@s = body): balance + {api.BAL["after_repel"]} pips (at most her maximum; the video\'s',
        '# single refill). Nothing while a groggy runs or without a gauge.',
        'execute unless score @s balMax matches 1.. run return 0',
        'execute if score @s grgT matches 1.. run return 0',
        f'scoreboard players add @s bal {api.BAL["after_repel"]}',
        'execute if score @s bal > @s balMax run scoreboard players operation @s bal = @s balMax',
        'execute if score @s bal >= @s balMax run scoreboard players set @s balT 0',
        'function rlk:bal/ui/draw'])


BAL_REFUSE = {}          # pattern -> [(first, last #pt tick), ...] bal_ok refuses (tests; last None = to the end)
KD_SKID = ((1, 10), (3, 9), (5, 7), (7, 5), (9, 3))        # the slide of a thrown knockdown: (ticks after her back has touched, the dust's reach in tenths)


# ================================================================================================== the player's beta skills
def skill_files(W):
    """플레이어의 베타 · 버스트 스킬에 맞았을 때의 반응. 스킬의 코어는 combat/apply 앞에서 점수(#skillDmg #skDown #skShield tmp)만 세우고, 나머지는
    모두 여기서 한다: on_hit -> core/skc/hit(점수) -> 같은 틱의 core/fight -> core/skc/go. 정말 끊었을 때 player/sk/fx/cancel, 정말 넘어졌을 때
    player/sk/fx/down 을 몸으로, 몸 자리에서(down 은 공중이면 그 아래 바닥에서) 부른다.
    #skDown 1 = 넉다운, 2 = 강제 넉다운(버스트 스킬): 일어난 뒤의 거절(#kdRe)을 보지 않고, 넉다운 중에도 받는다(core/kd/again)."""
    w = W.w
    SK = api.SKILL
    kip, gin = api.BAL['kip'], api.BAL['grog_in']
    lie, loop = SK['down'] - SK['fly'], api.CLIPS['down'][0]      # 다 떨어져 멈춘 때의 #kd, down 의 길이
    grog = 100                                                    # 그로기의 길이(build_balance.py 의 #grg3 bal)
    ph12 = f'execute unless score #ph {OBJ} matches {PH["p1"]} unless score #ph {OBJ} matches {PH["p2"]} run return 0'
    stagger = [f'execute if score #rec {OBJ} matches ..{SK["rec"] - 1} run {sset("#rec", SK["rec"])}', sset('#ai_fl', SK['stagger'])]
    w('core/skc/hit', [
        '# 스킬의 타격(on_hit): 끊기(#skc)와 넉다운(#skd)을 이 틱의 core/fight 에 맡긴다. combat/apply 한가운데이므로 점수만 세운다. 한 틱에 두 번',
        '# 맞으면 센 쪽이 남는다(강제 넉다운 2 뒤의 1 이 2 를 덮지 않게). core/hit_rec 을 거치지 않으므로 세 번 찌르는 스킬이 반격을 부르지 않는다.',
        sset('#skc', 1),
        f'execute if score #skDown tmp matches 1.. unless score #skd {OBJ} >= #skDown tmp run scoreboard players operation #skd {OBJ} = #skDown tmp'])
    w('core/skc/go', [
        '# 이 틱에 스킬에 맞았다(@s = 몸): 도는 패턴을 끊고 비틀거린다(쉬는 중이면 비틀거리기만). 넉다운이면 넘어진다: 체력이 바닥(#fl)에 닿았거나',
        '# 일어난 지 얼마 안 됐으면(#kdRe) 끊기만 한다. 강제 넉다운(#skd 2)은 #kdRe 를 보지 않는다. 1 · 2페이즈의 싸움에서만(장면 · 등장 다시 보기에서는',
        '# 아무 일도 없다). 넉다운 중이면 강제 넉다운만 여기에 온다(on_hit).',
        '# 균형이 깨졌는데 아직 그로기가 시작되지 못한 틱(rlk_bal_pend: 공중 · 일어나는 중)에도 넘어진다: 다음에 되는 틱에 그 자세에서 그로기가 이어받는다',
        '# (bal_on -> core/kd/grog). 그 틱에 시작했으면 bal_on 이 #skc 를 이미 지웠으므로 여기에 오지 않는다: 언제나 균형이 이긴다.',
        '# ai/rec_start 가 클립과 #rec · #ai_fl 을 새로 정하므로 그 뒤에 덮어쓴다. 비틀거리는 클립은 맨 끝: 앞의 취소가 도는 클립을 다시 트는 패턴이 있다(q).',
        f'scoreboard players operation #t5 {OBJ} = #skd {OBJ}', fn('core/trig0'), ph12,
        f'execute if score #rp {OBJ} matches 1.. run return 0',
        f'execute if score #inv {OBJ} matches 1.. run return 0',
        f'execute if score #kd {OBJ} matches 1.. run return run {fn("core/kd/again")}',
        f'execute if score #t5 {OBJ} matches 2.. if score #fl {OBJ} matches 0 run return run {fn("core/kd/start")}',
        # unless: 이 점수가 없던 버전에서 저장한 싸움에는 #kdRe 가 아직 없다
        f'execute if score #t5 {OBJ} matches 1 if score #fl {OBJ} matches 0 unless score #kdRe {OBJ} matches 1.. run return run {fn("core/kd/start")}',
        f'execute if score #id sk matches {SK["string_id"]} if score #pat {OBJ} matches 0 if score #ai_fl {OBJ} matches 1.. '
        f'if score @s hrRigC matches {S.clip_id("flinch")} if score @s hrRigT matches ..{SK["string"] - 1} run return run {fn("core/skc/more")}',
        f'execute if score #pat {OBJ} matches 1.. run {fn("core/skc/cut")}',
        sset('#ai_nx', 0), fn('ai/rec_start'), *stagger, api.play('flinch')])
    w('core/skc/more', [
        f'# 템페스트(#id sk {SK["string_id"]})의 다음 타(@s = 몸, core/skc/go): 비틀거리기 시작한 지 {SK["string"]}틱까지는 클립을 다시 틀지 않고 시계만 다시 센다. 3틱마다 오는 타에',
        '# 매번 처음부터 틀면 몸을 젖힌 자세로 굳어 보인다. 이어 두면 한 타에 젖혀졌다가 다음 타에 돌아오고, 그다음 타에 또 젖혀진다.',
        sset('#ai_nx', 0), *stagger])
    keep = 'rlk_hr_skp'                                           # 끊는 동안만 붙는 꼬리표
    amb = '@e[type=minecraft:item_display,tag={}]'
    w('core/skc/cut', [
        '# 스킬이 도는 패턴을 끊는다(@s = 몸). 패턴의 취소가 판정 · 표식 · 칼빛 · 유령 모습을 치우고, 꼬리표가 없는 예고 카드와 화면 덮개, 앞 패턴이 끝나며',
        '# 두고 간 판정은 여기서 이 틱에 치운다: 남으면 오지 않을 공격을 보고 피하게 된다. 배경의 꽃잎은 남긴다.',
        '# 필살기(공간 참, 거기로 이어질 회전 월륜)는 끊겨도 쓴 것으로 친다: 게이지가 남으면 다음 결정에서 바로 다시 시작한다(ai/decide).',
        f'execute if score #pat {OBJ} matches {TID["ult"]} run {sset(api.GAUGE_FP, 0)}',
        f'execute if score #pat {OBJ} matches {TID["rings"]} if score #ultq {OBJ} matches 1 run {sset(api.GAUGE_FP, 0)}',
        sset('#mx_rep', 0),
        f'# 공중이면 한 틱에 바닥으로 옮기지 않고 {SK["fall"]}틱에 걸쳐 내려온다(core/ground_to 가 #skf 를 본다). 서 있었으면 내려올 것이 없다.',
        sset('#skf', SK['fall']), fn('core/cancel_pat0'),
        f'execute unless entity @s[tag=rlk_mb_mv] run {sset("#skf", 0)}', f'kill @e[tag={api.TAGS["pat"]}]']
      + ([f'tag {amb.format(api.KIT_AMBIENT_TAG + ",tag=!" + api.KIT_KEEP_TAG)} add {keep}',
          f'tag {amb.format(keep)} add {api.KIT_KEEP_TAG}', K.fixed('clear'),
          f'tag {amb.format(keep)} remove {api.KIT_KEEP_TAG}', f'tag {amb.format(keep)} remove {keep}',
          fn('fx/hud/e/ov_off')] if K._on() else [])
      + ['execute at @s run function rlk:player/sk/fx/cancel'])
    w('core/kd/start', [
        f'# 넉다운(@s = 몸): 아바타 반대쪽으로 날아가 등으로 떨어진다. #kd = 남은 틱(이 틱의 core/kd/tick 이 {SK["down"]} 으로 만든다). 그로기의 시계 grgT 를 쓰지 않는다: 받는',
        '# 피해가 커지고 균형 게이지가 비었다 차는 것이 딸려 온다. 넉다운에서는 피해가 평소와 같다.',
        f'execute if score #pat {OBJ} matches 1.. run {fn("core/skc/cut")}',
        sset('#ai_nx', 0), sset('#ai_fl', 0), sset('#kda', 0), sset('#kd', SK['down'] + 1), fn('core/kd/throw'),
        '# 바닥에 그리는 고리와 먼지이므로, 공중에서 끊겨 넘어질 때도 그녀 아래의 바닥에서 부른다.',
        f'execute at @s positioned ~ {CY} ~ run function rlk:player/sk/fx/down'])
    away = lambda d: f'at @s rotated as @s rotated ~180 0 positioned ^ ^ ^{d}'       # noqa: E731  (that far along her way, she faces back)
    floor = f' positioned ~ {CY} ~'
    w('core/kd/throw', [
        '# 맞아 날아가기 시작한다(@s = 몸; core/kd/start, 넉다운시키는 타가 균형을 깼으면 bal_on): 아바타와 그녀를 잇는 수평선을 따라 아바타 반대쪽으로',
        f'# {api.KD_STEPS / 2:g}칸. 반 칸씩 재어(core/dash/probe) 설 수 없는 자리의 앞에서 끝난다: 같은 틱에 짧은 길을 간다. 공중에서 끊겼으면 그 높이에서 떠난다(#skf 의',
        '# 미끄러져 내려오는 길은 이것이 이어받는다). 그 뒤는 core/kd/path 가 틱마다.',
        sset('#skf', 0),
        *[f'execute store result score #kd{a}0 {OBJ} run data get entity @s Pos[{i}] 1000' for i, a in enumerate('xyz')],
        *[sop(f'#kd{a}1', '=', f'#kd{a}0') for a in 'xz'],
        sset('#t', api.KD_STEPS), sset('#t2', 0),
        f'execute at {S.PLAYER} facing entity @s feet rotated ~ 0 positioned as @s run {fn("core/dash/probe")}',
        *[f'execute if entity {S.PROBE_M} store result score #kd{a}1 {OBJ} run data get entity {S.PROBE_M} Pos[{i}] 1000' for i, a in ((0, 'x'), (2, 'z'))],
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]',
        sop('#kds', '=', '#t2'), sset('#kdm', 1), api.play('kd_fly'), *S.kick(14), *S.snd('thrown')])
    land, drop = api.ev('kd_fly', 'land') + 1, api.ev('kd_fly', 'drop') + 1                # #kdm of the ticks her back / her hips touch the floor
    w('core/kd/path', [
        '# 날아가는 길의 한 틱(@s = 몸; core/kd/tick 과 bal_tick 이 #kdm 이 1 이상인 동안). 맞은 틱이 #kdm 1 이고, 다음 틱에 와 있을 자리 = 맞은 자리 + 길 x 천분율.',
        '# 자리는 언제나 맞은 자리에서 새로 셈한다: 멈춘 틱(퍼펙트 패링의 멈춤, 일시 정지)이 끼어도 길은 같다. 한 틱짜리 mv/glide 이므로 틀의 규칙(아바타와의',
        '# 거리, 다음 자리의 짐작)이 그대로 맞는다. 처음 네 틱에는 아바타 쪽으로 돈다: 등을 보이고 맞아도 뒤로 날아가 등으로 떨어진다.',
        f'execute if score #kdm {OBJ} matches ..4 run function rlk:mboss/mv/turn {{max:45}}',
        sset('#t', 1000), *[f'execute if score #kdm {OBJ} matches {k} run {sset("#t", v)}' for k, v in enumerate(api.KD_PATH) if 0 < v < 1000]]
      + [c for a, t in (('x', '#t2'), ('z', '#t3')) for c in (
          sop(t, '=', f'#kd{a}1'), sop(t, '-=', f'#kd{a}0'), sop(t, '*=', '#t'), sop(t, '/=', '#c1000'), sop(t, '+=', f'#kd{a}0'))]
      + ['# 높이: 바닥. 공중에서 맞았으면 거기까지 떨어진다. 서서 맞았을 때 뜨는 높이는 클립 안에 있다', sset('#t4', 0),
         f'execute if score #kdm {OBJ} matches ..{api.KD_FALL - 1} run {fn("core/kd/path_y")}', f'scoreboard players add #t4 {OBJ} {CY * 1000}',
         'execute at @s run function rlk:mboss/mv/glide {t:1}',
         *[f'scoreboard players operation @s mbMv{A}1 = {t} {OBJ}' for A, t in (('X', '#t2'), ('Y', '#t4'), ('Z', '#t3'))],
         f'execute if score #kdm {OBJ} matches {land} run {fn("core/kd/land")}',
         f'execute if score #kdm {OBJ} matches {land + 1}..{land + KD_SKID[-1][0]} if score #kds {OBJ} matches 4.. run {fn("core/kd/skid")}',
         *[S.gate(f'if score #kdm {OBJ} matches {drop}', c) for c in S.kick(9) + S.snd('land_grass')],
         f'scoreboard players add #kdm {OBJ} 1', f'execute if score #kdm {OBJ} matches {len(api.KD_PATH)}.. run {sset("#kdm", 0)}'])
    w('core/kd/path_y', [
        f'# 공중에서 맞았다: 다음 틱의 높이(#t4 = 바닥에서, 칸 x 1000; @s = 몸, core/kd/path) = 처음 높이 x (1 - (k / {api.KD_FALL})^2). 서 있었으면 0.',
        sop('#t4', '=', '#kdy0'), f'scoreboard players remove #t4 {OBJ} {CY * 1000}', sop('#t5', '=', '#kdm'), sop('#t5', '*=', '#kdm'),
        sset('#t', api.KD_FALL ** 2), sop('#t', '-=', '#t5'), sop('#t4', '*=', '#t'), sop('#t4', '/=', f'#c{api.KD_FALL ** 2}')])
    w('core/kd/land', [
        '# 등이 바닥에 닿은 틱(@s = 몸, core/kd/path): 먼지와 둔한 소리, 그 자리의 억새가 눌린다.',
        *S.fx('dust_ring', pos=away(0.4) + f' positioned ~ {CY + 0.1} ~', r=13), *S.snd('kd_land'), *S.reeds('press', away(0.4))])
    w('core/kd/skid', [
        '# 등으로 쓸리는 틱(@s = 몸, core/kd/path; 날아온 길이 2칸 이상일 때): 밀려나는 먼지와 뜯긴 억새 · 꽃잎이 잦아들고, 긁히는 소리가 세 번. 지나간 자리의 억새가 눌린다.',
        *[S.gate(f'if score #kdm {OBJ} matches {land + d}', c) for d, r in KD_SKID for c in S.fx('skid', pos=away(0.6) + floor, r=r)],
        *[S.gate(f'if score #kdm {OBJ} matches {land + d}', c) for d in (1, 4, 7) for c in S.snd('kd_slide')], *S.reeds('press', away(0.4))])
    back = 4                                                      # kipup 의 이 틱까지는 등이 아직 바닥에 있다(5틱에 다리를 차며 뜬다)
    w('core/kd/again', [
        '# 넉다운 중에 또 강제 넉다운에 맞았다(@s = 몸, core/skc/go). 넘어지는 중이면 그대로, 일어나는 중이면 다시 넘어진다. 아직 등이 바닥에 있으면 누운',
        f'# 시간을 처음부터 센다: 누워 있는 동안은 한 넉다운에 {SK["again"]}번까지(#kda), 그 뒤로는 피해뿐이다. 체력이 바닥(#fl)에 닿았으면 일어나서 장면으로 넘어간다.',
        f'execute unless score #fl {OBJ} matches 0 run return 0',
        f'execute if score #kd {OBJ} matches {lie + 1}.. run return 0',
        f'execute if score #kd {OBJ} matches ..{kip - back - 1} run return run {fn("core/kd/start")}',
        f'execute if score #kd {OBJ} matches {kip + 1}.. if score #kda {OBJ} matches {SK["again"]}.. run return 0',
        f'scoreboard players add #kda {OBJ} 1', sset('#kd', lie + 1)])
    w('core/kd/tick', [
        f'# 넉다운의 한 틱(@s = 몸; core/state 에서 페이즈의 틱 대신): 날아가 떨어짐 {SK["fly"]}틱 -> 누움 -> 남은 {kip}틱에 차고 일어남. 맞을 수 있다. 끊기기 직전에 들어간',
        '# 제 타격의 사건은 평소대로 읽는다(core/ev). 누운 사이에 체력이 바닥에 닿으면 바로 일어난다: 다음 결정에서 장면으로 넘어간다.',
        f'scoreboard players remove #kd {OBJ} 1', fn('core/ev'), f'execute if score #kdm {OBJ} matches 1.. run {fn("core/kd/path")}',
        f'execute if score #fl {OBJ} matches 1.. if score #kd {OBJ} matches {kip + 1}..{lie} run {sset("#kd", kip)}',
        f'execute if score #kd {OBJ} matches {lie} run {fn("core/kd/lie")}',
        f'execute if score #kd {OBJ} matches {kip} run {api.play("kipup")}',
        f'execute if score #kd {OBJ} matches ..0 run {fn("core/kd/end")}'])
    w('core/kd/lie', [
        f'# 다 넘어졌다(@s = 몸): down 을 {SK["down_in"]}틱부터 보인다. {lie - kip}틱 뒤 kipup 이 시작하는 자세에서 나오게 하려는 것이다.',
        api.play('down'), f'scoreboard players set @s hrRigT {SK["down_in"] - 1}'])
    w('core/kd/end', [
        f'# 일어섰다(@s = 몸): 그로기 뒤와 같은 {api.GROGGY_RECOVER}틱의 쉼 뒤에 다시 싸운다. {SK["refuse"]}틱 동안은 넉다운에도 끊기기만 한다. 시험의 멈춤(#lock)',
        '# 에서는 쉼이 돌지 않으므로 걷는 클립 대신 서 있는다.',
        sset('#kd', 0), sset('#kdRe', SK['refuse']), fn('core/trig0'), fn('ai/rec_start'), sset('#rec', api.GROGGY_RECOVER),
        *[f'execute if score #lock {OBJ} matches 1 if score #ph {OBJ} matches {PH[p]} run {api.play(c)}' for p, c in (('p1', 'idle'), ('p2', 'idle2'))]])
    w('core/kd/grog', [
        '# 넘어지는 중이나 누운 사이에 균형이 깨졌다(@s = 몸, bal_on): 자세를 그대로 두고 그로기로 이어 간다. grgT 를 도는 클립에 맞춘다: 넘어지는 중이면',
        f'# 끝에서 down 이 이어지고, 누워 있으면 bal_tick 이 down 을 다시 트는 틱이 그 클립의 처음과 겹친다(그로기 {2 * loop + 1} ~ {3 * loop}틱). 다시',
        '# 넘어지지 않는 틱은 일어선 뒤부터 센다.',
        f'scoreboard players operation @s grgT = #kd {OBJ}',
        f'execute if score #kd {OBJ} matches {lie + 1}.. run scoreboard players add @s grgT {grog - gin - lie}',
        f'execute if score #kd {OBJ} matches ..{lie} run scoreboard players add @s grgT {loop}',
        f'execute if score #kd {OBJ} matches ..{loop} run scoreboard players add @s grgT {loop}',
        sset('#kd', 0), sset('#kdRe', SK['refuse'])])
    w('core/kd/re', [
        '# /reload 이 넉다운 도중에 몸을 서 있는 자세로 다시 만들었다(@s = 몸): 멈춘 틱의 자세로 되돌린다(다음 rig/tick 이 hrRigT 다음 틱을 보인다).',
        f'execute if score #kd {OBJ} matches {lie + 1}.. run {api.play("kd_fly")}',
        f'execute if score #kd {OBJ} matches {kip + 1}..{lie} run {api.play("down")}',
        f'execute if score #kd {OBJ} matches ..{kip} run {api.play("kipup")}',
        sset('#t', SK['down']),
        f'execute if score #kd {OBJ} matches {kip + 1}..{lie} run {sset("#t", lie + SK["down_in"])}',
        f'execute if score #kd {OBJ} matches ..{kip} run {sset("#t", kip)}',
        f'scoreboard players operation #t {OBJ} -= #kd {OBJ}',
        f'execute if score #t {OBJ} matches {loop}.. run scoreboard players remove #t {OBJ} {loop}',
        f'scoreboard players operation @s hrRigT = #t {OBJ}'])


# ================================================================================================== phases
def phase_files(W, ctx):
    w = W.w
    BOFF = lambda v: f'scoreboard players set {api.BAL_OFF[0]} {api.BAL_OFF[1]} {v}'      # noqa: E731
    pend = f'execute if entity @s[tag=rlk_bal_pend] run {fn("core/bal/floor")}'
    # CS1 -> lead60
    w('core/cs1/start', [
        '# CS1 (the next decision after the 60 % floor hit; @s = body): invulnerable until the end of the repel / the G1 fail,',
        f'# cine (every boss hit on the player refused) 0-{api.SEQ_LEN["cs1"]}, the P1 hazards cancelled, the boss bars off (the bars hook',
        '# draws nothing while #hud 0), the floor -> 5 %; a pending break is dropped (bal 3); the sequence cs1.',
        fn('core/cancel_d'), f'kill @e[tag={api.TAGS["pat"]}]', sset('#pat', 0), sset('#fl', 0), sset('#ph', PH['cs1']),
        sset('#inv', 1), 'tag @s add rlk_mb_inv', L.cine(True), api.bars(0), sset('#hud', 0), pend,
        f'scoreboard players operation #mbFloor mb = #fl5 {OBJ}', fn('core/stop_move'), fn('core/ground'),
        fn('core/seq/cs1')])
    w('core/lead60/start', [
        '# lead60 tick 0 (CS1 ended, a reload / pause in CS1 or lead60, tests; @s = body): cine off, the bars back with the gauge',
        '# 5/5 under them (the refill of its tick 0), no balance damage until P2 (#mbBalOff), the G1 chain (#gk 1; its fail is',
        '# lethal only with ULT60_LETHAL).',
        L.cine(False), api.bars(1), sset('#hud', 1), fn('shield/arm'), sset('#ph', PH['lead60']), sset('#inv', 1),
        'tag @s add rlk_mb_inv', BOFF(1),
        sset('#gk', S.GK['a8']), *warn_flag(api.ULT60_LETHAL), fn('core/looks'), fn('core/seq/lead60')])
    # the gauntlets
    for g in GAUNT:
        w(f'core/g/start/{g}', [
            f'# {g.upper()} {api.PATTERN_NAMES[g]} from T0 (@s = body; a lead-in ended, tests): the gauntlet clock #pt, its judge',
            '# result cleared; invulnerable (the ghost body; only the scripted true damage passes); no balance damage.',
            fn('core/stop_move'), sset('#ph', PH[g]), sset('#gk', S.GK[g]), sset('#pat', TID[g]), sset('#pt', 0), sset('#done', 0),
            sset('#gres', 0), sset('#sqn', 0), sset('#inv', 1), 'tag @s add rlk_mb_inv', BOFF(1), fn('core/ev0'),
            *warn_flag(api.ULT60_LETHAL if g == 'a8' else api.ULT5_LETHAL), gcall(ctx, g, 'start')])
    gt = ['# A gauntlet tick (@s = body): #pt + 1, p/<g>/tick (or the stand-in), the segment check (shield/tick), its end.',
          f'scoreboard players add #pt {OBJ} 1']
    for g in GAUNT:
        gt.append(f'execute if score #pat {OBJ} matches {TID[g]} run {gcall(ctx, g, "tick")}')
    gt += [fn('shield/tick'), f'execute if score #mbHitEv mb matches 1.. unless score #parT tmp matches 1..3 run {fn("core/hit_fx")}',
           'scoreboard players set #mbHitEv mb 0',
           f'execute if score #done {OBJ} matches 1 run {fn("core/g/end")}']
    w('core/g/tick', gt)
    w('core/g/end', [
        '# The gauntlet set #done (@s = body; at the judge with the gauge at 0, at FAIL60_P2_T after the G1 fail, 12 t after a',
        '# survived G2 fail): #gres decides. Gauge 0 -> the repel (G1) / the last counter (G2), started in this tick. G1 fail -> P2',
        '# (the fail-60 hit and g_reform were the gauntlet\'s). G2 fail (the instant death did not end the run) -> the revive',
        '# stance -> G2 again. A test\'s forced fail (#pipoff, tests 23 / 29) applies to this one judge only.',
        sset('#done', 0), sset('#pat', 0), sset('#pt', 0), sset('#pipoff', 0), *B.end_lines(),
        f'execute if score #gres {OBJ} matches 1 run return run {fn("core/repel/start")}',
        f'execute if score #gk {OBJ} matches {S.GK["a8"]} run return run {fn("core/p2/from_fail")}',
        fn('core/revive/start')])
    # the counter after either gauntlet: the repel (G1), the scene `last` (G2)
    w('core/repel/start', [
        '# The counter (the judge with the gauge at 0; @s = body): cine (her hits refused, no balance damage), invulnerable (only the',
        '# scripted true damage passes), the boss bars stay on; the sequence repel after G1, last after G2. Their HP beats come through #sq_sig.',
        fn('core/stop_move'), sset('#ph', PH['cs2']), f'execute if score #gk {OBJ} matches {S.GK["a13"]} run {sset("#ph", PH["cs3"])}',
        sset('#inv', 1), 'tag @s add rlk_mb_inv', L.cine(True), sset('#sqh', 0), sset('#hp0', 0), sset('#gres', 0), fn('shield/off'),
        api.rig('look/form/normal'), f'tag @s remove {api.TAGS["ghost"]}',
        f'execute if score #gk {OBJ} matches {S.GK["a13"]} run return run {fn("core/seq/last")}',
        fn('core/seq/repel')])
    w('core/repel/end', [
        f'# The repel ended (@s = body): cine off, balance + {api.BAL["after_repel"]}, P2 at once (first decision after {api.P2_RECOVER} t; no down window).',
        L.cine(False), fn('core/bal/repel'), fn('core/p2/from_repel')])
    w('core/last/end', [
        '# The scene `last` ended (its last tick; also a pause or a /reload in it; @s = body): cine off, the lethal true hit: death_start',
        '# starts the ending in this tick (and stops this sequence).',
        L.cine(False), fn('core/kill')])
    w('core/kill', ['# The scripted kill (@s = body): true damage of all the HP she has left (physical number): the kill -> death_start (the ending).',
                    f'scoreboard players set #mbTrueEl mb {api.HIT_EL}', 'scoreboard players operation #mbTrue mb = @s mhpC', 'function rlk:mboss/true_hit'])
    # P2
    p2 = [sset('#ph', PH['p2']), sset('#sqn', 0), sset('#inv', 0), sset('#pat', 0), sset('#gres', 0), sset(api.GAUGE_FP, 0),
          BOFF(0), fn('core/ev0'), fn('core/looks'), fn('ai/phase')]
    w('core/p2/from_repel', ['# P2 after the repel (@s = body): the P1 kit with the P2 recoveries + mx / nb / q, the 5 % floor kept;',
                             '# the gauge starts empty and charges again.']
      + p2 + [fn('ai/rec_start'), sset('#rec', api.P2_RECOVER)])
    w('core/p2/from_fail', [f'# P2 after the G1 fail (T + {api.FAIL60_P2_T}; @s = body): her HP unchanged, no repel.']
      + p2 + [fn('ai/rec_start'), sset('#rec', 1)])
    # the lead-ins
    for name, g, what in (('a13', 'a13', 'lead5 (the 5 % floor reached in P2)'),
                          ('re_a8', 'a8', 'lead_re {g:"a8"} (a G1 restart)'), ('re_a13', 'a13', 'lead_re {g:"a13"} (a G2 restart)')):
        sq = 'lead_re' if name.startswith('re_') else 'lead5'
        w(f'core/lead/{name}', [
            f'# The {what} -> {g.upper()} (@s = body): invulnerable to the ending (G2) / the repel (G1), no balance damage; the gauge',
            '# is refilled at the sequence\'s refill beat (#sq_sig refill -> shield/arm)'
            + ('; the banner of #warn is the sequence\'s.' if api.WARN_TEXT else '.') + (' A pending break is dropped (bal 3).' if sq == 'lead5' else ''),
            fn('core/cancel_d'), f'kill @e[tag={api.TAGS["pat"]}]', sset('#pat', 0), fn('core/stop_move'), fn('core/ground'),
            sset('#ph', PH['lead']), sset('#gk', S.GK[g]), sset('#fl', 0), sset('#rvw', 0),
            sset('#inv', 1), 'tag @s add rlk_mb_inv', BOFF(1), L.cine(False)]
          + ([pend] if sq == 'lead5' else [fn('shield/off')])
          + [*warn_flag(api.ULT60_LETHAL if g == 'a8' else api.ULT5_LETHAL),
             fn(f'core/seq/{sq}' + ('' if sq == 'lead5' else f'_{g}'))])
    w('core/revive/start', [
        f'# After the instant death of G2 (@s = body): she stands {L.num(api.REVIVE["dist"])} b from',
        f'# the player in her stance; {api.REVIVE["wait"]} t later lead_re {{g:"a13"}} -> G2 again (gauge 5/5, the banner).',
        fn('core/cancel_d'), sset('#pat', 0), sset('#ph', PH['lead']), sset('#gk', S.GK['a13']), sset('#sqn', 0), sset('#inv', 1),
        'tag @s add rlk_mb_inv', BOFF(1), fn('shield/off'), *warn(0), fn('core/stop_move'), fn('core/place8'),
        api.rig('look/form/normal'), api.play('idle2'), sset('#rvw', api.REVIVE['wait'])])
    w('core/revive/tick', ['# The revive stance (@s = body): she faces the player; lead_re {g:"a13"} when the wait ran out.',
                           'function rlk:mboss/mv/turn {max:10}', f'scoreboard players remove #rvw {OBJ} 1',
                           f'execute if score #rvw {OBJ} matches ..0 run {fn("core/lead/re_a13")}'])


# ================================================================================================== the gauge, her hit events
HIT_ROLL = (52, -52, 22, -22)           # deg off the horizontal: the slants of core/hit_fx, in turn


def gauge_files(W):
    w = W.w
    G = api.GAUGE
    GAU = api.GAUGE_FP
    cap = f'execute if score {GAU} {OBJ} matches {G["max"] + 1}.. run {sset(GAU, G["max"])}'
    w('core/ev', [
        '# Her hit events of the last tick (@s = body; the first line of a fight-phase tick; the framework\'s mboss/hurt_ev):',
        '# #hpp = her hits that landed (a tier 1 / 2 parry is a landed hit), each charges the gauge; #pp = a perfect parry',
        '# (#mbDodgeOk with #parT tmp 3; a perfect dodge is #parT 0). The events are cleared.',
        f'execute if score #mbHitEv mb matches 1.. unless score #parT tmp matches 1..3 run {fn("core/hit_fx")}',
        f'scoreboard players operation #hpp {OBJ} = #mbHitEv mb',
        f'execute unless score #hpp {OBJ} matches 1.. run {sset("#hpp", 0)}',
        sset('#pp', 0),
        f'execute if score #mbDodgeOk mb matches 1 if score #parT tmp matches 3 run {sset("#pp", 1)}',
        'scoreboard players set #mbHitEv mb 0', 'scoreboard players set #mbDodgeEv mb 0', 'scoreboard players set #mbDodgeOk mb 0',
        f'execute if score #hpp {OBJ} matches 1.. run {fn("core/gauge/hit")}'])
    w('core/hit_fx', [
        '# A hit of hers went through (@s = body; not blocked, not parried): a crimson-white cut across the player\'s body, on the side of the',
        '# camera and clear of the arms, its slant changing from hit to hit (12-22f: until then only the hurt overlay told).',
        f'scoreboard players add #hfx {OBJ} 1',
        f'execute if score #hfx {OBJ} matches {len(HIT_ROLL)}.. run {sset("#hfx", 0)}',
        *[f'execute if score #hfx {OBJ} matches {i} at {S.PLAYER} positioned ~ ~1.1 ~ rotated as {S.PL} positioned ^ ^ ^-0.9 run {ln}'
          for i, r in enumerate(HIT_ROLL) for ln in S.fx_lines('hit_cut', roll=r)]])
    w('core/ev0', ['# Drop her pending hit events (a phase start, the groggy, a gauntlet start): nothing of them charges the gauge.',
                   sset('#hpp', 0), sset('#pp', 0), 'scoreboard players set #mbHitEv mb 0', 'scoreboard players set #mbDodgeEv mb 0',
                   'scoreboard players set #mbDodgeOk mb 0'])
    w('core/gauge/hit', [f'# The gauge + {G["hit"]} per hit of hers that landed (#hpp), at most {G["max"]} (hr_design §1.2).',
                         f'scoreboard players operation #t {OBJ} = #hpp {OBJ}', sset('#t2', G['hit']), f'scoreboard players operation #t {OBJ} *= #t2 {OBJ}',
                         f'scoreboard players operation {GAU} {OBJ} += #t {OBJ}', cap])
    w('core/gauge/pat', [f'# The gauge + {G["pat"]} when a pattern ends (not A6, not U), at most {G["max"]}.',
                         f'scoreboard players add {GAU} {OBJ} {G["pat"]}', cap])


# ================================================================================================== sequences
def seq_runner(W, ctx):
    w = W.w

    def start(name, args=None, sfx=''):
        return [f'# The sequence {name}{" " + str(args) if args else ""} from tick 0 (@s = body).',
                sset('#sqn', S.SEQ_ID[name]), sset('#sq', 0), sset('#sqdone', 0), sset('#sq_sig', 0),
                # round V: the fight's blade edge goes with a locked cutscene, stays through a lead-in (the player moves)
                api.rig('look/blade/edge' if name in ('lead60', 'lead5', 'lead_re') else 'look/blade/off'),
                seq(ctx, name, 'start', args)]
    for name in ('cs1', 'lead60', 'repel', 'lead5', 'last', 'ending'):
        w(f'core/seq/{name}', start(name))
    for g in GAUNT:
        w(f'core/seq/lead_re_{g}', start('lead_re', {'g': f'"{g}"'}))
    tk = ['# A sequence tick of the fight state (@s = body): #sq + 1, seq/<name>/tick, its signal (#sq_sig, read right after the',
          '# tick), its end (#sqdone). The tick a skipped one lands in shows the field in the look it asked for at once.', f'scoreboard players add #sq {OBJ} 1']
    for name in SEQ_FIGHT:
        tk.append(f'execute if score #sqn {OBJ} matches {S.SEQ_ID[name]} run {seq(ctx, name, "tick")}')
    tk += [f'execute if score #sq_sig {OBJ} matches 1.. run {fn("core/sig")}',
           f'execute if score #sq_skd {OBJ} matches 99 run {fn("core/look/now")}',
           'execute unless score #mbSt mb matches 1 run return 0',
           f'execute if score #sqdone {OBJ} matches 1 run {fn("core/seq/end")}']
    w('core/seq/tick', tk)
    w('core/seq/end', ['# A fight-state sequence ended (@s = body): the next step of the chain.',
                       sset('#sqdone', 0),
                       f'execute if score #sqn {OBJ} matches {S.SEQ_ID["cs1"]} run return run {fn("core/lead60/start")}',
                       f'execute if score #sqn {OBJ} matches {S.SEQ_ID["lead60"]} run return run {fn("core/g/start/a8")}',
                       f'execute if score #sqn {OBJ} matches {S.SEQ_ID["repel"]} run return run {fn("core/repel/end")}',
                       f'execute if score #sqn {OBJ} matches {S.SEQ_ID["last"]} run return run {fn("core/last/end")}',
                       f'execute if score #gk {OBJ} matches {S.GK["a8"]} run return run {fn("core/g/start/a8")}',
                       fn('core/g/start/a13')])
    sig = ['# The sequence signal (@s = body, right after the tick that set it; api.SIG): repel hp1..hp3 -> its HP steps (api.COUNTER_PM',
           '# per mille of mhpM, true damage), rest (a skipped repel) -> the steps left, refill -> shield/arm (the gauge 5/5), empty (last) ->',
           '# her HP bar at 0 from now on (#hp0: the bars hook). Reset to 0.',
           f'scoreboard players operation #t {OBJ} = #sq_sig {OBJ}', sset('#sq_sig', 0),
           f'execute if score #t {OBJ} matches {api.SIG["refill"]} run return run {fn("shield/arm")}',
           f'execute if score #t {OBJ} matches {api.SIG["empty"]} run return run {sset("#hp0", 1)}',
           f'execute unless score #sqn {OBJ} matches {S.SEQ_ID["repel"]} run return 0',
           f'execute if score #t {OBJ} matches {api.SIG["rest"]} run return run {fn("core/hp/rest")}',
           f'scoreboard players add #sqh {OBJ} 1']
    for i, v in enumerate(api.COUNTER_PM):
        sig.append(f'execute if score #t {OBJ} matches {api.SIG[f"hp{i + 1}"]} run return run {fn(f"core/hp/pm{v}")}')
    w('core/sig', sig)
    for v in sorted(set(api.COUNTER_PM)):
        w(f'core/hp/pm{v}', [f'# A scripted HP step (@s = body): true damage of {v} per mille of her max HP (physical number).']
          + S.pm_of('#mbTrue', '@s', 'mhpM', v, dst_obj='mb') + [f'scoreboard players set #mbTrueEl mb {api.HIT_EL}',
                                                                  'function rlk:mboss/true_hit'])
    w('core/hp/rest', ['# 반격 장면이 아직 넣지 않은 피해를 한 번에 (@s = 보스의 몸; 건너뛰기 · /reload · 일시정지): #sqh = 이미 들어간 번수.',
                       *[f'execute if score #sqh {OBJ} matches ..{i} run {fn(f"core/hp/pm{v}")}' for i, v in enumerate(api.COUNTER_PM)],
                       sset('#sqh', len(api.COUNTER_PM))])


# ================================================================================================== look requests
def look_files(W):
    w = W.w
    go = ['# A pending look request (#hrLook = api.LOOK_ID; @s any): the arena\'s look job now (no job is running), unless the',
          '# arena already stands in that look (its stamp; a job drops the stamp when it starts, so a cut one runs again).',
          f'scoreboard players operation #lk {OBJ} = #hrLook {OBJ}']
    for look, i in api.LOOK_ID.items():
        job = api.look_job(look)
        if job:
            # V2 (HR-51, D6-02): a pause after a deflect judge / a /reload from CS1 on asked for crimson again on a crimson arena
            # and rewrote it cell for cell (4 slices, ~7.2 k commands); the decor re-look below stays unconditional
            stamp = f'{api.AID}@{api.ARENA["ver"]}:{look}'
            go.append(f'execute if score #hrLook {OBJ} matches {i} unless data storage rlk:mboss {{built_{api.AID}:"{stamp}"}} '
                      f'in minecraft:overworld run {job}')
    # I1b: the decor props follow the look (PLAN §6.3-6.5 "kit props"): the lotus bud / bloom
    for look, i in api.LOOK_ID.items():
        c = K.prop('lotus', look=DECO_LOOK[look])
        if c:
            go.append(f'execute if score #hrLook {OBJ} matches {i} as @e[type=minecraft:item_display,'
                      f'tag={api.TAGS["deco_lotus"]}] run {c}')
    go.append(sset('#hrLook', 0))
    w('core/look/go', go)
    w('core/look', ['# The look request (PLAN §6.6): started at the first tick with no arena job (#mbArBuild 0), so a pause or a',
                    '# reload inside a running job can no longer leave the arena in the wrong look.',
                    f'execute if score #hrLook {OBJ} matches 1.. unless score #mbArBuild mb matches 1.. run {fn("core/look/go")}'])
    job = 'execute if score #mbArBuild mb matches 1.. run function rlk:mboss/arena/job_tick'
    w('core/look/now', ['# 부탁한 모습(#hrLook)으로 이 틱에 다 바꾼다: 건너뛴 장면이 서는 첫 화면부터 들판이 제 빛깔이어야 한다. 모습을 바꾸는 일은 두 조각이고, 도는 일이 있으면 그것부터',
                        '# 마친다. 예약돼 있던 틱은 할 일이 없으면 그냥 돌아온다.', job, job, fn('core/look'), job, job])


# ================================================================================================== helpers
def helper_files(W):
    w = W.w
    BR.runtime(W)                        # round X: core/body, core/guard*, core/sep*, core/isqrt (body.py)
    w('core/stop_move', ['# The body stops gliding (@s = body).', 'execute if entity @s[tag=rlk_mb_mv] run function rlk:mboss/mv/stop'])
    w('core/ground', ['# Back on the floor at once if airborne (a cancelled leap; @s = body): the spot below when mv/ok, else C.',
                      fn('core/stop_move'),
                      f'execute store result score #t {OBJ} run data get entity @s Pos[1] 100',
                      f'execute if score #t {OBJ} matches ..{CY * 100 + 4} run return 0',
                      f'execute at @s positioned ~ {CY} ~ if function rlk:mboss/mv/ok run return run {fn("core/ground_to")}',
                      f'execute positioned as {S.ARENA_M} positioned ~ {CY} ~ run {fn("core/ground_to")}'])
    w('core/ground_to', ['# @s = body, at the floor spot core/ground found: there at once, her model with her (S.RIG_NOW).',
                         '# 스킬에 끊겼으면(#skf) 미끄러져 내려온다.',
                         f'execute if score #skf {OBJ} matches 1.. run return run function rlk:mboss/mv/glide {{t:{api.SKILL["fall"]}}}',
                         'tp @s ~ ~ ~'] + ([S.RIG_NOW] if S.RIG_NOW else []))
    w('core/clamp', ['# @s = a marker on the floor: 0.5 b toward the arena axis until mv/ok passes there (at most 60 steps; the',
                     '# guaranteed fallback is the axis itself).',
                     'execute if function rlk:mboss/mv/ok run return 1',
                     f'scoreboard players add #t4 {OBJ} 1', f'execute if score #t4 {OBJ} matches 60.. run return 0',
                     f'execute facing entity {S.ARENA_M} feet rotated ~ 0 positioned ^ ^ ^0.5 run tp @s ~ ~ ~',
                     f'execute at @s run {fn("core/clamp")}'])
    w('core/dash/probe', [
        '# Dash / leap / blink probe (@s = body, rotated as the direction): the marker rlk_hr_dp walks forward on the floor in',
        '# 0.5 b steps while the next spot passes mv/ok (inside MOVE_R, feet and head free), at most #t steps; #t2 = steps.',
        f'kill @e[type=minecraft:marker,tag={S.PROBE_T}]',
        f'execute positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:{S.tags_nbt(api.TAGS["pat"], S.PROBE_T)}}}',
        f'execute as {S.PROBE_M} run tp @s ~ ~ ~ ~ 0',
        sset('#t2', 0),
        f'execute as {S.PROBE_M} at @s run {fn("core/dash/step")}'])
    w('core/dash/step', ['# One probe step (@s = the probe marker, at / rotated as it).',
                         f'execute if score #t2 {OBJ} >= #t {OBJ} run return 0',
                         'execute positioned ^ ^ ^0.5 unless function rlk:mboss/mv/ok run return 0',
                         'tp @s ^ ^ ^0.5', f'scoreboard players add #t2 {OBJ} 1', f'execute at @s run {fn("core/dash/step")}'])
    d = L.num(api.REVIVE['dist'])
    w('core/place8', [f'# @s = body: to a floor point {d} b from the player (on the player -> her line, else pulled toward the axis',
                      '# until mv/ok passes), facing the player.',
                      'kill @e[type=minecraft:marker,tag=rlk_hr_pl8]',
                      f'execute at {S.PLAYER} facing entity @s feet rotated ~ 0 positioned ^ ^ ^{d} positioned ~ {CY} ~ run summon '
                      f'minecraft:marker ~ ~ ~ {{Tags:{S.tags_nbt("rlk_hr_pl8")}}}',
                      sset('#t4', 0), f'execute as @e[type=minecraft:marker,tag=rlk_hr_pl8,limit=1] at @s run {fn("core/clamp")}',
                      'execute positioned as @e[type=minecraft:marker,tag=rlk_hr_pl8,limit=1] run tp @s ~ ~ ~',
                      'kill @e[type=minecraft:marker,tag=rlk_hr_pl8]', 'function rlk:mboss/mv/face']
      + ([S.RIG_NOW] if S.RIG_NOW else []))


# ================================================================================================== hooks
def hooks(W, ctx):
    w = W.w
    present = ctx.present
    w('on_hit', [
        '# Hook on_hit (@s = body inside combat/apply, before apply_mods; scores only): a hit while she recovers / idles feeds the',
        '# counter trigger. HA-02: none of it while the balance groggy runs (grgT; the punish window queues no reaction).',
        f'# A6 HOOK: the skill trigger is the score #a6q {OBJ} (1 = run ai/a6 at the next fight tick, core/fp). roguelike/ set it',
        '# here for a character skill / burst hit (#skillDmg tmp 1). 이 꾸러미에서는 아무도 세우지 않는다: A6 는 무적이 되어 등 뒤로 순간이동하는',
        '# 회피라, 패턴을 끊는 베타 스킬과 반대다.',
        '# 스킬: 스킬의 코어가 combat/apply 앞에서 세우고 바로 뒤에 0 으로 되돌리는 점수. #skillDmg tmp 1 = 끊고 비틀거린다, #skDown tmp 1 = 넉다운까지,',
        '# 2 = 강제 넉다운까지(버스트 스킬), #skShield tmp <n> = 실드 게이지 n 칸. 넉다운으로 누워 있는 동안의 타격은 반격도 움찔도 부르지 않고 다시 끊지도',
        '# 않는다. 강제 넉다운만 받는다(누운 시간을 다시 세거나, 일어나던 중이면 다시 넘어진다: core/kd/again).',
        f'execute if score #skillDmg tmp matches 1 if score #skShield tmp matches 1.. run scoreboard players operation #sks {OBJ} += #skShield tmp',
        f'execute if score @s grgT matches 1.. run return 0',
        f'execute if score #kd {OBJ} matches 1.. if score #skillDmg tmp matches 1 if score #skDown tmp matches 2.. run return run {fn("core/skc/hit")}',
        f'execute if score #kd {OBJ} matches 1.. run return 0',
        f'execute if score #skillDmg tmp matches 1 run return run {fn("core/skc/hit")}',
        f'execute if score #pat {OBJ} matches 0 if score #ph {OBJ} matches {PH["p1"]} run {fn("core/hit_rec")}',
        f'execute if score #pat {OBJ} matches 0 if score #ph {OBJ} matches {PH["p2"]} run {fn("core/hit_rec")}'])
    w('incoming', ['# Hook incoming (@s = body inside combat/apply_mods; the framework floor runs after it): no damage multiplier',
                   '# (no resistance: physical hits only in this pack; the down window takes normal damage, PLAN §3.5).'])
    # pause / resume
    pause = ['# Hook pause (the fight froze: dead, reviving, a menu, no player; @s = body): the kit cards go; a pattern\'s own pause;',
             '# a running gauntlet is cancelled (hazards, ghost, the banner off) and restarts at resume through lead_re {g} from T0',
             '# with the gauge 5/5 (hr_design §1.5); a judged result is kept: after its fatal the revive stance, after the judged',
             '# deflect its counter scene, after the judged G1 fail P2 at once (#grs 4), a lethal gauntlet paused past its last cut with',
             '# segments left: its fail at the resume (#grs 5). A locked cutscene never resumes in the middle (§3.6; the lock is',
             '# released by the framework, no module tick requests it): CS0 / CS1 / the repel / last go to their end state at resume,',
             '# a lead-in restarts from 0 (#grs 6-9, core/seq/pause). What her cut left in the air goes too (the light on the blade',
             '# itself stays), except in the death scene, where the cut that killed the player stands still with her (12-22f: a world',
             '# left in the middle of a cut and opened with a newer version showed the old cards, whose models the pack no longer has).']
    pause += [x for x in (K.fixed('clear'),) if x]
    pause.append('execute unless entity @a[tag=player,scores={dead=1}] run kill @e[type=minecraft:item_display,tag=rlk_hr_tr,tag=!rlk_hr_trb]')
    resume = ['# Hook resume (@s = body): a pattern\'s own resume; what the pause left (#grs): the gauntlet\'s restart (1), the revive',
              '# stance (2), the counter scene (3), P2 after the judged G1 fail (4), the pending lethal fail (5), CS1\'s end state (6), the',
              '# counter scene\'s end state (7), the lead-in again (8), CS0\'s end state (9).']
    for k in present:
        if k not in GAUNT and ctx.pat_file(W, k, 'pause'):
            pause.append(f'execute if score #pat {OBJ} matches {TID[k]} run {fn(f"p/{k}/pause")}')
        if k not in GAUNT and ctx.pat_file(W, k, 'resume'):
            resume.append(f'execute if score #pat {OBJ} matches {TID[k]} run {fn(f"p/{k}/resume")}')
    pause.append(f'execute if score #pat {OBJ} matches {min(TID[g] for g in GAUNT)}.. run {fn("core/g/pause")}')
    pause.append(f'execute if score #sqn {OBJ} matches 1.. if score #grs {OBJ} matches 0 run {fn("core/seq/pause")}')
    resume += [f'execute if score #grs {OBJ} matches 1 if score #gk {OBJ} matches {S.GK["a8"]} run {fn("core/lead/re_a8")}',
               f'execute if score #grs {OBJ} matches 1 if score #gk {OBJ} matches {S.GK["a13"]} run {fn("core/lead/re_a13")}',
               f'execute if score #grs {OBJ} matches 2 run {fn("core/revive/start")}',
               f'execute if score #grs {OBJ} matches 3 run {fn("core/repel/start")}',
               *grs_go(), *seq_hold('#grs'),
               f'execute if score #grs {OBJ} matches 6 run {fn("core/re/cs1")}',
               f'execute if score #grs {OBJ} matches 7 run {fn("core/re/repel")}',
               f'execute if score #grs {OBJ} matches 8 run {fn("core/re/lead")}',
               f'execute if score #grs {OBJ} matches 9 run {fn("core/intro/reload")}',
               sset('#grs', 0)]
    w('core/seq/pause', [
        '# A sequence was running when the fight froze (@s = body): what resume does (#grs). CS0 (also its replay) -> 9;',
        '# CS1 -> 6; the repel, last -> 7; a lead-in -> 8.',
        f'execute if score #sqn {OBJ} matches {S.SEQ_ID["intro"]} run return run {sset("#grs", 9)}',
        f'execute if score #sqn {OBJ} matches {S.SEQ_ID["cs1"]} run return run {sset("#grs", 6)}',
        f'execute if score #sqn {OBJ} matches {S.SEQ_ID["repel"]} run return run {sset("#grs", 7)}',
        f'execute if score #sqn {OBJ} matches {S.SEQ_ID["last"]} run return run {sset("#grs", 7)}',
        f'execute if score #sqn {OBJ} matches {S.SEQ_ID["lead60"]} run return run {sset("#grs", 8)}',
        f'execute if score #sqn {OBJ} matches {S.SEQ_ID["lead5"]} run return run {sset("#grs", 8)}',
        f'execute if score #sqn {OBJ} matches {S.SEQ_ID["lead_re"]} run return run {sset("#grs", 8)}'])
    w('pause', pause)
    w('resume', resume)
    gp = ['# A gauntlet paused (@s = body): cancelled now; what resume does (#grs). F1: the judged A8 fail -> P2 (4, HR-01);',
          '# a lethal gauntlet past its last counting cut with pips left -> the fail pending (5, HR-07); a test\'s forced fail',
          '# (#pipoff) ends here (HR-06). Already cancelled (a /reload while the pause lasts: core/re/g): the first pause\'s',
          '# #grs stands (the shield and the clock are gone by now).',
          f'execute if score #pat {OBJ} matches 0 run return 0',
          sset('#grs', 1),
          f'execute if score #gres {OBJ} matches 1 run {sset("#grs", 3)}',
          f'execute if score #gres {OBJ} matches 2 if score #gk {OBJ} matches {S.GK["a13"]} run {sset("#grs", 2)}']
    if not api.ULT60_LETHAL:
        gp.append(f'execute if score #gres {OBJ} matches 2 if score #gk {OBJ} matches {S.GK["a8"]} run {sset("#grs", 4)}')
    for g in GAUNT:
        if LETHAL[g]:
            gp.append(f'execute if score #gres {OBJ} matches 0 if score #gk {OBJ} matches {S.GK[g]} if score {api.PIPS_FP} {OBJ} '
                      f'matches 1.. if score #pt {OBJ} matches {PEND_T[g]}.. run {sset("#grs", 5)}')
    w('core/g/pause', gp + [sset('#pipoff', 0),
                            fn('core/cancel_d'), sset('#pat', 0), sset('#pt', 0), sset('#done', 0), fn('shield/off'), *warn(0),
                            fn('core/stop_move'), fn('core/ground'), api.rig('look/form/normal'),
                            f'tag @s remove {api.TAGS["ghost"]}'])
    if any(LETHAL.values()):
        fnow = ['# F1 (HR-07, lead decision 11-05): the pending fail of a lethal gauntlet (#grs 5: paused / reloaded after its last',
                '# counting cut with pips left; @s = body, the player back and alive): the gauntlet\'s fail now (p/<g>/fail: the',
                '# instant death staged, ult/fatal as the player), then what follows the fatal there: A13 ->',
                '# the revive stance (lead_stand -> A13 again); A8 (ULT60_LETHAL) -> lead_stand {g:"a8"} (its clock held one tick).',
                sset('#grs', 0)]
        for g in GAUNT:
            if not LETHAL[g]:
                continue
            fail = fn(f'p/{g}/fail') if ctx.pat_file(W, g, 'fail') else f'execute as {S.PL} run {api.shield("fatal")}'
            fnow.append(S.gate(f'if score #gk {OBJ} matches {S.GK[g]}', fail))
            if g == 'a13':
                fnow.append(f'execute if score #gk {OBJ} matches {S.GK[g]} run return run {fn("core/revive/start")}')
            else:
                fnow += [f'execute if score #gk {OBJ} matches {S.GK[g]} run {fn("core/lead/re_a8")}',
                         f'execute if score #gk {OBJ} matches {S.GK[g]} run {sset("#sq", -1)}']
        w('core/g/fail_now', fnow)
    # stop everything of the fight state
    cancels = []
    for name in api.SEQS:
        cancels.append(f'execute if score #sqn {OBJ} matches {S.SEQ_ID[name]} run {seq(ctx, name, "cancel")}')
    w('core/stop_all', ['# Every state of the fight stops (death, cleanup, tests; any executor): the pattern / gauntlet, the running',
                        '# sequence, the pattern hazards and markers, the glide (the gauge is kept: death_start / cleanup empty it).',
                        fn('core/cancel_d')] + cancels
      + [sset('#pat', 0), sset('#pt', 0), sset('#done', 0), sset('#sqn', 0), sset('#sqdone', 0), sset('#sq_sig', 0),
         sset('#rvw', 0), sset('#grs', 0), sset('#rp', 0), sset('#ppf', 0), sset('#ultq', 0), sset('#hp0', 0),
         *[sset(x, 0) for x in ('#skc', '#skd', '#sks', '#skf', '#kd', '#kdRe', '#kda', '#kdm')],
         f'kill @e[tag={api.TAGS["pat"]}]', f'kill @e[tag={api.TAGS["cut"]}]', f'kill @e[type=minecraft:marker,tag={S.LOCK_T}]',
         f'execute as {S.BODY[:-1]},tag=rlk_mb_mv] run function rlk:mboss/mv/stop'])
    w('death_start', [
        '# Hook death_start (@s = body; the lethal hit: the framework cleared its libraries, hid the bars, stopped the music):',
        '# every fight state stops, the kit cards go, cine off, the ending CS4 (seq/ending; scarlet/: no reward roll, no coda).',
        fn('core/stop_all'), fn('shield/off')] + [x for x in (K.fixed('clear'),) if x] + [
        *warn(0), L.cine(False), 'scoreboard players set #mbFloor mb 0', sset('#ph', PH['death']), sset('#hud', 0),
        fn('core/stop_move'), fn('core/ground'), fn('core/seq/ending')])
    w('death_tick', [
        f'# Hook death_tick (@s = body, #mbT 1.. until cur.death = H + {api.END_TAIL["len"] + 2}): the ending on #sq with its tail',
        f'# (the held H pose, the black over it, the player\'s own view and the hand-back under the black at H + {api.END_TAIL["release"]}); the framework\'s death',
        '# finish follows (scarlet/: no coda).',
        f'scoreboard players add #sq {OBJ} 1',
        f'execute if score #sqn {OBJ} matches {S.SEQ_ID["ending"]} run {seq(ctx, "ending", "tick")}',
        f'execute if score #sq_sig {OBJ} matches 1.. run {sset("#sq_sig", 0)}',
        fn('core/look'), api.rig('tick')])
    kills = [f'kill @e[tag={t}]' for t in TAGS_ALL if t != api.TAGS['ghost']] + \
        [f'tag @e[tag={api.TAGS["ghost"]}] remove {api.TAGS["ghost"]}']
    # F3 (HR-05): every fake player of objective hr goes, not only the core's (S.FP): the patterns' #<key>_*, the ghost
    # helpers' #g_* / #r2_*, the sequences' #sq_* (contract §2 prefixes), and storage seq.* (seq.g of lead_stand) goes with
    # core.* (scarlet/: no reward event scores to keep any more)
    resets = [f'scoreboard players reset * {OBJ}']
    cl = ['# Hook cleanup (no executor; idempotent; won / cancel / defeat / map change): every state, hazard and marker of the',
          '# module, the kit cards and HUD, the rig, every rlk_hr_* entity, every fake player of objective hr (init / spawn make',
          '# them again) and storage core.* / seq.*. The framework flags of the module go too: #mbNpOwn (her own flashes) and',
          '# #mbBalOff (FN-bal).',
          fn('core/stop_all'), f'scoreboard players set {api.NP_OWN[0]} {api.NP_OWN[1]} 0',
          f'scoreboard players set {api.BAL_OFF[0]} {api.BAL_OFF[1]} 0']
    for name in api.SEQS:
        cl.append(seq(ctx, name, 'cancel'))
    cl += [x for x in (K.fixed('clear'),) if x] + S.hud('clear') + warn(0) + [at_body(api.rig('kill'))] + kills + resets \
        + [f'data remove storage {api.STORAGE} core', f'data remove storage {api.STORAGE} seq']
    w('cleanup', cl)
    un = ['# Hook uninstall (no executor; every enabled module): the kit, the rig, every rlk_hr_* entity, objective hr, storage',
          '# rlk:hr.']
    un += [x for x in (K.fixed('uninstall'), api.rig('uninstall')) if x] + kills + [f'scoreboard objectives remove {OBJ}'] \
        + [f'data remove storage {api.STORAGE} {k}' for k in sorted(api.STORAGE_KEYS)]
    w('uninstall', un)
    # reload
    w('reload', [
        '# Hook reload (@s = body after /reload: the rig parts, hazards, markers, props and kit cards are gone; scores are kept).',
        '# hr_design §3.6: CS0 -> its end; CS1 -> its end state -> lead60 from 0; a lead-in -> restarted from 0; a gauntlet -> as',
        '# pause (lead_re {g}); the repel -> its end (the rest of the HP steps, then P2), last -> the kill; a P1 / P2 pattern ->',
        '# cancelled + the recovery. (The death state never gets here: the framework finishes it at once.)',
        fn('init'), api.rig('init'), api.rig('spawn'), sset('#lock', 0), fn('core/deco_re'),
        f'execute if score #ph {OBJ} matches {PH["intro"]} run return run {fn("core/intro/reload")}',
        f'execute if score #ph {OBJ} matches {PH["death"]} run return 0',
        fn('core/looks'),
        f'execute if score #rp {OBJ} matches 1 run {fn("core/replay/end")}',
        f'execute if score #ph {OBJ} matches {PH["p1"]} if score #pat {OBJ} matches 1.. run {fn("core/cancel_pat")}',
        f'execute if score #ph {OBJ} matches {PH["p2"]} if score #pat {OBJ} matches 1.. run {fn("core/cancel_pat")}',
        f'execute if score @s grgT matches 1.. run {fn("core/grog_re")}',
        f'execute if score #kd {OBJ} matches 1.. run {fn("core/kd/re")}',
        f'execute if score #ph {OBJ} matches {PH["cs1"]}.. run {fn("core/re/look")}',
        f'execute if score #ph {OBJ} matches {PH["cs1"]} run return run {fn("core/re/cs1")}',
        f'execute if score #ph {OBJ} matches {PH["lead60"]} run return run {fn("core/re/lead")}',
        f'execute if score #ph {OBJ} matches {PH["a8"]} run return run {fn("core/re/g")}',
        f'execute if score #ph {OBJ} matches {PH["a13"]} run return run {fn("core/re/g")}',
        f'execute if score #ph {OBJ} matches {PH["cs2"]} run return run {fn("core/re/repel")}',
        f'execute if score #ph {OBJ} matches {PH["cs3"]} run return run {fn("core/re/repel")}',
        f'execute if score #ph {OBJ} matches {PH["lead"]} run return run {fn("core/re/lead")}'])
    w('core/re/look', ['# After a reload from CS1 on: the crimson look requested again (a job cut by the reload is redone).']
      + look_req('crimson'))
    w('core/re/cs1', ['# /reload or a pause in CS1: its end state (crimson, phase p2, music 2, the bars shown) = lead60 from tick 0.',
                      seq(ctx, 'cs1', 'cancel'), sset('#sqn', 0), api.rig('look/phase/p2'), *look_req('crimson'), api.music_to(2),
                      fn('core/lead60/start'), sset('#sq', -1)])
    w('core/re/g', ['# /reload in a gauntlet: as a pause (cancelled, the darkness lifted), then at once its restart (F1: or P2 after',
                    '# the judged A8 fail; a pending lethal fail lands now when the player is back and alive, else at the resume).',
                    fn('core/g/pause'),
                    f'execute if score #grs {OBJ} matches 1 if score #gk {OBJ} matches {S.GK["a8"]} run {fn("core/lead/re_a8")}',
                    f'execute if score #grs {OBJ} matches 1 if score #gk {OBJ} matches {S.GK["a13"]} run {fn("core/lead/re_a13")}',
                    f'execute if score #grs {OBJ} matches 2 run {fn("core/revive/start")}',
                    f'execute if score #grs {OBJ} matches 3 run {fn("core/repel/start")}', *grs_go(reload=True), *seq_hold('#grs'),
                    (f'execute unless score #grs {OBJ} matches 5 run {sset("#grs", 0)}' if any(LETHAL.values()) else sset('#grs', 0))])
    rest = ['# /reload or a pause in a counter scene: its end state. last: the lethal hit -> the ending; the repel: the HP steps it had not applied',
            '# yet, balance + 3, P2.',
            f'execute if score #ph {OBJ} matches {PH["cs3"]} run {seq(ctx, "last", "cancel")}',
            f'execute if score #ph {OBJ} matches {PH["cs3"]} run {sset("#sqn", 0)}',
            f'execute if score #ph {OBJ} matches {PH["cs3"]} run return run {fn("core/last/end")}',
            seq(ctx, 'repel', 'cancel'), sset('#sqn', 0), L.cine(False), fn('core/hp/rest'), fn('core/bal/repel'), fn('core/p2/from_repel')]
    w('core/re/repel', rest)
    w('core/re/lead', ['# /reload or a pause in a lead-in / the revive stance: the lead-in again from 0, its clock held one tick.',
                       fn('core/re/lead_go'), sset('#sq', -1)])
    w('core/re/lead_go', ['# Which lead-in starts again (@s = body).',
                          f'execute if score #rvw {OBJ} matches 1.. run return run {fn("core/lead/re_a13")}',
                          f'execute if score #ph {OBJ} matches {PH["lead60"]} run return run {fn("core/re/lead60")}',
                          f'execute if score #sqn {OBJ} matches {S.SEQ_ID["lead5"]} run return run {fn("core/lead/a13")}',
                          f'execute if score #gk {OBJ} matches {S.GK["a8"]} run return run {fn("core/lead/re_a8")}',
                          fn('core/lead/re_a13')])
    w('core/re/lead60', ['# lead60 again from tick 0.', seq(ctx, 'lead60', 'cancel'), sset('#sqn', 0), fn('core/lead60/start')])
    # bars: the under bar
    w('bars', ['# Hook bars (@s = body, every tick in intro / fight while the bars are on): the under bar = the 5-segment gauge',
               '# (electro) from control to the ending; nothing while the module HUD is off (#hud 0: CS1). The HP bar fills over the',
               '# first 30 t of the fight (mboss/bars_ramp: its intro ramp, here at control, the bars being off in CS0). #hp0: the scene `last`',
               '# has struck her down: the bar is empty, whatever she really has left until its last tick.',
               'execute if score #mbSt mb matches 1 if score #mbT mb matches ..29 run function rlk:mboss/bars_ramp',
               f'execute if score #hp0 {OBJ} matches 1 run scoreboard players set #buHp bu 0',
               f'execute if score #hud {OBJ} matches 0 run return 0',
               f'execute if score #mbSt mb matches 1 run {fn("hud/bar_shield")}'])
    # the intro replay (test 30 / 35)
    w('core/replay/start', ['# Test 30 / 35: the intro again in the fight (@s = body, invulnerable), then the fight goes on.',
                            fn('core/cancel_pat0'), fn('core/deco_seat'),
                            f'tp @s {api.xyz(api.SEAT_POS)} {L.num(yaw_to(api.SEAT_POS, api.MOON_POS))} 0',
                            *([S.RIG_NOW] if S.RIG_NOW else []),
                            sset('#rp', 1), sset('#inv', 1), sset('#sqn', S.SEQ_ID['intro']), sset('#sq', 0), sset('#sqdone', 0),
                            api.bars(0), api.rig('look/blade/off'), seq(ctx, 'intro', 'start')])      # (the fight's bright edge is not on the blade in a cutscene)
    w('core/replay/tick', [f'scoreboard players add #sq {OBJ} 1', seq(ctx, 'intro', 'tick'), sset('#sq_sig', 0),
                           f'execute if score #sqdone {OBJ} matches 1 run return run {fn("core/replay/end")}',
                           f'execute if score #sq {OBJ} matches {INTRO_LEN + 2}.. run {fn("core/replay/end")}'])
    w('core/replay/end', [seq(ctx, 'intro', 'cancel'), sset('#rp', 0), sset('#sqn', 0), sset('#sq', 0),
                          sset('#sqdone', 0), sset('#skp', 0), api.bars(1), *seat_gone(),
                          f'execute if score #ph {OBJ} matches {PH["p1"]} run {sset("#inv", 0)}',
                          f'execute if score #ph {OBJ} matches {PH["p2"]} run {sset("#inv", 0)}',
                          fn('core/looks'), fn('ai/rec_start')])


# ================================================================================================== tests
def tests(W, ctx):
    w = W.w
    present = ctx.present
    w('test', ['# Hook test {id:N} (as the player, /function rlk:boss/test/pattern {id:N}); the list: test/help.',
               f'$scoreboard players set #tst {OBJ} $(id)', at_body(fn('test/run')),
               '# A command runs after this tick\'s hook: a clip the test queued gets its rig tick here, as it does when the AI starts a',
               '# pattern inside the hook. Without it her body was one tick behind the pattern clock (the blade\'s light ran ahead of the blade).',
               f'execute as {S.BODY} at @s if score @s hrRigT matches -1 run {api.rig("tick")}'])
    run = ['# @s = body: the test #tst (api.TEST_IDS).']
    GAU = api.GAUGE_FP
    for k in present:
        if k in GAUNT:
            continue
        run.append(f'execute if score #tst {OBJ} matches {TID[k]} run return run {fn(f"test/go/{k}")}')
        need_p2 = [f'execute unless score #ph {OBJ} matches {PH["p2"]} run {fn("test/p2")}'] if k in api.P2 else []
        if k == 'ult':
            # test 12: the gauge full, rings now, ult follows (ult is never started alone)
            w(f'test/go/{k}', [f'# Test {TID[k]}: the gauge full, RINGS now, ULT follows.', f'execute unless function {NS}core/force run return 0',
                               fn('core/ult_go')])
            continue
        w(f'test/go/{k}', [f'# Test {TID[k]}: {k.upper()} now.', f'execute unless function {NS}core/force run return 0']
          + need_p2 + [fn(f'core/start/{k}')])
    w('core/ult_go', [f'# The gauge is full (or a test / lock): RINGS now with ULT to follow (@s = body; #ultq; the gauge close is over).',
                      sset(GAU, api.GAUGE['max']), sset('#ai_uc', 0), fn('core/start/rings'), sset('#ultq', 1)])
    table = {19: 'test/groggy', 20: 'test/cs1', 21: 'test/a8', 22: 'test/a8_0', 23: 'test/a8_fail', 24: 'test/repel', 26: 'test/lead',
             27: 'test/a13', 28: 'test/a13_0', 29: 'test/a13_fail', 30: 'test/intro', 32: 'test/look_crimson',
             33: 'test/p2', 34: 'test/hp5', 35: 'test/skip100', 36: 'test/cs1_skip', 37: 'test/gauge', 38: 'test/bal1',
             39: 'test/kd', 40: 'test/skc', 41: 'test/kd2', 42: 'test/repel_skip', 43: 'test/last_skip', 44: 'test/ending_skip',
             80: 'test/floor', 99: 'test/hold'}
    assert set(table) | {TID[k] for k in api.P1 + api.P2 if k not in GAUNT} == set(api.TEST_IDS), sorted(set(api.TEST_IDS) ^ (set(table) | {TID[k] for k in api.P1 + api.P2 if k not in GAUNT}))
    for tid, rel in table.items():
        run.append(f'execute if score #tst {OBJ} matches {tid} run return run {fn(rel)}')
    w('test/run', run)
    w('core/force', [
        '# Tests: make the fight state ready for a forced step (@s = body): the intro ends, whatever runs stops (pattern,',
        '# gauntlet, sequence, replay), cine off, balance damage on again. Returns 1.',
        f'execute if score #mbSt mb matches 0 run {fn("core/intro/done")}',
        fn('core/stop_all'), L.cine(False), f'scoreboard players set {api.BAL_OFF[0]} {api.BAL_OFF[1]} 0',
        fn('core/stop_move'), fn('core/ground'), sset('#lock', 0),
        f'execute if score #ph {OBJ} matches {PH["p1"]} run {sset("#inv", 0)}',
        f'execute if score #ph {OBJ} matches {PH["p2"]} run {sset("#inv", 0)}', 'return 1'])
    prep = ['# The chain context from P2 on (tests; @s = body): the 5 % floor, the bars and the module HUD on, phase p2 looks,',
            '# music 2, the crimson look.', f'scoreboard players operation #mbFloor mb = #fl5 {OBJ}', api.bars(1), sset('#hud', 1),
            sset('#fl', 0), sset('#ph', PH['p2']), fn('core/looks'), api.music_to(2)] + look_req('crimson')
    w('test/prep', prep)
    w('test/groggy', ['# Test 19: the balance groggy now (her 12 pips taken at once; pending when bal_ok refuses).',
                      'function rlk:bal/hit {n:12}'])
    w('test/cs1', ['# Test 20: CS1 -> lead60 -> G1 now.', f'execute unless function {NS}core/force run return 0', sset('#fl', 0),
                   fn('core/cs1/start')])
    w('test/cs1_skip', ['# Test 36: CS1 now, skipped at its tick 100.', f'execute unless function {NS}core/force run return 0', sset('#fl', 0),
                        fn('core/cs1/start'), sset('#skp', 100)])
    for tid, g, gz, off in ((21, 'a8', None, 0), (22, 'a8', 0, 0), (23, 'a8', None, 1), (27, 'a13', None, 0), (28, 'a13', 0, 0),
                            (29, 'a13', None, 1)):
        name = {None: g, 0: f'{g}_0'}[gz] if not off else f'{g}_fail'
        what = {None: '5/5', 0: 'with the gauge at 0 (the deflect)'}[gz] if not off else 'that fails (no segment can go)'
        w(f'test/{name}', [f'# Test {tid}: {g.upper()} now, {what}.', f'execute unless function {NS}core/force run return 0',
                           fn('test/prep'), fn('shield/arm')] + ([sset(GAU, 0)] if gz == 0 else [])
          + [sset('#pipoff', off), sset('#gk', S.GK[g]), fn(f'core/g/start/{g}')])
    w('test/repel', ['# Test 24: the repel now (then P2).', f'execute unless function {NS}core/force run return 0',
                     fn('test/prep'), sset('#gk', S.GK['a8']), fn('core/repel/start')])
    # (#skp: seq/lib/skipin; core/stop_all, which the kill runs before the ending, leaves it alone)
    w('test/repel_skip', ['# Test 42: the repel now, skipped at its tick 60.', f'execute unless function {NS}core/force run return 0',
                          fn('test/prep'), sset('#gk', S.GK['a8']), fn('core/repel/start'), sset('#skp', 60)])
    w('test/last_skip', ['# Test 43: the last counter scene now, skipped at its tick 60, then the ending.', f'execute unless function {NS}core/force run return 0',
                         fn('test/prep'), sset('#gk', S.GK['a13']), fn('core/repel/start'), sset('#skp', 60)])
    w('test/ending_skip', ['# Test 44: the ending now (the kill), skipped at its tick 100.', f'execute unless function {NS}core/force run return 0',
                           fn('test/prep'), sset('#gk', S.GK['a13']), sset('#skp', 100), fn('core/last/end')])
    w('test/lead', ['# Test 26: lead5 -> G2.', f'execute unless function {NS}core/force run return 0', fn('test/prep'),
                    sset('#pipoff', 0), fn('core/lead/a13')])
    # the replay hands the fight back to P1 / P2 only, so it refuses elsewhere
    p12 = f'execute unless score #ph {OBJ} matches {PH["p1"]} unless score #ph {OBJ} matches {PH["p2"]} run return 0'
    w('test/intro', ['# Test 30: the intro again (invulnerable); only in P1 / P2.', p12, f'execute unless function {NS}core/force run return 0',
                     fn('core/replay/start')])
    w('test/skip100', [f'# Test 35: the intro again, skipped at its tick 100; only in P1 / P2.', p12,
                       f'execute unless function {NS}core/force run return 0', fn('core/replay/start'), sset('#skp', 100)])
    w('test/look_crimson', ['# Test 32: the crimson look.', *look_req('crimson'), sset('#lk', api.LOOK_ID['crimson'])])
    w('test/p2', ['# Test 33: P2 now (CS1 / G1 skipped).', f'execute unless function {NS}core/force run return 0', fn('test/prep'),
                  fn('core/p2/from_fail')])
    w('test/gauge', [f'# Test 37: the gauge full ({api.GAUGE["max"]}): the next near / mid decision is RINGS -> ULT.',
                     f'execute if score #mbSt mb matches 0 run {fn("core/intro/done")}', sset(GAU, api.GAUGE['max'])])
    w('test/bal1', ['# Test 38: her balance = 1 pip (the next perfect parry breaks her).',
                    f'execute if score #mbSt mb matches 0 run {fn("core/intro/done")}',
                    'execute if score @s grgT matches 1.. run return 0', 'tag @s remove rlk_bal_pend',
                    'scoreboard players set @s bal 1', 'scoreboard players operation @s balT = #rd3 bal', 'function rlk:bal/ui/draw'])
    # 스킬 없이 스킬에 맞은 것처럼: 도는 패턴을 멈추지 않고 부르므로 끊기는 모습을 볼 수 있다. 실제 타격이 들어가지 않는 때(무적 · 그로기)에는 아무 일도 없다
    lands = [f'execute if score #mbSt mb matches 0 run {fn("core/intro/done")}', 'execute if entity @s[tag=rlk_mb_inv] run return 0',
             'execute if score @s grgT matches 1.. run return 0']
    skill = lands + [f'execute if score #kd {OBJ} matches 1.. run return 0']
    w('test/kd', ['# Test 39: 넉다운(다시 넘어지지 않는 틱은 없던 것으로 한다).', *skill, sset('#kdRe', 0), sset('#skc', 1), sset('#skd', 1)])
    w('test/skc', ['# Test 40: 스킬로 끊기(도는 패턴을 끊고 비틀거린다).', *skill, sset('#skc', 1)])
    w('test/kd2', ['# Test 41: 강제 넉다운(버스트 스킬의 것). 39 와 달리 다시 넘어지지 않는 틱(#kdRe)을 그대로 둔 채 넘어뜨리고, 넉다운 중에도 듣는다.', *lands,
                   sset('#skc', 1), sset('#skd', 2)])
    w('test/hp5', ['# Test 34: HP = the 5 % floor + 1.', f'execute if score #mbSt mb matches 0 run {fn("core/intro/done")}',
                   f'scoreboard players operation @s mhpC = #fl5 {OBJ}', 'scoreboard players add @s mhpC 1'])
    w('test/floor', ['# Test 80: HP = the next floor + 1 (P1: 60 %, later 5 %).', f'execute if score #mbSt mb matches 0 run {fn("core/intro/done")}',
                     f'execute if score #ph {OBJ} matches {PH["p1"]} run scoreboard players operation @s mhpC = #fl60 {OBJ}',
                     f'execute unless score #ph {OBJ} matches {PH["p1"]} run scoreboard players operation @s mhpC = #fl5 {OBJ}',
                     'scoreboard players add @s mhpC 1'])
    w('test/hold', ['# Test 99: hold / release the AI (a running pattern finishes).',
                    f'execute if score #lock {OBJ} matches 1 run return run {sset("#lock", 0)}', sset('#lock', 1)])
    rows = [H.head('/function rlk:boss/test/pattern {id:…}', f'{api.NAME} 시험 번호'.strip())]
    for tid, name in api.TEST_HELP_NAMES.items():
        key = api.TEST_IDS[tid]
        if key in api.P1 + api.P2 and key not in present:
            continue
        rows.append(H.row(f'/function rlk:boss/test/pattern {{id:{tid}}}', tid, name))
    locks = [i for i in api.LOCK_IDS if api.TEST_IDS[i] in present]
    rows.append(H.note(f'lock {{id:{",".join(str(i) for i in locks)}}}: 그 패턴만 반복 · {{id:0}} 해제'))
    w('test/help', rows)


# ================================================================================================== stand-ins: sequences
def stand_in_seqs(W, ctx):
    """core/sq/<name>/{start,tick,cancel} for every sequence S2b's seq.SERVICES does not provide yet: the
    clip(s), the length, the title / music at their events, the look requests, the signals (#sq_sig), the banner where
    the gauntlet's fail is lethal (#warn)."""
    w = W.w
    E = api.ev

    def refill_fx():
        """The refill beat's effect + sound (the sequence's; here for the stand-ins): the shards fly in round her chest."""
        return S.fx('shield_refill', [part(S.DUST['lilac'], 0.5, 0.6, 0.5, 0.05, 20)], pos=f'{S.AT_BODY} positioned ~ ~1.1 ~') \
            + S.snd('shield_refill')

    def evs_of(name):
        d = {}
        if name == 'intro':
            n0 = api.CLIPS['intro'][0]
            d[n0] = [api.play('intro_end')] + S.line(11)
            d[n0 + E('intro_end', 'draw')] = her_title()
            d[n0 + E('intro_end', 'music')] = [api.music_to(1), 'kill @e[tag=rlk_hr_deco_seat_rock]']
            d[E('intro', 'turn')] = ['function rlk:mboss/mv/face']
            for t in range(E('intro', 'l6'), E('intro', 'l10') + 1, 12):
                d.setdefault(t, []).append(fn('core/sq/intro/walk'))
        elif name == 'cs1':
            d[E('cs1', 'recolour')] = [api.rig('look/phase/p2')] + look_req('crimson')
            d[E('cs1', 'music')] = [api.music_to(2)]
        elif name == 'lead60':
            d[1] = refill_fx() + (warn(1) if api.ULT60_LETHAL else [])
        elif name == 'repel':
            for i, e in enumerate(api.COUNTER_EV):
                d[E('repel', e)] = [sset('#sq_sig', api.SIG[f'hp{i + 1}'])]
        elif name == 'last':
            d[E('last', 'cut')] = [sset('#sq_sig', api.SIG['empty'])]
        elif name in ('lead5', 'lead_re'):
            # hr_design §3.3: the refill beat (gauge 5/5) + the warning banner while the gauntlet's fail is lethal (#warn)
            d[E(name, 'refill')] = [sset('#sq_sig', api.SIG['refill'])] + refill_fx() \
                + [S.gate(f'if score #warn {OBJ} matches 1', x) for x in warn(1)]
        elif name == 'ending':
            d[E('ending', 'music')] = [api.music(3)]
        return {t: [x for x in v if x] for t, v in d.items() if [x for x in v if x]}

    for name in api.SEQS:
        if name in ctx.services:
            continue
        ln = api.SEQ_LEN[name]
        args = api.SEQ_ARGS.get(name, {})
        start = [f'# Stand-in sequence {name} (S2b\'s seq.py has none yet): the clip, {ln} t, the beats the core and the tests need.']
        if args:
            k = sorted(args)[0]
            start.append(f'$data modify storage {api.STORAGE} core.sq.{k} set value "$({k})"')
        start.append(sset('#sqdone', 0))
        start.append(api.play(api.SEQ_CLIPS[name][0]))
        if name == 'repel':
            # the gold deflect of its first frames (the judge no longer stages it): the starburst + the light column + the sound
            start += S.fx('clash_gold', [part('minecraft:end_rod', 0.4, 0.4, 0.4, 0.15, 24), part(S.DUST['yellow'], 0.3, 0.3, 0.3, 0, 12)],
                          pos=f'at {S.PLAYER} rotated ~ 0 positioned ~ ~1.3 ~') \
                + S.fx('light_column', [part('minecraft:end_rod', 0.1, 1.6, 0.1, 0.02, 16)], pos=f'at {S.PLAYER} rotated ~ 0') \
                + S.snd('deflect', pos=f'at {S.PLAYER}') + ['function rlk:mboss/mv/face']
        w(f'core/sq/{name}/start', start)
        tick = [f'# Stand-in {name} tick (#sq hr 1..{ln}).']
        for t, cmds in sorted(evs_of(name).items()):
            if len(cmds) == 1:
                tick.append(S.gate(f'if score #sq {OBJ} matches {t}', cmds[0]))
            else:
                w(f'core/sq/{name}/k/{t}', [f'# Stand-in {name} tick {t}.'] + cmds)
                tick.append(f'execute if score #sq {OBJ} matches {t} run {fn(f"core/sq/{name}/k/{t}")}')
        tick.append(f'execute if score #sq {OBJ} matches {ln}.. run {sset("#sqdone", 1)}')
        w(f'core/sq/{name}/tick', tick)
        w(f'core/sq/{name}/cancel', [f'# Stand-in {name} cancel (idempotent).'])
        if name in api.SKIPS:
            w(f'core/sq/{name}/skip', [f'# Stand-in {name} skip: to the tick before its end.', sset('#sq', ln - 1)])
        if name == 'intro':
            w('core/sq/intro/walk', [
                '# Stand-in intro (E6-E9): a 12-t glide leg of 1.8 b toward the player while farther than 7 b (mv/ok-checked).',
                f'execute at @s if entity {S.PLAYER[:-1]},distance=..7] run return 0',
                f'execute at @s facing entity {S.PLAYER} feet rotated ~ 0 positioned ^ ^ ^1.8 positioned ~ {CY} ~ if function '
                f'rlk:mboss/mv/ok run function rlk:mboss/mv/glide {{t:12}}'])


# ================================================================================================== stand-ins: gauntlets
def stand_in_gauntlets(W, ctx):
    """core/gs/<g>/{start,tick,cancel} while p_ghost.PATTERNS lacks the gauntlet: its clips at their script rows, no hazard
    (so no segment can go), the judge at JUDGE_T, then the branch: gauge 0 -> #done in the judge tick; G1 fail -> ult/fail60
    at the player + g_reform, #done at FAIL60_P2_T; G2 fail -> ult/fatal on the player, #done 12 t later (a survived death)."""
    w = W.w
    for g in GAUNT:
        if g in ctx.pats:
            continue
        rows = api.SCRIPTS[g]
        jt = api.JUDGE_T[g]
        evs = {}
        for t, step, clip, c in rows:
            if clip:
                evs.setdefault(t, []).append(api.play(clip))
        evs.setdefault(jt, []).append(fn(f'core/gs/{g}/judge'))
        fail_done = api.FAIL60_P2_T if g == 'a8' else jt + 12
        evs.setdefault(fail_done, []).append(f'execute if score #gres {OBJ} matches 2 run {sset("#done", 1)}')
        w(f'core/gs/{g}/start', [f'# Stand-in gauntlet {g.upper()} (p_ghost.py has none yet): T0.', api.play('g_tell')])
        tick = [f'# Stand-in {g.upper()} tick (#pt hr 1..).']
        for t, cmds in sorted(evs.items()):
            if t == 0:
                continue
            if len(cmds) == 1:
                tick.append(S.gate(f'if score #pt {OBJ} matches {t}', cmds[0]))
            else:
                w(f'core/gs/{g}/k/{t}', [f'# Stand-in {g.upper()} tick {t}.'] + cmds)
                tick.append(f'execute if score #pt {OBJ} matches {t} run {fn(f"core/gs/{g}/k/{t}")}')
        w(f'core/gs/{g}/tick', tick)
        judge = [f'# Stand-in {g.upper()} judge (T + {jt}): shield/judge; the banner goes; gauge 0 -> #done now; a fail runs its branch.',
                 fn('shield/judge'), *warn(0), f'execute if score #gres {OBJ} matches 1 run {sset("#done", 1)}']
        if g == 'a8':
            judge += [f'execute if score #gres {OBJ} matches 2 at {S.PLAYER} run {fn("ult/fail60")}',
                      f'execute if score #gres {OBJ} matches 2 at @s run {fn("ult/fail60_push")}',
                      f'execute if score #gres {OBJ} matches 2 run {api.play("g_reform")}']
        else:
            judge += [f'execute if score #gres {OBJ} matches 2 as {S.PL} run {fn("ult/fatal")}']
        w(f'core/gs/{g}/judge', judge)
        w(f'core/gs/{g}/cancel', [f'# Stand-in {g.upper()} cancel (idempotent): its markers, the banner.',
                                  f'kill @e[tag={S.tag_p(g)}]', f'kill @e[type=minecraft:marker,tag={api.TAGS["cut"]}]', *warn(0)])


# ================================================================================================== the stand-in rig
# the built rig's idle-t0 anchors (^left ^up ^forward, rounded to 0.05; S2d: the player-size body, its slim arms and the level hat)
ANCHOR_OFF = {'hand_l': (0.15, 0.95, 0.25), 'hand_r': (-0.45, 0.8, 0.0), 'blade_tip': (-0.7, 0.15, 1.3),
              'blade_mid': (-0.3, 0.5, 0.85), 'scabbard_mouth': (-0.25, 0.95, 0.2), 'hat_crown': (0.0, api.HAT_TOP, 0.15),
              'head': (0.0, 1.75, 0.1), 'chest': (0.0, 1.2, 0.1)}


def rig_stub(W):
    """rig_stub/**: every rig call name of the contract while S2a's manifest is missing. play/<clip> and start/<clip> set
    #rigc hr to the clip id (#rigt -1: the next rig/tick shows tick 0); face/* turn the body; anchor/<a> places the one
    rlk_hr_anchor marker at a rough body offset (so the kit's anchor effects have a point); no visuals but a faint lilac
    column marking the body."""
    w = W.w
    assert set(ANCHOR_OFF) == set(api.ANCHORS)
    am = f'@e[type=minecraft:marker,tag={api.TAGS["anchor"]},limit=1]'
    for c in api.RIG_CALLS:
        if c == 'tick':
            w('rig_stub/tick', ['# Stand-in rig tick (@s = body): the shown clip tick #rigt hr; a faint column marks the body.',
                                f'scoreboard players add #rigt {OBJ} 1',
                                f'execute if score #rigt {OBJ} matches 0.. run particle {S.DUST["lilac"]} ~ ~1.1 ~ 0.12 0.5 0.12 0 2 force @a[tag=player]'])
        elif c == 'face/player':
            w('rig_stub/face/player', ['execute at @s facing entity @e[tag=rlk_body,limit=1] feet run tp @s ~ ~ ~ ~ 0'])
        elif c == 'face/track':
            w('rig_stub/face/track', ['function rlk:mboss/mv/turn {max:4}'])
        elif c == 'kill':
            w('rig_stub/kill', ['# Stand-in rig kill: the anchor marker.', f'kill @e[type=minecraft:marker,tag={api.TAGS["anchor"]}]'])
        elif c == 'uninstall':
            w('rig_stub/uninstall', ['# Stand-in rig uninstall: the anchor marker.', f'kill @e[type=minecraft:marker,tag={api.TAGS["anchor"]}]'])
        elif c.startswith('anchor/'):
            a = c.split('/')[1]
            x, y, z = ANCHOR_OFF[a]
            w(f'rig_stub/{c}', [f'# Stand-in anchor {a} (@s = body, at its feet): the rlk_hr_anchor marker at ^{x} ^{y} ^{z}.',
                                f'execute unless entity {am} run summon minecraft:marker ~ ~ ~ {{Tags:{S.tags_nbt(api.TAGS["anchor"])}}}',
                                f'execute at @s rotated as @s rotated ~ 0 positioned ^{L.num(x)} ^{L.num(y)} ^{L.num(z)} run tp {am} ~ ~ ~ ~ 0'])
        else:
            w(f'rig_stub/{c}', [f'# Stand-in rig call {c} (S2a\'s rig missing): no visuals.'])
    w('rig_stub/face/set', ['$tp @s ~ ~ ~ $(yaw) 0'])
    for clip in api.CLIPS:
        for kind in ('play', 'start'):
            w(f'rig_stub/{kind}/{clip}', [f'scoreboard players set #rigc {OBJ} {S.clip_id(clip)}',
                                          f'scoreboard players set #rigt {OBJ} {-1 if kind == "play" else 0}'])
