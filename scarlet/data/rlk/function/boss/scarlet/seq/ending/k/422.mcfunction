# ending: the timeline at #sq 422 (@s = the body).
data modify storage rlk:mboss camtx.line set value {text:{text:"낭자, 여",color:"#F2D0E8"},background:-1207959552}
function rlk:mboss/cam/text
execute if entity @a[tag=player,tag=rlk_mb_camh] as @a[tag=player] at @s run playsound minecraft:block.note_block.hat voice @s ~ ~ ~ 0.3 1 0
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp_4]
execute at @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] positioned ^4.6 ^0.85 ^-0.8 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqp","rlk_hr_sqp_4"],teleport_duration:1,view_range:2f}
execute as @e[type=minecraft:item_display,tag=rlk_hr_sqp_4,limit=1] run function rlk:boss/scarlet/fx/prop/petal_big {look:"whole"}
execute as @e[type=minecraft:item_display,tag=rlk_hr_sqp_4,limit=1] run data merge entity @s {billboard:"center"}
