# A8 pattern tick 123.
function rlk:boss/scarlet/g/spot/d1
function rlk:mboss/mv/stop
execute positioned as @e[type=minecraft:marker,tag=rlk_hr_gsp,limit=1] run tp @s ~ ~ ~
kill @e[type=minecraft:marker,tag=rlk_hr_gsp]
function rlk:mboss/mv/face
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_109]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_110]
