#!/usr/bin/env python3
"""Boss framework generator (the 홍련 pack: special bosses only; cut down from roguelike/'s mid-boss framework).

    python3 tools/build_mboss_core.py

Reads tools/mboss_registry.json and writes the generic runtime F:mboss/** (F = data/rlk/function):
registry, start / won / cleanup, teleports, world tick and pause, bars, the cutscene camera, music,
the generated numeric dispatchers F:mboss/d/<hook>, and the libraries the boss modules use
(hz = ground hazards, pull, push, mv = movement/leash, true damage), plus the test commands F:mboss/test/*.

It owns every file under F:mboss/ EXCEPT F:mboss/arena/ (tools/build_mboss_arena.py) and the
per-boss module directories (one generator per boss), plus the test aliases F:boss/test/*. Stale files inside its own
directories are deleted on every run. Hand-written engine hooks (combat/apply, player/*, tick, load, uninstall, ...) call
into these functions; see README.md.

What roguelike/ had and this pack does not: the mid-boss roll / gate / item boxes, the chapter-boss routing, the hit proxies,
the room rift, every room / run / lobby / level / item / gold hook, and what only its other bosses used: projectile props,
helper objects with their own HP, typed lines, low gravity, the framework's own drawing of a hazard (a module draws its own
warning), the re-arming / masked / per-mille / ring hazards, the body push and the default arena. A fight starts with
F:mboss/sp/start {id} (the flow, or the test F:boss/test/special {id}); it ends by itself when the body is gone
(F:mboss/main -> F:mboss/sp/won): killed -> the module's reward hook, then F:flow/on_clear; cancelled -> no hook. The
player's death is handled by player/hook_respawn (F:mboss/cleanup, then F:flow/on_death).

Units at the runtime boundary: distances in tenths of a block (r:50 = 5 blocks), times in ticks,
damage as a percentage of the boss's base hit (dmg:160 = 1.6 x registry atk). The #elem / el options of roguelike/ are
kept as plain numbers (0 = physical, the only kind of hit this pack has), with no element system behind them.
"""
import json
import math
import help_lib as H
import mboss_lib as L

REG = L.load_registry()
# Every enabled entry (hook dispatchers); all of them are special bosses (kind special: sbyid, F:mboss/sp).
BOSSES = L.enabled_bosses(REG)
SPECS = L.special_bosses(REG)
ARENAS = L.arenas(REG)                      # [(aid, arena)] by n
NP_LEAD = L.NP_LEAD                         # the least wind-up for the framework's own warning glint (hz/np_auto)
TOK = {
    # FN-cam: the hold tag of a player locked on a camera, the two cameras, the boss body
    '@CAMH@': L.CAM_HOLD_TAG, '@CAM1@': L.cam_sel(1), '@CAM2@': L.cam_sel(2),
    '@BODY@': '@e[type=minecraft:husk,tag=rlk_mb_body,limit=1]',
}
# mboss/{pj,aux,line,box,px} hold nothing any more: they stay owned so that files of an older version are deleted.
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
# module AI and pattern clocks, the rig, mv / hz / pull, bars - and it resumes where it stopped, later.
# Everything the core contributes is here plus three one-line hooks marked "VP beat":
#   mboss/main      first lines (BEAT_HOLD): a held tick returns before the per-tick request (#mbCam) is cleared, so a
#                   cutscene lock survives the hold exactly as it was. Two things run in it: the clock of the music, and in
#                   라이덴's clock the leash that keeps the player in the ring. (One command per boss tick. A condition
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
BEAT_HOLD = ('# VP beat: a held tick of the perfect parry / dodge beat (player/def/beat/clock) - nothing below runs, the request stays.\n'
             '# Only the clock of the music goes on: the sound does not stop, and the track would begin again too late\n'
             'execute if score #btHold cb matches 1 if score #mbMusPh mb matches 1.. run function rlk:mboss/music/tick\n'
             '# The player can walk while the world stands: in the ring of the clock (raiden, marker rlk_rd_ring; as in player/dodge/ring) he is kept near its middle in these ticks, too\n'
             'execute if score #btHold cb matches 1 if entity @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] run function rlk:boss/raiden/clock/stay\n'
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
BEAT_ROCK_DEFAULT = {'scarlet'}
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
    'mbHzK', 'mbHzT', 'mbHzW', 'mbHzA', 'mbHzL', 'mbHzD', 'mbHzE', 'mbHzB', 'mbHzKD',
    'mbHzI', 'mbHzR', 'mbHzR0', 'mbHzC', 'mbHzAng', 'mbHzRR', 'mbHzRI', 'mbHzLo',
    'mbHzHi', 'mbHzHW', 'mbHzFX', 'mbHzFZ', 'mbHzY0', 'mbHzY1', 'mbHzHit',
    # hazard volley group (one hit per group)
    'mbHzG',
    # hazard options: no dodge, no parry (player/def/judge)
    'mbHzND', 'mbHzNP',
    # pull
    'mbPlT', 'mbPlF',
    # movement
    'mbMvT', 'mbMvN', 'mbMvH', 'mbMvX0', 'mbMvY0', 'mbMvZ0', 'mbMvX1', 'mbMvY1', 'mbMvZ1',
    # 플레이어를 넘어뜨리는 세기(0 보통, 1 강함, 2 강력함): 판정이 들고 있다가 맞는 틱에 player/hit_in 으로 넘긴다(#hitStr sk)
    'mbHzStr',
]
OBJECTIVES = ['mb'] + PER_ENTITY
# 12-23d 까지의 판이 만들던 점수판(없앤 투사체 · 다시 켜지는 위험 지대 따위의 것). 만들지는 않고, 예전 세계에 남은 것을 uninstall 이 지운다
OLD_OBJECTIVES = ['mbHzS', 'mbHzV', 'mbHzCol', 'mbHzRA', 'mbHzRT', 'mbHzNR', 'mbHzSG', 'mbHzPm', 'mbHzPmL',
                  'mbPjV', 'mbPjT', 'mbPjL', 'mbPjD', 'mbPjE', 'mbPjB', 'mbPjR', 'mbPjHit', 'mbPjRet', 'mbPjW', 'mbPjK',
                  'mbPjG', 'mbPjND', 'mbPjNR', 'mbPjNP', 'mbS', 'mbId', 'mbPart', 'mbBol',
                  'mres', 'mbMvK', 'mbT']

# =============================================================================================
# Registry
def snbt_entry(b):
    ar = L.arena_of(b, REG)
    start = b.get('start', ar['start'])
    hit = b['hit']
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
        f'kind:{s(b.get("kind", "special"))}', f'arena:{s(ar["aid"])}', f'ar:{ar["n"]}',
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
             '# Special bosses (kind special): sbyid.<id> = the full record (sp/start copies it into cur). A fight starts only from',
             '# F:mboss/sp/start {id} (the flow or the test).',
             'data modify storage rlk:mboss sbyid set value {' + ','.join(f'{b["id"]}:{snbt_entry(b)}' for b in SPECS) + '}',
             '# A fight that runs through the load keeps its own record: its title follows this registry (a world saved under an older',
             "# version of the pack still had that version's name in it)."]
reg_lines += [f'execute if data storage rlk:mboss cur{{id:"{b["id"]}"}} run data modify storage rlk:mboss cur.title set from '
              f'storage rlk:mboss sbyid.{b["id"]}.title' for b in SPECS]
w('register', '\n'.join(reg_lines))

cos_table = [round(math.cos(math.radians(a)) * 1000) for a in range(181)]
w('init', '\n'.join(
    ['# From rlk:load. Objectives, the three boss bars, registry, tables; a /reload keeps a running fight',
     '# (HP kept, its helper entities rebuilt by the module reload hook).']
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
       'execute unless data storage rlk:mboss sub run data modify storage rlk:mboss sub set value []',
       'execute unless data storage rlk:mboss extra run data modify storage rlk:mboss extra set value []',
       'scoreboard players set #c2 mb 2', 'scoreboard players set #c4 mb 4',
       'scoreboard players set #c30 mb 30', 'scoreboard players set #c100 mb 100',
       'scoreboard players set #c1000 mb 1000', 'scoreboard players set #c10000 mb 10000', 'scoreboard players set #cm1 mb -1',
       'scoreboard players set #c36000 mb 36000',
       'execute unless score #mbOn mb matches 0.. run scoreboard players set #mbOn mb 0',
       'execute unless score #mbSt mb matches 0.. run scoreboard players set #mbSt mb 0',
       'execute unless score #mbKilled mb matches 0.. run scoreboard players set #mbKilled mb 0',
       'execute unless score #mbTest mb matches 0.. run scoreboard players set #mbTest mb 0',
       'execute unless score #mbLock mb matches 0.. run scoreboard players set #mbLock mb 0',
       'execute unless score #mbId mb matches 0.. run scoreboard players set #mbId mb 0',
       'execute unless score #mbLive mb matches 0.. run scoreboard players set #mbLive mb 0',
       'execute unless score #mbLd mb matches 0.. run scoreboard players set #mbLd mb 0',
       '# Player-side fight modifiers a module may set (player_heal, combat crit); a /reload keeps a',
       '# running fight\'s values (the module reload hook re-asserts them), so only unset ones are initialised.',
       'execute unless score #mbHealPct mb matches -1000.. run scoreboard players set #mbHealPct mb 100',
       'execute unless score #mbCritAdd mb matches -1000.. run scoreboard players set #mbCritAdd mb 0',
       'execute unless score #mbCritDmgAdd mb matches -1000.. run scoreboard players set #mbCritDmgAdd mb 0',
       'execute unless score #mbGrpN mb matches 0.. run scoreboard players set #mbGrpN mb 0',
       'execute unless score #mbGrpL mb matches 0.. run scoreboard players set #mbGrpL mb 0',
       '# FN-cam: the cinematic lock is a per-tick request (#mbCam 1 + the live stand #mbCamId 1 | 2; rlk:tick ->',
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
       '# The fight arena (#mbAr = arena n, 0 = no fight yet) and its walk radius in tenths, the fight mode,',
       '# pools, floor, cine, music, the running arena job (re-armed after /reload).',
       'execute unless score #mbAr mb matches 0.. run scoreboard players set #mbAr mb 0',
       f'execute unless score #mbArW10 mb matches 1.. run scoreboard players set #mbArW10 mb {int(round(ARENAS[0][1]["walk"] * 10))}',
       'execute unless score #mbMode mb matches 0.. run scoreboard players set #mbMode mb 0',
       'execute unless score #mbPoolPct mb matches 1.. run scoreboard players set #mbPoolPct mb 100',
       'execute unless score #mbRamp mb matches 0.. run scoreboard players set #mbRamp mb 0',
       'execute unless score #mbFloor mb matches 0.. run scoreboard players set #mbFloor mb 0',
       'execute unless score #mbFloorHit mb matches 0.. run scoreboard players set #mbFloorHit mb 0',
       'execute unless score #mbCine mb matches 0.. run scoreboard players set #mbCine mb 0',
       '# special bosses: a running special fight (#spOn), a start waiting for the arena (#spWait)',
       'execute unless score #spOn mb matches 0.. run scoreboard players set #spOn mb 0',
       '# 12-22c: a start that waits for its arena goes on after a load (the scheduled sp/retry is saved with the world); set to 0',
       '# here, #spOn stayed 1 with nobody retrying: the player was shut in the empty arena',
       'execute unless score #spWait mb matches 0.. run scoreboard players set #spWait mb 0',
       'execute if score #spWait mb matches 1 run schedule function rlk:mboss/sp/retry 10t replace',
       'execute unless score #mbMusPh mb matches 0.. run scoreboard players set #mbMusPh mb 0',
       'execute unless score #mbArBuild mb matches 0.. run scoreboard players set #mbArBuild mb 0',
       'execute unless score #mbHitEv mb matches 0.. run scoreboard players set #mbHitEv mb 0',
       'execute unless score #mbDodgeEv mb matches 0.. run scoreboard players set #mbDodgeEv mb 0',
       'execute unless score #mbDodgeOk mb matches 0.. run scoreboard players set #mbDodgeOk mb 0',
       'execute unless score #atkSeq tmp matches -2147483648.. run scoreboard players set #atkSeq tmp 0',
       'execute if score #mbArBuild mb matches 1.. run schedule function rlk:mboss/arena/job_tick 1t replace',
       '# Library activity flags (a set flag makes the world tick scan for that library\'s entities once).',
       'scoreboard players set #mbHzOn mb 1',
       'scoreboard players set #mbPlOn mb 1', 'scoreboard players set #mbMvOn mb 1',
       'function rlk:mboss/opts_reset',
       'function rlk:mboss/bars_hide',
       '# Every helper entity dies on reload; a surviving body rebuilds its own (module reload hook).',
       'kill @e[tag=rlk_mb_aux]',
       'execute as @e[tag=rlk_mb_body] at @s run function rlk:mboss/reload']))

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
# From rlk:uninstall: remove everything the boss framework created (arena blocks stay); every module's
# uninstall hook first (their own objectives and leftovers).
function rlk:mboss/cleanup
function rlk:mboss/d/uninstall
kill @e[tag=rlk_mb_body]
kill @e[tag=rlk_mb_aux]
bossbar remove rlk:mboss
bossbar remove rlk:mboss_state
bossbar remove rlk:mboss_sub
# 12-23d 까지의 판이 늘 불러와 두던 기본 경기장 자리(이제 load 가 푼다)
execute in minecraft:overworld run forceload remove 176 -16 223 31
# the running arena job, every arena's forceload, the music, the storage
function rlk:mboss/arena/abort
schedule clear rlk:mboss/arena/job_tick
function rlk:mboss/music/stop
stopsound @a[tag=player] record
''' + ''.join(f'execute in minecraft:overworld run function rlk:mboss/ar/{aid}/fl_off\n' for aid, _ in ARENAS) + '''data remove storage rlk:mboss reg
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
data remove storage rlk:mboss lv
data remove storage rlk:mboss hzc
''' + ''.join(f'data remove storage rlk:mboss built_{aid}\ndata remove storage rlk:mboss look_{aid}\n' for aid, _ in ARENAS)
  + '\n'.join(f'scoreboard objectives remove {o}' for o in OBJECTIVES + OLD_OBJECTIVES))

w('opts_reset', '''
# One-shot options of the next hz/pull call, back to their defaults.
scoreboard players set #hzAct mb 1
scoreboard players set #hzEl mb -1
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb -1
scoreboard players set #hzY0 mb -5
scoreboard players set #hzY1 mb 35
scoreboard players set #hzR0 mb 0
scoreboard players set #hzBack mb 0
scoreboard players set #hzLinger mb 8
scoreboard players set #hzNoDodge mb 0
# combat overhaul C: no-parry option (-1 = the default rule: hz/np_def; 1 = unparriable, 2 = unparriable and the module warns
# itself: mboss_lib.hz_opts(noparry=1, glint=False))
scoreboard players set #hzNoParry mb -1
# 플레이어를 넘어뜨리는 세기: 0 보통, 1 강함, 2 강력함
scoreboard players set #hzStr mb 0
scoreboard players set #hzGrp mb 0
scoreboard players set #pullFace mb 1
''')

# =============================================================================================
# Start

w('start_go', '''
# The start body (cur is set; from sp/go: the fight's own arena is forceloaded and reported built). fight_vars sets
# #mbMode and #mbAr from cur.
scoreboard players set #mbLd mb 0
# From here on fight entities may exist: rlk:tick runs mboss/main (cleared when the body is gone).
scoreboard players set #mbLive mb 1
function rlk:mboss/cleanup_aux
function rlk:mboss/fight_vars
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
# @s = the new body, at @s (start_go, right after the spawn hook): #mbTot = its full max HP; the first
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
# combat overhaul C: the framework draws the unparriable warning glint (np_glint) unless the module sets #mbNpOwn 1 at its spawn
scoreboard players set #mbNpOwn mb 0
# hr FN-bal (hr_design §1.3): no fight starts with a module's balance-off flag (#mbBalOff 1: bal/boss/may refuses balance damage)
scoreboard players set #mbBalOff mb 0
execute store result score #mbId mb run data get storage rlk:mboss cur.n
execute store result score #mbDmgMul mb run data get storage rlk:mboss cur.dmgMul
execute store result score #mbIntro mb run data get storage rlk:mboss cur.intro
execute store result score #mbDeath mb run data get storage rlk:mboss cur.death
# every hit is physical in this pack (#mbEl = the hazard default kind: 0)
scoreboard players set #mbEl mb 0
execute store result score #mbAtk mb run data get storage rlk:mboss cur.atk
# fixed stats: the second damage factor (x atkMul / 100 in mboss/hurt; it stands for roguelike/'s attacker-level factor)
execute store result score #mbAtkMul mb run data get storage rlk:mboss cur.atkMul
execute unless score #mbAtkMul mb matches 1.. run scoreboard players set #mbAtkMul mb 100
# #mbMode 1 = a special boss (cur.kind; the only kind here), the fight arena and its walk radius; the per-fight state
scoreboard players set #mbMode mb 0
execute if data storage rlk:mboss cur{kind:"special"} run scoreboard players set #mbMode mb 1
execute store result score #mbAr mb run data get storage rlk:mboss cur.ar
''' + ''.join(f'execute if score #mbAr mb matches {a["n"]} run scoreboard players set #mbArW10 mb {int(round(a["walk"] * 10))}\n'
              for _, a in ARENAS) + '''scoreboard players set #mbFloor mb 0
scoreboard players set #mbFloorHit mb 0
scoreboard players set #mbCine mb 0
scoreboard players set #mbPoolPct mb 100
scoreboard players set #mbRamp mb 0
scoreboard players set #mbHitEv mb 0
scoreboard players set #mbDodgeEv mb 0
scoreboard players set #mbDodgeOk mb 0
data modify storage rlk:mboss sub set value []
data modify storage rlk:mboss extra set value []
function rlk:mboss/player_reset
function rlk:mboss/opts_reset
''')
w('player_reset', '''
# Player-side fight modifiers back to neutral (fight start, cleanup_fight): healing received 100 %, no crit
# chance / crit damage change.
scoreboard players set #mbHealPct mb 100
scoreboard players set #mbCritAdd mb 0
scoreboard players set #mbCritDmgAdd mb 0
''')
w('player_heal', '''
# From player/heal, its first line (@s = player, #heal tmp >= 1), only while a fight is live (#mbLive 1).
# The healing received is x #mbHealPct % (set by the module, 100 = unchanged; rounded half up), at least 1.
execute unless score #mbHealPct mb matches 100 run scoreboard players operation #heal tmp *= #mbHealPct mb
execute unless score #mbHealPct mb matches 100 run scoreboard players add #heal tmp 50
execute unless score #mbHealPct mb matches 100 run scoreboard players operation #heal tmp /= #c100 mb
execute if score #heal tmp matches ..0 run scoreboard players set #heal tmp 1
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
''')
w('body_tag', '$tag @s add rlk_mb_$(id)')
w('body_scale', '$attribute @s minecraft:scale base set $(s)')
w('shield_size', '''
# From mob/shield_ensure on creation (with storage rlk:mboss cur.hit): click-shield size of the body.
$data merge entity @e[tag=rlk_mshield_new,limit=1] {width:$(w)f,height:$(h)f}
''')

w('tp_in', '''
# @s = player. Into the arena: short blindness hides the jump; the avatar follows. #tpQ mb 1 (once): without a sign of it, for a scene whose black picture covers it
execute if score #tpQ mb matches 1 run return run function rlk:mboss/tp_quiet
effect give @s minecraft:blindness 1 0 true
function rlk:mboss/tp_start with storage rlk:mboss cur.start
function rlk:view/sync
execute at @s run playsound minecraft:entity.enderman.teleport hostile @s ~ ~ ~ 0.6 0.6
execute at @s run playsound minecraft:block.beacon.activate hostile @s ~ ~ ~ 0.6 0.7
''')
w('tp_quiet', '''
# @s = player. Into the arena under a black picture (mboss/tp_in, #tpQ mb 1): no blindness, no sound.
scoreboard players reset #tpQ mb
function rlk:mboss/tp_start with storage rlk:mboss cur.start
function rlk:view/sync
''')
w('tp_start', '$execute in minecraft:overworld run tp @s $(x) $(y) $(z) $(yaw) $(pitch)')

# =============================================================================================
# Won / cancelled / cleanup

w('forget', '''
# The fight record and the test flags go (sp/won_kill, sp/won_cancel, cleanup: every end of a fight). roguelike/ cleared
# #mbTest / #mbLock at its run start / end; the scarlet/ pack has no run, so a test fight that ended by a death
# or a reset no longer leaves them set for the next real start.
data remove storage rlk:mboss cur
scoreboard players set #mbId mb 0
scoreboard players set #mbKilled mb 0
scoreboard players set #mbTest mb 0
scoreboard players set #mbLock mb 0
''')
w('cleanup_aux', '''
# Every entity of the fight (body, rig, hazards, helper entities, arena marker).
kill @e[tag=rlk_mb_aux]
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
# the per-fight state; #mbAr keeps its value until the next fight_vars
scoreboard players set #mbMode mb 0
scoreboard players set #mbFloor mb 0
scoreboard players set #mbFloorHit mb 0
scoreboard players set #mbCine mb 0
scoreboard players set #mbPoolPct mb 100
scoreboard players set #mbRamp mb 0
scoreboard players set #mbQk mb 0
scoreboard players set #mbHitEv mb 0
scoreboard players set #mbDodgeEv mb 0
scoreboard players set #mbDodgeOk mb 0
scoreboard players set #spWait mb 0
''')
w('cleanup', '''
# Idempotent full cleanup without any hook: player/hook_respawn (the player died), uninstall, test stop / abort, the
# flow's reset. Never teleports the player (the flow places the player itself).
function rlk:mboss/cleanup_fight
function rlk:mboss/forget
# special bosses: no special fight pending, no start waiting for its arena
function rlk:mboss/sp/forget
# fight arenas: their forceload goes (ar/<aid>/fl_off aborts a running job of that arena first; sp/start adds it again)
''' + ''.join(f'execute in minecraft:overworld run function rlk:mboss/ar/{aid}/fl_off\n' for aid, _ in ARENAS))

# =============================================================================================
# World tick, pause, out of bounds, state shells, death
w('world_cm_pre', '''
# From mboss/world in a special fight (#mbMode 1), before the libraries and the module tick: out of bounds of the fight arena.
execute if score #mbAr mb matches 1.. if score #mbOn mb matches 1 unless entity @a[tag=player,scores={devMode=1}] as @e[tag=rlk_body,limit=1] at @s run function rlk:mboss/ar/oob
''')
w('world_cm_post', '''
# From mboss/world in a special fight (#mbMode 1), after the module tick (and the rig tick inside it): the music clock.
execute if score #mbMusPh mb matches 1.. run function rlk:mboss/music/tick
''')
w('main', '''
@BEAT_HOLD@
# From rlk:tick, only while #mbLive mb is 1 (set by start_go and mboss/reload, cleared by cleanup_fight and
# here), so outside a fight the server never scans for boss entities. No body any more (killed: death_finish, /kill,
# lost): a running fight ends (#mbOn 1: sp/won -> killed: the reward hook and flow/on_clear; else cancelled), the
# leftovers and the bars go, and the scans stop until the next start.
# FN-cam: the cinematic lock is a per-tick request: cleared here, set again by the running module's tick (#mbCam mb 1;
# rlk:tick holds or releases right after this function), so a pause, a missing player or body and every exit path release
# the player at once.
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
# player) freezes AI, timers and hazards; out-of-bounds puts the player back at the arrival spot.
# No tagged player (a disconnect, the tag gone) is a pause too, so the module's pause hook runs (its decals go and
# their redraw is queued for the resume) instead of the fight freezing silently.
# The libraries are scanned only while their activity flag is set (#mbMvOn #mbHzOn #mbPlOn: set when
# one is created, kept by every live one in its tick, so the scan stops one tick after the last one ends).
execute unless entity @a[tag=player,limit=1] run return run function rlk:mboss/pause_tick
# 12-24e: 연출 카메라에 잡힌 플레이어의 아바타나 카메라가 없어졌으면 먼저 다시 만든다: 몸이 없다고 멈추면 잠금이 풀리고 장면의 나머지를 건너뛴다
# (쓰러진 플레이어는 뺀다: 그때의 아바타는 사망 연출의 것이다)
execute as @a[tag=player,tag=@CAMH@,limit=1] unless score @s dead matches 1 run function rlk:mboss/cam/av
scoreboard players set #mbP mb 0
execute if entity @a[tag=player,scores={dead=1}] run scoreboard players set #mbP mb 1
execute unless entity @e[tag=rlk_body,limit=1] run scoreboard players set #mbP mb 1
# 12-22c: the player came (back) into a running fight (player/join/rejoin sets #mbRj 60): 3 s of pause, so that the first hit does
# not land behind the client's loading screen. 엔딩(#mbSt 2)에는 맞을 것이 없으므로 쉬지 않는다: 쉬는 동안 잠금이 풀려 걸어 다닐 수 있었다
execute if score #mbRj mb matches 1.. unless score #mbSt mb matches 2 run scoreboard players set #mbP mb 1
execute if score #mbRj mb matches 1.. run scoreboard players remove #mbRj mb 1
execute if score #mbP mb matches 1 run return run function rlk:mboss/pause_tick
execute if score #mbPause mb matches 1 run function rlk:mboss/resume
# a request of the module's tick, for this tick only: an attack runs (mboss/quick)
scoreboard players set #mbQk mb 0
# special fights (#mbMode 1): the arena's out of bounds (world_cm_pre); after the module tick the music clock (world_cm_post)
execute if score #mbMode mb matches 1 run function rlk:mboss/world_cm_pre
execute if score #mbMvOn mb matches 1 run function rlk:mboss/mv/all
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:mboss/body_tick
execute if score #mbMode mb matches 1 run function rlk:mboss/world_cm_post
execute if score #mbHzOn mb matches 1 run function rlk:mboss/hz/all
execute if score #mbPlOn mb matches 1 run function rlk:mboss/pull/all
# the attacks run so many percent faster than the tables of the modules (diff/apply)
execute if score #qk opt matches 1.. run function rlk:mboss/quick
# hr FN-f: while the module keeps the bars off (#mbBarOff 1: mboss/bars_off, until mboss/bars_on) they are not redrawn
execute if score #mbSt mb matches 0..1 unless score #mbBarOff mb matches 1 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:mboss/bars
''')
w('quick', '''
# From mboss/world while #qk opt is 1..: the attacks of a boss run so many percent faster than the ticks written in its tables (diff/apply;
# the user, 12-26: 「보통 난이도의 패턴속도도 +10% 해. 극한은 보통 기준 +10%」). While an attack runs the left-over steps are saved up
# (#mbQkN mb, percent), and when they make a whole one the fight goes one more step in this tick, in the order of mboss/world: glides,
# the body's tick (pattern clock, then the rig), hazards, pulls. So eleven ticks of a pattern pass in ten (극한: 121 in 100), on the same
# ticks every time: the count starts with the attack. The player, the music, the bars, the resting between attacks, groggy, knocked down
# and every scene keep their pace.
# #mbQk mb, set by the module's tick: 1 = an attack runs; 2 = it runs, but the body is hidden and on its way: save up only (a rig that is
# moved and shown within one tick would be seen flying there); 3 = the attack stands still in this tick (a beat of 라이덴's drums that was
# not met perfectly): nothing is saved up, nothing is lost.
execute unless score #mbQk mb matches 1.. run return run scoreboard players set #mbQkN mb 0
execute if score #mbQk mb matches 3 run return 0
execute if score #mbCam mb matches 1 run return 0
scoreboard players operation #mbQkN mb += #qk opt
execute unless score #mbQkN mb matches 100.. run return 0
execute unless score #mbQk mb matches 1 run return 0
# a hazard that struck in this tick may be over after the next step: the second look of the perfect dodge (rlk:tick) comes first
execute if score #dgOpen cb matches 1 run function rlk:mboss/near_all
# not in the tick in which a perfect parry or dodge begins (its hold begins with the pose of the contact), not after the last blow
# of the fight: the step stays saved for the next tick that runs
execute if score #btK cb matches 1.. if score #btA cb matches 0 run return 0
execute unless score #mbSt mb matches 1 run return 0
execute if entity @a[tag=player,scores={dead=1}] run return 0
scoreboard players remove #mbQkN mb 100
execute if score #mbMvOn mb matches 1 run function rlk:mboss/mv/all
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:mboss/body_tick
execute if score #mbHzOn mb matches 1 run function rlk:mboss/hz/all
execute if score #mbPlOn mb matches 1 run function rlk:mboss/pull/all
''')
w('mv/all', '''
scoreboard players set #mbMvOn mb 0
execute as @e[tag=rlk_mb_mv] run function rlk:mboss/mv/tick
''')
w('hz/all', '''
scoreboard players set #mbHzOn mb 0
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] at @s rotated as @s run function rlk:mboss/hz/tick
''')
w('near_all', '''
# Combat overhaul C (rlk:tick right after mboss/main, only while the perfect-dodge window is open and the fight is live and
# not paused: #dgOpen cb 1, the dodge started this tick or the #dgPW - 1 before, so the body has already moved 1-3 b): every dodgeable hazard in its active window that did not hit
# is tested once more at the dodge's start (hz/near): a contact there is judged as a perfect dodge (never damage).
execute if score #mbHzOn mb matches 1 as @e[type=minecraft:marker,tag=rlk_mb_hz] at @s rotated as @s run function rlk:mboss/hz/near
''')
w('pull/all', '''
scoreboard players set #mbPlOn mb 0
execute as @e[type=minecraft:marker,tag=rlk_mb_pullpt] at @s run function rlk:mboss/pull/tick
''')
w('pause_tick', '''
execute if score #mbPause mb matches 0 as @e[tag=rlk_mb_body,limit=1] at @s run function rlk:mboss/d/pause
# the pause edge halts the music (resume restarts the phase track)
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
# the music stops (a sting is the module's)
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
# Cancels every running library effect (death, tests).
kill @e[tag=rlk_mb_hz]
kill @e[tag=rlk_mb_pullpt]
execute as @e[tag=rlk_mb_mv] run function rlk:mboss/mv/stop
''')

# =============================================================================================
# Damage to the player, true damage to mobs
w('hurt', '''
# Generic hit on the player. @s = the attacker (hazard marker, the body for a direct swing);
# it is the knockback source. Inputs: #mbHitPct mb (coefficient %, 100 = registry atk), #cmEl tmp
# (kind; always 0 = physical here), #mbKB mb (knockback steps, 0 none), #mbKBDir mb (0 away from @s, 1 along @s's yaw, 2
# away from the boss body). Raw damage = atk x pct x dmgMul / 10000, then x atkMul / 100. Goes through player/hit_in ->
# player/take_damage: the parry / dodge judge (player/def/judge), the fixed defence. Output: #dodged tmp 1 when the hit was avoided (i-frames, a perfect dodge, a perfect parry), #parT tmp
# the parry tier, #pdg tmp 1 a perfect dodge. One-shot inputs set around the call (hz/hurt, or the module before a
# direct call): #mbNoDodge mb 1 = no dodge and no i-frames for this hit (a #hzNoDodge hazard),
# #mbNoParry mb 1 = unparriable (a hazard marked so, mbHzNP); both 0 again after the call.
# One-shot inputs #mbSrc (1 hazard; 0 = a direct call) and #mbHitStr (넘어뜨리는 세기 0 ~ 2, hz/hurt 가 판정의 mbHzStr 를 넣는다;
# player/hit_in 이 #hitStr sk 로 읽는다); refused while #mbCine 1; after a call that reached the player the hit /
# dodge events #mbHitEv / #mbDodgeEv #mbDodgeOk (read and cleared by the module).
scoreboard players set #dodged tmp 0
scoreboard players operation #mbSrcIn mb = #mbSrc mb
scoreboard players set #mbSrc mb 0
scoreboard players operation #mbStrIn mb = #mbHitStr mb
scoreboard players set #mbHitStr mb 0
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0
execute if score #mbSt mb matches 2 run return 0
execute if score #mbCine mb matches 1 run return 0
scoreboard players operation #cmDmg tmp = #mbAtk mb
scoreboard players operation #cmDmg tmp *= #mbHitPct mb
scoreboard players operation #cmDmg tmp *= #mbDmgMul mb
scoreboard players operation #cmDmg tmp /= #c10000 mb
execute if score #cmDmg tmp matches ..0 run scoreboard players set #cmDmg tmp 1
# fixed stats: x the entry's atkMul / 100 (it stands for roguelike/'s attacker-level factor; the player's fixed defence
# follows in player/take_damage)
scoreboard players operation #cmDmg tmp *= #mbAtkMul mb
scoreboard players operation #cmDmg tmp /= #c100 mb
scoreboard players operation #cmKB tmp = #mbKB mb
kill @e[tag=rlk_plkb_source]
execute if score #cmKB tmp matches 1.. run function rlk:mboss/kb_src
# combat overhaul C: the hit context for player/def/judge (boss class; kind 1 direct / sector / line / disc,
# 3 full; #mbNoDodge = no dodge and no i-frames, #mbNoParry = unparriable), the attacker = the boss body
function rlk:mboss/hurt_ctx
# 넘어뜨리는 세기: player/hit_in 이 읽고 0 으로 되돌린다. 매번 여기서 정하므로 앞 타격의 값이 남지 않는다(직접 타격 = 0)
scoreboard players operation #hitStr sk = #mbStrIn mb
execute as @a[tag=player,limit=1] run function rlk:player/hit_in
scoreboard players set #mbNoParry mb 0
kill @e[tag=rlk_plkb_source]
scoreboard players set #mbKBDir mb 0
function rlk:mboss/hurt_ev
''')
w('hurt_ev', '''
# @s = the attacker of a mboss/hurt call that reached the player. Landed: #mbHitEv +1. Dodged: mboss/hurt_dodge.
execute if score #dodged tmp matches 1 run return run function rlk:mboss/hurt_dodge
scoreboard players add #mbHitEv mb 1
''')
w('hurt_dodge', '''
# A hit that did not land (#dodged 1): #mbDodgeEv +1; #mbDodgeOk 1 (the "perfect" event) only
# for a perfect dodge (#pdg tmp 1) or a perfect parry (#parT tmp 3) - not for i-frames (burst, revive, fall).
scoreboard players add #mbDodgeEv mb 1
execute unless score #pdg tmp matches 1 unless score #parT tmp matches 3 run return 0
scoreboard players set #mbDodgeOk mb 1
''')
w('hurt_ctx', '''
# @s = the attacker of a mboss/hurt call (hazard marker, body). The one-shot hit context of player/def/judge.
tag @e[tag=rlk_hc_atk] remove rlk_hc_atk
scoreboard players set #hcC tmp 2
scoreboard players set #hcK tmp 1
execute if score #mbSrcIn mb matches 1 if score @s mbHzK matches 2 run scoreboard players set #hcK tmp 3
execute if score #mbSrcIn mb matches 1 if score @s mbHzK matches 5 run scoreboard players set #hcK tmp 3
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
# called from the module's own tick, stop that tick right after it if #mbSt mb is 2 (hz/pull refuse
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
# Bars
w('bars_show', '''
# Order matters: a bar made visible later is drawn below the others.
bossbar set rlk:mboss players @a[tag=player]
bossbar set rlk:mboss_state players @a[tag=player]
bossbar set rlk:mboss_sub players @a[tag=player]
bossbar set rlk:mboss visible true
bossbar set rlk:mboss_state visible true
bossbar set rlk:mboss_sub visible true
# 컷신의 건너뛰기 표시(view/skip/**)가 떠 있으면 다시 맨 아랫줄로: 위의 세 줄을 밀지 않는다
execute if score #spS sk matches 1.. run bossbar set rlk:skip visible false
execute if score #spS sk matches 1.. run bossbar set rlk:skip visible true
scoreboard players set #mbBar mb 1
# 균형치 줄이 저장돼 있으면 다시 쓴다: 싸우던 세계를 새 판으로 열어도 예전 글자가 남지 않는다
execute if data storage rlk:bal brow as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] if score @s balC matches 3 run function rlk:bal/ui/draw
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
# @s = body. Line 1: rlk:mboss extra[]. Line 2: the boss's name, the HP and, under it, the gauge the module gives in its bars hook
# (#buSub #buSubMax #buSubCol), drawn by bossui/draw (tools/build_bossbar.py). Line 3: rlk:mboss sub[].
execute unless score #mbBar mb matches 1 run function rlk:mboss/bars_show
# A relogged player keeps the bars (player lists refresh every tick, order unchanged).
bossbar set rlk:mboss players @a[tag=player]
bossbar set rlk:mboss_state players @a[tag=player]
bossbar set rlk:mboss_sub players @a[tag=player]
bossbar set rlk:mboss name {nbt:"extra[]",storage:"rlk:mboss",interpret:true,separator:""}
scoreboard players operation #buHp bu = @s mhpC
scoreboard players operation #buMax bu = @s mhpM
execute if score #mbSt mb matches 0 if score #mbT mb matches ..29 run function rlk:mboss/bars_ramp
# special fights: the repool refill (bars_cm)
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
# From mboss/bars in a special fight (#mbMode 1): after mboss/repool the new pool's bar refills over 30 t (#mbRamp)
execute if score #mbRamp mb matches 1.. run function rlk:mboss/bars_repool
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
        elif hook == 'incoming':
            # the module's incoming, then the framework floor (mboss/floor)
            lines.append(f'execute if score #mbId mb matches {b["n"]} run return run function rlk:mboss/cb/inc/{b["id"]}')
        else:
            lines.append(f'execute if score #mbId mb matches {b["n"]} run return run function rlk:{L.fn_root(b)}/{hook}')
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
    ('sector', ['r', 'a', 'tell', 'dmg'], ['$scoreboard players set #hzR mb $(r)', '$scoreboard players set #hzAng mb $(a)',
                                           '$execute store result score #hzC mb run data get storage rlk:mboss cos[$(a)]',
                                           'scoreboard players set #hzK mb 3']),
    ('line', ['len', 'w', 'tell', 'dmg'], ['$scoreboard players set #hzR mb $(len)', '$scoreboard players set #hzHW mb $(w)',
                                           'scoreboard players set #hzK mb 4']),
    ('full', ['tell', 'dmg'], ['scoreboard players operation #hzR mb = #mbArW10 mb', 'scoreboard players set #hzK mb 5']),
):
    doc = {
        'disc': 'Filled circle of radius r around the execution position.',
        'sector': 'Sector/arc: radius r, half-angle a degrees (1..180, 180 = full 360 swing) around the aim;'
                  ' option #hzR0 makes it an arc (inner part safe).',
        'line': 'Rectangle: from the execution position forward len, total width w (option #hzBack starts it behind).',
        'full': 'The whole arena; option #hzR0 = safe circle (radius, tenths) around the execution position.',
    }[kind]
    w('hz/' + kind, '\n'.join([
        f'# {doc}',
        '# As anything, positioned on the floor point, rotated = aim (pitch ignored). tell = ticks from now',
        '# until the hit is resolved, dmg = % of the boss base hit (0 = it never hits). Units: tenths of a block.',
        '# Nothing is drawn and nothing sounds here: the warning and the strike are the module\'s own.',
        '# Options: opts_reset (#hzGrp = volley group, see mboss/grp_new; #hzNoDodge 1 = no dodge, no i-frames;',
        '# #hzNoParry 0 / 1 = parryable / not (default -1: hz/np_def: only no-dodge and full-arena hazards; an unparriable',
        '# hazard that can be dodged flashes the warning glint: hz/np_auto, or its module at the tell). Re-aim: hz/aim.',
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
scoreboard players operation @s mbHzG = #hzGrp mb
scoreboard players operation @s mbHzND = #hzNoDodge mb
execute if score @s mbHzW matches ..0 run scoreboard players set @s mbHzW 1
execute if score @s mbHzA matches ..0 run scoreboard players set @s mbHzA 1
scoreboard players set @s mbHzT -1
scoreboard players set @s mbHzHit 0
# a member made after its volley group already landed its hit is harmless from the start (#mbGrpL, grp_mark)
execute if score @s mbHzG matches 1.. if score @s mbHzG = #mbGrpL mb run scoreboard players set @s mbHzHit 1
scoreboard players operation @s mbHzL = @s mbHzW
scoreboard players operation @s mbHzL += @s mbHzA
scoreboard players operation @s mbHzL += #hzLinger mb
scoreboard players add #hzId mb 1
scoreboard players operation @s mbHzI = #hzId mb
scoreboard players operation #hzLast mb = #hzId mb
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
# Local forward axis x1000 from a temporary marker (exact, no trigonometry at runtime).
execute positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_mb_hzax"]}
execute store result score #ox mb run data get entity @s Pos[0] 1000
execute store result score #oz mb run data get entity @s Pos[2] 1000
execute store result score @s mbHzFX run data get entity @e[tag=rlk_mb_hzax,limit=1] Pos[0] 1000
execute store result score @s mbHzFZ run data get entity @e[tag=rlk_mb_hzax,limit=1] Pos[2] 1000
scoreboard players operation @s mbHzFX -= #ox mb
scoreboard players operation @s mbHzFZ -= #oz mb
kill @e[tag=rlk_mb_hzax]
# 플레이어를 넘어뜨리는 세기: 맞는 틱에 hz/hurt 가 읽는다
scoreboard players operation @s mbHzStr = #hzStr mb
# combat overhaul C: unparriable (#hzNoParry 1 / 2, else the default rule hz/np_def) and, for an unparriable hazard, the
# warning glint when it is one to dodge and its own wind-up is the tell (hz/np_auto)
scoreboard players operation @s mbHzNP = #hzNoParry mb
execute unless score @s mbHzNP matches 0..2 run function rlk:mboss/hz/np_def
execute if score @s mbHzNP matches 1.. run function rlk:mboss/hz/np_auto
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
scoreboard players add @s mbHzHW 300
scoreboard players operation @s mbHzR0 = #hzBack mb
scoreboard players operation @s mbHzR0 *= #c100 mb
scoreboard players operation @s mbHzLo = @s mbHzR0
scoreboard players operation @s mbHzLo *= #cm1 mb
scoreboard players remove @s mbHzLo 300
scoreboard players operation @s mbHzHi = @s mbHzR
scoreboard players add @s mbHzHi 300
''')
w('hz/tick', '''
# @s = hazard marker, at/rotated as @s (world tick; frozen while the fight is paused).
scoreboard players set #mbHzOn mb 1
scoreboard players add @s mbHzT 1
execute if score @s mbHzT >= @s mbHzL run return run kill @s
scoreboard players operation #hzEnd mb = @s mbHzW
scoreboard players operation #hzEnd mb += @s mbHzA
# dmg 0 never hits
execute if score @s mbHzHit matches 0 if score @s mbHzD matches 1.. if score @s mbHzT >= @s mbHzW if score @s mbHzT < #hzEnd mb run function rlk:mboss/hz/hit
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
execute unless entity @e[tag=rlk_body,limit=1] run return 0
execute store result score #dy mb run data get entity @e[tag=rlk_body,limit=1] Pos[1] 1000
execute store result score #t mb run data get entity @s Pos[1] 1000
scoreboard players operation #dy mb -= #t mb
execute if score #dy mb < @s mbHzY0 run return 0
execute if score #dy mb > @s mbHzY1 run return 0
execute if score @s mbHzK matches 5 run return run function rlk:mboss/hz/hit_full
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
execute if score @s mbHzK matches 1 run return run function rlk:mboss/hz/hurt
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
# nature: a no-dodge hazard (#hzNoDodge: a jump / safe-zone / position check) and the full arena (kind 5). Everything else
# - a line, sector or disc of any size - is parryable unless its module says mboss_lib.hz_opts(noparry=1) (the module's
# short list of big hits).
scoreboard players set @s mbHzNP 0
execute if score @s mbHzND matches 1 run return run scoreboard players set @s mbHzNP 1
execute if score @s mbHzK matches 5 run scoreboard players set @s mbHzNP 1
''')
w('hz/np_auto', f'''
# @s = a new unparriable hazard (mbHzNP 1, or 2 = the module warns for it itself: mboss_lib.hz_opts(noparry=1, glint=False);
# stored as 1). The warning glint means "this cannot be parried: dodge it" (reviews B-02 / B-04), so the framework flashes
# it here only for a hazard that hits, can be dodged (not #hzNoDodge: those are answered by position and keep their own
# tells) and whose own wind-up is the tell: made at least
# {NP_LEAD} t before its strike. A hazard made later than that (a strike-frame hazard) is announced by its module at the
# pattern's tell tick (mboss/np_glint from there), never 1 t before the hit.
execute if score @s mbHzNP matches 2 run return run scoreboard players set @s mbHzNP 1
execute unless score @s mbHzD matches 1.. run return 0
execute if score @s mbHzND matches 1 run return 0
execute if score @s mbHzW matches ..{NP_LEAD - 1} run return 0
function rlk:mboss/np_glint
''')
w('np_gate', '''
# The gate of the unparriable-attack warning (np_glint): #npOk mb 1 = draw it now. Once per #npGap tmp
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
# anchor, registry "glint"; never the hit-box husk's eyes and never under the floor).
# Called by hz/np_auto (a hazard whose wind-up is the tell) and by the modules at the tell tick of an attack whose hazard
# is made at the strike frame. Any executor. Gate: np_gate.
function rlk:mboss/np_gate
execute if score #npOk mb matches 1 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s rotated ~ 0 run function rlk:mboss/d/np_at
''')
out.write('mboss/d/np_at', '\n'.join(
    ['# GENERATED (a table over the enabled entries, like the hook dispatchers of this folder): the warning glint\n'
     '# (player/def/fx/glint) at the running boss\'s glint point. @s = the body husk, at it,',
     '# rotated ~ 0. The point is the registry field "glint" [up, forward] in blocks from the body anchor (the chest / head of the',
     '# visible rig at rest; mboss_lib.glint_of: default = 3/4 of the husk height).']
    + [f'execute if score #mbId mb matches {b["n"]} positioned ^ ^{L.num(L.glint_of(b)[0])} ^{L.num(L.glint_of(b)[1])} run return run function rlk:player/def/fx/glint'
       for b in BOSSES]
    + ['# (no running registry boss: 2 b over the body)', 'execute positioned ~ ~2 ~ run function rlk:player/def/fx/glint']))
w('hz/hurt', '''
# One hit per hazard: an avoided hit (i-frames, a dodge, a perfect parry) also consumes it. #hzNoDodge hazards ignore dodges
# and i-frames (mboss/hurt with #mbNoDodge 1); unparriable ones (mbHzNP) pass #mbNoParry 1. Its volley group (mbHzG): one
# volley / one swing = one answer (mboss/grp_hit). Refused while #mbCine 1 without being consumed (it can still hit after
# the cine).
execute if score #mbCine mb matches 1 run return 0
scoreboard players set @s mbHzHit 1
scoreboard players operation #mbHitPct mb = @s mbHzD
scoreboard players operation #cmEl tmp = @s mbHzE
scoreboard players operation #mbKB mb = @s mbHzB
scoreboard players operation #mbKBDir mb = @s mbHzKD
scoreboard players operation #mbNoDodge mb = @s mbHzND
scoreboard players operation #mbNoParry mb = @s mbHzNP
scoreboard players operation #mbHitStr mb = @s mbHzStr
scoreboard players set #mbSrc mb 1
function rlk:mboss/hurt
scoreboard players set #mbNoDodge mb 0
scoreboard players set #mbNoParry mb 0
scoreboard players operation #g mb = @s mbHzG
execute if score #g mb matches 1.. run function rlk:mboss/grp_hit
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

# =============================================================================================
# Volley groups: one swing = one answer
w('grp_new', '''
# A new volley group id in #mbGrp mb (never 0). Before each hz create of the volley copy it into the one-shot
# option: scoreboard players operation #hzGrp mb = #mbGrp mb. One volley / one swing = one answer: the first
# member that lands (also parried at tier 1 / 2), is perfect-parried or perfect-dodged makes every other live hazard
# of the group harmless (mboss/grp_hit -> grp_mark). A swing made of per-tick wedges is one group.
scoreboard players add #mbGrpN mb 1
execute if score #mbGrpN mb matches 1000000.. run scoreboard players set #mbGrpN mb 1
scoreboard players operation #mbGrp mb = #mbGrpN mb
''')
w('grp_hit', '''
# @s = a hazard of volley group #g mb (>= 1) whose hit was just judged (hz/hurt). One volley /
# one swing = one answer (reviews B-10 + A-04): the group is consumed (grp_mark) when the hit landed (#dodged 0: a full
# hit or a tier-1 / tier-2 parry) and also when it was answered perfectly - a perfect parry (#parT tmp 3) or a perfect
# dodge (#pdg tmp 1): the later wedges of a swept swing and the rest of a staggered volley do not hit one tick after the
# press was spent. Burst / revive / fall i-frames (#dodged 1 with neither) do not consume it.
execute if score #dodged tmp matches 0 run return run function rlk:mboss/grp_mark
execute if score #parT tmp matches 3 run return run function rlk:mboss/grp_mark
execute if score #pdg tmp matches 1 run function rlk:mboss/grp_mark
''')
w('grp_mark', '''
# #g mb = a volley group that was just answered (grp_hit: a landed hit, a perfect parry or a perfect dodge): its hazards stop
# testing for hits (the strike visuals go on). #mbGrpL remembers it, so a member made later (hz/init) starts harmless:
# one hit per group even when a member is created after the hit.
scoreboard players operation #mbGrpL mb = #g mb
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzG = #g mb run scoreboard players set @s mbHzHit 1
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
# @s = entity to move (the body), positioned at the destination: straight glide over t ticks.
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
w('mv/ok', '''
# At a proposed feet position: inside the fight arena's safe disc (safe - 0.5 b from the axis) with free feet and head
# (F:mboss/ar/<aid>/ok).
return run function rlk:mboss/ar/ok
''')
w('mv/step', '''
# @s steps {d} blocks forward (decimal, e.g. {d:0.4}) when the spot is free and inside the safe disc.
$execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^$(d) if function rlk:mboss/mv/ok run tp @s ~ ~ ~
''')
w('mv/toward', '''
# @s steps {d} blocks toward the player's body (no turn), same checks as step.
$execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^$(d) if function rlk:mboss/mv/ok run tp @s ~ ~ ~
''')
w('mv/leash', '''
# @s = body (automatic every fight tick unless #mbNoLeash mb 1): the fight arena's leash (F:mboss/ar/<aid>/leash).
return run function rlk:mboss/ar/leash
''')
w('mv/home', '''
execute at @e[tag=rlk_mb_arena,limit=1] run tp @s ~ ~ ~
execute at @s run particle minecraft:poof ~ ~1 ~ 0.4 0.8 0.4 0.02 12 force @a[tag=player]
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
scoreboard players set #mbLock mb 0
function rlk:mboss/cleanup
''')

# =============================================================================================
# Per-arena functions, the special bosses' incoming route, pools, cutscene camera, music, player helpers. Everything below is
# generic: the bosses, their arenas and their routing come from the registry (arenas{}).
# ---------------------------------------------------------------------------------------------
# A. Per-arena functions F:mboss/ar/<aid>/<fn> behind one-line dispatchers F:mboss/ar/<fn> on #mbAr.
AR_FNS = ['marker', 'oob', 'sweep', 'ok', 'clampw', 'leash', 'fl_on', 'fl_off', 'loaded', 'ensure']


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
    t['marker'] = (f'# The arena marker of {aid} (rlk_mb_arena, rotation 180; d/spawn runs rotated as it).\n'
                   f'execute in minecraft:overworld run summon minecraft:marker {cx} {cy} {cz} '
                   '{Tags:["rlk_room","rlk_mb_aux","rlk_mb_arena"],Rotation:[180.0f,0.0f]}')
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
    rad = walk - 0.7
    t['clampw'] = (f'# @s (a destination marker) is pulled toward the axis until it is inside the walk disc of {aid} ({L.num(rad)} b).\n'
                   'scoreboard players set #cl mb 0\n'
                   f'function {P}clampw_step')
    t['clampw_step'] = (f'execute at @s positioned ~ {cy} ~ if entity @e[tag=rlk_mb_arena,distance=..{L.num(rad)},limit=1] run return 0\n'
                        'scoreboard players add #cl mb 1\n'
                        'execute if score #cl mb matches 90.. run return 0\n'
                        'execute at @s facing entity @e[tag=rlk_mb_arena,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.5 run tp @s ~ ~ ~\n'
                        f'function {P}clampw_step')
    t['tp_in'] = (f'# @s = player: back to the arrival spot (cur.start) of the fight in {aid}, the avatar follows.\n'
                  'function rlk:mboss/tp_start with storage rlk:mboss cur.start\n'
                  'function rlk:view/sync\n'
                  '# the player moved: the per-tick body position cache (mv/plpos) reads again\n'
                  'scoreboard players set #mbPlG mb -1')
    t['fl_on'] = f'# Forceload the box of {aid} (idempotent).\nexecute in minecraft:overworld run forceload add {fl}'
    # a job of this arena never outlives its chunks (it would wait 200 t, then abort)
    t['fl_off'] = (f'# Release the forceload of the box of {aid}; a running job of {aid} is aborted first (without the chunks it\n'
                   '# would only wait 200 t, then abort and force a full rebuild).\n'
                   f'execute if data storage rlk:mboss arjob{{aid:"{aid}"}} run function rlk:mboss/arena/abort\n'
                   f'execute in minecraft:overworld run forceload remove {fl}')
    # every chunk of the box (forced chunks load in no fixed order: a job must not start on a half-loaded box)
    cols = [(cx, cz)] + [(max(x0, i * 16), max(z0, j * 16)) for i in range(x0 >> 4, (x1 >> 4) + 1)
                         for j in range(z0 >> 4, (z1 >> 4) + 1) if (i, j) != (cx >> 4, cz >> 4)]
    t['loaded'] = (f'# 1 when every chunk of the box of {aid} is loaded (the centre first), else fail.\n'
                   + ''.join(f'execute in minecraft:overworld unless loaded {x} {cy} {z} run return fail\n' for x, z in cols)
                   + 'return 1')
    t['ensure'] = (f'# 1 when {aid} is built in its default look and loaded; else fail and a sliced job runs (arena generator).\n'
                   f'execute in minecraft:overworld run return run function rlk:mboss/arena/{aid}/ensure')
    return t


for aid, a in ARENAS:
    for fn_, text in ar_texts(aid, a).items():
        w(f'ar/{aid}/{fn_}', text)
for fn_ in AR_FNS:
    lines = [f'# GENERATED dispatcher: rlk:mboss/ar/<aid>/{fn_} of the fight arena (#mbAr mb = arena n; 0 = no fight yet: nothing).']
    lines += [f'execute if score #mbAr mb matches {a["n"]} run return run function rlk:mboss/ar/{aid}/{fn_}' for aid, a in ARENAS]
    if fn_ in ('ok', 'loaded', 'ensure'):
        lines.append('return fail')
    w(f'ar/{fn_}', '\n'.join(lines))

# ---------------------------------------------------------------------------------------------
# B. F:mboss/cb/inc/<id>: the incoming route of a special boss (the module's incoming hook, then the framework floor).
for b in SPECS:
    w(f'cb/inc/{b["id"]}', f'''
# @s = the body inside combat/apply_mods: the module's incoming hook, then the framework floor (#mbFloor).
function rlk:{L.fn_root(b)}/incoming
function rlk:mboss/floor
''')


# ---------------------------------------------------------------------------------------------
# C. Pools, floor, title, cine, music
w('repool', '''
# {pct} (as anything; 1..100): the body's pool = #mbTot x pct / 100 (overflow-safe), full; the HP bar refills over 30 t
# (#mbRamp, mboss/bars). #mbPoolPct remembers the split.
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
# {title,sub,color}: the fight's title (sp/win_title) and sub. The name over the bar is a picture of the registry's name (tools/build_bossbar.py).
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
# Cine on: boss hits on the player (mboss/hurt, pl_dot) are refused; the bars stay; the module freezes its AI.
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
# (rlk_mb_camg from the start: mboss/cam/float)
CAM_NBT = ('{Tags:["rlk_room","rlk_mb_aux","rlk_pet","rlk_mb_camg","%s","%s","%%s"],teleport_duration:0,Passengers:[%s,%s]}'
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
    '# #mbCamS mb 1: 카메라가 서 있어야 한다. 이때 없어지면 다시 만든다(mboss/cam/av). mboss/cam/kill 이 0 으로 되돌린다',
    *[f'execute unless entity {L.cam_sel(i)} run summon minecraft:item_display ~ ~ ~ {cam_nbt(L.CAM_TAGS[i], L.CAM_TEXT_OF[i])}' for i in (1, 2)],
    'scoreboard players set #mbCamS mb 1'])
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
    '# FN-cam (@s = a camera a module has just placed AT a viewpoint and aimed): mboss/cam/grid, then mboss/cam/float.',
    'function rlk:mboss/cam/grid',
    'function rlk:mboss/cam/float'])
w('cam/float', [
    '# FN-cam (@s = a camera teleported in this tick): on every other placement OnGround false (a teleport sets it true): the flag then differs from the one',
    '# last sent, which makes the server send the position-sync packet (the rotation as it is) instead of the move packet (the rotation as bytes, in steps of',
    f'# {L.num(L.CAM_GRID, 5)} degrees). A lens that is placed anew every tick (a shot on a way) turns without steps only so. rlk_mb_camg: the next placement stays true;',
    '# a new camera has it: its flag was sent as false with its summon.',
    'execute if entity @s[tag=rlk_mb_camg] run return run tag @s remove rlk_mb_camg',
    'tag @s add rlk_mb_camg',
    'data merge entity @s {OnGround:0b}'])
# ---- 컷신에서 플레이로 (12-24f): 검은 화면 없이 이어진다. 장면의 마지막 움직임이 플레이 시점의 바로 그 자리에서 끝나고(home), 숨어 있던 아바타가 배우의 자리에서 배우와 같은
# 모습으로 서고(still · ready), 풀리는 틱에는 플레이어가 그 화면 그대로 받침에 앉는다(release 의 play_*). 화면에서 바뀌는 것은 조작을 받는다는 것뿐이다.
HOME = L.CAM_HOME
AV1 = '@e[type=minecraft:mannequin,tag=rlk_av,limit=1]'
HELD1 = f'@a[tag=player,tag={L.CAM_HOLD_TAG},limit=1]'
w('cam/home', [
    '# FN-cam (12-24f): @s = 장면의 마지막 움직임을 하는 카메라, 실행 자리와 방향 = 배우의 발밑(무대 표식). 컷신이 끝난 바로 다음에 플레이어가 보게 되는 화면의 자리에',
    f'# 놓는다: 받침에 앉은 눈(발밑에서 {L.num(L.CAM_HOME_UP, 5)}칸 위)에서 {L.num(L.RIDE_D)}칸 뒤, {L.num(L.CAM_HOME_PITCH, 5)}도 아래를 본다. 방향은 격자에 맞춘 것이고(mboss/cam/fix) 자리도 그 방향으로',
    '# 구한다: 무대의 방향 그대로 구하면 격자와 어긋난 만큼 화면이 튄다. 표식 하나가 그 자리(발밑)와 방향을 풀릴 때까지 지닌다.',
    f'tp @s ~ ~ ~ ~ {L.num(L.CAM_HOME_PITCH, 5)}',
    'function rlk:mboss/cam/fix',
    f'execute positioned ~ ~{L.num(L.CAM_HOME_UP, 5)} ~ rotated as @s run tp @s ^ ^ ^{L.num(L.CAM_HOME_FWD)}',
    f'kill @e[type=minecraft:marker,tag={L.CAM_HOME_TAG}]',
    f'summon minecraft:marker ~ ~ ~ {{Tags:["rlk_room","rlk_mb_aux","{L.CAM_HOME_TAG}"]}}',
    f'execute rotated as @s run tp {HOME} ~ ~ ~ ~ ~'])
w('cam/still', [
    f'# FN-cam (12-24f): 풀리기 {L.CAM_HOME_T["still"]}틱 전 (실행 자리와 방향 = 배우의 발밑; {{s}}: 0 = 칼을 든 채, 1 = 칼을 등에 멘 채): 숨어 있는 아바타가 배우의 자리로 간다.',
    f'$execute as {HELD1} run function rlk:mboss/cam/still_in {{s:$(s)}}'])
w('cam/still_in', [
    '# FN-cam: mboss/cam/still 의 안쪽 (@s = 잡혀 있는 플레이어). 아바타의 리그는 배우의 마지막 자세 = 서기 동작의 첫 자세로 선다(char/motion/stand).',
    f'execute as {AV1} run tp @s ~ ~ ~ ~ 0',
    f'data modify entity {AV1} Motion set value [0.0d,0.0d,0.0d]',
    '# 줄여 둔 아바타의 크기도 여기서 되돌린다. 리그는 제 크기의 아바타에 다시 타는데(char/motion/ride/late), 클라이언트는 타는 틱에는 아직 줄어 있던 키로 자리를 잡고 다음 틱에야',
    '# 제 높이로 올린다: 리그가 보이기(mboss/cam/ready) 전에 끝나 있어야 땅에 박힌 몸이 한순간이라도 보이지 않는다.',
    f'execute as {AV1} run attribute @s minecraft:scale modifier remove {L.CAM_MOD}',
    '# (장면 동안 view/move 는 쉰다: 장면이 시작될 때 눌려 있던 키의 값이 남아 있으므로 지운다)',
    *[f'scoreboard players set #{k} view 0' for k in ('vWk', 'inAct', 'lk', 'vJmp')],
    '$scoreboard players set @s pmSheath $(s)',
    'function rlk:char/motion/stand'])
w('cam/ready', [
    f'# FN-cam (12-24f): 풀리기 {L.CAM_HOME_T["ready"]}틱 전: 아바타의 리그가 배우와 겹쳐서 미리 보인다(자세 · 자리 · 밝기가 같아 그림은 그대로다). 다음 틱에 배우가 사라지는 순간과 리그가 나타나는',
    '# 순간이 어긋나 한 프레임이라도 몸이 비는 일이 없게.',
    f'execute if entity {HOME} as {HELD1} run function rlk:mboss/cam/ready_in'])
w('cam/ready_in', [
    '# FN-cam: mboss/cam/ready 의 안쪽 (@s = 잡혀 있는 플레이어). 플레이어의 크기도 이 틱에 되돌린다: 크기가 앉는 높이에 쓰이려면 한 틱이 지나야 한다.',
    '# 아바타의 크기는 still 에서 이미 돌아왔다: 그 뒤에 다시 만들어진 아바타(mboss/cam/av)를 위해 한 번 더 한다.',
    '# (디스플레이는 NBT 를 다시 받으면 마지막 움직임을 처음부터 되풀이한다: 길이 0 을 함께 주어 선 자세 그대로 보이게)',
    f'attribute @s minecraft:scale modifier remove {L.CAM_MOD}',
    f'execute as {AV1} run attribute @s minecraft:scale modifier remove {L.CAM_MOD}',
    'execute as @e[type=minecraft:item_display,tag=rlk_pm] run data merge entity @s {interpolation_duration:0,view_range:1.5f}'])
# A camera made where its first shot wants it: a new entity reaches the client with the pose of its summon (the spawn
# packet goes out at the summon) and `summon` ignores the execute rotation, so the rotation (on the grid, exact as a float:
# a multiple of 45 / 32) goes into the summon NBT. spawn_at {id} at the VIEWPOINT, rotated as the aim.
w('cam/spawn_at', [
    '# FN-cam: camera $(id) (1 = rlk_mb_cam1, 2 = rlk_mb_cam2) for the viewpoint at the execution position looking along the',
    '# execution rotation: a one-tick marker takes the pose, mboss/cam/grid puts its rotation on the grid and moves it 4',
    '# blocks forward, the camera is summoned there with that rotation in its NBT (its first frame on the client is this',
    '# pose). Idempotent per camera. #mbCamS mb 1: mboss/cam/spawn 과 같다',
    'scoreboard players set #mbCamS mb 1',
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
# rlk:tick's release (the request has stopped) puts them back. #mbCamS mb 0 (12-24e): 일부러 지웠다. 장면이 틱 사이에 취소되면 플레이어는 다음 틱의
# 끝에야 풀리는데, 그 틱의 mboss/cam/av 가 카메라를 다시 만들면 지울 사람이 없는 카메라가 남는다
kill @e[tag={L.CAM_PART_TAG}]
scoreboard players set #mbCamS mb 0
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
# No fight any more (the request outlived it): the request is dropped and the player released. Not in a scene of the story (#stCam mb 1: rlk:story/**), which runs without a fight.
execute unless score #mbLive mb matches 1 unless score #stCam mb matches 1 run scoreboard players set #mbCam mb 0
execute unless score #mbLive mb matches 1 unless score #stCam mb matches 1 run return run function rlk:mboss/cam/release
# 개발자 모드에서는 플레이어가 몸이다: 잡지 않고, 잡힌 채로 켰으면 푼다.
execute if score @s devMode matches 1 run return run function rlk:mboss/cam/release
# 12-24e: 그 밖에는 요청이 있는 동안 놓지 않는다. 예전에는 아바타나 비추던 카메라가 한 틱만 없어도 여기서 풀었고, 장면은 그 뒤로 다시 잡지 않았다.
# 아바타가 없으면 다시 만들고(mboss/cam/av; 이미 잡혀 있으면 mboss/world 가 틱마다 카메라와 함께 먼저 본다), 두 카메라 가운데 없는 것은 플레이어가 있는 자리에 다시 만든다:
# 서버는 관전 중인 플레이어를 비추는 카메라의 자리와 방향에 두므로 화면이 그대로 이어지고, 다음 키나 다음 컷부터 모듈의 줄이 새 카메라를 옮긴다.
execute unless entity @s[tag=@CAMH@] run function rlk:mboss/cam/av
execute unless entity @CAM1@ at @s positioned ^ ^ ^-{L.num(L.CAM_BACK)} run function rlk:mboss/cam/anew {{id:1}}
execute unless entity @CAM2@ at @s positioned ^ ^ ^-{L.num(L.CAM_BACK)} run function rlk:mboss/cam/anew {{id:2}}
execute unless entity @s[tag=@CAMH@] run function rlk:mboss/cam/hold_in
# 잡혀 있는 동안 다른 것이 게임 모드를 바꾸면(F3+N · F3+F4 · 명령) 카메라가 풀려 걸어 다닐 수 있다: 관전 모드로 되돌린다. 돌려줄 모드는 잡힐 때 적어 둔 것이다
execute unless entity @s[gamemode=spectator] run gamemode spectator @s
# The game's own player tick runs after every function and ends a spectate while Shift is down (ServerPlayer.tick:
# wantsToStopRiding -> setCamera(self)); right after that it fires the `tick` advancement trigger. Revoking the
# advancement arms it for this tick: its reward mboss/cam/post spectates again in the same server tick.
advancement revoke @s only {L.CAM_ADV}
# A movement key held (a client that is not on the camera could fly with it): the camera is re-sent for real on the
# first tick and then every fourth tick of the press (mboss/cam/post). F and the burst key are the jump and the sneak input
# (player/key/tick: #kJ, #kN; README 11.8). While the sneak input is held the game itself takes the camera away and post gives it back, every tick.
scoreboard players set #mbCamK mb 0
execute if predicate rlk:in_f run scoreboard players set #mbCamK mb 1
execute if predicate rlk:in_b run scoreboard players set #mbCamK mb 1
execute if predicate rlk:in_l run scoreboard players set #mbCamK mb 1
execute if predicate rlk:in_r run scoreboard players set #mbCamK mb 1
execute if score #kJ view matches 1 run scoreboard players set #mbCamK mb 1
execute if score #kN view matches 1 run scoreboard players set #mbCamK mb 1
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
w('cam/av', '''
# FN-cam (12-24e): @s = 연출 카메라에 잡힌, 또는 이번 틱에 잡힐 플레이어. 잡혀 있는 동안에는 view/tick 이 쉬므로, 아바타가 지워졌거나 시점을 새로 만들면서
# (view/fresh: 재접속) 몸 표식 rlk_body 가 플레이어에게 넘어와 있으면 여기서 아바타를 다시 만들고 표식을 돌려준다. 자리는 잡힐 때 적어 둔 아바타의
# 자리(rlk:mboss camret), 적어 둔 것이 없으면 평소처럼 플레이어의 자리(view/new). 개발자 모드에서는 플레이어가 몸이므로 만들지 않는다.
# 잡혀 있는 동안 없어진 카메라도 여기서 먼저 만든다: 전투 틱의 맨 앞(mboss/world)이라 이번 틱의 카메라 줄이 새 카메라에 그대로 듣는다
# (#mbCamS mb 0: 장면이 스스로 지운 것은 만들지 않는다)
execute if score #mbCamS mb matches 1 if entity @s[tag=@CAMH@] unless entity @CAM1@ at @s positioned ^ ^ ^-@BACK@ run function rlk:mboss/cam/anew {id:1}
execute if score #mbCamS mb matches 1 if entity @s[tag=@CAMH@] unless entity @CAM2@ at @s positioned ^ ^ ^-@BACK@ run function rlk:mboss/cam/anew {id:2}
execute if entity @e[tag=rlk_av,limit=1] unless entity @s[tag=rlk_body] run return 0
execute if score @s devMode matches 1 run return 0
execute unless entity @e[tag=rlk_av,limit=1] if data storage rlk:mboss camret.x run function rlk:mboss/cam/av_at with storage rlk:mboss camret
execute unless entity @e[tag=rlk_av,limit=1] run function rlk:view/new
# 새 아바타도 남은 장면 동안 화면에 보이지 않게 줄인다(mboss/cam/veil_in 은 잡히는 틱에 한 번 돈다: 잡히기 전이면 그때 돈다)
execute if entity @s[tag=@CAMH@] run function rlk:mboss/cam/veil_in
execute if entity @e[tag=rlk_av,limit=1] run tag @s remove rlk_body
'''.replace('@BACK@', L.num(L.CAM_BACK)))
w('cam/anew', f'''
# FN-cam (12-24e): 장면 한가운데에서 없어진 카메라 {{id:1|2}} 를 실행 자리에 다시 만든다 (mboss/cam/av · hold). {' '.join(L.CAM_NEW)} 1 은 모듈에게 알리는 값이다:
# 이 카메라를 놓은 지난 줄이 함께 사라졌다 (홍련: seq/<이름>/recam 이 두 틱 전부터의 카메라 줄을 다시 돌리고 0 으로 되돌린다).
$function rlk:mboss/cam/spawn_at {{id:$(id)}}
scoreboard players set {' '.join(L.CAM_NEW)} 1
''')
w('cam/av_at', '''
# FN-cam: 아바타를 {x,y,z}(rlk:mboss camret) 자리에 다시 만든다 (@s = 플레이어; mboss/cam/av). 좌표 쓰는 법은 mboss/cam/ret 과 같다.
$execute in minecraft:overworld positioned 0.0 0.02 0.0 positioned ~$(x) ~$(y) ~$(z) run function rlk:view/spawn
''')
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
    f'kill @e[tag={L.CAM_FX_TAG}]'])
w('cam/veil', [
    f'# FN-cam, every held tick (round Y): the avatar\'s rig ({", ".join(L.CAM_VEIL_TAGS)}) is taken out of view until the hand-back',
    '# (view/tick rests in a hold: it would stand frozen at the avatar\'s place for the whole sequence).',
    *[f'execute as @e[tag={t},tag=!{L.CAM_VEIL_TAG}] run function rlk:mboss/cam/veil_one' for t in L.CAM_VEIL_TAGS]])
w('cam/veil_one', [
    '# FN-cam: @s = a display of the fight that would stand in a shot: out of view until the hand-back (mboss/cam/unveil).',
    'execute unless entity @s[type=minecraft:item_display] unless entity @s[type=minecraft:block_display] unless entity @s[type=minecraft:text_display] run return 0',
    'data merge entity @s {view_range:0f}', f'tag @s add {L.CAM_VEIL_TAG}'])
w('cam/unveil', [
    '# FN-cam, the hand-back (round Y): the bodies at their own size again (before mboss/cam/back turns the player to her',
    '# eyes), the veiled displays back in view.',
    *[f'execute as {g} run attribute @s minecraft:scale modifier remove {L.CAM_MOD}' for g in L.CAM_GHOSTS],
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
kill @e[type=minecraft:marker,tag={L.CAM_HOME_TAG}]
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
# the fight's screen effects (parry, hit, low health) off by name: those the scene has put on in this tick stay
function rlk:view/post/scene_in
""")
CINE_STOP = (L.FN / 'char/cine/stop.mcfunction').exists()     # lane H3's actor (F:char/cine/**); absent until it lands
w('cam/release', f"""
# FN-cam: the hand-back (@s = a player; a no-op unless they carry the hold tag, so it is idempotent). Called by rlk:tick
# when the request has stopped (a sequence's end / cancel / skip to an unlocked state, a pause: death,
# a missing player or body), by mboss/cam/hold (no fight, the developer mode), by cleanup_fight
# (won, cancelled, cleanup, abort, the tests, uninstall), by mboss/init (/reload) and by player/join/rejoin (a player who
# logged out held). 장면이 아직 잠금 구간 안이면 모듈이 다음 틱에 다시 잡고 여기서 걷은 것을 되돌린다
# (tools/mboss_scarlet/seq.py 의 lock · again). Un-spectate, the stored game mode and the hold's attribute modifiers
# back, back to the avatar's place facing the boss, on the F5 seat again; the cinematic actor goes and the avatar shows
# (char/cine/stop, when lane H3's exists). This pack shows no sidebar.
# 12-24f: 장면이 플레이 시점의 자리에서 끝났으면(표식 {L.CAM_HOME_TAG}: mboss/cam/home) 그 화면 그대로 이어진다(#mbCamGo mb 1): 받침을 먼저 놓고(play_seat), 관전을 풀자마자 앉히고
# (play_in), 카메라와 배우는 그 뒤에 치운다. 꾸러미가 명령의 차례대로 나가므로 그사이 어느 프레임이 그려져도 화면이 튀지 않는다.
execute unless entity @s[tag=@CAMH@] run return 0
tag @s remove @CAMH@
scoreboard players set #mbCamGo mb 0
execute unless score @s dead matches 1 if entity {AV1} if entity {HOME} run scoreboard players set #mbCamGo mb 1
execute if score #mbCamGo mb matches 1 at {HOME} run function rlk:mboss/cam/play_seat
execute if entity @s[gamemode=spectator] run spectate
execute if entity @s[tag={L.CAM_GM_TAGS['survival']}] run gamemode survival @s
execute if entity @s[tag={L.CAM_GM_TAGS['creative']}] run gamemode creative @s
execute unless entity @s[tag={L.CAM_GM_TAGS['survival']}] unless entity @s[tag={L.CAM_GM_TAGS['creative']}] run gamemode adventure @s
execute if score #mbCamGo mb matches 1 at {HOME} run function rlk:mboss/cam/play_in
tag @s remove {L.CAM_GM_TAGS['survival']}
tag @s remove {L.CAM_GM_TAGS['creative']}
attribute @s minecraft:entity_interaction_range modifier remove {L.CAM_MOD}
attribute @s minecraft:block_interaction_range modifier remove {L.CAM_MOD}
attribute @s minecraft:scale modifier remove {L.CAM_MOD}
attribute @s minecraft:camera_distance modifier remove {L.CAM_MOD}
scoreboard players set {L.CAM_RESEND[0]} {L.CAM_RESEND[1]} 0
function rlk:mboss/cam/unveil
# dead / in the selection space: those own the player's place (as view/teardown)
execute unless score @s dead matches 1 unless score #mbCamGo mb matches 1 run function rlk:mboss/cam/back
data remove storage rlk:mboss camret
execute if entity {HOME} run function rlk:mboss/cam/kill
kill @e[type=minecraft:marker,tag={L.CAM_HOME_TAG}]
# a post effect of the scene still on (a sequence takes its own off by name at its end: this is the net)
function rlk:view/post/clear
# the moon of the field back to its place (a scene may have moved and scaled it)
function rlk:view/moon/home
# the skip prompt still up (a scene takes it off itself at its end)
execute if score #spS sk matches 1.. run function rlk:view/skip/off
""" + ('function rlk:char/cine/stop\n' if CINE_STOP else '') + """""")
SEAT_NEW = [l for l in (L.FN / 'view/seat_new.mcfunction').read_text(encoding='utf-8').split('\n')
            if l.strip() and not l.startswith('#') and not l.startswith('tellraw ')]
assert len(SEAT_NEW) == 3 and SEAT_NEW[0].startswith('summon minecraft:armor_stand ') and 'rlk_vseat' in SEAT_NEW[0], SEAT_NEW
w('cam/seat', ['# FN-cam: the F5 seat again at the avatar (the execution position), as view/seat_new makes it (its lines, read at',
               '# build time) without the "press F5" chat hint: the hold removed the seat, the hand-back needs it in the same tick.',
               *SEAT_NEW])
_seat = SEAT_NEW[0].replace('summon minecraft:armor_stand ~ ~ ~ {', f'summon minecraft:armor_stand ~ ~{L.num(L.SEAT_UP)} ~ {{')
assert _seat != SEAT_NEW[0] and _seat.endswith('}'), _seat
w('cam/play_seat', [
    '# FN-cam (12-24f): 화면 그대로 풀리는 길 1 (@s = 플레이어, 아직 관전 중; 실행 자리 = 아바타의 발밑): 받침을 처음부터 앉을 자리에, 크기와 카메라 거리를 지닌 채로 만든다. 예전처럼 발밑에',
    '# 만들어 태우면 첫 틱의 시점이 1.8칸 낮다.',
    'kill @e[tag=rlk_vseat]',
    f'tp {AV1} ~ ~ ~',
    'function rlk:view/ride_apply',
    'function rlk:mboss/cam/play_sit with storage rlk:view rv',
    f'ride @e[tag=rlk_vseat,limit=1] mount {AV1}'])
w('cam/play_sit', [
    '# FN-cam: {s, d} = rlk:view rv (view/ride_apply 가 구한 받침의 크기와 카메라 거리).',
    '$' + _seat[:-1] + ',attributes:[{id:"minecraft:scale",base:$(s)},{id:"minecraft:camera_distance",base:$(d)}]}'])
w('cam/play_in', [
    '# FN-cam (12-24f): 화면 그대로 풀리는 길 2 (@s = 플레이어, 방금 관전이 풀림; 실행 자리 = 아바타의 발밑, 실행 방향 = 장면의 마지막 화면의 방향): 그 방향을 보며 받침에 앉는다.',
    '# 웅크리기 입력(버스트 키, 예전 키 설정에서는 스페이스)이 있으면 바닐라가 내려 버리므로 여기서는 앉히지 않는다: 그 틱의 끝에 view/seat_again 이 앉힌다. 탑승 안내 글은 빈 액션바로 지운다.',
    f'tp @s ~ ~{L.num(L.CAM_HOME_UP, 5)} ~ ~ ~',
    'execute unless score #kN view matches 1 run function rlk:view/ride_mount',
    'title @s actionbar ""'])
w('cam/back', """
# FN-cam: @s = the released player. To the avatar's place (no avatar: a /reload or a relog removed it -> the place stored
# at the hold; view/tick then makes the new avatar there), turned to the boss as seen from the F5 seat (2.4 b up), the
# avatar turned to her too, the seat made again and the player seated at once unless they are sneaking (then
# view/seat_again seats them at the end of the tick). The client answers a mount with "Press <key> to Dismount" on the action
# bar (the packet goes out inside `ride`): an empty action bar right after it replaces that line in the same tick.
execute at @e[tag=rlk_av,limit=1] run tp @s ~ ~ ~
execute unless entity @e[tag=rlk_av,limit=1] if data storage rlk:mboss camret.x run function rlk:mboss/cam/ret with storage rlk:mboss camret
execute at @s positioned ~ ~2.4 ~ facing entity @BODY@ eyes run rotate @s ~ ~
execute as @e[tag=rlk_av,limit=1] at @s facing entity @BODY@ feet run rotate @s ~ 0
execute unless entity @e[tag=rlk_vseat,limit=1] at @e[tag=rlk_av,limit=1] run function rlk:mboss/cam/seat
execute if entity @e[tag=rlk_vseat,limit=1] unless score #kN view matches 1 run function rlk:view/ride_mount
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
# D. Player-status and motion helpers
w('pl_dot', '''
# One player DoT tick, as anything: #mbDotPct mb = per mille of the player's max HP, #mbDotEl mb = the kind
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
# Every pl_dot input is reset after the call, refused or not (a stale value never leaks into the next caller).
scoreboard players set #mbDotPct mb 0
scoreboard players set #mbDotEl mb 0
scoreboard players set #mbDotLethal mb 0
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
scoreboard players operation @s dashInvT = #mbDI mb
''')
w('mv/plpos', '''
# (anywhere) #mbPX / #mbPZ mb = the player's body x / z in milliblocks, read from the body
# (a player: every entity NBT read saves the whole player) once per game tick, in one read (Pos -> rlk:mboss plp); later
# calls in the same tick reuse it. Fails when there is no body. A teleport of the player in the tick
# (the arena's tp_in) sets #mbPlG -1, so the next call reads again.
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
# As the anchor (the body): #mbLf / #mbLs mb = the player's body in the anchor frame, milliblocks (f forward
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


w('push/end_ok', '''
# #peX / #peZ mb = a proposed end point (the player's y): #pOK 1 unless it lies inside a live disc (kind 1) or
# line (kind 4) hazard (their own bounds with the body pad).
scoreboard players set #pOK mb 1
execute as @e[type=minecraft:marker,tag=rlk_mb_hz,scores={mbHzK=1}] run function rlk:mboss/push/end_disc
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
pisq = []
for _ in range(14):
    pisq += ['scoreboard players operation #t mb = #n mb', 'scoreboard players operation #t mb /= #pd mb',
             'scoreboard players operation #pd mb += #t mb', 'scoreboard players operation #pd mb /= #c2 mb',
             'execute if score #pd mb matches ..0 run scoreboard players set #pd mb 1']
w('push/sqrt', '\n'.join(['# #pd = isqrt(#n) (#n >= 1).', 'scoreboard players set #pd mb 10000'] + pisq))
w('push/ring', '''
# {r,to,kb} (as anything, at the centre): a push-only ring. A player whose body is within r (tenths,
# horizontal) is moved radially outward to the distance to (tenths, to >= r) on its bearing over kb ticks (1..10; the
# collision-checked pull glide, no facing turn); a player at the centre goes toward the arena start. Skipped when the
# landing point is inside a live disc / line hazard. No damage, no hit event, not dodgeable. r <= 320 and to <= 600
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
#    and the module takes over (#mbMode 1). The end: the body is gone while #mbOn 1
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
# the last piece of a won fight may still play (its scene leaves it to end by itself): a new fight begins in silence
stopsound @a[tag=player] record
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
    'function rlk:mboss/cleanup_fight',
    'execute in minecraft:overworld run function rlk:mboss/ar/fl_off',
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
