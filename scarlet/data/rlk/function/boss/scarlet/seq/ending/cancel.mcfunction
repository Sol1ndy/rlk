# The ending (hr_design §3.5): she rises, the clash, the aerial duel, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).
# Cancel (no executor; idempotent): what this sequence made.
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.25 ^0 ^3.55 run function rlk:field/reeds/rise
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^3 run function rlk:field/reeds/rise
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4 run function rlk:field/reeds/rise
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.25 ^0 ^5.35 run function rlk:field/reeds/rise
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^5.3 run function rlk:field/reeds/rise
kill @e[type=minecraft:marker,tag=rlk_hr_stage]
kill @e[type=minecraft:marker,tag=rlk_hr_stage2]
kill @e[type=minecraft:marker,tag=rlk_hr_sqh]
function rlk:mboss/cam/kill
function rlk:char/cine/stop
scoreboard players set #sq_cx hr 0
scoreboard players set #sq_h hr 0
scoreboard players set #mbCam mb 0
function rlk:boss/scarlet/fx/hud/clear
scoreboard players set @a[tag=player] hudHold 0
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
function rlk:field/cards/moon_normal
