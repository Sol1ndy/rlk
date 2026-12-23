#!/usr/bin/env python3
"""Boss framework generator (the 홍련 pack: special bosses only; cut down from roguelike/'s mid-boss framework).

    python3 tools/build_mboss_core.py

Reads tools/mboss_registry.json and writes the generic runtime F:mboss/** (F = data/rlk/function):
registry, roll, gate, start / won / abort, teleports, world tick and pause, bars, typed lines,
the generated numeric dispatchers F:mboss/d/<hook>, and the libraries the boss modules use
(hz = ground hazards, pj = projectile props, pull, mv = movement/leash, aux = hit routing for
helper objects, true damage), plus the test commands F:mboss/test/*.

It owns every file under F:mboss/ EXCEPT F:mboss/arena/ (tools/build_mboss_arena.py) and the
per-boss module directories (one generator per boss), plus the test aliases F:boss/test/*. Stale files inside its own
directories are deleted on every run. Hand-written engine hooks (combat/apply, player/*, tick, load, uninstall, ...) call
into these functions; see README.md.

What roguelike/ had and this pack does not: the mid-boss roll / gate / item boxes, the chapter-boss routing, the hit proxies,
the room rift and every room / run / lobby / level / item / gold hook. A fight starts with F:mboss/sp/start {id} (the flow,
or the test F:boss/test/special {id}); it ends by itself when the body is gone (F:mboss/main -> F:mboss/sp/won): killed ->
the module's reward hook, then F:flow/on_clear; cancelled -> no hook. The player's death is handled by player/hook_respawn
(F:mboss/cleanup, then F:flow/on_death).

Units at the runtime boundary: distances in tenths of a block (r:50 = 5 blocks), times in ticks,
damage as a percentage of the boss's base hit (dmg:160 = 1.6 x registry atk). The #elem / el options of roguelike/ are
kept as plain numbers (0 = physical, the only kind of hit this pack has; they pick the telegraph colour), with no element
system behind them.
"""
import json
import math
import help_lib as H
import mboss_lib as L

REG = L.load_registry()
A = REG['arena']
# Every enabled entry (hook dispatchers); all of them are special bosses (kind special: sbyid, F:mboss/sp).
BOSSES = L.enabled_bosses(REG)
SPECS = L.special_bosses(REG)
ARENAS = L.arenas(REG)                      # [(aid, arena)] plaza first (n 0), then arenas{} by n
NP_LEAD = L.NP_LEAD                         # the least wind-up for the framework's own warning glint (hz/np_auto)
CX, CY, CZ = A['cx'], A['cy'], A['cz']
SAFE, WALK, RAD = A['safe'], A['walk'], A['r']
# The plaza's box (the engine's default arena n 0; this pack never builds it): centre +-24, y 190..240.
BX0, BZ0 = CX - 24, CZ - 24
TOK = {
    '@CX@': str(CX), '@CY@': str(CY), '@CZ@': str(CZ),
    '@SAFE@': str(SAFE), '@SAFE1@': str(SAFE + 1), '@WALK@': str(WALK), '@WALK2@': str(WALK + 2),
    '@OOB@': L.num(WALK + 1.5), '@BOX@': f'{BX0} 190 {BZ0}', '@BOXD@': 'dx=47,dy=50,dz=47',
    '@SAFEP@': L.num(SAFE - 0.5), '@WALKP@': L.num(WALK - 0.7),
    # forceloaded chunk box of the plaza (released by uninstall)
    '@FL@': f'{BX0} {BZ0} {BX0 + 47} {BZ0 + 47}',
    # FN-cam: the hold tag of a player locked on a camera, the two cameras, the boss body
    '@CAMH@': L.CAM_HOLD_TAG, '@CAM1@': L.cam_sel(1), '@CAM2@': L.cam_sel(2),
    '@BODY@': '@e[type=minecraft:husk,tag=rlk_mb_body,limit=1]',
}
out = L.Out(owned_dirs=['mboss/d', 'mboss/hz', 'mboss/pj', 'mboss/pull', 'mboss/mv', 'mboss/aux',
                        'mboss/line', 'mboss/test', 'mboss/box', 'mboss/cb', 'mboss/ar', 'mboss/px', 'mboss/music',
                        'mboss/push', 'mboss/cine', 'mboss/sp', 'mboss/cam'],
            owned_files=[])
CORE_TOP = set()


def w(name, text):
    if isinstance(text, list):
        text = '\n'.join(text)
    for k, v in TOK.items():
        text = text.replace(k, v)
    if '/' not in name:
        CORE_TOP.add(name)
    out.write('mboss/' + name, text)


# =============================================================================================
# Beat (round V, lane VP; tools/dev/plan/combat/vp_progress.md, README 3 "박자"). The perfect parry's freeze and the perfect
# dodge's slow motion are built in the game (`tick rate` cannot be used from functions in single player): while the beat
# holds the world (#btHold cb 1 on a real tick; player/def/beat/clock, first thing in rlk:tick) nothing of a boss fight runs -
# module AI and pattern clocks, the rig, mv / hz / pj / pull, bars, typed lines - and it resumes where it stopped, later.
# Everything the core contributes is here plus three one-line hooks marked "VP beat":
#   mboss/main      first line: a held tick returns before the per-tick requests (#mbLowG / #mbCam) are cleared, so low
#                   gravity and a cutscene lock survive the hold exactly as they were. (One command per boss tick. A condition
#                   on rlk:tick's own mboss/main line would cost none, but the camera suites find that line by its exact text
#                   and lane VC edits the lines next to it: the hook lives here.)
#   mboss/np_gate   the warning glint's spacing is counted on the beat's clock (game time minus the held ticks)
#   mboss/pl_dot2   the boss DoT does not tick damage while the player is untouchable (#btInv cb 1)
# and two optional module hooks, dispatched over the registry entries with the flag "beat" (like "bal"):
#   <fn root>/beat_parried   as the body, at it, on the tick the parried attacker is thrown open (2 t after the contact, held
#                            for 4 t). Return 1 = the module posed its own rocked-back reaction; anything else (or no flag)
#                            = the generic one: the rig parts (rlk_mb_part) tilt back about the feet and step back a little,
#                            for the bosses of mboss/d/beat_rock (upright, man-sized bodies)
#   <fn root>/beat_release   as the body, at it, on the release tick (before the fight's tick): undo it
BEAT_HOLD = ('# VP beat: a held tick of the perfect parry / dodge beat (player/def/beat/clock) - nothing below runs, the requests stay\n'
             'execute if score #btHold cb matches 1 run return 0')
BEAT_NOW_NP = '# VP beat: on the beat\'s clock\nscoreboard players operation #npNow mb -= #btAdj cb'
BEAT_INV = '\n# VP beat: untouchable for the beat\nexecute if score #btInv cb matches 1 run return 0'
TOK.update({'@BEAT_HOLD@': BEAT_HOLD, '@BEAT_NOW_NP@': BEAT_NOW_NP, '@BEAT_INV@': BEAT_INV})
# The player's invulnerable skill (tools/dev/plan/split/skills.md 10.5: #inv sk 1 from its cast to its release). A hit asks
# player/def/judge, which knows it; what reaches the player without the judge asks here: pl_dot2 (damage), pull/start (every pull and
# every push ring) and the body push of world_cm_post. (#inv hr is another score: the 홍련 module's own window.)
SK_INV = '# the player\'s invulnerable skill (#inv sk): no damage, no pull, no push\nexecute if score #inv sk matches 1 run return '
TOK.update({'@SK_INV0@': SK_INV + '0', '@SK_INVF@': SK_INV + 'fail'})
BEAT_BOSSES = [b for b in BOSSES if b.get('beat')]
# The generic rocked-back tilt pivots the whole rig about the anchor: right for an upright, man-sized body only (a long or
# lying body would swing its far end metres). Default by id; a registry entry may say "rock": 0 / 1.
BEAT_ROCK_DEFAULT = {'guardian', 'arlecchino', 'tachy', 'scarlet', 'proto', 'cproto', 'spproto'}
BEAT_ROCK = [b for b in BOSSES if b.get('rock', 1 if b['id'] in BEAT_ROCK_DEFAULT else 0)]
out.write('mboss/d/beat_rock', '\n'.join(
    ['# GENERATED (VP beat): return 1 when the running boss\'s rig may take the generic rocked-back tilt of a perfect parry',
     '# (player/def/beat/rock_on: an upright, man-sized body; registry "rock" overrides the default list).']
    + [f'execute if score #mbId mb matches {b["n"]} run return 1' for b in BEAT_ROCK] + ['return fail']))
for hook, doc in (('beat_parried', 'return 1 = the module posed its own reaction (no generic tilt)'),
                  ('beat_release', 'undo beat_parried')):
    out.write('mboss/d/' + hook, '\n'.join(
        [f'# GENERATED dispatcher (VP beat): rlk:<fn root>/{hook} of the running boss with the registry flag "beat"; {doc}.',
         '# @s = the body husk, at it (player/def/beat/rock_on / rock_off).']
        + [f'execute if score #mbId mb matches {b["n"]} run return run function rlk:{L.fn_root(b)}/{hook}' for b in BEAT_BOSSES]
        + ['return fail']))


T = '[{text:"[보스] ",color:"#E0703A",bold:true},'
TT = '[{text:"[보스 테스트] ",color:"#E0703A",bold:true},'


def link(cmd, label=None, color='yellow'):
    return f"{{text:\"{label or cmd}\",color:\"{color}\",bold:false,click_event:{{action:\"suggest_command\",command:'{cmd}'}}}}"


def gray(t):
    return f'{{text:"{t}",color:"gray",bold:false}}'


# =============================================================================================
# Objectives
PER_ENTITY = [
    # hazards
    'mbHzK', 'mbHzT', 'mbHzW', 'mbHzA', 'mbHzL', 'mbHzD', 'mbHzE', 'mbHzB', 'mbHzKD', 'mbHzS',
    'mbHzV', 'mbHzI', 'mbHzR', 'mbHzR0', 'mbHzC', 'mbHzAng', 'mbHzRR', 'mbHzRI', 'mbHzLo',
    'mbHzHi', 'mbHzHW', 'mbHzFX', 'mbHzFZ', 'mbHzY0', 'mbHzY1', 'mbHzHit', 'mbHzCol',
    # hazard volley group (one hit per group)
    'mbHzG',
    # hazard options of the field generator: no dodge (mbHzND), re-arm period / re-arm clock (mbHzRA / mbHzRT)
    'mbHzND', 'mbHzRA', 'mbHzRT',
    # projectiles (mbPjK hit shape 0 sphere / 1 blade, mbPjG volley group)
    'mbPjV', 'mbPjT', 'mbPjL', 'mbPjD', 'mbPjE', 'mbPjB', 'mbPjR', 'mbPjHit', 'mbPjRet', 'mbPjW', 'mbPjK', 'mbPjG',
    # pull
    'mbPlT', 'mbPlF',
    # movement
    'mbMvK', 'mbMvT', 'mbMvN', 'mbMvH', 'mbMvX0', 'mbMvY0', 'mbMvZ0', 'mbMvX1', 'mbMvY1', 'mbMvZ1',
    # free per-entity scratch for boss modules (timers, ids, states)
    'mbT', 'mbS', 'mbId',
    # chapter mode (AZ-CM, scratchpad az/contract/cm.md 4.2): hazard no-reaction / mask safe group, projectile no-dodge /
    # no-reaction, the part index
    'mbHzNR', 'mbHzSG', 'mbPjND', 'mbPjNR', 'mbPart',
    # combat overhaul C (tools/dev/plan/combat/plan.md): hazard / projectile no-parry (player/def/judge)
    'mbHzNP', 'mbPjNP',
    # AP-FW (cm.md 13.11): per-mille hazards (pl_dot per mille, lethal flag)
    'mbHzPm', 'mbHzPmL',
    # ar FN-1 (scratchpad ar/contract.md 3.1): the Bond-of-Life option (1..100) of a hazard marker or a projectile prop
    'mbBol',
    # 플레이어를 넘어뜨리는 세기(0 보통, 1 강함, 2 강력함): 판정이 들고 있다가 맞는 틱에 player/hit_in 으로 넘긴다(#hitStr sk)
    'mbHzStr',
]
OBJECTIVES = ['mb', 'mres'] + PER_ENTITY

# =============================================================================================
# Registry
def snbt_entry(b):
    ar = L.arena_of(b, REG)
    start = b.get('start', ar['start'])
    shield = bool(b.get('shield', True))
    hit = b.get('hit', {'w': 1.0, 'h': 1.0})
    s = L.snbt_str
    parts = [
        f'id:{s(b["id"])}', f'n:{b["n"]}',
        f'name:{s(b["name"])}', f'sub:{s(b["sub"])}', f'color:{s(b["color"])}',
        # fixed stats (no levels in this pack): hp = the body's final max HP; a hit's raw damage = atk x pct x dmgMul / 10000,
        # then x atkMul / 100 (mboss/hurt), then the player's fixed defence (player/take_damage)
        f'hp:{b["hp"]}', f'atk:{b["atk"]}', f'atkMul:{int(b.get("atkMul", 100))}', f'dmgMul:{b["dmgMul"]}',
        f'scale:{L.num(float(b.get("scale", 1.0)))}d', f'intro:{b["intro"]}', f'death:{b["death"]}',
        # deathSnd false: the module composes its own (non-vocal) death sound, the framework plays none
        f'deathSnd:{1 if b.get("deathSnd", True) else 0}b',
        'hit:{w:%sf,h:%sf}' % (L.num(float(hit['w'])), L.num(float(hit['h']))),
        'start:{x:%sd,y:%sd,z:%sd,yaw:%sf,pitch:%sf}' % tuple(L.num(float(start[k])) for k in ('x', 'y', 'z', 'yaw', 'pitch')),
        f'title:{{text:{s(b["name"])},color:{s(b["color"])},bold:true}}',
        # Int lists are plain lists ([1], not [I;1]): the same reads in game, and the offline harness parses them as JSON.
        f'kind:{s(b.get("kind", "special"))}', f'arena:{s(ar["aid"])}', f'ar:{ar["n"]}', f'shield:{1 if shield else 0}b',
        'phases:[' + ','.join(str(int(p)) for p in b.get('phases', [100])) + ']',
    ]
    # hr FN-a: the clear title's word (sp/win_title); only entries that set it (not empty) carry the field
    if b.get('winWord'):
        parts.append(f'winWord:{s(b["winWord"])}')
    # hr FN-c: "poof": false = no poof particle at death_finish (only entries that set it)
    if b.get('poof') is False:
        parts.append('poof:0b')
    if 'music' in b:
        parts.append('music:{' + ','.join(f'"{ph}":{{ev:{s(m["ev"])},len:{int(m["len"])}}}'
                                          for ph, m in sorted(b['music'].items())) + '}')
    return '{' + ','.join(parts) + '}'


reg_lines = ['# GENERATED by tools/build_mboss_core.py from tools/mboss_registry.json (enabled entries only).',
             '# Special bosses (kind special): sreg[] = their records, sbyid.<id> = the full record (sp/start copies it into',
             '# cur). #spN = their count. There is no roll: a fight starts only from F:mboss/sp/start {id} (the flow or the test).',
             'data modify storage rlk:mboss sreg set value [' + ','.join(snbt_entry(b) for b in SPECS) + ']',
             'data modify storage rlk:mboss sbyid set value {' + ','.join(f'{b["id"]}:{snbt_entry(b)}' for b in SPECS) + '}',
             f'scoreboard players set #spN mb {len(SPECS)}',
             '# A fight that runs through the load keeps its own record: its title follows this registry (a world saved under an older',
             "# version of the pack still had that version's name in it)."]
reg_lines += [f'execute if data storage rlk:mboss cur{{id:"{b["id"]}"}} run data modify storage rlk:mboss cur.title set from '
              f'storage rlk:mboss sbyid.{b["id"]}.title' for b in SPECS]
w('register', '\n'.join(reg_lines))

cos_table = [round(math.cos(math.radians(a)) * 1000) for a in range(181)]
hzc = [L.colour_list(L.HZ_COLOURS[e]) for e in range(9)] + [L.colour_list(L.STRIKE_COLOUR),
                                                            L.colour_list((0.35, 0.95, 0.45))]
w('init', '\n'.join(
    ['# From rlk:load. Objectives, the three boss bars, registry, tables; a /reload keeps a running fight',
     '# (HP kept, aux entities rebuilt by the module reload hook).']
    + [f'scoreboard objectives add {o} dummy' for o in OBJECTIVES]
    + ['bossbar add rlk:mboss {text:""}',
       'bossbar add rlk:mboss_state {text:""}',
       'bossbar add rlk:mboss_sub {text:""}',
       '# Resource-pack boss bar (tools/build_bossbar.py): white bars are transparent; the names carry',
       '# the name line, the drawn HP bar (bossui) and the module sub-line.',
       'bossbar set rlk:mboss color white', 'bossbar set rlk:mboss_state color white', 'bossbar set rlk:mboss_sub color white',
       'bossbar set rlk:mboss style progress', 'bossbar set rlk:mboss_state style progress', 'bossbar set rlk:mboss_sub style progress',
       'function rlk:mboss/register',
       'data modify storage rlk:mboss cos set value [' + ','.join(map(str, cos_table)) + ']',
       '# Telegraph colours by #elem 0..8, then 9 = strike flash, 10 = safe zone.',
       'data modify storage rlk:mboss hzc set value [' + ','.join(f'"{c}"' for c in hzc) + ']',
       'execute unless data storage rlk:mboss sub run data modify storage rlk:mboss sub set value []',
       'execute unless data storage rlk:mboss extra run data modify storage rlk:mboss extra set value []',
       'scoreboard players set #c2 mb 2', 'scoreboard players set #c4 mb 4', 'scoreboard players set #c10 mb 10',
       'scoreboard players set #c30 mb 30', 'scoreboard players set #c100 mb 100', 'scoreboard players set #c500 mb 500',
       'scoreboard players set #c1000 mb 1000', 'scoreboard players set #c10000 mb 10000', 'scoreboard players set #cm1 mb -1',
       'scoreboard players set #c36000 mb 36000',
       'execute unless score #mbOn mb matches 0.. run scoreboard players set #mbOn mb 0',
       'execute unless score #mbSt mb matches 0.. run scoreboard players set #mbSt mb 0',
       'execute unless score #mbKilled mb matches 0.. run scoreboard players set #mbKilled mb 0',
       'execute unless score #mbTest mb matches 0.. run scoreboard players set #mbTest mb 0',
       'execute unless score #mbForce mb matches 0.. run scoreboard players set #mbForce mb 0',
       'execute unless score #mbLock mb matches 0.. run scoreboard players set #mbLock mb 0',
       'execute unless score #mbId mb matches 0.. run scoreboard players set #mbId mb 0',
       'execute unless score #mbLive mb matches 0.. run scoreboard players set #mbLive mb 0',
       'execute unless score #mbLd mb matches 0.. run scoreboard players set #mbLd mb 0',
       '# Player-side fight modifiers a module may set (player_heal, combat crit); a /reload keeps a',
       '# running fight\'s values (the module reload hook re-asserts them), so only unset ones are initialised.',
       'execute unless score #mbHealPct mb matches -1000.. run scoreboard players set #mbHealPct mb 100',
       'execute unless score #mbCritAdd mb matches -1000.. run scoreboard players set #mbCritAdd mb 0',
       'execute unless score #mbCritDmgAdd mb matches -1000.. run scoreboard players set #mbCritDmgAdd mb 0',
       'execute unless score #mbHealEv mb matches 0.. run scoreboard players set #mbHealEv mb 0',
       'execute unless score #mbHealAmt mb matches 0.. run scoreboard players set #mbHealAmt mb 0',
       'execute unless score #mbGrpN mb matches 0.. run scoreboard players set #mbGrpN mb 0',
       'execute unless score #mbGrpL mb matches 0.. run scoreboard players set #mbGrpL mb 0',
       'execute unless score #mbGrpL2 mb matches 0.. run scoreboard players set #mbGrpL2 mb 0',
       '# Low gravity requested by the running module (#mbLowG 1; mboss/main clears it every tick, the module tick sets it',
       '# again; rlk:tick syncs the attribute modifiers through mboss/lowg_on|off). Hazard re-arm clock (hz/all).',
       'execute unless score #mbLowG mb matches 0..1 run scoreboard players set #mbLowG mb 0',
       'execute unless score #mbHzClk mb matches 0.. run scoreboard players set #mbHzClk mb 0',
       '# FN-cam: the cinematic lock is a per-tick request too (#mbCam 1 + the live stand #mbCamId 1 | 2; rlk:tick ->',
       '# mboss/cam/hold | release). A /reload ends a lock: the request is off and a held player is released here, before',
       '# the stands die with the other helper entities below (the module reload hook never resumes a locked sequence).',
       'scoreboard players set #mbCam mb 0',
       'execute unless score #mbCamId mb matches 1..2 run scoreboard players set #mbCamId mb 1',
       f'execute as @a[tag={L.CAM_HOLD_TAG}] run function rlk:mboss/cam/release',
       'scoreboard players set #mbNoDodge mb 0',
       'scoreboard players set #mbNoParry mb 0',
       '# combat overhaul C: the unparriable-attack glint spacing (np_gate) and a module that draws its own warnings (#mbNpOwn 1)',
       'execute unless score #mbNpAt mb matches -2147483648.. run scoreboard players set #mbNpAt mb -1000000',
       'execute unless score #mbNpOwn mb matches 0..1 run scoreboard players set #mbNpOwn mb 0',
       '# Chapter mode (AZ-CM): the fight arena (#mbAr = arena n, plaza 0) and its walk / safe radius in tenths, the',
       '# chapter flag, pools, floor, cine, music, the running arena job (re-armed after /reload).',
       'execute unless score #mbAr mb matches 0.. run scoreboard players set #mbAr mb 0',
       f'execute unless score #mbArW10 mb matches 1.. run scoreboard players set #mbArW10 mb {WALK * 10}',
       f'execute unless score #mbArS10 mb matches 1.. run scoreboard players set #mbArS10 mb {SAFE * 10}',
       'execute unless score #mbMode mb matches 0.. run scoreboard players set #mbMode mb 0',
       'execute unless score #mbPoolPct mb matches 1.. run scoreboard players set #mbPoolPct mb 100',
       'execute unless score #mbRamp mb matches 0.. run scoreboard players set #mbRamp mb 0',
       'execute unless score #mbFloor mb matches 0.. run scoreboard players set #mbFloor mb 0',
       'execute unless score #mbFloorHit mb matches 0.. run scoreboard players set #mbFloorHit mb 0',
       'execute unless score #mbCine mb matches 0.. run scoreboard players set #mbCine mb 0',
       'execute unless score #mbLost mb matches 0.. run scoreboard players set #mbLost mb 0',
       '# special bosses: a running special fight (#spOn), a start waiting for the arena (#spWait), the fight kind',
       'execute unless score #spOn mb matches 0.. run scoreboard players set #spOn mb 0',
       '# 12-22c: a start that waits for its arena goes on after a load (the scheduled sp/retry is saved with the world); set to 0',
       '# here, #spOn stayed 1 with nobody retrying: the player was shut in the empty arena',
       'execute unless score #spWait mb matches 0.. run scoreboard players set #spWait mb 0',
       'execute if score #spWait mb matches 1 run schedule function rlk:mboss/sp/retry 10t replace',
       'execute unless score #mbKind mb matches 0.. run scoreboard players set #mbKind mb 0',
       'execute unless score #mbMusPh mb matches 0.. run scoreboard players set #mbMusPh mb 0',
       'execute unless score #mbArBuild mb matches 0.. run scoreboard players set #mbArBuild mb 0',
       'execute unless score #mbHitEv mb matches 0.. run scoreboard players set #mbHitEv mb 0',
       'execute unless score #mbDodgeEv mb matches 0.. run scoreboard players set #mbDodgeEv mb 0',
       'execute unless score #mbDodgeOk mb matches 0.. run scoreboard players set #mbDodgeOk mb 0',
       'execute unless score #mbPart mb matches 0.. run scoreboard players set #mbPart mb 0',
       'execute unless score #atkSeq tmp matches -2147483648.. run scoreboard players set #atkSeq tmp 0',
       'scoreboard players set #mbPushOn mb 0',
       '# ar FN-1: the Bond-of-Life one-shot options / input are gone; the module-owned multiplier is 100 again when a fight',
       '# ever set it (never created here: mid-boss fights carry no FN-1 name)',
       'scoreboard players reset #hzBol mb', 'scoreboard players reset #pjBol mb', 'scoreboard players reset #mbBolIn mb',
       'execute if score #mbBolRe mb matches -2147483648.. run scoreboard players set #mbBolRe mb 100',
       'scoreboard players set #mbNRNow mb 0',
       'scoreboard players set #mbNoRx mb 0',
       'scoreboard players set #c280 mb 280',
       'execute if score #mbArBuild mb matches 1.. run schedule function rlk:mboss/arena/job_tick 1t replace',
       '# Library activity flags (a set flag makes the world tick scan for that library\'s entities once).',
       'scoreboard players set #mbHzOn mb 1', 'scoreboard players set #mbPjOn mb 1',
       'scoreboard players set #mbPlOn mb 1', 'scoreboard players set #mbMvOn mb 1',
       'function rlk:mboss/opts_reset',
       'function rlk:mboss/bars_hide',
       'scoreboard players set #mbLn mb 0',
       '# Every helper entity dies on reload; a surviving body rebuilds its own (module reload hook).',
       'kill @e[tag=rlk_mb_aux]',
       'kill @e[tag=rlk_mb_arena_prop]',
       'execute as @e[tag=rlk_mb_body] at @s run function rlk:mboss/reload',
       '# The plaza (the engine default arena) is never built in this pack; a fight\'s own arena is ensured by sp/start.']))

w('reload', '''
# @s = surviving body after /reload (objectives and the registry are fresh, aux entities are gone).
scoreboard players set #mbLive mb 1
execute if entity @s[tag=rlk_mb_dying] run return run function rlk:mboss/death_finish
execute in minecraft:overworld run function rlk:mboss/ar/marker
scoreboard players set #mbPause mb 0
scoreboard players set #mbNoLeash mb 0
execute unless score #mbId mb matches 1.. run return 0
function rlk:mboss/d/reload
''')

w('uninstall', '''
# From rlk:uninstall: remove everything the mid-boss framework created (arena blocks stay); every module's
# uninstall hook first (their own objectives and leftovers).
function rlk:mboss/cleanup
function rlk:mboss/d/uninstall
# low gravity (mboss/lowg_on): the modifiers off every player and every entity still tagged
execute as @a run function rlk:mboss/lowg_rem
execute as @e[tag=rlk_lowg] run function rlk:mboss/lowg_rem
kill @e[tag=rlk_mb_body]
kill @e[tag=rlk_mb_aux]
bossbar remove rlk:mboss
bossbar remove rlk:mboss_state
bossbar remove rlk:mboss_sub
execute in minecraft:overworld run forceload remove @FL@
# chapter mode: the running arena job, every arena's forceload, the music, chapter storage
function rlk:mboss/arena/abort
schedule clear rlk:mboss/arena/job_tick
function rlk:mboss/music/stop
''' + ''.join(f'execute in minecraft:overworld run function rlk:mboss/ar/{aid}/fl_off\n' for aid, _ in ARENAS if aid != 'plaza') + '''data remove storage rlk:mboss reg
data remove storage rlk:mboss byid
data remove storage rlk:mboss met
data remove storage rlk:mboss tlast
data remove storage rlk:mboss creg
data remove storage rlk:mboss cbyid
data remove storage rlk:mboss cprep
data remove storage rlk:mboss cbpeek
data remove storage rlk:mboss cbl
data remove storage rlk:mboss cbg
data remove storage rlk:mboss tch
data remove storage rlk:mboss pxq
data remove storage rlk:mboss arsw
data remove storage rlk:mboss plp
data remove storage rlk:mboss arjob
data remove storage rlk:mboss sreg
data remove storage rlk:mboss sbyid
data remove storage rlk:mboss sprep
data remove storage rlk:mboss spmet
data remove storage rlk:mboss spforce
data remove storage rlk:mboss spid
data remove storage rlk:mboss spg
data remove storage rlk:mboss camret
''' + ''.join(f'data remove storage rlk:mboss built_{aid}\ndata remove storage rlk:mboss look_{aid}\n' for aid, _ in ARENAS if aid != 'plaza')
  + '\n'.join(f'scoreboard objectives remove {o}' for o in OBJECTIVES))

w('opts_reset', '''
# One-shot options of the next hz/pj/pull call, back to their defaults (see README 중간보스).
scoreboard players set #hzAct mb 1
scoreboard players set #hzEl mb -1
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb -1
scoreboard players set #hzY0 mb -5
scoreboard players set #hzY1 mb 35
scoreboard players set #hzR0 mb 0
scoreboard players set #hzBack mb 0
scoreboard players set #hzSfx mb 1
scoreboard players set #hzVis mb 0
scoreboard players set #hzCol mb -1
scoreboard players set #hzLinger mb 8
scoreboard players set #hzQuiet mb 0
scoreboard players set #hzNoDodge mb 0
scoreboard players set #hzRearm mb 0
# combat overhaul C: no-parry options (-1 = the default rule: hz/np_def; props: parryable unless no-dodge; hazards: 1 =
# unparriable, 2 = unparriable and the module warns itself: mboss_lib.hz_opts(noparry=1, glint=False))
scoreboard players set #hzNoParry mb -1
scoreboard players set #pjNoParry mb -1
# 플레이어를 넘어뜨리는 세기: 0 보통, 1 강함, 2 강력함
scoreboard players set #hzStr mb 0
scoreboard players set #pjEl mb -1
scoreboard players set #pjKB mb 2
scoreboard players set #pjRet mb 0
scoreboard players set #pjWall mb 1
scoreboard players set #pjShape mb 0
scoreboard players set #pjGrp mb 0
scoreboard players set #hzGrp mb 0
scoreboard players set #pullFace mb 1
scoreboard players set #auxHp mb 100
scoreboard players set #auxHpPct mb 0
scoreboard players set #auxRes mb 0
# chapter mode (AZ-CM): no-reaction / mask safe group / projectile no-dodge
scoreboard players set #hzNR mb 0
scoreboard players set #hzSafeG mb 0
scoreboard players set #pjNoDodge mb 0
scoreboard players set #pjNR mb 0
# AP-FW (cm.md 13.11): per-mille hazard option (#hzPmL is spent by hz/init_pm and reset by cleanup_fight)
scoreboard players reset #hzPm mb
''')

# =============================================================================================
# Roll

# =============================================================================================
# Gate (zone kind 15 object, oact 14) and start

w('start_go', '''
# The start body (cur is set; from sp/go: the fight's own arena is forceloaded and reported built). fight_vars sets
# #mbMode and #mbAr from cur.
scoreboard players set #mbLd mb 0
# From here on fight entities may exist: rlk:tick runs mboss/main (cleared when the body is gone).
scoreboard players set #mbLive mb 1
function rlk:mboss/cleanup_aux
function rlk:mboss/fight_vars
execute if score #mbMode mb matches 0 in minecraft:overworld run function rlk:mboss/arena/ensure
execute in minecraft:overworld run function rlk:mboss/ar/marker
execute in minecraft:overworld as @e[tag=rlk_mb_arena,limit=1] at @s rotated as @s run function rlk:mboss/d/spawn
execute unless entity @e[tag=rlk_mb_body,limit=1] run return run function rlk:mboss/start_fail
scoreboard players set #mbFail mb 0
scoreboard players set #spWait mb 0
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:mboss/start_body
scoreboard players set #mbOn mb 1
scoreboard players set #mbSt mb 0
scoreboard players set #mbT mb 0
execute as @a[tag=player,limit=1] run function rlk:mboss/tp_in
# 홍련 F-I (f2-8): a spawn hook that hid the bars (mboss_lib.bars(0): #mbBarOff 1; fight_vars cleared it above) keeps them hidden
execute unless score #mbBarOff mb matches 1 run function rlk:mboss/bars_show
''')
w('start_body', '''
# @s = the new body, at @s (start_go, right after the spawn hook): #mbTot = its full max HP; chapter mode: the first
# pool split (cur.phases[0] < 100).
scoreboard players operation #mbTot mb = @s mhpM
scoreboard players set #mbPoolPct mb 100
execute unless score #mbMode mb matches 1 run return 0
execute store result score #t mb run data get storage rlk:mboss cur.phases[0]
execute if score #t mb matches 1..99 store result storage rlk:mboss a.pct int 1 run scoreboard players get #t mb
execute if score #t mb matches 1..99 run function rlk:mboss/repool with storage rlk:mboss a
''')
w('start_fail', '''
# Spawn failed (no registry entry, no body after the spawn hook): retry twice (sp/retry 10 t later), then cancel.
function rlk:mboss/cleanup_aux
scoreboard players add #mbFail mb 1
execute if score #mbFail mb matches ..2 run return run function rlk:mboss/sp/wait_arm
function rlk:mboss/start_cancel
''')
w('start_cancel', '''
# Give up this attempt: the fight never ran (sp/won: no hook, the arena forceload goes).
scoreboard players set #mbFail mb 0
scoreboard players set #mbLd mb 0
scoreboard players set #mbKilled mb 0
scoreboard players set #spWait mb 0
function rlk:mboss/sp/won
''')
w('fight_vars', '''
# Per-fight constants from rlk:mboss cur (read by hurt, the shells and the libraries).
scoreboard players set #mbKilled mb 0
scoreboard players set #mbPause mb 0
# the 3 s of rest after a rejoin (mboss/world) belong to the fight they began in, not to the next one (rlk:reset right after a rejoin)
scoreboard players set #mbRj mb 0
scoreboard players set #mbNoLeash mb 0
# hr FN-f: no fight starts with the module's bars-off flag (mboss/bars_off / bars_on; world skips mboss/bars while it is 1)
scoreboard players set #mbBarOff mb 0
# combat overhaul C: the framework draws the unparriable warning glint (np_glint / np_glint_here) unless the module sets #mbNpOwn 1 at its spawn
scoreboard players set #mbNpOwn mb 0
# hr FN-bal (hr_design §1.3): no fight starts with a module's balance-off flag (#mbBalOff 1: bal/boss/may refuses balance damage)
scoreboard players set #mbBalOff mb 0
execute store result score #mbId mb run data get storage rlk:mboss cur.n
execute store result score #mbDmgMul mb run data get storage rlk:mboss cur.dmgMul
execute store result score #mbIntro mb run data get storage rlk:mboss cur.intro
execute store result score #mbDeath mb run data get storage rlk:mboss cur.death
# every hit is physical in this pack (#mbEl = the hazard / projectile default kind: 0)
scoreboard players set #mbEl mb 0
execute store result score #mbAtk mb run data get storage rlk:mboss cur.atk
# fixed stats: the second damage factor (x atkMul / 100 in mboss/hurt; it stands for roguelike/'s attacker-level factor)
execute store result score #mbAtkMul mb run data get storage rlk:mboss cur.atkMul
execute unless score #mbAtkMul mb matches 1.. run scoreboard players set #mbAtkMul mb 100
# chapter mode (AZ-CM): #mbMode from cur.kind, the fight arena and its radii; per-fight chapter state
scoreboard players set #mbMode mb 0
execute if data storage rlk:mboss cur{kind:"chapter"} run scoreboard players set #mbMode mb 1
# special bosses (Tachy S1) fight in chapter mode too; #mbKind = 0 mid, 1 chapter, 2 special (wording only)
execute if data storage rlk:mboss cur{kind:"special"} run scoreboard players set #mbMode mb 1
scoreboard players set #mbKind mb 0
execute if data storage rlk:mboss cur{kind:"chapter"} run scoreboard players set #mbKind mb 1
execute if data storage rlk:mboss cur{kind:"special"} run scoreboard players set #mbKind mb 2
execute store result score #mbAr mb run data get storage rlk:mboss cur.ar
''' + ''.join(f'execute if score #mbAr mb matches {a["n"]} run scoreboard players set #mbArW10 mb {int(round(a["walk"] * 10))}\n'
              f'execute if score #mbAr mb matches {a["n"]} run scoreboard players set #mbArS10 mb {int(round(a["safe"] * 10))}\n'
              for _, a in ARENAS) + '''scoreboard players set #mbLost mb 0
scoreboard players set #mbFloor mb 0
scoreboard players set #mbFloorHit mb 0
scoreboard players set #mbCine mb 0
scoreboard players set #mbPoolPct mb 100
scoreboard players set #mbRamp mb 0
scoreboard players set #mbHitEv mb 0
scoreboard players set #mbDodgeEv mb 0
scoreboard players set #mbDodgeOk mb 0
scoreboard players set #mbPart mb 0
scoreboard players set #mbQi mb 0
data remove storage rlk:mboss lv
data remove storage rlk:mboss px
data remove storage rlk:mboss push
data modify storage rlk:mboss sub set value []
data modify storage rlk:mboss extra set value []
function rlk:mboss/player_reset
function rlk:mboss/opts_reset
''')
w('player_reset', '''
# Player-side fight modifiers back to neutral (fight start, cleanup_fight): healing received 100 %, no crit
# chance / crit damage change, no pending heal events or amounts, no low gravity.
scoreboard players set #mbHealPct mb 100
scoreboard players set #mbCritAdd mb 0
scoreboard players set #mbCritDmgAdd mb 0
scoreboard players set #mbHealEv mb 0
scoreboard players set #mbHealAmt mb 0
# low gravity off (rlk:tick removes the modifiers on the next tick: mboss/lowg_off)
scoreboard players set #mbLowG mb 0
''')
w('player_heal', '''
# From player/heal, its first line (@s = player, #heal tmp >= 1), only while a fight is live (#mbLive 1).
# Every heal attempt counts as one heal event (#mbHealEv mb +1; the running module reads and clears it in its
# tick, e.g. the butterfly's 달빛 고치 cure meter), and the healing received is x #mbHealPct % (set by the module,
# 100 = unchanged; rounded half up), at least 1. #mbHealAmt mb adds up the amount after that factor (overheal
# included: the cap to max HP comes later in player/heal), cleared by the module with the events.
scoreboard players add #mbHealEv mb 1
execute unless score #mbHealPct mb matches 100 run scoreboard players operation #heal tmp *= #mbHealPct mb
execute unless score #mbHealPct mb matches 100 run scoreboard players add #heal tmp 50
execute unless score #mbHealPct mb matches 100 run scoreboard players operation #heal tmp /= #c100 mb
execute if score #heal tmp matches ..0 run scoreboard players set #heal tmp 1
scoreboard players operation #mbHealAmt mb += #heal tmp
''')

w('lowg_on', '''
# From rlk:tick while #mbLowG mb is 1 (@s = a player; before view/tick, so this tick's jump already uses it): low
# gravity on the player and on the shoulder-view avatar (view/move reads the avatar's own jump_strength):
# gravity x0.5, jump strength x1.19 (apex about 3 b, 25 t airtime), safe fall distance +4, all modifier
# rlk:mb_lowg. Multiplicative on purpose: the shoulder-view camera player has gravity base 0 and stays put.
# Re-added every tick (an existing modifier is not changed), so a re-created avatar gets it at once. The swing
# hold (jump x0, player/swing/tick) and every other x0 jump lock still win. Tag rlk_lowg marks who carries it.
function rlk:mboss/lowg_add
execute as @e[type=minecraft:mannequin,tag=rlk_av] run function rlk:mboss/lowg_add
''')
w('lowg_add', '''
attribute @s minecraft:gravity modifier add rlk:mb_lowg -0.5 add_multiplied_base
attribute @s minecraft:jump_strength modifier add rlk:mb_lowg 0.19 add_multiplied_base
attribute @s minecraft:safe_fall_distance modifier add rlk:mb_lowg 4 add_value
tag @s add rlk_lowg
''')
w('lowg_off', '''
# From rlk:tick while #mbLowG mb is not 1 and something still carries low gravity (any player or avatar tagged
# rlk_lowg: a field that ended, broke or paused, a fight that is over, a relog or crash mid-field, a view switch).
execute as @e[tag=rlk_lowg] run function rlk:mboss/lowg_rem
''')
w('lowg_rem', '''
attribute @s minecraft:gravity modifier remove rlk:mb_lowg
attribute @s minecraft:jump_strength modifier remove rlk:mb_lowg
attribute @s minecraft:safe_fall_distance modifier remove rlk:mb_lowg
tag @s remove rlk_lowg
''')

w('body', '''
# The common hitbox body (call from the module's spawn hook, at the spawn point; context yaw = facing).
# Invisible NoAI husk: boss gives stun/freeze/knockback immunity. Its HP comes from rlk:mboss cur.hp (fixed: no levels).
summon minecraft:husk ~ ~ ~ {Tags:["rlk_room","boss","rlk_mb_body","rlk_mb_inv","rlk_mb_bnew"],PersistenceRequired:1b,NoAI:1b,NoGravity:1b,Silent:1b,IsBaby:0b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0,show_particles:0b}]}
execute as @e[tag=rlk_mb_bnew,limit=1] run tp @s ~ ~ ~ ~ 0
execute as @e[tag=rlk_mb_bnew,limit=1] at @s run function rlk:mboss/body_setup
tag @e[tag=rlk_mb_bnew] remove rlk_mb_bnew
''')
w('body_setup', '''
function rlk:mboss/body_tag with storage rlk:mboss cur
# fixed HP (no levels): max = current = cur.hp; mob/setup keeps a body whose mhpM is already set
execute store result score @s mhp0 run data get storage rlk:mboss cur.hp
execute unless score @s mhp0 matches 1.. run scoreboard players set @s mhp0 1
scoreboard players operation @s mhpM = @s mhp0
scoreboard players operation @s mhpC = @s mhp0
function rlk:mob/vhp_pin
attribute @s minecraft:follow_range base set 128
attribute @s minecraft:attack_damage base set 0
attribute @s minecraft:movement_speed base set 0
function rlk:mob/setup
attribute @s minecraft:knockback_resistance base set 1
attribute @s minecraft:explosion_knockback_resistance base set 1
execute store result storage rlk:mboss a.s double 0.01 run data get storage rlk:mboss cur.scale 100
function rlk:mboss/body_scale with storage rlk:mboss a
scoreboard players set @s mres 0
''')
w('body_tag', '$tag @s add rlk_mb_$(id)')
w('body_scale', '$attribute @s minecraft:scale base set $(s)')
w('shield_size', '''
# From mob/shield_ensure on creation (with storage rlk:mboss cur.hit): click-shield size of the body.
$data merge entity @e[tag=rlk_mshield_new,limit=1] {width:$(w)f,height:$(h)f}
''')

w('tp_in', '''
# @s = player. Into the arena: short blindness hides the jump; avatar and fall marker follow.
effect give @s minecraft:blindness 1 0 true
function rlk:mboss/tp_start with storage rlk:mboss cur.start
function rlk:view/sync
function rlk:mboss/safe_start with storage rlk:mboss cur.start
execute at @s run playsound minecraft:entity.enderman.teleport hostile @s ~ ~ ~ 0.6 0.6
execute at @s run playsound minecraft:block.beacon.activate hostile @s ~ ~ ~ 0.6 0.7
''')
w('tp_start', '$execute in minecraft:overworld run tp @s $(x) $(y) $(z) $(yaw) $(pitch)')
w('safe_start', '$execute in minecraft:overworld run tp @e[tag=rlk_safe,limit=1] $(x) $(y) $(z)')

# =============================================================================================
# Won / cancelled / cleanup

w('forget', '''
# The fight record and the test flags go (sp/won_kill, sp/won_cancel, cleanup: every end of a fight). roguelike/ cleared
# #mbTest / #mbForce / #mbLock at its run start / end; the scarlet/ pack has no run, so a test fight that ended by a death
# or a reset no longer leaves them set for the next real start.
data remove storage rlk:mboss cur
scoreboard players set #mbId mb 0
scoreboard players set #mbKilled mb 0
scoreboard players set #mbTest mb 0
scoreboard players set #mbForce mb 0
scoreboard players set #mbLock mb 0
''')
w('cleanup_aux', '''
# Every entity of the fight (body, rig, hazards, props, aux objects, arena marker; chapter arena props, cm.md 12).
kill @e[tag=rlk_mb_aux]
kill @e[tag=rlk_mb_arena_prop]
kill @e[tag=rlk_mb_body]
''')
w('cleanup_fight', '''
# End of a fight without forgetting cur/ret (won reads them afterwards).
# FN-cam: a held player is released first (before the module cleanup, the stands and the body go), and the request
# ends with the fight
execute as @a[tag=@CAMH@] run function rlk:mboss/cam/release
scoreboard players set #mbCam mb 0
execute if score #mbId mb matches 1.. run function rlk:mboss/d/cleanup
function rlk:mboss/cleanup_aux
function rlk:mboss/ar/sweep
function rlk:mboss/bars_hide
# hr FN-f: the module's bars-off flag ends with the fight (the next fight's bars are drawn again)
scoreboard players set #mbBarOff mb 0
# hr FN-bal: the module's balance-off flag ends with the fight
scoreboard players set #mbBalOff mb 0
function rlk:mboss/line/clear
function rlk:mboss/music/stop
scoreboard players set #mbOn mb 0
scoreboard players set #mbSt mb 0
scoreboard players set #mbT mb 0
scoreboard players set #mbPause mb 0
scoreboard players set #mbFail mb 0
scoreboard players set #mbLd mb 0
scoreboard players set #mbNoLeash mb 0
scoreboard players set #mbLive mb 0
function rlk:mboss/player_reset
data modify storage rlk:mboss sub set value []
data modify storage rlk:mboss extra set value []
# chapter mode (AZ-CM): per-fight chapter state; #mbAr keeps its value until the next fight_vars (cb/won reads it)
scoreboard players set #mbMode mb 0
scoreboard players set #mbFloor mb 0
scoreboard players set #mbFloorHit mb 0
scoreboard players set #mbCine mb 0
scoreboard players set #mbPushOn mb 0
scoreboard players set #mbPoolPct mb 100
scoreboard players set #mbRamp mb 0
scoreboard players set #mbHitEv mb 0
scoreboard players set #mbDodgeEv mb 0
scoreboard players set #mbDodgeOk mb 0
scoreboard players set #mbPart mb 0
scoreboard players set #mbPx mb 0
scoreboard players set #mbLost mb 0
scoreboard players set #spWait mb 0
scoreboard players set #mbNoRx mb 0
scoreboard players reset #hzPmL mb
# ar FN-1: the Bond-of-Life multiplier back to 100 (only when the fight set it), its event and one-shot names gone
execute if score #mbBolRe mb matches -2147483648.. run scoreboard players set #mbBolRe mb 100
scoreboard players reset #mbHitBol mb
scoreboard players reset #mbBolIn mb
scoreboard players reset #hzBol mb
scoreboard players reset #pjBol mb
data remove storage rlk:mboss px
data remove storage rlk:mboss push
data remove storage rlk:mboss lv
''')
w('cleanup', '''
# Idempotent full cleanup without any hook: player/hook_respawn (the player died), uninstall, test stop / abort, the
# flow's reset. Never teleports the player (the flow places the player itself).
function rlk:mboss/cleanup_fight
function rlk:mboss/forget
# special bosses: no special fight pending, no start waiting for its arena
function rlk:mboss/sp/forget
# fight arenas: their forceload goes (ar/<aid>/fl_off aborts a running job of that arena first; sp/start adds it again);
# barrier bands
''' + ''.join(f'execute in minecraft:overworld run function rlk:mboss/ar/{aid}/fl_off\n' for aid, _ in ARENAS if aid != 'plaza')
  + ''.join(f'execute in minecraft:overworld run function rlk:mboss/arena/{aid}/sweep {{y0:{a["sweep"]["y0"]},y1:{a["sweep"]["y1"]}}}\n'
            for aid, a in ARENAS if aid != 'plaza' and 'sweep' in a))
SWEEP_PLAZA = '''
# Loose entities in the arena box.
execute in minecraft:overworld positioned @BOX@ run kill @e[type=minecraft:arrow,@BOXD@]
execute in minecraft:overworld positioned @BOX@ run kill @e[type=minecraft:item,@BOXD@]
execute in minecraft:overworld positioned @BOX@ run kill @e[type=minecraft:experience_orb,@BOXD@]
'''
w('arena_sweep', '''
# Loose entities in the fight arena's box (F:mboss/ar/<aid>/sweep).
function rlk:mboss/ar/sweep
''')

# =============================================================================================
# World tick, pause, out of bounds, state shells, death
w('world_cm_pre', '''
# From mboss/world in a chapter fight (#mbMode 1), before the libraries and the module tick: out of bounds of the
# chapter arena (#mbAr >= 1; the plaza's is called by world directly), the body push request cleared (a per-tick
# request: set again by the module tick, cm.md 13.5), the lockv ring buffer (mv/lockv).
execute if score #mbAr mb matches 1.. if score #mbOn mb matches 1 unless entity @a[tag=player,scores={devMode=1}] as @e[tag=rlk_body,limit=1] at @s run function rlk:mboss/ar/oob
scoreboard players set #mbPushOn mb 0
function rlk:mboss/mv/lv_sample
''')
w('world_cm_post', '''
# From mboss/world in a chapter fight (#mbMode 1), after the module tick (and the rig tick inside it): the body push
# (#mbPushOn set by the module this tick; not during the player's invulnerable skill, #inv sk), the music clock.
execute if score #mbPushOn mb matches 1 unless score #inv sk matches 1 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s rotated as @s run function rlk:mboss/push/capsule
execute if score #mbMusPh mb matches 1.. run function rlk:mboss/music/tick
''')
w('main', '''
@BEAT_HOLD@
# From rlk:tick, only while #mbLive mb is 1 (set by start_go and mboss/reload, cleared by cleanup_fight and
# here), so outside a fight the server never scans for boss entities. No body any more (killed: death_finish, /kill,
# lost): a running fight ends (#mbOn 1: sp/won -> killed: the reward hook and flow/on_clear; else cancelled), the
# leftovers and the bars go, and the scans stop until the next start.
# Low gravity is a per-tick request: cleared here, set again by the running module's tick (#mbLowG mb 1), so a
# paused fight, a missing player or body, the intro, the death sequence and every exit path drop it at once.
scoreboard players set #mbLowG mb 0
# FN-cam: the cinematic lock is the same kind of request (#mbCam mb 1 from the module's tick; rlk:tick holds or releases
# right after this function), so a pause, a missing player or body and every exit path release the player at once.
scoreboard players set #mbCam mb 0
execute if entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run return run function rlk:mboss/world
# 12-22c: no body seen is not a lost body while the arena's entities are not loaded yet (a single-player "Save and Quit" in the
# fight, then the world opened again: the first ticks run before any chunk is up) or while nobody is on: wait, the fight
# goes on when they are back. Not in the death sequence (#mbSt 2: her body goes in it).
execute if score #mbOn mb matches 1 unless score #mbSt mb matches 2 unless entity @a[tag=player,limit=1] run return 0
execute if score #mbOn mb matches 1 unless score #mbSt mb matches 2 unless function rlk:mboss/ar/loaded run return 0
execute if score #mbOn mb matches 1 run function rlk:mboss/sp/won
function rlk:mboss/cleanup_aux
function rlk:mboss/bars_hide
scoreboard players set #mbLive mb 0
''')
w('world', '''
# From mboss/main while a body exists. Pause (dead / revival / selection screen / no body entity / no tagged
# player) freezes AI, timers, hazards and projectiles; out-of-bounds puts the player back at the arrival spot.
# No tagged player (a disconnect, the tag gone) is a pause too, so the module's pause hook runs (its decals go and
# their redraw is queued for the resume) instead of the fight freezing silently.
# The libraries are scanned only while their activity flag is set (#mbMvOn #mbHzOn #mbPjOn #mbPlOn: set when
# one is created, kept by every live one in its tick, so the scan stops one tick after the last one ends).
execute unless entity @a[tag=player,limit=1] run return run function rlk:mboss/pause_tick
scoreboard players set #mbP mb 0
execute if entity @a[tag=player,scores={dead=1}] run scoreboard players set #mbP mb 1
execute unless entity @e[tag=rlk_body,limit=1] run scoreboard players set #mbP mb 1
# 12-22c: the player came (back) into a running fight (player/join/rejoin sets #mbRj 60): 3 s of pause, so that the first hit does
# not land behind the client's loading screen
execute if score #mbRj mb matches 1.. run scoreboard players set #mbP mb 1
execute if score #mbRj mb matches 1.. run scoreboard players remove #mbRj mb 1
execute if score #mbP mb matches 1 run return run function rlk:mboss/pause_tick
execute if score #mbPause mb matches 1 run function rlk:mboss/resume
execute unless score #mbAr mb matches 1.. if score #mbOn mb matches 1 unless entity @a[tag=player,scores={devMode=1}] as @e[tag=rlk_body,limit=1] at @s run function rlk:mboss/ar/plaza/oob
# chapter fights only (AZ-CM, #mbMode 1; a mid-boss tick pays these two checks): the chapter arena's out of bounds,
# the per-tick push request cleared, the lockv ring buffer (world_cm_pre); after the module tick the body push, the
# music clock (world_cm_post)
execute if score #mbMode mb matches 1 run function rlk:mboss/world_cm_pre
execute if score #mbMvOn mb matches 1 run function rlk:mboss/mv/all
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:mboss/body_tick
execute if score #mbMode mb matches 1 run function rlk:mboss/world_cm_post
execute if score #mbHzOn mb matches 1 run function rlk:mboss/hz/all
execute if score #mbPjOn mb matches 1 run function rlk:mboss/pj/all
execute if score #mbPlOn mb matches 1 run function rlk:mboss/pull/all
# hr FN-f: while the module keeps the bars off (#mbBarOff 1: mboss/bars_off, until mboss/bars_on) they are not redrawn
execute if score #mbSt mb matches 0..1 unless score #mbBarOff mb matches 1 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:mboss/bars
function rlk:mboss/line/tick
''')
w('mv/all', '''
scoreboard players set #mbMvOn mb 0
execute as @e[tag=rlk_mb_mv] run function rlk:mboss/mv/tick
''')
w('hz/all', '''
scoreboard players set #mbHzOn mb 0
# re-arm clock of #hzRearm hazards (advances only while hazards are scanned, so a paused fight freezes it too)
scoreboard players add #mbHzClk mb 1
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] at @s rotated as @s run function rlk:mboss/hz/tick
''')
w('near_all', '''
# Combat overhaul C (rlk:tick right after mboss/main, only while the perfect-dodge window is open and the fight is live and
# not paused: #dgOpen cb 1, the dodge started this tick or the 2 before, so the body has already moved 1-3 b): every dodgeable hazard in its active window that did not hit and
# every dodgeable prop that did not hit is tested once more at the dodge's start (hz/near, pj/near): a contact there is
# judged as a perfect dodge (never damage).
execute if score #mbHzOn mb matches 1 as @e[type=minecraft:marker,tag=rlk_mb_hz] at @s rotated as @s run function rlk:mboss/hz/near
execute if score #mbPjOn mb matches 1 as @e[tag=rlk_mb_pj] at @s rotated as @s run function rlk:mboss/pj/near
''')
w('pj/all', '''
scoreboard players set #mbPjOn mb 0
execute as @e[tag=rlk_mb_pj] at @s rotated as @s run function rlk:mboss/pj/tick
''')
w('pull/all', '''
scoreboard players set #mbPlOn mb 0
execute as @e[type=minecraft:marker,tag=rlk_mb_pullpt] at @s run function rlk:mboss/pull/tick
''')
w('pause_tick', '''
execute if score #mbPause mb matches 0 as @e[tag=rlk_mb_body,limit=1] at @s run function rlk:mboss/d/pause
# chapter mode (AZ-CM): the pause edge halts the music (resume restarts the phase track)
execute if score #mbPause mb matches 0 if score #mbMusPh mb matches 1.. run function rlk:mboss/music/halt
scoreboard players set #mbPause mb 1
# No boss bars on the death screen (the fight is lost).
execute if entity @a[tag=player,scores={dead=1}] run function rlk:mboss/bars_hide
''')
w('resume', '''
scoreboard players set #mbPause mb 0
execute if score #mbMusPh mb matches 1.. store result storage rlk:mboss a.ph int 1 run scoreboard players get #mbMusPh mb
execute if score #mbMusPh mb matches 1.. run function rlk:mboss/music/set with storage rlk:mboss a
execute as @e[tag=rlk_mb_body,limit=1] at @s run function rlk:mboss/d/resume
''')
OOB_PLAZA = '''
# @s = rlk_body (avatar or first-person player), at @s. Inside = between y 198 and 217 (wall 201..207,
# barrier cap above it; the volume box is taken at the body's own x/z) and within @OOB@ blocks of the axis.
execute if entity @s[y=198,dy=19] positioned @CX@ ~ @CZ@ if entity @s[distance=..@OOB@] run return 0
execute as @a[tag=player,limit=1] run function rlk:mboss/tp_start with storage rlk:mboss cur.start
execute as @a[tag=player,limit=1] run function rlk:view/sync
function rlk:mboss/safe_start with storage rlk:mboss cur.start
'''
w('oob', '''
# @s = rlk_body, at @s: the out-of-bounds check of the fight arena (F:mboss/ar/<aid>/oob; the plaza's is the M0 text).
function rlk:mboss/ar/oob
''')
w('body_tick', '''
# @s = body, at @s. #mbT = clock of the current state (0 intro, 1 fight, 2 dying).
data merge entity @s {Motion:[0d,0d,0d],Fire:-1s}
scoreboard players add #mbT mb 1
execute if score #mbSt mb matches 0 run return run function rlk:mboss/intro_shell
execute if score #mbSt mb matches 1 run return run function rlk:mboss/fight_tick
execute if score #mbSt mb matches 2 run function rlk:mboss/death_shell
''')
w('intro_shell', '''
# Untargetable intro (rlk_mb_inv). The module ends it with mboss/intro_end; cur.intro is the maximum.
function rlk:mboss/d/intro_tick
execute if score #mbSt mb matches 0 if score #mbT mb >= #mbIntro mb run function rlk:mboss/intro_end
''')
w('intro_end', '''
# Callable from anywhere (module intro hook, tests): the fight state starts, the body becomes targetable.
execute unless score #mbSt mb matches 0 run return 0
tag @e[tag=rlk_mb_body] remove rlk_mb_inv
scoreboard players set #mbSt mb 1
scoreboard players set #mbT mb 0
''')
w('fight_tick', '''
function rlk:mboss/d/tick
execute if score #mbSt mb matches 1 unless score #mbNoLeash mb matches 1 run function rlk:mboss/mv/leash
''')
w('death_start', '''
# @s = body whose HP reached 0 in combat/apply. The body stays until death_finish kills it; mboss/main then ends the
# fight (sp/won, killed).
execute if entity @s[tag=rlk_mb_dying] run return 0
tag @s add rlk_mb_dying
tag @s add rlk_mb_inv
scoreboard players set @s mhpC 0
scoreboard players set #mbKilled mb 1
scoreboard players set #mbSt mb 2
scoreboard players set #mbT mb 0
function rlk:mboss/lib_clear
function rlk:mboss/bars_hide
# Generic death roar unless the registry entry sets deathSnd false (the module plays its own death sound).
execute unless data storage rlk:mboss cur{deathSnd:0b} at @s run playsound minecraft:entity.wither.death hostile @a[tag=player] ~ ~ ~ 0.5 1.4 0.17
# chapter mode (AZ-CM): the music stops (a sting is the module's)
function rlk:mboss/music/stop
function rlk:mboss/d/death_start
''')
w('death_shell', '''
function rlk:mboss/d/death_tick
execute if score #mbT mb >= #mbDeath mb run function rlk:mboss/death_finish
''')
w('death_finish', '''
# @s = body. Once it is gone mboss/main ends the fight (#mbOn 1 -> sp/won: killed).
# hr FN-c: no poof for an entry with "poof": false (its record carries poof:0b; the boss left on its own, not killed)
execute unless data storage rlk:mboss cur{poof:0b} at @s run particle minecraft:poof ~ ~1 ~ 0.6 1 0.6 0.02 30 force @a[tag=player]
# (12-22g: and the game's own death cloud, 20 ticks after the kill, comes up far below)
execute if data storage rlk:mboss cur{poof:0b} at @s run tp @s ~ -250 ~
kill @s
''')
w('lib_clear', '''
# Cancels every running library effect (death, tests). Module decals tagged rlk_mb_hzfx go with them.
kill @e[tag=rlk_mb_hz]
kill @e[tag=rlk_mb_hzfx]
kill @e[tag=rlk_mb_pj]
kill @e[tag=rlk_mb_pullpt]
execute as @e[tag=rlk_mb_mv] run function rlk:mboss/mv/stop
''')

# =============================================================================================
# Damage to the player, true damage to mobs
HURT_TAIL = '''\
execute if score #cmDmg tmp matches ..0 run scoreboard players set #cmDmg tmp 1
# fixed stats: x the entry's atkMul / 100 (it stands for roguelike/'s attacker-level factor; the player's fixed defence
# follows in player/take_damage)
scoreboard players operation #cmDmg tmp *= #mbAtkMul mb
scoreboard players operation #cmDmg tmp /= #c100 mb
scoreboard players operation #cmKB tmp = #mbKB mb
kill @e[tag=rlk_plkb_source]
execute if score #cmKB tmp matches 1.. run function rlk:mboss/kb_src
# combat overhaul C: the hit context for player/def/judge (boss class; kind 1 direct / sector / line / disc, 2 projectile,
# 3 ring / full / mask; #mbNoDodge = no dodge and no i-frames, #mbNoParry = unparriable), the attacker = the boss body
function rlk:mboss/hurt_ctx
# 넘어뜨리는 세기: player/hit_in 이 읽고 0 으로 되돌린다. 매번 여기서 정하므로 앞 타격의 값이 남지 않는다(직접 타격 · 투사체 = 0)
scoreboard players operation #hitStr sk = #mbStrIn mb
execute as @a[tag=player,limit=1] run function rlk:player/hit_in
scoreboard players set #mbNoParry mb 0
scoreboard players set #mbNRNow mb 0
kill @e[tag=rlk_plkb_source]
scoreboard players set #mbKBDir mb 0
function rlk:mboss/hurt_ev
'''
w('hurt', '''
# Generic hit on the player. @s = the attacker (hazard marker, projectile, the body for a direct swing);
# it is the knockback source. Inputs: #mbHitPct mb (coefficient %, 100 = registry atk), #cmEl tmp
# (kind; always 0 = physical here), #mbKB mb (knockback steps, 0 none), #mbKBDir mb (0 away from @s, 1 along @s's yaw, 2
# away from the boss body). Raw damage = atk x pct x dmgMul / 10000, then x atkMul / 100. Goes through player/hit_in ->
# player/take_damage: the parry / dodge judge (player/def/judge), the fixed defence. Output: #dodged tmp 1 when the hit was avoided (i-frames, a perfect dodge, a perfect parry), #parT tmp
# the parry tier, #pdg tmp 1 a perfect dodge. One-shot inputs set around the call (hz/hurt, pj/hit, or the module before a
# direct call): #mbNoDodge mb 1 = no dodge and no i-frames for this hit (a #hzNoDodge hazard / #pjNoDodge prop),
# #mbNoParry mb 1 = unparriable (a hazard / prop marked so, mbHzNP / mbPjNP); both 0 again after the call.
# Chapter mode (AZ-CM, cm.md 13.3 / 13.4): one-shot inputs #mbNoRx (no player-side reaction; kept for the library
# options, nothing reads it here: hz/hurt and pj/hit copy their hazard's / prop's option into it) and #mbSrc
# (1 hazard, 2 projectile; 0 = a direct call) and #mbHitStr (넘어뜨리는 세기 0 ~ 2, hz/hurt 가 판정의 mbHzStr 를 넣는다;
# player/hit_in 이 #hitStr sk 로 읽는다); refused while #mbCine 1; after a call that reached the player the hit /
# dodge events #mbHitEv #mbHitEl #mbHitSh #mbHitRA #mbHitSrc / #mbDodgeEv #mbDodgeOk (read and cleared by the module).
# ar FN-1: an attacker with mbBol (a hazard / prop made with the Bond-of-Life option) finishes in mboss/hurt_bol.
scoreboard players set #dodged tmp 0
scoreboard players operation #mbNRIn mb = #mbNoRx mb
scoreboard players set #mbNoRx mb 0
scoreboard players operation #mbSrcIn mb = #mbSrc mb
scoreboard players set #mbSrc mb 0
scoreboard players operation #mbStrIn mb = #mbHitStr mb
scoreboard players set #mbHitStr mb 0
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0
execute if score #mbSt mb matches 2 run return 0
execute if score #mbCine mb matches 1 run return 0
scoreboard players set #mbShIn mb 0
scoreboard players operation #mbNRNow mb = #mbNRIn mb
scoreboard players operation #cmDmg tmp = #mbAtk mb
scoreboard players operation #cmDmg tmp *= #mbHitPct mb
scoreboard players operation #cmDmg tmp *= #mbDmgMul mb
scoreboard players operation #cmDmg tmp /= #c10000 mb
# ar FN-1: a Bond-of-Life hit (@s = its hazard / prop with mbBol) goes on in mboss/hurt_bol (+1 command per hit)
execute if score @s mbBol matches 1.. run return run function rlk:mboss/hurt_bol
''' + HURT_TAIL)
w('hurt_bol', '''
# ar FN-1 (scratchpad ar/contract.md 3.1): the rest of mboss/hurt for a Bond-of-Life hit, @s = its hazard marker or
# projectile prop (mbBol 1..100; #mbBolIn = mbBol for this call). The raw damage x #mbBolRe mb / 100 (the module's
# multiplier, unset = 100) before the hit; after a hit that reached the player (not dodged; a refused one never gets
# here) #mbHitBol mb = mbBol (the module reads and clears it). #mbBolIn is gone again afterwards.
scoreboard players operation #mbBolIn mb = @s mbBol
execute unless score #mbBolRe mb matches 0.. run scoreboard players set #mbBolRe mb 100
scoreboard players operation #cmDmg tmp *= #mbBolRe mb
scoreboard players operation #cmDmg tmp /= #c100 mb
''' + HURT_TAIL + '''execute if score #dodged tmp matches 0 run scoreboard players operation #mbHitBol mb = #mbBolIn mb
scoreboard players reset #mbBolIn mb
''')
w('hurt_ev', '''
# @s = the attacker of a mboss/hurt call that reached the player (cm.md 13.3). Landed: #mbHitEv +1 with its element,
# shield-before-the-hit, re-arming / lingering source (#hzRearm hazard) and source kind (1 hazard, 2 projectile, 3 direct).
# Dodged: #mbDodgeEv +1; #mbDodgeOk 1 only for a one-shot strike hazard (no re-arm, tell >= 12 t, dodgeable) or a projectile.
execute if score #dodged tmp matches 1 run return run function rlk:mboss/hurt_dodge
scoreboard players add #mbHitEv mb 1
scoreboard players operation #mbHitEl mb = #cmEl tmp
scoreboard players operation #mbHitSh mb = #mbShIn mb
scoreboard players set #mbHitRA mb 0
execute if score #mbSrcIn mb matches 1 if score @s mbHzRA matches 1.. run scoreboard players set #mbHitRA mb 1
scoreboard players set #mbHitSrc mb 3
execute if score #mbSrcIn mb matches 1..2 run scoreboard players operation #mbHitSrc mb = #mbSrcIn mb
''')
w('hurt_dodge', '''
# A hit that did not land (#dodged 1): #mbDodgeEv +1; #mbDodgeOk 1 (the "perfect" event, e.g. Azhdaha's brand cleanse) only
# for a perfect dodge (#pdg tmp 1) or a perfect parry (#parT tmp 3) - not for i-frames (burst, revive, fall) - of a real
# attack: not of a re-arming (lingering) hazard. (Before combat overhaul C: a dash-dodged projectile or one-shot hazard
# with a tell >= 12 t; the timing judge replaces the tell rule.)
scoreboard players add #mbDodgeEv mb 1
execute unless score #pdg tmp matches 1 unless score #parT tmp matches 3 run return 0
execute if score #mbSrcIn mb matches 1 if score @s mbHzRA matches 1.. run return 0
scoreboard players set #mbDodgeOk mb 1
''')
w('hurt_ctx', '''
# @s = the attacker of a mboss/hurt call (hazard marker, prop, body). The one-shot hit context of player/def/judge.
tag @e[tag=rlk_hc_atk] remove rlk_hc_atk
scoreboard players set #hcC tmp 2
scoreboard players set #hcK tmp 1
execute if score #mbSrcIn mb matches 2 run scoreboard players set #hcK tmp 2
execute if score #mbSrcIn mb matches 1 if score @s mbHzK matches 2 run scoreboard players set #hcK tmp 3
execute if score #mbSrcIn mb matches 1 if score @s mbHzK matches 5..6 run scoreboard players set #hcK tmp 3
scoreboard players operation #hcND tmp = #mbNoDodge mb
scoreboard players operation #hcNP tmp = #mbNoParry mb
tag @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] add rlk_hc_atk
''')
w('kb_src', '''
execute at @e[tag=rlk_body,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_plkb_source"]}
execute if score #mbKBDir mb matches 2 unless entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run scoreboard players set #mbKBDir mb 0
execute if score #mbKBDir mb matches 0 at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~180 0 run tp @e[tag=rlk_plkb_source,limit=1] ~ ~ ~ ~ 0
execute if score #mbKBDir mb matches 1 at @e[tag=rlk_body,limit=1] rotated as @s rotated ~ 0 run tp @e[tag=rlk_plkb_source,limit=1] ~ ~ ~ ~ 0
execute if score #mbKBDir mb matches 2 at @e[tag=rlk_body,limit=1] facing entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] feet rotated ~180 0 run tp @e[tag=rlk_plkb_source,limit=1] ~ ~ ~ ~ 0
''')
w('true_hit', '''
# True damage to @s (any rlk_mob, normally the body) at @s: #mbTrue mb = damage (#mbTrueEl mb is kept for the
# callers; scarlet/ has no element, every number is physical). Goes through combat/apply (kill, death_start) but
# skips the modifiers and the module hooks (#trueDmg). Never call it from inside combat/apply.
# A lethal hit on the body runs mboss/death_start (and the module's death_start) BEFORE this returns: when
# called from the module's own tick, stop that tick right after it if #mbSt mb is 2 (hz/pj/pull refuse
# anyway while the boss is dying).
scoreboard players add #hitLanded tmp 0
scoreboard players operation #mbSaveHL mb = #hitLanded tmp
function rlk:combat/clear_atkflags
scoreboard players operation #dmg tmp = #mbTrue mb
scoreboard players set #crit tmp 0
scoreboard players set #stunHit tmp 0
scoreboard players set #basic tmp 0
scoreboard players operation #elem tmp = #mbTrueEl mb
scoreboard players set #trueDmg tmp 1
function rlk:combat/apply
scoreboard players set #trueDmg tmp 0
scoreboard players operation #hitLanded tmp = #mbSaveHL mb
''')
w('true_pct', '''
# @s = target: true damage of $(pct) % of its max HP (mhpM / 100 x pct, overflow-safe). Colour = #mbTrueEl.
scoreboard players operation #mbTrue mb = @s mhpM
scoreboard players operation #mbTrue mb /= #c100 mb
$scoreboard players set #t mb $(pct)
scoreboard players operation #mbTrue mb *= #t mb
execute if score #mbTrue mb matches ..0 run scoreboard players set #mbTrue mb 1
function rlk:mboss/true_hit
''')

# =============================================================================================
# Aux objects (rlk_mb_hit): hit routing from combat/apply
w('aux_hit', '''
# From combat/apply after combat/apply_mods (@s = aux with rlk_mb_hit; #dmg #elem #crit known). #dmg is
# already modified exactly like a hit on the body (the aux's own mres), so a pool sized as a share of the boss's max HP
# (#auxHpPct) breaks in that share
# of the boss's kill time. The module hook may change #dmg or take over completely (#mbAuxDone mb 1); by
# default #dmg comes off the aux's mhpC with a number. Nothing here re-enters combat/apply; a broken aux gets
# rlk_mb_broken and the module acts on it in its tick.
scoreboard players set #hitLanded tmp 1
execute unless entity @s[tag=rlk_mb_broken] run function rlk:mboss/aux_hit2
''')
w('aux_hit2', '''
scoreboard players set #mbAuxDone mb 0
function rlk:mboss/d/aux_hit
execute if score #mbAuxDone mb matches 1 run return 0
function rlk:mboss/aux/take
''')
w('aux/take', '''
# @s = aux: #dmg off its own pool (mhpC/mhpM, shown by its overhead bar), number, flash. A hit of no damage does nothing.
execute if score #dmg tmp matches ..0 run return 0
scoreboard players operation @s mhpC -= #dmg tmp
function rlk:mboss/aux/number
execute if score @s mhpC matches ..0 run function rlk:mboss/aux/broke
''')
w('aux/number', '''
# Damage number at @s (same look as combat/apply).
function rlk:combat/color
execute store result storage rlk:combat dmg int 1 run scoreboard players get #dmg tmp
execute store result storage rlk:combat ox float 0.1 run random value -8..8
execute store result storage rlk:combat oz float 0.1 run random value -8..8
execute store result storage rlk:combat oy float 0.1 run random value 16..26
execute if score #crit tmp matches 1 run function rlk:combat/text_crit_macro with storage rlk:combat
execute unless score #crit tmp matches 1 run function rlk:combat/text_normal_macro with storage rlk:combat
particle minecraft:crit ~ ~1 ~ 0.25 0.35 0.25 0.12 8
''')
w('aux/broke', '''
scoreboard players set @s mhpC 0
tag @s add rlk_mb_broken
scoreboard players add #mbAuxBroke mb 1
''')
w('aux/spawn', '''
# Helper object the player can hit (stars, cores ...), at the execution position. Options set before the
# call: #auxHpPct mb = HP pool in % of the body's max HP (scales with the boss level; preferred), else
# #auxHp mb = fixed HP pool; #auxRes mb = RES %. Invisible NoAI husk with the boss tag (no stun, freeze,
# knockback), rlk_mob + overhead HP bar, a click shield, the boss level; never rlk_zmob. Player hits on it
# take the same modifiers as hits on the body (combat/apply_mods). The new one carries rlk_mb_auxlast until
# the next aux/spawn: add the module's own tags/visuals to it.
tag @e[tag=rlk_mb_auxlast] remove rlk_mb_auxlast
summon minecraft:husk ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_mb_hit","boss","rlk_mb_auxlast"],PersistenceRequired:1b,NoAI:1b,NoGravity:1b,Silent:1b,IsBaby:0b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0,show_particles:0b}]}
execute as @e[tag=rlk_mb_auxlast,limit=1] at @s run function rlk:mboss/aux/setup
scoreboard players set #auxHp mb 100
scoreboard players set #auxHpPct mb 0
scoreboard players set #auxRes mb 0
scoreboard players reset #auxShW mb
scoreboard players reset #auxShH mb
scoreboard players reset #auxHbY mb
''')
w('aux/setup', '''
attribute @s minecraft:attack_damage base set 0
attribute @s minecraft:movement_speed base set 0
function rlk:mob/setup
attribute @s minecraft:knockback_resistance base set 1
attribute @s minecraft:explosion_knockback_resistance base set 1
execute if score #auxHpPct mb matches 1.. run function rlk:mboss/aux/pool_pct
scoreboard players operation @s mhpM = #auxHp mb
execute unless score @s mhpM matches 1.. run scoreboard players set @s mhpM 1
scoreboard players operation @s mhpC = @s mhpM
scoreboard players operation @s mres = #auxRes mb
# AP-FW (cm.md 13.12): the click shield size and the HP-bar height of this aux (one-shot options of aux/spawn)
execute if score #auxShW mb matches 1.. run function rlk:mboss/aux/shield_pre
execute if score #auxHbY mb matches -100..100 run function rlk:mboss/aux/hb_y
''')
w('aux/pool_pct', '''
# #auxHp mb = body max HP x #auxHpPct / 100 (1..100 %, overflow-safe; no body = #auxHp unchanged).
execute unless entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run return 0
execute if score #auxHpPct mb matches 101.. run scoreboard players set #auxHpPct mb 100
scoreboard players operation #t mb = @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] mhpM
execute if score #t mb matches 10000000.. run return run function rlk:mboss/aux/pool_big
scoreboard players operation #t mb *= #auxHpPct mb
scoreboard players operation #t mb /= #c100 mb
scoreboard players operation #auxHp mb = #t mb
''')
w('aux/pool_big', '''
scoreboard players operation #t mb /= #c100 mb
scoreboard players operation #t mb *= #auxHpPct mb
scoreboard players operation #auxHp mb = #t mb
''')

# =============================================================================================
# Bars
w('bars_show', '''
# Order matters: a bar made visible later is drawn below the others.
bossbar set rlk:mboss players @a[tag=player]
bossbar set rlk:mboss_state players @a[tag=player]
bossbar set rlk:mboss_sub players @a[tag=player]
bossbar set rlk:mboss visible true
bossbar set rlk:mboss_state visible true
bossbar set rlk:mboss_sub visible true
scoreboard players set #mbBar mb 1
''')
w('bars_hide', '''
bossbar set rlk:mboss visible false
bossbar set rlk:mboss_state visible false
bossbar set rlk:mboss_sub visible false
scoreboard players set #mbBar mb 0
''')
# hr FN-f (S1 of the 홍련 plan; PLAN FE-6, hr/contract.md §3.1): the module's mid-fight bars switch (mboss_lib.bars(on)).
# bars_hide / bars_show above stay as they are (death_start, pause_tick, cleanup_fight, init, main, tick, start_go and
# mboss/bars call them): only these two wrappers touch the flag that keeps mboss/world from redrawing the bars.
w('bars_off', '''
# hr FN-f (mboss_lib.bars(0); any executor): the boss bars go and stay hidden until bars_on (#mbBarOff 1: mboss/world
# skips mboss/bars, the only re-show). fight_vars and cleanup_fight clear the flag.
scoreboard players set #mbBarOff mb 1
function rlk:mboss/bars_hide
''')
w('bars_on', '''
# hr FN-f (mboss_lib.bars(1); any executor): the boss bars come back now and are redrawn every tick again.
scoreboard players set #mbBarOff mb 0
function rlk:mboss/bars_show
''')
w('bars', '''
# @s = body. Line 1: name + rlk:mboss extra[]. Line 2: bossui HP bar
# with the under-bar the module fills in its bars hook (#buSub #buSubMax #buSubCol). Line 3: rlk:mboss sub[].
execute unless score #mbBar mb matches 1 run function rlk:mboss/bars_show
# A relogged player keeps the bars (player lists refresh every tick, order unchanged).
bossbar set rlk:mboss players @a[tag=player]
bossbar set rlk:mboss_state players @a[tag=player]
bossbar set rlk:mboss_sub players @a[tag=player]
bossbar set rlk:mboss name [{nbt:"cur.title",storage:"rlk:mboss",interpret:true},{nbt:"extra[]",storage:"rlk:mboss",interpret:true,separator:""}]
scoreboard players operation #buHp bu = @s mhpC
scoreboard players operation #buMax bu = @s mhpM
execute if score #mbSt mb matches 0 if score #mbT mb matches ..29 run function rlk:mboss/bars_ramp
# chapter fights (AZ-CM): the repool refill, the bossui options back to 0 before d/bars (bars_cm)
execute if score #mbMode mb matches 1 run function rlk:mboss/bars_cm
scoreboard players set #buSub bu 0
scoreboard players set #buSubMax bu 1
scoreboard players set #buSubCol bu 0
function rlk:mboss/d/bars
function rlk:bossui/draw
# + the balance gauge row (tools/build_balance.py: storage rlk:bal brow, written when it changes; it moves back the bar
# width itself, so the line keeps its width; no brow = nothing)
bossbar set rlk:mboss_state name [{nbt:"line[]",storage:"rlk:bu",interpret:true,separator:""},{nbt:"brow",storage:"rlk:bal",interpret:true}]
bossbar set rlk:mboss_sub name {nbt:"sub[]",storage:"rlk:mboss",interpret:true,separator:""}
''')
w('bars_cm', '''
# From mboss/bars in a chapter fight (#mbMode 1): after mboss/repool the new pool's bar refills over 30 t (#mbRamp);
# the bossui options (tools/build_bossbar.py), 0 = the default look, are reset before d/bars every call (cm.md 11):
# #buHpCol HP colour code, #buNoNum 1 = no numbers. (bossui/draw also resets both after every draw, so a mid-boss
# fight, which never sets them, and Raiden always draw the M0 line.)
execute if score #mbRamp mb matches 1.. run function rlk:mboss/bars_repool
scoreboard players set #buHpCol bu 0
scoreboard players set #buNoNum bu 0
''')
w('bars_ramp', '''
# Intro: the HP bar fills over 1.5 s.
scoreboard players operation #buHp bu *= #mbT mb
scoreboard players operation #buHp bu /= #c30 mb
''')
w('bars_repool', '''
# After mboss/repool (#mbRamp 30..1): the new pool's bar refills over 30 t (#buHp x (30 - ramp) / 30, overflow-safe).
scoreboard players remove #mbRamp mb 1
scoreboard players set #t mb 30
scoreboard players operation #t mb -= #mbRamp mb
scoreboard players operation #h mb = #buHp bu
execute if score #h mb matches 10000000.. run scoreboard players operation #buHp bu /= #c30 mb
scoreboard players operation #buHp bu *= #t mb
execute if score #h mb matches ..9999999 run scoreboard players operation #buHp bu /= #c30 mb
''')
# =============================================================================================
# Typed subtitle lines
w('line/say', '''
# Typed subtitle: {t:"text",c:"#colour",gap:ticks per step,hold:ticks the full line stays,snd:0 none/1 soft/2 stern}.
# Grows two characters per step with a quiet tick; a new line replaces the running one.
$data modify storage rlk:mboss ln set value {t:"$(t)",c:"$(c)",n:0,stay:0}
$scoreboard players set #mbLnGap mb $(gap)
$scoreboard players set #mbLnHold mb $(hold)
$scoreboard players set #mbLnSnd mb $(snd)
execute if score #mbLnGap mb matches ..0 run scoreboard players set #mbLnGap mb 1
execute store result score #mbLnLen mb run data get storage rlk:mboss ln.t
scoreboard players set #mbLnN mb 0
scoreboard players set #mbLnT mb 0
scoreboard players set #mbLn mb 1
execute if score #mbLnSnd mb matches 1 as @a[tag=player] at @s run playsound minecraft:block.amethyst_block.resonate voice @s ~ ~ ~ 0.6 0.8
execute if score #mbLnSnd mb matches 2 as @a[tag=player] at @s run playsound minecraft:block.bell.resonate voice @s ~ ~ ~ 0.45 0.55
function rlk:mboss/line/step
''')
w('line/tick', '''
execute unless score #mbLn mb matches 1 run return 0
execute if entity @a[tag=player,scores={dead=1}] run return 0
scoreboard players add #mbLnT mb 1
execute if score #mbLnT mb >= #mbLnGap mb run function rlk:mboss/line/next
''')
w('line/next', '''
scoreboard players set #mbLnT mb 0
function rlk:mboss/line/step
''')
w('line/step', '''
scoreboard players add #mbLnN mb 2
execute if score #mbLnN mb > #mbLnLen mb run scoreboard players operation #mbLnN mb = #mbLnLen mb
execute store result storage rlk:mboss ln.n int 1 run scoreboard players get #mbLnN mb
function rlk:mboss/line/cut with storage rlk:mboss ln
scoreboard players operation #mbLnStay mb = #mbLnGap mb
scoreboard players add #mbLnStay mb 6
execute if score #mbLnN mb >= #mbLnLen mb run scoreboard players operation #mbLnStay mb = #mbLnHold mb
execute store result storage rlk:mboss ln.stay int 1 run scoreboard players get #mbLnStay mb
scoreboard players operation #mbLnTtl mb = #mbLnStay mb
scoreboard players add #mbLnTtl mb 12
function rlk:mboss/line/show with storage rlk:mboss ln
scoreboard players operation @a[tag=player] ttlT = #mbLnTtl mb
execute as @a[tag=player] at @s run playsound minecraft:block.note_block.hat voice @s ~ ~ ~ 0.3 1 0
execute if score #mbLnN mb >= #mbLnLen mb run scoreboard players set #mbLn mb 0
''')
w('line/cut', '$data modify storage rlk:mboss ln.cur set string storage rlk:mboss ln.t 0 $(n)')
w('line/show', '''
$title @a[tag=player] times 0 $(stay) 12
$title @a[tag=player] subtitle {nbt:"ln.cur",storage:"rlk:mboss",color:"$(c)",bold:true}
execute as @a[tag=player] run function rlk:view/ttl_blank
''')
w('line/clear', '''
execute unless score #mbLn mb matches 1 run return 0
scoreboard players set #mbLn mb 0
title @a[tag=player] subtitle ""
scoreboard players set @a[tag=player,scores={ttlT=1..}] ttlT 0
''')

# =============================================================================================
# Dispatchers
for hook in L.HOOKS:
    args = L.MACRO_HOOKS.get(hook)
    if hook in L.ALL_MODULE_HOOKS:
        lines = [f'# GENERATED dispatcher: rlk:<fn root>/{hook} of every enabled boss module (none needs to be running).']
        lines += [f'function rlk:{L.fn_root(b)}/{hook}' for b in BOSSES]
        out.write('mboss/d/' + hook, '\n'.join(lines))
        continue
    lines = [f'# GENERATED dispatcher: rlk:<fn root>/{hook} of the running boss (#mbId mb = registry n).']
    if hook == 'tick':
        lines.append('# balance gauge (registry "bal", mboss_lib.BAL_HOOKS): a groggy body (@s grgT >= 1) runs its bal_tick instead (last '
                     'line: no extra command otherwise)')
    for b in BOSSES:
        if hook == 'tick' and b.get('bal'):
            lines.append(f'execute if score #mbId mb matches {b["n"]} unless score @s grgT matches 1.. run return run function rlk:{L.fn_root(b)}/tick')
        elif args:
            argtxt = '{' + ','.join(f'{a}:$({a})' for a in args) + '}'
            lines.append(f'$execute if score #mbId mb matches {b["n"]} run return run function rlk:{L.fn_root(b)}/{hook} {argtxt}')
        elif hook == 'incoming' and b.get('kind', 'mid') in ('chapter', 'special'):
            # chapter and special bosses: the module's incoming, then the framework floor (mboss/floor, cm.md 7.2)
            lines.append(f'execute if score #mbId mb matches {b["n"]} run return run function rlk:mboss/cb/inc/{b["id"]}')
        else:
            lines.append(f'execute if score #mbId mb matches {b["n"]} run return run function rlk:{L.fn_root(b)}/{hook}')
    if args:
        lines.append('$scoreboard players set #mbReqT mb $(' + args[0] + ')')
    if hook == 'tick':
        lines.append('execute if score @s grgT matches 1.. run return run function rlk:mboss/d/bal_tick')
    out.write('mboss/d/' + hook, '\n'.join(lines))

# Balance gauge hooks (mboss_lib.BAL_HOOKS): dispatchers over the enabled entries with the registry flag "bal" only;
# bal_has answers rlk:bal/init (a gauge for this boss?), the others fail for an unflagged boss (never reached).
BAL_BOSSES = [b for b in BOSSES if b.get('bal')]
out.write('mboss/d/bal_has', '\n'.join(
    ['# GENERATED: return 1 when the running boss (#mbId mb) has the balance gauge (registry "bal", rlk:bal/init).']
    + [f'execute if score #mbId mb matches {b["n"]} run return 1' for b in BAL_BOSSES] + ['return fail']))
for hook in L.BAL_HOOKS:
    out.write('mboss/d/' + hook, '\n'.join(
        [f'# GENERATED dispatcher: rlk:<fn root>/{hook} of the running boss with the balance gauge (registry "bal").']
        + [f'execute if score #mbId mb matches {b["n"]} run return run function rlk:{L.fn_root(b)}/{hook}' for b in BAL_BOSSES]
        + ['return fail']))

# =============================================================================================
# Hazard library (hz)
for kind, keys, body in (
    ('disc', ['r', 'tell', 'dmg'], ['$scoreboard players set #hzR mb $(r)', 'scoreboard players set #hzK mb 1']),
    ('ring', ['r0', 'r', 'tell', 'dmg'], ['$scoreboard players set #hzR mb $(r)', '$scoreboard players set #hzR0 mb $(r0)',
                                          'scoreboard players set #hzK mb 2']),
    ('sector', ['r', 'a', 'tell', 'dmg'], ['$scoreboard players set #hzR mb $(r)', '$scoreboard players set #hzAng mb $(a)',
                                           '$execute store result score #hzC mb run data get storage rlk:mboss cos[$(a)]',
                                           'scoreboard players set #hzK mb 3']),
    ('line', ['len', 'w', 'tell', 'dmg'], ['$scoreboard players set #hzR mb $(len)', '$scoreboard players set #hzHW mb $(w)',
                                           'scoreboard players set #hzK mb 4']),
    ('full', ['tell', 'dmg'], ['scoreboard players operation #hzR mb = #mbArW10 mb', 'scoreboard players set #hzK mb 5']),
):
    doc = {
        'disc': 'Filled circle of radius r around the execution position.',
        'ring': 'Annulus r0..r (the hole is safe). For a jumpable wave set #hzY1 small (e.g. 7 = 0.7 b).',
        'sector': 'Sector/arc: radius r, half-angle a degrees (1..180, 180 = full 360 swing) around the aim;'
                  ' option #hzR0 makes it an arc (inner part safe).',
        'line': 'Rectangle: from the execution position forward len, total width w (option #hzBack starts it behind).',
        'full': 'The whole arena; option #hzR0 = safe circle (radius, tenths) around the execution position.',
    }[kind]
    w('hz/' + kind, '\n'.join([
        f'# {doc}',
        '# As anything, positioned on the floor point, rotated = aim (pitch ignored). tell = ticks of telegraph',
        '# until the hit is resolved, dmg = % of the boss base hit (0 = telegraph only). Units: tenths of a block.',
        '# Options: opts_reset (#hzGrp = volley group, see mboss/grp_new; #hzNoDodge 1 = no dodge, no i-frames;',
        '# #hzNoParry 0 / 1 = parryable / not (default -1: hz/np_def: only no-dodge, per-mille, full-arena, mask and re-arming',
        '# hazards; an unparriable hazard that can be dodged flashes the warning glint: hz/np_auto, or its module at the tell);',
        '# #hzRearm N = a hit disarms it for N ticks only, then it can hit again; live changes: hz/aim, hz/resize).',
        f'# Call: function rlk:mboss/hz/{kind} {{' + ','.join(f'{k}:..' for k in keys) + '}'] + body + [
        '$scoreboard players set #hzW mb $(tell)', '$scoreboard players set #hzD mb $(dmg)',
        'function rlk:mboss/hz/make']))

w('hz/make', '''
# In the caller's context (floor point, aim yaw). Summons the hazard marker, then resets the options.
# Refused while the boss is dying (#mbSt 2: a lethal true hit inside the module tick must not leave
# hazards behind lib_clear); #hzLast is then 0.
execute if score #mbSt mb matches 2 run scoreboard players set #hzLast mb 0
execute if score #mbSt mb matches 2 run function rlk:mboss/opts_reset
execute if score #mbSt mb matches 2 run return fail
scoreboard players set #mbHzOn mb 1
execute rotated ~ 0 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_hz","rlk_mb_aux","rlk_room","rlk_mb_hznew"]}
execute rotated ~ 0 as @e[tag=rlk_mb_hznew,limit=1] run tp @s ~ ~ ~ ~ ~
execute as @e[tag=rlk_mb_hznew,limit=1] at @s rotated as @s run function rlk:mboss/hz/init
tag @e[tag=rlk_mb_hznew] remove rlk_mb_hznew
function rlk:mboss/opts_reset
''')
w('hz/init', '''
# @s = new hazard marker, at/rotated as @s. Scores from #hz* (tenths -> milliblocks).
scoreboard players operation @s mbHzK = #hzK mb
scoreboard players operation @s mbHzW = #hzW mb
scoreboard players operation @s mbHzD = #hzD mb
scoreboard players operation @s mbHzA = #hzAct mb
scoreboard players operation @s mbHzE = #mbEl mb
execute if score #hzEl mb matches 0.. run scoreboard players operation @s mbHzE = #hzEl mb
scoreboard players operation @s mbHzB = #hzKB mb
# Knockback direction: 0 away from the origin, 1 along the aim, 2 away from the boss body (round X: a hazard centred on a locked
# spot pushes a player who stepped in past it away from the boss, not into it), -1 (default) = shape default (lines 1, else 0).
scoreboard players operation @s mbHzKD = #hzKBDir mb
execute unless score @s mbHzKD matches 0..2 run scoreboard players set @s mbHzKD 0
execute if score @s mbHzK matches 4 unless score #hzKBDir mb matches 0..2 run scoreboard players set @s mbHzKD 1
scoreboard players operation @s mbHzS = #hzSfx mb
scoreboard players operation @s mbHzV = #hzVis mb
scoreboard players operation @s mbHzG = #hzGrp mb
scoreboard players operation @s mbHzND = #hzNoDodge mb
scoreboard players operation @s mbHzRA = #hzRearm mb
scoreboard players set @s mbHzRT 0
# chapter mode (AZ-CM): no player-side reaction; the mask's safe group (0 = this hazard's own id, set below)
scoreboard players operation @s mbHzNR = #hzNR mb
scoreboard players operation @s mbHzSG = #hzSafeG mb
execute if score #hzPm mb matches 1.. run function rlk:mboss/hz/init_pm
# ar FN-1: the Bond-of-Life option (#hzBol, spent there)
execute if score #hzBol mb matches 1.. run function rlk:mboss/hz/init_bol
scoreboard players operation @s mbHzCol = @s mbHzE
execute if score #hzCol mb matches 0.. run scoreboard players operation @s mbHzCol = #hzCol mb
execute if score #hzQuiet mb matches 1 run tag @s add rlk_mb_hzq
execute if score @s mbHzW matches ..0 run scoreboard players set @s mbHzW 1
execute if score @s mbHzA matches ..0 run scoreboard players set @s mbHzA 1
scoreboard players set @s mbHzT -1
scoreboard players set @s mbHzHit 0
# a member made after its volley group already landed its hit is harmless from the start (#mbGrpL, grp_mark)
execute if score @s mbHzG matches 1.. if score @s mbHzG = #mbGrpL mb run scoreboard players set @s mbHzHit 1
# ... also when a #hzRearm hazard's hit overwrote #mbGrpL since (#mbGrpL2 = the last group landed by a one-shot hit)
execute if score @s mbHzG matches 1.. if score @s mbHzG = #mbGrpL2 mb run scoreboard players set @s mbHzHit 1
scoreboard players operation @s mbHzL = @s mbHzW
scoreboard players operation @s mbHzL += @s mbHzA
scoreboard players operation @s mbHzL += #hzLinger mb
scoreboard players add #hzId mb 1
scoreboard players operation @s mbHzI = #hzId mb
scoreboard players operation #hzLast mb = #hzId mb
execute if score @s mbHzSG matches 0 run scoreboard players operation @s mbHzSG = @s mbHzI
scoreboard players operation @s mbHzY0 = #hzY0 mb
scoreboard players operation @s mbHzY0 *= #c100 mb
scoreboard players operation @s mbHzY1 = #hzY1 mb
scoreboard players operation @s mbHzY1 *= #c100 mb
scoreboard players operation @s mbHzR = #hzR mb
scoreboard players operation @s mbHzR *= #c100 mb
scoreboard players operation @s mbHzR0 = #hzR0 mb
scoreboard players operation @s mbHzR0 *= #c100 mb
scoreboard players set @s mbHzAng 180
scoreboard players set @s mbHzC 0
execute if score @s mbHzK matches 3 run function rlk:mboss/hz/init_sector
execute if score @s mbHzK matches 4 run function rlk:mboss/hz/init_line
# Squared bounds with a 0.3-block body pad: outer grows, inner (safe hole) shrinks.
scoreboard players operation #t mb = @s mbHzR
scoreboard players add #t mb 300
scoreboard players operation @s mbHzRR = #t mb
scoreboard players operation @s mbHzRR *= #t mb
scoreboard players operation #t mb = @s mbHzR0
scoreboard players remove #t mb 300
execute if score #t mb matches ..-1 run scoreboard players set #t mb 0
scoreboard players operation @s mbHzRI = #t mb
scoreboard players operation @s mbHzRI *= #t mb
# full: the safe circle is exact (body centre inside = safe).
execute if score @s mbHzK matches 5 run scoreboard players operation @s mbHzRI = @s mbHzR0
execute if score @s mbHzK matches 5 run scoreboard players operation @s mbHzRI *= @s mbHzR0
# mask (kind 6, AZ-CM): the safe distance (R0 + 0.3 b) squared
execute if score @s mbHzK matches 6 run function rlk:mboss/hz/init_mask
# Local forward axis x1000 from a temporary marker (exact, no trigonometry at runtime).
execute positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_hzax"]}
execute store result score #ox mb run data get entity @s Pos[0] 1000
execute store result score #oz mb run data get entity @s Pos[2] 1000
execute store result score @s mbHzFX run data get entity @e[tag=rlk_mb_hzax,limit=1] Pos[0] 1000
execute store result score @s mbHzFZ run data get entity @e[tag=rlk_mb_hzax,limit=1] Pos[2] 1000
scoreboard players operation @s mbHzFX -= #ox mb
scoreboard players operation @s mbHzFZ -= #oz mb
kill @e[tag=rlk_mb_hzax]
function rlk:mboss/hz/init_draw
# 플레이어를 넘어뜨리는 세기: 맞는 틱에 hz/hurt 가 읽는다
scoreboard players operation @s mbHzStr = #hzStr mb
# combat overhaul C: unparriable (#hzNoParry 1 / 2, else the default rule hz/np_def) and, for an unparriable hazard, the
# warning glint when it is one to dodge and its own wind-up is the tell (hz/np_auto)
scoreboard players operation @s mbHzNP = #hzNoParry mb
execute unless score @s mbHzNP matches 0..2 run function rlk:mboss/hz/np_def
execute if score @s mbHzNP matches 1.. run function rlk:mboss/hz/np_auto
execute if score @s mbHzV matches 1.. run scoreboard players set #hzEv mb 0
execute if score @s mbHzV matches 1.. run function rlk:mboss/d/hz_vis
''')
w('hz/init_sector', '''
scoreboard players operation @s mbHzAng = #hzAng mb
execute if score @s mbHzAng matches ..0 run scoreboard players set @s mbHzAng 1
execute if score @s mbHzAng matches 181.. run scoreboard players set @s mbHzAng 180
scoreboard players operation @s mbHzC = #hzC mb
''')
w('hz/init_line', '''
# len = mbHzR, back = mbHzR0; half width (tenths of the full width x 50) with the body pad.
scoreboard players operation @s mbHzHW = #hzHW mb
scoreboard players operation @s mbHzHW *= #c100 mb
scoreboard players operation @s mbHzHW /= #c2 mb
scoreboard players operation @s mbHzC = @s mbHzHW
scoreboard players add @s mbHzHW 300
scoreboard players operation @s mbHzR0 = #hzBack mb
scoreboard players operation @s mbHzR0 *= #c100 mb
scoreboard players operation @s mbHzLo = @s mbHzR0
scoreboard players operation @s mbHzLo *= #cm1 mb
scoreboard players remove @s mbHzLo 300
scoreboard players operation @s mbHzHi = @s mbHzR
scoreboard players add @s mbHzHi 300
''')
w('hz/init_draw', '''
# Particle drawing parameters in the marker's data (read with "with storage rlk:mboss hzp"):
# k/k0 = outer/inner circle bucket (0.5 b, max 30 b), kr = ray bucket (max 45 b), kw = bar bucket.
scoreboard players operation #kraw mb = @s mbHzR
scoreboard players add #kraw mb 250
scoreboard players operation #kraw mb /= #c500 mb
scoreboard players operation #k0raw mb = @s mbHzR0
scoreboard players add #k0raw mb 250
scoreboard players operation #k0raw mb /= #c500 mb
scoreboard players operation #k mb = #kraw mb
execute if score #k mb matches ..0 run scoreboard players set #k mb 1
execute if score #k mb matches 61.. run scoreboard players set #k mb 60
execute store result entity @s data.k int 1 run scoreboard players get #k mb
scoreboard players operation #k0 mb = #k0raw mb
execute if score #k0 mb matches ..0 run scoreboard players set #k0 mb 1
execute if score #k0 mb matches 61.. run scoreboard players set #k0 mb 60
execute store result entity @s data.k0 int 1 run scoreboard players get #k0 mb
scoreboard players operation #kr mb = #kraw mb
execute unless score @s mbHzK matches 4 run scoreboard players operation #kr mb -= #k0raw mb
execute if score @s mbHzK matches 4 run scoreboard players operation #kr mb += #k0raw mb
execute if score #kr mb matches ..0 run scoreboard players set #kr mb 1
execute if score #kr mb matches 91.. run scoreboard players set #kr mb 90
execute store result entity @s data.kr int 1 run scoreboard players get #kr mb
execute store result entity @s data.a int 1 run scoreboard players get @s mbHzAng
execute store result entity @s data.r0b double 0.001 run scoreboard players get @s mbHzR0
execute store result entity @s data.nb double -0.001 run scoreboard players get @s mbHzR0
execute store result entity @s data.lenb double 0.001 run scoreboard players get @s mbHzR
execute store result entity @s data.hw double 0.001 run scoreboard players get @s mbHzC
execute store result entity @s data.nhw double -0.001 run scoreboard players get @s mbHzC
scoreboard players operation #kw mb = @s mbHzC
scoreboard players operation #kw mb /= #c500 mb
scoreboard players operation #kw mb *= #c2 mb
execute if score #kw mb matches ..0 run scoreboard players set #kw mb 1
execute if score #kw mb matches 41.. run scoreboard players set #kw mb 40
execute store result entity @s data.kw int 1 run scoreboard players get #kw mb
data modify entity @s data.sc set value "1.0"
''' + '\n'.join(f'execute if score @s mbHzCol matches {i} run data modify entity @s data.col set from storage rlk:mboss hzc[{i}]'
                for i in range(11)))

w('hz/tick', '''
# @s = hazard marker, at/rotated as @s (world tick; frozen while the fight is paused).
scoreboard players set #mbHzOn mb 1
scoreboard players add @s mbHzT 1
execute if score @s mbHzT >= @s mbHzL run return run function rlk:mboss/hz/expire
scoreboard players operation #t mb = @s mbHzT
scoreboard players operation #t mb %= #c4 mb
execute if score @s mbHzT < @s mbHzW if score #t mb matches 0 unless entity @s[tag=rlk_mb_hzq] run function rlk:mboss/hz/draw
execute if score @s mbHzT = @s mbHzW run function rlk:mboss/hz/strike
scoreboard players operation #hzEnd mb = @s mbHzW
scoreboard players operation #hzEnd mb += @s mbHzA
# #hzRearm: a hit (or a hit of its volley group) disarmed it until the re-arm clock reaches mbHzRT
execute if score @s mbHzHit matches 1 if score @s mbHzRA matches 1.. if score #mbHzClk mb >= @s mbHzRT run scoreboard players set @s mbHzHit 0
# dmg 0 = telegraph only (outline, strike flash and the module visuals; never a hit)
execute if score @s mbHzHit matches 0 if score @s mbHzD matches 1.. if score @s mbHzT >= @s mbHzW if score @s mbHzT < #hzEnd mb run function rlk:mboss/hz/hit
''')
w('hz/expire', '''
execute if score @s mbHzV matches 1.. run scoreboard players set #hzEv mb 2
execute if score @s mbHzV matches 1.. run function rlk:mboss/d/hz_vis
# a mask with its own safe group (#hzSafeG 0 at creation) takes its safe markers with it (AZ-CM)
execute if score @s mbHzK matches 6 if score @s mbHzSG = @s mbHzI run function rlk:mboss/hz/mask_end
kill @s
''')
w('hz/draw', '''
# Telegraph: outline plus a progress outline that reaches the rim when the hit lands.
data modify storage rlk:mboss hzp set from entity @s data
scoreboard players operation #p mb = @s mbHzT
scoreboard players operation #p mb *= #c1000 mb
scoreboard players operation #p mb /= @s mbHzW
execute store result score #kp mb run data get storage rlk:mboss hzp.k
scoreboard players operation #kp mb *= #p mb
scoreboard players operation #kp mb /= #c1000 mb
execute if score #kp mb matches ..0 run scoreboard players set #kp mb 1
execute store result storage rlk:mboss hzp.kp int 1 run scoreboard players get #kp mb
scoreboard players operation #hzAng mb = @s mbHzAng
execute if score @s mbHzK matches 1 run function rlk:mboss/hz/d/disc with storage rlk:mboss hzp
execute if score @s mbHzK matches 2 run function rlk:mboss/hz/d/ring with storage rlk:mboss hzp
execute if score @s mbHzK matches 3 run function rlk:mboss/hz/d/sector with storage rlk:mboss hzp
execute if score @s mbHzK matches 4 run function rlk:mboss/hz/draw_line
execute if score @s mbHzK matches 5 run function rlk:mboss/hz/d/full with storage rlk:mboss hzp
''')
w('hz/draw_line', '''
# Progress bar position along the line: -back + (len + back) x progress.
scoreboard players operation #pz mb = @s mbHzR
scoreboard players operation #pz mb += @s mbHzR0
scoreboard players operation #pz mb *= #p mb
scoreboard players operation #pz mb /= #c1000 mb
scoreboard players operation #pz mb -= @s mbHzR0
execute store result storage rlk:mboss hzp.pz double 0.001 run scoreboard players get #pz mb
function rlk:mboss/hz/d/line with storage rlk:mboss hzp
''')
w('hz/d/disc', '''
$function rlk:mboss/hz/p/c/$(k) with storage rlk:mboss hzp
$function rlk:mboss/hz/p/c/$(kp) with storage rlk:mboss hzp
''')
w('hz/d/ring', '''
$function rlk:mboss/hz/p/c/$(k) with storage rlk:mboss hzp
$execute if score @s mbHzR0 matches 1.. run function rlk:mboss/hz/p/c/$(k0) with storage rlk:mboss hzp
$function rlk:mboss/hz/p/c/$(kp) with storage rlk:mboss hzp
''')
w('hz/d/sector', '''
$function rlk:mboss/hz/p/c/$(k) with storage rlk:mboss hzp
$execute if score @s mbHzR0 matches 1.. run function rlk:mboss/hz/p/c/$(k0) with storage rlk:mboss hzp
$function rlk:mboss/hz/p/c/$(kp) with storage rlk:mboss hzp
$execute if score @s mbHzAng matches ..179 rotated ~$(a) 0 positioned ^ ^ ^$(r0b) run function rlk:mboss/hz/p/r/$(kr) with storage rlk:mboss hzp
$execute if score @s mbHzAng matches ..179 rotated ~-$(a) 0 positioned ^ ^ ^$(r0b) run function rlk:mboss/hz/p/r/$(kr) with storage rlk:mboss hzp
''')
w('hz/d/line', '''
$execute positioned ^$(hw) ^ ^$(nb) run function rlk:mboss/hz/p/r/$(kr) with storage rlk:mboss hzp
$execute positioned ^$(nhw) ^ ^$(nb) run function rlk:mboss/hz/p/r/$(kr) with storage rlk:mboss hzp
$execute positioned ^ ^ ^$(nb) run function rlk:mboss/hz/p/b/$(kw) with storage rlk:mboss hzp
$execute positioned ^ ^ ^$(lenb) run function rlk:mboss/hz/p/b/$(kw) with storage rlk:mboss hzp
$execute positioned ^ ^ ^$(pz) run function rlk:mboss/hz/p/b/$(kw) with storage rlk:mboss hzp
''')
w('hz/d/full', '''
# Arena rim, the safe circle (green) and a ring growing from the centre (the fight arena's: F:mboss/ar/<aid>/full_rim).
$function rlk:mboss/ar/full_rim {kp:$(kp)}
execute if score @s mbHzR0 matches 1.. run function rlk:mboss/hz/d/full_safe
''')
w('hz/d/full_safe', '''
data modify storage rlk:mboss hzs set from storage rlk:mboss hzp
data modify storage rlk:mboss hzs.col set from storage rlk:mboss hzc[10]
data modify storage rlk:mboss hzs.sc set value "1.3"
function rlk:mboss/hz/d/full_safe2 with storage rlk:mboss hzs
''')
w('hz/d/full_safe2', '$function rlk:mboss/hz/p/c/$(k0) with storage rlk:mboss hzs')
w('hz/strike', '''
# Hit frame: bright outline + fill, sound, module visual event 1.
execute unless entity @s[tag=rlk_mb_hzq] run function rlk:mboss/hz/flash
execute if score @s mbHzS matches 1 run playsound minecraft:entity.generic.explode hostile @a[tag=player] ~ ~ ~ 0.55 1.5 0.18
execute if score @s mbHzS matches 1 run playsound minecraft:block.anvil.land hostile @a[tag=player] ~ ~ ~ 0.3 0.6 0.1
execute if score @s mbHzS matches 2 run playsound minecraft:entity.player.attack.sweep hostile @a[tag=player] ~ ~ ~ 1 0.7 0.33
execute if score @s mbHzS matches 3 run playsound minecraft:item.trident.throw hostile @a[tag=player] ~ ~ ~ 1 0.8 0.33
execute if score @s mbHzS matches 4 run playsound minecraft:entity.iron_golem.attack hostile @a[tag=player] ~ ~ ~ 1 0.6 0.33
execute if score @s mbHzS matches 4 run playsound minecraft:entity.generic.explode hostile @a[tag=player] ~ ~ ~ 0.7 0.8 0.23
execute if score @s mbHzV matches 1.. run scoreboard players set #hzEv mb 1
execute if score @s mbHzV matches 1.. run function rlk:mboss/d/hz_vis
''')
w('hz/flash', '''
data modify storage rlk:mboss hzp set from entity @s data
data modify storage rlk:mboss hzp.col set from storage rlk:mboss hzc[9]
data modify storage rlk:mboss hzp.sc set value "1.5"
scoreboard players operation #hzAng mb = @s mbHzAng
execute store result score #kp mb run data get storage rlk:mboss hzp.k
scoreboard players operation #kp mb *= #c2 mb
scoreboard players operation #kp mb /= #c4 mb
execute if score #kp mb matches ..0 run scoreboard players set #kp mb 1
execute store result storage rlk:mboss hzp.kp int 1 run scoreboard players get #kp mb
scoreboard players set #p mb 500
execute if score @s mbHzK matches 1 run function rlk:mboss/hz/d/disc with storage rlk:mboss hzp
execute if score @s mbHzK matches 2 run function rlk:mboss/hz/d/ring with storage rlk:mboss hzp
execute if score @s mbHzK matches 3 run function rlk:mboss/hz/d/sector with storage rlk:mboss hzp
execute if score @s mbHzK matches 4 run function rlk:mboss/hz/draw_line
execute if score @s mbHzK matches 1..3 run particle minecraft:explosion ~ ~0.3 ~ 0.6 0.1 0.6 0 2 force @a[tag=player]
execute if score @s mbHzK matches 5 run particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force @a[tag=player]
''')
w('hz/near', '''
# @s = a hazard marker, at / rotated as it (mboss/near_all, only while the perfect-dodge window is open). A dodgeable hazard in its
# active window that has not hit (this tick's hz/tick test missed the moved body) runs the same test with the body mark on
# the dodge's start (player/def/ghost_on: the rlk_dgo box; nothing when it is gone). Not for a no-dodge hazard.
execute unless score @s mbHzHit matches 0 run return 0
execute unless score @s mbHzD matches 1.. run return 0
execute unless score @s mbHzND matches 0 run return 0
execute if score @s mbHzT < @s mbHzW run return 0
scoreboard players operation #hzEnd mb = @s mbHzW
scoreboard players operation #hzEnd mb += @s mbHzA
execute if score @s mbHzT >= #hzEnd mb run return 0
function rlk:player/def/ghost_on
execute if score #gh cb matches 1 run function rlk:mboss/hz/hit
function rlk:player/def/ghost_off
''')
w('hz/hit', '''
# @s = hazard marker, at @s, inside its active window. Body feet only (never the camera).
scoreboard players set #hzHit mb 0
execute unless entity @e[tag=rlk_body,limit=1] run return 0
execute store result score #dy mb run data get entity @e[tag=rlk_body,limit=1] Pos[1] 1000
execute store result score #t mb run data get entity @s Pos[1] 1000
scoreboard players operation #dy mb -= #t mb
execute if score #dy mb < @s mbHzY0 run return 0
execute if score #dy mb > @s mbHzY1 run return 0
execute if score @s mbHzK matches 5 run return run function rlk:mboss/hz/hit_full
execute if score @s mbHzK matches 6 run return run function rlk:mboss/hz/hit_mask
execute unless entity @e[tag=rlk_body,distance=..48,limit=1] run return 0
execute store result score #dx mb run data get entity @e[tag=rlk_body,limit=1] Pos[0] 1000
execute store result score #dz mb run data get entity @e[tag=rlk_body,limit=1] Pos[2] 1000
execute store result score #t mb run data get entity @s Pos[0] 1000
scoreboard players operation #dx mb -= #t mb
execute store result score #t mb run data get entity @s Pos[2] 1000
scoreboard players operation #dz mb -= #t mb
# Projections on the frozen forward axis (fwd) and its left normal (side), milliblocks.
scoreboard players operation #fwd mb = #dx mb
scoreboard players operation #fwd mb *= @s mbHzFX
scoreboard players operation #t mb = #dz mb
scoreboard players operation #t mb *= @s mbHzFZ
scoreboard players operation #fwd mb += #t mb
scoreboard players operation #fwd mb /= #c1000 mb
execute if score @s mbHzK matches 4 run return run function rlk:mboss/hz/k4
# Radial shapes: distance squared (safe from overflow inside 32 blocks).
execute unless entity @e[tag=rlk_body,distance=..32,limit=1] run return 0
scoreboard players operation #r2 mb = #dx mb
scoreboard players operation #r2 mb *= #dx mb
scoreboard players operation #t mb = #dz mb
scoreboard players operation #t mb *= #dz mb
scoreboard players operation #r2 mb += #t mb
execute if score #r2 mb > @s mbHzRR run return 0
execute if score #r2 mb < @s mbHzRI run return 0
execute if score @s mbHzK matches 1..2 run return run function rlk:mboss/hz/hurt
execute if score @s mbHzK matches 3 run function rlk:mboss/hz/k3
''')
w('hz/k3', '''
# Sector angle test: angle(d, forward) <= a  <=>  fwd >= cos(a) |d|, squared without sqrt.
execute if score @s mbHzAng matches 180.. run return run function rlk:mboss/hz/hurt
scoreboard players operation #c mb = @s mbHzC
execute if score #c mb matches ..-1 run scoreboard players operation #c mb *= #cm1 mb
scoreboard players operation #q mb = #r2 mb
scoreboard players operation #q mb /= #c1000 mb
scoreboard players operation #q mb *= #c mb
scoreboard players operation #q mb /= #c1000 mb
scoreboard players operation #q mb *= #c mb
scoreboard players operation #f2 mb = #fwd mb
scoreboard players operation #f2 mb *= #fwd mb
execute if score @s mbHzC matches 0.. if score #fwd mb matches 0.. if score #f2 mb >= #q mb run return run function rlk:mboss/hz/hurt
execute if score @s mbHzC matches ..-1 if score #fwd mb matches 0.. run return run function rlk:mboss/hz/hurt
execute if score @s mbHzC matches ..-1 if score #fwd mb matches ..-1 if score #f2 mb <= #q mb run return run function rlk:mboss/hz/hurt
''')
w('hz/k4', '''
# Line: -back <= fwd <= len and |side| <= half width (both with the body pad).
execute if score #fwd mb < @s mbHzLo run return 0
execute if score #fwd mb > @s mbHzHi run return 0
scoreboard players operation #side mb = #dx mb
scoreboard players operation #side mb *= @s mbHzFZ
scoreboard players operation #t mb = #dz mb
scoreboard players operation #t mb *= @s mbHzFX
scoreboard players operation #side mb -= #t mb
scoreboard players operation #side mb /= #c1000 mb
execute if score #side mb matches ..-1 run scoreboard players operation #side mb *= #cm1 mb
execute if score #side mb <= @s mbHzHW run function rlk:mboss/hz/hurt
''')
w('hz/hit_full', '''
# Whole arena: hit unless the body centre is inside the safe circle (radius mbHzR0) of the origin.
execute if score @s mbHzR0 matches ..0 run return run function rlk:mboss/hz/hurt
execute unless entity @e[tag=rlk_body,distance=..30,limit=1] run return run function rlk:mboss/hz/hurt
execute store result score #dx mb run data get entity @e[tag=rlk_body,limit=1] Pos[0] 1000
execute store result score #dz mb run data get entity @e[tag=rlk_body,limit=1] Pos[2] 1000
execute store result score #t mb run data get entity @s Pos[0] 1000
scoreboard players operation #dx mb -= #t mb
execute store result score #t mb run data get entity @s Pos[2] 1000
scoreboard players operation #dz mb -= #t mb
scoreboard players operation #r2 mb = #dx mb
scoreboard players operation #r2 mb *= #dx mb
scoreboard players operation #t mb = #dz mb
scoreboard players operation #t mb *= #dz mb
scoreboard players operation #r2 mb += #t mb
execute if score #r2 mb > @s mbHzRI run function rlk:mboss/hz/hurt
''')
w('hz/np_def', '''
# @s = a new hazard without an explicit #hzNoParry (combat overhaul C; the user's 11-10 choice: only some big boss attacks
# are unparriable - area attacks and grabs; review B-01). Unparriable by default only what a parry cannot answer by its
# nature: a no-dodge hazard (#hzNoDodge: a jump / safe-zone / position check), a per-mille hit (#hzPm), a re-arming one
# (#hzRearm: a lingering field or beam), the full arena (kind 5) and a mask (kind 6). Everything else - a line, sector, disc
# or ring of any size - is parryable unless its module says mboss_lib.hz_opts(noparry=1) (the module's short list of big
# hits); every projectile is parryable unless it is no-dodge or says pj_opts(noparry=1).
scoreboard players set @s mbHzNP 0
execute if score @s mbHzND matches 1 run return run scoreboard players set @s mbHzNP 1
execute if score @s mbHzPm matches 1.. run return run scoreboard players set @s mbHzNP 1
execute if score @s mbHzRA matches 1.. run return run scoreboard players set @s mbHzNP 1
execute if score @s mbHzK matches 5..6 run scoreboard players set @s mbHzNP 1
''')
w('hz/np_auto', f'''
# @s = a new unparriable hazard (mbHzNP 1, or 2 = the module warns for it itself: mboss_lib.hz_opts(noparry=1, glint=False);
# stored as 1). The warning glint means "this cannot be parried: dodge it" (reviews B-02 / B-04), so the framework flashes
# it here only for a hazard that hits, can be dodged (not #hzNoDodge: those are answered by position and keep their own
# tells), is a strike (not #hzRearm: a lingering field / beam) and whose own wind-up is the tell: made at least
# {NP_LEAD} t before its strike. A hazard made later than that (a strike-frame hazard) is announced by its module at the
# pattern's tell tick (mboss/np_glint or np_glint_here from there), never 1 t before the hit.
execute if score @s mbHzNP matches 2 run return run scoreboard players set @s mbHzNP 1
execute unless score @s mbHzD matches 1.. run return 0
execute if score @s mbHzND matches 1 run return 0
execute if score @s mbHzRA matches 1.. run return 0
execute if score @s mbHzW matches ..{NP_LEAD - 1} run return 0
function rlk:mboss/np_glint
''')
w('np_gate', '''
# The gate of the unparriable-attack warning (np_glint / np_glint_here): #npOk mb 1 = draw it now. Once per #npGap tmp
# ticks (a volley warns once); never while a cutscene runs; a module that draws its own warnings sets #mbNpOwn mb 1.
scoreboard players set #npOk mb 0
execute if score #mbNpOwn mb matches 1 run return 0
execute if score #mbCine mb matches 1 run return 0
execute store result score #npNow mb run time query gametime
@BEAT_NOW_NP@
scoreboard players operation #t mb = #npNow mb
scoreboard players operation #t mb -= #mbNpAt mb
execute if score #t mb < #npGap tmp run return 0
scoreboard players operation #mbNpAt mb = #npNow mb
scoreboard players set #npOk mb 1
''')
w('np_glint', '''
# The unparriable-attack warning (combat overhaul C; the original's yellow flash, video_notes 1.6): a gold sphere-ring with a
# long horizontal flare, bright then fading (player/def/fx/glint), and a chime: "this attack cannot be parried: dodge it".
# Drawn on the visible body: the running boss's glint point (mboss/d/np_at: the chest / head of its rig above the body
# anchor, registry "glint"; never the hit-box husk's eyes - a px boss's husk is 0.2 b tall - and never under the floor).
# Called by hz/np_auto (a hazard whose wind-up is the tell) and by the modules at the tell tick of an attack whose hazard
# is made at the strike frame (mboss_lib.np_warn). Any executor. Gate: np_gate.
function rlk:mboss/np_gate
execute if score #npOk mb matches 1 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s rotated ~ 0 run function rlk:mboss/d/np_at
''')
w('np_glint_here', '''
# np_glint at the execution position (mboss_lib.np_warn(at=...)): for a tell during which the visible body is not at the
# body anchor's glint point - the module gives the rig point (a clip's chest / head anchor, a spot above the floor where
# she will come out). Same gate. The caller keeps it above the floor.
function rlk:mboss/np_gate
execute if score #npOk mb matches 1 run function rlk:player/def/fx/glint
''')
out.write('mboss/d/np_at', '\n'.join(
    ['# GENERATED (a table over the enabled entries, like the hook dispatchers of this folder): the warning glint\n'
     '# (player/def/fx/glint) at the running boss\'s glint point. @s = the body husk, at it,',
     '# rotated ~ 0. The point is the registry field "glint" [up, forward] in blocks from the body anchor (the chest / head of the',
     '# visible rig at rest; mboss_lib.glint_of: default = 3/4 of the husk height for a husk-sized rig, 2 b for a px rig).']
    + [f'execute if score #mbId mb matches {b["n"]} positioned ^ ^{L.num(L.glint_of(b)[0])} ^{L.num(L.glint_of(b)[1])} run return run function rlk:player/def/fx/glint'
       for b in BOSSES]
    + ['# (no running registry boss: 2 b over the body)', 'execute positioned ~ ~2 ~ run function rlk:player/def/fx/glint']))
w('hz/hurt', '''
# One hit per hazard: an avoided hit (i-frames, a dodge, a perfect parry) also consumes it. #hzRearm hazards arm again
# mbHzRA ticks later; #hzNoDodge hazards ignore dodges and i-frames (mboss/hurt with #mbNoDodge 1); unparriable ones
# (mbHzNP) pass #mbNoParry 1. Its volley group (mbHzG): one volley / one swing = one answer (mboss/grp_hit).
# AP-FW (cm.md 13.7, 13.11): refused while #mbCine 1 without being consumed (it can still hit after the cine); a
# per-mille hazard (#hzPm) hits through mboss/pl_dot (hz/hurt_pm).
execute if score #mbCine mb matches 1 run return 0
scoreboard players set @s mbHzHit 1
execute if score @s mbHzRA matches 1.. run function rlk:mboss/hz/rearm_at
scoreboard players set #hzHit mb 1
execute if score @s mbHzPm matches 1.. run return run function rlk:mboss/hz/hurt_pm
scoreboard players operation #mbHitPct mb = @s mbHzD
scoreboard players operation #cmEl tmp = @s mbHzE
scoreboard players operation #mbKB mb = @s mbHzB
scoreboard players operation #mbKBDir mb = @s mbHzKD
scoreboard players operation #mbNoDodge mb = @s mbHzND
scoreboard players operation #mbNoParry mb = @s mbHzNP
scoreboard players operation #mbNoRx mb = @s mbHzNR
scoreboard players operation #mbHitStr mb = @s mbHzStr
scoreboard players set #mbSrc mb 1
function rlk:mboss/hurt
scoreboard players set #mbNoDodge mb 0
scoreboard players set #mbNoParry mb 0
scoreboard players operation #g mb = @s mbHzG
execute if score #g mb matches 1.. run function rlk:mboss/grp_hit
''')
w('hz/rearm_at', '''
# @s = a #hzRearm hazard that is disarmed now: armed again when the re-arm clock #mbHzClk reaches mbHzRT.
scoreboard players operation @s mbHzRT = #mbHzClk mb
scoreboard players operation @s mbHzRT += @s mbHzRA
''')
w('hz/aim', '''
# Re-aim a live hazard (@s = its marker): it moves to the execution position and turns to the execution yaw
# (pitch ignored); the frozen forward axis of the hit test is recomputed exactly as hz/init does. For sweeping
# lines (lasers): execute as <marker> at <body> rotated as @s rotated ~5 0 positioned ^ ^ ^2.8 run function
# rlk:mboss/hz/aim. Call it from the module tick (it runs before hz/all, so this tick's hit test uses the new aim).
tp @s ~ ~ ~ ~ 0
execute at @s rotated as @s positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_hzax"]}
execute store result score #ox mb run data get entity @s Pos[0] 1000
execute store result score #oz mb run data get entity @s Pos[2] 1000
execute store result score @s mbHzFX run data get entity @e[type=minecraft:marker,tag=rlk_mb_hzax,limit=1] Pos[0] 1000
execute store result score @s mbHzFZ run data get entity @e[type=minecraft:marker,tag=rlk_mb_hzax,limit=1] Pos[2] 1000
scoreboard players operation @s mbHzFX -= #ox mb
scoreboard players operation @s mbHzFZ -= #oz mb
kill @e[type=minecraft:marker,tag=rlk_mb_hzax]
''')
w('hz/resize', '''
# Change a live hazard's size (@s = its marker), tenths of a block: {r, r0} = outer / inner radius of a disc, ring,
# sector or full (r0 = the safe hole) or the length / back of a line, {w} = the width of a line (0 = keep). The
# hit bounds are recomputed with the 0.3 b body pad (as hz/init). Meant for #hzQuiet hazards whose visual the module
# draws (the framework outline of a loud one is redrawn too). Score form without a macro: set #hzSzR #hzSzR0
# #hzSzW mb and call hz/resize_s (an expanding wave front calls it every tick).
$scoreboard players set #hzSzR mb $(r)
$scoreboard players set #hzSzR0 mb $(r0)
$scoreboard players set #hzSzW mb $(w)
function rlk:mboss/hz/resize_s
''')
w('hz/resize_s', '''
# @s = live hazard marker; #hzSzR / #hzSzR0 / #hzSzW mb in tenths (see hz/resize). r is clamped to 0..40 b (the
# squared bounds stay inside 32 bits).
execute if score #hzSzR mb matches ..-1 run scoreboard players set #hzSzR mb 0
execute if score #hzSzR mb matches 401.. run scoreboard players set #hzSzR mb 400
scoreboard players operation @s mbHzR = #hzSzR mb
scoreboard players operation @s mbHzR *= #c100 mb
scoreboard players operation @s mbHzR0 = #hzSzR0 mb
scoreboard players operation @s mbHzR0 *= #c100 mb
execute if score @s mbHzK matches 4 run function rlk:mboss/hz/resize_line
execute unless score @s mbHzK matches 4 run function rlk:mboss/hz/resize_rad
execute unless entity @s[tag=rlk_mb_hzq] run function rlk:mboss/hz/init_draw
''')
w('hz/resize_rad', '''
execute if score @s mbHzR0 matches ..-1 run scoreboard players set @s mbHzR0 0
scoreboard players operation #t mb = @s mbHzR
scoreboard players add #t mb 300
scoreboard players operation @s mbHzRR = #t mb
scoreboard players operation @s mbHzRR *= #t mb
scoreboard players operation #t mb = @s mbHzR0
scoreboard players remove #t mb 300
execute if score #t mb matches ..-1 run scoreboard players set #t mb 0
scoreboard players operation @s mbHzRI = #t mb
scoreboard players operation @s mbHzRI *= #t mb
execute if score @s mbHzK matches 5 run scoreboard players operation @s mbHzRI = @s mbHzR0
execute if score @s mbHzK matches 5 run scoreboard players operation @s mbHzRI *= @s mbHzR0
''')
w('hz/resize_line', '''
# len = mbHzR, back = mbHzR0, width #hzSzW (tenths, 0 = keep): as hz/init_line.
execute if score #hzSzW mb matches 1.. run scoreboard players operation @s mbHzHW = #hzSzW mb
execute if score #hzSzW mb matches 1.. run scoreboard players operation @s mbHzHW *= #c100 mb
execute if score #hzSzW mb matches 1.. run scoreboard players operation @s mbHzHW /= #c2 mb
execute if score #hzSzW mb matches 1.. run scoreboard players operation @s mbHzC = @s mbHzHW
execute if score #hzSzW mb matches 1.. run scoreboard players add @s mbHzHW 300
scoreboard players operation @s mbHzLo = @s mbHzR0
scoreboard players operation @s mbHzLo *= #cm1 mb
scoreboard players remove @s mbHzLo 300
scoreboard players operation @s mbHzHi = @s mbHzR
scoreboard players add @s mbHzHi 300
''')
w('hz/cancel', '''
# Cancels the hazard with id #hzLast mb (or any: set #hzLast mb before the call). Module visuals get event 2.
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb at @s rotated as @s run function rlk:mboss/hz/expire
''')

# Baked particle primitives (macro: col, sc). ^x = left, ^z = forward, relative to the caller.
def ppart(x, z, gate=None):
    line = f'$particle minecraft:dust{{color:$(col),scale:$(sc)}} ^{L.num(x, 3)} ^0.12 ^{L.num(z, 3)} 0 0 0 0 1 force @a[tag=player]'
    if gate is not None:
        line = f'$execute if score #hzAng mb matches {gate}.. run ' + line[1:]
    return line


for k in range(1, 61):
    r = k / 2
    n = max(12, math.ceil(2 * math.pi * r / (0.8 + 0.01 * r)))
    lines = [f'# Circle r {L.num(r)} ({n} points); a point at angle t from forward needs #hzAng >= |t|.']
    for i in range(n):
        t = -180 + 360 * i / n
        lines.append(ppart(r * math.sin(math.radians(t)), r * math.cos(math.radians(t)), math.ceil(abs(t) - 1e-6)))
    out.write(f'mboss/hz/p/c/{k}', '\n'.join(lines))
for k in range(1, 91):
    ln = k / 2
    n = max(2, math.ceil(ln / 0.7))
    out.write(f'mboss/hz/p/r/{k}', '\n'.join([f'# Ray forward 0..{L.num(ln)}'] + [ppart(0, ln * i / n) for i in range(n + 1)]))
for k in range(1, 41):
    wd = k / 2
    n = max(2, math.ceil(wd / 0.6))
    out.write(f'mboss/hz/p/b/{k}', '\n'.join([f'# Cross bar width {L.num(wd)}'] + [ppart(-wd / 2 + wd * i / n, 0) for i in range(n + 1)]))

# =============================================================================================
# Projectile props (pj)
w('pj/launch', '''
# @s = a prop entity the module summoned (item/block display, marker ...), positioned at the launch point,
# rotated = flight direction (pitch counts). {spd: tenths per tick, life: ticks, dmg: % of the base hit
# (0 = visual only), hr: hit radius in tenths}. Options: #pjEl, #pjKB, #pjRet (1 = fly back to the body's
# eyes at the end), #pjWall (0 = ignore walls), #pjShape (0 sphere of radius hr; 1 blade: a line hr wide on
# each side across the flight, see pj/b/*), #pjGrp (volley group id from mboss/grp_new: the first hit that lands
# makes every prop and hazard of the group harmless). Steering: mboss/pj/steer. Events go to the module hook pj_end with #pjEv 1 wall,
# 2 life over, 3 back at the body (or the return time ran out), 4 hit the player; #pjKeep mb is preset to
# the default and the hook may flip it: 1 = the prop lives on (4: keeps flying, it pierces; 1/2 of a
# returning prop: flies back; otherwise released as a plain entity), 0 = removed at once.
# Refused while the boss is dying (#mbSt 2): the prop is removed.
execute if score #mbSt mb matches 2 run function rlk:mboss/opts_reset
execute if score #mbSt mb matches 2 run return run kill @s
scoreboard players set #mbPjOn mb 1
tag @s add rlk_mb_pj
tag @s add rlk_mb_aux
tag @s add rlk_room
$scoreboard players set @s mbPjV $(spd)
$scoreboard players set @s mbPjL $(life)
$scoreboard players set @s mbPjD $(dmg)
$scoreboard players set @s mbPjR $(hr)
scoreboard players set @s mbPjT 0
scoreboard players set @s mbPjHit 0
scoreboard players operation @s mbPjE = #mbEl mb
execute if score #pjEl mb matches 0.. run scoreboard players operation @s mbPjE = #pjEl mb
scoreboard players operation @s mbPjB = #pjKB mb
scoreboard players operation @s mbPjRet = #pjRet mb
scoreboard players operation @s mbPjW = #pjWall mb
scoreboard players operation @s mbPjK = #pjShape mb
scoreboard players operation @s mbPjG = #pjGrp mb
# chapter mode (AZ-CM): no dodge (and no i-frames) / no player-side reaction
scoreboard players operation @s mbPjND = #pjNoDodge mb
scoreboard players operation @s mbPjNR = #pjNR mb
# combat overhaul C: unparriable prop (#pjNoParry; default: only a no-dodge prop)
scoreboard players operation @s mbPjNP = #pjNoParry mb
execute unless score @s mbPjNP matches 0..1 run scoreboard players operation @s mbPjNP = @s mbPjND
# ar FN-1: the Bond-of-Life option (#pjBol, spent there)
execute if score #pjBol mb matches 1.. run function rlk:mboss/pj/init_bol
execute if score @s mbPjG matches 1.. if score @s mbPjG = #mbGrpL mb run scoreboard players set @s mbPjHit 1
execute if score @s mbPjG matches 1.. if score @s mbPjG = #mbGrpL2 mb run scoreboard players set @s mbPjHit 1
execute if score @s mbPjR matches 41.. run scoreboard players set @s mbPjR 40
execute if score @s mbPjR matches ..0 run scoreboard players set @s mbPjR 1
tp @s ~ ~ ~ ~ ~
function rlk:mboss/opts_reset
''')
w('pj/tick', '''
# @s = prop, at/rotated as @s. Moves in 0.25-block sub-steps (speed rounded up to 0.25 b/t).
scoreboard players set #mbPjOn mb 1
scoreboard players add @s mbPjT 1
execute if score @s mbPjRet matches 2 run return run function rlk:mboss/pj/back
execute if score @s mbPjT > @s mbPjL run return run function rlk:mboss/pj/stop {ev:2}
scoreboard players operation #pjN mb = @s mbPjV
scoreboard players operation #pjN mb *= #c4 mb
scoreboard players add #pjN mb 9
scoreboard players operation #pjN mb /= #c10 mb
execute if score #pjN mb matches ..0 run scoreboard players set #pjN mb 1
scoreboard players set #pjStop mb 0
execute store result storage rlk:mboss pjp.hr int 1 run scoreboard players get @s mbPjR
function rlk:mboss/pj/step
execute if score #pjStop mb matches 1 run function rlk:mboss/pj/stop {ev:1}
# The hook ended the flight on a player hit (#pjKeep 0 at event 4).
execute if score #pjStop mb matches 2 run kill @s
''')
w('pj/step', '''
execute if score @s mbPjW matches 1 unless block ^ ^ ^0.25 #rlk:cm_pass run return run scoreboard players set #pjStop mb 1
tp @s ^ ^ ^0.25
execute if score @s mbPjHit matches 0 if score @s mbPjD matches 1.. if score @s mbPjK matches 1 at @s run function rlk:mboss/pj/br with storage rlk:mboss pjp
execute if score @s mbPjHit matches 0 if score @s mbPjD matches 1.. unless score @s mbPjK matches 1 at @s run function rlk:mboss/pj/hr with storage rlk:mboss pjp
execute if score #pjStop mb matches 2 run return 0
scoreboard players remove #pjN mb 1
execute if score #pjN mb matches 1.. at @s rotated as @s run function rlk:mboss/pj/step
''')
w('pj/near', '''
# @s = a prop, at / rotated as it (mboss/near_all, only while the perfect-dodge window is open, after every prop moved this tick):
# a dodgeable prop that has not hit is tested at its position against the dodge's start (player/def/ghost_on; a contact
# there is judged as a perfect dodge; its pj_end hook runs as on any hit).
execute unless score @s mbPjHit matches 0 run return 0
execute unless score @s mbPjD matches 1.. run return 0
execute unless score @s mbPjND matches 0 run return 0
execute store result storage rlk:mboss pjp.hr int 1 run scoreboard players get @s mbPjR
scoreboard players set #pjStop mb 0
function rlk:player/def/ghost_on
execute if score #gh cb matches 1 if score @s mbPjK matches 1 run function rlk:mboss/pj/br with storage rlk:mboss pjp
execute if score #gh cb matches 1 unless score @s mbPjK matches 1 run function rlk:mboss/pj/hr with storage rlk:mboss pjp
function rlk:player/def/ghost_off
execute if score #pjStop mb matches 2 run kill @s
''')
w('pj/hr', '$function rlk:mboss/pj/h/$(hr)')
for k in range(1, 41):
    out.write(f'mboss/pj/h/{k}', f'# Hit radius {L.num(k / 10)} b (+0.3 body), measured 0.9 b below the prop.\n'
              f'execute positioned ~ ~-0.9 ~ if entity @e[tag=rlk_body,distance=..{L.num(k / 10 + 0.3)},limit=1] run function rlk:mboss/pj/hit')
w('pj/br', '$function rlk:mboss/pj/b/$(hr)')
# Blade hit shape (#pjShape 1): a line across the flight direction, hr tenths on each side. Its reach is hr + 0.3
# off the line (the same 0.3 body pad as every other shape and the telegraph): sample spheres of radius BLADE_R
# whose outer centres sit at +-(hr + 0.3 - BLADE_R), at most 0.6 b apart, in three rows 0.9 / 0.3 b below and 0.3 b
# above the prop (the prop flies 0.9 b over the floor: feet from the floor to floor + 1.65 are covered without a gap,
# a jump's apex is 1.25), each tested against the player's feet. Swept by the 0.25 b sub-steps. (Before the review
# fix FW-1 the outer points sat at +-hr with 0.65 b spheres in two rows: a reach of hr + 0.65 and a height gap.)
BLADE_R, BLADE_PAD, BLADE_GAP = 0.45, 0.3, 0.6
for k in range(1, 41):
    hw = k / 10
    reach = hw + BLADE_PAD
    if reach <= BLADE_R:
        xs, rad = [0.0], reach
    else:
        outer = reach - BLADE_R
        n = max(1, math.ceil(2 * outer / BLADE_GAP - 1e-9))
        xs, rad = [-outer + 2 * outer * i / n for i in range(n + 1)], BLADE_R
    lines = [f'# Blade half width {L.num(hw)} b (reach {L.num(reach)} b off the line): {len(xs)} points x 3 rows, radius {L.num(rad)} b '
             '(@s = prop, at and rotated as it).']
    for dy in (-0.9, -0.3, 0.3):
        for x in xs:
            lines.append(f'execute positioned ^{L.num(x, 3)} ^{L.num(dy)} ^ if entity @e[tag=rlk_body,distance=..{L.num(rad + 0.001, 3)},limit=1] '
                         'run return run function rlk:mboss/pj/hit')
    out.write(f'mboss/pj/b/{k}', '\n'.join(lines))
w('grp_new', '''
# A new volley group id in #mbGrp mb (never 0). Before each hz/pj create of the volley copy it into the one-shot
# option: scoreboard players operation #hzGrp mb = #mbGrp mb (or #pjGrp). One volley / one swing = one answer: the first
# member that lands (also parried at tier 1 / 2), is perfect-parried or perfect-dodged makes every other live hazard and
# prop of the group harmless (mboss/grp_hit -> grp_mark). A swing made of per-tick wedges is one group.
scoreboard players add #mbGrpN mb 1
execute if score #mbGrpN mb matches 1000000.. run scoreboard players set #mbGrpN mb 1
scoreboard players operation #mbGrp mb = #mbGrpN mb
''')
w('grp_hit', '''
# @s = a hazard / prop of volley group #g mb (>= 1) whose hit was just judged (hz/hurt, pj/hit, hz/hurt_pm). One volley /
# one swing = one answer (reviews B-10 + A-04): the group is consumed (grp_mark) when the hit landed (#dodged 0: a full
# hit or a tier-1 / tier-2 parry) and also when it was answered perfectly - a perfect parry (#parT tmp 3) or a perfect
# dodge (#pdg tmp 1): the later wedges of a swept swing and the rest of a staggered volley do not hit one tick after the
# press was spent. Burst / revive / fall i-frames (#dodged 1 with neither) do not consume it.
execute if score #dodged tmp matches 0 run return run function rlk:mboss/grp_mark
execute if score #parT tmp matches 3 run return run function rlk:mboss/grp_mark
execute if score #pdg tmp matches 1 run function rlk:mboss/grp_mark
''')
w('grp_mark', '''
# #g mb = a volley group that was just answered (grp_hit: a landed hit, a perfect parry or a perfect dodge): its hazards and props stop testing for hits (the strike
# visuals and the flights go on). #mbGrpL remembers it, so a member made later (hz/init, pj/launch) starts harmless:
# one hit per group even when a member is created after the hit (e.g. a burst made at a prop's life end).
# #mbGrpL2 is the same for one-shot hits only: a #hzRearm hazard (a lingering field ticking every 10 t) that lands next
# overwrites #mbGrpL but not #mbGrpL2, so a later member of the earlier one-shot group still starts harmless.
scoreboard players operation #mbGrpL mb = #g mb
execute unless score @s mbHzRA matches 1.. run scoreboard players operation #mbGrpL2 mb = #g mb
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzG = #g mb run scoreboard players set @s mbHzHit 1
# #hzRearm members of the group re-arm together (one hit per re-arm period for the whole group)
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzG = #g mb if score @s mbHzRA matches 1.. run function rlk:mboss/hz/rearm_at
execute as @e[tag=rlk_mb_pj] if score @s mbPjG = #g mb run scoreboard players set @s mbPjHit 1
''')
w('pj/steer', '''
# Homing (@s = a live prop, at @s; from the module tick, which runs before pj/all moves the props): turn the
# flight direction toward the player's chest (body feet + 0.9 b, so the hit point 0.9 b below the prop meets the
# feet) by at most $(max) degrees in yaw and in pitch this tick; the pitch stays within +-60 degrees.
execute unless entity @e[tag=rlk_body,limit=1] run return 0
execute store result score #y0 mb run data get entity @s Rotation[0] 100
execute store result score #p0 mb run data get entity @s Rotation[1] 100
kill @e[type=minecraft:marker,tag=rlk_mb_help]
execute at @e[tag=rlk_body,limit=1] run summon minecraft:marker ~ ~0.9 ~ {Tags:["rlk_mb_help"]}
execute facing entity @e[type=minecraft:marker,tag=rlk_mb_help,limit=1] feet run tp @e[type=minecraft:marker,tag=rlk_mb_help,limit=1] ~ ~ ~ ~ ~
execute store result score #y1 mb run data get entity @e[type=minecraft:marker,tag=rlk_mb_help,limit=1] Rotation[0] 100
execute store result score #p1 mb run data get entity @e[type=minecraft:marker,tag=rlk_mb_help,limit=1] Rotation[1] 100
kill @e[type=minecraft:marker,tag=rlk_mb_help]
scoreboard players operation #y1 mb -= #y0 mb
scoreboard players add #y1 mb 90000
scoreboard players operation #y1 mb %= #c36000 mb
scoreboard players remove #y1 mb 18000
scoreboard players operation #p1 mb -= #p0 mb
$scoreboard players set #m mb $(max)
scoreboard players operation #m mb *= #c100 mb
scoreboard players operation #y1 mb < #m mb
scoreboard players operation #p1 mb < #m mb
scoreboard players operation #m mb *= #cm1 mb
scoreboard players operation #y1 mb > #m mb
scoreboard players operation #p1 mb > #m mb
scoreboard players operation #y0 mb += #y1 mb
scoreboard players operation #p0 mb += #p1 mb
scoreboard players set #m mb 6000
scoreboard players operation #p0 mb < #m mb
scoreboard players set #m mb -6000
scoreboard players operation #p0 mb > #m mb
execute store result entity @s Rotation[0] float 0.01 run scoreboard players get #y0 mb
execute store result entity @s Rotation[1] float 0.01 run scoreboard players get #p0 mb
''')
w('pj/hit', '''
# One hit per prop. Event 4 with #pjKeep 1 preset (the prop pierces and flies on, harmless from now);
# the hook sets #pjKeep mb 0 to end the flight here (pj/tick removes the prop after this sub-step).
# AP-FW (cm.md 13.7): refused while #mbCine 1 without being consumed (no event; the prop can still hit after the cine).
execute if score #mbCine mb matches 1 run return 0
scoreboard players set @s mbPjHit 1
scoreboard players operation #mbHitPct mb = @s mbPjD
scoreboard players operation #cmEl tmp = @s mbPjE
scoreboard players operation #mbKB mb = @s mbPjB
scoreboard players set #mbKBDir mb 1
scoreboard players operation #mbNoDodge mb = @s mbPjND
scoreboard players operation #mbNoParry mb = @s mbPjNP
scoreboard players operation #mbNoRx mb = @s mbPjNR
scoreboard players set #mbSrc mb 2
function rlk:mboss/hurt
scoreboard players set #mbNoDodge mb 0
scoreboard players set #mbNoParry mb 0
scoreboard players operation #g mb = @s mbPjG
execute if score #g mb matches 1.. run function rlk:mboss/grp_hit
scoreboard players set #pjEv mb 4
scoreboard players set #pjKeep mb 1
function rlk:mboss/d/pj_end
execute if score #pjKeep mb matches 0 run scoreboard players set #pjStop mb 2
''')
w('pj/stop', '''
# End of the outward flight (ev 1 wall, 2 life over). A returning prop reports it and turns around.
$scoreboard players set #pjEv mb $(ev)
execute if score @s mbPjRet matches 1 run return run function rlk:mboss/pj/turn
function rlk:mboss/pj/finish
''')
w('pj/turn', '''
# Returning prop at the end of its outward flight: event 1/2 with #pjKeep 1 preset (fly back); 0 = removed.
# The return leg may last as long as the outward flight plus 2 s (mbPjL = 2 x elapsed + 40), then it
# ends with event 3 wherever the prop is (the body may have moved away faster than the prop flies).
scoreboard players set #pjKeep mb 1
function rlk:mboss/d/pj_end
execute if score #pjKeep mb matches 0 run return run kill @s
scoreboard players set @s mbPjRet 2
scoreboard players operation @s mbPjL = @s mbPjT
scoreboard players operation @s mbPjL += @s mbPjT
scoreboard players add @s mbPjL 40
''')
w('pj/finish', '''
# Event 1/2 (non-returning) or 3 with #pjKeep 0 preset: removed unless the hook keeps it (released).
scoreboard players set #pjKeep mb 0
function rlk:mboss/d/pj_end
execute if score #pjKeep mb matches 1 run return run function rlk:mboss/pj/release
kill @s
''')
w('pj/release', '''
# The module keeps the prop: it stops being a projectile.
tag @s remove rlk_mb_pj
scoreboard players reset @s mbPjV
scoreboard players reset @s mbPjRet
''')
w('pj/back', '''
# Return leg: steer at the body's eyes (facing entity .. eyes); arrived = the prop touches the body's hitbox
# (a 1-block cube around the prop intersects it; the eye point lies inside the hitbox at any scale). A
# moving body can outrun the prop, so the time cap from pj/turn ends the leg with event 3 anyway.
execute unless entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run return run kill @s
execute if score @s mbPjT > @s mbPjL run return run function rlk:mboss/pj/returned
scoreboard players operation #pjN mb = @s mbPjV
scoreboard players operation #pjN mb *= #c4 mb
scoreboard players add #pjN mb 9
scoreboard players operation #pjN mb /= #c10 mb
execute if score #pjN mb matches ..0 run scoreboard players set #pjN mb 1
function rlk:mboss/pj/back_step
''')
w('pj/back_step', '''
execute at @s facing entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] eyes run tp @s ^ ^ ^0.25 ~ ~
# Not 'at <body> anchored eyes': that anchor uses the EXECUTOR's eye height (0 for a display or marker).
execute at @s positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=minecraft:husk,tag=rlk_mb_body,dx=0,dy=0,dz=0,limit=1] run return run function rlk:mboss/pj/returned
scoreboard players remove #pjN mb 1
execute if score #pjN mb matches 1.. run function rlk:mboss/pj/back_step
''')
w('pj/returned', '''
scoreboard players set #pjEv mb 3
function rlk:mboss/pj/finish
''')

# =============================================================================================
# Pull to a point (undodgeable, keeps the dead/revival/selection/map refusals)
w('pull/start', '''
# Pull the player's body to the execution position over t ticks (t 0 = at once), as anything, positioned at
# the destination (e.g. 1.2 b in front of the boss). Dash i-frames do not stop it; dead / revival / selection
# screen / map view / a dying boss refuse it (returns fail). Option #pullFace mb 1 (default): turn the player to
# the boss.
scoreboard players operation #plFace mb = #pullFace mb
scoreboard players set #pullFace mb 1
execute if score #mbSt mb matches 2 run return fail
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return fail
@SK_INVF@
kill @e[tag=rlk_mb_pullpt]
kill @e[tag=rlk_plkb]
summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_pullpt","rlk_mb_aux","rlk_room"]}
scoreboard players set #mbPlOn mb 1
$scoreboard players set @e[type=minecraft:marker,tag=rlk_mb_pullpt,limit=1] mbPlT $(t)
scoreboard players operation @e[type=minecraft:marker,tag=rlk_mb_pullpt,limit=1] mbPlF = #plFace mb
execute as @a[tag=player,limit=1] run scoreboard players set @s stepT 0
execute if entity @e[tag=rlk_av,limit=1] as @a[tag=player,limit=1] run function rlk:view/stop_h
execute as @e[tag=rlk_mb_pullpt,limit=1] if score @s mbPlT matches ..0 at @s run function rlk:mboss/pull/finish
return 1
''')
w('pull/tick', '''
# @s = pull point, at @s. Glide: body += (point - body) / ticks left, collision-checked like knockback.
scoreboard players set #mbPlOn mb 1
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return run kill @s
execute unless entity @e[tag=rlk_body,limit=1] run return run kill @s
execute if score @s mbPlT matches ..1 run return run function rlk:mboss/pull/finish
execute store result score #bx mb run data get entity @e[tag=rlk_body,limit=1] Pos[0] 1000
execute store result score #by mb run data get entity @e[tag=rlk_body,limit=1] Pos[1] 1000
execute store result score #bz mb run data get entity @e[tag=rlk_body,limit=1] Pos[2] 1000
execute store result score #px mb run data get entity @s Pos[0] 1000
execute store result score #py mb run data get entity @s Pos[1] 1000
execute store result score #pz mb run data get entity @s Pos[2] 1000
scoreboard players operation #px mb -= #bx mb
scoreboard players operation #px mb /= @s mbPlT
scoreboard players operation #px mb += #bx mb
scoreboard players operation #py mb -= #by mb
scoreboard players operation #py mb /= @s mbPlT
scoreboard players operation #py mb += #by mb
scoreboard players operation #pz mb -= #bz mb
scoreboard players operation #pz mb /= @s mbPlT
scoreboard players operation #pz mb += #bz mb
summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_help"]}
execute store result entity @e[tag=rlk_mb_help,limit=1] Pos[0] double 0.001 run scoreboard players get #px mb
execute store result entity @e[tag=rlk_mb_help,limit=1] Pos[1] double 0.001 run scoreboard players get #py mb
execute store result entity @e[tag=rlk_mb_help,limit=1] Pos[2] double 0.001 run scoreboard players get #pz mb
scoreboard players set #pkbBlocked tmp 0
execute at @e[tag=rlk_mb_help,limit=1] run function rlk:player/knockback/check
execute if score #pkbBlocked tmp matches 0 at @e[tag=rlk_mb_help,limit=1] run function rlk:player/shift/to
kill @e[tag=rlk_mb_help]
execute at @e[tag=rlk_body,limit=1] run particle minecraft:reverse_portal ~ ~1 ~ 0.2 0.4 0.2 0.05 4 force @a[tag=player]
scoreboard players remove @s mbPlT 1
''')
w('pull/finish', '''
scoreboard players set #pkbBlocked tmp 0
function rlk:player/knockback/check
execute if score #pkbBlocked tmp matches 0 run function rlk:player/shift/to
execute if score @s mbPlF matches 1 if entity @e[tag=rlk_mb_body,limit=1] as @a[tag=player,limit=1] run rotate @s facing entity @e[tag=rlk_mb_body,limit=1] eyes
kill @s
''')

# =============================================================================================
# Movement (mv): per-entity glides/leaps, facing, steps with the arena clamp, leash, distance
w('mv/glide', '''
# @s = entity to move (body, prop, aux), positioned at the destination: straight glide over t ticks.
function rlk:mboss/mv/setup
$scoreboard players set @s mbMvN $(t)
scoreboard players set @s mbMvH 0
''')
w('mv/leap', '''
# Like glide, with a parabolic arc of apex h (tenths of a block above the straight path).
function rlk:mboss/mv/setup
$scoreboard players set @s mbMvN $(t)
$scoreboard players set @s mbMvH $(h)
scoreboard players operation @s mbMvH *= #c100 mb
''')
w('mv/setup', '''
scoreboard players set #mbMvOn mb 1
tag @s add rlk_mb_mv
scoreboard players set @s mbMvK 1
scoreboard players set @s mbMvT 0
execute store result score @s mbMvX0 run data get entity @s Pos[0] 1000
execute store result score @s mbMvY0 run data get entity @s Pos[1] 1000
execute store result score @s mbMvZ0 run data get entity @s Pos[2] 1000
summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_help"]}
execute store result score @s mbMvX1 run data get entity @e[tag=rlk_mb_help,limit=1] Pos[0] 1000
execute store result score @s mbMvY1 run data get entity @e[tag=rlk_mb_help,limit=1] Pos[1] 1000
execute store result score @s mbMvZ1 run data get entity @e[tag=rlk_mb_help,limit=1] Pos[2] 1000
kill @e[tag=rlk_mb_help]
''')
w('mv/tick', '''
# @s = moving entity (world tick, before the body tick so the module sees the new position).
scoreboard players set #mbMvOn mb 1
execute unless score @s mbMvN matches 1.. run return run function rlk:mboss/mv/stop
scoreboard players add @s mbMvT 1
scoreboard players operation #x mb = @s mbMvX1
scoreboard players operation #x mb -= @s mbMvX0
scoreboard players operation #x mb *= @s mbMvT
scoreboard players operation #x mb /= @s mbMvN
scoreboard players operation #x mb += @s mbMvX0
scoreboard players operation #y mb = @s mbMvY1
scoreboard players operation #y mb -= @s mbMvY0
scoreboard players operation #y mb *= @s mbMvT
scoreboard players operation #y mb /= @s mbMvN
scoreboard players operation #y mb += @s mbMvY0
scoreboard players operation #z mb = @s mbMvZ1
scoreboard players operation #z mb -= @s mbMvZ0
scoreboard players operation #z mb *= @s mbMvT
scoreboard players operation #z mb /= @s mbMvN
scoreboard players operation #z mb += @s mbMvZ0
execute if score @s mbMvH matches 1.. run function rlk:mboss/mv/arc
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_help"]}
execute store result entity @e[tag=rlk_mb_help,limit=1] Pos[0] double 0.001 run scoreboard players get #x mb
execute store result entity @e[tag=rlk_mb_help,limit=1] Pos[1] double 0.001 run scoreboard players get #y mb
execute store result entity @e[tag=rlk_mb_help,limit=1] Pos[2] double 0.001 run scoreboard players get #z mb
execute at @e[tag=rlk_mb_help,limit=1] run tp @s ~ ~ ~
kill @e[tag=rlk_mb_help]
execute if score @s mbMvT >= @s mbMvN run function rlk:mboss/mv/stop
''')
w('mv/arc', '''
# y += 4 h t (n - t) / n^2
scoreboard players operation #a mb = @s mbMvN
scoreboard players operation #a mb -= @s mbMvT
scoreboard players operation #a mb *= @s mbMvT
scoreboard players operation #a mb *= #c4 mb
scoreboard players operation #n2 mb = @s mbMvN
scoreboard players operation #n2 mb *= @s mbMvN
scoreboard players operation #h mb = @s mbMvH
scoreboard players operation #h mb *= #a mb
scoreboard players operation #h mb /= #n2 mb
scoreboard players operation #y mb += #h mb
''')
w('mv/stop', '''
tag @s remove rlk_mb_mv
scoreboard players set @s mbMvK 0
scoreboard players set @s mbMvN 0
''')
w('mv/face', '''
# @s turns (yaw only) toward the player's body at once.
execute at @s facing entity @e[tag=rlk_body,limit=1] feet run tp @s ~ ~ ~ ~ 0
''')
w('mv/turn', '''
# @s turns toward the player's body by at most {max} degrees this tick (smooth tracking).
execute store result score #y0 mb run data get entity @s Rotation[0] 100
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_help"]}
execute at @s facing entity @e[tag=rlk_body,limit=1] feet run tp @e[tag=rlk_mb_help,limit=1] ~ ~ ~ ~ 0
execute store result score #y1 mb run data get entity @e[tag=rlk_mb_help,limit=1] Rotation[0] 100
kill @e[tag=rlk_mb_help]
scoreboard players operation #y1 mb -= #y0 mb
scoreboard players add #y1 mb 90000
scoreboard players operation #y1 mb %= #c36000 mb
scoreboard players remove #y1 mb 18000
$scoreboard players set #m mb $(max)
scoreboard players operation #m mb *= #c100 mb
execute if score #y1 mb > #m mb run scoreboard players operation #y1 mb = #m mb
scoreboard players operation #m mb *= #cm1 mb
execute if score #y1 mb < #m mb run scoreboard players operation #y1 mb = #m mb
scoreboard players operation #y0 mb += #y1 mb
execute store result entity @s Rotation[0] float 0.01 run scoreboard players get #y0 mb
data modify entity @s Rotation[1] set value 0.0f
''')
OK_PLAZA = '''
# At a proposed feet position: inside the safe disc (@SAFEP@ b from the axis) with free feet and head.
execute positioned ~ @CY@ ~ unless entity @e[tag=rlk_mb_arena,distance=..@SAFEP@,limit=1] run return fail
execute unless block ~ ~ ~ #rlk:dash_pass run return fail
execute unless block ~ ~1 ~ #rlk:dash_pass run return fail
return 1
'''
w('mv/ok', '''
# At a proposed feet position: inside the fight arena's safe disc (safe - 0.5 b from the axis) with free feet and head.
# A chapter arena (#mbAr >= 1) through F:mboss/ar/<aid>/ok; the plaza's lines (the M0 text, = ar/plaza/ok) follow inline.
execute if score #mbAr mb matches 1.. run return run function rlk:mboss/ar/ok''' + OK_PLAZA.split('head.', 1)[1])
w('mv/step', '''
# @s steps {d} blocks forward (decimal, e.g. {d:0.4}) when the spot is free and inside the safe disc.
$execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^$(d) if function rlk:mboss/mv/ok run tp @s ~ ~ ~
''')
w('mv/toward', '''
# @s steps {d} blocks toward the player's body (no turn), same checks as step.
$execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^$(d) if function rlk:mboss/mv/ok run tp @s ~ ~ ~
''')
w('mv/away', '''
$execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~180 0 positioned ^ ^ ^$(d) if function rlk:mboss/mv/ok run tp @s ~ ~ ~
''')
LEASH_PLAZA = '''
# @s = body (automatic every fight tick unless #mbNoLeash mb 1). Beyond @SAFE1@ b from the axis: slide back
# 0.45 b/t; beyond @WALK2@ b: back to the centre at once.
execute at @s positioned ~ @CY@ ~ if entity @e[tag=rlk_mb_arena,distance=..@SAFE1@,limit=1] run return 0
execute at @s positioned ~ @CY@ ~ unless entity @e[tag=rlk_mb_arena,distance=..@WALK2@,limit=1] run return run function rlk:mboss/mv/home
execute at @s facing entity @e[tag=rlk_mb_arena,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.45 run tp @s ~ ~ ~
'''
w('mv/leash', '''
# @s = body (automatic every fight tick unless #mbNoLeash mb 1): the fight arena's leash. A chapter arena (#mbAr >= 1)
# through F:mboss/ar/<aid>/leash; the plaza's lines (the M0 text, = ar/plaza/leash) follow inline.
execute if score #mbAr mb matches 1.. run return run function rlk:mboss/ar/leash''' + LEASH_PLAZA.split('at once.', 1)[1])
w('mv/home', '''
execute at @e[tag=rlk_mb_arena,limit=1] run tp @s ~ ~ ~
execute at @s run particle minecraft:poof ~ ~1 ~ 0.4 0.8 0.4 0.02 12 force @a[tag=player]
''')
w('mv/clamp', '''
# @s (e.g. a destination marker) is pulled toward the arena axis until it is inside the fight arena's safe disc.
# A chapter arena (#mbAr >= 1) through F:mboss/ar/<aid>/clamp; the plaza's lines (= ar/plaza/clamp) follow inline.
execute if score #mbAr mb matches 1.. run return run function rlk:mboss/ar/clamp
scoreboard players set #cl mb 0
function rlk:mboss/ar/plaza/clamp_step
''')
w('mv/clamp_step', '''
function rlk:mboss/ar/clamp_step
''')
isqrt = ['# #mbDist mb = horizontal distance @s -> player body in tenths of a block (integer Newton square root).',
         'execute store result score #dx mb run data get entity @e[tag=rlk_body,limit=1] Pos[0] 10',
         'execute store result score #t mb run data get entity @s Pos[0] 10',
         'scoreboard players operation #dx mb -= #t mb',
         'execute store result score #dz mb run data get entity @e[tag=rlk_body,limit=1] Pos[2] 10',
         'execute store result score #t mb run data get entity @s Pos[2] 10',
         'scoreboard players operation #dz mb -= #t mb',
         'scoreboard players operation #n mb = #dx mb', 'scoreboard players operation #n mb *= #dx mb',
         'scoreboard players operation #t mb = #dz mb', 'scoreboard players operation #t mb *= #dz mb',
         'scoreboard players operation #n mb += #t mb',
         'scoreboard players set #mbDist mb 0',
         'execute if score #n mb matches ..0 run return 0',
         'execute if score #n mb matches 4000001.. run return run scoreboard players set #mbDist mb 2000',
         'scoreboard players set #mbDist mb 2000']
for _ in range(14):
    isqrt += ['scoreboard players operation #t mb = #n mb', 'scoreboard players operation #t mb /= #mbDist mb',
              'scoreboard players operation #mbDist mb += #t mb', 'scoreboard players operation #mbDist mb /= #c2 mb',
              'execute if score #mbDist mb matches ..0 run scoreboard players set #mbDist mb 1']
w('mv/dist', '\n'.join(isqrt))

# =============================================================================================
# Tests


def hcheck(help_fn):
    """The {id:"help"} check lines of a test command (tools/help_lib.py): help_fn runs and the command returns."""
    return '\n'.join(H.check_lines('id', help_fn))


w('test/kill', TT.join(['''
# Lethal true hit through combat/apply: ends like a real kill (death sequence, then sp/won: the reward hook and flow/on_clear).
execute unless entity @e[tag=rlk_mb_body,limit=1] run return run tellraw @s ''', gray('진행 중인 보스 전투가 없습니다.') + ''']
execute if score #mbSt mb matches 0 run function rlk:mboss/intro_end
execute as @e[tag=rlk_mb_body,limit=1] at @s run function rlk:mboss/test/kill_do
''']))
w('test/kill_do', '''
scoreboard players operation #mbTrue mb = @s mhpC
scoreboard players set #mbTrueEl mb 0
function rlk:mboss/true_hit
''')
w('test/abort', TT.join(['''
# Removes the body without a kill: mboss/main ends the fight as cancelled on the next tick (sp/won: no hook).
execute unless entity @e[tag=rlk_mb_body,limit=1] run return run tellraw @s ''', gray('진행 중인 보스 전투가 없습니다.') + ''']
kill @e[tag=rlk_mb_body]
tellraw @s ''', gray('보스를 처치 없이 없앴습니다(취소 경로).') + ''']
''']))
w('test/pattern', TT.join(['''
# Module test hook (rlk:mboss/<id>/test {id:N}); the meaning of N belongs to the module. {id:"help"}: test/help_pattern.
''' + hcheck('mboss/test/help_pattern') + '''
execute unless entity @e[tag=rlk_mb_body,limit=1] run return run tellraw @s ''', gray('진행 중인 보스 전투가 없습니다.') + ''']
$function rlk:mboss/d/test {id:$(id)}
$tellraw @s ''', gray('다음 패턴 요청: $(id)') + ''']
''']))
w('test/lock', '''
# /function rlk:mboss/test/lock {id:N} -> test/lock_do. {id:"help"}: test/help_pattern. The score line lives in lock_do:
# a macro function is instantiated whole, so this one must still parse with id = help.
''' + hcheck('mboss/test/help_pattern') + '''
$function rlk:mboss/test/lock_do {id:$(id)}
''')
w('test/lock_do', TT.join(['''
# #mbLock mb = N: the module repeats pattern N (0 unlocks). Modules read it in their pattern choice.
$scoreboard players set #mbLock mb $(id)
$tellraw @s ''', gray('패턴 고정: $(id) (0 = 해제)') + ''']
''']))
w('test/stop', TT.join(['''
# Ends a test fight at once without any hook (mboss/cleanup: no reward hook, no flow/on_clear, no flow/on_death); the
# player stays where they are.
execute unless score #mbTest mb matches 1 run return run tellraw @s ''', gray('진행 중인 보스 테스트가 없습니다.') + ''']
function rlk:mboss/test/end
tellraw @a[tag=player] ''', gray('보스 테스트를 끝냈습니다.') + ''']
''']))
w('test/end', '''
scoreboard players set #mbTest mb 0
scoreboard players set #mbForce mb 0
scoreboard players set #mbLock mb 0
function rlk:mboss/cleanup
''')

# =============================================================================================
# Chapter mode (AZ-CM; scratchpad az/contract/cm.md). Everything below is generic: the chapter bosses, their arenas
# and their routing come from the registry (kind "chapter", arenas{}); Azhdaha and Apep plug in as data.
# ---------------------------------------------------------------------------------------------
# A. Per-arena functions F:mboss/ar/<aid>/<fn> behind one-line dispatchers F:mboss/ar/<fn> on #mbAr (cm.md 6.1, 6.2).
#    The plaza's functions hold exactly the M0 text of the function they replace (mid-boss fights behave as on M0).
AR_FNS = ['marker', 'oob', 'sweep', 'ok', 'clamp', 'clamp_step', 'clampw', 'clampw_step', 'leash',
          'full_rim', 'tp_in', 'fl_on', 'fl_off', 'loaded', 'ensure', 'test']
AR_MACRO = {'full_rim': '{kp:$(kp)}'}           # dispatchers that pass macro arguments on


def ar_box(a):
    b = a['box']
    return b['x0'], b['y0'], b['z0'], b['x1'], b['y1'], b['z1']


def ar_texts(aid, a):
    """{fn: text} of one arena's F:mboss/ar/<aid>/*."""
    x0, y0, z0, x1, y1, z1 = ar_box(a)
    cx, cy, cz = a['cx'], a['cy'], a['cz']
    walk, safe = a['walk'], a['safe']
    box, boxd = f'{x0} {y0} {z0}', f'dx={x1 - x0},dy={y1 - y0},dz={z1 - z0}'
    fl = f'{x0} {z0} {x1} {z1}'
    P = f'rlk:mboss/ar/{aid}/'
    oy0, oy1 = L.arena_oob(a)
    t = {}
    t['marker'] = (f'# The arena marker of {aid} (rlk_mb_arena, rotation 180 as the plaza; d/spawn runs rotated as it).\n'
                   f'execute in minecraft:overworld run summon minecraft:marker {cx} {cy} {cz} '
                   '{Tags:["rlk_room","rlk_mb_aux","rlk_mb_arena"],Rotation:[180.0f,0.0f]}')
    if aid == 'plaza':
        t['oob'] = OOB_PLAZA
        t['sweep'] = SWEEP_PLAZA
        t['ok'] = OK_PLAZA
        t['leash'] = LEASH_PLAZA
    else:
        t['oob'] = (f'# @s = rlk_body, at @s. Inside = feet in y {oy0}..{oy1} (the volume box taken at the body\'s own x/z) and within\n'
                    f'# {L.num(walk + 1.5)} b of the axis of {aid}; else back to the arrival spot.\n'
                    f'execute if entity @s[y={oy0},dy={oy1 - oy0}] positioned {cx} ~ {cz} if entity @s[distance=..{L.num(walk + 1.5)}] run return 0\n'
                    'execute as @a[tag=player,limit=1] run function ' + P + 'tp_in')
        t['sweep'] = (f'# Loose entities in the box of {aid}.\n' + ''.join(
            f'execute in minecraft:overworld positioned {box} run kill @e[{sel}{boxd}]\n'
            for sel in ('type=minecraft:arrow,', 'type=minecraft:item,', 'type=minecraft:experience_orb,')).rstrip('\n'))
        t['ok'] = (f'# At a proposed feet position: inside the safe disc of {aid} ({L.num(safe - 0.5)} b from the axis) with free feet and head.\n'
                   f'execute positioned ~ {cy} ~ unless entity @e[tag=rlk_mb_arena,distance=..{L.num(safe - 0.5)},limit=1] run return fail\n'
                   'execute unless block ~ ~ ~ #rlk:dash_pass run return fail\n'
                   'execute unless block ~ ~1 ~ #rlk:dash_pass run return fail\n'
                   'return 1')
        t['leash'] = (f'# @s = body: beyond {L.num(safe + 1)} b from the axis of {aid} slide back 0.45 b/t; beyond {L.num(walk + 2)} b back home.\n'
                      f'execute at @s positioned ~ {cy} ~ if entity @e[tag=rlk_mb_arena,distance=..{L.num(safe + 1)},limit=1] run return 0\n'
                      f'execute at @s positioned ~ {cy} ~ unless entity @e[tag=rlk_mb_arena,distance=..{L.num(walk + 2)},limit=1] run return run function rlk:mboss/mv/home\n'
                      'execute at @s facing entity @e[tag=rlk_mb_arena,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.45 run tp @s ~ ~ ~')
    for nm, rad, what in (('clamp', safe - 0.5, 'safe disc'), ('clampw', walk - 0.7, 'walk disc')):
        t[nm] = (f'# @s (a destination marker) is pulled toward the axis until it is inside the {what} of {aid} ({L.num(rad)} b).\n'
                 'scoreboard players set #cl mb 0\n'
                 f'function {P}{nm}_step')
        t[nm + '_step'] = (f'execute at @s positioned ~ {cy} ~ if entity @e[tag=rlk_mb_arena,distance=..{L.num(rad)},limit=1] run return 0\n'
                           'scoreboard players add #cl mb 1\n'
                           'execute if score #cl mb matches 90.. run return 0\n'
                           'execute at @s facing entity @e[tag=rlk_mb_arena,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.5 run tp @s ~ ~ ~\n'
                           f'function {P}{nm}_step')
    k = int(round(walk * 2))
    assert 1 <= k <= 60, f'{aid}: walk {walk} beyond the 30 b circle buckets'
    t['full_rim'] = (f'# hz/d/full of {aid}: the rim circle (walk {L.num(walk)} b) and the ring growing from the centre (macro {{kp}}).\n'
                     f'execute positioned {cx} ~ {cz} run function rlk:mboss/hz/p/c/{k} with storage rlk:mboss hzp\n'
                     f'$execute positioned {cx} ~ {cz} run function rlk:mboss/hz/p/c/$(kp) with storage rlk:mboss hzp')
    t['tp_in'] = (f'# @s = player: back to the arrival spot (cur.start) of the fight in {aid}, the avatar and the fall marker follow.\n'
                  'function rlk:mboss/tp_start with storage rlk:mboss cur.start\n'
                  'function rlk:view/sync\n'
                  'function rlk:mboss/safe_start with storage rlk:mboss cur.start'
                  + ('' if aid == 'plaza' else '\n# the player moved: the per-tick body position cache (mv/plpos) reads again\n'
                     'scoreboard players set #mbPlG mb -1'))
    t['fl_on'] = f'# Forceload the box of {aid} (idempotent).\nexecute in minecraft:overworld run forceload add {fl}'
    if aid == 'plaza':
        t['fl_off'] = f'# Release the forceload of the box of {aid}.\nexecute in minecraft:overworld run forceload remove {fl}'
    else:   # CM-REVIEW PERF-2: a job of this arena never outlives its chunks (it would wait 200 t, then abort)
        t['fl_off'] = (f'# Release the forceload of the box of {aid}; a running job of {aid} is aborted first (without the chunks it\n'
                       '# would only wait 200 t, refuse every gate press, then abort and force a full rebuild; cm.md 12).\n'
                       f'execute if data storage rlk:mboss arjob{{aid:"{aid}"}} run function rlk:mboss/arena/abort\n'
                       f'execute in minecraft:overworld run forceload remove {fl}')
    if aid == 'plaza':      # M0 mboss/start's test (the centre; the plaza forceload covers the whole box), cm.md 6.2
        t['loaded'] = (f'# 1 when the centre of the plaza is loaded (the M0 test of mboss/start), else fail.\n'
                       f'execute in minecraft:overworld unless loaded {cx} {cy} {cz} run return fail\n'
                       'return 1')
    else:
        # every chunk of the box (forced chunks load in no fixed order: a job must not start on a half-loaded box)
        cols = [(cx, cz)] + [(max(x0, i * 16), max(z0, j * 16)) for i in range(x0 >> 4, (x1 >> 4) + 1)
                             for j in range(z0 >> 4, (z1 >> 4) + 1) if (i, j) != (cx >> 4, cz >> 4)]
        t['loaded'] = (f'# 1 when every chunk of the box of {aid} is loaded (the centre first), else fail.\n'
                       + ''.join(f'execute in minecraft:overworld unless loaded {x} {cy} {z} run return fail\n' for x, z in cols)
                       + 'return 1')
    if aid == 'plaza':
        t['ensure'] = '# The plaza (legacy arena generator: arena/ensure, stamp "plaza@2").\nexecute in minecraft:overworld run return run function rlk:mboss/arena/ensure'
        t['test'] = T.join([f'''
# Rebuild the plaza and look at it (not during a fight).
execute if score #mbOn mb matches 1 run return run tellraw @s ''', gray('전투 중에는 쓸 수 없습니다.') + f''']
execute in minecraft:overworld run function rlk:mboss/arena/rebuild
execute in minecraft:overworld run tp @s {cx}.5 {cy} {cz}.5 180 0
function rlk:view/sync
tellraw @s ''', gray('경기장을 다시 지었습니다.') + ']'])
    else:
        st = a['start']
        t['ensure'] = (f'# 1 when {aid} is built in its default look and loaded; else fail and a sliced job runs (arena generator).\n'
                       f'execute in minecraft:overworld run return run function rlk:mboss/arena/{aid}/ensure')
        t['test'] = T.join([f'''
# Rebuild {aid} (a sliced job) and look at it from its arrival spot (not during a fight; the job's done releases the
# forceload again when no fight runs).
execute if score #mbOn mb matches 1 run return run tellraw @s ''', gray('전투 중에는 쓸 수 없습니다.') + f''']
function {P}fl_on
execute in minecraft:overworld run function rlk:mboss/arena/{aid}/rebuild
execute in minecraft:overworld run tp @s {L.num(st['x'])} {L.num(st['y'])} {L.num(st['z'])} {L.num(st['yaw'])} {L.num(st['pitch'])}
function rlk:view/sync
tellraw @s ''', gray(f'경기장 {aid} 을(를) 다시 짓는 중입니다(여러 틱; 다 지으면 강제 로드를 풉니다).') + ']'])
    return t


for aid, a in ARENAS:
    for fn_, text in ar_texts(aid, a).items():
        w(f'ar/{aid}/{fn_}', text)
for fn_ in AR_FNS:
    arg = AR_MACRO.get(fn_)
    lines = [f'# GENERATED dispatcher: rlk:mboss/ar/<aid>/{fn_} of the fight arena (#mbAr mb = arena n; unset or 0 = the plaza).']
    for aid, a in ARENAS:
        cond = 'unless score #mbAr mb matches 1..' if aid == 'plaza' else f'if score #mbAr mb matches {a["n"]}'
        if arg:
            lines.append(f'$execute {cond} run return run function rlk:mboss/ar/{aid}/{fn_} {arg}')
        else:
            lines.append(f'execute {cond} run return run function rlk:mboss/ar/{aid}/{fn_}')
    if fn_ in ('ok', 'loaded', 'ensure'):
        lines.append('return fail')
    w(f'ar/{fn_}', '\n'.join(lines))

# ---------------------------------------------------------------------------------------------
# B. Chapter mode F:mboss/cb/**: of the chapter lifecycle of roguelike/ only the incoming route of the special bosses is left
#    (the module's incoming hook, then the framework floor).


def b_arena(b):
    return L.arena_of(b, REG)


for b in SPECS:
    w(f'cb/inc/{b["id"]}', f'''
# @s = the body inside combat/apply_mods: the module's incoming hook, then the framework floor (#mbFloor, cm.md 7.2).
function rlk:{L.fn_root(b)}/incoming
function rlk:mboss/floor
''')


# ---------------------------------------------------------------------------------------------
# C. Pools, floor, title, RES, cine, music (cm.md 7, 8, 10, 13.7)
w('repool', '''
# {pct} (as anything; 1..100): the body's pool = #mbTot x pct / 100 (overflow-safe), full; the HP bar refills over 30 t
# (#mbRamp, mboss/bars). #mbPoolPct remembers the split (test/level re-applies it).
$scoreboard players set #mbPoolPct mb $(pct)
execute if score #mbPoolPct mb matches ..0 run scoreboard players set #mbPoolPct mb 1
execute if score #mbPoolPct mb matches 101.. run scoreboard players set #mbPoolPct mb 100
scoreboard players operation #t mb = #mbTot mb
execute if score #t mb matches 10000000.. run scoreboard players operation #t mb /= #c100 mb
scoreboard players operation #t mb *= #mbPoolPct mb
execute if score #mbTot mb matches ..9999999 run scoreboard players operation #t mb /= #c100 mb
execute if score #t mb matches ..0 run scoreboard players set #t mb 1
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run scoreboard players operation @s mhpM = #t mb
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run scoreboard players operation @s mhpC = #t mb
scoreboard players set #mbRamp mb 30
''')
w('title', '''
# {title,sub,color}: the fight's title (boss bar name line) and sub (gate subtitle); the bars pick it up next tick.
$data modify storage rlk:mboss cur.title set value {text:"$(title)",color:"$(color)",bold:true}
$data modify storage rlk:mboss cur.sub set value "$(sub)"
''')
w('floor', '''
# @s = the body inside combat/apply_mods, after the module's incoming hook (cb/inc/<id>; modules never call this).
# #mbFloor mb >= 1 (absolute HP, set by the module): #mbFloorRaw = the unclamped #dmg; a hit with mhpC - raw <= #mbFloor
# sets #mbFloorHit 1 (the module clears it); #dmg = max(0, min(#dmg, mhpC - #mbFloor)). True damage never gets here.
execute unless score #mbFloor mb matches 1.. run return 0
scoreboard players operation #mbFloorRaw mb = #dmg tmp
scoreboard players operation #t mb = @s mhpC
scoreboard players operation #t mb -= #dmg tmp
execute if score #t mb <= #mbFloor mb run scoreboard players set #mbFloorHit mb 1
scoreboard players operation #t mb = @s mhpC
scoreboard players operation #t mb -= #mbFloor mb
scoreboard players operation #dmg tmp < #t mb
execute if score #dmg tmp matches ..-1 run scoreboard players set #dmg tmp 0
''')
w('cine/start', '''
# Cine on (cm.md 13.7): boss hits on the player (mboss/hurt, pl_dot) are refused; the bars stay; the module freezes its AI.
scoreboard players set #mbCine mb 1
''')
w('cine/end', '''
scoreboard players set #mbCine mb 0
''')
# ---------------------------------------------------------------------------------------------
# FN-cam (홍련 rebuild, lane H2; round V lane VC, tools/dev/plan/combat/v_brief.md §3 "VC"): the cinematic lock. The
# mechanism and the client / server facts it stands on are in tools/mboss_lib.py (the FN-cam block) and vc_progress.md.
# In short: the camera = an empty item_display (nothing is drawn; no ghost) that a spectator in F5 sees from 4 blocks
# behind it; two of them (a hard cut = the other one made live, #mbCamId); every placed rotation on the 360 / 256 degree
# grid; the line and the hint = text_displays riding each camera; the hold re-spectates after the game's own player tick
# (mboss/cam/post, a tick-advancement reward) so Shift cannot free the view, and re-sends the camera for real while asked.
def _cam_text_nbt(tag, spec):
    ty, tz, k = L.cam_text_geom(spec)
    f = lambda v: L.num(v, 5) + 'f'   # noqa: E731
    return ('{id:"minecraft:text_display",Tags:["rlk_room","rlk_mb_aux","rlk_pet","%s","%s","%%s"],billboard:"center",alignment:"center",'
            'line_width:%d,shadow:1b,see_through:0b,background:0,text:"",brightness:{sky:15,block:15},'
            'transformation:{translation:[%s,%s,%s],left_rotation:[0f,0f,0f,1f],scale:[%s,%s,%s],right_rotation:[0f,0f,0f,1f]}}'
            % (L.CAM_PART_TAG, tag, spec['width'], f(L.cam_text_tx(spec)), f(ty), f(tz), f(k), f(k), f(k)))


# %s x 3: the camera's own tag, then its texts' tag (twice: the line, the hint): cam_nbt(camera tag, texts' tag)
CAM_NBT = ('{Tags:["rlk_room","rlk_mb_aux","rlk_pet","%s","%s","%%s"],teleport_duration:0,Passengers:[%s,%s]}'
           % (L.CAM_PART_TAG, L.CAM_TAG, _cam_text_nbt(L.CAM_LINE_TAG, L.CAM_LINE), _cam_text_nbt(L.CAM_HINT_TAG, L.CAM_HINT)))


def cam_nbt(cam_tag, text_tag):
    return CAM_NBT % (cam_tag, text_tag, text_tag)


CAM_HALF = L.num(L.CAM_GRID / 2, 6)                    # half a grid step (rounding to the nearest step)
CAM_K = '0.71111112'                                   # 256 / 360, a hair above: (k + 0.5) * it floors to k for every byte k
assert all(math.floor((k * L.CAM_GRID + float(CAM_HALF)) * float(CAM_K)) == k for k in range(-128, 129)), 'grid rounding'
assert all(float(L.num(k * L.CAM_GRID, 5)) == k * L.CAM_GRID for k in (1, 64, 127)), 'a grid step is an exact decimal'
CAMR = '@e[type=minecraft:marker,tag=rlk_mb_camr,limit=1]'
w('cam/spawn', [
    '# FN-cam: the two cameras at the execution position (idempotent: a camera that exists is left where it is). Empty',
    '# item_displays (nothing is drawn, also not to a spectator), each carrying its dialogue line and its hint (text_displays,',
    '# empty until mboss_lib.cam_line / cam_hint fill them); rlk_mb_aux: they go with the fight\'s helper entities.',
    *[f'execute unless entity {L.cam_sel(i)} run summon minecraft:item_display ~ ~ ~ {cam_nbt(L.CAM_TAGS[i], L.CAM_TEXT_OF[i])}' for i in (1, 2)]])
w('cam/grid', [
    '# FN-cam (@s = a camera or a helper marker standing AT a viewpoint, aimed): its rotation onto the grid the client gets',
    f'# (360 / 256 = {L.num(L.CAM_GRID, 5)} degrees, the nearest step: half a step is added, the byte index floored and written back',
    f'# exactly), then {L.num(L.CAM_BACK)} blocks forward along that rotation: a spectator in F5 sees a non-living camera entity from',
    f'# {L.num(L.CAM_BACK)} blocks behind it (Camera.alignWithEntity), so the picture is the viewpoint\'s. #mbCamY / #mbCamP mb = the bytes.',
    f'execute at @s run tp @s ~ ~ ~ ~{CAM_HALF} ~{CAM_HALF}',
    f'execute store result score #mbCamY mb run data get entity @s Rotation[0] {CAM_K}',
    f'execute store result score #mbCamP mb run data get entity @s Rotation[1] {CAM_K}',
    f'execute store result entity @s Rotation[0] float {L.num(L.CAM_GRID, 5)} run scoreboard players get #mbCamY mb',
    f'execute store result entity @s Rotation[1] float {L.num(L.CAM_GRID, 5)} run scoreboard players get #mbCamP mb',
    f'execute at @s run tp @s ^ ^ ^{L.num(L.CAM_BACK)}'])
w('cam/fix', [
    '# FN-cam (@s = a camera a module has just placed AT a viewpoint and aimed): mboss/cam/grid, and on every other placement',
    '# OnGround false (a teleport sets it true): the flag then differs from the one last sent, which makes the server send the',
    '# float position-sync packet instead of the byte move packet. Nothing depends on it: the rotation is on the byte grid.',
    'function rlk:mboss/cam/grid',
    'execute if entity @s[tag=rlk_mb_camg] run return run tag @s remove rlk_mb_camg',
    'tag @s add rlk_mb_camg',
    'data merge entity @s {OnGround:0b}'])
# A camera made where its first shot wants it: a new entity reaches the client with the pose of its summon (the spawn
# packet goes out at the summon) and `summon` ignores the execute rotation, so the rotation (on the grid, exact as a float:
# a multiple of 45 / 32) goes into the summon NBT. spawn_at {id} at the VIEWPOINT, rotated as the aim.
w('cam/spawn_at', [
    '# FN-cam: camera $(id) (1 = rlk_mb_cam1, 2 = rlk_mb_cam2) for the viewpoint at the execution position looking along the',
    '# execution rotation: a one-tick marker takes the pose, mboss/cam/grid puts its rotation on the grid and moves it 4',
    '# blocks forward, the camera is summoned there with that rotation in its NBT (its first frame on the client is this',
    '# pose). Idempotent per camera.',
    '$execute if entity @e[type=minecraft:item_display,tag=rlk_mb_cam$(id),limit=1] run return 0',
    'summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_mb_camr"]}',
    f'execute as {CAMR} run tp @s ~ ~ ~ ~ ~',
    f'execute as {CAMR} run function rlk:mboss/cam/grid',
    f'execute store result storage rlk:mboss camsp.yaw float {L.num(L.CAM_GRID, 5)} run scoreboard players get #mbCamY mb',
    f'execute store result storage rlk:mboss camsp.pitch float {L.num(L.CAM_GRID, 5)} run scoreboard players get #mbCamP mb',
    '$data modify storage rlk:mboss camsp.id set value $(id)',
    f'execute at {CAMR} run function rlk:mboss/cam/spawn_in with storage rlk:mboss camsp',
    'kill @e[type=minecraft:marker,tag=rlk_mb_camr]',
    'data remove storage rlk:mboss camsp'])
w('cam/spawn_in', [
    '# FN-cam: {id, yaw, pitch} (mboss/cam/spawn_at): the camera summoned at the execution position with that rotation.',
    '$summon minecraft:item_display ~ ~ ~ ' + cam_nbt('rlk_mb_cam$(id)', 'rlk_mb_camx$(id)').replace('{Tags:', '{Rotation:[$(yaw)f,$(pitch)f],Tags:', 1)])
TXT_BLANK = '{text:"",background:0}'
w('cam/kill', f"""
# FN-cam: the cameras and their texts gone (a module's sequence end / cancel / cleanup), the stored line and hint blank
# (new cameras start without a text). A player still spectating one falls back to their own view by the game itself;
# rlk:tick's release (the request has stopped) puts them back.
kill @e[tag={L.CAM_PART_TAG}]
data modify storage {L.CAM_TXT_STORE} set value {{line:{TXT_BLANK},hint:{TXT_BLANK}}}
""")


def _cam_text_lines():
    out = []
    for live, idle in ((1, 2), (2, 1)):
        cond = 'if score #mbCamId mb matches 2' if live == 2 else 'unless score #mbCamId mb matches 2'
        t = lambda tag, i: f'@e[type=minecraft:text_display,tag={tag},tag={L.CAM_TEXT_OF[i]}]'   # noqa: E731
        out += [f'execute {cond} as @e[type=minecraft:text_display,tag={L.CAM_TEXT_OF[idle]}] run data merge entity @s {TXT_BLANK}',
                f'execute {cond} as {t(L.CAM_LINE_TAG, live)} run data modify entity @s {{}} merge from storage {L.CAM_TXT_STORE}.line',
                f'execute {cond} as {t(L.CAM_HINT_TAG, live)} run data modify entity @s {{}} merge from storage {L.CAM_TXT_STORE}.hint']
    return out


w('cam/text', [
    '# FN-cam (round W): the dialogue line and the hint on the LIVE camera only (#mbCamId mb 2 = rlk_mb_cam2, else',
    '# rlk_mb_cam1: the rule of mboss/cam/hold). The texts are billboards riding their camera, 0.3 b before the eye of whoever',
    '# looks THROUGH it; the idle camera stands somewhere in the world (prepared for the next cut, or left at the last',
    "# shot's place), and a text on it showed small and far away in the picture. mboss_lib.cam_line / cam_hint store the",
    f'# component in storage {L.CAM_TXT_STORE} and call this; a module calls it again at every cut (the other camera goes live).',
    *_cam_text_lines()])
w('cam/hold', f"""
# FN-cam, from rlk:tick right after mboss/main while #mbCam mb is 1 (@s = the tagged player): the player watches the
# live camera (#mbCamId mb 1 = rlk_mb_cam1, 2 = rlk_mb_cam2) in spectator mode.
# No fight any more (the request outlived it): the request is dropped and the player released.
execute unless score #mbLive mb matches 1 run scoreboard players set #mbCam mb 0
execute unless score #mbLive mb matches 1 run return run function rlk:mboss/cam/release
# The player is their own body (developer mode; the tick after a relog or a /reload rebuilt the view: no avatar to
# leave behind): never locked, and a player who still carries the hold from before is released.
execute if entity @s[tag=rlk_body] run return run function rlk:mboss/cam/release
execute unless entity @e[tag=rlk_av,limit=1] run return run function rlk:mboss/cam/release
# The live camera is gone (killed): the player is not left a free spectator; the lock comes back with the camera.
execute if score #mbCamId mb matches 2 unless entity @CAM2@ run return run function rlk:mboss/cam/release
execute unless score #mbCamId mb matches 2 unless entity @CAM1@ run return run function rlk:mboss/cam/release
execute unless entity @s[tag=@CAMH@] run function rlk:mboss/cam/hold_in
# The game's own player tick runs after every function and ends a spectate while Shift is down (ServerPlayer.tick:
# wantsToStopRiding -> setCamera(self)); right after that it fires the `tick` advancement trigger. Revoking the
# advancement arms it for this tick: its reward mboss/cam/post spectates again in the same server tick.
advancement revoke @s only {L.CAM_ADV}
# A movement key held (a client that is not on the camera could fly with it): the camera is re-sent for real on the
# first tick and then every fourth tick of the press (mboss/cam/post). Shift needs nothing here: the game itself takes the
# camera away and post gives it back, every tick.
scoreboard players set #mbCamK mb 0
execute if predicate rlk:in_f run scoreboard players set #mbCamK mb 1
execute if predicate rlk:in_b run scoreboard players set #mbCamK mb 1
execute if predicate rlk:in_l run scoreboard players set #mbCamK mb 1
execute if predicate rlk:in_r run scoreboard players set #mbCamK mb 1
execute if predicate rlk:in_jump run scoreboard players set #mbCamK mb 1
execute if score #mbCamK mb matches 0 run scoreboard players set #mbCamIn mb 0
execute if score #mbCamK mb matches 1 run scoreboard players add #mbCamIn mb 1
execute if score #mbCamIn mb matches 5.. run scoreboard players set #mbCamIn mb 1
execute if score #mbCamIn mb matches 1 unless score {L.CAM_RESEND[0]} {L.CAM_RESEND[1]} matches 1.. run scoreboard players set {L.CAM_RESEND[0]} {L.CAM_RESEND[1]} 1
# (round Y) nothing of the fight stands in a shot: mboss/cam/veil
function rlk:mboss/cam/veil
# `spectate` every tick: it sends nothing while the camera is already that entity; a cut (the other id) switches.
execute if score #mbCamId mb matches 2 run return run spectate @CAM2@
spectate @CAM1@
""")
_VEIL_SHRINK = L.num(L.CAM_GHOST_SCALE - 1, 4)
w('cam/veil_in', [
    '# FN-cam, the first held tick (round Y, lane YC): the two living entities of a hold - the boss body (a husk) and the',
    '# avatar (a mannequin) - are invisible, and a spectator sees an invisible living entity as a 15 % ghost drawn with its',
    '# texture. The pack blanks both textures (tools/build_blank_tex.py); a client that does not use those files would draw a',
    '# husk on her and a figure at the avatar\'s place (magenta / black = the missing texture, purple at that alpha). Not',
    f'# relying on the pack: both are shrunk to scale {L.CAM_GHOST_SCALE} for the hold (a modifier, the base is not written; 12 cm at',
    '# their feet, not drawn beyond a few blocks) and do not glow; the combat effect cards go.',
    *[f'execute as {g} run attribute @s minecraft:scale modifier add {L.CAM_MOD} {_VEIL_SHRINK} add_multiplied_total' for g in L.CAM_GHOSTS],
    *[f'execute as {g} run data merge entity @s {{Glowing:0b}}' for g in L.CAM_GHOSTS],
    f'kill @e[tag={L.CAM_FX_TAG},type=!minecraft:mannequin]'])
w('cam/veil', [
    '# FN-cam, every held tick (round Y): the dodge\'s ghost (a glowing invisible mannequin: player/def/fx/pd_ghost) is taken',
    '# away as its own end does (fx/ghost_out: no death animation); the displays that stand at the avatar or ride a body',
    f'# ({", ".join(L.CAM_VEIL_TAGS)}) are taken out of view until the hand-back (view/tick rests in a hold: the',
    '# shield shell would stay frozen round the avatar\'s place for the whole sequence).',
    f'execute as @e[type=minecraft:mannequin,tag={L.CAM_FX_GHOST}] run function rlk:player/def/fx/ghost_out',
    *[f'execute as @e[tag={t},tag=!{L.CAM_VEIL_TAG}] run function rlk:mboss/cam/veil_one' for t in L.CAM_VEIL_TAGS]])
w('cam/veil_one', [
    '# FN-cam: @s = a display of the fight that would stand in a shot: out of view until the hand-back (mboss/cam/unveil).',
    'execute unless entity @s[type=minecraft:item_display] unless entity @s[type=minecraft:block_display] unless entity @s[type=minecraft:text_display] run return 0',
    'data merge entity @s {view_range:0f}', f'tag @s add {L.CAM_VEIL_TAG}'])
w('cam/unveil', [
    '# FN-cam, the hand-back (round Y): the bodies at their own size again (before mboss/cam/back turns the player to her',
    '# eyes), the shield shell made anew by its owner (view/shield_fx: killed here), the other veiled displays back in view.',
    *[f'execute as {g} run attribute @s minecraft:scale modifier remove {L.CAM_MOD}' for g in L.CAM_GHOSTS],
    *[f'kill @e[tag={t},tag={L.CAM_VEIL_TAG}]' for t in L.CAM_VEIL_REBUILT],
    f'execute as @e[tag={L.CAM_VEIL_TAG}] run data merge entity @s {{view_range:1f}}',
    f'tag @e[tag={L.CAM_VEIL_TAG}] remove {L.CAM_VEIL_TAG}'])
w('cam/post', f"""
# FN-cam: the reward of the tick advancement {L.CAM_ADV} (@s = the player, inside the game's own player tick, right after
# it snapped a spectating player to the camera and ended the spectate of a sneaking one; armed by mboss/cam/hold every
# held tick, so it costs nothing outside a lock). While re-sends are asked for (the first ticks of a hold, a module's
# cam_resend, a movement key): the camera is given to the player and back, which sends the camera packet again - a
# client that ignored the first one (it did not have the entity yet) is attached now. Then the live camera is spectated:
# a sneaking player is back on it before the tick ends (the client gets both packets in one batch).
execute unless entity @s[tag=@CAMH@] run return 0
execute unless score #mbCam mb matches 1 run return 0
execute unless entity @s[gamemode=spectator] run return 0
execute if score {L.CAM_RESEND[0]} {L.CAM_RESEND[1]} matches 1.. run spectate
execute if score {L.CAM_RESEND[0]} {L.CAM_RESEND[1]} matches 1.. run scoreboard players remove {L.CAM_RESEND[0]} {L.CAM_RESEND[1]} 1
execute if score #mbCamId mb matches 2 run return run spectate @CAM2@
spectate @CAM1@
""")
w('cam/hold_in', f"""
# FN-cam: the first held tick (@s = the player): the hold tag (view/tick rests while it is on: no avatar move, no aim,
# no re-seat), the game mode to give back (a tag: survival / creative; neither = adventure), the place to return to (the
# avatar's, kept in storage because a /reload removes the avatar), the F5 crosshair title blanked (unless an overlay
# title is up: vBig), then spectator mode (which dismounts the player from the F5 seat) and the seat removed (an armour
# stand: a spectator would see its ghost; mboss/cam/back makes it again).
tag @s add @CAMH@
tag @s remove {L.CAM_GM_TAGS['survival']}
tag @s remove {L.CAM_GM_TAGS['creative']}
execute if entity @s[gamemode=survival] run tag @s add {L.CAM_GM_TAGS['survival']}
execute if entity @s[gamemode=creative] run tag @s add {L.CAM_GM_TAGS['creative']}
data remove storage rlk:mboss camret
execute store result storage rlk:mboss camret.x double 0.01 run data get entity @e[tag=rlk_av,limit=1] Pos[0] 100
execute store result storage rlk:mboss camret.y double 0.01 run data get entity @e[tag=rlk_av,limit=1] Pos[1] 100
execute store result storage rlk:mboss camret.z double 0.01 run data get entity @e[tag=rlk_av,limit=1] Pos[2] 100
execute unless score @s vBig matches 1.. run title @s title {{text:""}}
# A left click of a spectator spectates the entity under the pick ray (the avatar, the boss body): both ranges forced to
# 0 (total x (1 - 1): the base and the other modifiers stay) make every pick a miss on the client; nothing is sent.
attribute @s minecraft:entity_interaction_range modifier add {L.CAM_MOD} -1 add_multiplied_total
attribute @s minecraft:block_interaction_range modifier add {L.CAM_MOD} -1 add_multiplied_total
# The player's own F5 picture = the shot's, should the client ever draw a frame from it (between the two camera packets
# of a re-send): the game keeps a spectating player at the camera entity with its rotation; scale 0.0625 x 2 = 0.125 and
# camera distance 0 + 32 pull the own view back 0.125 x 32 = 4 blocks, as a display camera's.
attribute @s minecraft:scale modifier add {L.CAM_MOD} 1 add_multiplied_total
attribute @s minecraft:camera_distance modifier add {L.CAM_MOD} 32 add_value
execute unless score {L.CAM_RESEND[0]} {L.CAM_RESEND[1]} matches {L.CAM_RESEND_HOLD}.. run scoreboard players set {L.CAM_RESEND[0]} {L.CAM_RESEND[1]} {L.CAM_RESEND_HOLD}
scoreboard players set #mbCamIn mb 0
gamemode spectator @s
kill @e[tag=rlk_vseat]
# (round Y) the two living entities of a hold shrunk and unlit, the combat effect cards gone: mboss/cam/veil_in
function rlk:mboss/cam/veil_in
""")
CINE_STOP = (L.FN / 'char/cine/stop.mcfunction').exists()     # lane H3's actor (F:char/cine/**); absent until it lands
w('cam/release', f"""
# FN-cam: the hand-back (@s = a player; a no-op unless they carry the hold tag, so it is idempotent). Called by rlk:tick
# when the request has stopped (a sequence's end / cancel / skip to an unlocked state, a pause: death, Ronova's revive,
# the selection screen, a missing player or body), by mboss/cam/hold (no fight, the live camera gone), by cleanup_fight
# (won, cancelled, cleanup, abort, the tests, uninstall) and by mboss/init (/reload); a player who logged out held is
# released by rlk:tick in their first tick back. Un-spectate, the stored game mode and the hold's attribute modifiers
# back, back to the avatar's place facing the boss, on the F5 seat again; the cinematic actor goes and the avatar shows
# (char/cine/stop, when lane H3's exists). This pack shows no sidebar.
execute unless entity @s[tag=@CAMH@] run return 0
tag @s remove @CAMH@
execute if entity @s[gamemode=spectator] run spectate
execute if entity @s[tag={L.CAM_GM_TAGS['survival']}] run gamemode survival @s
execute if entity @s[tag={L.CAM_GM_TAGS['creative']}] run gamemode creative @s
execute unless entity @s[tag={L.CAM_GM_TAGS['survival']}] unless entity @s[tag={L.CAM_GM_TAGS['creative']}] run gamemode adventure @s
tag @s remove {L.CAM_GM_TAGS['survival']}
tag @s remove {L.CAM_GM_TAGS['creative']}
attribute @s minecraft:entity_interaction_range modifier remove {L.CAM_MOD}
attribute @s minecraft:block_interaction_range modifier remove {L.CAM_MOD}
attribute @s minecraft:scale modifier remove {L.CAM_MOD}
attribute @s minecraft:camera_distance modifier remove {L.CAM_MOD}
scoreboard players set {L.CAM_RESEND[0]} {L.CAM_RESEND[1]} 0
function rlk:mboss/cam/unveil
# dead / in the selection space: those own the player's place (as view/teardown)
execute unless score @s dead matches 1 run function rlk:mboss/cam/back
data remove storage rlk:mboss camret
""" + ('function rlk:char/cine/stop\n' if CINE_STOP else '') + """""")
SEAT_NEW = [l for l in (L.FN / 'view/seat_new.mcfunction').read_text(encoding='utf-8').split('\n')
            if l.strip() and not l.startswith('#') and not l.startswith('tellraw ')]
assert len(SEAT_NEW) == 3 and SEAT_NEW[0].startswith('summon minecraft:armor_stand ') and 'rlk_vseat' in SEAT_NEW[0], SEAT_NEW
w('cam/seat', ['# FN-cam: the F5 seat again at the avatar (the execution position), as view/seat_new makes it (its lines, read at',
               '# build time) without the "press F5" chat hint: the hold removed the seat, the hand-back needs it in the same tick.',
               *SEAT_NEW])
w('cam/back', """
# FN-cam: @s = the released player. To the avatar's place (no avatar: a /reload or a relog removed it -> the place stored
# at the hold; view/tick then makes the new avatar there), turned to the boss as seen from the F5 seat (2.4 b up), the
# avatar turned to her too, the seat made again and the player seated at once unless they are sneaking (else
# view/ride_tick seats them: its own sneak rule). The client answers a mount with "Press <key> to Dismount" on the action
# bar (the packet goes out inside `ride`): an empty action bar right after it replaces that line in the same tick.
execute at @e[tag=rlk_av,limit=1] run tp @s ~ ~ ~
execute unless entity @e[tag=rlk_av,limit=1] if data storage rlk:mboss camret.x run function rlk:mboss/cam/ret with storage rlk:mboss camret
execute at @s positioned ~ ~2.4 ~ facing entity @BODY@ eyes run rotate @s ~ ~
execute as @e[tag=rlk_av,limit=1] at @s facing entity @BODY@ feet run rotate @s ~ 0
execute unless entity @e[tag=rlk_vseat,limit=1] at @e[tag=rlk_av,limit=1] run function rlk:mboss/cam/seat
execute if entity @e[tag=rlk_vseat,limit=1] unless predicate rlk:in_sneak run function rlk:view/ride_mount
title @s actionbar ""
""")
w('cam/ret', '''
# FN-cam: {x,y,z} = rlk:mboss camret (hundredths, rounded down). Written as offsets from the origin: an absolute x / z
# without a decimal point would be block-centred by the game (+0.5); 0.02 b up so the rounding never ends inside the floor.
$execute in minecraft:overworld positioned 0.0 0.02 0.0 run tp @s ~$(x) ~$(y) ~$(z)
''')
# the tick advancement whose reward is mboss/cam/post (data/rlk/advancement/mboss/cam_post.json; no display: nothing is
# shown or sent to the client when it is granted or revoked)
_adv = L.FN.parent / 'advancement' / 'mboss' / 'cam_post.json'
_adv.parent.mkdir(parents=True, exist_ok=True)
_adv.write_text(json.dumps({'criteria': {'t': {'trigger': 'minecraft:tick'}}, 'rewards': {'function': 'rlk:mboss/cam/post'}},
                           indent=1) + '\n', encoding='utf-8')
w('music/set', '''
# {ph} (int 0..9): play the registry track cur.music."<ph>" (record category, at each player, non-positional stereo
# event); 0 or no such phase stops the music. Looped by music/tick when len >= 1; vanilla music is stopped every 100 t.
$scoreboard players set #t mb $(ph)
execute unless score #t mb matches 1..9 run return run function rlk:mboss/music/stop
$execute unless data storage rlk:mboss cur.music."$(ph)".ev run return run function rlk:mboss/music/stop
execute if data storage rlk:mboss mus.ev run function rlk:mboss/music/off with storage rlk:mboss mus
$data modify storage rlk:mboss mus set value {ph:$(ph),ev:"",len:0}
$data modify storage rlk:mboss mus.ev set from storage rlk:mboss cur.music."$(ph)".ev
$data modify storage rlk:mboss mus.len set from storage rlk:mboss cur.music."$(ph)".len
$scoreboard players set #mbMusPh mb $(ph)
scoreboard players set #mbMusT mb 0
execute store result score #mbMusLen mb run data get storage rlk:mboss mus.len
function rlk:mboss/music/play with storage rlk:mboss mus
''')
w('music/play', '''
# (macro ev) the track from its start, at every player (record category, volume 1): vanilla background music stops.
stopsound @a[tag=player] music
$execute as @a[tag=player] at @s run playsound $(ev) record @s ~ ~ ~ 1 1 1
''')
w('music/off', '''
# (macro ev) stop the sound of the current track (no state change).
$stopsound @a[tag=player] record $(ev)
''')
w('music/stop', '''
# Stop the music (no fade; a sting is the caller's): the sound, #mbMusPh 0, rlk:mboss mus removed.
execute if data storage rlk:mboss mus.ev run function rlk:mboss/music/off with storage rlk:mboss mus
scoreboard players set #mbMusPh mb 0
scoreboard players set #mbMusT mb 0
data remove storage rlk:mboss mus
''')
w('music/halt', '''
# The pause edge: the sound stops, #mbMusPh and mus stay (mboss/resume restarts the phase track from its start).
execute if data storage rlk:mboss mus.ev run function rlk:mboss/music/off with storage rlk:mboss mus
''')
w('music/tick', '''
# From mboss/world (live, unpaused ticks) while #mbMusPh >= 1: the loop timer and the vanilla-music suppression.
scoreboard players add #mbMusT mb 1
execute if score #mbMusLen mb matches 1.. if score #mbMusT mb >= #mbMusLen mb run function rlk:mboss/music/loop
scoreboard players operation #t mb = #mbMusT mb
scoreboard players operation #t mb %= #c100 mb
execute if score #t mb matches 0 run stopsound @a[tag=player] music
''')
w('music/loop', '''
scoreboard players set #mbMusT mb 0
execute if data storage rlk:mboss mus.ev run function rlk:mboss/music/off with storage rlk:mboss mus
execute if data storage rlk:mboss mus.ev run function rlk:mboss/music/play with storage rlk:mboss mus
''')

# ---------------------------------------------------------------------------------------------
# D. Player-status and motion helpers (cm.md 13)
w('pl_dot', '''
# One player DoT tick (cm.md 13.4), as anything: #mbDotPct mb = per mille of the player's max HP, #mbDotEl mb = the kind
# (kept for the callers; no shields in this pack), #mbDotLethal mb 0 = the player keeps >= 1 HP. No defence; i-frames do
# not block it (never judged: no dodge, no parry); hurt fx.
# Output #mbDotDmg (HP lost).
# Refused (nothing, #mbDotDmg 0) while dead, reviving, on a selection screen, the boss dying (#mbSt 2) or #mbCine 1.
scoreboard players set #mbDotDmg mb 0
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return run function rlk:mboss/pl_dot_end
execute if score #mbSt mb matches 2 run return run function rlk:mboss/pl_dot_end
execute if score #mbCine mb matches 1 run return run function rlk:mboss/pl_dot_end
execute as @a[tag=player,limit=1] at @s run function rlk:mboss/pl_dot2
function rlk:mboss/pl_dot_end
''')
w('pl_dot_end', '''
# Every pl_dot input is reset after the call, refused or not (a stale value never leaks into the next caller). A one-shot
# #mbNoRx the caller set for this tick is spent here too (pl_dot never runs a player reaction), so it cannot reach the
# next direct mboss/hurt.
scoreboard players set #mbDotPct mb 0
scoreboard players set #mbDotEl mb 0
scoreboard players set #mbDotLethal mb 0
scoreboard players set #mbNoRx mb 0
''')
w('pl_dot2', '''
# @s = player.
@BEAT_INV@
@SK_INV0@
scoreboard players operation #mbDI mb = @s dashInvT
scoreboard players set @s dashInvT 0
scoreboard players operation #dmgIn tmp = @s maxHealth
scoreboard players operation #dmgIn tmp *= #mbDotPct mb
scoreboard players operation #dmgIn tmp /= #c1000 mb
execute if score #dmgIn tmp matches ..0 run scoreboard players set #dmgIn tmp 1
scoreboard players set #elem tmp 0
scoreboard players operation #t mb = @s curHealth
scoreboard players remove #t mb 1
execute if score #t mb matches ..-1 run scoreboard players set #t mb 0
execute if score #mbDotLethal mb matches 0 run scoreboard players operation #dmgIn tmp < #t mb
execute if score #dmgIn tmp matches 1.. run scoreboard players operation @s curHealth -= #dmgIn tmp
execute if score @s curHealth matches ..0 run scoreboard players set @s curHealth 0
execute if score #dmgIn tmp matches 1.. run scoreboard players operation #mbDotDmg mb = #dmgIn tmp
scoreboard players operation #hurtDmg tmp = #mbDotDmg mb
execute if score #hurtDmg tmp matches 1.. at @e[tag=rlk_body,limit=1] positioned ~ ~1.62 ~ run function rlk:player/hurt_do
scoreboard players operation @s dashInvT = #mbDI mb
''')
w('hz/mask', '''
# Mask hazard (kind 6, cm.md 13.6): hits a player whose feet are not within R0 + 0.3 b (horizontal) of any rlk_mb_hzsafe
# marker of its safe group; no radius limit; volley groups, #hzNoDodge, #hzRearm, the height band and NoRx as the other
# kinds; never drawn by the framework (the module / kit draws it). Options: #hzR0 mb = R0 (tenths), #hzSafeG mb = the
# safe group (0 = this hazard's own id mbHzI = #hzLast after the call). Safe markers: rlk_room rlk_mb_aux rlk_mb_hzsafe
# with mbHzSG = the group, made by the module after the call. Call: function rlk:mboss/hz/mask {tell:..,dmg:..}
scoreboard players set #hzR mb 0
scoreboard players set #hzK mb 6
$scoreboard players set #hzW mb $(tell)
$scoreboard players set #hzD mb $(dmg)
function rlk:mboss/hz/make
''')
w('hz/init_mask', '''
# @s = a new mask hazard: the safe distance squared with the 0.3 b pad, milliblocks.
scoreboard players operation #t mb = @s mbHzR0
scoreboard players add #t mb 300
scoreboard players operation @s mbHzRI = #t mb
scoreboard players operation @s mbHzRI *= #t mb
''')
w('hz/hit_mask', '''
# @s = a mask hazard inside its active window (height band passed): safe when the body is near a safe marker of its group.
scoreboard players set #hzSafe mb 0
execute unless function rlk:mboss/mv/plpos run return 0
scoreboard players operation #bx mb = #mbPX mb
scoreboard players operation #bz mb = #mbPZ mb
scoreboard players operation #hzG2 mb = @s mbHzSG
scoreboard players operation #hzRI2 mb = @s mbHzRI
execute as @e[type=minecraft:marker,tag=rlk_mb_hzsafe] if score @s mbHzSG = #hzG2 mb run function rlk:mboss/hz/mask_one
execute if score #hzSafe mb matches 0 run function rlk:mboss/hz/hurt
''')
w('hz/mask_one', '''
# @s = a safe marker of the group: horizontal distance squared to the body (overflow-safe inside 32 b) <= (R0 + 0.3)^2.
execute if score #hzSafe mb matches 1 run return 0
execute store result score #dx mb run data get entity @s Pos[0] 1000
scoreboard players operation #dx mb -= #bx mb
execute store result score #dz mb run data get entity @s Pos[2] 1000
scoreboard players operation #dz mb -= #bz mb
execute unless score #dx mb matches -32000..32000 run return 0
execute unless score #dz mb matches -32000..32000 run return 0
scoreboard players operation #r2 mb = #dx mb
scoreboard players operation #r2 mb *= #dx mb
scoreboard players operation #t mb = #dz mb
scoreboard players operation #t mb *= #dz mb
scoreboard players operation #r2 mb += #t mb
execute if score #r2 mb <= #hzRI2 mb run scoreboard players set #hzSafe mb 1
''')
w('hz/mask_end', '''
# @s = an expiring mask hazard with its own safe group (made with #hzSafeG 0): its safe markers go with it.
scoreboard players operation #hzG2 mb = @s mbHzSG
execute as @e[type=minecraft:marker,tag=rlk_mb_hzsafe] if score @s mbHzSG = #hzG2 mb run kill @s
''')
w('hz/extend', '''
# {n} (as a live hazard marker; cm.md 13.8): its active window and its life grow by n ticks (a lingering field refresh).
$scoreboard players add @s mbHzA $(n)
$scoreboard players add @s mbHzL $(n)
''')
# AP-FW (2026-10-21, cm.md 13.6, 13.11, 13.12): the framework gaps Apep's FN list left after AZ-CM.
w('hz/safe_new', '''
# A new mask safe group in #mbSafeG mb (cm.md 13.6, APEP-04): -1, -2, ... (back to -1 after -999 999), a number space of
# its own: hazard ids (mbHzI, also the default group of a mask made with #hzSafeG 0) are >= 1, so neither a mask of
# another group nor an expiring mask ever matches it. Copy it into #hzSafeG before each mask of the group
# (L.hz_opts(safe_g='cur')) and into mbHzSG of the group's safe markers; the module removes those markers itself.
scoreboard players remove #mbSafeN mb 1
execute unless score #mbSafeN mb matches -999999..-1 run scoreboard players set #mbSafeN mb -1
scoreboard players operation #mbSafeG mb = #mbSafeN mb
''')
w('hz/init_pm', '''
# @s = a new hazard made with #hzPm mb (cm.md 13.11): its hit takes mbHzPm per mille (1..1000) of the player's max HP
# through mboss/pl_dot; lethal unless #hzPmL mb 0 (unset = 1), which is spent here.
scoreboard players operation @s mbHzPm = #hzPm mb
execute if score @s mbHzPm matches 1001.. run scoreboard players set @s mbHzPm 1000
scoreboard players set @s mbHzPmL 1
execute if score #hzPmL mb matches 0 run scoreboard players set @s mbHzPmL 0
scoreboard players reset #hzPmL mb
''')
w('hz/hurt_pm', '''
# @s = a per-mille hazard (cm.md 13.11) that reached the player; hz/hurt has marked it hit (and re-armed it). The hit is a
# mboss/pl_dot of mbHzPm per mille of the player's max HP (the hazard's element for the shields, lethal per mbHzPmL; no
# defence, no level factor, no player-side reaction, no knockback) instead of mboss/hurt. Without #hzNoDodge the i-frames
# or a perfect dodge avoid it (player/def/judge: #dodged 1, a dodge event; consumed as any hazard hit; unparriable by the
# default rule hz/np_def, so a tier-1/2 parry takes the full hit). Hit / dodge events and the volley group as
# mboss/hurt (source 1); refused while dead, reviving, selecting or with the boss dying (as mboss/hurt).
scoreboard players set #dodged tmp 0
scoreboard players set #mbSrcIn mb 1
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0
execute if score #mbSt mb matches 2 run return 0
# combat overhaul C: the parry / dodge judge with this hit's context (boss, area, unparriable mbHzNP, no-dodge mbHzND); a
# parry never reduces a per-mille hit (only an avoided hit counts: #dodged 1)
function rlk:mboss/hurt_ctx
scoreboard players set #hcK tmp 3
scoreboard players operation #hcND tmp = @s mbHzND
scoreboard players operation #hcNP tmp = @s mbHzNP
execute as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ ~1.62 ~ run function rlk:player/def/judge
execute if score #dodged tmp matches 1 run return run function rlk:mboss/hz/hurt_pm_dodge
scoreboard players set #mbShIn mb 0
# ar FN-1: a Bond-of-Life per-mille hazard (mbBol) goes on in hz/hurt_pm_bol
execute if score @s mbBol matches 1.. run return run function rlk:mboss/hz/hurt_pm_bol
scoreboard players operation #mbDotPct mb = @s mbHzPm
scoreboard players operation #mbDotEl mb = @s mbHzE
scoreboard players operation #mbDotLethal mb = @s mbHzPmL
function rlk:mboss/pl_dot
scoreboard players operation #cmEl tmp = @s mbHzE
function rlk:mboss/hurt_ev
scoreboard players operation #g mb = @s mbHzG
execute if score #g mb matches 1.. run function rlk:mboss/grp_mark
''')
w('hz/hurt_pm_dodge', '''
# @s = a per-mille hazard whose hit was avoided (#dodged 1): the dodge event (hurt_dodge), and a perfect dodge consumes
# its volley group as on any hazard (grp_hit: one volley = one answer).
function rlk:mboss/hurt_dodge
scoreboard players operation #g mb = @s mbHzG
execute if score #g mb matches 1.. run function rlk:mboss/grp_hit
''')
w('hz/hurt_pm_bol', '''
# ar FN-1: the rest of hz/hurt_pm for a Bond-of-Life per-mille hazard (@s, mbBol 1..100; #mbBolIn = mbBol for this
# call): the per mille as made (S5 review: a per-mille hit is not multiplied by #mbBolRe; only hazards / projectiles
# are), the pl_dot, the hit event and #mbHitBol mb = mbBol (the dodge returned before).
scoreboard players operation #mbBolIn mb = @s mbBol
scoreboard players operation #mbDotPct mb = @s mbHzPm
scoreboard players operation #mbDotEl mb = @s mbHzE
scoreboard players operation #mbDotLethal mb = @s mbHzPmL
function rlk:mboss/pl_dot
scoreboard players operation #cmEl tmp = @s mbHzE
function rlk:mboss/hurt_ev
scoreboard players operation #mbHitBol mb = #mbBolIn mb
scoreboard players reset #mbBolIn mb
scoreboard players operation #g mb = @s mbHzG
execute if score #g mb matches 1.. run function rlk:mboss/grp_mark
''')
w('hz/init_bol', '''
# @s = a new hazard made with #hzBol mb (ar FN-1, 1..100): mbBol carries the Bond-of-Life option into mboss/hurt (hurt_bol)
# or the per-mille path (hz/hurt_pm_bol); the option is spent (reset: no name stays behind).
scoreboard players operation @s mbBol = #hzBol mb
execute if score @s mbBol matches 101.. run scoreboard players set @s mbBol 100
scoreboard players reset #hzBol mb
''')
w('pj/init_bol', '''
# @s = a prop launched with #pjBol mb (ar FN-1, 1..100): mbBol carries the Bond-of-Life option into mboss/hurt (hurt_bol);
# the option is spent (reset).
scoreboard players operation @s mbBol = #pjBol mb
execute if score @s mbBol matches 101.. run scoreboard players set @s mbBol 100
scoreboard players reset #pjBol mb
''')
w('aux/shield_pre', '''
# @s = a new aux made with #auxShW mb (aux/setup, cm.md 13.12): its click shield made now, #auxShW x #auxShH tenths of a
# block (#auxShH unset = 22), linked by msid and marked synced, so mob/shield_ensure keeps it (no 1.2 x 2.2 default).
execute unless score @s msid matches 1.. run scoreboard players add #msidC tmp 1
execute unless score @s msid matches 1.. run scoreboard players operation @s msid = #msidC tmp
summon minecraft:interaction ~ ~ ~ {Tags:["rlk_mshield","rlk_msync","rlk_mb_shnew"],width:1.2f,height:2.2f,response:false}
scoreboard players operation @e[type=minecraft:interaction,tag=rlk_mb_shnew,limit=1] msid = @s msid
execute store result entity @e[type=minecraft:interaction,tag=rlk_mb_shnew,limit=1] width float 0.1 run scoreboard players get #auxShW mb
execute if score #auxShH mb matches 1.. store result entity @e[type=minecraft:interaction,tag=rlk_mb_shnew,limit=1] height float 0.1 run scoreboard players get #auxShH mb
tag @e[type=minecraft:interaction,tag=rlk_mb_shnew] remove rlk_mb_shnew
''')
w('aux/hb_y', '''
# @s = a new aux made with #auxHbY mb (aux/setup after mob/setup, cm.md 13.12): its HP-bar passengers (mob/hb_spawn: bar,
# fill, number at 0.25 b, level 0.43 b, icon 0.82 b) moved up by #auxHbY tenths of a block (negative = down).
scoreboard players operation #t mb = #auxHbY mb
scoreboard players operation #t mb *= #c10 mb
scoreboard players add #t mb 25
execute on passengers if entity @s[tag=rlk_hb_bg] store result entity @s transformation.translation[1] float 0.01 run scoreboard players get #t mb
execute on passengers if entity @s[tag=rlk_hb_fg] store result entity @s transformation.translation[1] float 0.01 run scoreboard players get #t mb
execute on passengers if entity @s[tag=rlk_hb_num] store result entity @s transformation.translation[1] float 0.01 run scoreboard players get #t mb
scoreboard players add #t mb 18
execute on passengers if entity @s[tag=rlk_hb_lv] store result entity @s transformation.translation[1] float 0.01 run scoreboard players get #t mb
scoreboard players add #t mb 39
execute on passengers if entity @s[tag=rlk_hb_icon] store result entity @s transformation.translation[1] float 0.01 run scoreboard players get #t mb
''')
w('mv/step_flat', '''
# {spd} (blocks per call, a decimal: L.step_flat; cm.md 13.12) as @s = a ground walker (an aux husk, a marker), rotated =
# its heading (the caller faces the target: execute as <e> at @s facing entity <target> feet run function
# rlk:mboss/mv/step_flat {spd:0.3}): turns to the heading (yaw only), steps forward, stands on the fight arena's floor
# (the y of its rlk_mb_arena marker), is pulled inside walk - 0.7 (ar/clampw). No collision test: the arena floor is flat.
$execute rotated ~ 0 positioned ^ ^ ^$(spd) run tp @s ~ ~ ~ ~ 0
execute store result entity @s Pos[1] double 0.001 run data get entity @e[type=minecraft:marker,tag=rlk_mb_arena,limit=1] Pos[1] 1000
function rlk:mboss/ar/clampw
''')
w('mv/lv_sample', '''
# From mboss/world (chapter fights, live and unpaused): the lockv ring buffer rlk:mboss lv[0..5] (oldest .. newest) of
# the player's body x / z in milliblocks; a tick while the player dashes (dashMoveT >= 1) is skipped (cm.md 13.1).
execute if entity @a[tag=player,scores={dashMoveT=1..},limit=1] run return 0
execute unless function rlk:mboss/mv/plpos run return 0
scoreboard players operation #lx mb = #mbPX mb
scoreboard players operation #lz mb = #mbPZ mb
execute unless data storage rlk:mboss lv[5] run function rlk:mboss/mv/lv_fill
data modify storage rlk:mboss lv append value {x:0,z:0}
data remove storage rlk:mboss lv[0]
execute store result storage rlk:mboss lv[5].x int 1 run scoreboard players get #lx mb
execute store result storage rlk:mboss lv[5].z int 1 run scoreboard players get #lz mb
scoreboard players add #mbQi mb 1
execute if score #mbQi mb matches 6.. run scoreboard players set #mbQi mb 0
''')
w('mv/lv_fill', '''
# An empty (or short) buffer: six copies of this sample.
data modify storage rlk:mboss lv set value [{x:0,z:0},{x:0,z:0},{x:0,z:0},{x:0,z:0},{x:0,z:0},{x:0,z:0}]
''' + ''.join(f'execute store result storage rlk:mboss lv[{i}].x int 1 run scoreboard players get #lx mb\n'
              f'execute store result storage rlk:mboss lv[{i}].z int 1 run scoreboard players get #lz mb\n' for i in range(6)))
isq = []
for _ in range(12):
    isq += ['scoreboard players operation #t mb = #n mb', 'scoreboard players operation #t mb /= #mbV mb',
            'scoreboard players operation #mbV mb += #t mb', 'scoreboard players operation #mbV mb /= #c2 mb',
            'execute if score #mbV mb matches ..0 run scoreboard players set #mbV mb 1']
w('mv/lockv', '\n'.join([
    '# {lead} (as anything; cm.md 13.1): v = (newest - oldest) / 5 of the ring buffer in mb/t, |v| capped at 280 (sprint):',
    '# #mbVx #mbVz = v, #mbV = |v|; the old rlk_mb_lock marker dies and a new one (rlk_room rlk_mb_aux rlk_mb_lock) stands at',
    '# the player + v x lead, y = the arena centre, pulled inside walk - 0.7 (ar/clampw). A module that keeps the marker',
    '# removes rlk_mb_lock from it (the next lockv kills a tagged one).',
    'execute unless function rlk:mboss/mv/plpos run return fail',
    'scoreboard players operation #lx mb = #mbPX mb',
    'scoreboard players operation #lz mb = #mbPZ mb',
    'execute unless data storage rlk:mboss lv[5] run function rlk:mboss/mv/lv_fill',
    'execute store result score #mbVx mb run data get storage rlk:mboss lv[5].x',
    'execute store result score #t mb run data get storage rlk:mboss lv[0].x',
    'scoreboard players operation #mbVx mb -= #t mb',
    'scoreboard players set #t mb 5',
    'scoreboard players operation #mbVx mb /= #t mb',
    'execute store result score #mbVz mb run data get storage rlk:mboss lv[5].z',
    'execute store result score #t mb run data get storage rlk:mboss lv[0].z',
    'scoreboard players operation #mbVz mb -= #t mb',
    'scoreboard players set #t mb 5',
    'scoreboard players operation #mbVz mb /= #t mb',
    '# |v| (integer Newton square root; a teleport-sized jump is clamped before squaring)',
    'execute if score #mbVx mb matches 20001.. run scoreboard players set #mbVx mb 20000',
    'execute if score #mbVx mb matches ..-20001 run scoreboard players set #mbVx mb -20000',
    'execute if score #mbVz mb matches 20001.. run scoreboard players set #mbVz mb 20000',
    'execute if score #mbVz mb matches ..-20001 run scoreboard players set #mbVz mb -20000',
    'scoreboard players operation #n mb = #mbVx mb', 'scoreboard players operation #n mb *= #mbVx mb',
    'scoreboard players operation #t mb = #mbVz mb', 'scoreboard players operation #t mb *= #mbVz mb',
    'scoreboard players operation #n mb += #t mb',
    'scoreboard players set #mbV mb 0',
    'execute if score #n mb matches 1.. run function rlk:mboss/mv/lv_sqrt',
    'execute if score #mbV mb matches 281.. run function rlk:mboss/mv/lv_cap',
    '# lock point = the player + v x lead (milliblocks), y = the arena centre',
    '$scoreboard players set #t mb $(lead)',
    'scoreboard players operation #lx2 mb = #mbVx mb', 'scoreboard players operation #lx2 mb *= #t mb',
    'scoreboard players operation #lx2 mb += #lx mb',
    'scoreboard players operation #lz2 mb = #mbVz mb', 'scoreboard players operation #lz2 mb *= #t mb',
    'scoreboard players operation #lz2 mb += #lz mb',
    'kill @e[type=minecraft:marker,tag=rlk_mb_lock]',
    'execute at @e[tag=rlk_mb_arena,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_mb_lock","rlk_mb_locknew"]}',
    'execute store result entity @e[type=minecraft:marker,tag=rlk_mb_locknew,limit=1] Pos[0] double 0.001 run scoreboard players get #lx2 mb',
    'execute store result entity @e[type=minecraft:marker,tag=rlk_mb_locknew,limit=1] Pos[2] double 0.001 run scoreboard players get #lz2 mb',
    'execute as @e[type=minecraft:marker,tag=rlk_mb_locknew,limit=1] run function rlk:mboss/ar/clampw',
    'tag @e[type=minecraft:marker,tag=rlk_mb_locknew] remove rlk_mb_locknew',
    'return 1']))
w('mv/lv_sqrt', '\n'.join(['# #mbV = isqrt(#n) (#n >= 1), 12 Newton steps from 1000.', 'scoreboard players set #mbV mb 1000'] + isq))
w('mv/lv_cap', '''
# |v| > 280 mb/t: v x 280 / |v|.
scoreboard players operation #mbVx mb *= #c280 mb
scoreboard players operation #mbVx mb /= #mbV mb
scoreboard players operation #mbVz mb *= #c280 mb
scoreboard players operation #mbVz mb /= #mbV mb
scoreboard players set #mbV mb 280
''')
w('mv/plpos', '''
# (anywhere; cm.md 13.2, CM-REVIEW PERF-4) #mbPX / #mbPZ mb = the player's body x / z in milliblocks, read from the body
# (a player: every entity NBT read saves the whole player) once per game tick, in one read (Pos -> rlk:mboss plp); later
# calls in the same tick reuse it. Fails when there is no body. A chapter-runtime teleport of the player in the tick
# (push/capsule, the chapter arena's tp_in) sets #mbPlG -1, so the next call reads again.
execute store result score #plG mb run time query gametime
execute if score #plG mb = #mbPlG mb run return 1
execute unless entity @e[tag=rlk_body,limit=1] run return fail
data modify storage rlk:mboss plp set from entity @e[tag=rlk_body,limit=1] Pos
execute store result score #mbPX mb run data get storage rlk:mboss plp[0] 1000
execute store result score #mbPZ mb run data get storage rlk:mboss plp[2] 1000
scoreboard players operation #mbPlG mb = #plG mb
return 1
''')
w('mv/local', '''
# As the anchor (the body; cm.md 13.2): #mbLf / #mbLs mb = the player's body in the anchor frame, milliblocks (f forward
# along the anchor yaw, s = the anchor's left), the hz/hit projection on an exact forward axis (no trigonometry).
scoreboard players set #mbLf mb 0
scoreboard players set #mbLs mb 0
execute unless function rlk:mboss/mv/plpos run return fail
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_lcax"]}
execute store result score #ox mb run data get entity @s Pos[0] 1000
execute store result score #oz mb run data get entity @s Pos[2] 1000
execute store result score #fx mb run data get entity @e[type=minecraft:marker,tag=rlk_mb_lcax,limit=1] Pos[0] 1000
execute store result score #fz mb run data get entity @e[type=minecraft:marker,tag=rlk_mb_lcax,limit=1] Pos[2] 1000
kill @e[type=minecraft:marker,tag=rlk_mb_lcax]
scoreboard players operation #fx mb -= #ox mb
scoreboard players operation #fz mb -= #oz mb
scoreboard players operation #dx mb = #mbPX mb
scoreboard players operation #dz mb = #mbPZ mb
scoreboard players operation #dx mb -= #ox mb
scoreboard players operation #dz mb -= #oz mb
scoreboard players operation #mbLf mb = #dx mb
scoreboard players operation #mbLf mb *= #fx mb
scoreboard players operation #t mb = #dz mb
scoreboard players operation #t mb *= #fz mb
scoreboard players operation #mbLf mb += #t mb
scoreboard players operation #mbLf mb /= #c1000 mb
scoreboard players operation #mbLs mb = #dx mb
scoreboard players operation #mbLs mb *= #fz mb
scoreboard players operation #t mb = #dz mb
scoreboard players operation #t mb *= #fx mb
scoreboard players operation #mbLs mb -= #t mb
scoreboard players operation #mbLs mb /= #c1000 mb
return 1
''')

# ---------------------------------------------------------------------------------------------
# F. Test aliases rlk:boss/test/<cmd>: each forwards its macro arguments to the engine's rlk:mboss/test/<cmd>, which stays
#    the one implementation. boss/test is reserved in the registry (fn roots).
BOSS_TEST_ALIASES = [('special', '{id:"$(id)"}'), ('pattern', '{id:$(id)}'), ('lock', '{id:$(id)}'), ('kill', ''),
                     ('abort', ''), ('stop', '')]


# {id:"help"} of the test commands (README 명령 도움말, tools/help_lib.py): the ids come from the registry (enabled entries).
# Pattern / lock numbers belong to the module: its <fn root>/test/help (contract L.HELP_HOOKS), through mboss/d/test_help
# while a fight runs; with none running, every boss with a link to its own list.
w('test/help_pattern', [
    '# {id:"help"} of test/pattern and test/lock (also the rlk:boss/test aliases): the running boss\'s own numbers.',
    'execute if entity @e[tag=rlk_mb_body,limit=1] run return run function rlk:mboss/d/test_help',
    H.head('/function rlk:mboss/test/pattern {id:…}', '번호는 보스마다 다릅니다(진행 중인 보스 없음) · 보스를 누르면 그 번호 목록')]
  + [H.row(f'/function rlk:{L.fn_root(b)}/test/help', b['id'], b['name'] or f'n {b["n"]}') for b in SPECS])
out.write('mboss/d/test_help', '\n'.join(
    ['# GENERATED dispatcher: rlk:<fn root>/test/help of the running boss (#mbId mb = registry n; from test/help_pattern).']
    + [f'execute if score #mbId mb matches {b["n"]} run return run function rlk:{L.fn_root(b)}/test/help' for b in BOSSES]
    + [H.note('이 보스의 패턴 번호 목록이 없습니다.')]))

out_bt = L.Out(owned_dirs=['boss/test'])
for cmd, args in BOSS_TEST_ALIASES:
    out_bt.write(f'boss/test/{cmd}', [
        f'# /function rlk:boss/test/{cmd}{" " + args.replace("$(", "<").replace(")", ">") if args else ""}: the '
        f'alias of '
        f'rlk:mboss/test/{cmd} (same arguments).',
        f'{"$" if args else ""}function rlk:mboss/test/{cmd}{" " + args if args else ""}'])


w('push/capsule', '''
# @s = the body (the anchor), at it, rotated as it: mboss/world after body_tick while #mbPushOn 1 (a per-tick request of
# the module; cm.md 13.5). Capsules = rlk:mboss push[] {f0,f1,hw,px,top} in tenths in the anchor frame (f0 <= f <= f1,
# |s| < hw; an entry with px is active only while that proxy's current top <= top). A player inside is moved toward the
# nearest exit (side, front end, back end) whose end point is not inside a live disc / ring / line hazard, by at most
# 0.6 b this tick in 0.1-b player/knockback/check steps (no velocity, no FOV). Refused while dead, reviving, selecting,
# in the map view or dashing.
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0
execute if entity @a[tag=player,scores={dashMoveT=1..}] run return 0
execute unless data storage rlk:mboss push[0] run return 0
execute unless function rlk:mboss/mv/local run return 0
scoreboard players operation #pbx mb = #mbPX mb
scoreboard players operation #pbz mb = #mbPZ mb
scoreboard players set #puDone mb 0
data modify storage rlk:mboss pq set from storage rlk:mboss push
function rlk:mboss/push/cap_loop
execute if score #puDone mb matches 1 run scoreboard players set #mbPlG mb -1
''')
w('push/cap_loop', '''
execute if score #puDone mb matches 1 run return 0
execute unless data storage rlk:mboss pq[0] run return 0
function rlk:mboss/push/cap_one
data remove storage rlk:mboss pq[0]
function rlk:mboss/push/cap_loop
''')
w('push/cap_one', '''
# @s = the anchor: the capsule pq[0] (tenths -> mb); the player's anchor-frame position is #mbLf / #mbLs (mb).
execute store result score #pF0 mb run data get storage rlk:mboss pq[0].f0 100
execute store result score #pF1 mb run data get storage rlk:mboss pq[0].f1 100
execute store result score #pHW mb run data get storage rlk:mboss pq[0].hw 100
execute store result score #pTop mb run data get storage rlk:mboss pq[0].top
scoreboard players set #pAct mb 1
data modify storage rlk:mboss pc set from storage rlk:mboss pq[0]
execute unless data storage rlk:mboss pc{px:""} run function rlk:mboss/push/cap_top with storage rlk:mboss pc
execute if score #pAct mb matches 0 run return 0
execute if score #mbLf mb < #pF0 mb run return 0
execute if score #mbLf mb > #pF1 mb run return 0
scoreboard players operation #pAs mb = #mbLs mb
execute if score #pAs mb matches ..-1 run scoreboard players operation #pAs mb *= #cm1 mb
execute if score #pAs mb >= #pHW mb run return 0
# inside: the three exits (distance to the edge, mb) tried nearest first
scoreboard players operation #pdS mb = #pHW mb
scoreboard players operation #pdS mb -= #pAs mb
scoreboard players operation #pdF mb = #pF1 mb
scoreboard players operation #pdF mb -= #mbLf mb
scoreboard players operation #pdB mb = #mbLf mb
scoreboard players operation #pdB mb -= #pF0 mb
scoreboard players set #pU1 mb 0
scoreboard players set #pU2 mb 0
scoreboard players set #pU3 mb 0
scoreboard players set #pEx mb 0
function rlk:mboss/push/pick
execute if score #pEx mb matches 0 run function rlk:mboss/push/pick
execute if score #pEx mb matches 0 run function rlk:mboss/push/pick
execute if score #pEx mb matches 0 run return 0
scoreboard players set #puDone mb 1
function rlk:mboss/push/move
''')
w('push/cap_top', '''
# (macro px) a capsule bound to a proxy is active only while that proxy's current column top <= top (tenths).
$execute store result score #t mb run data get storage rlk:mboss px.top.$(px) 10
execute if score #t mb > #pTop mb run scoreboard players set #pAct mb 0
''')
w('push/pick', '''
# The nearest exit not tried yet (#pU1 side, #pU2 front end, #pU3 back end); #pEx = 1 left 2 right 3 front 4 back when
# its end point (the edge + 0.3 b) is clear of live disc / ring / line hazards.
scoreboard players set #pBest mb 0
scoreboard players set #pBd mb 2147483647
execute if score #pU1 mb matches 0 if score #pdS mb < #pBd mb run scoreboard players set #pBest mb 1
execute if score #pBest mb matches 1 run scoreboard players operation #pBd mb = #pdS mb
execute if score #pU2 mb matches 0 if score #pdF mb < #pBd mb run scoreboard players set #pBest mb 2
execute if score #pBest mb matches 2 run scoreboard players operation #pBd mb = #pdF mb
execute if score #pU3 mb matches 0 if score #pdB mb < #pBd mb run scoreboard players set #pBest mb 3
execute if score #pBest mb matches 3 run scoreboard players operation #pBd mb = #pdB mb
execute if score #pBest mb matches 0 run return 0
execute if score #pBest mb matches 1 run scoreboard players set #pU1 mb 1
execute if score #pBest mb matches 2 run scoreboard players set #pU2 mb 1
execute if score #pBest mb matches 3 run scoreboard players set #pU3 mb 1
# unit direction x1000 in the world (#fx #fz = the anchor forward from mv/local; left = (fz, -fx))
execute if score #pBest mb matches 1 if score #mbLs mb matches 0.. run function rlk:mboss/push/dir_left
execute if score #pBest mb matches 1 if score #mbLs mb matches ..-1 run function rlk:mboss/push/dir_right
execute if score #pBest mb matches 2 run function rlk:mboss/push/dir_front
execute if score #pBest mb matches 3 run function rlk:mboss/push/dir_back
scoreboard players operation #pDist mb = #pBd mb
scoreboard players add #pDist mb 300
scoreboard players operation #peX mb = #pux mb
scoreboard players operation #peX mb *= #pDist mb
scoreboard players operation #peX mb /= #c1000 mb
scoreboard players operation #peX mb += #pbx mb
scoreboard players operation #peZ mb = #puz mb
scoreboard players operation #peZ mb *= #pDist mb
scoreboard players operation #peZ mb /= #c1000 mb
scoreboard players operation #peZ mb += #pbz mb
function rlk:mboss/push/end_ok
execute if score #pOK mb matches 1 run scoreboard players operation #pEx mb = #pDir mb
''')
for nm, d, ux, uz in (('left', 1, '#fz', '#fx'), ('right', 2, '#fz', '#fx'), ('front', 3, '#fx', '#fz'), ('back', 4, '#fx', '#fz')):
    sx = {'left': '', 'right': ' *= #cm1 mb', 'front': '', 'back': ' *= #cm1 mb'}[nm]
    sz = {'left': ' *= #cm1 mb', 'right': '', 'front': '', 'back': ' *= #cm1 mb'}[nm]
    lines = [f'scoreboard players set #pDir mb {d}', f'scoreboard players operation #pux mb = {ux} mb', f'scoreboard players operation #puz mb = {uz} mb']
    if sx:
        lines.append('scoreboard players operation #pux mb' + sx)
    if sz:
        lines.append('scoreboard players operation #puz mb' + sz)
    w(f'push/dir_{nm}', '\n'.join([f'# exit {nm}: the unit direction x1000 of the anchor frame in the world.'] + lines))
w('push/end_ok', '''
# #peX / #peZ mb = a proposed end point (the player's y): #pOK 1 unless it lies inside a live disc / ring (kind 1-2) or
# line (kind 4) hazard (their own bounds with the body pad).
scoreboard players set #pOK mb 1
execute as @e[type=minecraft:marker,tag=rlk_mb_hz,scores={mbHzK=1..2}] run function rlk:mboss/push/end_disc
execute as @e[type=minecraft:marker,tag=rlk_mb_hz,scores={mbHzK=4}] run function rlk:mboss/push/end_line
''')
w('push/end_disc', '''
execute if score #pOK mb matches 0 run return 0
execute store result score #t mb run data get entity @s Pos[0] 1000
scoreboard players operation #qx mb = #peX mb
scoreboard players operation #qx mb -= #t mb
execute store result score #t mb run data get entity @s Pos[2] 1000
scoreboard players operation #qz mb = #peZ mb
scoreboard players operation #qz mb -= #t mb
execute unless score #qx mb matches -32000..32000 run return 0
execute unless score #qz mb matches -32000..32000 run return 0
scoreboard players operation #q2 mb = #qx mb
scoreboard players operation #q2 mb *= #qx mb
scoreboard players operation #t mb = #qz mb
scoreboard players operation #t mb *= #qz mb
scoreboard players operation #q2 mb += #t mb
execute if score #q2 mb <= @s mbHzRR if score #q2 mb >= @s mbHzRI run scoreboard players set #pOK mb 0
''')
w('push/end_line', '''
execute if score #pOK mb matches 0 run return 0
execute store result score #t mb run data get entity @s Pos[0] 1000
scoreboard players operation #qx mb = #peX mb
scoreboard players operation #qx mb -= #t mb
execute store result score #t mb run data get entity @s Pos[2] 1000
scoreboard players operation #qz mb = #peZ mb
scoreboard players operation #qz mb -= #t mb
execute unless score #qx mb matches -48000..48000 run return 0
execute unless score #qz mb matches -48000..48000 run return 0
scoreboard players operation #q2 mb = #qx mb
scoreboard players operation #q2 mb *= @s mbHzFX
scoreboard players operation #t mb = #qz mb
scoreboard players operation #t mb *= @s mbHzFZ
scoreboard players operation #q2 mb += #t mb
scoreboard players operation #q2 mb /= #c1000 mb
execute if score #q2 mb < @s mbHzLo run return 0
execute if score #q2 mb > @s mbHzHi run return 0
scoreboard players operation #qs mb = #qx mb
scoreboard players operation #qs mb *= @s mbHzFZ
scoreboard players operation #t mb = #qz mb
scoreboard players operation #t mb *= @s mbHzFX
scoreboard players operation #qs mb -= #t mb
scoreboard players operation #qs mb /= #c1000 mb
execute if score #qs mb matches ..-1 run scoreboard players operation #qs mb *= #cm1 mb
execute if score #qs mb <= @s mbHzHW run scoreboard players set #pOK mb 0
''')
w('push/move', '\n'.join(
    ['# @s = the anchor: up to 6 steps of 0.1 b toward exit #pEx (collision-checked like knockback); the distance needed is',
     '# the edge distance #pBd + 0.1 b.',
     'scoreboard players operation #pN mb = #pBd mb',
     'scoreboard players add #pN mb 199',
     'scoreboard players operation #pN mb /= #c100 mb',
     'execute if score #pN mb matches 7.. run scoreboard players set #pN mb 6',
     '# The walker (player/shift/on) takes the steps, the body is written once: a /tp per step piles up on the client.',
     'function rlk:player/shift/on']
    + [f'execute if score #pEx mb matches {d} run function rlk:mboss/push/step_{nm}' for d, nm in ((1, 'left'), (2, 'right'), (3, 'front'), (4, 'back'))]
    + ['function rlk:player/shift/off']))
for nm, off in (('left', '^0.1 ^ ^'), ('right', '^-0.1 ^ ^'), ('front', '^ ^ ^0.1'), ('back', '^ ^ ^-0.1')):
    w(f'push/step_{nm}', f'''
# @s = the anchor: one 0.1-b step of the body's walker (push/move) toward the {nm} exit, while #pN steps are left.
execute unless score #pN mb matches 1.. run return 0
scoreboard players remove #pN mb 1
scoreboard players set #pkbBlocked tmp 0
execute at 524c4b50-4d52-4947-8000-000000000030 rotated as @s rotated ~ 0 positioned {off} run function rlk:player/knockback/check
execute if score #pkbBlocked tmp matches 1 run return 0
execute at 524c4b50-4d52-4947-8000-000000000030 rotated as @s rotated ~ 0 positioned {off} run tp 524c4b50-4d52-4947-8000-000000000030 ~ ~ ~
function rlk:mboss/push/step_{nm}
''')
pisq = []
for _ in range(14):
    pisq += ['scoreboard players operation #t mb = #n mb', 'scoreboard players operation #t mb /= #pd mb',
             'scoreboard players operation #pd mb += #t mb', 'scoreboard players operation #pd mb /= #c2 mb',
             'execute if score #pd mb matches ..0 run scoreboard players set #pd mb 1']
w('push/sqrt', '\n'.join(['# #pd = isqrt(#n) (#n >= 1).', 'scoreboard players set #pd mb 10000'] + pisq))
w('push/ring', '''
# {r,to,kb} (as anything, at the centre; cm.md 13.5 / N18): a push-only ring. A player whose body is within r (tenths,
# horizontal) is moved radially outward to the distance to (tenths, to >= r) on its bearing over kb ticks (1..10; the
# collision-checked pull glide, no facing turn); a player at the centre goes toward the arena start. Skipped when the
# landing point is inside a live disc / ring / line hazard. No damage, no hit event, not dodgeable. r <= 320 and to <= 600
# (larger values are clamped: the squared distances stay inside int32, every offset beyond 32 b is outside the ring).
$scoreboard players set #prR mb $(r)
$scoreboard players set #prTo mb $(to)
$scoreboard players set #prKb mb $(kb)
execute unless entity @e[tag=rlk_body,limit=1] run return 0
execute if score #prR mb matches 321.. run scoreboard players set #prR mb 320
execute if score #prTo mb matches 601.. run scoreboard players set #prTo mb 600
execute if score #prTo mb < #prR mb run scoreboard players operation #prTo mb = #prR mb
execute if score #prKb mb matches ..0 run scoreboard players set #prKb mb 1
execute if score #prKb mb matches 11.. run scoreboard players set #prKb mb 10
summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_prc"]}
execute store result score #qcx mb run data get entity @e[type=minecraft:marker,tag=rlk_mb_prc,limit=1] Pos[0] 1000
execute store result score #qcz mb run data get entity @e[type=minecraft:marker,tag=rlk_mb_prc,limit=1] Pos[2] 1000
kill @e[type=minecraft:marker,tag=rlk_mb_prc]
execute unless function rlk:mboss/mv/plpos run return 0
scoreboard players operation #pbx mb = #mbPX mb
scoreboard players operation #pbz mb = #mbPZ mb
scoreboard players operation #qx mb = #pbx mb
scoreboard players operation #qx mb -= #qcx mb
scoreboard players operation #qz mb = #pbz mb
scoreboard players operation #qz mb -= #qcz mb
execute unless score #qx mb matches -32000..32000 run return 0
execute unless score #qz mb matches -32000..32000 run return 0
scoreboard players operation #n mb = #qx mb
scoreboard players operation #n mb *= #qx mb
scoreboard players operation #t mb = #qz mb
scoreboard players operation #t mb *= #qz mb
scoreboard players operation #n mb += #t mb
scoreboard players operation #t mb = #prR mb
scoreboard players operation #t mb *= #c100 mb
scoreboard players operation #t mb *= #t mb
execute if score #n mb > #t mb run return 0
scoreboard players set #pd mb 0
execute if score #n mb matches 1.. run function rlk:mboss/push/sqrt
execute if score #pd mb matches ..49 run function rlk:mboss/push/ring_start
execute if score #pd mb matches ..49 run return 0
function rlk:mboss/push/ring_land
''')
w('push/ring_start', '''
# A player at the centre: the bearing toward the arena arrival spot (cur.start) instead. Only the bearing counts
# (ring_land divides by the length), so the offset is taken in units of 4 mb: up to 128 b on x / z without overflow.
execute store result score #qx mb run data get storage rlk:mboss cur.start.x 1000
execute store result score #qz mb run data get storage rlk:mboss cur.start.z 1000
scoreboard players operation #qx mb -= #qcx mb
scoreboard players operation #qz mb -= #qcz mb
scoreboard players set #t mb 4
scoreboard players operation #qx mb /= #t mb
scoreboard players operation #qz mb /= #t mb
execute unless score #qx mb matches -32000..32000 run return 0
execute unless score #qz mb matches -32000..32000 run return 0
scoreboard players operation #n mb = #qx mb
scoreboard players operation #n mb *= #qx mb
scoreboard players operation #t mb = #qz mb
scoreboard players operation #t mb *= #qz mb
scoreboard players operation #n mb += #t mb
execute if score #n mb matches ..0 run return 0
function rlk:mboss/push/sqrt
function rlk:mboss/push/ring_land
''')
w('push/ring_land', '''
# The landing point = centre + (#qx, #qz) / #pd x to (mb); then the glide unless it lands inside a live hazard.
scoreboard players operation #t mb = #prTo mb
scoreboard players operation #t mb *= #c100 mb
scoreboard players operation #peX mb = #qx mb
scoreboard players operation #peX mb *= #t mb
scoreboard players operation #peX mb /= #pd mb
scoreboard players operation #peX mb += #qcx mb
scoreboard players operation #peZ mb = #qz mb
scoreboard players operation #peZ mb *= #t mb
scoreboard players operation #peZ mb /= #pd mb
scoreboard players operation #peZ mb += #qcz mb
function rlk:mboss/push/end_ok
execute if score #pOK mb matches 0 run return 0
execute at @e[tag=rlk_body,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_prl"]}
execute store result entity @e[type=minecraft:marker,tag=rlk_mb_prl,limit=1] Pos[0] double 0.001 run scoreboard players get #peX mb
execute store result entity @e[type=minecraft:marker,tag=rlk_mb_prl,limit=1] Pos[2] double 0.001 run scoreboard players get #peZ mb
execute store result storage rlk:mboss a.t int 1 run scoreboard players get #prKb mb
scoreboard players set #pullFace mb 0
execute at @e[type=minecraft:marker,tag=rlk_mb_prl,limit=1] run function rlk:mboss/push/ring_go with storage rlk:mboss a
kill @e[type=minecraft:marker,tag=rlk_mb_prl]
''')
w('push/ring_go', '''
# (macro t) at the landing point: the undodgeable, collision-checked glide (mboss/pull/start) without the facing turn.
$function rlk:mboss/pull/start {t:$(t)}
''')

# =============================================================================================
# G. Special bosses: the only kind of fight in this pack. F:mboss/sp/start {id} starts one at once (the flow, or the test
#    F:mboss/test/special = F:boss/test/special; refused until the map is built: #fieldBuilt field 1, rlk:field/build/*):
#    the special's own arena is forceloaded and ensured (a sliced build job
#    when it is not built yet; sp/wait retries every 10 t), then start_go puts the player at the arrival spot (cur.start)
#    and the module takes over (fought in chapter mode: #mbMode 1, #mbKind 2). The end: the body is gone while #mbOn 1
#    (mboss/main) or the start is given up (start_cancel) -> sp/won: killed -> the clear title (registry winWord), the
#    module's reward hook (registry rwHook), then F:flow/on_clear; cancelled -> no hook. The player is never moved at the
#    end. Nothing here writes to the chat or the screen but that title and the test commands.
w('sp/start', '''
# {id} (any executor; a player tagged player must exist): start the special fight <id>. Refused while a fight runs or a
# start waits for its arena, and while the map (rlk:field/build/*, the valley and this arena) is being built: the flow
# keeps the player in its hold cage then, and a fight would pull the player away from it. cur = sbyid.<id>; the arena of
# the entry is forceloaded (ar/fl_on), then sp/try.
# #spOk mb 1 when the start was accepted (the fight may still be waiting for its arena), else 0. A refusal says nothing
# (the flow goes back to the entrance: flow/arena/enter; the test command tells why: test/refused).
scoreboard players set #spOk mb 0
execute unless entity @a[tag=player,limit=1] run return 0
execute if score #mbOn mb matches 1 run return 0
execute if score #spWait mb matches 1 run return 0
execute unless score #fieldBuilt field matches 1 run return 0
$execute unless data storage rlk:mboss sbyid.$(id) run return 0
data remove storage rlk:mboss cur
$data modify storage rlk:mboss cur set from storage rlk:mboss sbyid.$(id)
scoreboard players set #spOn mb 1
scoreboard players set #spOk mb 1
scoreboard players set #spWaitN mb 0
scoreboard players set #mbFail mb 0
scoreboard players set #mbLd mb 0
execute store result score #mbAr mb run data get storage rlk:mboss cur.ar
execute in minecraft:overworld run function rlk:mboss/ar/fl_on
function rlk:mboss/sp/try
''')
w('sp/try', '''
# One start attempt (sp/start, then sp/retry every 10 t while #spWait 1). The player must be alive (else wait) and the
# arena built and loaded (ar/ensure 1; else sp/wait). Then sp/go.
execute unless data storage rlk:mboss cur run return run function rlk:mboss/start_cancel
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return run function rlk:mboss/sp/wait_arm
execute in minecraft:overworld unless function rlk:mboss/ar/ensure run return run function rlk:mboss/sp/wait
function rlk:mboss/start_go
''')
w('sp/wait', '''
# The arena is not ready yet. While an arena job runs (#mbArBuild >= 1) the start waits; 7 misses in a row with no job
# (#mbLd) or 1200 retries in all (#spWaitN, 10 min) give up (start_cancel).
scoreboard players add #spWaitN mb 1
execute if score #spWaitN mb matches 1200.. run return run function rlk:mboss/start_cancel
execute if score #mbArBuild mb matches 1.. run scoreboard players set #mbLd mb 0
execute if score #mbArBuild mb matches 1.. run return run function rlk:mboss/sp/wait_arm
scoreboard players add #mbLd mb 1
execute if score #mbLd mb matches ..6 run return run function rlk:mboss/sp/wait_arm
function rlk:mboss/start_cancel
''')
w('sp/wait_arm', '''
# Try again in 10 t (sp/retry). #spWait 1 = a start is pending (mboss/cleanup clears it: the retry then does nothing).
scoreboard players set #spWait mb 1
schedule function rlk:mboss/sp/retry 10t replace
''')
w('sp/retry', '''
# 10 t after sp/wait_arm (scheduled: no executor).
execute unless score #spWait mb matches 1 run return 0
scoreboard players set #spWait mb 0
function rlk:mboss/sp/try
''')
w('sp/won', '\n'.join([
    '# The fight is over (mboss/main: the body is gone while #mbOn 1; start_cancel). The fight ends where the player stands,',
    '# the arena forceload goes. Killed (#mbKilled 1): sp/won_kill (returns 1); else sp/won_cancel (returns 0).',
    'function rlk:mboss/cleanup_fight']
    + [f'execute if score #mbAr mb matches {a["n"]} in minecraft:overworld run function rlk:mboss/arena/{aid}/sweep {{y0:{a["sweep"]["y0"]},y1:{a["sweep"]["y1"]}}}'
       for aid, a in ARENAS if aid != 'plaza' and 'sweep' in a]
    + ['execute in minecraft:overworld run function rlk:mboss/ar/fl_off',
       'scoreboard players set #spOn mb 0',
       'execute if score #mbKilled mb matches 1 run return run function rlk:mboss/sp/won_kill',
       'function rlk:mboss/sp/won_cancel',
       'return 0']))
w('sp/won_kill', '''
# The special was killed: the clear title and the module's reward hook, if any (sp/reward), the test line, forget, then the
# flow's clear hook F:flow/on_clear (the ending is over: it ran in the death sequence). Returns 1.
function rlk:mboss/sp/reward
execute if score #mbTest mb matches 1 if data storage rlk:mboss cur run function rlk:mboss/test/won with storage rlk:mboss cur
function rlk:mboss/forget
scoreboard players set #mbTest mb 0
function rlk:flow/on_clear
return 1
''')
# hr FN-b: one literal line per enabled special whose entry sets an optional hook flag (mboss_lib.SPECIAL_OPT_HOOKS)
SP_OPT_LINES = [L.special_hook_line(b, f) for b in SPECS for f in L.SPECIAL_OPT_HOOKS if b.get(f)]
# hr FN-a: the clear title is written only while an enabled special has a winWord (a record carries the field only then)
WIN_TITLE = ('execute if data storage rlk:mboss cur.winWord run function rlk:mboss/sp/win_title\n'
             if any(b.get('winWord') for b in SPECS) else '')
if WIN_TITLE:
    w('sp/win_title', '''
# The clear title "<name> <cur.winWord>" (hr FN-a: the entry's own word; the name is cur.title, empty = the word alone).
title @a[tag=player] times 8 50 14
title @a[tag=player] subtitle ""
title @a[tag=player] title [{nbt:"cur.title",storage:"rlk:mboss",interpret:true},{text:" "},{nbt:"cur.winWord",storage:"rlk:mboss",interpret:true,color:"#FFE08A",bold:true}]
scoreboard players set @a[tag=player] vBig 72
scoreboard players set @a[tag=player] ttlT 72
''')
w('sp/reward', '''
# The clear title of an entry with a winWord (sp/win_title, hr FN-a; 홍련's is empty: no title), then the reward hook of
# an entry with rwHook (hr FN-b: one literal line per such enabled special, run as the player). No level, no item, no
# gold in this pack; 홍련's entry sets no rwHook (her reward coda is cut: the flow's clear hook follows, flow/on_clear).
''' + WIN_TITLE + '''# hr FN-b: per-special reward hooks (registry rwHook)
''' + ''.join(line + '\n' for line in SP_OPT_LINES))
w('sp/won_cancel', '''
# The fight was cancelled (no kill: /kill, a failed spawn, a reload that lost the body, test/abort, the arena never got
# ready): no hook.
execute if score #mbTest mb matches 1 if data storage rlk:mboss cur run function rlk:mboss/test/won with storage rlk:mboss cur
function rlk:mboss/forget
scoreboard players set #mbTest mb 0
''')
w('sp/forget', '''
# From mboss/cleanup: no special fight pending, no start waiting for its arena (a scheduled sp/retry then does nothing).
scoreboard players set #spOn mb 0
scoreboard players set #spWait mb 0
scoreboard players set #spWaitN mb 0
''')

# ---------------------------------------------------------------------------------------------
# Test commands: special (+ the {id:"help"} list), the end line of a test fight.
w('test/special', '\n'.join(
    ['# /function rlk:mboss/test/special {id:"scarlet"} (= rlk:boss/test/special): start the special fight <id> now as a test',
     '# (#mbTest 1: the end line test/won; test/stop ends it without hooks). {id:"help"}: the special ids (test/help_special).']
    + H.check_lines('id', 'mboss/test/help_special')
    + ['$function rlk:mboss/sp/start {id:"$(id)"}',
       '# sp/start accepted it (#spOk 1): the fight (or its wait for the arena) is a test; refused: the reason in the chat',
       'execute if score #spOk mb matches 1 run return run scoreboard players set #mbTest mb 1',
       '$function rlk:mboss/test/refused {id:"$(id)"}']))
w('test/refused', TT.join(['''
# (macro id) Why sp/start refused a test start (its checks, in its order).
execute unless entity @a[tag=player,limit=1] run return run tellraw @a ''', gray('player 태그를 가진 플레이어가 없습니다.') + ''']
execute if score #mbOn mb matches 1 run return run tellraw @a[tag=player] ''', gray('이미 보스 전투가 진행 중입니다.') + ''']
execute if score #spWait mb matches 1 run return run tellraw @a[tag=player] ''', gray('보스 전투를 준비하는 중입니다.') + ''']
execute unless score #fieldBuilt field matches 1 run return run tellraw @a[tag=player] ''', gray('맵을 짓는 중입니다. 다 지어진 뒤에 다시 시작하세요.') + ''']
$execute unless data storage rlk:mboss sbyid.$(id) run return run tellraw @a[tag=player] ''', gray('그런 보스가 없습니다: $(id)') + ''']
''']))
w('test/won', TT.join(['''
# (macro: cur) The end line of a test fight (sp/won_kill, sp/won_cancel; cur still exists): killed or cancelled.
$execute if score #mbKilled mb matches 1 run tellraw @a[tag=player] ''', gray('$(id) 처치. 다시: ') + ',' + link('/function rlk:boss/test/special {id:"$(id)"}') + ''']
$execute unless score #mbKilled mb matches 1 run tellraw @a[tag=player] ''', gray('$(id) 전투 취소. 다시: ') + ',' + link('/function rlk:boss/test/special {id:"$(id)"}') + ''']
''']))


def _sp_rows(cmd):
    rows = [H.row(cmd(b), b['id'], ' · '.join(x for x in (b['name'], b['sub']) if x) or f'n {b["n"]}') for b in SPECS]
    return rows or [H.note('켜진 특수 보스가 없습니다.')]


w('test/help_special', [H.head('/function rlk:mboss/test/special {id:…}', '특수 보스 id (= rlk:boss/test/special)')]
  + _sp_rows(lambda b: f'/function rlk:mboss/test/special {{id:"{b["id"]}"}}'))

# Stale top-level framework files: every F:mboss/*.mcfunction belongs to this generator
# (modules live in F:mboss/<id>/, the arena in F:mboss/arena/).
for p in sorted(L.MB.glob('*.mcfunction')):
    if p.stem not in CORE_TOP:
        p.unlink()
removed = out.clean() + out_bt.clean()
print(f'mboss core: {len(out.written)} functions + {len(out_bt.written)} boss/test aliases, '
      f'{len(SPECS)} special bosses ({", ".join(b["id"] for b in SPECS) or "none"}), {len(ARENAS)} arenas, {removed} stale removed.')
