# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, while she goes with the petals and the lens comes home (api.END_TAIL; no coda in scarlet/).
# Cancel (no executor; idempotent): what this sequence made.
kill @e[type=minecraft:marker,tag=rlk_hr_stage]
kill @e[type=minecraft:marker,tag=rlk_hr_stage2]
kill @e[type=minecraft:marker,tag=rlk_hr_sqh]
function rlk:mboss/cam/kill
function rlk:char/cine/stop
scoreboard players set #sq_h hr 0
scoreboard players set #mbCam mb 0
function rlk:boss/scarlet/fx/hud/clear
scoreboard players set @a[tag=player] hudHold 0
execute if score #sq_skd hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:1}
execute if score #sq_skd hr matches 1 as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:1}
function rlk:view/skip/off
scoreboard players set #sq_skd hr 0
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:block_display,tag=rlk_hr_clod]
