# From rlk:load. Objectives, the three boss bars, registry, tables; a /reload keeps a running fight
# (HP kept, its helper entities rebuilt by the module reload hook).
scoreboard objectives add mb dummy
scoreboard objectives add mbHzK dummy
scoreboard objectives add mbHzT dummy
scoreboard objectives add mbHzW dummy
scoreboard objectives add mbHzA dummy
scoreboard objectives add mbHzL dummy
scoreboard objectives add mbHzD dummy
scoreboard objectives add mbHzE dummy
scoreboard objectives add mbHzB dummy
scoreboard objectives add mbHzKD dummy
scoreboard objectives add mbHzI dummy
scoreboard objectives add mbHzR dummy
scoreboard objectives add mbHzR0 dummy
scoreboard objectives add mbHzC dummy
scoreboard objectives add mbHzAng dummy
scoreboard objectives add mbHzRR dummy
scoreboard objectives add mbHzRI dummy
scoreboard objectives add mbHzLo dummy
scoreboard objectives add mbHzHi dummy
scoreboard objectives add mbHzHW dummy
scoreboard objectives add mbHzFX dummy
scoreboard objectives add mbHzFZ dummy
scoreboard objectives add mbHzY0 dummy
scoreboard objectives add mbHzY1 dummy
scoreboard objectives add mbHzHit dummy
scoreboard objectives add mbHzG dummy
scoreboard objectives add mbHzND dummy
scoreboard objectives add mbHzNP dummy
scoreboard objectives add mbPlT dummy
scoreboard objectives add mbPlF dummy
scoreboard objectives add mbMvT dummy
scoreboard objectives add mbMvN dummy
scoreboard objectives add mbMvH dummy
scoreboard objectives add mbMvX0 dummy
scoreboard objectives add mbMvY0 dummy
scoreboard objectives add mbMvZ0 dummy
scoreboard objectives add mbMvX1 dummy
scoreboard objectives add mbMvY1 dummy
scoreboard objectives add mbMvZ1 dummy
scoreboard objectives add mbHzStr dummy
bossbar add rlk:mboss {text:""}
bossbar add rlk:mboss_state {text:""}
bossbar add rlk:mboss_sub {text:""}
# Resource-pack boss bar (tools/build_bossbar.py): white bars are transparent; the names carry
# the name line, the drawn HP bar (bossui) and the module sub-line.
bossbar set rlk:mboss color white
bossbar set rlk:mboss_state color white
bossbar set rlk:mboss_sub color white
bossbar set rlk:mboss style progress
bossbar set rlk:mboss_state style progress
bossbar set rlk:mboss_sub style progress
function rlk:mboss/register
data modify storage rlk:mboss cos set value [1000,1000,999,999,998,996,995,993,990,988,985,982,978,974,970,966,961,956,951,946,940,934,927,921,914,906,899,891,883,875,866,857,848,839,829,819,809,799,788,777,766,755,743,731,719,707,695,682,669,656,643,629,616,602,588,574,559,545,530,515,500,485,469,454,438,423,407,391,375,358,342,326,309,292,276,259,242,225,208,191,174,156,139,122,105,87,70,52,35,17,0,-17,-35,-52,-70,-87,-105,-122,-139,-156,-174,-191,-208,-225,-242,-259,-276,-292,-309,-326,-342,-358,-375,-391,-407,-423,-438,-454,-469,-485,-500,-515,-530,-545,-559,-574,-588,-602,-616,-629,-643,-656,-669,-682,-695,-707,-719,-731,-743,-755,-766,-777,-788,-799,-809,-819,-829,-839,-848,-857,-866,-875,-883,-891,-899,-906,-914,-921,-927,-934,-940,-946,-951,-956,-961,-966,-970,-974,-978,-982,-985,-988,-990,-993,-995,-996,-998,-999,-999,-1000,-1000]
execute unless data storage rlk:mboss sub run data modify storage rlk:mboss sub set value []
execute unless data storage rlk:mboss extra run data modify storage rlk:mboss extra set value []
scoreboard players set #c2 mb 2
scoreboard players set #c4 mb 4
scoreboard players set #c30 mb 30
scoreboard players set #c100 mb 100
scoreboard players set #c1000 mb 1000
scoreboard players set #c10000 mb 10000
scoreboard players set #cm1 mb -1
scoreboard players set #c36000 mb 36000
execute unless score #mbOn mb matches 0.. run scoreboard players set #mbOn mb 0
execute unless score #mbSt mb matches 0.. run scoreboard players set #mbSt mb 0
execute unless score #mbKilled mb matches 0.. run scoreboard players set #mbKilled mb 0
execute unless score #mbTest mb matches 0.. run scoreboard players set #mbTest mb 0
execute unless score #mbLock mb matches 0.. run scoreboard players set #mbLock mb 0
execute unless score #mbId mb matches 0.. run scoreboard players set #mbId mb 0
execute unless score #mbLive mb matches 0.. run scoreboard players set #mbLive mb 0
execute unless score #mbLd mb matches 0.. run scoreboard players set #mbLd mb 0
# Player-side fight modifiers a module may set (player_heal, combat crit); a /reload keeps a
# running fight's values (the module reload hook re-asserts them), so only unset ones are initialised.
execute unless score #mbHealPct mb matches -1000.. run scoreboard players set #mbHealPct mb 100
execute unless score #mbCritAdd mb matches -1000.. run scoreboard players set #mbCritAdd mb 0
execute unless score #mbCritDmgAdd mb matches -1000.. run scoreboard players set #mbCritDmgAdd mb 0
execute unless score #mbGrpN mb matches 0.. run scoreboard players set #mbGrpN mb 0
execute unless score #mbGrpL mb matches 0.. run scoreboard players set #mbGrpL mb 0
# FN-cam: the cinematic lock is a per-tick request (#mbCam 1 + the live stand #mbCamId 1 | 2; rlk:tick ->
# mboss/cam/hold | release). A /reload ends a lock: the request is off and a held player is released here, before
# the stands die with the other helper entities below (the module reload hook never resumes a locked sequence).
scoreboard players set #mbCam mb 0
execute unless score #mbCamId mb matches 1..2 run scoreboard players set #mbCamId mb 1
execute as @a[tag=rlk_mb_camh] run function rlk:mboss/cam/release
scoreboard players set #mbNoDodge mb 0
scoreboard players set #mbNoParry mb 0
# combat overhaul C: the unparriable-attack glint spacing (np_gate) and a module that draws its own warnings (#mbNpOwn 1)
execute unless score #mbNpAt mb matches -2147483648.. run scoreboard players set #mbNpAt mb -1000000
execute unless score #mbNpOwn mb matches 0..1 run scoreboard players set #mbNpOwn mb 0
# The fight arena (#mbAr = arena n, 0 = no fight yet) and its walk radius in tenths, the fight mode,
# pools, floor, cine, music, the running arena job (re-armed after /reload).
execute unless score #mbAr mb matches 0.. run scoreboard players set #mbAr mb 0
execute unless score #mbArW10 mb matches 1.. run scoreboard players set #mbArW10 mb 250
execute unless score #mbMode mb matches 0.. run scoreboard players set #mbMode mb 0
execute unless score #mbPoolPct mb matches 1.. run scoreboard players set #mbPoolPct mb 100
execute unless score #mbRamp mb matches 0.. run scoreboard players set #mbRamp mb 0
execute unless score #mbFloor mb matches 0.. run scoreboard players set #mbFloor mb 0
execute unless score #mbFloorHit mb matches 0.. run scoreboard players set #mbFloorHit mb 0
execute unless score #mbCine mb matches 0.. run scoreboard players set #mbCine mb 0
# special bosses: a running special fight (#spOn), a start waiting for the arena (#spWait)
execute unless score #spOn mb matches 0.. run scoreboard players set #spOn mb 0
# 12-22c: a start that waits for its arena goes on after a load (the scheduled sp/retry is saved with the world); set to 0
# here, #spOn stayed 1 with nobody retrying: the player was shut in the empty arena
execute unless score #spWait mb matches 0.. run scoreboard players set #spWait mb 0
execute if score #spWait mb matches 1 run schedule function rlk:mboss/sp/retry 10t replace
execute unless score #mbMusPh mb matches 0.. run scoreboard players set #mbMusPh mb 0
execute unless score #mbArBuild mb matches 0.. run scoreboard players set #mbArBuild mb 0
execute unless score #mbHitEv mb matches 0.. run scoreboard players set #mbHitEv mb 0
execute unless score #mbDodgeEv mb matches 0.. run scoreboard players set #mbDodgeEv mb 0
execute unless score #mbDodgeOk mb matches 0.. run scoreboard players set #mbDodgeOk mb 0
execute unless score #atkSeq tmp matches -2147483648.. run scoreboard players set #atkSeq tmp 0
execute if score #mbArBuild mb matches 1.. run schedule function rlk:mboss/arena/job_tick 1t replace
# Library activity flags (a set flag makes the world tick scan for that library's entities once).
scoreboard players set #mbHzOn mb 1
scoreboard players set #mbPlOn mb 1
scoreboard players set #mbMvOn mb 1
function rlk:mboss/opts_reset
function rlk:mboss/bars_hide
# Every helper entity dies on reload; a surviving body rebuilds its own (module reload hook).
kill @e[tag=rlk_mb_aux]
execute as @e[tag=rlk_mb_body] at @s run function rlk:mboss/reload
