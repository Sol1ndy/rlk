# repel, the counter at 60 % (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, the throw, the kick; HP steps at 49 / 101 / 129; locked 0-148, the bars on.
# Cancel (no executor; idempotent): what this sequence made.
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.25 ^0 ^3.55 run function rlk:field/reeds/rise
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^3 run function rlk:field/reeds/rise
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4 run function rlk:field/reeds/rise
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
scoreboard players set #mbNoLeash mb 0
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:block_display,tag=rlk_hr_clod]
kill @e[type=minecraft:text_display,tag=rlk_hr_legl]
data merge entity @e[type=minecraft:item_display,tag=rlk_cine_right_leg,limit=1] {Glowing:0b,brightness:{sky:15,block:13}}
data merge entity @e[type=minecraft:item_display,tag=rlk_cine_right_shin,limit=1] {Glowing:0b,brightness:{sky:15,block:13}}
