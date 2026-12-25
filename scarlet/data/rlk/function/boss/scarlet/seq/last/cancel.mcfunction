# last, the counter at 5 % (hr_design §3.4b): the shadow, the eight, the lotus; he has her scabbard, her thrust ends in it, the one cut, he throws her the sword; the bar empty at 97; locked 0-140, the bars on; the ending follows on the same stage.
# Cancel (no executor; idempotent): what this sequence made.
kill @e[type=minecraft:marker,tag=rlk_hr_stage]
kill @e[type=minecraft:marker,tag=rlk_hr_stage2]
kill @e[type=minecraft:marker,tag=rlk_hr_sqh]
execute unless score #sq_keep hr matches 1 run function rlk:mboss/cam/kill
execute unless score #sq_keep hr matches 1 run function rlk:char/cine/stop
scoreboard players set #sq_keep hr 0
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
kill @e[type=minecraft:item_display,tag=rlk_hr_sh]
kill @e[type=minecraft:item_display,tag=rlk_hr_ls]
kill @e[type=minecraft:item_display,tag=rlk_hr_lt]
kill @e[type=minecraft:block_display,tag=rlk_hr_lt]
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] if score @s hrRigForm matches 1.. run function rlk:boss/scarlet/rig/look/form/normal
