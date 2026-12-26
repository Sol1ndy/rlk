# From mboss/main while a body exists. Pause (dead / revival / selection screen / no body entity / no tagged
# player) freezes AI, timers and hazards; out-of-bounds puts the player back at the arrival spot.
# No tagged player (a disconnect, the tag gone) is a pause too, so the module's pause hook runs (its decals go and
# their redraw is queued for the resume) instead of the fight freezing silently.
# The libraries are scanned only while their activity flag is set (#mbMvOn #mbHzOn #mbPlOn: set when
# one is created, kept by every live one in its tick, so the scan stops one tick after the last one ends).
execute unless entity @a[tag=player,limit=1] run return run function rlk:mboss/pause_tick
# 12-24e: 연출 카메라에 잡힌 플레이어의 아바타나 카메라가 없어졌으면 먼저 다시 만든다: 몸이 없다고 멈추면 잠금이 풀리고 장면의 나머지를 건너뛴다
# (쓰러진 플레이어는 뺀다: 그때의 아바타는 사망 연출의 것이다)
execute as @a[tag=player,tag=rlk_mb_camh,limit=1] unless score @s dead matches 1 run function rlk:mboss/cam/av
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
