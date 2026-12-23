# ending: the timeline at #sq 428 (@s = the body).
data modify storage rlk:mboss camtx.line set value {text:{text:"낭자, 여기까지 하세.",color:"#F2D0E8"},background:-1207959552}
function rlk:mboss/cam/text
execute if entity @a[tag=player,tag=rlk_mb_camh] as @a[tag=player] at @s run playsound minecraft:block.note_block.hat voice @s ~ ~ ~ 0.3 1 0
execute as @e[type=minecraft:item_display,tag=rlk_hr_sqp_4,limit=1] at @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] positioned ^3.4 ^0.828 ^-0.8 run tp @s ~ ~ ~
