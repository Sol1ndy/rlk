# CS0 intro (hr_design §3.1): 16 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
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
stopsound @a[tag=player] * minecraft:item.elytra.flying
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:text_display,tag=rlk_hr_in]
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/bright
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {brightness:{sky:15,block:13}}
function rlk:field/cards/moon_normal
