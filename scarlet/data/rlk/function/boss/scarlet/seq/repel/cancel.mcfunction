# repel {at:60|5} (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, the throw, the kick; HP steps at 49 / 101 / 129; locked 0-140, the bars on.
# Cancel (no executor; idempotent): what this sequence made.
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.25 ^0 ^3.55 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:crimson_roots replace minecraft:light[level=1] strict
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^3 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:crimson_roots replace minecraft:light[level=1] strict
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:crimson_roots replace minecraft:light[level=1] strict
kill @e[type=minecraft:marker,tag=rlk_hr_stage]
kill @e[type=minecraft:marker,tag=rlk_hr_stage2]
kill @e[type=minecraft:marker,tag=rlk_hr_sqh]
function rlk:mboss/cam/kill
execute unless score #sq_keep hr matches 1 run function rlk:char/cine/stop
scoreboard players set #sq_keep hr 0
scoreboard players set #sq_cx hr 0
scoreboard players set #sq_h hr 0
scoreboard players set #mbCam mb 0
function rlk:boss/scarlet/fx/hud/clear
data modify storage rlk:mboss camtx.line set value {text:"",background:0}
function rlk:mboss/cam/text
data modify storage rlk:mboss camtx.hint set value {text:"",background:0}
function rlk:mboss/cam/text
scoreboard players set @a[tag=player] hudHold 0
scoreboard players set #mbNoLeash mb 0
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
